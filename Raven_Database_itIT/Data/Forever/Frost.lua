local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Blizzard"] = {
1271375,
8364,
8427,
10185,
10186,
10187,
15783,
19099,
20680,
21096,
21367,
25019,
26607,
27618,
30093,
1213279,
1220862,
1279949,
1279976,
1279977,
1279978,
1279979,
1279980,
1271394,
1291167,
1291168,
},
["Healing Touch (TEST)"] = {
49,
},
["Chains of Ice"] = {
22744,
22745,
},
["Frostbolt"] = {
1283410,
8406,
8407,
8408,
9672,
10179,
10180,
10181,
11538,
12675,
13322,
15043,
15497,
15530,
16249,
16799,
17503,
20297,
20792,
20806,
20819,
20822,
21369,
23102,
23412,
24942,
28478,
28479,
350025,
406680,
420526,
1213276,
1220854,
1244970,
1248148,
1303226,
1283420,
1300715,
1310353,
},
["Cone of Cold"] = {
120,
8492,
10159,
10160,
10161,
12557,
12611,
15244,
20828,
22746,
30095,
},
["Frost Nova"] = {
1300716,
9915,
10230,
11831,
12674,
12748,
14907,
15063,
15531,
15532,
22645,
29849,
30094,
1220855,
1289447,
1301016,
1310354,
},
["Frost Armor"] = {
168,
1283419,
12544,
12556,
15784,
18100,
},
["Summon Skeleton"] = {
261,
},
["Ice Armor"] = {
10219,
10220,
},
["Fire Resistance"] = {
8185,
10534,
10535,
},
["Summon Angry Programmer"] = {
897,
},
["Freezing Trap"] = {
1499,
3355,
14308,
14309,
14310,
14311,
27753,
1288849,
1288852,
1294351,
1294353,
1294444,
1324500,
1324501,
1324502,
},
["Freeze"] = {
5276,
16350,
18763,
18798,
27868,
},
["Freeze III PROC"] = {
2647,
},
["Frost Breath"] = {
3129,
3131,
16094,
16099,
16340,
21099,
22479,
28524,
29318,
31688,
425895,
1266641,
1327657,
},
["Ice Claw"] = {
3130,
},
["Chilling Breath"] = {
3132,
1314794,
},
["Glacial Roar"] = {
3143,
},
["Icy Grasp"] = {
3145,
},
["Frost Resistance"] = {
4080,
27534,
28766,
1215510,
},
["Trelane's Freezing Touch"] = {
4320,
},
["Trigger Test (PT)"] = {
5103,
},
["Ice Lock"] = {
5249,
22856,
},
["ImmuneSleep (JEFFTEST)"] = {
5306,
},
["Healing Stream Totem"] = {
5394,
6375,
6377,
10462,
10463,
},
["Crash of Waves"] = {
5403,
},
["Mana Spring Totem"] = {
5675,
10495,
10496,
10497,
},
["Chilled"] = {
6136,
7321,
12484,
15850,
18101,
20005,
1296223,
1307019,
1323731,
},
["Frost Ward"] = {
6143,
8461,
8462,
10177,
15044,
412202,
412205,
412207,
412209,
412210,
},
["Decisive Strike"] = {
455987,
455989,
457191,
457612,
461330,
},
["Silence"] = {
1224125,
},
["Foul Chill"] = {
6873,
},
["Weak Frostbolt"] = {
6949,
},
["Frost Shot"] = {
6984,
6985,
12551,
18802,
},
["Frost Protection"] = {
7236,
7237,
7238,
7240,
},
["Water Bubble"] = {
7383,
465196,
},
["GGOODMANTEST"] = {
7585,
},
["Frostbrand Weapon"] = {
8033,
8038,
10456,
16355,
16356,
461633,
},
["Frostbrand Attack"] = {
8034,
8037,
10458,
16352,
16353,
},
["Frost Shock"] = {
8056,
8058,
10472,
10473,
12548,
15089,
15499,
19133,
21030,
21401,
22582,
23115,
1248001,
},
["Fire Resistance Totem"] = {
8184,
10537,
10538,
},
["Pure Water"] = {
8384,
},
["Frostbolt Volley"] = {
8398,
12737,
22643,
1220853,
1266642,
1289448,
},
["Blessing of Blackfathom"] = {
8733,
},
["Brain Freeze"] = {
9178,
400731,
},
["Increase Frost Dam 16"] = {
9304,
},
["Increase Frost Dam 17"] = {
9305,
},
["Increase Frost Dam 19"] = {
9306,
},
["Increase Frost Dam 20"] = {
9307,
},
["Increase Frost Dam 21"] = {
9308,
},
["Frost Hold"] = {
10017,
},
["Rat Nova"] = {
10018,
},
["Chemical Peel"] = {
10253,
},
["Hail Storm"] = {
10734,
10737,
},
["Mechano-Frostwalker Revert Passive"] = {
10830,
},
["Frost Vulnerable"] = {
10868,
},
["Geyser"] = {
10987,
},
["Frostbite"] = {
11071,
12494,
},
["Icicle"] = {
11131,
},
["Piercing Ice"] = {
11151,
},
["Frost Channeling"] = {
11160,
},
["Winter's Chill"] = {
12579,
},
["Ice Shards"] = {
11207,
},
["Ice Blast"] = {
11264,
15876,
15878,
467369,
467370,
467832,
},
["Ice Barrier"] = {
11426,
13031,
13032,
13033,
1213278,
},
["Freeze Solid"] = {
11836,
},
["Ice Block"] = {
11958,
27619,
},
["Chilling Touch"] = {
12529,
12531,
18146,
},
["Aqua Jet"] = {
13586,
21790,
},
["Frost Trap"] = {
13809,
13810,
},
["Increase Frost Dam 29"] = {
13831,
},
["Frost Blast"] = {
14105,
18085,
29879,
1326053,
1326054,
1326055,
},
["OLDFrost Trap Effect"] = {
14207,
},
["Chill Wind"] = {
15849,
},
["Crystallize"] = {
1286050,
1290043,
1290044,
1293889,
1315286,
},
["Mana Tide Totem"] = {
16190,
17354,
17359,
1325256,
},
["Flash Freeze"] = {
16803,
},
["Ice Tomb"] = {
16869,
},
["Freezing Claw"] = {
17010,
17011,
},
["Increase Frost Dam 23"] = {
17889,
},
["Increase Frost Dam 24"] = {
17890,
},
["Increase Frost Dam 26"] = {
17891,
},
["Increase Frost Dam 27"] = {
17892,
},
["Increase Frost Dam 30"] = {
17893,
},
["Increase Frost Dam 31"] = {
17894,
},
["Increase Frost Dam 33"] = {
17895,
},
["Increase Frost Dam 34"] = {
17896,
},
["Increase Frost Dam 36"] = {
17897,
},
["Increase Frost Dam 37"] = {
17898,
},
["Increase Frost Dam 39"] = {
17899,
},
["Increase Frost Dam 40"] = {
17900,
},
["Increase Frost Dam 41"] = {
17901,
},
["Increase Frost Dam 43"] = {
17902,
},
["Increase Frost Dam 44"] = {
17903,
},
["Increase Frost Dam 46"] = {
17905,
},
["Increase Frost Dam 47"] = {
17906,
},
["Increase Frost Dam 49"] = {
17907,
},
["Increase Frost Dam 50"] = {
17908,
},
["Increase Frost Dam 51"] = {
17909,
},
["Increase Frost Dam 53"] = {
17910,
},
["Increase Frost Dam 54"] = {
17911,
},
["Decrease Mana Cost - Frost"] = {
17914,
},
["Chill Nova"] = {
18099,
},
["Summon Ice Totem"] = {
18975,
},
["Frost"] = {
18977,
1315396,
},
["Ice Totem"] = {
18978,
},
["Reduced Frost Cost"] = {
20376,
},
["Manastorm"] = {
21097,
464629,
464630,
1327984,
1327987,
},
["Chill"] = {
21098,
28534,
28547,
1219357,
1308651,
1327989,
},
["Winter's Might"] = {
21930,
},
["Brood Power: Blue"] = {
22290,
22559,
},
["Icebolt"] = {
22357,
28522,
28526,
31800,
},
["Riptide"] = {
22419,
},
["Submersion"] = {
22420,
},
["Water"] = {
22422,
},
["Ice Nova"] = {
22519,
},
["Hydrojet"] = {
22715,
22716,
},
["Brood Affliction: Blue"] = {
23153,
23393,
},
["Mark of Frost"] = {
23182,
23183,
23184,
},
["Aura of Frost"] = {
23185,
23186,
},
["Frost Burn"] = {
23187,
23189,
},
["Corrupted Healing Stream Totem"] = {
23422,
},
["Icy Energy"] = {
24405,
},
["Increase Frost Dam 132"] = {
24666,
},
["Increase Frost Dam 72"] = {
24667,
26727,
},
["Hallow's End Fright"] = {
25022,
25023,
},
["Aura of Nature"] = {
25043,
},
["Frost Tomb"] = {
367672,
369534,
467367,
467368,
},
["Viscidus Freeze"] = {
25937,
1215737,
},
["Enigma's Solitude"] = {
26132,
},
["Increase Frost Dam 56"] = {
26716,
},
["Increase Frost Dam 57"] = {
26717,
},
["Increase Frost Dam 59"] = {
26718,
},
["Increase Frost Dam 60"] = {
26719,
},
["Increase Frost Dam 61"] = {
26720,
},
["Increase Frost Dam 63"] = {
26721,
},
["Increase Frost Dam 64"] = {
26722,
},
["Increase Frost Dam 66"] = {
26723,
},
["Increase Frost Dam 67"] = {
26724,
},
["Increase Frost Dam 69"] = {
26725,
},
["Increase Frost Dam 70"] = {
26726,
},
["Despawn Ice Block"] = {
28523,
30132,
},
["Frost Aura"] = {
28531,
348191,
1284376,
1284377,
},
["Summon Ice Block"] = {
28535,
},
["Summon Blizzard"] = {
28560,
28561,
1219351,
1219352,
1235263,
},
["Copy of Frostbolt"] = {
29163,
},
["Frost Arrow"] = {
29502,
407819,
},
["Debug Frost Spell"] = {
29607,
},
["You're a Zombie!"] = {
43869,
},
["Zombie Dies"] = {
61454,
},
["Call of the Elements"] = {
66842,
},
["Call of the Ancestors"] = {
66843,
},
["Call of the Spirits"] = {
66844,
},
["Azure Breath"] = {
366996,
366999,
367002,
367006,
},
["Azure Bolt"] = {
367729,
367735,
367739,
},
["Creeping Chill"] = {
367740,
},
["Frozen Solid"] = {
367741,
438721,
464650,
464658,
},
["Ice Lance"] = {
400640,
1240044,
1240045,
1240046,
1240047,
1312002,
},
["Fingers of Frost"] = {
400647,
400669,
400670,
},
["Fireball!"] = {
400730,
},
["Frostfire Bolt"] = {
401502,
1237312,
1237313,
},
["Cryomantic Mishap"] = {
401956,
},
["Chaos Bolt"] = {
403629,
},
["Depth Charge"] = {
403680,
403683,
404805,
404806,
},
["Aqua Strike"] = {
403993,
404275,
},
["Greater Frostbolt"] = {
404316,
413698,
},
["Bubble Beam"] = {
404373,
405998,
405999,
413664,
413671,
1234675,
},
["Torrential Downpour"] = {
405953,
},
["Riptide Bubbles"] = {
405688,
},
["Aqua Shell"] = {
407014,
},
["Unstable Bubble"] = {
406985,
407010,
},
["Freezing Arrow"] = {
407546,
407548,
407551,
407553,
407568,
1288845,
1288847,
1288850,
},
["Immunity to Freezing Arrow"] = {
407812,
},
["Cryomantic Mishap (Fire Absorb)"] = {
408916,
},
["Tidal Burst"] = {
411253,
411280,
},
["Waterbolt"] = {
412437,
1290978,
469371,
},
["Spellfrost Bolt"] = {
412532,
},
["Icy Veins"] = {
425121,
429125,
},
["Chronostatic Preservation"] = {
436516,
436517,
443369,
},
["Polished Iceblock"] = {
425235,
},
["Taste for Blood"] = {
426969,
},
["Cleansing Pool"] = {
427750,
},
["Deep Freeze"] = {
428739,
428917,
428920,
},
["Balefire Bolt"] = {
428878,
},
["Mind Spike"] = {
431655,
},
["Torrential Burst"] = {
433254,
},
["Coming of the Storm"] = {
433354,
433559,
},
["Cooling Down"] = {
435204,
469869,
},
["Dismantle"] = {
435467,
442206,
},
["Defense Protocol: Goodbye"] = {
436534,
},
["Supercooled Smash"] = {
438719,
439158,
439159,
},
["Freezing"] = {
438720,
439939,
},
["Coolant Discharge"] = {
438723,
},
["Frozen Shrapnel"] = {
438724,
439336,
},
["Frozen Orb"] = {
440802,
440804,
440809,
440813,
460651,
},
["Triple Bolt"] = {
448573,
},
["Thunder Stomp"] = {
455991,
457614,
459290,
},
["Crescent Smash"] = {
455994,
457613,
461352,
},
["Fool"] = {
456401,
},
["Frostbitten"] = {
457534,
},
["Destructor's Devastation"] = {
461761,
462160,
462222,
462224,
462225,
462226,
},
["Nether Nova"] = {
460401,
},
["Duke's Domain"] = {
461113,
},
["Swift Judgement"] = {
467530,
},
["Frost Volley"] = {
469056,
},
["Glaciate"] = {
1218345,
},
["Glacial Crash"] = {
1219733,
},
["Howling Blast"] = {
1310514,
},
["Freezing Field"] = {
1220882,
1220885,
},
["Freezing Burst"] = {
1220886,
},
["Hailstone"] = {
1232770,
},
["Thunder Roar"] = {
1245154,
},
["Frosty"] = {
1252110,
},
["Allstrike"] = {
1256138,
1256139,
1256140,
1256141,
1256142,
1256143,
1256144,
1256145,
1256146,
1256147,
1256148,
},
["Channeling Crystal"] = {
1285982,
},
["Biting Chill"] = {
1289375,
1294488,
1294498,
},
["Crystallize Trigger"] = {
1290045,
},
["Revitalization Trigger"] = {
1290046,
},
["Hydra Strike"] = {
1292739,
},
["Chilling Blade"] = {
1294273,
},
["Frosted Armaments"] = {
1294274,
},
["Dreadfrost Saber"] = {
1294940,
},
["Iceblade Hacker"] = {
1298414,
},
["Warblade of Caer Darrow"] = {
1298499,
},
["Drowning Grasp"] = {
1306224,
1306225,
},
["Frozen"] = {
1306620,
},
["Passive DoT"] = {
1315859,
},
["Mod Creature Spell Hit Chance"] = {
1319206,
},
["Mod Creature Haste"] = {
1319446,
},
["Frigid Power"] = {
1326891,
},
["Summon Watery Companion"] = {
1267192,
},
["Waterbolt Volley"] = {
1282860,
},
["Deluge"] = {
1283239,
},
["Drench"] = {
1283250,
},
["Freeze Water"] = {
1290980,
1290983,
},
["Arcane Idiocy"] = {
1301017,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
