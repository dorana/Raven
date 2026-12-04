local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Evoker Devastation 12.1 Class Set 4pc"] = {
1296640,
},
["Evoker Preservation 12.1 Class Set 2pc"] = {
1296641,
},
["Evoker Preservation 12.1 Class Set 4pc"] = {
1296642,
},
["Warrior Arms 12.1 Class Set 2pc"] = {
1296643,
},
["Warrior Arms 12.1 Class Set 4pc"] = {
1296644,
},
["Warrior Fury 12.1 Class Set 2pc"] = {
1296645,
},
["Warrior Fury 12.1 Class Set 4pc"] = {
1296646,
},
["Warrior Protection 12.1 Class Set 2pc"] = {
1296647,
},
["Warrior Protection 12.1 Class Set 4pc"] = {
1296648,
},
["Death Knight Blood 12.1 Class Set 2pc"] = {
1296650,
},
["Death Knight Blood 12.1 Class Set 4pc"] = {
1296651,
},
["Death Knight Frost 12.1 Class Set 2pc"] = {
1296652,
},
["Death Knight Frost 12.1 Class Set 4pc"] = {
1296653,
},
["Death Knight Unholy 12.1 Class Set 2pc"] = {
1296654,
1297063,
1297087,
},
["Death Knight Unholy 12.1 Class Set 4pc"] = {
1296655,
},
["Paladin Holy 12.1 Class Set 2pc"] = {
1296656,
},
["Paladin Holy 12.1 Class Set 4pc"] = {
1296657,
},
["Paladin Protection 12.1 Class Set 2pc"] = {
1296658,
},
["Paladin Protection 12.1 Class Set 4pc"] = {
1296659,
},
["Paladin Retribution 12.1 Class Set 2pc"] = {
1296660,
},
["Paladin Retribution 12.1 Class Set 4pc"] = {
1296661,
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
["Vicious Lightbloom Boar"] = {
1296670,
1296672,
},
["Captain's Bulwark"] = {
1296671,
},
["[DNT] Stage 01 Summoner"] = {
1296678,
},
["Summon Arcane Siphoner"] = {
1296679,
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
["Autumnal Witchwick's Rider"] = {
1296724,
},
["Bloody Traps"] = {
1296727,
},
["Cerulean Deathwalker"] = {
1296731,
},
["Sharpened Lightwood Slasher"] = {
1296732,
},
["Amethyst Mechsuit"] = {
1296734,
},
["Searing Lightwood"] = {
1296735,
},
["Negate Power"] = {
1296743,
1296745,
},
["Counting Down!"] = {
1296744,
},
["[DNT] Stage 01 Summoner - 3. Override Name & Item Drop"] = {
1296746,
},
["Blue-Chip Shreddertank"] = {
1296756,
},
["[DNT] Max Player Level"] = {
1296757,
},
["Profit-Green Shreddertank"] = {
1296758,
},
["High-Yield Shreddertank"] = {
1296759,
},
["Speculative Shreddertank"] = {
1296760,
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
["Polished Lightwood Channeler"] = {
1296874,
},
["Searing Lightblast"] = {
1296876,
1296979,
},
["Shifting Protovenom"] = {
1296878,
1296880,
1296882,
1297011,
},
["Rush of Fangs"] = {
1296884,
},
["Ethereal Shades"] = {
1296889,
1296891,
},
["[DNT] Tortollan Trinket Found Text"] = {
1296894,
},
["[DNT] Cosmetic Gear"] = {
1296904,
1296907,
},
["Storm Strikes"] = {
1296912,
},
["Emblazened Slash"] = {
1296921,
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
["Fury of the Dead"] = {
1296934,
},
["Stormsong Weather Controller"] = {
1296939,
},
["Overcast"] = {
1296941,
},
["Radiant Arrow"] = {
1296960,
1300187,
},
["Protovenom Eruption"] = {
1296962,
1297052,
},
["Umbral Rupture"] = {
1296963,
},
["Void Fissure"] = {
1296966,
1296967,
},
["eye"] = {
1296968,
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
["Mossy Witchwick's Rider"] = {
1296985,
},
["Moonlit Witchwick's Rider"] = {
1296986,
},
["Scarlet Witchwick's Rider"] = {
1296987,
},
["Blushing Witchwick's Rider"] = {
1296988,
},
["Carmine Witchwick's Rider"] = {
1296989,
},
["Warped Aegis"] = {
1296997,
},
["[DNT] In-Phase Ch1 Q03"] = {
1296999,
},
["Writhing Strike"] = {
1297016,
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
["Healing Vapor"] = {
1297050,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Hovering Orb"] = {
1297057,
},
["Blink Nova Dispel"] = {
1297059,
},
["Collect Soulcoiler Sconce"] = {
1297066,
},
["Collect Cauldron of Ula'tek"] = {
1297069,
},
["[DNT]Arena Trigger Visual"] = {
1297072,
},
["Improved Warding"] = {
1297073,
},
["Withering Grasp"] = {
1297091,
},
["Corrosive Writhling"] = {
1297094,
},
["Volatile Venomfang"] = {
1297098,
},
["Gravity Slam"] = {
1297108,
1297112,
1297116,
1297117,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Impact"] = {
1297113,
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
["Cate Test Damage"] = {
1297214,
},
["Venom Serpent - Purple"] = {
1297216,
},
["Caustic Venomfang"] = {
1297217,
},
["Crimson Venomfang"] = {
1297220,
},
["Venom Serpent - White"] = {
1297223,
},
["Auriferous Venomfang"] = {
1297224,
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
["Venom Expulsion"] = {
1297313,
1297314,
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
["Venom of Ula'tek"] = {
1297336,
},
["Mystic Burst"] = {
1297344,
1297345,
1297346,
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
["Soul Sweep"] = {
1297373,
},
["Soul Shackles"] = {
1297379,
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
["Apophic Soul Crusher"] = {
1297404,
},
["Primeval Skyfriend"] = {
1297405,
},
["Hexflame Reaver"] = {
1297407,
},
["Preyhunter's Fury"] = {
1297408,
},
["[DNT] Midsummer Fire"] = {
1297409,
},
["To the Slaughter"] = {
1297414,
1298343,
1298344,
1299540,
1299592,
1301227,
},
["Frosticus Maximus"] = {
1297417,
},
["Silento"] = {
1297418,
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
["Tortured Gorger"] = {
1297427,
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
["Stellar Protection"] = {
1297521,
},
["R0CKY"] = {
1297523,
1297585,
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
["[DNT] Cancel Override - Infuse With Void (JTL)"] = {
1297593,
},
["[DNT] Dummy Cast"] = {
1297595,
},
["Water Smack"] = {
1297602,
},
["Shrine of Abundance"] = {
1297609,
1297610,
},
["Delayed Demise"] = {
1297618,
},
["Venom Blade"] = {
1297620,
},
["One-Shot"] = {
1297621,
},
["Venom Wallop"] = {
1297622,
1298894,
},
["Soul-Weave"] = {
1297633,
1303916,
1309624,
},
["Blackened Soul Gem"] = {
1297635,
},
["DU5TY"] = {
1297638,
1297641,
1297642,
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
["G-00"] = {
1297647,
},
["Spreading Flames"] = {
1297650,
1314061,
},
["Rite of the Hash'ey"] = {
1297651,
1297652,
1297654,
},
["Jan'alai's Rite"] = {
1297655,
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
["Halazzi's Rite"] = {
1297663,
},
["Akil'zon's Rite"] = {
1297664,
},
["Nalorakk's Rite"] = {
1297665,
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
["Opalescent Amani Peridot"] = {
1297679,
},
["Piercing Amani Lapis"] = {
1297680,
},
["Roaring Amani Garnet"] = {
1297681,
},
["[DNT]Cosmetic Fel Explosion"] = {
1297687,
1297688,
},
["Healing Breeze"] = {
1297696,
},
["Rotten Supplies"] = {
1297698,
1297699,
},
["Rotten Ground"] = {
1297700,
1297701,
},
["Preyhunter's Prismguard"] = {
1297702,
},
["Preyhunter's Riftbreaker"] = {
1297704,
},
["Virulence"] = {
1297707,
1299899,
1300089,
1312189,
},
["Miasmic Jewelbinder"] = {
1297709,
1309820,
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
["Concealing Shadows"] = {
1297724,
1298968,
},
["Magnified Fate"] = {
1297728,
},
["[DNT] Vibes Control"] = {
1297736,
},
["Arcane Images"] = {
1297741,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Surface Aura"] = {
1297747,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, D"] = {
1297750,
},
["Voracious Heart of Ula'tek"] = {
1297760,
1297761,
},
["Bestial Berserk"] = {
1297763,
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
["Living Heartsbane Cauldron"] = {
1297808,
},
["Dundun's Strange Shape"] = {
1297815,
1297821,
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
["Font of Venomous Rage"] = {
1297908,
1297911,
},
["Mortal Bleed"] = {
1297918,
},
["[DNT] Beach ball visual"] = {
1297927,
},
["Appetizing"] = {
1297936,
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
1306740,
},
["Play Conversation then launch scenario [DNT]"] = {
1298002,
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
["Collect Zul'Aman Burning Pinecone"] = {
1298012,
},
["Collect Zul'Aman Swamp Palm Sprout"] = {
1298014,
},
["Collect Zul'Aman Creeping Pangoroot"] = {
1298016,
},
["Zatha'tek, Breath of Corruption"] = {
1298023,
},
["Collect Nourished Clutch of Brood Eggs"] = {
1298034,
},
["Collect Nourished Brood Egg Cluster"] = {
1298036,
},
["Collect Nourished Brood Eggs"] = {
1298038,
},
["Collect Dormant Clutch of Brood Eggs"] = {
1298040,
},
["Collect Dormant Brood Egg"] = {
1298042,
},
["Collect Dormant Brood Egg Cluster"] = {
1298048,
},
["Phantasmal Spore Toxin"] = {
1298052,
1298149,
1305920,
1305924,
},
["Summon Delve-O-Bot 8002"] = {
1298053,
1298054,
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
1298085,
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
["Putrid Seekers"] = {
1298097,
1298102,
1298104,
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
["Tide Wave"] = {
1298152,
1298154,
1298157,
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
1313303,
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
["Frost Spiral"] = {
1298250,
1298251,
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
1307292,
1307295,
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
1298393,
1298397,
1298399,
1298449,
1298452,
1298453,
1298594,
1298686,
1298690,
1298693,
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
1298795,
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
1298433,
},
["Sun Festival's Painted Roc"] = {
1298439,
},
["Ensemble: Sun Festival's Flame Totems"] = {
1298441,
},
["Eruption of Mojo"] = {
1298444,
1298577,
1298635,
1298637,
1300479,
1300480,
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
["Collect Sunstrider Omnium Simulacrum"] = {
1298527,
},
["[DNT] Beach Bird Spin"] = {
1298530,
},
["[DNT] Generic Timer (10 sec)"] = {
1298532,
},
["Rare Drops"] = {
1298538,
1298540,
1298542,
},
["Raided Items"] = {
1298543,
},
["[DNT] Quest Complete: Treasure"] = {
1298545,
},
["Wrath of Nalorakk"] = {
1298547,
1298548,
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
["[DNT] Void Boss Marker"] = {
1298573,
1298947,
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
["Toxic Gust"] = {
1298590,
1298592,
1298595,
},
["Destroy Shaja's Vial [DNT]"] = {
1298596,
},
["Forked Breath"] = {
1298603,
1298609,
1298610,
1302038,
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
["Dezi's Emetic"] = {
1298659,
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
1298696,
1298697,
1298698,
1305993,
1306152,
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
["Digestive Frostbite"] = {
1298763,
1298764,
},
["Grim Deliverance"] = {
1298779,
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
["Reposition Tank Tails"] = {
1298804,
},
["Corroded Soul Crusher"] = {
1298808,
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
1298860,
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
["Proof of Mastery"] = {
1298902,
},
["Proof of Endurance"] = {
1298903,
},
["Coax Out"] = {
1298904,
},
["Powder Barrel"] = {
1298916,
},
["[DNT] Delete Item"] = {
1298918,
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
["Maskuerade"] = {
1298957,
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
["Preyhunter's Trophy Stand"] = {
1299034,
},
["Fabled Let Me Solo Him: Azta'rec"] = {
1299041,
1299681,
},
["Ula'teks Bulwark"] = {
1299043,
},
["Collect Pepe"] = {
1299046,
},
["Arc Jet"] = {
1299073,
1299074,
},
["Chaotic Crash"] = {
1299077,
1299078,
1299079,
},
["Arcane Fist"] = {
1299087,
},
["Vibrant Venomfang"] = {
1299089,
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
["Seamless Test (DNT)"] = {
1299126,
1299131,
},
["Collect Autumnal Westfall Barn Room"] = {
1299150,
},
["Collect Springtime Westfall Barn Room"] = {
1299151,
},
["12.1 Delves - HexTrolls01 - V04 - Rune Chest: Targeting"] = {
1299152,
},
["Synchronized Venom"] = {
1299154,
1299155,
1299189,
1299998,
1299999,
},
["Cleansing Flame Target"] = {
1299183,
1299198,
1299229,
1299231,
},
["Venom Lash"] = {
1299188,
},
["Fragment Mind"] = {
1299190,
1299191,
1299192,
},
["Kill For Me!"] = {
1299193,
1299217,
},
["Rattler Slam"] = {
1299206,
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
["Raging Typhoon"] = {
1299234,
1299240,
1299244,
},
["Indomitable Presence"] = {
1299251,
1299252,
},
["[DNT] Abundance - Impact Only"] = {
1299253,
},
["Abundance - Return Missile"] = {
1299254,
},
["Snek'zali"] = {
1299255,
},
["[DNT] Ritual Barrier Visual"] = {
1299263,
},
["Collect Stormwind Kitchen room"] = {
1299265,
},
["Grim Guillotine"] = {
1299266,
1299267,
1299296,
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
["Grim Execution"] = {
1299301,
},
["Q2 Visual"] = {
1299304,
},
["Quest Completion Clone Event Spell - Ruma's Satchel Teleport VFX [DNT]"] = {
1299305,
},
["Arcane Fusillade"] = {
1299307,
1299308,
1299309,
1299310,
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
["12.1 Delves - HexTrolls01 - V04 - Venom Vapor/Gauntlet: Firenado"] = {
1299324,
},
["Place Ball"] = {
1299336,
},
["Kick Ball"] = {
1299338,
},
["Temporary Alliance Tabard"] = {
1299384,
},
["Temporary Horde Tabard"] = {
1299385,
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
["Death's Whisper"] = {
1299401,
},
["Ravaged"] = {
1299405,
},
["Astral Wave"] = {
1299406,
},
["Cobra Cleave"] = {
1299409,
},
["[DNT] Val - Impotus - Post-Questline Title Change"] = {
1299412,
},
["Collect Griftah's Torch of Rotation"] = {
1299420,
},
["Collect Lightveil's Transport Pad"] = {
1299424,
},
["Collect Luminant Soldier's War Banner"] = {
1299426,
},
["Collect Luminant Defender's Golden Barricade"] = {
1299429,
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
["Corrosive Effluvium"] = {
1299462,
1299463,
1303373,
},
["Necrotic Anguish"] = {
1299466,
1299467,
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
1299495,
},
["Dark Matter Domination"] = {
1299496,
1299497,
1299498,
},
["Sunstrider Omnium Simulacrum"] = {
1299503,
1300727,
},
["Arsenal: Lightforged Armaments"] = {
1299505,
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
1299513,
1299514,
},
["Lightveil Recall Beacon"] = {
1299515,
1299516,
1299517,
1300188,
1300189,
},
["Lightveil Rune Reader"] = {
1299518,
},
["Technomancer's Scrying Matrix"] = {
1299519,
},
["Essence of Jan'alai"] = {
1299523,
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
["Ice Armor"] = {
1299546,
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
["Warp Assault"] = {
1299567,
1299568,
},
["Vital Expenditure"] = {
1299572,
},
["Cursed Land and Waters"] = {
1299580,
},
["Phasing Strikes"] = {
1299593,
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
1299617,
1299618,
1299619,
},
["Collect Grand Artificer's Lightforged Console"] = {
1299662,
},
["Collect De-Powered Lightforged Siegebreaker"] = {
1299665,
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
["Collect Amani Worship Candle"] = {
1299718,
},
["Collect Amani Ritual Candles"] = {
1299720,
},
["Data Decryption Simulator"] = {
1299723,
},
["Greater Healing Wave"] = {
1299745,
},
["Spirit Lash"] = {
1299749,
},
["Soulcoiler's Curse"] = {
1299750,
1300238,
1303159,
1310021,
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
1299757,
1299758,
1299759,
1299760,
1299761,
1299762,
1299763,
1299919,
1300011,
1311646,
1314845,
1314846,
1317723,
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
["Venom Rupture"] = {
1299838,
},
["[DNT] Fireball Puddle Impact, Small"] = {
1299857,
},
["Spark Vortex"] = {
1299860,
1310690,
},
["[DNT] Water Splash"] = {
1299864,
},
["[DNT] Player Wave Tracker Hack"] = {
1299868,
},
["Tortollan Venom"] = {
1299878,
1299892,
1299895,
},
["Quest Accept - Update Phase Shift if NOT in Tokka's Landing [DNT]"] = {
1299889,
},
["Quest Accept - Update Phase Shift if NOT in The Forum [DNT]"] = {
1299894,
},
["Venom Jet"] = {
1299902,
1300044,
1300107,
1300147,
},
["Throw Disc"] = {
1299903,
},
["Null Eruption"] = {
1299905,
1299913,
},
["Illusion: Summer Sun Blossom"] = {
1299923,
},
["Fel Secrets: Devourer Spec Chosen"] = {
1299931,
},
["Vindictive Onslaught"] = {
1299940,
1300326,
},
["Toxic Deluge"] = {
1299960,
1299967,
1300126,
1300131,
1300137,
1300142,
1309275,
1309277,
1309279,
},
["Topaz Skyfang"] = {
1299961,
},
["Violet-Backed Skyfang"] = {
1299963,
},
["Emerald Skyfang"] = {
1299965,
},
["Venom Smack"] = {
1299966,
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
1308227,
1308239,
1308240,
1308241,
1308242,
1308243,
1308244,
1308248,
1308249,
1310020,
},
["Cosmetic - UseStanding Breakable (Holy)"] = {
1300007,
},
["Power Word: Shield (Unfolding Vision)"] = {
1300008,
},
["Void Shield (Unfolding Vision)"] = {
1300009,
},
["Alcohol Free Alcohol"] = {
1300021,
},
["Creeping Bile"] = {
1300036,
1300090,
1300251,
1300252,
1300253,
1300254,
1300255,
1300256,
1300257,
1300258,
},
["Summon Gal'fon"] = {
1300041,
},
["Watched over by Gal'fon"] = {
1300042,
1300159,
},
["Collect Wide Maruukai Barricade"] = {
1300051,
},
["Summon Let'aka"] = {
1300056,
},
["Warmed by Let'aka's Presence"] = {
1300057,
1300160,
},
["Scroll of Deep Breath"] = {
1300058,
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
["Scroll of the Sailfish"] = {
1300069,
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
1300206,
1300218,
1300687,
1300765,
1301753,
1301761,
1301811,
1303625,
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
["Violent Wind"] = {
1300099,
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
["Whirling Gust"] = {
1300116,
1300117,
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
["[DNT] Lost Arvillo Event"] = {
1300133,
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
["Hatching Doom"] = {
1300146,
1300194,
1300195,
1300201,
1306862,
},
["Venom Glob"] = {
1300150,
},
["Oozing Stomp"] = {
1300162,
1300166,
1300167,
},
["Slime Coating"] = {
1300169,
},
["Vantus Rune: Rotmire"] = {
1300173,
1300174,
},
["[DNT]Area Trigger visual"] = {
1300190,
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
["Devouring Might"] = {
1300250,
},
["Dark Bloom"] = {
1300259,
1300260,
1300261,
1300262,
},
["Doomscale Pheromones"] = {
1300264,
1300265,
},
["Collect Maruukai Barricade"] = {
1300266,
},
["Collect Tapered Maruukai Barricade"] = {
1300268,
},
["Collect Bakar's Favorite Ball"] = {
1300270,
},
["Collect Maruukai Wooden Table"] = {
1300272,
},
["Collect Maruukai Feast Table"] = {
1300274,
},
["Collect Maruukai Chef's Stove"] = {
1300277,
},
["Collect Bakar's Napping Rug"] = {
1300279,
},
["Collect Ornate Khanam's Rug"] = {
1300281,
},
["Collect Large Ornate Khanam's Rug"] = {
1300283,
},
["Collect Maruukai Storage Basket"] = {
1300285,
},
["Collect Open Maruukai Storage Basket"] = {
1300287,
},
["Collect Bakar's Snack"] = {
1300289,
},
["Collect Bakar's Dinner"] = {
1300291,
},
["Collect Pet Food and Water Tray"] = {
1300293,
},
["Ohn'ahran Plains Endeavor [DNT]"] = {
1300295,
},
["Doomscale Shell"] = {
1300310,
1300312,
1300314,
1305049,
},
["Drop Big Egg"] = {
1300324,
1300444,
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
["[DNT] Vine Grip Knockback"] = {
1300367,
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
1300400,
1300408,
1300411,
1300420,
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
1300483,
1300486,
},
["[DNT] Showdowns - Val - Ch1 Q03 - On Abandon (JTL)"] = {
1300487,
},
["Doomscale Eggs"] = {
1300489,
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
["Scroll of the Salty Souvenir"] = {
1300536,
1300538,
1300540,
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
["Oozing Barrage"] = {
1300596,
1300601,
},
["[DNT] Grant Feather"] = {
1300600,
},
["Oozing Venom"] = {
1300603,
1300605,
},
["[DNT] Q01 Ch03 - Step 01 Credit"] = {
1300607,
},
["Uncoiled"] = {
1300612,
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
["Unrelenting Edict"] = {
1300662,
},
["Jan'alai's Wrath"] = {
1300672,
},
["[DNT] Mosquito Cosmetic"] = {
1300673,
1303889,
},
["Hex Muck"] = {
1300677,
1300684,
1300695,
1302154,
},
["Toxic Rattle"] = {
1300679,
1300682,
},
["Vengeful Shield"] = {
1300681,
},
["[DNT] Reform Boss Cosmetic"] = {
1300683,
1305417,
},
["Soul Constrictor"] = {
1300685,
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
1300714,
},
["Test Remove Eggs"] = {
1300741,
},
["[DNT] Place Tomalley"] = {
1300745,
},
["Call of the Serpent"] = {
1300746,
1300747,
1300748,
1300749,
1300751,
1304012,
1304269,
1304270,
1304271,
1308371,
1308465,
1308466,
1311056,
1315270,
1315353,
1315541,
1315805,
},
["Summon Looming Boon"] = {
1300756,
},
["Ping Looming Boon"] = {
1300757,
},
["Erratic Mojo"] = {
1300767,
},
["Circling Prey"] = {
1300771,
1300772,
1300773,
1300774,
1300775,
1301510,
1301514,
1315341,
},
["The Writhing Brood"] = {
1300776,
},
["Venomous Coiler"] = {
1300777,
},
["Indigo Coiled Horror"] = {
1300778,
},
["Ruby Writhe"] = {
1300779,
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
1303446,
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
1300871,
1300879,
1301021,
1301025,
1301026,
1301027,
1301029,
},
["Ritual of the Fang"] = {
1300872,
1300876,
1300881,
1300885,
1300886,
1301063,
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
["Fang Empowered"] = {
1300888,
1300892,
},
["Reconfiguring..."] = {
1300889,
},
["Ritual Venom"] = {
1300894,
1300901,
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
["Consumed Lifeforce"] = {
1300907,
},
["Consume Lifeforce"] = {
1300908,
1300944,
1302895,
1302897,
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
["Ensemble: Garb of the Dawnfire Phoenix"] = {
1300978,
},
["Sanguine Torrent"] = {
1300980,
1300982,
1300985,
1300997,
1306821,
1308540,
},
["Collect Perch of the Dawnfire Phoenix"] = {
1300983,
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
["Ammolitic Burst"] = {
1301049,
},
["[DNT] Reapply Splash!"] = {
1301055,
},
["Achievement Death Touch"] = {
1301056,
},
["Breath of Blight"] = {
1301070,
},
["Summon Solid Snake Venom"] = {
1301072,
},
["Breath of Ruin"] = {
1301074,
},
["[DNT]Death Tracking Aura"] = {
1301082,
},
["Spotter's Mark: Rapid Fire"] = {
1301098,
},
["Ensemble: Vestments of Jan'alai's Chosen"] = {
1301099,
},
["Ensemble: Battlegear of Halazzi's Chosen"] = {
1301100,
},
["Ensemble: Chainmail of Akil'zon's Chosen"] = {
1301101,
},
["Ensemble: Warplate of Nalorakk's Chosen"] = {
1301102,
},
["[DNT]Visual Periodic"] = {
1301103,
},
["[DNT]Missiles"] = {
1301105,
},
["Eightfold Eclipse"] = {
1301108,
1301479,
1305870,
1305873,
1305874,
1305876,
1310731,
},
["[DNT]Impact Check"] = {
1301109,
},
["Stygian Howl"] = {
1301110,
},
["Serpent's Frenzy"] = {
1301115,
},
["Grasping Fangs"] = {
1301117,
1301118,
1311588,
1311589,
1311611,
1311612,
1311613,
},
["[DNT] Jump Back 4 yd (high)"] = {
1301134,
},
["Simulacrum"] = {
1301143,
1301144,
1301147,
1301152,
},
["Unholy Apotheosis"] = {
1301148,
1301210,
1301295,
1329236,
},
["Blood-starved Congregation"] = {
1301149,
1301151,
1308476,
1308478,
},
["Rampant Thorn"] = {
1301157,
1310150,
1310213,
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
["Tavern Promoter"] = {
1301172,
},
["[DNT] Capture Point Summon Stacks"] = {
1301173,
},
["Venomous Waterbolt"] = {
1301182,
},
["Unstable Darkness"] = {
1301184,
1301194,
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
1301193,
},
["Venomous Sacrifice"] = {
1301192,
1301631,
1301646,
1301652,
},
["Defiling Taint"] = {
1301199,
1301202,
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
1301240,
1301245,
1301253,
1301254,
1301256,
},
["Arsenal: Armaments of the Loa"] = {
1301243,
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
["Putrid Membrane"] = {
1301268,
1308275,
},
["Corrosive Codex"] = {
1301269,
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
1301300,
1301324,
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
["Snakes"] = {
1301312,
1301368,
1301369,
1301370,
1301372,
1304263,
1304265,
1304266,
},
["King's Embrace"] = {
1301314,
1301356,
1301357,
1301358,
1301359,
},
["Unseelie Prince"] = {
1301316,
1301352,
1313396,
},
["Light Eater"] = {
1301317,
1301333,
1301334,
1301336,
},
["Night Stalkers"] = {
1301318,
},
["Night Stalker"] = {
1301319,
1301381,
},
["Corrupted Swarmer"] = {
1301331,
},
["Fire Cage"] = {
1301332,
1301349,
1301371,
},
["Beckon Treefolk"] = {
1301337,
1301338,
1301339,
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
["[DNT] Cheat Death"] = {
1301382,
},
["Aqir Razorwing"] = {
1301393,
},
["[DNT] Bumper Blocker"] = {
1301399,
},
["Excise Curse"] = {
1301408,
1301412,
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
["Ravenous Doomscale Cosmetic Spawn"] = {
1301472,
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
1301485,
1301487,
},
["Cursed Brilliant Silver"] = {
1301486,
},
["Idol of Ula'tek"] = {
1301489,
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
1301497,
1301498,
1301499,
},
["[DNT] Spawn Ignedus"] = {
1301502,
},
["Voidswarm"] = {
1301511,
1301668,
1301787,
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
1301608,
1329562,
1329570,
},
["12.1 Delves - Ethereals02 - V04 - Waygate: Spawn [FX]"] = {
1301543,
},
["[DNT] Corruption Aura"] = {
1301553,
},
["Pooling Poison Bolt"] = {
1301564,
1301595,
1302140,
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
["Collect Cozy Bird Nest"] = {
1301617,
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
["Collect Silvermoon Dragonhawk Incubator"] = {
1301691,
},
["Removal"] = {
1301696,
1310740,
},
["Collect Westfall Pet Cage"] = {
1301698,
},
["Collect Crossroads Pet Cage"] = {
1301700,
},
["Collect Crude Pet Cage"] = {
1301704,
},
["Collect Breanni's Menagerie Aquarium"] = {
1301723,
},
["Collect Cozy Lightbloom Lilypad"] = {
1301725,
},
["Collect Loyal Companion's Plinth"] = {
1301730,
},
["Blessed Word"] = {
1301732,
1301739,
},
["Aero Eyes"] = {
1301740,
},
["Prevent Auto Attack Stun"] = {
1301772,
},
["Umbral Ashes"] = {
1301775,
},
["Platform C Destroyed"] = {
1301795,
1311126,
},
["Platform B Destroyed"] = {
1301796,
1311124,
},
["Platform D Destroyed"] = {
1301797,
1311127,
},
["Platform E Destroyed"] = {
1301798,
1311129,
},
["Acidic Burst"] = {
1301800,
},
["[DNT] Spawn Health Pickup - 3"] = {
1301801,
},
["Heart Defense"] = {
1301816,
1301820,
1317688,
},
["Whoofle Bramblewing"] = {
1301817,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 1. Area Trigger Create"] = {
1301819,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 1. Area Trigger Create"] = {
1301822,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 2. Aura"] = {
1301825,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 1. Area Trigger Create"] = {
1301826,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 2. Aura"] = {
1301827,
},
["Liquid Tail"] = {
1301829,
},
["Light Bolt Volley"] = {
1301834,
},
["Ophidian End"] = {
1301835,
},
["Roar of the Champion"] = {
1301848,
},
["Learn Book"] = {
1301850,
},
["Bloodthirsty Axe"] = {
1301851,
1301964,
},
["Spirit Tear"] = {
1301863,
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
["Bewitching Familiar"] = {
1301935,
},
["[DNT] Grant Corruption Reward - Hack"] = {
1301936,
},
["Collect Wrapped Scaleskin Urn"] = {
1301939,
},
["Collect Cracked Vilescar Urn"] = {
1301942,
},
["Collect Charmed Blisterfang Urn"] = {
1301944,
},
["Exit Object - Return to Ghost Vehicle [DNT]"] = {
1301960,
},
["Swiftfang Venom"] = {
1301971,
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
["Ragefang Venom"] = {
1301984,
},
["[DND] Pet Mount"] = {
1301992,
1302002,
},
["Overwhelming Venom"] = {
1301995,
},
["Collect Vilescar Weapon Rack"] = {
1302004,
},
["Archmage's Familiar"] = {
1302008,
},
["[DNT] Mephitic Cloud"] = {
1302016,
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
["Spirit Grip"] = {
1302052,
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
["Catsramas"] = {
1302084,
},
["Cat'Thuzad"] = {
1302088,
},
["Vehicle Casts: Wandering Spirit [DNT]"] = {
1302090,
1311125,
1311133,
},
["Mewkahen"] = {
1302094,
},
["Amewbisath"] = {
1302095,
},
["[DNT] Phase Shift - Val - Ch3 Q03"] = {
1302097,
},
["Croak!"] = {
1302099,
},
["Collect Sealed Serpentine Reliquary"] = {
1302103,
},
["|cnIQ4:Nebulous Voidcore|h|R"] = {
1302116,
},
["Gut Reaction"] = {
1302117,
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
["Latent Hex"] = {
1302152,
1302153,
1311964,
1311979,
1311980,
1311981,
1311982,
},
["Hash'ey Away"] = {
1302155,
1302156,
1305610,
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
["Hex Candle"] = {
1302216,
},
["Balm of Flies"] = {
1302221,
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
1302296,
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
1302333,
1302334,
1302335,
1302336,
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
1302489,
},
["We All Float"] = {
1302494,
},
["Frothing Mixture"] = {
1302499,
},
["Ula'tek's Bond"] = {
1302504,
1302505,
1302516,
1303189,
1303347,
1303440,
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
1302577,
1302686,
1303473,
},
["<DNT> 200"] = {
1302579,
},
["Accursed Poison"] = {
1302580,
1302758,
1302763,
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
1302600,
1302831,
1302840,
1302844,
1302845,
1303476,
},
["Plague of Corrosion"] = {
1302602,
1302776,
1303475,
},
["Vile Charge"] = {
1302616,
1302618,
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
["Venomous Infusion"] = {
1302689,
1302693,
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
1302802,
},
["Blazing Updraft"] = {
1302804,
1302805,
},
["Venomous Swipe"] = {
1302813,
},
["Ula'tek Snakehead Lure"] = {
1302819,
1302820,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: FX"] = {
1302821,
},
["Loa Lockout"] = {
1302823,
},
["Corruption Burst"] = {
1302826,
1314158,
},
["[DNT] Visible"] = {
1302830,
},
["[DNT]Fire Venom Orbs"] = {
1302839,
},
["Toxic Burn"] = {
1302842,
1312262,
},
["[DNT] Apply Small Magnet"] = {
1302851,
},
["Festering Gash"] = {
1302856,
1302865,
1302867,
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
1302914,
1302917,
},
["[DNT] Impotus Cage Despawn"] = {
1302889,
},
["Collect Traditional Tortollan Tent"] = {
1302899,
},
["Collect Aged Tortollan Scroll Case"] = {
1302901,
},
["Collect Blue Tortollan Signpost"] = {
1302903,
},
["Collect Yellowed Kelp Pile"] = {
1302905,
},
["Collect Rustic Fishing Rack"] = {
1302907,
},
["Collect Hanging Yellowed Kelp"] = {
1302909,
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
["Count Big Eggs Destroyed"] = {
1302954,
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
["Virulent Spit"] = {
1302971,
1302972,
1302979,
1302982,
1307408,
1307409,
1307410,
1311997,
1311998,
1311999,
1315298,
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
["Jaktu's Cursed Blade"] = {
1303056,
},
["Jaktu's Curse"] = {
1303058,
},
["Enter the Arena"] = {
1303061,
},
["[DNT]Emerge"] = {
1303064,
},
["[DNT]Writhe Ready"] = {
1303068,
},
["[DNT] Generic - Cosmic - Void Cosmic Shield"] = {
1303073,
1303074,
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
["Summon Side Ula'tek"] = {
1303096,
1303099,
1303100,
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
["Despawn Ula'tek Sides"] = {
1303112,
1303123,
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
["Contract: Zul'jarra's Forces"] = {
1303144,
1303146,
1303151,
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
1303188,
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
["Lucas Test Gateway"] = {
1303231,
},
["Suffocation"] = {
1303257,
},
["Mysterious Offering"] = {
1303259,
},
["Gilded Destruction"] = {
1303267,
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
["Ancient Amani Mask"] = {
1303320,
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
["Collect Arathor Toy Sword"] = {
1303363,
},
["Collect Kobold's Hanging Kandles"] = {
1303370,
},
["Searing Gold"] = {
1303372,
1303374,
},
["Spew Venom"] = {
1303375,
1303376,
},
["Barbed Bulwark"] = {
1303378,
1307346,
1307363,
1307538,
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
["Egg Destroyed Cosmetic"] = {
1303398,
},
["Construction Window: Feasts"] = {
1303404,
},
["Hearty Amani Cornucopia"] = {
1303407,
},
["Hearty Loa's Gathering"] = {
1303408,
},
["Hearty Feast of Knowledge"] = {
1303409,
},
["Defect: Weakened"] = {
1303410,
},
["Liquid Head"] = {
1303413,
1311817,
},
["Petrifying Sting"] = {
1303414,
1303415,
1303416,
1305162,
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
1308546,
},
["Venom Shrapnel"] = {
1303452,
1303453,
1303454,
},
["[DNT] Invisible Corruption Source - Spawn"] = {
1303462,
},
["[DNT] Test Transfer 01"] = {
1303463,
},
["[DNT] Test Transfer 02"] = {
1303464,
},
["[DNT] Test Transfer 03"] = {
1303465,
},
["[DNT] Invisible Corruption Source - Spread"] = {
1303466,
},
["Sanguine Rancor"] = {
1303479,
},
["Crimson Bile"] = {
1303483,
},
["Caustic Stomp"] = {
1303486,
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
["Essence Disruption"] = {
1303535,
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
["Ula'tek's Coating"] = {
1303581,
},
["Ulatek's Coating"] = {
1303582,
},
["Shed Skin"] = {
1303586,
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
["Ensemble: Preyhunter's Polished Armor"] = {
1303606,
},
["Ensemble: Preyhunter's Rugged Armor"] = {
1303607,
},
["Ensemble: Preyhunter's Sleek Armor"] = {
1303608,
},
["Ensemble: Preyhunter's Refined Armor"] = {
1303609,
},
["Toxic Womb"] = {
1303620,
1310718,
1310719,
1310736,
1310737,
1310738,
1311881,
},
["[DNT] Maintain Summon: Pamphlet Vehicle"] = {
1303628,
1303629,
},
["The Briny Best of 'Em"] = {
1303630,
},
["Collect Sturdy Silvermoon Crate Lid"] = {
1303636,
},
["Collect Mysterious Sin'dorei Candlestick"] = {
1303639,
},
["Collect Gilded Silvermoon Compass"] = {
1303642,
},
["Collect Sturdy Silvermoon Crate"] = {
1303645,
},
["Collect Stonecarved Sin'dorei Jar"] = {
1303654,
},
["Collect Adorned Sin'dorei Satchel"] = {
1303657,
},
["Collect Blood Knight's Decorative Shield"] = {
1303660,
},
["Collect Hooked Net Trap"] = {
1303663,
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
["Three-Eyed Fish"] = {
1303722,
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
["[DNT] Void Cosmic Shield"] = {
1303888,
},
["[DNT] Lamenting Spirit Phasing"] = {
1303919,
},
["Shadow Sphere"] = {
1303935,
},
["Blue Shader"] = {
1303937,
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
["Arcane Shader"] = {
1303969,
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
["Deathguard"] = {
1304028,
1304030,
},
["Ghastly Regeneration"] = {
1304033,
1304498,
1311082,
},
["Mindsting"] = {
1304035,
1304040,
},
["Unspeakable Horrors"] = {
1304044,
1304045,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Energized FX"] = {
1304074,
},
["Classic Clockwork Quacker"] = {
1304105,
},
["Aquatic Clockwork Quacker"] = {
1304106,
},
["Pool Visual Aura"] = {
1304115,
},
["[DNT] Sit + Eat Fish"] = {
1304128,
},
["Reflect Shield"] = {
1304135,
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
["Arsenal: Preyseeker's Lost Armaments"] = {
1304280,
},
["[DNT] Grid Test Spell"] = {
1304283,
},
["Collect Royal Attendant's Coffin"] = {
1304312,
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
["Arsenal: Preyhunter's Lost Armaments"] = {
1304394,
},
["Malignance"] = {
1304459,
1311537,
1311539,
1311540,
1312662,
},
["Luring Blightfang"] = {
1304469,
},
["[DNT] Reset Totem Interacts Worldstate"] = {
1304476,
},
["Tortollan Eating Fish [DNT]"] = {
1304482,
},
["[DNT]Serpent Ward Aura"] = {
1304486,
},
["[DNT]Blood Beam"] = {
1304501,
},
["Impending Bloom"] = {
1304543,
1304544,
1304545,
},
["Razor Leaves"] = {
1304556,
1304557,
1323027,
},
["Soulcoil Remnant"] = {
1304581,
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
["Cerulean Pearl"] = {
1304657,
},
["Sinful Pearl"] = {
1304663,
},
["Amber Pearl"] = {
1304665,
},
["Coagulation"] = {
1304666,
},
["Cursebound Pearl"] = {
1304667,
},
["Blighted Pearl"] = {
1304670,
},
["Corrosive Reticule"] = {
1304693,
},
["Collect Preyhunter's Scaled Effigy"] = {
1304700,
},
["Collect Preyhunter's Fanged Effigy"] = {
1304706,
},
["Collect Preyhunter's Fanged Bust"] = {
1304708,
},
["Collect Preyhunter's Terror Effigy"] = {
1304711,
},
["Collect Preyhunter's Scaled Bust"] = {
1304713,
},
["Collect Preyhunter's Terror Bust"] = {
1304715,
},
["Leave Vehicle - Teleport - Cancel Aura [DNT]"] = {
1304728,
1318543,
},
["[DNT] Ancient Foe Slain"] = {
1304739,
},
["Urn Vehicle Visuals [DNT"] = {
1304742,
},
["Eerie Bauble"] = {
1304752,
},
["Call Three-Eyed Fish"] = {
1304786,
},
["Side 01"] = {
1304825,
1317236,
},
["Side 02"] = {
1304827,
},
["Seeping Stomp"] = {
1304836,
1304838,
1304839,
},
["Lob"] = {
1304841,
1304859,
1304920,
1304926,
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
["Totemic Mist"] = {
1304894,
},
["Hash'ey Emerge"] = {
1304896,
},
["Hash'ey Invis"] = {
1304904,
},
["Possess Urn"] = {
1304919,
},
["Voidscar"] = {
1304949,
1304950,
1304951,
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
1305066,
1305067,
1305068,
1307347,
1307364,
1307365,
},
["Convene the Fairy Court"] = {
1305069,
1305073,
1307605,
1307606,
1307607,
1307608,
1307609,
1307610,
},
["Spiritual Protection"] = {
1305071,
},
["Thistle"] = {
1305074,
1308709,
1308710,
1308712,
},
["Spectral Winds"] = {
1305075,
},
["Fae Fire"] = {
1305076,
1305078,
1305079,
1329030,
},
["Queen's Awakening"] = {
1305082,
},
["Broodmaster"] = {
1305084,
},
["Sister of the Vine"] = {
1305088,
1305089,
1307627,
1307628,
1307629,
},
["Run of the Vaults"] = {
1305107,
},
["Slime Beckoning"] = {
1305120,
1305121,
1305124,
},
["Pinnable Gold Star"] = {
1305146,
},
["Beaming with Pride"] = {
1305147,
},
["R0CKY-To-Go"] = {
1305148,
},
["Briny"] = {
1305160,
},
["Coiled Blessing"] = {
1305165,
1305166,
},
["Prof Gear Venom Bonus (DNT)"] = {
1305168,
},
["Pale Hexscale"] = {
1305199,
},
["Crested Ember Leafmimic"] = {
1305204,
},
["Crested Aqua Leafmimic"] = {
1305206,
},
["Crested Verdant Leafmimic"] = {
1305207,
},
["Crested Violet Leafmimic"] = {
1305209,
},
["Earthforged Blows"] = {
1305215,
1305217,
},
["Amani Inspiration"] = {
1305218,
},
["Ensemble: Ravenholdt Assassin's Attire"] = {
1305221,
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
["Ensemble: Thornshadow Assassin's Attire"] = {
1305229,
},
["Divine Power"] = {
1305230,
},
["Ensemble: Bloodfang Assassin's Attire"] = {
1305231,
},
["Ensemble: Moonlit Assassin's Attire"] = {
1305232,
},
["Ensemble: Elite Venomous Gladiator's Death Knight Armor"] = {
1305235,
},
["Ensemble: Elite Venomous Gladiator's Demon Hunter Armor"] = {
1305236,
},
["Ensemble: Elite Venomous Gladiator's Druid Armor"] = {
1305237,
},
["Ensemble: Elite Venomous Gladiator's Evoker Armor"] = {
1305238,
},
["Ensemble: Elite Venomous Gladiator's Hunter Armor"] = {
1305239,
},
["Ensemble: Elite Venomous Gladiator's Mage Armor"] = {
1305240,
},
["Ensemble: Elite Venomous Gladiator's Monk Armor"] = {
1305241,
},
["Ensemble: Elite Venomous Gladiator's Paladin Armor"] = {
1305242,
},
["Ensemble: Elite Venomous Gladiator's Priest Armor"] = {
1305243,
},
["Ensemble: Elite Venomous Gladiator's Rogue Armor"] = {
1305244,
},
["Ensemble: Elite Venomous Gladiator's Shaman Armor"] = {
1305245,
},
["Ensemble: Elite Venomous Gladiator's Warlock Armor"] = {
1305246,
},
["Ensemble: Elite Venomous Gladiator's Warrior Armor"] = {
1305247,
},
["Arsenal: Elite Venomous Gladiator's Weapons"] = {
1305248,
},
["Ensemble: Venomous Skirmisher's Cloth Armor"] = {
1305249,
},
["Ensemble: Venomous Skirmisher's Leather Armor"] = {
1305250,
},
["Ensemble: Venomous Skirmisher's Mail Armor"] = {
1305251,
},
["Ensemble: Venomous Skirmisher's Plate Armor"] = {
1305252,
},
["Arsenal: Venomous Aspirant's Weapons"] = {
1305253,
},
["Ensemble: Venomous Gladiator's Death Knight Armor"] = {
1305254,
},
["Ensemble: Venomous Gladiator's Demon Hunter Armor"] = {
1305255,
},
["Ensemble: Venomous Gladiator's Druid Armor"] = {
1305256,
},
["Ensemble: Venomous Gladiator's Evoker Armor"] = {
1305257,
},
["Ensemble: Venomous Gladiator's Hunter Armor"] = {
1305258,
},
["Ensemble: Venomous Gladiator's Mage Armor"] = {
1305259,
},
["Ensemble: Venomous Gladiator's Monk Armor"] = {
1305260,
},
["Ensemble: Venomous Gladiator's Paladin Armor"] = {
1305261,
},
["Ensemble: Venomous Gladiator's Priest Armor"] = {
1305262,
},
["Ensemble: Venomous Gladiator's Rogue Armor"] = {
1305263,
},
["Ensemble: Venomous Gladiator's Shaman Armor"] = {
1305264,
},
["Ensemble: Venomous Gladiator's Warlock Armor"] = {
1305265,
},
["Ensemble: Venomous Gladiator's Warrior Armor"] = {
1305266,
},
["Arsenal: Venomous Gladiator's Weapons"] = {
1305267,
},
["Ensemble: Venomous Warmonger's Cloth Armor"] = {
1305268,
},
["Ensemble: Venomous Warmonger's Leather Armor"] = {
1305269,
},
["Ensemble: Venomous Warmonger's Mail Armor"] = {
1305270,
},
["Ensemble: Venomous Warmonger's Plate Armor"] = {
1305271,
},
["Arsenal: Venomous Warmonger's Weapons"] = {
1305272,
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
["Soul Fang Alacrity"] = {
1305360,
},
["Soul Fang Venom"] = {
1305361,
},
["Spiteful Venom"] = {
1305367,
1305368,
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
1305384,
1305385,
1305386,
1305387,
1305404,
1305407,
},
["Undermining"] = {
1305390,
1305393,
1313472,
},
["Necrotic Tear"] = {
1305391,
},
["Skipper"] = {
1305392,
},
["Collect Twilight Brazier"] = {
1305401,
},
["[DNT]Poison Tornado"] = {
1305406,
},
["Collect Stormstout Hanging Lantern"] = {
1305414,
},
["[DNT] Create Grant Vine Grip Trigger"] = {
1305423,
},
["Luminous Grace"] = {
1305428,
},
["Banish the Darkness"] = {
1305429,
1305430,
},
["Collect Purified Dracthyr Stein"] = {
1305431,
},
["Collect Purified Goblin Cup"] = {
1305436,
},
["Poisoned Pace"] = {
1305440,
},
["Giant Grrloc"] = {
1305612,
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
["Anguished Cry"] = {
1305650,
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
["Collection: Mogu Mask"] = {
1305708,
},
["Desperate Thrash"] = {
1305709,
},
["Dark Titan's Mark"] = {
1305711,
},
["Collection: Witch Mask"] = {
1305719,
},
["Erratic Anguish"] = {
1305727,
},
["Collection: Tol'vir Mask"] = {
1305740,
},
["Poisonous Platelets"] = {
1305741,
1305744,
},
["Collection: Abomination Mask"] = {
1305743,
},
["Collection: Sha Mask"] = {
1305746,
},
["Collection: Treant Mask"] = {
1305747,
},
["[DNT] Squirrel Charge"] = {
1305750,
1305751,
1305760,
},
["Ensemble: Pyrewalker's Panoply"] = {
1305755,
},
["Ensemble: Miststalker's Harness"] = {
1305756,
},
["Ensemble: Galerider's Battlegear"] = {
1305757,
},
["Ensemble: Pledgebearer's Warplate"] = {
1305758,
},
["Arsenal: Amani Weaponry"] = {
1305759,
},
["Ward of the Uncoiled"] = {
1305773,
1305830,
1305837,
1305838,
},
["[DNT] Carry Squirrel Aura"] = {
1305780,
1305807,
},
["Refund Soul Shard"] = {
1305798,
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
1305822,
1305825,
},
["Doomscale Spawned Fail Stage 02"] = {
1305823,
},
["Congealing Bolt"] = {
1305826,
1305832,
1305833,
1307614,
},
["Snake Stomp"] = {
1305851,
1305852,
},
["Umbral Malignance"] = {
1305853,
},
["Bursting Malignance"] = {
1305854,
},
["Volatile Purge"] = {
1305877,
1305878,
1306086,
1308464,
1312967,
1316355,
1316356,
1316357,
},
["Collect Hatchery of Hissing Eggs"] = {
1305879,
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
["Shadow Whirlwind"] = {
1305945,
},
["Forgotten Memento"] = {
1305951,
},
["Ensemble: Wintry Witchwick Ensemble"] = {
1305953,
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
["Ensemble: Mossy Witchwick Ensemble"] = {
1306002,
},
["Collect Symbol of Halazzi, Loa of the Hunt"] = {
1306005,
},
["Ensemble: Moonlit Witchwick Ensemble"] = {
1306009,
},
["[DNT] Uncoiling"] = {
1306010,
},
["[DNT] Soul Transfer"] = {
1306012,
},
["Ensemble: Scarlet Witchwick Ensemble"] = {
1306013,
},
["test proc spell"] = {
1306018,
},
["Ensemble: Autumnal Witchwick Ensemble"] = {
1306025,
},
["Collect Clumped Asteroidea"] = {
1306027,
},
["Collect Soulcoiler's Ritual Candle"] = {
1306029,
},
["Collect Lost Explorers' Mailbox"] = {
1306032,
},
["Collect Venom-Fanged Font"] = {
1306036,
},
["Collect The Venomous Abyss Aureate Trophy"] = {
1306039,
},
["Collect The Venomous Abyss Argent Trophy"] = {
1306041,
},
["Collect The Venomous Abyss Gleaming Trophy"] = {
1306043,
},
["Collect Pillar of the Coiled Isle"] = {
1306045,
},
["Ensemble: Blushing Witchwick Ensemble"] = {
1306050,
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
1306077,
1309532,
1309535,
},
["[DNT] Fairy Controller"] = {
1306091,
},
["Renewed Vigor"] = {
1306118,
},
["Calcified Corpse"] = {
1306119,
1318329,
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
["Necrotic Ground"] = {
1306135,
},
["[DNT] Orweyna Grant EAB"] = {
1306146,
1306148,
1306149,
},
["Divine Power: Storm"] = {
1306159,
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
["Slitherfang"] = {
1306197,
},
["[DNT] Trigger Orweyna VO Player Killed"] = {
1306198,
},
["[DNT] Sounding"] = {
1306215,
1306238,
},
["Ancestor's Rally"] = {
1306220,
},
["Messy Eater"] = {
1306226,
1306227,
1306307,
1306330,
1306345,
},
["Ejecting Decay"] = {
1306231,
1306233,
1306244,
1306254,
1306261,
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
["Mod Scale Range"] = {
1306263,
},
["Collect Pillar of the Fanged Altar"] = {
1306276,
},
["Heavy Steps"] = {
1306278,
1306279,
},
["New Poisons"] = {
1306290,
},
["Twisting Venom"] = {
1306293,
1306295,
1306298,
1306306,
1306310,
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
["Ensemble: Venom-Cursed Dragonhawk's Raiment"] = {
1306321,
},
["Destroy Center Platform Eggs"] = {
1306334,
},
["[DNT] Talking - Stage 02"] = {
1306343,
},
["Rotten Blast"] = {
1306347,
},
["Nostand"] = {
1306348,
},
["Ensemble: Venom-Cursed Lynx's Garb"] = {
1306354,
},
["Ensemble: Venom-Cursed Eagle's Scales"] = {
1306355,
},
["Ensemble: Venom-Cursed Bear's Guard"] = {
1306358,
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
1306385,
1306386,
1311508,
},
["Greasy Hatchling"] = {
1306387,
1306388,
},
["Greasy Egg"] = {
1306389,
1316950,
},
["Butter Fingers"] = {
1306393,
},
["Achievement Started"] = {
1306395,
},
["Discordant Fire"] = {
1306413,
1306414,
1306415,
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
["Collect Lost Tortollan Scroll"] = {
1306457,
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
["Collect Zul'Aman Pine Tree"] = {
1306493,
},
["Collect Amani Forgemaster's Glaive"] = {
1306496,
},
["Collect Amani Forgemaster's Rack"] = {
1306497,
1306559,
},
["Collect Enchanted Eversong Trout"] = {
1306500,
},
["Collect Coiled Amani Hookshot"] = {
1306501,
1306566,
},
["Collect Fine Captain's Bottle"] = {
1306502,
},
["Collect Aetherlume Field Lamp"] = {
1306503,
1306570,
},
["Collect Piercing Amani Lapis"] = {
1306504,
1306574,
},
["Collect Inscribed Amani Mural"] = {
1306505,
},
["Collect Chiseled Amani Tablet"] = {
1306506,
1309662,
},
["Collect Roaring Amani Garnet"] = {
1306507,
1309668,
},
["Collect Stretched Snakeskin Rack"] = {
1306509,
1306587,
},
["Collect Mounted Moby"] = {
1306510,
1306589,
},
["Collect Rolled Bed Linens"] = {
1306511,
},
["Collect Tortollan Slingsack"] = {
1306512,
1306595,
},
["[DNT] Increase Drumming"] = {
1306548,
1306593,
},
["[DNT] Er'inye Quest Complete"] = {
1306552,
1306577,
},
["Collect Amani Forgemaster's Decorative Spear"] = {
1306554,
},
["Collect Ersatz Venom Splatter"] = {
1306557,
},
["Collect Keen Hex Mask"] = {
1306561,
},
["Collect Enchanted Voidwell Fish"] = {
1306564,
},
["Collect Proudmoore Ship-in-a-Bottle"] = {
1306568,
},
["Collect Twilight's Blade Bedroll"] = {
1306591,
},
["Collect Opalescent Amani Peridot"] = {
1306598,
},
["Arsenal: Venom-Cursed Arms"] = {
1306601,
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
["Venomfang Burst"] = {
1306639,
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
["[DNT]Zul'jan Transform Amani Nuke"] = {
1306652,
},
["Naj'kula's Amulet"] = {
1306654,
1306655,
1306656,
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
["Ula'took"] = {
1306694,
},
["Tortollan Traveler's Tincture"] = {
1306702,
},
["Tortollan Traveler's Chest"] = {
1306703,
},
["Compact Cookfire"] = {
1306704,
},
["Half-Shell Hot Pot"] = {
1306705,
},
["Ancient Memories of the Sea"] = {
1306706,
},
["Sea Glass Bauble"] = {
1306707,
},
["Sea Glass Lamp Post"] = {
1306708,
},
["Empty Tortollan Display Rack"] = {
1306709,
},
["Apothecary's Tortollan Display Rack"] = {
1306710,
},
["Mason's Tortollan Display Rack"] = {
1306711,
},
["Collector's Tortollan Display Rack"] = {
1306712,
},
["Sealeather Sack"] = {
1306713,
},
["Sealeather Satchel"] = {
1306714,
},
["Tortollan Tarp Tent"] = {
1306715,
},
["Tortollan Ledger"] = {
1306716,
},
["Combine Hex Troll Mask Fragments"] = {
1306733,
},
["Collect \"Summoning of Ula'tek\" Mural"] = {
1306738,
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
["Collect K'areshi Tea Cup"] = {
1306767,
},
["Collect Draenei Rock Goblet"] = {
1306771,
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
["Imminent Gale"] = {
1306822,
},
["Recovering Winds"] = {
1306823,
},
["Emerging Burst"] = {
1306830,
1306831,
},
["Collect \"Rage of the Shackled\" Mural"] = {
1306832,
},
["Unstable Void Energy"] = {
1306834,
1306842,
1306843,
1306867,
},
["Collect \"The Hunger Awakens\" Mural"] = {
1306839,
},
["Totemic Ritual"] = {
1306844,
},
["Shellraiser"] = {
1306848,
1306849,
1306850,
1306851,
},
["Toxic Surge"] = {
1306852,
1306853,
},
["Toxic Beam"] = {
1306854,
1306855,
1306856,
},
["Warden's Protection"] = {
1306857,
1306858,
1306859,
1307405,
1307406,
1309824,
1311818,
1313155,
1313965,
1314285,
1314286,
1314287,
1314288,
1314289,
1314290,
},
["Crash Out"] = {
1306861,
},
["Potion of Venomous Return"] = {
1306865,
1307435,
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
["Sanguine Storm"] = {
1306872,
1306876,
1313532,
1313533,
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
["Unstable Totem"] = {
1306890,
1306893,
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
["Establish Silvermoon Camp"] = {
1306929,
},
["Remember Silvermoon's Past"] = {
1306938,
},
["Venomous Champion's Illustrious Banner"] = {
1306978,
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
1307045,
1307047,
1307048,
1307049,
1307062,
},
["[DNT] Melee Damage Down"] = {
1307064,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Right: Periodic"] = {
1307069,
},
["Spicy Seasoning"] = {
1307078,
},
["Plunder Weapons"] = {
1307085,
},
["Get Big"] = {
1307087,
1307092,
},
["Deathward Bash"] = {
1307088,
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
1307113,
1307142,
1307150,
},
["Greater Venomous Infusion"] = {
1307114,
1307115,
},
["Rotting Claw"] = {
1307119,
1307120,
},
["Grenade Toss"] = {
1307121,
1307126,
1307128,
1307137,
1309741,
},
["Summon Cobras"] = {
1307122,
1307147,
},
["Dissolve Flesh"] = {
1307131,
},
["Viscous Burst"] = {
1307134,
1307138,
1307146,
},
["Spectral Echoes"] = {
1307139,
1307143,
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
["Voidstride"] = {
1307163,
1307217,
},
["Turgid Texts"] = {
1307164,
1307180,
},
["Fan of Fangs"] = {
1307169,
1307280,
},
["Venom Torrent"] = {
1307170,
},
["Magniloquent Repose"] = {
1307194,
1307196,
},
["Earthbound's Imprint"] = {
1307202,
1307205,
},
["[DNT] Candle"] = {
1307219,
1307651,
},
["Venom Splatter"] = {
1307222,
},
["Cosmetic Holy Healing Touch Effect (Self)"] = {
1307249,
},
["Retributive Strike"] = {
1307281,
},
["Voidveil Annihilation"] = {
1307283,
1307323,
},
["Ley-zer Beam"] = {
1307304,
1307422,
1307434,
},
["Collect Soulcoiler Skull"] = {
1307311,
},
["Collect Soulcoiler Jaw"] = {
1307313,
},
["Collect Altar of Corrosion"] = {
1307326,
},
["Ki'clak"] = {
1307328,
},
["Webbed Face"] = {
1307353,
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
1307540,
1307542,
1307550,
1312370,
1312371,
1312372,
1312373,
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
1307441,
1307522,
1307523,
1307524,
1307525,
1307528,
},
["Insidious Venomstone"] = {
1307442,
},
["Venomous Birthing"] = {
1307444,
1311917,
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
["[DNT] Puck Root"] = {
1307541,
},
["Burning Mask"] = {
1307545,
1307548,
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
["Mass Envenom"] = {
1307567,
},
["Soulcoil Barrier"] = {
1307578,
1307650,
},
["Feathered Bell"] = {
1307581,
1307582,
},
["Searing Spew"] = {
1307600,
1307603,
},
["Evolved"] = {
1307602,
},
["Noxious Shell"] = {
1307612,
1307613,
1307617,
},
["Collect Aqir Hunter's Trophy"] = {
1307620,
},
["Twitching Eggs"] = {
1307633,
},
["[DNT]Kings' Rest Teleport To Entrance"] = {
1307634,
},
["Noxious Splash"] = {
1307635,
},
["Harmless"] = {
1307636,
},
["Nemesis Influence"] = {
1307638,
},
["Latent Purifier"] = {
1307640,
1307641,
1307767,
},
["[DNT] Energy Generation"] = {
1307642,
1307708,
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
["[DNT] Energy Nil"] = {
1307709,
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
1307781,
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
["Zesty"] = {
1307843,
},
["Jeytha Dummy 04 (DNT)"] = {
1307844,
},
["Collect Small Wooden Floor Tile"] = {
1307851,
},
["Collect Large Wooden Floor Tile"] = {
1307853,
},
["Collect Small Triangular Wooden Tile"] = {
1307855,
},
["Collect Large Triangular Wooden Tile"] = {
1307857,
},
["Collect Tall Round Wooden Column"] = {
1307859,
},
["Collect Short Round Wooden Column"] = {
1307861,
},
["Collect Short Square Wooden Column"] = {
1307863,
},
["Collect Tall Square Wooden Column"] = {
1307865,
},
["Collect Small Wooden Wall Tile"] = {
1307867,
},
["Collect Large Wooden Wall Tile"] = {
1307869,
},
["Collect Wide Wooden Staircase"] = {
1307871,
},
["Collect Spiral Wooden Stairs"] = {
1307873,
},
["Poison Dart Frog"] = {
1307875,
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
["Ravenous Stomp"] = {
1307894,
1307899,
1307915,
1310413,
},
["[DNT] Uncoiling Energy - Rite Controller"] = {
1307898,
},
["Warrens Candlecooker"] = {
1307900,
},
["Kobold Dig-Thing"] = {
1307901,
},
["Cauldron Concoction"] = {
1307902,
},
["Kobold Sit-Thing"] = {
1307903,
},
["Highlighting High Light"] = {
1307904,
},
["Small Warrens Candle"] = {
1307905,
},
["Venomcursed Critical Strike"] = {
1307906,
1307910,
1317036,
},
["Medium Warrens Candle"] = {
1307907,
},
["Large Warrens Candle"] = {
1307908,
},
["Large Threedium Warrens Candle"] = {
1307909,
},
["Candle Cage"] = {
1307911,
},
["Hot Kobold Treasure"] = {
1307912,
},
["Bold Kobold Kabin"] = {
1307913,
},
["Cozy Kobold Crate"] = {
1307914,
},
["Longwick Rope"] = {
1307917,
},
["Droopy Longwick Rope"] = {
1307918,
},
["Hanging Longwick Rope"] = {
1307920,
},
["Venomcursed Mastery"] = {
1307922,
1307923,
},
["Book of Storytime"] = {
1307925,
},
["Venomcursed Haste"] = {
1307927,
1307928,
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
["Collect Tortollan Tarp Tent"] = {
1307947,
},
["Collect Tortollan Scholar Satchel"] = {
1307950,
},
["Collect Sealeather Sack"] = {
1307953,
},
["Collect Collector's Tortollan Display Rack"] = {
1307955,
},
["Collect Mason's Tortollan Display Rack"] = {
1307957,
},
["Collect Apothecary's Tortollan Display Rack"] = {
1307960,
},
["Collect Empty Tortollan Display Rack"] = {
1307963,
},
["Collect Sea Glass Lamp Post"] = {
1307965,
},
["Collect Sea Glass Bauble"] = {
1307968,
},
["Collect Ancient Memories of the Sea"] = {
1307970,
},
["Collect Half-Shell Hot Pot"] = {
1307972,
},
["Collect Compact Cookfire"] = {
1307974,
},
["Collect Tortollan Traveler's Chest"] = {
1307976,
},
["Collect Tortollan Traveler's Tincture"] = {
1307978,
},
["Collect Warrens Candlecooker"] = {
1307980,
},
["Collect Kobold Dig-Thing"] = {
1307982,
},
["Collect Kobold Sit-Thing"] = {
1307984,
},
["Collect Highlighting High Light"] = {
1307986,
},
["Collect Small Warrens Candle"] = {
1307988,
},
["Collect Medium Warrens Candle"] = {
1307990,
},
["Collect Large Warrens Candle"] = {
1307992,
},
["Collect Large Threedium Warrens Candle"] = {
1307994,
},
["Collect Candle Cage"] = {
1307996,
},
["Collect Hot Kobold Treasure"] = {
1307998,
},
["Collect Bold Kobold Kabin"] = {
1308000,
},
["Collect Cozy Kobold Crate"] = {
1308002,
},
["Collect Longwick Rope"] = {
1308004,
},
["Collect Droopy Longwick Rope"] = {
1308006,
},
["Collect Hanging Longwick Rope"] = {
1308008,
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
1308036,
1308037,
1308038,
1317237,
},
["Slithering Clutch"] = {
1308039,
1308040,
1308391,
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
["Poisoned Cheap Shot"] = {
1308100,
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
["Cytotoxin"] = {
1308148,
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
["Collect Brewfest Crate"] = {
1308292,
},
["Collect Traditional Brewfest Banner"] = {
1308294,
},
["Collect Brewfest Fence"] = {
1308296,
},
["Collect Brewfest Fencepost"] = {
1308298,
},
["Collect Hanging Brewfest Wreath"] = {
1308300,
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
1308323,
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
1308356,
1308481,
1308482,
},
["Blood Bishop"] = {
1308368,
1322480,
1329151,
},
["Visceral Burst"] = {
1308385,
1308386,
1308389,
},
["Phase-Lost Rustbolt Rocketpack"] = {
1308395,
},
["Answered Calling"] = {
1308399,
1308647,
},
["Cancel: Jetpack"] = {
1308408,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 01 Complete"] = {
1308417,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 02 Complete"] = {
1308421,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 03 Complete"] = {
1308422,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 04 Complete"] = {
1308423,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 05 Complete"] = {
1308424,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Account - Scenario 06 Complete"] = {
1308425,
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
["Static Build-Up"] = {
1308442,
1308447,
1308486,
},
["[DNT]Malacrass Intro"] = {
1308443,
},
["[DNT]Malacrass Transform"] = {
1308444,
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
["Laced Edge"] = {
1308512,
1308518,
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
1308566,
},
["[DNT] Push Action Set Check"] = {
1308541,
1308545,
},
["The Carnage Pit"] = {
1308544,
},
["Absorb Curse"] = {
1308552,
},
["[DNT] Normal + Hard Unlock"] = {
1308554,
},
["Shadow Shard Sliver"] = {
1308559,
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
1308593,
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
["Invigorating Chill"] = {
1308624,
},
["Giant Growth - 300%"] = {
1308642,
},
["Bloodburrow Rootbind"] = {
1308655,
},
["Warmth of Jan'alai"] = {
1308662,
},
["Blood of the Old Ones"] = {
1308670,
1316679,
},
["Eclipse Fragment"] = {
1308671,
1308672,
1308673,
1308674,
1314849,
},
["Lost Refulgence"] = {
1308675,
},
["Cursed Badge of the Soulcoilers"] = {
1308693,
},
["Enervating Chill"] = {
1308699,
},
["Spirit Sprouts"] = {
1308717,
},
["Well Resting"] = {
1308719,
},
["Rootwrath Onslaught"] = {
1308722,
1308737,
1308747,
},
["Raid Boss Immunity - Immunities Purges Effect"] = {
1308723,
},
["Threatened"] = {
1308724,
},
["Afterlife Ale"] = {
1308734,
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
["Caustic Rain"] = {
1308801,
1308835,
1308839,
1308841,
},
["Fiery Hexmask Familiar"] = {
1308804,
},
["Summon Fiery Hexmask Familiar"] = {
1308805,
},
["Rootshield"] = {
1308826,
},
["Overexerted"] = {
1308827,
},
["Unnerving Bait"] = {
1308829,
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
1308874,
1308878,
1308879,
1310702,
},
["Nullshards"] = {
1308880,
1308881,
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
["Exhaustion Removal"] = {
1308938,
},
["[DNT] Decor Proxy"] = {
1308941,
},
["[DNT] Heart Beam"] = {
1308948,
1308950,
1308954,
},
["Delver's Corroded Pouch of Undercoin"] = {
1308957,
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
["Generic Spell"] = {
1308998,
1313420,
1313667,
1313755,
1313966,
1314381,
1314387,
1314394,
1314397,
1314434,
1314435,
1314451,
1314534,
1314535,
1314536,
1314537,
1314538,
1314539,
1314844,
1314909,
1315222,
1315223,
1315224,
1315225,
1315525,
1315786,
1315787,
1316706,
1316707,
1316739,
1316793,
1316795,
1316796,
1316798,
1317008,
1317009,
1317010,
1317287,
1317289,
1317568,
1318271,
1318272,
1318313,
1318382,
1319361,
1320151,
1320152,
1320167,
1320168,
},
["Inescapable Grasp"] = {
1309006,
1309008,
},
["Coaxing Slime"] = {
1309022,
},
["Splatter Claw"] = {
1309040,
1309055,
1309056,
},
["Venom Recall"] = {
1309057,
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
["Collect Color-Curious Candle"] = {
1309097,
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
1309139,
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
1309235,
},
["Lil' Mon"] = {
1309175,
},
["Skull Giggling"] = {
1309188,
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
["[DNT] [AUTOGEN] Collect 12PH_Leg_Book_Troll_03.M2"] = {
1309301,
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
["Wintry Witchwick's Rider"] = {
1309340,
},
["Swarmstorm"] = {
1309352,
1309361,
1309367,
1309383,
},
["[DNT]B'faloh Comforted"] = {
1309362,
},
["[DNT] Portal Part 1"] = {
1309363,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Character - Final Boss Kill"] = {
1309365,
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
["Ritual Reversal"] = {
1309390,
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
["Virulent Twister"] = {
1309415,
1309416,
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
["Lightbearer's Shield Fragment"] = {
1309434,
1309441,
1309526,
1309682,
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
["Collect Framed Moonbrook Quilt"] = {
1309460,
},
["Collect Jansen Farm Floral Basket"] = {
1309464,
},
["Collect Sentinel Hill Rocking Chair"] = {
1309466,
},
["Collect Demont Orchard Juicer"] = {
1309469,
},
["Noxious Slick"] = {
1309471,
},
["Collect Westfall Harvest Lamp"] = {
1309473,
},
["Collect Maxwell Stables Saddle"] = {
1309475,
},
["Collect Torquewrench Tractor"] = {
1309477,
},
["Collect Saldean Autumnal Woven Rug"] = {
1309479,
},
["Collect Furlbrow Farm Pumpkin Trio"] = {
1309481,
},
["Collect Molsen Farm Corn Row"] = {
1309484,
},
["Collect Old Moonbrook Creeping Ivy"] = {
1309486,
},
["Collect Westfall Farmer's Shed"] = {
1309489,
},
["Collect Sentinel Hill Picnic Table"] = {
1309492,
},
["Collect Old Moonbrook Daylight Window"] = {
1309494,
},
["Refractive Images"] = {
1309497,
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
["[DNT] Inverted Infusion Totem"] = {
1309528,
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
["Warbound Pack of Hero Mistcrests"] = {
1309600,
},
["Warbound Pack of Veteran Mistcrests"] = {
1309609,
},
["[DNT] Necro Beam Sky Pillar"] = {
1309626,
},
["Rage of the Hash'ey"] = {
1309632,
},
["Fish Cleanup"] = {
1309656,
},
["Collect \"Cursed Gaze of Ula'tek\" Mural"] = {
1309657,
},
["Collect Venomous Defender's Barricade"] = {
1309683,
},
["Summon Looming Mutagenitor - Sound Only"] = {
1309707,
},
["[DNT] Binding Snare"] = {
1309716,
},
["Mark of the Halazzi"] = {
1309717,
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
1309759,
1309953,
1309956,
1309959,
1310498,
1310691,
},
["Light's Justice"] = {
1309762,
1309766,
1309782,
},
["Refraction"] = {
1309786,
1309787,
},
["Amplified Refraction"] = {
1309793,
},
["Tame Beast - DEBUG"] = {
1309800,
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
1309827,
},
["Trail of Halazzi"] = {
1309828,
},
["Nalorakk's Strength Charm"] = {
1309830,
},
["Feathers of Akil'zon"] = {
1309831,
},
["Souvenir Support"] = {
1309839,
},
["Rite of Jan'alai's Flame"] = {
1309844,
},
["Deadly Bolt"] = {
1309845,
1315058,
},
["Ping Er'inye [DNT]"] = {
1309859,
},
["Sigil of the Impending Eclipse"] = {
1309868,
},
["Forestall the End"] = {
1309909,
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
["Frigid Roar"] = {
1309919,
},
["[DNT] [NYI] Consecutive Bounce Count"] = {
1309920,
},
["[DNT] Fungal Missile"] = {
1309921,
1309922,
},
["Applying Reagent"] = {
1309923,
},
["Collect Beguiling Memories of the Sea"] = {
1309929,
},
["Guillotined"] = {
1309940,
1309944,
},
["Collect Protected Tortollan Scroll Case"] = {
1309942,
},
["Harsh Winter"] = {
1309947,
1309951,
1309964,
},
["Collect Seeker's First Draft"] = {
1309948,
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
["[DNT] Summon Cursed Spirit"] = {
1309984,
},
["[DNT] Summon Uncursed Spirit"] = {
1309985,
},
["Mutating Elixir"] = {
1310012,
1310271,
},
["[DNT]Sarcophagus Room Door Open"] = {
1310016,
},
["Twisted Curse"] = {
1310017,
},
["Ancient Guardian's Aid"] = {
1310018,
},
["Maddened Pursuit"] = {
1310019,
},
["[DNT]Assign Left Doors With Entry String ID"] = {
1310024,
},
["Relic Rupture"] = {
1310027,
1310028,
1310031,
1311587,
},
["Spooky Mask"] = {
1310032,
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
["Eerie Lure"] = {
1310061,
},
["[DNT] Necro Fade"] = {
1310065,
},
["Call the Swarm"] = {
1310082,
1310083,
},
["Acidbrood Scourge"] = {
1310088,
},
["Player Check"] = {
1310091,
1310093,
},
["Feasted"] = {
1310096,
},
["Tainted Burst"] = {
1310105,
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
["Ensemble: Witch Hunter's Shadow Attire"] = {
1310182,
},
["Ensemble: Witch Hunter's Forest Attire"] = {
1310187,
},
["Ensemble: Witch Hunter's Bloodied Attire"] = {
1310188,
},
["Ensemble: Witch Hunter's Ivory Attire"] = {
1310192,
},
["Collect BlizzCon Doormat"] = {
1310204,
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
["Hiveborne Hearthstone"] = {
1310234,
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
["Luminescent Phoenixblade"] = {
1310252,
1310255,
1310258,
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
["Flames of Ula'tek"] = {
1310287,
},
["[DNT] Herald Boss - Entrance Spell 02 - Boss Void Visual"] = {
1310298,
},
["Spawn Loot"] = {
1310312,
},
["Mending Void"] = {
1310324,
},
["Cancel Scenes"] = {
1310351,
},
["Toxic Atrophy"] = {
1310358,
1310547,
1310666,
1310974,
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
["Ensemble: Executive Chef's Uniform"] = {
1310399,
},
["Collect Kith'ix's Seal"] = {
1310400,
},
["Twisted Horror's Tendril"] = {
1310404,
1310446,
1310830,
},
["Ensemble: Sous Chef's Uniform"] = {
1310405,
},
["Ensemble: Grill Chef's Uniform"] = {
1310406,
},
["Ensemble: Pastry Chef's Uniform"] = {
1310409,
},
["Ensemble: Sauce Chef's Uniform"] = {
1310410,
},
["Ensemble: Head Chef's Uniform"] = {
1310411,
},
["Devastating Power"] = {
1310414,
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
["Blast Chunks"] = {
1310487,
1310488,
1310489,
},
["Toxic Cascade"] = {
1310511,
},
["[DNT] Cancel Jeytha Aura"] = {
1310537,
1310538,
1310539,
1310540,
1310541,
1310542,
},
["Reset Mannoroth Fight"] = {
1310545,
},
["Call of the Skardyn"] = {
1310549,
},
["Conqueror's Venomous Varnish"] = {
1310575,
},
["Conqueror's Venomous Lacquer"] = {
1310578,
},
["[DNT] Cancel Eligible for Storytime"] = {
1310618,
},
["Arsenal: Scout Team Seven Weapons"] = {
1310620,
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
["Static Shocks"] = {
1310692,
1310693,
},
["Malevolent Resonance"] = {
1310732,
1310733,
1310734,
1310744,
1312132,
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
["Necrotic Energy"] = {
1310756,
1310757,
1310758,
},
["Fester Burst"] = {
1310763,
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
["Wood-Cursed Hearthstone"] = {
1310840,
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
["Collect Zhevraskin Rug"] = {
1310965,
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
["Ring of Death"] = {
1310985,
1310986,
1310987,
1310988,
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
["Collect Ancient Uldaman Tome"] = {
1311069,
},
["Collect Broken Uldaman Statue"] = {
1311071,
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
["Ensemble: Storyteller's Black Headgear"] = {
1311548,
},
["Ensemble: Storyteller's Dark Headgear"] = {
1311549,
},
["Ensemble: Storyteller's Green Headgear"] = {
1311550,
},
["Ensemble: Storyteller's Crimson Headgear"] = {
1311552,
},
["Ensemble: Storyteller's Blue Headgear"] = {
1311553,
},
["Ensemble: Storyteller's Brown Headgear"] = {
1311554,
},
["Ensemble: Storyteller's White Headgear"] = {
1311555,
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
["Blight Vein"] = {
1311600,
1311602,
1311609,
1317955,
},
["[DNT] AI Controller"] = {
1311636,
},
["Torrential Surge"] = {
1311644,
1311679,
},
["Collect a Bunch of Rooms"] = {
1311707,
},
["Summon Delve Altar"] = {
1311713,
},
["Disruption Orb"] = {
1311726,
},
["Disrupting Blast"] = {
1311730,
},
["Orb of Disruption"] = {
1311747,
1311750,
1311752,
},
["Dusting Hands"] = {
1311761,
},
["Summon Skeletal Archer"] = {
1311773,
},
["Bone Eruption"] = {
1311774,
1311775,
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
["Collect Venomous Thread"] = {
1311824,
},
["Collect Venomous Globule"] = {
1311828,
},
["Collect Pungent Atal'Utek Shroom"] = {
1311831,
},
["Collect Atal'Utek Ivy"] = {
1311833,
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
1311847,
},
["Flank"] = {
1311848,
1311849,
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
["Collect Ominous Ritual Wall Scroll"] = {
1311878,
},
["[DNT] THIS IS A TEST"] = {
1311905,
},
["Dark Waves"] = {
1311923,
1311933,
},
["Shadeweaver's Hearthstone"] = {
1311934,
},
["Enter The Venomous Abyss Raid Story Mode"] = {
1311939,
},
["Collect Corrosive Cache"] = {
1311944,
},
["[DNT]Targeting CD"] = {
1311959,
},
["Hedonic Gorging"] = {
1311969,
},
["Collect Tale of the First Warchief"] = {
1311970,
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
["Jan'alai's Light"] = {
1312018,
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
["Fire Shock"] = {
1312030,
},
["[DNT] Look At - AIAdvert - Social - Conversation Advertise"] = {
1312058,
},
["Fire Cascade"] = {
1312068,
1312072,
1312073,
1312075,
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
1312138,
1312139,
1312140,
1312141,
1312142,
1312143,
},
["Awakening Slam"] = {
1312146,
1312148,
},
["[DNT]Summon Half-Finished Mummy"] = {
1312147,
},
["Rancid Yolk"] = {
1312150,
},
["Collect Anima-Infused Dreamcatcher"] = {
1312186,
},
["[DNT] Shovel"] = {
1312239,
},
["[DNT] Lantern"] = {
1312247,
},
["Collect Shielded Lightforged Pylon"] = {
1312254,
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
["Miasmic Coating"] = {
1312366,
},
["Divine Blades"] = {
1312377,
1312379,
1312382,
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
1312423,
1312481,
1313027,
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
["Embalm"] = {
1312569,
},
["[DNT] Targeted"] = {
1312601,
},
["Ula'tek Death Cosmetic"] = {
1312638,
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
["Collect Decorative Lightforged Holo-Screen"] = {
1312748,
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
["Command Constructs"] = {
1312848,
1312911,
},
["Embalming Ritual"] = {
1312850,
},
["Collect Simple Hallow's End Candle"] = {
1312906,
},
["Soulgate"] = {
1312937,
},
["Collect Enchanted Hallow's End Candle"] = {
1312941,
},
["Collect Heartsbane Candle"] = {
1312944,
},
["Collect Spooky Scarecrow"] = {
1312952,
},
["Collect Candlelit Smiling Jack-o'-Lantern"] = {
1312960,
},
["Collect Unlit Smiling Jack-o'-Lantern"] = {
1312978,
},
["Looking at You"] = {
1312989,
},
["Collect Buckled Witch Hat"] = {
1312990,
},
["Impetuous Wrath"] = {
1312998,
},
["Collect Eternally Powered Glowskull"] = {
1313001,
},
["Collect Heartsbane Ritual Markings"] = {
1313004,
},
["Collect Ominous Heartsbane Banner"] = {
1313006,
},
["Collect Elaborate Heartsbane Doom Catcher"] = {
1313008,
},
["Collect Heartsbane Doom Catcher"] = {
1313011,
},
["Rock Visual"] = {
1313032,
1313485,
},
["Collect Hanging Lightforged Standard"] = {
1313036,
},
["Collect Lightforged Holo-Tower"] = {
1313038,
},
["Collect Lightforged Holo-Barricade"] = {
1313040,
},
["Collect Lightforged Holo-Parapet"] = {
1313042,
},
["Collect Lightforged Holo-Shield"] = {
1313045,
},
["Collect Gilded Stonework Altar"] = {
1313048,
},
["Collect Gleaming Lightforge"] = {
1313050,
},
["Collect Hanging Argunite Lamp"] = {
1313052,
},
["Collect Argunite Sconce"] = {
1313054,
},
["Collect Standing Argunite Lamp"] = {
1313056,
},
["Collect Eredath Artisan's Workbench"] = {
1313058,
},
["Collect Argunite Crystal Storage"] = {
1313060,
},
["Collect Raw Argunite Supply"] = {
1313062,
},
["Collect Carved Argunite Supply"] = {
1313064,
},
["Collect Shimmering Lightforged Canister"] = {
1313066,
},
["Collect Gleaming Lightforged Grindstone"] = {
1313068,
},
["Collect Lightforged Recall Beacon"] = {
1313070,
},
["Collect Lightforged Control Console"] = {
1313073,
},
["Collect Replica Crown of the Triumvirate"] = {
1313075,
},
["Collect Golden Argunite Crystal"] = {
1313077,
},
["Collect Celadon Argunite Crystal"] = {
1313079,
},
["Collect Amethyst Argunite Crystal"] = {
1313081,
},
["Collect Reinforced Empyrium Tile"] = {
1313083,
},
["Collect Decorative Lightweave Bolt"] = {
1313085,
},
["Collect Solar Mana-Ring"] = {
1313087,
},
["Collect Ceremonial Lightforged Standard"] = {
1313089,
},
["Collect Eredath Worktable"] = {
1313091,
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
["Collect Spidery Witch Hat"] = {
1313159,
},
["Collect Apple Bobbing Bucket"] = {
1313172,
},
["Collect Candlelit Shrieking Jack-o'-Lantern"] = {
1313175,
},
["Collect Candlelit Ogre Jack-o'-Lantern"] = {
1313177,
},
["Collect Filled Candy Bucket"] = {
1313179,
},
["Collect Unlit Shrieking Jack-o'-Lantern"] = {
1313181,
},
["Collect Unlit Ogre Jack-o'-Lantern"] = {
1313184,
},
["Collect Elaborate Heartsbane Ritual Markings"] = {
1313186,
},
["Collect Ominous Heartsbane Shrine"] = {
1313188,
},
["Collect Heartsbane Stone Circle"] = {
1313190,
},
["Collect Heartsbane Banner"] = {
1313192,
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
["Collect Looming Heartsbane Effigy"] = {
1313216,
},
["[DNT] Cycle Scenario Propping"] = {
1313251,
},
["Stone-Carved Crusher"] = {
1313280,
},
["Autumn Dream Jumper"] = {
1313284,
},
["[DNT] Teach Flightpaths"] = {
1313285,
},
["Kill Credit: Ula'tek Defeated"] = {
1313308,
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
["Doomscale Cauldron"] = {
1313355,
},
["Shadowpaw Wood Watcher"] = {
1313363,
},
["Holy Grace"] = {
1313377,
1313427,
1313430,
},
["Collect Scarecrow Pepe"] = {
1313383,
},
["Collect Horrific Head of the Horseman"] = {
1313385,
},
["Chilling Frost"] = {
1313391,
1313393,
1313395,
},
["Frost Orb"] = {
1313402,
1313448,
},
["Thinned Blood"] = {
1313422,
1314178,
1314273,
},
["Ensemble: Drustvar Smuggler's Attire"] = {
1313434,
},
["Ensemble: Seabound Smuggler's Attire"] = {
1313435,
},
["Ensemble: Dockside Smuggler's Attire"] = {
1313436,
},
["Ensemble: Village Patrolman's Regalia"] = {
1313437,
},
["[DNT] Fresh Meat Blood Decal"] = {
1313441,
},
["Handful of Treats"] = {
1313454,
},
["[DNT] Soloability Active"] = {
1313466,
},
["[DNT] VFX Ghost Gas Red"] = {
1313468,
},
["Shrieking Blightscale"] = {
1313473,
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
["Ingested Venom"] = {
1313529,
},
["Acidic Expulsion"] = {
1313531,
},
["Wandering Nightmares"] = {
1313564,
1313565,
1313567,
},
["Rock Demolition"] = {
1313573,
},
["[DNT] Chop Wood"] = {
1313590,
},
["Collect Fae Animashroom"] = {
1313595,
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
["Ensemble: Outfitter's Autumn Vest"] = {
1313607,
},
["Ensemble: Outfitter's Formal Attire"] = {
1313608,
},
["Ensemble: Outfitter's Navy Vest"] = {
1313609,
},
["Ensemble: Outfitter's Oak Vest"] = {
1313610,
},
["Ensemble: Outfitter's Blush-Grey Vest"] = {
1313611,
},
["Ensemble: Outfitter's Wine-Charred Vest"] = {
1313612,
},
["[DNT] Bar Sweep"] = {
1313635,
},
["Collect Autumnal Westfall Barn Facade"] = {
1313651,
},
["Collect Springtime Westfall Barn Facade"] = {
1313655,
},
["Collect Old Moonbrook Nighttime Window"] = {
1313663,
},
["Slithering Gestation"] = {
1313754,
},
["Boiling Venom"] = {
1313757,
1313758,
1315342,
1315343,
},
["Akil'zon's Talons"] = {
1313759,
1313761,
1319080,
1319081,
},
["Grievous Plague"] = {
1313769,
1316099,
},
["[DNT] Intro Sequence"] = {
1313780,
1313781,
1313782,
},
["Sporebearer Fungal Strider"] = {
1313788,
},
["Magical Trash"] = {
1313800,
},
["Barrier Integrity"] = {
1313802,
},
["Drain Barrier"] = {
1313803,
1313804,
},
["J'imothy"] = {
1313813,
},
["Spawn Ancient Keyper's Bag"] = {
1313829,
1313830,
},
["Lock and Key"] = {
1313845,
},
["Akil'zon's Swiftness"] = {
1313862,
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
1313875,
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
["Slayer's Faithful Tracker"] = {
1314164,
},
["Hot Motocross Bunmover 4000"] = {
1314165,
},
["Hot Motocross Bunmover 4200"] = {
1314166,
},
["Hot Motocross Bunmover 4400"] = {
1314168,
},
["Hot Motocross Bunmover 4600"] = {
1314169,
},
["Inquisitor's Messenger"] = {
1314175,
},
["Ashen Dreadglider"] = {
1314189,
},
["Collect Nathrian Reaching Briar"] = {
1314217,
},
["Collect Nathrian Forked Briar"] = {
1314219,
},
["Collect Large Nathrian Briar Root"] = {
1314221,
},
["Collect Small Nathrian Briar Root"] = {
1314223,
},
["Collect Nathrian Leafy Briar"] = {
1314225,
},
["Collect Nathrian Thicket Hedge"] = {
1314227,
},
["Collect Lonely Banewood Pine"] = {
1314229,
},
["Collect Spherical Nathrian Topiary"] = {
1314231,
},
["Collect Nathrian Sinstain Oak"] = {
1314233,
},
["Collect Nathrian Sinstain Bush"] = {
1314235,
},
["Collect Brightburned Nathrian Clawbush"] = {
1314237,
},
["Collect Brightburned Nathrian Root"] = {
1314239,
},
["Collect Nathrian Sinstain Ivy Cluster"] = {
1314241,
},
["Collect Endmire Sinsticker Bush"] = {
1314243,
},
["Collect Endmire Anima Blossom"] = {
1314245,
},
["Collect Nathrian Fungal Rotcap"] = {
1314247,
},
["Collect Pale Nathrian Rose"] = {
1314249,
},
["Collect Large Nathrian Bladebush"] = {
1314251,
},
["Collect Nathrian Rubyroot Growth"] = {
1314253,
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
["Spiritual Fire Conduit"] = {
1314350,
1314351,
1327390,
1327392,
1327393,
1327394,
},
["Spiritual Mist Conduit"] = {
1314353,
1314355,
},
["Collect Fae Anima Wall Lantern"] = {
1314361,
},
["Halazzi's Shroud"] = {
1314367,
1314389,
1314390,
},
["[DNT] Bar Tend"] = {
1314385,
},
["Falco Strikes"] = {
1314402,
1315100,
},
["Channelling"] = {
1314419,
},
["Collect Small Shadowmoon Shadebrush"] = {
1314477,
},
["Collect Overgrown Valuun Shrub"] = {
1314479,
},
["Collect Verdant Mire Scale-Leaf"] = {
1314481,
},
["Collect Mature Star Lily"] = {
1314483,
},
["Collect Embaari Beech Tree"] = {
1314485,
},
["Collect Pale Shadowmoon Willow"] = {
1314487,
},
["Collect Huddled Nightmarsh Blossom"] = {
1314490,
},
["Collect Curved Karabor Hedge"] = {
1314492,
},
["Collect Elaborate Karabor Hedge"] = {
1314494,
},
["Collect Karabor Hedge"] = {
1314496,
},
["Collect Shadow Lily Bloom"] = {
1314498,
},
["Collect Gloomshade Glowpod"] = {
1314500,
},
["Collect Karabor Beech Tree"] = {
1314502,
},
["Collect Verdant Shadowmoon Willow"] = {
1314504,
},
["Collect Lunarfall Beech Tree"] = {
1314506,
},
["[DNT] Fountain Channeling"] = {
1314518,
1314521,
},
["[DNT] Mod Max Health 99%"] = {
1314595,
},
["Collect Anima-Powered Anvil"] = {
1314605,
},
["Collect Restored Night Fae Sigil"] = {
1314607,
},
["Collect Fae Lantern Blossom"] = {
1314610,
},
["Collect Celestial Grovebush"] = {
1314612,
},
["Collect Vulpera War Banner"] = {
1314614,
},
["Collect Blooming Celestial Dreamleaf"] = {
1314616,
},
["Collect Fae Moonbough Table"] = {
1314618,
},
["Collect Small Shimmering Moonvine"] = {
1314620,
},
["Collect Wooden Vulpera Caravan"] = {
1314622,
},
["Collect Damaged Nomad's Makeshift Barricade"] = {
1314624,
},
["Collect Wildgrove Leaf Pile"] = {
1314626,
},
["Collect Fae Moonbough Cocoon"] = {
1314628,
},
["Collect Lush Wildgrove Fern"] = {
1314630,
},
["Collect Nomad's Warped Water Gourd"] = {
1314632,
},
["Collect Nomad's Steel Lantern"] = {
1314634,
},
["Collect Nomad's Campfire Grill"] = {
1314636,
},
["Collect Nomad's Serving Sundries"] = {
1314638,
},
["Collect Long Red Vulpera Cushion"] = {
1314640,
},
["Collect Vulpera Postbox"] = {
1314642,
},
["Collect Nomad's Round Cushion"] = {
1314644,
},
["Collect Fae Moonbough Scroll"] = {
1314646,
},
["Collect Nomad's Steel Forge"] = {
1314648,
},
["Collect Fortified Nomad's Makeshift Barricade"] = {
1314650,
},
["Collect Nomad's Mortar and Pestle"] = {
1314652,
},
["Collect Nomad's Covered Serving Bowl"] = {
1314654,
},
["Collect Nomad's Serving Bowl"] = {
1314656,
},
["Collect Nomad's Stone Pitcher"] = {
1314658,
},
["Collect Nomad's Bowl Set"] = {
1314660,
},
["Collect Reinforced Nomad's Makeshift Barricade"] = {
1314662,
},
["Collect Vacant Buzzard Roost"] = {
1314664,
},
["Collect Closed Vulpera Scroll"] = {
1314666,
},
["Collect Nomad's Wooden Lamppost"] = {
1314668,
},
["Collect Nomad's Worn Water Gourd"] = {
1314670,
},
["Collect Nomad's Water Gourd"] = {
1314672,
},
["Collect Nomad's Wooden Table"] = {
1314674,
},
["Collect Nomad's Stone Urn"] = {
1314676,
},
["Collect Nomad's Refreshment Set"] = {
1314678,
},
["Collect Blue Vulpera Cushion"] = {
1314680,
},
["Collect Black Vulpera Cushion"] = {
1314682,
},
["Collect Starseed Sapling"] = {
1314684,
},
["Collect Dormant Wildseed"] = {
1314686,
},
["Collect Ornate Vulpera Caravan"] = {
1314688,
},
["Collect Hanging Wildseed"] = {
1314690,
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
["Ensemble: Rexxar's Fabled Attire"] = {
1314712,
},
["[DNT] Ritual Summon"] = {
1314714,
1314746,
},
["Loa-Blessed Wayfarer"] = {
1314715,
},
["Collect Caravan Smith's Anvil"] = {
1314719,
},
["Collect Fae Moonbough Gate"] = {
1314725,
},
["Collect Leaning Wildgrove Tree"] = {
1314730,
},
["Collect Hanging Wildgrove Ivy"] = {
1314732,
},
["Collect Lush Celestial Moonbough"] = {
1314734,
},
["Collect Leaning Celestial Orchid"] = {
1314736,
},
["Collect Fae Animashroom Circle"] = {
1314738,
},
["[DNT] Big Shield"] = {
1314740,
},
["Unmoored Aggression"] = {
1314745,
1314751,
},
["Loa Armament"] = {
1314756,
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
["Collect Tome of the Sea"] = {
1314786,
},
["Collect Origin of the Silver Hand"] = {
1314796,
},
["Collect A Brief History of the Titans"] = {
1314801,
},
["Ensemble: Wood Haunter's Guise of the Wight"] = {
1314836,
},
["Hardened Venom"] = {
1314837,
},
["Ensemble: Ice-Walker's Guise of the Wight"] = {
1314839,
},
["Ensemble: Embered Guise of the Wight"] = {
1314840,
},
["Ensemble: Frost Revenant's Guise of the Wight"] = {
1314841,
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
["Hex-Cursed Manifestation"] = {
1315041,
},
["Plague Eruption"] = {
1315048,
1315049,
1315050,
},
["[DNT] Zzyg'ee"] = {
1315081,
},
["Ursine's Ironhide"] = {
1315082,
1315094,
1315096,
},
["Eye of the Lynx"] = {
1315084,
1315099,
1315121,
},
["Falco Strike"] = {
1315111,
1315115,
},
["Collect Nagrand Clover Cluster"] = {
1315126,
},
["Collect Nagrand Wild Wheat"] = {
1315128,
},
["Collect Young Sentinel Tree"] = {
1315131,
},
["Collect Highmaul Sentinel Tree"] = {
1315133,
},
["Collect Wandering Sentinel Tree"] = {
1315135,
},
["Collect Mature Spiritwood Oak"] = {
1315137,
},
["Collect Spiritwood Oak Stump"] = {
1315139,
},
["Collect Sentinel Tree Root"] = {
1315141,
},
["Collect Stonecrag Sentinel Tree"] = {
1315143,
},
["Collect Kalandrios Lily"] = {
1315145,
},
["Collect Aborius Pod Plant"] = {
1315147,
},
["Collect Gordawg Mossy Rock"] = {
1315149,
},
["Collect Nagrand Heart Ivy"] = {
1315151,
},
["Collect Skysong Sentinel Tree"] = {
1315153,
},
["Collect Incineratus Grass Patch"] = {
1315155,
},
["[DNT] Gloombomb"] = {
1315157,
},
["Consumed by Resentment"] = {
1315202,
},
["Libram of the Matriarch"] = {
1315208,
},
["Matriarch's Wings"] = {
1315209,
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
["Spectral Regeneration"] = {
1315264,
},
["Concealed in Fog"] = {
1315266,
},
["[DNT] Shared Entrance Tooltip - Normal"] = {
1315274,
},
["Chaotic Frenzy"] = {
1315278,
1315279,
1315293,
},
["Chaotic Impact"] = {
1315287,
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
["Collect Everbloom Forest Floor"] = {
1315337,
},
["Shambling Phantasm"] = {
1315370,
1315371,
1315374,
},
["Zyg'ee"] = {
1315373,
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
["[DNT] Kindo Fanfare"] = {
1315424,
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
["Apple Bobbing Bucket"] = {
1315433,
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
["Spidery Witch Hat"] = {
1315440,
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
["Collect Mysterious Imported Piranha"] = {
1315492,
},
["[DNT] Bomb Crate Lit"] = {
1315499,
},
["Hands of the Lost"] = {
1315509,
},
["[DNT] Clear Cosmetic Auras"] = {
1315522,
},
["Collect \"Pride of Stormwind\" Statue"] = {
1315529,
},
["Bloody Step"] = {
1315558,
1315559,
1315560,
},
["[DNT] Crucible - Void Shrine Death"] = {
1315658,
},
["Collect Beloved Murloc Plushie"] = {
1315668,
},
["Collect Beloved Ottuk Plushie"] = {
1315670,
},
["Collect Beloved Ottuuuuuuk Plushie"] = {
1315672,
},
["Collect Lillistrasza's Lucky Duck Plushie"] = {
1315674,
},
["Collect Beloved Plush Doll"] = {
1315676,
},
["Lillistrasza's Lucky Duck Plushie"] = {
1315691,
},
["Summon Zah'ran"] = {
1315704,
},
["Beloved Ottuk Plushie"] = {
1315719,
},
["Soul Trial"] = {
1315721,
},
["Beloved Ottuuuuuuk Plushie"] = {
1315728,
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
["[DNT] Periodic Eye Spawn"] = {
1315762,
},
["Beloved Murloc Plushie"] = {
1315766,
},
["Collect \"Gnoma Lisa\" Painting"] = {
1315776,
},
["Spider Nova"] = {
1315833,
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
["Collect Amani Open Fire Grill"] = {
1315975,
},
["Collect Amani Hex Candle"] = {
1315977,
},
["Collect Ancient Amani Mural"] = {
1315979,
},
["Collect Corroded Amani Sconce"] = {
1315982,
},
["Collect Tusked Amani Canoe"] = {
1315984,
},
["Collect Boralus Swill Bottle"] = {
1316040,
},
["[DNT] Spawn Visuals - Murloc"] = {
1316060,
},
["Rexxar's Companion Transformation"] = {
1316093,
},
["Valdrakken Resupply Coin"] = {
1316100,
},
["Guise of Misha"] = {
1316155,
},
["Guise of Huffer"] = {
1316156,
},
["Collect Kyrian Waymarker Plaque"] = {
1316161,
},
["Collect Arching Crimson Ivy"] = {
1316163,
},
["Collect Twisted Crimson Root"] = {
1316165,
},
["Collect Drustvar Glowcap Cluster"] = {
1316167,
},
["Collect Short Crimson Oak Stump"] = {
1316169,
},
["Collect Withered Barrow-weed"] = {
1316171,
},
["Collect Drustvar Shelfcap"] = {
1316173,
},
["Collect Snowbound Highroad Pine"] = {
1316175,
},
["Collect Lush Drustvar Witchfern"] = {
1316177,
},
["Collect Withered Crimson Oak"] = {
1316179,
},
["Collect Tall Crimson Oak"] = {
1316181,
},
["Collect Scarlet Drustvar Oak"] = {
1316183,
},
["Collect Scarlet Drustvar Thornwood"] = {
1316185,
},
["Collect Short Drustvar Oak Stump"] = {
1316187,
},
["Collect Drustvar Leaf Patch"] = {
1316189,
},
["Collect Drustvar Leaf Clump"] = {
1316191,
},
["Collect Open Bonewood Barrel"] = {
1316193,
},
["Collect Ossified Maldraxxi Spike"] = {
1316195,
},
["Collect Highback Bonewood Chair"] = {
1316197,
},
["Collect Maldraxxi Anima Crystal"] = {
1316199,
},
["Collect Maldraxxi Shielding Lattice"] = {
1316201,
},
["Collect Maldraxxi Horned Beast Skull"] = {
1316203,
},
["Collect Levitating Lich Library"] = {
1316205,
},
["Collect Suspended Lich Scroll"] = {
1316207,
},
["Collect Lush Elysian Lotus"] = {
1316209,
},
["Collect Elysian Heart-Lotus"] = {
1316211,
},
["Collect Verdant Elysian Crownblossom"] = {
1316213,
},
["Collect Sparse Elysian Pondweed"] = {
1316215,
},
["Collect Windswept Elysian Skyplume"] = {
1316217,
},
["Collect Windswept Elysian Shrub"] = {
1316219,
},
["Collect Hanging Elysian Skyvy"] = {
1316221,
},
["Collect Lush Elysian Bellflower Bush"] = {
1316223,
},
["Collect Elysian Bulbflower"] = {
1316225,
},
["Collect Lush Elysian Lily"] = {
1316227,
},
["Collect Windswept Elysian Willow"] = {
1316229,
},
["Collect Winged Elysian Spiralbloom"] = {
1316231,
},
["Collect Radiant Elysian Water Lily"] = {
1316233,
},
["Collect Windswept Elysian Grass"] = {
1316235,
},
["Collect Elysian Skyfrond"] = {
1316237,
},
["Collect Anima-Powered Kyrian Oven"] = {
1316239,
},
["Collect Narrow Kyrian Drapes"] = {
1316241,
},
["Collect Kyrian Steward Effigy"] = {
1316243,
},
["Collect Kyrian Waymarker"] = {
1316245,
},
["Collect Runic Kyrian Reliquary"] = {
1316247,
},
["Collect Ceremonial Kyrian Standard"] = {
1316249,
},
["Collect Ornate Kyrian Glass Platform"] = {
1316251,
},
["Collect Venthyr Alchemy Rack"] = {
1316253,
},
["Collect Confessor's Anima Jar"] = {
1316255,
},
["Collect Sinfall Arched Bookcase"] = {
1316257,
},
["Collect Sinner's Gibbet"] = {
1316259,
},
["Collect Revendreth Sinner's Prison"] = {
1316261,
},
["Collect Nathrian Window"] = {
1316263,
},
["Collect Venthyr Fence"] = {
1316265,
},
["Collect Venthyr Fencepost"] = {
1316267,
},
["Collect Sinfall Dining Table"] = {
1316269,
},
["Collect Small Darkhaven Window"] = {
1316271,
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
["Collect Obsidian Lava Pool"] = {
1316298,
},
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316300,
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
["[DNT] Clear Interact Blocker"] = {
1316320,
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
1316391,
},
["Paralytic Frost"] = {
1316448,
1328989,
1332196,
},
["Deliberation of Shadra"] = {
1316461,
},
["Interaction Test"] = {
1316468,
},
["Tireless"] = {
1316494,
},
["Shadra's Judgment"] = {
1316499,
},
["[DNT] Decomposer Flier Channel"] = {
1316502,
},
["Holy Storm"] = {
1316505,
1316506,
1316507,
1316510,
1316512,
1316816,
},
["[DNT] Push Candy"] = {
1316525,
},
["Collect Windyfin Screaming Totem"] = {
1316532,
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
["Collect Ayada's Candillusions"] = {
1316562,
},
["Collect Wardens' Pool of Judgment"] = {
1316572,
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
1316627,
1316628,
1316630,
1316684,
},
["[DNT] Storm Channel"] = {
1316629,
1325203,
},
["Explosive Restabilization"] = {
1318472,
1318473,
},
["Collect Onyx Experimenter's Mortar and Pestle"] = {
1316633,
},
["Collect Explorers' League Supply Crates"] = {
1316635,
},
["Collect Explorers' League Globe"] = {
1316637,
},
["Collect Explorers' League Inspection Lens"] = {
1316639,
},
["Collect Explorers' League Coiled Rope"] = {
1316641,
},
["Collect Explorers' League Canteen"] = {
1316643,
},
["Collect Gathering Goblins Game Spread"] = {
1316645,
},
["Collect Gathering Goblins Game Deck"] = {
1316648,
},
["Collect Goblins & Grummles Dice Set"] = {
1316650,
},
["Collect Goblins & Grummles Four-Sided Die"] = {
1316652,
},
["Collect Empty Cartel Supply Bin"] = {
1316654,
},
["Collect Illuminated Undermine Shield Sign"] = {
1316656,
},
["Collect Levitating Suramar Candlelight Lantern"] = {
1316658,
},
["Collect Suramar Arclight Planter"] = {
1316660,
},
["Collect Suramar Banquet Platter"] = {
1316662,
},
["Collect Arcanist's Research Board"] = {
1316664,
},
["Collect Dreamgrove Statue of Tenacity"] = {
1316666,
},
["Collect Dreamgrove Statue of Ferocity"] = {
1316668,
},
["Collect Dreamgrove Statue of Balance"] = {
1316670,
},
["Collect Dreamgrove Statue of Regrowth"] = {
1316672,
},
["Collect Stormsong Kraken Sconce"] = {
1316674,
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
["Venom Puddle"] = {
1316768,
},
["Curse of Despair"] = {
1316782,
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
1316821,
},
["Wave of Conviction"] = {
1316822,
1316823,
1316824,
1316854,
1316859,
},
["[DNT] Kill Credit: Potion"] = {
1316845,
},
["[DNT] Idle Aura"] = {
1316856,
},
["[DNT] 12.1.5 Labyrinth - (1) Door - Final Boss Room - Chamber Counter - Visual - 1)"] = {
1316867,
},
["[DNT] Area Trigger Visual Tester"] = {
1316874,
},
["[DNT] 12.1.5 Labyrinth - (2) Door - Final Boss Room - Chamber Counter - Visual - 2)"] = {
1316882,
},
["[DNT] 12.1.5 Labyrinth - (3) Door - Final Boss Room - Chamber Counter - Visual - 3)"] = {
1316883,
},
["[DNT] 12.1.5 Labyrinth - (4) Door - Final Boss Room - Chamber Counter - Visual - 4)"] = {
1316884,
},
["[DNT] 12.1.5 Labyrinth - (5) Door - Final Boss Room - Chamber Counter - Visual - 5)"] = {
1316885,
},
["[DNT] 12.1.5 Labyrinth - (6) Door - Final Boss Room - Chamber Counter - Visual - 6)"] = {
1316886,
},
["[DNT] 12.1.5 Labyrinth - (7) Door - Final Boss Room - Chamber Counter - Visual - 7)"] = {
1316887,
},
["[DNT] 12.1.5 Labyrinth - (8) Door - Final Boss Room - Chamber Counter - Visual - 8)"] = {
1316888,
},
["[DNT] 12.1.5 Labyrinth - (9) Door - Final Boss Room - Chamber Counter - Visual - 9)"] = {
1316889,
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
["Collect Dalaran Grand Chandelier"] = {
1317203,
},
["Collect Premium Parcel, Postage Paid"] = {
1317210,
},
["[DNT] Hidden - Void Shrine - Complete (Ringing Bell)"] = {
1317267,
1317277,
1318157,
1324910,
},
["Venom Claw"] = {
1317308,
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
1317337,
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
["Collect Shadowmoon Clan Felfire Rune"] = {
1317453,
},
["Collect Shadowmoon Clan Dark Star Rune"] = {
1317455,
},
["Collect Twilight Citadel Lamppost"] = {
1317495,
},
["Collect Azure Mage Hunter's Rune Circle"] = {
1317510,
},
["Venomcursed Ascendance"] = {
1317581,
1317582,
},
["[DNT] Death Checker"] = {
1317585,
},
["Collect Classical Treasure Chest"] = {
1317682,
},
["Collect Zen Fountain of Pandaria"] = {
1317689,
},
["Collect Ayada's Enchanted Worktable"] = {
1317701,
},
["Collect Ritual Embaari Arch"] = {
1317707,
},
["Heartsting"] = {
1317753,
1317754,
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
["Wrathful Prayer"] = {
1317884,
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
["Mine Go Boom"] = {
1317950,
},
["[DNT] Crier with Scroll"] = {
1317953,
},
["Shade Ward"] = {
1317994,
1317997,
},
["Righteous Path"] = {
1318019,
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
1318138,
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
["Toxic Tether"] = {
1318180,
1318181,
},
["Darkskitter"] = {
1318195,
1318197,
1318198,
},
["Wicker Manifestation"] = {
1318235,
1318239,
1318283,
1321033,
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
["Bookmarked"] = {
1318377,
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
["Heroic Soul Fragment"] = {
1318437,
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
["Negation"] = {
1318467,
1318468,
1320010,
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
["Collect Spirited Grimtide Manse"] = {
1318594,
},
["Aegis of the Blood Knights"] = {
1318606,
1318612,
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
["Break Earth"] = {
1318810,
1318817,
1318829,
1318831,
1318833,
1318834,
1318858,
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
["Coven"] = {
1318891,
1318962,
1318963,
1318964,
1318965,
1318967,
1318969,
1318972,
1318978,
1318979,
1318984,
1318989,
1318990,
1318992,
1318993,
1318996,
1318998,
1319007,
1319052,
1319055,
1319166,
1319167,
1320119,
},
["[DNT] Cleanse Beam"] = {
1318898,
},
["[DNT] Cosmetic Phase Workers"] = {
1318968,
},
["[DNT] Cosmetic Phase Boss"] = {
1318974,
},
["[DNT] Mask Cleansed"] = {
1318980,
},
["[DNT] Cancel Cosmetic Worker Aura"] = {
1318988,
},
["Coven's Spider"] = {
1318991,
},
["[DNT] Ping: Run to Door"] = {
1318997,
},
["Coven's Frogs"] = {
1318999,
},
["Coven's Storm"] = {
1319008,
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
["Coven's Raven"] = {
1319043,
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
["Ensemble: Traveler's Velvet Commonwear"] = {
1319346,
},
["Ensemble: Traveler's Charcoal Commonwear"] = {
1319347,
},
["Ensemble: Villager's Linen Commonwear"] = {
1319349,
},
["Ensemble: Villager's Woolen Commonwear"] = {
1319350,
},
["[DNT] Toad Sleep"] = {
1319372,
},
["Ensemble: Traveler's Colorful Mantle Collection"] = {
1319448,
},
["Ensemble: Cursed Wood-Witch's Mask Gallery"] = {
1319449,
},
["Ensemble: Noble's Literary Caps"] = {
1319450,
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
1319902,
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
["Collect Zuldazar Pitcher Plant"] = {
1320032,
},
["Collect Zuldazar Trapper Plant"] = {
1320034,
},
["Collect Loa-Blessed Fan Palm"] = {
1320036,
},
["Collect Zuldazar Bursting Blossom"] = {
1320038,
},
["Collect Zuldazar Ambush Vine"] = {
1320040,
},
["Collect Zuldazar Banner Ivy"] = {
1320042,
},
["Collect Spiraling Zuldazar Rootvine"] = {
1320044,
},
["Collect Grasping Zuldazar Rootvine"] = {
1320046,
},
["Collect Zanchuli Wall Moss"] = {
1320048,
},
["Collect Flowering Zuldazar Palm"] = {
1320053,
},
["Collect Palm of Pa'ku"] = {
1320055,
},
["Collect Zuldazar Crestbloom"] = {
1320057,
},
["Collect Zuldazar Thorncrown Tree"] = {
1320059,
},
["Collect Zuldazar Groundbloom Assortment"] = {
1320061,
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
["[DNT] Shared Entrance Tooltip - Veteran"] = {
1320663,
1320664,
1320665,
},
["Ultimate Ability"] = {
1320712,
},
["Singularity Voucher"] = {
1320729,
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
["Attuned Ancient Stegodon"] = {
1320798,
},
["Crackling Ancient Stegodon"] = {
1320801,
},
["Rumbling Jungle Stegodon"] = {
1320802,
},
["Thundering Primal Stegodon"] = {
1320803,
},
["[DNT] Murloc Channel"] = {
1320838,
},
["Ghostly Spawn In [DNT]"] = {
1320841,
},
["Kinduru's Spiriting Quill"] = {
1320854,
},
["(DNT) Unseelie Prince Controller"] = {
1320920,
},
["Bump"] = {
1320926,
},
["Lump"] = {
1320950,
},
["Grump"] = {
1320954,
},
["Frump"] = {
1320959,
},
["Cancel Convo and Exit Scenario [DNT]"] = {
1320964,
},
["Throw Bow"] = {
1320966,
},
["Petite Snow Buddy"] = {
1320982,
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
["Drust Realm Monster"] = {
1321035,
},
["Seedpod"] = {
1321047,
1321048,
1321049,
1321050,
1321055,
1321061,
1322984,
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
["[DNT] Funny Death Touch"] = {
1321753,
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
["Winterrrgl's Pine-Powered Candy Cane Contraption"] = {
1321944,
},
["[DNT] Wicker Man Channel"] = {
1321970,
},
["[DNT] Cancel Aura - Agitated Crystal"] = {
1321975,
},
["Collect The Ornament of Midnight"] = {
1322033,
},
["Collect Cozy Cabin Bed"] = {
1322035,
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
["Collect Cozy Cabin Stein"] = {
1322105,
},
["[DNT] Exit Labyrinth"] = {
1322117,
},
["Collect Cozy Cabin Fireplace"] = {
1322118,
},
["Collect Cozy Cabin Pet Bed"] = {
1322121,
},
["Collect Cozy Cabin Sofa"] = {
1322123,
},
["Collect Cozy Cabin Stocking"] = {
1322125,
},
["Collect Cozy Cabin Yellow String Lights"] = {
1322127,
},
["Collect Cozy Cabin Curtain"] = {
1322129,
},
["Steeped in Darkness"] = {
1322131,
},
["Collect Winter's Frost Hot Tub"] = {
1322132,
},
["Collect Winter's Frost Throne"] = {
1322134,
},
["Collect Winter's Frost Small Icicle"] = {
1322136,
},
["Collect Winter's Frost Large Icicle"] = {
1322138,
},
["Collect Winter's Frost Icicle Chunk"] = {
1322141,
},
["Collect Winter's Frost Snowman"] = {
1322144,
},
["Collect Winter's Frost Snowy Tree"] = {
1322146,
},
["Collect Cozy Cabin Day Window"] = {
1322148,
},
["Collect Cozy Cabin Night Window"] = {
1322150,
},
["[DNT] 12.1.5 Labyrinth - Door - Area Trigger - Dummy - ZGS"] = {
1322161,
},
["[DNT] Void Rings - 1. Aura Area Trigger"] = {
1322189,
},
["Summon Deathcallers"] = {
1322193,
},
["[DNT] Head Mason's Tablet"] = {
1322323,
},
["[DNT] Void Rings - 3. Cancel"] = {
1322391,
},
["Odious Torrent"] = {
1322494,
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
["Collect Cozy Cabin White String Lights"] = {
1322726,
},
["Collect Cozy Cabin Blue String Lights"] = {
1322728,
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
1322896,
1322906,
1322907,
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
["Markeet of the Infinite"] = {
1323203,
},
["[DNT] Sound - Test - RTPC - Alternate Power Bar"] = {
1323215,
},
["Collect Counterspiral Wooden Stairs"] = {
1323264,
},
["Collect Elegant Tied-Left Curtain"] = {
1323279,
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
["Malignant Tumors"] = {
1323436,
},
["[DNT] Suppress Speed Limit"] = {
1323443,
},
["Galeborne Echo"] = {
1323444,
1324713,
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
["Collect Scarlet Crusade Cannon"] = {
1324010,
},
["Collect Scarlet Crusader's Shield"] = {
1324012,
},
["Collect Argent Crusade Command Tent"] = {
1324018,
},
["Collect Scarlet Crusade Banner"] = {
1324023,
},
["Collect Scarlet Cathedral Altar"] = {
1324025,
},
["Collect Tuskarr Carved Anvil"] = {
1324027,
},
["Collect Argent Crusade Field Tent"] = {
1324029,
},
["Collect Karazhan Library Stacks"] = {
1324032,
},
["Collect Romulo and Julianne Backdrop"] = {
1324037,
},
["Collect Red Riding Hood Backdrop"] = {
1324039,
},
["Collect Dorothee's Journey Backdrop"] = {
1324044,
},
["[DNT] Boneguard Idle"] = {
1324052,
},
["Collect Replica Stone Elder"] = {
1324053,
},
["[DNT] Reveal Boneguard"] = {
1324057,
1324076,
},
["Collect Ammun'ari Ram Statue"] = {
1324065,
},
["Collect Rajh'ari Falcon Statue"] = {
1324067,
},
["[DNT] Swamp Beast Dissolve Out"] = {
1324086,
1324089,
},
["[DNT] Reverse Drust Missile"] = {
1324091,
},
["Collect Anub'ari Jackal Statue"] = {
1324095,
},
["Collect Ramkahen Pyramid Fountain"] = {
1324104,
},
["Collect Pearlfin Fisher's Font"] = {
1324111,
},
["Collect Jinyu Lotus Fountain"] = {
1324113,
},
["Collect Jinyu Mail Post"] = {
1324115,
},
["Collect Pearlfin Bubble Lampvine"] = {
1324119,
},
["[DNT] Reverse Drust Missiles"] = {
1324132,
},
["Collect Azsh'ari Treasure Chest"] = {
1324133,
},
["Collect Valdrakken Dragon Egg Cradle"] = {
1324141,
},
["Collect Decorative Bronze Dragon Egg"] = {
1324146,
},
["Collect Decorative Black Dragon Egg"] = {
1324151,
},
["Collect Decorative Green Dragon Egg"] = {
1324153,
},
["Collect Decorative Red Dragon Egg"] = {
1324155,
},
["Collect Decorative Blue Dragon Egg"] = {
1324157,
},
["Collect Eternal Palace Serving Platter"] = {
1324159,
},
["Collect Eternal Palace Library Pillar"] = {
1324161,
},
["Collect Coralvine Nazjatari Lamppost"] = {
1324163,
},
["Collect Kyrian Aspirant's Training Dummy"] = {
1324167,
},
["Collect Maldraxxian Necrolord Arch"] = {
1324170,
},
["Collect Runed Night Fae Font"] = {
1324172,
},
["Collect Anima-Infused Venthyr Lamppost"] = {
1324174,
},
["Collect Valdrakken Walkway Arch"] = {
1324178,
},
["Collect Gardens of Unity Glass Arch"] = {
1324182,
},
["Collect Sealight Sconce"] = {
1324377,
},
["Collect Heartsbane Hex Scar"] = {
1324519,
},
["Collect Drust-Carved Rune Marker"] = {
1324521,
},
["Collect Drust-Carved Rune Pillar"] = {
1324523,
},
["Collect Heartsbane Wicker Effigy"] = {
1324525,
},
["Collect Tidesage's Left Copper Mascaron"] = {
1324527,
},
["Collect Tidesage's Right Copper Mascaron"] = {
1324529,
},
["Collect Heartsbane Hex Markings"] = {
1324532,
},
["Collect Heartsbane Hex Etchings"] = {
1324534,
},
["Collect Heartsbane Runestone Ring"] = {
1324536,
},
["[DNT] Boneguard Summons"] = {
1324589,
1324590,
1329122,
},
["12.1.5 Labyrinth - Chamber 2a - Scenario B - Drop Soul Jars - TSH"] = {
1324613,
},
["Collect Heartsbane Waxlight"] = {
1324706,
},
["Collect Heartsbane Hex Catcher"] = {
1324709,
},
["Galeborne Feedback"] = {
1324715,
},
["Exclusion {DNT}"] = {
1324800,
},
["Collect Gift Bow"] = {
1324804,
},
["Collect Strand of Winter Veil Lights"] = {
1324808,
},
["Collect Long Strand of Winter Veil Lights"] = {
1324813,
},
["Collect Large White Winter Veil Gift"] = {
1324817,
},
["Collect Stitched Winter Veil Stocking"] = {
1324823,
},
["Collect Small Candy Cane"] = {
1324828,
},
["Collect Small Green Winter Veil Gift"] = {
1324831,
},
["Collect Large Red Winter Veil Gift"] = {
1324833,
},
["Collect Gilded Red Wrapped Gift"] = {
1324835,
},
["Collect Small Red Winter Veil Gift"] = {
1324839,
},
["Collect Small Green Wrapped Gift"] = {
1324843,
},
["Collect Admiralty Theater Curtains"] = {
1324845,
},
["Collect Glorious Theater Curtains"] = {
1324847,
},
["Collect Regal Theater Curtains"] = {
1324849,
},
["Collect Improvised Theater Curtains"] = {
1324851,
},
["Collect Light Theater Curtains"] = {
1324853,
},
["Collect Student's Theater Curtains"] = {
1324855,
},
["Collect Traditional Theater Curtains"] = {
1324857,
},
["Collect Striped Theater Curtains"] = {
1324859,
},
["Collect Ruined Theater Curtains"] = {
1324861,
},
["Collect Tattered Theater Curtains"] = {
1324863,
},
["Collect Candy Cane Rope Pole"] = {
1324866,
},
["Collect Candy Cane Rope Line"] = {
1324872,
},
["Collect Striped Winter Veil Stocking"] = {
1324874,
},
["Collect Ornate Winter Sled"] = {
1324880,
},
["Collect Winter Veil Wreath"] = {
1324882,
},
["Collect Gilded Black Wrapped Gift"] = {
1324885,
},
["Rune of Empowerment"] = {
1324888,
},
["Collect Gilded Black Gift Box"] = {
1324893,
},
["Collect Purple Gift Bow"] = {
1324901,
},
["Rune of Critical Mass"] = {
1324904,
1325089,
1325140,
1325335,
1325357,
1325402,
1325427,
1325431,
1325432,
1325478,
1325540,
1325553,
1325566,
},
["Collect Winter Veil Mistletoe"] = {
1324907,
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
["Ensemble: Wastewander Hunter's Kit"] = {
1325206,
},
["Tales of the Storyteller"] = {
1325221,
1325222,
1325223,
1325224,
},
["Reanimated Skeletal Raptor"] = {
1325226,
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
1326214,
1331901,
},
["[DNT] Woods Witch - Arena FX"] = {
1326246,
1326254,
},
["[DNT] Woods Witch - Spotlight - Disable Aura"] = {
1326255,
},
["Collect Festive Red Candle"] = {
1326321,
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
["Ensemble: Red-and-Greench Sweatsuit"] = {
1326630,
},
["[DNT] Wilds Witch - Spawn"] = {
1326631,
1326913,
1326920,
},
["[DNT] Recovered Stolen Present - Canceled"] = {
1326759,
},
["Collect Storyteller's Cursed Looking Glass"] = {
1326829,
},
["Collect Storyteller's Looking Glass"] = {
1326834,
},
["Collect Eldritch Looking Glass"] = {
1326838,
},
["Collect Sanguine Looking Glass"] = {
1326842,
},
["Collect Hexed Looking Glass"] = {
1326844,
},
["Collect Fae Looking Glass"] = {
1326846,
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
["Collect Greatfeather Pepe"] = {
1326956,
},
["Wildwood Incantation"] = {
1327117,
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
["Hexed Tiny Tome"] = {
1327156,
},
["Surge of Storied Wisdom"] = {
1327239,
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
["Collect Icy Cabin Burrow"] = {
1328437,
},
["Collect Cozy Cabin Burrow"] = {
1328439,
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
["Collect Lightforged Stormwind Outpost"] = {
1329323,
},
["Ensemble: Brutal Silver Armor"] = {
1329374,
},
["Ensemble: Brutal Gold Armor"] = {
1329391,
},
["Ensemble: Brutal Iron Armor"] = {
1329413,
},
["Ensemble: Brutal Steel Armor"] = {
1329423,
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
["[DNT] Restore"] = {
1332251,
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
["Collect Boardcraft Forsaken Figurine"] = {
1309251,
},
["Collect Boardcraft Human Figurine"] = {
1309253,
},
["12.1.5 Kithix - Campaign - Epilogue - Lor'themar Zul'jarra Convo (AS)"] = {
1301309,
},
["Worldsoul Commune"] = {
1302254,
},
["Worldsoul Flash"] = {
1302263,
},
["12.1.5 Kithix - Campaign - Epilogue - What the World Sees - Turn In (AS)"] = {
1302513,
},
["Collect Full_Layout_HalloweenManor_Prefab_L01 room"] = {
1316945,
},
["Collect Grimtide Grand Table"] = {
1317615,
},
["Collect Grimtide Side Table"] = {
1317618,
},
["Collect Grimtide Dining Chair"] = {
1317620,
},
["Collect Grimtide Couch"] = {
1317626,
},
["Collect Small Grimtide Rug"] = {
1317628,
},
["Collect Grimtide Rug"] = {
1317630,
},
["Collect Grimtide Coffee Table"] = {
1317632,
},
["Collect Grimtide Grand Piano"] = {
1317634,
},
["Collect Grimtide Tentacle"] = {
1317640,
},
["Collect Grimtide Display Anchor"] = {
1317642,
},
["Collect Grimtide Enchanted Candles"] = {
1317644,
},
["Collect Grimtide Chandelier"] = {
1317646,
},
["Collect Grimtide Sconce"] = {
1317650,
},
["Collect Grimtide Candelabra"] = {
1317653,
},
["Collect Grimtide Bookcase"] = {
1317655,
},
["Collect Grimtide Floor Hatch"] = {
1317657,
},
["Collect Grimtide Tall Enchanted Candle"] = {
1317660,
},
["Collect Grimtide Enchanted Candle"] = {
1317665,
},
["Collect Grimtide Small Enchanted Candle"] = {
1317668,
},
["Collect Nighttime Grimtide Window"] = {
1318784,
},
["Collect Daytime Grimtide Window"] = {
1318786,
},
["Collect Full_Layout_Rugged_Prn room"] = {
1294676,
},
["Collect Full_Layout_Prefab_S room"] = {
1294710,
},
["Collect Windwell"] = {
1282233,
},
["Collect Windshaper's Chimes"] = {
1282234,
},
["Collect Shen'dorei Standard"] = {
1282235,
},
["Collect Zephras Drapery"] = {
1282236,
},
["Collect Handmade Shen'dorei Pillow"] = {
1283496,
},
["Tuskarr Hermit Crab"] = {
1293028,
},
["Tidesworn Augment Rune"] = {
1295329,
},
["Conjure Tidesworn Augment Rune"] = {
1295330,
},
["[DND] Conjure Tidesworn Augment Rune"] = {
1295341,
},
["The Sire's Palanquin"] = {
1266982,
},
["Ensemble: Veteran Adventurer's Outdoor Wear"] = {
1306128,
},
["Ice Hole"] = {
1294420,
1294446,
},
["Ice Hole Fishing"] = {
1294463,
},
["[DNT] Ice Fishing Ride Vehicle"] = {
1294465,
},
["Tuskarr Ice Fishing Tent"] = {
1295126,
},
["Pinky"] = {
1297823,
},
["Scarlet Lady"] = {
1267077,
},
["Eyestalker"] = {
1315275,
},
["Delta"] = {
1295658,
},
["Shadow Spirehawk"] = {
1299156,
},
["Ensemble: Shen'dorei Magister's Garb"] = {
1289402,
},
["Ensemble: Shen'dorei Peacekeeper's Garb"] = {
1289407,
},
["Ensemble: Shen'dorei Skyseer's Garb"] = {
1289417,
},
["Ensemble: Al'Aketh Zealot's Garb"] = {
1289419,
},
["Veteran Adventurer's Loyal Companion"] = {
1309376,
},
["Black Malice"] = {
1311627,
},
["Shen'dorei Windwell"] = {
1309196,
},
["[DNT] Shen'dorei Windwell"] = {
1313400,
},
["Collect Tuskarr Fire Pit"] = {
1309118,
},
["Collect Tuskarr Hanging Grill"] = {
1309123,
},
["Collect Tuskarr Fishing Gear Rack"] = {
1309127,
},
["Cerulean Prideclaw"] = {
1309109,
},
["[PH] Purple Cat Mount"] = {
1309110,
},
["[PH] Brown Cat Mount"] = {
1309112,
},
["[PH] White Blue Cat Mount"] = {
1309114,
},
["[DNT] Golly Chest Ride Vehicle"] = {
1315365,
},
["Gore Covered"] = {
1315935,
},
["Fed Well"] = {
1320490,
1320491,
},
["Collect Coffer Chomper [DEPRECATED]"] = {
1315800,
},
["Collect Shifty Chest"] = {
1317813,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
database:RegisterSpellData(database.spellDataParts)
database.spellDataParts = nil
