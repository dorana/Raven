local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["[DNT] Reveal Abandon"] = {
351746,
},
["It's Always Tea Time"] = {
351747,
},
["Life is but an Appetizer"] = {
351748,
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
},
["[DNT] Client A - Zovaal's Cauldron"] = {
351756,
351757,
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
["Leeching Strikes"] = {
382258,
},
["Vengeful Destruction"] = {
351875,
352292,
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
351971,
351974,
353400,
453331,
453332,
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
352037,
354165,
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
},
["Spiked Balls"] = {
352052,
358989,
359400,
359495,
},
["Overwatch Protocol"] = {
355165,
},
["Xandria Land"] = {
352056,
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
["Exit Arena (DNT)"] = {
352087,
},
["Enter Arena (DNT)"] = {
352089,
},
["March of the Forsaken"] = {
352090,
359354,
},
["Kyrian Strafing Run"] = {
352093,
352111,
},
["Torghast Empowerment"] = {
352101,
},
["Mass Reclaim"] = {
352112,
},
["Freed from Torment"] = {
352113,
352114,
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
352142,
352143,
},
["Venting Air"] = {
352157,
352982,
},
["Get Out!"] = {
352159,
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
352257,
352258,
352269,
355155,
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
352294,
},
["Volatile Doom"] = {
352229,
352234,
363249,
},
["Anima Wyrm"] = {
352245,
352246,
361261,
362921,
362922,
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
352262,
352264,
352265,
},
["Ping: Kill Credit [DNT]"] = {
352261,
353950,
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
["Interact (Summon Temel) [DNT]"] = {
352297,
},
["Gormblood Poison"] = {
352302,
},
["[DNT] Inside Boss Death Plane"] = {
352305,
362387,
366747,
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
["Presence of the Mort'regar"] = {
352377,
},
["Remnant: Upper Reaches' Might"] = {
352382,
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
["Remnant: Mort'regar's Echoes"] = {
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
["Remnant: Soulforge Heat"] = {
352398,
353676,
353678,
353679,
353680,
353681,
},
["Modified Grappling"] = {
352396,
352401,
352413,
406255,
441731,
1243006,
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
393984,
},
["Kill Credit: Poison Enemy [DNT]"] = {
352428,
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
["Dredger Flower Crown"] = {
352442,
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
["[DNT] Cosmetic Venthyr Faked Attack"] = {
352529,
},
["Kevin's Wrath Absorb"] = {
352532,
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
352651,
443993,
444001,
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
["Vashj Reveal Scene Completed"] = {
352662,
},
["Sentry Fire"] = {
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
["Boss Spawn Conversation [DNT]"] = {
352701,
},
["Incident Intervention"] = {
352703,
352754,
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
358540,
},
["Extra Hands"] = {
352760,
352761,
1255591,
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
["Unbalanced Riftstone"] = {
352788,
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
["Quest Launch - Focusing the Eye [DNT]"] = {
352804,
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
352906,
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
354128,
},
["Blow Ilskahorn [DNT]"] = {
353013,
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
["Cosmic Starfall"] = {
353038,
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
["Preserve Nature"] = {
353114,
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
},
["Numb"] = {
353120,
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
["Restraining Blast"] = {
353136,
},
["Rescue Prisoner"] = {
353135,
},
["Summon Defiance Acolyte"] = {
353137,
},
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
["Ritual Participation [DNT]"] = {
353190,
374745,
391223,
},
["Extemporaneous Fate"] = {
353194,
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
["Empowering the Lodestaff, NPC [DNT]"] = {
353205,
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
["Faerie Bombardment"] = {
353228,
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
["Book Trap!"] = {
353267,
353268,
353320,
353471,
},
["Blocker Aura: No Watchers [DNT]"] = {
353271,
},
["Tal-Galan's Trial"] = {
353274,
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
["Necrolord's Blessing"] = {
353287,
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
["[DNT] Chaineling"] = {
353336,
353342,
353370,
},
["Trap rp [KRB]"] = {
353351,
},
["Reinforcement Gates"] = {
353355,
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
},
["Kill Credit: Treasure"] = {
353380,
360789,
365820,
},
["Remove Gauntlet"] = {
353387,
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
},
["Residual Blast"] = {
353396,
353403,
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
["Burden of Destiny"] = {
353516,
353927,
353928,
},
["Abomination's Frenzy"] = {
353546,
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
["[DNT] Uther Corrupted"] = {
353459,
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
["Animaflow Teleporter Link"] = {
353465,
},
["Sadistic Glee"] = {
353466,
357588,
358095,
},
["Acid Trap"] = {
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
["In Darkness [DNT]"] = {
353487,
369760,
369761,
369764,
369766,
},
["Cancel Hunting with Huln"] = {
353500,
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
["Surging Orb 2"] = {
353623,
},
["Surging Orb 3"] = {
353624,
},
["Ping Druid Spirits (Kill Credit) [DNT]"] = {
353625,
},
["Portal Test (DNT)"] = {
353637,
},
["Mawsworn Missile (DNT)"] = {
353641,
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
["Hunted by Droman Aliothe"] = {
353717,
},
["Sanguine Extraction"] = {
353727,
353734,
353735,
353738,
353739,
353742,
},
["Blocker Aura: No Droman Aura [DNT]"] = {
353722,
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
["Cries of Anguish"] = {
353741,
},
["Oribos Assault (DNT)"] = {
353750,
},
["Carrying Ilskahorn (DNT)"] = {
353755,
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
["Guard At Attention/Ready 2HL"] = {
353797,
},
["Done: Ping Krrprripripkraak [DNT]"] = {
353798,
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
353823,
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
["Reinforced: Reflective"] = {
353853,
353861,
353869,
363225,
363709,
},
["Challenge Finished (DNT)"] = {
353862,
},
["Announce Challenger (DNT)"] = {
353864,
},
["Blocker: No Kill Credit [DNT]"] = {
353874,
},
["Kill Credit: Help Ally [DNT]"] = {
353876,
},
["Kill Credit: Hinder Enemy [DNT]"] = {
353879,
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
["Rury: Area Trigger [DNT]"] = {
353905,
},
["Rury: Slash [DNT]"] = {
353906,
},
["Rury: Jump Charge [DNT]"] = {
353908,
},
["Rury's Sleepy Tantrum"] = {
353911,
353919,
},
["Twist Fate"] = {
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
},
["Reinforced: Commanding"] = {
353945,
353946,
353947,
363203,
363205,
},
["Commanded"] = {
353948,
363204,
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
["[DNT] Spawn Portal"] = {
353961,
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
353968,
},
["Valorous Thrust"] = {
353971,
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
["Troops March (DNT)"] = {
354007,
},
["Spoils of Nathria"] = {
354013,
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
362007,
368590,
368881,
369102,
398954,
399792,
406547,
407657,
416099,
425829,
425980,
426007,
426812,
430301,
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
["Attention Seeking"] = {
354120,
},
["Offer Pets"] = {
354121,
},
["Siphoned Essence"] = {
354122,
},
["[DNT] Generic Ride"] = {
354126,
},
["Sinful Surge"] = {
383241,
383242,
},
["Summon Stone Legion"] = {
354132,
},
["Dragon Glide"] = {
354136,
354144,
},
["Raze"] = {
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
["Angry Needlers"] = {
354174,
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
384683,
},
["Ping Aldermeigh"] = {
354193,
},
["Cancel Summon: Aldermeigh"] = {
354194,
},
["[DNT] Kill Credit: Plagued Grain Outer"] = {
354224,
},
["Ritual of Slaughter"] = {
354240,
},
["Hymn of Doubt"] = {
354242,
354244,
},
["Siphon Loyalty"] = {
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
["Siphoning Anima"] = {
354279,
},
["Free Phantasm"] = {
354290,
},
["[DNT] Omni Channel Cosmetic"] = {
354287,
},
["Hammering Time (DNT)"] = {
354292,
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
},
["Dance With Danger"] = {
354307,
354323,
},
["[DNT] Spawn"] = {
354308,
421593,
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
["Hook'd!"] = {
354334,
},
["Mawrat Brood"] = {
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
354565,
},
["Unhindered Soul"] = {
354487,
354564,
},
["Dragon Rescue"] = {
354474,
},
["Despawn Summons: Maw Assault [DNT]"] = {
354477,
},
["Impressive Size"] = {
354905,
},
["Portal To The Unknown"] = {
354906,
354969,
404014,
404043,
404249,
404251,
},
["Inner Child"] = {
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
354903,
355521,
},
["Spectral Assassin"] = {
354566,
355328,
},
["[DND] Gossip Trigger"] = {
354485,
354502,
354504,
},
["Emergency Hook Display (DNT)"] = {
354499,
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
365147,
365150,
},
["Sleeping Mist"] = {
354545,
},
["Anima Hoard"] = {
354558,
354559,
354562,
354908,
},
["Summon: Vanguard"] = {
354560,
354561,
},
["Potent Potion"] = {
354569,
},
["Throw Refuse"] = {
354572,
},
["Untimely Exit"] = {
354578,
354581,
354582,
},
["Cancel: Summon Vanguard"] = {
354585,
},
["Ceremony of Hatred"] = {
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
354803,
354813,
354818,
354820,
},
["[DNT] Uther Death Vehicle"] = {
354602,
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
354648,
},
["Delivery Ship Crash And Summon"] = {
354650,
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
354690,
357263,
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
["Area Trigger: Draven Flight [DNT]"] = {
354699,
354700,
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
["Niya: Hold Tea + Gorm [DNT]"] = {
354734,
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
["All the Research"] = {
354744,
},
["Fragment Detection"] = {
354745,
},
["Speedy IV Transformation"] = {
354758,
},
["Spin 'N Stun"] = {
354762,
},
["Command Bloop"] = {
354773,
},
["Portal Storm Array"] = {
354776,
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
["[DNT] Kneel and Guard Stand"] = {
354861,
},
["[DNT] Summon Ooz"] = {
354869,
354871,
},
["Traversing the Rift"] = {
354870,
},
["[DNT] Threaten Steward"] = {
354874,
354891,
},
["Command Ooz"] = {
354876,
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
["[DNT] Vignette Elevator Up"] = {
354963,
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
355068,
},
["Keeper's Focus"] = {
355071,
},
["Wracking Agony"] = {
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
["Piercing Quill"] = {
355087,
},
["Teleport: Mirror to Maw [DNT]"] = {
355089,
},
["[DNT] Create Spike Grid"] = {
355097,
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
["Invigorating Fish Stick"] = {
355132,
},
["Running Slam"] = {
355134,
},
["Ramming Force"] = {
355135,
},
["Efficient Looter"] = {
355141,
356366,
356370,
356455,
},
["Fish Invigoration"] = {
355147,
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
["Carrying Injured"] = {
355176,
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
355271,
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
["Arm Walk Anim Replacement"] = {
355229,
},
["Scorn and Ire"] = {
355232,
},
["Volatile Pufferfish"] = {
355234,
355420,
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
["Chain Burst"] = {
355300,
355302,
},
["Spectral Feline"] = {
360592,
},
["Intrusive Foresight"] = {
355984,
},
["Cancel carrying Incense"] = {
355310,
},
["[DND] Exit Vehicle - 01 - Update Zone Auras, Phase Shift, Combat Removal"] = {
355317,
357964,
},
["A Voice In The Darkness"] = {
357491,
357493,
357494,
357569,
357577,
},
["Hourglass Cannon Logic"] = {
355320,
},
["RP Exclusion Aura"] = {
355325,
},
["Cancel RP Exclusion Aura"] = {
355326,
},
["Reactive Defense Matrix"] = {
356868,
},
["Stonewright RP Exclusion Aura"] = {
355330,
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
355350,
366328,
},
["Titanic Energy"] = {
355356,
385707,
404440,
},
["Ready for Finale [DNT]"] = {
355359,
},
["Overloading Force"] = {
355361,
355362,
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
},
["Suppression Spark"] = {
355437,
355438,
355439,
356479,
},
["Healing Strike"] = {
355444,
355445,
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
},
["Shadowsteel Chains"] = {
355504,
355505,
355518,
355524,
356847,
},
["Battling EOTJ (DNT)"] = {
355510,
},
["Reorientation Buffer"] = {
355511,
355572,
355601,
355604,
355672,
},
["Cancel Everything [DNT]"] = {
355512,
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
},
["Skip Torghast Story Progression Quests"] = {
355519,
},
["Forge Weapon"] = {
355525,
358922,
359081,
359201,
},
["Jump to Floor"] = {
355533,
359091,
359099,
},
["Shadowsteel Embers"] = {
355534,
357755,
359116,
},
["Shield Shell"] = {
355538,
355539,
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
355564,
},
["Cruciform Axe"] = {
355568,
356459,
359034,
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
["[DNT] Duel Sequence"] = {
355593,
},
["The Adamant Vaults"] = {
355600,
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
["Carrying Relics"] = {
355616,
},
["Windveil"] = {
355630,
},
["Phalanx Field"] = {
355640,
},
["Hyperlight Salvo"] = {
355643,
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
["Exit the Rift [DNT]"] = {
355692,
},
["Precision Assault"] = {
355693,
355730,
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
},
["Chilling Presence"] = {
355710,
382036,
},
["Destroy Statue"] = {
355758,
},
["[DNT] Teleport to Elysian Hold"] = {
355777,
},
["Dualblade Scythe"] = {
355778,
355787,
356461,
359036,
},
["Force Multiplied"] = {
355783,
},
["[DNT] Send Event <Points> On Enter Combat"] = {
355784,
},
["Rift Stare"] = {
355795,
},
["Rift Slam"] = {
355799,
},
["[DNT] Counter"] = {
355807,
355818,
458396,
},
["[DNT] Death Gate Visual"] = {
355809,
},
["No Doubt"] = {
355812,
355813,
355815,
},
["Test Random Conversations (DNT)"] = {
355816,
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
355957,
355958,
},
["Adamant Vaults Opened"] = {
355884,
},
["Anims: ReadyUnarmed-> FlyReadyUnarmed"] = {
355885,
},
["Blazing Slaughter"] = {
355892,
},
["[DNT] Teleport Out"] = {
355895,
},
["Metalurgical Improvement"] = {
355896,
},
["Disruption Grenade"] = {
355899,
355902,
355969,
355971,
364444,
1240579,
},
["Nerubian Ambush"] = {
355912,
355933,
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
},
["Dream Breath"] = {
363922,
},
["Earthshaking Leap"] = {
355938,
},
["Explosive Mawsphere"] = {
355947,
},
["Personal Ball and Chain"] = {
355954,
355955,
355967,
},
["Infuse Deathsight"] = {
355975,
358548,
},
["Mawfused Orbs"] = {
355979,
},
["[DNT] Expelling Force"] = {
355983,
},
["[DNT] Credit: O'ara"] = {
355988,
},
["Ping - Zovaal's Vault"] = {
355990,
},
["Beam Splicer"] = {
355998,
356003,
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
},
["Devourer's Rift"] = {
356019,
},
["Miserable"] = {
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
},
["Explosive Bombardment"] = {
356078,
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
["Rift Portal"] = {
356182,
356196,
356197,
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
["[DNT] Under the Illusion RTC"] = {
356227,
},
["Summon Invading Mite"] = {
356228,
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
["Draw Soulkindling"] = {
356237,
356244,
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
356447,
356685,
},
["Hyperspatial Containment Chamber"] = {
356256,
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
356275,
356278,
356286,
356293,
356601,
358314,
358315,
366176,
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
356322,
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
["[DND] Speedy IV Transformation - Summon Vehicle"] = {
356311,
},
["[DND] Speedy IV Transformation - Summon Clone"] = {
356312,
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
356537,
},
["Draka and Thrall RP Heard"] = {
356325,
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
},
["Carrying Mr. Bigglesworth"] = {
356347,
},
["Carrying Mr. Bigglesworth Status"] = {
356355,
},
["Sword of Severing"] = {
356357,
},
["Sanguine Defense"] = {
356359,
356361,
356365,
},
["Decaying Soul Satchel"] = {
356369,
},
["Death's Echo"] = {
356367,
},
["[DNT] Start a Performance"] = {
356380,
},
["Claws of Sath'zuul"] = {
356389,
356394,
},
["Sanguine Fury"] = {
356393,
},
["Blended Fruit"] = {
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
["Convoy of the Covenants"] = {
356434,
356435,
},
["Blended Meat"] = {
356437,
356438,
},
["Beak Storm"] = {
356448,
356449,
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
356485,
356486,
},
["Deliver Cat"] = {
356489,
356491,
},
["Blended Glow Stick"] = {
356494,
356495,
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
},
["Imposter"] = {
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
["Dread Protection"] = {
356533,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - East (MDE)"] = {
356534,
},
["[DNT] Anima Drop Target"] = {
356543,
},
["Deploy Anima"] = {
356545,
356546,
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
["Bountiful Brew"] = {
386949,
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
["Jealous Posession"] = {
356614,
},
["Pouch of Razor Fragments"] = {
356620,
},
["Conversation: No Quiz [DNT]"] = {
356623,
},
["Betray Ve'nari Immediately [DNT]"] = {
356627,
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
["Lightning Nitro"] = {
356635,
},
["Destroy Pylon [DNT]"] = {
356636,
},
["500 Stygia"] = {
356637,
},
["KO Scatterpack"] = {
356639,
356644,
356645,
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
["Refractive Shield"] = {
356662,
},
["Refracted"] = {
356669,
},
["Lamentation"] = {
356671,
356674,
356675,
},
["Zovaal's Dark Carafe"] = {
356676,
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
["Wild Kingdom"] = {
356707,
358250,
},
["Questionable Mawshrooms"] = {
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
["Being Ambushed [DNT]"] = {
356724,
356726,
356729,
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
["[DNT] Serve Food"] = {
356765,
},
["Mawsworn Bulwark"] = {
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
["Bear Claw Mine"] = {
356821,
},
["Bear Claw Mine Damage"] = {
356823,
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
["North Side  Rename Spawn Spell"] = {
356864,
},
["Crashing Death"] = {
356869,
},
["[DNT] Serve Drink"] = {
356866,
473534,
1226651,
},
["Domination Runes"] = {
356873,
},
["Play Movie and Despawn Summons"] = {
356874,
},
["Heart of the Fae"] = {
356881,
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
["Chain of Custody"] = {
356932,
357691,
},
["Deliver Relic"] = {
356931,
356935,
356937,
},
["Emerge from the Deep"] = {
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
["Mawsworn Fury"] = {
356965,
},
["Otherworldly Fury"] = {
356970,
},
["[DNT] Party Aura"] = {
356983,
},
["Wrathful Storm"] = {
356987,
},
["Rock Climbing Gear"] = {
356998,
},
["[DNT] Customs Entrance Teleport"] = {
357004,
},
["Consume Wrath"] = {
357011,
357017,
},
["Consecutive Concussion"] = {
357018,
357021,
357025,
},
["Lightshard Retreat"] = {
357200,
357201,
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
},
["Jump to End Point [DNT]"] = {
357048,
},
["Heart Warming"] = {
357078,
},
["Release Their Screams"] = {
357090,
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
["Cosmetic - Carry Barrel"] = {
357099,
},
["Cosmetic - Carry Box"] = {
357100,
370841,
},
["Lumbering Smash"] = {
357108,
},
["Agony Harvest"] = {
357125,
357127,
},
["Gaoler's Chains"] = {
357128,
},
["Monstrosity's Boon"] = {
357141,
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
["[DNT] You Did It"] = {
357164,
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
["Double Technique"] = {
357189,
1245677,
},
["Star Vulnerability"] = {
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
["Empowered Flight (Forced)"] = {
357215,
},
["Release Souls"] = {
357219,
357220,
1271067,
1271075,
},
["Chronolight Enhancer"] = {
357229,
},
["Pulsar Visual"] = {
357241,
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
357269,
357273,
},
["Despawn Pulsar"] = {
357277,
},
["Death Chill"] = {
357282,
357283,
},
["Energy Slash"] = {
357281,
1231759,
},
["[DNT] Ping Little Bear"] = {
357285,
},
["Spirit of Ka-Sha"] = {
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
["Soulflame Torrent"] = {
357327,
357328,
357329,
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
357350,
357351,
357352,
},
["[DND] Summon Tracking Missile 1a - Area Trigger"] = {
357344,
},
["Sundog Beam"] = {
357346,
},
["Fiery Flail"] = {
357359,
357360,
357361,
},
["Phase: Hide Korthia Intro Players [DNT]"] = {
357368,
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
357383,
},
["Unlocking Secrets"] = {
357382,
},
["Flaming Forgeshards"] = {
357389,
357390,
},
["Tal-Galan First Meeting"] = {
357393,
},
["Harrowing Blast"] = {
357394,
357397,
},
["Sire Denathrius's Surprise!"] = {
357401,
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
["Evolved Mawshrooms"] = {
357410,
},
["Stop Scaring [DNT]"] = {
357412,
},
["Start Scaring [DNT]"] = {
357413,
},
["Flameforged Embers"] = {
357417,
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
},
["Infectious Solo"] = {
357436,
1244563,
},
["Steward's First Feather"] = {
357666,
},
["Hollow Roots"] = {
357441,
357449,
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
["Covenants Arrive (DNT)"] = {
357492,
},
["Perpetual Paralysis"] = {
357495,
},
["Sentinel's Ward"] = {
357502,
357504,
},
["Bonechill Clap"] = {
357507,
},
["Drumroll"] = {
357513,
357517,
412750,
},
["Bonechill Tomb"] = {
357515,
358256,
358258,
358269,
},
["Soulshift"] = {
357516,
},
["Pull of the Void"] = {
357518,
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
["Maldraxxi Relic"] = {
357545,
},
["Kyrian Relic"] = {
357548,
},
["Wild Hunt Relic"] = {
357552,
},
["Harvester Relic"] = {
357562,
},
["Next Color"] = {
357563,
},
["Flaming Gauntlets"] = {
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
["Eyes of Elune"] = {
357586,
},
["Elune's Judgment"] = {
357587,
},
["Sleeping Armaments"] = {
357594,
},
["Sleeping Armanents"] = {
357592,
357593,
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
},
["Siegebreaker's Stand"] = {
357607,
},
["[DNT] Emeni Done Ping"] = {
357606,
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
},
["[DNT] Hammering State"] = {
357637,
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
357668,
372260,
390428,
1333209,
},
["Holding Mushroom"] = {
357676,
},
["[DNT] Ping Lightning"] = {
357690,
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
357704,
357705,
},
["[DNT] Spike Ball Teleport"] = {
357709,
},
["Cascading Horrors"] = {
357711,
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
364239,
},
["Final Scream"] = {
359494,
},
["[DNT] Heat Gain"] = {
357737,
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
},
["Sigils Acquired"] = {
357884,
},
["Condensed Anima Sphere"] = {
357888,
},
["Pedestal of Utter Hubris"] = {
357894,
},
["Air: Summon Toy [DNT]"] = {
357893,
},
["Crumbling Bulwark"] = {
357897,
357898,
},
["Zephyr's Catch"] = {
357899,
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
},
["[DNT] Test Effect 1"] = {
357913,
357917,
},
["Stygian Rampage"] = {
357915,
},
["Swagsnout Gromit"] = {
357922,
357923,
357942,
357962,
357968,
357982,
359009,
359010,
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
["Archivists' Codex"] = {
357935,
},
["Spawn Spell"] = {
357937,
},
["Stygian Rain"] = {
357950,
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
357975,
358601,
},
["[DND] Test Vehicle - Summon Clone"] = {
357976,
},
["Slippery Surfer"] = {
357978,
357989,
357997,
},
["Coalescing Energy"] = {
357981,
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
358005,
358006,
},
["Fire: Summon Toy [DNT]"] = {
358010,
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
358031,
358032,
},
["Flawless Fate"] = {
358035,
358037,
},
["Coagulate Oozlings"] = {
358040,
358043,
358044,
358045,
},
["[DNT] Fe'tajid Interact"] = {
358046,
},
["Relic Breaker"] = {
358047,
358054,
},
["Caustic Ooze"] = {
358048,
358050,
},
["Mawsworn Bombardment"] = {
358066,
},
["Summon Night Fae Sigil"] = {
358071,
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
["Summon Venthyr Sigil"] = {
358083,
},
["Player Running Back to Try Again (DNT)"] = {
358087,
},
["Tome of Small Sins"] = {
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
["[DNT] Bounty Escapes"] = {
358099,
},
["Sigils Acquired (End of Channel)"] = {
358100,
},
["Darkmist"] = {
358104,
},
["Vorkai Shot"] = {
358115,
},
["Progenitor Forge"] = {
358128,
358132,
358133,
359692,
359693,
362389,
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
462130,
},
["Teleport to Danica After Fight (DNT)"] = {
358169,
},
["Banshee's Blades"] = {
358182,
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
},
["[DNT] Vent Precast Visual"] = {
358200,
},
["[DNT] Vents Controller Aura"] = {
358201,
},
["Master of the Bellows"] = {
358203,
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
},
["[DNT] Auto-Attack Replacement"] = {
358213,
},
["[DNT] Blue Smoke"] = {
358233,
426453,
},
["[DNT] Smoke"] = {
358237,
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
["Adamant Vaults Bonus Toast"] = {
358253,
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
["Energy Depletion"] = {
358301,
},
["Ping Ve'nari To Move (DNT)"] = {
358304,
},
["Up Tempo!"] = {
358311,
359019,
},
["\"Borrowed\" Power"] = {
358320,
},
["Binding Chains"] = {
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
358360,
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
358358,
358359,
358361,
},
["Spinning Scourge"] = {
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
["Flame Tempest"] = {
358425,
358427,
},
["Drinking Mystic Water"] = {
358432,
},
["Fallen Riders"] = {
358446,
},
["Soulforged Emberstorm"] = {
358454,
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
["[DNT] The Fatescribe Revealed RTC"] = {
358500,
},
["Ability Callout Howling Blizzard 01"] = {
358502,
},
["Ability Callout Howling Blizzard 02"] = {
358503,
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
358536,
358537,
},
["Valorous Lances"] = {
358530,
358799,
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
["Harsh Tutelage"] = {
358564,
358566,
358568,
358570,
358572,
},
["Security Scan"] = {
358563,
358599,
},
["Deceptive Doppleganger"] = {
358576,
},
["Unraveler's Tempest"] = {
358584,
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
["Anima Discharge"] = {
358603,
358606,
},
["Reset Ritual on Quest Abandon [DNT]"] = {
358605,
},
["Echoing Screams"] = {
358614,
},
["Eroding Burden"] = {
358636,
},
["Peal of Thunder"] = {
358638,
},
["Levitating Brew"] = {
358643,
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
},
["Tormentor Defeated Complete Quest"] = {
358664,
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
358698,
359262,
359264,
359266,
},
["Swift Bite"] = {
358725,
},
["Forge's Flames"] = {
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
["Form Shade"] = {
358767,
},
["[DNT] VO Area Trigger"] = {
358768,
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
["Eternal Torture"] = {
358963,
},
["Wave of Terror"] = {
358972,
358994,
358995,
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
359047,
359055,
359088,
363057,
363064,
363069,
},
["Ground Burst"] = {
359041,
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
1214713,
},
["Eternity Surge"] = {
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
["Curious Crystalsniffer"] = {
365064,
},
["Darkened Vombata"] = {
365065,
},
["Adorned Vombata"] = {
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
["Sundered Zerethsteed"] = {
365042,
},
["Deathrunner"] = {
365045,
},
["Genesis Mote"] = {
359281,
},
["[DNT] Kill Credit: Scryer"] = {
359283,
},
["Manifest Protoform Lattice"] = {
359314,
},
["Central Circle Area Trigger Test"] = {
359331,
},
["Pillar Hole Area Trigger Test"] = {
359332,
},
["Empty Kettle of Stone Soup"] = {
359340,
364567,
364608,
},
["Construction Window: Stone Soup Cauldron"] = {
359335,
},
["Deconstruction"] = {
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
365047,
},
["Credit - Animaflow Used  [DNT]"] = {
359365,
},
["Buzz"] = {
365048,
},
["Forged Spiteflyer"] = {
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
365051,
},
["Raptora Swooper"] = {
365052,
},
["Bronze Helicid"] = {
365073,
},
["Unsuccessful Prototype Fleetpod"] = {
365074,
},
["Scarlet Helicid"] = {
365076,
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
365055,
},
["Tarachnid Creeper"] = {
365056,
},
["Ineffable Skitterer"] = {
365057,
},
["Divine Kiss of Ohn'ahra"] = {
395644,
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
359446,
359447,
359451,
359452,
360395,
360396,
360615,
365811,
368774,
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
["Collecting Data"] = {
359462,
},
["Dancing Machine"] = {
359466,
359468,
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
["[DNT] Test Sound Progenitor Nova"] = {
359497,
},
["[DNT] Test Sound Progenitor Big Cone"] = {
359498,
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
["[DNT] Accept Quest Conversation"] = {
359529,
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
359610,
359687,
359694,
360375,
364345,
364391,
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
["[DNT] Pick Up Package"] = {
359676,
369124,
},
["Equip Spell"] = {
359678,
359719,
360131,
},
["Shield Reinforcement Kit"] = {
359679,
},
["Kill Credit: Q5 Door [DNT]"] = {
359695,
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
360977,
360990,
361298,
364317,
367144,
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
359730,
},
["Snaring Stomp"] = {
359733,
},
["Cratering Blast"] = {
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
},
["Placing Stoneborn"] = {
359762,
},
["Kbato Kai"] = {
359763,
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
360104,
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
434712,
},
["Menacing Aura"] = {
359815,
364874,
},
["Dream Flight"] = {
362362,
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
["Night Fae Sigil"] = {
359828,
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
["\"Weapon\" Toss"] = {
359859,
359860,
},
["Pocopoc's Vombata"] = {
359866,
},
["Cosmic Healing Potion"] = {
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
["Vantus Rune: Progenitor Defense System"] = {
359892,
359893,
},
["Column Collision"] = {
359899,
359900,
369387,
369388,
},
["Dust Blast"] = {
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
["Twin Beams"] = {
359947,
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
360017,
360181,
360189,
360386,
368033,
368063,
},
["Magically Regulated Automa Core"] = {
360073,
360074,
},
["Familiar Skies"] = {
360009,
366646,
},
["Cosmic Protoweave"] = {
360045,
},
["Infusion: Corpse Purification"] = {
360065,
360942,
360943,
},
["Chosen Identity"] = {
360022,
384590,
403617,
1253989,
1253991,
1253992,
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
["[DNT] Ping Summoned Bunny"] = {
360035,
},
["Ping Peligos"] = {
360036,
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
361471,
364982,
},
["Biting Cold [DNT]"] = {
360068,
},
["Carnage [DNT]"] = {
360071,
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
360116,
360309,
360310,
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
360124,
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
360147,
},
["Burden of Creation"] = {
360144,
},
["Bursting Dread"] = {
360212,
366474,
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
362601,
362622,
362623,
362932,
366027,
366708,
366714,
},
["Density Reversal"] = {
360424,
},
["Split Resolution"] = {
360256,
},
["Cosmic Overload"] = {
1239578,
1239579,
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
361518,
},
["Shaping"] = {
360227,
362005,
366628,
},
["Cosmic Bolt"] = {
470222,
},
["Winter Queen Leap"] = {
360231,
},
["Split Resolution Complete"] = {
360236,
},
["Unsettling Dreams"] = {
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
["Conflux Pylon"] = {
360266,
360278,
360297,
},
["[DNT] Defective"] = {
360267,
},
["Automa Overload"] = {
360268,
},
["Channeled Obliteration"] = {
360270,
360271,
360272,
},
["Rune of Damnation"] = {
360279,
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
["Set Floor Layout P1"] = {
360301,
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
360984,
},
["Unto Darkness"] = {
360319,
363275,
363276,
},
["Sequence Start"] = {
360321,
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
["Mount Speed Mod: Legendary Flying/Underwater Mount"] = {
360339,
},
["Sticky Mucus"] = {
362897,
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
["Ossein Ritual"] = {
360354,
},
["Energy Conversion"] = {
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
["Unholy Attunement"] = {
360373,
360379,
364540,
364541,
367290,
367874,
369078,
},
["WIDGET WORKSHOP Dummy Aura - (ADC)"] = {
360385,
},
["Mount Speed Mod: Epic Flying/Underwater Mount"] = {
360388,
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
},
["Falling Death"] = {
360406,
},
["Core Eject"] = {
360410,
360413,
},
["Infiltration of Dread"] = {
360417,
366490,
},
["[DNT] Skolex Beauty Stuff"] = {
360422,
},
["Unholy Ground"] = {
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
363172,
365157,
365158,
},
["Trigger Azeroth Visibility"] = {
360507,
},
["Protomesh Spikes"] = {
360509,
},
["Sudden Reveal"] = {
360513,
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
["Q4 Wave End Conversation [DNT]"] = {
360526,
},
["Cosmic Water"] = {
360527,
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
["Mark of the Shimmering Ardenmoth"] = {
360545,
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
},
["Field of Desiccation"] = {
360586,
360588,
360621,
360624,
360626,
},
["[DNT] Injured Wombat Conditioned Anim Visual"] = {
360594,
},
["Fragmented Materium"] = {
360595,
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
360687,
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
["Apprentice Slimemancer's Boots"] = {
360685,
},
["Influence of Domination"] = {
360689,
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
},
["[DNT] Void Zone - Player Control Aura"] = {
360701,
},
["Deathrift"] = {
360704,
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
["Unstable Infusion"] = {
360719,
360740,
},
["Spawn Hand"] = {
360729,
360774,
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
["[DNT] Conversation Delay"] = {
360768,
360769,
366851,
378923,
443806,
},
["Deathdrift Nova"] = {
360770,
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
362369,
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
362277,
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
},
["Beacon Lockout Aura A"] = {
360822,
},
["Summon Koh Shira [DNT]"] = {
360825,
},
["Cancel Dancing Shoes [DNT]"] = {
360833,
},
["Summon the Koh Jiro [DNT]"] = {
360834,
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
361067,
361299,
},
["Battle Frenzy"] = {
360857,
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
["Whirling Smash"] = {
360875,
},
["Imminent Destruction"] = {
370781,
459537,
},
["Material Reduction"] = {
360878,
},
["Ancient Defenses"] = {
360879,
},
["Halo of Creation"] = {
360891,
},
["Refracted Blast"] = {
360906,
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
["Glowing Moth"] = {
360937,
},
["7 Gold Runes Aura"] = {
360946,
},
["Reckless Assault"] = {
360947,
360948,
},
["Bestial Pact"] = {
360955,
},
["Staggering Barrage"] = {
360956,
360959,
360960,
361018,
364289,
367882,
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
["Q9 Conversation [DNT]"] = {
360997,
},
["Wave of Disintegration"] = {
361000,
},
["Fruit Remover"] = {
361005,
361006,
361007,
361008,
361009,
361046,
},
["Lobby Teleport"] = {
361013,
},
["Fruit Covered"] = {
361014,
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
["Game Over!"] = {
361054,
},
["Ride Accelerated Nematoad"] = {
361072,
361173,
},
["High Hop"] = {
361073,
},
["Summon Slug"] = {
412330,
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
["Memory: Free Will 01"] = {
361089,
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
361122,
},
["Sticky Tongue"] = {
361159,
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
["Roll Start-Roll-End"] = {
361153,
},
["[DNT] KC: Channel Rift"] = {
361154,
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
["Beholder Commander Periodic"] = {
361166,
},
["Beholder Commander Summon Demons"] = {
361167,
},
["Anims: FlyStrafing"] = {
361177,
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
361230,
},
["Punisher Mine"] = {
361231,
361232,
361236,
361257,
367998,
368001,
368002,
368004,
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
361265,
361267,
361269,
361328,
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
["Winter Queen Ledge Leap"] = {
361296,
370050,
},
["Consulted with Firim [DNT]"] = {
361297,
},
["Wild Stampede"] = {
361302,
361303,
361304,
361305,
366914,
366915,
367337,
367340,
367397,
367399,
},
["Web of Concealment"] = {
361306,
361307,
361308,
},
["Spider Commander Periodic"] = {
361314,
},
["Spider Commander Summon Demons"] = {
361315,
},
["Lightburst"] = {
361393,
361654,
1230609,
1230612,
1230640,
1237284,
1282897,
1284126,
1284176,
},
["Summon Legion Commander"] = {
361319,
},
["Summon Spider Commander"] = {
361321,
},
["Summon Beholder Commander"] = {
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
366353,
367172,
367262,
},
["Rigialic"] = {
366352,
367171,
367261,
},
["Alacrialic"] = {
366355,
367096,
367260,
},
["[DNT] Generic - Centaur - Falconeer Aura"] = {
361360,
},
["Obliteration Arc"] = {
361363,
361366,
361403,
361513,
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
["[DNT] Buff Console Locked - B"] = {
361391,
},
["Sacred Charge"] = {
361395,
361402,
361407,
361413,
1229246,
1229247,
},
["Mal'ganis Mirror Image"] = {
361397,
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
["[DNT] Fire Infused"] = {
361422,
},
["Creation"] = {
361424,
},
["[DNT] Blood Infused"] = {
361432,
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
["Mass Reambiguation"] = {
361455,
},
["Magic Fractal Channel to Oracle Bunny (DNT)"] = {
361457,
},
["Collapsing Quasar"] = {
361461,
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
370787,
1249779,
},
["Mass Disambiguation"] = {
361539,
},
["Summon Snail"] = {
367438,
},
["Targeting Relic"] = {
361542,
},
["Hydrolics Low to XHigh"] = {
361546,
},
["[DND] Pocopoc Sad"] = {
361554,
},
["Hydrolics XHigh to Low"] = {
361555,
},
["Acrid Spit"] = {
362853,
},
["Automa Marker Ping"] = {
361558,
},
["Cosmic Core"] = {
361559,
362770,
},
["Mawbolt"] = {
361563,
361564,
366180,
},
["[DNT] Die in Frost"] = {
361565,
},
["Hydrolics Medium to XHigh"] = {
361574,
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
["Charging Matrix"] = {
361599,
},
["Seismic Charge"] = {
361602,
368669,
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
["Lich Cosmetic"] = {
361615,
},
["Inevitable Dominion"] = {
361624,
361644,
361653,
},
["Ambystan Goop"] = {
361627,
},
["Carrying Mawsteel Shard"] = {
361631,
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
},
["[DNT] KCtP: Metal Fragment Thrown"] = {
361655,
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
362009,
362011,
365285,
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
["Your Reputation Precedes You"] = {
361711,
},
["[DNT] Wombat Color Transform"] = {
361713,
},
["[DNT] Stag Color Transform"] = {
361714,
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
361752,
362418,
362805,
363198,
363199,
363200,
363890,
367450,
},
["Friend of a Friend: Baroness Vashj"] = {
361758,
},
["Harmonic Communion"] = {
361759,
361763,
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
["Bastion's Blessing"] = {
361804,
},
["Venthyr's Alacrity"] = {
361807,
},
["Necrolord's Power"] = {
361810,
},
["Gift of the Creatii"] = {
364879,
},
["Cosmic Expulsion"] = {
361838,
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
["Protoform Forge"] = {
361856,
},
["[DNT] Shard FX"] = {
361858,
},
["[DNT] Spawn Random Wave"] = {
361859,
},
["[DNT] Inoculated"] = {
361865,
},
["Stinging Ward"] = {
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
361893,
},
["Q4 Wave 3 Death Conversation [DNT]"] = {
361887,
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
361915,
364996,
},
["Shattered Prism"] = {
368363,
368527,
368908,
},
["Perceptive Pocopoc"] = {
361926,
361927,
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
["[DNT] Scene - Ch7"] = {
361954,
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
406305,
406311,
406494,
407300,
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
362021,
},
["[DNT] Ping: Approach comment"] = {
362017,
362026,
362029,
362032,
1225488,
},
["Relentless Domination"] = {
362024,
362028,
362030,
364250,
364288,
364292,
367851,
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
["Bulwark of Will"] = {
362053,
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
["Memorize"] = {
362082,
362095,
362098,
362101,
},
["Slow While Casting"] = {
362087,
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
["Add Aura Stacks - Progenitor Power + 3 (DNT)"] = {
362111,
},
["Ephemeral Fragments"] = {
362118,
},
["Exploding Corpses"] = {
362123,
362127,
362128,
},
["Quaking Steps"] = {
362129,
362130,
362131,
369883,
393397,
},
["Animastorm"] = {
366233,
},
["Anima Shelter"] = {
364869,
364897,
},
["Corrupted Strikes"] = {
362136,
362184,
364190,
},
["Corrupted Wound"] = {
362137,
362138,
},
["Rending Spear"] = {
362139,
362150,
362188,
},
["Spiked Cleats"] = {
362141,
},
["Unquestioned Authority"] = {
362159,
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
["[DNT] Corpse Catcher Marker"] = {
362153,
},
["Barrage of Doubt"] = {
362156,
},
["Buddy System"] = {
362167,
},
["Expulsion Slam"] = {
362168,
362175,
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
},
["Relentless Misery"] = {
362192,
},
["Broken Through"] = {
362200,
},
["[DNT] Cancel Orbs"] = {
362203,
},
["The Singularity"] = {
363634,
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
["Cyphers Week 8"] = {
362290,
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
["JDP - Test - ScreenEffect"] = {
362311,
},
["[DNT] Enable Energize Orb Extra Button"] = {
362322,
},
["Empower Orb"] = {
362323,
},
["[DNT] KCtP: Orb Energized"] = {
362330,
},
["Geofused Strength"] = {
362333,
},
["Shard of Doubt"] = {
362339,
},
["Geometal Totem"] = {
362338,
},
["Suppression Conduit"] = {
362341,
},
["Pinning Weapon"] = {
362353,
},
["[DNT] Energized Orb A VFX"] = {
362356,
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
["Rain of Despair"] = {
362391,
362392,
362393,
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
362406,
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
["Flight (DNT)"] = {
362503,
362520,
362523,
},
["Domination's Grasp"] = {
362505,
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
["[DNT] Attuning"] = {
362563,
362564,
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
},
["Manifest Mote"] = {
362624,
},
["True Aura"] = {
362627,
364872,
364875,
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
["Add Aura Stacks - Progenitor Power + 12 (DNT)"] = {
362687,
},
["Wormhole Fragments"] = {
362693,
},
["Interdimensional Wormhole"] = {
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
["Interdimensional Wormhole A to B"] = {
362761,
363600,
},
["Soul Despawn Visual"] = {
362766,
413980,
},
["Maniacal Resolve"] = {
362780,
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
["Central Beam"] = {
362794,
},
["[DNT] Sand Disturbance"] = {
362796,
},
["Cosmic Radiation"] = {
1228367,
1232894,
1237776,
1260766,
1260777,
1260779,
1260781,
1260786,
1260814,
},
["Maw Blast"] = {
362804,
362807,
363486,
363519,
},
["Maw Blast Periodic (DNT)"] = {
362808,
},
["Poco-Snipe"] = {
362809,
363384,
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
["Fracturing Rift Blasts"] = {
362846,
363631,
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
["Crush of the Infinite"] = {
362984,
},
["Restorative Light"] = {
362990,
362991,
},
["[DND] Power Bar  - Aura - Supportive Coroutine"] = {
362996,
},
["Summon Orb [DNT]"] = {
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
363022,
},
["Shade Despawn Ceremony"] = {
363023,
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
["Cosmic Shift"] = {
363090,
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
431964,
431965,
436030,
436114,
446187,
449772,
449790,
449791,
450457,
453376,
453849,
454344,
455589,
},
["Nascence Attendant Ride Cancel (DNT)"] = {
363105,
},
["Genesis Supernova"] = {
363112,
},
["Kbato"] = {
363113,
363918,
},
["Primordial Exhaust"] = {
363119,
},
["Devourer Fissure"] = {
363122,
},
["Nuked"] = {
363131,
364945,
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
["Mechanism of Oblivion"] = {
363174,
},
["Call of Oblivion"] = {
363175,
},
["Maw Shade Emerge"] = {
363176,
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
["Constellar"] = {
363298,
363629,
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
368540,
368542,
368965,
},
["Wrangling"] = {
363307,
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
["Roped Bird [DNT]"] = {
363314,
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
["Autorecreation"] = {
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
363338,
},
["[DNT] Console 2 - Cypher No Longer Detected - Reopen Console"] = {
363342,
},
["Dapper Pocopoc"] = {
363346,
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
1230571,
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
363418,
363419,
363520,
363662,
364385,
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
364229,
368671,
},
["Fractal Energy"] = {
363415,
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
["Timeport to The Black Empire"] = {
363458,
},
["[DNT] Progenitor Energy Sensor"] = {
363462,
},
["Small Core"] = {
363467,
363468,
},
["Living Shadow"] = {
1221230,
},
["Dominated Core"] = {
363476,
363551,
363553,
},
["Gladiator's Resonator"] = {
363489,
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
["Sickle of the Lion"] = {
363830,
},
["Fiery Rush"] = {
383634,
},
["Interior Locus Arrangement"] = {
363509,
},
["Unstable Matter"] = {
363517,
365278,
366160,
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
["Cursed Creation"] = {
363525,
},
["Hate Slam"] = {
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
["Protoform Radiance"] = {
363537,
},
["Empowered Bulwark"] = {
363540,
363541,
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
["[DNT] Pretend Dead (Emerge Anim)"] = {
363559,
},
["Harvest Time"] = {
363885,
363887,
364173,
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
["Endless Rune Waltz"] = {
364197,
366008,
},
["Grudge Match"] = {
364668,
},
["Tornado Trigger"] = {
364234,
364235,
364238,
364556,
},
["Unstable Antimatter"] = {
363593,
365279,
},
["Console Activated"] = {
363605,
},
["Open Window: Explorer- Zip Line [DNT]"] = {
363606,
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
["Spawn Core - Unstable"] = {
363657,
363659,
367200,
},
["[DNT] Automa Nudged"] = {
363661,
},
["Interact (Summon Zip Line Bunny) [DNT]"] = {
363670,
},
["Fireheart"] = {
460942,
},
["Arcane Lucidity"] = {
363683,
363685,
},
["Slime Slam"] = {
363686,
363764,
464285,
464336,
},
["Drop Treasure [DNT]"] = {
363700,
},
["Patient Bufonid"] = {
365061,
},
["Prototype Leaper"] = {
365062,
},
["Dropped Treasure"] = {
363705,
},
["Russet Bufonid"] = {
365063,
},
["Tormented Design"] = {
363707,
363711,
363714,
},
["Sudden Storm"] = {
363716,
},
["Kill Credit: Turn In Chest"] = {
363721,
},
["Turn-In Treasure Chest [DNT]"] = {
363722,
},
["Looping Torment"] = {
363726,
},
["Linked Essence"] = {
363728,
365337,
365339,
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
["Primalist Amplifier - Storm"] = {
363781,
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
["[DNT] Reforging RP"] = {
363801,
},
["Bulging Root"] = {
363816,
365553,
372552,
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
["ride"] = {
363910,
},
["Pile On"] = {
363917,
366769,
},
["Summon Firim Taxi"] = {
363914,
},
["Primordial Power"] = {
1272937,
},
["[DND] Upgrades - Talent - Cooldown reduction"] = {
363929,
369456,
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
["[DNT] Orb of Transference"] = {
363946,
},
["Immortal Technique"] = {
364676,
},
["Avatar of Destruction"] = {
456975,
1245089,
},
["Persecution"] = {
363952,
366545,
366558,
},
["Sphere Jump 2"] = {
363956,
},
["Sphere Jump 3"] = {
363957,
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
364048,
1239797,
1250081,
1250091,
},
["Open Trapdoor"] = {
363969,
374055,
374056,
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
["Outburst"] = {
364010,
364641,
422964,
422970,
},
["Cancel Hole Light"] = {
364003,
},
["Seeing Red"] = {
364006,
386486,
},
["Hyperlight Reinforcements"] = {
364008,
364016,
364046,
364976,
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
369668,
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
["Spirit of the Elusive Mark"] = {
364088,
},
["Draven Stomp"] = {
364091,
368211,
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
["Printing"] = {
364109,
364110,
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
["Channel: Show-Off (Lava) [DNT]"] = {
364172,
},
["Channel: Show-Off (Earth) [DNT]"] = {
364177,
},
["Channel: Show-Off (Storm) [DNT]"] = {
364179,
376174,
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
364246,
},
["[DNT] Hold Basket"] = {
364258,
370796,
},
["On the Fly OnAbandon"] = {
364264,
377607,
},
["Sprouting Wave"] = {
364269,
364272,
364280,
364281,
364284,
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
364323,
},
["Channel: Carry Barrel (Barrel01) [DNT]"] = {
364324,
},
["Advanced Recombobulation"] = {
364328,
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
["[DNT] Domination Decay"] = {
364364,
364366,
364367,
},
["Sprouting Growth"] = {
364368,
},
["[DNT] Stabbed With Maw Weapons"] = {
364369,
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
["Cartel Mark"] = {
364426,
366183,
},
["Knowledge"] = {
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
["Hyperlight Flash"] = {
364429,
},
["Ping Self and Summons 2 [DNT]"] = {
364430,
},
["Ping Self and Summons 3 [DNT]"] = {
364431,
},
["Ping Self and Summons 4 [DNT]"] = {
364434,
},
["Ping Self and Summons 5 [DNT]"] = {
364435,
},
["Agitated"] = {
364439,
},
["Set Floor Layout P2"] = {
364441,
},
["Disarm Self (2 Sec)"] = {
364450,
},
["Zovaal's Versatile Vittles"] = {
364474,
364479,
364484,
},
["[DNT] Summon Mi"] = {
364486,
},
["Equilibrium"] = {
364489,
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
364520,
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
["Schematic Reintegration: Ambystan Darter"] = {
364524,
},
["Unmake"] = {
364525,
364582,
364583,
1252047,
1252054,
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
364615,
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
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 3"] = {
364636,
},
["Growing Hatred"] = {
364647,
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
["Channel: Lava Pool [DNT]"] = {
364671,
376070,
},
["Lava Orb"] = {
427365,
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
374084,
},
["Terror Jelly"] = {
364695,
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
364817,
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
364866,
},
["Fractured Core"] = {
364843,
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
["Dismiss Real Core Bot (DNT)"] = {
364862,
},
["West Poco Ping"] = {
364887,
},
["Illusory Assault"] = {
364890,
364891,
},
["Deciphering"] = {
364892,
366214,
366215,
385631,
417461,
424532,
439420,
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
["Ride Jiro Prime"] = {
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
365491,
},
["[DNT] Boss Emote - Jiro Will Not Leave"] = {
364973,
},
["[DNT] Mine Visuals"] = {
364980,
},
["[DND] Pocopoc Energy"] = {
364981,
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
["Test <DNT>"] = {
365003,
},
["Wicked Star"] = {
365017,
365992,
366674,
369280,
},
["Ephemeral Supernova"] = {
365018,
},
["Paralytic Goo"] = {
365225,
},
["Army of Deceit"] = {
365022,
365025,
365026,
},
["Chef Pocopoc"] = {
365023,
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
["Grim Reflections"] = {
365121,
365451,
},
["Commanding Stomp"] = {
365053,
},
["[DNT] Start KalirConvo"] = {
365054,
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
368672,
368673,
368674,
368676,
368814,
368815,
369168,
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
["Crippling Slime"] = {
365165,
},
["Check: Construction Done [DNT]"] = {
365160,
},
["Construction Table Aura [DNT]"] = {
365163,
},
["Cosmic Slam"] = {
365171,
},
["Befouled Barrier"] = {
365633,
},
["Warding Strikes"] = {
365176,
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
365413,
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
["RTC: Free Will Credit"] = {
365259,
},
["Improved Emerald Blossom"] = {
365262,
},
["Virulent Spores"] = {
365267,
},
["Humbling Strikes"] = {
365269,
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
["Crushing Prism"] = {
365294,
},
["[DNT] Throw Water"] = {
365296,
},
["Eliminate"] = {
1256709,
1257648,
},
["Elimination Protocol"] = {
365299,
365301,
410764,
},
["[DNT] Ping Oracle"] = {
365303,
},
["Phasic Wound"] = {
365309,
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
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 2"] = {
365335,
},
["IGC: Raszageth the Storm-Eater"] = {
365341,
369205,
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
},
["Wrath of the Storm-Eater"] = {
365374,
378755,
},
["Resizing Protocol"] = {
365376,
},
["Check if 65330 and 65337 completed to auto complete 64889  (DNT)"] = {
365380,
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
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 1"] = {
365402,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 2"] = {
365403,
},
["[DNT] KC: Grant Meet Credit"] = {
365405,
},
["Total Dominion"] = {
365418,
365444,
},
["Incarnation of Torment"] = {
365419,
},
["Ephemeral Exhaust"] = {
365422,
},
["Submerged Quake"] = {
365424,
365440,
365442,
365574,
},
["Consume Vitality"] = {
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
["Permanent Feign Death (Desaturate, Maw FX)"] = {
365443,
},
["Fire Tile Success Visual"] = {
365448,
},
["Harmonized Ephemera"] = {
365455,
},
["Ephemera Harmonizing Stone"] = {
365456,
},
["Wave of Hate"] = {
365458,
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
393760,
393763,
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
366358,
367092,
367259,
},
["Resonant Sticky Mucus"] = {
365523,
},
["Flexialic"] = {
366364,
367084,
367258,
},
["Focialic"] = {
366359,
367094,
367257,
},
["Velocialic"] = {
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
366351,
367099,
367255,
},
["Potentialic"] = {
366360,
367098,
367254,
},
["Constialic"] = {
366363,
367085,
367263,
},
["Healialic"] = {
366356,
367095,
367266,
},
["Toxicialic"] = {
366580,
367086,
367271,
},
["Deflectialic"] = {
365968,
367091,
},
["Absorptialic"] = {
366362,
367083,
},
["Reflectialic"] = {
366584,
367089,
},
["Extractialic"] = {
366354,
367097,
367267,
},
["Fortialic"] = {
366583,
367088,
367270,
},
["Robustialic"] = {
366137,
366585,
367090,
367272,
},
["Relialic"] = {
366357,
367093,
367173,
},
["Efficialic"] = {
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
365558,
365561,
365562,
365565,
365698,
},
["Grab Conversation"] = {
365567,
},
["Compelled Flurry"] = {
365569,
},
["Command - Context Text 1"] = {
365573,
},
["Neltharion's Command - Re-issue"] = {
365578,
365579,
},
["An Engraved Invitation"] = {
365587,
365588,
},
["Spawn Core - Achievement - Depleted Automa"] = {
365590,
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
365732,
},
["Restorative Surge"] = {
365616,
},
["[DNT] Beam Visual"] = {
365625,
},
["Cosmic Barrier"] = {
365626,
1246917,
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
365657,
365666,
},
["Power ON"] = {
365653,
365655,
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
},
["Cartel Overseers"] = {
365687,
365689,
365694,
365695,
365696,
365697,
},
["Dominated Hole Light"] = {
365702,
},
["Update Zone Auras and Phase Shift and Protected"] = {
365706,
},
["Explorer Glider"] = {
365710,
},
["Reflective Bulwark"] = {
365714,
365715,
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
365831,
},
["[DND] Enhancement: Deflection"] = {
365832,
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
["Reclamation"] = {
415364,
},
["Fabricate Armaments"] = {
365855,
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
["Veil Gateway Open to Mechagon Credit [DNT]"] = {
365878,
},
["Rejected Creations"] = {
365883,
},
["Generic - Earthquake Camera Shake (Small) - 4 sec - Only Seen By Caster"] = {
365885,
},
["Maw Expulsion"] = {
365888,
},
["Summon Automa Combatant"] = {
365892,
},
["Summon the Valkyr (DNT)"] = {
365900,
},
["Form Armaments"] = {
365911,
},
["Mawsworn Burst"] = {
365918,
},
["Shape Reality"] = {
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
["Rope Coil in Hand [DNT]"] = {
365959,
},
["Ephemeral Burst"] = {
368675,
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
},
["Terminal Mote"] = {
366012,
},
["Ephemeral Droplet"] = {
366015,
},
["Ephemeral Engine"] = {
366016,
},
["Tyranny"] = {
366017,
366018,
366019,
366022,
376888,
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
366059,
},
["Volatile Residue"] = {
366058,
366090,
},
["Complete Reconstruction"] = {
366062,
368917,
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
366118,
366119,
366120,
},
["Decrypted"] = {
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
["Peaceful Pocopoc"] = {
366157,
},
["Imprinted Safeguards"] = {
366159,
366229,
},
["Hardlight Barrier"] = {
366186,
},
["Erupting Slash"] = {
366187,
},
["Empowered Haste"] = {
366192,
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
["[DNT] Duplicate Squish"] = {
366218,
},
["[DNT] Crowd Scene in Crucible"] = {
366219,
},
["Summon Sayaad"] = {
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
463339,
463706,
465861,
1214241,
1233679,
1250945,
1269325,
1269333,
1301379,
1307625,
},
["[DNT] Ping Pocopoc"] = {
366230,
},
["Purify (Cast)"] = {
366235,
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
366278,
},
["Cataloger's Camera"] = {
366290,
372817,
385025,
385635,
386070,
386504,
400043,
403115,
404936,
406238,
420670,
420716,
420896,
444009,
448448,
1221734,
1248154,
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
["Bonus Aura (Accepts Override Points)"] = {
366306,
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
["Summon Devourer Portal"] = {
366331,
},
["Visuals (DNT)"] = {
366332,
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
},
["Searing Ablation"] = {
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
["Blood of Azeroth"] = {
366401,
366404,
},
["Surging Azerite"] = {
366410,
},
["Fusion Beam"] = {
366415,
},
["Cosmic Energy"] = {
366411,
451704,
},
["Paralytic Spew"] = {
366412,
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
["[DNT] Jiro Repair Tool"] = {
366429,
},
["Genesis Lathe"] = {
369786,
},
["Enveloped in Dread"] = {
366437,
366521,
},
["[DND] Enhancement: Avoidance"] = {
366440,
},
["Enveloping Dread"] = {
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
["Ancient Nova"] = {
366564,
366610,
366655,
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
["RTC: Dracthyr Intro - Alliance"] = {
366638,
},
["[DNT] Cancel Summon Poco"] = {
366644,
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
},
["Penguin Soul"] = {
366680,
},
["Catch"] = {
366681,
437581,
437653,
},
["[DNT] Ping Pocopoc Treasure"] = {
366688,
},
["Play Movie [DNT]"] = {
366690,
},
["Pocopoc's Aurelid"] = {
366702,
},
["Cosmetic - State Dead - Conditioned Vis"] = {
366705,
},
["Area Searched - Sound Only"] = {
366707,
},
["Pocobold"] = {
366711,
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
},
["[DNT] Architect's Barrier"] = {
366732,
},
["Pepepec"] = {
366734,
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
["[DNT] Jiro Channel Visual"] = {
366751,
},
["Ripped Secrets"] = {
366757,
366884,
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
366778,
369794,
},
["Tainted Azerite"] = {
366781,
},
["Hydrolics High to Medium (Destruction)"] = {
366785,
},
["[DNT] RP Chat Bubble on Taelia"] = {
366795,
},
["[DNT] Taelia/Bolvar RP Heard"] = {
366796,
},
["Empowering Beam"] = {
366797,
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
},
["Evoking Pattern"] = {
366828,
366829,
366830,
366832,
366922,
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
["Cervid Override"] = {
366843,
366844,
},
["Corrupting Source"] = {
366845,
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
["[DNT] Start Wave 5 Ping"] = {
366873,
},
["[DNT] Orb Charging"] = {
366875,
},
["Lovely Regal Pocopoc"] = {
366877,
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
["Xy'rath's Utility Web"] = {
366939,
366942,
366944,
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
["RP Chat Bubble on Tal-Inara"] = {
366961,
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
["[DNT] Clones Up"] = {
367018,
},
["[DNT] Cancel Clones Up"] = {
367019,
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
},
["Phase Barrier"] = {
367078,
},
["Seismic Tremors"] = {
367079,
367082,
367949,
368744,
368907,
368985,
368987,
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
["Random Falling Debris"] = {
367146,
},
["[DNT] Summon Treasure"] = {
367149,
367396,
367452,
1284711,
},
["[DNT] Full Scale"] = {
367153,
},
["Wind's Guidance: Thunder Lizard"] = {
367154,
},
["[DNT] Pollen Visual"] = {
367160,
},
["NPC Ancient Translocator Teleport Cosmetic"] = {
367164,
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
["JZB Test Mount"] = {
367190,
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
367203,
367204,
367205,
367207,
367208,
367209,
367210,
},
["Corrupting Strikes"] = {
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
367221,
},
["Bearing the Light"] = {
367223,
},
["Reverberating Torment"] = {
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
["Elegy of the Eternals"] = {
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
367276,
},
["Tainted Progenitor Relic"] = {
367277,
},
["Enfeebling Ephemera"] = {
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
["Sheep Soul"] = {
367295,
},
["Bat Soul"] = {
367296,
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
368937,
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
["Brilliantly Critical"] = {
367327,
},
["Shell Fling"] = {
367329,
},
["Singing Circle"] = {
367331,
},
["Positive Learning"] = {
367332,
367425,
},
["Pocket Protoforge"] = {
368723,
368726,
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
["Ride Orb (DNT)"] = {
367378,
},
["Wild Walkies"] = {
367385,
},
["Glyph of the Spectral Lupine"] = {
367387,
},
["Glyph of the Spectral Vulpine"] = {
367391,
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
["Sodiate Burns"] = {
367406,
},
["Unrepair Armor"] = {
367413,
368171,
368174,
368219,
},
["[DNT] Boss Emote - Controller Siphoning Power"] = {
367417,
},
["Channel: Push Water Current [DNT]"] = {
367419,
377530,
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
["Heads"] = {
367466,
},
["Tails"] = {
367467,
},
["Protector's Diffusion Implement"] = {
367471,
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
["[DNT] Cancel all Rune Auras"] = {
367550,
},
["Recalling"] = {
367551,
},
["[DNT] Complete Puzzle Tracking Quest"] = {
367552,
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
["Under Fire"] = {
367570,
},
["Genesis Bulwark"] = {
367573,
},
["Combatant Detects Player"] = {
367580,
367581,
},
["Ambient Decay"] = {
367584,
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
395965,
396174,
},
["Infurious Warboots of Impunity"] = {
371841,
},
["Shield of the Hearth"] = {
372032,
},
["Mirror Aura"] = {
367626,
},
["[DNT] Check for Senses Sync Already Up"] = {
367635,
},
["{DNT} Cancel Senses Sync Aura"] = {
367636,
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
367704,
},
["Flight Path Backup [DNT]"] = {
367677,
},
["Scaling"] = {
367678,
},
["Vombata's Headbutt"] = {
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
["Schematic Reintegration: Heartbond Lupine"] = {
367703,
},
["Crucible"] = {
367706,
},
["Frostfire Alloy"] = {
367712,
},
["Lupine's Slash"] = {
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
["Raptora's Wisdom"] = {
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
["Film"] = {
367749,
},
["[DNT] Invis"] = {
367757,
},
["[DNT] See Ball"] = {
367758,
},
["Cosmic Buffet"] = {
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
["Mirror Image Spawn (Ignore Phase Shift, Ghost Cosmetics)"] = {
367772,
},
["Cancel Lost Soul"] = {
367774,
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
["[DNT] Summon: Aethas"] = {
367806,
367845,
367856,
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
["Council Trash Room Cleared"] = {
367827,
367828,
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
["[DNT] On Abandon"] = {
373028,
374652,
396912,
1241510,
1241890,
1242099,
1244612,
1281380,
},
["Zereth Mortis Optional Reagent"] = {
367878,
},
["[DNT] Side 10 - Pt 1 - Ping Wave Controller"] = {
367899,
},
["Celestial Infusion"] = {
1241059,
},
["Restabilized Area (DNT)"] = {
367908,
},
["Resonant Rage"] = {
367910,
},
["Resonant Gossamer"] = {
367911,
},
["Resonant Carapace"] = {
367912,
},
["Resonant Mucus"] = {
367913,
},
["Resonant Regrowth"] = {
367914,
},
["Summon Decay"] = {
367919,
367920,
},
["Grim Eclipse"] = {
368645,
369294,
},
["Remnant's Despair"] = {
368690,
},
["Twisted Judgment"] = {
369046,
369067,
369071,
369097,
369163,
369165,
369183,
},
["[DNT] Frisson Fight"] = {
367956,
},
["Preservation"] = {
367959,
},
["[DNT] Trigger Berserk"] = {
367964,
},
["Untamed Verdure Treasure 01 [DNT]"] = {
367969,
},
["Prodigious Sands"] = {
367972,
},
["Override Security"] = {
367982,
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
},
["Punisher Mine Knockdown"] = {
368017,
},
["Kinetic Resonance"] = {
368024,
368062,
},
["Sundering Resonance"] = {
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
368030,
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
},
["Play RTC: Traitors! [DNT]"] = {
368102,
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
["Sticky Venom"] = {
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
},
["Defense Drone"] = {
368170,
},
["Examine Potion"] = {
368173,
},
["Defensive Sweep"] = {
368177,
},
["[DNT] Racing Bell"] = {
368179,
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
1218925,
},
["Summon Relics"] = {
368237,
368628,
369305,
},
["Shattered Debris"] = {
368246,
368247,
369803,
},
["[DNT] Ceremony"] = {
368252,
368266,
375610,
},
["[DNT] Cancel Ceremony"] = {
368254,
},
["Overdrive Core"] = {
368255,
},
["Eternity Overdrive"] = {
368257,
368529,
369266,
},
["Add Crown"] = {
368258,
},
["[DNT] Waiting for Ch 01 RP to end"] = {
368269,
},
["[DNT] Screechflight Egg Omni-Channeling"] = {
368271,
},
["Summon and Maintain Gnoll Monarch, Unmounted"] = {
368274,
},
["Binding Heals"] = {
368275,
},
["Bushel of Mysterious Fruit"] = {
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
["Toxic Trap"] = {
368286,
368287,
368296,
},
["Scalecommander Viridia Conversation"] = {
368293,
},
["Charged Sentry"] = {
368295,
},
["Summon Gnoll Monarch, Mounted"] = {
368303,
},
["Summon and Maintain Gnoll Monarch, Mounted"] = {
368304,
},
["Activate EGGSPLOSION"] = {
368309,
368311,
368795,
},
["[DNT] Cancel Q5 Convos"] = {
368310,
},
["[DNT] Mark Complete"] = {
368313,
430502,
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
["Geomental Regrowth"] = {
368342,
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
368352,
368353,
368354,
368358,
},
["Omega Detonation"] = {
368355,
368357,
368359,
368360,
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
["Restore Resources"] = {
368436,
368438,
},
["Cosmic Tides"] = {
368440,
368446,
368447,
368448,
368449,
},
["Ritual Infusion"] = {
368442,
},
["Guardian Bulwark"] = {
368457,
368458,
},
["Guardian Assault"] = {
368459,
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
368490,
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
["[DNT] Spell Ping - Lure Matriarch Conversation Over"] = {
368508,
},
["Prime Rage"] = {
368511,
},
["Stinger Flurry"] = {
368522,
},
["Thrall Destroy Vanguard"] = {
368533,
},
["Sylvanas Destroy Vanguard"] = {
368534,
},
["Uther Destroy Vanguard"] = {
368536,
},
["Bolvar Destroy Vanguard"] = {
368538,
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
["Dark Bombardment"] = {
368568,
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
["Grace of the First Ones"] = {
368622,
},
["[DNT] Kill Credit: Incense Placed"] = {
368625,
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
["Send Gnoll Monarch to Turn In"] = {
368680,
},
["Ephemera"] = {
368682,
368683,
369502,
},
["Boon of Divine Command"] = {
369185,
},
["Boon of Harvested Hope"] = {
368695,
368701,
},
["Boon of Assured Victory"] = {
369186,
369187,
369188,
},
["Boon of the End"] = {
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
1270547,
},
["Harmonic Alignment"] = {
368738,
},
["Melodic Alignment"] = {
368740,
},
["Resonance Cascade"] = {
368754,
368884,
},
["Containment Housing"] = {
368749,
368870,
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
["[DNT] Clear Auras on Transition"] = {
368817,
},
["Collapsing Mote"] = {
368818,
368819,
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
["Husk Transform"] = {
368895,
},
["[DNT] Periodic Shadowbolt"] = {
368898,
},
["[DNT] On Final Boss"] = {
368902,
},
["Thumper Charge"] = {
368906,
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
370131,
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
["Purging Flames"] = {
369022,
387867,
392670,
392673,
455334,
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
["Heat Engine"] = {
369026,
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
["Side Boss"] = {
369037,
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
369053,
},
["Hurl Stone"] = {
369055,
394948,
},
["Searing Clap"] = {
369061,
369062,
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
},
["Set Health (Random 40%-60%)"] = {
369109,
},
["Unstable Embers"] = {
369198,
408447,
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
["Aura Test [DNT]"] = {
369136,
},
["Convo Starter [DNT]"] = {
373622,
},
["[DND] Tracker"] = {
369150,
},
["Earthen Bulwark"] = {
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
["Transform Keeper"] = {
369179,
},
["Debug banner"] = {
369192,
},
["Dragonflight (Temp)"] = {
369195,
},
["Timeport to The Primalist Future"] = {
369203,
},
["Planetcracker Beam"] = {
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
["Trapped in Stone"] = {
369366,
},
["Anduin Kneel Pose [DNT]"] = {
369367,
},
["Leave Time Bubble"] = {
369369,
},
["Lingering Cloak of the Exile"] = {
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
},
["Incarn Tempest"] = {
369394,
},
["Channel: Lava Ball (With Pool) [DNT]"] = {
369395,
},
["Earthen Ward"] = {
375273,
375276,
},
["Weight of Responsibility"] = {
369402,
},
["Treasure Map: Ohn'ahran Plains"] = {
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
["Andante Taxi, Reset"] = {
369479,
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
["Conversation Aura: Talk/Point/Question/Showoff(FIRE) [DNT]"] = {
369612,
},
["Showoff(Fire)>Applaud [DNT]"] = {
369613,
1300545,
},
["Quaking Totem"] = {
369615,
369618,
369700,
382302,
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
["Master Medic"] = {
369672,
},
["Ricocheting Shield"] = {
369677,
},
["Molten Trail"] = {
369685,
369688,
369710,
385261,
400957,
400958,
456626,
458790,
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
457712,
},
["Talk>Exclamation [DNT]"] = {
457713,
},
["Conversation Aura: Talk/Question/Exclamation [DNT]"] = {
369706,
457704,
},
["Arcane Image: Furbolg [DNT]"] = {
369711,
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
["War Chant"] = {
369780,
},
["[DNT] Laura Training Timeline"] = {
369778,
},
["Obsidian Forge"] = {
371235,
},
["Obsidian Oathstone"] = {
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
["Versatile Longnet"] = {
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
369946,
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
["Grungir Escapes [DNT]"] = {
369926,
},
["Collapsing Boulder"] = {
369927,
400303,
401005,
1295202,
1298313,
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
["Shikaar Companion"] = {
370006,
},
["Reset Race"] = {
471915,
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
["Lapisagos Intro"] = {
370046,
370064,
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
370306,
},
["Sportsball Athlete"] = {
370095,
},
["Anchor Reposition"] = {
370103,
370107,
},
["Summon Kodethi"] = {
370111,
},
["Maintain Kodethi"] = {
370112,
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
["Wind Barrage"] = {
370140,
391299,
391300,
391301,
},
["Pluck Feathers"] = {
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
["[DNT] Throw Screechflight Necklace"] = {
370196,
},
["[DNT] Kill Credit - Screechflight Pendant Active"] = {
370197,
},
["Wind Wave"] = {
370198,
},
["[DNT] Re-Cast On Player - Screechflight Cursewive Disguise"] = {
370203,
},
["Placing Bones"] = {
370206,
370227,
374798,
},
["[DNT] Cancel Client Scene"] = {
370215,
377818,
377855,
377976,
},
["Combat Detector{DNT}"] = {
370220,
370221,
},
["Cosmetic Race Flag Overhead"] = {
370243,
370394,
},
["Failed Potion"] = {
370245,
370365,
371207,
371216,
371222,
},
["RP Scene 0001 Convo"] = {
370258,
471741,
471750,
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
["[DND] Cancel Zoom"] = {
370280,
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
["[DNT] Screechflight Butcher Swing"] = {
370351,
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
370405,
371247,
371248,
371249,
},
["[DNT] Hold Tuskarr Child"] = {
370379,
},
["Most NPCs Dead - Give Kill Credit"] = {
370381,
},
["Swoop Up"] = {
370388,
383870,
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
["Phial of Charged Isolation"] = {
371385,
},
["Quaking Earth"] = {
370467,
},
["Pillar"] = {
370470,
371053,
371154,
},
["Dig Up Treasure"] = {
370471,
},
["Magical Lockpicking"] = {
370474,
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
["Bubble Helm"] = {
370506,
},
["Sabellian"] = {
370509,
},
["Worldbreakers"] = {
370512,
},
["Arcane Lockpicking"] = {
370542,
370680,
370681,
},
["[DNT]Remove Lord Basilton's Aura"] = {
370549,
},
["Tip the Scales"] = {
408783,
408784,
408787,
408795,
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
["Living Earth Ward"] = {
370574,
},
["Elemental Presence"] = {
370584,
},
["Elune's Favored"] = {
370586,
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
["Arcane Image Illusion Effect [DNT]"] = {
370617,
},
["Cancel Remorseless Winter [DNT]"] = {
370619,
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
["Elemental Ward"] = {
370634,
},
["Thorny Bolt"] = {
370635,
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
370658,
370659,
373053,
422589,
},
["Infurious Mirror"] = {
370644,
},
["Lava Flow"] = {
416232,
426997,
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
371513,
371518,
371520,
},
["10.0 Alchemy Recipe Template (DNT)"] = {
370669,
},
["Potion Cauldron of Ultimate Power"] = {
371588,
371608,
371613,
},
["Cauldron of the Pooka"] = {
371711,
371712,
371713,
},
["[DNT] Screechflight Sauciere Disguise"] = {
370674,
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
["Sagacious Incense"] = {
371241,
},
["Exultant Incense"] = {
371463,
371499,
},
["Fervid Incense"] = {
371496,
},
["Illustrious Insight"] = {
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
["Jagged Strike"] = {
370742,
441294,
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
["Shimmering Focus"] = {
370792,
},
["[DNT] Apply Override Shimmering Focus"] = {
370793,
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
["Scintillation"] = {
370821,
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
},
["Empath"] = {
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
["Consume Keys"] = {
370884,
},
["Channel: Read Dragon Book (SitGround) [DNT]"] = {
370885,
},
["Emberflare"] = {
370887,
},
["Twin Guardian"] = {
370888,
370889,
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
["Cosmetic - Fish"] = {
370907,
370974,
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
433066,
},
["Start Fishing"] = {
371004,
},
["Splintering Shards"] = {
371005,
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
375865,
400751,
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
["Dunking Egg in Stew"] = {
371111,
371284,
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
["Despawn Earthen Pillar"] = {
371198,
},
["[DNT] Harpy Chef Hat - Visual"] = {
371217,
},
["Reconfiguration Emitter"] = {
372629,
},
["[DNT] Transfer"] = {
371227,
371229,
},
["Eight Legs of Fury"] = {
371230,
372497,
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
["[DNT] Harpy - Side 10 - Abandon Spell"] = {
371252,
},
["[DNT] Glider Down - Aura"] = {
371256,
},
["Renewing Breath"] = {
371257,
},
["Corrupting Rage (OLD DNT)"] = {
371259,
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
["Draconium Needle Set"] = {
371302,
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
["Armor Spikes"] = {
378994,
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
["Assuaged Elementals"] = {
371382,
},
["[DNT] Gorloc Shells - Blowing Conch"] = {
371389,
},
["Serevite Repair Hammer"] = {
371395,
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
["[DNT]Lord Basilton Guardian"] = {
371404,
},
["[DNT] Cancel Screechflight Disguise"] = {
371408,
396083,
},
["[DNT]Remove Basilton Summon Aura"] = {
371409,
},
["[DNT] Taxi Engine Flame VFX"] = {
371411,
},
["[DNT] Matriarch Summoned - Aura"] = {
371414,
},
["Prevent Jump"] = {
371418,
},
["Life-Giver's Flame"] = {
371426,
371445,
},
["Pumpkin Hat"] = {
371429,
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
["[DND] Attempt Survey"] = {
371478,
},
["Summon Water Crystal"] = {
371486,
},
["Numbing Cold"] = {
389434,
396088,
397494,
397495,
397496,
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
["Prepare Potion Cauldron of Ultimate Power"] = {
371535,
371606,
371611,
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
371990,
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
["Despawn Vine Locked Chest Bunny"] = {
371619,
},
["High Society Duck [DNT]"] = {
371620,
},
["luke test (DNT)"] = {
371623,
},
["Conductive Mark"] = {
371634,
375331,
376807,
391600,
392759,
395281,
395295,
397487,
},
["Channel: Decay to Target [DNT]"] = {
371632,
},
["ForceCast Summon"] = {
371639,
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
["Executed"] = {
371652,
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
1253619,
1254263,
1256698,
1256917,
},
["[DNT] Summon Tuskarr 1"] = {
371673,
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
371690,
371691,
},
["Searching Through Bag"] = {
371692,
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
["Hover Infusion"] = {
371704,
371705,
},
["Hallowed One"] = {
371780,
},
["[DNT] Convo 1"] = {
371719,
},
["Hold Bucket"] = {
371721,
},
["Supply Crate"] = {
371722,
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
["Ping Water Collector"] = {
371750,
},
["[DNT]Watery Essence"] = {
371752,
},
["Fel-Infused Veins"] = {
371755,
},
["Entropic Heart"] = {
371758,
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
373059,
378751,
391593,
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
371911,
},
["Despawn summoned units [DNT]"] = {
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
["Channel: MEGA Decay to Target [DNT]"] = {
371906,
},
["[DND] Dragonbane Keep Vista"] = {
371907,
},
["In Scenario Area Trigger [DNT]"] = {
371912,
},
["Conspire"] = {
371931,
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
372802,
},
["Living Fuse"] = {
403561,
403562,
},
["Burning Chain"] = {
371966,
374451,
},
["Slimewaves"] = {
371967,
371973,
372028,
372039,
},
["Throw Targeting Delay"] = {
371969,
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
["Wrapped in Webs"] = {
372044,
374104,
374503,
},
["Steel Barrage"] = {
372047,
372794,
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
["Blazing Rush"] = {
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
["To Orgrimmar"] = {
372131,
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
["Caught a Star 2"] = {
372214,
},
["Obsidian Plate"] = {
372221,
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
["Dragging Tuskarr (DNT)"] = {
372277,
372278,
},
["[DNT] Arrived"] = {
372285,
},
["Replicating Essence"] = {
372294,
372321,
372324,
372325,
372327,
372421,
},
["Conflagrant Battery"] = {
372296,
},
["Observe the Citadel"] = {
372300,
},
["[DNT]Kill Credit"] = {
372304,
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
401182,
401184,
},
["Rapid Retreat"] = {
401025,
},
["Mass Disintegration"] = {
372415,
411348,
411355,
},
["Exhausted Essence"] = {
372422,
},
["Accompanied by Zera"] = {
372444,
372446,
},
["Testing Scene"] = {
372447,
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
["Hand materials to Kuliqa [DNT]"] = {
372509,
},
["Kuliqa makes weapons [DNT]"] = {
372513,
},
["Call for Zera"] = {
372518,
},
["Dismiss Zera"] = {
372520,
372521,
},
["Time Lord"] = {
372527,
},
["Hideous Laughter"] = {
372529,
},
["Ruby Spear"] = {
373203,
},
["Dragonflight Scaling Aura"] = {
372534,
},
["[DNT] Sonava's Conversation Restarter"] = {
372537,
},
["Apex of Ice"] = {
395372,
},
["Summon Bronze Temple Crystal - Zera"] = {
372541,
},
["Scorching Fusillade"] = {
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
372562,
432152,
432153,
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
372576,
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
["The Primalist Future Survivor Gear"] = {
372586,
},
["Teleport Underwater (DNT)"] = {
372588,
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
382071,
},
["Chaotic Essence"] = {
372625,
372626,
372627,
372628,
372640,
385020,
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
["Cold Claws"] = {
372683,
373803,
},
["Primal Infusion"] = {
372693,
},
["Excavating Blast"] = {
372710,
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
1292220,
},
["Destroy Meat"] = {
372745,
},
["Strafing Run Target"] = {
372746,
406109,
},
["Teleport To Safe Loc [DNT]"] = {
372748,
},
["[DNT] Client B - Obsidian Citadel"] = {
372753,
372754,
},
["Post RTC Conversation [DNT]"] = {
372755,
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
["Equipped Item Pet Tracker"] = {
372785,
},
["Resonating Disc"] = {
372788,
},
["Uktulut Backwater - Force Reaction 1 [DNT]"] = {
372790,
},
["Knockback Big [DNT]"] = {
372792,
},
["Excavate"] = {
373497,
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
["Architectural Stabilization"] = {
372841,
},
["Frostbreath Arachnid"] = {
372842,
372843,
373336,
},
["Skittish"] = {
372849,
469903,
1235802,
},
["Chillstorm"] = {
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
["Ritual of Blazebinding"] = {
372864,
372865,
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
},
["Emerald Gardens Waygate Recharging [DND]"] = {
372905,
},
["Brackenhide Outskirts Waygate Recharging"] = {
372906,
},
["Torghast Template [DNT]"] = {
372907,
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
409899,
},
["[DNT]Lord Basilton Summon in Hay"] = {
372987,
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
["Mud Splat"] = {
373034,
},
["Awaken Whelps"] = {
374754,
375490,
385632,
1305839,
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
["Cancel Ipko Dropped [DNT]"] = {
373045,
},
["[DNT] Time Beam Ping"] = {
373047,
},
["[DNT] Timelings Spawn"] = {
373062,
},
["Kick Down Rope"] = {
373064,
},
["Despawn Rope"] = {
373070,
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
["Ebon Scales Plea"] = {
373135,
373138,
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
373183,
},
["Sandovren Freed Conversation"] = {
373182,
},
["[DNT] Lathos sacrifice"] = {
373186,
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
["Kill Credit: Primalist Portal"] = {
373211,
397433,
397434,
397435,
},
["Insidious Ire"] = {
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
453087,
},
["Summon Cinder Hound 1"] = {
373222,
373224,
},
["[DNT] Gnoll says Probably"] = {
373225,
},
["Alvi Cave Approach Trigger - Nori Poisoned"] = {
373237,
},
["Rule 3"] = {
373238,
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
["Draining Time Crystal"] = {
373261,
},
["Fated Potential"] = {
374653,
374654,
},
["Fated Destiny"] = {
374656,
374657,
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
373415,
373416,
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
["Summon Edress"] = {
373472,
},
["Summon Archivist Edress"] = {
373476,
},
["(DNT) RIVER RAPIDS RIDE: Override Spells"] = {
373480,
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
373538,
373539,
373624,
373625,
373870,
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
["Glacial Plume"] = {
384972,
384976,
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
},
["Tutaqan responds to help [DNT]"] = {
373584,
},
["Winds of the Isles"] = {
373586,
373596,
378392,
},
["Get Garrison Signet"] = {
373588,
},
["[DNT] Temporal Mote - Cosmetic"] = {
373590,
},
["[DNT] Temporal Mote Drained"] = {
373594,
},
["Withering Infection"] = {
373595,
396303,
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
["[DNT] Test - Upside Down Basilisk"] = {
373689,
464088,
},
["Blown Away!"] = {
373690,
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
},
["Dragonriding: Anim Replacements [DNT]"] = {
373750,
},
["Phase: Blacktalons Stealthed"] = {
373752,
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
},
["[DNT] Ward"] = {
373888,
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
["[DNT] Ping Scaleguard"] = {
373901,
},
["Frozen Path"] = {
373904,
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
374085,
},
["Ambush 1 Kill Credit"] = {
373938,
},
["Rotting Burst"] = {
373940,
},
["Rotburst Totem"] = {
373942,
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
387106,
396161,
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
391198,
},
["Searing Carnage"] = {
374024,
376972,
376973,
392149,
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
["Earthen Energy"] = {
374033,
397198,
397199,
},
["Meteor Axes"] = {
374036,
374038,
},
["Meteor Axe"] = {
374039,
374041,
375214,
},
["Nozdormu Transform"] = {
374040,
374042,
374044,
374046,
},
["Expulse"] = {
470259,
},
["[DNT] Scout 1 Kill Credit + Conversation"] = {
374047,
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
["[DNT] Add Aura Stacks - Time Power (10)"] = {
374077,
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
["Hanging [DNT]"] = {
374094,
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
["Intent to Break"] = {
374134,
387464,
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
["Carrying Infused Egg"] = {
374160,
},
["Ley-Line Sprout"] = {
374161,
},
["Channel: Drink Bottle (Reliquary) [DNT]"] = {
374168,
},
["Channel: Hold Lantern (Reliquary) (Undead Female Only) [DNT]"] = {
374171,
},
["Boulder Salvo"] = {
374175,
},
["Drop Infused Egg [DNT]"] = {
374177,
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
["Dropped Infused Egg"] = {
374195,
},
["Dragonriding: CustomSpell01 [DNT]"] = {
374198,
},
["Fly Kite (To Target) [DNT]"] = {
374199,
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
["Dragonriding: AdvFlyDownStart to AdvFlyDown (5s Max) [DNT]"] = {
374234,
},
["Channel: Wind from Target  [DNT]"] = {
374242,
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
["Unholy Momentum"] = {
374265,
},
["Gold Fever"] = {
374270,
},
["DNT] Hazard Tornado Wind Burst"] = {
374276,
},
["Improved Death Strike"] = {
374277,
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
["Overawe"] = {
374346,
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
1300618,
1300686,
1300698,
},
["Doomsday"] = {
375054,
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
},
["Arcane Leap"] = {
374403,
460312,
460322,
460323,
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
["10.0 Jewelcrafting - Recipe Template (DNT)"] = {
374436,
},
["Erupted Ground"] = {
374471,
},
["Grounding Chain"] = {
374482,
374487,
441399,
},
["Idol of the Life-Binder"] = {
376837,
},
["Idol of the Spell-Weaver"] = {
376836,
},
["Idol of the Dreamer"] = {
376835,
},
["Idol of the Earth-Warder"] = {
376666,
},
["Ring-Bound Hourglass"] = {
376308,
},
["Start: Boat Approach RP [DNT]"] = {
374513,
374515,
383044,
383045,
},
["Kill Credit: Shrub Pruned [DNT]"] = {
374520,
},
["Testing the Orb of Primal Stone"] = {
374524,
},
["[DNT] Channel the Earth Key Cancel"] = {
374527,
},
["[DNT] Cancel All Channeled Spells"] = {
374560,
},
["Explosive Brand"] = {
374567,
},
["Reignite"] = {
374573,
},
["Rune Mastery"] = {
374574,
374585,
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
["Pull Hard"] = {
374599,
1263586,
},
["[DNT]Titan Keeper 2 Stun"] = {
374602,
},
["[DNT]Remove Keeper 2 Aura"] = {
374603,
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
["Storm Break"] = {
374621,
374622,
},
["[DNT] Channel"] = {
374626,
1317998,
},
["Dragon Isles Prospecting"] = {
374627,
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
374693,
374694,
374696,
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
},
["Dragonriding: AdvFlyFlapUp [DNT]"] = {
374708,
},
["[DNT] Clear Fiery Focus"] = {
374712,
},
["Improved Heart Strike"] = {
374717,
},
["Consuming Stomp"] = {
374720,
374727,
374729,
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
["On Fail, Reset Player [DNT]"] = {
374750,
},
["[DNT] Fish Caught Aura"] = {
374752,
390889,
},
["Bronze Beam on Soil [DNT]"] = {
374757,
},
["Summon Soil Bunny [DNT]"] = {
374760,
},
["Beaver Setup [DNT]"] = {
374764,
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
["[DNT] RIVER RAPIDS RIDE: Boat Animation"] = {
374848,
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
["Beaver Missile"] = {
374882,
},
["Summon Merithra Vehicle"] = {
374891,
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
["[DNT]Reactivate Titan Lightball"] = {
374903,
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
["Harpoon Rope Length"] = {
374928,
1263677,
},
["Blazing Incarnation"] = {
374929,
374930,
374931,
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
["Forgestorm"] = {
374969,
375209,
375211,
375212,
375213,
375243,
375244,
375957,
375958,
377994,
377995,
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
["Breath of Death"] = {
374982,
375309,
375435,
375468,
375756,
386928,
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
376089,
376090,
376157,
},
["Impaled Furbolg Visual (DNT)"] = {
374997,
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
["Horn Toss"] = {
375058,
},
["End Event [DNT]"] = {
375062,
392062,
},
["Magma Lob"] = {
375064,
375068,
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
["Dragonrage"] = {
375087,
},
["Iggy"] = {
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
["Fang Adornments"] = {
375159,
},
["Toxified Armor Patch"] = {
375160,
},
["Reinforced Armor Kit"] = {
375164,
},
["Leather-Bound Drums"] = {
375168,
},
["Stonecrust Hide"] = {
375173,
},
["Mireslush Hide"] = {
375174,
},
["Earthshine Scales"] = {
375178,
},
["Frostbite Scales"] = {
375179,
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
["Flaring Cowl"] = {
375197,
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
["Send Event Credit Large"] = {
375225,
},
["[DNT] Close Rift"] = {
375239,
},
["Vend-O-Matic Mk. VI"] = {
375246,
},
["Lava Spray"] = {
375247,
},
["Essence of Decay"] = {
375259,
},
["Flame Materialize"] = {
375265,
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
},
["Kill Lost Lamb"] = {
375284,
},
["[DNT]Water Elemental Beam Aura Cancel"] = {
375288,
},
["[DNT] Summon Deep Wyrm"] = {
375294,
},
["Imbued Strike"] = {
375296,
375363,
},
["Earth-Warder's Vault Chain"] = {
375300,
375301,
375304,
375305,
393152,
},
["[DNT] Ping RP"] = {
375308,
375862,
},
["Picking"] = {
375310,
1260304,
},
["Fishing (Mechagon Pole + Azsuna Bobber) [DNT]"] = {
375314,
},
["[DNT] On Abandon, Reset"] = {
375315,
375334,
1220792,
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
376677,
},
["[DNT] Empty Energy"] = {
375328,
},
["Wind Channeling"] = {
375329,
},
["Time-Lost Duckling"] = {
375336,
},
["[DNT] Ping Rymek"] = {
375340,
},
["[DNT] Kill the Wind"] = {
375354,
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
["[DNT] Instant Transform"] = {
375367,
},
["Cosmetic - Invisibility - Naleidea Clone 4 Ready1H Breakable (Out of Combat)"] = {
375368,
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
["Coal Smoke"] = {
375380,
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
["[DNT] Spawn Lasher"] = {
375425,
},
["Breath of Life"] = {
375427,
375523,
375743,
386927,
},
["Awaken the Flames"] = {
375428,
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
["Summon Whimsey Cogtattler"] = {
375454,
375456,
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
["Tigari's Offering"] = {
375472,
},
["Somnius"] = {
375496,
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
["Impaled by Djaradin Spear [DNT]"] = {
375563,
},
["Slippery!"] = {
375572,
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
["Erratic Growth"] = {
375606,
},
["Heavy Blizzard"] = {
375599,
375621,
376671,
},
["Pallibrius"] = {
375600,
},
["Splinter"] = {
375605,
383455,
394000,
408551,
},
["Frozen Focus"] = {
375617,
},
["Egg Wagon Dies [DNT]"] = {
375623,
},
["Gain Egg Wagon Death Area Trigger [DNT]"] = {
375624,
},
["Flame Orbs"] = {
410542,
429875,
},
["[PH] Orb Spell"] = {
375635,
375640,
375641,
},
["Egg Wagon Death Ping [DNT]"] = {
375639,
},
["[PH] Brown Flowered Porcupine"] = {
375644,
},
["Floating Sands"] = {
375646,
},
["Wild Eruption"] = {
375647,
375652,
},
["Empowering Sands"] = {
375648,
375651,
},
["Static Jolt"] = {
471089,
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
["[DNT] Lukh visibility"] = {
375695,
},
["Player Condition Test Aura [DNT]"] = {
375696,
},
["Kurog Summons the Storm"] = {
375704,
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
393919,
},
["Apply Cauldron of Spices"] = {
375769,
375771,
375774,
},
["Scalebelly Mackerel Lure"] = {
375773,
},
["[DNT] Strafe Test"] = {
375775,
},
["Thousandbite Piranha Lure"] = {
375782,
},
["Font of Magic"] = {
375783,
408083,
411212,
},
["Temporal Dragonhead Lure"] = {
375786,
},
["Cerulean Spinefish Lure"] = {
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
["Sand Essence"] = {
375793,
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
["Djaradin Execute [DNT]"] = {
375826,
},
["Erupting Emergence"] = {
375830,
375847,
375848,
375850,
375851,
},
["Greatstaff of the Broodkeeper"] = {
380178,
380488,
},
["Carry Black Dragon Eggs [DNT]"] = {
375833,
},
["Execute Flavor Trigger [DNT]"] = {
375836,
},
["Blistering"] = {
1239200,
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
380180,
},
["[DNT] Generic Sound Squisher - Wind Silencer"] = {
375880,
},
["Plant Banner (Cast)"] = {
375885,
},
["[DNT] Throw Meat"] = {
375895,
375897,
},
["[DNT]Cancel Mara's Beam"] = {
375896,
},
["Save Scenario GUID"] = {
375906,
},
["Thundering"] = {
396363,
396402,
396428,
396429,
397359,
397398,
1250726,
},
["Treasure Map: Thaldraszus"] = {
387040,
},
["Little Ko Riding"] = {
375921,
},
["Removing Egg [DNT]"] = {
375925,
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
395426,
454668,
},
["Lava Trail [DNT]"] = {
375960,
},
["Vignette Sabertooth"] = {
375966,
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
["Rapid Incubation"] = {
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
["[DNT]Water Elemental Channel"] = {
376057,
},
["Conjured Windfiend"] = {
376064,
},
["Raven Transform [DNT]"] = {
376065,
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
["Toggle Prism"] = {
376172,
},
["Eternity Zone"] = {
376177,
376271,
376273,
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
377329,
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
376211,
},
["Just in Time"] = {
376204,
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
},
["Camp Antonidas Quest Aura [DND]"] = {
376232,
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
381781,
383415,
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
377893,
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
["Kill Credit: Fly to Obsidian Bulwark [DNT]"] = {
376338,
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
["RTC: Oathstone Activation"] = {
376352,
},
["Channel: Chain of Ice, Self [DNT]"] = {
376353,
},
["Cosmetic Lightning Beam"] = {
376358,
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
["Enveloping Earth"] = {
376430,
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
376476,
},
["Tiered Medallion Setting - No More Upgrades"] = {
376447,
},
["Raszageth vs Ebyssian Clean Up"] = {
376459,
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
393825,
},
["Infurious Binding of Gesticulation"] = {
387134,
},
["Infurious Legwraps of Possibility"] = {
387334,
},
["Azureweave Robe"] = {
376500,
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
["Wildercloth Bag"] = {
376528,
},
["Wildercloth Bandage"] = {
376530,
},
["Abrasive Polishing Cloth"] = {
376533,
},
["Blazing Embroidery Thread"] = {
376535,
},
["Vibrant Spellthread"] = {
376538,
},
["Temporal Spellthread"] = {
387302,
387303,
387306,
},
["Blue Silken Lining"] = {
387339,
396377,
},
["Bronzed Grip Wrappings"] = {
388069,
},
["Wildercloth Alchemist's Robe"] = {
376543,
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
["Wildercloth Enchanter's Hat"] = {
376549,
},
["Wildercloth Fishing Cap"] = {
376551,
},
["Wildercloth Gardening Hat"] = {
376553,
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
["Simply Stitched Reagent Bag"] = {
376560,
},
["Dragon Isles Unravelling"] = {
376562,
},
["Market Tent"] = {
376569,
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
384652,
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
376789,
377319,
377873,
378318,
391423,
391452,
393403,
},
["Gale Force Assault"] = {
376758,
},
["Wand of Negation"] = {
376762,
},
["Beginner Training"] = {
376764,
},
["Channel: Lavastorm [DNT]"] = {
376765,
},
["Lavastorm"] = {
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
["Summon Toddy (Aspects)"] = {
376816,
},
["Ping Toddy Entry (Aspects)"] = {
376820,
},
["Ping Toddy Starts Event"] = {
376821,
},
["Struck by Offering"] = {
376824,
},
["[DND] Summon Ice Block Test"] = {
376826,
},
["[DNT] Stage Two Visuals"] = {
376828,
},
["Burning [DNT]"] = {
376838,
1236495,
},
["Aerial Buffet"] = {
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
["Summon Gold Piles"] = {
376858,
},
["Abandon and Reset Personal Phase [DNT]"] = {
376859,
},
["Unstable Volley"] = {
377003,
},
["Static Spear"] = {
376864,
376865,
403404,
},
["[DNT]Tyrannikus Podlings Attacking"] = {
376867,
},
["Eagle's Focus"] = {
376870,
},
["Ruby Essence Burst"] = {
376872,
},
["Removing Treasure"] = {
376883,
},
["Ping - Earth Warden's Vault"] = {
376886,
398084,
},
["Crackling Upheaval"] = {
376892,
376894,
},
["Earth - Warder's Vault chain"] = {
376895,
},
["[DND] Fire Beam"] = {
376917,
},
["Elemental Lock"] = {
376923,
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
["Find Magic Item"] = {
376936,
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
376967,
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
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 02 Visual"] = {
377032,
},
["Deadly Impalement"] = {
377033,
377040,
},
["10.0 Dungeon - Azure Vaults - Boss 2 - Draconic Illusion Rune 03 Visual"] = {
377037,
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
["[DNT]Lasher Submerge/Emerge/Attack/Submerge Cosmetic"] = {
377052,
},
["Seal of Reprisal"] = {
377053,
1302139,
},
["Resonating Annihilation"] = {
380151,
380152,
380153,
},
["Graviton Launch"] = {
377058,
},
["Primalist Attack (DNT)"] = {
377064,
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
["Frigid Executioner"] = {
377073,
377074,
},
["Cold-Blooded Rage"] = {
377083,
},
["Rush of Vitality"] = {
377086,
},
["Holding a Shoe [DNT]"] = {
377089,
},
["Horizon Strider's Swiftness"] = {
377090,
377143,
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
377168,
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
["[DNT] Toss Book"] = {
377156,
1271053,
1271054,
1271070,
1271071,
},
["Khadgar Air Defense (DNT)"] = {
377342,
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
379004,
},
["[DNT] Thal - Ch 4 - Q04 - OnAccept Event"] = {
377203,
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
},
["Hornswog Eating Sunglasses [DNT]"] = {
377227,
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
377250,
},
["[DND] Air Beam"] = {
377247,
},
["Time Slowed"] = {
377267,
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
["Ohn'ahra Captured Visual Effects [DNT]"] = {
377282,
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
},
["Carrying Sassa"] = {
377350,
},
["Piercing Chill"] = {
377351,
377359,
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
["Raging Screech"] = {
377389,
1276632,
},
["Offering in Mouth"] = {
377391,
},
["[DNT] Play RTC: Centaur Caravan 1"] = {
377393,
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
["Bronze Timelock Unlock"] = {
377404,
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
["[DNT]10_Thal_PLACEHOLDER_MainCh4LostInTime_JSS"] = {
377418,
},
["Fearsome Snarl"] = {
377421,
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
["Ping Summons  - Everyone in Position (DNT)"] = {
377437,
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
397331,
397335,
397347,
397348,
397349,
397350,
397351,
397352,
397353,
},
["Storm-Eater's Boon"] = {
382091,
},
["Rumbling Ruby"] = {
382095,
382096,
},
["Elemental Stance: Earth"] = {
377458,
},
["Manic Grieftorch"] = {
382256,
382257,
396434,
},
["Desperate Invocation"] = {
382417,
395715,
},
["Spiteful Storm"] = {
396679,
},
["Eye Rake"] = {
377478,
},
["Storm Corruption"] = {
377480,
377487,
400367,
400368,
},
["Kodethi/Dervishian Intro Conversation"] = {
377481,
},
["Winds of the Isles Unlock"] = {
377485,
378099,
},
["Time Blade"] = {
377486,
},
["Enmrgl"] = {
377502,
},
["Dream Projection"] = {
377543,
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
1253511,
},
["Thick Hides"] = {
377525,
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
458497,
},
["Time Eruption"] = {
377565,
},
["Shooting Gallery Vehicle"] = {
377564,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cheer [DNT]"] = {
377567,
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
["[DNT] Ley Line Kill Credit"] = {
377622,
},
["Berserk: Unchecked Aggression"] = {
377623,
},
["Leeching Strike"] = {
377629,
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
377639,
},
["Shattering Bone"] = {
377640,
},
["Disintegration Halo TEST"] = {
377643,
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
393898,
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
["Cosmetic - Stuck in a Trap"] = {
377681,
},
["Reading Tablets"] = {
377687,
},
["Recycled Crawler Mine"] = {
377689,
377701,
},
["All Gas, No Brakes"] = {
377696,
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
["Scalecommander Viridia Departure"] = {
377768,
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
["Perplexing Vision"] = {
377782,
},
["Feed Wild Bushfruit"] = {
377783,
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
},
["Knockdown + Event (DNT)"] = {
377803,
},
["[DNT] AI Cast: 10Z1-WQ09"] = {
377815,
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
},
["Expel Intruders"] = {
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
["Play Aggro Audio [DNT]"] = {
377958,
},
["Gulchak Move to Location Ping"] = {
377959,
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
["Drop Injured Kit"] = {
377992,
},
["Deadly Winds"] = {
378003,
378103,
},
["Generosity"] = {
378006,
378008,
378009,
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
["Crushing Atmosphere"] = {
378095,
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
},
["Tarasek carrying boxes"] = {
378114,
},
["[DNT] Mucklings Arise - 2 - Summon"] = {
378119,
},
["Rallied to Victory"] = {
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
["Stolen Rocket Hop"] = {
383614,
383653,
383654,
383657,
383658,
},
["Scattering Grain"] = {
378194,
},
["Making a Gift Bonus Reward Q2 [DNT]"] = {
378195,
},
["Golden Hour"] = {
378196,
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
},
["Ch2Q1 Staff Received"] = {
378224,
},
["Elder Spirit's Aid"] = {
378228,
},
["Catering Test (DNT)"] = {
378227,
},
["Dathea autoattack SpellVisualKit"] = {
378231,
},
["Basran's Tenacity"] = {
378238,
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
["Luring Proto-dragon"] = {
378254,
378303,
378304,
378305,
},
["Spiteful Gaze"] = {
378262,
421974,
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
["Sticky Lick"] = {
378307,
378309,
381908,
},
["[DNT] Summon Magma Rock"] = {
378313,
378389,
},
["Dragonrider's Initiative"] = {
378409,
388673,
389959,
396957,
},
["Coated in Slime"] = {
410190,
410193,
462249,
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
},
["Inside Thomas's Vista [DNT]"] = {
378455,
},
["Nullifying Shroud"] = {
383610,
383618,
},
["[DNT] Eruption - Targetting"] = {
378598,
},
["Heavy Whiteout"] = {
378746,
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
["Inundate"] = {
378776,
378777,
},
["Feverish Slash"] = {
378780,
378781,
},
["Storm Strike"] = {
378792,
396844,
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
["Explosive Concoction"] = {
378824,
378827,
},
["Elemental Eye"] = {
378830,
},
["Sever Magic"] = {
378832,
},
["Emerald Presence"] = {
378837,
},
["Inferno's Blessing"] = {
378841,
},
["Focused Enmity"] = {
378845,
},
["Coldthirst"] = {
378848,
},
["Arcane Salvo"] = {
1272965,
},
["Exit War Creche"] = {
378852,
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
["Summon Zephyr Guardian"] = {
378926,
},
["Lucid Dreaming"] = {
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
["Dracthyr Starting Experience - Stormwind Gate Scene [DNT]"] = {
378975,
},
["Main Console Barrier"] = {
378976,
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
["Freezing Barrier"] = {
379052,
381591,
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
["Ruins of Karnthar Anomaly Whimsical"] = {
379398,
},
["Watcher Log Interact Credit"] = {
379400,
},
["Throw Lava"] = {
379406,
379408,
381329,
394970,
394971,
394972,
},
["Decaying Fog"] = {
379409,
},
["Summon Volatile Infuser"] = {
379412,
396000,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) + Speed Aura [DNT]"] = {
379415,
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
1311516,
1311521,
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
["Residual Gusts"] = {
380016,
385346,
},
["Hall of Aspects Toddy"] = {
380149,
},
["Blue Dragon Battle (DNT)"] = {
380150,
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
["Summon Lunker (Lava)"] = {
380169,
},
["Crusader's Resolve"] = {
380188,
},
["Feasting Wyrm"] = {
380482,
},
["Rock Blast"] = {
1229341,
1230480,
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
["[DNT] MAD WITH TREASURE!!! - Periodic"] = {
381245,
},
["[DNT] Necromancer Cosmetic Aura"] = {
381247,
},
["Electric Scales"] = {
389202,
1251538,
},
["[DND] Call for Boss"] = {
381252,
},
["Awakened Earth"] = {
397779,
},
["I'm a Template Character"] = {
381259,
},
["Charge Location 001"] = {
381261,
},
["Charge Location 000"] = {
381263,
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
["Rampant Energy"] = {
381302,
384406,
397367,
},
["Giant Punch Knockback"] = {
381303,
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
["Cancel Aura (DNT)"] = {
381374,
456482,
456672,
456888,
456949,
463809,
1239737,
},
["Gossip conversation [DNT]"] = {
381390,
},
["Training Dummy Aura C [DNT]"] = {
381409,
},
["Hoard of Draconic Delicacies"] = {
383141,
},
["Scanner Beam SPELL TRIGGER"] = {
381421,
},
["Generic Target Visual [DNT]"] = {
444832,
458405,
1262684,
},
["Breath Fire [DNT]"] = {
381425,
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
["10.0 Explorers - Ch1Q3 - No Quest to Give - Ping Naleidea to Leave"] = {
381457,
},
["Create Yusa's Hearty Stew Recipe (DNT)"] = {
381459,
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
383007,
},
["Unlearn All Dragonriding"] = {
381500,
},
["Learn Dragonriding"] = {
381506,
381569,
381571,
},
["Stormslam"] = {
381512,
381514,
},
["[DNT] Summon Spellwrought Snowman"] = {
381527,
381544,
},
["Kill Credit - Thomas Softheart [DNT]"] = {
381532,
},
["Heavy Impacts"] = {
381535,
381548,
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
["Rip Magic"] = {
381582,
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
["[DNT] Enable Ult"] = {
381594,
},
["Inferno Spit"] = {
1309548,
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
["Inner Radiance"] = {
381644,
386405,
},
["Chaotic State"] = {
381645,
},
["[DND] Elemental Artifact"] = {
381646,
381762,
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
381663,
},
["Amplifying Poison"] = {
381664,
},
["Cosmetic - Holding a Large Stick"] = {
381665,
},
["Focused Insight"] = {
381666,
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
381701,
384331,
396075,
},
["Unstable Gusts"] = {
381688,
381980,
388557,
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
["Earth to Fire Jump Pad Beam"] = {
381702,
},
["10.0 Explorers - Ch1Q5 - Ping Naleidea to Leave"] = {
381703,
},
["Cosmetic - Sleep Zzz - Very Small Zs"] = {
381710,
},
["Scare Swoglets"] = {
381711,
},
["Eject Swogglets"] = {
381713,
},
["Cool Hat"] = {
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
["[DNT] Summon Rift - 2a - Raptor"] = {
381739,
},
["[DNT] Summon Rift - 4a - Murloc"] = {
381744,
},
["Primordial Bond"] = {
1279819,
},
["Spoils of Neltharus"] = {
381954,
381955,
381956,
381957,
},
["Fortitude of the Kalu'ak"] = {
381769,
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
["Ruined Wagon [DNT]"] = {
381896,
},
["Blaster Ping (DNT)"] = {
381897,
},
["Happy!"] = {
381899,
},
["[DNT] Rira Energy Controller"] = {
381910,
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
},
["Quaking Cavern [DNT]"] = {
382004,
},
["Cave In [DNT]"] = {
382006,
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
["Festering Splinter"] = {
385838,
},
["Geyser Knock Up"] = {
382115,
},
["Idol of Pure Decay"] = {
388606,
},
["[DNT] The Duck's Hat"] = {
382117,
},
["Frenzying Signoll Flare"] = {
395874,
395875,
},
["Elusive Creature Bait"] = {
383132,
},
["Cancel Knockback"] = {
382138,
},
["Egg Sparkles [DNT]"] = {
382158,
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
1230093,
},
["Critter Feast Spawn"] = {
382180,
},
["Impending Gloom"] = {
382182,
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
["Dummy aura - argali clone applies aura that is despawn timer, 10 sec [DNT]"] = {
382263,
},
["Temporal Theft"] = {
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
382963,
},
["Ancestral Awakening"] = {
382309,
},
["Fisher Photo Eligibility [DNT]"] = {
382313,
382314,
},
["Improved Earthliving Weapon"] = {
382315,
},
["Primal Deconstruction Charge"] = {
386507,
},
["Projectile Propulsion Pinion"] = {
385939,
385942,
386127,
386136,
},
["High Intensity Thermal Scanner"] = {
386156,
386157,
386158,
386159,
},
["S.A.V.I.O.R."] = {
385817,
385819,
385820,
394109,
394114,
},
["Creature Combustion Canister"] = {
386768,
386771,
386776,
386790,
386792,
},
["D.U.C.K.O.Y."] = {
386273,
386313,
},
["Sticky Warp Grenade"] = {
384535,
384536,
384537,
386551,
},
["Gravitational Displacer"] = {
384496,
384501,
384516,
384519,
},
["Assorted Safety Fuses"] = {
382345,
},
["Magazine of Healing Darts"] = {
385347,
},
["EZ-Thro Gravitational Displacer"] = {
386584,
386587,
386589,
},
["Endless Stack of Needles"] = {
386324,
386365,
386367,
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
["Gyroscopic Kaleidoscope"] = {
385765,
385860,
385885,
385886,
385891,
385892,
},
["Conversation Aura: Talk/Point/Roarr [DNT]"] = {
382409,
},
["Black Dragon Ghost Cosmetic [DNT]"] = {
382420,
},
["Grudge"] = {
382428,
388550,
},
["Ruby Harpoon"] = {
382429,
},
["Sanctification"] = {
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
["Rotchant"] = {
382444,
},
["[DNT] Launch Boulder"] = {
382451,
},
["[DNT] Warn Flyer"] = {
382453,
},
["[DNT] Tuskarr Kite Master"] = {
382456,
},
["[DNT] Olias Finish Ritual"] = {
382457,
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
["10.0 Quest - Plains - Toy - Rock of Appreciation - Summon - Feast of Appreciation - Feast"] = {
382475,
},
["Nibbling"] = {
382477,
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
["Furious Blows"] = {
382529,
390354,
},
["[DNT] Scaps Pot Stuck on Head"] = {
382531,
},
["Vehicle Defense (DNT)"] = {
382535,
},
["[DNT] Ooze Explosion"] = {
382540,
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
["Sad Kits [DNT]"] = {
382562,
},
["Bugstorm"] = {
382570,
382572,
},
["Blessing of Tyr"] = {
382573,
382578,
},
["Blink Shot"] = {
382598,
384287,
},
["Summons Wind Eagles (DNT)"] = {
382603,
},
["Spirit touched"] = {
382605,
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
386023,
386035,
392151,
},
["Storm Sphere (DNT)"] = {
382672,
382675,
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
["World RP Cancel Aura"] = {
382706,
},
["Deck: On Cooldown"] = {
382716,
},
["10.0 Summon Invisible Waypoint on Self"] = {
382718,
},
["[DNT] Call for help"] = {
382722,
},
["Brain Freeze!"] = {
382730,
},
["Dragon Fruit Energy"] = {
382733,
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
},
["Accumulative Shielding"] = {
382800,
},
["Signal Flare (Red Dragon) [DNT]"] = {
382804,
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
382887,
},
["Delighted!"] = {
382885,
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
["Defense Cleanup (DNT)"] = {
382914,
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
["Kill Credit: Infirmary Firmed [DNT]"] = {
383006,
},
["Elemental Orbit"] = {
383010,
},
["Creation Core"] = {
383012,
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
["Warning: Sendrax Despawned [DNT]"] = {
383028,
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
["Construction Window: Growing Hoard of Draconic Delicacies"] = {
383064,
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
["Play RTC: Alexstrasza Meet [DNT]"] = {
383074,
},
["[DND] Summon Area Trigger Bunny 01"] = {
383080,
},
["Barbaric Training"] = {
383082,
},
["Break Prison"] = {
383083,
},
["[DND] Quest Complete"] = {
383085,
},
["Aileron Seamoth Lure"] = {
383090,
},
["[DND] Summon Mover"] = {
383091,
},
["Arcane Warding"] = {
383092,
},
["Islefin Dorado Lure"] = {
383094,
},
["[DNT] Decay Beam"] = {
383100,
387882,
1315973,
1315999,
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
["Completed Hoard of Draconic Delicacies"] = {
383146,
},
["Decay Infusion"] = {
383147,
383156,
383161,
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
383218,
387598,
},
["[DND] Area Trigger Triggered Spell"] = {
383167,
},
["Azure Amplification"] = {
383168,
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
421597,
421606,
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
["Reckless Dragonrider Rider"] = {
383326,
},
["On Transport"] = {
383330,
},
["Inner Grace"] = {
383334,
383335,
},
["Valor in Victory"] = {
383338,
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
["Waking Shores"] = {
383382,
455269,
},
["Rotting Surge"] = {
383385,
383390,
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
},
["Crystal Collector Connection"] = {
383431,
},
["Sealing Flames"] = {
383432,
383433,
383435,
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
["Static Shackles"] = {
383477,
},
["Wild Truffle"] = {
383480,
383487,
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
383500,
383505,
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
["[DNT] Time Pull Complete - West"] = {
383514,
},
["[DNT] Crystal Beam - West - 2 - UI Override Button"] = {
383518,
},
["Chirping Rune"] = {
385581,
385582,
385583,
396142,
396143,
396144,
},
["Antler Strike Tree (DNT)"] = {
383537,
},
["Dracthyr Wings Close R ONLY [DNT]"] = {
383553,
},
["Dracthyr Wings Close L ONLY [DNT]"] = {
383559,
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
["Contract: Artisan's Consortium"] = {
454928,
454929,
454930,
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
400903,
404338,
436178,
449068,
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
384544,
385178,
},
["Summon Artisan's Consortium Courier"] = {
383747,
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
["Bitter Immunity"] = {
383762,
},
["Stay a While - Player (Reverse Cast) [DNT]"] = {
383763,
},
["Bear Eat Corpse - Blood Spatter (DNT)"] = {
383769,
},
["S.E.L.F.I.E."] = {
383771,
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
["[DNT] Focusing"] = {
383784,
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
["Blazebound Barrier"] = {
1308636,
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
["Dreamwalking"] = {
383816,
414271,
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
["Taivan Cooldown"] = {
383847,
},
["Frenzied Enrage"] = {
383848,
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
},
["Initial Health"] = {
383861,
},
["Summon Droplet"] = {
383864,
},
["Boundless Judgment"] = {
383876,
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
["Merithra's Watch to Shady Sanctuary Taxi Down"] = {
383930,
},
["Earth-Warden's Forge"] = {
383932,
},
["Shady Sanctuary to Merithra's Watch Up"] = {
383937,
},
["Healing Torchlight"] = {
383939,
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
386708,
386709,
386711,
386712,
386713,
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
},
["Hoof Punch"] = {
383976,
},
["Arcane Tempo"] = {
383980,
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
["Summon Peppers [DNT]"] = {
384008,
},
["Raw Zandali Chilis"] = {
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
["Channel: Tinker Titan Orb [DNT]"] = {
384023,
},
["Wildfeather's Water Splash"] = {
384025,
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
384061,
384735,
385021,
},
["Core Fragmentation"] = {
384054,
384096,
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
["Crystal Smash"] = {
1251532,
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
384119,
384122,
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
["[DNT] Detect Scorchling"] = {
384127,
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
384177,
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
["[DNT] Channel Staff"] = {
384190,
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
["[DNT] Dead - Resurrect Aura"] = {
384283,
434445,
},
["[DNT] Arcane Stack Aura"] = {
384288,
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
["Fish out of Water Instakill"] = {
384330,
},
["No NPC Damage Below Override Points% - Test (ERR)"] = {
384335,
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
["Standing + Fishing"] = {
384458,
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
384560,
},
["Cuddle"] = {
384533,
397575,
},
["Feed Kilpi"] = {
384538,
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
384598,
384605,
},
["Anti-Magic Bomb"] = {
384595,
384596,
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
["Ornate Dragon Statue"] = {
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
384647,
},
["Petting the whelpling"] = {
384627,
},
["Alpha's Command"] = {
384629,
},
["Trampling Hooves Speed Zone"] = {
384639,
},
["Decay Mist"] = {
384659,
},
["Crippling Force"] = {
384660,
384677,
},
["Granyth's Enduring Scale"] = {
434270,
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
384697,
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
["Summon Thunder Caller"] = {
384757,
},
["[DNT] Mirror Image"] = {
384762,
427424,
1217313,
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
["Seal of Charity"] = {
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
["Fish Slap!"] = {
384853,
384854,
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
["Stormsurge Totem"] = {
384881,
384888,
386427,
},
["Stormsurge Lightning"] = {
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
["Convincingly Realistic Jumper Cables"] = {
447366,
},
["Gallop Shot"] = {
384896,
384898,
384900,
},
["Seal of Mercy"] = {
384897,
},
["Bone Bolt Volley"] = {
384899,
},
["Create Book [DNT]"] = {
384912,
404486,
},
["Recompense"] = {
395081,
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
395247,
395249,
},
["[DNT] Attach Rope to Hornswog"] = {
384959,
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
["Good Soup"] = {
384998,
},
["Resolve Tested"] = {
385002,
},
["Infused With Earth"] = {
385004,
},
["Near Garden Water [DNT]"] = {
385018,
},
["Foul Bite"] = {
385024,
},
["Mechanical Speed"] = {
385030,
},
["Azure Empowerment"] = {
385035,
},
["Aura Barrier (DNT)"] = {
385040,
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
["Frost to Earth Jump Charge"] = {
385066,
},
["Earth to Frost Jump Charge"] = {
385067,
},
["Tending the whelping"] = {
385070,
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
["Arcane Air Area Trigger (DNT)"] = {
385132,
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
},
["Maintain Burning Skies"] = {
385152,
},
["Maintain Twisting Nether"] = {
385162,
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
["Holding Tea Set"] = {
385184,
1232522,
},
["Stink Breath"] = {
385186,
388060,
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
["[DNT] Trigger Lava Beam"] = {
385224,
385287,
385288,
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
["Charged Assault"] = {
385263,
},
["[DNT] Lava Beam Counter"] = {
385268,
385278,
385279,
},
["Air Crescendo Stun"] = {
385269,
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
458040,
},
["Magical Snow Sled"] = {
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
["Pitch Dragonscale Expedition's Expedition Tent"] = {
385333,
},
["Stealth Trigger (DNT)"] = {
385334,
},
["Arcane Stealth"] = {
385335,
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
},
["Crystal Titan Ping"] = {
385357,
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
["Blessing Override"] = {
385369,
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
393441,
393448,
403586,
460162,
1244365,
1251164,
},
["Time Skip"] = {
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
["Summon Khansguard 1"] = {
385400,
},
["Aspiration of Divinity"] = {
385416,
},
["[DNT] Alter Time Poof Visual"] = {
385418,
},
["Construct Defense Orb"] = {
385419,
},
["Breaker's Frenzy"] = {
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
["[DNT] Timeline: Balakar Mystic"] = {
385502,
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
["Fishing (Nat Pagle Pole + Murloc  Bobber) [DNT]"] = {
385529,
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
471565,
},
["Ancient Orb"] = {
385781,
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
["Professional Apprentice"] = {
385614,
},
["20% Health"] = {
385617,
419973,
},
["Summon Primalists"] = {
385618,
385630,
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
["Threat Ping"] = {
385661,
},
["Ohn'ahra's Grace"] = {
385665,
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
["[DNT/Unused] Present Watering Can"] = {
385705,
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
["Coordinated Kill"] = {
385739,
389879,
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
["Furious Dragon Ping Djaradin"] = {
385780,
},
["Flip Table"] = {
385782,
385790,
},
["Matted Fur"] = {
385786,
385787,
},
["[DNT] Permanent Feign Death"] = {
385788,
},
["Scalecracker Bonus Objective [DNT]"] = {
385791,
},
["Channel: FlySitGround [DNT]"] = {
385801,
},
["Hunting Bow"] = {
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
["Dire Frenzy"] = {
385810,
},
["Sick and Suffering"] = {
385815,
},
["Decay Burst"] = {
423687,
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
["Weekly Blocker Aura [DNT]"] = {
385880,
},
["Am Bush"] = {
385882,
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
["Crystal Sickness"] = {
433768,
433786,
},
["[DNT] Ready2HL Arms only"] = {
385904,
},
["Tree Sap"] = {
385908,
385932,
},
["Maintain Rain Storm"] = {
385910,
},
["Maintain Snow Storm"] = {
385915,
},
["Tectonic Stomp"] = {
397219,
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
["Projectile Propulsion Pinion Windup (DNT)"] = {
385943,
},
["Spawn Chest Missile [DNT]"] = {
385944,
},
["Pepper Hammer"] = {
385945,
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
385980,
385986,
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
["Violent Dispersion"] = {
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
["[DNT] Summon Bronze Crystal Chunks - 4b"] = {
386055,
},
["S.A.V.I.O.R. Sass (DNT)"] = {
386062,
},
["[DNT] Maruuk Frightful Roar AI Aura"] = {
386064,
},
["Plucking Quill"] = {
386066,
},
["Ping Summons to Despawn"] = {
386069,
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
386103,
},
["Lost Tome of Tyr"] = {
386104,
},
["Mod Scale +25% [DNT]"] = {
386109,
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
["Open Vessel"] = {
386193,
},
["Nesingwary Rapid Fire"] = {
386197,
},
["Fel and Steel"] = {
386200,
},
["Eagle Free of Primalist [DNT]"] = {
386205,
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
["It's Just A Coin, What Could it Cost? - Quest Launch [DNT]"] = {
386241,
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
["Soul Combustion"] = {
386265,
},
["Salted Fish Scraps"] = {
386278,
},
["Titanic Wrath"] = {
386272,
397870,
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
["[DNT] Releasing"] = {
386290,
},
["Blessing of Merithra"] = {
386304,
386326,
},
["Explosive Barrier"] = {
386312,
},
["Cat's Curiosity"] = {
386318,
395172,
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
["Onyx Legacy"] = {
386348,
},
["Tide of Blood"] = {
386357,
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
386420,
},
["Assorted Kelp"] = {
386421,
},
["Hunk o' Blubber"] = {
386422,
},
["Nappa's Famous Tea"] = {
386423,
},
["Piping-Hot Orca Milk"] = {
386424,
},
["Ancheevies"] = {
386425,
},
["Tiny Leviathan Bone"] = {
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
["Community Feast"] = {
386441,
},
["Rolling Magma"] = {
386443,
},
["Ballista Bolt VFX [DNT]"] = {
386450,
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
["Big Kinook"] = {
386505,
},
["Destroy Wagon [DNT]"] = {
386512,
},
["Critical Arcana"] = {
386513,
},
["Arcane Consumption"] = {
386515,
},
["[DNT] Interrupt Immunity"] = {
386517,
},
["[DNT] Ch 4 - Combat Phase Aura Negate"] = {
386519,
},
["[DNT] EAB Add"] = {
386524,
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
["[DNT] Frost Shield"] = {
386550,
},
["[DNT] Summon Teera Vehicle"] = {
386552,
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
["Apply Harpoon Button"] = {
386573,
},
["Arcane Essence Choice"] = {
386574,
},
["[DNT] Reaching Enflightenment"] = {
386576,
392965,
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
386605,
},
["Fiendish Wrath"] = {
386601,
386702,
},
["Desperate Pact"] = {
386619,
},
["Ash Feather"] = {
386622,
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
["Corpse Cleansed"] = {
386639,
},
["Turning the Wheel - Quest Launch [DNT]"] = {
386641,
},
["Fate's Finale - Quest Launch [DNT]"] = {
386642,
},
["Greater Banish"] = {
386651,
},
["Dark Accord"] = {
386659,
},
["Erupting Fissure"] = {
439021,
},
["Picking Up Vehicle Aura"] = {
386663,
},
["Ichor of Devils"] = {
386664,
},
["[DNT]Centaur Spirits Fight Area Visual"] = {
386668,
},
["Atmospheric Surge"] = {
386669,
386673,
386706,
},
["Maintain Polarity"] = {
386674,
},
["Fishing (Abu'Gar Pole + Boat Bobber) [DNT]"] = {
386676,
},
["Positively Charged"] = {
386677,
406900,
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
["Primal Convocation"] = {
396480,
396491,
396498,
396505,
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
["Wounded Centaur [DNT]"] = {
386736,
},
["Hyper Impact"] = {
386737,
},
["Otter Pup Aura"] = {
386740,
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
["Channel: Carry Explorers League Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
386797,
},
["50% health"] = {
386804,
},
["Overclocked Nitro Boosts"] = {
386806,
},
["Free Falling"] = {
386819,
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
386892,
},
["Iceback Sculpin"] = {
386893,
},
["Grungle"] = {
386894,
},
["Clubfish"] = {
386895,
},
["Lakkamuk Blenny"] = {
386896,
},
["Unlock Extra Net"] = {
386897,
},
["Net 04 Timer Aura [DNT]"] = {
386904,
},
["Yes Chef!"] = {
386907,
386908,
},
["Kick Rock"] = {
386909,
},
["Stormsurge Totems"] = {
386915,
},
["Raging Lightning"] = {
386918,
386919,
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
["Cosmetic - Holding a Tiny Stick"] = {
386987,
},
["Steam Pressure!"] = {
386989,
387451,
},
["Water Pressure!"] = {
386990,
387507,
},
["Cancel Aura - upon quest abandon [DNT]"] = {
386996,
},
["Pact of the Imp Mother"] = {
387541,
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
1270426,
},
["Pull Centaur"] = {
387020,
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
["Fury of the Nokhud"] = {
387039,
389947,
},
["Fervent Flickering"] = {
387044,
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
["Bag of Furious Winds"] = {
387094,
387117,
},
["Supportive Leadership"] = {
387069,
},
["Stern Leadership"] = {
387074,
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
["Moving Heavy Beam"] = {
387137,
},
["Cancel Moving Heavy Debris"] = {
387138,
},
["Moving Beam"] = {
387139,
},
["Unleashed Time"] = {
387142,
},
["Totemic Overload"] = {
387145,
387147,
},
["Burn to Ashes"] = {
387153,
},
["Raging Demonfire"] = {
387166,
},
["Boon of the Covenants"] = {
387617,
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
["[DNT] Bone Piles Visual"] = {
387190,
},
["Wind Carving"] = {
387193,
387194,
},
["Executioner's Wrath"] = {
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
468661,
},
["Bronze Acceleration"] = {
387222,
},
["Primal Fortitude"] = {
387225,
},
["Fluidity of Motion"] = {
387230,
},
["Dream Bolt"] = {
419520,
419521,
425290,
425291,
},
["Teach Taxi Nodes"] = {
387233,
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
["Natural Weapons"] = {
387267,
},
["Legacy of Coldarra"] = {
387270,
},
["Tauren Female - Holding Duck [DNT]"] = {
387272,
},
["Throw Infused Egg [DNT]"] = {
387274,
},
["Chaos Incarnate"] = {
387275,
},
["Apply Reel in Button"] = {
387292,
1263606,
},
["Throw Elemental Core"] = {
387309,
},
["Zone of Focus"] = {
387336,
},
["Walloping Blow"] = {
387341,
387344,
},
["Tectonic Spike"] = {
387343,
},
["Turn-In Ping Summons [DNT]"] = {
387358,
},
["Meat for the Soup"] = {
387361,
387367,
387370,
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
["Pitch Market Tent"] = {
387382,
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
395057,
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
},
["Fel Covenant"] = {
387432,
387437,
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
["[DNT]Falling Water - Targeting"] = {
387446,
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
["Big Sharp Teeth"] = {
387473,
},
["Teleport to Safe Loc (DNT)"] = {
387489,
387499,
387505,
},
["Antoran Armaments"] = {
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
["[DNT]Summon Meat"] = {
387536,
416188,
420228,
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
388619,
},
["Qalashi Carver"] = {
387572,
},
["Ride Goblin Gyrocopter"] = {
387575,
387577,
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
387612,
474085,
474152,
1216242,
},
["Inspire Awe"] = {
387631,
},
["Sealed Verdict"] = {
387640,
387643,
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
["[DNT] Tuskarr Rescue Event - 004"] = {
387663,
},
["Permanent Feign Death ( Large Dark Blood Pool, no anim)"] = {
387665,
},
["Kitten Time Bubble [DNT]"] = {
387666,
},
["[DNT] Cancel Caravan 1"] = {
387676,
393080,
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
["[DNT] Blubberwall's Fury"] = {
387687,
},
["[DNT] Blubberwall's Charge"] = {
387688,
},
["Studying EZ-Thro Primal Deconstruction Charge Notes"] = {
387689,
},
["Studying EZ-Thro Gravitational Displacer Notes"] = {
387692,
},
["Electromagnetic Bolt 2000"] = {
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
387714,
387858,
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
["Ping Duckling Summons Universal (This One Works) [DNT]"] = {
387733,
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
["Time Manipulation"] = {
387807,
},
["Timing Aura [DNT]"] = {
387816,
387817,
387818,
387819,
387820,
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
1234556,
1234561,
1235770,
1235771,
1236163,
1236164,
1255662,
1255663,
1258021,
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
1270331,
1270340,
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
414378,
},
["Puverizing Blows"] = {
387996,
},
["Unending Light"] = {
394709,
},
["Nurishment"] = {
388003,
},
["Slaughtering Strikes"] = {
388004,
393931,
},
["Cancel Taivan Ride"] = {
388021,
},
["Ancient Teachings"] = {
388023,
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
},
["[DNT] Hold Cauldron"] = {
388066,
},
["[DNT] Hold Meat"] = {
388071,
388073,
},
["Ring Out Bubble"] = {
388078,
388087,
388120,
390671,
},
["Jump to Platform [DNT]"] = {
388082,
},
["[DNT] Centaur Spirits RP Visual"] = {
388093,
},
["Destructive Wind"] = {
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
["[DNT] Kid Eat SOUP"] = {
388190,
},
["Jadefire Stomp"] = {
1268808,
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
401524,
},
["Carrying Axes"] = {
388217,
},
["Calming Coalescence"] = {
388218,
388219,
},
["Beetle Tracking Aura"] = {
388221,
},
["Summon Emberthal [DNT]"] = {
388226,
388227,
403554,
407450,
},
["Vexamus Energize"] = {
388230,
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
["Fisherman's Folly"] = {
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
["Magically Bound Message"] = {
388270,
},
["Nefarian's Bulwark"] = {
388271,
},
["Lost Expedition Scout Packs"] = {
388272,
},
["Extraction: Awakened Fire"] = {
388274,
},
["Cataloging Expeditions"] = {
388276,
},
["Intrepid Explorer"] = {
388278,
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
["Titan Relics"] = {
388303,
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
["Kalecgos' Aid"] = {
388320,
},
["Fractured Spires"] = {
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
388394,
388554,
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
388486,
388507,
388515,
388522,
388526,
388527,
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
388453,
398696,
},
["Flamethrower Torch"] = {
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
["Mending Proliferation"] = {
388508,
},
["Tea of Plenty"] = {
388517,
},
["Tea of Serenity"] = {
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
["Breaking Free (web)"] = {
388574,
},
["Meat Missiles"] = {
388575,
388584,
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
["Peaceful Mending"] = {
388593,
},
["Binding Ice"] = {
388595,
388757,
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
["MINI Projection Activates (Cosmetic)"] = {
388612,
},
["Ping Enemies"] = {
388613,
388614,
},
["Unujaak water bubble [DNT]"] = {
388617,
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
388646,
388647,
388692,
389582,
},
["Regurgitated Sac of Swog Treasures"] = {
388639,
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
396965,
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
["[DNT] Escape Rope"] = {
388756,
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
["Overjoyed"] = {
388805,
},
["Storm Wall"] = {
388807,
388808,
},
["Grace of the Crane"] = {
388811,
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
388821,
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
["Severing Slash"] = {
388911,
388912,
},
["Push Potion [DNT]"] = {
388915,
},
["Frozen Shroud"] = {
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
["Stolen Totems"] = {
388926,
},
["Nega-Jump"] = {
388928,
388936,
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
["Community Feasts"] = {
388961,
},
["Foul Chomp"] = {
388962,
},
["Tuskarr Champion's Tales"] = {
388964,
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
389015,
},
["Alia Scene (DNT)"] = {
388993,
389004,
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
["Dragon Isle Champion's Tales"] = {
389024,
},
["Dual Weapon Visual Kolgar [DNT]"] = {
389025,
},
["Toxic"] = {
425526,
},
["Summon Geode Chunks"] = {
389042,
389043,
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
389087,
389091,
389115,
},
["Fire Hologram Recording"] = {
389073,
},
["Zombified"] = {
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
},
["Ice Hologram Recording"] = {
389089,
},
["Unbearable Odor"] = {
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
["Kite Fall [DNT]"] = {
389100,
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
["[DNT] End Story Ping"] = {
389121,
},
["Sheared"] = {
389122,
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
["[DNT] End Story Ping - Scary"] = {
389137,
},
["Primalist Prison"] = {
389142,
389156,
},
["Fishing Net In Bounds [DNT]"] = {
389141,
},
["[DNT]Accelerated Aging"] = {
389147,
389299,
389309,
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
},
["Timeless Sight"] = {
389165,
389169,
},
["Crab Visual [DNT]"] = {
389167,
},
["Hearty Musken Meal"] = {
389174,
},
["Yucky"] = {
389177,
},
["Erratic Flames"] = {
389182,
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
["Arcane Mana [DNT]"] = {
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
["Voidtouched Horror"] = {
389310,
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
["RP Scene Azureblade Defeat Convo"] = {
389365,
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
389624,
389625,
389626,
},
["Regenerative Leech"] = {
389984,
389995,
389998,
},
["Homebound Speed"] = {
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
390112,
390113,
390114,
},
["Reserve of Intellect"] = {
390116,
390117,
390119,
},
["Sustained Strength"] = {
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
["Create Spark of Ingenuity"] = {
389432,
},
["Ice Visual [DNT]"] = {
389436,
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
},
["Frozen Deluge"] = {
389477,
},
["Plainsrunner's Breeze"] = {
390098,
390099,
390100,
},
["Rider's Reassurance"] = {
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
["RP Scene Telash Defeated Teleport"] = {
389491,
},
["Headwind"] = {
389495,
},
["Spark of the Primals"] = {
390529,
390579,
},
["Mental Disjunction"] = {
389499,
},
["Red Dragonflight Pledge Pin"] = {
389501,
},
["Bakar Companion"] = {
396532,
396648,
},
["Rending Slice"] = {
389505,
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
["Black Dragonflight Pledge Pin"] = {
389516,
},
["Heavy Hop"] = {
389517,
389524,
389529,
},
["Blue Dragonflight Pledge Pin"] = {
389521,
},
["Stone Haymaker"] = {
389526,
},
["Enduring Scales"] = {
389527,
389535,
396590,
},
["Scale Burst"] = {
389533,
434069,
},
["Green Dragonflight Pledge Pin"] = {
389536,
},
["Burning Writ"] = {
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
390170,
390172,
390183,
390190,
396784,
},
["Sophic Writ"] = {
390215,
390216,
390217,
390219,
396791,
},
["Frozen Writ"] = {
390242,
390243,
390244,
390246,
396816,
},
["Wafting Writ"] = {
390247,
390248,
390249,
390251,
396818,
},
["Burning Devotion"] = {
390340,
390341,
390342,
396822,
},
["Earthen Devotion"] = {
390345,
390346,
390347,
390348,
396824,
},
["Sophic Devotion"] = {
390222,
390224,
390227,
390229,
396811,
},
["Frozen Devotion"] = {
390351,
390352,
390353,
396826,
},
["RTC: PAA (DNT)"] = {
389554,
},
["Wafting Devotion"] = {
390357,
390358,
390359,
390360,
396848,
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
394747,
},
["Bounce Back"] = {
389577,
390239,
1271484,
},
["Resonant Fists"] = {
389578,
},
["Save Them All"] = {
389579,
},
["Cancel Herd Yourself"] = {
389580,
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
["Help from Above"] = {
389610,
},
["Little Friends"] = {
389611,
},
["Skybox Master"] = {
389622,
},
["Shikaar Mentorship"] = {
389628,
},
["Relaxed"] = {
389629,
400592,
1269152,
1269167,
1269168,
1269170,
1269171,
},
["Soup Up"] = {
389635,
390128,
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
["No More Friends"] = {
389672,
},
["Clenching Grasp"] = {
389679,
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
["Chains of Anger"] = {
389715,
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
["Kill Credit: Watcher Log Create Item Only"] = {
389738,
},
["[DNT] Flag Quest"] = {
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
["Portal to Azure Vault Boss 02"] = {
389770,
},
["Cosmetic Aura: Lasso [DNT]"] = {
389771,
1270783,
},
["[DNT] Dissolve"] = {
419119,
1314282,
},
["Portal to Azure Vault Boss 03"] = {
389773,
},
["Cosmetic Aura: Rake [DNT]"] = {
389776,
},
["Poached Shark"] = {
389780,
},
["Illusory Adornment: Fire"] = {
389782,
393457,
},
["Pitch Black"] = {
389783,
},
["[DNT] Flying Aura"] = {
389784,
},
["Shortcut Portal"] = {
389786,
},
["Prey on the Weak"] = {
389806,
},
["Private Event"] = {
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
390831,
},
["Cosmetic Aura: Jar [DNT]"] = {
389802,
},
["Predatory Instincts"] = {
389808,
},
["Pyroclastic Ejection"] = {
389814,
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
1232413,
1232414,
1232415,
1232590,
1232596,
1232598,
1232645,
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
389981,
},
["[DNT] Ambush Event Conclusion"] = {
389983,
},
["Soulcrush"] = {
389985,
1242284,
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
["[DNT] Create Thursday Item - Summon Fish - 1"] = {
389994,
},
["Shear Fury"] = {
389997,
},
["Motorcycle"] = {
390000,
},
["Berserker's Torment"] = {
390123,
},
["Scepter of Spectacle: Fire"] = {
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
390214,
},
["Feasting Strikes"] = {
390162,
},
["Plague Mastery"] = {
390166,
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
["Arcane Summons"] = {
390233,
},
["Scepter of Spectacle: Frost"] = {
390273,
391197,
},
["Ruptured Viscera"] = {
390236,
},
["Plant Mushroom"] = {
390237,
},
["Inactive Vault Rune [DNT]"] = {
390238,
},
["Eagle Training"] = {
390250,
},
["[DNT] Zorig goes home"] = {
390254,
},
["Trigger Explosives (DNT)"] = {
390257,
392616,
},
["Commander of the Dead"] = {
390264,
},
["Dragonriding Race Times"] = {
390261,
390429,
},
["Coil of Devastation"] = {
390270,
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
},
["Bubbled Duckling Weekly Blocker [DNT]"] = {
390284,
},
["Water Emerge"] = {
390293,
441746,
},
["In Fishing Hole: Grimtusk [DNT]"] = {
390304,
},
["Schedule Mail [DNT]"] = {
390307,
},
["Frigid Geysers"] = {
390323,
},
["Bird Intro Conversation"] = {
390325,
},
["Crankshot Blaster"] = {
390349,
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
["Hail Decimation"] = {
390422,
390424,
390425,
390432,
390433,
394466,
394468,
394469,
394471,
394472,
},
["Frigid Petals"] = {
390423,
},
["10.0. Blues flying to Thladrazsuz (YGR) [DNT]"] = {
390426,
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
390517,
},
["Glacial Claws"] = {
390470,
},
["Mark of the Arctic"] = {
390472,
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
["[DNT] Entrance RP Convo"] = {
390510,
},
["Surging Earth"] = {
390511,
390514,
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
391737,
},
["Pet Saver Area Trigger"] = {
390562,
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
["Call to Action"] = {
390623,
},
["Ottuk Taming"] = {
390631,
},
["Improved Purify"] = {
390632,
},
["Grant +1 Currency: Renown 8"] = {
390634,
},
["Rain of Destruction"] = {
1297093,
1297102,
1297104,
1297105,
1297107,
},
["Azure Archive Emberthal and Telash Meet Sindragosa"] = {
390637,
},
["Azure Faction"] = {
390640,
},
["Monolith Fist"] = {
390644,
396317,
},
["Grant +1 Currency: Renown 10"] = {
390645,
},
["Remove Pepper Override Spell [DNT]"] = {
390648,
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
["Tectonic Hunt"] = {
390680,
390681,
390801,
394430,
394431,
394434,
},
["Bright Pupil"] = {
390684,
},
["Painful Punishment"] = {
390686,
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
["Twilight Equilibrium"] = {
390705,
390706,
390707,
},
["Flamerift"] = {
390715,
394832,
},
["Extra Net - Roaring Dragonsprings"] = {
390723,
},
["Overload - Frigid (DNT)"] = {
390751,
390754,
390768,
390769,
},
["Mammoth Crush"] = {
390766,
},
["Blessed Recovery"] = {
390767,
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
["Summon Lunker - Primal Ice Bear"] = {
390789,
},
["10.0 Unique - Azure Span - Tuskarr - Triggered - Elite - Ice Bear (PN)"] = {
390793,
},
["Cancel Aura - Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390795,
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
390841,
390843,
},
["Runed Khaz'gorite Rod"] = {
390825,
},
["Expiation"] = {
390832,
},
["Primal Rend"] = {
390834,
391734,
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
},
["Dance! [DNT]"] = {
390870,
390871,
390901,
},
["Rotten Graspers"] = {
390940,
},
["Iskaara Watergliders"] = {
390876,
},
["Healing Chorus"] = {
390881,
},
["[DNT] Throw Net - Override Button"] = {
390882,
},
["Forgesweep"] = {
390892,
},
["Detonation Seeds"] = {
390912,
390915,
},
["Vile Volley"] = {
390922,
390924,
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
391740,
},
["[DNT] Spell Active Aura - Eclipse Lake WQ 02"] = {
390935,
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
["Electric Cataclysm"] = {
390943,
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
["Dragonriding: Reset [DNT]"] = {
390950,
},
["Splashing Magma"] = {
390952,
390953,
390969,
},
["[DNT] Cancel Spells - Eclipse Lake WQ 02"] = {
390966,
},
["Starving Frenzy"] = {
390968,
},
["Break Chains (DNT)"] = {
390973,
},
["Primal Invocation"] = {
390986,
},
["Reticle [DNT]"] = {
390976,
},
["[DNT] Cancel Net - Eclipse Lake WQ 02"] = {
390985,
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
391020,
},
["Somewhat-Stabilized Arcana"] = {
391025,
},
["Arcana Orb"] = {
391024,
},
["Primal Claws"] = {
391037,
393617,
},
["Converging Atmosphere"] = {
391040,
},
["Channel: Earth Orb [DNT]"] = {
391041,
},
["Dreadful Bleeding"] = {
391045,
},
["Pistol"] = {
391046,
391819,
},
["Happy Tuskarr Fish Palooza"] = {
391052,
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
1288624,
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
},
["[DNT] Snowball Size"] = {
391119,
},
["Piercing Shadows"] = {
1316791,
1316802,
1316803,
1316804,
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
391155,
395437,
},
["[DNT] Free Guard - Ping"] = {
391153,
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
395439,
},
["Bisquius Visual [DNT]"] = {
391170,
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
467066,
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
},
["Honed Reflexes"] = {
391271,
1271964,
},
["Icy Tempest"] = {
391272,
391376,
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
["Tormented Spirits"] = {
391284,
},
["Slipping Hazard"] = {
391287,
},
["Pain of Death"] = {
391288,
},
["Merithra's Offering"] = {
391289,
},
["Whelp Singed"] = {
391292,
391533,
411734,
},
["Catharsis"] = {
391297,
391314,
},
["Crystalline Shatter"] = {
391302,
},
["Elemental Shatter"] = {
391304,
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
["Empowered Renew"] = {
391339,
},
["Call Obsidian Whelp"] = {
391340,
},
["Powerful Gust"] = {
391341,
},
["[DNT] Snowball Periodic Scale"] = {
391344,
},
["The Boulder"] = {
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
},
["Mind Flay: Insanity"] = {
391401,
},
["Kolgar Conditional Transform [DNT]"] = {
391405,
},
["Hochenblume"] = {
391406,
},
["Jadefire Harmony"] = {
391412,
},
["Gnoll Back Banner x3 [DNT]"] = {
391413,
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
391744,
461784,
},
["Windswept Hochenblume"] = {
391431,
},
["Saxifrage"] = {
391441,
},
["Wrath of the Sea[DNT]"] = {
391573,
},
["Bubble Poppy"] = {
391444,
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
["Obsidian Inhale Trigger"] = {
391489,
},
["Rugged Slam"] = {
391491,
},
["Decayed Hochenblume"] = {
391492,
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
391548,
421440,
1244546,
},
["Poison Eruption"] = {
391539,
391611,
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
["Lemon Silverleaf Tea"] = {
411178,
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
["Budget Centaur Costume"] = {
391608,
},
["Druidic Dreamsalad"] = {
412533,
},
["Transports - Crew Runs On (DNT)"] = {
391623,
391691,
},
["Dust Kick-up"] = {
391627,
},
["KC: Campfire [DNT]"] = {
391630,
},
["Venrik's Goat Milk"] = {
412535,
},
["[DNT] Dust Kick-up Passenger"] = {
391636,
},
["[DNT] Cancel Dust Kick-up Passenger"] = {
391638,
},
["[DNT] Start PT Timer"] = {
391640,
},
["Frostbite's KC: Campfire Catch Up Aura [DNT]"] = {
391644,
},
["Roquefort-Stuffed Peppers"] = {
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
},
["Quickfire"] = {
391651,
},
["Ancient Waygate: Shady Sanctuary"] = {
391652,
},
["Picante Pomfruit Cake"] = {
412537,
},
["Channel: Red Magic - Moving [DNT]"] = {
391654,
},
["Picking Up Draconic Tincture"] = {
391658,
},
["Channel: Carry Bookstack [DNT]"] = {
391661,
391663,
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
["Channel: Read Dragon Book (SitChair) [DNT]"] = {
391680,
},
["Obsidian Might"] = {
391681,
},
["Eating Fish [DNT]"] = {
391687,
},
["Remove 1 Waygate Energy"] = {
391692,
},
["Fine Taladorian Cheese Platter"] = {
412534,
},
["Purge Intakes"] = {
391694,
391699,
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
["Magma Shell"] = {
391765,
},
["The Dragon's Eruption"] = {
391769,
391770,
391771,
391772,
392540,
},
["What's Cookin', Good Lookin'?"] = {
391775,
},
["Armoire of Endless Cloaks"] = {
391777,
392003,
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
["Dragonwhelp Wear Hat: Witch [DNT]"] = {
391797,
},
["Scepter of Spectacle: Air"] = {
391806,
393353,
},
["Scepter of Spectacle: Earth"] = {
391807,
393369,
},
["Scepter of Spectacle: Order"] = {
391808,
393373,
},
["Illusory Adornment: Frost"] = {
393410,
},
["Illusory Adornment: Air"] = {
393415,
},
["Illusory Adornment: Earth"] = {
393422,
},
["Illusory Adornment: Order"] = {
393440,
},
["Xing-Ho, Breath of Yu'lon"] = {
391843,
},
["Jing-Kang, Kindness of Chi-Ji"] = {
391857,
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
["Stalag-might"] = {
391899,
391905,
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
["Fist Weapon Visual - Drakonid Breaker [DNT]"] = {
391901,
},
["[DNT] Shrink"] = {
391904,
},
["Cackling Charge"] = {
391913,
391919,
},
["Elemental Ambush"] = {
391914,
},
["Magically Magical Faerie Shield"] = {
391952,
},
["Magically Magical Faerie Speed"] = {
391954,
},
["Throw Water Trap"] = {
391963,
392247,
},
["Hold Stone Figure [DNT]"] = {
391966,
},
["Pipspark's Wind Shield of Protection"] = {
391973,
},
["Pipspark's Wind Shield of Protection Dummy"] = {
391976,
},
["Oversurge"] = {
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
394582,
},
["Entangling Bolas"] = {
391999,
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
["Gruffy's Charge"] = {
392009,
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
},
["Fire Weather"] = {
392018,
},
["Boiling Point"] = {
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
392045,
},
["Storm Weather"] = {
392050,
},
["[Raszageth Debug] Denergize Titan Prisons by 10%"] = {
392047,
},
["Earth Weather"] = {
392056,
},
["Dragon Battle"] = {
392057,
},
["Wind - centaur flavor [DNT]"] = {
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
392100,
},
["Questline: Rock Climbing"] = {
392092,
},
["Questline: Cataloging"] = {
392095,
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
392113,
},
["Wearing Hot Springs Lei [DNT]"] = {
392109,
},
["[DNT] Summon Snowman Base"] = {
392114,
},
["[DNT] Achievement Credit - Earth"] = {
392121,
},
["[DNT] Match Size"] = {
392122,
},
["Highly Spiced Haunch"] = {
412531,
},
["Embrace of the Dream"] = {
392124,
392146,
},
["Teleport Book"] = {
392130,
392139,
},
["Vile Chomp"] = {
392131,
},
["Wearing a Mud mask [DNT]"] = {
392134,
},
["[DNT] Achievement Credit - Air"] = {
392140,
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
1295344,
},
["Duckling Adventurer"] = {
392158,
392246,
},
["Army of the Dammed"] = {
392161,
},
["Azure Stone of Might"] = {
392164,
392165,
},
["Rose of the Vale"] = {
392170,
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
["Talisman of Sargha"] = {
392200,
392209,
},
["Wind Sweep"] = {
392207,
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
["Primal Stomp"] = {
392222,
},
["[DNT] Fishing Rod Kill Credit"] = {
392231,
},
["[DNT] Carry Sack"] = {
392234,
},
["[DNT] Dracthyr Painting"] = {
392238,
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
},
["Caught in Water Trap [DNT]"] = {
392259,
392266,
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
["Weave"] = {
392282,
392291,
},
["Lunker Found!"] = {
392286,
},
["Undergrowth"] = {
392301,
},
["Luxuriant Soil"] = {
392315,
},
["Water Trap Visual [DNT]"] = {
392316,
},
["River Swim"] = {
392321,
392596,
},
["Cataclysmic Draw"] = {
392324,
},
["Verdancy"] = {
392325,
},
["Horn Gore"] = {
392330,
392332,
},
["Water Beam [DNT]"] = {
392333,
},
["Mighty Swipe"] = {
392338,
392341,
},
["Cataclysmic Punch"] = {
392340,
392376,
},
["Clearing"] = {
392342,
412220,
1248676,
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
},
["[DNT] Have Book"] = {
392348,
},
["Dracthyr Wearing Sunglasses [DNT]"] = {
392350,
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
["[DNT] Dracthyr Initial Login (Template Only)"] = {
392377,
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
},
["Thunder Jaw"] = {
392395,
},
["Dragon Isles Cloth Scavenging"] = {
392396,
},
["Wind-Sealed Mana Capsule"] = {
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
["Brake the Seal"] = {
392420,
},
["Helping A Haab"] = {
392422,
392429,
},
["Awaken Earth"] = {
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
["Setting Bait Catch-Up [DNT]"] = {
392477,
392478,
392479,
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
["[DNT] Achievement Credit - Nesingwary 001"] = {
392501,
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
["Decharge Essence [DNT]"] = {
392523,
},
["Swoglet Jump Charge"] = {
392525,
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
410643,
1306111,
},
["Thunder Blast"] = {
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
["Inscription Specialization Learned"] = {
392652,
},
["Leatherworking Specialization Learned"] = {
392654,
},
["Mining Specialization Learned"] = {
392655,
},
["Devastating Hop"] = {
392660,
},
["Djaradin's Trophy Mask"] = {
392661,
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
["Ice Vortex"] = {
392682,
},
["Kite Rope [DNT]"] = {
392683,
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
["Unique Creature Ping - 1 (DNT)"] = {
392694,
},
["Empty Soul Cage"] = {
392697,
},
["[DNT] Frost Tomb Warning Aura"] = {
392705,
392723,
},
["Unique Creature Ping - 2 (DNT)"] = {
392706,
},
["[DNT] Dragonspawn Taking Notes"] = {
392710,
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
392755,
},
["Tempest Breath"] = {
1293154,
1293155,
1293167,
},
["Ram's Leap"] = {
392762,
392764,
392765,
392766,
},
["Waiting for the Defiant Dragonscale"] = {
392770,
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
["[DNT] Create Timed Item"] = {
392814,
},
["[DNT] Destroy Timed Item"] = {
392815,
},
["Unique Creature - Aura (DNT)"] = {
392818,
},
["Harpoon Pull, Lava"] = {
392822,
},
["Release Fish [DNT]"] = {
392823,
},
["Super Shellkhan Gang"] = {
392827,
},
["Mud Bath"] = {
392833,
392836,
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
["[DNT] Block Test Phsyical/Magic - No Defense"] = {
392849,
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
["Bar Gossip Suppression [DNT]"] = {
392887,
},
["Channel: Blue Beam to Target [DNT]"] = {
392890,
},
["[DNT] Kul Tiras Tankard Cosmetic"] = {
392895,
},
["Harden Mountain"] = {
392896,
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
414411,
},
["Conversation Aura: Talk Only - upper body [DNT]"] = {
392942,
396209,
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
["[DNT] Timed Aura - Check"] = {
392976,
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
["Tiderush"] = {
393006,
393013,
393023,
393025,
393026,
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
["Improved Lay on Hands"] = {
393027,
},
["Furious Throws"] = {
393029,
},
["Improved Holy Shield"] = {
393030,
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
393204,
},
["Mud Eruption"] = {
393143,
393149,
393207,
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
["Begin Misty Vale Stage 7AB Quests"] = {
393216,
},
["Hellish Bleat [DNT]"] = {
393219,
},
["Deposit Egg"] = {
393220,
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
["Iskaaran Apprentice"] = {
393254,
393255,
},
["Direct Apprentice"] = {
393261,
},
["[DNT] Dracthyr Visage F Painting"] = {
393264,
},
["Rock Breath"] = {
408622,
413993,
413996,
414001,
414007,
414009,
},
["Happy Hornswog [DNT]"] = {
393269,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 3"] = {
393272,
},
["[DNT] Worldstate Event periodic"] = {
393275,
},
["[DNT] Instruct Apprentice - Override Button"] = {
393281,
},
["[DNT] Eclipse Lake - WQ 01 - Accept"] = {
393284,
},
["[DNT] Eclipse Lake - WQ 01 - Abandon/Complete"] = {
393286,
},
["Khadin's Wisdom"] = {
393294,
},
["Icewrought Dominator"] = {
393295,
},
["Whimpering"] = {
393301,
},
["Flame Smite"] = {
393312,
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
["Despawn Missiles (DNT)"] = {
393329,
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
393532,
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
["Earthrending Breath"] = {
393367,
},
["Destabilization Protocol"] = {
393368,
},
["Cenarius' Guidance"] = {
393371,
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
393412,
},
["Wind Dance"] = {
393413,
},
["Draconium Great Axe"] = {
393416,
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
1232952,
},
["Reverse Trap"] = {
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
393526,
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
},
["Rot Trap"] = {
393527,
393545,
},
["Channel: Carry Bookstack Upper [DNT]"] = {
393530,
},
["Freezing Atmosphere"] = {
393531,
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
},
["Lava Toss"] = {
393538,
393540,
393542,
393543,
393554,
410641,
},
["10.0 Sound"] = {
393541,
},
["Gale Swipe"] = {
393547,
},
["Chain Lightning Breath"] = {
393556,
393564,
},
["Cindershard Igniter"] = {
393573,
393576,
},
["Master's Hammer"] = {
393853,
396958,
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
},
["Summon Fragmented Energy Core"] = {
393600,
},
["Spear of the Mountain"] = {
393615,
393616,
393619,
},
["[DNT] Scalewatch Caverns - WQ 01 - Take Key"] = {
393625,
},
["Death Knight Unholy Class Set 4pc"] = {
394896,
},
["Mountainous Rupture"] = {
393667,
393669,
393671,
393676,
393680,
393694,
},
["Shattered Fragment"] = {
1236704,
1236713,
},
["Warrior Arms Set 4pc"] = {
393706,
},
["Heartpiercer"] = {
393718,
},
["Gale Swoop"] = {
393772,
393773,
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
["Languid Bloom"] = {
393744,
393750,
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
["Event if Expansion Live [DNT]"] = {
393770,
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
393842,
},
["Qalashi Wingshredder"] = {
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
393893,
393896,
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
},
["Titan Jump Pad - Fire to Earth"] = {
393883,
},
["Zeldis Flung [DNT]"] = {
393885,
},
["Enflamed Desperation"] = {
393886,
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
["Portal to Azure Vault Boss 01"] = {
393902,
},
["[DNT] All Whelpling Conditional Name Override"] = {
393904,
},
["Titanic Fragmentation"] = {
393909,
393911,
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
["Eating Banana"] = {
393938,
},
["Starweaver"] = {
393940,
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
["Sandless"] = {
393978,
},
["[DNT]Stealth"] = {
393986,
393990,
393996,
394105,
},
["[DNT] Hold Bomb"] = {
393992,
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
["Denizen of the Dream"] = {
394065,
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
["[DNT] Flappucino Aura"] = {
394091,
},
["Waiting for the Old Belfyr"] = {
394092,
},
["Dust in the Wind"] = {
394093,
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
},
["Zone Accepted"] = {
394163,
},
["[DNT] Gelikyr Kids Flavor Convos"] = {
394169,
},
["Strike Vulnerabilities"] = {
394173,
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
["Propagating Seedling Cast"] = {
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
394268,
},
["Vicious Cleaving"] = {
394263,
394264,
394265,
},
["[DNT] Ensnaring Trap"] = {
394271,
},
["Golem Stand"] = {
394274,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 02"] = {
394279,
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
["Watery Skewer"] = {
394288,
},
["Marked for Dgrlrggrth"] = {
394291,
},
["Bubbled [DNT]"] = {
394297,
406721,
},
["Lethal Command"] = {
394298,
},
["Unstable Flame"] = {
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
["Secret Stratagem"] = {
394320,
},
["Devious Stratagem"] = {
394321,
},
["Faint Glow"] = {
394335,
},
["Salty Spike"] = {
394336,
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
["[DNT] Hold Watering Can"] = {
394396,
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
["Watered!"] = {
394424,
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
["Broodkeeper's Barrier"] = {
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
["Life Pools Landing Timeline Scene Cancel [DNT]"] = {
394481,
},
["Review Box Used [DNT]"] = {
394484,
},
["Bellowing Gust"] = {
454948,
},
["Not the Boat You're Looking For"] = {
394490,
394491,
},
["Eruptive Stomp"] = {
394508,
},
["Volcanic Upheaval"] = {
394496,
394499,
394502,
394503,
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
},
["[DNT] Sit + Eat Cooked Meat"] = {
394586,
394587,
},
["Chill Out"] = {
394588,
394590,
394596,
},
["Berserk Barrage"] = {
394604,
394606,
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
["Merciless Gore"] = {
394647,
},
["Rotting Spray"] = {
394654,
},
["Seismic Accumulation"] = {
394651,
},
["Greasy Guts Disease"] = {
394658,
},
["Force: Return to Deck [DNT]"] = {
394661,
394739,
},
["Expel Slimes"] = {
394663,
394690,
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
["Maelstrom of Elements"] = {
394677,
},
["[DNT] Inside The Tower"] = {
394678,
},
["Chaos Maelstrom"] = {
394679,
},
["Storm Announcement [DNT]"] = {
394695,
},
["Merithra's Blessing"] = {
1256577,
1256579,
1256682,
1256689,
},
["Ally of the Light"] = {
394714,
394715,
},
["Deflecting Light"] = {
394727,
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
["Raszageth Convo (DNT)"] = {
394740,
},
["Showdown (DNT)"] = {
394741,
},
["Messy Eating [DNT]"] = {
394744,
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
},
["Backhand Slash"] = {
394763,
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
["Brewmaster's Rhythm"] = {
394797,
},
["Heated Roar"] = {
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
["Unstable Earth"] = {
394847,
426920,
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
["Unstable Storm"] = {
394866,
396821,
},
["Bronze Swoop"] = {
394861,
},
["Stabilize Frost"] = {
394870,
394874,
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
},
["Honed Blades"] = {
394894,
},
["Juggernaut Charge"] = {
394895,
394900,
},
["Burning Slam"] = {
415408,
},
["Old Gods! [DNT]"] = {
394913,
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
["Light of Creation"] = {
395998,
},
["Heaven's Nemesis"] = {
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
["Eye of the Storm VFX"] = {
394939,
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
["Staggering Stalactites"] = {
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
["Storm Infusion"] = {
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
395080,
395082,
395084,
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
["Guarding"] = {
395111,
},
["Lavajaw"] = {
395112,
},
["Can Have Fallingwater Blessing Outside Misty Vale [DNT]"] = {
395120,
},
["Vapor Blast"] = {
395122,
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
["Ebon Might"] = {
411349,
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
395165,
},
["Cancel Pulling Weeds [DNT]"] = {
395170,
},
["Wearing Several Hot Springs Lei [DNT]"] = {
395171,
},
["Burning Pinch"] = {
395173,
},
["Display Campaign (DNT)"] = {
395176,
},
["Dragonscale Expedition Renown"] = {
395181,
},
["Reckless Abandon"] = {
395183,
396749,
},
["Storm Burst"] = {
395203,
395204,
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
395226,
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
1288300,
},
["[DNT] Colossal Causality - Death Cosmetic"] = {
395232,
},
["[DNT] Bloodelf hurt"] = {
395233,
1257109,
},
["Verdant Bolt"] = {
395244,
},
["Check Threat List for Wranglers [DNT]"] = {
395251,
},
["Air Empowered"] = {
395264,
},
["Iridescent Ore"] = {
395269,
},
["Storm Intensity"] = {
395272,
395341,
},
["Dreambloom"] = {
395275,
},
["[DNT] Player Storm Buff"] = {
395280,
},
["Curious Hide"] = {
395282,
},
["Portal Effect: Valdrakken"] = {
395287,
},
["Explorers Wagon Light Load [DNT]"] = {
395294,
},
["Titanic Slam"] = {
395301,
},
["Azure Catastrophe"] = {
395302,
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
["[DNT] RP Bed Jump"] = {
395320,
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
395361,
},
["Fragmented Being"] = {
395351,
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
["Repeat Defender"] = {
395368,
395370,
},
["Boss Emote to Wranglers [DNT]"] = {
395371,
},
["Protect Flynn"] = {
395373,
},
["Primal Stampede"] = {
395378,
397086,
},
["Whirling Doom"] = {
395385,
395386,
395387,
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
405751,
405752,
405759,
},
["[DNT] Cancel Trouble with Taivan Auras"] = {
395430,
},
["Gunfish Boots"] = {
395436,
},
["Gunfish Boots Explosion"] = {
395438,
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
},
["Seal Away"] = {
395479,
395484,
395494,
395500,
},
["Relentless Winds"] = {
395491,
},
["Wild Lightning"] = {
474019,
},
["Blender"] = {
395499,
},
["[DNT] Back to the Seat of the Aspects"] = {
395502,
},
["Time Bolt"] = {
395506,
},
["Storm-Eater"] = {
395887,
395889,
},
["Living Inferno"] = {
395553,
},
["[DNT] Cosmetic Spawn State"] = {
395566,
},
["[DNT] Generic - 10s Fear"] = {
395582,
},
["Iskaara Tuskarr Renown"] = {
395584,
},
["[DNT]Hunting Party - Zone 1 - Aura - Timer"] = {
395596,
},
["[DNT] Rocdrop Ping"] = {
395604,
},
["Pudgepin Screech"] = {
395606,
},
["Frozen Shut"] = {
395608,
},
["Flame Shielded"] = {
395610,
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
395643,
395645,
},
["Drop Ball"] = {
395657,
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
395684,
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
["Gain Prize -  Toy  01"] = {
395726,
},
["Teleport: Alterac Valley"] = {
395727,
},
["Anim Replacement Set"] = {
395732,
},
["Explorer Cat Hat [DNT]"] = {
395738,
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
["Deathless Rage"] = {
395819,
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
["[DNT] Hornswog Chorus Event Timer - Sound Only"] = {
395891,
},
["Erupting Bedrock"] = {
395896,
398067,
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
["Waking Air"] = {
395932,
},
["Auto-Grant Talent [DNT]"] = {
395933,
395945,
},
["Summon Necrotic Totem"] = {
395934,
},
["Swiping Mangle"] = {
395942,
},
["Overpowering Aura"] = {
395944,
},
["Festering Burst"] = {
395947,
},
["[DNT] Tuskarr Kid Wear Sunglasses"] = {
395958,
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
["Properly Soupervised"] = {
395985,
},
["James's Area Trigger Test"] = {
395986,
},
["Blistering Heat Armaments"] = {
395989,
},
["[DNT] Restricted Player Targeting"] = {
395995,
},
["Vicious Peck"] = {
396007,
456147,
},
["Tears of Pain"] = {
396009,
},
["Downward Draft"] = {
396015,
},
["Upward Draft"] = {
397362,
397365,
},
["Fit of Rage"] = {
396018,
},
["Molten Spikes"] = {
396022,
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
["Greater Flamerift"] = {
396094,
396099,
},
["Adamant Defense"] = {
396041,
1227345,
1240833,
},
["Close as Clutchmates"] = {
396043,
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
["[DNT] Abandon Quest - Cancel Conversation"] = {
396080,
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
["Update Phase Shift and Zone Auras (Demon Creator)"] = {
396110,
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
["[DNT] Cancel RTC Sound Squisher Aura"] = {
396122,
},
["Self-Heating Rations"] = {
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
},
["Artistic Inspiration"] = {
396140,
},
["Completing Masterpiece"] = {
396141,
},
["Feeling of Superiority"] = {
396154,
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
["Infused Pollen"] = {
396171,
},
["Fake It 'Til You Make It"] = {
396210,
},
["Saturated Bone"] = {
396173,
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
["Interesting Gold Pile"] = {
396213,
396214,
396215,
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
["Slip Away Land (DNT)"] = {
396237,
},
["Explorer's Banner"] = {
408319,
409870,
},
["Mortal Suffering"] = {
396266,
},
["Mortal Stoneslam"] = {
396267,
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
396374,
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
1216547,
1216548,
1216549,
1216550,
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
["Blinding Slash"] = {
396360,
},
["Seed Bomb"] = {
396362,
},
["Kalecgos's Aid (DNT)"] = {
396368,
},
["Glacial Destruction"] = {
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
["Bakar Bait"] = {
396383,
396387,
},
["Hardened Crystals"] = {
396384,
},
["Glacial Crash"] = {
396388,
},
["Glacial Hail"] = {
396393,
},
["Rustling Bush (DNT)"] = {
396397,
396433,
396636,
396655,
},
["Frigid Blizzard"] = {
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
["Dolphins [DNT]"] = {
396413,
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
["Selecting Drink"] = {
396482,
},
["DNT - Valdrakken Accord - Rank 06 Unlock Quest"] = {
396490,
},
["Frozen Onslaught"] = {
396814,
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
["Ipko Ghost Transform [DNT]"] = {
396547,
},
["[DNT] Send Event: Play ARTC"] = {
396554,
},
["Warbanner of Ire"] = {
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
["Dreaming with Wistera"] = {
396593,
},
["Numbing Frost"] = {
396595,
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
["Account Unlock Garrison Talents"] = {
396612,
},
["Shattering Bite"] = {
396613,
},
["Storm Fissure"] = {
396801,
},
["[DNT] Apply Override Bag of Helpful Goods"] = {
396626,
},
["Search Bag of Helpful Goods"] = {
456663,
},
["DNT - Valdrakken Accord - Rank 12 Unlock Quest"] = {
396628,
},
["Putrid Chomp"] = {
396629,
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
["DNT - Valdrakken Accord - Rank 21 Unlock Quest"] = {
396663,
},
["DNT - Valdrakken Accord - Rank 23 Unlock Quest"] = {
396664,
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
["Ambiguous Flight"] = {
396690,
},
["DNT - Valdrakken Accord - Rank 27 Unlock Quest"] = {
396692,
},
["Fire Infusion [DNT]"] = {
396694,
},
["Earthbreaking Blows"] = {
396695,
396696,
396697,
},
["DNT - Valdrakken Accord - Rank 28 Unlock Quest"] = {
396701,
},
["DNT - Valdrakken Accord - Rank 29 Unlock Quest"] = {
396702,
},
["Offer Barrel"] = {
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
["Clear Tracking"] = {
396773,
397589,
397591,
397614,
},
["Earthen Brutality"] = {
396775,
},
["Tinker Removal Kit"] = {
396777,
},
["Breakable Standing Scrubbing (Actually Loops)"] = {
396778,
},
["[DNT] Human Taking Notes"] = {
396785,
},
["Gusting Rime"] = {
396788,
396789,
396792,
396794,
},
["Arcane Spotlight"] = {
396799,
},
["[DNT] Chasing the Wind Convo Started"] = {
396800,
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
["Freezing Mucus"] = {
396823,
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
["Essence Tear"] = {
396854,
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
["10.0.5 - Stormwind/Orgrimmar - A/H - Trading Post - Monthly - JZB [DND]"] = {
396864,
},
["Cerulean Peaflower Tea"] = {
396867,
},
["Clessington Raven Hill Force Reaction (DNT)"] = {
396875,
},
["[DNT]Water Bubble Reduction"] = {
396880,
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
["Odyn's Favor"] = {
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
["[DNT] Disable InGameNav Test"] = {
397015,
},
["White Out [DNT]"] = {
397016,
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
},
["DNT - Iskaara Tuskarr - Rank 26 Unlock Quest"] = {
397034,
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
["Graveltation"] = {
397128,
},
["[DNT] Boulder Roll"] = {
397136,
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
["[DNT] Boulder Vehicle Aura Area Trigger (OJF)"] = {
397159,
},
["[DNT] Boulder Explosion Aura Area Trigger"] = {
397160,
},
["Dirt In Your Eye"] = {
397161,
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
["Flag Weekly Tracking Quest [DNT]"] = {
397184,
},
["Water 2.0 Test 000"] = {
397196,
},
["[DNT] Static Discharge"] = {
397197,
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
["The Drifter's Dive"] = {
397388,
},
["[DNT] Penalty Countdown"] = {
397389,
},
["Spawn FX [DNT]"] = {
397408,
},
["Dead FX [DNT]"] = {
397409,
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
},
["[DNT] Eagle Healing Spell"] = {
397460,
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
["(DNT) - Generic - Water Walk - No Visual"] = {
397459,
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
398838,
398854,
},
["[DNT]Summon Servant"] = {
397724,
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
["Onboarding"] = {
397762,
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
["Corrupted Geyser"] = {
397791,
397792,
397800,
},
["[DNT] Tainted Waters"] = {
397794,
},
["Cancel [DNT]"] = {
397805,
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
["[DNT] Aerial Buffet"] = {
397854,
},
["[DNT] Zephyr Slam"] = {
397868,
},
["Event Start Conversation [DNT]"] = {
397873,
},
["Glacial Cascade"] = {
397893,
398216,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Earth"] = {
397879,
},
["Surging Deluge"] = {
397880,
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
["Portal Reactivated convo blocker [DNT]"] = {
397915,
},
["Boss convo blocker [DNT]"] = {
397920,
},
["Technoscryers"] = {
414539,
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
["[DNT] Frostwolf Fight Engaged"] = {
398059,
},
["Storm and Flame Enhancement"] = {
398065,
},
["Earth and Ice Enhancement"] = {
398076,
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
["Trading Post Customer 4 [DNT]"] = {
398127,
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
["Cry of Anguish"] = {
398152,
398153,
},
["Winterpelt Furbolg Form"] = {
398155,
398157,
398158,
},
["[DNT] Drakefire Torrent"] = {
398156,
},
["Place Gnoll Tent"] = {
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
398319,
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
["Winterpelt's Blessing"] = {
398293,
410507,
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
["Place Market Tent"] = {
398327,
398328,
},
["[DNT] To Tomb of Tyr"] = {
398330,
},
["Place Dragonscale Expedition's Expedition Tent"] = {
398332,
398333,
},
["[DNT] Clessington Kill Credit"] = {
398340,
},
["Bribed!"] = {
398343,
},
["Focusing Aura [DNT]"] = {
398348,
},
["Petrifying Bite"] = {
398373,
},
["[DNT] Drakefire Control"] = {
398381,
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
["Ride Wind of the Isles Kill Credit Giver [DNT]"] = {
398402,
},
["Throw Potion"] = {
398419,
},
["[DNT]Shatter Soul"] = {
398433,
398442,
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
["Departing (DNT)"] = {
398472,
},
["Carry Lantern"] = {
398476,
408660,
},
["Conditional Emote - Ready [DNT]"] = {
398481,
1216615,
},
["Overwhelming Presence"] = {
398486,
398511,
398518,
},
["Rock Needle"] = {
398497,
456851,
1246773,
},
["Piercing Fang"] = {
398501,
449941,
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
411395,
},
["[DNT] Ping Birds G02"] = {
398549,
400547,
},
["Sent Event [DNT]"] = {
398663,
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
["Throw Doomsday Device"] = {
398577,
},
["[DNT] Convo Increment"] = {
398574,
},
["Trigger Ambush (DNT)"] = {
398580,
},
["Portal to Crystalsong Forest"] = {
398588,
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
["Shadowflame Slag"] = {
398611,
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
398619,
398621,
398622,
399716,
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
1217929,
},
["[DnT] destroy amulet"] = {
398638,
},
["[DNT] Spawn Onyxia Visual"] = {
398641,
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
["[DNT] Ball Lightning"] = {
398701,
},
["[DNT] Encounter - Despawn unit if the summoner leaves combat (alive)"] = {
398702,
},
["Battle-Hungry Weapons"] = {
398704,
},
["Battle-Hungry Weapon"] = {
398705,
},
["Arc Device"] = {
398774,
},
["Ancient Ballista"] = {
398717,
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
["onInteract Toy 01 T2"] = {
398761,
},
["onInteract Toy 01 T3"] = {
398762,
},
["onInteract Toy 02 T1"] = {
398764,
},
["onInteract Toy 02 T2"] = {
398765,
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
422667,
1277375,
1307057,
},
["[DNT] Inside Northshire Abbey"] = {
398802,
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
["[DNT] Summon Zalethgos"] = {
398867,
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
["Barrier (DNT)"] = {
398982,
},
["Initiate Spec Traits On Spec Swap [DNT]"] = {
398986,
},
["[DNT] Summon Posidriss"] = {
398992,
},
["[DNT] Summon Belastrasza"] = {
398994,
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
["Remove Aura-Learn Special Recipes - Cooking Orc Heritage"] = {
399043,
},
["Pet Toy - Fetch Ball - Has Rubber Fish"] = {
399048,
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
["[DNT] Catch Fish"] = {
399227,
},
["[DNT] Cosmetic Elemental Binding Water Chain Restraint - Rebel Dragonkin"] = {
399231,
},
["Place Toy 03 T2"] = {
399233,
},
["Place Toy 03 T3"] = {
399234,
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
["Scent Trail 1 area trigger"] = {
399297,
},
["[DNT] Conversation - Saurfang Message - Durak"] = {
399298,
},
["Mender's Signal"] = {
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
["[DNT] Mid-quest Clan Removal"] = {
399652,
},
["Paint Everywhere!"] = {
399654,
},
["Physical Shockwave"] = {
399655,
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
["Grilled Talbuk Steak"] = {
399661,
},
["Bee Pollen Accept Aura [DNT]"] = {
399665,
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
["Bottled Magma"] = {
399687,
399688,
},
["[DNT]Slime Trail"] = {
399694,
},
["Throw Fish Food"] = {
399700,
},
["Become Olie"] = {
399696,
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
["[DNT] Summon Healing Wing"] = {
399727,
399728,
},
["Lion's Heritage"] = {
399752,
},
["Heritage of Draenor"] = {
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
["(DNT) Rolie Molie Olie: Override Spells"] = {
399747,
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
},
["Captured Event [DNT]"] = {
399952,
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
["Veil of Pride"] = {
400053,
},
["Cosmic Rapidity"] = {
400059,
},
["Collecting Quill"] = {
400061,
},
["Channel: Arcane to Target AoE [DNT]"] = {
400064,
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
400336,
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
},
["Sparkling Spice Pouch"] = {
400319,
},
["Amplified Quaking Stone"] = {
400323,
},
["Elusive Croaking Crab"] = {
400325,
},
["Glowing Crystal Bookmark"] = {
400327,
},
["Reinforced Pristine Leather"] = {
400328,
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
},
["Call Smoldering Hound"] = {
400356,
432691,
},
["Ancient Ceremonial Trident"] = {
400357,
},
["Bone Slam"] = {
400358,
400362,
400371,
},
["Gnomish Voicebox"] = {
400359,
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
["Traditional Morqut Kite"] = {
400391,
},
["Voraxian's Bulwark"] = {
400396,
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
400411,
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
["Positional Relocation"] = {
400424,
408285,
},
["Hellbeam"] = {
400430,
400431,
402547,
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
["Flamin' Hot"] = {
400441,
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
},
["Summon Durak"] = {
400469,
400470,
},
["[DNT] Out of Bounds"] = {
400471,
1279405,
1282447,
1286574,
},
["Tactical Reload"] = {
400472,
473522,
1301406,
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
462950,
462971,
},
["Plant Banners"] = {
400489,
400491,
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
470581,
},
["[DNT] Ping Birds G03"] = {
400532,
400548,
},
["Wild Synthesis"] = {
400533,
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
["Scouts"] = {
400562,
},
["Eon Dummy [DNT]"] = {
400564,
},
["Self Root - with delay"] = {
400566,
410982,
},
["Event Trigger [DNT]"] = {
400570,
},
["Incense Burner Interacted [DNT]"] = {
400581,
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
["Siphon Oathstone"] = {
410245,
},
["[DNT] Get Ingredients"] = {
400648,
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
["Dragonriding"] = {
400666,
},
["Create Spaulders"] = {
1270705,
},
["Create Bracers"] = {
1270716,
},
["[DNT] Tied"] = {
400677,
},
["Rain of Devastation"] = {
400685,
},
["Create Necklace"] = {
1270707,
},
["[DNT]Missing Incense Ghost Aura"] = {
400694,
},
["Peppered Pufferfish"] = {
400695,
400701,
},
["Shadowflamed"] = {
400697,
400753,
407867,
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
["[DNT] Mark of Wind"] = {
400706,
},
["[DNT] Mark of Lightning"] = {
400707,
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
["[DNT] Begin Blubberwall's Charge!"] = {
400749,
400754,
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
["I'm Gonna Get You!"] = {
400911,
400914,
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
["Impaling Grapnel"] = {
406558,
},
["[DNT] Titan Radiation"] = {
400967,
},
["Attack [DNT]"] = {
400973,
400983,
406769,
409172,
409189,
},
["Siphoned Energy"] = {
400985,
},
["Hellsteel Plating"] = {
411919,
411922,
},
["Summon Elemental Projection"] = {
400987,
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
["Miraculous Recovery"] = {
401043,
440674,
459151,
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
["Stone Dissolver"] = {
401094,
401196,
},
["Shadowflame Vortex"] = {
401096,
},
["Sinister Whispers"] = {
402765,
403588,
410827,
},
["Storm Overload"] = {
1249380,
},
["Phoenix Rush"] = {
401108,
407681,
},
["[DNT] Kat Test Spell"] = {
401111,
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
1275699,
},
["Blazing Spear"] = {
401400,
401401,
401407,
401452,
405686,
405835,
405849,
409749,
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
},
["Corrupted Beasts"] = {
401125,
},
["Wild Treachery"] = {
401126,
},
["Desperate Scream"] = {
401127,
},
["Wild Grip"] = {
401128,
},
["Shadow Elemental Totem"] = {
401129,
},
["Wild Summoning"] = {
401131,
},
["Spirit, Water, and Decay"] = {
401132,
404788,
404808,
404814,
409121,
},
["Wildshift"] = {
405171,
},
["Chaos Dance"] = {
401134,
405284,
405285,
},
["Wild Breath"] = {
404430,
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
1273011,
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
402314,
426908,
},
["Molten Radiance"] = {
409898,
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
},
["[DNT] Whelp Daycare - Whelp Racing - Launch Boost - Black"] = {
401195,
},
["Dragonfire Bomb Dispenser"] = {
401201,
401208,
},
["Spiked Shell"] = {
401209,
},
["Despawn Summoned Vehicle and Cancel Auras [DNT]"] = {
401210,
},
["Crystal Reflection"] = {
401212,
},
["Emptiness Between Stars"] = {
410667,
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
["Ire of Fyrakk"] = {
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
["Golden Ooze"] = {
401240,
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
401262,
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
["Combo Breaker!"] = {
401307,
},
["Countermend"] = {
401310,
401311,
},
["Hellsteel Carnage"] = {
401328,
401331,
401335,
},
["Hijack Ballista"] = {
401320,
},
["Cosmetic - Fish hits water Splash"] = {
401323,
},
["Hatch Viperlings"] = {
401341,
},
["Incinerating Maws"] = {
401348,
401522,
404846,
},
["Ballista Destroy Self [DNT]"] = {
401351,
},
["Epoch Retrieval"] = {
411821,
},
["Experimental Dragon Pack"] = {
401367,
},
["Join the Dragonscale team"] = {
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
["Portal KC Ping [DNT]"] = {
401415,
},
["Air [DNT]"] = {
401416,
401430,
401435,
401438,
},
["Sand Stomp"] = {
401421,
},
["Hide Player"] = {
401426,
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
["Twisted Earth"] = {
401456,
401796,
402902,
407731,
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
401469,
},
["Vial of Flames"] = {
401471,
},
["Pylon Health - Major"] = {
401478,
},
["Fire Fighting Cancel [DNT]"] = {
401479,
},
["Snailcatcher Net"] = {
401486,
},
["Isolation"] = {
401493,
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
401527,
401531,
401598,
401603,
402165,
402171,
},
["Shadowflame Fissures"] = {
408743,
409223,
},
["Glimmering Chromatic Orb"] = {
405620,
},
["Kill Credit: Primalist Portal [DNT]"] = {
401514,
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
401564,
407854,
408778,
},
["Buried In Snow"] = {
401540,
},
["[DNT] Abandon Quest - Let the Healing Begin"] = {
401542,
},
["Snow Ball"] = {
401543,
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
401653,
401676,
402606,
411049,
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
402618,
417544,
},
["Upward Flap"] = {
401671,
},
["Brazier of Madness"] = {
401692,
},
["Glyph of the Chosen Glaive"] = {
401756,
},
["Glyph of the Heaved Armament"] = {
401773,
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
401854,
406729,
},
["Glittering Surge"] = {
401811,
401822,
},
["Volcanic Shield"] = {
401858,
401867,
402066,
},
["Shattered Rock"] = {
401873,
},
["Attachable Steel Plating"] = {
401887,
},
["Terror Claws"] = {
404743,
404744,
406597,
},
["Like Clockwerk"] = {
401909,
},
["Lost Companion"] = {
401938,
},
["Elastic Ooze"] = {
401983,
401985,
402295,
407165,
},
["Disgusting Lotion"] = {
401989,
},
["Spell Upgrade"] = {
402060,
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
402117,
402127,
403288,
411369,
},
["Oily Experiment"] = {
402153,
},
["Obsidian Torrent"] = {
402170,
402225,
},
["Ray of Anguish"] = {
402187,
402191,
402219,
402253,
402260,
402299,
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
},
["Surging Slime"] = {
402209,
402212,
},
["Obsidian Resonance"] = {
402221,
},
["Urn of Knowledge"] = {
402240,
402244,
},
["Molten Scar"] = {
402421,
407517,
},
["Hellsteel Fragment"] = {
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
["Vial of Spore-bound Essence"] = {
402636,
},
["Incinerating Strikes"] = {
402748,
},
["Brutal Retaliation"] = {
402766,
402767,
},
["Frenzied Blows"] = {
402775,
402776,
},
["[DND] Increment Quests Completed Tracker"] = {
402788,
},
["Shattering Spike"] = {
402800,
402805,
402807,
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
["Torrid Upheaval"] = {
402910,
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
["[DNT] 10.1 UG - Ch01 - D1 - Spot 1 (JSS)"] = {
402923,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 2 (JSS)"] = {
402924,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 3 (JSS)"] = {
402925,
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
["Obscure Pastel Stone"] = {
402955,
405257,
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
403007,
},
["Blessed Champion"] = {
403010,
},
["Crystal Focus"] = {
406518,
},
["Forgotten Research"] = {
403013,
403014,
403015,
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
409453,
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
["Despawn Clones [DNT]"] = {
403104,
423101,
},
["[DND] Summon Vehicle"] = {
403114,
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
["Summon Elusive Elder Argali"] = {
403125,
},
["(DNT) Teleport to Dragon Nests"] = {
403129,
412077,
},
["[DND] Notify Player of Envoy Cooldown"] = {
403130,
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
["Transform - Invisible [DNT] TO DEPRECATE"] = {
403204,
},
["Encroaching Lava"] = {
403206,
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
["Applying Antivenom"] = {
403254,
},
["Flat Crystal"] = {
403260,
403261,
403262,
403263,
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
["Restore Aspect's Shadowflame Crest"] = {
403318,
},
["Chaotic Smoke"] = {
403321,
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
408448,
411236,
411242,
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
["Call to Suffering"] = {
403386,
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
["Pirate Time [DNT]"] = {
403438,
},
["[DNT]Elimination Protocol"] = {
403440,
},
["[DNT] Ping Snail"] = {
403444,
},
["[DNT] Quest Push - D1"] = {
403447,
},
["Experimental Sludge"] = {
403449,
},
["Gossip"] = {
403451,
},
["Catastrophic Eruption"] = {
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
409403,
},
["[DNT] Snail Up"] = {
403461,
},
["[DNT] Ping Emberthal 1"] = {
403463,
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
403508,
411298,
},
["Honeypelt Master Sniffing"] = {
403482,
403485,
},
["Astral Formation"] = {
403484,
403490,
403493,
403496,
403510,
403527,
403623,
406974,
},
["Aura: Use Grinding Wheel [DNT]"] = {
403494,
},
["Judgment of Justice"] = {
403495,
},
["Cosmic Ascension"] = {
403505,
403766,
403769,
403800,
403807,
403822,
},
["Zealot's Fervor"] = {
403509,
403512,
},
["Scouring Eternity"] = {
403513,
403618,
403626,
404205,
405591,
406538,
},
["Zip Line Invisibility"] = {
403514,
},
["Embrace of Nothingness"] = {
403525,
403526,
},
["Searing Slam"] = {
406162,
406164,
406186,
406273,
408684,
408691,
411377,
},
["Siphon [DNT]"] = {
403544,
406458,
},
["Dragonwrath, Tarecgosa's Rest"] = {
403552,
},
["Azure Repose"] = {
403553,
},
["Start Ritual"] = {
405072,
405146,
405198,
405199,
406429,
408144,
408157,
408379,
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
["Hellfire Walls"] = {
403571,
403574,
},
["[DNT] Return to Aberrus"] = {
403582,
},
["Spawn Tracking Test - Despawn Summons (ICR)"] = {
403590,
},
["Summon Clockwork Azshara"] = {
403615,
},
["Construction Window: Draconic Phial Cauldron"] = {
403616,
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
403710,
403722,
405422,
405425,
405482,
405483,
405485,
405486,
405497,
},
["The Scarlet Queen"] = {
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
},
["Wrathion's Strength"] = {
403735,
403736,
403738,
},
["Igniting Roar"] = {
404975,
409853,
409854,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Destroyed"] = {
403742,
},
["KCtP: Brave 1 Saved [DNT]"] = {
403744,
},
["Fiery Meteor"] = {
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
["The Timeless One"] = {
403773,
},
["Acidic Fumes"] = {
403776,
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
403964,
407936,
},
["(DNT) Play RTC"] = {
403909,
442339,
},
["[DNT] Enchanting Boss Spawn Spell"] = {
403911,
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
["Deep Focus"] = {
403949,
},
["[DNT] Leatherworking Boss Spawn Spell"] = {
403953,
},
["Hammer and Anvil"] = {
403955,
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
403985,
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
["[DNT] Summon Scared Whelp"] = {
404009,
},
["(DNT) Start Conversation (Ignax)"] = {
404011,
1223257,
},
["Check Artifacts [DNT]"] = {
404013,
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
404068,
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
["Ruptured Vat"] = {
404075,
404082,
},
["[DNT] Blacksmithing Boss Spawn Spell"] = {
404077,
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
404113,
},
["Lunker Bits"] = {
404114,
},
["Skrog Liver Oil"] = {
404115,
},
["Norukk's \"All-Purpose\" Fish Powder"] = {
404116,
},
["Fermented Mackerel Paste"] = {
404117,
},
["Deepsquid Ink"] = {
404118,
},
["Island Crab Jerky"] = {
404119,
},
["Eye of Bass"] = {
404120,
},
["Seven Spices Bruffalon"] = {
404121,
},
["Dragonflame Argali"] = {
404122,
},
["Thrice-Charred Mammoth Ribs"] = {
404123,
},
["\"Volcano\" Duck"] = {
404124,
},
["Greenberry"] = {
404125,
},
["Fresh Dragon Fruit"] = {
404126,
},
["Juicy Bushfruit"] = {
404127,
},
["Dried Coldsnap Sagittate"] = {
404128,
},
["Exquisite Ohn'ahran Potato"] = {
404129,
},
["Flaky Pastry Dough"] = {
404130,
},
["Dark Thaldraszian Cocoa Powder"] = {
404131,
},
["Four-Cheese Blend"] = {
404132,
},
["Rations: Scorpid Surprise"] = {
404133,
},
["Rations: Undermine Clam Chowder"] = {
404134,
},
["Rations: Westfall Stew"] = {
404135,
},
["Rations: Dragonbreath Chili"] = {
404136,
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
["Defy Fate"] = {
404195,
404197,
404240,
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
["[DNT] D2 - Neltharian Relic 03 Conversation"] = {
404212,
},
["Void Fracture"] = {
404246,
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
404294,
404305,
},
["Reach Inside"] = {
404295,
404649,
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
},
["[DNT] Cooking Boss Spawn Spell"] = {
404309,
},
["Removing Meat"] = {
404314,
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
404405,
404417,
},
["(DNT) Cancel Aura - B-b-bombs! In My Backpack?!"] = {
404386,
},
["Costumer"] = {
404387,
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
404474,
},
["Shrink into Vial [DNT]"] = {
404457,
404484,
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
404689,
},
["Null Glimmer"] = {
404691,
},
["Removing Image"] = {
404510,
411047,
},
["Highlord's Wrath"] = {
404512,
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
["[DNT] Carry basket"] = {
404531,
},
["[DNT] Tyr Silver Hand"] = {
404532,
},
["Eruptive Trap"] = {
404537,
404765,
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
408385,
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
["Create Jerky [DNT]"] = {
404580,
},
["Barrier Backfire"] = {
404585,
},
["[DNT] Snowball Animation Controller Aura"] = {
404590,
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
["Spawn Guard [DNT]"] = {
404623,
},
["Slicing Cyclone"] = {
404626,
404630,
},
["Wind Elemental"] = {
404628,
},
["Shadowflame Energize"] = {
404632,
406719,
},
["[DNT] Wrathion Jump"] = {
404635,
},
["Siphon Elemental Power"] = {
404642,
},
["Mach Punch"] = {
404648,
404659,
404665,
404678,
},
["Hard to Port"] = {
404654,
404675,
},
["[DNT] Cancel Pull Aura"] = {
404656,
},
["[DNT] Sabellian Jump"] = {
404668,
},
["Effervesta's Smoke Bomb"] = {
404671,
},
["Grab Swallow"] = {
404674,
},
["Gangway"] = {
404677,
404679,
404685,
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
404711,
},
["[DNT] Void Cosmetics"] = {
404714,
},
["Ebyssian Cleanup - Wrathion [DNT]"] = {
404716,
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
["Sudden Updraft"] = {
404737,
405215,
406025,
407255,
407256,
},
["Cataclysm Crushing"] = {
404740,
},
["OUCH!"] = {
404742,
},
["Instrument of Retribution"] = {
404752,
},
["Shimmermaw Trigger [DNT]"] = {
404761,
},
["Destroy [DNT]"] = {
404763,
413132,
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
["Crush Earth"] = {
404780,
404938,
},
["Fyrakk is Approaching"] = {
404790,
},
["[DNT] Cancel Release Snakes Button Aura"] = {
404791,
},
["[DNT] Invis Tyr"] = {
404810,
},
["Terror Shanty"] = {
404815,
},
["[DNT]Grant Effervesta Found Kill Credit"] = {
404816,
},
["Flow Like Water"] = {
404915,
},
["[DNT]Trigger Queen to Walk"] = {
404823,
},
["[DNT] Root Self Cancel (Sabellian)"] = {
404832,
},
["Gather Evidence [DNT]"] = {
404842,
},
["Wind Resistance"] = {
404853,
},
["Damage Increases Speed Aura"] = {
404856,
},
["Spore Tender"] = {
405727,
405728,
405729,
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
["[DNT] Paint Pool"] = {
404918,
},
["Geyser Salvo"] = {
404919,
404924,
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
["[DNT] Root Self Cancel (Wrathion)"] = {
404956,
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
["[DNT] Pull Kite Beam"] = {
405017,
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
407452,
408559,
412045,
413550,
1232578,
1292506,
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
405764,
405765,
405766,
},
["Rotting Hat"] = {
405081,
},
["Smoldering Rage"] = {
406144,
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
["Crustaceous Hex"] = {
406675,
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
["[DNT] Summon Chilled Squirrel"] = {
405145,
},
["Test Spell 1 [DNT]"] = {
405162,
415420,
1223653,
1231365,
},
["Fatal Fixation"] = {
405166,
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
405204,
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
["[DNT]Banish Nevroll"] = {
405234,
},
["Sytorian Death [DNT]"] = {
405239,
},
["Teleport to Reorient Player [DNT]"] = {
405254,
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
["Arcane Splicer"] = {
405281,
405341,
},
["Snip, Snip!"] = {
405288,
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
["Quaking Roar"] = {
405332,
405336,
405349,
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
["Emerald Infusion"] = {
405352,
},
["Drop Shield [DNT]"] = {
405354,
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
405421,
},
["Chapter Skip Prompt (DNT)"] = {
405429,
405585,
},
["Gloom Conflagration"] = {
407293,
},
["Tactical Destruction"] = {
405438,
406202,
406205,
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
405446,
},
["Prismatic Infusion"] = {
405451,
},
["Primordial Infusion"] = {
405453,
},
["Stone Infusion"] = {
405455,
},
["Dragonfire Traps"] = {
405459,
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
405600,
410019,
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
["Choosing Rosy"] = {
405506,
},
["Choosing Slimes"] = {
405523,
},
["Choosing Gregg"] = {
405529,
},
["Monk Windwalker 10.1 Class Set 4pc"] = {
405544,
},
["Priest Holy 10.1 Class Set 2pc"] = {
411097,
},
["Warrior Arms 10.1 Class Set 4pc"] = {
410191,
410694,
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
405676,
405678,
405679,
405689,
405690,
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
["Illusory Adornment: Spores"] = {
405658,
},
["Ash"] = {
405654,
405655,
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
},
["Check for Players - 100 Yards - Checks Channel"] = {
405700,
},
["Swirling Shadowflame"] = {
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
["Offer Purple Hakkari Bijous"] = {
405738,
},
["Offer Orange Hakkari Bijous"] = {
405739,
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
["Carrying Body [DNT]"] = {
405782,
},
["Throw Off!"] = {
405784,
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
["Green Dragonflight Cover [DNT]"] = {
405796,
},
["Summon Boarders [DNT]"] = {
405797,
},
["Chest Cover [DNT]"] = {
405800,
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
["[DNT] Whelp Daycare - Whelp Racing - Red - Launch (OJF)"] = {
405848,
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
405891,
405912,
406130,
411125,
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
["Collapsed Shadows"] = {
405939,
},
["Seething Descent"] = {
405961,
406059,
},
["Temporal Shear"] = {
405944,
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
["Agrul Move to Location Ping"] = {
406103,
},
["Dig Here!"] = {
406104,
},
["Helpful Drogbar"] = {
406105,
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
["Stolen Loot!"] = {
406142,
473536,
},
["Inspecting Loot"] = {
406143,
473535,
},
["Shadowlava Blast"] = {
406332,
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
406322,
},
["Heart of the Crusader"] = {
406154,
},
["Teachings of the Light"] = {
406156,
},
["Divine Auxiliary"] = {
406158,
},
["Lava Vortex"] = {
406160,
},
["Dragonscale Cataloging Camera"] = {
406174,
406175,
406176,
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
["[DNT] Talking Head Conversation Step 20"] = {
406211,
},
["Healing Burst"] = {
406217,
},
["Scene Over [DNT]"] = {
406223,
406239,
406245,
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
["S1 - Battle RP Starts, Boss Conversation"] = {
406249,
},
["Evidence Marker [DNT]"] = {
406256,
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
418095,
418113,
418114,
433832,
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
["[DNT] DEBUG - Break Chain"] = {
406353,
},
["Totem Missiles [DNT]"] = {
406355,
406379,
},
["[DNT] DEBUG - Ignara Flight Paths"] = {
406371,
},
["Mastery: Timewalker"] = {
406380,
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
["Motes of Oblivion"] = {
406416,
},
["Remove Fruit Aura [DNT]"] = {
406417,
},
["Crushing Impact"] = {
406431,
406806,
},
["[DNT] Balloon Ride End"] = {
406437,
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
},
["Remove Feast Aura [DNT]"] = {
406456,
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
["Azure Assault"] = {
406529,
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
["Timeline Scene [DNT]"] = {
406563,
419135,
},
["Dragon Breath [DNT]"] = {
406574,
406575,
},
["Burning Miasma"] = {
406587,
},
["Call Ignara (North)"] = {
406590,
},
["Call Ignara"] = {
406591,
},
["Ruinous Melt"] = {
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
["[DNT] Have Disguise"] = {
406638,
},
["Suffering Well"] = {
406640,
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
["10.1 - Professions - Blacksmithing - Legendary - Unlearn Crafter Legendary Recipe"] = {
406684,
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
["Summon Adventurer"] = {
406733,
},
["Out of Space"] = {
406734,
407521,
411215,
1234552,
1234553,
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
["[DNT] Despawn Djaradin Elder World Bosses"] = {
406751,
},
["Magmaball"] = {
406757,
408517,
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
["Ping Passenger 4"] = {
406867,
},
["Emergency Response"] = {
406869,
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
["Regenerative Chitin"] = {
406907,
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
413642,
414383,
415787,
415804,
415806,
415808,
417407,
417470,
417471,
417483,
417502,
417865,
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
["10.1 - Professions - Jewelcrafting - Legendary - Unlearn Crafter Legendary Recipe"] = {
406996,
},
["Shooting Star"] = {
407003,
},
["Summon Automated Defense Orb"] = {
407004,
},
["EZ-Thro Polarity Bomb"] = {
407006,
},
["Vigorous Gale"] = {
407009,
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
407219,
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
407041,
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
["Despawn All Clones, Cancel Aura, Cancel Conversation [DNT]"] = {
407059,
},
["Reverent Flames"] = {
407060,
407061,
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
407515,
},
["Ambush Start 001"] = {
407091,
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
410984,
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
["Wrath of the Elders"] = {
407245,
407258,
},
["Banana Whirl"] = {
407250,
1240350,
},
["Kill Credit: Wave Complete [DNT]"] = {
407252,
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
["Leave Vehicle Ping Summons [DNT]"] = {
407301,
},
["Cosmetic - Void Elemental Spawn [DNT]"] = {
407305,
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
["Cataloger's Camera [DNT]"] = {
407392,
},
["[DNT] Kite Piece Invis"] = {
407394,
},
["[DNT]Trigger Cinnam to Walk"] = {
407397,
},
["Cleansing Ritual"] = {
407402,
408171,
},
["[DNT] Slow 60%"] = {
407403,
},
["In the Rhythm"] = {
407404,
407405,
461797,
},
["[DNT] 3 Current Bounces"] = {
407427,
},
["[DNT] 4 Current Bounces"] = {
407439,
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
["Titan Vault Personal Phase 2"] = {
407473,
},
["Despawn Personal Phase 2"] = {
407474,
},
["Templar Strike"] = {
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
},
["Empowered Rivalry"] = {
407563,
407567,
},
["[DNT] Mushrooms in Box Visual 7"] = {
407565,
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
},
["Frothing Lava"] = {
407606,
407607,
407622,
407629,
411825,
},
["Malignant Transferal"] = {
413454,
413468,
415108,
415121,
415139,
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
428473,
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
407842,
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
["Plot the Future"] = {
407866,
420358,
},
["Anachronism"] = {
407869,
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
407887,
},
["Drogbar Rocks"] = {
407896,
},
["[DNT]Effie Clues Kill Credit"] = {
407898,
},
["Drogbar Stones"] = {
407904,
407907,
},
["[DEP]"] = {
407905,
},
["Delivery!"] = {
407908,
407910,
},
["[DNT]Cancel Aurantia Guardian"] = {
407909,
},
["Might of the Drogbar"] = {
407913,
407914,
},
["Kobold Chaos"] = {
407916,
},
["Ebon Destruction"] = {
408270,
408420,
},
["Whelpling Shadowflame Crest Fragment Acquisition Kill Credit [DNT]"] = {
407922,
},
["[DNT] Kiln Tempering"] = {
407928,
},
["Annuna"] = {
414181,
},
["(DNT) Kill Credit - Dragon Nests Cage Opened"] = {
407941,
},
["Shadowflame Rockets"] = {
408011,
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
["Sundered Earth"] = {
407979,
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
},
["Burning Eyes [DNT]"] = {
408012,
},
["Burning Breath [DNT]"] = {
408016,
},
["[DNT]Final Aurantia Move Spell"] = {
408033,
},
["[DNT] Talking Head Conversation Step 2b"] = {
408037,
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
458742,
1320809,
},
["[DNT] Complete Treasure Mouse 2"] = {
408065,
},
["[DNT] Complete Treasure Mouse 3"] = {
408068,
},
["[DNT] Complete Treasure Mouse 4"] = {
408069,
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
["Burner Interact Blocked [DNT]"] = {
408082,
},
["Take Trunk Key"] = {
408086,
},
["Debilitating Words"] = {
408087,
},
["Debilitating Disease"] = {
408089,
},
["Debilitating Swarm"] = {
408090,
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
["Rolling Aura"] = {
408101,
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
["Ruptured Veil"] = {
410822,
},
["[DNT]Aura for POI Blob Condition A Bitter Pill to Swallow"] = {
408137,
},
["[DNT]Cancel Dead Swallow Aura"] = {
408138,
},
["Show Gains"] = {
408143,
},
["[DNT] Crystal Visual"] = {
408145,
466156,
},
["[DNT] Revert Tutorial status"] = {
408148,
},
["Aberrus Entrance RP Conversation Scene 11"] = {
408152,
},
["Aberrus Entrance RP Conversation Scene 13"] = {
408154,
},
["07b - final credit"] = {
408155,
408156,
},
["Aberrus Entrance RP Conversation Scene 14"] = {
408162,
},
["Aberrus Entrance RP Conversation Scene 15"] = {
408164,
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
["Remove DoTs"] = {
408217,
416134,
416136,
416675,
416706,
},
["[DNT] Test Sound Infinite Dragon Channel Beam"] = {
408235,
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
["Domineering Demons"] = {
408256,
},
["Salverun"] = {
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
["Essence Destruction"] = {
408268,
},
["[DNT] Blue Crystal Visual"] = {
408274,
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
["[DNT] Water Bubble Channel Omni"] = {
408287,
},
["Shadowed Belt Clasp"] = {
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
["Burning Ice Water Visual"] = {
408315,
},
["Spore-Infused Combat Bandage"] = {
408316,
},
["Undulating Sporecloak"] = {
410233,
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
["Shadowed Impact Buckler"] = {
410227,
},
["Bedtime Rewind"] = {
408327,
},
["Ping Passenger 2 [DNT]"] = {
408331,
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
408372,
408373,
},
["Wrath of the Frostwyrm"] = {
408368,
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
["Predator Revealed"] = {
408468,
411344,
},
["Dreamstate"] = {
408471,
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
413395,
},
["Challenge Points"] = {
408590,
},
["Step 4 Combat Critical  (DNT)"] = {
408594,
},
["Time of Day (DNT)"] = {
408597,
},
["10.1 Underground - Campaign - Ch 6 - Wrathion Seated COSMETIC (SMART)"] = {
408606,
},
["Underlight Globe"] = {
408984,
},
["Volatile Crystal Shard"] = {
409002,
409003,
},
["[DNT] Spawn Booterang"] = {
408610,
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
},
["Fractured Crystalspine Quill"] = {
408903,
},
["Winds of Life"] = {
408626,
},
["Water Nova [DNT]"] = {
408628,
},
["[DNT] Whelp Dash"] = {
408629,
408759,
},
["Drakeforged Magma Charm"] = {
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
["Charring Embers"] = {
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
["Iron Guard"] = {
408676,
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
["[DNT] Test Sound Shadowflame Channel Beam"] = {
408726,
},
["[DNT] Test Sound Shadowlava Channel Beam"] = {
408727,
},
["[DNT] Test Sound Shadowlava Channel Omni"] = {
408729,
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
["Crimson Flight"] = {
408760,
},
["Ruby Exhaustion"] = {
408761,
},
["Volcanic Totem"] = {
1228141,
1228162,
1230340,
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
["Afflicted"] = {
409406,
410498,
},
["[DNT] Channel to Totem"] = {
408812,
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
["Elder Magma Lure"] = {
408912,
},
["[DNT] Spore Loc Found"] = {
408914,
},
["Play Feral Hide Drums"] = {
408918,
},
["[DNT] Power Stack Test + Credit Tracker"] = {
408922,
},
["[DNT] Reverse Cast Ride Seat 1 - Wrathion"] = {
408925,
},
["Corrupted Flames"] = {
470226,
},
["[DNT] Random Event Cooldown"] = {
408935,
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
["Q09 - Market Event"] = {
408974,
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
["Q09 - Boxers - Fight Offer Ping"] = {
409008,
},
["[DNT] Holding Shovel"] = {
409015,
},
["Earthquake Unearthed"] = {
409019,
},
["Rambling with Rupert - WQ [DNT]"] = {
409020,
409021,
},
["Niffen Emergence"] = {
409029,
},
["Niffen Submerging"] = {
409031,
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
},
["Threat Ping [DNT]"] = {
409043,
1283315,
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
["Potion of Healing"] = {
409065,
},
["[DNT] Invisibility Channel"] = {
409072,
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
["[DNT] Summon Muster"] = {
409122,
},
["[DNT] Cast Summon Muster"] = {
409124,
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
},
["[DNT] Cancel Stun"] = {
409141,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT] - PH"] = {
409146,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT] - PH"] = {
409148,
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
["Bestow Ancient Memories"] = {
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
409296,
},
["Personal Detection Area Trigger [DNT]"] = {
409262,
},
["Retrieve Sphere"] = {
409264,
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
["Recharge Vigor"] = {
409295,
409302,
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
["Q09 - Start Drogboxer Sparring"] = {
409310,
},
["Start Excavation Ping (DNT)"] = {
409312,
435221,
435226,
},
["[DNT] Channel to Major Find"] = {
409314,
},
["Stop Excavation Ping (DNT)"] = {
409316,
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
["Tidewaters"] = {
462424,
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
409415,
},
["Shadow and Flame"] = {
409385,
1221695,
1221698,
1222390,
},
["Lifting Weights"] = {
409389,
431718,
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
409600,
410762,
},
["The Voice Beckons"] = {
409442,
},
["Voice of the Silent Star"] = {
409443,
411780,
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
["DNT - Loamm Niffen - Rank 19 Unlock Quest"] = {
409466,
},
["Drake Helms"] = {
409471,
},
["Afflicted Soul"] = {
409489,
},
["Fury of Fyrakk"] = {
409486,
409498,
410090,
410091,
410092,
},
["Inspired Word"] = {
409479,
},
["Poisoned Edges"] = {
409587,
},
["Convo [DNT]"] = {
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
["Cosmetic - Sleep Zzz - Very Small Zs - Snail"] = {
409491,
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
["Expedition Compensation"] = {
409646,
},
["Brewing..."] = {
409650,
438979,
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
["Holy Infusion"] = {
409681,
},
["Enchant Fire"] = {
409683,
},
["Shadow Freeze"] = {
409685,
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
409704,
},
["Toss!"] = {
409707,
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
458036,
},
["[DNT] Agrul Dig"] = {
409767,
},
["[DNT] Wearing Glasses"] = {
409771,
},
["Glacial Temper"] = {
409772,
},
["[DNT] Throw Seeds"] = {
409773,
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
1265413,
1269188,
},
["Flame's Fury"] = {
409964,
},
["[DNT] Neltharion Stats"] = {
409970,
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
["Shadowflame Energy"] = {
410073,
},
["Soulfang Vitality"] = {
410082,
},
["Vacuum Dissonance"] = {
410088,
},
["Drink Drogbar"] = {
410128,
},
["Tom"] = {
410130,
},
["Thrown Mug"] = {
410133,
},
["Phiary's Fiery Stew"] = {
410135,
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
411205,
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
["Radiant Barrier"] = {
410249,
},
["Perilous Fate"] = {
410253,
},
["Overlord"] = {
410260,
1281364,
1281365,
},
["Agonizing Refreshment"] = {
468484,
},
["[DNT] Spellvis for Spectral State"] = {
410268,
},
["Clinging Void"] = {
410270,
1257597,
1257599,
1257602,
1257604,
},
["Summon Drogbar Helper"] = {
410273,
410274,
410282,
410283,
},
["Lump of Flesh"] = {
410279,
410286,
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
["Flaming Cudgel"] = {
410351,
410353,
},
["Stretch Time"] = {
413924,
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
["Scale Block Self Ping [DNT]"] = {
410419,
},
["Remove 1 Stack: Progress + Reaction (Ping Clones+Summon) [DNT]"] = {
410420,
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
["Relentless Torment"] = {
410511,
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
["Mettle"] = {
410531,
410532,
410964,
},
["Falling Embers"] = {
410537,
410538,
421329,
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
},
["Prolong Life"] = {
410687,
},
["Shattered Conduit"] = {
410889,
},
["Burning Anticipation"] = {
410692,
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
["Powered [DNT]"] = {
410778,
410779,
},
["[DNT] Wagon Area Trigger"] = {
410780,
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
411152,
},
["Murloc Target Marker"] = {
410795,
},
["Chaotic Stench"] = {
410800,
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
1216458,
},
["Guardian Protection [DNT]"] = {
410851,
},
["Egg Movement"] = {
410852,
},
["Cosmetic - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
410874,
420385,
},
["Displacement Strike"] = {
410875,
},
["Ebyssian Transform: Dragon -> Visage - NO ROAR VERSION [DNT]"] = {
410877,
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
417403,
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
},
["P.U., Stinky"] = {
410930,
410932,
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
413964,
413965,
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
410968,
413294,
},
["[DNT] Dirt Mound"] = {
410954,
},
["Newsy Balloon [DNT]"] = {
410956,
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
["Cloud Guard"] = {
411000,
},
["Skyfall Star"] = {
411016,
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
1235099,
1240478,
1243001,
},
["Teleport: Azmourne"] = {
411080,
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
["Scent Bomb"] = {
411112,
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
["[DNT] Summon Sovenir Bag (MDE)"] = {
411142,
},
["Gold Eruption"] = {
411161,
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
["Ignara's Flame"] = {
411230,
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
["[DNT] Whimsical Whiff"] = {
411294,
},
["Loud and Angry Bat"] = {
411304,
},
["Lithic Disgorge"] = {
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
["Feed Magmorax"] = {
411368,
},
["Summon Djaradin Spirit Duo - A"] = {
411373,
},
["Image of Neltharion"] = {
411388,
411389,
},
["Entangling Kelp"] = {
411394,
},
["Fel Crystal Empowered"] = {
411398,
411456,
},
["Spectral Smack"] = {
411404,
},
["Bubbly Barrage"] = {
411596,
411597,
411604,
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
["Fyrakk Assaults: Smoke Preload"] = {
411463,
},
["Snaily Sickness"] = {
411466,
},
["[DNT] Peeved Reboot Heal"] = {
411468,
},
["Scan Target Cancel [DNT]"] = {
411475,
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
["Successful Expedition"] = {
411552,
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
["Fell Crystal Toss"] = {
411570,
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
["Moledeka 3000"] = {
411588,
411589,
},
["Recently Scanned"] = {
411592,
},
["[DNT] Kagni Visuals"] = {
411599,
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
["Frost Orb [DNT]"] = {
411645,
},
["Fire Orb [DNT]"] = {
411646,
},
["[DNT] Candle Visual"] = {
411651,
},
["Seated (Ground) Talk>Talk [DNT]"] = {
411654,
},
["Conversation Aura: Seated Talk - Niffen [DNT]"] = {
411655,
},
["Weighty Arguments"] = {
411658,
411667,
},
["Baa'lial"] = {
411660,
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
["Combine Fragments"] = {
411838,
},
["[DNT] Disarm"] = {
411741,
413609,
420662,
420675,
},
["True Sight"] = {
411745,
421141,
},
["Specimen Vial Stalker RP Transform [DNT]"] = {
411746,
},
["Elementium Shards"] = {
411748,
411749,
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
["Visual: Wrathion Reading [DNT]"] = {
411766,
},
["[DNT] Wrathion Tome - Gives To Player"] = {
411771,
},
["Leave Lava Ball"] = {
411776,
},
["[DNT] Q02 - Despawn Clone"] = {
411779,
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
["Flamin' Ring of Flashiness"] = {
411826,
},
["[DNT] Pylon Knockback"] = {
411796,
},
["[DNT] Honeypelt Throws Bait"] = {
411797,
},
["Mote of Nasz'uro"] = {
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
411839,
},
["[DNT] Swimming in Lava"] = {
411857,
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
["Shadow Canister"] = {
411902,
411903,
},
["Flame Canister"] = {
411906,
411909,
},
["Grand Vizier Ertan VFX"] = {
411915,
},
["Dreadfire Emission"] = {
411918,
},
["Shattered Hellsteel"] = {
411921,
},
["Drilljaws"] = {
411923,
411924,
},
["Cosmic Elevation"] = {
411927,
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
},
["[DNT]Shadowflame Aura Visual"] = {
411962,
},
["[DNT]Stun Self 5s"] = {
411967,
},
["Scales Collected"] = {
411984,
},
["[DNT] Field Despair Bot Knockback"] = {
411986,
},
["Cosmetic Visual [DNT]"] = {
421433,
},
["Tempoboosted Melee"] = {
412011,
412017,
},
["[DNT] Mass Disintegration"] = {
412014,
412069,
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
["Light Trigger - Player"] = {
412037,
},
["Treasure Goblin Appears!"] = {
412038,
},
["Lava Rush"] = {
412047,
423406,
},
["Light Maintain Aura - Player"] = {
412048,
},
["Timerip"] = {
412065,
},
["[DNT]Deactivate Dragonfire Traps Aura"] = {
412070,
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
["Purification Sphere"] = {
412089,
},
["Stomp Creature"] = {
412094,
},
["[DNT] Player Cast Robot Magnet Aura - Enter"] = {
412102,
},
["Seismic Survey"] = {
412105,
412119,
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
418418,
418435,
},
["Temporal Strike"] = {
412135,
412136,
412137,
412138,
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
412186,
412187,
412213,
},
["Electro-Juiced Gigablast"] = {
412200,
},
["Shrouding Sandstorm"] = {
412212,
412215,
412238,
412242,
412244,
412708,
412709,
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
["Wounded Watcher Heal Watcher"] = {
412229,
},
["Crate Run"] = {
412241,
},
["Arcane Displacement"] = {
412252,
412275,
412276,
},
["Lingering Light"] = {
412265,
},
["[DNT] No Laughing Matter Guardian - Thomas"] = {
412266,
412267,
},
["Darkflame Storm"] = {
412288,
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
["Darkflame Quills"] = {
412313,
412332,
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
["Light Personal Item (5 Charge)"] = {
412347,
},
["Empowered Temporal Gossamer"] = {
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
412361,
},
["Attica's Light"] = {
412363,
426361,
},
["Rupturing Earth"] = {
412366,
412372,
412394,
420476,
420477,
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
["[DNT] Molten Vortex"] = {
412407,
},
["Clock 'Em Knock 'Em"] = {
412408,
},
["Gastronomic Alchemy"] = {
412414,
},
["Crystalline Radula"] = {
412420,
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
["Risen"] = {
412468,
},
["[DNT] Cover Death Transformation"] = {
412472,
},
["Cryomancer Hat"] = {
412484,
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
412628,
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
431260,
431261,
431262,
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
["Close Enough"] = {
412701,
},
["Close Enough Cancel"] = {
412702,
},
["Show Me Your Strength"] = {
412716,
417080,
},
["[DND] Quest Credit Check"] = {
412717,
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
["Anachronistic Decay"] = {
412768,
},
["[DNT] Cancel Bear Cub Aura"] = {
412771,
},
["Corrupted Dominion"] = {
412772,
412794,
},
["Drum Solo"] = {
412775,
412778,
412781,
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
["[DNT]Unstable Embers"] = {
413110,
},
["Blistering Eruption"] = {
412895,
412901,
412903,
412905,
1241114,
1241116,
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
1239887,
},
["Analyzing Goblet"] = {
412910,
},
["Light Charging Missile (Visual) Pt1.  (MDE)"] = {
412911,
},
["[DNT] Q01 - Relic Visual"] = {
412913,
},
["[DNT] Evil Chromie - Track Player Clones Spawned"] = {
412915,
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
["Mannequin Charm"] = {
413036,
413038,
},
["Combine Flame"] = {
413037,
413040,
},
["[DNT] Ghoul Random Leap"] = {
413035,
},
["[DNT] Ghoul Leap"] = {
413039,
},
["[DNT] Ghoul Kill and Eat"] = {
413042,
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
413112,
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
413130,
413137,
413138,
},
["Blistering Roar"] = {
467176,
},
["Shadowlava Swing"] = {
413135,
},
["Cyclone Shield Fragment"] = {
413157,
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
},
["[DNT] Summon Aggro Helper"] = {
413173,
472749,
1213722,
},
["Temporal Volley"] = {
413177,
413193,
413195,
413196,
413202,
413220,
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
["[DNT]Neldris Vat Break Periodic"] = {
413206,
},
["Summon: Shadow-Blind Spiderling"] = {
413207,
413216,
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
["Skyfall Storm"] = {
413262,
},
["Skyfall Nova"] = {
413263,
},
["Electric"] = {
413270,
413327,
},
["Voltaic Strike"] = {
413281,
413282,
413283,
413284,
413288,
413300,
},
["Scourgestones"] = {
413285,
},
["Downburst"] = {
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
["[DNT] Stun Aura"] = {
413333,
},
["Wound-Binding Flame"] = {
413334,
},
["Shadowflame Meteor"] = {
413340,
413341,
413345,
413346,
},
["[DNT] Land In Rift"] = {
413344,
},
["Heal Ping"] = {
413347,
},
["Lava Ejection"] = {
413351,
413360,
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
["Glyph of the Shath'Yar"] = {
413413,
},
["[DNT] Conversation: Q02 Pre-Quest"] = {
413414,
},
["Disassemble"] = {
413418,
},
["Augmentation"] = {
413420,
},
["Empower Commission"] = {
413424,
},
["Rippling Anthem"] = {
413426,
},
["Infinite Loop"] = {
413436,
},
["Launch Evoker 3rd Spec"] = {
413441,
413484,
},
["Drowsy Expulsion"] = {
426851,
},
["Life Ward"] = {
413443,
423459,
425794,
428983,
428984,
},
["Dragonmaw Detection"] = {
413452,
},
["Storm's Edge Delay"] = {
413455,
},
["Timeport to Dun Algaz"] = {
413459,
},
["Valunei Protected"] = {
413461,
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
420898,
420915,
420920,
423360,
423370,
423455,
423456,
425120,
425214,
},
["Attack Flame"] = {
413485,
},
["Dream Tether"] = {
413486,
413572,
422076,
422143,
422147,
422167,
423854,
},
["[DNT] Hot Potato Vehicle Aura"] = {
413526,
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
413767,
413768,
413776,
},
["Verdant Matrix"] = {
418423,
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
["Aiming"] = {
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
414838,
},
["[DNT] Hadwin Reacts to  Rotpaw Death"] = {
413713,
},
["[DNT] Update Phase Shift"] = {
413714,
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
["(DNT) Channel: Void Ray"] = {
413826,
},
["Collect Grain"] = {
413828,
},
["Slither Crash"] = {
417532,
},
["Travelling"] = {
413832,
418261,
418264,
424382,
},
["Flame Conversion"] = {
417840,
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
["(DNT) Eyes of N'zoth"] = {
413870,
},
["Toxic Rain"] = {
413875,
413885,
413887,
413947,
1300710,
1300711,
1300712,
1300713,
1307316,
1307317,
1307318,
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
["Animated Harvestbot"] = {
413907,
},
["Valiant Headbutt"] = {
413909,
},
["Party Imp"] = {
413912,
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
["Killed Fel Illidan [DNT]"] = {
413921,
414246,
},
["Party Hat[DNT]"] = {
413926,
},
["[DND] On Quest Complete"] = {
413929,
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
["Fungal Mound"] = {
414101,
},
["Fungal Mass"] = {
414102,
},
["[DNT] Dowsing - Concord Observatory"] = {
414104,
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
["Overflowing Light"] = {
414127,
461244,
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
},
["[DNT] TRAIN IF NEEDED"] = {
414142,
},
["Smothering Shadows"] = {
422811,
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
414176,
},
["Cataclysmic Obliteration"] = {
414285,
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
["[DNT] Destroy Creature"] = {
414215,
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
["Summoned Remy Harvester - Abandon Vehicle"] = {
414313,
},
["Emergency Bomb Override Stick"] = {
414314,
},
["Bug Broiler"] = {
414317,
},
["Idol on Head"] = {
414320,
},
["Idol Direction"] = {
414322,
},
["[DNT] Create Quest Item"] = {
414325,
},
["Remy Jump"] = {
414335,
414344,
},
["Drenched Blades"] = {
414336,
414339,
},
["Idol of Ohn'ahra"] = {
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
414371,
},
["[DNT] Despawn Family Clones"] = {
414373,
414471,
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
["[DNT] Spellvis for Pitted Blade"] = {
414429,
},
["Shining Righteousness"] = {
414443,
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
["Disquieting Presence"] = {
414505,
},
["[DNT] Kill Shade on Removal"] = {
414518,
},
["Mark of Fyr'alath"] = {
422805,
},
["Stonecracker Barrage"] = {
414604,
414605,
414656,
416717,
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
["Flower Trail"] = {
414584,
414587,
414588,
424618,
},
["Lavaball"] = {
414586,
},
["Riverbed - Clear All + Despawn [DNT]"] = {
414594,
},
["Wing-Melting Flames"] = {
414603,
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
414659,
},
["Fishy Smash"] = {
414665,
},
["Found Supplies"] = {
414667,
414682,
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
["Piercing Torment"] = {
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
414857,
414858,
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
["Torch Aura (beam)"] = {
414868,
},
["Hidden Lasher"] = {
414871,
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
416679,
},
["Warstrikes"] = {
414951,
},
["Killed Mite Event [DNT]"] = {
414941,
},
["Illusory Adornment: Dreams"] = {
414947,
},
["[PH] Torch Area Trigger (locked object)"] = {
414948,
},
["Torch Aura (beam) Locked Object"] = {
414954,
},
["[DNT] Niffen Wagon - Full, Meat"] = {
414956,
},
["[DNT] Hologram Aura"] = {
414958,
1225831,
1259857,
},
["[DNT] Travard Returns"] = {
414960,
},
["[DNT] Summon Hologram"] = {
414961,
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
["Time Displaced Ripple"] = {
414970,
},
["[DNT] Test Glide Events Relative to Max Velocity Mod"] = {
414971,
},
["Scorching Roots"] = {
417660,
417662,
417663,
418654,
422614,
},
["Time Displaced Invisi-Ripple"] = {
414978,
},
["Killed Titan Boss [DNT]"] = {
414984,
},
["Drenching Orb"] = {
414998,
414999,
415000,
415017,
415145,
417269,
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
["Incarnate Death"] = {
415245,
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
["Portal to Exoramas"] = {
415164,
},
["Stabilizing Wards"] = {
415166,
},
["\"Borrowing\" Book"] = {
415167,
},
["Wake Up!"] = {
415174,
415177,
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
},
["Summon Wave"] = {
415191,
},
["Moontired"] = {
415192,
},
["Killed Scourge Boss [DNT]"] = {
415194,
},
["Eye of Kilrogg Aura Cance - Selfl [DNT]"] = {
415198,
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
420890,
423094,
423357,
425746,
425772,
425773,
425778,
425781,
427136,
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
418135,
},
["Gathering Flames"] = {
415263,
415265,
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
415410,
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
415313,
415316,
415318,
415330,
416342,
},
["Entangling Sprout"] = {
415307,
},
["Burning Germination"] = {
415310,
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
["Arcane Channeling w/ Portal"] = {
415440,
},
["[DNT] Kill Credit: Bear Cleansed"] = {
415443,
},
["[DNT] Escort: Talked with Maiev"] = {
415447,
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
["Destroy Bomb"] = {
415500,
415501,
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
["[DNT] Tree Defender Aura"] = {
415514,
415542,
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
},
["Impenetrable Shield of the Light"] = {
415721,
415722,
},
["[DNT] Listener"] = {
415772,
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
["Slumbering"] = {
415854,
},
["Ember Curse"] = {
415858,
415861,
415862,
415923,
415925,
415941,
415944,
415955,
415956,
415958,
415960,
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
424065,
},
["Dreaming Devotion"] = {
416120,
416122,
416123,
416127,
},
["Rotting Pool"] = {
416067,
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
["Harvester - Speak"] = {
416140,
},
["Plague Exposure"] = {
416142,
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
416694,
},
["[DNT] Bloody Time Rift Aura"] = {
416222,
},
["Dwarven Medicine"] = {
419775,
421373,
449197,
458119,
460909,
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
["Malefic Impact"] = {
416341,
},
["[DNT] Book Storm"] = {
416353,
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
["[DNT]Cancel Green Whelp Intro Conversation"] = {
416365,
},
["[DNT] Book Storm Area Trigger FX"] = {
416367,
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
["[DNT] Test Required Mount Capability Flags"] = {
416707,
},
["[DNT] Ping: Start Ceremony"] = {
416711,
},
["[DNT] Play Scene: Facial Marking Runes"] = {
416712,
},
["Intensifying Flame"] = {
416714,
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
["Ensnaring Toss"] = {
416750,
},
["[DNT] Test Sound Titan Channel Omni"] = {
416756,
442996,
},
["[DNT] Ice Block Aura"] = {
416762,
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
["Idol Seat - Get Targets"] = {
416866,
},
["Lightforge's Inspiration"] = {
416872,
416873,
},
["As Was Foreseen"] = {
416874,
},
["[PH] Interact with Idol Objective"] = {
416878,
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
["[DNT] Sentinel React"] = {
417047,
},
["Prophetic Stonescale"] = {
417139,
},
["Infused Hourglass"] = {
417140,
},
["Moontouched Vestments"] = {
417130,
},
["Rage of Fyr'alath"] = {
417132,
420564,
},
["Grab Hourglass"] = {
417133,
},
["Add Ingredient D"] = {
417143,
},
["Blow Dry"] = {
417150,
417151,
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
417333,
},
["[DNT] Dowsing - Tutorial - Zenata Specs Scene"] = {
417306,
},
["Pausing Time"] = {
417309,
419298,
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
["Severed Spirit"] = {
417616,
},
["Unparalleled"] = {
417360,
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
["[DNT] Cancel Scene"] = {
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
1284470,
},
["Giving Farewell [DNT]"] = {
417408,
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
417446,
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
417457,
},
["Accelerating Sandglass"] = {
417452,
417458,
},
["Dream Rend"] = {
419161,
420644,
},
["Wrathion Invites to Valdrakken [DNT]"] = {
417459,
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
["Frigid Empowerment"] = {
417487,
417488,
},
["Numbing Blast"] = {
417490,
},
["Cryopathy"] = {
417491,
},
["Coldest Snap"] = {
417493,
},
["[DNT]Searing Slam Lockout Aura"] = {
417494,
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
},
["Gigantic Dreamseed"] = {
417508,
417526,
417550,
417867,
},
["Skardyn"] = {
417509,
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
["10.1.5 Secrets - Day 1 - Tutorial - Create Mystery Box"] = {
417584,
},
["Slip, Splash, and Slash"] = {
417586,
},
["Time-Displaced Veil"] = {
417593,
419566,
},
["Drakonid Grapple"] = {
417594,
417597,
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
["Small Dreamseed"] = {
417642,
417643,
417644,
417886,
},
["Plump Dreamseed"] = {
417645,
417646,
417647,
417885,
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
},
["Menu Epic A"] = {
417672,
},
["Biggin' Bling"] = {
417675,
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
["You Are Not Repaired"] = {
417701,
417721,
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
["Tab Covered"] = {
417739,
},
["Contribute Emerald Dewdrops"] = {
417746,
422824,
},
["Sweeping Wind"] = {
417748,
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
["Ping Soil - Minor"] = {
417787,
},
["Ping Soil - Major"] = {
417788,
},
["Reaping Agony"] = {
417791,
},
["Below 20% Health"] = {
417801,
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
["Spontaneous Overgrowth"] = {
417873,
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
417932,
417933,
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
["Lava Infused"] = {
417958,
},
["Stop the Heat"] = {
417980,
417981,
422656,
422659,
},
["Minor Find - Only Extra Action Area Triggers [DNT]"] = {
417986,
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
["Appraisal Acquisitions"] = {
418013,
},
["Making a Return"] = {
418014,
},
["Ashbringer's Corruption"] = {
418024,
},
["Briarhorn Hatchling"] = {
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
418939,
},
["Jeepers"] = {
418931,
},
["Doomrubble"] = {
418950,
},
["Killbot 9000"] = {
418905,
},
["Menu Rare A"] = {
418042,
},
["Menu Common A"] = {
418043,
},
["Obsidian Warwhelp"] = {
418902,
},
["FOR THE HORDE!"] = {
418046,
},
["FOR THE ALLIANCE!"] = {
418047,
},
["N'Ruby"] = {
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
},
["Menu Common C"] = {
418072,
},
["Mirror of Fractured Tomorrows"] = {
418773,
418774,
418775,
418776,
},
["Placeholder: Damage Debuff [DNT]"] = {
418077,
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
["Sawblade-Storm"] = {
418159,
418160,
418162,
418171,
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
["[DNT] Kill Credit: Apply Heat"] = {
418196,
},
["[DNT] Kill Credit: Stop Heat"] = {
418197,
},
["Minor Find Tutorial Excavating Only Area Trigger [DNT]"] = {
418198,
},
["Falling into Dream"] = {
418203,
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
["[DNT] Green Channel"] = {
418223,
},
["Combat Ready [DNT]"] = {
418224,
},
["Wicker Man's Protection"] = {
418228,
418230,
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
["We're Walking! [DNT]"] = {
418260,
418349,
},
["Void Grasp"] = {
1234560,
1242623,
},
["Waiting for Sprucecrown"] = {
418270,
},
["Reaping Spike"] = {
419769,
419809,
419811,
419812,
},
["Superbloom"] = {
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
},
["Shatter Time Lock"] = {
418276,
},
["Kill Credit: Time Lock DNT"] = {
418279,
},
["[DNT] Create Skip"] = {
418281,
},
["[DNT] Campaign Skip Check"] = {
418282,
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
["Restocking"] = {
418332,
},
["Dreamy Dust"] = {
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
418416,
},
["Press the Advantage"] = {
418359,
418361,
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
418994,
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
["Tutorial - Major Find JUST Excavation Area Trigger [DNT]"] = {
418429,
},
["Cleanup E"] = {
418432,
432374,
},
["Empowered Felstorm"] = {
418453,
418455,
1279575,
},
["Appraising"] = {
418456,
},
["Dream Nourish"] = {
418478,
418482,
},
["Drop Chunk"] = {
418479,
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
418522,
},
["Chaos Leap"] = {
418526,
418528,
},
["[DNT]Make Druids Attack Player"] = {
418529,
},
["[DNT] Summon Unborn - Own Dest"] = {
418530,
},
["Smashing Viscera"] = {
418532,
429346,
430482,
},
["Explosive Bark"] = {
418534,
418535,
418536,
418537,
431579,
},
["Teleporting to the Vindicaar"] = {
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
["Quarter Time"] = {
418580,
418581,
},
["Sand Cleave"] = {
418588,
},
["Assign Kill Credit to Player and Group - Points 0 [DNT]"] = {
418596,
},
["Time Slime"] = {
418602,
418603,
},
["Helpful Wisps"] = {
427364,
},
["Illusory Scroll of Youth - gossip adds to player bag [DNT]"] = {
418606,
},
["Summon Disturbed Earth [DNT]"] = {
418612,
},
["Maintain Disturbed Earth [DNT]"] = {
418613,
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
["Cancel Casting"] = {
418643,
},
["Rift Sickness"] = {
418644,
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
["Soulstone CD Clear [DNT]"] = {
418678,
},
["[DNT] Departed Camp Credit"] = {
418679,
},
["Limit Break"] = {
430839,
430861,
430932,
431133,
431134,
431138,
431139,
431144,
},
["Dreamsurge Helpers"] = {
418694,
418699,
},
["Ride R'owch"] = {
418715,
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
419114,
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
["Menu Rare I"] = {
418839,
},
["Dreamsurge Pack Hunters"] = {
418842,
},
["Grant Pedgi's Sunglasses [DNT]"] = {
418845,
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
["Warmonger's Cloth Gear Bag"] = {
418868,
},
["Warmonger's Cloth Equipment Bag"] = {
418869,
},
["Warmonger's Cloth Armor Bag"] = {
418870,
},
["Menu Epic I"] = {
418873,
},
["Victorious Scourge Tabard"] = {
418875,
},
["Plague-Touched Stave"] = {
418889,
},
["Order Powered Mechblade"] = {
418901,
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
["Jingoist's Leather Gear Bag"] = {
418919,
},
["Jingoist's Leather Equipment Bag"] = {
418920,
},
["Jingoist's Leather Armor Bag"] = {
418921,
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
["Its Focused Gaze"] = {
418932,
},
["Inferna Rod"] = {
418933,
},
["Frostspire"] = {
418940,
},
["Defect Retirement Tool"] = {
418952,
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
["Wicker Men's Curse"] = {
418990,
},
["[DNT] Q03 - Dummy Aura"] = {
418998,
},
["Sand Shield"] = {
418999,
},
["Fel Magic [DNT]"] = {
419049,
},
["Molten Venom"] = {
419054,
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
["Play Scene TBB [DNT]"] = {
419120,
},
["Flamefall"] = {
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
["Area Trigger Circle Visual [DNT]"] = {
419152,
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
["[DNT] Teleport: To Moonwell"] = {
419159,
},
["Create Spark of Dreams"] = {
429179,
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
["Sword Visual [DNT]"] = {
419250,
},
["Holding Tongs [DNT]"] = {
419251,
},
["Brave Bubble"] = {
419253,
419948,
419951,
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
419262,
},
["Rewinding Time [DNT]"] = {
419269,
},
["[DNT] Screen Effect: Blackout"] = {
419270,
},
["Time Charge [DNT]"] = {
419276,
},
["Missile Trail [DNT]"] = {
419286,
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
["Brewfest Beverage"] = {
419309,
},
["[DNT] Marking: Timeline Warning"] = {
419310,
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
["Infernal Shatter"] = {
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
["Plant Seeds - Firehawk Intercept [DNT]"] = {
419426,
},
["Fiery Retaliation"] = {
419429,
420337,
420420,
},
["[DNT]Lethka Leaves"] = {
419431,
},
["Magma Font"] = {
419436,
},
["[DNT]Buri Flies Away to RTC"] = {
419438,
},
["Move Crystal [DNT]"] = {
419443,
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
419465,
419468,
419469,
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
["Demonic Retaliation"] = {
419473,
},
["Ping Fyrakk [DNT]"] = {
419474,
},
["Dragon Breath at Gardener [DNT]"] = {
419484,
},
["Nature's Bulwark"] = {
420953,
},
["[DNT] Play Scene 02"] = {
419495,
},
["[DNT] Play Scene 03"] = {
419497,
},
["Ping Gardener - Firehawk Version [DNT]"] = {
419501,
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
},
["Purifying Tangle"] = {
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
["[DNT]Trash the Camp Kill Credit Spell Game Object"] = {
419545,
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
},
["[DNT] Research Familiar - Missile Test"] = {
419585,
},
["Conversation Trigger"] = {
419593,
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
["[DNT]Friendly Check for Betrayal"] = {
419619,
},
["[DNT] Show Energy UI"] = {
419628,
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
419668,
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
["[DNT] Inside Light"] = {
419676,
},
["Marvelous Mannequins"] = {
419682,
419683,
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
["Leave Nighthold Scenario"] = {
419725,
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
["San'layn Amulet"] = {
419738,
},
["Mythical Banana"] = {
419741,
419831,
},
["Vapor Cloud"] = {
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
419788,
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
["[DNT]Big Banana Missile Target Stalker"] = {
419808,
},
["Ensemble: Infinite Acolyte's Regalia"] = {
421485,
421486,
421487,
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
["[DNT] Give 1 Stack"] = {
419837,
},
["[DNT] Give 15 Stacks"] = {
419838,
},
["Bronze Bullets"] = {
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
419862,
419864,
},
["Repair Shovel"] = {
419869,
},
["Lightning Dash"] = {
419870,
461590,
},
["Extinguishing Flames"] = {
419872,
420360,
},
["Planting Shovel"] = {
419874,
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
["The Storm"] = {
419923,
419924,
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
["Book Sorting"] = {
419958,
419961,
419963,
419968,
},
["Frozen [DNT]"] = {
419965,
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
420023,
420024,
420025,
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
1257207,
1257212,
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
["Checkpoint 1 Aura [DNT]"] = {
420076,
},
["Medal of Conquest"] = {
420078,
432160,
455075,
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
["Anim Replace"] = {
420089,
},
["Find Timelost Self"] = {
420098,
},
["Half Formed Dream"] = {
420105,
},
["Throw Clothes!"] = {
420116,
420172,
420173,
},
["Spreading Knowledge"] = {
420118,
420325,
420327,
},
["Re-gloop"] = {
420175,
},
["[DNT] Chest Cosmetic"] = {
420126,
},
["[DNT]Ping Vyranoth to leave Defector Camp"] = {
420127,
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
["Surging Wave"] = {
420163,
420270,
},
["Throw Rock [DNT]"] = {
420168,
},
["[DNT] Flynn's Pistol"] = {
420178,
},
["Unstable Invention"] = {
420185,
420186,
},
["Parasitoid"] = {
420188,
420190,
},
["Hostile"] = {
420193,
},
["[DNT] Hallowed Darkness Cosmetic"] = {
420194,
},
["[DNT] Despawn"] = {
420199,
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
["Summon Countdown"] = {
420204,
},
["[DNT] Hallow - Phase Check - Foci One"] = {
420214,
},
["[DNT] Secret Complete"] = {
470796,
471715,
},
["Sunflame"] = {
420238,
428673,
},
["Star Fragments"] = {
424945,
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
420316,
422807,
424714,
426125,
426866,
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
420294,
},
["Slicing Gusts"] = {
420292,
},
["[DNT] Otter Familiar - Split Up"] = {
420302,
420303,
420304,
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
["[DNT] Summon Daughter"] = {
420364,
420523,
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
["[DNT] Spreading Knowledge - Cancel"] = {
420396,
420400,
},
["[ETE]"] = {
420402,
},
["Scorchtail Crash"] = {
420410,
420411,
420412,
420421,
420424,
420425,
421356,
421359,
421684,
},
["Max A Fx Test Raging Inferno Halp"] = {
420416,
},
["Birchbristle"] = {
420441,
426403,
},
["Glacial Flurry"] = {
420442,
},
["[DNT] 10.2.0 Mount Unlock - Stage 1 -> Stage 2 Tracking Quest Timer (SMART)"] = {
420447,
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
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 3+"] = {
420491,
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
["Area Trigger Visual [DNT]"] = {
420505,
453107,
},
["Brimming Blaze"] = {
420509,
459938,
},
["Going Green"] = {
420511,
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
["[DNT] Maintain Summon Daughter"] = {
420522,
423542,
430341,
},
["Trusty Whip"] = {
420530,
421285,
450443,
},
["Attacking Gnarlroot"] = {
420534,
},
["Scorching Pursuit"] = {
420544,
420545,
420546,
420548,
420549,
424353,
},
["Inflorescence"] = {
422615,
422819,
428112,
429087,
429127,
429150,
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
["Doom Cultivation"] = {
420580,
421013,
421090,
422366,
422370,
426623,
426652,
427005,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Create Area Trigger"] = {
420582,
},
["Targeted by the Druidic Totem"] = {
420587,
},
["Druidic Totem Drain Missile"] = {
420591,
424761,
},
["[DNT] Druid Totem Energy Release 1. Periodic Trigger"] = {
420614,
},
["Entropic Blindness"] = {
420615,
},
["Cleansing Salve"] = {
421380,
434854,
434855,
452552,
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
["Rogue Potion"] = {
420653,
},
["[DNT]  Prologue Skip Prompt"] = {
420654,
},
["Trigger Treasure check"] = {
420658,
},
["Eerie Molds"] = {
420677,
426011,
},
["Noxious Blossom"] = {
422130,
426402,
},
["Continuum"] = {
420672,
420846,
420849,
421473,
422413,
425337,
428465,
428786,
428929,
428936,
},
["Tornado Winds"] = {
420680,
},
["Heave Pickaxe"] = {
420695,
421037,
421042,
421043,
421046,
},
["Entromorph"] = {
420698,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 2"] = {
420699,
},
["Leave Delves"] = {
420703,
420706,
},
["[DNT] Conversation: Cancel All"] = {
420705,
},
["[DNT] 10.2.0 Mount Unlock - Stage 2 -> Stage 3 Tracking Quest Timer (SMART)"] = {
420707,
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
},
["Unquenchable Pyre"] = {
420734,
},
["[DNT] Teleport Near Suzannah"] = {
420735,
420736,
},
["Unstable Charge"] = {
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
["Menu Common L"] = {
420763,
},
["Menu Epic L"] = {
420764,
},
["Menu Rare L"] = {
420765,
},
["Delves Entrance"] = {
420779,
},
["Delves Arrival"] = {
420780,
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
447485,
447545,
456836,
},
["Call Somnowl"] = {
420851,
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
422597,
},
["[DNT] Hold Your Horses"] = {
420916,
},
["Pulverizing Outburst"] = {
420925,
422752,
},
["[DNT] Prevent Soulstone Interaction"] = {
420927,
420928,
},
["Flood of the Firelands"] = {
420930,
420933,
420934,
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
420977,
423858,
424481,
424598,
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
["Bucket Filled"] = {
421033,
},
["Channel Nature Beam"] = {
421035,
},
["[DNT] Fill the Bucket - Aura"] = {
421036,
},
["Splintering Charcoal"] = {
421045,
421350,
426287,
},
["[DNT] Summon Podling"] = {
421056,
},
["BCT Fire [DNT]"] = {
421066,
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
["[DNT] Picked"] = {
421083,
421086,
421087,
},
["Summon Titan Disc"] = {
421101,
},
["[DNT] Kill Credit: Depart for HQ"] = {
421102,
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
["Figurine Color (DNT)"] = {
421128,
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
["Placing Care Package"] = {
421234,
},
["Course Racer"] = {
421235,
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
["[DND] Head 15"] = {
421246,
},
["Living Draconium Deposit"] = {
421247,
},
["[DND] Back 01"] = {
421253,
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
422648,
},
["[DND] Eye 12"] = {
421275,
},
["Stop Seeking Burning Ground"] = {
421278,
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
["Smoldering Backdraft"] = {
421318,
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
["Ashen Call"] = {
421325,
421950,
421951,
422461,
},
["Left Side"] = {
421330,
},
["Right Side"] = {
421331,
},
["Awaken Armaments"] = {
421340,
421341,
},
["Brand of Damnation"] = {
421343,
421429,
422048,
427969,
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
461281,
464802,
},
["Thirty Yards of Rope"] = {
421378,
423419,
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
426739,
426743,
426746,
426777,
426781,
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
["Coagulation of Dreams"] = {
421562,
},
["Primalist Portal"] = {
421571,
},
["[DNT] Finale: Ceremony Witnessed"] = {
421576,
},
["On Proc - Trigger Emote by SD0"] = {
421595,
},
["Vial of Moonwell Water"] = {
421601,
422283,
422299,
422315,
},
["Heat of Battle Participation"] = {
421604,
},
["Heat of Battle Win"] = {
421605,
},
["Volcanic Disgorge"] = {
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
["Wicklighter Barrage"] = {
421631,
422759,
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
["Cursed Wax"] = {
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
["Envoy's Tribute"] = {
421658,
421660,
},
["Not in Use [DNT]"] = {
421663,
},
["Luring Candleflame"] = {
421664,
421842,
421844,
422162,
422163,
423039,
},
["Rock Buster"] = {
421665,
422245,
422246,
},
["Archaeologist's Sun Hat"] = {
421670,
421673,
},
["Serpent's Fury"] = {
421672,
1285834,
1297367,
1301161,
1305620,
1305621,
1305624,
1305680,
},
["Burning Vertebrae"] = {
421675,
},
["Placing Disc"] = {
421677,
},
["Dreamsurge Shaping"] = {
421679,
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
["[DNT]AdvFlyFlapForward"] = {
421700,
},
["Serpent's Wrath"] = {
421703,
},
["Emerald Council"] = {
421713,
421748,
},
["Amirdrassil Burns"] = {
421741,
429872,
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
["Sparkle Spit"] = {
421777,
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
["Shrubbery"] = {
421837,
421877,
},
["Surging Bloom"] = {
421838,
},
["Uprooted Agony"] = {
421840,
425083,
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
["Bubbling Springs"] = {
421888,
421893,
421897,
},
["Hand Fel [DNT]"] = {
421890,
},
["Flaming Pestilence"] = {
421898,
421956,
421962,
425366,
425506,
427163,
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
423080,
429113,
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
424053,
424138,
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
425956,
425960,
426008,
},
["Flame Waves"] = {
421954,
421961,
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
},
["Tainted Bloom"] = {
421981,
},
["Nature's Blast"] = {
421982,
},
["[DNT] Olivia Test Scenario Aura"] = {
421988,
},
["Gift of Ursine Vengeance"] = {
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
["Spirits of the Kaldorei"] = {
422024,
422029,
422032,
428366,
431392,
431394,
431886,
},
["Transferal"] = {
427846,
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
422466,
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
["Weaver's Burden"] = {
422066,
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
["[DNT] Aura: Cancel Block Interaction"] = {
422082,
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
423864,
424477,
424936,
424940,
},
["Serpent's Crucible"] = {
422104,
424102,
},
["Summon Nightmare [DNT]"] = {
422107,
},
["Haunted by Nightmare"] = {
422108,
422109,
},
["[DNT] Missile: Portal Ping"] = {
422113,
},
["Flamesurge"] = {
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
["Recruit an Elemental"] = {
422145,
422236,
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
422431,
422434,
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
["Seed of Life"] = {
426389,
426394,
426399,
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
["[DNT] Boss Emote - Rain Bubble"] = {
422196,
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
423081,
423149,
},
["Burning Roots"] = {
422320,
422322,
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
["DNT TRAINING Apply Invisible Aura"] = {
422300,
},
["Angered Dream Spirit"] = {
422301,
},
["Holding Orangeroot"] = {
422304,
},
["Blob Vehicle - Force Ride"] = {
422307,
},
["[DNT] Phase: In Combat Area"] = {
422313,
},
["Blazing Mushroom"] = {
424576,
424577,
},
["Erden's Guidance"] = {
423317,
},
["Lydiara's Guidance"] = {
424303,
},
["Shalasar's Guidance"] = {
424317,
},
["Clear Master Artisan Auras"] = {
422329,
},
["Erden's Glowspore Grip"] = {
422330,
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
},
["Scorched [DNT]"] = {
422363,
422364,
},
["Preen"] = {
422372,
423225,
},
["Faerie Dragon"] = {
422374,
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
1286954,
1286955,
1286958,
1300247,
1302949,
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
},
["Holding Rubyscale Melon"] = {
422424,
422439,
},
["[DNT]Make Elementals Aggro"] = {
422436,
},
["[DNT] Channel: Read Floating Book, Subtle (Dracthyr)"] = {
422438,
},
["Roots of the Tormented Ancient"] = {
425515,
425551,
425643,
425644,
425645,
},
["Dummy Aura - rare elite greedy gessie is active [DNT]"] = {
422442,
},
["Botanic Rampage"] = {
422443,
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
425646,
427651,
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
["Pulsing Core"] = {
422517,
},
["Greater Firestorm"] = {
422518,
422520,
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
["Sky Change [DNT]"] = {
422555,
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
["Seed of Formation"] = {
422582,
426699,
427653,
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
["[DNT] Abandon: Interrupt Conversation"] = {
422646,
},
["Scorching Slash"] = {
422649,
},
["More Heat"] = {
422653,
422654,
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
["Somnolent Mist"] = {
422687,
423773,
423775,
},
["[DNT] Prevention Aura"] = {
422688,
},
["Lava Geysers"] = {
422742,
},
["Transfer Power Orb"] = {
422695,
},
["[DNT] Beam: Nethus -> Sentinel"] = {
422697,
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
["Combination Attack"] = {
422735,
422745,
422782,
422801,
422804,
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
["Apocalypse Roar"] = {
422837,
},
["Learn Legendary Recipe - Leatherworking"] = {
422838,
},
["Barrier - Channel: Fire to Target [DNT]"] = {
422841,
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
["Death Knight Frost 10.2 Class Set 4pc"] = {
424350,
},
["Hunter Marksmanship 10.2 Class Set 2pc"] = {
422876,
},
["Hunter Marksmanship 10.2 Class Set 4pc"] = {
422877,
},
["Blazing Groves"] = {
422929,
423824,
424090,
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
["DNT TRAINING Apply Aura"] = {
422958,
},
["Baron Braunpyke Energize"] = {
422963,
},
["Rune of Frequency"] = {
422968,
},
["[DNT]Ping Buri and Suzska Fly"] = {
422971,
},
["Study Buddy"] = {
422975,
},
["[DNT] Smolderon Power Bar Color"] = {
422977,
},
["Arcane Overflow"] = {
1231408,
1253597,
},
["Ready Check"] = {
422985,
422987,
},
["Orb of Rathmus"] = {
422986,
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
446645,
},
["Successful Superbloom"] = {
423020,
},
["Ashes of the Embersoul"] = {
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
423072,
446587,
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
["Shimmering Crystal"] = {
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
423627,
423745,
429106,
443812,
},
["Wildfire Burst"] = {
423102,
423104,
423125,
},
["Vicious Swing"] = {
423108,
423110,
},
["Cataclysm Jaws"] = {
423117,
423118,
424156,
424159,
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
423270,
},
["Seething Blaze"] = {
423267,
423268,
423269,
423286,
},
["Torch Aura (coming out of combat)"] = {
423271,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny"] = {
423273,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny Area"] = {
423297,
},
["Bear Spirit Guardian"] = {
423306,
423315,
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
["[DNT] Inflorescence (Melee Denial)"] = {
423405,
},
["Tidal Blaze"] = {
423407,
423476,
423897,
423898,
423899,
423900,
},
["Envelope"] = {
423412,
},
["Burning Whirlwind"] = {
423417,
423423,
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
448392,
448554,
457013,
457110,
},
["Soothing Slumber"] = {
423469,
},
["Burning Transformation"] = {
429335,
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
["[DNT] Award Kill Credit Periodic"] = {
423526,
},
["Elementally Empowered!"] = {
423533,
},
["[DNT] Spawn Sentinel Ghost"] = {
423535,
},
["Unstable Crash"] = {
429907,
443838,
},
["DNT Blob Vehicle - Riding"] = {
423540,
},
["Whimsical Gust"] = {
423548,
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
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel RUNE Analysis"] = {
423563,
},
["Shadowy Cloak"] = {
423566,
},
["Blocker Trigger"] = {
423567,
},
["Demonic Frenzy"] = {
423576,
},
["Leave Tracks"] = {
423578,
423581,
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
472467,
472470,
},
["Festive Pepe"] = {
423638,
423641,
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
},
["Superior Mixture"] = {
423701,
},
["Rocky Punch"] = {
423718,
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
["[DNT] Nightmare"] = {
423823,
},
["Storm's Vengeance"] = {
423839,
460194,
464271,
},
["[DNT] Nymue RP Approach"] = {
423855,
},
["Jump Dash Keybound Override"] = {
423859,
},
["Knowledge of Timeways"] = {
1269517,
},
["Mastery of Timeways"] = {
423861,
471544,
1229050,
1258528,
1269518,
},
["Set Health 80%, No Regen - Self [DNT]"] = {
423866,
},
["Cleanup After Cutscene TTT [DNT]"] = {
423872,
},
["Mark of Q'onzu"] = {
423895,
},
["Infectious Whirl"] = {
423879,
},
["Overload Test Deposit"] = {
423882,
},
["You Are Getting Sleepy..."] = {
423887,
423889,
431391,
},
["[DNT] Gotcha!"] = {
423892,
423922,
},
["Small Light"] = {
423901,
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
},
["Fang of the Frenzied Nightclaw"] = {
423923,
},
["Both _QID76389/76398 Complete [DNT]"] = {
423928,
},
["_QID76398 Complete Spell [DNT]"] = {
423929,
},
["Wax pool"] = {
423934,
},
["10.2.0 [VCO] Frozen Area Decal - IGC"] = {
423938,
},
["Weaver's Glue"] = {
423940,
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
424931,
424946,
424947,
},
["Taut Shadowbinding"] = {
423973,
423974,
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
["Dream Exhaust"] = {
423993,
428480,
},
["[DNT] Infectious Whirl, Other"] = {
423996,
},
["Sporogenesis"] = {
424002,
},
["Channel: Herbalism Loop Cosmetic [DNT]"] = {
424014,
},
["Near a Racing Ring"] = {
424018,
},
["Chilling Celebration Banner"] = {
424023,
},
["Symbiotic Glowspore Grip"] = {
425065,
427446,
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
["Somnowl's Shroud"] = {
424408,
},
["Underhanded Upper Hand (SnD)"] = {
424066,
},
["Menu Tutorial"] = {
424068,
424098,
424099,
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
["Location Marker Visibility Aura [DNT]"] = {
424109,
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
["WoW Remix: Mists of Pandaria"] = {
424143,
},
["Fyrakk Pronouncements"] = {
424150,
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
["Chilling Rage"] = {
424165,
},
["Earthen Mine Cart Ride"] = {
424166,
424383,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 1 [DNT]"] = {
424171,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 1 [DNT]"] = {
424172,
},
["Ancient Crash"] = {
424176,
},
["Restraining Ancient - Right Hand [DNT]"] = {
424188,
1286051,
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
["L'ghorek's Blessing"] = {
424215,
424216,
},
["Combusting Rage"] = {
424218,
424222,
},
["Cauterized Explosion"] = {
424255,
},
["Ensemble: Temporal Burdens (B)"] = {
424247,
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
["Explosive Flame"] = {
469604,
},
["Fate Weaver"] = {
424325,
443374,
1219422,
},
["Throw Wax [DNT]"] = {
424330,
},
["Arcane Artillery"] = {
424624,
},
["Rusty Mine Cart"] = {
424333,
424335,
},
["Arcane Battery"] = {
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
424384,
},
["Unbound Order"] = {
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
435478,
},
["[DNT]Suzska Fly to Buri Event Spell"] = {
424452,
},
["Swoghorn"] = {
424465,
426751,
426752,
426753,
},
["Admirer Ambush"] = {
424478,
},
["[DNT] Q03 Disconnect Protection - Horseman Returns"] = {
424473,
},
["<DNT> Power Essence"] = {
424488,
424831,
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
["Flame Siphon"] = {
424510,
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
["Uncommon Herbs Shipment"] = {
424538,
},
["[DNT] Disconnect Test - Clones"] = {
424543,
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
["Fiery Growth"] = {
426207,
},
["[DNT] Toy Racing Cleanup"] = {
424583,
},
["[DNT] Root 2 Seconds"] = {
424593,
},
["[DNT] Wall"] = {
424604,
},
["Taivan"] = {
457317,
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
["Mark of D'ore"] = {
424717,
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
["Prickly Plum"] = {
424792,
},
["Refracting Beam"] = {
424795,
452738,
464888,
},
["Singed Doe"] = {
424796,
},
["Unstable Bloat"] = {
424801,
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
["Blazing Feather"] = {
424826,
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
424917,
},
["Colossal Majesty"] = {
424852,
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
425024,
},
["Looking for Allies"] = {
425036,
},
["Threaded Blast"] = {
425038,
426147,
426154,
},
["faerie knock up [DNT]"] = {
425041,
},
["Velen's Respite"] = {
425046,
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
["Recently Salvaged"] = {
425128,
},
["Image of the Interloper"] = {
425129,
},
["Cosmetic - Q'onzu Disappear [DNT]"] = {
425130,
},
["Test WS Replacement"] = {
425150,
},
["Galvanizing Roar"] = {
425152,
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
["Fel Effects [DNT]"] = {
425278,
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
["Fungsplosion"] = {
425318,
},
["Candle Sap"] = {
425324,
425328,
428230,
443870,
},
["Fyr'alath's Flame"] = {
428961,
430442,
431300,
431301,
},
["Roots of Amirdrassil"] = {
425346,
432427,
432428,
},
["Dream Team"] = {
425360,
425361,
425362,
425389,
},
["Treant Spawn"] = {
425369,
},
["[DNT] Sleepy Sheep Kill Credit"] = {
425371,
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
["[DNT] Give players stuff for Seed Planting"] = {
425383,
},
["Dousing Breath"] = {
425459,
},
["Dream Thorns"] = {
425402,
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
["[DNT] Abominable Crush Target Visual"] = {
425439,
},
["Blazing Thorns"] = {
426203,
426206,
},
["In Need"] = {
425471,
},
["Dark Embers"] = {
425484,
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
},
["Duck Form"] = {
425493,
},
["Cornered Aggression"] = {
425495,
425496,
},
["[DNT] Rambleshire Training Aura 2"] = {
425505,
},
["Idle Ping [DNT]"] = {
425511,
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
["Maintain Aura: Melsysra [DNT]"] = {
425542,
},
["[DNT] Recently Smelled"] = {
425543,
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
["Flare Bomb"] = {
425592,
},
["Nurturing Presence"] = {
425707,
425849,
425850,
425851,
},
["[DNT] Summon Ice Patch"] = {
425583,
},
["[DNT] Cosmetic - Runebear Wear Glasses"] = {
425599,
},
["Left Beam [DNT]"] = {
425605,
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
["[DNT] Their Moss Our Gain Kill Credit"] = {
425640,
},
["[DNT] Get Bombs"] = {
425642,
},
["Fallen Feather"] = {
425655,
427652,
429592,
},
["PvP Rune Stealth Visual (New)"] = {
425661,
},
["PvP Rune Cooldown Visual (New)"] = {
425662,
},
["Totem Ready!"] = {
425665,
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
["[DNT] Look Normal"] = {
425696,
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
["Rising Mania"] = {
425709,
},
["Spawn Crystals [DNT]"] = {
425731,
},
["Very Tired"] = {
425739,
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
["Aged Wisdom"] = {
425770,
},
["[DNT] Caerheart 02 Phasing"] = {
425784,
},
["[DNT] Caerheart 02 Phasing Undo"] = {
425785,
},
["Memory Shader"] = {
425788,
},
["Summon Elusive Blooming Thornhide"] = {
425792,
},
["Summon Elusive Verdant Gladewarden"] = {
425799,
},
["Engulfing Inferno"] = {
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
["Summon Dark Entity [DNT]"] = {
425814,
},
["Flaming Sap"] = {
425819,
425820,
},
["Darkness Comes"] = {
425825,
},
["Fury Strikes"] = {
425830,
},
["Transmurked Base"] = {
425837,
},
["Incandescent Essence"] = {
430170,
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
["Flag Account Tracking Quest"] = {
425878,
},
["Seeking Inferno"] = {
425880,
425884,
425885,
426010,
426067,
426074,
426144,
426146,
428892,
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
["Book of Boosting"] = {
425968,
},
["[DNT] I'm on a Bird"] = {
425976,
429421,
},
["[DNT] Ping Bird"] = {
425979,
},
["Peacebloom Slumber"] = {
426001,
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
["Sir Waxbeard/Mole Copy Damage Aura [DNT]"] = {
426073,
},
["Aiding the Accord - Superbloom - Quest Complete [DNT]"] = {
426077,
},
["Aiding the Accord - Emerald Bounty - Quest Complete [DNT]"] = {
426078,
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
426253,
},
["Demoniac"] = {
426115,
},
["[DNT] Sleepy Sheep Charged"] = {
426118,
},
["[DNT] Weapon Visual Cosmetic Aura"] = {
426124,
},
["Druid of the Flame - Flamethrower"] = {
426134,
},
["[DNT] Rambleshire Basilisk Sleep"] = {
426138,
},
["[DNT] Periodic Attack Aura Cone"] = {
426142,
},
["[DNT] Face Dest Top Down"] = {
426151,
},
["[DNT ]Play Conversation"] = {
426177,
},
["Carefully Pilfering Feathers"] = {
426183,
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
426256,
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
440625,
},
["Larodar's Fiery Reverie"] = {
426262,
},
["Bramble Barrier"] = {
426382,
},
["Broken Heart"] = {
426271,
},
["Recently Plucked"] = {
426272,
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
["Finishing Wound"] = {
426284,
},
["Brush Fire"] = {
426285,
426286,
426305,
},
["Flaming Tether [DNT]"] = {
426296,
},
["Strong-arm [DNT]"] = {
426299,
426300,
426635,
},
["Dreaming Quintessence"] = {
426312,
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
["Party Visible [DNT]"] = {
426333,
},
["Douse!"] = {
426337,
426342,
},
["[DNT] Gossip Ping"] = {
426340,
},
["Tindral's Fowl Fantasia"] = {
426341,
},
["Contained Explosion"] = {
426344,
},
["Attica's Cave Torch"] = {
426360,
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
426374,
},
["Festive Socks"] = {
426379,
},
["[DNT] Toxic Visual"] = {
426383,
},
["Protective Roots"] = {
426385,
},
["Scorching Bramblethorn"] = {
427160,
},
["Slumbering Dream"] = {
426388,
426603,
},
["Flourishing Dream"] = {
426411,
426412,
},
["Torchsnarl Target [DNT]"] = {
426395,
426396,
},
["Fiery Metamorphosis"] = {
426398,
},
["Thorn Explosion"] = {
426405,
},
["Stone Salvo"] = {
426417,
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
["On Burning Wings"] = {
426432,
426480,
426481,
},
["Verdant Tether"] = {
426468,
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
["[DNT] Conversation Trigger"] = {
428396,
428640,
},
["Q'onzu Cave Name Override [DNT]"] = {
426471,
},
["[DNT] Tracking Quest: Draenei Heritage"] = {
426497,
},
["Gnarled Roots"] = {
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
["[DNT] Show Gossip Ping"] = {
426542,
},
["Teleport to Q'onzu [DNT]"] = {
426546,
},
["[DNT] Music Aura"] = {
426550,
},
["Annihilating Flame"] = {
426553,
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
["Find Tether"] = {
426573,
},
["Molten Charge"] = {
426578,
},
["Stunning Secret"] = {
426588,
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
426621,
426622,
},
["Seedling's Thanks"] = {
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
432393,
432394,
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
["[DNT] Summon Norana Morninglight"] = {
426671,
},
["Electric Jaws"] = {
426673,
426675,
},
["Bark of Amirdrassil"] = {
426680,
},
["Kobold Lt Ping [DNT]"] = {
426682,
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
["Encroaching Destruction"] = {
426725,
},
["Naz'jar Spiritmender Cosmetics"] = {
426728,
},
["Dream Warden Emblem"] = {
427623,
428982,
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
426769,
},
["Take Picture"] = {
426772,
1283401,
},
["Naz'jar Tempest Witch Cosmetics"] = {
426774,
},
["Null Blast"] = {
426796,
426797,
426835,
1254900,
1254927,
1266971,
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
["PH.Melee spell"] = {
426818,
},
["Coiled Serpent Idol"] = {
427056,
},
["Hallowfall Scythe"] = {
426838,
426839,
429417,
429419,
432470,
},
["Cold Fusion"] = {
426846,
},
["Airlock"] = {
426853,
460685,
462053,
1246744,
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
["[DNT] Gift Delivery"] = {
426881,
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
["Wax Lump"] = {
426941,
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
["Cinderfall"] = {
1281526,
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
["[DNT] Despawn Puppy"] = {
427039,
},
["Roska's Wind Totem"] = {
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
427055,
436462,
444774,
456120,
},
["[DNT] Ping Current Target"] = {
427060,
},
["Ankh of Reincarnation"] = {
427071,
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
["Diamond Shipment"] = {
427111,
},
["Orange Bandana [DNT]"] = {
427115,
},
["[DNT] Nymue Energy Controller"] = {
427122,
},
["Xena, the Whimsical Whiskerfish"] = {
427126,
},
["Attuned Angler"] = {
427145,
},
["[DNT] Sitting and Fishing"] = {
427146,
},
["The Darkness"] = {
427155,
427156,
473435,
},
["Shapeshift: Sabertooth"] = {
427159,
},
["Essence Splice"] = {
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
["Infusing Mojo into Rush'kah"] = {
427181,
},
["Thunder Clap Visual Mod"] = {
427183,
},
["Coiling Eruption"] = {
427201,
429184,
},
["[DNT] Charging Up That Hill Ending"] = {
427198,
},
["Vigorous Winds"] = {
427202,
},
["Set Energy to 50%"] = {
427210,
},
["Neutralize Concoctions"] = {
427214,
},
["Dream Shackles"] = {
427215,
},
["Roska's Earth Totem"] = {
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
["Twin Flame"] = {
427271,
427276,
1265979,
},
["[DNT] Durzan Guardian"] = {
427281,
},
["[DNT] Durzan Guardian Aura"] = {
427291,
},
["[DNT] Spellvis for Garden Shears"] = {
427295,
},
["Flame Surge"] = {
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
427325,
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
},
["Posing for a Shot"] = {
427375,
},
["[DNT] Spellvis for Drakonid Brush 01"] = {
427380,
},
["Much Room Mushroom"] = {
427381,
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
},
["[DNT] Dump Gifts"] = {
427418,
},
["Hunt for Food"] = {
427428,
427454,
427457,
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
["Viscous Ooze"] = {
427458,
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
["Spawn Spell - Repeatable -  Monster Bunny 1 [DNT]"] = {
427503,
},
["Noxious Charge"] = {
427510,
427511,
428477,
428478,
},
["Noxious Discharge"] = {
428459,
444919,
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
["Loa Shadow"] = {
427548,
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
["[DNT] Training Dummy Credit Aura"] = {
427582,
},
["Stalwart Rage"] = {
427591,
},
["Erupting Rubble"] = {
427588,
427593,
427594,
427595,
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
427613,
428523,
428541,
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
["Primal Smash"] = {
427656,
427657,
427658,
427659,
427660,
},
["[DNT] Durzan Stun Aura"] = {
427673,
},
["[DNT] Relaxation Zone"] = {
427675,
},
["[DNT] Cancel Relax"] = {
427677,
},
["[DNT] Relax Kill Credit"] = {
427680,
428423,
},
["Superbloom: Flag Fruit Quests [DNT]"] = {
427685,
},
["[DNT] Generate Steamy Romance Novel"] = {
427689,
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
["Start Convo [DNT]"] = {
427730,
428560,
428701,
436862,
436917,
436920,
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
427761,
427763,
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
["[DNT] Heart Visuals"] = {
427778,
428645,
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
427841,
427864,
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
["[DNT] Reveal Clues"] = {
427847,
},
["[DNT] Technoscrying - WQ"] = {
427850,
},
["Crystal Visible [DNT]"] = {
427855,
},
["Unbridled Void"] = {
427865,
},
["Exposed Void"] = {
427872,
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
427920,
427921,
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
["Reveal Felspreaders [DNT]"] = {
427965,
},
["Sleuthing with Snagglebolt"] = {
427966,
427967,
430204,
430205,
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
["Call Romuul"] = {
428007,
428008,
431236,
},
["Swog March"] = {
428015,
428016,
},
["Exit the Hall of Awakening"] = {
428017,
},
["Dream's Wrath"] = {
428055,
},
["Please Clap [DNT]"] = {
428040,
},
["Generator Teleports [DNT]"] = {
428044,
},
["Swog Champion"] = {
428049,
},
["Overpowering Roar"] = {
428066,
},
["Voidfire Deathcycle"] = {
1231057,
},
["Appear / Vanish"] = {
428070,
},
["Tempest Strikes"] = {
428071,
},
["[DNT] Dream Ephemera Reset"] = {
428073,
},
["Dream Walk"] = {
428102,
},
["Glacial Fusion"] = {
428083,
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
["Lava Cannon"] = {
449167,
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
["[DNT] Spellvis for Dragon Sign Placard 01"] = {
428129,
},
["[DNT] Prototype - Attack 03"] = {
428136,
},
["Spatial Compression"] = {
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
428197,
428198,
428199,
},
["[DNT] Summon Spiders"] = {
428185,
},
["Spider Burst"] = {
428186,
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
["[DNT] Summon Daughter Validate"] = {
428220,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
