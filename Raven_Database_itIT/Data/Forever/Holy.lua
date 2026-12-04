local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Power Word: Shield"] = {
10898,
10899,
10900,
10901,
11647,
11835,
11974,
17139,
20697,
22187,
27607,
437930,
1226566,
1236154,
},
["Stun"] = {
20170,
429147,
},
["Vindication"] = {
67,
440667,
440668,
},
["Fireball"] = {
1232762,
},
["Renew"] = {
8362,
10927,
10928,
10929,
11640,
22168,
23895,
25058,
27606,
425268,
425269,
425270,
425271,
425272,
425273,
425274,
425275,
425276,
425277,
438341,
450658,
1232734,
1236151,
1289450,
},
["New Magic Missile (Test)"] = {
142,
},
["Lightning Shield"] = {
28820,
},
["Righteous Flame On"] = {
461,
},
["Devotion Aura"] = {
465,
643,
1032,
1876,
8258,
10290,
10291,
10292,
10293,
1233344,
},
["Divine Protection"] = {
13007,
27779,
458312,
458371,
1213300,
},
["Dispel Magic"] = {
15090,
17201,
23859,
27609,
364812,
1236156,
1270782,
1270784,
},
["Cure Disease"] = {
28133,
1231335,
},
["Redemption"] = {
10322,
10324,
20772,
20773,
},
["Smite"] = {
585,
10933,
10934,
437805,
459619,
1236159,
},
["Inner Fire"] = {
7128,
10951,
10952,
},
["Prayer of Protection"] = {
595,
},
["Prayer of Healing"] = {
10960,
10961,
13857,
15585,
},
["Holy Smite"] = {
9481,
9734,
15238,
15498,
20695,
20696,
20820,
25054,
444895,
445501,
469134,
1232741,
1312330,
},
["Lesser Heal"] = {
2050,
},
["Lay on Hands"] = {
633,
2800,
9257,
10310,
17233,
},
["Holy Light"] = {
635,
10328,
10329,
13952,
15493,
19968,
19980,
19981,
19982,
25263,
469566,
1213298,
1232709,
1236181,
1313348,
1313349,
1313350,
1313351,
1313352,
1319258,
1319632,
},
["Divine Shield"] = {
13874,
},
["Holy Strike"] = {
678,
679,
680,
1866,
2495,
5569,
10332,
10333,
13953,
17143,
17284,
437891,
457848,
1231549,
1234870,
1280354,
1319257,
},
["Lightwell"] = {
724,
27870,
27871,
},
["First Aid"] = {
7162,
},
["Hammer of Justice"] = {
853,
5588,
5589,
10308,
13005,
1213301,
1324513,
1324515,
1324516,
1324517,
},
["Seal of Righteousness"] = {
20154,
20287,
20288,
20289,
20290,
20291,
20292,
20293,
21084,
25713,
25735,
25736,
25737,
25738,
25739,
25740,
25741,
25742,
},
["Exorcism"] = {
10312,
10313,
10314,
17147,
17149,
415068,
415069,
415070,
415071,
415072,
415073,
},
["Holy Protection"] = {
7246,
7247,
7248,
7249,
},
["Prayer of Protection II"] = {
994,
},
["Blessing of Protection"] = {
10278,
442948,
},
["Seal of Protection"] = {
17177,
1232710,
},
["Seal of Fury"] = {
20163,
20231,
20415,
20416,
20417,
20418,
20419,
20421,
20422,
20423,
1311647,
1311649,
1311654,
1311656,
},
["Blessing of Freedom"] = {
1044,
},
["Sacrifice"] = {
1050,
1231689,
},
["Seal of Wisdom"] = {
20166,
20168,
20350,
20351,
20356,
20357,
},
["Twin Empathy"] = {
1177,
},
["Power Word: Fortitude"] = {
1243,
10937,
10938,
13864,
23947,
23948,
},
["Damage Immunity Test"] = {
1302,
},
["Shackle Undead"] = {
9484,
9485,
10955,
11444,
1324415,
1324420,
1324422,
},
["Levitate"] = {
27986,
461329,
1270422,
},
["Uber Heal Over Time"] = {
1908,
},
["Resurrection"] = {
10880,
10881,
20770,
24173,
439995,
439996,
439998,
440106,
1218624,
1222743,
1228009,
},
["Heal"] = {
8812,
11642,
12039,
15586,
22167,
22883,
24947,
450650,
1232740,
1303227,
1316601,
},
["Greater Heal"] = {
10963,
10964,
10965,
22009,
},
["Flash Heal"] = {
2061,
9472,
9473,
9474,
10915,
10916,
10917,
17137,
17138,
17843,
27608,
1232758,
1236153,
},
["Sanctuary"] = {
2351,
},
["Sanctuary II"] = {
2353,
},
["Sanctuary III"] = {
2354,
},
["Divine Strike"] = {
1231493,
},
["Crusader Strike"] = {
1319259,
},
["Elune's Grace"] = {
2651,
},
["Holy Wrath"] = {
10318,
23979,
28883,
429145,
429146,
1238817,
1238818,
1238819,
1238821,
},
["Sol L"] = {
3120,
},
["Sol M"] = {
3205,
},
["Sol H"] = {
3206,
},
["Sol U"] = {
3207,
},
["Drink Potion"] = {
3359,
9956,
},
["Drink Minor Potion"] = {
3368,
},
["Seal of Reckoning"] = {
15277,
15346,
},
["Healing Tongue"] = {
4209,
8595,
},
["Healing Tongue II"] = {
4221,
},
["Jeff Dummy 1"] = {
4504,
},
["Jeff Dummy 2"] = {
4505,
},
["Resupply"] = {
4961,
},
["Cleanse"] = {
28788,
},
["Shoot"] = {
1230438,
},
["Cookie's Cooking"] = {
5174,
},
["Wrath"] = {
429139,
},
["Bash"] = {
25515,
1260650,
},
["Sense Undead"] = {
1241115,
},
["Blessing of Aman"] = {
5862,
},
["Holy Power"] = {
28790,
28791,
28793,
28795,
1220542,
1220543,
1220545,
1220546,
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
["Weakened Soul"] = {
6788,
},
["Corrupted Strength"] = {
1231339,
},
["Corrupted Agility"] = {
1231406,
},
["Blessing of Sacrifice"] = {
20729,
},
["Lightwell Renew"] = {
7001,
27873,
27874,
},
["Encage"] = {
7081,
},
["Proudmoore's Defense"] = {
7120,
},
["Retribution Aura"] = {
7294,
8990,
10298,
10299,
10300,
10301,
13008,
449669,
463620,
463621,
1232703,
},
["Healing Aura (TEST)"] = {
7331,
},
["Potion Toss"] = {
7638,
},
["Invigorate"] = {
8065,
},
["Druid's Potion"] = {
8141,
},
["Mana Spike"] = {
8358,
},
["Purity"] = {
8361,
},
["Heal Visual (DND)"] = {
8596,
},
["Arcane Bubble"] = {
9438,
},
["Thistle Bear Death Touch"] = {
9455,
},
["Self Healing"] = {
9777,
},
["Eye for an Eye"] = {
25997,
},
["Holy Shield"] = {
20925,
20927,
20928,
456544,
1239570,
},
["Power Infusion"] = {
10060,
},
["Judgement"] = {
20271,
23590,
23591,
428490,
},
["Uther's Light Effect"] = {
10368,
},
["TEST - DBUCKLER"] = {
10654,
},
["Shroud of Death"] = {
10848,
27978,
364459,
},
["Spirit of Kirith"] = {
10853,
},
["Flow of the Northspring"] = {
11014,
},
["Call of Thund"] = {
11024,
},
["Restoration"] = {
23396,
},
["Antu'sul Blast"] = {
11891,
},
["Healing Wave of Antu'sul"] = {
11895,
},
["Remove All Effects"] = {
12844,
},
["Torch"] = {
1221073,
},
["Summon Warhorse"] = {
13819,
1279399,
},
["Unkillable Off"] = {
13835,
},
["Seal of Sacrifice"] = {
13903,
},
["Smite Demon"] = {
13907,
},
["Desperate Prayer"] = {
13908,
19236,
19238,
19240,
19241,
19242,
19243,
},
["Item - Purify"] = {
14129,
},
["Martyrdom"] = {
1292746,
},
["Divine Spirit"] = {
14752,
14818,
14819,
16875,
27841,
},
["Inspiration"] = {
14893,
},
["Holy Fire"] = {
14914,
15261,
15262,
15263,
15264,
15265,
15266,
15267,
437809,
459622,
1236162,
1236287,
},
["TEST Heal Self"] = {
15068,
},
["Holy Nova"] = {
15237,
15430,
15431,
20694,
23455,
23458,
23459,
23858,
27799,
27800,
27801,
27803,
27804,
27805,
437817,
437837,
},
["Seal of Reckoning Effect"] = {
15278,
15347,
},
["Drink Healing Potion"] = {
15503,
15504,
},
["Dark Mending"] = {
16588,
17613,
},
["Self Invulnerability"] = {
16621,
},
["Holy Word: Fortitude"] = {
16873,
},
["Cannon Fire"] = {
17501,
},
["Crusader's Hammer"] = {
17286,
},
["Altered Cauldron Toxin"] = {
17650,
},
["Decrease Mana Cost - Shadow"] = {
17916,
},
["Charisma"] = {
18520,
},
["Holy Cleave"] = {
18819,
1234894,
1236183,
},
["Insight"] = {
1248758,
},
["Heal on Kill"] = {
18984,
},
["Chastise"] = {
1277331,
1277332,
1277333,
1277334,
1277335,
},
["Resistance Aura"] = {
19726,
},
["Blessing of Might"] = {
19740,
19834,
19835,
19836,
19837,
19838,
},
["Blessing of Wisdom"] = {
19742,
19850,
19852,
19853,
19854,
},
["Concentration Aura"] = {
19746,
},
["Charismatic Aura"] = {
19748,
},
["Flash of Light"] = {
19750,
19939,
19940,
19941,
19942,
19943,
19993,
25514,
412020,
1313342,
1313343,
1313344,
1313345,
1313346,
},
["Divine Intervention"] = {
19752,
19753,
},
["Shadow Resistance Aura"] = {
19876,
19895,
19896,
},
["Frost Resistance Aura"] = {
19888,
19897,
19898,
},
["Fire Resistance Aura"] = {
19891,
19899,
19900,
},
["Holy Strength"] = {
20007,
},
["Repentance"] = {
20066,
1324538,
},
["Consecration"] = {
20116,
20922,
20923,
20924,
26573,
368218,
368235,
437887,
458285,
458286,
1232755,
1280345,
1280346,
1280347,
1280348,
1280349,
1280353,
},
["Seal of the Crusader"] = {
20162,
20305,
20306,
20307,
20308,
21082,
},
["Seal of Justice"] = {
20164,
},
["Seal of Light"] = {
20165,
20167,
20333,
20334,
20340,
20347,
20348,
20349,
},
["Reckoning"] = {
1233507,
},
["Judgement of Fury"] = {
20183,
20232,
20411,
20412,
20413,
20414,
1311650,
1311655,
},
["Judgement of Justice"] = {
20184,
25944,
25945,
},
["Judgement of Light"] = {
20185,
20267,
20341,
20342,
20343,
20344,
20345,
20346,
25752,
25753,
},
["Judgement of Wisdom"] = {
20186,
20268,
20352,
20353,
20354,
20355,
25757,
25758,
},
["Judgement of Righteousness"] = {
20187,
20280,
20281,
20282,
20283,
20284,
20285,
20286,
},
["Judgement of the Crusader"] = {
20188,
20300,
20301,
20302,
20303,
21183,
25942,
25943,
456496,
},
["Divine Favor"] = {
20216,
},
["Blessing of Kings"] = {
20217,
1213408,
},
["Sanctity Aura"] = {
20218,
},
["Windsor's Inspriation DND"] = {
20273,
},
["Windsor's Inspiration Effect DND"] = {
20275,
},
["Windsor Reading Tablets DND"] = {
20358,
},
["Seal of Command"] = {
20375,
20424,
20915,
20918,
20919,
20920,
},
["Judgement of Command"] = {
20425,
20467,
20961,
20962,
20963,
20964,
20965,
20966,
20967,
20968,
},
["Holy Shock"] = {
20473,
20929,
20930,
25902,
25903,
25911,
25912,
25913,
25914,
444894,
1311604,
1311605,
1311606,
},
["Highlord's Justice"] = {
20683,
},
["Power Word: Shield 500"] = {
20706,
},
["Spirit of Redemption"] = {
27827,
},
["Spirit of Greater Healing"] = {
20936,
},
["Hyper Resurrection 4 sec"] = {
20937,
},
["Test NPC Resurrection"] = {
21074,
},
["Increased Spell Critical"] = {
21092,
},
["Prayer of Fortitude"] = {
450086,
},
["Spirit of Blessing"] = {
21744,
},
["Judgement Smite"] = {
21889,
},
["Spirit Heal Channel"] = {
22011,
},
["Spirit Heal"] = {
22012,
},
["Divine Intervention (NEWTEST)"] = {
22270,
},
["Healing Circle"] = {
22458,
},
["Summon Hydroling"] = {
22714,
},
["Fury of the Frostwolf"] = {
22751,
},
["Fevered Exhaustion"] = {
22752,
},
["Summon Charger"] = {
23214,
},
["Holy Blast"] = {
23269,
},
["Improved Blessing of Protection"] = {
23415,
},
["Heroism"] = {
23682,
1213420,
},
["Stormpike's Salvation"] = {
23693,
},
["Aegis Heal"] = {
23781,
},
["Great Heal"] = {
23954,
24208,
24209,
25807,
28306,
},
["Bloodrager's Requiem"] = {
23964,
},
["Instant Heal"] = {
23965,
},
["Cleanse Nova"] = {
24022,
},
["Death Touch Copy"] = {
24080,
},
["Hammer of Wrath"] = {
24239,
24274,
24275,
429151,
},
["Revive"] = {
24341,
},
["Greater Dispel"] = {
24997,
},
["Quest - Self Healing from resurrect"] = {
25155,
},
["Shield of Rajaxx"] = {
25282,
},
["Aura of Command"] = {
25516,
},
["Energize"] = {
435981,
},
["Copy of Judgement of Light"] = {
25751,
},
["Forbearance"] = {
25771,
},
["Righteous Fury"] = {
25780,
407627,
407628,
},
["Greater Blessing of Might"] = {
25782,
25916,
},
["Dispel"] = {
25808,
},
["Prayer of Elune"] = {
25841,
},
["Greater Blessing of Wisdom"] = {
25894,
25918,
},
["Greater Blessing of Kings"] = {
25898,
},
["Battlegear of Eternal Justice"] = {
26975,
},
["Oracular Heal"] = {
26170,
},
["Heal Brethren"] = {
26565,
},
["Blessing of Light"] = {
26650,
},
["Sam's Test Aura"] = {
26659,
},
["Revall"] = {
26687,
},
["Warrior's Resolve"] = {
27418,
27419,
},
["Crusader's Wrath"] = {
27499,
},
["Prayer of Spirit"] = {
27681,
},
["The Furious Storm"] = {
27775,
},
["Hunter Armor Energize"] = {
27786,
},
["Rogue Armor Energize"] = {
27788,
},
["Blessed Recovery"] = {
27813,
1240755,
},
["Focused Casting"] = {
27828,
},
["Ashbringer"] = {
1230596,
1231409,
},
["Copy of Great Heal"] = {
28305,
},
["General's Warcry"] = {
28418,
28419,
28420,
},
["Epiphany"] = {
28804,
},
["Armor of Faith"] = {
28810,
},
["Libram of Divinity"] = {
1302540,
},
["Righteous Fire"] = {
1231138,
},
["Lordaeron's Blessing"] = {
30238,
},
["Debuff Uber Heal Over Time"] = {
30839,
},
["Prayer of Mending"] = {
401859,
401863,
401877,
401880,
401882,
1240826,
1240827,
1240848,
1240849,
1240918,
1240919,
1313379,
1313381,
},
["You're a Zombie!"] = {
43869,
},
["Sacred Shield"] = {
53601,
58597,
412018,
412019,
440651,
},
["Infusion of Light"] = {
53672,
},
["Zombie Dies"] = {
61454,
},
["Holy Bolt"] = {
368624,
1225458,
},
["[DNT] Essence of C'Thun"] = {
1239031,
1239032,
},
["Binding Heal"] = {
401937,
1240770,
1240771,
1240772,
1240773,
1240774,
},
["Circle of Healing"] = {
401946,
},
["Pain Suppression"] = {
402004,
},
["Penance"] = {
402174,
402261,
402277,
402284,
402289,
1240720,
1240721,
1240723,
1240724,
1240727,
1240730,
1240732,
1240733,
1240734,
1240736,
1316991,
1316992,
1316993,
1316994,
1316995,
},
["White"] = {
402362,
},
["Hammer of the Righteous"] = {
407632,
},
["Hand of Reckoning"] = {
407774,
1219206,
},
["Divine Storm"] = {
407782,
407784,
437920,
},
["Avenging Wrath"] = {
407957,
},
["Seal of Martyrdom"] = {
407799,
407800,
407802,
},
["Judgement of Martyrdom"] = {
407803,
},
["Divine Sacrifice"] = {
407804,
},
["Sacrifice Redeemed"] = {
407805,
},
["Lifebloom"] = {
408246,
},
["Spirit Ritual"] = {
409856,
},
["Divine Light"] = {
458856,
458857,
},
["Aura Mastery"] = {
416863,
},
["Avenger's Shield"] = {
470264,
470265,
},
["Hand of Sacrifice"] = {
462853,
},
["Serendipity"] = {
413247,
},
["Guarded by the Light"] = {
415058,
},
["Power Word: Barrier"] = {
425205,
425207,
},
["Spirit of the Redeemer"] = {
425284,
},
["Rebuke"] = {
1302716,
},
["Fanaticism"] = {
426162,
429142,
},
["Destroy"] = {
426597,
440820,
450066,
460933,
461339,
},
["Improved Hammer of Wrath"] = {
429152,
},
["Anointed By Light"] = {
429836,
},
["Anointed By Elune"] = {
430420,
},
["Anointed By The Loa"] = {
430421,
},
["Anointed By Undeath"] = {
430422,
},
["[DNT] Kill Credit"] = {
1229444,
1230517,
1230673,
1231930,
1269574,
},
["Divine Aegis"] = {
431624,
},
["Dismantle"] = {
435467,
442206,
},
["Energized Hyperconductor"] = {
435978,
},
["Blood Nova"] = {
436346,
},
["Gift of the Sun"] = {
436429,
},
["Defense Protocol: Goodbye"] = {
436534,
},
["Hammers of Justice"] = {
437915,
},
["Mass Penance"] = {
437921,
437924,
},
["Shield of Righteousness"] = {
440658,
},
["Righteous Judgement"] = {
440675,
440677,
},
["Judgement of the Loa"] = {
446728,
},
["Protected by Shadows"] = {
449009,
},
["Out of Bounds"] = {
1235571,
},
["Benevolence"] = {
449923,
},
["Dark Reward"] = {
450583,
},
["S03 - Warrior Armor Heal Trigger - Battlegear of Valor"] = {
450587,
},
["S03 - Druid Energize Trigger - Wildheart Raiment"] = {
450608,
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
["Bastion of Light"] = {
456540,
},
["Bolster Girdle-Jerry Bolts"] = {
459197,
},
["Flex Tandem Press Task Apparatus"] = {
459198,
462467,
},
["Full-field System Flap Latch"] = {
459200,
},
["Activate Auxiliary Anti-Tamper Grapplers"] = {
459293,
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
["Divine Steed"] = {
1237632,
},
["Avenging Strike"] = {
465411,
},
["Brood Boon: Bronze"] = {
467410,
},
["Brood Boon: Black"] = {
467411,
},
["Brood Boon: Blue"] = {
467412,
},
["Brood Boon: Green"] = {
467413,
},
["Brood Boon: Red"] = {
467414,
},
["Swift Judgement"] = {
1310994,
},
["Holy Fortitude"] = {
467534,
},
["Healing Echoes"] = {
467588,
},
["Destroy Simulacrum"] = {
468464,
470613,
},
["Ritual"] = {
1228005,
},
["DNT"] = {
469160,
1285370,
469648,
1233297,
1239482,
1261251,
1267046,
1268651,
1268652,
1269471,
1280445,
1280455,
1282264,
1286177,
1297727,
1308019,
1309013,
1313503,
1314159,
1317579,
1319202,
1326044,
},
["Shielded in Righteousness"] = {
1213415,
},
["Libram of Purification"] = {
1214157,
},
["Totem of Life"] = {
1214293,
},
["Libram of Sanctity"] = {
1214298,
},
["Sit A While"] = {
1218363,
1310166,
},
["Free!"] = {
1218364,
1232884,
1232988,
},
["Finkelbat Death"] = {
1221052,
},
["Good Conversation"] = {
1222536,
},
["Last Rites"] = {
1223049,
},
["Scarlet Inquisition"] = {
1223342,
},
["Condemnation"] = {
1225464,
1231696,
},
["Second Chance"] = {
1262777,
},
["Righteous Block"] = {
1226480,
},
["Devotion"] = {
1226502,
1226504,
},
["Lightforge"] = {
1227520,
},
["Radiant Light"] = {
1227571,
1227572,
1227573,
1227574,
1227576,
},
["Hallowed Dive"] = {
1227736,
1227737,
1227738,
1227739,
1227807,
1237155,
},
["Shoot Arrow"] = {
1227889,
},
["Divine Bulwark"] = {
1228002,
},
["Ritual Burst"] = {
1228006,
},
["Divine Reach"] = {
1228008,
},
["Cremation"] = {
1228058,
1228061,
1228063,
},
["Devoted Offering"] = {
1229114,
},
["Righteous Flame"] = {
1229226,
},
["Reclamation"] = {
1229236,
},
["Divine Conflagration"] = {
1229372,
1229397,
1229704,
},
["Omarion's Gift"] = {
1229339,
},
["Overflowing Light"] = {
1229409,
1231609,
},
["Blade of Malice"] = {
1229462,
},
["Execution Sentence"] = {
1229508,
},
["Threat of Arrest"] = {
1230086,
},
["Summon Weapon"] = {
1230090,
},
["Wrath of the Crusade"] = {
1230125,
1230137,
1230145,
},
["Incite Truth"] = {
1230203,
},
["Crimson Smite"] = {
1230215,
},
["Pity"] = {
1230228,
},
["Dying Light"] = {
1230268,
1230270,
1230271,
1231582,
},
["Blessed Fetters"] = {
1230276,
},
["Bear Witness"] = {
1230664,
},
["Judge Unworthy"] = {
1230908,
},
["Stock Break"] = {
1231087,
1232637,
},
["Divine Consecration"] = {
1231098,
1233069,
},
["Righteous Strength"] = {
1231124,
},
["Grand Arcanist"] = {
1231152,
},
["Righteous Blasting"] = {
1231162,
},
["Grand Sorcerer"] = {
1231163,
},
["Wrath of the Ashbringer"] = {
1231377,
1239620,
},
["Divine Bolts"] = {
1231487,
},
["Divine Mark"] = {
1231500,
},
["Wake of Ashes"] = {
1231618,
},
["Tyr's Return"] = {
1231623,
},
["Condemned"] = {
1231695,
},
["Fealty"] = {
1231700,
1231708,
},
["Confession"] = {
1231873,
1231911,
1231912,
1231913,
1231914,
},
["Tarnished Breath"] = {
1231993,
},
["Chains of Zeal"] = {
1232013,
},
["Crimson Flare"] = {
1232097,
1237171,
},
["Ambition"] = {
1232043,
},
["Righteous Inquisition"] = {
1232169,
},
["Unstable Detonation"] = {
1232332,
},
["Divine Retribution"] = {
1232364,
},
["Dominance Aura"] = {
1232553,
},
["Unwavering Blade"] = {
1232389,
},
["Holy Radiance"] = {
1232745,
1232749,
1239045,
},
["Radiant Volley"] = {
1232761,
},
["Hailstone"] = {
1232764,
},
["Imprisonment"] = {
1233029,
},
["Radiant Missiles"] = {
1233078,
1233079,
},
["Unleashed Radiance"] = {
1233291,
},
["Righteous Reckoning"] = {
1233442,
},
["[DNT] Hammer Time"] = {
1233444,
},
["Scarlet Grasp"] = {
1233847,
},
["Redeemed"] = {
1234542,
},
["Sunlight"] = {
1239548,
},
["Recovery"] = {
1248761,
},
["Revelation"] = {
1248806,
},
["Increase Strength 20 - Blessed Plate Set"] = {
1252009,
},
["Eavesdropped"] = {
1254871,
},
["Sit A While..."] = {
1255950,
1255951,
1256875,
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
["Make Your Stand"] = {
1257130,
},
["Data Gathered"] = {
1258478,
},
["Leyline KC"] = {
1261770,
},
["Shadow Mend"] = {
1263350,
},
["DNT High Order"] = {
1263987,
},
["DNT Windshapers"] = {
1263988,
1266840,
},
["Zephras Finale Convo Trigger"] = {
1266349,
1266395,
1269436,
1269462,
},
["Zephras Alvarion Conversation"] = {
1266644,
},
["Skysight KC"] = {
1268659,
},
["Zephras Windshapers Conversation"] = {
1271573,
},
["Zephras High Order Conversation"] = {
1271575,
},
["Divine Grace"] = {
1277370,
1277371,
1277372,
1277374,
1277376,
1277377,
1277378,
},
["Confounding Flash"] = {
1277455,
},
["Contingency Plan"] = {
1277456,
1277457,
1277458,
1277459,
1277460,
1277462,
1277463,
1277464,
1277465,
1277466,
1277467,
1277634,
1277638,
1277639,
1277640,
},
["Holy Purpose"] = {
1284536,
},
["(DNT) Blessing of Salvation - TEST RAID SPELL"] = {
1286251,
},
["(DNT) Blessing of Wisdom - TEST RAID SPELL"] = {
1286252,
},
["(DNT) Blessing of Might - TEST RAID SPELL"] = {
1286253,
},
["(DNT) Blessing of Kings - TEST RAID SPELL"] = {
1286254,
},
["(DNT) Prayer of Spirit - TEST RAID SPELL"] = {
1286257,
},
["Chakram"] = {
1288537,
},
["Caught!"] = {
1291920,
},
["Scarlet Guardian"] = {
1293670,
1293733,
},
["Enraged Light"] = {
1293675,
},
["Painwalker Buckler"] = {
1293700,
},
["TEST Heal Self - Daves 1"] = {
1293973,
},
["Zealotry"] = {
1294666,
},
["Refinance"] = {
1295778,
},
["Flash Sale"] = {
1295779,
},
["Power Word: Deal"] = {
1295780,
},
["Summon Forsaken Charger"] = {
1296534,
},
["Ritual Cleansing"] = {
1297369,
},
["Zephras Cult Plans Conversation"] = {
1297729,
},
["Restore Essence"] = {
1298498,
},
["Heal Health 1.0 Coeffecient"] = {
1300664,
},
["Grace of the Seven"] = {
1300891,
},
["Heal Health 1.0 Coefficient Over Time"] = {
1300952,
},
["Blessed"] = {
1302375,
},
["Rebuked"] = {
1302715,
},
["Venomclasp Cleansing"] = {
1308910,
},
["Holy Precision"] = {
1309957,
},
["Voice of Truth"] = {
1310897,
},
["Light's Vigil"] = {
1310909,
1310910,
1310911,
1310912,
1310914,
1311590,
1311591,
1311592,
1311593,
1311594,
1311595,
1311596,
1311597,
1311598,
1311599,
1311806,
},
["Light's Fury"] = {
1310927,
},
["Templar's Bulwark"] = {
1311015,
},
["Sanctified Judgement"] = {
1311077,
},
["Behemoth Bones"] = {
1315854,
},
["Passive DoT"] = {
1315859,
},
["Righteous Indignation"] = {
1317271,
1317272,
},
["Mod Creature Spell Hit Chance"] = {
1319206,
},
["Aura of Zeal"] = {
1319260,
},
["Mod Creature Haste"] = {
1319446,
},
["Gloves of Holy Might"] = {
1325229,
},
["Oath of Light"] = {
1328548,
},
["Holy Binding"] = {
1328570,
},
["Remove Disguise"] = {
1285371,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
