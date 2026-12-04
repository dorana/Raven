local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "zhCN" then return end

local spells = {
["迷惑"] = {
41397,
127159,
156266,
167440,
167831,
182778,
182780,
207342,
229600,
242085,
256050,
261435,
339683,
352610,
352619,
354330,
376392,
382025,
385185,
405869,
1243388,
1243389,
1271277,
},
["克希利的恢复"] = {
41402,
},
["克希利之光"] = {
41405,
},
["Simon Game, Audible Offset"] = {
41407,
},
["Cloak Exchange: Force Cast"] = {
41411,
},
["Cloak Exchange: Reagent"] = {
41412,
},
["Cloak Exchange: Create 1 Apexis Crystal"] = {
41413,
},
["耀眼的珍珠戒指"] = {
41414,
},
["黑色明珠"] = {
41415,
},
["海巫之冠"] = {
41418,
41419,
},
["纯净裂纹珍珠"] = {
41420,
},
["短暂昏迷"] = {
41421,
},
["释放露西尔"] = {
41423,
},
["低温"] = {
41425,
96332,
189185,
212307,
228322,
},
["Lucille Feed Credit Trigger"] = {
41427,
48981,
},
["Summon Lucille Credit"] = {
41428,
},
["纯净暗影珍珠"] = {
41429,
},
["符文护盾"] = {
41431,
48325,
62321,
62529,
163155,
227594,
227595,
227596,
227597,
227598,
248127,
346057,
346097,
},
["埃辛诺斯双刃"] = {
41433,
41434,
41435,
},
["特效奥术抗性药水"] = {
41442,
},
["特效奥术防护药锅"] = {
41443,
41458,
},
["解散虚空鳐"] = {
41449,
},
["法术结界祝福"] = {
41451,
},
["多彩抗性光环"] = {
41453,
},
["Quest Complete Dragonmaw Raid"] = {
41454,
},
["Ethereal Ring Visual, Lightning Start (DND)"] = {
41457,
},
["深红契印"] = {
41459,
111351,
180178,
180180,
182230,
182231,
182232,
182233,
182237,
183861,
262213,
445257,
445272,
},
["配方：特效奥术防护药锅"] = {
41460,
},
["鲜血审判"] = {
41461,
},
["召唤宽剑"] = {
41466,
},
["强力惩击"] = {
41471,
97510,
},
["原初审判"] = {
41473,
},
["反射之盾"] = {
41475,
119630,
119632,
},
["Ethereal Ring Visual, Lightning Aura"] = {
41477,
},
["致命打击"] = {
41480,
60341,
60587,
60881,
61042,
127243,
138334,
142990,
146254,
157344,
166693,
166695,
166845,
166993,
166994,
184035,
194588,
323606,
1259197,
1265090,
1265932,
1287268,
1287276,
1287300,
1287588,
},
["召唤苦痛精华"] = {
41488,
},
["特效火焰抗性药水"] = {
41489,
},
["特效冰霜抗性药水"] = {
41490,
},
["特效自然抗性药水"] = {
41491,
},
["特效暗影抗性药水"] = {
41492,
},
["召唤欲望精华"] = {
41493,
},
["特效火焰防护药锅"] = {
41494,
41500,
},
["特效冰霜防护药锅"] = {
41495,
41501,
},
["召唤愤怒精华"] = {
41496,
},
["特效自然防护药锅"] = {
41497,
41502,
},
["特效暗影防护药锅"] = {
41498,
41503,
},
["苍天的平衡"] = {
41499,
},
["配方：特效火焰防护药锅"] = {
41504,
},
["配方：特效冰霜防护药锅"] = {
41505,
},
["配方：特效自然防护药锅"] = {
41506,
},
["配方：特效暗影防护药锅"] = {
41507,
},
["黑色灵翼幼龙"] = {
41513,
},
["青色灵翼幼龙"] = {
41514,
},
["蓝色灵翼幼龙"] = {
41515,
},
["紫色灵翼幼龙"] = {
41516,
},
["绿色灵翼幼龙"] = {
41517,
},
["红色灵翼幼龙"] = {
41518,
},
["怒风印记"] = {
41519,
41526,
41528,
},
["Exalted Aura Effect"] = {
41522,
},
["Revered Ogri'la Aura"] = {
41523,
},
["Ethereal Ring Visual, Lightning Aura (Fork)"] = {
41525,
},
["灵翼飞翔"] = {
41533,
41540,
},
["Enslaved Soul Passive"] = {
41535,
},
["召唤被奴役的灵魂"] = {
41537,
41538,
126185,
126190,
126192,
},
["Summon Reins (Jorus)"] = {
41543,
},
["Summon Reins (Malfas)"] = {
41544,
},
["Summon Reins (Onyxien)"] = {
41546,
},
["Summon Reins (Suraku)"] = {
41547,
},
["Summon Reins (Voranaku)"] = {
41548,
},
["Summon Reins (Zoya)"] = {
41549,
},
["瓦解射线"] = {
41550,
},
["Revered Ogri'la Aura Effect"] = {
41557,
},
["遗忘月布裁缝"] = {
41558,
},
["遗忘暗纹裁缝"] = {
41559,
},
["Ethereal Ring Visual, Lightning Jumper (DND)"] = {
41560,
},
["Increased Mana Regen"] = {
41562,
41591,
41659,
41675,
41770,
41775,
41776,
},
["遗忘药水大师"] = {
41563,
},
["遗忘药剂大师"] = {
41564,
},
["遗忘转化大师"] = {
41565,
},
["Teleport to Ashtongue NPC's"] = {
41566,
},
["Ethereal Ring Visual, Lightning Jumper Aura"] = {
41567,
},
["Teleport to Ashtongue NPC Trigger"] = {
41568,
},
["Ethereal Ring, Boss 3 spawn-in"] = {
41569,
},
["Teleport to Council"] = {
41570,
},
["Teleport to Council Trigger"] = {
41571,
},
["Revered Skyguard Aura"] = {
41574,
},
["Revered Skyguard Aura Effect"] = {
41575,
},
["寒冰冲击"] = {
41579,
69232,
69233,
69238,
71376,
71377,
71380,
141621,
160085,
160089,
160090,
334418,
334419,
1271074,
},
["伊利达雷之火"] = {
41583,
41584,
},
["美酒节祝酒"] = {
41586,
},
["瓦丝琪的印记"] = {
41588,
309032,
320291,
},
["净化火焰"] = {
41589,
65224,
65229,
65354,
201408,
227448,
227455,
227456,
227458,
227459,
227460,
227475,
228683,
228686,
346976,
346978,
346983,
},
["烈焰守护"] = {
41593,
},
["冰霜守护"] = {
41594,
},
["暗影守护"] = {
41595,
},
["Knockdown Felcannon: The Bolt Pair"] = {
41598,
},
["太阳印记"] = {
41601,
},
["沙塔斯超级能量"] = {
41604,
41611,
},
["沙塔斯强效回复"] = {
41605,
41610,
},
["沙塔斯无情突袭"] = {
41606,
41608,
},
["沙塔斯强固"] = {
41607,
41609,
},
["提问的动作"] = {
41616,
},
["鹿角小飞兔网"] = {
41621,
},
["Create Stunned Wolpertinger Item"] = {
41622,
},
["痛苦精华被动效果"] = {
41623,
},
["邪能狂暴3"] = {
41625,
},
["消灭精魄"] = {
41626,
},
["混乱形态"] = {
41629,
42006,
},
["烈焰急速"] = {
41630,
},
["缓速寒冰"] = {
41631,
},
["制造备用伊利达雷徽章"] = {
41633,
},
["隐形和潜行侦测"] = {
41634,
},
["Increased Intellect 06"] = {
41636,
},
["Increased Stamina 05"] = {
41638,
41639,
41640,
41848,
41849,
41851,
41852,
41853,
41855,
41865,
41866,
41867,
41868,
},
["强化躲闪"] = {
41641,
41642,
41671,
41681,
41726,
41774,
41847,
41864,
},
["Increase Healing 11"] = {
41644,
},
["Attack Power 10"] = {
41645,
41672,
41733,
41861,
},
["Attack Power 26"] = {
41646,
41892,
},
["Attack Power 28"] = {
41647,
},
["Increase Spell Dam 71"] = {
41648,
},
["Attack Power 40"] = {
41649,
41667,
41689,
41693,
41707,
41711,
41713,
41722,
41755,
41763,
41768,
41796,
41808,
41813,
41832,
41844,
41888,
41895,
41904,
41907,
},
["命中提高"] = {
41650,
},
["Increase Spell Dam 28"] = {
41651,
},
["Increased Stamina 20"] = {
41652,
41688,
41691,
41694,
41696,
41699,
41704,
41706,
41712,
41747,
41754,
41756,
41757,
41759,
41761,
41764,
41765,
41767,
41788,
41791,
41794,
41797,
41798,
41801,
41806,
41809,
41886,
41887,
41889,
41896,
41898,
41899,
41901,
41903,
41906,
41908,
},
["Increased Stamina 15"] = {
41653,
41692,
41700,
41702,
41708,
41710,
41714,
41716,
41786,
41792,
41802,
41804,
41810,
41812,
41814,
41816,
},
["Increase Spell Dam 18"] = {
41657,
41834,
},
["Increased Spell Hit Chance 16"] = {
41658,
41841,
},
["Increased Armor 200"] = {
41661,
41665,
41720,
41727,
41750,
41781,
41840,
41842,
41858,
41881,
41882,
},
["Increased Fire Resist 10"] = {
41669,
41871,
},
["Increased All Resist 15"] = {
41673,
41680,
41724,
41826,
},
["Increased Parry 20"] = {
41674,
41690,
41701,
41717,
41723,
41742,
41769,
41793,
41803,
41817,
},
["Increased All Resist 04"] = {
41677,
},
["命中提高10点"] = {
41683,
},
["Increased Shadow Resist 05"] = {
41685,
},
["Increased Armor 10"] = {
41686,
41731,
},
["敏捷提高20点"] = {
41695,
},
["Increased Agility 20"] = {
41698,
41758,
41800,
41897,
},
["Increase Healing 22"] = {
41718,
},
["Attack Power 50"] = {
41719,
71850,
},
["Increased Armor 50"] = {
41725,
41873,
},
["精准"] = {
41730,
41739,
41874,
60340,
61317,
190520,
246153,
321857,
355843,
374264,
378956,
},
["Increased Arcane Resist 05"] = {
41732,
},
["Increase Spell Dam 12"] = {
41734,
41777,
41872,
},
["Increased Armor 200 Dreadmist"] = {
41738,
},
["Increase Nature Dam 7"] = {
41740,
},
["智力提高10点"] = {
41741,
},
["Increased Strength 25"] = {
41743,
},
["Increased Strength 20"] = {
41744,
41846,
},
["Increased Armor 150"] = {
41745,
41773,
},
["Increased Dodge 20"] = {
41746,
},
["Increased Critical 15"] = {
41748,
41877,
},
["Increase Spell Dam 15"] = {
41752,
41875,
41891,
},
["Increased Stamina 18"] = {
41778,
},
["Increased Armor 100"] = {
41779,
},
["Increase Spell Dam 20"] = {
41780,
},
["Increase Spell Dam 47"] = {
41782,
},
["Increase Healing 55"] = {
41783,
},
["力量提高20点"] = {
41790,
},
["Attack Power 40 - Lightforge"] = {
41818,
},
["Attack Power 20"] = {
41821,
41831,
},
["Increased Intellect 05"] = {
41827,
},
["Increase Healing 33"] = {
41830,
41890,
},
["Attack Power 40 - Shadowcraft"] = {
41835,
},
["Increased All Resist 10"] = {
41838,
},
["Attack Power 14"] = {
41845,
},
["Increase Spell Dam 23 - Elements"] = {
41856,
},
["Increased Armor 20"] = {
41863,
},
["Increased Intellect 10"] = {
41869,
},
["Increased Arcane Resist 10"] = {
41870,
},
["韧性"] = {
41876,
},
["命中提高15点"] = {
41878,
},
["Increase Spell Dam 23 - Devout"] = {
41879,
},
["Increased Block 10"] = {
41885,
},
["Increase Spell Dam 6"] = {
41894,
},
["Hell Hath a Fury: Hex of Air Knockback"] = {
41909,
},
["Cosmetic - Legion Ring Degrader"] = {
41911,
},
["Parasitic Shadowfiend Passive"] = {
41913,
},
["寄生暗影魔"] = {
41914,
41917,
},
["召唤寄生暗影魔"] = {
41915,
},
["Cosmetic - Legion Ring Shield Lightning"] = {
41916,
},
["Cosmetic - Legion Ring Shield Explode"] = {
41918,
},
["装酒"] = {
41920,
},
["使用盛满的美酒节酒杯"] = {
41921,
41943,
41944,
41945,
41946,
},
["纠缠自身"] = {
41922,
},
["酒杯变形"] = {
41931,
},
["狂暴冲撞"] = {
41939,
234446,
234451,
267408,
272732,
1240060,
1240108,
1240109,
1240114,
1241360,
1241361,
1241362,
1241363,
},
["割裂撕咬"] = {
41940,
172139,
},
["Revert to Mug"] = {
41942,
},
["Simon Game, Group Reward pre-spell , Apexis Summoning 1"] = {
41952,
},
["增长"] = {
41953,
},
["堕落之光"] = {
41965,
},
["衰弱之毒"] = {
41978,
},
["dd0"] = {
41980,
},
["雷象消散射线"] = {
41985,
},
["怒雷破"] = {
41989,
41990,
106853,
113656,
117418,
119014,
120086,
125958,
125960,
126648,
128634,
128635,
165143,
165144,
178345,
203854,
203856,
207376,
209180,
227381,
232055,
242000,
242003,
282293,
282299,
283773,
283778,
306655,
315940,
315941,
330898,
345714,
458575,
458576,
1251001,
1251115,
},
["呕吐"] = {
41995,
42364,
43327,
43391,
69525,
70169,
70176,
89632,
109911,
120029,
126126,
127883,
147551,
148252,
150247,
156411,
159144,
209545,
231305,
231308,
248934,
255051,
260200,
267607,
271174,
274104,
287030,
315850,
328963,
329078,
329139,
360092,
360093,
360448,
360449,
360450,
360451,
364906,
366086,
366087,
377966,
401232,
416143,
1219404,
},
["射程标注"] = {
41997,
},
["移除死亡之影"] = {
41999,
},
["Apexis Enlightenment (DND)"] = {
42004,
},
["血液沸腾"] = {
42005,
50842,
55974,
65658,
92025,
172676,
184355,
190553,
229102,
282152,
290538,
316634,
331962,
},
["评论员的赦令"] = {
42009,
394683,
},
["Doomguard Spawn (DND)"] = {
42010,
},
["牛头人的独木舟"] = {
42018,
64119,
},
["Simon Game - Visual - Game Tick Large"] = {
42019,
},
["灵魂治愈"] = {
42025,
90361,
125629,
},
["召唤灰舌元素"] = {
42028,
},
["召唤灰舌缚灵者"] = {
42029,
},
["Ashtongue Wave B"] = {
42035,
},
["Spell Portal: Red"] = {
42042,
},
["Spell Portal: Purple"] = {
42043,
},
["Spell Portal: Holy"] = {
42044,
},
["Spell Portal: Nature"] = {
42045,
},
["Spell Portal: Frost"] = {
42046,
},
["Boss Arcane Portal State"] = {
42047,
},
["Boss Fire Portal State"] = {
42048,
},
["Boss Frost Portal State"] = {
42049,
},
["Boss Nature Portal State"] = {
42050,
},
["Boss Holy Portal State"] = {
42051,
},
["Increased Spell Penetration 23"] = {
42056,
},
["很好"] = {
42069,
468315,
},
["Ashtongue Wave A"] = {
42073,
},
["Headless Horseman - Fire"] = {
42074,
},
["Headless Horseman - Visual - Large Fire"] = {
42075,
},
["Headless Horseman - Spread Fire"] = {
42079,
},
["Headless Horseman - Fire onSpawn"] = {
42080,
},
["波涛之怒"] = {
42083,
42084,
},
["灰舌伪装"] = {
42090,
},
["Headless Horseman - Fire Size"] = {
42091,
},
["Headless Horseman - Fire onSpawn, Size"] = {
42096,
},
["Headless Horseman - Update Size"] = {
42112,
},
["Headless Horseman - Fire Extinguish (with missile)"] = {
42114,
},
["Headless Horseman - Create Fire Node"] = {
42118,
},
["First Person Camera"] = {
42129,
},
["Headless Horseman - Start Fire"] = {
42132,
},
["美酒节的热情"] = {
42138,
},
["Headless Horseman - Start Fire, Periodic Aura"] = {
42140,
},
["Headless Horseman - Start Fire trail"] = {
42142,
},
["Headless Horseman - Start Fire Target Test"] = {
42143,
},
["Headless Horseman - Create Water Bucket"] = {
42144,
},
["Pumpkin Soldier Visual"] = {
42145,
},
["美酒节赛羊"] = {
42146,
43899,
50870,
},
["Trigger Brewfest Racing Ram"] = {
42149,
},
["Brewfest Pickup"] = {
42150,
},
["Headless Horseman - All Fires Out Test"] = {
42151,
},
["赛羊加速"] = {
42152,
},
["Headless Horseman - Dim Fire"] = {
42154,
},
["Increased Hit Rating 15"] = {
42155,
},
["啤酒眼镜"] = {
42156,
43944,
},
["赛羊 - 击飞陷阱"] = {
42159,
},
["赛羊 - 减速陷阱"] = {
42160,
},
["赛羊减速陷阱效果"] = {
42161,
},
["赛羊 - 击飞陷阱效果"] = {
42165,
},
["天灾血爆"] = {
42166,
},
["天灾之血爆炸"] = {
42167,
},
["无脑的憎恶控制"] = {
42168,
},
["反光粉"] = {
42169,
},
["证据标记"] = {
42171,
},
["Evidence Marker Invis"] = {
42175,
},
["Headless Horseman - Invisible Campfire, Create"] = {
42176,
},
["警报之鼓"] = {
42177,
136838,
138163,
1237275,
},
["Headless Horseman - Invisible Campfire, Remove"] = {
42178,
},
["召唤阿曼尼斥候"] = {
42179,
42180,
42181,
42182,
42183,
},
["Silence Resistance 10%"] = {
42184,
},
["Brewfest Control Piece"] = {
42185,
},
["永恒沉默"] = {
42201,
},
["被曝光"] = {
42203,
42219,
1226632,
},
["永恒残渣"] = {
42205,
},
["防护"] = {
42206,
53763,
66482,
197129,
198011,
203605,
223841,
226352,
},
["Quest - Plagued Blood Cosmetic + Stun"] = {
42217,
},
["凯雷的午餐"] = {
42222,
},
["Headless Horseman - Fire Extinguish (guard)"] = {
42228,
},
["Headless Horseman - Create Water Bucket (Cosmetic)"] = {
42229,
},
["Headless Horseman - Fires Out Victory Aura"] = {
42235,
},
["Headless Horseman - Quest Credit, 1"] = {
42242,
},
["已接受宣传！"] = {
42246,
42734,
},
["Brewfest Sausage A"] = {
42248,
},
["Brewfest Sausage B"] = {
42249,
},
["Brewfest Sausage C"] = {
42250,
},
["Brewfest Sausage D"] = {
42251,
},
["淡酒"] = {
42254,
42256,
42257,
42260,
42261,
42263,
},
["低度酒精饮料"] = {
42255,
42258,
42259,
42264,
43959,
305433,
},
["烈酒"] = {
42262,
46927,
47718,
246710,
279600,
305429,
305431,
305432,
1235477,
1236299,
1240540,
1240542,
},
["胜利！"] = {
42265,
173881,
395888,
1227452,
},
["Random Circumference Point Poison"] = {
42266,
42279,
},
["Random Circumference Point Bone"] = {
42267,
80703,
},
["Quest - Mindless Abomination Explosion FX Master"] = {
42268,
},
["Brewfest Barker Trap B"] = {
42269,
},
["Brewfest Barker Trap A"] = {
42271,
},
["Brewfest Barker Trap C"] = {
42272,
},
["Headless Horseman - Fire, non-growing, onSpawn"] = {
42273,
},
["Random Circumference Point Bone 2"] = {
42274,
},
["修理过的潜水设备"] = {
42275,
},
["召唤南瓜"] = {
42277,
},
["Suicide, No Blood"] = {
42278,
},
["南瓜生命循环"] = {
42280,
},
["萌芽"] = {
42281,
155675,
411225,
},
["召唤船只残骸"] = {
42282,
},
["召唤浮桶"] = {
42283,
},
["长出身体"] = {
42285,
},
["打捞残骸"] = {
42287,
},
["召唤保险箱"] = {
42288,
},
["召唤黑鳍鱼人"] = {
42289,
},
["Headless Horseman - Summon Pumpkin, Pulse"] = {
42290,
},
["Headless Horseman - Pumpkin Life Cycle Death"] = {
42291,
},
["PvP饰品"] = {
42292,
97403,
97404,
97979,
283167,
},
["Headless Horseman - Pumpkin Aura"] = {
42294,
},
["调查奥卡兹岛"] = {
42295,
},
["炖鲑鱼"] = {
42296,
},
["Brewfest - Dark Iron Knockback"] = {
42299,
},
["Brewfest - Throw Mug"] = {
42300,
},
["组合恐怖图腾便笺"] = {
42301,
},
["渔夫的美味"] = {
42302,
},
["黄油鲑鱼"] = {
42305,
},
["Brewfest - Wallop"] = {
42313,
42434,
},
["击飞冲锋"] = {
42315,
},
["Alcaz Survey Credit"] = {
42316,
},
["头部重击"] = {
42320,
52743,
},
["投掷水桶"] = {
42321,
42340,
64558,
64732,
113949,
130754,
160170,
257171,
258656,
268448,
298791,
313251,
313252,
},
["递交水桶"] = {
42322,
},
["打开黑蹄牢笼"] = {
42323,
},
["Brewfest Force Dark Iron Give up"] = {
42324,
},
["捕捉迅猛龙"] = {
42325,
},
["水桶"] = {
42336,
43646,
114591,
114594,
192335,
430827,
},
["Raptor Capture Credit"] = {
42337,
},
["迅猛龙诱饵"] = {
42338,
},
["水桶落地"] = {
42339,
},
["Dark Iron Retreat"] = {
42341,
},
["Cosmetic - Flame Patch 0.5"] = {
42344,
},
["Cosmetic - Flame Patch"] = {
42345,
},
["Cosmetic - Flame Patch 2.0"] = {
42346,
},
["Headless Horseman - Fire Extinguish (just splash)"] = {
42348,
},
["Give Water Bucket (without missile)"] = {
42349,
},
["投掷徽记"] = {
42350,
42351,
255271,
261883,
271205,
280987,
334786,
},
["Throw Skull Starter"] = {
42352,
},
["Headless Horseman - Smoke"] = {
42355,
},
["点燃恐角岗哨"] = {
42356,
},
["利斧之雨"] = {
42357,
42359,
},
["火焰之柱"] = {
42358,
42362,
43216,
43218,
52793,
151601,
151602,
},
["Dan's Steam Tank Form"] = {
42363,
},
["鱼人服装"] = {
42365,
190824,
},
["Break the Blockade: Petrov's Cluster Bombs Instakill"] = {
42366,
},
["闪电充能"] = {
42372,
50703,
52700,
52701,
52710,
62279,
62466,
64889,
64975,
91871,
93959,
96697,
116374,
121689,
123940,
123941,
136495,
138249,
140268,
198733,
198734,
202886,
202887,
258746,
356746,
434432,
434439,
434466,
457347,
457352,
1287980,
},
["大地爆炸"] = {
42373,
85766,
197688,
383754,
406871,
},
["野熊之形"] = {
42377,
42594,
},
["Throw Skull Event"] = {
42379,
},
["无头骑士的点燃"] = {
42381,
},
["巫毒徽记"] = {
42383,
},
["残忍打击"] = {
42384,
58460,
88188,
88192,
107567,
176152,
198259,
270295,
270986,
276710,
276712,
276717,
276720,
302209,
302211,
317383,
378847,
397014,
451364,
451365,
453788,
453790,
453792,
},
["Alcaz Survey Aura"] = {
42385,
},
["Dan's Steam Tank Form (Self)"] = {
42387,
},
["召唤血色常青藤"] = {
42388,
},
["放置花圈"] = {
42390,
},
["投掷烈酒"] = {
42391,
214117,
283125,
283138,
294902,
294903,
},
["Brewfest - Attack Keg"] = {
42393,
},
["无头骑士的召唤"] = {
42394,
},
["刺裂"] = {
42395,
},
["Headless Horseman Climax - Send Head"] = {
42399,
},
["Headless Horseman Climax - Head Lands"] = {
42400,
},
["Headless Horseman Climax - Return Head"] = {
42401,
},
["奔袭"] = {
42402,
280561,
287562,
300082,
300086,
302639,
302699,
302714,
302718,
350720,
350721,
363743,
364058,
364253,
364425,
},
["Headless Horseman Climax - Body Regen"] = {
42403,
},
["始祖龙卵：召唤始祖龙崽"] = {
42404,
},
["Headless Horseman Climax - Command Return Head"] = {
42405,
},
["匹特洛夫的集束炸弹"] = {
42406,
},
["Brewfest Launch"] = {
42407,
},
["Headless Horseman Climax - Head Stun"] = {
42408,
},
["Headless Horseman Climax - Head Repositions"] = {
42409,
},
["Headless Horseman Climax - Command, Head Repositions"] = {
42410,
},
["布洛格的图腾"] = {
42411,
},
["投掷诱饵"] = {
42412,
272531,
272534,
272548,
451854,
},
["Headless Horseman Climax - Head Visual"] = {
42413,
},
["Brewfest - Create Portable Brewfest Keg"] = {
42414,
},
["Apexis Mob Faction Check"] = {
42415,
},
["召唤石槌之魂"] = {
42421,
},
["召唤曼尼"] = {
42422,
},
["Brewfest - Daily - Relay Race Accept - DND"] = {
42424,
},
["放置石槌战旗"] = {
42425,
},
["Create Netherwhelp's Collar"] = {
42426,
},
["Earth Explosion, rumble visual"] = {
42427,
},
["Headless Horseman Climax - Head Is Dead"] = {
42428,
42566,
},
["Headless Horseman Climax - Body Death"] = {
42429,
},
["Creature - Summon Netherwhelp"] = {
42431,
},
["Headless Horseman Yell Timer"] = {
42432,
},
["燃翼烈焰吐息"] = {
42433,
},
["Brewfest - Stun"] = {
42435,
},
["喝！"] = {
42436,
158535,
158584,
},
["Headless Horseman Climax - Enraged Visual"] = {
42438,
},
["饮酒"] = {
42440,
43154,
43155,
55296,
58952,
91292,
205641,
222930,
228114,
235276,
281705,
},
["复仇港火炮"] = {
42442,
43078,
43079,
},
["掠龙火焰炸弹"] = {
42443,
},
["掠龙者火焰炸弹爆炸"] = {
42444,
},
["Brewfest - Dark Iron Signal"] = {
42448,
},
["掠龙火焰"] = {
42450,
42460,
},
["召唤黑铁矮人攻击者"] = {
42453,
},
["被捕获的图腾"] = {
42454,
},
["Captured Totem Test Credit"] = {
42455,
},
["Summon Blockade Explosion Smoke"] = {
42456,
},
["Blockade Explosion Bunny - Water"] = {
42457,
},
["Blockade Explosion Bunny - Fire"] = {
42458,
},
["Captured Totem Periodic"] = {
42464,
},
["Spirit Visual"] = {
42466,
130982,
},
["Summon Blockade Explosion Fire"] = {
42467,
},
["Break the Blockade: Cannon (Cannonball Fire)"] = {
42468,
},
["Ember Clutch Ancient: Fire"] = {
42469,
},
["Ember Clutch Ancient: Smoke"] = {
42470,
},
["孵化卵"] = {
42471,
43734,
},
["投掷掠龙燃烧弹"] = {
42472,
42473,
42474,
42475,
},
["防护结界"] = {
42478,
42479,
42481,
50161,
},
["Protective Ward Passive"] = {
42480,
},
["软泥怪导能"] = {
42483,
},
["扑灭火焰"] = {
42484,
142023,
258814,
272332,
278366,
417330,
},
["软泥怪导能结束"] = {
42485,
},
["Ooze Channel Credit"] = {
42486,
},
["充能后电击软泥怪"] = {
42489,
},
["已充能！"] = {
42490,
},
["Energized Periodic"] = {
42491,
},
["召唤龙鹰幼崽"] = {
42493,
},
["狂怒咆哮"] = {
42496,
83710,
159479,
159748,
183883,
185350,
200929,
223007,
},
["Brewfest - Dark Iron - Go To New Target"] = {
42498,
},
["L70ETC Earthquake"] = {
42499,
},
["L70ETC Lightning Cloud"] = {
42500,
},
["L70ETC Rain of Fire"] = {
42501,
},
["Shadow Bolt - Copy"] = {
42502,
},
["Headless Horseman Climax - Head: Pause"] = {
42504,
},
["L70ETC Flare Effect"] = {
42505,
},
["L70ETC Call Lightning OLD"] = {
42507,
},
["L70ETC Call Lightning"] = {
42510,
},
["召唤无眠的幽魂"] = {
42511,
},
["Witch Hill Information Credit"] = {
42512,
},
["南瓜之魂"] = {
42514,
},
["加尔之光"] = {
42515,
},
["泽尔弗拉克斯之光"] = {
42517,
},
["Brewfest - Create Complimentary Brewfest Sampler"] = {
42518,
},
["召唤复仇港战士"] = {
42519,
},
["Spirit Drained - Completed"] = {
42520,
},
["点燃除巫火炬"] = {
42521,
},
["Brewfest - Throw Brewfest Mug Bounce"] = {
42522,
},
["低度酒"] = {
42523,
},
["Spore Visual"] = {
42525,
},
["自我传送"] = {
42527,
42529,
44006,
47653,
49665,
79381,
91423,
341927,
},
["Increased Melee Critical 14"] = {
42528,
},
["烈焰之箭"] = {
42530,
42534,
45101,
47026,
48896,
54381,
54897,
55417,
64439,
74944,
82708,
99058,
106972,
106973,
106979,
106992,
111700,
111717,
111761,
120512,
120524,
124028,
124030,
124139,
124140,
124793,
126304,
128913,
131241,
135650,
141785,
146763,
146764,
146765,
147438,
147552,
150997,
150999,
151000,
164793,
164794,
164795,
167230,
167699,
173148,
173149,
173150,
224682,
224683,
224684,
253666,
253667,
254374,
254734,
275789,
1225864,
1225865,
1226280,
1226281,
1226621,
},
["持有美酒节酒杯"] = {
42533,
},
["Brewfest Chick Chucks Mug"] = {
42535,
},
["Brewfest Request Chick Chuck Mug"] = {
42536,
},
["Brewfest Request Chick Chuck Mug Aura"] = {
42537,
},
["警惕"] = {
42539,
100167,
172662,
172705,
193448,
354061,
},
["Zul'aman Disguise Creation"] = {
42540,
},
["Spirit Drain - In Progress"] = {
42542,
},
["黑暗披风"] = {
42546,
},
["Headless Horseman Climax, Body Stage 1"] = {
42547,
},
["Headless Horseman Climax, Body Stage 2"] = {
42548,
},
["Headless Horseman Climax, Body Stage 3"] = {
42549,
},
["Brewfest - Dark Iron - Spawn AoE Small"] = {
42550,
},
["Summon Pumpkin Missile"] = {
42552,
},
["被遗忘者的旗帜"] = {
42554,
},
["Headless Horseman Climax - Body Regen (removed on death)"] = {
42556,
},
["胡里奥之心"] = {
42558,
},
["拥有载具"] = {
42560,
},
["永不熄灭的火炬"] = {
42564,
},
["烈焰壕沟"] = {
42565,
65778,
},
["Incinerate Blue Visual"] = {
42567,
},
["Budd Nedreck - Throw Vial"] = {
42570,
},
["Cosmetic - Blue Flame Patch 1.0"] = {
42571,
},
["Headless Horseman Climax Ghost Visual"] = {
42575,
},
["火炮冲击"] = {
42576,
42578,
44382,
68397,
72207,
93728,
93729,
93731,
93732,
102121,
102227,
102228,
111522,
111569,
113719,
130265,
130583,
146389,
146390,
146738,
149445,
149467,
159135,
168338,
171950,
171952,
173481,
173574,
173575,
175107,
175108,
175110,
175111,
177310,
177311,
178665,
178666,
180080,
180082,
185649,
185658,
188886,
188896,
188898,
230252,
260168,
260695,
263193,
263197,
263198,
263207,
263216,
268971,
272166,
272171,
285207,
295536,
295542,
295552,
295639,
295640,
299946,
299947,
300075,
302035,
302098,
302100,
314660,
314708,
435423,
435442,
435449,
435451,
471926,
472239,
472244,
1292607,
1292608,
1292618,
1292626,
1292628,
},
["能量风暴"] = {
42577,
43983,
},
["喷水"] = {
42581,
42582,
42584,
42835,
47479,
80199,
80208,
96028,
96029,
140814,
189827,
189828,
},
["利爪之怒"] = {
42583,
43149,
43150,
1242090,
},
["Dark Iron Start Attack, Scare Reveler"] = {
42585,
},
["Cosmetic - Blue Flame Patch 2.0"] = {
42586,
},
["骑士顺劈"] = {
42587,
},
["凯蕾的玫瑰"] = {
42588,
},
["血色残阳"] = {
42589,
},
["坠星石"] = {
42590,
},
["刀锋之石"] = {
42591,
},
["琥珀之血"] = {
42592,
},
["永恒之钻"] = {
42593,
},
["南瓜娃娃"] = {
42596,
42609,
},
["宠物钻地"] = {
42598,
},
["Headless Horseman Climax, Head: Periodic"] = {
42603,
},
["Cosmetic - Blue Fireball to Random Target"] = {
42604,
},
["Dark Iron Stop Attack, Normal Reveler"] = {
42605,
},
["雄鹰之形"] = {
42606,
},
["山猫之形"] = {
42607,
},
["龙鹰之形"] = {
42608,
},
["Cosmetic - Blue Flame Patch 0.2"] = {
42610,
},
["小块棱光碎片"] = {
42615,
},
["Vertex Color Lt. Blue"] = {
42617,
},
["召唤冰元素"] = {
42618,
},
["Mission: Eternal Flame: Bunny 01 Kill Credit"] = {
42632,
},
["Mission: Eternal Flame: Bunny 02 Kill Credit"] = {
42633,
},
["Mission: Eternal Flame: Bunny 03 Kill Credit"] = {
42634,
},
["Mission: Eternal Flame: Bunny 04 Kill Credit"] = {
42635,
},
["Headless Horseman - Conflagrate, Periodic Aura"] = {
42637,
},
["Headless Horseman - Conflagrate Target Test"] = {
42638,
},
["纳特·帕格的鱼肉酱"] = {
42644,
},
["Brewfest - Dark Iron - Marching"] = {
42647,
},
["亡者大军"] = {
42650,
42651,
45486,
45487,
45493,
45494,
49099,
49100,
61382,
61383,
67761,
67762,
183990,
183992,
183995,
205491,
221180,
233112,
245162,
280312,
280313,
280440,
280447,
357890,
357891,
362862,
391802,
418189,
1263406,
1263477,
1263478,
1263480,
1263481,
1276821,
1276823,
1276927,
},
["Broomstick Transformation"] = {
42652,
},
["Cosmetic - Budd Nedreck - Throw Vial Rebound"] = {
42654,
},
["Brewfest - Dark Iron - Report Death"] = {
42655,
},
["Cosmetic - Zul'Jin Essence Spawn-in"] = {
42656,
},
["Cosmetic - Zul'Jin Event - Blue Smoke Flare"] = {
42657,
},
["猛烈攻击！"] = {
42658,
},
["Cosmetic - Zul'Jin Essence"] = {
42659,
},
["Gavis Greyshield Credit"] = {
42660,
},
["怒钢护肩"] = {
42662,
},
["召唤黑铁矮人凿岩机"] = {
42665,
},
["The Shadow Vault: See Vaelen's Invisibility"] = {
42666,
},
["飞行扫帚"] = {
42667,
42673,
},
["迅捷飞行扫帚"] = {
42668,
42679,
},
["冲撞"] = {
42669,
51334,
53318,
54458,
59110,
59346,
59706,
61070,
120738,
133160,
152998,
154670,
182877,
183156,
188895,
191534,
195694,
196215,
197677,
197689,
197695,
206547,
212554,
212555,
212556,
212557,
214707,
218967,
},
["更换修理过的潜水设备"] = {
42670,
},
["Holiday - Brewfest - Dark Iron Knockback Target Test"] = {
42674,
},
["Holiday - Brewfest - Dark Iron Knockback Aura"] = {
42676,
},
["Headless Horseman Attack - Victory Event"] = {
42682,
},
["精金武器链"] = {
42687,
42688,
},
["奥格瑞拉的和平"] = {
42691,
},
["Cosmetic - Zul'Aman Climax - Skull Missile"] = {
42694,
},
["Holiday - Brewfest - Dark Iron Knock-down Power-up"] = {
42695,
},
["酒仙"] = {
42696,
198921,
223240,
},
["Danger! Explosive!: Ore Trap"] = {
42697,
},
["衰老"] = {
42702,
59397,
256890,
256895,
320613,
320615,
1257666,
1257680,
1257707,
},
["斯迪尔林的安全雷管"] = {
42703,
},
["天灾复活"] = {
42704,
42857,
42862,
42863,
},
["Cosmetic - Tiny Blue Fireball to Random Loc"] = {
42706,
},
["燃烧弹"] = {
42707,
66313,
66317,
66318,
66320,
153981,
172771,
172802,
176281,
176902,
256798,
},
["惊愕怒吼"] = {
42708,
59708,
185728,
256661,
454905,
},
["Cosmetic - Blue Flame Patch 0.5"] = {
42709,
},
["传送：尘泥沼泽到暴风城"] = {
42710,
},
["传送门：暴风城到尘泥沼泽"] = {
42711,
},
["Summon Dark Iron Mug Power-Up"] = {
42712,
},
["Brewfest Request Chick Chuck Power-Up"] = {
42713,
},
["召唤冰霜之墓"] = {
42714,
},
["Brewfest Chick Chuck Power-Up"] = {
42715,
},
["Self Root Forever (No Visual)"] = {
42716,
},
["潜水设备"] = {
42717,
},
["Cosmetic - Zul'Aman Quest - Zul'jin Spirit Beam"] = {
42720,
},
["Send Them Packing: On Successful Dummy Spell Kill Credit"] = {
42721,
},
["修改过的传单"] = {
42725,
},
["Cosmetic - Immolation (Whole Body)"] = {
42726,
},
["恐怖咆哮"] = {
42728,
42729,
43249,
59734,
61485,
137458,
140673,
163771,
232331,
257275,
321104,
325549,
341886,
341887,
390115,
425035,
456835,
1222247,
1305775,
},
["悲哀攻击"] = {
42730,
42739,
59735,
59736,
},
["阴影徘徊者胸甲"] = {
42731,
},
["传单A"] = {
42733,
},
["尼约德的保护符文"] = {
42740,
59616,
},
["激动"] = {
42741,
54174,
54175,
100322,
155665,
},
["Cosmetic - Zul'Aman - Budd - Spirit Particles"] = {
42744,
},
["压碎护甲"] = {
42747,
63355,
64002,
76703,
121185,
196194,
277307,
357107,
357370,
},
["暗影利斧"] = {
42748,
42751,
59720,
},
["地精杂烩煲"] = {
42753,
},
["Create Pumpkin Treats"] = {
42754,
},
["地精杂烩"] = {
42755,
42760,
},
["Razael Kill Credit"] = {
42756,
},
["Headless Horseman - Force Cast - Create Pumpkin Treats"] = {
42757,
},
["Brewfest - Dark Iron Attack - Keg Marker"] = {
42761,
},
["制造地精杂烩"] = {
42762,
},
["钓鱼椅"] = {
42766,
},
["吃掉它们！"] = {
42767,
},
["释放天灾猎犬"] = {
42769,
},
["Headless Horseman - Create Pumpkin Treats Aura"] = {
42774,
},
["Create Pumpkin Treats (stackable)"] = {
42775,
},
["幽灵虎"] = {
42776,
},
["迅捷幽灵虎"] = {
42777,
},
["迎面痛击"] = {
42780,
54468,
57845,
59606,
},
["Upper Deck - 幽灵虎坐骑"] = {
42781,
},
["放狗！"] = {
42782,
100778,
319003,
319007,
},
["Plaguehound Dummy"] = {
42785,
},
["伊米隆的回声"] = {
42786,
43466,
},
["喂食天灾犬"] = {
42788,
},
["Ping Master"] = {
42789,
43393,
44159,
},
["迷惑瘟疫犬"] = {
42790,
},
["丢下旗帜"] = {
42792,
},
["点燃尸体"] = {
42793,
45667,
51276,
169811,
194065,
194067,
194068,
194069,
244037,
},
["Holiday - Brewfest - Random Mug Fling"] = {
42794,
},
["因格瓦尔假死"] = {
42795,
},
["因格瓦尔变形"] = {
42796,
},
["Brewfest - Dark Iron - Get Active Number"] = {
42797,
},
["Brewfest - Dark Iron - Get Active Number Aura"] = {
42798,
},
["Lyana Kill Credit"] = {
42799,
},
["召唤蛆虫"] = {
42800,
311799,
312236,
312240,
313134,
},
["伊利达雷印记"] = {
42801,
},
["Queen Angerboda's On Reaction 2 Beam"] = {
42808,
},
["Queen Angerboda Soul Absorption"] = {
42809,
},
["Necrolord Cosmetic Purple Glow"] = {
42810,
},
["传送他人"] = {
42811,
},
["蓝色塞拉摩烟花"] = {
42813,
},
["黄色塞拉摩焰火"] = {
42815,
},
["紫色塞拉摩烟花"] = {
42816,
},
["唤龙者的号角"] = {
42817,
},
["Headless Horseman - Wisp Flight Port"] = {
42818,
},
["Headless Horseman - Wisp Flight Missile"] = {
42821,
},
["打开亚勒伯龙牢笼"] = {
42822,
},
["Headless Horseman - Wisp Invis"] = {
42823,
},
["Result: Shrink"] = {
42824,
},
["Cannon Prep"] = {
42826,
},
["结果：分裂"] = {
42827,
},
["Result: Grow and Explode"] = {
42828,
},
["Result: Grow"] = {
42830,
},
["Result: Shrink and Extinguish"] = {
42831,
},
["打开大型亚勒伯龙牢笼"] = {
42836,
},
["Spirit Totem (Fire)"] = {
42837,
},
["Spirit Totem (Water)"] = {
42838,
},
["Headless Horseman - Wisp Port to Horseman"] = {
42839,
},
["Dragonflayer Aggro"] = {
42864,
42865,
},
["开火"] = {
42868,
116413,
142950,
},
["投掷掠龙鱼叉"] = {
42870,
},
["Cosmetic - Drink Tankard"] = {
42871,
},
["Headless Horseman Climax - Summoning Rhyme"] = {
42878,
},
["Headless Horseman Climax - Summoning Rhyme Aura"] = {
42879,
},
["Cosmetic - Combat Attack 1H"] = {
42880,
44078,
1266199,
},
["Valgarde Broadcast 001"] = {
42881,
},
["Valgarde Broadcast 002"] = {
42882,
},
["Valgarde Broadcast 003"] = {
42883,
},
["Valgarde Broadcast 004"] = {
42884,
},
["Valgarde Broadcast 004-1"] = {
42885,
},
["Valgarde Broadcast 004-2"] = {
42886,
},
["Valgarde Broadcast 004-3"] = {
42887,
},
["Valgarde Broadcast 004-4"] = {
42888,
},
["Cosmetic - Combat Attack 2H"] = {
42889,
},
["Cosmetic - Combat Knockdown Foe"] = {
42895,
},
["Cosmetic - Combat Whirlwind"] = {
42901,
},
["Cosmetic - Combat Attack Offhand"] = {
42902,
},
["Cosmetic - Combat Special Attack 1H"] = {
42903,
44079,
88124,
},
["Cosmetic - Combat Special Attack 2H (Whirlwind SFX)"] = {
42904,
},
["时间扭曲射击"] = {
42905,
},
["Cosmetic - Combat Shield Block"] = {
42906,
},
["Cosmetic - Combat Shield Bash"] = {
42907,
},
["Cosmetic - Combat Kick"] = {
42908,
80930,
124287,
},
["Headless Horseman Climax - Summoning Rhyme, Shake, Medium"] = {
42909,
},
["Headless Horseman Climax - Summoning Rhyme, Shake, Small"] = {
42910,
},
["召唤女妖"] = {
42912,
397479,
397480,
421088,
421089,
421091,
421092,
421093,
421094,
},
["加速！"] = {
42924,
75275,
267404,
},
["普通山羊"] = {
42936,
},
["Valgarde Broadcast Blocker"] = {
42948,
},
["传送至紫罗兰哨站"] = {
42953,
},
["造餐术"] = {
42955,
42956,
43988,
74625,
92727,
92739,
92799,
92802,
92805,
92822,
92826,
116130,
116136,
167141,
167143,
176351,
190336,
236768,
428908,
},
["Cosmetic - Combat Knockdown Self"] = {
42963,
79304,
1244554,
},
["腹痛"] = {
42966,
43049,
217869,
217870,
},
["火焰爆炸"] = {
42967,
171029,
},
["拔出掠龙鱼叉"] = {
42968,
},
["爆炸消褪"] = {
42969,
},
["Headless Horseman - Burning (Cosmetic)"] = {
42971,
},
["打开掠龙牢笼"] = {
42981,
},
["Vampire Prince Teleport"] = {
42982,
},
["召唤瓦加德战士"] = {
42984,
},
["赛羊 - 快走"] = {
42992,
},
["赛羊 - 慢跑"] = {
42993,
},
["赛羊 - 疾跑"] = {
42994,
},
["Valgarde Prisoner Free"] = {
43006,
},
["Despawn Self"] = {
43014,
168169,
168649,
414068,
},
["召唤瓦加德法师"] = {
43028,
},
["召唤瓦加德牧师"] = {
43030,
},
["召唤瓦加德圣骑士"] = {
43032,
},
["黑暗寒冰箭"] = {
43033,
},
["Headless Horseman - Wisp Escape Missile"] = {
43034,
},
["黑暗寒冰箭 - 冰霜"] = {
43035,
},
["使用弯刀"] = {
43036,
},
["Gruesome, But Necessary: Kill Credit"] = {
43037,
},
["西部卫戍令牌"] = {
43042,
},
["侏儒火焰炮台"] = {
43050,
},
["望远镜"] = {
43051,
80676,
80681,
83847,
104945,
130432,
133716,
141528,
146005,
146903,
146909,
146910,
146911,
146912,
146913,
147230,
147381,
155411,
156009,
156011,
159494,
172660,
202133,
220252,
262636,
268438,
275706,
277884,
288062,
372457,
396292,
401431,
401432,
401536,
},
["赛羊疲惫"] = {
43052,
},
["Vampire Soul Expel"] = {
43053,
},
["Vampire Soul Expel Channel"] = {
43054,
},
["Vampire Soul Retrieve"] = {
43055,
},
["Vampire Soul Retrieve Channel"] = {
43056,
},
["Burn Skorn, Burn!: NW Kill Credit"] = {
43058,
},
["Gruesome, But Necessary: Vrykul On Dismember"] = {
43059,
},
["鹰眼"] = {
43060,
49546,
270143,
282133,
303372,
323554,
362738,
376185,
},
["Burn Skorn, Burn!: NE Kill Credit"] = {
43061,
},
["Burn Skorn, Burn!: SW Kill Credit"] = {
43063,
},
["Eyes of the Eagle: Player Force Cast"] = {
43064,
},
["Burn Skorn, Burn!: Barracks Kill Credit"] = {
43065,
},
["Towers of Certain Doom: NW Kill Credit"] = {
43067,
},
["Sergeant's Flare Effect"] = {
43068,
},
["Towers of Certain Doom: Skorn Cannonfire"] = {
43069,
},
["Val'kyr Invisibility Type 1"] = {
43070,
},
["Val'kyr Invisibility Type 1 (Detect)"] = {
43071,
},
["Towers of Certain Doom: Tower Caster Instakill"] = {
43072,
},
["酒杯目标练习"] = {
43073,
43126,
},
["前往飞行者"] = {
43074,
},
["瓦格里的裁决"] = {
43075,
},
["标记火炮"] = {
43076,
},
["Towers of Certain Doom: E Kill Credit"] = {
43077,
},
["Quest - Howling Fjord - Guide Our Sights - FX Master"] = {
43080,
},
["Random Circumference Point Cannon Part 01"] = {
43081,
},
["Random Circumference Point Cannon Part 02"] = {
43082,
},
["借来的望远镜"] = {
43084,
43103,
},
["Cosmetic - Ready Spell Directed State (Frost)"] = {
43085,
},
["Towers of Certain Doom: SW Kill Credit"] = {
43086,
},
["Towers of Certain Doom: SE Kill Credit"] = {
43087,
},
["维库升华卷轴"] = {
43089,
},
["Force Cast Blessed Vial Cleanup DND"] = {
43090,
},
["Stop the Ascension!: Summon Halfdan's Soul"] = {
43091,
},
["Stop the Ascension!: Halfdan's Soul Destruction"] = {
43092,
},
["重伤投掷"] = {
43093,
},
["Valgarde Prisoner Credit"] = {
43094,
},
["麻痹蔓延"] = {
43095,
},
["召唤所有人"] = {
43096,
43097,
},
["传送到中央"] = {
43098,
156806,
303291,
411860,
},
["Headless Horseman Climax - Command, Head Requests Body"] = {
43101,
},
["冬蹄徽章"] = {
43102,
},
["Headless Horseman Climax - Body Regen (confuse only - removed on death)"] = {
43105,
},
["Brave's Flare Effect"] = {
43106,
},
["碎骨"] = {
43108,
50047,
170650,
170652,
170658,
171799,
229101,
345128,
429639,
458480,
},
["召唤幽灵狼"] = {
43110,
147071,
147794,
154438,
159533,
},
["Headless Horseman Climax - Command, Body Tells Body to Move"] = {
43111,
},
["火墙"] = {
43113,
43114,
76223,
91328,
91329,
91337,
91397,
91398,
99243,
123961,
123965,
123966,
128517,
128518,
128540,
128541,
128542,
128543,
132661,
132662,
132663,
132664,
132665,
132666,
391614,
404083,
421944,
463487,
463488,
463489,
463490,
463492,
},
["天灾药剂瓶"] = {
43115,
},
["无头骑士的旋风斩"] = {
43116,
},
["无头骑士的旋风"] = {
43118,
},
["旋羽"] = {
43120,
97835,
},
["暴风"] = {
43121,
376726,
376728,
376729,
376730,
376732,
1288864,
1288869,
1288873,
1288874,
1288885,
1289754,
1289755,
1289756,
1289758,
1289761,
1310720,
1311805,
1311808,
},
["Operation: Skornful Wrath: Create Insignia"] = {
43122,
},
["Skorn Must Fall!: Create Token"] = {
43123,
},
["迅猛龙冲锋"] = {
43128,
},
["Headless Horseman - Speaks"] = {
43129,
},
["蔓延之藤"] = {
43130,
},
["纠缠之藤"] = {
43131,
278180,
278181,
358170,
358171,
},
["毒药爆发"] = {
43132,
297477,
391539,
391611,
391617,
446700,
458814,
1221714,
},
["衰弱毒药"] = {
43133,
118316,
182717,
182720,
261921,
326092,
353107,
391833,
},
["孵化小蜘蛛"] = {
43134,
},
["冒泡的软泥怪"] = {
43135,
427449,
427559,
},
["Test at Sea Taxi"] = {
43136,
},
["击杀"] = {
43137,
},
["North Fleet Reservist Kill Credit"] = {
43138,
},
["溺水"] = {
43141,
64462,
66419,
68730,
89662,
117509,
235866,
241362,
264427,
428171,
},
["哈尔拉兹变形"] = {
43143,
43145,
43271,
43272,
43293,
43311,
43615,
},
["孵化所有卵"] = {
43144,
},
["Eyes of the Eagle: Send Event to Talonshrike"] = {
43146,
},
["Feather Visual"] = {
43147,
},
["Headless Horseman - Fire Size BIG"] = {
43148,
},
["通灵领主：紫色射线"] = {
43151,
},
["山猫冲锋"] = {
43152,
43153,
120699,
},
["美酒节酒桶守卫者"] = {
43156,
},
["提灵哈斯特的罐子"] = {
43157,
},
["持有打靶步枪"] = {
43158,
},
["灵魂灌注"] = {
43159,
162028,
167752,
167770,
171378,
225934,
234141,
317103,
317104,
325665,
329184,
339232,
339243,
339244,
339281,
345805,
345806,
345807,
348407,
348412,
348413,
348414,
348415,
},
["Green Eggs and Whelps: Summon Plagued Proto-Whelp"] = {
43160,
},
["Spirit Particles (green - Chest)"] = {
43161,
},
["Poison Elemental Impact Visual"] = {
43166,
},
["美酒节酒桶守卫者的救赎"] = {
43168,
},
["掠龙之力"] = {
43170,
43171,
},
["提灵哈斯特的疫病肉块"] = {
43172,
},
["Draconis Gastritis: Kill Credit"] = {
43174,
},
["Draconis Gastritis: Script Effect to Master"] = {
43175,
},
["肚子痛"] = {
43176,
87352,
346115,
1290109,
},
["Draconis Gastritis: Proto-Drake Vomit Effect"] = {
43177,
},
["放置被遗忘者的旗帜"] = {
43178,
},
["饮水"] = {
43182,
43183,
46755,
52911,
57073,
64356,
104270,
160599,
175787,
461072,
1216439,
1232924,
1269918,
1269919,
1277461,
1286536,
1290929,
1291791,
1291831,
1291949,
1291950,
1291951,
1291952,
1291953,
1291954,
1291955,
1300125,
1303338,
},
["Headless Horseman - Burning (Cosmetic), Base"] = {
43184,
},
["测试号角"] = {
43189,
},
["打开沃鲁夫的牢笼"] = {
43190,
},
["Ulf Credit"] = {
43191,
},
["Oric Credit"] = {
43192,
},
["Gunnar Credit"] = {
43193,
},
["闪耀之光"] = {
43202,
43203,
43235,
67247,
67254,
182104,
321136,
327510,
413403,
442168,
},
["Brewfest Keg Keeper Redemption (Force)"] = {
43206,
},
["烈焰旋风"] = {
43208,
43213,
44090,
198607,
198608,
221634,
221659,
},
["放置羊肉"] = {
43209,
},
["打靶步枪"] = {
43210,
43211,
},
["合成羊肉"] = {
43214,
},
["Ares Invisibility"] = {
43221,
43222,
43229,
},
["强效王者祝福"] = {
43223,
},
["圣光的仆从"] = {
43227,
},
["Guided by the Oathbound QC"] = {
43228,
},
["Servitor Aggro Aura"] = {
43230,
43231,
},
["召唤天灾猎犬"] = {
43232,
},
["点燃建筑物"] = {
43233,
},
["召唤徘徊的座狼"] = {
43237,
},
["Despawn Trapped Creature"] = {
43239,
},
["Mass Dispel - Cosmetic"] = {
43241,
},
["灼热急速"] = {
43242,
},
["Headless Horseman - Create Water Bucket, Barrel Splash"] = {
43244,
},
["Zul'Aman - Crate Burst"] = {
43255,
},
["山猫乱舞"] = {
43256,
43257,
43290,
97922,
},
["Cosmetic - Zul'Aman - Dust Cloud"] = {
43258,
},
["Brewfest  - Barker Bunny 1"] = {
43259,
},
["Brewfest  - Barker Bunny 2"] = {
43260,
},
["Brewfest  - Barker Bunny 3"] = {
43261,
},
["Brewfest  - Barker Bunny 4"] = {
43262,
},
["食尸鬼嘲讽"] = {
43263,
},
["Periodic Taunt"] = {
43264,
},
["Gjalerbron Warrior: Mount Speed 100%"] = {
43266,
},
["召唤石巨人"] = {
43269,
},
["石巨人之缚"] = {
43270,
},
["解散熊坐骑"] = {
43274,
},
["召唤裂木寡妇蛛幼体"] = {
43275,
},
["召唤暗爪蝙蝠"] = {
43276,
},
["召唤血齿座狼"] = {
43277,
},
["召唤亚勒伯龙符文法师"] = {
43278,
},
["召唤亚勒伯龙沉睡卫士"] = {
43279,
},
["召唤亚勒伯龙战士"] = {
43280,
},
["召唤腐烂的丧尸"] = {
43281,
},
["召唤蔑冬狂暴者"] = {
43282,
},
["召唤蔑冬伐木工"] = {
43283,
},
["召唤蔑冬部族成员"] = {
43284,
},
["召唤蔑冬预言者"] = {
43285,
},
["使用葛瑞克的骨锯"] = {
43286,
},
["Rivenwood Captives: Player On Quest"] = {
43287,
},
["Rivenwood Captives: Player Not On Quest"] = {
43288,
},
["召唤被营救的雾语哨兵"] = {
43289,
},
["投掷酒瓶"] = {
43291,
},
["激动狂乱"] = {
43292,
},
["Fallen Combatant Credit"] = {
43297,
},
["命中！"] = {
43300,
62173,
65591,
132219,
},
["Headless Horseman Climax - Heal Body"] = {
43306,
},
["Scare the Guano Out of Them!: Summon Darkclaw Guano"] = {
43307,
},
["寻找渔点"] = {
43308,
1306122,
},
["赛羊等级 - 中立"] = {
43310,
},
["Elemental Prison (Cosmetic)"] = {
43312,
},
["目标指示器"] = {
43313,
285800,
285801,
286098,
286099,
1215672,
},
["Scare the Guano Out of Them!: Firecracker Visual"] = {
43314,
},
["侮辱维库人"] = {
43315,
},
["Windwarden Channeling"] = {
43320,
},
["Human Child's Laughter"] = {
43321,
},
["Set Malacrass Adds"] = {
43322,
},
["Human Child's Crying"] = {
43323,
},
["Orc Child's Laughter"] = {
43324,
},
["沃鲁夫的鱼叉"] = {
43325,
48282,
},
["掉落古代密码表"] = {
43326,
},
["Cosmetic - Stun"] = {
43328,
},
["召唤元素之魂"] = {
43329,
},
["召唤灵魂目标"] = {
43331,
},
["疲惫的赛羊"] = {
43332,
},
["发射药剂"] = {
43333,
44005,
72205,
194430,
341775,
},
["瓦格里监督者的裁决"] = {
43334,
},
["鲁莉尔蕾的坠饰"] = {
43340,
49624,
},
["Fjord Sprite Redemption Credit"] = {
43341,
},
["糖果之雨"] = {
43344,
},
["[DND] Brewfest - Quest - Speed Bunny Green"] = {
43345,
},
["[DND] Brewfest - Quest - Speed Bunny Yellow"] = {
43346,
},
["[DND] Brewfest - Quest - Speed Bunny Red"] = {
43347,
},
["净化灵魂"] = {
43351,
51886,
66056,
77130,
82341,
103550,
158278,
158282,
158520,
173153,
210263,
210266,
234893,
258121,
262350,
267598,
426213,
440012,
},
["魔化寒冰核心"] = {
43354,
},
["Vertex Color Grey"] = {
43355,
77131,
},
["野性横扫"] = {
43357,
191153,
202045,
440143,
},
["野兽的召唤"] = {
43359,
},
["驯服"] = {
43361,
341841,
},
["尺子"] = {
43363,
},
["The Cleansing: Shrine Cast"] = {
43365,
},
["Vrykul Custom Spell Animation"] = {
43366,
43367,
},
["Rope Beam"] = {
43368,
43785,
43834,
46674,
66206,
70153,
96190,
155760,
163315,
163610,
163611,
172527,
172528,
172551,
226884,
228846,
},
["座狼伪装"] = {
43369,
},
["戈斯的奚落"] = {
43370,
},
["Bjorn Kill Credit"] = {
43371,
},
["装满容器"] = {
43373,
43973,
},
["混合液体"] = {
43374,
43972,
},
["混合维库人液体"] = {
43375,
},
["失败的混合液"] = {
43376,
43378,
43970,
},
["成功的混合物"] = {
43377,
},
["The Cleansing: Create Worg Disguise"] = {
43379,
},
["Mission: Pack Retrieval: Create Apothecary's Pack"] = {
43380,
},
["药剂喷雾"] = {
43381,
},
["灵魂之箭"] = {
43382,
43383,
118530,
121224,
136509,
139004,
139005,
140288,
140289,
151253,
154450,
182473,
182498,
245384,
245385,
259128,
260698,
260699,
264024,
294453,
322767,
323057,
326319,
329322,
341084,
357086,
417310,
426596,
1216135,
1239732,
1247403,
1247404,
1270408,
1294971,
1294972,
1299464,
1299465,
1311494,
1314108,
},
["Spray Credit"] = {
43384,
},
["Plagued Vrykul Dummy"] = {
43385,
},
["贝比的特殊混合剂"] = {
43386,
},
["召唤北方鲶鱼"] = {
43387,
},
["召唤被遗忘者间谍"] = {
43389,
},
["召唤凯德米尔螃蟹"] = {
43390,
},
["组装憎恶"] = {
43392,
},
["目标隐形"] = {
43396,
45720,
},
["目标侦测隐形"] = {
43398,
45725,
},
["Plagued Vrykul Force Credit"] = {
43399,
},
["Plagued Vrykul Explode Credit"] = {
43400,
},
["Cosmetic - Blood Explosion Green - Large"] = {
43401,
},
["岩锤的精确炸弹"] = {
43403,
},
["Mission: Plague This!: Orehammer's Precision Bombs Dummy"] = {
43404,
},
["闲聊NPC外观 - 血精灵女性，万圣节"] = {
43405,
},
["闲聊NPC外观 - 血精灵男性，万圣节"] = {
43406,
},
["砍劈"] = {
43410,
224667,
260716,
260717,
279039,
284232,
321874,
332836,
429910,
},
["射击场！"] = {
43411,
43469,
43470,
43471,
},
["Cosmetic - Explosive Charge w AOE Knockback"] = {
43418,
},
["Mission: Plague This!: Kill Credit"] = {
43419,
},
["末日灾祸"] = {
43439,
},
["完成教学射击"] = {
43445,
},
["爆炸陷阱效果"] = {
43446,
},
["毒蛇陷阱"] = {
43449,
43485,
45145,
57879,
80004,
80007,
128952,
128960,
},
["Brewfest - apple trap - friendly DND"] = {
43450,
},
["Cosmetic - Small White Smoke Flare"] = {
43452,
},
["符文结界"] = {
43453,
261266,
},
["压制重击"] = {
43456,
},
["能量之球"] = {
43457,
137057,
137212,
},
["龙颅村的秘密"] = {
43458,
},
["Rag Doll Visual"] = {
43463,
},
["Cosmetic - White Smoke"] = {
43467,
94423,
122100,
},
["尼弗莱瓦的秘密"] = {
43468,
},
["完成简单射击"] = {
43472,
},
["完成中等难度射击"] = {
43473,
},
["完成高难度射击"] = {
43474,
},
["完成奥特兰克山谷日常任务"] = {
43475,
69160,
69501,
},
["完成风暴之眼日常任务"] = {
43477,
69156,
},
["完成战歌峡谷日常任务"] = {
43483,
69158,
69496,
69497,
69498,
},
["完成阿拉希盆地日常任务"] = {
43484,
69153,
69499,
69500,
},
["召唤阿曼尼战士"] = {
43486,
},
["召唤阿曼尼雄鹰"] = {
43487,
},
["巫妖王之怒"] = {
43488,
50156,
60536,
},
["巫妖王之握"] = {
43489,
},
["制造符文之书"] = {
43490,
},
["Brewfest - apple trap - Unfriendly DND"] = {
43492,
},
["稳固水玉"] = {
43493,
},
["传送到祖阿曼"] = {
43495,
44985,
},
["传送至幽暗城地精飞艇塔"] = {
43496,
},
["传送到奥伯丁"] = {
43497,
},
["Alterac Valley OnDeath Proc Aura"] = {
43504,
},
["天灾荒芜"] = {
43505,
43506,
},
["腐蚀魔法"] = {
43507,
43508,
330913,
330920,
331001,
331058,
332140,
335509,
335511,
335536,
},
["火焰之球"] = {
43509,
43510,
48246,
284055,
284335,
},
["Force Dismiss Plaguehound"] = {
43511,
},
["Cosmetic - Ashli's Fireball"] = {
43515,
},
["Cosmetic - Ashli's Fireball 01"] = {
43520,
},
["制造黑暗符印"] = {
43521,
},
["Cosmetic - Ashli's Fireball 02"] = {
43525,
},
["Murdis Channel"] = {
43531,
},
["Brewfest - Daily - Relay Race - Force - Summon Ram"] = {
43533,
},
["雇工"] = {
43534,
},
["Relay Race - Delivered Package - DND"] = {
43535,
},
["唤醒孢子"] = {
43539,
},
["Cosmetic - Pillar of Fire"] = {
43541,
},
["投掷冰块"] = {
43543,
51511,
51590,
56099,
},
["符文宝珠"] = {
43546,
},
["铜质重剑"] = {
43549,
},
["Cosmetic - Zul'Aman - Jar Explosion"] = {
43552,
},
["召唤藤蔓"] = {
43554,
43555,
69878,
154810,
236126,
236127,
371129,
},
["坟墓诅咒"] = {
43556,
},
["亚勒伯龙之怒"] = {
43560,
},
["Summon Dark Iron Mole Machine"] = {
43561,
},
["Mole Machine Spawn"] = {
43563,
267935,
},
["Captive Stone Giant Kill Credit"] = {
43564,
},
["命令符文"] = {
43565,
49859,
},
["召唤被奴役的石巨人"] = {
43566,
},
["Trigger Giant Summon"] = {
43567,
},
["Frost State"] = {
43570,
},
["Send Them Packing: On /Raise Emote Dummy to Player"] = {
43572,
},
["致命毒药"] = {
43580,
43581,
56145,
56149,
59479,
59482,
63755,
63756,
72329,
},
["Disarm Duration Reduction"] = {
43588,
},
["真空"] = {
43589,
},
["心灵哀嚎"] = {
43590,
420027,
420030,
},
["冰冷凝视"] = {
43593,
43594,
43613,
},
["强风冲击"] = {
43620,
77500,
85480,
85483,
86193,
87923,
89972,
93106,
115418,
124966,
124981,
127947,
131534,
138698,
164888,
173906,
251333,
251335,
370141,
370144,
371565,
392318,
393804,
396802,
397329,
436180,
443345,
471594,
1255922,
1255923,
1255925,
1255926,
},
["静电瓦解"] = {
43622,
44008,
61911,
61912,
63494,
63495,
1275864,
},
["闲聊NPC外观 - 德莱尼女性，万圣节"] = {
43623,
},
["闲聊NPC外观 - 德莱尼男性，万圣节"] = {
43625,
},
["闲聊NPC外观 - 矮人女性，万圣节"] = {
43626,
},
["闲聊NPC外观 - 矮人男性，万圣节"] = {
43627,
},
["闲聊NPC外观 - 侏儒女性，万圣节"] = {
43628,
},
["闲聊NPC外观 - 侏儒男性，万圣节"] = {
43629,
},
["闲聊NPC外观 - 地精女性，万圣节"] = {
43630,
},
["闲聊NPC外观 - 地精男性，万圣节"] = {
43631,
},
["闲聊NPC外观 - 人类女性，万圣节"] = {
43632,
},
["闲聊NPC外观 - 人类男性，万圣节"] = {
43633,
},
["闲聊NPC外观 - 暗夜精灵女性，万圣节"] = {
43634,
},
["闲聊NPC外观 - 暗夜精灵男性，万圣节"] = {
43635,
},
["闲聊NPC外观 - 兽人女性，万圣节"] = {
43636,
},
["闲聊NPC外观 - 兽人男性，万圣节"] = {
43637,
},
["闲聊NPC外观 - 牛头人女性，万圣节"] = {
43638,
},
["闲聊NPC外观 - 牛头人男性，万圣节"] = {
43639,
},
["闲聊NPC外观 - 巨魔女性，万圣节"] = {
43640,
},
["闲聊NPC外观 - 巨魔男性，万圣节"] = {
43641,
},
["闲聊NPC外观 - 亡灵女性，万圣节"] = {
43642,
},
["闲聊NPC外观 - 亡灵男性，万圣节"] = {
43643,
},
["Cosmetic - Spear Throw"] = {
43647,
},
["电能风暴"] = {
43648,
43657,
44007,
137300,
137301,
162653,
162657,
162663,
212867,
212872,
212877,
212884,
212885,
384620,
384628,
384644,
394974,
1216443,
1216446,
1225207,
1262566,
1275868,
1286001,
},
["电荷过载电弧"] = {
43652,
},
["电弧"] = {
43653,
43654,
43655,
43656,
43659,
52921,
52924,
63749,
115025,
115026,
185973,
195109,
218532,
227269,
227270,
229430,
235762,
251524,
251525,
255586,
255773,
255810,
261792,
263607,
264135,
264138,
264151,
264162,
264163,
267792,
278465,
459358,
1297778,
1297790,
1305810,
},
["Electrical Overload Graphic Pulse"] = {
43658,
},
["Brewfest - Throw Keg - DND"] = {
43660,
},
["Brewfest - Throw Keg - Player - DND"] = {
43662,
},
["Brewfest - Daily - Relay Race - Player - Turn In - DND"] = {
43663,
},
["邪恶烙印"] = {
43664,
},
["关闭符文"] = {
43666,
235052,
278035,
402881,
},
["Holiday - Brewfest - Dark Iron - Get Region - Spawn"] = {
43668,
},
["Holiday - Brewfest - Dark Iron - Get Region - Is ORG"] = {
43669,
},
["Holiday - Brewfest - Dark Iron - Get Region - Is IF"] = {
43670,
},
["乘坐载具"] = {
43671,
47020,
48754,
52391,
56687,
57053,
57346,
61421,
61791,
69063,
69342,
70429,
70510,
70640,
106287,
114046,
119940,
120059,
121302,
127740,
127827,
130210,
130811,
132618,
134145,
137253,
144706,
144707,
144781,
148764,
149494,
},
["精金制箭器"] = {
43676,
},
["懒散"] = {
43680,
95784,
},
["消极"] = {
43681,
94028,
219004,
267775,
},
["Alpha Worg: On Quest Accept Force Cast"] = {
43682,
},
["Non-Heroic Image Channel"] = {
43685,
},
["Quest - Dismiss Plaguehound"] = {
43687,
},
["阿曼尼战熊"] = {
43688,
55293,
},
["+20% 命中率"] = {
43689,
},
["军刀痛击"] = {
43690,
},
["Heroic Image Channel"] = {
43691,
49515,
49517,
49519,
49524,
49525,
},
["比较符文"] = {
43692,
},
["Image of Megalith Kill Credit"] = {
43693,
},
["驾驶载具"] = {
43695,
47761,
49242,
59119,
60682,
60683,
62309,
62455,
63112,
63151,
63221,
63313,
63314,
63315,
63316,
63344,
63345,
63827,
64138,
64387,
64388,
65403,
66245,
67373,
67390,
67830,
68372,
68503,
69692,
78360,
85380,
88066,
88360,
89397,
89743,
94654,
94996,
95727,
95733,
96160,
96209,
96812,
98297,
98360,
98691,
98750,
98843,
98853,
99099,
99372,
99421,
99444,
101905,
101906,
102717,
103030,
108699,
113336,
115019,
115560,
115631,
129862,
153154,
153749,
154608,
155700,
160488,
178807,
},
["牙牙"] = {
43697,
},
["毒皮"] = {
43698,
224481,
},
["渔帽诱饵"] = {
43699,
128587,
},
["血精灵快艇"] = {
43700,
},
["冰船控制"] = {
43701,
},
["驾驶快艇"] = {
43702,
},
["左"] = {
43703,
334305,
334372,
1240838,
},
["中"] = {
43704,
},
["右"] = {
43705,
334367,
334373,
1240839,
},
["骨鱼汤"] = {
43707,
},
["普通触发器"] = {
43709,
136195,
136683,
141482,
144752,
145317,
147025,
151307,
199762,
210121,
},
["魔鬼治疗"] = {
43710,
},
["Headless Horseman - Start Fire Target Test (Guard)"] = {
43711,
},
["魔精疯狂"] = {
43712,
},
["硬化皮肤"] = {
43713,
71586,
388825,
465534,
1216757,
},
["Brewfest - Relay Race - Intro - Force - Player to throw- DND"] = {
43714,
},
["Headless Horseman - Start Fire (Guard)"] = {
43715,
},
["狂暴者的召唤"] = {
43716,
},
["炖卡利鸟"] = {
43718,
},
["送货学徒"] = {
43719,
},
["Trigger Brewfest Racing Ram - Relay Race - Intro"] = {
43720,
},
["启发"] = {
43722,
321387,
321388,
321390,
1217242,
},
["恶魔烧烤"] = {
43723,
43753,
},
["灵魂之汤"] = {
43724,
},
["移除阿曼尼诅咒"] = {
43732,
},
["月光之赐"] = {
43740,
},
["Force Cast Quest - Super Hot Stew"] = {
43746,
},
["Brewfest - Daily - Relay Race - Player - Increase Mount Duration - DND"] = {
43755,
},
["召唤阿曼尼护符箱"] = {
43756,
43824,
43825,
43826,
43835,
},
["燃烧之烙"] = {
43757,
228608,
228610,
228612,
},
["风暴牛排"] = {
43758,
},
["烤血鳞鱼"] = {
43761,
},
["热辣塔布羊排"] = {
43765,
},
["飞行器控制"] = {
43767,
43768,
},
["火箭"] = {
43769,
166493,
171948,
195410,
195412,
231293,
286297,
302595,
},
["吊钩"] = {
43770,
125623,
142721,
146489,
146491,
146500,
158666,
},
["宠物糕点"] = {
43771,
142205,
},
["金布勒宠物食品"] = {
43772,
},
["召唤钱袋"] = {
43774,
},
["非常快乐"] = {
43776,
},
["Channel Cast Directed (no effects)"] = {
43778,
45220,
},
["美味巧克力蛋糕"] = {
43779,
},
["Teleport to Master's Transport"] = {
43781,
},
["Spell Penetration 14"] = {
43782,
},
["Spawn Guard"] = {
43783,
},
["Teleport to Master as Transport"] = {
43784,
},
["Teleport to Caster's Transport"] = {
43786,
},
["Grappling Hook Miss"] = {
43787,
43788,
},
["抓钩"] = {
43789,
145027,
145329,
159188,
164957,
167769,
171062,
172908,
173953,
175054,
175063,
176010,
176011,
182468,
183304,
183327,
195457,
201669,
218234,
218235,
218236,
218240,
218241,
219378,
219379,
219381,
219383,
219384,
219385,
219386,
219387,
219389,
219390,
227180,
230148,
230149,
251627,
268431,
286595,
286596,
286605,
286613,
286615,
286621,
286622,
286623,
286624,
286625,
291506,
292714,
292717,
292718,
292720,
292721,
292722,
295024,
308846,
308847,
308848,
308849,
311764,
311765,
313061,
313062,
313063,
319600,
319672,
324239,
324240,
324247,
324295,
324301,
324314,
324315,
324335,
324351,
333850,
335208,
335210,
347315,
347316,
347317,
347318,
347320,
347323,
347324,
347325,
347326,
347333,
347338,
347340,
347341,
347343,
347344,
347345,
347385,
347386,
347387,
347388,
347389,
347390,
347391,
347393,
347394,
347395,
352421,
352423,
352424,
404206,
404213,
404217,
404241,
406258,
406840,
406863,
407116,
408009,
408744,
412025,
413679,
413684,
413688,
413689,
413944,
414430,
414431,
414449,
431348,
439630,
440991,
441017,
441186,
441189,
441191,
441192,
441748,
449908,
458196,
458201,
458246,
459343,
464410,
470109,
470146,
470156,
470157,
470161,
470162,
470947,
470949,
474539,
1227011,
1241672,
1247581,
1259932,
1294153,
1294183,
1294184,
1294186,
1294188,
1295674,
},
["Sack Visual"] = {
43790,
92373,
},
["Grappling Hook Hit"] = {
43791,
},
["Grappling Hook Hit Primer"] = {
43792,
},
["Teleport to Target's Transport"] = {
43794,
43795,
},
["Kill Credit: Deliver Sack"] = {
43796,
43806,
},
["传送到目标"] = {
43797,
43798,
},
["Headless Horseman Climax - Body Leaves Combat"] = {
43805,
},
["美酒节小酒桶"] = {
43808,
},
["Create Brewfest Brew"] = {
43809,
},
["冰霜巨龙"] = {
43810,
},
["LK Transform"] = {
43811,
},
["警告"] = {
43812,
48206,
48366,
48694,
49086,
50065,
82851,
103536,
185015,
212826,
235767,
250221,
265750,
288906,
288907,
289944,
289945,
300694,
305413,
306541,
306585,
313270,
326155,
332966,
333238,
337377,
351337,
351818,
370437,
370580,
371319,
371321,
377718,
402708,
463536,
473359,
1214676,
1238836,
1257667,
1289979,
},
["净化载具控制"] = {
43813,
48205,
48367,
48706,
49087,
50068,
},
["Summon Target 1"] = {
43814,
},
["Summon Target 2"] = {
43815,
},
["放血者符咒"] = {
43816,
},
["专注突击"] = {
43817,
},
["强力魔精符咒"] = {
43818,
},
["清晰"] = {
43819,
349029,
1216178,
},
["巫医符咒"] = {
43820,
},
["巨魔之血"] = {
43821,
},
["阿曼尼暴怒防御者护符"] = {
43822,
},
["厚皮术"] = {
43823,
},
["霜之哀伤"] = {
43827,
189001,
376213,
470122,
},
["Dynamite Bundle Visual"] = {
43828,
},
["Emote State Work (Sheathed)"] = {
43831,
},
["Skorn: Skorn Guardian Aura"] = {
43832,
},
["提高生命值"] = {
43833,
180960,
218194,
223762,
},
["正义力量之锤"] = {
43846,
},
["Cosmetic - Snow Mist Pulse Channel"] = {
43863,
},
["淡酒精饮料"] = {
43864,
},
["Blue Floating Rune Bunny: Snow Mist Pulse"] = {
43865,
},
["Blue Floating Rune Bunny: Rune Aura"] = {
43866,
},
["Blue Floating Rune Bunny: Channel"] = {
43867,
},
["Blue Floating Rune Bunny: Summon Bunny 02"] = {
43868,
},
["你是一个僵尸！"] = {
43869,
322502,
},
["Scourge Mur'gul Camp: Purple Fire Force Shield"] = {
43870,
},
["Scourging Beam"] = {
43872,
},
["无头骑士的狂笑"] = {
43873,
},
["Scourge Mur'gul Camp: Force Shield Arcane Purple x3"] = {
43874,
},
["取消坐骑"] = {
43876,
},
["Headless Horseman Climax - OnKill Proc"] = {
43877,
},
["天灾水晶控制器"] = {
43878,
50133,
},
["拉姆斯登的迅捷赛羊"] = {
43880,
},
["Headless Horseman - Horseman Laugh"] = {
43881,
},
["Scourging Crystal Controller Dummy"] = {
43882,
},
["租用赛羊"] = {
43883,
},
["Headless Horseman - Maniacal Laugh, Maniacal, Delayed 17"] = {
43884,
},
["Headless Horseman - Horseman Laugh, Maniacal"] = {
43885,
},
["Headless Horseman - Maniacal Laugh, Maniacal, Delayed 9"] = {
43886,
},
["极度燥热"] = {
43887,
252651,
},
["Steel Gate Relic Drop-Off Zone Buff"] = {
43889,
},
["Flying Machine Invisibility"] = {
43890,
},
["Drop-Off Periodic"] = {
43891,
},
["Steel Gate Drop Off Check"] = {
43892,
},
["Headless Horseman - Maniacal Laugh, Maniacal, Delayed 8"] = {
43893,
},
["Headless Horseman - Horseman Laugh, Low Key"] = {
43894,
},
["林德尔的毒药"] = {
43895,
},
["迅捷美酒节赛羊"] = {
43900,
},
["Headless Horseman Shade Visual"] = {
43904,
},
["变成青蛙"] = {
43906,
331533,
445769,
},
["Brewfest Reveler - Blood Elf"] = {
43907,
},
["Brewfest Reveler - Draenei"] = {
43908,
},
["Brewfest Reveler - Dwarf"] = {
43909,
},
["Brewfest Reveler - Gnome"] = {
43910,
},
["Brewfest Reveler - Goblin"] = {
43911,
},
["Brewfest Reveler - Human"] = {
43912,
},
["Brewfest Reveler - Night Elf"] = {
43913,
},
["Brewfest Reveler - Orc"] = {
43914,
},
["Brewfest Reveler - Tauren"] = {
43915,
},
["Brewfest Reveler - Troll"] = {
43916,
},
["Brewfest Reveler - Undead"] = {
43917,
},
["魔汁"] = {
43918,
120945,
1280617,
},
["Cosmetic - Zul'Aman - Seduction Visual"] = {
43919,
},
["送出魔汁"] = {
43923,
},
["塞纳里奥作战角鹰兽"] = {
43927,
},
["火焰武器"] = {
43929,
59609,
},
["烧灼驱魔"] = {
43930,
60211,
89808,
99618,
115276,
119905,
132411,
137178,
173512,
212620,
212623,
1276623,
},
["锐不可挡"] = {
43935,
43936,
},
["坚韧祷言"] = {
43939,
},
["Alterac Valley - Mine Capture"] = {
43941,
},
["Brewfest Barker Trap D"] = {
43942,
},
["Brewfest Barker Trap E"] = {
43943,
},
["You're a ...! (Effects1)"] = {
43945,
},
["咬！"] = {
43948,
322503,
333412,
},
["狂奔！"] = {
43949,
55743,
174785,
174786,
322779,
342745,
},
["恶心！"] = {
43950,
43953,
43954,
43963,
48318,
51230,
323158,
323160,
},
["绞骨"] = {
43951,
43952,
},
["新鲜的鲶鱼饵"] = {
43955,
},
["缠绕光环"] = {
43956,
},
["高度酒精"] = {
43957,
43960,
},
["你被感染了！"] = {
43958,
},
["召唤阿曼尼孵化者"] = {
43962,
45340,
},
["你是一个……！"] = {
43964,
43966,
43967,
43968,
},
["饰羽符咒"] = {
43969,
},
["感染！"] = {
43974,
48953,
322500,
333394,
},
["Switch View"] = {
43975,
43980,
},
["维库鱼叉炮"] = {
43976,
43977,
44216,
44217,
},
["生命值全满"] = {
43978,
},
["Steelfeather Quest Credit"] = {
43984,
},
["火焰鱼叉"] = {
43986,
43990,
44213,
44214,
49727,
49728,
49756,
},
["召唤餐桌"] = {
43987,
120053,
120054,
120055,
120056,
167145,
309495,
309497,
309499,
309500,
309501,
459085,
1284108,
},
["Brewfest Setup Crew - Goblin"] = {
43992,
},
["巫毒侏儒！"] = {
43995,
98275,
},
["闪电冲击"] = {
43996,
62053,
62054,
63491,
88332,
88357,
91872,
111544,
138374,
145002,
161575,
161579,
161580,
174499,
191726,
191733,
195108,
196516,
197806,
197813,
198014,
198015,
198016,
199686,
199687,
210711,
212026,
270210,
271148,
271337,
275384,
279987,
288487,
390760,
395690,
398471,
450118,
471303,
},
["火焰长枪"] = {
43997,
43998,
44282,
44283,
},
["Headless Horseman - Maniacal Laugh, Maniacal, other, Delayed 17"] = {
44000,
},
["Increased Spell Penetration 35"] = {
44001,
},
["使用维库鱼叉炮"] = {
44002,
},
["Brewfest Reveler - Goblin - Male"] = {
44003,
},
["Brewfest Reveler - Goblin - Female"] = {
44004,
},
["加速器"] = {
44009,
150433,
315642,
316042,
},
["流星捕手"] = {
44010,
},
["球落地"] = {
44013,
},
["球反弹"] = {
44014,
},
["获得球"] = {
44015,
},
["Has Pumpkin Head"] = {
44016,
},
["Northsea Force Reaction"] = {
44017,
},
["海盗伪装"] = {
44018,
82942,
},
["持球"] = {
44021,
376312,
377111,
396319,
},
["投掷追踪"] = {
44022,
},
["短程投掷"] = {
44023,
},
["长传"] = {
44024,
1223170,
1248358,
},
["投掷目标"] = {
44025,
44028,
},
["Remove Targeting Mob"] = {
44026,
},
["远程投掷"] = {
44027,
},
["返回灵魂世界"] = {
44035,
},
["超级坚韧"] = {
44055,
55915,
55917,
67596,
84960,
92223,
99714,
99737,
102438,
105144,
126697,
137211,
144129,
},
["Hotfix Me 010"] = {
44056,
},
["Hotfix Me 001"] = {
44057,
},
["Hotfix Me 002"] = {
44058,
},
["Hotfix Me 003"] = {
44059,
},
["Player Farm - Tutorial Complete Criteria Fix"] = {
44060,
},
["Hotfix Me 005"] = {
44061,
},
["Hotfix Me 006"] = {
44062,
},
["Hotfix Me 007"] = {
44063,
},
["Hotfix Me 008"] = {
44064,
},
["Hotfix Me 009"] = {
44065,
},
["Relay Race - Has Portable Keg"] = {
44066,
},
["补给标志"] = {
44067,
},
["Base Camp Mark"] = {
44068,
},
["See Supplier Mark"] = {
44069,
},
["See Base Camp Mark"] = {
44070,
},
["传送：祖阿曼副本"] = {
44080,
},
["返回裂隙"] = {
44082,
},
["X"] = {
44084,
},
["Y"] = {
44085,
},
["Z"] = {
44086,
},
["MapID"] = {
44087,
},
["传送：设置返回裂隙"] = {
44088,
},
["Portal Effect: Ironforge"] = {
44089,
},
["Vrykul Harpoon QC"] = {
44091,
44092,
44093,
44095,
44126,
44127,
44128,
44129,
},
["Brewfest Reveler - Drunk Dwarf"] = {
44094,
},
["Brewfest Reveler - Drunk Goblin"] = {
44096,
},
["吃饱喝足"] = {
44097,
44098,
44099,
44100,
44101,
44102,
44104,
44105,
44106,
192423,
299863,
336650,
375330,
1217224,
},
["美酒节饮料"] = {
44107,
44109,
44110,
44111,
44112,
44113,
44114,
44115,
44116,
65363,
69560,
69561,
419309,
},
["召唤姐妹的目标"] = {
44108,
},
["放置联盟旗帜"] = {
44117,
},
["Enchant Bracer - Template"] = {
44119,
},
["奥术愤怒之拳"] = {
44120,
},
["吸取"] = {
44121,
89350,
134776,
181068,
187340,
212568,
232061,
247026,
253552,
266173,
308055,
314021,
318242,
322065,
325737,
326077,
326079,
326971,
326975,
329085,
330746,
332253,
333584,
334732,
336180,
336181,
336192,
336193,
337276,
337371,
339460,
339472,
352909,
360930,
362657,
365614,
469376,
1268827,
},
["次级宇宙精华"] = {
44122,
},
["强效宇宙精华"] = {
44123,
},
["被联盟控制"] = {
44124,
},
["门廊"] = {
44125,
},
["土元素图腾"] = {
44130,
73903,
},
["吸取能量"] = {
44131,
44132,
47542,
48508,
48627,
50534,
50535,
50537,
50572,
52884,
54314,
54315,
59354,
59355,
118018,
119355,
119360,
119387,
122547,
122551,
124014,
124967,
172175,
172177,
174399,
174408,
180185,
196090,
216976,
216977,
216978,
216983,
218224,
227503,
227961,
227963,
227973,
227974,
227975,
227976,
229576,
229577,
231522,
231541,
231610,
242734,
269116,
272149,
272186,
272312,
272445,
293024,
332372,
332373,
332376,
332387,
332388,
332403,
332432,
332433,
1241720,
1270267,
},
["召唤大地元素"] = {
44133,
242563,
361551,
361552,
},
["鱼叉冲浪"] = {
44140,
},
["Flaming State"] = {
44143,
},
["骑乘鱼叉"] = {
44145,
44149,
44162,
44165,
44215,
44247,
},
["火焰"] = {
44146,
169011,
177849,
181568,
181569,
186242,
189518,
198744,
203648,
216262,
216266,
218297,
219835,
227600,
247451,
255781,
255782,
260294,
260305,
261845,
262993,
266949,
268332,
269441,
274548,
280932,
287493,
297914,
304483,
305353,
319497,
324283,
350641,
394527,
394531,
394532,
417252,
421901,
422962,
423754,
423755,
423757,
423758,
423761,
423762,
423763,
423813,
424069,
424101,
424110,
424111,
424170,
424192,
424392,
424395,
424439,
424440,
425584,
426036,
427954,
428597,
440928,
441018,
442535,
443986,
444043,
444243,
445149,
445216,
445227,
447043,
454734,
457552,
463244,
1216265,
1226009,
1226014,
1226017,
1239503,
1247683,
1256136,
1304362,
1306242,
},
["涡轮加速飞行器"] = {
44151,
44157,
},
["迷惑石巨人"] = {
44152,
},
["飞行器"] = {
44153,
44155,
401638,
415693,
415766,
},
["Pring Master"] = {
44156,
},
["Set Reflection ID"] = {
44160,
},
["召唤反射之镜"] = {
44161,
},
["进食饮水"] = {
44166,
57070,
57085,
57096,
57098,
57101,
57106,
57110,
57138,
57289,
57292,
57324,
57326,
57333,
57335,
57338,
57341,
57343,
57344,
57354,
57359,
57362,
57364,
57366,
57370,
57372,
57398,
58067,
58467,
58477,
58503,
58648,
61828,
64354,
66622,
84353,
92726,
92738,
92798,
92801,
92804,
95197,
104261,
104263,
104266,
104284,
104285,
104286,
104287,
104288,
104289,
104290,
104291,
104292,
104293,
104294,
104295,
104296,
124238,
124239,
124240,
124241,
124242,
124243,
124244,
124245,
124246,
124247,
124248,
124249,
124250,
125073,
125074,
125103,
125105,
125107,
125109,
125114,
125116,
128701,
130359,
130360,
130361,
130362,
130363,
130364,
130365,
130366,
130367,
130368,
130369,
130370,
130371,
130372,
131829,
142273,
142281,
142287,
145266,
145267,
145300,
145301,
145302,
145303,
148720,
148727,
148744,
148745,
148747,
148749,
160506,
160723,
160725,
160727,
160777,
160794,
160828,
160830,
160840,
160846,
160865,
160867,
160869,
160872,
160877,
160879,
160880,
160881,
160884,
160887,
160890,
160894,
160896,
160898,
160901,
160903,
167152,
174061,
174072,
174073,
174074,
174075,
174303,
174304,
174305,
174306,
174307,
174665,
177934,
180751,
180752,
180753,
180754,
180755,
180756,
188536,
188841,
192006,
193397,
201213,
201329,
201331,
201333,
201335,
201349,
225607,
225608,
225609,
225610,
225611,
225613,
225614,
225615,
225616,
225617,
225619,
230058,
232419,
232493,
232494,
257409,
257411,
257414,
257417,
257419,
257421,
257423,
257425,
272818,
286124,
288073,
288076,
294361,
296453,
297042,
297043,
297044,
297045,
297050,
308431,
308435,
308475,
308489,
308505,
308507,
308510,
308515,
308521,
308526,
382218,
382221,
382222,
382223,
382224,
382225,
382226,
382227,
382228,
382229,
382237,
382239,
382240,
382241,
382242,
382243,
382250,
382252,
382312,
382421,
382422,
383202,
398453,
403012,
426000,
427522,
428639,
428654,
428657,
454087,
454093,
454095,
454149,
454495,
455318,
455368,
456405,
456409,
456968,
457136,
457282,
457286,
457287,
457288,
457289,
457290,
457291,
457292,
457293,
457294,
457295,
457296,
457297,
457298,
457299,
457300,
457303,
461815,
462177,
462179,
467270,
470284,
470480,
471335,
473166,
1217216,
1219187,
1232068,
1232070,
1232246,
1232249,
1232250,
1232251,
1232252,
1232253,
1232256,
1232257,
1232481,
1232483,
1232484,
1232485,
1232486,
1232487,
1232488,
1232489,
1232901,
1232902,
1232903,
1232905,
1232906,
1232907,
1232908,
1232909,
1232910,
1232913,
1232914,
1232915,
1232916,
1232917,
1232919,
1232920,
1232921,
1232925,
1232926,
1232927,
1232928,
1259662,
1269305,
1280485,
1283374,
1284472,
1284501,
1286537,
1290927,
1290928,
1291849,
1291850,
1291851,
1291852,
1291853,
1291854,
1291855,
1291856,
1291857,
1291858,
1291859,
1291860,
1291940,
1291941,
1291942,
1291943,
1291944,
1291945,
1291946,
1305158,
},
["Ride Harpoon Visual"] = {
44167,
},
["Harpoon Mark"] = {
44179,
},
["南瓜灯！"] = {
44185,
44212,
},
["Gossip NPC Appearance - All, Brewfest"] = {
44186,
},
["鱼叉群射"] = {
44187,
},
["鱼叉投掷"] = {
44188,
48283,
217160,
246286,
276198,
276252,
296770,
343058,
},
["Holiday Buff Template"] = {
44193,
},
["钻探机撤退"] = {
44204,
},
["Mole Machine Retreat Effect"] = {
44210,
},
["引力失效 - 中央传送"] = {
44218,
},
["Gjalerbron Prisoner Soul Relay"] = {
44229,
},
["Summon Large Jack-o'-Lantern"] = {
44231,
},
["浮空结束"] = {
44232,
},
["能量回馈"] = {
44233,
47109,
},
["Headless Horseman Climax - Head Visual (other)"] = {
44241,
},
["Loot Large Jack-o'-Lantern"] = {
44242,
},
["Has Large Jack-o'-Lantern LOOT"] = {
44245,
},
["Has LOOTED Large Jack-o'-Lantern"] = {
44246,
},
["Rope Swing Primer"] = {
44248,
},
["Rope Swing"] = {
44249,
169310,
},
["呼吸管"] = {
44250,
44258,
44270,
50002,
50003,
},
["Gravity Lapse Beam Visual Periodic"] = {
44251,
},
["浮标"] = {
44253,
208890,
281247,
307078,
},
["Headless Horseman - Summon Large Jack-o'-Lantern, Missile"] = {
44255,
},
["Diving Helm Ping"] = {
44259,
44260,
},
["Sleeping Giants: Awakening Rod Effect"] = {
44261,
},
["Brewfest - Create Ram Racing Crop"] = {
44262,
},
["奥术之球"] = {
44263,
44264,
90698,
105217,
170352,
170354,
170355,
},
["召唤奥术之球"] = {
44265,
105240,
},
["高爆绵羊"] = {
44276,
44279,
},
["前往探险者协会"] = {
44280,
},
["绳索"] = {
44284,
67434,
167927,
167928,
171135,
171935,
},
["强化纠缠根须"] = {
44293,
},
["强化震击"] = {
44295,
},
["强化心灵尖啸"] = {
44297,
196699,
},
["强化暗言术：灭"] = {
44298,
},
["强化根基图腾"] = {
44299,
},
["Reduced Blink GCD"] = {
44301,
},
["Reduced Spam Nuke Cast Time"] = {
44302,
},
["狗拖雪橇"] = {
44303,
},
["Dog Sled Rope Primer"] = {
44304,
},
["You're a ...! (Effects2)"] = {
44305,
},
["召唤雪橇犬"] = {
44306,
},
["驾！"] = {
44307,
65493,
96609,
96745,
115479,
123733,
243520,
},
["雪橇绳"] = {
44308,
},
["控制狗雪橇"] = {
44309,
},
["Quest - LAB - Generic Short Range Flavor Ping"] = {
44310,
},
["Head of the Horseman Invisible"] = {
44312,
},
["劫掠撕咬"] = {
44313,
},
["魔能爆裂"] = {
44314,
158260,
192342,
},
["拿不稳酒"] = {
44315,
},
["残酷角斗士的虚空幼龙"] = {
44317,
44744,
},
["法力之怒"] = {
44320,
44321,
204337,
},
["召唤纯净能量"] = {
44322,
46154,
46159,
},
["猎鹰"] = {
44323,
44325,
44327,
44407,
44408,
44412,
44419,
44420,
50019,
},
["Pure Energy Passive"] = {
44326,
},
["能量反噬"] = {
44328,
44335,
44339,
},
["Fel Crystal Dummy"] = {
44329,
},
["木丝坐下"] = {
44330,
},
["松动的岩石"] = {
44331,
},
["Brewfest Reveler - Dwarf - Male"] = {
44337,
},
["Brewfest Reveler - Dwarf - Female"] = {
44338,
},
["能量箭"] = {
44342,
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
["Arcane State"] = {
44347,
},
["突进"] = {
44348,
44349,
50347,
115385,
155517,
155528,
164168,
164170,
164171,
164636,
164638,
164639,
174505,
303447,
316935,
330359,
342753,
362318,
363094,
374659,
384745,
},
["Random Rush Periodic"] = {
44350,
},
["Kyle Radue Taxi"] = {
44351,
},
["Fel Crystal Visual"] = {
44355,
},
["Dismount Ram - Quest"] = {
44358,
},
["千羽箭袋"] = {
44359,
},
["马鞭光环"] = {
44360,
},
["面对我！"] = {
44361,
},
["Face StringID - Facing Bunny"] = {
44362,
225923,
},
["喂食岩石猎鹰"] = {
44363,
},
["Rock Falcon Primer"] = {
44364,
},
["Howling Fjord - Quest - Predator Dummy - LAB"] = {
44365,
},
["Howling Fjord - Quest - Predator Dummy Periodic"] = {
44366,
},
["Predator Pursuit Dummy"] = {
44367,
},
["Brewfest - Daily - Relay Race Accept - QUEST - DND"] = {
44368,
},
["小丸子"] = {
44369,
65436,
65437,
},
["粉色雷象召唤"] = {
44370,
},
["Brewfest - Create Ram Racing Crop (self)"] = {
44371,
},
["Brewfest Setup Crew - Dwarf"] = {
44372,
},
["Fel Crystal Cosmetic"] = {
44374,
},
["影响雏龙"] = {
44375,
},
["放置信号弹"] = {
44381,
},
["Storm Giant Warning Aura"] = {
44385,
},
["Storm Giant Warning Sound"] = {
44386,
},
["掠龙伏击"] = {
44387,
},
["战地修理机器人110G"] = {
44389,
44391,
},
["Headless Horseman - Just Looted Water Barrel"] = {
44410,
},
["光波"] = {
44411,
},
["猛烈震颤"] = {
44418,
},
["翻捡"] = {
44422,
302471,
304621,
307070,
331337,
384145,
391032,
391034,
396582,
397613,
440549,
444380,
460176,
468263,
1220866,
1234109,
1235128,
1239352,
1239394,
1243143,
1243147,
1243150,
1286603,
},
["翱翔"] = {
44423,
50024,
50325,
54170,
56712,
98027,
99321,
100957,
266954,
267153,
283677,
342977,
344995,
367961,
369536,
373646,
381322,
381437,
381553,
393513,
423066,
430747,
430833,
441313,
1259709,
},
["奥术弹幕"] = {
44425,
50273,
50804,
56397,
58456,
59248,
59381,
63934,
64599,
64607,
65799,
74374,
76589,
81013,
87845,
90550,
91622,
93661,
105328,
133123,
140539,
145437,
146761,
159338,
159339,
163151,
166604,
166617,
170365,
178023,
178024,
178025,
178026,
180739,
183108,
189358,
194548,
199751,
203767,
209106,
210478,
215999,
216901,
216903,
216904,
216906,
224564,
226731,
227662,
228700,
232673,
241128,
241241,
263163,
263578,
270542,
272449,
279546,
289984,
289985,
289986,
289987,
289998,
290000,
290001,
290007,
291318,
295676,
304049,
321529,
337437,
377324,
377325,
377326,
387300,
419165,
450499,
450500,
472785,
473222,
473223,
473226,
473230,
1239671,
1250934,
1250935,
1250936,
1250952,
1284060,
1284061,
1284062,
1284063,
},
["僵尸爆炸！"] = {
44426,
56528,
322781,
},
["Lunar Festival Cluster Credit Marker"] = {
44429,
},
["Lunar Festival Rocket Credit Marker"] = {
44430,
},
["Cube Ground State"] = {
44432,
},
["召唤抹布和水桶"] = {
44433,
},
["Swabbin' Soap: Drunken Northsea Pirate Throws Bottle"] = {
44435,
},
["收集蛋"] = {
44437,
},
["铲齿鹿汤"] = {
44438,
},
["Pyroblast Clearcasting Driver"] = {
44448,
},
["美味的暗礁鱼"] = {
44454,
},
["The Way to His Heart...: Character Script Effect Reverse Cast"] = {
44455,
},
["The Way to His Heart...: Summon Attracted Reef Bull"] = {
44456,
},
["Hozzer Feeds"] = {
44458,
},
["真爱"] = {
44460,
228233,
},
["The Way to His Heart...: Cast Quest Complete on Master"] = {
44462,
},
["The Way to His Heart...: Quest Complete"] = {
44463,
},
["铁符文构造体"] = {
44464,
44465,
44553,
44554,
44564,
44565,
44602,
44603,
44685,
49984,
49985,
49986,
49988,
49989,
49990,
49991,
49992,
},
["Summon Nether Energy Cube (Ground)"] = {
44466,
},
["潜泳药水"] = {
44467,
},
["Dust Cloud Ground Impact"] = {
44468,
283149,
},
["Queen Angerboda: Soul Beam"] = {
44473,
},
["魔法抑制力场"] = {
44475,
456680,
},
["战刃投掷"] = {
44478,
46028,
66456,
67034,
77743,
213831,
214162,
225945,
255423,
272037,
272038,
273608,
273771,
275316,
275317,
279721,
279722,
280460,
282853,
282854,
420746,
1215168,
},
["愤怒圣印"] = {
44480,
44481,
45095,
45096,
46030,
46031,
386901,
386905,
386911,
},
["愤怒审判"] = {
44482,
45337,
46033,
},
["急速"] = {
44484,
44598,
63150,
63152,
66045,
74198,
74199,
107983,
107984,
107987,
107989,
109710,
109712,
109743,
109745,
109775,
109777,
109788,
109790,
109803,
109805,
150392,
165531,
165536,
165822,
184913,
221519,
245705,
259120,
261582,
263287,
289507,
296587,
},
["极效生命"] = {
44492,
},
["火箭跳"] = {
44498,
44608,
44626,
44687,
48030,
69070,
142512,
143312,
150097,
177632,
177633,
185366,
257764,
326799,
326804,
408034,
465996,
1216202,
1221050,
},
["Iron Rune Construct Credit 01"] = {
44499,
},
["Holiday - Brewfest - Daily - Relay Race - Create Tickets - DND"] = {
44501,
},
["Iron Rune Construct Flight Visual"] = {
44502,
},
["失心者火球术"] = {
44503,
},
["失心者寒冰箭"] = {
44504,
},
["魔能灌注"] = {
44505,
},
["采集"] = {
44506,
205190,
205192,
205676,
205677,
205679,
205680,
205681,
205682,
205683,
205684,
261857,
263723,
272615,
277093,
277303,
277304,
332129,
369822,
369896,
370440,
370443,
374579,
375491,
385211,
461181,
461361,
469037,
1223540,
1223541,
1230794,
1241888,
1241889,
1242586,
1242671,
1242673,
1242679,
1242680,
1243490,
1246632,
1246661,
1251312,
1265623,
1275755,
1294428,
1295889,
1309429,
},
["采集者"] = {
44507,
},
["优异全能"] = {
44510,
74231,
74237,
},
["魔法派系"] = {
44511,
},
["制造黑铁条"] = {
44512,
},
["强效突袭"] = {
44513,
44575,
60763,
},
["召唤炎刃小鬼"] = {
44517,
48320,
},
["邪甲术"] = {
44520,
44977,
79954,
104938,
165735,
386124,
387846,
387847,
418611,
1257302,
},
["准备"] = {
44521,
},
["破冰"] = {
44524,
44525,
392950,
1285778,
},
["Hate Monster (Spar) (30 sec)"] = {
44526,
},
["Hate Monster (Spar Buddy) (30 sec)"] = {
44527,
},
["强效坚韧"] = {
44528,
},
["失心者猛刺"] = {
44533,
},
["失心者打击"] = {
44534,
},
["魔能闪电"] = {
44536,
44537,
46048,
46049,
46478,
46479,
46480,
66528,
67888,
102361,
1214650,
},
["黑铁酒"] = {
44540,
},
["偷蛋"] = {
44541,
216800,
216809,
216811,
},
["雄鹰俯冲"] = {
44542,
44732,
97315,
},
["寒冰指"] = {
44544,
112965,
126084,
},
["致命拥抱"] = {
44547,
},
["收集数据"] = {
44550,
44610,
359462,
},
["Collect Data Credit"] = {
44551,
44611,
},
["优异智力"] = {
44555,
},
["欺骗"] = {
44562,
44609,
},
["Bluff Quest Credit"] = {
44563,
44569,
},
["Fel Energy Cosmetic"] = {
44574,
},
["生命护卫"] = {
44576,
},
["生命护盾"] = {
44578,
1293840,
},
["初级能量"] = {
44582,
},
["强效活力"] = {
44584,
},
["优异护甲"] = {
44588,
},
["超强躲闪"] = {
44591,
74229,
},
["优异法术强度"] = {
44592,
},
["亡灵杀手"] = {
44594,
},
["天灾斩除"] = {
44595,
},
["注射毒液"] = {
44599,
46046,
131067,
131068,
237254,
},
["毒液注射"] = {
44600,
46047,
},
["Brewfest - Relay Race - Intro - Assign Kill Credit"] = {
44601,
},
["法术加速"] = {
44604,
},
["法术急速"] = {
44605,
},
["强效爆裂"] = {
44612,
},
["冰风暴"] = {
44614,
228354,
228596,
228671,
228672,
228673,
284858,
284860,
302399,
330447,
330448,
},
["履冰"] = {
44615,
60623,
},
["飞行控制"] = {
44617,
44618,
44619,
44620,
44641,
44642,
},
["巨人杀手"] = {
44621,
},
["超级属性"] = {
44623,
44624,
114524,
},
["士兵"] = {
44625,
243229,
},
["所有属性+4"] = {
44627,
},
["优异法术能量"] = {
44629,
},
["强效野蛮"] = {
44630,
},
["优异敏捷"] = {
44633,
},
["强效法术能量"] = {
44635,
62948,
},
["声望与语言"] = {
44643,
},
["铁符文光环"] = {
44652,
44653,
},
["Elekk Dispersion Ray - Kill Credit"] = {
44654,
},
["飞行驯鹿"] = {
44655,
44824,
44825,
44827,
},
["铁矮人调查"] = {
44656,
},
["摧毁复仇之灵"] = {
44659,
},
["KalecgosTransform into Kalec"] = {
44670,
},
["Camera Shake (No Sound)"] = {
44681,
136286,
136289,
},
["Delicate Sound of Thunder Credit"] = {
44682,
},
["启动"] = {
44686,
61516,
1217943,
},
["系统故障"] = {
44688,
44741,
},
["Relay Race Accept Hidden Debuff - DND"] = {
44689,
},
["Electrical Overload Primer"] = {
44735,
},
["火箭跳效果"] = {
44737,
},
["Headless Horseman Shade Duration (DND)"] = {
44738,
},
["放置凯尔萨斯军旗"] = {
44740,
},
["Hallow's End Candy, Female (DND)"] = {
44742,
},
["Hallow's End Candy, Male (DND)"] = {
44743,
},
["水晶牵引"] = {
44749,
},
["Transform Visual (Large)"] = {
44750,
},
["Dragon Skull Test"] = {
44754,
},
["雪花"] = {
44755,
},
["Camera Shake - Med"] = {
44762,
},
["手套强固"] = {
44769,
44770,
},
["Vertex Color Yellow"] = {
44772,
284282,
},
["Vertex Dark Red"] = {
44773,
},
["Vertex Color Brown"] = {
44774,
},
["召唤大型始祖幼龙"] = {
44775,
},
["死亡闪电"] = {
44776,
},
["Periodic Death Lightning"] = {
44777,
},
["伊斯多弗的毒药"] = {
44778,
},
["科尔夫的光环"] = {
44784,
},
["芬基尔的光环"] = {
44785,
},
["洛丁的光环"] = {
44786,
},
["Rodin's Lightning Bolt (Head)"] = {
44787,
},
["Rodin's Lightning Bolt (Chest)"] = {
44788,
},
["Rodin's Lightning Bolt (L. Hand)"] = {
44789,
},
["Rodin's Lightning Bolt (Base)"] = {
44790,
},
["Rodin's Lightning Bolt (R. Hand)"] = {
44791,
},
["召唤克瓦迪尔"] = {
44792,
233949,
233967,
233969,
234652,
240175,
240177,
},
["混乱之天火钻石"] = {
44794,
},
["爆击效果提高3%"] = {
44797,
},
["投球"] = {
44798,
371517,
376310,
388323,
396322,
408121,
465265,
465274,
465277,
465301,
465306,
465308,
473390,
1276702,
1277120,
1277128,
},
["Demonic Visual"] = {
44800,
},
["灵魂隐形"] = {
44801,
},
["General Trigger 7 Cone"] = {
44804,
},
["Green Crystal Beam"] = {
44808,
},
["灵魂世界"] = {
44811,
44845,
44852,
46021,
61611,
88981,
96689,
98861,
155161,
188023,
235621,
239003,
1266238,
},
["Consume Ram"] = {
44812,
},
["伊斯多弗的冰冷之心"] = {
44814,
},
["投掷子弹"] = {
44817,
},
["抓子弹"] = {
44818,
},
["Hate Monster (Spar Buddy) (>30% Health)"] = {
44819,
},
["Hate Monster (Spar) (<30%)"] = {
44820,
},
["Ball Bounces off Player"] = {
44821,
},
["风暴之怒"] = {
44826,
55461,
55462,
56277,
62702,
75945,
76232,
88132,
95723,
191717,
204450,
214713,
217365,
227102,
227104,
255740,
382098,
449100,
},
["自动成长"] = {
44834,
139217,
},
["割碎打断"] = {
44835,
},
["魔能火球"] = {
44844,
45025,
46101,
66532,
},
["摔跟斗"] = {
44848,
170942,
170947,
},
["雪球阻碍"] = {
44849,
},
["自动成长 + 提速"] = {
44850,
},
["加速成长"] = {
44851,
},
["巴什伊尔相位设备"] = {
44856,
},
["雪球喷射"] = {
44857,
},
["魔血导能"] = {
44864,
46319,
65427,
},
["魔能吐息"] = {
44865,
},
["灵魂疲惫"] = {
44867,
204517,
242037,
348434,
348978,
348983,
355376,
358164,
1300235,
1300516,
},
["Scryer Portal Master Beam"] = {
44868,
},
["传送门：奎尔丹纳斯岛"] = {
44870,
},
["Sunwell Isle Mana Cell to Portal Beam"] = {
44871,
},
["捕捉迅猛龙完成"] = {
44875,
},
["Force Cast - Portal Effect: Sunwell Isle"] = {
44876,
},
["活焰主宰"] = {
44877,
},
["活焰"] = {
44879,
},
["Living Flare Cosmetic"] = {
44880,
},
["魅惑掠食者"] = {
44881,
},
["魅惑状态"] = {
44882,
},
["压缩"] = {
44883,
45063,
45661,
45662,
45665,
65078,
65105,
167178,
},
["Summon Felblaze Pre-visual"] = {
44885,
46350,
},
["风暴愤怒法杖"] = {
44886,
},
["暴雨"] = {
44933,
84644,
86367,
287702,
385558,
},
["Sunwell Portal Quests Flag"] = {
44934,
},
["发现荆刺根须"] = {
44935,
},
["Quest - Fel Siphon Dummy"] = {
44936,
},
["魔能虹吸宝石"] = {
44937,
},
["巨石突袭"] = {
44938,
44946,
44965,
44966,
44967,
58858,
},
["火炮突袭"] = {
44939,
},
["[DNT] Lovely Fireworks"] = {
44940,
},
["召唤荆刺根须"] = {
44941,
},
["放置海盗旗"] = {
44942,
},
["Quest - Living Flare - Unstable"] = {
44943,
},
["魔能加热"] = {
44944,
},
["遁形"] = {
44945,
1251061,
1265530,
},
["Quest - Living Flare - Credit"] = {
44947,
},
["Quest - Living Flare Detonator"] = {
44948,
},
["副手旋风斩"] = {
44949,
199851,
347362,
385234,
},
["绿色冬衣"] = {
44950,
},
["寒冬长靴"] = {
44953,
},
["红色冬衣"] = {
44958,
},
["Soulbinder Beam"] = {
44963,
},
["Quest - Sunwell Daily - Crystal Ward Credit"] = {
44969,
},
["厚重结缔皮护甲片"] = {
44970,
},
["传说弓急速"] = {
44972,
},
["启动水晶结界"] = {
44981,
},
["损坏的电容器"] = {
44986,
},
["电容器放电"] = {
44993,
52494,
136668,
295168,
295169,
295170,
295182,
295183,
295225,
295226,
295228,
295229,
295396,
295397,
295398,
295399,
299102,
300606,
314684,
1215417,
},
["自我修复"] = {
44994,
},
["转化守卫"] = {
44997,
},
["自我伤害"] = {
44998,
},
["修复效果"] = {
45000,
},
["联络守卫"] = {
45005,
},
["大炮攻击"] = {
45008,
52541,
},
["Converted Sentry Credit"] = {
45009,
},
["结界冲击"] = {
45012,
45076,
},
["火炮袭击"] = {
45013,
},
["电容器过载"] = {
45014,
136667,
},
["节日饮料"] = {
45019,
45020,
},
["热苹果酒"] = {
45022,
},
["魔能消耗"] = {
45023,
222958,
223056,
223064,
},
["腐蚀打击"] = {
45029,
367211,
367212,
},
["穿刺仇恨使者"] = {
45030,
},
["无边苦痛诅咒"] = {
45032,
45034,
45050,
45083,
45084,
45085,
},
["深渊变形"] = {
45033,
},
["制造雪花"] = {
45036,
50719,
},
["军团传送器"] = {
45038,
418557,
},
["天空卫队焰火"] = {
45039,
},
["战斗专注"] = {
45040,
107960,
109717,
109719,
148561,
209554,
213857,
213858,
280748,
342139,
1262232,
1262233,
1279777,
},
["战斗洞察"] = {
45041,
74002,
},
["能量法阵"] = {
45042,
45043,
},
["无限能量"] = {
45044,
},
["Big Cannon Assault Primer"] = {
45045,
},
["末日烈焰"] = {
45046,
406151,
406152,
406153,
406322,
406851,
408857,
},
["疯狂炼金师药水"] = {
45051,
45061,
},
["轻蔑"] = {
45053,
45354,
355236,
355238,
355240,
1232506,
},
["痛苦增幅"] = {
45054,
},
["HolidayRobot Faction Override"] = {
45056,
},
["机动闪避"] = {
45057,
45058,
},
["纳鲁容器"] = {
45059,
45064,
},
["Felblaze Visual"] = {
45068,
},
["召唤菲米丝"] = {
45069,
},
["索罗夫的宝藏"] = {
45070,
},
["Quest - Sunwell Daily - Dead Scar Bombing Run"] = {
45071,
},
["小孢子蝠"] = {
45082,
},
["破碎残阳崇拜光环效果"] = {
45086,
},
["破碎残阳崇拜光环"] = {
45087,
},
["Emissary of Hate Credit"] = {
45088,
},
["Emissary of Despair Credit"] = {
45089,
},
["Emissary of Dread Credit"] = {
45090,
},
["Faction, Spar"] = {
45091,
},
["浪漫雨伞"] = {
45093,
},
["浪漫午餐"] = {
45094,
45102,
45123,
},
["制皮匠的背包"] = {
45100,
},
["节日 - 情人节 - 浪漫午餐用餐周期效果"] = {
45103,
},
["Shadow Channelling"] = {
45104,
46757,
51733,
74036,
},
["枪刺"] = {
45105,
},
["Showdown: Goc Kill Credit"] = {
45106,
},
["鱼人控制宝珠"] = {
45109,
},
["释放绿鳃奴隶"] = {
45110,
},
["Quest - Sunwell Daily - Ship Bombing Run"] = {
45113,
},
["节日 - 情人节 - 浪漫午餐用餐粒子"] = {
45114,
},
["Quest - Sunwell Daily - Ship Bombing Run Bomb"] = {
45115,
},
["大皮袋"] = {
45117,
},
["节日 - 情人节 - 浪漫午餐篮邻近检测"] = {
45119,
},
["Holiday - Love is in the Air - Romantic Picnic Meal Eat Visual"] = {
45120,
},
["Holiday - Love is in the Air - Romantic Picnic Drink Visual"] = {
45121,
},
["寻找爱情"] = {
45124,
61738,
},
["火箭鸡"] = {
45125,
45202,
45252,
45255,
},
["风筝龙"] = {
45127,
266210,
},
["投掷纸飞艇"] = {
45129,
65349,
65351,
65357,
},
["Throw Paper Airplane Impact, Zeppelin"] = {
45130,
65350,
},
["制造纸飞艇"] = {
45131,
},
["投掷纸飞机"] = {
45133,
},
["Throw Paper Airplane Impact, Flying Machine"] = {
45134,
},
["Create Paper Airplane, Flying Machine"] = {
45135,
},
["Create Paper Airplane"] = {
45136,
},
["净化阿塔玛军备"] = {
45149,
},
["流星猛击"] = {
45150,
88942,
217949,
233484,
},
["[DNT] Firework"] = {
45152,
},
["投掷烟火"] = {
45153,
},
["Shoot"] = {
45172,
},
["Quest - Lose All Hit"] = {
45173,
},
["银猪"] = {
45175,
},
["晨锋攻击"] = {
45187,
45188,
45189,
},
["采集魔网能量线数据"] = {
45191,
},
["风筝线"] = {
45192,
149049,
194685,
194803,
},
["召唤龙鹰"] = {
45193,
270965,
270967,
270968,
1255202,
1255206,
},
["Kite - Lightning Strike Kite Aura"] = {
45197,
},
["复制我！"] = {
45204,
126240,
188600,
282453,
321748,
434650,
1223732,
},
["镜像副手武器"] = {
45205,
45206,
149319,
216225,
},
["Upper Deck - Kite - Lightning Periodic Aura"] = {
45207,
},
["Summon Lightning Bunny"] = {
45208,
},
[".Kite - Lightning Strike Player"] = {
45209,
},
["Trigger 000 (If Summoned Only)"] = {
45211,
},
["布鲁塔卢斯死亡之云"] = {
45212,
},
["Lightning Stormcloud Visual"] = {
45213,
},
["碎日"] = {
45215,
},
["能量仪式"] = {
45217,
45218,
},
["门口光芒"] = {
45221,
},
["Zul'Aman Object Visual"] = {
45222,
},
["敲锣"] = {
45225,
45226,
47701,
79512,
153376,
},
["深渊流星"] = {
45227,
},
["专注意志"] = {
45242,
45243,
426401,
},
["暗影之刃"] = {
45248,
121471,
121473,
200647,
200662,
236571,
236573,
236577,
236591,
236593,
236604,
237666,
238460,
239419,
239422,
240970,
241588,
242004,
245281,
245290,
246329,
246374,
253263,
253264,
253265,
255819,
255846,
255847,
255856,
255857,
255870,
255880,
255881,
255882,
255883,
255884,
255903,
255904,
255905,
255906,
255907,
257702,
258932,
273547,
274061,
277524,
279043,
1242678,
1242681,
1280918,
},
["Kite -Sky  Lightning Strike Kite Aura"] = {
45251,
},
["Summon Sky Lightning Bunny"] = {
45253,
},
["使用蒸汽坦克控制器"] = {
45257,
45262,
100752,
},
["Karazhan - Chess - Kill Chest Bunny"] = {
45259,
},
["Karazhan - Chess - Force Player to Kill Bunny"] = {
45260,
},
["Shadow Image Visual"] = {
45263,
},
["Cleaver Bmrglbrm's Whale Dissection"] = {
45264,
},
["静电瓦解视觉效果"] = {
45265,
},
["火箭机器人"] = {
45266,
407464,
},
["Rocket Bot Focus"] = {
45267,
407465,
},
["国王的空贝壳"] = {
45274,
},
["Has Flaming Torch"] = {
45275,
},
["火炬落地"] = {
45277,
},
["国王姆嘎姆嘎的备用鱼人服"] = {
45278,
},
["Winterfin Tadpole Cage Opened - Player Cast"] = {
45279,
444096,
},
["Give Torch (without missile)"] = {
45280,
},
["闪电箭过载"] = {
45284,
214816,
290405,
290406,
429711,
},
["闪电链过载"] = {
45297,
218558,
290415,
290417,
429654,
},
["Borean Tundra - Valiance Keep Flavor - Queue Global Ping"] = {
45307,
},
["锚"] = {
45313,
178822,
228376,
258873,
259397,
273694,
283380,
436334,
},
["Torch - Create Torch"] = {
45314,
},
["Surrender... Not!: Cancel Disguise Aura"] = {
45316,
},
["10% Durability Loss"] = {
45317,
},
["克瓦迪尔之雾"] = {
45319,
45636,
50203,
54119,
68085,
228967,
231190,
233887,
240172,
},
["你又感染了！"] = {
45320,
},
["归还维库圣物"] = {
45323,
},
["理解鱼人语言"] = {
45324,
},
["无法移动"] = {
45334,
394498,
},
["重型坦克护板"] = {
45335,
},
["电能过载"] = {
45336,
},
["Inciter Trigger Threat Trigger"] = {
45339,
},
["黑暗烈焰光环"] = {
45343,
47300,
},
["Winterfin Tadpole Cage Opened - Cage Cast"] = {
45344,
},
["黑暗烈焰"] = {
45345,
82068,
82069,
},
["黑暗触摸"] = {
45347,
},
["烈焰触摸"] = {
45348,
},
["Quest - Sunwell Daily - Ship Bombing Run Return"] = {
45353,
},
["Item - T7 Melee Trinket Base"] = {
45355,
},
["铭文"] = {
45357,
45358,
45359,
45360,
45361,
45363,
86008,
90441,
110417,
113011,
158748,
195115,
264494,
264495,
},
["增强"] = {
45366,
47257,
205786,
223052,
},
["溅火"] = {
45369,
376399,
390984,
392279,
},
["Lady Liadrin Transform"] = {
45372,
},
["血莓"] = {
45373,
45374,
},
["初级铭文"] = {
45375,
},
["中级铭文"] = {
45376,
},
["高级铭文"] = {
45377,
},
["专家级铭文"] = {
45378,
1257768,
},
["大师级铭文"] = {
45379,
},
["宗师级铭文"] = {
45380,
},
["银色羽毛笔"] = {
45381,
},
["耐力卷轴"] = {
45382,
},
["节日火焰吐息"] = {
45385,
},
["Demonic Vapor Spawn Trigger"] = {
45388,
},
["Demonic Vapor Beam Visual"] = {
45389,
},
["Ribbon Pole Dancer Check Aura"] = {
45390,
},
["召唤恶魔蒸汽"] = {
45391,
45392,
},
["神圣武器涂层"] = {
45395,
},
["正义武器涂层"] = {
45397,
},
["Demonic Vapor Trail Periodic"] = {
45399,
},
["召唤炽热的死尸"] = {
45400,
},
["正义"] = {
45401,
},
["恶魔蒸汽"] = {
45402,
46931,
},
["祝福"] = {
45403,
214667,
222275,
223220,
227727,
227728,
278680,
287643,
333946,
340421,
455059,
},
["踩碎"] = {
45404,
},
["Ribbon Pole Dancer Check"] = {
45405,
},
["Holiday - Midsummer, Ribbon Pole Periodic Visual"] = {
45406,
},
["Reveler - Applause/Cheer"] = {
45407,
},
["Reveler Response - Applause/Cheer"] = {
45409,
},
["Summon Demonic Vapor (Trail)"] = {
45410,
},
["Demonic Vapor Periodic"] = {
45411,
},
["记录地热点读数"] = {
45414,
},
["Blazing Dead Passive"] = {
45415,
},
["脚底起火"] = {
45416,
},
["夏日花雨"] = {
45417,
},
["火焰之舞"] = {
45418,
66212,
},
["蛛魔缠网"] = {
45419,
},
["Ribbon Pole Fire Spiral Visual"] = {
45421,
},
["Summon Ribbon Pole Fire Spiral Visual"] = {
45422,
},
["召唤烈焰舞娘火盆"] = {
45423,
},
["烈焰舞娘火盆"] = {
45426,
},
["火舞"] = {
45427,
408393,
},
["奥术之箭"] = {
45429,
45666,
45670,
},
["奥术洞察"] = {
45431,
293705,
},
["Stamp Out Bonfire"] = {
45437,
},
["蒸汽坦克控制器"] = {
45440,
},
["打开奥术牢笼"] = {
45441,
46760,
},
["灵魂鞭笞"] = {
45442,
47106,
50319,
137140,
137560,
230367,
306225,
306228,
306311,
306315,
306319,
328414,
358079,
},
["Stamp Out Bonfire, Event"] = {
45443,
},
["篝火的祝福"] = {
45444,
46366,
},
["召唤奥术囚犯"] = {
45446,
45448,
},
["Player Force-Cast Summon Arcane Prisoner"] = {
45447,
},
["营救奥术囚犯"] = {
45449,
},
["战歌旗帜"] = {
45450,
164024,
168531,
},
["Cosmetic Hearthstone"] = {
45451,
75128,
101188,
181040,
},
["Arcane Prisoner Kill Credit"] = {
45456,
},
["Holiday - Midsummer, Stamp Out Bonfire, Quest Complete"] = {
45458,
},
["Fire Channel Visual"] = {
45461,
},
["Birth"] = {
45464,
53603,
162230,
162381,
},
["法师猎手引导"] = {
45465,
},
["[PH] Holiday - Midsummer - Spike - Shake"] = {
45473,
},
["怒拳的火炬"] = {
45474,
},
["[PH] Holiday - Midsummer - Spike - Summon"] = {
45475,
},
["[PH] Holiday - Midsummer - Defense"] = {
45476,
},
["圣光的救助"] = {
45478,
},
["圣光之怒"] = {
45479,
134768,
207946,
207947,
207948,
208011,
208039,
214858,
215795,
219016,
219017,
219070,
219088,
250281,
250282,
250283,
286447,
286740,
373178,
415731,
415732,
415735,
415736,
1256367,
1256368,
1256369,
1256370,
1256371,
},
["圣光之力"] = {
45480,
216894,
},
["太阳之井崇拜法系项链"] = {
45481,
46569,
},
["太阳之井崇拜近战项链"] = {
45482,
},
["太阳之井崇拜坦克项链"] = {
45483,
},
["太阳之井崇拜治疗项链"] = {
45484,
},
["抓起乘客"] = {
45485,
61178,
98869,
139012,
139715,
177133,
178405,
193710,
},
["蛛卵爆炸"] = {
45490,
},
["Necrotic Purple Beam"] = {
45491,
47848,
145872,
},
["Web Beam"] = {
45497,
},
["高能爆盐炸药爆炸"] = {
45502,
},
["放置高能爆盐炸药包"] = {
45503,
},
["解救卡斯卡拉灵魂"] = {
45504,
},
["Nerub'ar Sinkhole Credit (SW)"] = {
45505,
45506,
},
["Nerub'ar Sinkhole Credit (SE)"] = {
45507,
45508,
},
["Nerub'ar Sinkhole Credit (NW)"] = {
45509,
45510,
},
["Nerub'ar Sinkhole Credit (NE)"] = {
45511,
45512,
},
["被解救的战歌战士"] = {
45514,
},
["Nerub'ar Web Random Unit"] = {
45515,
45516,
45534,
45535,
},
["Dispel Freed Soldier Debuff"] = {
45522,
},
["Freed Soldier Debuff"] = {
45523,
},
["被解救的战歌法师"] = {
45526,
},
["被解救的战歌萨满祭司"] = {
45527,
},
["尼鲁巴尔感染"] = {
45530,
},
["吞噬蔓延"] = {
45531,
},
["被解救的战歌苦工"] = {
45532,
},
["完成先祖仪式"] = {
45536,
},
["Cosmetic - Lightning Beam Channel"] = {
45537,
234430,
240106,
},
["霜纹布绷带"] = {
45545,
},
["厚霜纹布绷带"] = {
45546,
},
["美味炖鲸肉"] = {
45547,
},
["猛犸肉餐"] = {
45549,
},
["铲齿鹿排"] = {
45550,
},
["虫肉美食"] = {
45551,
},
["烘烤座狼"] = {
45552,
},
["犀牛热狗"] = {
45553,
},
["筵席"] = {
45554,
57301,
57337,
},
["猛犸肉大餐"] = {
45555,
},
["香嫩铲齿鹿排"] = {
45556,
},
["香辣虫肉汉堡"] = {
45557,
},
["焦烤座狼"] = {
45558,
},
["巨型犀牛热狗"] = {
45559,
},
["熏烤石鳞鲶鱼"] = {
45560,
},
["烧烤骨鳞鱼"] = {
45561,
},
["嫩煎虾虎鱼"] = {
45562,
},
["烤蚌背鱼"] = {
45563,
},
["熏烤鲑鱼"] = {
45564,
},
["煮水母"] = {
45565,
},
["腌制利齿青鱼"] = {
45566,
},
["水煮北地蚌背鱼"] = {
45567,
},
["爆炒鲑鱼"] = {
45568,
},
["烤鳐鱼"] = {
45569,
},
["帝王鳐鱼片"] = {
45570,
},
["香辣蓝色水母"] = {
45571,
},
["水墓"] = {
45574,
},
["猛犸火焰图腾"] = {
45575,
},
["Cosmetic - New Fire Beam Channel (Mouth)"] = {
45576,
},
["毒性喷吐"] = {
45577,
45592,
55700,
59019,
126669,
147535,
258945,
270479,
272699,
275743,
276219,
277201,
377335,
434133,
434135,
434137,
438618,
461630,
1249712,
1250640,
1268707,
1268804,
1288228,
1288231,
1288236,
1300393,
},
["火焰导能"] = {
45579,
45845,
46219,
74038,
74587,
74911,
74912,
78192,
110494,
412655,
},
["灵魂镣铐"] = {
45581,
105302,
105304,
170402,
316082,
321005,
321006,
321010,
321952,
323962,
324021,
354231,
358865,
},
["腐蚀之雾"] = {
45582,
45714,
45717,
45726,
45782,
46411,
},
["投掷侏儒手雷"] = {
45583,
},
["轰击"] = {
45585,
45633,
45635,
65091,
86140,
86143,
86144,
106866,
120199,
120202,
120559,
123685,
143543,
149964,
149965,
156640,
156641,
156657,
156659,
156660,
156821,
187331,
187333,
195462,
195465,
195467,
195486,
195491,
195495,
262283,
280193,
331387,
331388,
366223,
366224,
366279,
375319,
375689,
375690,
375691,
375768,
376609,
395421,
395423,
398944,
398945,
399044,
399045,
406110,
406705,
406706,
406784,
411732,
411733,
419181,
419182,
423574,
423575,
423669,
423738,
423739,
423741,
424095,
424124,
467503,
467504,
467505,
},
["Trigger Top Strafe"] = {
45586,
86139,
},
["蛛网弹"] = {
45587,
},
["蛛网之箭"] = {
45588,
},
["伊斯里克斯的甲壳"] = {
45593,
},
["因波莉安的原始精华"] = {
45594,
},
["Boiling Point: Churn On Health Range"] = {
45596,
},
["Boiling Point: Simmer On Health Range"] = {
45597,
},
["Boiling Point: Churn Kill Credit"] = {
45598,
},
["Boiling Point: Simmer Kill Credit"] = {
45599,
},
["召唤飞毯"] = {
45600,
45601,
},
["乘坐飞毯"] = {
45602,
45603,
},
["解散飞毯"] = {
45604,
},
["Vision of Air: Kill Credit"] = {
45605,
},
["卡加尼舒的神像"] = {
45606,
},
["Kaganishu's Fetish Trigger"] = {
45607,
},
["天灾射线"] = {
45609,
45612,
45613,
45615,
},
["花粉"] = {
45610,
55067,
1258018,
},
["奥术锁链"] = {
45611,
},
["天灾伪装"] = {
45614,
51966,
52191,
52842,
},
["侦测隐蔽的玩家"] = {
45617,
},
["Trigger Middle Strafe"] = {
45622,
86138,
},
["Trigger Bottom Strafe"] = {
45623,
86136,
},
["Arcane Chains: Character Force Cast"] = {
45625,
},
["Arcane Chains: Summon Chained Mage Hunter"] = {
45626,
},
["Temple A Credit"] = {
45627,
},
["Temple B Credit"] = {
45628,
},
["Temple C Credit"] = {
45629,
},
["Arcane Chains: Chain Channel"] = {
45630,
},
["Cosmetic - Enslave Chains Self"] = {
45631,
},
["Enslaved Arcane Chains: Character Force Cast"] = {
45632,
},
["催眠魔杖"] = {
45634,
},
["海之迷雾"] = {
45637,
49907,
},
["火炬杂耍"] = {
45638,
},
["躲避"] = {
45639,
425857,
425860,
1233678,
1233798,
},
["暗影幻象"] = {
45640,
217040,
217043,
217044,
217208,
217209,
249242,
249244,
249245,
},
["火焰之花"] = {
45641,
45642,
106414,
106547,
106551,
},
["Cosmetic - Create Engineering Item"] = {
45643,
},
["Juggle Torch (Catch)"] = {
45644,
},
["Abduction: Quest Completion"] = {
45651,
},
["放置先知埃恩雷的图腾"] = {
45653,
},
["净化天灾之锅"] = {
45655,
},
["Cauldron Purification (Periodic)"] = {
45656,
},
["千魂之暗"] = {
45657,
46605,
238999,
239112,
239129,
239216,
243949,
},
["召唤迷雾"] = {
45658,
66308,
209154,
},
["Throw Torch OLD"] = {
45660,
},
["瘟疫喷泉"] = {
45663,
},
["军团闪电"] = {
45664,
191472,
},
["超级缩小射线枪原型机"] = {
45668,
51912,
},
["扔火炬"] = {
45669,
46747,
102538,
104506,
115833,
117805,
219843,
224735,
224736,
224737,
254058,
257058,
259507,
264890,
265883,
282532,
283397,
291606,
296005,
296006,
296007,
296071,
320628,
331621,
339045,
356343,
382747,
443565,
474393,
1220556,
1227633,
1239721,
},
["Juggle Torch (Catch, Quest)"] = {
45671,
},
["更大！"] = {
45673,
45674,
1289455,
},
["Juggle Torch (Quest, Missed)"] = {
45676,
},
["黄色"] = {
45677,
45678,
243762,
261137,
},
["更大"] = {
45681,
45682,
},
["变形术：机灵鬼沃比斯波基"] = {
45683,
45684,
},
["Hah... : Magnataur On Death 2"] = {
45685,
},
["Hah... : Magnataur Kill Credit"] = {
45686,
},
["Juggle Torch (Quest, Missed, Explosion Visual)"] = {
45690,
},
["Hah... : Magnataur On Death 1"] = {
45691,
},
["使用海象人的火炬"] = {
45692,
},
["接住火炬"] = {
45693,
},
["拉姆瑟船长的特酿啤酒"] = {
45694,
45695,
},
["Give Torch (without missile, Quest)"] = {
45696,
},
["真银渔线"] = {
45697,
},
["失败的烈焰"] = {
45699,
},
["远古水手的复苏"] = {
45700,
},
["神经刺针穿刺"] = {
45702,
},
["古代水手的召唤"] = {
45703,
},
["Naked Caravan Guard - Master Transform"] = {
45713,
},
["火炬投掷训练"] = {
45716,
},
["火炬投掷训练成功"] = {
45719,
46651,
},
["Has Training Torch"] = {
45722,
},
["目标指示"] = {
45723,
},
["击中火盆！"] = {
45724,
},
["Display Blood Globe"] = {
45727,
},
["召唤爆竹"] = {
45728,
},
["投掷爆竹"] = {
45729,
},
["锋利的鱼钩"] = {
45731,
},
["火炬投掷"] = {
45732,
79779,
141771,
142562,
446650,
},
["Arcane Chains: Chain Channel II"] = {
45735,
},
["穆图的视界"] = {
45736,
},
["烈焰之刺"] = {
45737,
45740,
45741,
56091,
209499,
446242,
454535,
},
["Abduction: Quest Complete (Force Cast)"] = {
45739,
},
["放置战歌旗帜"] = {
45742,
},
["战斗霸权"] = {
45743,
},
["It Was The Orcs, Honest!: Plant Banner Kill Credit"] = {
45744,
},
["战歌机枪"] = {
45745,
45747,
},
["烈焰之刺爆炸"] = {
45746,
},
["布署战歌地雷"] = {
45749,
45751,
45752,
45753,
45754,
45755,
45756,
45757,
},
["地雷障碍"] = {
45750,
},
["战歌兽人伪装"] = {
45759,
45760,
45762,
},
["虚空碎裂"] = {
45765,
245736,
254583,
260199,
274242,
277525,
309894,
309997,
317021,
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
1246585,
1246731,
1296447,
1296455,
1296456,
},
["地雷爆炸"] = {
45768,
49321,
156380,
262348,
269560,
275096,
278944,
279826,
306209,
313667,
390578,
463740,
470687,
},
["太阳之井的光辉"] = {
45769,
},
["天灾感染"] = {
45771,
46708,
},
["暗影灌注"] = {
45772,
71516,
92048,
92050,
92716,
92749,
170180,
184237,
198943,
271814,
292828,
308083,
409340,
409341,
410653,
440626,
1277554,
1293968,
1298490,
},
["Cosmetic - Divine Shield Blue"] = {
45775,
},
["Salrand's Beam"] = {
45777,
},
["魔火分裂"] = {
45779,
},
["投掷蓝玉护盾炸药"] = {
45780,
},
["召唤邪焰魔"] = {
45781,
46464,
},
["邪恶镜像克隆"] = {
45785,
},
["痛苦之链"] = {
45788,
332216,
332217,
332223,
332951,
358773,
358774,
358775,
358776,
358777,
358780,
358782,
365209,
365212,
365219,
365221,
365222,
366946,
366947,
369808,
},
["Summoning Test Spell"] = {
45789,
},
["召唤蓝玉护盾炸药"] = {
45791,
},
["Juggle Torch (Other, Slow)"] = {
45792,
196714,
},
["划船"] = {
45795,
234449,
288893,
288908,
1261691,
1261791,
1261792,
},
["蓝玉之盾爆炸"] = {
45796,
},
["橙色辐射"] = {
45797,
45857,
},
["Custom 04 State"] = {
45798,
},
["Custom 05 State"] = {
45799,
},
["Custom 08 State"] = {
45800,
},
["死亡的士兵"] = {
45801,
},
["召唤畸变者"] = {
45802,
},
["Custom Impact 06"] = {
45803,
},
["Custom Impact 07"] = {
45804,
},
["释放畸变者"] = {
45805,
45949,
},
["Juggle Torch (Other, Medium)"] = {
45806,
196716,
},
["打开天灾牢笼"] = {
45807,
},
["哈克娅的锁链"] = {
45808,
51577,
51579,
1261793,
1261794,
1261795,
},
["Summon Salrand's Lockbox"] = {
45809,
},
["Cosmetic - Egg State"] = {
45814,
},
["Juggle Torch (Other, Fast)"] = {
45816,
196717,
},
["Plague Cauldron Beam"] = {
45820,
},
["冰血将领"] = {
45822,
},
["哨塔高地将领"] = {
45823,
},
["西部霜狼将领"] = {
45824,
},
["蓝色烈焰之环"] = {
45825,
},
["东部霜狼将领"] = {
45826,
},
["丹巴达尔北部将领"] = {
45828,
},
["丹巴达尔南部将领"] = {
45829,
},
["石炉将领"] = {
45830,
},
["冰翼将领"] = {
45831,
},
["蓝龙之力"] = {
45833,
224119,
},
["赫米萨的净化之种"] = {
45834,
},
["比希的中和药粉"] = {
45835,
},
["召唤蓝龙"] = {
45836,
384927,
},
["Stop the Plague/There's Something...: Kill Credit"] = {
45837,
},
["龙类免疫"] = {
45838,
},
["蓝龙的复仇"] = {
45839,
},
["Ride Helmsman's Ship (Captain)"] = {
45841,
},
["Imprisoned Sorcerer (Quest Invis)"] = {
45842,
},
["Imprisoned Sorcerer (Detect Quest Invis)"] = {
45844,
},
["冰霜导能"] = {
45846,
75427,
110492,
117435,
176071,
192353,
194346,
258684,
369405,
374813,
384966,
1221449,
1303852,
},
["蓝龙之盾"] = {
45848,
47314,
},
["Camera Shake - Tremor"] = {
45849,
69235,
155371,
},
["食尸鬼召唤"] = {
45850,
45861,
},
["Cosmetic - Dragon's Breath"] = {
45852,
389126,
},
["调查虫孔"] = {
45853,
},
["捆绑囚犯"] = {
45854,
},
["毒气新星"] = {
45855,
},
["龙息：急速"] = {
45856,
49725,
},
["龙息：恢复"] = {
45860,
},
["Cosmetic - Incinerate to Random Target"] = {
45863,
},
["灵魂飞弹"] = {
45864,
72585,
217386,
233447,
270475,
270476,
306872,
352700,
1214659,
1214661,
1214671,
1214788,
1214824,
1214825,
1214856,
1214858,
1214859,
1214881,
1214888,
1214901,
1214978,
1214979,
1214981,
1214982,
1215035,
1215038,
1219156,
1219159,
1219160,
1219168,
1219169,
1219170,
},
["Talramas Soul Relay"] = {
45867,
},
["Periodic Random Lightning (20 yd, 1 sec)"] = {
45869,
386106,
},
["Arcane / Lightning Charge Power State"] = {
45870,
},
["Arcane / Lightning Charge Power State (0.1 scale)"] = {
45871,
},
["Mount Main State"] = {
45873,
},
["Mount Dismount"] = {
45874,
},
["乘坐科多兽"] = {
45875,
},
["奔踏"] = {
45876,
45901,
46384,
46385,
55218,
55219,
55220,
55221,
59823,
81022,
131538,
149957,
150912,
150914,
150917,
150948,
151357,
151358,
151359,
151361,
155247,
155248,
155416,
155531,
165622,
165625,
165631,
165635,
229696,
229697,
229698,
373347,
383825,
395217,
458365,
458368,
458377,
458384,
458387,
463578,
463579,
463580,
463582,
1250068,
1254944,
1258344,
1258345,
1262010,
1262064,
1262090,
1288472,
1288476,
1301392,
1301395,
},
["递交科多兽"] = {
45877,
},
["琥珀悬到蓝玉营地"] = {
45883,
},
["Summon Brutallus Death Cloud"] = {
45884,
},
["暗影之刺"] = {
45885,
46589,
46680,
170567,
376914,
401422,
403699,
},
["灼烧元素"] = {
45887,
236884,
},
["火元素专注"] = {
45888,
},
["火元素冲击"] = {
45889,
},
["灼烧焰灵"] = {
45890,
},
["邪恶镜像召唤"] = {
45891,
},
["邪恶镜像"] = {
45892,
330939,
332909,
333979,
339178,
366166,
},
["邪恶镜像职业"] = {
45893,
},
["Extra Damage Debuff"] = {
45899,
},
["鲜血打击"] = {
45902,
52374,
52377,
59130,
60945,
61696,
220890,
},
["选取火炬目标"] = {
45907,
},
["受难之盾"] = {
45908,
50329,
},
["战斗法师龙类火球"] = {
45913,
},
["Remove Carried Flags"] = {
45919,
},
["On Getry's Quest"] = {
45924,
},
["Ahune - Summoning Rhyme Aura"] = {
45926,
},
["召唤战友"] = {
45927,
},
["Ahune - Summoning Rhyme Spell 1"] = {
45928,
},
["Ahune - Summoning Rhyme Spell 3"] = {
45929,
},
["Ahune - Summoning Rhyme Spell, make bonfire"] = {
45930,
},
["打开咕戈布咕的盒子"] = {
45932,
},
["打开布戈布咕的盒子"] = {
45933,
},
["黑暗魔"] = {
45934,
45936,
45943,
45944,
},
["Cosmetic - Chain Lightning (Impact - Self only)"] = {
45935,
},
["Ahune - Summoning Visual 1"] = {
45937,
},
["Ahune - Summoning Visual 1.5"] = {
45938,
},
["Summon Ahune's Loot"] = {
45939,
},
["艾瓦诺尔的牢房锁链"] = {
45940,
},
["Summon Ahune's Loot Missile"] = {
45941,
},
["召唤奥卢维斯"] = {
45942,
},
["Ahune - Slippery Floor"] = {
45945,
},
["你摔倒了！"] = {
45946,
},
["滑倒"] = {
45947,
110207,
134535,
142752,
152583,
301217,
301227,
301611,
301612,
331381,
338762,
391295,
},
["油污"] = {
45948,
52561,
},
["Summon Minion 1"] = {
45951,
},
["Summon Minion 2"] = {
45952,
},
["Summon Minion 3"] = {
45953,
},
["埃霍恩之盾"] = {
45954,
},
["Minion Despawn Control Aura"] = {
45955,
},
["联盟信号"] = {
45956,
45958,
},
["护送联盟逃兵"] = {
45957,
45961,
45981,
},
["星界风暴"] = {
45959,
},
["虚空蒸汽闪电"] = {
45960,
},
["血孢光环"] = {
45962,
},
["召唤联盟逃兵"] = {
45963,
45975,
},
["Find Opening Visual"] = {
45964,
},
["Ghostbusters Beam"] = {
45967,
},
["Plane Spot Taken -> Potential Advance Message"] = {
45968,
},
["Plane Spot Available -> Potential Message"] = {
45969,
},
["Plane Check for Available"] = {
45970,
},
["地面火箭"] = {
45971,
74284,
131000,
},
["炸弹爆炸"] = {
45972,
65779,
69370,
69618,
155338,
166680,
196034,
273209,
275558,
},
["召唤钢铁之门飞行器"] = {
45973,
},
["打开传送门"] = {
45976,
45977,
46811,
190586,
190587,
200596,
318897,
327154,
327625,
327626,
327627,
327628,
327629,
327630,
327631,
350470,
352404,
},
["召唤虚空戒卫召唤者"] = {
45978,
},
["元素之光"] = {
45979,
},
["物质转换注射器"] = {
45980,
},
["召唤难民的父亲"] = {
45982,
},
["Player Force Cast"] = {
45983,
46486,
},
["温暖的双手"] = {
45984,
},
["Spore Roast"] = {
45986,
},
["血孢之抑"] = {
45987,
},
["召唤虚空戒卫"] = {
45988,
},
["Summon Void Sentinel Summoner Visual"] = {
45989,
},
["搜集油料"] = {
45990,
},
["召唤采油器"] = {
45991,
},
["Taxi - Amber Ledge to Beryl Point Platform"] = {
45992,
},
["防御坦克炮弹"] = {
45993,
},
["Open Portal Periodic"] = {
45994,
},
["血孢之祸"] = {
45995,
45997,
46010,
},
["黑暗"] = {
45996,
46268,
46269,
109413,
116575,
117701,
137382,
137393,
138682,
138683,
138684,
196718,
203130,
203131,
207759,
209426,
228383,
232006,
232007,
288557,
307807,
309906,
311657,
312160,
320420,
336254,
339511,
340334,
347403,
348426,
360163,
360167,
361628,
397309,
397310,
397311,
398130,
398131,
398132,
444413,
457443,
457504,
462021,
473435,
1271537,
1271605,
1271606,
1271649,
1271809,
1276793,
1277239,
1279379,
1279380,
},
["Darkness Periodic"] = {
45998,
},
["Darkness Pre-effect"] = {
45999,
},
["召唤黑暗魔"] = {
46000,
46001,
46002,
46003,
46004,
46005,
46006,
46007,
46263,
},
["负能量"] = {
46008,
46285,
46289,
230329,
},
["Negative Energy Periodic"] = {
46009,
46284,
},
["油污（小）"] = {
46011,
},
["血孢之毒"] = {
46012,
},
["召唤大法师艾瓦诺尔"] = {
46013,
},
["击飞"] = {
46014,
49722,
52029,
52063,
64020,
64022,
97616,
140687,
140688,
150873,
150874,
171664,
412473,
430865,
1243610,
},
["Black Beam"] = {
46015,
46016,
},
["召唤地震器"] = {
46017,
},
["传送：灵魂世界"] = {
46019,
},
["传送：正常世界"] = {
46020,
},
["召唤菲兹兰克幸存者"] = {
46022,
},
["超声波螺丝刀"] = {
46023,
},
["Robot Reprogrammed Kill Credit"] = {
46027,
},
["Player Force Cast - 55-D Collect-a-tron"] = {
46032,
},
["召唤重新编程的回收机器人55-D型"] = {
46034,
},
["召唤狂暴者"] = {
46037,
46040,
83701,
},
["召唤怒火法师"] = {
46038,
46039,
},
["Summon Blood Elves Periodic"] = {
46041,
},
["Summon Blood Elves Script"] = {
46050,
},
["Torch Toss (land)"] = {
46054,
},
["Increased Spell Penetration 43"] = {
46055,
},
["Player Force Cast - Defendo-tank 66D"] = {
46057,
},
["召唤重新编程的防御坦克66D型"] = {
46058,
},
["Increased Spell Penetration 40"] = {
46060,
},
["Player Force Cast - Scavenge-bot 004-A8"] = {
46062,
},
["召唤重新编程的清除机器人004-A8型"] = {
46063,
},
["琥珀崖到考达拉"] = {
46064,
},
["Player Force Cast - Scavenge-bot 005-B6"] = {
46065,
},
["召唤重新编程的清除机器人005-B6型"] = {
46066,
},
["Player Force Cast - Sentry Bot 57-K"] = {
46067,
},
["召唤重新编程的警戒机器人57-K型"] = {
46068,
},
["火炬投掷训练失败"] = {
46070,
},
["召唤虚空爪牙"] = {
46071,
},
["放置狼饵"] = {
46072,
},
["刚刚吃饱"] = {
46073,
},
["移除火炬"] = {
46074,
46084,
},
["召唤狼粪"] = {
46075,
},
["Archmage Evanor (Quest Invis)"] = {
46076,
},
["Shroud of the Death Cultist"] = {
46077,
},
["正义的洞察"] = {
46078,
},
["Detect Archmage Evanor (Detect Quest Invis)"] = {
46079,
},
["Flame Touched"] = {
46080,
},
["火炬接收训练成功"] = {
46081,
46654,
},
["Juggle Torch (Catch, Quest Accepted)"] = {
46083,
},
["放置假冒毛皮"] = {
46085,
},
["Shadow Pulse Periodic"] = {
46086,
},
["暗影脉冲"] = {
46087,
78649,
78650,
183173,
1231341,
},
["召唤孤独的难民"] = {
46094,
},
["法术之怒"] = {
46102,
},
["Midsummer - Ahune - Summon Minion, Lower"] = {
46103,
},
["被捕获！"] = {
46104,
121970,
125822,
125824,
218191,
276755,
356336,
356340,
378456,
389570,
431950,
},
["Torch Toss (Shadow)"] = {
46105,
},
["奇迹治疗罩XT68型"] = {
46106,
},
["审判者护目镜3000型"] = {
46107,
},
["超级治疗射线9000型"] = {
46108,
},
["超级月光放大护目镜"] = {
46109,
},
["源生同频护目镜"] = {
46110,
},
["湮灭全视护目镜"] = {
46111,
},
["闪电蚀刻护目镜"] = {
46112,
},
["必中护目镜V3.0"] = {
46113,
},
["伤害投射护目镜"] = {
46114,
},
["硬化氪金护目镜"] = {
46115,
},
["四核死亡一击护目镜X44型"] = {
46116,
},
["Torch Toss (Shadow), Fast"] = {
46117,
},
["Torch Toss (Shadow), Medium"] = {
46118,
},
["仁德会的祝福"] = {
46119,
},
["Torch Toss (Shadow), Slow"] = {
46120,
},
["Torch Toss (Shadow), Self"] = {
46121,
},
["熔铸能量指环"] = {
46122,
},
["涌动生命指环"] = {
46123,
},
["硬化氪金指环"] = {
46124,
},
["阳炎坠饰"] = {
46125,
},
["涌动生命护符"] = {
46126,
},
["硬化氪金项链"] = {
46127,
},
["阳炎护手"] = {
46128,
},
["永恒光芒之手"] = {
46129,
},
["阳炎之袍"] = {
46130,
},
["永恒光芒长袍"] = {
46131,
},
["骄阳之皮革护手"] = {
46132,
},
["凤凰飞羽手套"] = {
46133,
},
["永生幽暗手套"] = {
46134,
},
["炙日鳞片手套"] = {
46135,
},
["骄阳之皮革胸甲"] = {
46136,
},
["凤凰的拥抱"] = {
46137,
},
["烈日暗影甲胄"] = {
46138,
},
["炙日鳞片胸甲"] = {
46139,
},
["圣日护手"] = {
46140,
},
["硬化氪金拳甲"] = {
46141,
},
["圣日胸甲"] = {
46142,
},
["Summon Minion Missile, Minion 2"] = {
46143,
},
["硬化氪金战甲"] = {
46144,
},
["寒冷拍击"] = {
46145,
46198,
},
["[PH] Ahune  Spanky Hands"] = {
46146,
},
["Karen Eats"] = {
46147,
},
["Energy Bolt Periodic"] = {
46156,
},
["仁德会点燃器"] = {
46157,
},
["仁德会点火器"] = {
46158,
},
["震击屏障"] = {
46165,
337824,
337825,
},
["召唤飞行员徽章"] = {
46166,
},
["Planning for the Future: Create Snowfall Glade Pup Cover"] = {
46167,
},
["宠物点心"] = {
46168,
},
["破坏飞行器"] = {
46171,
},
["Summon Minion Missile, Higher"] = {
46176,
},
["打开所有传送门"] = {
46177,
},
["Transform Visual Missile"] = {
46178,
46208,
},
["Unstable Living Flare Cosmetic"] = {
46196,
},
["X-51虚空火箭"] = {
46197,
},
["X-51虚空火箭特别加强版"] = {
46199,
},
["Mammoth Calf Credit"] = {
46200,
},
["摧毁猛犸陷阱"] = {
46201,
},
["地精天气制造机"] = {
46203,
},
["Transform Visual Missile Periodic"] = {
46205,
},
["Upper Deck - Rocket Mount"] = {
46206,
},
["召唤熵魔"] = {
46217,
46818,
},
["燃烧毁灭"] = {
46218,
47287,
},
["动物的血渍"] = {
46221,
46222,
},
["Entropius Cosmetic Spawn"] = {
46223,
},
["Cosmetic - Huge Explosion - Test"] = {
46225,
},
["免疫勋章"] = {
46227,
},
["Black Hole Passive"] = {
46228,
},
["召唤炽热的地狱火"] = {
46229,
},
["Black Hole Effect"] = {
46230,
},
["Mammoth Calf Escort Credit"] = {
46231,
},
["召唤猛犸幼兽"] = {
46232,
46233,
},
["兽之宁静"] = {
46234,
},
["Black Hole Visual 2"] = {
46235,
},
["Close Opening Visual"] = {
46236,
},
["解散猛犸幼兽"] = {
46237,
},
["奇点"] = {
46238,
171346,
171350,
171355,
186549,
362207,
362213,
363634,
363773,
365667,
1217454,
1217457,
},
["召唤邪魔卫士"] = {
46241,
},
["Black Hole Summon Visual"] = {
46242,
},
["召唤影刃死亡使者"] = {
46245,
46246,
},
["Black Hole Summon Visual 2"] = {
46247,
},
["乘坐雄性长毛猛犸象"] = {
46260,
},
["Void Zone Periodic"] = {
46262,
},
["Void Zone Effect"] = {
46264,
},
["Void Zone Pre-effect Visual"] = {
46265,
},
["燃烧法力"] = {
46266,
46267,
},
["沃舒古云雾隐形"] = {
46272,
},
["多相光谱护目镜"] = {
46273,
46808,
},
["掠食者嘲讽"] = {
46276,
},
["制造痛苦"] = {
46277,
46278,
75590,
76497,
},
["收集多相数据"] = {
46281,
},
["黑洞"] = {
46282,
62168,
62169,
138601,
138605,
169851,
172610,
183790,
186546,
186547,
229042,
229044,
371919,
371920,
371921,
419754,
419761,
419970,
419989,
420104,
420107,
420184,
1214719,
1222199,
1222274,
1222305,
1224400,
1230169,
1232987,
1233399,
1241228,
1246786,
1247807,
1262283,
1290082,
1296955,
1298741,
},
["Razorthorn Pet Dismiss Heartbeat"] = {
46286,
},
["地狱火防御"] = {
46287,
},
["触须横扫"] = {
46290,
93708,
},
["灾难气息"] = {
46292,
},
["天灾疲倦"] = {
46294,
},
["亡灵之毒"] = {
46296,
},
["收缩"] = {
46298,
79129,
},
["意志动摇"] = {
46299,
},
["基鲁的胜利之歌"] = {
46302,
},
["制造魔火碎片"] = {
46306,
},
["Scrying Orb Kill Credit"] = {
46307,
},
["Find Opening Impact Visual"] = {
46309,
},
["掉落战戟"] = {
46310,
},
["NPC Juggle Torch (Catch)"] = {
46313,
},
["Ahune - Slippery Floor Ambient"] = {
46314,
1249156,
},
["猛犸冲锋"] = {
46315,
55982,
390778,
390780,
391735,
392589,
394014,
},
["雷霆怒吼"] = {
46316,
254872,
322093,
},
["猛犸践踏"] = {
46317,
55980,
457660,
},
["Captured Totem Credit Master"] = {
46318,
},
["Slippery Floor Ambient Periodic"] = {
46320,
},
["NPC Juggle Torch"] = {
46321,
},
["NPC Juggle Torch (Juggling)"] = {
46322,
350639,
},
["Captured Totem (Aux)"] = {
46323,
},
["NPC Juggle Torch (No Catch)"] = {
46325,
},
["NPC Juggle Torch II"] = {
46326,
350640,
},
["Captured Totem (Aux2)"] = {
46328,
},
["Sunwell Camera Bind Sight"] = {
46330,
},
["Trainer: Untrain Talents"] = {
46331,
},
["仲夏火焰吐息"] = {
46332,
},
["Find Opening Beam End"] = {
46333,
},
["召唤尼达尔"] = {
46335,
},
["Beam Attack against Ahune"] = {
46336,
},
["螃蟹伪装"] = {
46337,
},
["召唤珍妮"] = {
46338,
},
["篝火伪装"] = {
46339,
},
["箱子负载"] = {
46340,
},
["Find Opening Visual Trigger"] = {
46341,
},
["掉落箱子"] = {
46342,
},
["传送到时光之穴"] = {
46343,
},
["Find Opening Visual Trigger (Channel)"] = {
46345,
},
["难以抵挡的诱惑"] = {
46346,
48580,
},
["减速怪物"] = {
46348,
},
["熔炼硬化氪金"] = {
46353,
},
["Trigger Jenny Credit"] = {
46357,
},
["Give Jenny Credit"] = {
46358,
},
["Summon Ice Spear Bunny"] = {
46359,
},
["寒冰之矛击退"] = {
46360,
},
["强化捕网"] = {
46361,
},
["递交急救箱"] = {
46362,
},
["Beam Attack against Ahune 2"] = {
46363,
},
["安薇娜的牢笼"] = {
46367,
},
["吹响塞纳里奥号角"] = {
46368,
},
["Summon Ice Spear Object"] = {
46369,
},
["Ice Spear Control Aura"] = {
46371,
},
["Ice Spear Target Picker"] = {
46372,
},
["Windsoul Totem Periodic"] = {
46373,
},
["风魂图腾光环"] = {
46374,
},
["An Innocent Disguise: Quest Complete"] = {
46375,
},
["气之魂"] = {
46376,
},
["Totem Kill Credit"] = {
46377,
},
["Windsoul Credt"] = {
46378,
},
["放置风魂图腾"] = {
46379,
},
["Summon Minion Missile, Minion 3"] = {
46382,
},
["塞纳里奥眩晕"] = {
46383,
},
["熟化鹿皮"] = {
46387,
},
["东侧霜狼哨塔之力"] = {
46388,
},
["霜狼之力"] = {
46389,
350607,
},
["雷矛的荣耀"] = {
46390,
46391,
},
["专注打击"] = {
46392,
82615,
82616,
107850,
107851,
116525,
116990,
124982,
124983,
206891,
212625,
245331,
255628,
255632,
265371,
384760,
472047,
},
["猛攻"] = {
46393,
98507,
201139,
201141,
},
["寒冰轰炸"] = {
46396,
},
["寒冰轰击"] = {
46397,
},
["Ice Bombardment Dest Picker"] = {
46398,
},
["能量转移"] = {
46399,
58187,
58270,
217933,
263336,
263349,
263350,
311264,
311265,
450631,
1236240,
1236243,
1236252,
1261944,
},
["Steam Weapon"] = {
46400,
},
["Cosmetic - Cannon Impact"] = {
46401,
78227,
},
["埃霍恩出现"] = {
46402,
},
["迅捷黎明石"] = {
46403,
},
["坚强水玉"] = {
46405,
},
["苦痛冲击"] = {
46406,
46887,
341143,
352248,
},
["Minion 2 Beam, Self Root"] = {
46408,
},
["安薇娜能量吸取"] = {
46410,
},
["埃霍恩自我昏迷"] = {
46416,
},
["Master the Storm: Storm Tempest On Health Range"] = {
46417,
},
["Master the Storm: Storm Tempest Kill Credit"] = {
46418,
},
["Cosmetic - Explosion"] = {
46419,
60081,
76841,
290828,
290829,
294893,
},
["Event - END"] = {
46420,
},
["Event - Shamans find opening"] = {
46421,
},
["Event - Shamans look for opening"] = {
46422,
},
["大雪"] = {
46423,
246791,
},
["尼尼"] = {
46425,
},
["莫莫"] = {
46426,
},
["统御"] = {
46427,
61343,
79318,
94211,
95900,
116100,
145632,
300421,
301064,
319231,
328865,
359072,
359076,
359515,
359526,
359593,
359690,
362075,
367431,
386831,
387606,
395102,
396275,
398150,
1252846,
1252848,
1252860,
1252861,
1260216,
1260217,
1273084,
1273085,
1273086,
1281780,
1281783,
},
["Weakness to Lightning: Quest Accept Force Cast"] = {
46429,
},
["生命同步"] = {
46430,
},
["Ahune Spank Knockback and Snow"] = {
46433,
},
["Display Transport Globe"] = {
46439,
},
["黑暗闪现"] = {
46442,
},
["Weakness to Lightning: Kill Credit Direct to Player"] = {
46443,
},
["Weakness to Lightning: Cast on Master Script Effect"] = {
46444,
},
["Weakness to Lightning: Kill Credit from Pet"] = {
46445,
},
["Weakness to Lightning: Cancel Power of the Storm Aura"] = {
46446,
},
["Portal Effect: Lower Naxxanar"] = {
46447,
},
["Portal Effect: Upper Naxxanar"] = {
46448,
47277,
},
["Portal Effect: Temple City"] = {
46449,
},
["Portal: Lower Naxxanar"] = {
46450,
},
["Portal: Upper Naxxanar (Horde)"] = {
46451,
},
["Portal: Temple City of En'kilah"] = {
46452,
},
["冰雹之寒"] = {
46458,
46576,
},
["刺客印记"] = {
46459,
143480,
145561,
},
["Hailstone Chill, Internal"] = {
46465,
},
["传送和变形"] = {
46473,
},
["安薇娜的牺牲"] = {
46474,
},
["启动炎刃保卫者"] = {
46475,
},
["已激活炎刃保卫者"] = {
46476,
},
["Naxxanar Beam 1"] = {
46477,
},
["疾病重创"] = {
46481,
},
["Naxxanar Beam 2"] = {
46482,
},
["传染病"] = {
46483,
46484,
},
["祖母的捕魂器"] = {
46485,
},
["召唤侏儒的灵魂"] = {
46488,
},
["Naxxanar Beam 3"] = {
46521,
},
["寒冷爆发"] = {
46541,
},
["寒冷光环"] = {
46542,
46885,
236589,
236590,
373817,
395953,
},
["召唤手推车"] = {
46545,
},
["激活交叉空间重塑器"] = {
46547,
},
["Chill, Internal Shifter"] = {
46549,
},
["Weakness to Lightning: On Quest Complete"] = {
46550,
},
["斩杀射击"] = {
46557,
},
["神圣形态"] = {
46565,
248948,
},
["强风打击"] = {
46568,
88060,
88061,
138764,
145375,
286540,
330389,
385036,
444957,
470182,
},
["[DND] Ribbon Pole Dancer XP"] = {
46570,
},
["点燃谷物"] = {
46574,
},
["召唤致远郡谷物"] = {
46575,
},
["受伤"] = {
46577,
77619,
96691,
97424,
119812,
120151,
130763,
130851,
138919,
138920,
145350,
148128,
155569,
163790,
168215,
170027,
182726,
186049,
189201,
190251,
191344,
191483,
197704,
198115,
200536,
208619,
209720,
214528,
218268,
219413,
224111,
224547,
227009,
229079,
233061,
233537,
233839,
235560,
245970,
246309,
250085,
253801,
255521,
255800,
258141,
261835,
264335,
267154,
273873,
279598,
282382,
284887,
284888,
297249,
297945,
298676,
298686,
298687,
300342,
303714,
309890,
310672,
316842,
330726,
336702,
342271,
346304,
350661,
352852,
352980,
354060,
355453,
365354,
370226,
373659,
376708,
377142,
377945,
384892,
400221,
400363,
403831,
405388,
406717,
421805,
423371,
425050,
426863,
429895,
430252,
431433,
432546,
434087,
434094,
439663,
449762,
450011,
450014,
457023,
463181,
464179,
464180,
469737,
471685,
1213275,
1213280,
1225980,
1231078,
1232107,
1232120,
1237385,
1239143,
1241225,
1254652,
1254653,
1254654,
1265409,
1267027,
1277862,
1289046,
1300800,
1300807,
1301648,
1301650,
1303807,
1303841,
},
["死亡霜冻"] = {
46578,
46579,
46629,
46662,
},
["Cosmetic - Eat"] = {
46581,
394615,
},
["Cosmetic - Drink"] = {
46583,
70620,
},
["Almost Dead"] = {
46586,
},
["寒冰之矛"] = {
46588,
},
["Ninja Grenade [PH]"] = {
46590,
},
["召唤埃霍恩军官"] = {
46592,
},
["Wisp Flight Missile and Beam"] = {
46593,
},
["Summon Ice Stone Lieutenant, Trigger"] = {
46595,
},
["永恒之盾"] = {
46596,
},
["永恒之大地风暴钻石"] = {
46597,
},
["Ride Vehicle Hardcoded"] = {
46598,
86319,
125095,
125684,
237873,
292280,
305112,
471444,
},
["凤凰宝宝"] = {
46599,
179160,
},
["灰烬天火法力"] = {
46600,
},
["灰烬之天火钻石"] = {
46601,
},
["Force Wisp Flight Missile"] = {
46603,
},
["Tillinghast's Plague Canister Dummy"] = {
46606,
},
["雏龙之刺"] = {
46607,
156973,
},
["红龙之血"] = {
46620,
},
["座狼坐骑"] = {
46621,
},
["Summon Ahune's Loot, Heroic"] = {
46622,
},
["Summon Ahune's Loot Missile, Heroic"] = {
46623,
},
["Green Tendril Beam"] = {
46624,
},
["扫翼"] = {
46625,
46626,
46627,
373725,
373734,
373737,
},
["迅捷白色陆行鸟"] = {
46628,
},
["火炬投掷练习"] = {
46630,
},
["乘坐座狼"] = {
46631,
},
["Player Dummy to Blue Drake"] = {
46641,
},
["5,000金币"] = {
46642,
},
["冰霜之镰"] = {
46643,
207230,
283556,
372331,
1230930,
1230933,
1237388,
1237652,
},
["宠物忠诚度和快乐值全满"] = {
46649,
},
["打开布鲁塔卢斯后门"] = {
46650,
46652,
},
["地狱咆哮的勇士"] = {
46655,
46656,
},
["牦牛村撤离者"] = {
46657,
46658,
},
["召唤撤离者"] = {
46659,
46667,
},
["火元素熄灭"] = {
46660,
},
["大雪球"] = {
46661,
388573,
},
["Evacuee Random Action"] = {
46663,
46669,
},
["Cosmetic - Portal Beam"] = {
46664,
},
["Nexus Portal Beam"] = {
46665,
},
["耶！"] = {
46668,
98842,
134815,
290058,
290167,
423942,
},
["横贯冰原的怪物"] = {
46670,
},
["净化之焰"] = {
46671,
46672,
118940,
227435,
227439,
227440,
227441,
227442,
227443,
412900,
425261,
425262,
1286776,
1299023,
1299201,
1299208,
1299228,
1299247,
1299249,
1299407,
1300597,
1304640,
1320584,
},
["Capture Trigger"] = {
46673,
},
["被制伏"] = {
46675,
75039,
254703,
436142,
441439,
1289624,
},
["跨越横贯冰原"] = {
46676,
},
["撤离者抵达龙骨荒野"] = {
46677,
},
["Drake Vomit, Periodic"] = {
46678,
},
["Cosmetic - Low Poly Blue Fire"] = {
46679,
},
["熊肉串烧"] = {
46684,
},
["Borean Tundra - Quest - Thassarian Flay"] = {
46685,
},
["制造被驯服的迁跃兽"] = {
46686,
},
["多汁熊肉汉堡"] = {
46688,
},
["制造银月城烈焰"] = {
46689,
},
["制造埃索达烈焰"] = {
46690,
},
["被征服的雏龙"] = {
46691,
},
["Evacuee Despawn"] = {
46692,
},
["剥离光环"] = {
46693,
84680,
},
["上交雏龙"] = {
46696,
},
["轻便型超级火箭靴"] = {
46697,
},
["无需弹药"] = {
46699,
},
["Drake Completion Ping"] = {
46702,
},
["完成祭式"] = {
46703,
},
["莱洛拉斯的火球"] = {
46704,
},
["毁灭所有龙"] = {
46707,
},
["Has Completed all Torch Quests"] = {
46709,
},
["Set Flag: all torch returning quests are complete"] = {
46711,
},
["转化金属"] = {
46713,
},
["转化元素"] = {
46714,
},
["转化宝石"] = {
46715,
},
["宠物迁跃兽"] = {
46716,
},
["宠物蝙蝠"] = {
46717,
},
["宠物野猪"] = {
46718,
46758,
},
["宠物腐食鸟"] = {
46719,
},
["宠物豹"] = {
46720,
},
["宠物龙鹰"] = {
46721,
},
["宠物虚空鳐"] = {
46722,
},
["宠物猛禽"] = {
46723,
},
["宠物迅猛龙"] = {
46724,
},
["宠物掠食者"] = {
46725,
},
["宠物蝎子"] = {
46726,
},
["宠物蛇"] = {
46727,
},
["宠物蜘蛛"] = {
46728,
},
["宠物风蛇"] = {
46729,
},
["宠物狼"] = {
46730,
325767,
},
["Cosmetic - Punch"] = {
46731,
},
["Tap Check"] = {
46732,
46733,
},
["Spank - Knock To"] = {
46734,
},
["Spank - Force Bunny To Knock You To"] = {
46735,
},
["个人天气制造机"] = {
46736,
46737,
46738,
46739,
46740,
},
["传送光环"] = {
46750,
231399,
231402,
},
["Borean Tundra - Quest - Transform to Valanar"] = {
46753,
},
["Faction - Hates Self (10 sec.)"] = {
46761,
},
["推动奥术牢笼"] = {
46764,
},
["Self Visual - Sleep Until Cancelled  (DND)"] = {
46765,
},
["Cosmetic - Underwater Blood"] = {
46767,
},
["沉睡的士兵"] = {
46769,
},
["月神的流火"] = {
46770,
},
["烈焰灼热"] = {
46771,
},
["Planning for the Future: Create Snowfall Glade Pup"] = {
46773,
},
["雕像 - 天蓝宝石海龟"] = {
46775,
},
["雕像 - 氪金野猪"] = {
46776,
},
["雕像 - 赤尖蛇"] = {
46777,
},
["雕像 - 影歌猎豹"] = {
46778,
},
["雕像 - 海浪信天翁"] = {
46779,
},
["天蓝宝石海龟"] = {
46780,
},
["氪金野猪"] = {
46782,
},
["赤尖蛇"] = {
46783,
},
["影歌猎豹"] = {
46784,
},
["海浪信天翁"] = {
46785,
48983,
},
["埃霍恩的幽灵"] = {
46786,
},
["魔能之怒"] = {
46787,
},
["蓝色能量源"] = {
46789,
},
["Slay Loguhn: Quest Complete"] = {
46791,
},
["Slay Loguhn: Quest Completion Script"] = {
46792,
},
["激活能量源"] = {
46793,
},
["NPC Appearance - Earthen Ring Alliance"] = {
46794,
},
["NPC Appearance - Earthen Ring Horde"] = {
46795,
},
["蓝色火焰之盾"] = {
46796,
},
["Quest - Borean Tundra - Set Explosives Cart"] = {
46797,
},
["Quest - Borean Tundra - Summon Explosives Cart"] = {
46798,
},
["Quest - Borean Tundra - Summon Explosives Cart - Fire"] = {
46799,
},
["Quest - Borean Tundra - Summon Scourge Burrower"] = {
46800,
},
["打开沙塔斯传送门"] = {
46801,
},
["华丽水玉"] = {
46803,
},
["Dark Fire Shield State"] = {
46804,
},
["玛蒂苟萨的虚弱"] = {
46805,
},
["Make Ahune's Ghost Burst"] = {
46809,
},
["Frozen Core Gets Hit"] = {
46810,
},
["Taxi - Coldarra Ledge to Transitus Shield"] = {
46813,
},
["考达拉到永生之盾"] = {
46814,
},
["投掷石块"] = {
46815,
47320,
47332,
50843,
59742,
63392,
72593,
91998,
106081,
109308,
128603,
128606,
130060,
130775,
130777,
131191,
131575,
148449,
148457,
150918,
176891,
186148,
186923,
190601,
193374,
204094,
205157,
205747,
213086,
217889,
218192,
218894,
218895,
218896,
218897,
218898,
218899,
226186,
226232,
244891,
253325,
257656,
257657,
257658,
263208,
263209,
269124,
269652,
272620,
275778,
275829,
280323,
280554,
280556,
341463,
358228,
358229,
358230,
369055,
388182,
388183,
388843,
394948,
420497,
420499,
420648,
426613,
428893,
440452,
450180,
450338,
450452,
470050,
470054,
1270848,
1292233,
},
["制造伊斯利鲁克的图腾"] = {
46816,
},
["熵魔"] = {
46819,
},
["投掷树木"] = {
46820,
},
["太阳之井点燃！"] = {
46822,
},
["Madregos' End Aura"] = {
46823,
},
["Flame Warden Breadcrumb"] = {
46825,
},
["Flame Keeper Breadcrumb"] = {
46826,
},
["大型舞动烈焰"] = {
46827,
},
["Brazier Dance, Big"] = {
46828,
},
["Ribbon Pole Firework and Flame Patch"] = {
46829,
},
["Ribbon Pole Firework Launcher Aura, Long"] = {
46830,
},
["毒性法力"] = {
46831,
},
["骤蚀"] = {
46832,
},
["艾露恩之怒"] = {
46833,
64823,
103919,
105073,
105075,
202770,
202911,
202912,
202916,
202917,
211545,
211547,
238519,
241243,
281871,
357439,
365640,
373269,
394111,
422534,
},
["Restoration Regrowth Bonus"] = {
46834,
},
["Ribbon Pole Firework Launcher Aura"] = {
46835,
},
["沙塔斯纯净死亡"] = {
46837,
46838,
},
["沙塔斯盲目光芒"] = {
46839,
46840,
},
["前往奎尔丹纳斯岛"] = {
46841,
},
["Minion Despawner"] = {
46843,
},
["Ribbon Pole Firework"] = {
46847,
},
["莱洛拉斯的烈焰"] = {
46849,
},
["Holy Shock Bonus"] = {
46851,
58000,
},
["Ribbon Pole Music"] = {
46852,
46896,
},
["考达拉的玛里苟斯"] = {
46853,
},
["魔火之门"] = {
46875,
},
["传送到巅峰之台"] = {
46877,
46881,
},
["Summon Ice Spear Knockback Delayer"] = {
46878,
},
["传送到巫女密室"] = {
46879,
46883,
},
["传送到太阳之井高地"] = {
46880,
46884,
},
["Summon Ahune's Bottle"] = {
46888,
},
["Summon Ahune's 6-Pack"] = {
46889,
},
["Error - Not While Mounted"] = {
46890,
},
["Summon Ahune's Loot, Bottles"] = {
46891,
},
["Summon Ahune's Loot, Heroic, Bottles"] = {
46892,
},
["石块打击"] = {
46895,
47007,
},
["掠龙火球术"] = {
46900,
},
["Target Indicator (Cosmetic)"] = {
46901,
},
["玛里苟斯传送"] = {
46902,
},
["Stamp Out Bonfire (Art Kit)"] = {
46903,
},
["Light Bonfire (Art Kit)"] = {
46904,
},
["Summon Collision Object"] = {
46905,
132606,
196986,
},
["Surge Needle Beam"] = {
46906,
},
["Boss Fel Portal State"] = {
46907,
},
["泰坦之握"] = {
46917,
49152,
},
["寒冷气息"] = {
46925,
49888,
355710,
355711,
375825,
382036,
396207,
396212,
},
["冰冷气息！"] = {
46926,
49886,
},
["Cosmetic - Tranquility"] = {
46928,
234571,
},
["Call of the Flaskataur"] = {
46929,
},
["Cosmetic - Arcane Force Shield (Blue)"] = {
46933,
},
["Cosmetic - Arcane Force Shield (Blue x2)"] = {
46934,
},
["冰雪垂钓"] = {
46935,
},
["Check Flag Cap"] = {
46936,
46937,
},
["血液四溅"] = {
46940,
},
["OCW Silvermoon L70ETC Quest Complete NEW"] = {
46956,
},
["Cosmetic - Stun (Permanent)"] = {
46957,
54852,
68352,
68369,
1234700,
},
["奥术浮龙射线"] = {
46960,
},
["Summon Ice Chest Bunny"] = {
46961,
},
["OCW Silvermoon L70ETC Dummy NEW"] = {
46962,
},
["投掷衬衫"] = {
46963,
69593,
},
["Kill Ice Chest Bunny"] = {
46964,
},
["Force Players to Kill Ice Chest Bunny"] = {
46965,
},
["Purple Banish State - Breath"] = {
46967,
},
["OCW Silvermoon L70ETC On Quest Check"] = {
46970,
},
["Ribbon Pole  Ground Flower (Ring)"] = {
46971,
},
["召唤夏季火元素"] = {
46972,
},
["OCW Silvermoon L70ETC Cheer"] = {
46974,
},
["雪地挖掘"] = {
46976,
46977,
},
["Quest - Borean Tundra - Dusk Taxi"] = {
46978,
},
["闪电枪"] = {
46982,
},
["Cosmetic - Talk - Test"] = {
46990,
},
["Random Circumference Point Tree Trunk"] = {
46992,
},
["Random Circumference Point Tree Leaf"] = {
46993,
},
["Random Circumference Point Small Tree"] = {
46994,
},
["Quest - Tree Explosion FX Master"] = {
46995,
},
["Taunka Invisibility"] = {
46996,
},
["See Taunka Invisibility"] = {
46997,
},
["Dragonblight Invisibility Master"] = {
46998,
},
["Dragonblight Invisibility Detect"] = {
46999,
},
["制造巨石"] = {
47003,
},
["投掷巨石"] = {
47005,
48431,
52272,
52338,
55811,
55818,
57618,
59464,
59733,
61871,
66248,
66968,
67440,
75023,
78370,
81147,
84562,
84662,
84769,
85589,
93763,
101688,
114906,
124993,
125000,
133008,
139279,
139280,
145569,
150883,
150885,
150887,
150894,
150899,
160142,
166197,
166198,
166205,
166207,
167680,
167683,
167719,
167722,
167723,
168270,
168279,
176225,
177116,
177122,
177290,
213803,
220160,
220524,
226228,
232232,
232233,
240018,
244890,
244893,
244988,
244989,
258180,
258181,
258182,
264252,
264259,
269793,
269794,
270663,
270825,
271009,
271915,
274521,
275313,
275314,
276061,
276116,
279436,
279437,
279824,
279992,
280111,
280478,
280481,
280482,
282424,
282425,
282431,
282679,
282680,
282815,
282816,
287705,
288095,
288278,
288529,
288530,
310768,
320210,
323336,
336945,
336946,
336947,
355464,
355465,
383232,
383233,
399062,
399063,
403283,
406669,
407131,
412416,
412418,
412475,
412477,
412589,
422796,
454815,
456778,
468959,
468965,
468969,
468974,
1270550,
1270551,
1270552,
1305947,
1305948,
1305949,
1306071,
1311720,
1311721,
},
["Boulder Toss Credit"] = {
47009,
},
["部落的血誓"] = {
47010,
},
["Force Cast Budd Summon"] = {
47011,
},
["巨人的礼物"] = {
47012,
},
["召唤巴德"] = {
47013,
96605,
},
["巴德的注意力"] = {
47014,
},
["龙骨猛击"] = {
47015,
47016,
},
["幽魂之狼加速"] = {
47017,
},
["Net"] = {
47021,
},
["牦牛人变形"] = {
47022,
47023,
47024,
},
["注意力"] = {
47025,
},
["Budd Dummy 01"] = {
47027,
},
["Taunka Face Me"] = {
47028,
},
["Taunka Sworn In"] = {
47029,
},
["标记巨魔"] = {
47031,
},
["巴德的潜行"] = {
47032,
},
["红牙的盟友"] = {
47033,
},
["霜爪的盟友"] = {
47034,
},
["冰冷"] = {
47035,
},
["迅捷作战雷象"] = {
47037,
},
["灵魂捕捉"] = {
47038,
136945,
},
["复原日记"] = {
47039,
},
["装配牢笼"] = {
47042,
},
["上古长笛"] = {
47043,
},
["Cosmetic - Confused State Visual (Big)"] = {
47044,
},
["召唤赏金猎人的笼子"] = {
47045,
},
["守护者的炼金石"] = {
47046,
},
["巫师的炼金石"] = {
47048,
},
["救赎者的炼金石"] = {
47049,
},
["刺客的炼金石"] = {
47050,
},
["坚强海浪翡翠"] = {
47053,
},
["稳固海浪翡翠"] = {
47054,
},
["鲁莽焚石"] = {
47055,
},
["迅捷狮眼石"] = {
47056,
},
["火焰诱惑"] = {
47057,
},
["符文钥石"] = {
47058,
},
["Moonrest Highborne: Aggro Archer"] = {
47060,
},
["符文板的预言"] = {
47062,
47063,
47064,
},
["火焰诱惑取消"] = {
47065,
},
["Who Are They: Shadowy Initiate Kill Credit"] = {
47068,
},
["Who Are They: Shadowy Laborer Kill Credit"] = {
47069,
},
["Who Are They: Shadowy Advisor Kill Credit"] = {
47070,
},
["Ride Vehicle"] = {
47084,
89731,
93970,
94507,
94586,
94587,
94672,
137338,
161545,
161567,
161571,
162738,
163906,
164314,
164848,
173372,
173426,
173437,
178671,
178677,
268221,
273368,
275201,
275701,
278246,
278445,
278448,
278449,
278450,
278452,
279845,
279846,
280415,
280472,
280929,
280930,
282828,
283406,
283807,
283851,
283852,
283853,
283854,
284609,
285832,
286660,
289030,
289080,
289085,
289086,
289087,
290169,
307344,
368031,
},
["归还血誓"] = {
47093,
},
["Rifle the Bodies: Create Mage Hunter Personal Effects"] = {
47096,
},
["湍流之针传送器"] = {
47097,
47324,
47325,
},
["奥卡诺娅的强迫"] = {
47098,
},
["冰虫撕咬"] = {
47099,
56103,
},
["火元素获得熏香"] = {
47104,
},
["给予熏香"] = {
47107,
},
["清除能量回馈"] = {
47108,
},
["召唤达库鲁的影像"] = {
47110,
},
["火元素成长"] = {
47114,
},
["Script Cast Summon Image of Drakuru"] = {
47117,
},
["召唤达库鲁"] = {
47118,
47150,
47317,
47406,
50440,
50446,
},
["Drakuru (Quest Invis)"] = {
47119,
},
["召唤拉格纳罗斯烟雾"] = {
47120,
},
["Strip Detect Drakuru"] = {
47122,
},
["召唤节日火元素"] = {
47123,
},
["Emote State: Swim Run"] = {
47127,
},
["Emberwyrm Core"] = {
47128,
},
["图腾信标"] = {
47129,
47131,
},
["放置测震仪"] = {
47130,
},
["任务完成"] = {
47134,
61282,
185907,
186143,
186169,
187300,
187316,
187317,
188386,
188490,
188753,
191660,
191692,
191693,
191694,
192238,
192689,
192692,
192693,
192697,
192698,
192700,
192704,
192707,
192712,
193689,
197896,
198172,
200877,
200968,
201168,
201170,
201281,
202733,
203855,
204099,
204101,
204549,
204553,
206864,
221245,
221253,
221255,
221262,
221265,
232623,
247289,
261514,
295484,
302646,
320815,
321033,
342884,
344543,
344972,
345266,
347486,
347487,
348033,
348034,
348035,
348036,
348037,
348038,
373601,
471360,
},
["Moonrest Highborne Beam to Arcanimus"] = {
47137,
},
["Handle: Not on Quest but has Torch Tossing Aura"] = {
47143,
},
["[PH] Teleport: Valgarde -> Menethil"] = {
47144,
},
["[PH] Teleport to Theramore Dock"] = {
47145,
},
["[PH] Teleport: Stormwind -> Valiance Keep"] = {
47146,
},
["[PH] Teleport: Menethil -> Valgarde"] = {
47148,
},
["Script Cast Summon Image of Drakuru 02"] = {
47149,
},
["[PH] Teleport: Valiance Keep -> Stormwind"] = {
47151,
},
["[PH] Teleport: Valiance Keep -> Westguard"] = {
47152,
},
["[PH] Teleport: Westguard -> Valiance Keep"] = {
47153,
},
["碾碎！"] = {
47154,
167348,
167357,
167847,
167862,
172129,
172130,
172131,
254876,
446139,
460430,
460643,
},
["[PH] Teleport: Durotar -> Warsong Hold"] = {
47155,
},
["[PH] Teleport: Warsong Hold -> Durotar"] = {
47156,
},
["[PH] Teleport: Vengeance Landing -> Warsong Hold"] = {
47157,
},
["[PH] Teleport: Warsong Hold -> Vengeance Landing"] = {
47158,
},
["图尔凯的诱饵"] = {
47159,
},
["[PH] Teleport: Tirisfal -> Vengeance Landing"] = {
47160,
},
["[PH] Teleport: Vengeance Landing -> Tirisfal"] = {
47161,
},
["[PH] Teleport: Unu'pe -> Moa'ki"] = {
47162,
},
["[PH] Teleport: Moa'ki -> Unu'pe"] = {
47163,
},
["[PH] Teleport: Moa'ki -> Kamagua"] = {
47164,
},
["[PH] Teleport: Kamagua -> Moa'ki"] = {
47165,
},
["转化收割采集者"] = {
47166,
},
["召唤被转化的收集者"] = {
47167,
},
["Force Prison (Blue)"] = {
47169,
},
["穿刺利维洛斯"] = {
47170,
49882,
},
["Brewfest - Dark Iron Attack - Assign Kill Credit"] = {
47171,
},
["Cosmetic - Underwater Blood (no sound)"] = {
47172,
},
["Brewfest - Dark Iron Attack - Intro -  Assign Kill Credit"] = {
47173,
},
["感染冰巨魔"] = {
47176,
},
["Plague Effect Self"] = {
47178,
},
["小毛球沦为午餐"] = {
47184,
},
["灵魂洞察"] = {
47189,
},
["图阿鲁的灵魂熏香"] = {
47190,
},
["Burninate Kill Credit"] = {
47208,
},
["挖掘食物"] = {
47209,
47210,
47211,
},
["召唤幼崽"] = {
47212,
265613,
265616,
},
["召唤雪靴野兔"] = {
47213,
},
["燃烧效果"] = {
47214,
},
["符文灌注"] = {
47215,
48846,
},
["刺骨之牙"] = {
47216,
330391,
392053,
392054,
461850,
},
["暴躁狂怒"] = {
47217,
111405,
},
["准备传送"] = {
47219,
},
["Ribbon Pole Channel Trigger ERROR msg"] = {
47227,
},
["菲兹兰克训练降落伞"] = {
47228,
},
["制造马克的黑暗烈酒"] = {
47244,
},
["粪便"] = {
47254,
47255,
},
["烧信"] = {
47256,
},
["阿努巴尔牢笼"] = {
47272,
},
["冰雾之毒"] = {
47273,
},
["召唤鲁瑞德"] = {
47276,
},
["Portal: Upper Naxxanar (Alliance)"] = {
47278,
},
["Borean Tundra - Quest - Last Rites Credit"] = {
47279,
},
["闪亮的玻璃"] = {
47280,
},
["奥卡诺娅的咆哮"] = {
47281,
},
["畅饮啤酒"] = {
47290,
},
["采集尤格-萨隆黑血"] = {
47291,
},
["制造预言者之眼"] = {
47293,
},
["召唤暗网蜘蛛"] = {
47302,
},
["召唤阿努巴尔入侵者"] = {
47303,
},
["战歌军旗"] = {
47304,
},
["高能炸药"] = {
47305,
47306,
},
["Strip Detect Drakuru 02"] = {
47308,
},
["Quest - Jormungar Explosion Summon Object"] = {
47309,
47924,
47925,
},
["烈酒缴械"] = {
47310,
},
["Quest - Jormungar Explosion Spell Spawner"] = {
47311,
},
["召唤冰虫肉"] = {
47315,
},
["Script Cast Summon Image of Drakuru 03"] = {
47316,
},
["召唤受伤的猛犸象"] = {
47318,
},
["Dragonblight Test Spell 01"] = {
47321,
},
["Generic Dummy  - (10y) - LAB"] = {
47323,
},
["制造物品 - 菲兹兰克训练降落伞"] = {
47326,
},
["TAR Pedestal - Armor, Cloth & Leather"] = {
47327,
},
["直接命中！"] = {
47328,
},
["符文排斥"] = {
47329,
},
["Giant Aura (Visual)"] = {
47330,
},
["持有黑铁女儿红"] = {
47331,
},
["Send First Mug"] = {
47333,
176346,
},
["Ley Line Beam (no cast kit)"] = {
47334,
},
["Cyclone Impact Visual (Blue)"] = {
47335,
},
["Crystal Handler Death"] = {
47336,
55801,
55803,
55805,
},
["召唤菲兹兰克轰炸护航机"] = {
47337,
},
["Fizzcrank Parachute Teleport Target"] = {
47338,
},
["Send Second Mug"] = {
47339,
},
["黑铁美酒女郎的重击"] = {
47340,
},
["Request Second Mug"] = {
47344,
},
["制造黑铁女儿红"] = {
47345,
},
["奥术力场"] = {
47346,
153199,
157852,
},
["TAR Pedestal - Accessories"] = {
47347,
},
["TAR Pedestal - Enchantments"] = {
47348,
},
["TAR Pedestal - Gems"] = {
47349,
},
["TAR Pedestal - General Goods"] = {
47350,
},
["TAR Pedestal - Armor, Mail & Plate"] = {
47351,
},
["TAR Pedestal - Glyph, Cloth & Leather"] = {
47352,
},
["TAR Pedestal - Glyph, Mail & Plate"] = {
47353,
},
["TAR Pedestal - Weapons"] = {
47354,
},
["TAR Pedestal - Arena Organizer"] = {
47355,
},
["TAR Pedestal - Beastmaster"] = {
47356,
},
["TAR Pedestal - Paymaster"] = {
47357,
},
["TAR Pedestal - Teleporter"] = {
47358,
},
["TAR Pedestal - Trainer, Druid"] = {
47359,
},
["TAR Pedestal - Trainer, Hunter"] = {
47360,
},
["TAR Pedestal - Trainer, Mage"] = {
47361,
},
["TAR Pedestal - Trainer, Paladin"] = {
47362,
},
["TAR Pedestal - Trainer, Priest"] = {
47363,
},
["TAR Pedestal - Trainer, Rogue"] = {
47364,
},
["TAR Pedestal - Trainer, Shaman"] = {
47365,
},
["TAR Pedestal - Trainer, Warlock"] = {
47366,
},
["TAR Pedestal - Trainer, Warrior"] = {
47367,
},
["TAR Pedestal - Fight Promoter"] = {
47368,
},
["Send Mug Control Aura"] = {
47369,
},
["Send Mug Target Picker"] = {
47370,
176341,
},
["黑铁女儿红"] = {
47371,
47376,
},
["Send Mug Foam DISABLED"] = {
47372,
},
["黑暗萨满祭司仪式状态"] = {
47373,
},
["魔网能量焦点控制指环"] = {
47374,
},
["召唤烈酒爪牙"] = {
47375,
},
["Dark Brewmaiden's Stun (consume brew)"] = {
47377,
},
["先祖的荣耀"] = {
47378,
},
["冰雾的祝福"] = {
47379,
},
["冰雾跳跃"] = {
47380,
},
["Reagent Check (Frozen Mojo)"] = {
47381,
},
["召唤索尔莫丹挖掘机"] = {
47384,
47385,
},
["Reagent Check (Zim'Bo's Mojo)"] = {
47386,
},
["召唤铁矮人进攻者"] = {
47387,
},
["Reagent Check (Desperate Mojo)"] = {
47389,
},
["The Focus on the Beach: Ley Line Focus Bunny Beam"] = {
47390,
},
["魔网能量线信息"] = {
47391,
47473,
47636,
},
["The Focus on the Beach: Quest Complete"] = {
47392,
},
["The Focus on the Beach: Quest Completion Script"] = {
47393,
},
["库伦的祝福"] = {
47394,
},
["Icemist Invisibility"] = {
47395,
},
["See Icemist Invisibility"] = {
47396,
},
["召唤外壳"] = {
47400,
},
["打开冰雾的牢笼"] = {
47402,
},
["Strip Detect Drakuru 03"] = {
47403,
},
["Thor Modan Mole Machine (Alt)"] = {
47404,
},
["Script Cast Summon Image of Drakuru 04"] = {
47405,
},
["Direbrew's Disarm (precast)"] = {
47407,
},
["Reagent Check (Sacred Mojo)"] = {
47408,
},
["Direbrew's Disarm (grow)"] = {
47409,
},
["Trigger Thor Modan Mole"] = {
47410,
},
["Direbrew's Disarm (spin)"] = {
47411,
},
["打开阿努巴尔牢笼"] = {
47412,
},
["Summon Fizzcrank Bomber Flyby 01"] = {
47413,
},
["Summon Fizzcrank Bomber Flyby 02"] = {
47414,
},
["冰冻吐息"] = {
47415,
57477,
64640,
64649,
143773,
154524,
166636,
223084,
374112,
374166,
374169,
374170,
393327,
397048,
415054,
415055,
466560,
},
["Agmar Invisibility"] = {
47417,
47418,
},
["冰霜巨龙之息"] = {
47420,
47421,
174092,
},
["召唤库卡隆作战双足飞龙"] = {
47423,
},
["库卡隆空军指挥官"] = {
47424,
},
["Frost Wyrm Hunter Visual"] = {
47428,
},
["无法消化"] = {
47430,
},
["捕捉冷心冰虫幼体"] = {
47431,
},
["矿工的复仇"] = {
47432,
},
["蓝色大火球"] = {
47434,
47438,
},
["刮取腐蚀性的唾液"] = {
47435,
},
["消灭荒芜兽"] = {
47441,
63507,
},
["被装进桶里！"] = {
47442,
51413,
},
["荒芜尖啸"] = {
47443,
},
["天灾尖叫"] = {
47444,
},
["出桶"] = {
47445,
},
["腐蚀吐息"] = {
47447,
140684,
140685,
140686,
162236,
162238,
174453,
283578,
283621,
283623,
385172,
413483,
1296957,
1301491,
1301493,
1303103,
},
["Risen Ghoul Spawn-In"] = {
47448,
},
["Force Captured Jormungar Spawn"] = {
47451,
},
["黑暗萨满祭司仪式引导"] = {
47452,
},
["召唤菲兹兰克战士"] = {
47453,
},
["战地急救包"] = {
47454,
},
["召唤海象人部族成员"] = {
47455,
},
["Worgen Transform Spell"] = {
47456,
},
["Worgen Transform - Male"] = {
47457,
},
["Worgen Transform - Female"] = {
47458,
},
["Blue Force Shield State"] = {
47459,
},
["Fizzcrank Pilot - Gett Off Plane"] = {
47460,
},
["Rune-Weaver Channel"] = {
47463,
},
["Risen Ghoul Self Stun"] = {
47466,
},
["魔网能量焦点控制护符"] = {
47469,
},
["Atop the Woodlands: Ley Line Focus Bunny Beam"] = {
47472,
},
["绞袭"] = {
47476,
51131,
55314,
55334,
66018,
265639,
320601,
356955,
},
["撕扯"] = {
47481,
64375,
64667,
91800,
128533,
128538,
138410,
138411,
175167,
260563,
263856,
295953,
296060,
346848,
},
["蜷缩"] = {
47484,
83010,
91838,
93600,
},
["Mole Machine Port Schedule"] = {
47489,
},
["Siphon Life Visual"] = {
47503,
},
["Summon Mole Machine PoV Bunny"] = {
47512,
},
["召唤钻孔机"] = {
47514,
},
["神圣庇护"] = {
47515,
47753,
},
["Mole Machine Player Hide and Root"] = {
47521,
},
["Mole Machine Port to Grim Guzzler"] = {
47523,
},
["感知恶魔"] = {
47524,
},
["心灵冰冻"] = {
47528,
53550,
173047,
282151,
283490,
413672,
},
["树人的树皮"] = {
47530,
},
["Camera Shake - Small"] = {
47533,
105196,
143583,
203288,
203289,
203746,
210428,
},
["恐惧畏缩"] = {
47534,
54196,
72321,
342900,
386785,
},
["全神贯注"] = {
47536,
},
["苦修"] = {
47540,
47666,
47750,
47757,
47758,
54518,
54520,
66097,
66098,
69905,
69906,
71139,
163290,
163291,
165721,
171130,
171131,
172098,
172099,
175944,
176067,
176472,
176474,
186499,
186720,
186723,
186724,
196997,
196998,
197419,
198070,
222410,
222411,
222416,
234607,
234611,
241463,
241466,
262878,
262879,
270501,
279093,
279094,
279095,
279096,
279097,
279098,
281469,
284578,
284588,
284593,
284594,
284595,
284596,
286440,
286441,
286461,
315418,
315419,
1232567,
1232571,
},
["被冻结的囚犯"] = {
47543,
47854,
},
["Utgarde Pinnacle Gauntlet Periodic"] = {
47546,
},
["Utgarde Pinnacle Gauntlet Effect"] = {
47547,
},
["制造树人的树皮"] = {
47550,
},
["冰冻之云"] = {
47563,
47574,
47579,
47593,
47594,
60020,
},
["符文武器增效"] = {
47568,
89831,
172986,
317230,
392962,
392963,
1230959,
1231100,
},
["Strengthen the Ancients: On Interact Dummy to Woodlands Walker"] = {
47575,
},
["消散"] = {
47585,
52972,
65544,
79811,
83078,
83087,
84550,
88098,
88101,
113379,
120044,
121094,
146360,
156868,
164444,
165766,
173206,
195993,
195997,
201250,
201251,
201257,
209360,
214369,
227379,
232896,
233167,
373016,
397275,
397276,
397278,
1286858,
},
["冻结"] = {
47589,
47591,
76894,
78177,
79335,
82746,
82772,
92548,
125234,
127416,
129091,
129092,
129148,
134334,
135145,
136892,
139109,
143775,
143776,
143777,
150464,
150465,
150466,
151107,
159257,
159283,
159350,
165266,
174050,
174955,
184641,
184799,
185114,
185115,
185116,
187776,
191044,
196314,
200354,
202037,
206603,
207074,
219812,
222536,
222538,
226006,
233583,
236666,
239639,
245530,
251709,
273865,
276748,
283375,
285704,
285708,
287159,
287490,
288004,
289963,
289964,
290089,
290090,
295807,
298018,
305781,
312752,
314884,
335952,
353116,
370088,
372517,
373022,
373593,
373933,
374005,
374118,
374401,
374886,
374986,
375659,
384390,
388316,
388379,
388381,
388459,
389203,
390532,
391419,
391446,
391804,
396050,
397045,
397912,
400554,
411308,
440579,
463407,
463426,
466571,
1214818,
1221389,
1244439,
1247798,
1259638,
1271762,
1271763,
1294342,
},
["Freezing Cloud Periodic (Left)"] = {
47590,
},
["Freezing Cloud Periodic (Right)"] = {
47592,
},
["Cosmetic - Tecahuna Spirit Beam"] = {
47601,
},
["召唤古代达卡莱国王"] = {
47602,
},
["加弗洛克的符文碎裂之石"] = {
47604,
},
["腐蚀唾液"] = {
47611,
54527,
84297,
174628,
238666,
1217633,
1228198,
1291405,
1291478,
1293292,
1293295,
1293979,
1294089,
1295097,
1295193,
},
["Atop the Woodlands: Quest Complete"] = {
47614,
},
["Atop the Woodlands: Quest Completion Script"] = {
47615,
},
["接种疫苗"] = {
47627,
403021,
},
["野生动物接种疫苗"] = {
47628,
},
["塔卡胡纳毒液喷吐"] = {
47629,
},
["魔网能量焦点控制饰品"] = {
47634,
},
["The End of the Line: Ley Line Focus Bunny Beam"] = {
47635,
},
["The End of the Line: Quest Complete"] = {
47637,
},
["The End of the Line: Quest Completion Script"] = {
47638,
},
["Spirit Particles (purple), super big"] = {
47651,
},
["Snowfall Elk Credit"] = {
47664,
},
["Arctic Grizzly Credit"] = {
47665,
},
["Awaken Subboss"] = {
47669,
},
["唤醒戈托克"] = {
47670,
},
["极效耐力"] = {
47672,
},
["Move Bind Sight"] = {
47673,
},
["开启控制台"] = {
47674,
},
["Recently Inoculated"] = {
47675,
},
["Mole Machine Player Land"] = {
47676,
},
["Jormungar Tunnel Passive"] = {
47677,
},
["Ice Bore Passive"] = {
47678,
},
["Aggro Ancient Drakkari"] = {
47681,
},
["Rune Credit 1"] = {
47682,
},
["Rune Credit 2"] = {
47683,
},
["Rune Credit 3"] = {
47684,
},
["Rune Credit 4"] = {
47685,
},
["Chaotic Rift Visual"] = {
47686,
},
["混乱裂隙光环"] = {
47687,
47733,
},
["混乱能量爆炸"] = {
47688,
},
["Summon Mole Machine Minion Summoner"] = {
47690,
},
["Summon Mole Machine Target Picker"] = {
47691,
},
["召唤奥术怨灵"] = {
47692,
},
["Spawn - Blue Lightning"] = {
47693,
227547,
},
["水晶锁链"] = {
47698,
50997,
57050,
},
["水晶树皮"] = {
47699,
},
["水晶冻结"] = {
47700,
},
["邪恶联合"] = {
47702,
47703,
50254,
},
["Grand Magus Telestra (Arcane) Visual"] = {
47704,
},
["Grand Magus Telestra (Fire) Visual"] = {
47705,
},
["Grand Magus Telestra (Frost) Visual"] = {
47706,
},
["Summon Telestra Clone (Fire)"] = {
47707,
},
["Summon Telestra Clone (Arcane)"] = {
47708,
},
["Summon Telestra Clone (Frost)"] = {
47709,
},
["Summon Telestra Clones"] = {
47710,
},
["Telestra Clone Dies (Fire)"] = {
47711,
},
["Telestra Clone Dies (Frost)"] = {
47712,
},
["Telestra Clone Dies (Arcane)"] = {
47713,
},
["Telestra Spawns Back In"] = {
47714,
},
["附魔模板"] = {
47715,
},
["冰霜抽取"] = {
47722,
},
["冰霜牵引"] = {
47724,
50239,
},
["Gong Effect"] = {
47730,
},
["混乱裂隙召唤光环"] = {
47732,
47742,
},
["混乱充能爆炸"] = {
47737,
},
["死亡骑士之舞"] = {
47739,
},
["阴影世界"] = {
47740,
},
["暗影生物"] = {
47741,
47749,
312318,
},
["金亚拉克之怒"] = {
47744,
},
["关闭裂隙"] = {
47745,
56763,
253663,
333605,
334380,
364952,
473028,
},
["金亚拉克的诅咒"] = {
47746,
},
["裂隙充能"] = {
47747,
},
["裂隙之盾"] = {
47748,
},
["合并蓝图"] = {
47752,
},
["护盾戒律"] = {
47755,
197045,
},
["引力井"] = {
47756,
47765,
79244,
79245,
79249,
79251,
79332,
79333,
83572,
83578,
92475,
95760,
},
["Dark Iron Light Aura, Blue"] = {
47759,
},
["Dark Iron Light Aura, Red"] = {
47760,
},
["Gravity Well Effect"] = {
47764,
},
["Cosmetic - Gan'Jo Spirit Beam"] = {
47767,
},
["Headless Horseman Matron Quest Accepted"] = {
47768,
},
["掷骰子"] = {
47770,
47776,
95214,
139519,
1216191,
1216196,
1216197,
1216198,
1216199,
1216200,
},
["Matron Event"] = {
47771,
},
["Headless Horseman - Quest Credit, 2"] = {
47775,
},
["燃烧射击"] = {
47777,
56933,
156772,
159087,
159330,
173761,
174176,
174208,
176796,
257144,
},
["吹雪"] = {
47778,
},
["破法"] = {
47780,
47781,
220081,
},
["Warsong Hold Teleport - Up To Top"] = {
47783,
},
["Warsong Hold Teleport - Down to Ground Level"] = {
47785,
},
["大领主的威严"] = {
47786,
47787,
},
["守护之魂"] = {
47788,
48153,
97983,
122845,
289623,
289626,
1247928,
},
["奥术陷阱"] = {
47789,
47790,
199765,
207137,
223784,
223785,
223787,
232986,
232987,
232988,
235914,
235917,
235922,
287411,
1238301,
},
["扔掉乘客"] = {
47792,
},
["召唤战争魔像"] = {
47794,
},
["冰冷净化"] = {
47795,
},
["War Golem Charge Credit"] = {
47797,
},
["召唤僵尸残骸"] = {
47798,
},
["作战魔像充能"] = {
47799,
},
["Passenger Proxy Test"] = {
47803,
},
["激烈怒火"] = {
47806,
},
["治疗专注"] = {
47807,
1247166,
},
["战歌地雷"] = {
47839,
},
["Cosmetic - Purple Ghost Aura"] = {
47840,
},
["电锯"] = {
47849,
47909,
52054,
52055,
54904,
66811,
83825,
130778,
261731,
282898,
282945,
291263,
320144,
320145,
330434,
450580,
452715,
452716,
},
["Scourge Beam"] = {
47850,
},
["Flight Path - Transitus Shield to Amber Ledge"] = {
47851,
},
["Flight Path - Transitus Shield to Warsong Hold"] = {
47852,
},
["Flight Path - Transitus Shield to Valiance Keep"] = {
47853,
},
["强效急速"] = {
47898,
74220,
74239,
74256,
104407,
104416,
},
["超级生命"] = {
47900,
},
["海象人的活力"] = {
47901,
},
["鲜血与雷鸣"] = {
47902,
128206,
128207,
128210,
384277,
},
["优异法力之油"] = {
47904,
},
["召唤充能的作战魔像"] = {
47910,
},
["EMP"] = {
47911,
},
["You're a ...! (Parent)"] = {
47912,
},
["You're a...! (NPC)"] = {
47913,
55720,
55721,
55722,
55723,
55724,
55725,
55726,
55727,
},
["骑乘僵尸"] = {
47914,
},
["制造瘟疫僵尸"] = {
47915,
},
["燃料"] = {
47916,
},
["控制攻城坦克"] = {
47917,
47963,
},
["召唤辛克的伐木机"] = {
47919,
},
["辛克的伐木机"] = {
47920,
},
["发射电锯"] = {
47921,
},
["弗雷哈默尔的免疫"] = {
47922,
},
["You're NOT a ...! (Player)"] = {
47926,
},
["[DND] Force Response - Salute (2. Emote)"] = {
47928,
},
["[DND] Force Response - Salute (1. Target)"] = {
47933,
},
["[DND] Force Response - Salute (0. Aura)"] = {
47934,
},
["摧毁能量核心"] = {
47935,
},
["水晶之刺"] = {
47936,
47941,
47942,
47943,
47944,
47947,
47958,
57067,
57082,
57083,
57616,
195320,
201953,
201959,
221312,
},
["扭曲之刃"] = {
47938,
416996,
416998,
417003,
429398,
1240684,
1240709,
},
["收集木材"] = {
47939,
160906,
161011,
275164,
},
["Cosmetic - Acid Burn"] = {
47946,
241314,
},
["召唤水晶尖刺"] = {
47954,
47955,
47956,
47957,
57077,
57078,
57080,
57081,
},
["营救受伤的士兵"] = {
47962,
},
["紧急维修工具包"] = {
47966,
},
["被营救的士兵"] = {
47967,
47968,
},
["调整"] = {
47969,
448976,
},
["洛根之血"] = {
47970,
},
["The Liquid Fire of Elune: Blue Fire"] = {
47972,
},
["督军的壁垒"] = {
47975,
},
["Scourge Conversion Beam"] = {
47976,
},
["魔法扫帚"] = {
47977,
62564,
62570,
62571,
384789,
1215346,
1218618,
1230097,
},
["打开丹厄古尔牢笼"] = {
47978,
},
["Recall Passengers"] = {
47980,
},
["乘坐角鹰兽前往冬拥湖"] = {
48013,
},
["恶魔法阵"] = {
48018,
60854,
62037,
104163,
149989,
227724,
227725,
227726,
227732,
237249,
268358,
1213640,
},
["Arcaneform"] = {
48019,
},
["恶魔法阵：传送"] = {
48020,
1213645,
1262866,
},
["魔网调和水晶"] = {
48021,
},
["释放灵魂"] = {
48022,
106637,
118580,
126263,
126264,
126265,
191316,
192615,
221859,
221860,
232027,
232073,
232074,
232075,
232076,
232077,
234833,
234834,
234836,
234837,
234838,
234839,
234841,
234842,
234843,
234844,
234845,
234846,
234847,
234849,
234850,
234851,
234852,
234854,
234855,
234856,
234857,
234858,
245096,
254041,
336820,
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
357219,
357220,
357221,
1271067,
1271075,
1292788,
1314358,
},
["无头骑士的坐骑"] = {
48025,
},
["黑色作战雷象"] = {
48027,
},
["完成隐居的铭语师任务"] = {
48028,
},
["Brewmaiden Spotlight"] = {
48032,
},
["Black Brewmaiden Spotlight"] = {
48033,
},
["摧毁冬拥湖建筑"] = {
48034,
48035,
},
["召唤美酒女郎"] = {
48041,
68270,
101286,
178422,
286577,
},
["召唤黑铁美酒女郎"] = {
48042,
68271,
101285,
286542,
286555,
},
["Orb Visual"] = {
48044,
},
["使用相机"] = {
48046,
},
["Iron Dwarf Snapshot Credit"] = {
48047,
},
["宝珠引导"] = {
48048,
},
["You're a ...! (Effects3)"] = {
48050,
},
["供品灌魔"] = {
48052,
},
["戈托克之战开始"] = {
48055,
},
["Spirit of Competition: Participant (Effect)"] = {
48056,
},
["Spirit of Competition: Winner (Effect)"] = {
48057,
},
["水晶之花"] = {
48058,
},
["放置供品"] = {
48059,
50564,
121172,
179799,
179800,
325839,
325842,
1239490,
1270545,
},
["Jin'arrak Feeds"] = {
48060,
},
["召唤供品"] = {
48061,
},
["铁符文监工伪装"] = {
48064,
},
["果荚"] = {
48082,
},
["Raven Priest Visual"] = {
48083,
},
["极度冰寒"] = {
48094,
48095,
},
["水晶烈焰吐息"] = {
48096,
57091,
},
["热力迸发"] = {
48107,
195989,
201157,
224586,
224588,
346513,
423896,
},
["炽热连击！"] = {
48108,
371924,
},
["Nature's Swiftness Cooldown Reduction (Shaman)"] = {
48109,
},
["智力卷轴"] = {
48114,
},
["全能卷轴"] = {
48116,
},
["召回卷轴"] = {
48129,
48248,
60320,
60321,
60322,
60323,
60324,
60325,
60326,
60327,
60328,
60329,
60330,
60331,
60332,
60333,
60334,
60335,
},
["毒息"] = {
48133,
59271,
144892,
229103,
454831,
454832,
470826,
470827,
1307204,
},
["酸性溅泼"] = {
48136,
59272,
183401,
183407,
183417,
202447,
202448,
},
["致命伤"] = {
48137,
54378,
59265,
93469,
130855,
},
["疯乱"] = {
48139,
48146,
48147,
},
["Cannibalize Meat Visual"] = {
48141,
},
["遗忘光环"] = {
48143,
48864,
},
["Players Won - A - Summon Dark Iron Dwarf Plans"] = {
48145,
},
["Horseman's Conflagration Sound Throttle"] = {
48148,
},
["Horseman's Conflagration Sound"] = {
48149,
},
["Raven Guard"] = {
48154,
220982,
},
["竞争之魂：参与"] = {
48163,
},
["竞争之魂：获胜"] = {
48164,
},
["心灵之火"] = {
48168,
165720,
258935,
258938,
329422,
329423,
423539,
423543,
423547,
427346,
427347,
428916,
428932,
429091,
429103,
429158,
429159,
430189,
444608,
1236776,
1240031,
1242745,
1242747,
},
["晶化"] = {
48179,
122244,
162992,
207885,
339690,
341760,
341761,
341788,
341844,
342531,
364999,
396361,
402798,
402819,
439045,
450041,
450043,
463674,
1307129,
},
["鬼影缠身"] = {
48181,
171788,
183357,
1238499,
1238607,
1238767,
1238768,
1238918,
1239196,
},
["阿鲁高引导"] = {
48185,
},
["Brewmaiden Despawn Control Aura"] = {
48186,
286718,
},
["You're a...! (Player Test #2)"] = {
48187,
},
["凋零药剂瓶"] = {
48188,
},
["You're a ...! (Player Test #2 possess me)"] = {
48192,
},
["Jin'arrak Kill Credit"] = {
48194,
},
["翡翠鞭笞者显形"] = {
48195,
},
["感染瘟疫"] = {
48196,
178175,
268452,
268459,
289012,
},
["正义之火"] = {
48198,
203316,
209785,
334936,
335481,
338556,
1227162,
1248715,
1307443,
1307446,
1307447,
1307449,
1316402,
1316403,
1316404,
1316405,
1320624,
1320642,
},
["找到僵尸"] = {
48199,
},
["投掷瘟疫"] = {
48201,
},
["Arugal Hulk Out Channel"] = {
48202,
},
["交还科多兽"] = {
48203,
48204,
},
["苦酒"] = {
48208,
68272,
110168,
118256,
},
["凋零炸弹"] = {
48211,
48212,
69582,
71088,
83021,
289897,
289898,
},
["掠龙者女巫之焰"] = {
48213,
},
["样本能量"] = {
48218,
},
["盗贼套牌"] = {
48221,
48234,
48235,
48236,
48238,
92241,
},
["重压"] = {
48222,
48223,
48224,
49639,
50234,
59330,
64146,
64147,
65201,
73166,
129457,
137504,
138765,
195350,
267412,
302529,
304547,
304586,
355806,
},
["斩杀被遗忘者囚犯"] = {
48227,
},
["抓起骷髅"] = {
48232,
48285,
},
["长剑套牌"] = {
48239,
48240,
48242,
48244,
92242,
},
["头部挥砍"] = {
48245,
},
["神秘的塔罗牌"] = {
48247,
},
["投掷美酒"] = {
48249,
117830,
276213,
1238359,
},
["危险的佯攻"] = {
48250,
},
["神经刺针原型"] = {
48252,
},
["神经刺针原型穿刺"] = {
48254,
},
["枯萎咆哮"] = {
48256,
59267,
183270,
241962,
253433,
253787,
330118,
},
["艾斯维符文"] = {
48262,
},
["三战老兵"] = {
48263,
316714,
},
["乌比符文"] = {
48264,
},
["死亡脚步"] = {
48265,
124285,
343257,
441749,
441751,
441752,
},
["准备仪式"] = {
48267,
192482,
459296,
},
["老鼠箱"] = {
48268,
},
["Summon Ritual Channeler 1"] = {
48271,
},
["Let Them Not Rise!: Summon Rat"] = {
48272,
},
["Summon Ritual Channeler 2"] = {
48274,
},
["Summon Ritual Channeler 3"] = {
48275,
},
["利剑仪祭"] = {
48276,
54148,
54159,
},
["仪祭打击"] = {
48277,
48331,
59930,
},
["旋转速度"] = {
48279,
},
["投掷骷髅"] = {
48284,
},
["凶残挥砍"] = {
48286,
224701,
473640,
1277809,
},
["强力撕咬"] = {
48287,
59840,
135340,
210575,
270595,
},
["先锋军马鞭"] = {
48290,
},
["恶臭溃烂"] = {
48291,
59300,
193367,
204910,
204911,
228397,
228838,
232408,
},
["黑暗鞭笞"] = {
48292,
169621,
193211,
247157,
248184,
254577,
317959,
338917,
358836,
365708,
},
["烈焰使者的锁链"] = {
48293,
},
["灾祸"] = {
48294,
48295,
59301,
59302,
143491,
143493,
143544,
193460,
193463,
193465,
193513,
241611,
356624,
356649,
361682,
361683,
361684,
361685,
361686,
361687,
361688,
361693,
361852,
361854,
365070,
365071,
372290,
372299,
412822,
412823,
412824,
412825,
412826,
412827,
},
["控制凋零战车"] = {
48296,
},
["交还缰绳"] = {
48297,
},
["Fresh Remounts: Plague Spigot"] = {
48298,
},
["Fresh Remounts: Skeletal Warhorse Transform"] = {
48304,
},
["Gossip NPC Appearance - All, Competition"] = {
48305,
},
["选择灵魂"] = {
48306,
290973,
},
["Channel Ymiron -> Spirit"] = {
48307,
},
["King Spirit 01 Visual"] = {
48308,
},
["治愈感染"] = {
48309,
334204,
},
["Transitus Shield Beam"] = {
48310,
},
["King Spirit 02 Visual"] = {
48311,
},
["King Spirit 03 Visual"] = {
48312,
},
["King Spirit 04 Visual"] = {
48313,
},
["Hyena Stalking Search Periodic"] = {
48314,
},
["Hyena Stalking Search Effect"] = {
48315,
},
["Channel Spirit -> Ymiron"] = {
48316,
},
["梦魇"] = {
48319,
71946,
96670,
109955,
122770,
122775,
122777,
191641,
191642,
193069,
200177,
200180,
205661,
205662,
209709,
209769,
209905,
209911,
210314,
214712,
221791,
224502,
233168,
311124,
311772,
331902,
331903,
373391,
373394,
386648,
},
["厕所"] = {
48321,
48339,
},
["不适"] = {
48323,
53017,
335738,
},
["Indisposed II"] = {
48324,
},
["召唤雷霆使者戈洛塔尔"] = {
48328,
},
["灰尘弥漫"] = {
48329,
},
["制造琥珀种子"] = {
48330,
},
["狂野的猴子！"] = {
48332,
},
["发狂"] = {
48333,
120210,
120213,
121513,
289050,
},
["图尔的锁链"] = {
48334,
48398,
48399,
},
["Outhouse II"] = {
48340,
},
["Indisposed III"] = {
48341,
},
["Stun Self"] = {
48342,
88040,
94563,
},
["呻吟"] = {
48343,
},
["Transitus Shield Beam Branch (L to R)"] = {
48344,
},
["攻城锻造师的炸弹"] = {
48345,
},
["A Means to an End: Summon Levine Family Termite"] = {
48346,
},
["Bombard the Ballistae: FX Master"] = {
48347,
},
["感叹表情"] = {
48348,
},
["指向表情"] = {
48349,
},
["Bombard the Ballistae: Ballista Bow"] = {
48351,
},
["Bombard the Ballistae: Ballista Frame"] = {
48352,
},
["Bombard the Ballistae: Ballista Missile"] = {
48353,
},
["Bombard the Ballistae: Ballista Wheel"] = {
48354,
},
["Wintergarde Invisibility Type A"] = {
48355,
},
["See Wintergarde Invisibility"] = {
48356,
},
["Wintergarde Invisibility Type B"] = {
48357,
},
["See Wintergarde Invisibility Type B"] = {
48358,
},
["图尔凯的换气囊"] = {
48359,
},
["伤害"] = {
48360,
106550,
250589,
326667,
332133,
389956,
},
["Helpless Wintergarde Villager Aggro Aura"] = {
48361,
48362,
},
["营救村民"] = {
48363,
},
["暮冬要塞狮鹫指挥官"] = {
48365,
},
["生命之树"] = {
48371,
53691,
180987,
193180,
282298,
282976,
},
["Transitus Shield Beam Branch (R to L)"] = {
48375,
},
["梦魇效果"] = {
48379,
},
["灵魂之泉"] = {
48380,
48381,
59320,
59321,
241576,
241577,
337793,
},
["厕所里的呻吟声"] = {
48382,
},
["制造灵魂之泉"] = {
48385,
},
["召唤灵魂之泉"] = {
48386,
},
["Transitus Shield Beam Impact Center"] = {
48387,
},
["召唤暮冬要塞狮鹫"] = {
48388,
},
["放下村民"] = {
48397,
},
["棍子上的胡萝卜"] = {
48401,
48534,
48556,
},
["乌鸦之速"] = {
48403,
},
["Wintergarde Gryphon Station Marker"] = {
48404,
},
["竞争之魂"] = {
48406,
},
["竞争之精华"] = {
48408,
},
["符文爆炸"] = {
48416,
48419,
55030,
55031,
64864,
64945,
},
["Strip Detect Drakuru 04"] = {
48417,
},
["莱温家族白蚁"] = {
48427,
},
["投掷白骨巨石"] = {
48430,
},
["浓烟烈焰"] = {
48454,
48460,
288924,
},
["药剂师的燃烧液"] = {
48455,
},
["伐木机之烟"] = {
48456,
},
["伐木机碎片"] = {
48457,
},
["Shredder Sparks Periodic"] = {
48458,
},
["伐木机光环"] = {
48471,
},
["Transform - Stabled Pet Appearance"] = {
48478,
},
["翠绿火炬"] = {
48481,
},
["感染伤口"] = {
48484,
58180,
172733,
177144,
177335,
177336,
202214,
345208,
345209,
354571,
1259113,
},
["先锋军水手：水桶"] = {
48490,
},
["魔法之箭"] = {
48497,
48530,
},
["Transform - Valiance Keep Footman Spectator"] = {
48498,
},
["日蚀"] = {
48517,
93333,
1233346,
},
["月蚀"] = {
48518,
1233272,
},
["Sinner's Folly Fire Bunny: Periodic Fire Aura"] = {
48522,
},
["乘坐伐木机"] = {
48533,
60944,
65765,
272851,
283035,
288616,
},
["短路"] = {
48548,
51832,
52177,
61513,
65865,
257879,
266031,
266032,
266034,
267068,
267069,
277318,
277334,
277338,
283640,
291169,
294185,
297127,
297128,
299822,
300879,
301155,
301158,
361544,
393815,
397918,
430120,
474487,
474490,
474492,
},
["沃达希尔的灰烬"] = {
48549,
},
["召唤乌索克之魂"] = {
48550,
},
["复仇风暴之锤"] = {
48551,
48552,
48553,
},
["碎天者之鞭"] = {
48555,
},
["回火"] = {
48558,
138619,
156995,
284516,
460386,
460388,
1234014,
1234027,
1234029,
},
["Shadowfury Visual"] = {
48582,
},
["石头打击"] = {
48583,
126218,
317877,
},
["召唤复仇之魂召唤师"] = {
48586,
48587,
48588,
48589,
},
["复仇之魂"] = {
48590,
138043,
139003,
171567,
185296,
185304,
185312,
185318,
185320,
197442,
197803,
197804,
245383,
250501,
255482,
346460,
},
["Periodic Heal Full Health Self"] = {
48591,
},
["召唤安格里姆之魂"] = {
48592,
48593,
},
["召唤烈焰使者"] = {
48595,
},
["Spirit Dies"] = {
48596,
},
["Ride Flamebringer Cue"] = {
48598,
},
["束缚符文"] = {
48599,
48601,
},
["骑乘烈焰使者"] = {
48600,
},
["高级执行官的权杖"] = {
48603,
},
["超频"] = {
48604,
293142,
293930,
293938,
299588,
367561,
434415,
446764,
450453,
453617,
468246,
472457,
1260647,
},
["Flamebringer Summon Cue"] = {
48606,
},
["上缴伐木机"] = {
48610,
},
["召唤达尔隆鬼魂"] = {
48612,
},
["召唤斯卡瓦尔德鬼魂"] = {
48613,
},
["Torture the Torturer: High Executor's Branding Iron Impact"] = {
48614,
},
["黑曜石精华"] = {
48616,
},
["Despawn Shredder"] = {
48617,
289361,
},
["Log Ride Alliance 01"] = {
48621,
},
["Alliance Log Ride 01 Begin"] = {
48622,
},
["Birth Dead Visual"] = {
48624,
},
["采集奇怪的矿石"] = {
48625,
},
["Summon Gauntlet Mobs Periodic"] = {
48630,
59275,
},
["Summon Ymirjar Warrior - W"] = {
48631,
48632,
},
["Summon Ymirjar Harpooner - W"] = {
48633,
},
["Summon Ymirjar Harpooner - E"] = {
48634,
},
["Summon Ymirjar Witch Doctor - W"] = {
48635,
},
["Summon Ymirjar Witch Doctor - E"] = {
48636,
},
["Launch Harpoon Trigger"] = {
48641,
},
["发射鱼叉"] = {
48642,
51368,
76859,
213118,
282887,
292968,
298490,
298493,
1253023,
1256708,
},
["Pet Toy - Fetch Ball - Change Action Trigger"] = {
48646,
},
["女妖的魔镜"] = {
48648,
48679,
},
["Pet Toy - Fetch Ball - Come Here"] = {
48649,
244349,
},
["宠物玩具 - 接球- 抛球"] = {
48650,
},
["召唤杜卡尔的马"] = {
48651,
},
["Ducal's Horse Trigger"] = {
48652,
},
["Horse Trigger - NPC"] = {
48653,
},
["The Perfect Dissemblance: Summon Priest's Footman"] = {
48654,
},
["The Perfect Dissemblance: Summon Player's Footman & Credit Credit"] = {
48655,
},
["燃油"] = {
48677,
48764,
125427,
125428,
126528,
132737,
262612,
278119,
295347,
417499,
417500,
464973,
},
["骑上杜卡尔的马"] = {
48678,
},
["召唤银溪镇狼人"] = {
48681,
},
["Escape from Silverbrook - Periodic Dummy"] = {
48682,
},
["Escape from Silverbrook Periodic"] = {
48683,
},
["Bloody Explosion Breath"] = {
48686,
56840,
},
["The Perfect Dissemblance: Quest Completion Script"] = {
48692,
},
["The Perfect Dissemblance: Quest Completion"] = {
48693,
},
["Imbue Power Shield State"] = {
48695,
},
["召唤竞争之魂"] = {
48704,
},
["Pet Toy - Fetch Ball - Has Ball"] = {
48708,
},
["Spirit of Competition Despawn Control Aura"] = {
48709,
},
["召唤逃命的联盟斥候"] = {
48710,
},
["毁灭结界"] = {
48711,
},
["强制魔棒"] = {
48712,
},
["强迫"] = {
48714,
362397,
367198,
368732,
},
["召唤冒烟的骷髅"] = {
48715,
},
["召唤冒烟的构造体"] = {
48718,
},
["宠物绳"] = {
48722,
},
["The Denouncement: Commander Jordan Kill Credit"] = {
48723,
},
["The Denouncement: Commander Jordan On Death"] = {
48724,
},
["The Denouncement: Lead Cannoneer Zierhut Kill Credit"] = {
48725,
},
["The Denouncement: Lead Cannoneer Zierhut On Death"] = {
48726,
},
["The Denouncement: Blacksmith Goodman Kill Credit"] = {
48727,
},
["The Denouncement: Blacksmith Goodman On Death"] = {
48728,
},
["The Denouncement: Stable Master Mercer Kill Credit"] = {
48729,
},
["The Denouncement: Stable Master Mercer On Death"] = {
48730,
},
["夸特弗拉什的导航机器人"] = {
48731,
},
["矿井爆炸"] = {
48732,
},
["毁灭脉冲"] = {
48733,
},
["毁灭弹幕"] = {
48734,
},
["毁灭结界充能"] = {
48735,
},
["替换机器人"] = {
48737,
},
["踏灭通灵符文"] = {
48738,
},
["冬鳍援兵"] = {
48739,
},
["放置暮冬矿洞炸弹"] = {
48741,
},
["暮冬城矿井爆炸"] = {
48742,
},
["Upper Wintergarde Mine Credit"] = {
48744,
},
["Lower Wintergarde Mine Credit"] = {
48745,
},
["Tap Upper Mine"] = {
48746,
},
["Tap Lower Mine"] = {
48747,
},
["吸收镜像"] = {
48748,
},
["Alliance Log Ride Begin"] = {
48749,
},
["燃烧深渊通灵师的影像"] = {
48750,
},
["Log Ride Alliance 00"] = {
48751,
},
["熊抓鱼"] = {
48752,
224216,
245603,
},
["A Fall from Grace: Bell Rung Dummy Aura"] = {
48753,
},
["Teleport to Nexus Rings DND"] = {
48755,
},
["A Fall from Grace: Ring Kissed Dummy Aura"] = {
48756,
},
["A Fall from Grace: Summon High Abbot Landgren"] = {
48757,
},
["召唤钓鱼目标"] = {
48758,
224214,
},
["A Fall from Grace: Bunny Force Cast"] = {
48759,
},
["Teleport to Coldarra DND"] = {
48760,
},
["血色黑鸦祭司影像"] = {
48761,
48763,
},
["A Fall from Grace: Scarlet Raven Priest Image - Master"] = {
48762,
},
["A Fall from Grace: Quest Completion"] = {
48765,
},
["A Fall from Grace: Quest Completion Script"] = {
48769,
},
["瑟里纳尔的视界"] = {
48770,
},
["A Fall from Grace: Kill Credit"] = {
48771,
},
["Remove Serinar's Disguise and Sight"] = {
48772,
},
["A Fall from Grace: High Abbot Ride Vehicle"] = {
48773,
},
["A Fall from Grace: Quest Accept"] = {
48774,
},
["治疗射线"] = {
48775,
98319,
98320,
98321,
98325,
98326,
98327,
261540,
262631,
313151,
313152,
313153,
313154,
},
["阿彻鲁斯死亡战马"] = {
48778,
445194,
},
["启动伐木机"] = {
48779,
},
["小火"] = {
48780,
79236,
},
["Neltharion's Flame Fire Bunny: Periodic Fire Aura"] = {
48786,
},
["奈萨里奥之焰"] = {
48790,
},
["食蕨蛾飞弹"] = {
48791,
},
["冰封之韧"] = {
48792,
58130,
58837,
66023,
292152,
},
["Fern Feeder Missile Effect"] = {
48793,
},
["Fern Feeder Visual"] = {
48795,
},
["Wintergarde Invisibility Type C"] = {
48796,
},
["See Wintergarde Invisibility Type C"] = {
48797,
},
["Invisible Stalker Fern Feeder Missile"] = {
48798,
},
["Invisible Stalker Fern Feeder Missile Effect"] = {
48799,
},
["不给糖果就捣乱"] = {
48802,
},
["符文治疗药水注射器"] = {
48807,
},
["死亡之缚"] = {
48808,
},
["生命之缚"] = {
48809,
},
["Despawn Forgotten Soul"] = {
48811,
},
["救治散兵"] = {
48812,
},
["Kill Credit"] = {
48813,
51111,
52030,
52039,
52220,
52224,
52228,
52253,
52346,
52590,
52675,
52680,
53101,
55960,
59591,
59876,
60040,
60042,
63566,
64096,
64506,
65184,
66028,
66788,
67776,
68331,
68663,
70010,
70582,
70584,
70615,
71012,
71451,
73118,
74898,
75081,
75385,
75515,
76131,
77422,
77550,
77572,
77683,
78014,
78108,
78282,
78304,
78513,
83996,
84187,
84196,
84203,
84345,
84565,
85362,
85363,
85364,
85366,
85595,
85946,
88127,
88241,
88266,
88270,
88617,
88618,
88817,
88818,
89096,
89179,
89193,
89324,
89407,
89563,
89576,
89694,
90430,
91122,
91883,
92273,
92274,
92312,
92327,
92344,
92439,
92611,
93062,
93107,
93694,
94439,
94534,
94671,
97409,
97663,
97929,
97938,
98157,
98436,
98548,
98824,
99065,
102384,
102469,
102725,
102732,
102772,
102786,
102932,
103449,
103746,
103810,
104326,
104902,
104983,
105189,
105675,
106032,
106033,
106482,
106703,
118567,
125462,
142678,
149127,
151734,
151840,
151843,
153416,
153806,
153983,
153984,
153988,
153989,
154332,
154371,
155384,
155820,
156146,
156223,
156285,
156517,
156534,
156544,
156630,
156672,
156684,
156701,
156702,
156762,
156836,
156851,
156903,
157468,
157469,
157470,
157471,
157934,
158610,
159732,
160075,
161430,
161431,
162528,
162885,
162886,
162990,
165211,
165238,
167803,
169852,
170979,
176096,
177209,
177210,
177274,
177717,
177718,
180316,
181016,
181256,
181385,
183970,
185154,
185427,
185711,
186259,
186261,
186485,
188445,
188662,
188731,
189528,
189529,
189530,
191680,
197423,
202320,
202322,
202412,
202525,
202529,
202684,
203758,
205512,
206723,
207800,
207893,
209825,
213381,
216244,
216406,
216535,
224658,
227853,
227855,
228175,
228357,
228885,
228897,
229484,
229551,
229648,
229973,
230365,
230380,
230675,
231373,
232615,
232779,
232888,
233082,
233083,
233084,
233085,
233086,
233088,
233121,
233123,
233156,
233330,
233456,
233483,
234088,
234198,
234215,
234218,
234306,
234520,
234614,
239394,
239488,
240221,
240233,
240240,
240601,
241218,
241230,
241279,
241336,
242120,
242158,
242986,
243063,
243334,
243344,
243370,
243371,
243381,
243636,
243684,
244023,
244077,
244175,
244178,
244179,
244308,
244391,
244500,
244516,
244999,
245007,
245431,
245720,
245823,
245838,
245945,
245989,
245999,
246000,
246113,
246221,
247001,
247276,
247516,
248137,
248153,
248159,
248620,
248629,
248644,
248954,
249809,
249914,
249975,
250748,
250749,
250750,
250835,
250836,
251072,
251138,
251157,
251158,
251198,
251277,
251299,
251442,
251443,
252371,
252579,
252593,
252931,
252933,
253043,
253075,
253195,
253311,
253641,
253758,
253848,
253957,
254005,
254006,
254007,
254102,
254546,
254547,
254548,
254549,
254550,
254836,
254982,
254983,
256110,
256114,
256115,
256117,
256118,
256147,
256307,
256559,
256603,
258664,
258667,
258809,
261205,
261822,
261979,
262597,
262680,
262871,
262881,
263145,
265185,
265186,
265715,
265959,
266028,
266076,
267079,
267370,
267371,
267372,
267839,
268676,
268677,
268678,
268679,
268680,
268681,
268682,
268683,
268684,
268890,
268891,
268892,
269122,
269647,
269952,
271252,
272132,
272170,
272628,
273314,
273572,
273791,
274617,
275608,
276937,
277202,
277380,
278651,
278790,
278835,
278836,
279299,
280088,
280089,
280533,
280534,
280777,
280794,
280808,
280960,
281134,
281341,
281873,
282666,
282780,
282923,
283515,
283817,
283913,
283948,
283950,
283951,
283969,
284153,
284154,
284191,
284220,
284843,
285741,
285770,
285844,
286189,
287040,
287041,
287454,
287781,
288352,
288358,
288811,
289476,
290189,
290684,
290773,
290831,
290847,
291319,
291493,
291567,
292584,
292816,
293971,
294041,
296371,
296622,
296664,
297246,
298059,
298706,
298994,
299236,
299282,
299444,
299620,
299695,
299701,
299930,
299931,
300097,
300099,
300114,
300202,
300622,
301194,
301195,
301936,
302374,
302446,
303869,
303889,
304684,
304864,
304903,
304973,
305021,
305686,
305706,
305744,
305762,
305765,
305823,
305855,
305856,
305890,
306298,
306400,
306935,
306976,
307203,
307304,
309037,
309557,
309782,
310114,
311039,
311970,
311973,
312015,
314808,
315046,
315211,
315853,
315854,
315868,
315903,
315969,
316015,
316017,
316699,
316962,
316963,
316965,
316966,
316967,
317148,
317193,
317194,
317584,
317585,
317586,
317682,
317835,
317836,
317942,
317981,
318447,
319099,
319185,
319194,
319599,
319926,
320023,
320157,
321172,
322060,
323046,
325459,
325634,
325636,
326277,
326279,
326280,
326560,
326582,
326665,
326666,
326742,
326743,
327151,
327695,
327841,
329735,
330088,
330090,
330091,
330851,
331593,
331595,
331596,
331597,
331797,
331853,
331854,
331855,
331856,
333017,
335490,
335678,
336520,
336596,
336597,
338445,
339823,
340009,
340065,
340066,
342089,
342090,
342091,
342092,
342095,
342096,
342097,
342098,
342115,
342164,
342295,
343767,
343930,
343951,
343989,
343990,
344040,
344054,
344056,
344082,
344083,
344084,
344086,
344102,
344103,
344104,
344106,
344152,
344173,
344175,
344176,
344184,
344185,
344186,
344188,
344189,
344190,
344191,
344192,
344193,
344194,
344195,
344196,
344197,
344198,
344199,
344200,
344534,
344539,
344540,
344541,
344542,
344547,
344554,
344573,
344891,
345205,
345206,
345216,
345435,
345437,
345584,
345585,
345586,
345588,
345590,
345591,
345592,
345593,
345677,
345679,
345712,
345728,
345738,
345761,
345868,
345878,
345879,
345880,
345881,
345882,
345884,
345900,
345973,
346124,
346362,
346372,
346373,
347365,
347558,
347567,
347568,
347570,
347571,
347584,
347627,
347866,
347867,
348067,
348280,
348440,
348491,
350545,
351984,
352189,
352738,
353542,
354415,
355177,
355188,
355803,
355808,
355817,
357679,
358737,
359007,
359440,
360564,
360749,
360773,
360974,
361507,
361534,
361537,
361578,
361617,
361619,
363005,
364457,
364597,
364598,
364600,
364601,
365906,
365917,
368717,
368727,
368730,
368833,
368836,
368877,
369381,
369383,
369825,
369867,
370334,
370395,
370809,
371819,
372346,
372507,
372673,
372678,
372709,
372732,
372744,
372804,
373653,
373654,
376307,
376309,
377134,
377769,
377975,
384166,
387271,
387345,
387351,
387353,
392816,
395611,
396618,
396725,
397369,
397533,
398262,
398920,
398921,
404143,
405456,
407093,
414290,
414294,
420802,
421525,
426338,
428380,
431604,
433217,
438574,
438575,
447067,
447081,
447110,
456372,
456373,
456374,
456375,
456376,
456377,
456378,
456380,
456381,
456383,
456384,
456385,
456386,
456387,
456388,
1214460,
1214462,
1214925,
1219013,
1219360,
1224907,
1225345,
1225767,
1227170,
1227609,
1228054,
1232985,
1233378,
1237706,
1240873,
1240880,
1241265,
1245684,
1245686,
1245703,
1249396,
1249485,
1249617,
1250310,
1259238,
1260043,
1267119,
1270270,
1280063,
1280922,
1285209,
1285212,
1287692,
1293378,
1295153,
},
["See Death's Door"] = {
48814,
},
["制造黑暗草药剂"] = {
48828,
},
["Forgotten Peasant Credit"] = {
48829,
},
["Forgotten Rifleman Credit"] = {
48830,
},
["Forgotten Knight Credit"] = {
48831,
},
["Forgotten Captain Credit"] = {
48832,
},
["原始怒火"] = {
48834,
141663,
},
["救治步兵"] = {
48845,
},
["精准打击"] = {
48847,
103695,
164323,
209492,
209493,
216172,
248195,
248579,
1267003,
},
["野性狂怒"] = {
48848,
144865,
324835,
324836,
327144,
327146,
},
["复仇撕咬"] = {
48850,
},
["墓穴打击"] = {
48851,
48852,
59079,
59080,
},
["纯净治疗"] = {
48855,
},
["多重挥砍"] = {
48856,
56643,
56645,
279459,
},
["High Commander Halford Wyrmbane: Westguard Keep to Wintergarde Keep Taxi"] = {
48862,
},
["辉煌治疗"] = {
48863,
},
["优雅熏香"] = {
48865,
},
["欧瑞克之歌"] = {
48866,
},
["疯狂打击"] = {
48867,
235926,
235928,
},
["唤天者的迅捷"] = {
48868,
48874,
},
["斑比的复仇"] = {
48869,
},
["Summon Draknid Spiders Trigger"] = {
48870,
},
["裂伤挥砍"] = {
48873,
},
["野兽的印记"] = {
48876,
48877,
59233,
59237,
},
["刺骨挥砍"] = {
48878,
189108,
},
["翻新过的伐木机钥匙"] = {
48881,
},
["灵魂救赎"] = {
48882,
},
["炎爆肉桂球"] = {
48889,
},
["侏儒美味营养糖"] = {
48890,
},
["欢乐薄荷糖"] = {
48891,
},
["魔能奶糖"] = {
48892,
},
["Runed Giant Run Pulse"] = {
48903,
},
["Runed Giant Run Pulse Effect"] = {
48904,
},
["Who Are They: Cast from Questgiver"] = {
48917,
},
["Geist Wall Stand"] = {
48918,
},
["恶鬼踏墙跳"] = {
48919,
},
["凶残撕咬"] = {
48920,
279362,
1214068,
},
["Geist Wall Walk"] = {
48930,
},
["迅捷斑马"] = {
48954,
49322,
},
["战友召唤效果"] = {
48955,
},
["Horde Log Ride 01 Begin"] = {
48960,
},
["Log Ride Horde 00"] = {
48961,
},
["Ember Bolt Periodic"] = {
48964,
},
["黄昏使者的召唤"] = {
48966,
48967,
48968,
48969,
48970,
48971,
48973,
140453,
},
["琥珀闪电"] = {
48972,
},
["投掷电锯"] = {
48984,
320168,
326523,
326536,
},
["闪亮的微笑"] = {
49007,
},
["湮灭"] = {
49020,
56061,
67725,
72360,
75911,
132275,
137747,
156406,
156439,
159335,
171715,
171716,
172716,
175139,
185173,
187893,
196316,
204042,
212497,
222024,
231255,
231257,
254353,
276113,
283520,
283521,
297983,
316687,
316692,
325461,
350733,
355352,
355357,
356292,
358619,
358622,
358640,
358965,
358966,
358982,
360180,
362319,
364528,
364531,
367960,
368962,
368963,
368964,
370133,
370134,
401951,
401952,
405291,
405293,
405850,
406357,
406436,
407222,
410086,
410636,
417537,
424345,
424347,
445507,
454735,
1215568,
1229325,
1229326,
1229327,
1230666,
1249077,
1264082,
1264084,
1293553,
1293554,
1293555,
1293556,
1293557,
1293558,
},
["狂犬之口"] = {
49021,
},
["trapdooropen"] = {
49022,
},
["符文刃舞"] = {
49028,
81256,
192566,
377671,
1237032,
1237128,
1264353,
},
["被凝视"] = {
49029,
},
["trapdoorclose"] = {
49030,
1318374,
},
["自爆效果"] = {
49033,
},
["巫妖之躯"] = {
49039,
50397,
287081,
},
["弹射驾驶员"] = {
49057,
},
["火箭攻击"] = {
49058,
},
["Horde, Hate Monster (Spar Buddy) (>30% Health)"] = {
49059,
},
["哈尔拉德的训诫"] = {
49061,
49062,
},
["点燃燃料"] = {
49063,
135862,
135868,
135872,
},
["召唤冰冷食尸鬼"] = {
49068,
},
["控制蒸汽坦克"] = {
49078,
},
["召唤烟云"] = {
49079,
},
["红玉地狱"] = {
49080,
49426,
},
["放下士兵"] = {
49081,
},
["Ruby Inferno Strafe Spawn"] = {
49082,
},
["Ruby Inferno Strafe Effect"] = {
49083,
},
["结网"] = {
49092,
},
["Venture Straggler Credit"] = {
49093,
},
["体验灵魂出壳"] = {
49097,
},
["Grizzly Hills - Quest - Arugal Teleport Back"] = {
49098,
},
["召唤恶臭的巨魔尸体"] = {
49103,
},
["召唤游荡的尸体"] = {
49104,
},
["召唤复活的暗影法师"] = {
49105,
},
["载具：弹头熔化"] = {
49107,
},
["放下侏儒"] = {
49109,
},
["放置天灾净化器"] = {
49114,
},
["侏儒超载"] = {
49117,
},
["侏儒爆破"] = {
49118,
},
["Plague Wagon Credit"] = {
49122,
},
["Plague Wagon Kill Credit"] = {
49123,
},
["Test Quest Credit - Exit Vehicle Spell"] = {
49124,
},
["感染巨魔"] = {
49125,
},
["召唤食尸鬼"] = {
49126,
52451,
52478,
57913,
70612,
70617,
101198,
101200,
102603,
102604,
102607,
150736,
150739,
150740,
217050,
217069,
245067,
245168,
306097,
},
["Arugal Event Channel"] = {
49128,
},
["Arugal Rotation Channel"] = {
49129,
},
["Arugal Event Invisibility"] = {
49130,
},
["Out of Body Experience Quest Credit"] = {
49131,
},
["Ember Flame (Burning Corpse)"] = {
49132,
},
["Despawn Passengers 2, 3, 4"] = {
49133,
},
["麻醉飞镖"] = {
49134,
286378,
465183,
468009,
474272,
1217095,
1292893,
1293370,
1293459,
1293461,
},
["Tatjana Ping"] = {
49135,
},
["乘坐塔特亚娜的马"] = {
49138,
},
["Tatjana's Horse Exit Spell"] = {
49159,
},
["召唤塔特亚娜"] = {
49162,
},
["永久不稳定性"] = {
49163,
},
["变狼术"] = {
49170,
},
["极度易爆"] = {
49171,
},
["狼之魂"] = {
49172,
49173,
49180,
},
["乘坐火箭推进弹头"] = {
49177,
},
["召唤水晶处理者"] = {
49179,
},
["弹头引线"] = {
49181,
},
["凛风冲击"] = {
49184,
53536,
61061,
61066,
79896,
107116,
165740,
172750,
237680,
283498,
283501,
310386,
314864,
315937,
316800,
},
["第七军团机枪"] = {
49190,
49191,
},
["复仇角斗士的虚空幼龙"] = {
49193,
},
["红玉之箭"] = {
49197,
},
["Ruby Arrow Periodic"] = {
49199,
},
["召唤石像鬼"] = {
49206,
52190,
52602,
61777,
317250,
1242147,
},
["Defending Wyrmrest Temple: Summon Wyrmrest Defender"] = {
49207,
},
["Ember Flame Strafe Spawn"] = {
49209,
},
["Ember Flame Strafe Effect"] = {
49210,
},
["琥珀烈焰"] = {
49211,
},
["Defending Wyrmrest Temple: Character Script Cast From Gossip"] = {
49213,
},
["自我摧毁序列开始"] = {
49218,
},
["制造永恒空气"] = {
49234,
},
["红玉爆炸"] = {
49241,
},
["制造永恒火焰"] = {
49244,
},
["制造永恒之水"] = {
49245,
},
["制造永恒暗影"] = {
49246,
},
["制造永恒生命"] = {
49247,
},
["制造永恒之土"] = {
49248,
},
["解散坐骑"] = {
49249,
162175,
162570,
164493,
165505,
175755,
215641,
226801,
316404,
371419,
377042,
442986,
443007,
443012,
473551,
1246642,
1258776,
1294988,
},
["弹头弹射"] = {
49251,
},
["熔炼钴锭"] = {
49252,
},
["龙眠神殿防御者坐骑"] = {
49256,
},
["Alliance Boat to Torpedo"] = {
49257,
},
["熔炼萨隆邪铁"] = {
49258,
},
["Despawn Driver"] = {
49259,
},
["放下乘客"] = {
49261,
50077,
50078,
50079,
50080,
50081,
},
["Warhead Eject Kill Credit"] = {
49262,
},
["炽热疾速"] = {
49264,
57092,
66179,
101483,
108843,
126305,
255718,
307055,
389178,
},
["捆绑野生胡萝卜"] = {
49266,
},
["Mount Mustang Cue"] = {
49267,
},
["乘坐高地野马"] = {
49282,
},
["上缴缰绳"] = {
49285,
},
["暮冬城狮鹫乘客"] = {
49288,
},
["召唤赛车"] = {
49289,
},
["鱼雷爆炸"] = {
49290,
},
["红玉腐蚀"] = {
49292,
101732,
},
["赛车重击"] = {
49293,
},
["Slam to ME"] = {
49294,
49298,
},
["赛车火箭冲击"] = {
49297,
},
["Racer Slam, find Target"] = {
49299,
},
["Racer Slam Hit Destination"] = {
49302,
},
["Flight + Speed"] = {
49303,
},
["召唤冰冷通灵师"] = {
49304,
},
["Teleport to Boss 1 DND"] = {
49305,
},
["完全法力回复"] = {
49307,
},
["Utgarde Pinnacle Guantlet Reset Check"] = {
49308,
},
["Proximity Mine Visual"] = {
49310,
},
["Proximity Mine Pulse Visual"] = {
49311,
},
["驯服铲齿鹿"] = {
49312,
},
["Proximity Mine Area Aura"] = {
49313,
},
["已召唤龙眠神殿防御者"] = {
49314,
},
["冰冷火炮"] = {
49315,
49316,
},
["Players Won - H - Summon Dark Iron Dwarf Plans"] = {
49318,
},
["惊吓高地野马"] = {
49319,
},
["Remove Proximity Visual Aura"] = {
49320,
},
["Highland Mustang Spooking Credit"] = {
49323,
},
["Racer Slam Hit (Timing Missile)"] = {
49324,
},
["Racer Slam, resolve"] = {
49325,
},
["Racer Slam, death scene: Driver"] = {
49326,
},
["Racer Slam, death scene: debris"] = {
49327,
},
["Racer Slam, death scene, Driver Over"] = {
49328,
},
["召唤进攻的冰冷食尸鬼"] = {
49329,
},
["矿井爆破"] = {
49330,
},
["弹头搜寻地雷"] = {
49332,
},
["寒冰监牢"] = {
49333,
},
["Cannibalize Visual"] = {
49334,
},
["Wyrmrest Defender version 2: Transform into Dragon form"] = {
49335,
},
["Racer Slam, death scene: car flip"] = {
49336,
},
["Racer Slam, death scene: car flip Parent"] = {
49337,
},
["Racer Slam, death scene: car flip fire"] = {
49338,
},
["Horde Kill Credit Torpedo"] = {
49340,
},
["冰霜喷射"] = {
49343,
99745,
},
["召唤翡翠幼龙"] = {
49345,
74730,
75638,
},
["琥珀幼龙之鞍"] = {
49346,
49460,
},
["种植红玉橡果"] = {
49349,
},
["打架赛车控制器"] = {
49352,
},
["Racer Slam, death scene: car flip Get Dest"] = {
49353,
},
["Perpetual Instability Proc"] = {
49355,
},
["腐烂"] = {
49356,
130825,
245098,
254383,
340630,
388260,
1244332,
1244334,
1245051,
1245055,
1253222,
},
["美酒节坐骑变形"] = {
49357,
52845,
},
["传送：斯通纳德"] = {
49358,
},
["传送：塞拉摩"] = {
49359,
292018,
},
["传送门：塞拉摩"] = {
49360,
121858,
},
["传送门：斯通纳德"] = {
49361,
121856,
},
["传送门效果：塞拉摩"] = {
49362,
},
["传送门效果：斯通纳德"] = {
49363,
},
["重归尘土"] = {
49364,
},
["摧毁碧蓝巨龙圣地能量"] = {
49367,
},
["Racer Slam, death scene, Summon Driver and Flames"] = {
49368,
},
["Wyrmrest Defender: Destabilize Azure Dragonshrine Effect"] = {
49370,
},
["Horde Boat to Torpedo"] = {
49372,
},
["假人"] = {
49375,
49551,
120098,
122412,
130525,
133766,
187975,
195657,
196960,
197411,
202849,
205173,
205614,
205667,
205668,
205669,
205670,
205671,
205672,
205711,
205715,
205716,
205982,
207034,
210618,
226924,
226925,
226926,
226928,
227962,
228628,
230206,
236317,
240953,
244411,
244452,
244459,
244492,
244537,
247984,
252002,
298505,
300167,
306283,
314065,
314184,
317127,
317251,
319084,
319097,
319335,
320598,
332149,
333718,
342516,
344899,
345732,
346731,
348550,
348670,
348671,
359260,
365628,
368526,
415057,
467422,
474364,
1219647,
1219650,
1220598,
1220612,
1220613,
1222029,
1243085,
1243459,
1289924,
1299200,
},
["美酒节科多兽"] = {
49378,
50869,
},
["大型美酒节科多兽"] = {
49379,
},
["RC Car (Red) Look and Pacify"] = {
49384,
},
["美酒节奖券兑换"] = {
49387,
},
["地精弹头"] = {
49389,
},
["Skeleton Invis"] = {
49399,
},
["召唤玩家骷髅"] = {
49400,
},
["投掷雪球"] = {
49404,
56753,
145361,
191476,
275631,
383353,
383354,
1235404,
},
["Invader Taunt Trigger"] = {
49405,
},
["Invader Taunt Effect"] = {
49406,
},
["Generic Quest Invisibility 1"] = {
49414,
163465,
382756,
},
["Generic Quest Invisibility 2"] = {
49415,
},
["Generic Quest Invisibility Detection 1"] = {
49416,
262822,
},
["Generic Quest Invisibility Detection 2"] = {
49417,
},
["Ride Emerald Drake Que"] = {
49427,
},
["控制狗"] = {
49428,
},
["Force Cast Control Dog"] = {
49429,
},
["Skeleton Summon Cue"] = {
49430,
},
["Ride Skeleton Cue"] = {
49433,
},
["乘坐骷髅"] = {
49434,
},
["Racer Slam, death: root and pacify"] = {
49439,
},
["Racer Slam, Slamming"] = {
49440,
},
["赛车连胜次数"] = {
49444,
},
["Racer Kill Counter Reset"] = {
49446,
},
["狼獾人之网"] = {
49453,
},
["Summon Invader A"] = {
49456,
},
["Summon Invader B"] = {
49457,
},
["Summon Invader C"] = {
49458,
},
["Ride Amber Drake Que"] = {
49459,
},
["召唤琥珀幼龙"] = {
49461,
},
["召唤红玉幼龙"] = {
49462,
},
["Ride Ruby Drake Que"] = {
49463,
},
["红玉幼龙之鞍"] = {
49464,
},
["Mole Machine Portal Schedule"] = {
49466,
},
["使用烈酒的遥控器"] = {
49468,
49844,
},
["Summon Mole Machine Hearth PoV Bunny"] = {
49469,
},
["喝咖啡"] = {
49472,
1224602,
1224604,
},
["Mole Machine Hearth Aura Already Porting"] = {
49476,
},
["Mole Machine Port to Hearth"] = {
49493,
},
["清醒"] = {
49494,
86829,
127380,
129041,
129044,
129045,
129050,
129051,
129052,
129053,
129054,
129069,
129070,
134689,
134700,
134746,
177784,
217236,
},
["Alliance Kill Credit Torpedo"] = {
49510,
},
["飞往群星之墓的狮鹫"] = {
49511,
},
["RC Car (Any) Look, Vibration"] = {
49516,
},
["生命诅咒"] = {
49527,
59972,
83562,
},
["末日突降"] = {
49530,
81340,
461135,
},
["暮冬要塞机枪"] = {
49547,
},
["冰棱"] = {
49549,
},
["召唤受伤的士兵"] = {
49550,
49554,
},
["Mindless Ghoul Aggro"] = {
49552,
49553,
},
["获取受伤的士兵"] = {
49556,
},
["Ping Rifleman"] = {
49557,
},
["座狼之血药剂"] = {
49559,
},
["狼人变形"] = {
49561,
84798,
189626,
199240,
199241,
199256,
204638,
249098,
304954,
},
["天爪枭的绒毛"] = {
49566,
},
["Circle of Life: Summon Reincarnated Skytalon"] = {
49581,
},
["机枪指挥官"] = {
49584,
},
["自然愤怒之种"] = {
49587,
},
["时间裂隙"] = {
49592,
},
["生命之触"] = {
49617,
},
["That Which Creates Can Also Destroy: Target Banish"] = {
49620,
},
["法力回复加成"] = {
49622,
},
["活跃"] = {
49623,
},
["勇气之焰"] = {
49625,
},
["中士的信号弹"] = {
49634,
},
["Trapper Force Reaction"] = {
49640,
},
["先锋军狮鹫"] = {
49641,
},
["先锋军狮鹫缰绳"] = {
49642,
},
["守护者的符文"] = {
49643,
},
["守护者之击"] = {
49644,
119843,
},
["尤格萨隆显现"] = {
49646,
},
["召唤裂隙"] = {
49648,
455809,
},
["Summon Fissure Effect"] = {
49649,
},
["裂隙"] = {
49656,
76785,
76786,
161596,
161597,
161598,
161600,
161605,
162404,
162406,
192522,
193238,
193355,
213214,
213217,
213219,
248583,
364380,
381405,
381440,
381446,
381454,
381597,
381679,
406484,
},
["Shadow Portal Visual"] = {
49666,
433713,
},
["裂隙爆炸"] = {
49667,
83992,
},
["黑暗之光"] = {
49668,
59004,
170784,
426127,
426152,
},
["BOTM - Vendor - Transform -  Alliance"] = {
49672,
},
["BOTM - Vendor - Transform -  Horde"] = {
49673,
},
["塞尔赞的护命匣"] = {
49674,
},
["石头践踏"] = {
49675,
306203,
338863,
},
["礼服鞋"] = {
49677,
},
["鱼叉锁链"] = {
49679,
49682,
49683,
49684,
},
["冬拥湖战斗机"] = {
49680,
},
["Wintergrasp Vehicle 2"] = {
49681,
},
["Mystery of the Infinite: Script Effect Player Cast Mirror Image"] = {
49686,
},
["集束火箭"] = {
49687,
135574,
136109,
136110,
136284,
136297,
},
["火箭弹"] = {
49688,
},
["前部火炮"] = {
49691,
49692,
49693,
},
["召唤塞尔赞的护命匣"] = {
49695,
},
["Infected (Visual Only) (Through Death)"] = {
49702,
},
["腐蚀喷吐"] = {
49703,
54326,
59018,
222473,
222474,
387012,
391800,
394620,
394622,
1218066,
1218067,
},
["罩网"] = {
49704,
51152,
51168,
447143,
447144,
447155,
},
["Cosmetic: Arcane Barrage"] = {
49705,
},
["Cosmetic: Arcane Barrage Impact"] = {
49706,
224254,
},
["不稳定的毒药"] = {
49709,
},
["Shadowy Weapon Proc"] = {
49713,
},
["凝固汽油弹"] = {
49714,
49716,
53420,
66186,
66195,
147136,
159093,
159100,
159315,
164788,
164789,
164790,
164879,
164882,
280140,
280142,
},
["黑暗武器"] = {
49715,
},
["符文之拳"] = {
49717,
},
["Wintergrasp Vehicle (Bomber)"] = {
49719,
},
["冰冷触摸"] = {
49723,
50349,
52372,
52378,
53549,
55313,
55331,
59011,
59131,
60952,
66021,
67718,
69916,
70589,
70591,
79897,
},
["Thel'zan's Gateway"] = {
49726,
},
["符文冲击"] = {
49729,
52702,
53068,
59151,
204351,
275980,
469131,
},
["死亡荨麻"] = {
49730,
},
["Projections and Plans: Kill Credit"] = {
49731,
},
["蟑螂死亡"] = {
49732,
},
["Infected (Visual Only) (Small) (Through Death)"] = {
49733,
},
["Thel'zan Intro Beams"] = {
49734,
},
["实验混合剂"] = {
49736,
327740,
327741,
},
["BOTM - Fire Brew - Belch Fire Visual"] = {
49737,
},
["内燃"] = {
49738,
266134,
266136,
457787,
457788,
457792,
},
["召唤岩石元素"] = {
49742,
74552,
},
["召唤红玉花朵"] = {
49743,
49744,
49745,
57584,
},
["Summon Ruby Flower Spawner"] = {
49746,
},
["制造实验混合剂"] = {
49747,
},
["刺骨打击"] = {
49749,
277116,
},
["蜜饯"] = {
49750,
},
["正义之锤"] = {
49751,
53595,
54423,
66867,
66903,
66904,
66905,
88263,
150627,
150628,
171922,
177896,
221647,
249690,
249691,
282073,
317854,
339091,
},
["毁灭符文"] = {
49753,
49755,
52715,
56036,
56037,
126943,
126944,
126945,
172910,
172912,
175636,
175642,
204379,
204386,
325219,
325236,
325324,
325331,
325361,
360312,
360459,
360482,
362504,
},
["被注视"] = {
49754,
304795,
335401,
},
["BOTM - Woodland Brew - Squirrel Love Aura"] = {
49757,
},
["火箭助推地精手榴弹"] = {
49760,
311205,
},
["火箭推进式地精手雷（RP-GG）"] = {
49761,
49769,
},
["实验混合剂不稳定"] = {
49763,
},
["BOTM - Woodland Brew - Squirrel Hate"] = {
49764,
},
["弗塔根的决心"] = {
49765,
},
["Long Distance Camera"] = {
49770,
},
["控制防空炮"] = {
49771,
49797,
},
["Cower + Fear Visual"] = {
49774,
49775,
},
["Force Master to Autorun"] = {
49776,
},
["BOTM - Flowery Brew - Summon Flowers"] = {
49798,
},
["BOTM - Flowery Brew - Grow"] = {
49801,
},
["塞尔赞的爪牙"] = {
49808,
49809,
},
["地雷"] = {
49811,
49839,
57375,
65345,
65346,
65347,
156379,
258210,
305083,
},
["空雷"] = {
49814,
49815,
},
["扼杀之雾"] = {
49816,
67022,
},
["瑟里格的视界"] = {
49817,
},
["花儿"] = {
49818,
},
["霜之哀伤入鞘"] = {
49820,
},
["浮肿"] = {
49822,
},
["BOTM - Bubble Brew - Summon Bubble"] = {
49823,
},
["阿尔萨斯召唤亡魂"] = {
49824,
49825,
},
["BOTM - Bubble Brew - Bubble Pulse"] = {
49826,
},
["BOTM - Bubble Brew - Bubble Self Aura"] = {
49827,
},
["Frostmourne Cavern Quest Credit"] = {
49829,
},
["BOTM - Bubble Brew - Pop"] = {
49830,
},
["震击能量"] = {
49836,
},
["BOTM - Bubble Brew - Pop Visual"] = {
49837,
},
["震击之枪"] = {
49840,
219551,
247367,
251032,
},
["扰乱打击"] = {
49841,
},
["紊乱心智"] = {
49842,
},
["先祖的焦虑之血"] = {
49843,
},
["召唤瓦加德狮鹫"] = {
49845,
49848,
},
["Mole Machine Port to Grim Guzzler (Portal)"] = {
49846,
311220,
},
["火箭加速"] = {
49847,
79430,
142005,
142015,
142016,
142018,
165445,
},
["Speed Test"] = {
49851,
},
["Make Bunny Summon Mole Machine"] = {
49858,
},
["BOTM - Belch Brew - Belch Visual"] = {
49860,
},
["BOTM - Vomit Brew - Vomit Visual"] = {
49867,
},
["作呕"] = {
49869,
220134,
1216076,
1223590,
1223594,
},
["黏呼呼的！"] = {
49870,
453243,
453254,
453426,
},
["惩戒符文"] = {
49871,
52628,
},
["火箭冲击"] = {
49872,
51673,
69192,
96212,
130205,
263519,
263520,
263521,
},
["Mystery of the Infinite: Future You's Mirror Image Aura"] = {
49889,
},
["永恒沙漏"] = {
49890,
60808,
},
["d"] = {
49891,
},
["锁定目标"] = {
49897,
165008,
293859,
328477,
328479,
471348,
474257,
},
["启动机械臂"] = {
49899,
},
["召唤永恒攻击者"] = {
49900,
},
["召唤永恒毁灭者"] = {
49901,
},
["召唤永恒时空法师"] = {
49902,
},
["召唤永恒裂时者"] = {
49905,
60887,
},
["粉色雷象"] = {
49908,
},
["撞击波"] = {
49922,
78799,
79831,
234654,
257598,
257600,
381521,
},
["Mystery of the Infinite: Future You's Mirror Class Aura"] = {
49925,
},
["Mystery of the Infinite: Summon Future You"] = {
49931,
},
["鱼人的妖术"] = {
49935,
},
["Mystery of the Infinite: Force Cast to Player of Summon Future You"] = {
49942,
},
["Strip Master's Aura"] = {
49944,
},
["切割激光"] = {
49945,
49947,
49957,
73867,
73873,
144573,
144575,
144576,
144918,
145190,
146001,
148824,
148825,
167118,
167216,
},
["金属箔片"] = {
49946,
},
["BOTM - Jungle Brew - Jungle Madness Summon Aura"] = {
49949,
},
["BOTM - Jungle Brew - Jungle Madness Summon"] = {
49950,
},
["召唤库塞尔"] = {
49952,
},
["BOTM - Jungle Brew - Jungle Madness Summon More"] = {
49954,
},
["灼热伤口"] = {
49956,
208935,
211756,
222079,
372860,
},
["召唤达卡莱萨满祭司"] = {
49958,
},
["召唤达卡莱守卫者"] = {
49959,
},
["召唤达卡莱"] = {
49960,
},
["闪现突袭"] = {
49961,
130393,
218326,
218333,
220930,
221128,
1284775,
},
["丛林的疯狂！"] = {
49962,
},
["BOTM - Jungle Brew - Jungle Madness Music"] = {
49963,
},
["灵魂商人"] = {
49964,
},
["BOTM - Jungle Brew - Jungle Madness Scared"] = {
49965,
},
["Iron Rune Construct Taxi"] = {
49975,
49976,
},
["Kyle's Test Spell (Internal Only)"] = {
49977,
},
["利爪之握"] = {
49978,
53442,
},
["贪婪病菌"] = {
49980,
49983,
},
["机关枪"] = {
49981,
60906,
60907,
74438,
74439,
132740,
},
["Portal Effect: Valgarde"] = {
49993,
},
["Portal Effect: Valiance Keep"] = {
49994,
},
["Portal Effect: Vengeance Landing"] = {
49995,
},
["Portal Effect: Warsong Hold"] = {
49996,
},
["Portal Effect: Shattrath Return"] = {
49997,
},
["血誓"] = {
50001,
50141,
201340,
201342,
201374,
202351,
202352,
1248214,
},
["洛伊的独木舟"] = {
50004,
50005,
},
["乘坐掠龙鱼叉"] = {
50006,
50007,
},
["BOTM - Jungle Brew - Jungle Invisibility Aura"] = {
50008,
},
["时髦的太阳镜"] = {
50009,
},
["BOTM - Jungle Brew - Jungle Madness Vision Effect"] = {
50010,
},
["掠龙者的鱼叉声"] = {
50011,
},
["See Nozdormu Invisibility"] = {
50012,
},
["Nozdormu Invisibility"] = {
50013,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Nozdormu"] = {
50014,
},
["You're a ...! (NPC) Death Scene"] = {
50015,
},
["Handshake Kill Credit"] = {
50016,
},
["Mystery of the Infinite: Hourglass cast See Invis on Master"] = {
50020,
},
["替换达库鲁的药剂"] = {
50021,
},
["Mystery of the Infinite: Future You's Despawn Timer"] = {
50022,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Farewell"] = {
50023,
},
["瘟疫桶"] = {
50025,
57606,
59761,
84804,
85147,
85846,
89463,
91689,
188508,
},
["天灾软泥"] = {
50026,
57607,
61858,
84802,
84803,
85145,
85146,
85844,
85845,
89461,
89462,
282904,
},
["拖动灵魂"] = {
50027,
},
["前往西部卫戍要塞"] = {
50028,
},
["扔下木乃伊"] = {
50032,
},
["Scourged Troll Mummy Kill Credit"] = {
50035,
},
["Nexus Energy Cosmetic"] = {
50036,
51518,
},
["Mystery of the Infinite: Future You's Whisper to Controller - Random"] = {
50037,
},
["哈瑞的渡船"] = {
50038,
50039,
},
["增强打击"] = {
50044,
50045,
59213,
59214,
},
["噬骨之痛"] = {
50046,
},
["BOTM - Jungle Brew - Jungle Gnome Vanish Aura"] = {
50048,
},
["Ethereal Pet Aura OnKill"] = {
50050,
},
["虚灵宠物光环"] = {
50051,
},
["Ethereal Pet onSummon"] = {
50052,
},
["离心之盾"] = {
50053,
},
["快步轻盈"] = {
50054,
},
["Ethereal Pet Aura Remove"] = {
50055,
},
["内脏收缩"] = {
50056,
},
["Mystery of the Infinite: Hourglass of Eternity Visual/Sound Aura"] = {
50057,
},
["Pet OnKill Steal Essence - Get Target"] = {
50059,
},
["南瓜士兵"] = {
50062,
177946,
},
["Ethereal Pet OnKill Give Token (Missile)"] = {
50063,
},
["沃鲁夫的载具"] = {
50064,
},
["南瓜冲击"] = {
50066,
},
["Ethereal Pet OnKill Give Token"] = {
50067,
},
["Wyrmrest Defender: Flight Aura"] = {
50069,
},
["召唤南瓜士兵"] = {
50070,
50071,
177944,
},
["BOTM - Bubble Brew - Trigger Missile"] = {
50072,
},
["Wyrmrest Defender: Force Player to Ride Wyrmrest Defender"] = {
50073,
},
["割碎血肉"] = {
50075,
},
["能量链接"] = {
50087,
50088,
352020,
352547,
},
["悲惨之触"] = {
50090,
},
["[DND] BOTM - Honey Brew - Rooted"] = {
50095,
},
["Ice Spike Trigger"] = {
50097,
},
["野兽出笼！"] = {
50099,
},
["Ethereal Pet OnKill Steal Essence"] = {
50101,
},
["Ulfang: Force Cast Player Eyes of the Eagle"] = {
50102,
},
["Alpha Worg: Quest Completion Script"] = {
50103,
},
["Alpha Worg: Quest Complete"] = {
50104,
},
["强烈飓风"] = {
50105,
},
["吸取魔法"] = {
50131,
50132,
100394,
100395,
182837,
},
["Teleport - Coldarra, Transitus Shield to Amber Ledge"] = {
50135,
},
["Emerge Visual"] = {
50142,
274948,
},
["正义净化"] = {
50146,
},
["挥之不去的记忆"] = {
50153,
},
["Fuel Tank Aggro"] = {
50162,
},
["唤醒魔棒"] = {
50165,
},
["座狼之血"] = {
50166,
},
["The Cleansing: Summon Your Inner Turmoil"] = {
50167,
},
["鳍肢重击"] = {
50169,
227185,
},
["召唤粉色雷象卫士"] = {
50180,
},
["奥术急速光环"] = {
50182,
56827,
76591,
},
["Parading Pink Elekk Life Aura"] = {
50186,
},
["狂野连枷"] = {
50188,
50189,
},
["麦卡的草药包"] = {
50194,
},
["腐烂之触"] = {
50196,
50197,
194982,
256951,
265881,
318312,
339046,
},
["魔法燃烧"] = {
50198,
56860,
},
["Cosmetic - Right Hand Sparkle"] = {
50200,
},
["Spotlight (Small)"] = {
50201,
},
["钢腭"] = {
50204,
},
["沸水蒸汽"] = {
50206,
396877,
},
["微风"] = {
50215,
50216,
84638,
84651,
85734,
85740,
89813,
142521,
142525,
142844,
142850,
166778,
166789,
166795,
166811,
176257,
176263,
176265,
176266,
177135,
177137,
177139,
177142,
240954,
374227,
},
["The Cleansing: Script Effect Player Cast Mirror Image"] = {
50217,
},
["The Cleansing: Your Inner Turmoil's Mirror Image Aura"] = {
50218,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - Spawn 01"] = {
50219,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - Spawn 02"] = {
50221,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - On Health 50%"] = {
50222,
},
["The Cleansing: Your Inner Turmoil's Whisper to Controller - On Death"] = {
50223,
},
["Zombie-Vision!"] = {
50224,
},
["Dragonblight Invisiblity"] = {
50225,
50226,
},
["Random Aggro (Taunt)"] = {
50230,
50231,
92111,
92112,
},
["灼热之怒"] = {
50232,
209287,
219548,
254026,
254027,
254028,
254029,
421987,
421992,
422000,
423301,
},
["Spotlight (Scaled to Creature)"] = {
50236,
473150,
},
["The Cleansing: Your Inner Turmoil's On Death Cast on Master"] = {
50238,
},
["闪避机动"] = {
50240,
51946,
74160,
173302,
373549,
377067,
457533,
1251526,
},
["闪避能量"] = {
50241,
},
["1000001"] = {
50242,
},
["语言"] = {
50243,
76252,
79738,
79739,
79740,
79741,
79742,
79743,
79744,
79746,
79747,
79748,
79749,
131701,
143368,
143369,
262438,
262486,
273105,
274743,
292489,
292495,
312766,
312769,
362633,
362634,
443602,
443603,
1238201,
1238202,
},
["钳爪"] = {
50245,
117372,
129438,
},
["1001000"] = {
50246,
},
["伊利丹之路"] = {
50247,
89733,
},
["闪避光环"] = {
50248,
},
["伊利丹之路的烈焰"] = {
50249,
},
["抽血"] = {
50250,
50252,
51013,
374598,
374606,
374609,
425748,
454871,
1300791,
1300792,
1300793,
1300795,
1300806,
1301035,
1301397,
1313778,
1313783,
1313789,
1315736,
1315737,
},
["吸能"] = {
50251,
},
["淬毒长矛"] = {
50255,
50258,
55521,
58967,
59331,
59334,
60988,
76516,
81249,
197959,
278178,
374221,
427376,
},
["沸水冲击"] = {
50257,
},
["心灵手巧"] = {
50261,
92680,
341311,
378427,
},
["水手的迅捷"] = {
50263,
},
["挫志呜啦哇啦"] = {
50267,
80522,
},
["倾泻滑油"] = {
50269,
},
["稳定的魔法"] = {
50275,
},
["扔酒杯"] = {
50276,
},
["Barreled Control Aura"] = {
50278,
},
["Copy of Elemental Shield"] = {
50279,
},
["油滑之罩"] = {
50280,
},
["黑色迁跃跟踪者"] = {
50281,
},
["投掷圣物"] = {
50282,
},
["致盲虫群"] = {
50283,
50284,
},
["尘土云"] = {
50285,
174764,
246785,
256333,
256334,
256336,
256359,
256365,
256366,
260792,
267045,
268705,
268706,
333201,
333258,
454926,
464653,
},
["Azure Dragon: On Death Force Cast Wyrmrest Defender to Whisper to Controller - Random"] = {
50287,
},
["Argent Crusade, We Are Leaving!: Argent Soldier Quest Credit"] = {
50289,
},
["Fire Upon the Waters: Sail Burning Kill Credit"] = {
50290,
},
["Imperial Eagle Flight Target"] = {
50292,
},
["粘性之网"] = {
50295,
246855,
306280,
446344,
446349,
446365,
},
["投石未命中"] = {
50298,
},
["宗师级急救"] = {
50299,
},
["宗师级草药学"] = {
50301,
},
["碎片喷溅"] = {
50302,
57051,
},
["猪流感"] = {
50303,
},
["宗师级剥皮"] = {
50307,
},
["宗师级采矿"] = {
50309,
},
["Mole Machine Emerge"] = {
50313,
},
["跳舞球"] = {
50314,
50315,
124526,
473080,
1218440,
1218446,
},
["召唤跳舞球"] = {
50317,
},
["Flying Disc Demo"] = {
50320,
},
["尖锐之骨"] = {
50323,
},
["刚刚扔掉旗帜"] = {
50326,
50327,
},
["吸血之毒"] = {
50328,
174130,
219549,
},
["控制维库鱼叉炮"] = {
50331,
},
["愚者之祸"] = {
50332,
},
["天灾之钩"] = {
50335,
},
["掠龙鱼叉"] = {
50337,
50338,
50339,
},
["噩梦之触"] = {
50341,
},
["合并魔像蓝图"] = {
50342,
},
["龙眠指挥官"] = {
50343,
},
["梦境通道"] = {
50344,
},
["注射疫病"] = {
50356,
},
["腐烂护甲"] = {
50361,
},
["岩石护盾"] = {
50363,
50364,
175058,
257567,
},
["虚灵利口酒变异"] = {
50368,
},
["虚灵利口酒"] = {
50369,
},
["蒸汽冲击"] = {
50375,
52531,
59141,
66203,
93655,
128408,
147863,
157971,
157974,
157975,
160431,
173169,
216194,
288277,
336394,
336395,
395122,
395123,
395159,
396302,
419771,
419823,
},
["血孢迷雾"] = {
50380,
},
["Cosmetic - Stun (no anim)"] = {
50381,
},
["唤醒亡魂"] = {
50382,
50383,
},
["血肉构造体测试"] = {
50389,
50390,
},
["骑乘训练师广告"] = {
50398,
50399,
},
["锋锐之霜"] = {
50401,
51714,
281425,
},
["炙烤"] = {
50402,
154661,
228389,
374914,
374915,
464983,
},
["掷骨"] = {
50403,
81586,
82625,
115082,
221314,
267672,
372226,
372955,
},
["铸雷之怒"] = {
50405,
},
["獠牙打击"] = {
50410,
},
["猛犸人冲锋"] = {
50413,
52088,
52167,
52169,
},
["死亡法术"] = {
50415,
331676,
331677,
},
["冰冷武器"] = {
50416,
50484,
61165,
61166,
},
["暗淡的复仇军精华"] = {
50425,
},
["召唤龙眠征服者"] = {
50426,
},
["水元素之链"] = {
50427,
},
["Wyrmrest Vanquisher Dummy"] = {
50428,
50429,
},
["吞噬食尸鬼"] = {
50430,
50431,
50432,
50437,
},
["裂胫"] = {
50433,
},
["Script Cast Summon Image of Drakuru 05"] = {
50439,
},
["Reagent Check (Survival Mojo)"] = {
50441,
},
["Crystal Spike Pre-visual"] = {
50442,
},
["滋养"] = {
50443,
50464,
52554,
57765,
59991,
63242,
63556,
66066,
88753,
88754,
93332,
289022,
338349,
388003,
422090,
423612,
423618,
428004,
},
["西亚斯的闪电箭"] = {
50456,
},
["反魔法领域"] = {
50461,
50462,
51052,
52893,
52894,
53636,
53637,
79907,
135233,
145629,
162624,
162625,
164065,
164225,
165775,
222791,
332829,
332831,
357030,
361629,
396883,
397303,
397304,
397305,
397306,
397307,
397308,
401390,
401391,
401392,
401393,
},
["Blackriver PvP Master"] = {
50467,
},
["Blackriver Kill Credit"] = {
50468,
},
["堕落节律"] = {
50470,
52579,
52621,
},
["Escape from Silverbrook Credit Master"] = {
50471,
},
["掉落安提沃克的镰刀"] = {
50472,
},
["Escape from Silverbrook Credit"] = {
50473,
},
["召唤兽群"] = {
50476,
50495,
50496,
154975,
155668,
162942,
239669,
239671,
272189,
356386,
356387,
356388,
395265,
395288,
},
["虚灵精华之球"] = {
50477,
},
["虚灵精华之球冲击"] = {
50478,
},
["泰坦之握（持盾）"] = {
50483,
},
["Create Disco Ball Visual Object"] = {
50487,
},
["Dismount Passengers 1 & 2"] = {
50491,
},
["Listening to Music CHECK"] = {
50492,
279071,
},
["听音乐"] = {
50493,
},
["闪电护体"] = {
50494,
},
["混乱尖叫"] = {
50497,
50513,
},
["Listening to Music (Parent)"] = {
50499,
},
["犀牛冲锋"] = {
50500,
55193,
},
["血肉收割"] = {
50501,
},
["Rainspeaker Oracle State"] = {
50503,
},
["解散石像鬼"] = {
50515,
},
["恐怖海盗"] = {
50517,
215841,
304062,
},
["纵深之击"] = {
50520,
},
["鳄鱼人践踏"] = {
50522,
},
["麻痹黏液"] = {
50523,
51137,
277106,
277107,
},
["烟火弹幕"] = {
50530,
},
["Gossip NPC Appearance - All, Pirate Day"] = {
50531,
},
["Questgiver Loves Direbrew's Brew"] = {
50532,
},
["扫击"] = {
50533,
440245,
},
["喷射打击"] = {
50538,
},
["Cosmetic - Parachute Stuck"] = {
50544,
},
["The Focus on the Beach: Ley Line Focus Control Ring Effect"] = {
50546,
},
["Atop the Woodlands: Ley Line Focus Control Amulet Effect"] = {
50547,
},
["The End of the Line: Ley Line Focus Control Talisman Effect"] = {
50548,
},
["Carving Stone Visual"] = {
50549,
},
["Horde Questgiver Takes a drink"] = {
50551,
},
["Horde Questgiver Tries Dire Brew"] = {
50552,
},
["雕刻石头"] = {
50554,
50562,
50563,
50568,
50569,
},
["Questgiver Finishes Drinking"] = {
50555,
},
["Ride Wilhelm"] = {
50556,
},
["Gryphon to Amberpine Lodge"] = {
50557,
50559,
50629,
},
["召唤征服堡风怒"] = {
50560,
},
["心灵扭曲"] = {
50566,
211932,
309545,
},
["奥术顺劈"] = {
50573,
225096,
231461,
252276,
372218,
372222,
},
["寒冰碎片"] = {
50578,
55046,
61269,
62457,
65370,
69425,
92203,
93527,
93532,
93535,
93542,
93543,
131545,
131546,
142825,
159032,
166869,
169384,
178520,
198544,
258076,
285253,
290621,
298021,
298246,
320771,
336591,
336593,
336600,
336603,
336879,
336880,
336881,
348953,
375876,
375877,
375878,
375950,
380179,
},
["冰霜之球"] = {
50579,
50580,
55889,
67539,
253649,
253650,
253690,
253697,
288617,
288618,
288619,
288629,
288647,
288651,
},
["召唤冰霜之球"] = {
50583,
50584,
50586,
},
["寒冰巨石"] = {
50588,
52613,
54673,
386222,
386264,
389683,
389900,
406432,
406434,
},
["召唤劫掠者瑟菲克斯"] = {
50595,
},
["Spirit Particles (purple) + Dead"] = {
50596,
},
["寒冰石笋"] = {
50597,
},
["智力卷轴 II"] = {
50598,
},
["智力卷轴 III"] = {
50599,
},
["智力卷轴 IV"] = {
50600,
},
["智力卷轴 V"] = {
50601,
},
["智力卷轴 VI"] = {
50602,
},
["智力卷轴 VII"] = {
50603,
},
["智力卷轴 VIII"] = {
50604,
},
["全能卷轴 II"] = {
50605,
},
["全能卷轴 III"] = {
50606,
},
["全能卷轴 IV"] = {
50607,
},
["全能卷轴 V"] = {
50608,
},
["全能卷轴 VI"] = {
50609,
},
["全能卷轴 VII"] = {
50610,
},
["全能卷轴 VIII"] = {
50611,
},
["耐力卷轴 II"] = {
50612,
},
["耐力卷轴 III"] = {
50614,
},
["耐力卷轴 IV"] = {
50616,
},
["耐力卷轴 V"] = {
50617,
},
["耐力卷轴 VI"] = {
50618,
},
["耐力卷轴 VII"] = {
50619,
},
["耐力卷轴 VIII"] = {
50620,
},
["闪电引导"] = {
50626,
50639,
50640,
64768,
69149,
71043,
74742,
82872,
99410,
111828,
134995,
138911,
138912,
140573,
140839,
220594,
237593,
},
["乘坐犀牛"] = {
50628,
},
["撵走所有乘客"] = {
50630,
140641,
},
["黑铁酿酒师饮酒"] = {
50631,
},
["水元素位面之链"] = {
50632,
},
["Crusade Recruit Kill Credit"] = {
50633,
},
["Captain Rupert Kill Credit"] = {
50634,
},
["折磨咆哮"] = {
50636,
},
["法力灼烧"] = {
50637,
50638,
203704,
},
["流浪乐队外套"] = {
50644,
},
["流浪乐队长裤"] = {
50647,
},
["闪现"] = {
50648,
57869,
62578,
64662,
65793,
69904,
101812,
130424,
225948,
226005,
226817,
226818,
226819,
226820,
226950,
1257928,
1322913,
},
["黑铁酿酒师睡觉"] = {
50650,
},
["黑铁酿酒师吹嘘"] = {
50651,
},
["冰霜切割"] = {
50654,
50655,
},
["Cosmetic - Shadow Fissure"] = {
50657,
155854,
},
["聚焦光束"] = {
50658,
174107,
360155,
360323,
360873,
362870,
},
["转化射线"] = {
50659,
54491,
69578,
69856,
},
["动摇的决心"] = {
50661,
147207,
310562,
331440,
},
["强制召唤北伐军战士乔纳森"] = {
50663,
},
["召唤北伐军战士乔纳森"] = {
50664,
},
["流血"] = {
50665,
50681,
50695,
167596,
203204,
222061,
243791,
243792,
267064,
320147,
341863,
361410,
371794,
374862,
375416,
464181,
1221097,
},
["濒死的乔纳森"] = {
50666,
},
["北伐军断气"] = {
50667,
},
["Quest Credit"] = {
50669,
72934,
73906,
167577,
207140,
207224,
232612,
292030,
302671,
316857,
406300,
426034,
426094,
426130,
426149,
426166,
432018,
432023,
433196,
436874,
},
["Periodic Aura"] = {
50670,
187687,
240788,
},
["Kill Credit Jonathan 01"] = {
50671,
},
["挫败者"] = {
50672,
50674,
},
["Force Summon Crusader Lamoof"] = {
50673,
},
["粉碎锤"] = {
50676,
50677,
},
["召唤北伐军战士拉莫夫"] = {
50678,
},
["濒死的拉莫夫"] = {
50679,
},
["Jonathan Kill Credit"] = {
50680,
},
["嘶哑"] = {
50682,
},
["Kill Credit Lamoof 01"] = {
50683,
},
["Lamoof Kill Credit"] = {
50684,
},
["鲜血灵气"] = {
50689,
54476,
55212,
},
["大地静止"] = {
50690,
},
["Force Summon Crusader Josephine"] = {
50691,
},
["召唤北伐军战士约瑟芬"] = {
50692,
},
["濒死的约瑟芬"] = {
50693,
},
["投掷酒杯"] = {
50696,
410133,
},
["Kill Credit Jospehine 01"] = {
50698,
},
["Josephine Kill Credit"] = {
50699,
},
["迫击炮攻击"] = {
50701,
},
["改良过的魔精"] = {
50706,
},
["解散符文武器"] = {
50707,
},
["Strip Aura Jonathan 01"] = {
50709,
},
["Strip Aura Jonanthan"] = {
50710,
},
["Strip Aura Josephine 01"] = {
50711,
},
["Strip Aura Josephine"] = {
50712,
},
["冷酷的先锋军"] = {
50713,
50714,
},
["充能皮肤"] = {
50717,
50718,
59276,
59277,
},
["Strip Aura Lamoof"] = {
50722,
},
["Strip Aura Lamoof 01"] = {
50723,
},
["Sparktouched Oracle State"] = {
50726,
},
["Mistwhisper Oracle State"] = {
50727,
},
["Frenzyheart Chicken: Invisibility"] = {
50734,
},
["Frenzyheart Chicken: See Invisibility"] = {
50735,
},
["召唤古雷罗"] = {
50736,
},
["制造达卡莱勋章"] = {
50737,
},
["Don Carlos Hatless Transform"] = {
50738,
},
["鸦群"] = {
50740,
223952,
232321,
232322,
},
["软泥怪合体"] = {
50741,
50742,
},
["召唤铁淤泥"] = {
50747,
},
["碾碎苹果"] = {
50749,
},
["鸦之治疗"] = {
50750,
223953,
},
["Ride to Post 01"] = {
50751,
},
["悲伤风暴"] = {
50752,
59772,
},
["Tranquility Visual"] = {
50753,
},
["Unstable Sphere Passive"] = {
50756,
},
["Unstable Sphere Pulse"] = {
50757,
},
["Unstable Sphere Timer"] = {
50758,
},
["球体爆裂"] = {
50759,
},
["悲伤震荡"] = {
50760,
59726,
},
["哀伤之柱"] = {
50761,
59727,
},
["起死回生"] = {
50769,
123155,
123211,
123688,
127703,
127704,
128202,
143221,
207565,
278576,
279603,
388551,
388555,
426422,
427947,
461540,
},
["魔法牵引"] = {
50770,
51336,
},
["Lightning Arc State"] = {
50771,
},
["Summon Unholy Mount Visual"] = {
50772,
},
["[ph] exploding barrel trigger"] = {
50775,
},
["Iron Sludge Spawn Visual"] = {
50777,
},
["Void Zone Visual"] = {
50778,
64469,
69422,
178673,
},
["原始能量命运符文"] = {
50781,
},
["能量核心"] = {
50785,
54069,
56251,
59372,
61407,
265989,
313104,
313106,
313107,
},
["召唤铁矮人"] = {
50789,
50790,
50791,
50794,
56243,
59860,
63114,
63115,
63116,
63968,
63969,
63970,
},
["召唤铁穴居人"] = {
50792,
50793,
59859,
},
["Zul'Drak Gateway"] = {
50795,
},
["Centrifuge Core Passive"] = {
50798,
},
["杀戮打击"] = {
50799,
},
["召唤畸形的淤泥怪"] = {
50801,
50802,
50803,
59858,
},
["Centrifuge Core Visual"] = {
50805,
},
["鲨肝油"] = {
50809,
},
["治愈附近单位"] = {
50817,
},
["Serinar Whisper Cave Removal"] = {
50818,
},
["Serinar Whisper Rune Removal"] = {
50820,
},
["Serinar Whisper Chamber Removal"] = {
50821,
},
["召唤土灵矮人"] = {
50824,
50825,
50826,
},
["砸击地面"] = {
50827,
50828,
50833,
52058,
61673,
116804,
120198,
129948,
146621,
1245778,
},
["石化之握"] = {
50836,
},
["毒箭之雨"] = {
50838,
57088,
59853,
136587,
147713,
304168,
304169,
304173,
304177,
314116,
315965,
315967,
315968,
315970,
319325,
319326,
319327,
319328,
467086,
},
["闪电之环"] = {
50840,
50841,
51849,
59848,
59849,
59861,
},
["血之镜像"] = {
50844,
50845,
206977,
221847,
264603,
264609,
264704,
272385,
},
["血之镜像伤害"] = {
50846,
},
["侧踢"] = {
50854,
81001,
},
["Blue Sky PvP Master"] = {
50855,
},
["Blue Sky Kill Credit"] = {
50856,
},
["风险湾PvP大师"] = {
50857,
},
["Venture Bay Kill Credit"] = {
50858,
},
["飞往索拉查"] = {
50859,
50860,
50861,
},
["Flight to Sholazar (Taxi)"] = {
50863,
},
["附近的永恒沙漏"] = {
50867,
},
["野蛮撕扯"] = {
50871,
126668,
263854,
388301,
},
["骑马冲锋"] = {
50876,
},
["Rocket (Always Misses)"] = {
50878,
},
["Blood Mirror (Target Picker)"] = {
50883,
},
["Rocket (Hits Target)"] = {
50892,
},
["珍贵的元素液体：召唤水之裂隙"] = {
50893,
},
["祖达克老鼠"] = {
50894,
},
["闪电震击"] = {
50900,
59852,
62017,
93278,
171727,
178018,
295818,
396313,
},
["冰虫腿甲片"] = {
50901,
50964,
},
["蛛魔腿甲片"] = {
50902,
50966,
},
["杀戮审判"] = {
50905,
},
["先锋军的圣印"] = {
50907,
50908,
},
["Blood Mirror (Transition Visual)"] = {
50910,
},
["巨龙鳞腿甲片"] = {
50913,
},
["Taxi to Wintergarde Validate"] = {
50914,
},
["狂怒献祭"] = {
50915,
},
["Gluttonous Lurkers: Create Basilisk Crystals Cover"] = {
50918,
},
["制造石化蜥蜴水晶"] = {
50919,
},
["鲁莽的先锋军"] = {
50920,
50921,
},
["鲜血猛扑"] = {
50922,
},
["Dash Gash PreSpell"] = {
50923,
},
["Dash Gash ReturnToTank"] = {
50924,
},
["Gluttonous Lurkers: Create Zul'Drak Rat Cover"] = {
50926,
},
["制造祖达克老鼠"] = {
50927,
},
["Gluttonous Lurkers: Summon Gorged Lurking Basilisk"] = {
50928,
},
["野兽防护"] = {
50929,
},
["L70ETC Earthquake SMALLER"] = {
50934,
},
["厚北地皮"] = {
50936,
},
["凝冰胸甲"] = {
50938,
},
["凝冰护腿"] = {
50939,
},
["凝冰护肩"] = {
50940,
},
["凝冰手套"] = {
50941,
},
["凝冰长靴"] = {
50942,
},
["凝冰腰带"] = {
50943,
},
["极地胸甲"] = {
50944,
},
["极地护腿"] = {
50945,
},
["极地肩垫"] = {
50946,
},
["极地手套"] = {
50947,
},
["极地长靴"] = {
50948,
},
["极地腰带"] = {
50949,
},
["霜鳞护胸"] = {
50950,
},
["霜鳞护腿"] = {
50951,
},
["霜鳞护肩"] = {
50952,
},
["霜鳞手套"] = {
50953,
},
["霜鳞战靴"] = {
50954,
},
["霜鳞腰带"] = {
50955,
},
["蛛魔胸甲"] = {
50956,
},
["蛛魔护腿"] = {
50957,
},
["蛛魔护肩"] = {
50958,
},
["蛛魔手套"] = {
50959,
},
["蛛魔长靴"] = {
50960,
},
["蛛魔腰带"] = {
50961,
},
["北地护甲片"] = {
50962,
},
["厚北地护甲片"] = {
50963,
},
["霜皮腿甲片"] = {
50965,
60581,
},
["冰鳞腿甲片"] = {
50967,
60582,
},
["猎户的旅行背包"] = {
50970,
},
["猛犸皮矿石包"] = {
50971,
},
["灰白软帽"] = {
50972,
55248,
},
["北地斗篷"] = {
50973,
55247,
},
["舒适的浣熊皮帽"] = {
50974,
55246,
},
["粗糙的射手之帽"] = {
50975,
55245,
},
["辣酒"] = {
50976,
},
["黑锋之门"] = {
50977,
52751,
53822,
57890,
57892,
57910,
57911,
57916,
57917,
175526,
175527,
175528,
175530,
175531,
175532,
175533,
187751,
187753,
190088,
200428,
203485,
220016,
222995,
225224,
293890,
293891,
316999,
317000,
317464,
331524,
},
["凶暴打击"] = {
50978,
147580,
151854,
},
["惊吓软皮猩猩"] = {
50979,
},
["灾变"] = {
50980,
138564,
138565,
},
["掘地"] = {
50981,
354600,
},
["能量转化"] = {
50982,
79729,
360355,
360357,
360361,
360362,
366687,
},
["泰坦涌动"] = {
50983,
},
["钻出地面"] = {
50984,
},
["萨弗隆烈酒"] = {
50986,
},
["传送到索拉查"] = {
50987,
},
["法庭的怒视"] = {
50988,
59870,
},
["血红幽魂光环"] = {
50993,
},
["坚硬毛皮"] = {
50994,
},
["鲜血灵气增效"] = {
50995,
},
["召唤血红幽魂"] = {
50998,
51204,
},
["黑暗物质"] = {
51000,
51001,
51012,
59868,
65025,
248227,
254612,
255514,
255515,
},
["召唤碧蓝魔环上尉"] = {
51002,
51006,
51007,
51008,
},
["召唤黑暗物质"] = {
51003,
51004,
},
["灵魂偏斜"] = {
51009,
51011,
},
["黑铁烈酒"] = {
51010,
},
["召唤奥术光束"] = {
51014,
51017,
},
["Random Ingredient Easy Aura"] = {
51015,
},
["吸血之箭"] = {
51016,
},
["寻找结根草"] = {
51018,
},
["周期性奥术光束"] = {
51019,
},
["Arcane Beam Spawn Trigger"] = {
51022,
},
["菲肯斯坦的指示"] = {
51023,
},
["Arcane Beam Visual"] = {
51024,
},
["放入材料"] = {
51025,
407047,
1276072,
},
["制造达卡莱勋章的封面"] = {
51026,
},
["召唤风险投资公司巡逻机"] = {
51036,
},
["捕捉逃走的小鸡"] = {
51037,
},
["Flight to Sholazar Periodic"] = {
51038,
},
["Thassarian Fail Dummy"] = {
51039,
},
["Venture Co. Air Patrol Periodic (Kill Shot)"] = {
51043,
},
["风险投资公司空中巡逻导弹"] = {
51044,
},
["药锅检查"] = {
51046,
},
["结根草"] = {
51047,
},
["下一份材料"] = {
51049,
},
["召唤黑暗符文暗影法师"] = {
51050,
},
["召唤铁魔像看守者"] = {
51051,
},
["魔法增效"] = {
51054,
59371,
70408,
120828,
120845,
120846,
120847,
},
["寻找腌鹰蛋"] = {
51055,
},
["腌鹰蛋"] = {
51056,
},
["寻找斑点杂色鸟粪"] = {
51057,
},
["斑点杂色鸟粪"] = {
51058,
},
["寻找干瘪的蝙蝠翼"] = {
51059,
},
["干瘪的蝙蝠翼"] = {
51060,
},
["骷髅大军"] = {
51061,
},
["寻找陈年苹果冰酒"] = {
51062,
},
["陈年苹果冰酒"] = {
51063,
},
["寻找石像鬼牙齿粉末"] = {
51064,
},
["石像鬼牙齿粉末"] = {
51065,
},
["Teach Ninja"] = {
51066,
},
["寻找泥潭蛆虫"] = {
51067,
},
["泥潭蛆虫"] = {
51068,
},
["寻找尖刺蜘蛛卵"] = {
51069,
},
["尖刺蜘蛛卵"] = {
51070,
},
["Flight to Sholazar (Missile Warning)"] = {
51071,
},
["寻找毛茸茸的鲱鱼头"] = {
51072,
},
["暗影弹幕"] = {
51074,
196659,
231443,
231444,
231445,
231447,
232675,
232739,
232740,
232741,
232742,
234452,
254261,
254262,
269056,
272388,
273359,
281190,
281191,
394237,
395758,
395761,
397672,
397673,
397674,
397675,
397676,
397677,
429631,
429651,
440202,
1213791,
1213792,
1213795,
1213804,
1316577,
1316578,
1316702,
1316703,
},
["毛茸茸的鲱鱼头"] = {
51075,
},
["Flight to Sholazar (Trigger Warning)"] = {
51076,
},
["寻找恶臭的海盗汗液"] = {
51077,
},
["恶臭的海盗汗液"] = {
51078,
},
["寻找冰冠冰川的水"] = {
51079,
},
["冰冠冰川的水"] = {
51080,
},
["寻找蜂翼"] = {
51081,
},
["蜂翼"] = {
51082,
},
["寻找原始魔精"] = {
51083,
},
["原始魔精"] = {
51084,
},
["寻找迅猛龙爪"] = {
51085,
},
["迅猛龙爪"] = {
51086,
},
["寻找琥珀种子"] = {
51087,
},
["琥珀种子"] = {
51088,
},
["寻找燃冰"] = {
51089,
},
["燃冰"] = {
51090,
},
["寻找皱巴巴的龙爪"] = {
51091,
},
["皱巴巴的龙爪"] = {
51092,
},
["寻找冰冷的毒蛇粘液"] = {
51093,
},
["冰冷的毒蛇粘液"] = {
51094,
},
["寻找结晶的野猪鼻涕"] = {
51095,
},
["结晶的野猪鼻涕"] = {
51096,
},
["寻找碎裂的石化蜥蜴水晶"] = {
51097,
},
["碎裂的石化蜥蜴水晶"] = {
51098,
},
["寻找巨魔杀除剂"] = {
51100,
},
["巨魔杀除剂"] = {
51101,
},
["寻找结冰的蜘蛛毒液"] = {
51102,
},
["寒冰炸弹"] = {
51103,
76682,
173357,
201960,
201961,
201986,
201989,
201993,
201994,
214584,
},
["结冰的蜘蛛毒液"] = {
51104,
},
["Random Ingredient Medium"] = {
51105,
},
["Random Ingredient Hard"] = {
51107,
},
["强化魔爆术"] = {
51110,
59377,
},
["Monte Muzzleshot's Invisibility (Mangal)"] = {
51113,
},
["Monte Muzzleshot's Invisibility (Camp)"] = {
51114,
},
["Detect Monte's Invis (Mangal)"] = {
51115,
},
["Detect Monte's Invis (Camp)"] = {
51116,
},
["耳鸣"] = {
51120,
114283,
464518,
},
["定时炸弹"] = {
51121,
54962,
59376,
59686,
60227,
61393,
79726,
79727,
104781,
141600,
141601,
141602,
141604,
175631,
212845,
294508,
1240097,
1240099,
1240102,
},
["强烈闪电打击"] = {
51122,
},
["杀戮机器"] = {
51124,
51128,
438833,
1250715,
},
["灼热凝视"] = {
51125,
51136,
59866,
59867,
188513,
211293,
211296,
211297,
211298,
211299,
211300,
211303,
211304,
211305,
214415,
214419,
214421,
214422,
242711,
247320,
259133,
259136,
308945,
308962,
343912,
343913,
410126,
410201,
1282105,
1308818,
},
["New Shadowform"] = {
51126,
55086,
},
["定时炸弹爆炸"] = {
51132,
},
["Random Ingredient Easy"] = {
51134,
},
["Scourging Reanimation"] = {
51139,
},
["Summon Searing Gaze Target"] = {
51146,
51147,
},
["Defeated Argent Footman: Summon Scourged Argent Footman"] = {
51148,
},
["召唤山狗之魂"] = {
51149,
},
["Crystal Shatter Visual"] = {
51150,
},
["放置通天水晶"] = {
51151,
},
["Random Ingredient Medium Aura"] = {
51154,
},
["水晶踢踏"] = {
51156,
},
["Random Ingredient Hard Aura"] = {
51157,
},
["位面转移"] = {
51162,
153623,
},
["缠绕投网器"] = {
51165,
},
["Fierce Lightning Spawner"] = {
51169,
},
["暴怒攻击"] = {
51170,
},
["Coyote Spirit Despawn"] = {
51171,
52173,
},
["Lightning to Cloud"] = {
51172,
},
["A Tangled Skein: Encasing Webs - Effect"] = {
51173,
},
["召唤魔网雏龙"] = {
51175,
},
["Coyote Spirit Depawn Aura"] = {
51176,
},
["召唤猩猩猎手格利基克"] = {
51186,
},
["Forcecast Summon Goregek"] = {
51187,
},
["召唤蓝蜂猎手达伊克"] = {
51188,
},
["召唤鳄鱼人猎手瑟匹克"] = {
51189,
},
["召唤拉弗乌"] = {
51190,
},
["召唤亚鲁乌特"] = {
51191,
},
["召唤莫乌德"] = {
51192,
},
["Cosmetic - Fire Force Shield (Red)"] = {
51193,
},
["Arcane Fire State"] = {
51194,
},
["Cosmetic - Low Poly Fire"] = {
51195,
56274,
57931,
},
["Forcecast Summon Dajik"] = {
51196,
},
["Forcecast Summon Zepik"] = {
51197,
},
["Forcecast Summon Lafoo"] = {
51198,
},
["Forcecast Summon Jaloot"] = {
51199,
},
["Forcecast Summon Moodle"] = {
51200,
},
["Cosmetic - Smoking Corpse"] = {
51201,
250883,
},
["摧毁食尸鬼"] = {
51202,
},
["心灵侵蚀"] = {
51203,
},
["Summon Sanguine Spirit onKill"] = {
51205,
},
["Summon Sanguine Spirit (Missile Burst)"] = {
51208,
},
["使用索乌拉姆的薰香"] = {
51210,
},
["Despawn Sanguine Spirits"] = {
51212,
},
["Weather Shrine Active Aura"] = {
51213,
},
["Despawn Sanguine Spirit (visual)"] = {
51214,
},
["Despawn Valgarde Prisoners"] = {
51215,
},
["Alchemist's Apprentice Invisbuff"] = {
51216,
},
["格利基克的奴隶"] = {
51217,
51624,
},
["Kyle's Test Spell 2(Internal Only)"] = {
51220,
},
["Taxi to Explorers' League Outpost"] = {
51221,
},
["Taxi Path Flavor"] = {
51222,
80010,
},
["Increased Hit 15"] = {
51223,
51262,
},
["Increased Attack Power 30"] = {
51225,
},
["Withered Batwing Kill Credit"] = {
51226,
},
["Muddy Mire Maggot Kill Credit"] = {
51227,
},
["Amberseed Kill Credit"] = {
51228,
},
["Chilled Serpent Mucus Kill Credit"] = {
51229,
},
["Alchemist Finklestein Kill Credit"] = {
51232,
},
["Captain Grondel Kill Credit"] = {
51233,
},
["Frenzyheart Hill Aura"] = {
51234,
},
["Dan's Passenger 1 - Abandon"] = {
51238,
},
["雾语村光环"] = {
51239,
},
["ZP - Retch! (Bunny Aura)"] = {
51241,
},
["ZP - Retch! (Bunny)"] = {
51242,
},
["放置旗帜"] = {
51247,
156222,
323154,
375885,
382287,
388269,
1275626,
},
["召唤银色北伐军旗帜"] = {
51249,
},
["Dan's Eject All Passengers"] = {
51254,
},
["Smoldering Flames, Giest"] = {
51255,
},
["被捕获的鳄鱼之链"] = {
51256,
},
["召唤被俘虏的鳄鱼"] = {
51257,
},
["Forcecast Summon Crocolisk"] = {
51258,
},
["越界警告"] = {
51259,
51272,
56966,
1290514,
},
["Increased Stamina 25"] = {
51263,
},
["希姆埃巴的祝福"] = {
51265,
},
["冰霜之柱"] = {
51271,
99490,
167171,
281214,
316849,
},
["Increased Crit 15"] = {
51273,
},
["Increased Agility 15"] = {
51274,
},
["Defeated Argent Footman KC"] = {
51279,
},
["Summon Sanguine Spirit (Short Missile Burst)"] = {
51280,
},
["Sanguine Spirit Pre-Aura"] = {
51282,
},
["Sanguine Spirit Pre-Aura2"] = {
51283,
},
["Feed Pet - Visual"] = {
51284,
},
["血色打击"] = {
51285,
262683,
445791,
},
["召唤弗蕾亚的仆从"] = {
51286,
},
["混乱之箭"] = {
51287,
79939,
116858,
135664,
138559,
156975,
161142,
163308,
164846,
170435,
170442,
170446,
178076,
183227,
183346,
185812,
186523,
186947,
189992,
192956,
193022,
196670,
205121,
211571,
213229,
215279,
215409,
216095,
230852,
235951,
243300,
295420,
394244,
394246,
418558,
434589,
474375,
1217169,
1240170,
1257298,
1275781,
},
["Kill Tribunal Add"] = {
51288,
51289,
},
["灵魂饥渴"] = {
51290,
51291,
51292,
179870,
},
["宗师级钓鱼"] = {
51293,
64484,
},
["宗师级烹饪"] = {
51295,
},
["宗师级锻造"] = {
51298,
},
["宗师级制皮"] = {
51301,
},
["宗师级炼金术"] = {
51303,
},
["宗师级工程学"] = {
51305,
},
["坚定意志"] = {
51307,
336067,
360694,
360696,
373456,
1234308,
},
["宗师级裁缝"] = {
51308,
},
["宗师级珠宝加工"] = {
51310,
},
["宗师级附魔"] = {
51312,
},
["A Tangled Skein: Summon Broken Plague Sprayer"] = {
51314,
},
["疯癫之触"] = {
51315,
},
["迟钝"] = {
51316,
163615,
276725,
314838,
319522,
},
["召唤大鳄鱼"] = {
51317,
},
["Freya Dummy"] = {
51318,
},
["蕨类植物伪装"] = {
51319,
},
["召唤萨满祭司维克伊克"] = {
51321,
},
["Injured Rainspeaker Quest Countdown"] = {
51323,
},
["RJR步枪射击"] = {
51330,
},
["击中苹果"] = {
51331,
},
["未击中苹果"] = {
51332,
},
["挖掘宝藏"] = {
51333,
51405,
290857,
290892,
},
["Freya Trigger Dummy"] = {
51335,
},
["Injured Oracle Escort Start"] = {
51341,
},
["召唤小动物"] = {
51342,
263488,
},
["Razorpine's Fear Effect"] = {
51343,
},
["Razorpine's Fear Aura"] = {
51344,
},
["召唤远古达卡莱宝箱"] = {
51345,
},
["风险投资公司的力量！"] = {
51346,
51348,
51351,
51352,
51353,
},
["风险投资公司的力量"] = {
51349,
51359,
51360,
},
["Sholazar Basin - Freya's Vines"] = {
51354,
},
["鱼叉发射器"] = {
51355,
},
["邪恶呕吐"] = {
51356,
54340,
146523,
},
["滑雪橇"] = {
51358,
},
["神圣导能"] = {
51361,
118247,
148466,
235056,
248351,
301178,
315366,
319931,
428789,
1227023,
1270886,
},
["自然之波"] = {
51365,
},
["未击中苹果，击中了小鸟"] = {
51366,
},
["Pure Evil: Entangling Roots Visual"] = {
51367,
},
["Tickbird Signal to Fall"] = {
51369,
},
["召唤达卡莱鬼魂"] = {
51370,
},
["苹果落地"] = {
51371,
},
["Lightning & Ice Channeling"] = {
51380,
},
["投掷手雷"] = {
51381,
81886,
108298,
114152,
131414,
131415,
156294,
156655,
174530,
181987,
197699,
197706,
255011,
},
["Forcecast Summon Huge Crocolisk"] = {
51382,
},
["Cannon"] = {
51383,
},
["冰霜符文武器 2"] = {
51385,
},
["冰霜符文武器 3"] = {
51386,
},
["冰霜符文武器 4"] = {
51387,
},
["冰霜符文武器 5"] = {
51388,
},
["Pure Evil: Saronite Knockback"] = {
51393,
},
["Decimate State"] = {
51394,
},
["生命之力"] = {
51395,
75026,
250030,
250043,
250048,
250467,
254269,
274149,
278891,
},
["Pure Evil: Korfax's Cleave"] = {
51396,
},
["Dig Up Shining Crystal"] = {
51397,
},
["Dig Up Glinting Armor"] = {
51398,
},
["Dig Up Glowing Gem"] = {
51400,
},
["Dig Up Polished Platter"] = {
51401,
},
["Dig Up Sparkling Treasure"] = {
51402,
},
["Despawn Crystal Handlers"] = {
51403,
},
["仪祭水晶钥匙"] = {
51404,
},
["挖掘宝藏光环"] = {
51407,
},
["大战熊"] = {
51412,
},
["毒性吐息光环"] = {
51414,
},
["Digging for Treasure Ping"] = {
51420,
},
["能量释放"] = {
51431,
227278,
227279,
227285,
227289,
227465,
1254595,
},
["召唤无脑的仆从"] = {
51433,
51436,
},
["召唤撒网者"] = {
51435,
},
["冒烟的骨头"] = {
51437,
51438,
246917,
246918,
},
["Dig Up Sparkling Hare"] = {
51441,
},
["灵鳍野兔的祝福"] = {
51442,
},
["Dig Up Glinting Bug"] = {
51443,
},
["Glinting Bug Sparkle"] = {
51444,
},
["Check in With Bixie: Fizzcrank Airstrip to Dens of Dying Taxi"] = {
51446,
},
["Forcecast Set Oracle Friendly"] = {
51447,
},
["Oracle Intro Quest Complete"] = {
51448,
},
["符文腐蚀"] = {
51460,
51462,
},
["冰冷面容"] = {
51461,
53274,
53275,
},
["狂心之怒"] = {
51469,
},
["召唤气元素"] = {
51475,
311778,
311780,
},
["钢铁之力"] = {
51484,
162917,
469769,
},
["大地荆棘"] = {
51489,
},
["雷霆风暴"] = {
51490,
52717,
53071,
55825,
57784,
59154,
60010,
71935,
137132,
204406,
204408,
221092,
222883,
227509,
228947,
252571,
252589,
252590,
252591,
371773,
372532,
385141,
385168,
385311,
397265,
397266,
397267,
1246513,
},
["无情打击"] = {
51491,
58423,
59039,
98440,
126649,
262684,
332833,
332835,
373923,
1265787,
1265794,
1265795,
},
["铁拳"] = {
51494,
126307,
},
["Upper Deck - 熊坐骑"] = {
51495,
},
["凿击辐射"] = {
51496,
59034,
75184,
},
["不满的怒火"] = {
51499,
135851,
},
["完成巡逻员的任务"] = {
51506,
51515,
},
["自动跳舞信号发射器"] = {
51508,
51510,
},
["完成巡逻员的任务 II"] = {
51509,
},
["奈萨里奥的庇护"] = {
51512,
},
["Death Knight Initiate Visual"] = {
51519,
},
["Death Knight Initiate (Male, Human)"] = {
51520,
},
["Death Knight Initiate (Female, Human)"] = {
51534,
},
["Death Knight Initiate (Male, Night Elf)"] = {
51535,
},
["Death Knight Initiate (Female, Night Elf)"] = {
51536,
},
["Death Knight Initiate (Female, Dwarf)"] = {
51537,
},
["Death Knight Initiate (Male, Dwarf)"] = {
51538,
},
["Death Knight Initiate (Male, Gnome)"] = {
51539,
},
["Death Knight Initiate (Female, Gnome)"] = {
51540,
},
["Death Knight Initiate (Male, Draenei)"] = {
51541,
},
["Death Knight Initiate (Female, Draenei)"] = {
51542,
},
["Death Knight Initiate (Male, Orc)"] = {
51543,
},
["Death Knight Initiate (Female, Orc)"] = {
51544,
},
["Death Knight Initiate (Female, Troll)"] = {
51545,
},
["Death Knight Initiate (Male, Troll)"] = {
51546,
},
["Death Knight Initiate (Male, Tauren)"] = {
51547,
},
["Death Knight Initiate (Female, Tauren)"] = {
51548,
},
["Death Knight Initiate (Male, Forsaken)"] = {
51549,
},
["Death Knight Initiate (Female, Forsaken)"] = {
51550,
},
["Death Knight Initiate (Male, Blood Elf)"] = {
51551,
},
["Death Knight Initiate (Female, Blood Elf)"] = {
51552,
},
["Grasp Meat in Talons"] = {
51553,
},
["黑色几丁战靴"] = {
51568,
},
["黑暗极地护腿"] = {
51569,
},
["黑暗极地胸甲"] = {
51570,
},
["极地护腕"] = {
51571,
},
["极地头盔"] = {
51572,
},
["巡逻"] = {
51573,
1282714,
1291109,
},
["Strip On Patrol Aura"] = {
51580,
},
["火箭靴启动"] = {
51582,
},
["[DND] Creature Random Size (0 - 50)"] = {
51583,
},
["冰冷洪流"] = {
51584,
209692,
},
["Mistcaller State"] = {
51589,
},
["获取始生雏龙"] = {
51592,
51593,
},
["召唤始生雏龙"] = {
51595,
},
["Cocooned: Player Not On Quest"] = {
51596,
},
["召唤被感染的俘虏"] = {
51597,
},
["Cocooned: Player On Quest"] = {
51598,
},
["召唤被俘虏的步兵"] = {
51599,
},
["猛烈撞击"] = {
51601,
56402,
},
["伦诺克的锁链"] = {
51606,
51607,
},
["静电吸引"] = {
51612,
59033,
},
["护甲侵蚀"] = {
51613,
},
["Priest of Rhunok: Channel to Prophet"] = {
51616,
},
["Cosmetic - Arcane Force Shield (Yellow - Chest x1.25)"] = {
51619,
},
["狂怒暗影"] = {
51622,
57854,
},
["索拉查卫士的心跳声"] = {
51623,
},
["致命酝酿"] = {
51626,
},
["愤怒能量"] = {
51637,
},
["Elemental Rift: Air Rift Visual"] = {
51638,
},
["Rainspeaker Canopy Aura"] = {
51639,
},
["嘲讽旗目标"] = {
51640,
},
["Sparktouched Haven Aura"] = {
51641,
},
["Spearborn Encampment Aura"] = {
51642,
},
["Kartak's Hold Aura"] = {
51643,
},
["Mosswalker Village Aura"] = {
51644,
},
["Skyreach Pillar Aura"] = {
51645,
},
["召唤冻土元素"] = {
51648,
},
["源血之柱光环"] = {
51649,
},
["钢刺野猪之穴光环"] = {
51650,
},
["Sapphire Hive Aura"] = {
51651,
},
["River's Heart Aura"] = {
51652,
},
["Wolvar Guardian Aura"] = {
51653,
},
["Gorloc Guardian Aura"] = {
51654,
},
["BOTM - Create Empty Brew Bottle"] = {
51655,
},
["Mount Mammoth Cue"] = {
51656,
},
["嘲讽旗"] = {
51657,
177735,
177736,
177740,
177741,
177760,
177761,
396061,
396063,
457161,
457165,
1272185,
1272188,
},
["乘坐裂牙猛犸"] = {
51658,
},
["套上挽具"] = {
51659,
},
["交还猛犸象"] = {
51660,
},
["Har'koa at the Altar of Har'koa: Invisibility"] = {
51666,
},
["穷追猛砍"] = {
51667,
197020,
197023,
},
["Bridle Channel"] = {
51670,
},
["摇摆的意志"] = {
51676,
},
["暴跳践踏"] = {
51681,
1231329,
},
["影舞步"] = {
51690,
57840,
57841,
57842,
61851,
133009,
133010,
163287,
163288,
170687,
194364,
305356,
305359,
305360,
307207,
318541,
319107,
385813,
385814,
424556,
424562,
424564,
470786,
474478,
474483,
1235074,
1235097,
1235100,
1248011,
1248012,
1248032,
1248035,
1248065,
1248603,
1249937,
1259915,
1263280,
},
["BOTM - Empty Bottle Throw - Resolve"] = {
51694,
},
["BOTM - Empty Bottle Throw - Impact Creature"] = {
51695,
},
["BOTM - Empty Bottle Throw - Impact Ground"] = {
51697,
},
["刺客的尊严"] = {
51699,
198031,
198032,
},
["奎丝鲁恩祭坛通道"] = {
51715,
},
["小虚空鳐"] = {
51716,
},
["Altar of Quetz'lun: Summon Material You"] = {
51717,
},
["Altar of Quetz'lun: Script Effect Player Cast Mirror Image"] = {
51718,
},
["Altar of Quetz'lun: Material You's Mirror Image Aura"] = {
51719,
},
["支配阿彻鲁斯"] = {
51721,
54055,
},
["刀扇"] = {
51723,
63753,
65955,
67706,
69921,
79584,
79851,
82789,
96098,
97667,
107105,
128044,
133085,
142163,
145422,
148140,
150981,
150982,
156676,
164463,
165755,
173104,
177105,
177119,
178053,
183936,
221515,
226063,
234278,
242485,
267354,
267357,
272380,
273606,
283676,
285005,
286361,
294868,
315951,
326459,
427000,
455907,
458582,
458639,
458654,
464353,
1216641,
1216642,
1247747,
1249931,
1260640,
1260641,
1297429,
1302106,
1302584,
},
["Complete Tenris Mirkblood Quest (TRAP)"] = {
51728,
},
["希姆托加的祝福"] = {
51729,
51749,
},
["装饰符文之刃"] = {
51737,
51762,
51769,
51770,
51771,
},
["旋转"] = {
51739,
51767,
60902,
60916,
63414,
64385,
86142,
91373,
115292,
213331,
213361,
273542,
290247,
290267,
308596,
328158,
328239,
330540,
384499,
384507,
},
["献祭陷阱效果"] = {
51740,
},
["Suicide (No Log)"] = {
51744,
63417,
},
["通知赫米特"] = {
51748,
},
["亡者嚎叫"] = {
51750,
193364,
214798,
214817,
},
["斯塔比的践踏"] = {
51752,
},
["Element-Tamer Dagoda: Frost Channel"] = {
51754,
},
["乘坐斯塔比"] = {
51757,
},
["火焰反射"] = {
51758,
},
["召唤并乘坐斯塔比"] = {
51759,
},
["黑暗之雨"] = {
51761,
52149,
52152,
52171,
52180,
157772,
157773,
157780,
157785,
178517,
178518,
313941,
313942,
313955,
313960,
318437,
318438,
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
["奥术反射"] = {
51766,
1297440,
},
["Scourge Invasion Blood Vat Bunny"] = {
51773,
},
["奥术专注"] = {
51777,
},
["Brewfest - Relay Race - Intro - Fail Quest"] = {
51778,
},
["霜火之箭"] = {
51779,
69869,
69984,
70616,
88079,
146762,
164313,
167677,
199219,
431044,
468655,
1295919,
1295925,
},
["召唤黑暗符文保卫者"] = {
51780,
},
["疯狂怒火"] = {
51781,
51782,
},
["静电释放"] = {
51783,
140472,
140474,
140475,
173033,
173034,
220227,
245745,
270610,
283808,
296518,
298675,
298682,
298683,
302384,
303366,
303367,
303370,
342243,
391717,
473983,
474174,
474179,
474189,
1218189,
1219504,
1251783,
},
["秘法箭"] = {
51787,
337344,
},
["迷失之魂"] = {
51788,
195268,
1289978,
1290272,
1290310,
},
["制造献祭陷阱"] = {
51790,
},
["Wolvar Location Ping"] = {
51791,
},
["Wolvar Location Periodic"] = {
51792,
},
["Gorloc Location Periodic"] = {
51793,
},
["Gorloc Location Ping"] = {
51794,
},
["Shadow Channelling (10 sec)"] = {
51795,
},
["Brewfest - Relay Race - Intro - Quest Complete"] = {
51798,
},
["符文智慧"] = {
51799,
},
["玛里苟斯之力"] = {
51800,
},
["水晶生长"] = {
51805,
},
["能量溢出"] = {
51806,
156802,
156804,
159172,
159173,
159183,
1262719,
1262720,
},
["阿尔萨斯传送门"] = {
51807,
},
["蓝龙之怒"] = {
51808,
},
["布莱恩生命校验器"] = {
51810,
},
["Complete Tenris Mirkblood Quest (ITEM)"] = {
51812,
},
["The Leaders at Jin'Alai: Summon the Treasure of Chulo the Mad"] = {
51813,
},
["The Leaders at Jin'Alai: Summon the Treasure of Gawanil"] = {
51814,
},
["The Leaders at Jin'Alai: Summon the Treasure of Kutube'sa"] = {
51815,
},
["台风"] = {
51817,
55087,
61391,
88074,
88075,
91341,
97636,
97637,
132469,
144205,
162631,
164337,
292155,
292156,
371793,
421636,
421647,
424373,
},
["剧烈摇晃"] = {
51819,
61514,
320669,
},
["Remove Retainer Items"] = {
51822,
},
["Arthas Scourge Drakuru"] = {
51825,
},
["达库鲁变形"] = {
51834,
},
["Cosmetic - Channel Omni"] = {
51835,
405243,
424449,
},
["香蕉落地"] = {
51836,
},
["Orange Falls to Ground"] = {
51837,
},
["Papaya Falls to Ground"] = {
51839,
},
["Despawn Fruit Tosser"] = {
51840,
},
["凋零使者"] = {
51841,
},
["鸡的位置"] = {
51843,
},
["Force Cast Fruit Drop Trigger"] = {
51844,
},
["弗蕾亚的防御结界"] = {
51845,
62906,
62907,
62947,
},
["惊吓小鸡"] = {
51846,
},
["美酒女郎的祝福"] = {
51847,
68269,
110167,
286589,
},
["破坏锅炉"] = {
51848,
},
["吸血蝙蝠宝宝"] = {
51851,
},
["阿彻鲁斯之眼"] = {
51852,
57532,
66256,
},
["怪物杀手之斧"] = {
51853,
},
["死亡之箭"] = {
51854,
51855,
220101,
264106,
341105,
},
["七倍偿还"] = {
51856,
},
["冰霜顺劈"] = {
51857,
79093,
79810,
152432,
155289,
159240,
},
["阿彻鲁斯虹吸"] = {
51858,
51859,
},
["Breaking Through Jin'Alai: Summon Akil'zon"] = {
51861,
},
["Breaking Through Jin'Alai: Summon Zul'Aman Gods Master"] = {
51862,
},
["Breaking Through Jin'Alai: Quest Complete Force Cast"] = {
51863,
},
["Player Summon Nass"] = {
51864,
},
["召唤纳斯"] = {
51865,
},
["踢纳斯"] = {
51866,
},
["Nass Say"] = {
51867,
},
["Nass Periodic Say"] = {
51868,
},
["Summon Nass Target Bunny"] = {
51869,
},
["收集毛发样本"] = {
51870,
51872,
},
["Nass Kill Credit"] = {
51871,
},
["血虫"] = {
51873,
79893,
97627,
97628,
97630,
165763,
195679,
196361,
197509,
197531,
198494,
282157,
282186,
},
["寒风冲击"] = {
51877,
191038,
},
["冰冷挥击"] = {
51878,
},
["血肉侵蚀"] = {
51879,
55856,
57076,
72728,
347000,
},
["召回阿彻鲁斯之眼"] = {
51887,
52694,
},
["召唤阿彻鲁斯之眼"] = {
51888,
416753,
},
["Quest Accept Summon Nass"] = {
51889,
},
["阿彻鲁斯之眼飞行"] = {
51890,
},
["我的后裔：召唤被解救的哈克娅子嗣"] = {
51891,
},
["Eye of Acherus Visual"] = {
51892,
},
["哈克娅的胡须"] = {
51895,
},
["女妖的尖叫"] = {
51897,
75438,
},
["女妖的哀号"] = {
51898,
228625,
},
["女妖的诅咒"] = {
51899,
181424,
},
["召唤亡者"] = {
51900,
195585,
195587,
195588,
195589,
202441,
202442,
267958,
267959,
346084,
357205,
},
["梦境鞭笞"] = {
51901,
78921,
249237,
},
["混乱"] = {
51902,
51903,
57524,
61556,
209527,
307769,
323565,
323571,
327339,
327446,
385511,
386116,
},
["召唤食尸鬼对付血色十字军"] = {
51904,
54522,
},
["Death Knight Rune Weapon Scaling"] = {
51906,
},
["Shoot Razorpine"] = {
51907,
},
["Cosmetic - Shadowstep"] = {
51908,
127511,
137091,
1242215,
},
["Kickin' Nass and Takin' Manes: Quest Complete (Force Cast)"] = {
51909,
},
["Kickin' Nass: Quest Completion"] = {
51910,
},
["Invisibility Detection"] = {
51914,
},
["永恒的决心"] = {
51915,
180718,
185561,
191239,
1257914,
},
["Undying Resolve (MAKE VISIBLE TO SUMMONER ONLY)"] = {
51916,
},
["Cosmetic Steam Blast"] = {
51920,
},
["流逝的梦境"] = {
51922,
51928,
},
["Eye of Acherus Flight (Boost)"] = {
51923,
},
["Death_Decay Visual"] = {
51927,
},
["Bloody Explosion (Green)"] = {
51929,
},
["天灾巨魔变形"] = {
51930,
},
["投掷橘子"] = {
51931,
121903,
},
["投掷香蕉"] = {
51932,
110216,
110217,
110220,
110221,
118061,
263700,
271645,
370998,
370999,
371043,
374095,
393945,
},
["投掷木瓜"] = {
51933,
},
["Trigger Throw Orange"] = {
51934,
},
["Trigger Throw Bananas"] = {
51935,
},
["Trigger Throw Papaya"] = {
51936,
},
["翼击"] = {
51938,
61554,
},
["Visual Flash"] = {
51939,
},
["已完成的蒸馏步骤"] = {
51941,
},
["完成蒸馏"] = {
51943,
},
["Margarita Kill Credit"] = {
51949,
},
["狂犬"] = {
51950,
51951,
},
["黑铁的好运"] = {
51952,
},
["黑铁的烟草"] = {
51953,
},
["佳酿"] = {
51954,
},
["烈酒醉鬼"] = {
51955,
},
["生命守卫者的召唤"] = {
51957,
},
["传送：祖尔法拉克"] = {
51958,
},
["小鸡网"] = {
51959,
},
["冰霜巨龙坐骑"] = {
51960,
},
["被捕获的鸡"] = {
51961,
},
["赠送丛林佳酿酒样"] = {
51962,
},
["折磨者的薰香"] = {
51964,
},
["水流喷涌"] = {
51965,
58873,
117063,
118032,
131948,
131950,
},
["极地熊神魔精"] = {
51967,
},
["An End to the Suffering: Quest Accept/Gossip Option"] = {
51968,
},
["不稳定的天灾军团伪装"] = {
51971,
},
["Forge Credit"] = {
51973,
51974,
},
["Town Hall Credit"] = {
51976,
51977,
},
["冰虫粘液"] = {
51978,
},
["血色城堡"] = {
51979,
},
["Scarlet Hold Credit"] = {
51980,
},
["Chapel Credit"] = {
51981,
51982,
},
["远见之眼"] = {
51985,
},
["死神降临"] = {
51986,
391817,
392096,
},
["电闪雷鸣"] = {
51995,
91619,
127253,
140177,
253694,
1288049,
1288074,
1288087,
1288092,
1288235,
1292518,
1314051,
},
["隐形"] = {
52006,
91410,
98147,
100796,
110311,
137106,
137189,
141606,
141610,
155167,
165848,
165849,
168223,
175833,
176026,
176190,
176220,
194048,
195517,
195519,
216173,
228525,
246274,
246748,
246753,
248603,
250873,
302332,
305628,
307195,
310407,
324097,
328120,
336317,
345820,
356741,
358960,
360824,
363704,
371124,
374237,
374803,
374816,
374821,
374826,
391028,
392191,
395375,
400650,
420556,
428208,
441757,
1214685,
1228321,
1236599,
1237061,
1237712,
},
["虚灵诱变剂"] = {
52009,
},
["天灾军团伪装消失"] = {
52010,
},
["恢复之光"] = {
52011,
},
["撕咬咆哮"] = {
52021,
},
["钢铁形态"] = {
52022,
},
["召唤食物"] = {
52023,
316038,
},
["吸引食尸鬼"] = {
52037,
},
["Kill Credit Script Effect"] = {
52038,
68330,
78281,
78512,
},
["Freya Conversation Credit"] = {
52045,
},
["希姆鲁克的祝福"] = {
52051,
},
["自控导弹"] = {
52053,
67192,
260811,
260813,
260815,
260829,
260835,
260836,
260837,
260838,
287575,
287576,
312108,
312109,
312126,
1227441,
1227442,
1228335,
},
["索拉查盆地至安戈洛环形山的传送门"] = {
52056,
},
["安戈洛环形山至索拉查盆地的传送门"] = {
52057,
},
["投掷斧头"] = {
52059,
},
["闪电恐惧"] = {
52061,
},
["Throw Bomb Periodic Aura"] = {
52065,
},
["源生石像的召唤"] = {
52066,
52081,
52082,
},
["新生光环"] = {
52067,
57056,
280279,
},
["Blightguard Trigger Remove Disguise"] = {
52068,
},
["荒芜卫士移除伪装"] = {
52069,
},
["召唤探险的矮人"] = {
52070,
},
["杀戮之怒"] = {
52071,
},
["Dwarf Gives Orange"] = {
52073,
},
["Dwarf Gives Bananas"] = {
52074,
},
["Etymidian Rider Immunity"] = {
52075,
},
["Dwarf Gives Papaya"] = {
52076,
},
["Smoldering Flames Persistent"] = {
52077,
},
["Trigger Spawn Dwarf"] = {
52078,
},
["强烈闪电冲击"] = {
52079,
},
["骨折"] = {
52080,
},
["埃霍奈的小刀"] = {
52083,
52090,
},
["Drakuramas Teleport Script 01"] = {
52089,
},
["Drakuramas Teleport 01"] = {
52091,
},
["临时电荷"] = {
52092,
52097,
},
["Cosmetic Teleport Effect"] = {
52096,
199497,
},
["召唤狂心追猎者"] = {
52100,
},
["燃烧之拳"] = {
52101,
76086,
166013,
175593,
272668,
272669,
},
["Gorloc Sleep"] = {
52102,
},
["Stealth Walk Animation"] = {
52103,
},
["射线引导"] = {
52106,
},
["冬拥湖的统治者"] = {
52108,
},
["Place Logs"] = {
52115,
},
["跃动碎片"] = {
52117,
52118,
},
["亚鲁乌特的热情"] = {
52119,
},
["血蛆"] = {
52121,
249251,
},
["Blood Machine Beam"] = {
52122,
},
["遮天者突袭"] = {
52124,
52125,
52147,
},
["煽动蛆虫"] = {
52126,
249249,
},
["吉加托尔之击"] = {
52139,
},
["苔行村锁链"] = {
52140,
},
["暗月之眼"] = {
52141,
132789,
},
["召唤苔行村受害者"] = {
52142,
},
["召唤爆炸符文"] = {
52144,
249268,
},
["Cosmetic - Love"] = {
52148,
62011,
111786,
129486,
372036,
},
["蝙蝠网"] = {
52151,
},
["悬挂式自动火炮"] = {
52153,
},
["召唤宝贝"] = {
52156,
},
["Mosswalker Quest Credit"] = {
52157,
},
["Mosswalker Self Ping"] = {
52159,
},
["修正踪迹"] = {
52160,
},
["Gekgek's Say Trigger"] = {
52161,
},
["Gekgek's Say Periodic"] = {
52162,
},
["错误的踪迹"] = {
52163,
},
["Scourge Invasion Blood Machine Beam, Vat"] = {
52164,
},
["Cosmetic - Stun Permanent (no anim)"] = {
52165,
},
["Blood Machine Bunny Dest Machine OnSpawn"] = {
52168,
},
["Ravage Mosswalker Victim"] = {
52170,
},
["卡洛斯的著名帽子"] = {
52172,
},
["译解"] = {
52175,
},
["无心者之墓"] = {
52182,
},
["屈服的束缚"] = {
52185,
},
["I Sense a Disturbance: Summon Har'koa's Kitten"] = {
52186,
},
["I Sense a Disturbance: Character Force Cast From Gossip"] = {
52187,
},
["I Sense a Disturbance: Abandon Vehicle"] = {
52189,
},
["天灾军团伪装"] = {
52192,
},
["Force Cast Scourge Disguise"] = {
52193,
},
["Force Cast Summon Gargoyle"] = {
52194,
},
["冰霜征服者"] = {
52196,
},
["喷射跳跃"] = {
52197,
54905,
67175,
74608,
81518,
},
["Scroll in Chest"] = {
52198,
},
["Vic's Plane Dummy"] = {
52199,
},
["召唤维克的飞行器"] = {
52200,
},
["Gundam Shot"] = {
52201,
},
["高达射击"] = {
52202,
},
["Gargoyle Flight: Abandon Vehicle"] = {
52203,
},
["撵走乘客3"] = {
52205,
},
["迎面重殴"] = {
52206,
52631,
69504,
71164,
83008,
},
["烈焰通道"] = {
52208,
},
["Rainspeaker Treasures: Invisibility"] = {
52213,
},
["Rainspeaker Treasures: See Invisibility"] = {
52214,
},
["Kartak and Sparktouched: Invisibility"] = {
52215,
},
["Kartak and Sparktouched: See Invisibility"] = {
52217,
},
["维克的飞行器"] = {
52218,
},
["哈克娅之息"] = {
52219,
},
["灵魂之泉虚空"] = {
52222,
},
["压烂"] = {
52223,
},
["Cosmetic - Infected Wounds"] = {
52225,
},
["飞行器着陆"] = {
52226,
56793,
},
["稀释天灾之锅"] = {
52227,
},
["感染疫病"] = {
52230,
},
["Cauldron Diluted Effect"] = {
52231,
},
["召唤警觉的荒芜卫士"] = {
52232,
},
["Teleport Visual (Evil)"] = {
52233,
52235,
},
["Summon Pumpkin Burst Delay"] = {
52236,
},
["粉碎践踏"] = {
52237,
59529,
142771,
157291,
157307,
157308,
157310,
157311,
211785,
269674,
275552,
319188,
322978,
393876,
445559,
1257502,
1264344,
},
["淬火"] = {
52238,
52654,
52661,
155240,
179370,
179371,
183104,
183878,
209080,
224730,
308452,
453118,
1247244,
1247247,
1247251,
1247514,
},
["Drakuramas Teleport Script 02"] = {
52239,
},
["Drakuramas Teleport 02"] = {
52240,
},
["Dark Banish State"] = {
52241,
},
["Foundation for Revenge: Soul Font Void Channel"] = {
52242,
},
["Orange Radiation, Small"] = {
52243,
},
["迷惑恶鬼"] = {
52244,
},
["采集荒芜水晶"] = {
52245,
},
["Dan's Passenger 2 - Abandon"] = {
52246,
},
["Target Crystal"] = {
52247,
},
["Kill Credit - Blighted Geist"] = {
52248,
},
["奎丝鲁恩的空气妖术"] = {
52249,
},
["奎丝鲁恩的妖术"] = {
52250,
},
["奎丝鲁恩的妖术棒"] = {
52251,
},
["迷惑引导"] = {
52252,
52389,
52487,
53102,
},
["空对空火箭"] = {
52254,
},
["引擎着火"] = {
52255,
},
["Vic's Flying Machine Validate"] = {
52256,
},
["召唤采集到的荒芜水晶"] = {
52258,
},
["Vic's Flying Machine Aggro Dummy"] = {
52259,
},
["Vic's Flying Machine Aggro Periodic"] = {
52260,
},
["Harvested Blight Crystal Trap"] = {
52261,
},
["绝地反击！"] = {
52262,
},
["取马"] = {
52263,
},
["上缴取来的马"] = {
52264,
},
["俯身"] = {
52265,
},
["召唤黑暗骑士"] = {
52266,
198089,
198090,
198091,
198191,
198192,
198193,
198195,
198205,
198206,
198210,
},
["Despawn Horse"] = {
52267,
},
["闪电爆裂"] = {
52269,
54916,
137233,
138196,
224128,
},
["凶猛踩踏"] = {
52271,
168944,
168959,
168961,
279696,
279697,
},
["吞噬鳄鱼人"] = {
52274,
},
["暗影界"] = {
52275,
52357,
52359,
52693,
},
["召唤卡塔克"] = {
52276,
},
["召唤死亡战马"] = {
52277,
52291,
52382,
},
["奎丝鲁恩的火焰妖术"] = {
52278,
},
["Hell Hath a Fury: High Priestess Tua-Tua on Burn"] = {
52279,
},
["未驯服的战马"] = {
52280,
},
["先知的烈焰"] = {
52281,
},
["督军的咆哮"] = {
52283,
},
["奎丝鲁恩的冰霜妖术"] = {
52287,
},
["召唤阿彻鲁斯黑暗骑士"] = {
52289,
},
["元素大师"] = {
52290,
191512,
1260667,
},
["Despawn Dark Rider of Acherus"] = {
52294,
},
["DK 1"] = {
52298,
52299,
52300,
52301,
52312,
},
["Hell Hath a Fury: High Priest Hawinni on Frozen"] = {
52303,
},
["狂怒冲锋"] = {
52305,
52311,
101025,
138062,
138063,
202224,
202225,
227510,
272646,
364133,
364180,
364183,
364187,
392233,
392235,
392236,
392597,
418637,
418639,
418640,
418642,
419877,
419879,
425029,
425031,
444415,
444421,
444422,
455846,
455848,
455851,
455853,
1214529,
1214530,
},
["采集黏液"] = {
52306,
},
["多头蛇唾液"] = {
52307,
},
["采集黏液样本"] = {
52308,
},
["战士的意志"] = {
52309,
},
["死亡军马比赛开始"] = {
52313,
52360,
},
["头部攻击"] = {
52316,
},
["伐木工重击"] = {
52318,
},
["天启骑士的挽歌"] = {
52319,
},
["Hell Hath a Fury: Random Circumference Point Ice Chunk"] = {
52320,
},
["神灵的坚毅"] = {
52321,
},
["引爆炸弹"] = {
52322,
137473,
},
["神灵的救治"] = {
52323,
},
["天灾车爆炸"] = {
52324,
},
["Explode Scourgewagon:Roller"] = {
52325,
},
["暗影突袭"] = {
52327,
146868,
146872,
183742,
183758,
189187,
225184,
245738,
245741,
245742,
254143,
254144,
254151,
254585,
254586,
254587,
387673,
387680,
387693,
387698,
},
["Explode Scourgewagon:Frame"] = {
52329,
},
["Explode Scourgewagon:Grill"] = {
52330,
},
["Explode Scourgewagon:Wheel"] = {
52332,
},
["召唤索乌霍鲁"] = {
52333,
},
["残酷的软泥怪"] = {
52334,
},
["掉落天灾伪装"] = {
52335,
},
["DK 1 Trigger Missile"] = {
52336,
52337,
},
["哈克娅的精魄"] = {
52340,
},
["电荷过载"] = {
52341,
52492,
59038,
78999,
391967,
394890,
},
["火热邪灵"] = {
52342,
},
["Krik'Thir Subboss Aggro Trigger"] = {
52343,
},
["远古的邪恶"] = {
52345,
},
["天启骑士技能"] = {
52347,
},
["比赛开始"] = {
52348,
293258,
322251,
392559,
},
["夺马"] = {
52349,
52350,
},
["奎丝鲁恩的防护"] = {
52351,
},
["吞噬血肉"] = {
52352,
52467,
58758,
58762,
70393,
245101,
323696,
330586,
337943,
},
["Script Effect - Creature Capture GUID to Dot Variable"] = {
52353,
},
["Script Effect - Creature Attack GUID from Dot Variable"] = {
52354,
},
["Quest Complete Credit Credit"] = {
52355,
},
["迅捷打击"] = {
52358,
141190,
141199,
246121,
246180,
333839,
333841,
383459,
},
["完成死亡竞速"] = {
52361,
},
["骑手的召唤"] = {
52362,
},
["召唤萨拉纳尔"] = {
52363,
},
["传送防御者"] = {
52364,
},
["Split Teleport (Horde) (Boat 1)"] = {
52365,
},
["奎丝鲁恩的仪祭"] = {
52366,
},
["You Reap What You Sow: Quetz'lun's Ritual 02"] = {
52367,
},
["引爆炸药"] = {
52369,
52371,
},
["Periodic Despawn Check"] = {
52370,
},
["夺回力量"] = {
52381,
},
["Cosmetic - Periodic Cower Effect"] = {
52384,
},
["Cosmetic - Periodic Cower"] = {
52385,
},
["You Reap What You Sow: Ritual Bunny Channel"] = {
52388,
},
["控制达库鲁的仆从"] = {
52390,
},
["烧焦的大地"] = {
52392,
52393,
78904,
84324,
194324,
227481,
227482,
247135,
247136,
},
["凶猛狂怒"] = {
52400,
},
["眩晕之力"] = {
52402,
},
["召唤熔岩魔像"] = {
52405,
},
["采矿车"] = {
52406,
266500,
420283,
420284,
423363,
423364,
423365,
423366,
423367,
423509,
423520,
423521,
423527,
423605,
438998,
},
["WotLK Prologue Light Beam"] = {
52407,
},
["爆盐冲击"] = {
52408,
},
["Destructive Ward Kill Credit"] = {
52409,
},
["放置爆盐炸弹"] = {
52410,
54026,
66268,
},
["Darmuk Kill Credit Pulse"] = {
52412,
},
["Darmuk Kill Credit to Master"] = {
52413,
},
["拖动矿车"] = {
52414,
52465,
52595,
},
["携带爆盐炸弹"] = {
52415,
52418,
66271,
},
["召唤矿车"] = {
52416,
},
["扔下爆盐炸弹"] = {
52417,
},
["偏斜"] = {
52419,
52420,
52879,
59181,
92614,
92615,
114274,
128346,
184778,
256711,
},
["Wyrmrest Defender: On Low Health Boss Emote to Controller - Random"] = {
52421,
},
["Zero Tolerance Heartbeat Script"] = {
52422,
},
["头部损伤"] = {
52425,
},
["Servant of Drakuru Heartbeat Periodic"] = {
52426,
},
["WotLK Prologue Light Beam, minor"] = {
52427,
},
["Force Unit to cast Light Beam, minor"] = {
52428,
},
["扭曲的心智"] = {
52430,
},
["扭曲的躯体"] = {
52431,
},
["献祭打击"] = {
52433,
59530,
275793,
},
["血色火炮"] = {
52435,
},
["血色火炮攻击"] = {
52436,
},
["召唤敏捷的爬虫"] = {
52438,
52439,
},
["虫群"] = {
52440,
56158,
56159,
56281,
65855,
83017,
114506,
114515,
118073,
125010,
131272,
131273,
131274,
131275,
165154,
182907,
210507,
215169,
247076,
353652,
415462,
},
["冷却"] = {
52441,
52443,
101357,
101512,
141371,
141639,
141649,
219090,
246735,
298624,
353098,
374398,
374399,
398845,
436186,
436193,
436194,
},
["控制血色火炮"] = {
52447,
},
["Summon Skittering Infector Periodic"] = {
52448,
},
["召唤轻快的感染者"] = {
52449,
52450,
},
["Breaking Through Jin'alai: Summon Jan'Alai"] = {
52452,
},
["Breaking Through Jin'Alai: Summon Halazzi"] = {
52453,
},
["Breaking Through Jin'Alai: Summon Nalorakk"] = {
52454,
},
["PvP Vehicle Health Regen Suppression"] = {
52455,
},
["达卡古尔的士兵"] = {
52457,
},
["达卡古尔的指令"] = {
52458,
},
["回合结束"] = {
52459,
},
["难以抑制的狂怒"] = {
52461,
53172,
54356,
},
["躲在矿车里"] = {
52462,
52463,
},
["召唤血色矿工"] = {
52464,
},
["达卡莱诅咒"] = {
52466,
},
["收割者的礼物"] = {
52479,
52481,
52482,
},
["引爆食尸鬼"] = {
52480,
58825,
},
["Har'koa at Zim'Torga: Invisibility & Mod Scale"] = {
52483,
},
["Zim'Torga: See Har'koa at Zim'Torga Invisibility"] = {
52484,
},
["Altar of Har'koa: See Har'koa at the Altar of Har'koa Invisibility"] = {
52485,
},
["You Reap What You Sow: Quest Complete Force Cast"] = {
52486,
},
["控制浮肿的憎恶"] = {
52488,
},
["You Reap What You Sow: Respawn Chain Bunnies"] = {
52489,
},
["Scarlet Miner Ghoul Transform"] = {
52490,
},
["元素启迪"] = {
52495,
},
["气胀"] = {
52497,
59564,
},
["Scarlet Ghoul Counter"] = {
52500,
},
["枭兽光环增效"] = {
52503,
},
["Scarlet Miner Ghost Transform"] = {
52505,
},
["拉吉波尔显现"] = {
52507,
},
["憎恶爆炸"] = {
52508,
52510,
52811,
58596,
59576,
59579,
59580,
345638,
},
["萨隆亚的礼物"] = {
52509,
},
["Oracle Faction Tracking Quest"] = {
52511,
},
["Web Wrap - Kill Webs"] = {
52512,
},
["Gothik Ghoul Ping"] = {
52513,
52514,
},
["Wolvar Faction Tracking Quest"] = {
52515,
},
["Burst at the Seams:Bone"] = {
52516,
},
["Scarlet Ghoul Credit"] = {
52517,
},
["Summon Artruis Quest Complete"] = {
52518,
},
["食尸鬼爆裂"] = {
52519,
52672,
53278,
53632,
58137,
},
["Explode Abomination:Meat"] = {
52520,
},
["教训食尸鬼"] = {
52521,
},
["血毒素"] = {
52522,
52871,
58781,
58782,
354124,
1291471,
},
["Explode Abomination:Bloody Meat"] = {
52523,
},
["致盲之网"] = {
52524,
59365,
85826,
},
["邪恶胆汁"] = {
52527,
58810,
245119,
},
["Split Teleport (Horde) (Boat 2)"] = {
52528,
},
["烫伤"] = {
52530,
59140,
197346,
},
["召唤淤泥鳗鱼"] = {
52533,
},
["Fixate Trigger"] = {
52536,
1285906,
},
["Forceitem Goregek"] = {
52542,
},
["Forceitem Dajik"] = {
52544,
},
["Forceitem Zepik"] = {
52545,
},
["Initiate Kill Check"] = {
52546,
},
["Forceitem Lafoo"] = {
52547,
},
["Forceitem Jaloot"] = {
52548,
},
["Forceitem Moodle"] = {
52549,
},
["Wolvar Sleep"] = {
52550,
},
["生命之树增效"] = {
52553,
},
["Dispel Scarlet Ghoul Credit Counter"] = {
52555,
},
["召唤德洛斯坦"] = {
52556,
},
["Force Master to Cast Summon"] = {
52559,
},
["召唤古神之血"] = {
52560,
},
["阿尔萨斯僵尸捕捉器"] = {
52562,
},
["上古之神的腐蚀"] = {
52564,
82361,
82363,
},
["巨魔爆炸"] = {
52565,
252291,
},
["钴质腿铠"] = {
52567,
},
["钴质腰带"] = {
52568,
},
["钴质长靴"] = {
52569,
},
["钴质胸甲"] = {
52570,
},
["钴质头盔"] = {
52571,
},
["钴质护肩"] = {
52572,
},
["Drostan On Spawn"] = {
52573,
},
["Fuel for the Fire:Troll Explosion"] = {
52575,
},
["电磁脉冲"] = {
52576,
54735,
54750,
143357,
143359,
143360,
143945,
143947,
146759,
147379,
147380,
147458,
147459,
154335,
154345,
285871,
285873,
285882,
467559,
1213380,
},
["Explode Troll:Meat"] = {
52578,
},
["Explode Troll:Bloody Meat"] = {
52580,
},
["护甲碎裂"] = {
52581,
},
["Flesh Visual"] = {
52582,
},
["上古之神的影响"] = {
52583,
52584,
},
["Cue Drostan Response Set 1"] = {
52585,
},
["Assign Kill Credit to Master"] = {
52587,
64095,
},
["骷髅狮鹫"] = {
52588,
52589,
},
["Forcecast See Chicken Invis"] = {
52591,
},
["疲倦诅咒"] = {
52592,
59368,
76094,
},
["浮肿的憎恶假死"] = {
52593,
},
["Forcecast See Treasure Invis"] = {
52594,
},
["犸托斯勋章"] = {
52596,
},
["Chapter II"] = {
52597,
},
["Ebon Hold: Chapter II, Skybox"] = {
52598,
},
["越界"] = {
52599,
142149,
218436,
266308,
266312,
266314,
267186,
267187,
273157,
276744,
287713,
287714,
287901,
296303,
297458,
330262,
332967,
339747,
406734,
407521,
411215,
1226971,
1226974,
1234552,
1234553,
1235107,
1235109,
1240191,
1240196,
1241540,
1248181,
1255271,
1277739,
1278913,
1304198,
1304199,
},
["暴怒的猛犸象"] = {
52600,
},
["毒蝎之刺"] = {
52604,
},
["强者的旗帜"] = {
52605,
},
["Enraged Mammoth: Trample Aura for On Death Kill Credit"] = {
52607,
},
["投掷灯笼"] = {
52608,
341689,
},
["野蛮咆哮"] = {
52610,
62071,
1303951,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 01"] = {
52614,
},
["霜霜"] = {
52615,
},
["召唤达卡莱酋长"] = {
52616,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 02"] = {
52617,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Visual 03"] = {
52618,
},
["Enchanted Tiki Warrior: Enchanted Tiki Warrior Glow Visual"] = {
52619,
},
["Drakkari Chieftain Kill Credit"] = {
52620,
},
["魔精符文"] = {
52622,
},
["符文能量"] = {
52623,
138214,
189096,
195191,
},
["复燃"] = {
52624,
59183,
155064,
185828,
225814,
253101,
253193,
279655,
},
["箱子里的剑"] = {
52625,
},
["正中面门"] = {
52627,
73878,
73879,
91333,
91334,
183870,
},
["战斗符文"] = {
52630,
},
["吞噬人型生物"] = {
52632,
53111,
71163,
83007,
},
["虚空打击"] = {
52633,
60590,
102598,
157081,
157094,
157588,
157589,
166749,
186292,
190224,
236992,
297315,
430157,
472271,
1226803,
1231882,
1240853,
1240854,
1269926,
},
["虚空之盾"] = {
52634,
58813,
102599,
115236,
115240,
132711,
146789,
146790,
157425,
177268,
202455,
286310,
302322,
314035,
316785,
443254,
457969,
1213562,
1215567,
1220595,
1252511,
1253593,
1253828,
1265994,
},
["时间转移"] = {
52636,
61084,
102602,
294491,
},
["See Acherus Invisibility"] = {
52637,
},
["Cowardly Peasant Trigger"] = {
52638,
},
["加速之力"] = {
52640,
},
["弹簧披风"] = {
52641,
},
["钝化武器"] = {
52642,
52643,
59143,
59144,
},
["Hexed Caches: Hex Master"] = {
52644,
},
["Frigid Breach Area Aura"] = {
52646,
},
["痛苦妖术"] = {
52647,
},
["结舌妖术"] = {
52652,
},
["蒂基妖术消除棒"] = {
52655,
},
["Cosmetic - Stun Permanent (Freeze Anim)"] = {
52656,
},
["时间漩涡"] = {
52657,
58816,
102600,
245089,
424144,
},
["静电过载"] = {
52658,
52659,
53337,
76650,
92067,
92068,
135596,
136036,
191602,
},
["奥术波动"] = {
52660,
58817,
102601,
245090,
1239716,
},
["Spark of Ionar Visual"] = {
52662,
},
["Random Lightning Visual"] = {
52663,
56327,
56914,
64785,
},
["Random Lightning Visual Effect"] = {
52664,
56328,
56915,
64784,
449847,
},
["清除疾病"] = {
52666,
58824,
},
["Spark of Ionar Visual Trigger"] = {
52667,
59833,
},
["亚拉的剑"] = {
52668,
},
["蒂基面具苦修者仪祭宝珠"] = {
52669,
},
["Enchanted Tiki Dervish: Enchanted Tiki Dervish Glow Visual"] = {
52670,
},
["弧光灼烧"] = {
52671,
59834,
},
["德克玛兹的蒂基面具"] = {
52673,
},
["提里的魔能"] = {
52674,
},
["Drakuramas Teleport Script 03"] = {
52676,
},
["Drakuramas Teleport 03"] = {
52677,
},
["Teleporter Scepter Aura"] = {
52678,
},
["红色辐射"] = {
52679,
54189,
76013,
},
["Voltarus Blight Beam RH"] = {
52681,
},
["Honor Challenge: Summon Challenge Flag Object"] = {
52682,
},
["血色食尸鬼"] = {
52683,
},
["天灾狮鹫"] = {
52685,
},
["Voltarus Blight Beam LH"] = {
52686,
},
["Bombard the Ballistae: Knockback"] = {
52687,
},
["Voltarus Blight Beam 02"] = {
52688,
},
["食尸鬼跳跃"] = {
52689,
52690,
},
["杀死天启骑士"] = {
52692,
},
["巫毒娃娃"] = {
52695,
115999,
116000,
120299,
120323,
122151,
},
["束缚之链"] = {
52696,
58823,
79589,
139647,
},
["诺斯的特殊药剂"] = {
52697,
},
["托尔顿符文"] = {
52698,
},
["熔炼符文"] = {
52699,
},
["岗哨图腾充能"] = {
52703,
},
["警戒震击"] = {
52705,
},
["制造天灾之锅"] = {
52706,
},
["See Noth Invisibility"] = {
52707,
},
["窃取血肉"] = {
52708,
52709,
52711,
52712,
},
["符文编织"] = {
52713,
},
["新生符文"] = {
52714,
},
["惊骇"] = {
52716,
133494,
134544,
134863,
135079,
151087,
156645,
187463,
209349,
240278,
265350,
274190,
290022,
343024,
346308,
375976,
375978,
432662,
432663,
466943,
466945,
469707,
469711,
},
["Cue Drostan Response Set 2"] = {
52725,
},
["Cue Drostan Response Set 3"] = {
52726,
},
["Cue Drostan Response Set 4"] = {
52727,
},
["Cue Drostan Response Set 5"] = {
52728,
},
["Cue Drostan Response Set 6"] = {
52729,
},
["Cue Drostan Response Set 7"] = {
52730,
},
["Cue Drostan Response Set 8"] = {
52731,
},
["Cowardly Citizen Trigger"] = {
52732,
},
["束缚灵魂护腕"] = {
52733,
},
["达伊克的平衡"] = {
52734,
52735,
},
["附魔羊皮纸"] = {
52739,
},
["投掷武器"] = {
52740,
59138,
59259,
118225,
135676,
135691,
135878,
138775,
138785,
138793,
138993,
138996,
138999,
139000,
158659,
158660,
158661,
158662,
166081,
176805,
1263448,
},
["达克门德的药剂"] = {
52741,
},
["召唤火花"] = {
52746,
69253,
237040,
237041,
237042,
237043,
237044,
},
["贪婪食欲"] = {
52748,
},
["贪欲"] = {
52749,
326054,
},
["冲撞射击"] = {
52754,
59148,
346832,
},
["穿刺多重射击"] = {
52755,
59147,
},
["召唤德洛斯坦的钓鱼椅"] = {
52757,
},
["刺骨之箭"] = {
52758,
113479,
113559,
113564,
},
["刺网"] = {
52761,
146774,
259220,
303396,
414463,
414464,
414465,
415037,
},
["Arc Weld"] = {
52762,
52763,
},
["锯齿之箭"] = {
52764,
},
["时间扭曲"] = {
52766,
80353,
96794,
108781,
121546,
145534,
162128,
173106,
189359,
227665,
244645,
267575,
287925,
342242,
350249,
397571,
428941,
456662,
456666,
459064,
459065,
459069,
459070,
459073,
459074,
1256048,
},
["奎比市长"] = {
52768,
},
["散布"] = {
52770,
},
["耗能诅咒"] = {
52772,
},
["新生钢铁"] = {
52774,
59160,
},
["召唤护卫"] = {
52775,
243696,
262825,
269454,
1289982,
},
["Spark Despawn"] = {
52776,
},
["球状闪电"] = {
52779,
52780,
56319,
59800,
59801,
64888,
64974,
136464,
136470,
136534,
136539,
136544,
136548,
136620,
139261,
180664,
180674,
183473,
187544,
188365,
188395,
188397,
188405,
193240,
220121,
220122,
220127,
264568,
265887,
268755,
269817,
269822,
269823,
278014,
288057,
288059,
288119,
288133,
371767,
378407,
378414,
378429,
378451,
384566,
385068,
385069,
385072,
385073,
388382,
393571,
393572,
393574,
393575,
398750,
398751,
398753,
398754,
398755,
398768,
398772,
398773,
398779,
398786,
398787,
398788,
398789,
398790,
398791,
398792,
398793,
398794,
398795,
398803,
399059,
399944,
1251716,
},
["说服打击"] = {
52781,
},
["传送到黑锋要塞"] = {
52782,
},
["传送到东瘟疫之地"] = {
52784,
},
["Interrogation Quest Credit"] = {
52794,
},
["召唤果荚"] = {
52796,
},
["审讯"] = {
52805,
52806,
83577,
130713,
211955,
212370,
217807,
220447,
224026,
247396,
345598,
345989,
346028,
347949,
348350,
353414,
1282106,
},
["熔岩之怒"] = {
52812,
60430,
77777,
96917,
103905,
141532,
141534,
388721,
388724,
1258843,
},
["极地之风"] = {
52814,
162319,
162320,
386741,
386743,
},
["督军佐尔玛兹的钥匙"] = {
52815,
},
["Rampage: Akali Chain Anchor On Disturb"] = {
52816,
},
["雕文"] = {
52817,
},
["凋零喷溅"] = {
52822,
},
["达拉然的鲜花"] = {
52828,
},
["达拉然的鲜花 - 召唤花朵"] = {
52832,
},
["Rampage: Akali's Chains - Left Front Paw"] = {
52833,
},
["Rampage: Akali's Chains - Right Front Paw"] = {
52834,
},
["Rampage: Akali's Chains - Right Rear Paw"] = {
52837,
},
["Rampage: Akali's Chains - Left Rear Paw"] = {
52838,
},
["召唤护卫光环"] = {
52839,
},
["Rampage: Akali's Aura Counter"] = {
52841,
},
["月光墨水"] = {
52843,
},
["Rampage: Rear Paw Invisible Stun Channel"] = {
52844,
},
["传送到科林"] = {
52850,
},
["Escort Dummy 00"] = {
52851,
},
["Wolvar Bowing"] = {
52853,
52854,
},
["Cosmetic - Low Poly Fire (with Sound)"] = {
52855,
71597,
},
["屈服"] = {
52859,
},
["Rampage: Drain Power Effect"] = {
52860,
},
["噬风"] = {
52862,
},
["达库鲁背叛传送"] = {
52863,
},
["噬水"] = {
52864,
},
["战斗脉冲"] = {
52865,
},
["风剪"] = {
52870,
57994,
77334,
83005,
95038,
128136,
173090,
262074,
290439,
317258,
420320,
},
["Forceitem Xink's Shredder"] = {
52872,
},
["迸裂创伤"] = {
52873,
159178,
174125,
188400,
210666,
210670,
1266488,
},
["神谕者弹跳"] = {
52876,
52877,
},
["尖刺陷阱"] = {
52886,
52887,
189222,
189223,
324305,
324343,
331321,
331341,
331349,
331353,
400334,
400335,
400340,
400344,
},
["淬毒射击"] = {
52889,
},
["风与水之歌"] = {
52892,
},
["法术衰减"] = {
52896,
52898,
59176,
59177,
},
["库尔迪拉变形"] = {
52899,
},
["雷霆之箭"] = {
52905,
52906,
52907,
59167,
151153,
151154,
151160,
390449,
415901,
416557,
416729,
417210,
444407,
444418,
444420,
},
["Dig Up Disgruntled Bug"] = {
52917,
},
["反魔法屏障"] = {
52918,
205725,
205727,
},
["Squash Poisonous Bugs"] = {
52920,
},
["审查官的忏悔"] = {
52922,
52923,
},
["瓦洛斯的重击"] = {
52926,
},
["Dig Up Disgruntled Bug Cover"] = {
52928,
},
["召唤瓦洛斯的残骸"] = {
52929,
},
["Rampage: Quest Complete Force Cast"] = {
52932,
},
["Rampage: Summon Zul'Aman Gods Master"] = {
52933,
},
["Rampage: Summon Akil'zon"] = {
52934,
},
["Rampage: Summon Halazzi"] = {
52935,
},
["Rampage: Summon Jan'alai"] = {
52936,
},
["Rampage: Summon Nalorakk"] = {
52937,
},
["酸性淤泥"] = {
52938,
},
["酸性淤泥呕吐"] = {
52939,
},
["睡觉时间！"] = {
52940,
},
["净化之歌"] = {
52941,
},
["脉冲震荡"] = {
52942,
52961,
59836,
59837,
},
["闪电旋风"] = {
52943,
54429,
61915,
61916,
63482,
63483,
126522,
309666,
},
["See Chapel Invisibility"] = {
52950,
},
["Chapel Invisibility"] = {
52951,
},
["Cosmetic - Fire Force Shield Dark State"] = {
52952,
},
["阿卡里先知召唤装置"] = {
52956,
},
["闪电新星"] = {
52960,
56495,
56502,
57322,
59835,
64216,
65279,
77601,
84544,
136489,
136490,
140574,
140628,
160860,
160863,
220106,
235766,
235874,
270957,
278458,
358131,
},
["收集日灼之水"] = {
52963,
},
["火花狂乱"] = {
52964,
52965,
52966,
56322,
56323,
56324,
},
["制造日灼心血"] = {
52967,
},
["心血之怒"] = {
52968,
},
["邪恶咆哮"] = {
52974,
259913,
},
["冰冷吸收"] = {
52979,
52980,
},
["血祭雷耶克的剑"] = {
52981,
52992,
},
["阿卡里的保护"] = {
52982,
},
["阿卡里的眩晕"] = {
52989,
},
["决斗旗"] = {
52991,
88371,
192125,
275889,
303758,
1269623,
1277757,
},
["阿卡里的歼灭仪式"] = {
52993,
},
["决斗胜利"] = {
52994,
88372,
},
["决斗！"] = {
52996,
88369,
447171,
},
["哈克娅的强迫"] = {
53004,
},
["荆棘雕文"] = {
53008,
},
["在佐尔赫布相会：移除阿卡里的昏迷"] = {
53010,
},
["持久野性雕文"] = {
53013,
},
["召唤阿努巴尔勇士"] = {
53014,
53064,
53090,
53826,
},
["召唤阿努巴尔通灵师"] = {
53015,
53066,
53092,
53827,
},
["召唤阿努巴尔地穴魔"] = {
53016,
53065,
53091,
53828,
},
["大地之握"] = {
53019,
56425,
159287,
160398,
160402,
236023,
257143,
275821,
354900,
354901,
354907,
387657,
409724,
410836,
},
["丰饶号角"] = {
53020,
},
["哈克娅的挑战"] = {
53029,
},
["北伐军降落伞"] = {
53031,
},
["利爪乱舞"] = {
53032,
53033,
76490,
76491,
80365,
80367,
},
["Set Health Random"] = {
53034,
147532,
},
["Summon Anub'ar Champion Periodic"] = {
53035,
},
["Summon Anub'ar Necromancer Periodic"] = {
53036,
},
["Summon Anub'ar Crypt Fiend Periodic"] = {
53037,
},
["沉思乐管"] = {
53038,
},
["装备降落伞"] = {
53039,
},
["药剂混合学"] = {
53042,
},
["风暴怒吼"] = {
53047,
},
["惊怵怒吼"] = {
53048,
},
["充能乱舞"] = {
53049,
53051,
54025,
61581,
61583,
61584,
},
["相位转移"] = {
53052,
117885,
117886,
222582,
1223586,
1223587,
1223588,
1223589,
1239390,
1284352,
1285379,
},
["甜果酒"] = {
53056,
53285,
},
["水晶精华"] = {
53058,
},
["毒尖长矛"] = {
53059,
54630,
59178,
413814,
1283001,
},
["掩护"] = {
53061,
188058,
263275,
263276,
263278,
266213,
267048,
267144,
272144,
272564,
},
["种树"] = {
53063,
},
["制造真正的雷雨之力"] = {
53067,
},
["符文专注"] = {
53069,
59153,
61579,
61596,
139497,
},
["狼人的命令"] = {
53070,
},
["狼人之血"] = {
53073,
53087,
53088,
53089,
84094,
84095,
84096,
84097,
84098,
84099,
},
["尖刺炸弹"] = {
53074,
53075,
132712,
132715,
285275,
285276,
285285,
},
["诱捕陷阱"] = {
53077,
53078,
383974,
383979,
383986,
384148,
385356,
385359,
391226,
396124,
},
["血色十字军伪装"] = {
53081,
53083,
},
["迷你泰瑞尔"] = {
53082,
},
["爆炸陷阱击退"] = {
53084,
},
["制造泰瑞尔的剑柄"] = {
53085,
},
["真银射击"] = {
53093,
53193,
},
["狼人传染撕咬"] = {
53094,
53174,
},
["狼人的召唤"] = {
53095,
},
["奎丝鲁恩的审判"] = {
53096,
},
["传送门：阿彻鲁斯"] = {
53097,
},
["Portal Effect: Acherus"] = {
53098,
53099,
},
["Escort Dummy 01"] = {
53100,
},
["迷惑瘟血巨魔"] = {
53103,
},
["Scourge Spotlight"] = {
53104,
},
["Acherus Portal Dummy"] = {
53105,
},
["Champion Reaction Trigger"] = {
53106,
},
["Chapter III"] = {
53107,
},
["Dusk Dummy"] = {
53108,
},
["Dusk Enter Dummy"] = {
53109,
},
["摄取精华"] = {
53110,
},
["冰霜征服者飞行"] = {
53112,
},
["冰冷死亡之箭"] = {
53114,
53115,
55414,
},
["飞行抓取"] = {
53116,
},
["弩炮突袭"] = {
53117,
53118,
},
["Cosmetic Flame Dart"] = {
53119,
},
["传送：达拉然 - 诺森德"] = {
53140,
},
["Portal Effect: Dalaran"] = {
53141,
},
["传送门：达拉然 - 诺森德"] = {
53142,
121847,
},
["Cosmetic - Arcane Force Shield Dark State (x2.00)"] = {
53143,
},
["投掷风险投资公司炸药"] = {
53145,
},
["食尸鬼的口水"] = {
53146,
},
["腐烂憎恶的肠子"] = {
53147,
},
["荒芜水晶"] = {
53149,
},
["寻找腐烂憎恶的肠子"] = {
53150,
},
["寻找食尸鬼的口水"] = {
53153,
},
["寻找荒芜水晶"] = {
53158,
},
["Dancing Rune Weapon Visual"] = {
53160,
},
["召唤风暴看守的头颅"] = {
53162,
53171,
},
["Dessawn Retainer"] = {
53163,
},
["风暴看守的头盔"] = {
53166,
},
["乘坐雷耶克"] = {
53170,
},
["召唤冰霜征服者"] = {
53173,
},
["前门蛛网"] = {
53177,
},
["侧门蛛网"] = {
53185,
},
["Aggro Sasha"] = {
53206,
},
["奇美拉射击"] = {
53209,
53353,
80012,
171454,
171457,
204304,
342049,
344120,
344121,
},
["天启"] = {
53210,
53211,
53212,
53745,
99232,
183329,
183330,
202618,
202690,
214839,
220143,
256479,
275699,
316961,
343755,
343758,
1252004,
},
["Vertex Color Pink"] = {
53213,
},
["刺杀"] = {
53214,
60045,
60046,
60047,
64063,
88812,
179792,
179796,
1222005,
1222007,
},
["冰寒之握"] = {
53218,
53219,
},
["强烈风暴"] = {
53229,
53250,
},
["不稳定的能量"] = {
53235,
62217,
62451,
62454,
62865,
62922,
116994,
116997,
227529,
227532,
242894,
247644,
247645,
247646,
295579,
295587,
295613,
350455,
351966,
351971,
351973,
351974,
353400,
365229,
365255,
420275,
423572,
435813,
438583,
438751,
453331,
453332,
453333,
453335,
464980,
1243905,
1255489,
1262535,
1262536,
},
["瘟疫喷射器：大爆炸"] = {
53236,
},
["精确瞄准"] = {
53238,
63468,
260228,
393952,
1215690,
},
["连环斧"] = {
53239,
53240,
},
["萨隆亚的赐福消失"] = {
53242,
},
["Unstable Energy Spawner"] = {
53247,
},
["检查重置"] = {
53255,
},
["萨隆邪铁手雷"] = {
53261,
54466,
},
["奇珍异兽"] = {
53270,
},
["主人的召唤"] = {
53271,
54216,
62305,
272682,
357148,
384633,
384638,
387788,
387802,
387803,
1224810,
1241871,
},
["诱骗器爆炸"] = {
53273,
},
["冰霜之握水晶"] = {
53279,
},
["敏锐爆炸触发器"] = {
53281,
},
["猛烈风暴水晶"] = {
53286,
},
["易变能量水晶"] = {
53287,
},
["Flight - Onequah to Light's Breach"] = {
53288,
53289,
},
["Flight - Westfall to Light's Breach"] = {
53310,
53311,
},
["Pet Skull Appearance"] = {
53315,
},
["魅影精灵"] = {
53316,
},
["镇压之网"] = {
53322,
59347,
},
["SelfSheep"] = {
53325,
},
["投掷狼饵"] = {
53326,
},
["Land Flying Machine Credit"] = {
53328,
56794,
},
["惩击亡灵"] = {
53329,
},
["复苏之骨"] = {
53334,
53336,
78122,
78123,
90768,
90769,
466100,
},
["Stormwind Harbor Flight - Peaceful"] = {
53335,
},
["Shoot Primer"] = {
53340,
},
["冰锋符文"] = {
53343,
332944,
},
["堕落十字军符文"] = {
53344,
},
["利箭突袭"] = {
53345,
53348,
},
["Frenzyheart Kill Indicator"] = {
53346,
},
["Frenzyheart Kill Credit"] = {
53347,
},
["箭矢突袭"] = {
53349,
},
["淬火之雾"] = {
53350,
},
["夺命射击"] = {
53351,
79525,
79526,
173642,
317004,
319274,
320976,
435162,
435163,
1232550,
},
["狂心之力"] = {
53355,
53357,
},
["Etymidian Exit Dummy"] = {
53364,
},
["不洁之力"] = {
53365,
278698,
},
["造物者之力"] = {
53371,
53372,
},
["雷酒牌硬麦酒"] = {
53373,
},
["圣洁怒火"] = {
53376,
171648,
317866,
326731,
},
["神圣风暴"] = {
53385,
58127,
66006,
79970,
107107,
111338,
135404,
150674,
162641,
163888,
165744,
167993,
173087,
174333,
183897,
184043,
184857,
210369,
213843,
221720,
224239,
228256,
242701,
267345,
276050,
276060,
283588,
315943,
357849,
423593,
444705,
1235205,
1246765,
1250819,
1270856,
1272310,
1272311,
1272317,
1272332,
1272333,
1272334,
1316505,
1316506,
1316507,
1316510,
1316512,
1316816,
},
["GPS（高级龙类定位系统）"] = {
53389,
},
["制作狂心氏族的秘密武器"] = {
53392,
},
["Forceitem Thunderbrew's Hard Ale"] = {
53396,
},
["横扫冲击"] = {
53399,
},
["酸性之云"] = {
53400,
59419,
86071,
244742,
321225,
321227,
462283,
},
["Flight - Zim'Torga to Light's Breach"] = {
53402,
53404,
},
["Chapter IV (Epilogue)"] = {
53405,
},
["蛛网抓捕"] = {
53406,
56640,
57731,
59106,
59420,
59421,
202462,
263996,
374713,
374716,
374733,
384991,
416746,
436353,
},
["在此绑定"] = {
53415,
},
["充能无瑕水晶"] = {
53416,
},
["传送到岩石大厅"] = {
53422,
53423,
288106,
},
["投掷熊皮"] = {
53425,
},
["符文熔铸"] = {
53428,
53431,
53441,
},
["捕熊陷阱"] = {
53432,
61385,
191031,
191033,
199333,
199337,
199340,
199341,
199343,
203493,
203494,
216143,
220075,
282843,
282845,
},
["Teleport to CoT Stratholme Phase 4"] = {
53435,
53436,
},
["碎脊者"] = {
53437,
198559,
198563,
199541,
},
["奥金利斧"] = {
53440,
57361,
},
["WotLK Prologue Frozen Shade Visual"] = {
53444,
},
["WotLK Prologue Frozen Shade, Summon"] = {
53447,
},
["WotLK Prologue Frozen Shade, Face Player"] = {
53449,
},
["WotLK Prologue Frozen Shade Summon Aura"] = {
53459,
},
["WotLK Prologue Frozen Shade Speech"] = {
53460,
},
["午夜墨水"] = {
53462,
},
["恢复常态"] = {
53463,
},
["Split Teleport (Alliance) (Boat 1)"] = {
53464,
},
["Split Teleport (Alliance) (Boat 2)"] = {
53465,
},
["沸腾的天灾之锅"] = {
53466,
54510,
},
["吸血虫群"] = {
53467,
53468,
59430,
59431,
66118,
66125,
66240,
276669,
276671,
450632,
450634,
450636,
450637,
},
["Set Oracle Faction Friendly"] = {
53475,
},
["牺牲咆哮"] = {
53480,
67481,
278454,
},
["犀牛之血"] = {
53482,
280069,
},
["Set Wolvar Faction Honored"] = {
53487,
},
["Forcecast Set Wolvar Honored"] = {
53492,
},
["烈焰投掷"] = {
53496,
},
["走投无路"] = {
53497,
161128,
},
["闪烁火焰"] = {
53504,
114474,
203949,
393308,
},
["Ashbringer VO"] = {
53510,
},
["Frozen Shade, Climax Spawn"] = {
53513,
},
["WotLK - Summon Frozen Shade, Climax"] = {
53518,
},
["腐尸甲虫"] = {
53520,
53521,
431734,
461134,
},
["召唤寒冷的白骨"] = {
53525,
},
["Ice Spike Spawn"] = {
53539,
},
["圣光道标"] = {
53563,
53651,
53652,
88852,
177168,
177173,
177174,
214926,
295724,
295725,
465402,
1279302,
},
["饥饿之寒"] = {
53570,
61058,
79092,
},
["圣光灌注"] = {
53576,
54149,
242621,
250389,
253093,
253098,
253099,
356717,
458213,
1217938,
1258659,
1258662,
},
["召唤阿努巴尔突袭者"] = {
53599,
},
["正义盾击"] = {
53600,
132403,
264112,
290491,
415091,
420094,
1230795,
1251859,
1270616,
1270617,
},
["恶疾"] = {
53605,
199724,
199799,
},
["黎明之光"] = {
53606,
53644,
53645,
53658,
85222,
185984,
210376,
295710,
295712,
295736,
},
["召唤阿努巴尔刺客"] = {
53609,
53610,
},
["Anub'ar Assasssin Visual Passive"] = {
53611,
},
["Summon Anub'ar Guardian Trigger"] = {
53613,
},
["召唤阿努巴尔守护者"] = {
53614,
},
["召唤阿努巴尔制毒师"] = {
53615,
},
["Scourge Aggro Aura"] = {
53623,
53624,
},
["Hero Aggro Aura"] = {
53627,
53628,
},
["邪恶虫群"] = {
53640,
53641,
115989,
115994,
460448,
},
["莫格莱尼之力"] = {
53642,
58361,
},
["火籽"] = {
53649,
},
["Alexandros Mograine Spawn"] = {
53667,
},
["Poisoned Fangs Proc"] = {
53668,
53703,
},
["毒牙"] = {
53669,
53704,
175960,
254281,
261798,
275752,
275753,
276216,
276217,
328339,
328342,
328343,
402124,
1282281,
1282283,
1282287,
1291718,
1306635,
1306906,
},
["灵魂盛宴"] = {
53677,
53685,
181973,
182189,
185274,
188663,
188920,
197083,
205310,
205311,
207693,
207697,
218280,
256577,
259147,
449706,
450752,
1232310,
1237270,
},
["草药师的屏障"] = {
53678,
},
["莫格莱尼的冲锋"] = {
53679,
53683,
},
["责难"] = {
53680,
96231,
134008,
173085,
250288,
277600,
283616,
420090,
451441,
},
["加洛克的战斗"] = {
53681,
},
["翠绿苔原腰带"] = {
53686,
},
["翠绿苔原皮帽"] = {
53687,
},
["翠绿苔原长靴"] = {
53688,
},
["翠绿苔原护腕"] = {
53689,
},
["翠绿苔原护肩"] = {
53690,
},
["Vic Dummy"] = {
53697,
},
["狂风"] = {
53699,
53700,
87621,
87652,
87855,
87856,
87860,
88779,
88781,
91104,
91110,
91115,
91129,
95757,
141225,
192082,
210934,
210942,
210975,
210976,
210977,
210978,
238676,
238680,
241755,
251069,
260634,
268664,
287941,
287946,
357896,
357903,
357907,
357908,
385748,
428816,
428907,
428915,
428918,
471545,
473837,
473922,
473934,
473935,
1217180,
1300099,
},
["灰烬使者的重生"] = {
53702,
},
["提里奥冲锋"] = {
53705,
53706,
},
["On Patrol Heartbeat Script"] = {
53707,
},
["Shadow Summon Visual"] = {
53708,
},
["Clear DAILY Patrol SUBQuests 00"] = {
53712,
},
["Clear DAILY Patrol SUBQuests 01"] = {
53713,
},
["玩家就位"] = {
53714,
312056,
312057,
337599,
},
["Clear DAILY Patrol SUBQuests 02"] = {
53715,
},
["Clear DAILY Patrol SUBQuests 03"] = {
53716,
},
["邪爆击退"] = {
53730,
},
["怒火药剂"] = {
53746,
53841,
},
["全能药剂"] = {
53747,
53847,
},
["极效力量"] = {
53748,
74254,
},
["专家药剂"] = {
53749,
53848,
},
["狂乱炼金师药水"] = {
53750,
53895,
},
["极效坚韧药剂"] = {
53751,
53898,
},
["次级强韧合剂"] = {
53752,
53899,
},
["噩梦沉睡"] = {
53753,
},
["冰霜巨龙合剂"] = {
53755,
53901,
},
["眩晕免疫"] = {
53757,
},
["石血合剂"] = {
53758,
53902,
},
["无尽怒气合剂"] = {
53760,
53903,
},
["坚不可摧"] = {
53762,
299189,
331036,
457468,
},
["打开暗影传送门"] = {
53765,
200603,
},
["Haunted"] = {
53768,
},
["Scourge Haunt Visual"] = {
53770,
},
["转化：永恒生命到永恒暗影"] = {
53771,
},
["Scourge Haunt Visual, Face Player and give GUID"] = {
53772,
},
["转化：永恒生命到永恒火焰"] = {
53773,
},
["转化：永恒火焰到永恒之水"] = {
53774,
},
["转化：永恒火焰到永恒生命"] = {
53775,
},
["转化：永恒空气到永恒之水"] = {
53776,
},
["转化：永恒空气到永恒之土"] = {
53777,
},
["转化：永恒暗影到永恒之土"] = {
53779,
},
["转化：永恒暗影到永恒生命"] = {
53780,
},
["转化：永恒之土到永恒空气"] = {
53781,
},
["转化：永恒之土到永恒暗影"] = {
53782,
},
["转化：永恒之水到永恒空气"] = {
53783,
},
["转化：永恒之水到永恒火焰"] = {
53784,
},
["Force player to Summon Scourge Haunt"] = {
53786,
},
["药水反胃"] = {
53787,
96329,
},
["Drake Flag Visual"] = {
53797,
},
["亚口鱼油"] = {
53805,
53806,
53808,
53812,
},
["Injured Oracle Quest Ready"] = {
53807,
},
["戴上迷惑项圈"] = {
53810,
},
["Forcecast Summon Shaman"] = {
53815,
},
["传授：黑锋之门"] = {
53821,
58351,
317557,
},
["跳到圣光之愿"] = {
53823,
},
["Trigger Response"] = {
53829,
},
["朴素血玉石"] = {
53830,
},
["朴素血石"] = {
53831,
},
["精致血石"] = {
53832,
},
["符文治疗药水"] = {
53836,
},
["符文法力药水"] = {
53837,
},
["复苏治疗药水"] = {
53838,
},
["冰冷法力药水"] = {
53839,
},
["极效敏捷药剂"] = {
53840,
},
["法术能量药剂"] = {
53842,
},
["诡秘太阳水晶"] = {
53843,
},
["闪光血石"] = {
53844,
},
["圆润太阳水晶"] = {
53845,
},
["闪耀血石"] = {
53852,
},
["刚硬玉髓石"] = {
53854,
},
["迅捷太阳水晶"] = {
53856,
},
["秘法太阳水晶"] = {
53857,
},
["统御暗影水晶"] = {
53859,
},
["狡诈暗影水晶"] = {
53860,
},
["反光暗影水晶"] = {
53861,
},
["神秘暗影水晶"] = {
53865,
},
["防御者的暗影水晶"] = {
53869,
},
["裂纹黑玉"] = {
53870,
},
["守护者的暗影水晶"] = {
53871,
},
["铭文茶晶石"] = {
53872,
},
["蚀刻暗影水晶"] = {
53873,
},
["勇士的茶晶石"] = {
53874,
},
["灿烂茶晶石"] = {
53875,
},
["凶猛茶晶石"] = {
53876,
},
["致命茶晶石"] = {
53877,
},
["透明茶晶石"] = {
53879,
},
["轻巧茶晶石"] = {
53880,
},
["高能茶晶石"] = {
53882,
},
["隐秘暗影水晶"] = {
53883,
},
["肆意茶晶石"] = {
53884,
},
["鲁莽茶晶石"] = {
53885,
},
["坚韧茶晶石"] = {
53891,
},
["精确暗影水晶"] = {
53892,
},
["坚毅茶晶石"] = {
53893,
},
["永恒暗影水晶"] = {
53894,
},
["噩梦药水"] = {
53900,
},
["强效活力药水"] = {
53904,
},
["不灭药水"] = {
53905,
},
["自然防护"] = {
53914,
},
["暗影防护"] = {
53915,
},
["轻盈黑玉"] = {
53917,
},
["华丽黑玉"] = {
53918,
},
["稳固黑玉"] = {
53919,
},
["坚强黑玉"] = {
53920,
},
["纯净暗影水晶"] = {
53921,
},
["迷雾黑玉"] = {
53922,
},
["闪电黑玉"] = {
53923,
},
["混沌黑玉"] = {
53924,
},
["活跃黑玉"] = {
53925,
},
["辐光黑玉"] = {
53932,
},
["破碎黑玉"] = {
53933,
},
["致密玉髓石"] = {
53934,
},
["极效奥术防护药水"] = {
53936,
},
["极效冰霜防护药水"] = {
53937,
},
["极效暗影防护药水"] = {
53938,
},
["极效火焰防护药水"] = {
53939,
},
["火花玉髓石"] = {
53941,
},
["极效自然防护药水"] = {
53942,
},
["风暴玉髓石"] = {
53943,
},
["精致血玉石"] = {
53945,
},
["闪耀血玉石"] = {
53946,
},
["诡秘秋色石"] = {
53948,
},
["闪光血玉石"] = {
53949,
},
["精准血玉石"] = {
53951,
},
["致密天蓝石"] = {
53952,
},
["火花天蓝石"] = {
53954,
},
["风暴天蓝石"] = {
53955,
},
["圆润秋色石"] = {
53957,
},
["刚硬天蓝石"] = {
53958,
},
["秘法秋色石"] = {
53960,
},
["迅捷秋色石"] = {
53961,
},
["统御曙光欧泊"] = {
53962,
},
["狡诈曙光欧泊"] = {
53963,
},
["永恒曙光欧泊"] = {
53965,
},
["纯净曙光欧泊"] = {
53966,
},
["神秘曙光欧泊"] = {
53968,
},
["防御者的曙光欧泊"] = {
53972,
},
["守护者的曙光欧泊"] = {
53974,
},
["铭文帝黄晶"] = {
53975,
},
["蚀刻曙光欧泊"] = {
53976,
},
["勇士的帝黄晶"] = {
53977,
},
["灿烂帝黄晶"] = {
53978,
},
["致命帝黄晶"] = {
53979,
53988,
},
["反光曙光欧泊"] = {
53980,
},
["透明帝黄晶"] = {
53981,
},
["高能帝黄晶"] = {
53984,
},
["隐秘曙光欧泊"] = {
53985,
},
["肆意帝黄晶"] = {
53986,
},
["鲁莽帝黄晶"] = {
53987,
},
["轻巧帝黄晶"] = {
53991,
},
["坚韧帝黄晶"] = {
53993,
},
["精确曙光欧泊"] = {
53994,
},
["裂纹森林翡翠"] = {
53996,
},
["轻盈森林翡翠"] = {
53997,
},
["华丽森林翡翠"] = {
53998,
},
["稳固森林翡翠"] = {
54000,
},
["坚强森林翡翠"] = {
54001,
},
["迷雾森林翡翠"] = {
54003,
},
["混沌森林翡翠"] = {
54005,
},
["闪电森林翡翠"] = {
54009,
},
["活跃森林翡翠"] = {
54011,
},
["辐光森林翡翠"] = {
54012,
},
["破碎森林翡翠"] = {
54014,
},
["Set Oracle Faction Honored"] = {
54015,
},
["Forcecast Set Oracle Honored"] = {
54016,
},
["精准血石"] = {
54017,
},
["凶猛帝黄晶"] = {
54019,
},
["转化：永恒之能"] = {
54020,
},
["坚毅帝黄晶"] = {
54023,
},
["Ebon Hold Spirit Healer Res"] = {
54027,
},
["非法入侵！"] = {
54028,
54029,
63986,
63987,
63990,
63991,
135891,
},
["驱逐天灾鬼魅"] = {
54035,
},
["投掷闹鬼的纪念品"] = {
54039,
},
["[PH] Dalaran Lamp Lighter"] = {
54040,
},
["移除闹鬼的纪念品"] = {
54041,
},
["点灯"] = {
54047,
},
["暗影撕咬"] = {
54049,
138750,
169883,
230237,
230238,
270599,
278732,
285239,
287974,
313929,
360861,
360874,
1217881,
1231356,
1231366,
1293101,
1296896,
},
["Locate Mistwhisper Quest Complete"] = {
54056,
},
["Locate Mosswalker Quest Complete"] = {
54057,
},
["You're a ...! (Effects4)"] = {
54059,
},
["Test - Get Attack Power"] = {
54060,
},
["怪物杀手的符记"] = {
54063,
},
["Forcecast Remove Retainer Items"] = {
54068,
},
["Monster Slayer's Symbol Return"] = {
54070,
},
["怪物杀手匕首"] = {
54071,
},
["Knockback Ball Passive"] = {
54072,
54075,
54077,
54078,
54079,
54080,
},
["Taxi to Stars' Rest Validate"] = {
54076,
},
["怪物杀手的圣水"] = {
54086,
},
["投掷荒芜水晶"] = {
54087,
},
["掉落伪装"] = {
54089,
},
["要你命3000"] = {
54092,
},
["蓝龙宝宝的朋友"] = {
54101,
},
["召唤灵体之球"] = {
54102,
54137,
54138,
61337,
61338,
61339,
},
["凋零之雾"] = {
54104,
54105,
},
["召唤蓝龙宝宝"] = {
54106,
},
["Dalaran Alliance Guard Teleport Call"] = {
54108,
},
["Summon Target Visual"] = {
54111,
},
["Get the Key: Vaelen's Chains - Left Hand"] = {
54112,
},
["凤凰之心"] = {
54114,
55709,
},
["荒芜水晶爆炸"] = {
54115,
},
["法力值偏低"] = {
54116,
},
["死灵毒药"] = {
54121,
},
["毒药震击"] = {
54122,
},
["Dalaran Alliance Guard Teleport Trap"] = {
54126,
},
["Dalaran Horde Guard Teleport Call"] = {
54128,
},
["Dalaran Horde Guard Teleport Trap"] = {
54129,
},
["Image of Arthas Visual Effect"] = {
54134,
},
["强力打击"] = {
54135,
55567,
58612,
326293,
420792,
420793,
},
["疫血灌注"] = {
54136,
},
["Power Ball Visual"] = {
54139,
54141,
},
["席瓦拉变形"] = {
54140,
54205,
},
["阿尔萨斯变形席瓦拉"] = {
54142,
},
["Westfall Brigade Scout Size"] = {
54144,
},
["You're a ...! (Effects5)"] = {
54145,
},
["You're a ...! (Effects6)"] = {
54147,
},
["击打"] = {
54156,
54157,
56746,
102647,
111189,
111190,
111191,
111192,
111193,
111223,
111228,
111229,
111230,
219416,
265410,
274092,
346942,
354663,
360918,
383710,
434512,
441388,
1218426,
},
["You're a ...! (Effects7)"] = {
54162,
},
["造物者的庇护"] = {
54166,
},
["Drag Mine Cart Check"] = {
54173,
},
["瑟匹克的热情"] = {
54176,
54177,
},
["格利基克的坚韧"] = {
54178,
54179,
},
["An End to the Suffering: Quest Completion Script"] = {
54182,
},
["An End to the Suffering: Quest Complete"] = {
54183,
},
["利爪猛击"] = {
54185,
219190,
431640,
460057,
},
["发条战士"] = {
54187,
},
["Lifeblood Dummy"] = {
54190,
},
["源血虹吸"] = {
54191,
},
["寒冷天气飞行"] = {
54197,
54198,
227026,
},
["噩梦的弱点"] = {
54199,
},
["奥术弹雨"] = {
54202,
59483,
452438,
},
["Power Ball Damage Trigger"] = {
54207,
59476,
},
["投掷传送门水晶"] = {
54209,
},
["纯净魔精合剂"] = {
54212,
54213,
},
["Lich King Facing"] = {
54215,
},
["极效力量药剂"] = {
54218,
},
["奥术导能"] = {
54219,
110495,
},
["防护药剂"] = {
54220,
},
["速度药水"] = {
54221,
},
["狂野魔法药水"] = {
54222,
},
["炼金发现"] = {
54225,
},
["水之冲击"] = {
54237,
59520,
77571,
148111,
172186,
195378,
241509,
267969,
270811,
299747,
307732,
388944,
389401,
400078,
414038,
443596,
449709,
450908,
},
["Duel Aura Check 01"] = {
54238,
},
["冰爪"] = {
54240,
60915,
},
["足够"] = {
54245,
},
["达库鲁之死"] = {
54248,
},
["熔岩灼烧"] = {
54249,
54251,
59470,
59594,
144383,
145403,
175294,
},
["达库鲁的颅骨飞弹"] = {
54250,
},
["Spawn Drakuru's Skull"] = {
54253,
},
["水球"] = {
54258,
54260,
54264,
54265,
54266,
54267,
54268,
171102,
171106,
172182,
195595,
209929,
209931,
209935,
209937,
209938,
209939,
209998,
225183,
228975,
228977,
240478,
247041,
257968,
258050,
470371,
470372,
1293208,
1293209,
1297596,
},
["泼溅"] = {
54259,
59516,
78542,
141357,
180070,
180136,
180137,
180138,
180215,
180216,
180217,
181091,
181092,
181093,
181202,
181203,
181204,
185692,
185693,
185694,
185695,
190021,
190022,
207667,
297975,
297976,
297985,
297986,
298238,
298240,
298958,
335674,
},
["蓝光辐射"] = {
54262,
},
["Argent Tome Book Spawn"] = {
54270,
},
["死亡之握冷却减少"] = {
54271,
},
["Increase Spell Dam Undead 100"] = {
54288,
},
["Undead Slayer 170"] = {
54289,
},
["蛛网射击"] = {
54290,
59362,
86834,
99847,
248552,
},
["WotLK Prologue Dual-plagued Brain Summon Aura"] = {
54295,
},
["召唤银色骑士"] = {
54296,
54307,
54308,
},
["WotLK Prologue Dual-plagued Brain, Summon"] = {
54298,
},
["WotLK Prologue Dual-plagued Brain Speech"] = {
54299,
},
["召唤雌性战熊"] = {
54301,
56345,
},
["Argent Knight Despawn Control Aura"] = {
54302,
},
["Force Player Stance"] = {
54304,
},
["浓烟之叶"] = {
54305,
},
["保护水泡"] = {
54306,
},
["黑暗印记"] = {
54309,
54310,
59352,
59353,
239739,
239742,
239819,
239824,
239825,
239828,
240398,
256915,
341900,
341903,
},
["墓穴甲虫群"] = {
54313,
54317,
},
["Cosmetic Chains"] = {
54319,
54321,
54324,
54327,
54328,
54549,
68341,
88964,
103875,
103876,
103877,
111350,
141693,
141694,
141712,
147363,
214055,
214056,
230352,
303684,
372544,
372546,
},
["Unarmed Attack Visual"] = {
54325,
},
["银色黎明战旗"] = {
54329,
54471,
},
["Ride TEST Skater"] = {
54335,
},
["Zuramat Add"] = {
54341,
54351,
},
["Zuramat Add 2"] = {
54342,
54358,
59747,
},
["虚空位移"] = {
54343,
},
["枯萎打击"] = {
54345,
182145,
},
["Cosmetic 1h Attack"] = {
54350,
},
["S型火枪"] = {
54353,
},
["爆炸诱饵"] = {
54359,
56463,
},
["远程引爆器"] = {
54360,
157267,
1296191,
},
["虚空转移"] = {
54361,
59743,
108968,
118594,
134977,
155524,
157036,
157037,
201382,
207714,
207716,
208438,
278998,
302884,
309492,
309493,
316662,
},
["黏液喷溅"] = {
54364,
448224,
},
["召唤虚空斥候"] = {
54369,
58650,
},
["Sybil Force Reaction"] = {
54376,
},
["Grizzly Hills - Pit Fighting Spectator - Say"] = {
54377,
},
["Copy of Shoot"] = {
54380,
},
["发射炮弹"] = {
54383,
},
["中距离射击"] = {
54384,
},
["达穆克的警惕"] = {
54386,
},
["Level 1 Optic Link"] = {
54393,
},
["Level 2 Optic Link"] = {
54394,
},
["Level 3 Optic Link"] = {
54395,
},
["旋光链接"] = {
54396,
84298,
},
["泰莱尔之舞"] = {
54398,
},
["水墙"] = {
54400,
301109,
301802,
396743,
},
["地雷击退"] = {
54402,
69725,
},
["天灾石"] = {
54403,
413285,
},
["练习用箭"] = {
54405,
},
["箭术假人"] = {
54407,
},
["From Their Corpses, Rise!: Summon Corrupted Scarlet Onslaught"] = {
54415,
},
["痛苦射线"] = {
54416,
54438,
59523,
59525,
402187,
402191,
402207,
402219,
402253,
402260,
402299,
406303,
406550,
407068,
407069,
407150,
407218,
409256,
411925,
},
["受难射线"] = {
54417,
54442,
59524,
},
["Argent Tome Bunny Spawn"] = {
54418,
},
["银色智慧"] = {
54419,
},
["递交狮鹫"] = {
54420,
},
["雷铸光波"] = {
54430,
},
["Sparksocket AA: Aggro Check"] = {
54432,
},
["敌对空域"] = {
54433,
406608,
},
["Sparksocket AA: Periodic Aura"] = {
54434,
},
["Random Circumference Point Feather Brown"] = {
54455,
},
["Random Circumference Point Feather Red"] = {
54456,
},
["Random Circumference Point Feather Blue"] = {
54457,
},
["布伦希尔达伪装"] = {
54461,
},
["恐怖嚎叫"] = {
54462,
75355,
81119,
81680,
82608,
83366,
84813,
123788,
123792,
146002,
217049,
241772,
242724,
282690,
303543,
357123,
403584,
452440,
452441,
452442,
},
["技师的射线"] = {
54464,
},
["白骨护甲"] = {
54467,
59386,
176691,
202068,
218992,
235311,
320657,
322743,
329366,
345044,
1305761,
},
["西莱图斯之血"] = {
54482,
},
["西莱图斯的活力"] = {
54483,
},
["召唤达卡莱毒蛇"] = {
54484,
},
["Magnetic Pull Alt"] = {
54485,
},
["跳跃攻击"] = {
54487,
56113,
61227,
64953,
84815,
164889,
172603,
172604,
172616,
373638,
},
["银色之耀"] = {
54492,
},
["药剂喷射器"] = {
54495,
},
["召唤药剂喷射器"] = {
54496,
},
["Quest Invisibility 1"] = {
54500,
57744,
65050,
84346,
84762,
171514,
},
["See Quest Invisibility 1"] = {
54502,
57745,
65051,
226041,
},
["Quest Invisibility 2"] = {
54503,
65052,
},
["See Quest Invisibility 2"] = {
54504,
65053,
},
["疫病"] = {
54505,
277234,
316278,
316279,
327093,
},
["疫病之盾"] = {
54512,
},
["召唤始祖龙坐骑"] = {
54513,
},
["霜刺"] = {
54514,
54515,
},
["Loken Sit"] = {
54519,
},
["黑暗遮蔽"] = {
54524,
54525,
59745,
59746,
220110,
220111,
220112,
220113,
227635,
275007,
307512,
330466,
330467,
339128,
357419,
442169,
},
["折磨"] = {
54526,
136885,
142934,
142942,
142983,
169900,
183349,
185245,
186454,
187553,
189963,
196778,
202615,
202634,
202635,
206470,
206472,
206483,
206485,
208109,
213527,
213528,
226269,
233103,
233104,
234406,
235020,
236548,
241858,
249155,
249156,
263037,
267427,
267430,
272890,
280943,
305907,
305912,
305916,
306197,
306208,
311332,
311368,
311369,
311383,
314026,
314075,
319566,
321048,
325121,
329305,
334282,
344908,
344911,
349873,
349893,
349974,
349976,
349977,
350071,
350072,
350073,
350217,
351194,
351580,
351581,
351582,
351583,
352158,
352209,
352631,
352655,
353023,
353087,
353800,
354488,
355909,
356571,
356573,
356576,
356599,
356605,
356695,
358435,
358452,
358524,
362401,
362415,
363710,
363724,
365182,
365183,
365184,
365185,
365436,
370071,
450094,
1245521,
1245522,
1245570,
1245574,
1245576,
},
["改进型地雷"] = {
54536,
},
["地雷警告"] = {
54538,
},
["投掷冰石"] = {
54539,
},
["打开血色先锋军宝箱"] = {
54544,
},
["召唤雷铸袭击者"] = {
54547,
},
["Vrykul Bowshot"] = {
54548,
},
["钴质三角盾"] = {
54550,
},
["淬火萨隆邪铁腰带"] = {
54551,
},
["淬火萨隆邪铁战靴"] = {
54552,
},
["淬火萨隆邪铁胸铠"] = {
54553,
},
["淬火萨隆邪铁腿铠"] = {
54554,
},
["淬火萨隆邪铁头盔"] = {
54555,
},
["淬火萨隆邪铁护肩"] = {
54556,
},
["萨隆邪铁防御者"] = {
54557,
},
["Vrykul Bowshot Periodic Trigger"] = {
54558,
},
["Self-Immolation and Knockdown (Short)"] = {
54561,
},
["晦气"] = {
54565,
},
["前往死亡裂口"] = {
54567,
54568,
},
["姿态检查"] = {
54569,
54570,
54571,
},
["Teach Summon Miniwing"] = {
54573,
},
["飞往黑锋要塞"] = {
54574,
},
["前往黑锋要塞"] = {
54575,
},
["Forceitem U.D.E.D."] = {
54576,
},
["投掷D16限时炸弹"] = {
54577,
},
["Death Coil Cosmetic"] = {
54578,
},
["凝固"] = {
54580,
143538,
143540,
310405,
},
["Mammoth Explosion Spell Spawner"] = {
54581,
},
["血浆"] = {
54582,
54583,
},
["不稳定的炸药"] = {
54584,
425997,
425998,
425999,
},
["Runeforging Credit"] = {
54586,
},
["Lurker Spawn Trigger"] = {
54587,
},
["翔龙猛袭"] = {
54593,
54594,
106823,
128409,
398253,
},
["形态检查"] = {
54595,
54596,
54597,
54598,
54599,
54600,
},
["Chained Peasant (LH)"] = {
54602,
},
["蛇之敏捷"] = {
54603,
},
["脑栓：传送到加基森"] = {
54605,
},
["奎丝鲁恩的气息"] = {
54606,
},
["Chained Peasant (RH)"] = {
54610,
},
["Teach Summon Jubling"] = {
54611,
},
["Chained Peasant (Chest)"] = {
54612,
},
["Chained Peasant (Breath)"] = {
54613,
},
["蒸汽动力拍卖师"] = {
54614,
},
["WotLK - Pick up Victim"] = {
54618,
},
["Teach Summon Sprite Darter"] = {
54619,
},
["Teleport Crystal: Teleport to Dalaran AICast Script"] = {
54620,
},
["弹射座椅"] = {
54621,
133037,
169031,
},
["WotLK - Get Picked Up"] = {
54622,
},
["Quest - Mammoth Explosion Summon Object"] = {
54623,
54627,
54628,
},
["WotLK - Pick Me Up!"] = {
54624,
},
["召唤猛犸肉"] = {
54625,
57444,
},
["毒药之瓶"] = {
54626,
456445,
464062,
},
["Teach Summon Worg Pup"] = {
54631,
},
["冰寒之爪"] = {
54632,
198364,
198365,
},
["Teach Summon Smolderweb Hatchling"] = {
54634,
},
["Phase Shift: Garm Assault"] = {
54635,
},
["Vrykul Random Shot"] = {
54645,
},
["灵魂灼烧"] = {
54647,
54651,
189532,
189946,
1258502,
1258503,
},
["WotLK - Frost Wyrm - Find Victim"] = {
54656,
},
["虚体形态"] = {
54657,
158943,
167012,
206566,
398205,
},
["WotLK - Frost Wyrm - Drop Victim"] = {
54660,
},
["碾压牺牲"] = {
54662,
},
["Vrykul Bowshot Missed"] = {
54664,
},
["工程炸药"] = {
54666,
73457,
82867,
271437,
},
["工程...炸药"] = {
54667,
},
["打开灵魂牢笼"] = {
54669,
341819,
},
["Transporter Spawn"] = {
54674,
},
["Teach Summon Prairie Chicken"] = {
54677,
},
["野蛮之力"] = {
54678,
179141,
1261046,
1261148,
},
["WotLK - Frost Wyrm - Get Dropped"] = {
54679,
},
["巨兽撕咬"] = {
54680,
125096,
269349,
},
["Rocket Splat"] = {
54685,
},
["WotLK - Frost Wyrm - Frost Blast"] = {
54686,
},
["Cold Feet"] = {
54687,
},
["Teach Summon Wolpertinger"] = {
54688,
},
["冰霜风暴吐息"] = {
54689,
92380,
95725,
},
["Cosmetic - Immolation (Whole Body) 6 Sec"] = {
54690,
},
["WotLK - Frost Wyrm - Frost Blast Timer"] = {
54691,
},
["Vrykul Bowshot Missed Visual"] = {
54692,
},
["Garm Attacker Kill Credit"] = {
54693,
},
["Dummy Effect"] = {
54694,
139965,
},
["Item - Death Knight's Anguish Base"] = {
54695,
},
["破坏之痛"] = {
54696,
},
["渗血的伤口"] = {
54697,
388963,
},
["WotLK - Frost Wyrm - Shoot Wurm"] = {
54698,
},
["传送到阿彻鲁斯之心"] = {
54699,
54700,
54742,
54744,
},
["WotLK - Frost Wyrm - Shoot Wurm Timer"] = {
54702,
},
["追踪机械"] = {
54705,
229533,
},
["Sonic Awareness (DND)"] = {
54707,
},
["随身邮箱"] = {
54710,
56472,
},
["废物贩卖机器人"] = {
54711,
},
["钴制炸弹"] = {
54712,
},
["WotLK - Frost Wyrm - Shoot Wurm, Find Loc"] = {
54713,
},
["Snow Storm State"] = {
54717,
},
["WotLK - Frost Wyrm - Shoot Wurm Anim"] = {
54720,
},
["石肤"] = {
54722,
1271543,
},
["传送到命令大厅"] = {
54724,
54725,
54745,
54746,
},
["黑锋骸骨狮鹫"] = {
54726,
54727,
54729,
},
["WotLK - Frost Wyrm - Shoot Wurm, find Shooters"] = {
54728,
},
["电磁脉冲发生器"] = {
54736,
},
["Trigger Dust Cloud Impact"] = {
54737,
},
["光明之星"] = {
54738,
394667,
},
["圣光之星"] = {
54739,
},
["Dust Cloud Impact (Bigger)"] = {
54740,
},
["愈合雕文"] = {
54743,
},
["电荷释放"] = {
54751,
},
["WotLK - Frost Wyrm - Shoot Wurm, find Shooters Timer"] = {
54752,
},
["白色北极熊坐骑"] = {
54753,
},
["愤怒雕文"] = {
54756,
},
["毒刺蜂"] = {
54761,
},
["召唤冰牙"] = {
54768,
},
["黏液爆炸"] = {
54769,
},
["骨锯"] = {
54770,
54771,
163607,
163608,
233441,
233444,
234550,
248741,
335009,
345105,
345172,
345175,
},
["Electromagnetic Pulse (DND)"] = {
54773,
},
["放弃载具"] = {
54775,
218832,
250663,
252301,
253317,
254375,
264313,
266208,
267445,
270238,
270369,
305390,
319374,
1213659,
},
["疫病喷溅"] = {
54780,
56538,
313176,
},
["Force Reaction Frost Vrykul"] = {
54784,
},
["Icefang Begin Pathing"] = {
54788,
},
["腰带炸弹"] = {
54793,
},
["巫毒之焰"] = {
54795,
},
["FLAMING Arrow Triggered Effect"] = {
54798,
},
["Frost Giant Kill Credit (Thru Vehicle)"] = {
54799,
},
["Frostworg Kill Credit (Thru Vehicle)"] = {
54804,
},
["Arcane Power Trigger"] = {
54806,
},
["声波护盾"] = {
54808,
125001,
},
["割裂雕文"] = {
54818,
},
["被魔精浸湿"] = {
54819,
59461,
},
["Frost Giant Kill Credit 01"] = {
54822,
},
["Frostworg Kill Credit 01"] = {
54823,
},
["月火术雕文"] = {
54829,
},
["药剂师诅咒"] = {
54835,
341873,
},
["药剂师的怒火"] = {
54836,
341874,
},
["Shartuul Kill Credit"] = {
54837,
},
["净化之魂"] = {
54838,
54839,
196166,
323436,
450805,
450820,
450867,
},
["电容器"] = {
54841,
},
["雷霆充电"] = {
54842,
},
["X光眼镜"] = {
54844,
},
["星火术雕文"] = {
54845,
},
["魔精箭雨"] = {
54847,
54849,
59452,
59453,
},
["显形召唤"] = {
54851,
},
["氮气推进器"] = {
54861,
55004,
55016,
133022,
142568,
},
["召唤瘟疫构造体"] = {
54862,
},
["虎鲸印记"] = {
54872,
},
["Create Key to Searing Gorge"] = {
54880,
},
["Create Key to the Arcatraz"] = {
54881,
},
["Create Shadowforge Key"] = {
54882,
},
["Create Skeleton Key"] = {
54883,
},
["Create Shattered Halls Key"] = {
54884,
},
["Create The Master's Key"] = {
54885,
},
["Create Jump-a-tron 4000 Key"] = {
54886,
},
["Create They Eye of Haramad"] = {
54887,
},
["元素刷新效果"] = {
54888,
},
["引爆不稳定的炸药"] = {
54892,
},
["Frost Giant Kill Credit (on Self)"] = {
54893,
},
["冰冷禁锢"] = {
54894,
55045,
},
["Frostworg Kill Credit (on Self)"] = {
54896,
},
["Flying (DND)"] = {
54898,
112884,
},
["Knockback 15"] = {
54899,
91593,
},
["导弹"] = {
54900,
54901,
183426,
},
["ZX-5103动力装甲"] = {
54903,
},
["Proto-Drake Ejection"] = {
54906,
},
["乘坐冰牙"] = {
54908,
},
["WotLK - Frost Wyrm - Slow following Wyrm"] = {
54914,
},
["WotLK - Frost Wyrm - Slow following Wyrm Timer"] = {
54915,
},
["尖刺钴质头盔"] = {
54917,
},
["尖刺钴质战靴"] = {
54918,
},
["空跃"] = {
54932,
},
["海德尼尔鱼叉"] = {
54933,
},
["尖刺钴质护肩"] = {
54941,
},
["Cosmetic Orange Cloud"] = {
54942,
},
["尖刺钴质胸甲"] = {
54944,
},
["尖刺钴质护手"] = {
54945,
},
["尖刺钴质腰带"] = {
54946,
},
["尖刺钴质腿铠"] = {
54947,
},
["尖刺钴质护腕"] = {
54948,
},
["犄角钴质头盔"] = {
54949,
},
["迅捷之翼"] = {
54950,
268857,
268873,
296128,
},
["烤肉钉"] = {
54951,
},
["激活始祖幼龙"] = {
54952,
},
["穿刺冲锋"] = {
54956,
54958,
59827,
},
["WotLK - Frost Wyrm - Drop Victim, Damage"] = {
54960,
},
["Rocket"] = {
54961,
},
["传送器能量晶格"] = {
54963,
},
["召唤并乘坐冰霜猎犬"] = {
54964,
},
["博尔颂的烈焰符文"] = {
54965,
54966,
59617,
59618,
},
["WotLK City Attacks Ice Block"] = {
54967,
},
["神圣之焰"] = {
54968,
278655,
279434,
},
["召唤蟒蛇"] = {
54969,
270430,
},
["Create Arathor Battle Tabard"] = {
54971,
},
["Create Battle Tabard of the Defilers"] = {
54973,
},
["Create Blood Knight Tabard"] = {
54974,
},
["Create Tabard of the Argent Dawn"] = {
54975,
},
["Create Tabard of the Hand"] = {
54976,
},
["Create Green Trophy Tabard of the Illidari"] = {
54977,
},
["强化钴质护肩"] = {
54978,
},
["强化钴质头盔"] = {
54979,
},
["强化钴质腿铠"] = {
54980,
},
["强化钴质胸甲"] = {
54981,
},
["Create Purple Trophy Tabard of the Illidari"] = {
54982,
},
["Heart Beam Visual"] = {
54988,
},
["天灾之链"] = {
54990,
55009,
},
["面对我"] = {
54991,
350231,
350559,
350560,
458214,
},
["Shartuul Kill Credit Script Effect"] = {
54992,
},
["Frosthound Periodic"] = {
54993,
},
["召唤雷铸追击者"] = {
54994,
},
["美味烤野猪"] = {
54995,
},
["地面速冻"] = {
54996,
},
["冬季套装"] = {
55000,
},
["高弹力衬垫"] = {
55002,
},
["美酒节套装"] = {
55005,
},
["Create Tabard of the Achiever"] = {
55006,
},
["Create Tabard of the Protector"] = {
55008,
},
["衰老热疫"] = {
55011,
},
["洛莉拉的契约"] = {
55012,
72914,
},
["萨隆邪铁保护者"] = {
55013,
},
["萨隆邪铁壁垒"] = {
55014,
},
["淬火萨隆邪铁护手"] = {
55015,
},
["淬火萨隆邪铁护腕"] = {
55017,
},
["音速意识"] = {
55018,
},
["音速之盾"] = {
55019,
},
["Piss off Enemy"] = {
55025,
},
["Frosthound Boss Emote"] = {
55026,
},
["Piss off Enemy Timer"] = {
55027,
},
["召唤被释放的始祖幼龙"] = {
55028,
},
["骑乘被释放的始祖幼龙"] = {
55029,
},
["Hyldsmeet Proto-Drake No Rider"] = {
55032,
},
["Despawn Hyldsmeet Proto-Drake"] = {
55033,
},
["灭火器"] = {
55035,
55037,
80209,
471345,
},
["Frosthound Boss Emote 2"] = {
55036,
},
["联络布莱恩"] = {
55038,
61122,
},
["侏儒闪电发生器"] = {
55039,
55069,
56469,
},
["Despawn Hyldsmeet Proto-Drake Master"] = {
55042,
},
["Hyldsmeet Proto-Drake No Rider Master"] = {
55043,
},
["冰冷的心：寒冰碎片冲击"] = {
55047,
},
["解救布伦希尔达囚犯"] = {
55048,
},
["Crush Victim, NPC (DND)"] = {
55051,
},
["Varian Leap"] = {
55054,
55365,
55367,
},
["灿烂萨隆邪铁腿铠"] = {
55055,
},
["灿烂萨隆邪铁护手"] = {
55056,
},
["灿烂萨隆邪铁战靴"] = {
55057,
},
["灿烂萨隆邪铁胸甲"] = {
55058,
},
["Custom Walk"] = {
55059,
},
["仲裁者的审判"] = {
55063,
},
["Revenge for the Vargul: Summon Thane Illskar the Damned"] = {
55064,
},
["Toppling Tower"] = {
55065,
},
["小叽"] = {
55068,
61811,
},
["Shadow Cultist: Blue Smoke Beam"] = {
55070,
},
["烈焰喷吐"] = {
55071,
55072,
99996,
162904,
162905,
162911,
162912,
162925,
162939,
170452,
172574,
174791,
174792,
210859,
247573,
258216,
343002,
343003,
344726,
381602,
381605,
381606,
381607,
381862,
381864,
382299,
384494,
411157,
467519,
1250223,
1297026,
1305900,
1309548,
1317598,
},
["召唤被解救的布伦希尔达村民"] = {
55073,
},
["骑乘始祖龙"] = {
55074,
},
["Ping Proto-Drake"] = {
55075,
},
["太阳瞄准镜"] = {
55076,
56470,
},
["血之疫病"] = {
55078,
55264,
55322,
55973,
57601,
58840,
58844,
59984,
60950,
61111,
61601,
67722,
69911,
71923,
79901,
164327,
222466,
271140,
282129,
290539,
1235372,
},
["毒性新星"] = {
55081,
59842,
68989,
184380,
220267,
267273,
343038,
455892,
1254304,
1254305,
},
["解开镣铐"] = {
55083,
103878,
103879,
103880,
291851,
},
["趣味桶"] = {
55084,
55088,
},
["得救了！"] = {
55085,
},
["乘坐布莱恩的飞行器"] = {
55089,
56603,
290838,
},
["斯拉德兰之握"] = {
55093,
},
["冰霜疫病"] = {
55095,
67719,
67767,
69917,
195617,
195621,
283499,
292493,
314859,
1235371,
},
["魔精狂怒"] = {
55096,
55163,
},
["召唤幻影"] = {
55097,
55205,
150046,
150057,
150058,
411499,
},
["毒蛇裹体"] = {
55099,
55126,
55128,
},
["麻痹怒吼"] = {
55100,
},
["决断突刺"] = {
55102,
59444,
},
["决心之刺"] = {
55104,
},
["麻痹嚎叫"] = {
55106,
},
["辉煌坐骑"] = {
55115,
},
["Snake Wrap - Kill Snakes"] = {
55127,
},
["数据流"] = {
55134,
},
["觅心瞄准镜"] = {
55135,
56478,
},
["Begin Approach A"] = {
55137,
},
["Frost Blast Find Loc (DND)"] = {
55138,
},
["布伦希尔达村引射"] = {
55141,
},
["ProtoDrakeKill Credit"] = {
55143,
},
["Liberated Vrykul Kill Credit"] = {
55144,
},
["Liberated Kill Credit Script"] = {
55145,
},
["Dummy - LAB"] = {
55160,
55168,
},
["读取数据"] = {
55161,
},
["The Ocular: Transform"] = {
55162,
},
["迅捷幽灵狮鹫"] = {
55164,
1289395,
},
["组合圆盘碎片"] = {
55165,
},
["Periodic Proto-Landing A"] = {
55167,
},
["迅捷飞行小精灵"] = {
55173,
},
["钴质角斧"] = {
55174,
},
["野蛮钴质利剑"] = {
55177,
},
["萨隆邪铁刺刀"] = {
55179,
},
["萨隆邪铁剃刀"] = {
55181,
},
["萨隆邪铁狂暴轻锤"] = {
55182,
},
["锈蚀萨隆邪铁之刃"] = {
55183,
},
["锈蚀萨隆邪铁之剑"] = {
55184,
},
["萨隆邪铁碎灵锤"] = {
55185,
},
["征服胸铠"] = {
55186,
},
["征服腿铠"] = {
55187,
},
["充能的圆盘"] = {
55197,
},
["痛苦苍穹斗篷"] = {
55199,
},
["坚硬的钴质迅捷之刃"] = {
55200,
},
["钴质轻锤"] = {
55201,
},
["熔铸钴质大剑"] = {
55203,
},
["锯齿钴质战斧"] = {
55204,
},
["致命萨隆邪铁飞刀"] = {
55206,
},
["熔炼泰坦精钢"] = {
55208,
},
["熔炼泰坦神铁"] = {
55211,
},
["雪崩"] = {
55216,
69455,
74196,
74197,
101907,
164919,
164921,
164922,
164923,
165424,
207142,
207150,
219542,
219553,
219555,
219559,
219683,
219687,
219689,
219691,
237057,
237059,
237063,
237375,
237376,
257575,
257577,
257578,
258084,
258085,
258086,
258087,
285254,
287565,
287580,
287585,
288262,
288263,
288284,
288742,
375812,
375820,
375821,
386295,
419978,
419980,
419983,
419988,
420124,
},
["邪恶灵气"] = {
55222,
},
["解救怒爪"] = {
55223,
},
["档案员的扫描"] = {
55224,
},
["营救囚犯"] = {
55227,
353135,
},
["Periodic Proto-Landing B"] = {
55228,
},
["Begin Approach B"] = {
55229,
},
["Periodic Proto-Landing C"] = {
55230,
},
["Begin Approach C"] = {
55231,
},
["吸血鬼之血"] = {
55233,
},
["飞行转换"] = {
55238,
},
["巨大锁链"] = {
55240,
},
["Towering Chains ME"] = {
55241,
},
["Proto Drake Chain Channel"] = {
55244,
},
["Towering Horror Knockback, Self Stun"] = {
55251,
},
["废物贩卖机器人制造器"] = {
55252,
55254,
},
["Force Cast Initial Proto-Drake"] = {
55253,
},
["Increase Critical Healing Effect 3%"] = {
55256,
},
["Despawn Bunny"] = {
55257,
},
["鹰身人突进"] = {
55263,
},
["致命凝视"] = {
55269,
1268713,
},
["Siege Shell"] = {
55274,
},
["2% 最大法力值"] = {
55275,
},
["推进器"] = {
55279,
55286,
84880,
},
["缓慢燃烧"] = {
55280,
},
["Toy Plane Cable"] = {
55281,
},
["盾牌格挡值 +1%"] = {
55283,
},
["攻城锤"] = {
55284,
},
["自动杀死猎鹰"] = {
55287,
},
["It's All Fun and Games: The Ocular On Death"] = {
55288,
},
["It's All Fun and Games: The Ocular Kill Credit"] = {
55289,
},
["Hurl Ice Club"] = {
55290,
},
["Periodic Club Throw"] = {
55291,
},
["解散死亡军马"] = {
55294,
},
["棍棒打击"] = {
55295,
},
["报复腕甲"] = {
55298,
},
["正义手套"] = {
55300,
},
["畏惧护手"] = {
55301,
},
["命令头盔"] = {
55302,
139002,
139011,
139937,
139939,
139940,
139941,
140782,
},
["畏惧腿铠"] = {
55303,
},
["正义胫甲"] = {
55304,
},
["野蛮萨隆邪铁护腕"] = {
55305,
},
["野蛮萨隆邪铁肩铠"] = {
55306,
},
["野蛮萨隆邪铁腰带"] = {
55307,
},
["野蛮萨隆邪铁战靴"] = {
55308,
},
["野蛮萨隆邪铁护手"] = {
55309,
},
["野蛮萨隆邪铁腿铠"] = {
55310,
},
["野蛮萨隆邪铁外套"] = {
55311,
},
["野蛮萨隆邪铁颅盔"] = {
55312,
},
["贪噬"] = {
55316,
338050,
338078,
342741,
343276,
361923,
361935,
361943,
361951,
},
["野蛮横扫"] = {
55319,
55324,
56586,
1275810,
},
["解除犀牛"] = {
55325,
},
["法力值 +2%"] = {
55337,
},
["Invigorating Earthsiege Health Regen"] = {
55341,
},
["由物品获得的护甲值提高2%"] = {
55344,
},
["受到的法术伤害降低2%"] = {
55345,
},
["黑玉聚焦射线"] = {
55346,
56205,
},
["虹吸能量"] = {
55349,
55350,
57863,
57864,
71605,
71636,
79319,
186244,
186245,
218561,
218713,
218714,
218715,
218910,
299104,
299115,
360928,
368792,
368796,
376706,
376716,
376727,
389056,
389092,
389486,
389490,
454606,
1236189,
1236193,
1236215,
},
["Summon Lo'Gosh"] = {
55352,
},
["WotLK Prolgoue - Lo'Gosh Ghost Effect"] = {
55353,
},
["恐惧持续时间减少10%"] = {
55357,
},
["昏迷时间缩短10%"] = {
55358,
},
["制造黏稠的食尸鬼口水"] = {
55363,
},
["Create Ghoul Drool Cover"] = {
55364,
},
["沉默的持续时间缩短10%"] = {
55366,
},
["召唤斯特凡"] = {
55368,
},
["泰坦精钢毁灭者"] = {
55369,
},
["泰坦精钢碎骨锤"] = {
55370,
},
["泰坦精钢卫士"] = {
55371,
},
["尖刺泰坦精钢头盔"] = {
55372,
},
["淬火泰坦精钢头盔"] = {
55373,
},
["辉煌泰坦精钢头盔"] = {
55374,
},
["尖刺泰坦精钢战靴"] = {
55375,
},
["淬火泰坦精钢战靴"] = {
55376,
},
["辉煌泰坦精钢战靴"] = {
55377,
},
["诱捕/定身效果的持续时间缩短10%"] = {
55378,
},
["天焰迅捷"] = {
55379,
55380,
},
["召唤霜脉持斧者"] = {
55383,
56116,
},
["光辉之天焰钻石"] = {
55384,
},
["Summon Persistence Waypoint 00"] = {
55385,
},
["持久之天焰钻石"] = {
55386,
},
["遗忘之天焰钻石"] = {
55387,
},
["冷酷之天焰钻石"] = {
55388,
},
["混乱之天焰钻石"] = {
55389,
},
["毁灭之天焰钻石"] = {
55390,
},
["Summon Persistence Waypoint 01"] = {
55391,
},
["灰烬之天焰钻石"] = {
55392,
},
["神秘之天焰钻石"] = {
55393,
},
["迅捷之天焰钻石"] = {
55394,
},
["雷鸣之天焰钻石"] = {
55395,
},
["洞察之大地侵攻钻石"] = {
55396,
},
["鼓舞之大地侵攻钻石"] = {
55397,
},
["永恒之大地侵攻钻石"] = {
55398,
},
["强能之大地侵攻钻石"] = {
55399,
},
["残酷之大地侵攻钻石"] = {
55400,
},
["质朴之大地侵攻钻石"] = {
55401,
},
["稳固之大地侵攻钻石"] = {
55402,
},
["锋利之大地侵攻钻石"] = {
55403,
},
["充沛之大地侵攻钻石"] = {
55404,
},
["明亮之大地侵攻钻石"] = {
55405,
},
["Despawn Stefan"] = {
55406,
},
["复苏之天焰钻石"] = {
55407,
},
["Navarius CustomSpell01"] = {
55408,
},
["The Shadow Vault: Phase Shift II"] = {
55409,
},
["Clearquests"] = {
55410,
56518,
},
["Clearquest"] = {
55411,
55412,
55413,
},
["On Voltarus"] = {
55415,
},
["羽落术"] = {
55416,
177430,
217228,
230477,
245071,
335675,
378153,
1235339,
1246024,
},
["Kill Credit Aura"] = {
55418,
88271,
},
["瓦古疫病"] = {
55419,
},
["达拉然焰火"] = {
55420,
243501,
},
["盖米尔的投掷"] = {
55421,
},
["克罗米的低语"] = {
55423,
60499,
60507,
60508,
},
["被抓起"] = {
55424,
1270656,
},
["盖米尔的重击"] = {
55426,
55427,
},
["盖米尔的咆哮"] = {
55429,
},
["盖米尔的伙伴"] = {
55430,
},
["召唤盖米尔"] = {
55431,
},
["Kill Flowers"] = {
55432,
},
["召唤鲜花"] = {
55433,
130647,
221909,
},
["Zul'Drak Invisibility Master (NPC)"] = {
55434,
},
["Zul'Drak Invisibility Master (PC)"] = {
55435,
},
["Ride Frostbite Primer"] = {
55457,
},
["骑乘霜齿"] = {
55460,
},
["Dim Location Ping"] = {
55465,
},
["Dim Location Periodic"] = {
55466,
},
["Savage Hill Gnoll Ping"] = {
55468,
},
["Kill Credit Test"] = {
55469,
370263,
371939,
},
["紊乱打击"] = {
55470,
67237,
115545,
},
["跳！"] = {
55473,
97442,
97456,
137263,
365365,
365367,
365375,
366479,
367214,
367215,
1236831,
1238951,
1239382,
},
["Cosmetic - Sleep Zzz"] = {
55474,
66111,
84186,
110165,
145953,
171172,
172852,
178450,
222124,
246849,
246865,
257448,
266099,
302892,
308936,
323771,
327881,
330271,
367386,
425026,
425028,
425359,
},
["花朵成长"] = {
55475,
130648,
},
["Frostbite Boss Emote"] = {
55476,
},
["Frostbite Boss Emote 2"] = {
55477,
},
["Increased Spell Penetration 9"] = {
55478,
},
["强制服从"] = {
55479,
},
["洞穴崩塌"] = {
55486,
407708,
407734,
407735,
407738,
407739,
407776,
407777,
407897,
407899,
407900,
},
["冰霜喷吐"] = {
55510,
55511,
57833,
57834,
137733,
137734,
161895,
161896,
163404,
163407,
201493,
293055,
392482,
411159,
1262735,
1262739,
1277000,
},
["大地的召唤"] = {
55512,
60207,
89513,
172911,
175827,
175834,
178202,
299393,
},
["盖米尔的抓握"] = {
55516,
},
["食尸鬼碾压"] = {
55517,
55519,
},
["服从锁链"] = {
55520,
},
["放置炸药包"] = {
55522,
149743,
151591,
},
["Hurl Ice Club2"] = {
55524,
},
["炸毁盖米尔的牢笼之锁"] = {
55525,
},
["乘骑犀牛"] = {
55526,
},
["Rhino Ride Effect"] = {
55527,
},
["召唤土灵"] = {
55528,
465448,
465449,
466594,
466595,
},
["Gymer Lock Explosion"] = {
55529,
},
["机械路霸"] = {
55531,
58961,
59100,
60866,
433865,
433875,
},
["切割完美宝石"] = {
55534,
},
["霜纹投网"] = {
55536,
55898,
},
["治疗之风"] = {
55549,
195380,
195381,
373660,
382214,
387966,
450559,
450560,
1297696,
},
["裂纹小刀"] = {
55550,
},
["猛击地面"] = {
55563,
},
["全能提高15"] = {
55564,
},
["Increase Spell Power 15"] = {
55565,
55595,
},
["Summon Gymer (Force)"] = {
55568,
},
["瓦古爆炸"] = {
55569,
55571,
},
["布莱恩发出信号"] = {
55578,
},
["Trigger Brann Signal"] = {
55579,
},
["法力链接"] = {
55580,
55581,
55582,
},
["WotLK - Frost Wyrm - Shoot Wurm, Rifle"] = {
55586,
},
["Tuskarr Turtle Rider CustomSpell01"] = {
55587,
},
["WotLK - Frost Wyrm - Shoot Wurm, Find Loc, Rifle"] = {
55588,
},
["Brann: Force player to speak 1"] = {
55589,
},
["Brann: Force player to speak 2"] = {
55590,
},
["Freeze Anim"] = {
55591,
63354,
75038,
},
["清理"] = {
55592,
88143,
188754,
238407,
262271,
291565,
298819,
299311,
299462,
333830,
334976,
343513,
344584,
344585,
345354,
347752,
363040,
363177,
372531,
418032,
1240460,
1250159,
},
["死灵光环"] = {
55593,
199642,
201752,
201753,
214968,
228583,
},
["Increase Stamina 25"] = {
55596,
},
["净化魔法"] = {
55598,
},
["恶毒撕咬"] = {
55602,
59021,
82767,
},
["穿透打击"] = {
55603,
55605,
59022,
59023,
172361,
242376,
},
["死亡疫病"] = {
55604,
55645,
72864,
72865,
72867,
72879,
72929,
},
["Goblin Miner Escort Start"] = {
55611,
},
["Goblin Miner Quest Ready"] = {
55612,
},
["Goblin Miner Quest Complete"] = {
55616,
},
["魔精之波"] = {
55626,
58993,
},
["魔精泥浆"] = {
55627,
58994,
59451,
459168,
},
["第一中尉"] = {
55629,
},
["闪光魔线"] = {
55630,
56008,
},
["辉煌魔线"] = {
55631,
56009,
},
["碧蓝魔线"] = {
55632,
56010,
},
["石化之身"] = {
55633,
},
["天蓝魔线"] = {
55634,
56011,
},
["Gymer 50%"] = {
55639,
},
["回吐"] = {
55643,
134385,
},
["奔踏！"] = {
55644,
472741,
1258338,
},
["冰霜油膏"] = {
55647,
},
["Gymer 15%"] = {
55649,
},
["Dust Cloud Impact (Bigger) Loop"] = {
55653,
},
["永恒腰带扣"] = {
55655,
55656,
},
["Navarius Kill Credit"] = {
55660,
},
["Algar Kill Credit"] = {
55661,
},
["Thrym Kill Credit"] = {
55662,
},
["Cosmetic - Drunken Intoxication (Visual Only)"] = {
55664,
104186,
},
["僵滞尖啸"] = {
55676,
},
["Remove Collapsing Cave Aura"] = {
55693,
},
["地精传送器：K3"] = {
55695,
},
["Cosmetic - Sleep Zzz Breakable"] = {
55701,
78677,
96007,
106562,
120703,
131727,
133131,
140387,
159510,
159689,
185095,
261948,
265075,
273800,
281690,
371465,
381960,
382051,
432356,
1253974,
1301067,
1304131,
},
["眼镜蛇打击"] = {
55703,
59020,
61550,
},
["采集魔化土壤"] = {
55705,
},
["召唤远程控制飞机"] = {
55707,
},
["Storm Cloud Visual"] = {
55708,
},
["虚弱之心"] = {
55711,
},
["Summon Scripted Eagle"] = {
55712,
},
["撕裂大地"] = {
55715,
55800,
61897,
},
["Victorious Challenger Dummy"] = {
55716,
},
["Pet Toy - Pet Grooming Kit - Sparkle Hand (L)"] = {
55731,
},
["严寒射击"] = {
55735,
55736,
},
["Pet Toy - Pet Grooming Kit - Sparkle Hand (R)"] = {
55738,
},
["Pet Toy - Pet Grooming Kit - Sparkle Breath"] = {
55739,
},
["Fire Revenant Entrance"] = {
55745,
},
["银色怒火"] = {
55747,
55748,
},
["寒冷之击"] = {
55755,
55756,
},
["Earth Revenant Entrance"] = {
55759,
},
["Water Revenant Entrance"] = {
55760,
},
["Air Revenant Entrance"] = {
55761,
},
["奥里努克之跃"] = {
55762,
55930,
},
["海象人之击"] = {
55763,
384530,
},
["Cosmetic - Boulder State"] = {
55766,
},
["Earthen - Boulder Rush"] = {
55770,
},
["Earthen - Boulder Rush (Charge)"] = {
55771,
},
["Earthen - Boulder Rush (Knockback)"] = {
55772,
},
["Horde Control Phase Shift"] = {
55773,
60028,
295832,
},
["Alliance Control Phase Shift"] = {
55774,
60027,
295830,
},
["Clearquests Aura"] = {
55778,
55781,
56517,
},
["Clearquest Aura"] = {
55779,
55780,
},
["Phase Shift 1: Foote Steppes"] = {
55782,
},
["Phase Shift 2: Foote Steppes"] = {
55783,
},
["击败猛犸象"] = {
55785,
},
["传授"] = {
55787,
},
["陨落之龙"] = {
55788,
},
["完美宝石"] = {
55790,
},
["Falling Dragon Feign Death"] = {
55795,
},
["Get the Key: Vaelen's Chains - Right Hand"] = {
55796,
},
["土质药膏"] = {
55797,
},
["治疗结束"] = {
55804,
},
["土灵的协助"] = {
55808,
},
["Trigger Aid of the Earthen"] = {
55809,
},
["Boss Light Fire Portal State"] = {
55810,
},
["烈焰鱼叉"] = {
55812,
},
["伊克之噬"] = {
55813,
},
["伊克之秽"] = {
55814,
},
["伊克之跃"] = {
55815,
55837,
},
["伊克之狂暴"] = {
55816,
},
["伊克之渣"] = {
55817,
},
["Summon Iron Golem (Phase 1)"] = {
55819,
},
["守护者的处置"] = {
55820,
},
["强力践踏"] = {
55821,
55826,
71114,
122408,
139262,
164587,
175301,
206355,
216000,
216480,
227363,
227586,
228669,
228670,
253731,
277446,
282676,
286397,
288339,
288344,
298399,
306629,
322740,
355050,
373920,
373928,
382832,
434761,
449922,
454523,
455877,
1218117,
1236559,
1236560,
1242270,
1290578,
},
["Summon Stormforged Warrior (Phase 1)"] = {
55822,
},
["Force Cast Dispose of Guardian"] = {
55823,
},
["Red Wyrmrest Warden Beam"] = {
55824,
},
["Jump Land"] = {
55832,
},
["Earthen Spawn Effect"] = {
55833,
},
["钴质护腕"] = {
55834,
},
["钴质护手"] = {
55835,
},
["泰坦神铁武器链"] = {
55836,
55839,
},
["Green Wyrmrest Warden Beam"] = {
55838,
},
["Blue Wyrmrest Warden Beam"] = {
55840,
},
["Bronze Wyrmrest Warden Beam"] = {
55841,
},
["训练假人"] = {
55842,
55843,
},
["End Fight, Garrosh"] = {
55844,
},
["暗影虚空"] = {
55847,
59014,
80999,
136094,
},
["奥术裂隙"] = {
55852,
161096,
211200,
388537,
388545,
388546,
388547,
388651,
388653,
388901,
388902,
454314,
1279418,
},
["漩涡"] = {
55853,
55873,
55883,
56105,
56237,
56256,
56263,
56264,
56265,
56266,
59666,
59668,
61068,
61071,
61072,
61073,
61074,
61075,
68446,
73040,
78972,
128078,
143309,
143410,
143412,
143413,
143415,
147304,
147305,
147308,
147321,
147515,
161035,
161038,
162432,
162548,
170585,
170586,
170587,
170588,
207868,
207871,
208550,
208551,
214183,
214184,
214185,
214239,
255832,
255834,
255837,
261832,
261833,
299785,
343725,
355901,
363524,
363610,
398870,
1282863,
1282877,
1282879,
1282894,
1284997,
1285008,
},
["Phase Shift 1: Frost Giants"] = {
55857,
},
["Phase Shift 2: Frost Giants"] = {
55858,
},
["冰虫显形"] = {
55859,
},
["铲齿鹿冲锋"] = {
55860,
},
["Rotate 360 (Fast)"] = {
55861,
},
["雷霆之刃"] = {
55864,
55866,
},
["Cataclysm Copy"] = {
55865,
},
["腐臭胡须"] = {
55867,
},
["WotLK - Frost Wyrm - Frost Blast Frost Ground"] = {
55868,
},
["烈焰之球"] = {
55872,
71714,
},
["Trigger Captive Mechagnome Signal"] = {
55874,
},
["被捕获的机械侏儒讯号"] = {
55875,
},
["瘟疫污染"] = {
55876,
},
["Vendor - Throw Sack (Open at Top)"] = {
55877,
},
["Vendor - Throw Sack (Closed)"] = {
55880,
},
["风暴之球"] = {
55882,
},
["闪电之球"] = {
55885,
},
["流水之球"] = {
55888,
},
["Vendor - Throw - Request - Sack (Closed)"] = {
55890,
},
["Flame Sphere Spawn Effect"] = {
55891,
},
["Vendor - Throw - Request - Sack (Open at Top)"] = {
55894,
},
["召唤烈焰之球"] = {
55895,
59511,
59512,
},
["霜纹布卷"] = {
55899,
},
["魔化霜纹布卷"] = {
55900,
},
["暮纹护腿"] = {
55901,
},
["霜纹护肩"] = {
55902,
},
["霜纹长靴"] = {
55906,
},
["霜纹罩帽"] = {
55907,
},
["霜纹腰带"] = {
55908,
},
["秘法霜纹护肩"] = {
55910,
},
["秘法霜纹长袍"] = {
55911,
},
["秘法霜纹裹腕"] = {
55913,
},
["暮纹腰带"] = {
55914,
},
["熔岩波"] = {
55916,
83018,
166988,
200404,
200418,
209947,
217090,
345454,
358747,
462987,
462988,
463057,
463145,
},
["暮纹兜帽"] = {
55919,
},
["暮纹裹腕"] = {
55920,
},
["暮纹长袍"] = {
55921,
},
["暮纹手套"] = {
55922,
},
["暮纹护肩"] = {
55923,
},
["暮纹长靴"] = {
55924,
},
["黑色暮纹护腿"] = {
55925,
},
["Flame Sphere Periodic"] = {
55926,
59508,
},
["灼烧光棱"] = {
55927,
57748,
58938,
59509,
},
["Flame Sphere Visual"] = {
55928,
},
["制造烈焰之球"] = {
55931,
},
["Vendor - Throw Sack - Received"] = {
55932,
},
["Say your line!"] = {
55933,
},
["瓦基里安火焰"] = {
55934,
},
["Yell your line!"] = {
55935,
},
["鱼腥味"] = {
55937,
293511,
457450,
457452,
},
["饥饿的企鹅"] = {
55938,
},
["Clear your line!"] = {
55939,
},
["黑色暮纹长袍"] = {
55941,
},
["召唤猎鹰"] = {
55942,
82792,
},
["黑色暮纹裹腕"] = {
55943,
},
["Spectator - Cheer Aura"] = {
55944,
},
["Spectator - Cheer Trigger"] = {
55945,
},
["召唤冻须"] = {
55946,
455029,
},
["火焰宝珠死亡效果"] = {
55947,
},
["Portal Visual (Closed)"] = {
55949,
},
["凿眼"] = {
55951,
55955,
82766,
83863,
86068,
90913,
115007,
116543,
117507,
120471,
183651,
183672,
185093,
258208,
},
["Phase Shift 3: Fjorn's Anvil"] = {
55952,
},
["Force Reaction Sons of Hodir"] = {
55953,
},
["蓝光之柱"] = {
55954,
},
["乘坐斯诺雷"] = {
55957,
},
["暴风箭"] = {
55958,
61129,
73564,
91853,
376725,
384273,
384292,
385310,
385553,
404681,
404697,
470204,
},
["指引斯诺雷"] = {
55962,
},
["维拉努斯锁链引导"] = {
55963,
},
["鹰之飞行"] = {
55971,
},
["法术偏斜"] = {
55976,
},
["心脏打击"] = {
55978,
59783,
59790,
59792,
79885,
84182,
165760,
206930,
222418,
228645,
270133,
270151,
279007,
282134,
282611,
282613,
282618,
282625,
282629,
290534,
316575,
317090,
328287,
341966,
382803,
445504,
460501,
},
["猛犸之吼"] = {
55981,
},
["入土为安"] = {
55983,
191993,
191996,
},
["召唤冰霜巨人之魂"] = {
55986,
},
["噬体火球"] = {
55987,
55988,
},
["Spirit Particles (Corpse)"] = {
55989,
},
["召唤冰霜矮人之魂"] = {
55991,
},
["Summon Frost Dwarf Spirit 01"] = {
55992,
},
["红色伐木工衬衫"] = {
55993,
},
["蓝色伐木工衬衫"] = {
55994,
},
["黄色伐木工衬衫"] = {
55995,
},
["绿色伐木工衬衫"] = {
55996,
},
["红色工匠衬衫"] = {
55997,
},
["蓝色工匠衬衫"] = {
55998,
},
["粗糙工匠衬衫"] = {
55999,
},
["绿色工匠衬衫"] = {
56000,
},
["月影布"] = {
56001,
},
["乌纹布"] = {
56002,
},
["法纹布"] = {
56003,
},
["深渊背包"] = {
56004,
},
["冰川背包"] = {
56005,
},
["神秘背包"] = {
56006,
},
["霜纹包"] = {
56007,
},
["月色披风"] = {
56014,
},
["冰冻灵魂披风"] = {
56015,
},
["精魂披风"] = {
56016,
59817,
},
["死寒披风"] = {
56017,
59841,
},
["寒冬末日之帽"] = {
56018,
},
["丝绸碎冰长靴"] = {
56019,
},
["深度冻结腰带"] = {
56020,
},
["霜月短裤"] = {
56021,
},
["光明赐福手套"] = {
56022,
},
["极光便鞋"] = {
56023,
},
["月影长袍"] = {
56024,
},
["月影手套"] = {
56025,
},
["乌纹长袍"] = {
56026,
},
["乌纹手套"] = {
56027,
},
["法纹长袍"] = {
56028,
},
["法纹手套"] = {
56029,
},
["霜纹护腿"] = {
56030,
},
["霜纹裹腕"] = {
56031,
},
["训诫之杖"] = {
56033,
},
["大师魔线"] = {
56034,
75154,
125496,
},
["天灾箭"] = {
56038,
1277184,
},
["神圣魔线"] = {
56039,
75155,
125497,
},
["水之结晶"] = {
56040,
},
["土之结晶"] = {
56041,
},
["火焰结晶"] = {
56042,
},
["生命结晶"] = {
56043,
},
["暗影结晶"] = {
56044,
},
["空气结晶"] = {
56045,
},
["Portal Beam"] = {
56046,
160020,
},
["任意传送门"] = {
56047,
},
["朴素龙眼石"] = {
56049,
},
["Summon Iron Warrior (Phase 1)"] = {
56050,
},
["Summon Iron Caster (Phase 1)"] = {
56051,
},
["精致龙眼石"] = {
56052,
},
["闪耀龙眼石"] = {
56053,
},
["诡秘龙眼石"] = {
56055,
},
["闪光龙眼石"] = {
56056,
},
["Savage Ledge: See Instructor Hroegar's Invisibility"] = {
56057,
},
["Get the Key: Instructor Hroegar's Invisibility"] = {
56058,
},
["Spectator - Request Food Trigger"] = {
56059,
},
["Spectator - Request Food Aura"] = {
56060,
},
["Spectator - Force Say"] = {
56066,
63812,
63813,
},
["Summon Red Dragon Buddy"] = {
56070,
},
["Ride Red Dragon Buddy"] = {
56071,
56072,
},
["召唤冒烟的碎片"] = {
56073,
},
["Sphere Visual"] = {
56075,
56102,
},
["秘法龙眼石"] = {
56079,
},
["召唤尼基塔"] = {
56080,
},
["精准龙眼石"] = {
56081,
},
["召唤比利"] = {
56082,
},
["迅捷龙眼石"] = {
56083,
},
["刚硬龙眼石"] = {
56084,
},
["圆润龙眼石"] = {
56085,
},
["致密龙眼石"] = {
56086,
},
["火花龙眼石"] = {
56087,
},
["风暴龙眼石"] = {
56088,
},
["烈焰噬体"] = {
56092,
61621,
},
["Cosmetic - Parachute"] = {
56093,
74401,
76403,
131372,
141430,
371726,
1224396,
1224397,
1224398,
},
["Vendor - Bark Aura"] = {
56094,
},
["Vendor - Bark Trigger"] = {
56096,
},
["盘旋降落"] = {
56100,
56157,
60425,
255001,
},
["召唤冻铁碎片"] = {
56101,
},
["座狼撕咬"] = {
56114,
160059,
},
["End Fight, Thrall is wounded"] = {
56115,
},
["End Fight, Thrall"] = {
56117,
},
["浓烟"] = {
56118,
},
["召唤群行蛛"] = {
56119,
},
["召唤虫群守卫"] = {
56120,
},
["红宝石野兔"] = {
56121,
},
["Vendor - Throw Sack To Player (Open at Top)"] = {
56122,
},
["Vendor - Throw Sack To Player - Create Popcorn"] = {
56123,
},
["Vendor - Throw Sack To Player - Create Peanuts"] = {
56125,
},
["Vendor - Throw Sack To Player (Closed)"] = {
56127,
},
["Ale - Drink Tracker"] = {
56128,
},
["烂醉如泥"] = {
56129,
},
["蜘蛛疫病"] = {
56130,
59467,
341959,
},
["Warbear Force Reaction"] = {
56132,
56351,
},
["Sacrifice Visual"] = {
56133,
},
["从卵上跳下来"] = {
56134,
},
["冰霜新星效果"] = {
56135,
},
["扭伤脚踝"] = {
56138,
},
["Vendor - Throw Ale To Player - Create Ale"] = {
56139,
},
["召唤能量火花"] = {
56140,
56142,
},
["Vendor - Throw Ale To Player - Throw"] = {
56141,
},
["酸液呕吐"] = {
56143,
275966,
291380,
},
["Vendor - Throw Ale To Player - Check"] = {
56144,
},
["透骨之痛"] = {
56147,
},
["Sacrifice Beam"] = {
56150,
},
["守护者的光环"] = {
56151,
56153,
},
["开始护甲测试"] = {
56173,
},
["暮光蛇"] = {
56184,
68351,
},
["Force Cast Begin Armor Test"] = {
56185,
},
["蓝宝石猫头鹰"] = {
56186,
56187,
},
["翡翠野猪"] = {
56188,
},
["吹响号角"] = {
56189,
126318,
197828,
240288,
278987,
280120,
282610,
316914,
326236,
326237,
351894,
},
["暗影水晶聚焦射线"] = {
56190,
56206,
},
["暗影翡翠聚焦射线"] = {
56191,
56208,
},
["打开尤顿海姆牢笼"] = {
56192,
},
["血石指环"] = {
56193,
},
["烈日石戒"] = {
56194,
},
["翡翠匕首坠饰"] = {
56195,
},
["血阳项链"] = {
56196,
},
["梦境徽记"] = {
56197,
},
["雕像 - 红宝石野兔"] = {
56199,
},
["怒牛冲刺"] = {
56200,
},
["雕像 - 暮光蛇"] = {
56201,
},
["雕像 - 蓝宝石猫头鹰"] = {
56202,
},
["雕像 - 翡翠野猪"] = {
56203,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Human)"] = {
56207,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Night Elf)"] = {
56209,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Orc)"] = {
56212,
},
["Ebon Blade Prisoners: Summon Ebon Blade Knight - Troll)"] = {
56214,
},
["使者的礼物"] = {
56219,
},
["Valduran's Channel"] = {
56220,
},
["黑暗命令"] = {
56222,
75823,
172962,
222409,
327528,
355492,
},
["蛛网之绳"] = {
56223,
372137,
398274,
398895,
401024,
434868,
438871,
},
["召唤击退点"] = {
56225,
},
["收集雷铸之眼"] = {
56227,
},
["制造焰生之眼"] = {
56230,
},
["泰坦精钢刺刀"] = {
56234,
},
["制造巧克力饼切片"] = {
56236,
},
["惊魂"] = {
56244,
288915,
},
["巧克力庆典蛋糕"] = {
56245,
},
["恶魔卫士雕文"] = {
56246,
57263,
},
["Vehicle Exit Dummy - LAB"] = {
56252,
},
["End Fight, Thrall recovers"] = {
56253,
},
["制造可爱的蛋糕块"] = {
56254,
},
["可爱的蛋糕"] = {
56255,
},
["制造草莓馅饼片"] = {
56260,
},
["浆果馅饼"] = {
56261,
},
["AV Quest Invis Type A"] = {
56267,
56269,
},
["虫洞：加基森"] = {
56273,
},
["布德克拉格的炸弹"] = {
56275,
},
["阅读宣言"] = {
56278,
},
["萨隆邪铁裁决短棍"] = {
56280,
},
["恶魔卫士"] = {
56285,
215822,
215824,
215826,
},
["Thrall's Big Hit, Lightning Bolt"] = {
56287,
},
["Thrall's Big Hit, Lightning Bolt, Summon"] = {
56300,
},
["Hodir's Helm Bunny: Invisibility"] = {
56304,
},
["See Quest Invisibility 1 (Ice Spike Bunny)"] = {
56305,
},
["虚弱之咒"] = {
56310,
},
["Teach Gadgetzan Wormhole"] = {
56311,
},
["Beam Visual"] = {
56312,
60342,
306326,
306331,
306332,
306333,
310554,
356005,
},
["召唤灵体座狼"] = {
56313,
},
["志趣相投"] = {
56315,
88680,
312946,
326434,
326967,
327097,
},
["Sparksocket AA: Positive Response"] = {
56320,
},
["召唤渗透者"] = {
56325,
},
["Say your line! Post Attack"] = {
56329,
},
["钢铁之祸"] = {
56330,
},
["Egg Open Visual"] = {
56335,
},
["跳上平台"] = {
56346,
56347,
79205,
431952,
454402,
},
["钴螺丝"] = {
56349,
},
["萨隆邪铁炸弹"] = {
56350,
61766,
},
["风暴冲击"] = {
56352,
74772,
85979,
85980,
220378,
220379,
220384,
278080,
375459,
388433,
392381,
394802,
395531,
395831,
400382,
436249,
436251,
436252,
},
["泰坦神铁盾刺"] = {
56353,
56355,
56357,
},
["铁毛之罩"] = {
56356,
},
["Summon Disc"] = {
56378,
},
["Spear Chain Beam"] = {
56379,
},
["小动物变形术雕文"] = {
56382,
56986,
},
["奥术动能"] = {
56384,
232062,
232063,
},
["遗忘深渊炸弹"] = {
56385,
},
["WMO Rebuild Test"] = {
56389,
},
["Increased Spell Penetration 24"] = {
56390,
},
["Increased Spell Penetration 26"] = {
56391,
},
["Increased Spell Penetration 34"] = {
56392,
},
["喂食雷羽鹰"] = {
56393,
},
["Increased Spell Penetration 36"] = {
56394,
},
["Increased Spell Penetration 48"] = {
56395,
},
["Increased Spell Penetration 53"] = {
56396,
},
["Increased Spell Penetration 61"] = {
56398,
},
["Increased Spell Penetration 68"] = {
56399,
},
["泰坦精钢盾墙"] = {
56400,
},
["禁止乘骑"] = {
56401,
},
["符文法力注射器"] = {
56403,
67490,
},
["恐吓凝视"] = {
56404,
},
["蛛怪网墙"] = {
56406,
},
["土灵的誓言"] = {
56409,
},
["盲者信念"] = {
56410,
355893,
355894,
356070,
364828,
},
["Forcecast Summon Scripted Eagle"] = {
56411,
},
["雪地突现"] = {
56418,
},
["Nerubian Submerge"] = {
56422,
},
["召唤被网住的北伐军士兵"] = {
56423,
},
["召唤奥术炸弹"] = {
56429,
176471,
},
["奥术过载"] = {
56432,
56435,
56438,
88183,
88185,
90520,
110004,
221131,
221132,
222215,
222216,
470010,
470012,
470014,
470020,
470059,
1226724,
1242151,
},
["City Attacks Defender onSpawn"] = {
56433,
},
["Become Stormwind Harbor Defender"] = {
56434,
},
["Summon Stormwind Harbor Defender"] = {
56437,
},
["Harbor Defender onDismount"] = {
56440,
},
["Request Stormwind Harbor Defender"] = {
56442,
},
["作呕疫病"] = {
56444,
56445,
},
["Stormwind Harbor Defender, Shield Bash"] = {
56447,
},
["Increased Resilience 100"] = {
56449,
56450,
56509,
},
["Phase Me"] = {
56452,
},
["冰冻攻城箭"] = {
56454,
57534,
57650,
57666,
57667,
},
["锤头锄"] = {
56459,
},
["钴质破片炸弹"] = {
56460,
67769,
67890,
},
["锋刃锄"] = {
56461,
},
["侏儒军刀"] = {
56462,
},
["超载电容器"] = {
56464,
422368,
422380,
},
["机械雪地护目镜"] = {
56465,
61481,
61482,
61483,
},
["音波增压器"] = {
56466,
},
["噪声机"] = {
56467,
},
["一箱炸弹"] = {
56468,
},
["霜钢管"] = {
56471,
},
["侏儒X光眼镜"] = {
56473,
},
["治疗注射工具包"] = {
56476,
},
["法力注射工具包"] = {
56477,
},
["铁甲战斗猎枪"] = {
56479,
},
["装甲泰坦神铁护目镜"] = {
56480,
},
["弱点分析眼镜"] = {
56481,
},
["充能泰坦神铁护目镜"] = {
56483,
},
["外观液化护目镜"] = {
56484,
},
["暴风之怒"] = {
56485,
268653,
268654,
268655,
268656,
268657,
268658,
268659,
268660,
268662,
268663,
268671,
270129,
270130,
270131,
276914,
276915,
276917,
},
["绿色视界护目镜"] = {
56486,
},
["电磁熔合视力增强器"] = {
56487,
},
["通用热力工程炸药"] = {
56488,
56514,
},
["预热"] = {
56489,
158849,
273331,
273332,
273333,
},
["驾驭冰虫"] = {
56493,
},
["Helm Sparkle"] = {
56494,
},
["泰坦神铁冲击指环"] = {
56496,
},
["泰坦神铁地卫指环"] = {
56497,
},
["泰坦神铁魔震指环"] = {
56498,
},
["泰坦神铁冲击项圈"] = {
56499,
},
["泰坦神铁地卫项圈"] = {
56500,
},
["泰坦神铁魔震项链"] = {
56501,
},
["Helm Sparkle, Large"] = {
56507,
},
["激活便携数据库"] = {
56510,
},
["Towers of Certain Doom: Tower Bunny Smoke Flare Effect"] = {
56511,
},
["潜水状态光环"] = {
56512,
},
["冰虫打击"] = {
56513,
},
["召唤被解救的北伐军战士"] = {
56515,
56516,
},
["极效魔血药剂"] = {
56519,
},
["力量祝福"] = {
56520,
79977,
93744,
133535,
165747,
329096,
},
["智慧祝福"] = {
56521,
175365,
266502,
},
["数据扫描"] = {
56523,
},
["王者祝福"] = {
56525,
58054,
72043,
79968,
165713,
189928,
211283,
237400,
242740,
332083,
351292,
},
["Phase Shift (Iron Colossus Battle)"] = {
56526,
},
["特效属性"] = {
56529,
},
["魔化珍珠"] = {
56530,
},
["魔化之泪"] = {
56531,
},
["Temple of Invention Kill Credit"] = {
56532,
},
["Temple of Winter Kill Credit"] = {
56533,
},
["Temple of Life Kill Credit"] = {
56534,
},
["Temple of Order Kill Credit"] = {
56535,
},
["Force Cast Mount Tamed Jormungar"] = {
56537,
},
["约库姆召唤"] = {
56541,
},
["Wretched! IsIn Fog Checker"] = {
56543,
},
["Jokkum Kill Credit"] = {
56545,
},
["精饰萨隆邪铁护腕"] = {
56549,
},
["精饰萨隆邪铁肩甲"] = {
56550,
},
["精饰萨隆邪铁腰带"] = {
56551,
},
["精饰萨隆邪铁战靴"] = {
56552,
},
["精饰萨隆邪铁护手"] = {
56553,
},
["精饰萨隆邪铁腿铠"] = {
56554,
},
["精饰萨隆邪铁胸甲"] = {
56555,
},
["精饰萨隆邪铁头盔"] = {
56556,
},
["Forcecast Phase Shift 2: Foote Steppes"] = {
56557,
},
["召唤飞行器"] = {
56558,
196793,
196794,
},
["呼唤之声"] = {
56560,
322777,
},
["切熊肉"] = {
56562,
},
["Depsawn Frostborn Axemaster"] = {
56563,
},
["Forcecast Summon Frostborn Axemaster"] = {
56564,
},
["熊腰肉成功"] = {
56565,
},
["制造熊腰肉"] = {
56566,
},
["Cooling Breath"] = {
56567,
56568,
},
["熊腰肉失败"] = {
56569,
},
["速射鱼叉炮"] = {
56570,
56578,
},
["黑暗导能"] = {
56571,
231519,
330430,
341935,
},
["黑暗光环"] = {
56572,
},
["引诱尤卡塔尔"] = {
56573,
},
["真视冰雪眼罩"] = {
56574,
},
["建造攻城车"] = {
56575,
},
["野生肉鸡蛋"] = {
56576,
},
["召唤熊腰肉"] = {
56577,
},
["粘性毒药"] = {
56580,
59108,
},
["致命之刺"] = {
56581,
59109,
},
["See Brann Bronzebeard"] = {
56582,
},
["混合毒药"] = {
56583,
56584,
},
["小动物变形术"] = {
56599,
},
["乘坐约库姆"] = {
56606,
},
["Flying Machine Dummy"] = {
56607,
},
["被呼唤"] = {
56608,
335477,
},
["Player Cast Jokkum Summon"] = {
56609,
},
["Alliance Controls Factory Phase Shift"] = {
56617,
},
["Horde Controls Factory Phase Shift"] = {
56618,
},
["沸腾烈焰"] = {
56620,
56647,
56657,
405355,
},
["雷霆宝珠"] = {
56621,
56622,
395256,
395260,
426748,
426757,
436742,
436789,
436794,
},
["混乱之网"] = {
56632,
217952,
217982,
217983,
},
["稳固射击"] = {
56641,
65867,
77443,
80015,
128957,
131991,
132031,
153677,
177113,
190115,
294572,
295324,
295325,
414634,
},
["高能蘑菇"] = {
56648,
},
["召唤维拉努斯和托里姆"] = {
56649,
},
["Player Cast Veranus Summon"] = {
56650,
},
["Flying Machine Jump Trigger"] = {
56652,
},
["Flying Machine Jump Periodic"] = {
56655,
},
["Build Demolisher (Force)"] = {
56659,
},
["显露科洛米尔"] = {
56660,
},
["建造攻城坦克"] = {
56661,
61408,
},
["Build Siege Vehicle (Force)"] = {
56662,
61409,
},
["建造投石车"] = {
56663,
},
["Build Catapult (Force)"] = {
56664,
},
["建造飞行器"] = {
56665,
},
["Build Fighter Jet (Force)"] = {
56666,
},
["建造轰炸机"] = {
56667,
},
["Build Bomber (Force)"] = {
56668,
},
["建造伐木机"] = {
56669,
},
["Build Shredder (Force)"] = {
56670,
},
["霍迪尔之矛"] = {
56671,
},
["Player Mount Wyrm"] = {
56672,
},
["挑战巨龙"] = {
56673,
60863,
},
["召唤布莱恩·铜须"] = {
56675,
94575,
191561,
226782,
},
["召唤约尔格·雷心"] = {
56676,
},
["洛肯的击退"] = {
56677,
},
["驾驭银色天爪龙"] = {
56678,
},
["召唤银色天爪龙"] = {
56679,
56922,
},
["Bronzebeard Reunion 1"] = {
56680,
},
["银色勇士"] = {
56681,
57819,
},
["银色天爪龙"] = {
56682,
},
["抓起北伐军战士"] = {
56683,
},
["放下北伐军战士"] = {
56684,
},
["CSA Dummy Effect 1"] = {
56685,
},
["时间暂停"] = {
56686,
418718,
},
["托里姆的击退"] = {
56688,
},
["骑龙"] = {
56689,
},
["长矛猛刺"] = {
56690,
120775,
269096,
294326,
294327,
},
["时间中断"] = {
56691,
56693,
},
["死亡之口"] = {
56692,
60864,
},
["托里姆之锤"] = {
56695,
62911,
62912,
},
["Loken - Defeat Thorim"] = {
56696,
},
["召唤麦格尼·铜须"] = {
56697,
199587,
},
["控制尼尔盖德"] = {
56699,
},
["Ghost Visual"] = {
56700,
57932,
91218,
154755,
165094,
},
["Wyrm Kill Credit"] = {
56703,
},
["躲闪利爪"] = {
56704,
},
["撑开龙嘴"] = {
56706,
},
["失落希望光环"] = {
56709,
56710,
61459,
61460,
},
["影像引导"] = {
56711,
56713,
},
["Channel Visual"] = {
56717,
},
["CSA Dummy Effect 2"] = {
56718,
},
["CSA Dummy Effect 3"] = {
56719,
},
["CSA Dummy Effect 4"] = {
56720,
},
["CSA Dummy Effect 5"] = {
56721,
},
["Bronzebeard Reunion 2"] = {
56722,
},
["Bronzebeard Reunion 3"] = {
56723,
},
["Bronzebeard Reunion 4"] = {
56724,
},
["Bronzebeard Reunion 5"] = {
56725,
},
["蛛魔之网"] = {
56726,
},
["安格里姆之牙"] = {
56727,
},
["黑暗中的眼睛"] = {
56728,
},
["狂怒跳跃"] = {
56729,
305966,
},
["黑暗法术反制"] = {
56730,
59111,
},
["Disembodied Jormungar Kill Credit"] = {
56731,
},
["召唤安格里姆"] = {
56732,
},
["Forcecast Bronzebeard Reunion"] = {
56734,
},
["Ping Jormungar"] = {
56738,
},
["Power Mushroom Visual"] = {
56740,
},
["Poisonous Mushroom Visual"] = {
56741,
61566,
},
["Bronzebeard Reunion Complete"] = {
56742,
},
["Drink Alcohol"] = {
56745,
},
["召唤天灾军团"] = {
56749,
},
["收集雪花"] = {
56750,
},
["唤醒斯诺雷"] = {
56752,
},
["Kill Credit, Seething Revenant"] = {
56754,
},
["KC toTarget Master"] = {
56755,
},
["站着睡着"] = {
56756,
},
["Random Knut Sleep Spell"] = {
56757,
},
["Knut Sleep Periodic"] = {
56758,
},
["Trigger Swiftspear Signal"] = {
56760,
},
["Swiftspear Signal"] = {
56761,
},
["酋长的图腾状态"] = {
56762,
},
["Close Rift Periodic"] = {
56764,
},
["放置酋长的图腾"] = {
56765,
},
["Wailing Winds"] = {
56766,
56767,
},
["Quest Invis Tier 1"] = {
56768,
56779,
},
["红色狂乱"] = {
56769,
},
["Wailing Winds Beam"] = {
56770,
},
["See Invis Tier 1"] = {
56771,
56780,
},
["See Invis Tier 2"] = {
56772,
},
["See Invis Tier 3"] = {
56773,
},
["See Invis Tier 4"] = {
56774,
},
["僵尸感染"] = {
56781,
},
["Dun Nifflelem Area Aura Master"] = {
56782,
},
["Quest Invis Tier 4"] = {
56783,
},
["召唤被打扰的祖先"] = {
56784,
},
["ZP - You're a ...! (NPC) Death Scene, Spawn-in"] = {
56787,
},
["放置偷来的卵"] = {
56788,
},
["招呼鱼叉"] = {
56789,
295404,
},
["制造鱼叉"] = {
56790,
389030,
},
["Zak's Flying Machine Validate"] = {
56791,
},
["扎克的飞行器"] = {
56792,
},
["装甲冰喉母熊"] = {
56795,
},
["控制时间段"] = {
56796,
},
["Incorrect Time Period"] = {
56797,
},
["To Icecrown Airship (A) - Summon Vehicle"] = {
56839,
},
["To Icecrown - Airship (A) - Aura - Approach"] = {
56852,
},
["反踢"] = {
56854,
},
["召唤火箭载具"] = {
56859,
56899,
},
["成为雷蹄"] = {
56863,
},
["显形状态"] = {
56864,
},
["To Icecrown - Airship (A) - Aura - Approach Trigger"] = {
56865,
},
["闪电之柱"] = {
56868,
62976,
63238,
140118,
},
["掉落元素愤怒号角"] = {
56890,
56892,
},
["元素愤怒号角"] = {
56893,
},
["召唤暗月占卜师"] = {
56894,
},
["犀牛打击"] = {
56896,
},
["风暴召唤"] = {
56897,
77345,
193755,
208621,
253815,
289593,
289594,
289595,
377167,
377183,
393079,
393083,
393087,
471706,
},
["知识之锤的力量"] = {
56900,
},
["冬拥湖胜利"] = {
56902,
},
["To Icecrown - Player (A) - Aura - Dismount"] = {
56904,
},
["To Icecrown - Player - Aura (A) - Dismount Trigger"] = {
56905,
},
["Scion of Storm Beam"] = {
56906,
},
["Range Marker"] = {
56911,
},
["CSA Dummy Effect Self"] = {
56913,
},
["To Icecrown Airship - Teleport to Airship (A)"] = {
56917,
},
["To Icecrown - Aura - Approach Response"] = {
56918,
},
["To Icecrown - Aura - Dismount Response"] = {
56921,
},
["解散银色天爪龙"] = {
56923,
},
["冰霜卷须"] = {
56925,
},
["雷霆震击"] = {
56926,
60029,
131043,
139379,
230358,
230360,
230362,
253309,
256067,
289937,
369703,
381816,
381817,
},
["Thorim Story Kill Credit"] = {
56940,
},
["见证清算之战"] = {
56941,
},
["虎鲸雕文"] = {
56948,
},
["群星雕文"] = {
56965,
114301,
},
["辉煌坐骑雕文"] = {
57032,
89401,
126666,
},
["Despawn Signal to Hemet"] = {
57042,
},
["Hyldsmeet Force Reaction"] = {
57048,
},
["Forcecast Summon Battle Eagle"] = {
57049,
},
["迷你"] = {
57055,
},
["托瓦德的威慑"] = {
57057,
},
["奥术吸引"] = {
57063,
},
["Landmine Knockback Achievement"] = {
57064,
},
["Cosmetic - Fire Beam Mammoth"] = {
57068,
},
["Cosmetic - Fire Beam Snake"] = {
57071,
},
["Cosmetic - Fire Beam Elemental"] = {
57072,
},
["邪恶蛛网"] = {
57089,
},
["Landmine Knockback Achievement Aura"] = {
57099,
},
["烈焰之盾"] = {
57108,
75563,
75926,
244383,
246707,
},
["邪恶之旋"] = {
57118,
},
["生命爆发"] = {
57143,
},
["恶鬼雕文"] = {
57209,
58640,
},
["邪恶兽群雕文"] = {
57224,
58642,
},
["Remove Mushroom Power"] = {
57283,
},
["破碎的眼睛"] = {
57290,
},
["指向"] = {
57305,
233007,
387778,
391541,
422992,
},
["贵族套牌"] = {
57310,
57311,
57312,
57313,
57314,
57315,
57316,
57317,
},
["Trigger Test"] = {
57323,
209108,
},
["寒冬号角"] = {
57330,
79891,
165762,
224678,
362079,
1229709,
1230243,
},
["暗月卡片：伟大"] = {
57345,
},
["回收"] = {
57347,
57380,
134070,
160349,
168178,
168179,
168180,
174798,
176598,
195028,
200193,
200355,
205775,
209157,
215656,
259224,
259368,
260491,
265502,
352820,
360115,
360204,
360205,
360208,
360965,
361580,
362052,
362453,
362456,
364966,
365598,
365599,
365850,
365970,
365973,
365974,
368684,
368691,
368692,
390752,
420034,
441032,
441033,
468749,
471432,
471433,
471438,
474222,
1228148,
1261420,
1302710,
1303355,
},
["携带RP-GG"] = {
57348,
296054,
},
["掉落火箭发射器"] = {
57349,
},
["幻象屏障"] = {
57350,
},
["狂暴！"] = {
57351,
60196,
},
["暗月卡片：死亡"] = {
57352,
60203,
},
["传家宝经验加成 +10%"] = {
57353,
},
["携带ILM"] = {
57378,
},
["掉落塑胶地雷"] = {
57379,
},
["不灭痛楚"] = {
57381,
},
["银色火炮"] = {
57382,
57385,
},
["银色火炮突袭"] = {
57383,
57387,
57542,
},
["55 Yard Bubble"] = {
57384,
},
["小动物的零食"] = {
57388,
57435,
},
["绝望打击"] = {
57395,
},
["美餐"] = {
57397,
},
["透明"] = {
57400,
},
["约尔达始祖龙"] = {
57401,
},
["尤顿海姆始祖龙"] = {
57402,
},
["距尤顿海姆太远了！"] = {
57404,
57611,
},
["急流"] = {
57405,
},
["风暴雷云"] = {
57408,
62797,
65123,
65133,
83003,
83004,
92310,
135234,
135235,
136419,
136420,
136421,
136425,
137657,
137669,
213239,
213240,
414538,
414541,
414542,
414548,
466515,
466516,
466517,
468052,
471023,
471031,
1241131,
1241132,
1241133,
1241134,
1296168,
1296169,
},
["Last Line Fail"] = {
57409,
},
["Last Line Success"] = {
57410,
},
["暴风云"] = {
57411,
},
["清算炸弹"] = {
57412,
},
["噩梦"] = {
57413,
151174,
162802,
1260751,
},
["定位炸弹"] = {
57414,
},
["清算"] = {
57415,
173313,
175366,
195170,
202145,
211348,
247676,
247677,
284449,
343724,
392885,
},
["免疫眩晕"] = {
57416,
},
["To Icecrown Airship - Teleport to Airship (H)"] = {
57417,
},
["To Icecrown Airship (H) - Summon Vehicle"] = {
57418,
},
["To Icecrown - Player (H) - Aura - Dismount"] = {
57419,
},
["Icecrown - Player - Aura (H) - Dismount Trigger"] = {
57420,
},
["诺森德炖肉"] = {
57421,
},
["To Icecrown - Airship (H) - Aura - Approach Trigger"] = {
57422,
},
["鱼肉筵席"] = {
57423,
57426,
},
["To Icecrown - Airship (H) - Aura - Approach"] = {
57424,
},
["转化：天焰钻石"] = {
57425,
},
["转化：大地侵攻钻石"] = {
57427,
},
["静电力场"] = {
57428,
57429,
57430,
106923,
106932,
106941,
106945,
106946,
128889,
183706,
183749,
193260,
355586,
355591,
355619,
358167,
377662,
378998,
390747,
390750,
397188,
413783,
},
["召唤静电力场"] = {
57431,
},
["奥术脉冲"] = {
57432,
260364,
260369,
277500,
423607,
1241462,
1243460,
1295977,
},
["香辣油炸青鱼"] = {
57433,
},
["虫犀肉排"] = {
57434,
},
["犀牛大餐"] = {
57436,
},
["钳鱼大餐"] = {
57437,
},
["熏烤座狼肉排"] = {
57438,
},
["墨鱼片"] = {
57439,
},
["香辣猛犸小吃"] = {
57440,
},
["熏烤龙鳞鱼"] = {
57441,
},
["龙鳞鱼片"] = {
57442,
},
["追踪快餐"] = {
57443,
},
["Cosmetic - Spike State"] = {
57446,
},
["霜寒"] = {
57455,
57456,
220107,
227592,
253730,
256537,
},
["To Icecrown Airship - Player - Aura - Teleport to Dalaran"] = {
57460,
},
["To Icecrown Airship - Player - Aura - Teleport to Dalaran Trigger"] = {
57461,
},
["Sapper Charge Periodic"] = {
57462,
},
["嬉戏"] = {
57468,
90347,
},
["放火"] = {
57469,
},
["Sapper Charge Trigger"] = {
57471,
},
["To Icecrown - Frostwyrm - Attack"] = {
57474,
},
["To Icecrown - Frostwyrm - Summon"] = {
57476,
},
["To Icecrown - Frostwyrm - Attack Aura"] = {
57478,
},
["To Icecrown - Frostwyrm - Attack Aura Trigger"] = {
57479,
},
["动感光波"] = {
57480,
},
["刺耳尖叫"] = {
57481,
57486,
57487,
57488,
},
["无壳炸弹"] = {
57489,
},
["图书馆员的嘘声"] = {
57490,
},
["烈焰之啸"] = {
57491,
60241,
76430,
},
["烈焰之啸伤害光环"] = {
57492,
76431,
},
["Flame Tsunami Visual"] = {
57494,
},
["To Icecrown Airship - Frostwyrm - Waiting to Summon - Aura"] = {
57498,
},
["Summon Twisted Visage (Phase 1)"] = {
57500,
},
["Summon Twisted Visage (Phase 2)"] = {
57501,
},
["Summon Twisted Visage (Phase 3)"] = {
57502,
},
["Summon Twisted Visage (Phase 4)"] = {
57503,
},
["Summon Twisted Visage (Phase 5)"] = {
57504,
},
["Summon Twisted Visage Spawn"] = {
57506,
59982,
},
["Summon Twisted Visage Spawn Effect"] = {
57507,
},
["从梦境中醒来"] = {
57515,
57517,
},
["僵尸治疗"] = {
57523,
},
["To Icecrown - Frostwyrm - Retreat Aura"] = {
57525,
},
["狂奔！免疫效果"] = {
57526,
},
["To Icecrown - Frostwyrm - Retreat Aura Trigger"] = {
57527,
},
["Nightmare Figment Mirror Image"] = {
57528,
},
["Nightmare Figment Mirror Image Forcecast"] = {
57530,
},
["攻城箭"] = {
57533,
383745,
383956,
},
["传送门：月光林地"] = {
57535,
},
["Forcecast Portal: Moonglade"] = {
57536,
},
["被切割的精魄"] = {
57537,
71906,
},
["错乱转换"] = {
57538,
},
["Portal: Return from Moonglade Effect"] = {
57539,
},
["传送门：从月光林地返回"] = {
57541,
},
["Cosmetic - SpecialUnarmed"] = {
57543,
370716,
},
["强效超度邪恶"] = {
57546,
},
["瓦格雷之触"] = {
57547,
57548,
},
["Tirion Aggro"] = {
57549,
57550,
},
["Twisted Visage Visual Passive"] = {
57551,
},
["Cosmetic - Channel Omni (Cast)"] = {
57552,
},
["逃离沃尔塔鲁斯"] = {
57553,
},
["To Icecrown Airship - Teleport to Airship (A) Force Player to Cast"] = {
57554,
},
["Twisted Visage Death Visual"] = {
57555,
},
["To Icecrown Airship - Teleport to Airship (H) Force Player to Cast"] = {
57556,
},
["疯狂消失"] = {
57558,
},
["飓风光环"] = {
57560,
},
["Insanity Channel Visual"] = {
57561,
},
["银色前线基地第二章"] = {
57569,
},
["暗影吐息"] = {
57570,
59126,
80213,
92173,
95536,
109667,
109669,
109673,
122752,
183710,
305515,
403836,
466868,
467218,
467220,
472217,
1231277,
1231287,
1307494,
1307501,
1307518,
1308214,
1308238,
},
["银色火炮炮手"] = {
57573,
},
["摧毁塔楼"] = {
57575,
},
["闪电灌注"] = {
57580,
381935,
469956,
},
["诺森德烹饪"] = {
57582,
264636,
264637,
},
["Icecrown Airship - H - Attack - 03 Cannon Fire"] = {
57583,
},
["修理建筑物"] = {
57586,
57592,
},
["红玉花朵光环"] = {
57588,
},
["Copy Ranged Weapon"] = {
57593,
57594,
},
["抓伤！"] = {
57596,
322775,
357860,
},
["召唤达莉亚之泪"] = {
57597,
},
["Cyclone Aura 2"] = {
57598,
58964,
},
["火炮充能"] = {
57608,
},
["Icecrown Airship - N - Attack - Target Smoking Aura"] = {
57613,
},
["控制恐怖之水"] = {
57615,
},
["冰尖之毒"] = {
57617,
},
["暮光位移"] = {
57620,
57874,
61187,
61190,
75328,
85556,
86202,
86293,
86360,
88436,
92850,
93051,
93053,
93064,
106368,
106369,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire"] = {
57625,
},
["Portal Visual"] = {
57630,
57872,
79754,
82847,
161007,
189614,
189637,
189668,
190813,
202178,
232277,
246447,
446146,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Evens"] = {
57632,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Odds"] = {
57637,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - All"] = {
57638,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Random"] = {
57639,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Single (AoE)"] = {
57642,
},
["月火"] = {
57647,
59987,
75329,
},
["制造新鲜的达拉然苹果"] = {
57651,
},
["达拉然苹果盘"] = {
57653,
},
["Portal: Moonglade Effect"] = {
57654,
},
["天怒图腾"] = {
57658,
63283,
204330,
208963,
208964,
460697,
},
["Icecrown Airship - A - Attack - Tell Cannon to Fire - Single Start A"] = {
57659,
},
["The Art of Being a Water Terror: Mod Health Regen %"] = {
57664,
},
["Forcecast Portal: Return from Moonglade"] = {
57670,
},
["The Art of Being a Water Terror: Quest Complete Script Effect"] = {
57671,
},
["危险意图命运符文"] = {
57672,
},
["银色前线基地第一章"] = {
57673,
},
["银色前线基地第三章"] = {
57674,
},
["银色前线基地第四章"] = {
57675,
},
["Portal Effect: Shattrath"] = {
57677,
},
["Emerald Acorn Effect"] = {
57678,
},
["Breath of Alexstrasza Effect"] = {
57679,
},
["Forcecast Breath of Alexstrasza"] = {
57680,
},
["阿莱克丝塔萨的花香"] = {
57681,
},
["Chapter III Periodic Trigger"] = {
57682,
},
["Permanent Feign Death"] = {
57685,
58951,
74490,
},
["魔法蘑菇肉片"] = {
57686,
},
["Teleportation Portal Visual"] = {
57687,
201859,
},
["聚焦之怒"] = {
57688,
57689,
},
["猎人墨水"] = {
57703,
},
["狮王墨水"] = {
57704,
},
["晨星墨水"] = {
57706,
},
["碧火墨水"] = {
57707,
},
["皇家墨水"] = {
57708,
},
["星空墨水"] = {
57709,
},
["火焰墨水"] = {
57710,
},
["闪光墨水"] = {
57711,
},
["苍穹墨水"] = {
57712,
},
["虚灵墨水"] = {
57713,
},
["黑焰墨水"] = {
57714,
},
["海洋墨水"] = {
57715,
},
["落雪墨水"] = {
57716,
},
["Harpoon Loot Sparkles"] = {
57718,
},
["心满意足"] = {
57724,
463981,
},
["Icecrown Airship - A - Attack - Alert Aura"] = {
57726,
},
["冰霜束缚命运符文"] = {
57727,
},
["美酒和奶酪盘"] = {
57729,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire"] = {
57730,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - All"] = {
57732,
},
["龙语之怒"] = {
57733,
58942,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Random"] = {
57734,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Odds"] = {
57735,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Evens"] = {
57736,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Single (AoE)"] = {
57737,
},
["Icecrown Airship - H - Attack - Tell Cannon to Fire - Single Start A"] = {
57738,
},
["Icecrown Airship - H - Attack - Alert Aura"] = {
57739,
},
["召唤阿达尔"] = {
57746,
},
["召唤布雷登布莱德之魂"] = {
57747,
},
["Flame Orb Periodic"] = {
57750,
58937,
},
["召唤烈焰宝珠"] = {
57752,
},
["制造烈焰之珠"] = {
57753,
},
["英勇投掷"] = {
57755,
134967,
174529,
187895,
191523,
267801,
311696,
457977,
},
["落锤"] = {
57759,
232207,
},
["芥菜热狗篮"] = {
57760,
},
["萝卜炖肉"] = {
57768,
},
["光束"] = {
57772,
95660,
114382,
207544,
286147,
337710,
1283607,
1302848,
1302868,
1304835,
1309286,
},
["Summon Light Bunny"] = {
57773,
},
["召唤摩里"] = {
57782,
},
["召唤克乌里"] = {
57786,
},
["Forcecast Bridenbrad Ascension"] = {
57787,
},
["暮光引导"] = {
57797,
78198,
88113,
293044,
},
["Icecrown Airship - N - Attack - Target Knockback Pulse"] = {
57800,
},
["控制水晶激活装置"] = {
57804,
},
["泼洒圣水"] = {
57806,
},
["解救北伐军战士的灵魂"] = {
57808,
},
["Vrykul Drakerider Death"] = {
57809,
},
["Icecrown Airship - N - Attack - Target Fire Aura"] = {
57816,
},
["拥有战袍"] = {
57818,
},
["黑锋勇士"] = {
57820,
219188,
219189,
219191,
},
["肯瑞托勇士"] = {
57821,
138636,
},
["龙眠勇士"] = {
57822,
},
["Icecrown Airship - N - Attack - Cannoneer - Work on Cannon"] = {
57824,
},
["Icecrown Airship - H - Attack - Forward Cannon Fire"] = {
57828,
},
["暮光之赐"] = {
57835,
58766,
},
["魅魔变形"] = {
57837,
},
["Force Cast Summon Skeletal Constructor"] = {
57838,
},
["召唤骷髅建筑师"] = {
57839,
},
["充能的火焰护盾"] = {
57843,
},
["暗水蚌"] = {
57844,
},
["Icecrown Airship - A - Attack - Cannon Ball Drop"] = {
57848,
},
["摧毁祭坛"] = {
57852,
1251022,
},
["召唤大师的法杖"] = {
57853,
},
["传送到闪电大厅"] = {
57859,
57860,
},
["伦诺克的怒吼"] = {
57861,
},
["体型缩小雕文"] = {
57870,
58301,
},
["Icecrown Airship - H - Attack - 02 Cannon Fire at Shield"] = {
57871,
},
["Leap Effect"] = {
57883,
},
["Through the Eye: Kill Credit to Master"] = {
57884,
},
["Through the Eye: Summon Image of a Shadow Cultist"] = {
57885,
},
["Defense System Spawn Effect"] = {
57886,
},
["Defense System Visual"] = {
57887,
},
["Through the Eye: Eye of the Lich King Gossip Force Cast"] = {
57888,
},
["使用巫妖王之眼"] = {
57889,
},
["Through the Eye: Summon Image of Vardmadra"] = {
57891,
},
["体型缩小"] = {
57894,
58188,
},
["Dummy Gate"] = {
57895,
},
["传送门：回音谷"] = {
57896,
57897,
},
["通往回音谷的传送门"] = {
57899,
},
["Gift of the Naaru Visual"] = {
57901,
163439,
},
["阿彻鲁斯战争号角"] = {
57906,
},
["玷污布片"] = {
57908,
},
["Create Cloth AICast"] = {
57914,
},
["制造布料"] = {
57915,
},
["追踪导弹"] = {
57922,
93480,
93482,
},
["同调知识之锤"] = {
57923,
57939,
},
["嫁祸诀窍"] = {
57934,
59628,
70804,
212059,
212155,
221630,
1224098,
},
["暮光折磨"] = {
57935,
57938,
57948,
57988,
58835,
58853,
},
["冬拥湖的精华"] = {
57940,
58045,
},
["Increased Damage 1"] = {
57943,
},
["Increased Damage 3"] = {
57944,
},
["Icecrown Airship - A - Attack - 03 Cannon Fire"] = {
57945,
},
["Icecrown Airship - N - Attack - 03b Cannon Explosion"] = {
57953,
},
["天堂之火雕文"] = {
57954,
58316,
},
["放置死亡凝视宝珠"] = {
57957,
},
["位面畸体"] = {
57959,
57963,
},
["Icecrown Airship - A - Attack - 01 Target Check"] = {
57962,
},
["Planar Anomaly Aggro"] = {
57971,
},
["位面爆炸"] = {
57976,
},
["复仇之翼雕文"] = {
57979,
58312,
},
["左手锁链"] = {
57980,
329760,
},
["右手锁链"] = {
57983,
329761,
},
["束缚亡灵雕文"] = {
57986,
58320,
},
["暗影魔死亡"] = {
57989,
},
["Portal Periodic"] = {
58008,
201901,
},
["传送门通道"] = {
58012,
168650,
187028,
187029,
202268,
299303,
},
["插下神圣军旗"] = {
58013,
},
["Scourge Package Visual"] = {
58016,
58020,
58022,
58023,
69703,
443887,
},
["Icecrown Airship - A - Attack - 02 Cannon Shield Fire"] = {
58021,
},
["Icecrown Airship - A - Attack - 02b Cannon Explosion, Shield"] = {
58024,
},
["十字军祝福"] = {
58026,
60597,
},
["召唤暮光雏龙"] = {
58035,
91058,
},
["恶鬼绳索"] = {
58036,
},
["控制轻盈追迹者"] = {
58037,
},
["破坏牢房的封印"] = {
58040,
202708,
},
["发光的宝藏"] = {
58042,
},
["Dummy Nuke"] = {
58044,
61215,
68991,
80776,
84283,
87235,
99105,
137745,
138421,
141182,
141679,
143681,
146538,
147234,
166234,
172498,
172499,
173507,
174394,
179631,
179756,
184714,
187197,
251336,
},
["Summon Crew"] = {
58046,
},
["召唤石工"] = {
58047,
58048,
58049,
58050,
},
["召唤天灾货物"] = {
58051,
443886,
},
["召唤侍从"] = {
58052,
406708,
},
["Forcecast Summon Rocket (Alliance)"] = {
58061,
},
["Forcecast Summon Rocket (Horde)"] = {
58062,
},
["Despawn Crew"] = {
58064,
},
["达拉然蚌肉杂烩"] = {
58065,
},
["血玉护符"] = {
58069,
},
["召唤法阵"] = {
58071,
58072,
215388,
1223633,
},
["炽热鹿牙雕像"] = {
58073,
},
["邪恶太阳胸针"] = {
58074,
},
["精致龙骨雕像"] = {
58075,
},
["光芒护甲圣物"] = {
58076,
},
["迅捷烈日古器"] = {
58077,
},
["基尔罗格的狡诈"] = {
58081,
},
["Eye of Kilrogg (DND)"] = {
58083,
},
["占领北伐军之峰"] = {
58084,
},
["熔炼粗糙的碎片"] = {
58085,
},
["灵魂之井雕文"] = {
58094,
58341,
},
["龟裂创伤雕文"] = {
58099,
58345,
},
["恶鬼锁链"] = {
58103,
},
["强力制胜雕文"] = {
58104,
58347,
},
["沙德隆之力"] = {
58105,
},
["Forcecast: Control Lithe Stalker"] = {
58106,
},
["补丁的锁链"] = {
58108,
},
["Crates Kill Credit"] = {
58109,
},
["威胁脉冲"] = {
58110,
58111,
58113,
58114,
},
["Icecrown Airship - H - Attack - 01 Target Check"] = {
58112,
},
["漂亮的玉髓石项链"] = {
58115,
},
["Force Reaction: Scourge"] = {
58117,
},
["补丁的复仇"] = {
58118,
},
["Geist Control End"] = {
58119,
},
["Geist Control Start"] = {
58120,
},
["召唤玩家镜像"] = {
58122,
},
["Despawn Player Mirror"] = {
58123,
},
["Mal'Ganis Kill Credit"] = {
58124,
},
["铁律铭文"] = {
58126,
},
["霜刃铭文"] = {
58128,
},
["王者铭文"] = {
58129,
},
["鬼灵座狼雕文"] = {
58135,
58332,
},
["Fleshwerks Phase"] = {
58139,
},
["水晶茶晶石项链"] = {
58141,
},
["水晶玉髓石项圈"] = {
58142,
},
["地影指环"] = {
58143,
},
["斩杀之翡翠戒指"] = {
58144,
},
["石卫指环"] = {
58145,
},
["暗影力量之戒"] = {
58146,
},
["土灵之力指环"] = {
58147,
},
["血色暗影之戒"] = {
58148,
},
["风火指环"] = {
58149,
},
["北地泪珠指环"] = {
58150,
},
["屈服的轻盈追迹者"] = {
58151,
},
["不洁的圣光"] = {
58153,
},
["不公之锤"] = {
58154,
},
["索兰莉安的恩赐"] = {
58157,
},
["乌索尔变色龙"] = {
58158,
},
["裂纹的蚌壳"] = {
58160,
},
["大蚌壳"] = {
58165,
},
["Wintergrasp PvP Drop - 5 Stack"] = {
58167,
},
["厚壳蚌"] = {
58168,
},
["Wintergrasp PvP Drop - 6 Stack"] = {
58169,
},
["小型北极蚌"] = {
58172,
},
["Wintergrasp PvP Drop - 7 Stack"] = {
58174,
},
["Wintergrasp PvP Drop - 8 Stack"] = {
58175,
},
["Wintergrasp PvP Drop - 9 Stack"] = {
58176,
},
["Wintergrasp PvP Drop - 10 Stack"] = {
58177,
},
["CSA Dummy Effect (25 yards)"] = {
58178,
},
["Frostworg Kill Credit 02"] = {
58183,
},
["Frost Giant Kill Credit 02"] = {
58184,
},
["抽取魔法"] = {
58185,
58592,
},
["Geist Return Kill Credit"] = {
58190,
},
["制造博学者的罩衫"] = {
58194,
},
["Malykriss Icy Lookout Pulse"] = {
58195,
},
["Malykriss Altar of Sacrifice Pulse"] = {
58196,
},
["Malykriss Runeworks Pulse"] = {
58197,
},
["Malykriss Blood Forge Pulse"] = {
58198,
},
["铁链"] = {
58203,
},
["LK Intro VO"] = {
58204,
58205,
},
["Scourge Bomb Dragging Aura"] = {
58206,
},
["Lich King VO Blocker"] = {
58207,
},
["LichKingDK001"] = {
58208,
},
["LichKingDK002"] = {
58209,
},
["LichKingDK003"] = {
58210,
},
["LichKingDK004"] = {
58211,
},
["LichKingDK005"] = {
58212,
},
["LichKingDK006"] = {
58213,
},
["LichKingDK007"] = {
58214,
},
["LichKingDK008"] = {
58215,
},
["LichKingDK009"] = {
58216,
},
["LichKingDK010"] = {
58217,
},
["LichKingDK011"] = {
58218,
},
["LichKingDK012"] = {
58219,
},
["LichKingDK013"] = {
58220,
},
["LichKingDK014"] = {
58221,
},
["LichKingDK015"] = {
58222,
},
["LichKingDK016"] = {
58223,
},
["制造探索者战袍"] = {
58224,
},
["天灾炸弹触发"] = {
58225,
},
["天灾炸弹光环"] = {
58226,
},
["制造蛮力战袍"] = {
58230,
},
["爆炸憎恶"] = {
58231,
},
["复仇之翼"] = {
58244,
140331,
},
["天堂之火"] = {
58247,
115995,
},
["鬼灵座狼"] = {
58261,
92232,
160942,
173883,
173891,
174572,
},
["虹吸魔法"] = {
58268,
208427,
210241,
218427,
218429,
218432,
436106,
459462,
1257936,
},
["冰肤岩石形态"] = {
58269,
},
["灵魂之井"] = {
58275,
68820,
68853,
68854,
68863,
154507,
154509,
154510,
158798,
167291,
167296,
167305,
182149,
195092,
206507,
206939,
208536,
208803,
215484,
227719,
296956,
296961,
308427,
335542,
1250543,
1250544,
1250545,
1250969,
1250980,
1251600,
},
["强力制胜"] = {
58281,
},
["石像鬼爆炸"] = {
58285,
186068,
},
["乌索尔变色龙雕文"] = {
58287,
107059,
},
["瓦解护盾"] = {
58291,
},
["Icecrown Airship - H - Shield Caster Aura"] = {
58292,
},
["Flight - To Icecrown Airship (A) - Force Cast - Summon Vehicle"] = {
58349,
},
["To Icecrown Airship (N) - Force Response - Salute (1. Target)"] = {
58350,
},
["Flight - To Icecrown Airship (H) - Force Cast - Summon Vehicle"] = {
58352,
},
["Chapter V"] = {
58354,
},
["Banshee's Revenge: Summon Lady Nightswood"] = {
58359,
},
["刚刚被杀"] = {
58371,
},
["Pat's Glyph Eraser"] = {
58401,
},
["Patchwerk Credit"] = {
58416,
},
["返回奥格瑞玛"] = {
58418,
58419,
58551,
58552,
60699,
},
["返回暴风城"] = {
58420,
58421,
58530,
58533,
},
["灭绝"] = {
58426,
58427,
78868,
78875,
78891,
329107,
356926,
356927,
365740,
1238764,
1238765,
1238766,
1238773,
1238774,
1238775,
1245734,
1252455,
},
["Shandaral Visual State"] = {
58429,
},
["飘雪窖藏啤酒"] = {
58441,
},
["清爽白麦酒"] = {
58442,
58443,
},
["狼牙麦片酒"] = {
58444,
58445,
},
["龙火辣酒"] = {
58446,
58447,
58454,
},
["丰盛筵席"] = {
58465,
58466,
58527,
},
["大腹便便"] = {
58468,
},
["奥术增效"] = {
58469,
220094,
263941,
276741,
290532,
290579,
298375,
382554,
382558,
382591,
474407,
1254550,
},
["战术闪现"] = {
58470,
69584,
},
["敏捷卷轴"] = {
58472,
},
["敏捷卷轴 II"] = {
58473,
},
["小型筵席"] = {
58474,
58475,
58528,
},
["敏捷卷轴 III"] = {
58476,
},
["敏捷卷轴 IV"] = {
58478,
},
["基本进食充分"] = {
58479,
},
["敏捷卷轴 V"] = {
58480,
},
["敏捷卷轴 VI"] = {
58481,
},
["敏捷卷轴 VII"] = {
58482,
},
["敏捷卷轴 VIII"] = {
58483,
},
["力量卷轴"] = {
58484,
},
["力量卷轴 II"] = {
58485,
},
["力量卷轴 III"] = {
58486,
},
["力量卷轴 IV"] = {
58487,
},
["力量卷轴 V"] = {
58488,
},
["力量卷轴 VI"] = {
58489,
},
["力量卷轴 VII"] = {
58490,
},
["力量卷轴 VIII"] = {
58491,
},
["野蛮泰坦神铁之戒"] = {
58492,
},
["莫霍克！"] = {
58493,
},
["冬拥湖失败"] = {
58494,
},
["悲伤"] = {
58496,
125036,
125258,
226032,
251810,
},
["敲打赫布金之鼓"] = {
58498,
},
["快乐"] = {
58499,
82357,
1307933,
1307934,
},
["铁靴烈酒"] = {
58501,
},
["惊恐"] = {
58502,
91222,
123036,
128055,
142681,
218958,
294931,
294933,
1271282,
1271286,
},
["痛苦打击"] = {
58504,
},
["野蛮泰坦神铁指环"] = {
58507,
},
["侧面横扫"] = {
58508,
},
["投掷腐烂的苹果"] = {
58509,
},
["魔法限制"] = {
58510,
},
["腐烂的苹果味"] = {
58511,
},
["美味蛋糕"] = {
58512,
},
["投掷腐烂的香蕉"] = {
58513,
},
["腐烂香蕉的气味"] = {
58514,
},
["净化尸体"] = {
58515,
85555,
122523,
136624,
136711,
155377,
155379,
155731,
156167,
156168,
160852,
170933,
180071,
252452,
443881,
},
["Ahn'kahet Brazier Kill Credit"] = {
58518,
},
["吐唾沫"] = {
58519,
58520,
},
["上周的猛犸肉"] = {
58521,
},
["Ahn'kahet Brazier Effect"] = {
58522,
},
["坏掉的蚌肉"] = {
58523,
194983,
195040,
},
["控制幻象观察者"] = {
58524,
},
["闹鬼的青鱼"] = {
58525,
},
["碧蓝之缚"] = {
58526,
},
["深度冻结"] = {
58534,
60511,
61224,
70380,
70381,
73986,
79130,
79465,
81429,
82107,
82140,
88000,
162614,
176278,
247680,
247683,
247684,
247685,
336977,
341936,
341937,
354629,
354631,
354635,
354638,
354639,
361158,
389492,
389587,
389762,
390258,
390322,
391026,
391035,
391068,
},
["看守者的尸体"] = {
58539,
},
["幻象监牢"] = {
58540,
},
["相位跳跃"] = {
58541,
1242410,
1242414,
1242421,
1242432,
},
["鲜血虹吸"] = {
58544,
59015,
235222,
235232,
235262,
241698,
241703,
252670,
255220,
259195,
259222,
264108,
273516,
287594,
287661,
373729,
373744,
373747,
429603,
429608,
429613,
474341,
474343,
1295229,
},
["龙卵标记"] = {
58547,
},
["灵体"] = {
58548,
163671,
265591,
284311,
384443,
1266714,
1306653,
},
["荣耀"] = {
58553,
325787,
326068,
353577,
364934,
},
["Lok-Regar"] = {
58554,
},
["伟大的荣耀"] = {
58555,
},
["崇高的荣耀"] = {
58556,
},
["显赫的荣耀"] = {
58557,
},
["Lok-Narash！"] = {
58558,
460558,
},
["Lok'tar"] = {
58559,
},
["Lok'tar ogar！"] = {
58560,
},
["伤自尊"] = {
58561,
},
["喂食饥饿的天灾恶犬"] = {
58562,
},
["刺杀永不休息的斥候"] = {
58563,
},
["Feed Hungering Plaguehound Credit"] = {
58564,
},
["秘法书典"] = {
58565,
},
["Force Cast Summon Burning Skeleton"] = {
58566,
},
["燃烧的骷髅"] = {
58569,
},
["Skeleton Check"] = {
58593,
},
["Skeleton Check Master"] = {
58594,
},
["Abom Credit"] = {
58599,
},
["禁飞区"] = {
58600,
83100,
91604,
},
["移除飞行光环"] = {
58601,
},
["Trigger Abom Credit to Master"] = {
58602,
},
["自我诱捕"] = {
58606,
},
["野蛮角斗士的虚空幼龙"] = {
58615,
},
["寒冰锁链雕文"] = {
58621,
},
["传送到冬拥湖"] = {
58622,
58632,
58633,
58681,
59096,
},
["腐蚀新生"] = {
58624,
},
["Immolation"] = {
58627,
},
["欧尔拉金的火炬"] = {
58641,
444035,
444036,
},
["破坏天灾水晶"] = {
58658,
},
["Banish Scourge Crystal Trigger"] = {
58662,
},
["Shade Control End"] = {
58664,
},
["Forcecast: Control Eidolon Watcher"] = {
58665,
},
["能量诅咒"] = {
58667,
},
["塞安妮苟萨变形"] = {
58668,
},
["Feed Hungering Plaguehound Credit Trigger"] = {
58674,
},
["岩石碎片"] = {
58678,
58689,
58692,
58695,
58696,
58941,
60883,
60884,
86771,
393306,
458672,
458673,
},
["Hatch Eggs Effect"] = {
58685,
59190,
},
["无法控制的能量"] = {
58688,
59281,
229571,
232687,
382630,
383685,
383687,
},
["被控制的骷髅突击狮鹫"] = {
58698,
},
["恶鬼"] = {
58707,
219157,
219158,
219160,
},
["Shield Visual"] = {
58712,
94588,
198138,
},
["邪恶兽群"] = {
58723,
},
["灵魂免疫"] = {
58729,
95332,
},
["Permanent Feign Death (Freeze Jumpend)"] = {
58768,
},
["酷到发光"] = {
58783,
},
["Permanent Feign Death (Drowned Anim)"] = {
58806,
},
["食尸鬼光环"] = {
58812,
},
["召唤萨塔里奥暮光雏龙"] = {
58826,
},
["Inherit Master's Threat List"] = {
58838,
},
["摧毁平台引导"] = {
58842,
},
["扭曲血肉诅咒"] = {
58845,
},
["召唤红龙盟友"] = {
58846,
},
["Green Cultist Beam"] = {
58847,
},
["心灵爆裂"] = {
58850,
60447,
60453,
60500,
},
["复活北伐军战士欧尔拉金"] = {
58856,
},
["Icecrown Airship - A - Shield Caster Aura"] = {
58860,
},
["Phase Shift 2: Malykriss"] = {
58863,
},
["Phase Shift 1: Malykriss"] = {
58865,
},
["Phase Shift 2: Icecrown Citadel"] = {
58866,
},
["狼魂飞跃"] = {
58867,
},
["无尽法力药水"] = {
58868,
},
["Phase Shift 1: Weeping Quarry"] = {
58869,
},
["无尽治疗药水"] = {
58871,
},
["幽魂步"] = {
58875,
58876,
},
["灵魂狩猎"] = {
58877,
58879,
},
["Piss off Enemy, Far"] = {
58895,
},
["Piss off Enemy Timer, Far"] = {
58897,
},
["苦痛之泪"] = {
58901,
58904,
},
["往日的回响"] = {
58902,
61623,
61624,
},
["突击者重殴"] = {
58905,
},
["尤格萨隆的低语"] = {
58906,
58908,
58909,
58910,
},
["挥霍的领袖"] = {
58911,
},
["阴影风暴"] = {
58912,
},
["灵魂裂劈"] = {
58913,
179406,
195574,
223630,
228477,
228478,
247410,
321021,
387502,
1303106,
},
["巫妖王的礼物"] = {
58915,
58916,
},
["驱散爪牙"] = {
58917,
},
["Post-Wrath Gate Invisibility Detect"] = {
58918,
},
["吞噬爪牙"] = {
58919,
},
["Horde Quest Aura"] = {
58922,
},
["使用扳手"] = {
58925,
171989,
},
["Cosmetic - Custom 02 State (Self)"] = {
58930,
},
["Post-Wrath Gate Phase"] = {
58932,
},
["全套仲夏套装"] = {
58933,
},
["Despawn Dying NPC"] = {
58935,
},
["召唤达里安·莫格莱尼"] = {
58939,
221764,
325165,
325166,
},
["巫毒步"] = {
58943,
},
["Hate Dummy"] = {
58945,
},
["Hate Aura"] = {
58946,
},
["乘坐摩比乌斯"] = {
58949,
},
["泰坦神铁霜卫指环"] = {
58954,
},
["Alliance Quest Aura"] = {
58955,
},
["主宰的气息"] = {
58958,
},
["Despawn Dying Soldier"] = {
58959,
},
["重压跳跃"] = {
58960,
58963,
58974,
60894,
60895,
68506,
68507,
68508,
108474,
108479,
135003,
135005,
135006,
150745,
150746,
150751,
150818,
151270,
152176,
164817,
164818,
164819,
202910,
202934,
211953,
211957,
211964,
257662,
257679,
257688,
263043,
263046,
284719,
284725,
284730,
340305,
340310,
340311,
378222,
378223,
397897,
397898,
397903,
448863,
448864,
448865,
458676,
458677,
458679,
1266181,
1266183,
1279156,
1279158,
1306166,
1306168,
1306177,
1315571,
1315572,
},
["召唤死亡骑士精兵"] = {
58962,
232724,
232725,
},
["窒息云雾"] = {
58965,
61672,
204707,
204708,
458678,
459545,
},
["Assaulter Slam, Throw Axe Disarm"] = {
58976,
},
["暴雪巨熊"] = {
58983,
58997,
58999,
64992,
64993,
},
["影遁"] = {
58984,
59646,
59721,
59722,
62196,
62199,
101675,
133929,
135201,
185087,
277806,
280643,
},
["克罗米变形"] = {
58986,
374053,
374058,
374061,
},
["Skeletal Footsoldier Kill Credit"] = {
58987,
},
["Skeletal Footsoldier Kill Credit Base"] = {
58988,
},
["Prodigal Leader Force Cast"] = {
58989,
},
["爆炸尸体"] = {
58995,
},
["Despawn Above Water (NYI)"] = {
58998,
},
["绞喉"] = {
59008,
},
["召唤假人"] = {
59036,
},
["The Sum is Greater than the Parts: Nergeld's Freeze Anim"] = {
59037,
},
["被选中的勇士"] = {
59041,
},
["破损的怒火药剂"] = {
59042,
},
["最黑暗的夜晚"] = {
59043,
},
["Cosmetic - Crystalsong Tree Beam"] = {
59044,
},
["驾驶轰炸机"] = {
59050,
},
["Bomber onSpawn"] = {
59051,
},
["白霜"] = {
59052,
59057,
300701,
415645,
422856,
1262754,
},
["发射炸弹"] = {
59059,
262524,
296959,
296973,
},
["支撑椅"] = {
59060,
},
["护盾充能"] = {
59061,
},
["WGH Phase"] = {
59062,
},
["到奥格瑞玛的传送门"] = {
59064,
60900,
60901,
60904,
},
["到暴风城的传送门"] = {
59065,
60898,
},
["破损的法术能量药剂"] = {
59066,
},
["Post-Wrathgate Invisibility Detect"] = {
59068,
},
["Cosmetic - Azure Manashaper Channel"] = {
59069,
},
["破损的诺格弗格药剂"] = {
59070,
},
["Phase - Quest Zone-Specific 01"] = {
59073,
78321,
},
["Phase - Quest Zone-Specific 02"] = {
59074,
78318,
78644,
},
["Scourge Bomb Dragging Trigger"] = {
59075,
},
["Scourge Bomb Dragging Aura Offtime"] = {
59076,
},
["天灾炸弹爆炸"] = {
59078,
},
["Destroy Platform Boom Visual"] = {
59084,
},
["焊接"] = {
59085,
59086,
59097,
63339,
63340,
217725,
295982,
295984,
413818,
},
["Phase - Quest Zone-Specific 03"] = {
59087,
},
["欢乐宠物小吃"] = {
59090,
},
["乘骑幽灵之翼"] = {
59091,
},
["Scourge Bomb Kill Credit"] = {
59098,
},
["摧毁平台事件"] = {
59099,
},
["法力撕咬"] = {
59105,
},
["Patches Credit"] = {
59115,
},
["Scourge Fight Kill Credit"] = {
59120,
},
["Scourge Fight Kill Credit Dummy"] = {
59121,
},
["疫病之瓶"] = {
59122,
286260,
286263,
286267,
},
["Cosmetic - Stun + Immune Permanent (Freeze Anim)"] = {
59123,
},
["水晶之缚"] = {
59124,
},
["好运"] = {
59125,
160454,
204993,
204994,
259792,
389402,
1216209,
},
["Scourge Fight Kill Credit For Real"] = {
59129,
},
["Gargoyle Kill Credit"] = {
59132,
},
["受损的塔楼"] = {
59135,
},
["被毁的塔楼"] = {
59136,
},
["Gargoyle Kill Credit For Real"] = {
59137,
},
["Shadow Vault Assaulter Knockback, Self Stun"] = {
59145,
},
["Assaulter Throws at ME"] = {
59150,
},
["暴风之箭"] = {
59155,
},
["Icecrown Bomber, Far Sight"] = {
59184,
},
["Icecrown Bomber,Request Bind Sight"] = {
59185,
},
["Switch Seats"] = {
59186,
},
["Forcecast: See Quest Invis 1"] = {
59187,
},
["钓鱼技能 +1000"] = {
59188,
170052,
},
["王者"] = {
59191,
},
["炸弹舱"] = {
59194,
},
["防空炮台"] = {
59196,
},
["Damaged Building Reward"] = {
59201,
},
["聪慧"] = {
59202,
},
["建筑物完好无损"] = {
59203,
},
["上古之神的饥饿精华"] = {
59206,
},
["寒冰之光"] = {
59211,
},
["燃烧的尸体"] = {
59216,
151808,
},
["山丘之力"] = {
59224,
393041,
},
["解脱"] = {
59226,
335683,
368994,
},
["休息"] = {
59227,
105114,
129985,
217443,
242656,
260861,
263370,
299902,
344344,
384058,
421448,
427525,
427560,
430202,
1224911,
1273314,
1283251,
1285174,
},
["突变传染"] = {
59228,
59231,
},
["Force Cast:Finish It"] = {
59235,
},
["凋零天灾之云"] = {
59236,
59238,
},
["速效毒药"] = {
59242,
},
["巨型下水道老鼠"] = {
59250,
},
["天灾桶"] = {
59284,
},
["疾疫"] = {
59285,
},
["绿外线护盾"] = {
59288,
},
["Airship Shield Recently Hit"] = {
59290,
},
["Fake Soldier Freeze Anim"] = {
59292,
},
["快速投弹"] = {
59293,
59294,
},
["弹出！"] = {
59299,
74153,
102212,
102551,
280602,
387989,
471468,
1304110,
},
["召唤冰霜巨龙"] = {
59303,
239989,
},
["Teleport Violet Citadel Spire Up - Northrend"] = {
59314,
},
["Teleport Violet Citadel Spire Down - Northrend"] = {
59316,
},
["Grab Fake Soldier"] = {
59318,
},
["骑乘冰霜巨龙"] = {
59319,
},
["下水道传送 01"] = {
59324,
},
["Forcecast Summon Assault Grypgon"] = {
59325,
},
["Fake Soldier Kill Credit"] = {
59329,
},
["引爆冰霜巨龙"] = {
59335,
},
["Synch Ship with Seats"] = {
59341,
},
["破坏飞船"] = {
59342,
},
["懊恼"] = {
59345,
},
["毒箭齐射"] = {
59360,
},
["Shade Control End Script"] = {
59361,
},
["毒药喷洒"] = {
59366,
},
["Geist Control End Script"] = {
59373,
},
["法力毁灭"] = {
59374,
},
["Ping Explosion Bunny"] = {
59375,
},
["白骨弹片"] = {
59378,
228833,
303678,
},
["位面扭曲"] = {
59379,
59380,
},
["洞穴爆炸"] = {
59383,
77417,
},
["宠物饲养许可证"] = {
59385,
59387,
},
["布匹搜寻"] = {
59390,
59423,
},
["压制火力"] = {
59391,
61103,
},
["攻城弹"] = {
59392,
171605,
171606,
171641,
246826,
246837,
},
["Frostborn Guardian Heartbeat"] = {
59393,
},
["憎恶之钩"] = {
59395,
224806,
289570,
},
["Icecrown - Pit Fall"] = {
59396,
},
["Pit Fall Force Cast"] = {
59398,
},
["下水道传送 02"] = {
59399,
},
["下水道传送 03"] = {
59400,
},
["下水道传送 04"] = {
59401,
},
["下水道传送"] = {
59402,
},
["泰坦神铁万能钥匙"] = {
59403,
59406,
},
["钴质万能钥匙"] = {
59404,
59405,
},
["黑暗之影"] = {
59407,
59408,
245687,
324745,
443346,
443352,
443362,
},
["伤害控制"] = {
59411,
205932,
},
["布莱恩飞行器定位"] = {
59412,
},
["Synch Health"] = {
59413,
},
["脉冲震荡光环"] = {
59414,
},
["瓦里玛萨斯之力"] = {
59424,
},
["灿烂萨隆邪铁腰带"] = {
59436,
},
["灿烂萨隆邪铁护腕"] = {
59438,
},
["到幽暗城的传送门"] = {
59439,
59448,
60940,
60941,
},
["灿烂萨隆邪铁肩铠"] = {
59440,
},
["灿烂萨隆邪铁头盔"] = {
59441,
},
["萨隆邪铁法术之刃"] = {
59442,
},
["弹药"] = {
59443,
170310,
},
["Putress C_C_O"] = {
59447,
},
["强化疾疫"] = {
59449,
},
["Putress Tesla Aura"] = {
59456,
},
["普特雷斯磁力光环"] = {
59457,
},
["炮台弹药"] = {
59458,
},
["投掷天灾桶"] = {
59460,
},
["麦姆戈尔的撕咬"] = {
59462,
},
["解缚"] = {
59463,
},
["蜘蛛之怒"] = {
59465,
},
["黎明之书"] = {
59475,
},
["生存之书"] = {
59478,
},
["奇怪的塔罗牌"] = {
59480,
},
["Necrotic Aura Warning"] = {
59481,
},
["列王之书"] = {
59484,
},
["皇家逃命指南"] = {
59486,
},
["奥法塔罗牌"] = {
59487,
},
["食火者的指南书"] = {
59489,
},
["群星之书"] = {
59490,
},
["阴影塔罗牌"] = {
59491,
},
["雷鸣之书"] = {
59493,
},
["丛云之书"] = {
59494,
},
["地狱火之书"] = {
59495,
},
["狡诈诡计之书"] = {
59496,
},
["铁箍之书"] = {
59497,
},
["末日的面孔"] = {
59498,
},
["暗月卡片"] = {
59502,
},
["强力暗月卡片"] = {
59503,
},
["暗月北地卡片"] = {
59504,
},
["英雄前锋"] = {
59506,
},
["雷鸣"] = {
59507,
},
["上层精灵的尖啸"] = {
59514,
70512,
101412,
},
["战斗冷却"] = {
59526,
},
["Ignore Shadow/Nature School Absorb"] = {
59531,
},
["Abandon Passengers on Poly"] = {
59532,
},
["Naz'anak Screen Filter"] = {
59533,
},
["Heroic Vanguard Effect"] = {
59534,
60967,
},
["运输船UD FX"] = {
59546,
},
["Whirlwind Visual"] = {
59551,
},
["Summon Airship"] = {
59552,
59780,
},
["需要飞艇"] = {
59554,
59781,
},
["眩晕免疫取消"] = {
59556,
},
["Telluric Poultice Periodic Heal"] = {
59557,
},
["Summon Airship, Cooldown"] = {
59558,
},
["Cosmetic - Breath Bubbles"] = {
59562,
},
["Waiting for Bomber"] = {
59563,
59779,
},
["召唤复活的憎恶"] = {
59565,
},
["碧蓝幼龙"] = {
59567,
},
["蓝色幼龙"] = {
59568,
},
["青铜幼龙"] = {
59569,
246836,
},
["红色幼龙"] = {
59570,
},
["暮光幼龙"] = {
59571,
},
["黑色北极熊"] = {
59572,
},
["棕色北极熊"] = {
59573,
},
["冰霜原始腰带"] = {
59582,
},
["冰霜原始护腕"] = {
59583,
},
["冰霜原始护肩"] = {
59584,
},
["冰霜原始长靴"] = {
59585,
},
["冰霜原始手套"] = {
59586,
},
["冰霜原始长袍"] = {
59587,
},
["冰霜原始护腿"] = {
59588,
},
["冰霜原始兜帽"] = {
59589,
},
["Assign Ghoul Kill Credit to Master"] = {
59590,
},
["进入磨轮的跳跃机器人"] = {
59592,
},
["磨轮的跳跃机器人"] = {
59593,
},
["Icecrown Bomber - Bindsight, Opening"] = {
59595,
},
["刺骨戳刺"] = {
59605,
},
["防空火箭"] = {
59622,
59624,
60287,
61496,
62359,
92443,
459838,
},
["AA Shot Trigger Missile"] = {
59623,
62362,
},
["黑魔法"] = {
59625,
59626,
59630,
},
["潮汐之怒"] = {
59629,
59631,
212165,
212177,
212184,
212185,
212186,
260599,
260691,
265235,
272960,
388532,
},
["投掷鱼叉"] = {
59633,
76881,
99861,
195475,
197751,
209476,
294434,
354032,
354039,
},
["下水道药剂"] = {
59640,
59645,
59831,
59843,
},
["King of the Mountain: Horde Battle Standard State"] = {
59642,
},
["插下部落军旗"] = {
59643,
},
["制造脊骨脓液"] = {
59648,
},
["Icecrown Bomber - Cloak Dome Bunny"] = {
59649,
},
["黑色幼龙"] = {
59650,
},
["绿外线视界"] = {
59651,
61352,
},
["隐形屏障"] = {
59652,
},
["进入炸雷的跳跃机器人"] = {
59654,
},
["中和毒素"] = {
59655,
},
["布拉斯的跳跃机器人"] = {
59656,
},
["银色勇气"] = {
59657,
},
["银色英勇"] = {
59658,
},
["加入中和剂"] = {
59659,
},
["Inside Cloak Dome, Individual"] = {
59660,
},
["Icecrown Purple Beam"] = {
59661,
},
["黑寒强化"] = {
59663,
},
["距伊米海姆太远了！"] = {
59664,
},
["Vortex Spawn"] = {
59670,
},
["节点残渣"] = {
59675,
},
["黑暗的残渣"] = {
59676,
},
["Alliance Ground Troop Kill Credit"] = {
59677,
},
["军团之门"] = {
59680,
},
["Spawn See Inviso Bunny"] = {
59693,
},
["邪恶之怒"] = {
59694,
},
["Cloak Dome NPCs Become Visible"] = {
59704,
},
["黑色之箭"] = {
59712,
},
["Cloak Dome Inviso Bunny Logic"] = {
59714,
},
["Cloak Dome Enter Trap"] = {
59718,
},
["离别的痛苦"] = {
59723,
},
["整修过的攻城车"] = {
59724,
},
["Retrieve Data Credit"] = {
59728,
},
["腐蚀龙卵"] = {
59729,
},
["钓鱼技能 +13"] = {
59731,
},
["双倍速度"] = {
59737,
154616,
},
["Cloak Dome NPCs Become Visible Effect"] = {
59749,
},
["大地之刺"] = {
59750,
75339,
76603,
77975,
80117,
81361,
83861,
89398,
90302,
90625,
94974,
95729,
142481,
160165,
160166,
167055,
167056,
169317,
170925,
170926,
170927,
170928,
213509,
248360,
248361,
257192,
257193,
257195,
261673,
270431,
275184,
275188,
275194,
275242,
275822,
275823,
300975,
302277,
302278,
302281,
343060,
343063,
343067,
364023,
375411,
381358,
381360,
381361,
381362,
393458,
394978,
394980,
394981,
394986,
396069,
457336,
1261264,
},
["召唤天灾雏龙"] = {
59751,
},
["生存意志"] = {
59752,
188683,
295164,
295309,
295339,
295343,
295349,
295353,
299989,
299991,
312920,
312922,
},
["符文分流"] = {
59754,
194679,
208339,
},
["狂心愤怒"] = {
59755,
59818,
59821,
},
["希尔瓦娜斯之歌"] = {
59756,
85874,
},
["雕像 - 帝黄晶螃蟹"] = {
59757,
59759,
},
["Teleport: Fortress Graveyard."] = {
59760,
},
["Teleport: Sunken Ring"] = {
59762,
},
["Teleport: Broken Temple"] = {
59763,
},
["Horde Ground Troop Kill Credit"] = {
59764,
},
["传送门：部落降落点"] = {
59765,
},
["Teleport: Westspark Factory Graveyard"] = {
59766,
},
["Teleport: Eastspark Factory Graveyard"] = {
59767,
},
["传送门：联盟降落点"] = {
59769,
},
["凯旋铭文"] = {
59771,
},
["统御铭文"] = {
59773,
},
["神谕者的优势"] = {
59776,
},
["凯旋秘药"] = {
59777,
},
["统御秘药"] = {
59778,
59784,
},
["召唤石效果"] = {
59782,
},
["黑色猛犸战象"] = {
59785,
59788,
},
["神谕者的洗礼"] = {
59787,
59789,
},
["长毛猛犸象"] = {
59791,
59793,
},
["冰雪猛犸象"] = {
59797,
59799,
},
["重型冰雪猛犸象"] = {
59802,
59804,
61469,
61470,
},
["洗礼"] = {
59812,
59813,
59814,
59815,
96370,
},
["Heartstrike Removed"] = {
59816,
},
["枯竭"] = {
59820,
89756,
180177,
233626,
287863,
289019,
321355,
323878,
324378,
324448,
325448,
325953,
338215,
352911,
353259,
366855,
366856,
383412,
408324,
429843,
1237046,
1238013,
1244463,
},
["痛击之刃"] = {
59830,
182395,
299192,
400073,
400206,
},
["被钩住"] = {
59832,
236145,
269032,
371314,
374184,
},
["旋风降落"] = {
59838,
59892,
},
["Cloak Dome Bunny Visual"] = {
59862,
},
["大地冲撞"] = {
59865,
204987,
226084,
253786,
257629,
282699,
},
["荣誉点数+25"] = {
59869,
},
["Summon PC Bunny"] = {
59871,
},
["Event Timer Buff"] = {
59872,
},
["Fluid Timer Buff"] = {
59873,
},
["天灾之锅事件失败"] = {
59874,
},
["完成天灾之锅事件"] = {
59875,
},
["Player Summon Bunny"] = {
59877,
},
["火力压制"] = {
59880,
160681,
160683,
160684,
160685,
161220,
258864,
265624,
},
["发射长矛"] = {
59894,
137673,
243554,
268378,
268794,
268795,
},
["空气的召唤"] = {
59898,
89630,
},
["Portal Effect: Caverns of Time"] = {
59901,
},
["迅捷的正义之手"] = {
59906,
59913,
},
["Ebon Blade Marker Visual"] = {
59908,
},
["敏锐的比斯巨兽之眼"] = {
59914,
59915,
},
["召唤部落传送器"] = {
59918,
},
["Ebon Blade Marker Periodic"] = {
59919,
},
["Summon Barricade A"] = {
59922,
},
["Summon Barricade B"] = {
59923,
},
["Summon Barricade C"] = {
59924,
},
["建造路障"] = {
59925,
372742,
},
["北地皮"] = {
59926,
64661,
},
["风暴铭文"] = {
59927,
},
["峭壁铭文"] = {
59928,
},
["利斧铭文"] = {
59929,
},
["巅峰铭文"] = {
59932,
},
["强效利斧铭文"] = {
59934,
},
["召唤恶臭的巨魔"] = {
59935,
59938,
59939,
59940,
59943,
},
["强效峭壁铭文"] = {
59936,
},
["强效风暴铭文"] = {
59937,
},
["强效巅峰铭文"] = {
59941,
},
["天灾旗手"] = {
59942,
},
["结霜之魂秘药"] = {
59944,
},
["剧毒防护秘药"] = {
59945,
},
["流离之影秘药"] = {
59946,
},
["蚀月秘药"] = {
59947,
},
["烈焰之魂秘药"] = {
59948,
},
["检查幼龙颜色"] = {
59949,
},
["Mind Trick: Chains - Left Hand"] = {
59951,
},
["Mind Trick: Chains - Right Hand"] = {
59952,
},
["法师套牌"] = {
59953,
59956,
59957,
59958,
59959,
92243,
},
["折磨秘药"] = {
59954,
},
["坚定守护者秘药"] = {
59955,
},
["祝福治愈秘药"] = {
59960,
},
["红色始祖幼龙"] = {
59961,
},
["恶魔套牌"] = {
59962,
59964,
59966,
59967,
59968,
92244,
},
["燃烧之谜秘药"] = {
59970,
},
["黑色始祖幼龙"] = {
59976,
},
["Horde Air Dropoff Kill Credit"] = {
59977,
},
["奥术魔法的学派 - 精通"] = {
59983,
},
["蓝色始祖幼龙"] = {
59996,
},
["迷时始祖幼龙"] = {
60002,
},
["被感染的始祖幼龙"] = {
60021,
},
["刺破消失"] = {
60022,
},
["天灾军旗光环"] = {
60023,
},
["紫色始祖幼龙"] = {
60024,
},
["白色幼龙"] = {
60025,
},
["烟雾"] = {
60034,
167729,
174149,
243049,
250356,
260159,
288373,
382436,
441247,
},
["Teleport - Dalaran to Wintergrasp"] = {
60035,
},
["扭曲符文"] = {
60036,
},
["Assign Skeleton Kill Credit to Master"] = {
60039,
},
["Assign Geist Kill Credit to Master"] = {
60041,
},
["Cosmetic - Wintergrasp Victory Aura"] = {
60044,
},
["第一次大战勇气勋章"] = {
60054,
194625,
},
["召唤沾满瘟疫的食尸鬼"] = {
60055,
},
["召唤狂暴的食尸鬼"] = {
60056,
},
["召唤活体瘟疫"] = {
60058,
},
["Huge Green Splash"] = {
60059,
},
["置身丛云"] = {
60060,
},
["时光飞逝"] = {
60061,
234786,
336636,
382268,
395972,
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
["就是现在！"] = {
60063,
60064,
101291,
101292,
127923,
127924,
194626,
194627,
},
["Banner, Horde"] = {
60070,
},
["时间震击"] = {
60076,
},
["载具-炮台共享生命"] = {
60078,
},
["发射SGM-3"] = {
60079,
},
["Cosmetic - Explosion (Target)"] = {
60080,
},
["天灾抑制力场"] = {
60082,
},
["暗影面纱"] = {
60084,
},
["Spear Trigger"] = {
60088,
},
["恶魔冲击"] = {
60094,
168986,
168987,
175891,
175892,
183199,
},
["Demonic Blast Trigger"] = {
60095,
},
["召唤出租狮鹫"] = {
60099,
},
["发射镖枪"] = {
60100,
},
["大厅爆炸"] = {
60101,
},
["熔岩猛击"] = {
60103,
65974,
78146,
105792,
146475,
147093,
209914,
218170,
295574,
392347,
392472,
404426,
407055,
420285,
1249149,
1259086,
},
["黑暗之握"] = {
60104,
60105,
151313,
243716,
243717,
252360,
343504,
343509,
343521,
345832,
},
["老辣椒"] = {
60106,
},
["出租狮鹫"] = {
60107,
64681,
64749,
},
["Kill Credit South"] = {
60111,
},
["Kill Credit Central"] = {
60112,
},
["装甲棕熊"] = {
60114,
60116,
},
["Kill Credit North"] = {
60115,
},
["Kill Credit Northwest"] = {
60117,
},
["黑色战熊"] = {
60118,
60119,
},
["召唤出租驭风者"] = {
60120,
},
["古老的诅咒"] = {
60121,
},
["小辣椒"] = {
60122,
},
["Send Hate"] = {
60124,
},
["Send Hate Aura"] = {
60125,
},
["制造出租狮鹫的缰绳"] = {
60126,
},
["Loaned Gryphon Reins Force Cast"] = {
60127,
},
["制造出租驭风者的缰绳"] = {
60128,
},
["Loaned Wind Rider Reins Force Cast"] = {
60129,
},
["Increased Plague Strike Crit"] = {
60130,
},
["Oblit/Scourge Strike Runic Power Up"] = {
60132,
},
["Icebound Duration Increase"] = {
60133,
},
["Scourge/Oblit Crit Up"] = {
60134,
},
["Reduced Lifebloom Cost"] = {
60135,
},
["重型旅行猛犸象"] = {
60136,
60140,
},
["治疗之触效果加成"] = {
60137,
},
["Insect Swarm Damage"] = {
60138,
},
["Wrath/Starfire Crit"] = {
60139,
},
["Rip Duration/Lacerate Damage"] = {
60141,
},
["Barkskin Duration Increase"] = {
60142,
},
["Item - Naxxramas T7 Hunter 2P Set Bonus"] = {
60143,
},
["毒蛇攻击之速"] = {
60144,
},
["Mana Gem Trinket"] = {
60145,
},
["Crit Strike Damage Percent"] = {
60146,
},
["Holy Shock Crit Chance"] = {
60147,
},
["Holy Light Cost Reduction"] = {
60148,
},
["Hammer of Righteousness Boost"] = {
60149,
},
["Divine Protection Duration"] = {
60150,
},
["Banner, Side, Horde"] = {
60151,
},
["Divine Storm Damage"] = {
60152,
},
["审判冷却时间缩短"] = {
60153,
},
["Prayer of Mending Bounce"] = {
60154,
},
["治疗消耗降低"] = {
60155,
},
["Mind Blast Cost Reduction"] = {
60156,
},
["Shadow Word Death Crit"] = {
60157,
},
["Banner, Alliance"] = {
60161,
},
["Increase Rupture Damage"] = {
60162,
},
["Cheaper Combo Moves"] = {
60163,
},
["Lightning Bolt Crit Mana Back"] = {
60164,
},
["Lava Burst Bonus Crit Damage"] = {
60165,
},
["Water Shield Boost"] = {
60166,
},
["Spirit Link Chain Heal Boost"] = {
60167,
},
["Lightning Shield Boost"] = {
60168,
},
["Flurry Haste Speedup"] = {
60169,
},
["Corruption Triggers Crit"] = {
60170,
},
["Life Tap Bonus Spirit"] = {
60172,
},
["Shield Slam Damage Up"] = {
60173,
},
["致死打击和嗜血伤害加成"] = {
60174,
},
["Shield Wall Duration"] = {
60175,
},
["Bleed Cost Reduction"] = {
60176,
},
["血之饥渴"] = {
60177,
},
["传送攻击者"] = {
60178,
},
["坚毅"] = {
60180,
140532,
234793,
253785,
431868,
},
["奥术之流"] = {
60181,
60204,
},
["元素之怒"] = {
60188,
70829,
172869,
343190,
400473,
1249539,
},
["Banner, Side, Alliance"] = {
60189,
},
["符文亡灵雕文"] = {
60201,
},
["Ally Air Dropoff Kill Credit"] = {
60208,
},
["Silence Duration Reduction"] = {
60209,
},
["天灾之握"] = {
60212,
60231,
},
["召唤联盟传送器"] = {
60213,
},
["万神殿的圣印"] = {
60214,
},
["拉文索尔的护符"] = {
60215,
},
["蛛网精华"] = {
60218,
60221,
},
["Portal: <Any>"] = {
60223,
},
["打开军团传送门"] = {
60224,
60298,
195604,
},
["玩具 - 赛车速度光环"] = {
60225,
60228,
60230,
60232,
60237,
60238,
},
["伟大"] = {
60235,
68130,
},
["石像鬼伏击"] = {
60239,
},
["暗月卡片：幻象"] = {
60242,
},
["Blood Parrot Despawn"] = {
60243,
},
["Blood Parrot Despawn Aura"] = {
60244,
},
["棱镜套牌"] = {
60245,
},
["高尚套牌"] = {
60255,
},
["收集样本"] = {
60256,
187598,
187663,
302005,
},
["排斥符文"] = {
60258,
},
["混乱套牌"] = {
60265,
},
["死灵套牌"] = {
60276,
},
["Portal Collapse"] = {
60285,
},
["防御者的准则"] = {
60286,
},
["瓦里玛萨斯的光环"] = {
60289,
},
["Volazj Whisper: Aggro"] = {
60291,
},
["Volazj Whisper: Insanity"] = {
60292,
},
["Volazj Whisper: Slay 01"] = {
60293,
},
["Volazj Whisper: Slay 02"] = {
60294,
},
["Volazj Whisper: Slay 03"] = {
60295,
},
["Volazj Whisper: Death 01"] = {
60296,
},
["Volazj Whisper: Death 02"] = {
60297,
},
["门牙碎片"] = {
60299,
},
["邪恶狂怒"] = {
60300,
},
["陨星磨石"] = {
60301,
60302,
},
["Copy of Green Channeling"] = {
60303,
},
["组合精华"] = {
60304,
381273,
},
["巨龙之心"] = {
60305,
},
["赫尔多之痕"] = {
60306,
60307,
},
["引导灵魂"] = {
60309,
},
["投掷沸腾的魔质"] = {
60310,
},
["黑暗洞察"] = {
60311,
},
["五色巨龙之怒"] = {
60313,
60314,
},
["Northrend Non-Heroic Image Channel"] = {
60315,
},
["Northrend Heroic Image Channel"] = {
60316,
},
["爱德华的徽记之戒"] = {
60317,
},
["爱德华的洞察"] = {
60318,
},
["诺甘农的印记"] = {
60319,
256827,
},
["召回卷轴 II"] = {
60336,
},
["召回卷轴 III"] = {
60337,
},
["Airship Shield Recently Hit, small"] = {
60339,
},
["强效思维"] = {
60347,
},
["转化：泰坦神铁"] = {
60350,
},
["Mirror Image Forcecast"] = {
60351,
},
["Pilot Actions"] = {
60353,
},
["精确药剂"] = {
60354,
},
["致命打击药剂"] = {
60355,
},
["极效防御药剂"] = {
60356,
},
["极效智力药剂"] = {
60357,
},
["护甲穿透药剂"] = {
60365,
},
["闪电疾速药剂"] = {
60366,
},
["极效思维药剂"] = {
60367,
},
["水银炼金石"] = {
60396,
},
["不灭炼金石"] = {
60403,
},
["报复套牌"] = {
60404,
},
["强力炼金石"] = {
60405,
},
["时光腐蚀"] = {
60422,
60451,
},
["机械师的摩托车"] = {
60424,
60867,
61666,
61667,
114330,
},
["鬼魂状态"] = {
60426,
195299,
1239978,
},
["Teleport Visual (Legion)"] = {
60427,
},
["强酸"] = {
60428,
},
["灵魂仪式"] = {
60429,
1289045,
1289051,
1289056,
1289068,
1292466,
1293196,
1293198,
},
["死亡之钟"] = {
60436,
60437,
},
["蓝色火焰"] = {
60438,
74617,
190596,
267209,
},
["洛欧塞布的阴影"] = {
60439,
},
["盗匪的徽记"] = {
60442,
60443,
},
["迷失！"] = {
60444,
},
["掷硬币"] = {
60450,
81273,
},
["提里奥猛击心脏"] = {
60456,
},
["看看你的手气！"] = {
60458,
60476,
},
["晋升"] = {
60461,
321218,
321262,
334012,
341851,
361044,
361065,
385541,
385547,
},
["See Cloaked Alliance Peeps"] = {
60462,
},
["See Cloaked Horde Peeps"] = {
60463,
},
["Cloaked Alliance Peeps"] = {
60464,
},
["Cloaked Peeps Visual"] = {
60469,
},
["奥法之书"] = {
60471,
},
["熔炉的灰烬"] = {
60473,
60479,
},
["撤退传送门"] = {
60474,
},
["战争囚徒印记"] = {
60480,
},
["Cloaked Horde Peeps"] = {
60481,
},
["魔流钟摆"] = {
60482,
60483,
},
["裂心"] = {
60484,
377655,
377656,
},
["巨龙之魂"] = {
60485,
60486,
109475,
109707,
109726,
467861,
},
["通灵能量精粹"] = {
60487,
60488,
},
["部落涂抹"] = {
60489,
},
["蜘蛛之拥"] = {
60490,
60492,
},
["Alliance Paint Job"] = {
60491,
},
["濒死诅咒"] = {
60493,
60494,
},
["晃动普特雷斯的头颅"] = {
60496,
},
["普特雷斯的头颅"] = {
60497,
60498,
},
["失落信徒之痛"] = {
60504,
},
["失落信徒之怒"] = {
60505,
},
["失落信徒之血"] = {
60506,
},
["乌瑞恩之力"] = {
60509,
60964,
73762,
73824,
73825,
73826,
73827,
73828,
},
["护魂者"] = {
60510,
190531,
317361,
317984,
318346,
318424,
321415,
324466,
324467,
324470,
327192,
330521,
335791,
335792,
339505,
339506,
343511,
343640,
343977,
343978,
344832,
346784,
350136,
},
["强效群体传送"] = {
60516,
61225,
61239,
82104,
87999,
243495,
243496,
},
["巨魔神明护符"] = {
60517,
},
["巨魔的触摸"] = {
60518,
},
["生命火花"] = {
60519,
60520,
64210,
142676,
142694,
142695,
144876,
394552,
396306,
443176,
443177,
},
["展翼护符"] = {
60521,
},
["Alexstrasza - Whisper"] = {
60522,
},
["炮弹轰击"] = {
60523,
},
["巨龙雕像"] = {
60524,
60525,
},
["流冰之晶"] = {
60526,
},
["精华涌动"] = {
60527,
},
["虹吸魔杖"] = {
60528,
217841,
225104,
},
["谋划护符"] = {
60529,
60530,
},
["制造黑暗物质"] = {
60531,
},
["Heart Explosion Effects"] = {
60532,
},
["抓握"] = {
60533,
62707,
62708,
62711,
62712,
63535,
259037,
259038,
357070,
366082,
374588,
387987,
387988,
387992,
400672,
403009,
},
["路灯"] = {
60535,
223388,
},
["亡者之魂"] = {
60537,
60538,
},
["Sapphiron Achievement Check"] = {
60539,
},
["锁链之握"] = {
60540,
151990,
151991,
152000,
152024,
156173,
156174,
156175,
},
["Instakill Chosen Zealot"] = {
60541,
},
["痛苦冲击"] = {
60542,
},
["库尔迪拉的复仇"] = {
60545,
},
["召唤黑暗信使"] = {
60561,
60563,
},
["Summoning Stone Force Cast"] = {
60578,
},
["Summon Bunny"] = {
60579,
153766,
158465,
159082,
247290,
295023,
344206,
},
["被魅惑"] = {
60580,
1255268,
},
["Portal Effect: Shadow Vault Escape"] = {
60585,
},
["复仇长矛猛刺"] = {
60586,
},
["Recently Impaled Marker"] = {
60592,
},
["Recently Impaled Marker Clear"] = {
60594,
},
["Battle at Valhalas: Thane Banahogg's Leap Effect"] = {
60595,
},
["Low Health Trigger"] = {
60596,
},
["Brann Achivement FAIL!"] = {
60598,
},
["霜鳞护腕"] = {
60599,
},
["霜鳞头盔"] = {
60600,
},
["黑暗霜鳞护腿"] = {
60601,
},
["Arthas 1"] = {
60602,
},
["撵走乘客1"] = {
60603,
105372,
125681,
130861,
},
["黑暗霜鳞胸甲"] = {
60604,
},
["巨龙践踏者"] = {
60605,
},
["凝冰护腕"] = {
60607,
},
["凝冰头盔"] = {
60608,
},
["速度"] = {
60609,
74193,
105887,
},
["黑暗冰魂护腿"] = {
60611,
},
["Dalaran - Sewer Arena - Team Green Death Aura"] = {
60612,
},
["黑暗冰魂胸甲"] = {
60613,
},
["Dalaran - Sewer Arena - Team Gold Death Aura"] = {
60614,
},
["碾虫靴"] = {
60620,
},
["强效潜能"] = {
60621,
},
["蛛魔护腕"] = {
60622,
},
["蛛魔头盔"] = {
60624,
},
["Dalaran - Sewer Arena - Death Auras Maxed Out"] = {
60625,
},
["死疽打击"] = {
60626,
70659,
71951,
73975,
115803,
223829,
233408,
246248,
352848,
1267161,
1307112,
},
["黑暗蛛魔护腿"] = {
60627,
},
["黑暗蛛魔胸甲"] = {
60629,
},
["鳞片冰靴"] = {
60630,
},
["刺骨寒风斗篷"] = {
60631,
},
["冰冷突袭披风"] = {
60637,
},
["暮光复仇"] = {
60639,
},
["强化蛛魔外皮斗篷"] = {
60640,
},
["无尽口袋"] = {
60643,
},
["刺击胸甲"] = {
60649,
},
["达拉然泰坦神铁徽记"] = {
60650,
},
["恶毒肩甲"] = {
60651,
},
["射雕护腕"] = {
60652,
},
["解散载具"] = {
60654,
},
["夜震兜帽"] = {
60655,
},
["夜震束带"] = {
60658,
},
["致命打击护腿"] = {
60660,
},
["海洋泡沫护手"] = {
60665,
},
["虫鳞足垫"] = {
60666,
},
["碾压"] = {
60668,
158140,
229024,
235935,
250685,
250686,
251450,
254093,
254094,
257254,
260282,
260508,
270818,
272348,
272746,
273664,
278193,
283604,
283606,
283609,
283610,
289132,
289906,
292897,
295063,
296613,
296614,
297272,
297301,
299041,
299308,
303165,
303820,
307471,
307476,
313033,
313938,
317027,
317175,
326399,
334961,
356888,
358784,
358968,
358969,
372056,
401361,
1239360,
},
["蛮鳞胸甲"] = {
60669,
},
["纯净号角护肩"] = {
60671,
},
["Icecrown Bomber. Airship Shield, on self"] = {
60674,
},
["疫病撕咬"] = {
60678,
90789,
182888,
197358,
236810,
319370,
},
["制造论文"] = {
60679,
60680,
60681,
},
["邪恶爆裂"] = {
60684,
198916,
},
["杀戮"] = {
60691,
273567,
},
["强力属性"] = {
60692,
60694,
},
["剔骨者面甲"] = {
60697,
},
["剔骨者护肩"] = {
60702,
},
["剔骨者胸甲"] = {
60703,
},
["剔骨者护腕"] = {
60704,
},
["剔骨者护手"] = {
60705,
},
["剔骨者腰带"] = {
60706,
},
["超强潜能"] = {
60707,
},
["护甲衰减"] = {
60708,
},
["MOTI, Redux: Past You's Whisper to Controller - Random"] = {
60709,
},
["剔骨者护腿"] = {
60711,
},
["剔骨者战靴"] = {
60712,
},
["Visual: Grab On"] = {
60713,
259039,
},
["极效法术能量"] = {
60714,
},
["阴云头盔"] = {
60715,
},
["阴云护肩"] = {
60716,
},
["阴云护胸"] = {
60718,
},
["阴云护腕"] = {
60720,
},
["阴云裹手"] = {
60721,
},
["阴云腰带"] = {
60723,
},
["阴云护腿"] = {
60725,
},
["阴云长靴"] = {
60727,
},
["迅箭头盔"] = {
60728,
},
["迅箭护肩"] = {
60729,
},
["迅箭外套"] = {
60730,
},
["迅箭护腕"] = {
60731,
},
["迅箭护手"] = {
60732,
},
["迅箭腰带"] = {
60734,
},
["迅箭护腿"] = {
60735,
},
["迅箭长靴"] = {
60737,
},
["雷革头冠"] = {
60743,
},
["雷革护肩"] = {
60746,
},
["雷革外套"] = {
60747,
},
["雷革护腕"] = {
60748,
},
["雷革手套"] = {
60749,
},
["雷革腰带"] = {
60750,
},
["雷革护腿"] = {
60751,
},
["雷革战靴"] = {
60752,
},
["Send hate to unit"] = {
60753,
},
["重伤护腿"] = {
60754,
},
["重伤护腕"] = {
60755,
},
["亡魂胸甲"] = {
60756,
},
["亡魂之靴"] = {
60757,
},
["巨魔织造肩甲"] = {
60758,
},
["巨魔织造束带"] = {
60759,
},
["大地赐福护腿"] = {
60760,
},
["大地赐福长靴"] = {
60761,
},
["超强法术能量"] = {
60767,
},
["向南跳"] = {
60783,
},
["Rescue Craft - Pick up Fallen Pilot"] = {
60784,
60817,
},
["救助艇"] = {
60785,
},
["MOTI, Redux: Force Cast to Player of Summon Past You"] = {
60790,
},
["MOTI, Redux: Summon Past You"] = {
60791,
},
["飞跃"] = {
60793,
61934,
},
["Cloaked Peeps Visual Aura"] = {
60796,
},
["猴子的速度"] = {
60798,
},
["Summon Rescue Craft, Alliance"] = {
60801,
},
["颚骨碎裂"] = {
60802,
90908,
},
["Eject From Craft, Alliance"] = {
60805,
},
["MOTI, Redux: Past You's Whisper to Controller - Nozdormu"] = {
60807,
},
["登上营救机"] = {
60809,
},
["Visual: Thrust Spear"] = {
60810,
},
["MOTI, Redux: Past You's Whisper to Controller - Farewell"] = {
60811,
},
["MOTI, Redux: Past You's Despawn Timer"] = {
60812,
},
["WGA Phase"] = {
60815,
},
["将玩家从救助艇中弹出"] = {
60816,
},
["制造奥鲁麦斯的残骸"] = {
60820,
60822,
60823,
60824,
},
["灵魂绑定"] = {
60830,
337466,
337601,
1287685,
1287687,
1289798,
1289802,
1295456,
1304032,
1304034,
1307130,
1309987,
1309995,
1312663,
1313196,
1313204,
},
["奥鲁麦斯的残骸"] = {
60831,
},
["发条玩具猩猩"] = {
60832,
},
["暗影冲撞"] = {
60833,
60835,
60848,
60849,
179524,
179525,
179527,
183164,
183165,
185046,
185047,
185048,
185059,
190817,
190819,
197783,
199915,
199916,
199917,
199918,
201120,
201121,
201920,
224177,
227383,
227384,
233217,
236445,
236790,
236792,
236806,
236807,
237892,
237893,
237894,
237895,
237896,
237901,
237902,
240015,
240017,
242633,
242635,
242636,
244974,
260306,
260308,
260310,
260311,
260313,
262903,
262904,
263108,
263109,
263110,
275410,
277233,
277235,
277540,
277545,
277584,
277585,
277586,
284411,
284412,
288894,
288896,
288897,
288898,
293776,
293777,
294220,
294221,
294224,
296972,
296974,
296975,
308466,
308467,
310124,
312682,
312683,
312684,
312687,
312688,
314754,
314755,
314759,
329606,
361441,
361987,
425364,
1240715,
1240716,
1240719,
1240728,
1240729,
1240731,
1256530,
1256533,
1259126,
},
["Ping Alumeth Summon Bunny"] = {
60834,
},
["Reset Alumeth Bunny"] = {
60836,
},
["稳定的铜质赛车"] = {
60838,
},
["Mystery of the Infinite: Hourglass of Eternity Dies"] = {
60839,
},
["Mystery of the Infinite: Hourglass of Eternity Dies - Quest Fails"] = {
60840,
},
["Summon Rescue Craft, Horde"] = {
60843,
},
["Eject From Craft, Horde"] = {
60844,
},
["腐蚀之瓶"] = {
60846,
313108,
},
["Airship Explodes Sequence"] = {
60852,
},
["飞船爆炸"] = {
60853,
},
["Airship Explodes, BIG"] = {
60855,
},
["TF-X火箭炮塔"] = {
60856,
},
["灵魂吸取视觉效果"] = {
60857,
},
["Airship Explodes, HUGE"] = {
60860,
},
["Airship Explodes with fireball"] = {
60861,
},
["Fly State Visual"] = {
60865,
},
["胁迫之击"] = {
60870,
76716,
},
["溃烂撕咬"] = {
60873,
263074,
334301,
},
["奈辛威4000型"] = {
60874,
},
["裂纹之刺"] = {
60876,
},
["WGA Detect Invis"] = {
60877,
},
["WGA Invis"] = {
60878,
},
["Cosmetic Enchant Cast"] = {
60888,
},
["烈焰射击"] = {
60890,
142449,
468128,
},
["诺森德炼金研究"] = {
60893,
},
["护盾碾压"] = {
60897,
60899,
},
["Portal Effect: Naz'anak Exit"] = {
60905,
},
["[DND] Dalaran - Shop Keeper Greeting"] = {
60909,
60912,
60913,
60917,
61354,
},
["完成轰炸"] = {
60918,
},
["岩石雨"] = {
60919,
60923,
82738,
},
["Player Finished Sortie (DND)"] = {
60920,
},
["Generic Quest Invisibility 3"] = {
60921,
},
["Generic Quest Invisibility Detection 3"] = {
60922,
},
["Necrotic Aura Pre Warning"] = {
60929,
},
["闷烧"] = {
60935,
167398,
193209,
193210,
195188,
219589,
219594,
251445,
253018,
254384,
335099,
343642,
343646,
464538,
},
["Smolder Banner"] = {
60938,
},
["Icecrown Airship - H - Attack - 02b Cannon Explosion, Shield"] = {
60942,
},
["WGA Invis Portal"] = {
60943,
},
["狙击光环"] = {
60948,
},
["Cosmetic Fire Cast"] = {
60958,
},
["跳伞！"] = {
60959,
},
["Quest Credit - Bombardment Infantry"] = {
60961,
},
["乘坐塔楼火炮"] = {
60962,
},
["See Quest Brann Bronzebeard (TOI)"] = {
60963,
},
["Quest Credit to Player - Bombardment Infantry"] = {
60965,
},
["英勇的前锋"] = {
60966,
},
["乘坐冬拥湖载具"] = {
60968,
},
["飞毯"] = {
60969,
61451,
},
["华丽的飞毯"] = {
60971,
61309,
},
["Quest Credit - Bombardment Captain"] = {
60972,
},
["Quest Credit to Player - Bombardment Captain"] = {
60973,
},
["不祥之云"] = {
60977,
60984,
},
["邪恶之云"] = {
60978,
},
["Quest Credit - Bombardment Gargoyle"] = {
60979,
},
["Quest Credit - Bombardment Frostwyrm"] = {
60980,
},
["Quest Credit to Player - Bombardment Gargoyle"] = {
60981,
},
["Quest Credit to Player - Bombardment Frostwyrm"] = {
60982,
},
["明亮的信号弹"] = {
60983,
},
["黑暗闪电"] = {
60985,
223939,
223944,
223946,
266225,
270464,
},
["英雄勋章"] = {
60986,
},
["召唤邪恶之云"] = {
60987,
},
["冰川腰带"] = {
60990,
},
["冰川长袍"] = {
60993,
},
["冰川便鞋"] = {
60994,
},
["北极外衣"] = {
60996,
},
["北极束腰"] = {
60997,
},
["北极长靴"] = {
60998,
},
["寒鳞腰带"] = {
61000,
},
["Player Summon Bunny 01"] = {
61001,
},
["寒鳞战靴"] = {
61002,
},
["聚焦之虹的钥匙"] = {
61003,
},
["英雄聚焦之虹的钥匙"] = {
61004,
},
["Summon PC Bunny 01"] = {
61007,
},
["破冰束带"] = {
61009,
},
["破冰战靴"] = {
61010,
},
["强化辉煌光环"] = {
61011,
},
["打开聚焦之虹"] = {
61012,
},
["符文剑增效"] = {
61015,
61016,
336894,
},
["Player Summon Bunny 02"] = {
61018,
},
["快速的铜质赛车"] = {
61021,
},
["沉重的铜质赛车"] = {
61022,
},
["Alexstrasza's Gift Visual"] = {
61023,
},
["Summon PC Bunny 02"] = {
61026,
},
["Icecrown Airship - H - Attack - Cannon Ball Drop"] = {
61027,
},
["Alexstrasza's Gift Beam"] = {
61028,
},
["Camera Shake - Tremor (Short)"] = {
61029,
},
["玩具火车"] = {
61031,
61551,
},
["陈年达拉然硬干酪饼"] = {
61033,
},
["制造陈年达拉然硬干酪"] = {
61034,
},
["达拉然硬干酪饼"] = {
61035,
},
["制造达拉然硬干酪"] = {
61036,
},
["新鲜的达拉然面包"] = {
61038,
},
["制造新鲜的达拉然面包片"] = {
61039,
},
["诅咒之指"] = {
61040,
},
["残忍之拳"] = {
61041,
},
["辛达苟萨的复活"] = {
61043,
},
["一瓶达拉然红葡萄酒"] = {
61045,
},
["制造一杯达拉然红葡萄酒"] = {
61046,
},
["一瓶达拉然白葡萄酒"] = {
61047,
},
["制造一杯达拉然白葡萄酒"] = {
61048,
},
["一瓶陈年达拉然红葡萄酒"] = {
61050,
},
["制造一杯陈年达拉然红葡萄酒"] = {
61051,
},
["一桶达拉然白葡萄酒"] = {
61052,
},
["一桶达拉然红葡萄酒"] = {
61053,
},
["Eye of Eternity Zone Aura"] = {
61054,
},
["召唤白骨蜘蛛"] = {
61055,
61056,
},
["一桶陈年达拉然红葡萄酒"] = {
61057,
},
["一瓶窖藏达拉然红葡萄酒"] = {
61063,
},
["制造一杯窖藏达拉然红葡萄酒"] = {
61064,
},
["一桶窖藏达拉然红葡萄酒"] = {
61067,
},
["腐烂之踢"] = {
61080,
},
["诅咒者的灵魂"] = {
61082,
126420,
},
["Arthas 1 Forcecast"] = {
61083,
},
["召唤符文之刃"] = {
61086,
},
["僵尸大军"] = {
61088,
61089,
61098,
61099,
},
["灭火"] = {
61093,
61172,
65232,
68283,
78369,
87250,
87269,
126025,
161761,
169833,
197819,
279531,
279532,
313232,
313464,
401461,
406809,
419872,
420360,
},
["疫病冲击"] = {
61095,
73079,
78367,
194425,
},
["化身"] = {
61097,
61108,
117679,
412761,
421830,
421831,
431905,
},
["确认摧毁"] = {
61100,
},
["核心击破"] = {
61101,
},
["疫病打击"] = {
61109,
},
["机械之踢"] = {
61110,
133169,
},
["Pierced Heart Dummy"] = {
61113,
},
["阿尔萨斯消失"] = {
61114,
},
["大师的利斧铭文"] = {
61117,
},
["大师的峭壁铭文"] = {
61118,
},
["大师的巅峰铭文"] = {
61119,
},
["大师的风暴铭文"] = {
61120,
},
["Despawn Brann"] = {
61121,
},
["吞咽"] = {
61123,
61124,
93489,
},
["凋零吐息"] = {
61125,
},
["瘟疫爆炸"] = {
61126,
},
["Reported Kills"] = {
61127,
},
["诅咒教徒的兜帽"] = {
61131,
},
["踢飞"] = {
61133,
222476,
223396,
255996,
256624,
257056,
427667,
427669,
427671,
466665,
1214096,
1214120,
1214122,
1218370,
1224287,
1224289,
1235283,
1248683,
1294785,
1294795,
1294796,
1294878,
1302101,
1302102,
},
["疯狂砍劈"] = {
61143,
},
["火焰护盾"] = {
61144,
99687,
99691,
100060,
249130,
259918,
259919,
286425,
397387,
424319,
470643,
1286907,
},
["灰烬之雨"] = {
61145,
61147,
61149,
61150,
61153,
175308,
175309,
232574,
232634,
234825,
234826,
236921,
236929,
236934,
},
["黏液之流"] = {
61146,
318301,
},
["Summon Airship, Long"] = {
61151,
61152,
},
["Create Strand of the Ancients Mark of Honor (Loser)"] = {
61159,
},
["Create Strand of the Ancients Mark of Honor (WInner)"] = {
61160,
},
["吞噬打击"] = {
61162,
333600,
333601,
334246,
334247,
1216003,
1216004,
1221130,
1221131,
1264687,
},
["Icefang Prep Aura"] = {
61169,
},
["急速冻结"] = {
61170,
},
["Extinguish Fire Attempt"] = {
61173,
},
["滑行"] = {
61174,
168646,
191556,
191557,
214548,
214549,
214550,
229142,
229144,
229148,
230040,
230041,
230042,
230043,
283275,
360868,
},
["轰炸机被摧毁"] = {
61176,
},
["Periodic Proto-Landing Z"] = {
61179,
},
["Begin Approach Z"] = {
61180,
},
["凋零天灾过量"] = {
61181,
},
["排斥"] = {
61182,
138454,
138471,
206860,
214022,
216682,
217808,
362316,
403270,
403309,
403371,
403427,
439527,
448143,
448146,
450137,
451405,
463247,
463248,
},
["加速 - 永久"] = {
61183,
},
["冰冻撕咬"] = {
61185,
61186,
},
["Stun (Permanent)"] = {
61204,
157416,
},
["Cooldown: Creature Special 1 (7s)"] = {
61207,
},
["Fjorn's Anvil - Quest Invisibility 3"] = {
61208,
},
["Fjorn's Anvil - See Quest Invisibility 3"] = {
61209,
},
["Align Disk Aggro"] = {
61210,
},
["冰冷尖啸"] = {
61211,
},
["Complete Strand of the Ancients Daily Quest"] = {
61213,
},
["Snorri Casts - See Quest Invisibility 3"] = {
61218,
},
["Roll Putress Head"] = {
61219,
},
["Snorri See Invis Delay"] = {
61226,
},
["装甲雪色狮鹫"] = {
61229,
},
["装甲蓝色驭风者"] = {
61230,
},
["Portal Opened Visual"] = {
61236,
},
["召唤龙眠联军天爪龙"] = {
61240,
},
["英勇跳跃"] = {
61241,
},
["Wyrmrest Skytalon Ride Periodic"] = {
61244,
},
["骑乘龙眠联军天爪龙"] = {
61245,
},
["治疗药水点滴架"] = {
61247,
61263,
},
["塔尼布隆之力"] = {
61248,
},
["Strangulate Cooldown Reduction"] = {
61250,
},
["维斯匹隆之力"] = {
61251,
},
["割碎毁伤"] = {
61252,
},
["在轰炸机中"] = {
61253,
},
["萨塔里奥的意志"] = {
61254,
},
["陷阱冷却时间缩短"] = {
61255,
},
["Increased Focus Regeneration"] = {
61256,
},
["Runic Power Back on Snare/Root"] = {
61257,
},
["符文归还"] = {
61258,
},
["zzOLDQuest Credit to Player - War Machine"] = {
61259,
},
["治疗药水新生"] = {
61267,
},
["War Machine Explodes Sequence"] = {
61270,
},
["凶残角斗士秘药"] = {
61271,
},
["大领主的复仇"] = {
61280,
},
["飞行指令"] = {
61281,
},
["World Generic Dismount/Cancel Shapeshift"] = {
61286,
105381,
},
["Scriptcast Drake-Summon"] = {
61287,
},
["借来的扫帚"] = {
61289,
},
["[DND] Has a Borrowed Broom"] = {
61292,
},
["绿色始祖幼龙"] = {
61294,
},
["[DND] Dalaran Intellect"] = {
61296,
},
["NPC Cloak"] = {
61297,
68604,
},
["显形"] = {
61298,
},
["公共冷却时间"] = {
61304,
337502,
},
["肯瑞托奖章"] = {
61306,
194553,
},
["龙眠联军奖章"] = {
61308,
194562,
},
["银色北伐军奖章"] = {
61311,
194559,
},
["黑锋骑士团奖章"] = {
61312,
194558,
420223,
},
["紧急装弹"] = {
61313,
},
["Quest Credit 8346"] = {
61314,
},
["Increased Lava Burst Strike"] = {
61318,
},
["Jokkum Scriptcast"] = {
61319,
},
["Generic Quest Invisibility Detection 1 ON TARGET"] = {
61320,
},
["Item - Holy Shock Increased Healing"] = {
61322,
},
["Shield of the Righteous Damage"] = {
61323,
},
["Increased Lava Burst"] = {
61325,
},
["Forcecast Brann Phase Removal"] = {
61327,
},
["作战潜能"] = {
61329,
},
["Gigantic Helm Sparkle"] = {
61333,
},
["Extra Large Helm Sparkle"] = {
61334,
},
["Disenchant Visual"] = {
61335,
88962,
},
["狂心美酒"] = {
61340,
},
["Inside Cloak Dome 2 (DND)"] = {
61342,
},
["被控制"] = {
61344,
165225,
165230,
248597,
278985,
280840,
338300,
470350,
470814,
},
["Forcecast World Phase 2"] = {
61347,
},
["小食虱鸟"] = {
61348,
},
["白色小食虱鸟"] = {
61349,
},
["始祖龙宝宝"] = {
61350,
},
["小眼镜蛇"] = {
61351,
},
["爆击有时可触发治疗效果"] = {
61356,
},
["小潘"] = {
61357,
},
["Infra-green Vision, Visual Only (DND)"] = {
61358,
},
["闪电传送"] = {
61361,
},
["制造永冻薄片"] = {
61363,
},
["[DND] Smoke Trail"] = {
61364,
},
["Infra-green Turbine (DND)"] = {
61366,
},
["Waiting for Airship, Visual"] = {
61372,
},
["Bomber Granted (DND)"] = {
61373,
},
["Waiting for Airship, Horde, Self (DND)"] = {
61377,
},
["[DND] Dalaran - Book_Dwarf_01 Visual"] = {
61378,
},
["充能之击"] = {
61380,
209495,
224570,
297254,
297256,
297430,
},
["Ice Missile State"] = {
61392,
},
["See Hodir's Spear Primer"] = {
61395,
},
["[DND] Dalaran - Book Return"] = {
61397,
},
["Wear Winter Veil Hat, Green (DND)"] = {
61398,
},
["Wear Winter Veil Hat, Red (DND)"] = {
61399,
},
["Wear Winter Veil Hat, Red, Self (DND)"] = {
61400,
},
["Wear Winter Veil Hat, Green, Self (DND)"] = {
61401,
},
["[DND] Dalaran - Book_Human_01 Visual"] = {
61403,
},
["[DND] Dalaran - Book_Human_03 Visual"] = {
61404,
},
["[DND] Dalaran - Book_Human_04 Visual"] = {
61405,
},
["[DND] Dalaran - Book_Troll_02 Visual"] = {
61406,
},
["Bind"] = {
61410,
1235008,
},
["传授技能"] = {
61414,
},
["黑色花瓣"] = {
61415,
},
["杀死看守者"] = {
61416,
},
["Portal Effect: The Purple Parlor"] = {
61419,
134619,
},
["Portal Effect: The Violet Citadel"] = {
61420,
},
["熔炼"] = {
61422,
88424,
312692,
332413,
1221530,
1253079,
},
["乘坐猛犸象"] = {
61423,
},
["旅行者的苔原猛犸象"] = {
61424,
61425,
61447,
},
["无尽精神"] = {
61426,
},
["无尽速度"] = {
61427,
},
["无尽能量"] = {
61428,
139189,
342370,
},
["[DND] Dalaran - Pet Despawn"] = {
61430,
},
["[DND] Dalaran - No Pets Aura"] = {
61431,
},
["[DND] Dalaran - Pet Despawn Delay Aura"] = {
61432,
},
["打开"] = {
61437,
68395,
74569,
86131,
86306,
91261,
103864,
117500,
130969,
144528,
151824,
177803,
178964,
182420,
184012,
188889,
192505,
192508,
192579,
192580,
192582,
192583,
192584,
192585,
192586,
192587,
192588,
193119,
204387,
204835,
205169,
205170,
206573,
210002,
227316,
231495,
232354,
232397,
235647,
243028,
244721,
244728,
244872,
244875,
245414,
246394,
247060,
250569,
252694,
263315,
265685,
268310,
274612,
276259,
279904,
280126,
287476,
288658,
291577,
292445,
293074,
300415,
300464,
302865,
302870,
306424,
306940,
307168,
311333,
311806,
316387,
316390,
316391,
316392,
316393,
320139,
320424,
322097,
326508,
327209,
329044,
331656,
331657,
332171,
336558,
337509,
339475,
355378,
362293,
363159,
363989,
364162,
364185,
365236,
366103,
366666,
366765,
367217,
368069,
368089,
368090,
368092,
368093,
368094,
368095,
368096,
368098,
368099,
368100,
368867,
368920,
368921,
370039,
376196,
376635,
376808,
378417,
378748,
382571,
382579,
382580,
382581,
382582,
382583,
382584,
382585,
382586,
382587,
382588,
383606,
384832,
392391,
392543,
393518,
393536,
397917,
398409,
399308,
404574,
405669,
405674,
405680,
405682,
405683,
405684,
405687,
408917,
409451,
410841,
411576,
412740,
421833,
421860,
421862,
426196,
426267,
426293,
426508,
427649,
432024,
432338,
432479,
433810,
433820,
437005,
438787,
439051,
439214,
439215,
439216,
439217,
439218,
439219,
439220,
439221,
439222,
439223,
439224,
440078,
440081,
440353,
440359,
441193,
443524,
445454,
448807,
449098,
449936,
449976,
455956,
457036,
461223,
461486,
461749,
463397,
463758,
465320,
466220,
467241,
467260,
468394,
470435,
1216189,
1217780,
1231763,
1235645,
1237086,
1237627,
1242537,
1242542,
1243962,
1246040,
1254849,
1260250,
1260256,
1260259,
1260260,
1260262,
1260504,
1265461,
1268983,
1271364,
1271478,
1273156,
1284943,
1285451,
1288470,
1289856,
1293532,
1307536,
1308284,
1313734,
1318408,
1318414,
},
["Nass Heartbeat"] = {
61438,
},
["让哈克穆德离开"] = {
61440,
},
["让尼莫离开"] = {
61441,
},
["让德里克斯离开"] = {
61449,
},
["让莫吉蒂离开"] = {
61450,
},
["僵尸死亡"] = {
61454,
},
["Evil Teleport Visual Only"] = {
61456,
100927,
},
["肯瑞托魔仆"] = {
61457,
61472,
61478,
61479,
61486,
},
["Saurfang Slow Down (DND)"] = {
61458,
},
["重型黑色猛犸战象"] = {
61465,
61466,
61467,
},
["钻石折射瞄准镜"] = {
61468,
61471,
},
["ZP - Effects - Dispel Mechanics (DND)"] = {
61473,
},
["Increased Frost Resist 20"] = {
61477,
},
["Tatjana Dummy"] = {
61484,
},
["Tirion's Gambit Event Credit"] = {
61487,
},
["Copy of Access Control Console"] = {
61488,
},
["Drakuru Despawn Blightblood"] = {
61492,
},
["[DND] First Aid"] = {
61493,
},
["I'm a Turret (DND)"] = {
61497,
},
["I'm a Shield (DND)"] = {
61498,
},
["I'm a Launcher (DND)"] = {
61499,
},
["Turbo Vehicle (DND)"] = {
61511,
},
["Jettison Passenger (DND)"] = {
61523,
},
["防御者传送"] = {
61524,
61537,
},
["Summon Budd PET"] = {
61544,
},
["Force Cast Budd PET Summon"] = {
61545,
},
["扭曲打击"] = {
61552,
},
["水晶混乱"] = {
61555,
},
["召唤水晶纠结者"] = {
61564,
},
["闪电护盾"] = {
61570,
96414,
},
["失落者的灵魂"] = {
61571,
},
["冰霜撕咬"] = {
61572,
63118,
63563,
68246,
72004,
72120,
198120,
198121,
201957,
378756,
378760,
395797,
470208,
1248825,
1263716,
1265400,
1265402,
},
["联盟军旗"] = {
61573,
87214,
95229,
178686,
178691,
178692,
178693,
1246074,
},
["部落军旗"] = {
61574,
70535,
79064,
81679,
82259,
86591,
87093,
178685,
178687,
178688,
178689,
},
["狂怒之锤"] = {
61575,
61576,
},
["Lightning Marker Visual"] = {
61585,
},
["Lightning Marker Visual Effect"] = {
61586,
},
["活性疫病"] = {
61587,
},
["闪耀的鱼叉"] = {
61588,
},
["邪恶疫病"] = {
61589,
},
["恶魔之魂"] = {
61595,
163073,
208195,
347765,
449614,
449801,
449811,
450510,
1238675,
1238676,
1239715,
},
["[DND] Throw Axe"] = {
61602,
},
["哈瑞的轰炸机"] = {
61604,
61605,
},
["鲜血印记"] = {
61606,
61607,
206940,
206945,
224044,
224057,
253553,
305822,
1284503,
1284505,
1284506,
},
["暮光折磨消失"] = {
61608,
},
["险恶毒蛇"] = {
61609,
},
["召唤你的尸体"] = {
61612,
},
["甘休的复苏"] = {
61613,
},
["召唤塔贝沙"] = {
61615,
},
["召唤咬背者"] = {
61616,
},
["暖光"] = {
61617,
},
["触须"] = {
61618,
61619,
201178,
201300,
269430,
277141,
405697,
405701,
405767,
405831,
407737,
407742,
407743,
1278771,
},
["悲痛之心"] = {
61620,
},
["Arthas 2"] = {
61622,
},
["Arthas 3"] = {
61625,
},
["Arthas 2 Forcecast"] = {
61626,
},
["Arthas 3 Forcecast"] = {
61627,
},
["Synch Ship with Turret"] = {
61629,
},
["Increased Spell Power 26"] = {
61633,
},
["Teleport To Zone In"] = {
61637,
},
["Loaner Vehicle Speed"] = {
61646,
},
["[DND] Shoot Bow"] = {
61647,
},
["变色龙守护"] = {
61648,
210757,
},
["[DND] Dalaran Well Teleport Aura"] = {
61652,
},
["Despawn Rift"] = {
61665,
},
["北伐军的荣耀"] = {
61671,
},
["Z Check"] = {
61678,
},
["愤怒凝视"] = {
61695,
257582,
271526,
},
["扫除复活节彩蛋"] = {
61699,
},
["荣誉点数+150"] = {
61700,
},
["Summon Noblegarden Bunny Waypoint"] = {
61706,
},
["玛莫提斯的心跳声"] = {
61707,
},
["Summon Noblegarden Bunny"] = {
61708,
},
["Summon Noblegarden Bunny Aura"] = {
61709,
},
["Summon Noblegarden Bunny Visual"] = {
61710,
},
["Summon Noblegarden Bunny Controller"] = {
61712,
},
["Summon Noblegarden Bunny Shimmer"] = {
61713,
},
["兔子装"] = {
61716,
},
["开花的树枝"] = {
61717,
},
["产下复活节彩蛋"] = {
61718,
},
["复活节产生复活节彩蛋光环"] = {
61719,
},
["新近冥想"] = {
61720,
},
["Nature Portal State"] = {
61722,
},
["Spring Rabbit Periodic"] = {
61723,
},
["Spring Rabbit Jump"] = {
61724,
},
["春兔"] = {
61725,
},
["Spring Rabbit Wander"] = {
61726,
},
["召唤兔宝宝"] = {
61727,
},
["坠入爱河的春兔"] = {
61728,
},
["Threat Proc"] = {
61732,
61733,
94466,
94467,
},
["复活节小兔"] = {
61734,
},
["幻灭"] = {
61735,
},
["召唤兔宝宝花朵"] = {
61736,
},
["Illidan Kill Credit"] = {
61748,
},
["Illidan Kill Credit Master"] = {
61752,
},
["Jump Get Master's Loc"] = {
61753,
},
["制造梦境碎片"] = {
61755,
},
["Global Thermal Sapper Charge"] = {
61765,
},
["召唤火鸡"] = {
61767,
},
["火鸡开始燃烧"] = {
61768,
},
["火鸡烧尽"] = {
61769,
},
["Summon Plump Turkey Bunny"] = {
61771,
},
["Summon Plump Turkey Bunny Aura"] = {
61772,
},
["肥胖的火鸡"] = {
61773,
},
["审判范围延长"] = {
61776,
},
["镰爪"] = {
61778,
82796,
},
["Revenge for the Vargul: Challenge Issued Kill Credit"] = {
61779,
},
["火鸡的羽毛"] = {
61781,
},
["享用火鸡"] = {
61784,
},
["享用酸果蔓"] = {
61785,
61793,
},
["享用甜薯"] = {
61786,
},
["享用馅饼"] = {
61787,
},
["享用玉米馅料"] = {
61788,
61795,
},
["传递一份食物"] = {
61789,
},
["斯卡迪尔传送门"] = {
61790,
},
["享用南瓜馅饼"] = {
61794,
},
["火鸡"] = {
61796,
},
["甜薯服务"] = {
61797,
},
["Can Eat - Cranberries"] = {
61798,
},
["Can Eat - Pie"] = {
61799,
},
["Can Eat - Stuffing"] = {
61800,
},
["Can Eat - Turkey"] = {
61801,
},
["Can Eat - Yams"] = {
61802,
},
["PBTable onSpawn"] = {
61803,
},
["一客酸果蔓"] = {
61804,
61833,
},
["一客南瓜馅饼"] = {
61805,
61838,
},
["一客玉米馅料"] = {
61806,
61836,
},
["一客火鸡"] = {
61807,
61835,
},
["一客甜薯"] = {
61808,
61837,
},
["彩蛋狂热！"] = {
61810,
},
["Dozing Aura Delay"] = {
61812,
},
["火鸡填料"] = {
61813,
},
["打盹"] = {
61814,
94019,
126364,
385103,
},
["春天到了！"] = {
61815,
},
["我错了"] = {
61817,
},
["召唤花朵"] = {
61818,
},
["嘭！"] = {
61819,
61834,
260419,
303327,
407701,
407715,
407838,
407839,
419629,
419630,
419631,
419632,
449859,
449860,
449862,
471711,
1258150,
1258154,
1266340,
},
["鲜艳的彩蛋"] = {
61820,
1216789,
},
["On Plate - Cranberries, Throw Visual"] = {
61821,
},
["On Plate - Turkey, Throw Visual"] = {
61822,
},
["On Plate - Stuffing, Throw Visual"] = {
61823,
},
["On Plate - Yams, Throw Visual"] = {
61824,
},
["On Plate - Pie, Throw Visual"] = {
61825,
},
["On Plate - Eat Visual"] = {
61826,
},
["饮用"] = {
61830,
74431,
177824,
183167,
206548,
206807,
207588,
210004,
210305,
210307,
223031,
223998,
226457,
246578,
247703,
263698,
268466,
271709,
277715,
299248,
303243,
312093,
324528,
335690,
343552,
347861,
348436,
362995,
367178,
369161,
369162,
393042,
394315,
394316,
394350,
396560,
396919,
396920,
397125,
400193,
410943,
439050,
441244,
443300,
1214459,
1214520,
1214521,
1214522,
1233339,
},
["Rifle the Bodies: Create Magehunter Personal Effects Cover"] = {
61832,
},
["酸果蔓"] = {
61841,
},
["吃下火鸡"] = {
61842,
},
["玉米馅料"] = {
61843,
62050,
66038,
},
["甜薯餐"] = {
61844,
},
["南瓜馅饼"] = {
61845,
62044,
66036,
},
["分享之魂"] = {
61849,
388435,
388436,
388437,
388438,
388439,
388440,
},
["宠物看管"] = {
61853,
61854,
},
["暴雪熊宝宝"] = {
61855,
},
["红色丝质宠物绳"] = {
61856,
},
["阿波罗的绳索"] = {
61857,
},
["Arena 1 Resil"] = {
61860,
61861,
},
["气枪发射"] = {
61862,
61866,
61880,
65577,
67532,
67533,
},
["成就检查"] = {
61863,
72706,
72830,
72888,
94756,
99763,
101091,
124356,
124979,
125625,
125724,
134232,
139051,
139264,
148305,
178604,
356231,
389036,
392312,
451880,
1233487,
1276226,
1280939,
},
["烈焰火球"] = {
61864,
61865,
62697,
66878,
},
["[PH] Squirt Gun"] = {
61868,
},
["浸湿"] = {
61870,
84305,
126002,
},
["Defend the Tree!: Summon Shade of Shadumbra"] = {
61872,
},
["春天的悸动"] = {
61875,
},
["寒冰尖啸"] = {
61881,
},
["闪电之藤"] = {
61883,
61884,
61886,
61887,
63485,
63486,
76366,
76855,
},
["暮光残渣"] = {
61885,
},
["压倒能量"] = {
61888,
64637,
136913,
137553,
189540,
189541,
201464,
211836,
211848,
211851,
211856,
211857,
211858,
211859,
211860,
211865,
211866,
211868,
211869,
211934,
245404,
266180,
271705,
271711,
},
["熔解"] = {
61889,
68392,
98646,
98649,
136479,
277986,
},
["高压"] = {
61890,
61892,
63498,
63525,
63526,
260890,
338131,
378257,
378258,
461248,
461524,
461525,
1220977,
1220979,
1220985,
},
["Spirit Particles (green - Base)"] = {
61894,
},
["软壳蚌"] = {
61898,
},
["Force Reaction 1"] = {
61899,
88235,
229930,
},
["电荷充能"] = {
61900,
61901,
61902,
73559,
78949,
95793,
297257,
297308,
297311,
297334,
303078,
400879,
401223,
},
["熔化冲压"] = {
61903,
63493,
},
["Random Aggro Periodic (5 sec)"] = {
61906,
},
["Random Aggro Effect"] = {
61907,
},
["Random Aggro Periodic (10 sec)"] = {
61910,
},
["Static Disruption Visual"] = {
61914,
},
["On Plate - Cranberries, Throw Visual, Bounce"] = {
61925,
},
["On Plate - Pie, Throw Visual, Bounce"] = {
61926,
},
["On Plate - Stuffing, Throw Visual, Bounce"] = {
61927,
},
["On Plate - Turkey, Throw Visual, Bounce"] = {
61928,
},
["On Plate - Yams, Throw Visual, Bounce"] = {
61929,
},
["Turkey Vision"] = {
61931,
},
["Lightning Channel Pre-fight Visual"] = {
61942,
},
["快速冻结"] = {
61968,
61969,
61990,
62148,
62226,
64141,
64175,
64176,
77699,
77711,
77712,
77716,
93159,
126478,
245518,
},
["Flash Freeze Summon"] = {
61970,
61989,
},
["永久假死（溺水+昏迷）"] = {
61971,
},
["使用丰饶角"] = {
61972,
},
["能量符文"] = {
61973,
61974,
61975,
63513,
64320,
116011,
116014,
162112,
162113,
163299,
163301,
178775,
178776,
178777,
183158,
230249,
342130,
342172,
},
["isDead Check"] = {
61976,
},
["端庄的裙子"] = {
61980,
403604,
},
["小行星"] = {
61984,
61985,
},
["幼鹿"] = {
61991,
},
["Improved Corruption and Immolate (Updated)"] = {
61992,
},
["强化闪现"] = {
61995,
1244340,
},
["蓝色龙鹰"] = {
61996,
},
["红色龙鹰"] = {
61997,
},
["复活盟友"] = {
61999,
461621,
},
["Stinker Periodic"] = {
62000,
},
["Stinker Passive"] = {
62001,
},
["坠入爱河的臭臭"] = {
62002,
},
["Black Hole Spawn Visual"] = {
62003,
},
["心碎的臭臭"] = {
62004,
},
["召唤孤独的火鸡"] = {
62012,
},
["Cosmetic - Heartbroken"] = {
62013,
},
["火鸡击杀记录"] = {
62014,
},
["[PH] Kill Counter Visual"] = {
62015,
},
["宝珠充电"] = {
62016,
},
["坍缩"] = {
62018,
186086,
234142,
248228,
254611,
260218,
260220,
276759,
276764,
276766,
276839,
276850,
276893,
276911,
278125,
278485,
278488,
298160,
298170,
298172,
298173,
298198,
353643,
419758,
420205,
420206,
1288204,
1288205,
1288259,
},
["召唤符文"] = {
62019,
62020,
62273,
215189,
236460,
236461,
236468,
236469,
236705,
236773,
},
["[PH] Kill Counter Visual Max"] = {
62021,
},
["深呼吸"] = {
62022,
86059,
125030,
282499,
290289,
339793,
339794,
353759,
357210,
362010,
362019,
367980,
386509,
405814,
406098,
406227,
406229,
406233,
406247,
408570,
408576,
409026,
409675,
413074,
433874,
449647,
459478,
459479,
1236943,
1247728,
},
["捏拳头"] = {
62023,
},
["伸展"] = {
62024,
},
["Test of Strength 4"] = {
62025,
},
["Test of Strength Building"] = {
62026,
},
["Test of Strength Channel"] = {
62027,
},
["Test of Strength End Prerequisite"] = {
62028,
},
["底气十足！"] = {
62029,
},
["石化吐息"] = {
62030,
63980,
173175,
173176,
176470,
176473,
192269,
192270,
216065,
325030,
325031,
452926,
},
["舒筋活络！"] = {
62031,
},
["伸展肌肉"] = {
62032,
},
["刺骨之寒"] = {
62038,
62039,
62188,
66013,
136917,
136991,
136992,
137579,
137580,
144216,
166057,
200202,
202065,
210268,
243805,
334678,
342736,
342744,
356666,
356667,
356668,
377056,
386855,
413330,
413331,
428644,
428646,
},
["绿色洋娃娃"] = {
62040,
},
["节日 - 复活节召唤复活节彩蛋成就"] = {
62041,
},
["Midsummer - Ahune - DIES, Achievement"] = {
62043,
},
["慢烤火鸡"] = {
62045,
66037,
},
["制造完整的火鸡"] = {
62047,
},
["伊利达雷末日龙鹰"] = {
62048,
},
["酸果蔓酱"] = {
62049,
66035,
},
["糖心甜薯"] = {
62051,
66034,
},
["闪电元素被动"] = {
62052,
63492,
},
["脆弱皮肤"] = {
62055,
},
["岩石之握"] = {
62056,
62166,
63981,
63985,
64290,
64292,
84593,
},
["符文重击"] = {
62057,
62058,
62465,
},
["Holiday Mount Aura"] = {
62059,
},
["节日坐骑"] = {
62061,
},
["美酒节坐骑"] = {
62062,
},
["控制塔楼"] = {
62064,
},
["召唤忠诚的骡子"] = {
62067,
},
["Scare the Guano Out of Them!: Cast Spell 1 On Target's Master"] = {
62068,
},
["Test of Strength Result Anim"] = {
62072,
},
["Test of Strength Firework, small"] = {
62074,
},
["Test of Strength Firework, medium"] = {
62075,
},
["运货的骡子"] = {
62076,
255379,
},
["Test of Strength Firework, large"] = {
62077,
},
["狂暴飓风的护腕"] = {
62081,
},
["Bunny Firework Aura, large"] = {
62082,
},
["Bunny Firework Aura, medium"] = {
62083,
},
["Bunny Firework Aura, small"] = {
62084,
},
["力量试炼"] = {
62085,
},
["Test of Strength, Channel Firework, large"] = {
62086,
},
["渗透者的狡诈"] = {
62088,
},
["锃亮的靴子"] = {
62089,
},
["制造受祝福的草药包"] = {
62090,
},
["受祝福的草药包"] = {
62092,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 1"] = {
62094,
},
["神谕者喷溅"] = {
62103,
},
["图基尼的吹管"] = {
62105,
},
["Tails Up: Summon Female Frost Leopard"] = {
62108,
},
["Tails Up: Aura"] = {
62109,
},
["Tails Up: Gender Master"] = {
62110,
},
["甜蜜惊喜"] = {
62112,
},
["Force Foul Bear Carcass Sample"] = {
62113,
},
["知识之流"] = {
62114,
},
["泰坦之力"] = {
62115,
107949,
107966,
109746,
109747,
109748,
109750,
124976,
144364,
202612,
},
["Tails Up: Summon Female Icepaw Bear"] = {
62116,
},
["Tails Up: Force Leopard Summon"] = {
62117,
},
["Tails Up: Force Bear Summon"] = {
62118,
},
["清算之手"] = {
62124,
210487,
221710,
247956,
420095,
},
["吹响元素愤怒号角"] = {
62125,
},
["Force Cast Horn of Elemental Fury"] = {
62128,
},
["群星"] = {
62134,
},
["充能核心"] = {
62136,
1236824,
},
["传送到紫罗兰监狱中"] = {
62138,
62139,
},
["Captive Animal: Force Cast from Cage"] = {
62141,
},
["打开兽笼"] = {
62143,
},
["Captive Animal: Dummy from Player"] = {
62144,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 2"] = {
62145,
},
["无尽勇气"] = {
62146,
},
["Icy Touch Defense Increase"] = {
62147,
},
["Coaxing the Spirits: Thundris Windweaver's spirit 3"] = {
62149,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 1"] = {
62150,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 2"] = {
62151,
},
["Coaxing the Spirits: Sentinel Elissa Starbreeze's spirit 3"] = {
62152,
},
["Coaxing the Spirits: Taldan's spirit 1"] = {
62153,
},
["Coaxing the Spirits: Taldan's spirit 2"] = {
62154,
},
["Coaxing the Spirits: Taldan's spirit 3"] = {
62155,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 1"] = {
62156,
},
["岩肤石像鬼"] = {
62157,
333118,
},
["岩肤石像鬼符文"] = {
62158,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 2"] = {
62159,
},
["Coaxing the Spirits: Caylais Moonfeather's spirit 3"] = {
62160,
},
["Three Hammers to Break: Villain Aura"] = {
62164,
},
["探照灯"] = {
62165,
62296,
250744,
},
["Taxi to Venomspite Validate"] = {
62167,
},
["Purple New Instance Portal State"] = {
62170,
},
["[DND] Darkmoon Cannon Target Area Aura A"] = {
62171,
},
["刚从火炮中发射出来！"] = {
62172,
},
["[DND] Darkmoon Cannon Target Area Aura B"] = {
62174,
},
["不错！"] = {
62175,
},
["裂风长靴"] = {
62176,
},
["裂风护腿"] = {
62177,
},
["Darkmoon Cannon Target Area Aura C"] = {
62178,
},
["偏了！"] = {
62179,
},
["[DND] Landing Result!"] = {
62180,
},
["春季礼服"] = {
62181,
},
["Activate Lightning Orb Periodic"] = {
62184,
},
["Black Hole Trigger"] = {
62185,
1290069,
},
["充能的闪电宝珠"] = {
62186,
},
["触地得分！"] = {
62187,
},
["召唤黑洞"] = {
62189,
},
["Call Down the Thunder: Spirit Passenger Aura"] = {
62191,
},
["Cosmetic - Ribbon Trail State Visual"] = {
62192,
101511,
105561,
110643,
120522,
},
["Call Down the Thunder: Spirit Channel"] = {
62193,
},
["Call Down the Thunder: Spirit Explosion"] = {
62194,
},
["Call Down the Thunder: Vortex Bunny Whirlwind"] = {
62197,
},
["泰坦神铁护板"] = {
62201,
62202,
},
["不稳定的太阳光束"] = {
62207,
62211,
62216,
62221,
62243,
62449,
62450,
62866,
62868,
62921,
64088,
},
["光合作用"] = {
62209,
274902,
278185,
278186,
278188,
},
["法力涌动"] = {
62215,
},
["Clear Arc Lightning"] = {
62222,
},
["Bunny Firework Aura, controller"] = {
62223,
},
["冰柱"] = {
62227,
62234,
62236,
62453,
62460,
62462,
62476,
62477,
63545,
},
["漩涡范围"] = {
62232,
},
["不稳定闪电震爆"] = {
62238,
},
["明叶熔流"] = {
62239,
62251,
62252,
62262,
},
["太阳耀斑"] = {
62240,
62920,
64087,
165287,
165288,
1253367,
1254329,
1254330,
1254332,
1281876,
},
["瘫痪力场"] = {
62241,
63540,
},
["冰冻棱柱"] = {
62242,
},
["炮弹！"] = {
62244,
},
["Brightleaf Flux CD"] = {
62255,
},
["泰坦护卫"] = {
62257,
},
["Cooldown: Creature Special 1 (2s)"] = {
62258,
},
["Brightleaf Flux CD 2"] = {
62260,
},
["[DND] Tonk Target Tracker"] = {
62264,
},
["坦克目标追踪器"] = {
62265,
},
["Trigger 3 Adds"] = {
62266,
},
["死亡符文"] = {
62269,
63490,
211040,
},
["牢固治疗增幅器"] = {
62271,
},
["莱洛拉斯的火花"] = {
62272,
},
["符文之盾"] = {
62274,
62277,
63489,
63967,
},
["钢铁根须"] = {
62275,
62282,
62283,
62284,
62438,
62439,
62861,
62862,
62929,
62930,
63598,
64229,
},
["闪电之鞘"] = {
62276,
},
["闪电宝珠充能"] = {
62278,
},
["Tonk Target Participant"] = {
62280,
},
["目标自毁"] = {
62281,
},
["荆棘虫群"] = {
62285,
62931,
63239,
63552,
64060,
64071,
64072,
64073,
},
["焦油"] = {
62286,
62287,
111731,
111732,
111733,
111734,
111735,
115613,
377695,
377703,
},
["Tar Passive"] = {
62288,
},
["燃烧着的焦油"] = {
62290,
},
["Call Down the Thunder: Spirit Channel Effect"] = {
62291,
},
["宇宙重击"] = {
62293,
62295,
62301,
62304,
62311,
64596,
64597,
64598,
138229,
138232,
252630,
252634,
366689,
},
["霍迪尔之怒"] = {
62297,
62533,
},
["Cosmic Smash Visual State"] = {
62300,
},
["投射巨石"] = {
62306,
},
["撞锤"] = {
62308,
62345,
62376,
},
["Call Down the Thunder: Vortex Beam"] = {
62313,
},
["Cosmetic - Abolish Magic (visual only)"] = {
62314,
},
["倒刺射击"] = {
62318,
217200,
246152,
284228,
284253,
284254,
284255,
284257,
284258,
325234,
420474,
1282660,
1302769,
},
["敏锐光环"] = {
62320,
221741,
221744,
1250745,
1250746,
},
["符文打击"] = {
62322,
210764,
274773,
316239,
317198,
},
["钩枪射击"] = {
62323,
472490,
},
["投掷乘客"] = {
62324,
195628,
},
["卑鄙攻击"] = {
62326,
},
["符文闪电"] = {
62327,
62445,
199770,
199823,
},
["符文治疗"] = {
62328,
62446,
},
["盾牌重击"] = {
62332,
62420,
203360,
204041,
204311,
204312,
204313,
204319,
241774,
345109,
345188,
345189,
1217857,
},
["钩枪射击光环"] = {
62336,
},
["石化树皮"] = {
62337,
62379,
62933,
164713,
},
["符文屏障"] = {
62338,
280010,
280132,
287976,
287978,
},
["已装载乘客"] = {
62340,
},
["音速之矛"] = {
62342,
},
["岩石之拳"] = {
62344,
456438,
},
["蒸汽冲刺"] = {
62346,
62355,
64871,
64872,
67797,
67798,
160194,
160195,
183923,
248783,
},
["Black Hole Target Visual"] = {
62348,
},
["生拌狼肉糜"] = {
62350,
},
["断骨"] = {
62354,
62356,
146744,
146899,
146901,
146906,
147200,
147201,
147202,
147203,
149537,
157354,
},
["开炮"] = {
62358,
442347,
},
["防空导弹"] = {
62363,
64979,
88669,
},
["熔化"] = {
62373,
62530,
62531,
64902,
64969,
155223,
155224,
155225,
288527,
372538,
451095,
1235402,
},
["被追踪"] = {
62374,
},
["速度提升"] = {
62375,
},
["Puppet Strings 1"] = {
62377,
},
["Puppet Strings 2"] = {
62378,
},
["强效角斗士铭文"] = {
62384,
},
["明叶精华"] = {
62385,
62968,
65585,
},
["石树精华"] = {
62386,
},
["铁枝精华"] = {
62387,
62713,
},
["传送距离"] = {
62388,
},
["召唤闪电宝珠"] = {
62391,
267356,
},
["闪电毁灭"] = {
62392,
62393,
385064,
385065,
387623,
388115,
391940,
},
["烈焰爆发"] = {
62396,
63847,
144464,
148828,
148875,
167706,
173612,
173615,
177291,
177785,
179898,
191288,
218325,
260340,
269847,
269849,
280113,
305710,
307115,
307117,
307129,
460903,
460904,
460916,
},
["Aura of Celerity Visual"] = {
62398,
},
["回路过载"] = {
62399,
},
["弹幕"] = {
62400,
62401,
93520,
93557,
93558,
93564,
93566,
96343,
96344,
96345,
173273,
173300,
219848,
219849,
219990,
},
["爆炸诱饵2.0"] = {
62405,
},
["轻灵之油"] = {
62408,
62409,
},
["水上行走药剂"] = {
62410,
},
["煽火"] = {
62412,
178456,
383845,
383846,
426950,
429617,
444318,
},
["清洁火花塞"] = {
62416,
},
["调整传动装置"] = {
62419,
},
["清洁火花塞！"] = {
62422,
},
["煽火！"] = {
62423,
},
["更换传动装置！"] = {
62424,
},
["动力转移：武器系统"] = {
62425,
},
["动力转移：传动系统"] = {
62426,
},
["装入发射篮"] = {
62427,
62428,
},
["吸收火焰"] = {
62430,
76068,
81196,
},
["开始检修"] = {
62432,
62472,
},
["攻城车检修指南"] = {
62433,
},
["退出帮助模式"] = {
62434,
},
["引擎增效"] = {
62435,
},
["愤怒之焰"] = {
62436,
400965,
404276,
404303,
419066,
419504,
429848,
432070,
},
["强化钢铁根须"] = {
62440,
63601,
},
["土灵腿甲片"] = {
62447,
62448,
},
["制造霜霜的项圈"] = {
62456,
},
["额外符文能量"] = {
62458,
},
["寒冰锁链符文之力"] = {
62459,
},
["雪流"] = {
62463,
398721,
398722,
398734,
398735,
398736,
398737,
398738,
398739,
433364,
433365,
433373,
433374,
433375,
433376,
433377,
433378,
1234314,
1235841,
1266178,
1266193,
},
["安全区域"] = {
62464,
65705,
88350,
},
["震耳雷霆"] = {
62470,
},
["速度提高"] = {
62471,
},
["装填弹药"] = {
62473,
},
["系统关闭"] = {
62475,
},
["冰冻重击"] = {
62478,
62867,
63511,
63512,
64544,
64545,
},
["抓住箱子"] = {
62479,
62482,
67372,
67387,
},
["榴弹"] = {
62480,
62481,
},
["Stonebark's Essence Channel"] = {
62483,
},
["铁枝的精华引导"] = {
62484,
},
["明叶的精华引导"] = {
62485,
65587,
},
["投掷榴弹"] = {
62486,
62487,
171720,
},
["激活构造体"] = {
62488,
63850,
221560,
221612,
},
["燃铁"] = {
62489,
68605,
},
["投射燃铁桶"] = {
62490,
},
["泰达希尔树苗"] = {
62491,
62498,
62499,
62504,
},
["震荡榴弹"] = {
62492,
62645,
262282,
262284,
262287,
281621,
463785,
463786,
463790,
463796,
},
["震荡电球"] = {
62493,
},
["液态燃铁"] = {
62494,
62496,
},
["可收集"] = {
62495,
},
["Final Flame Quest Complete"] = {
62497,
},
["sdfds"] = {
62500,
},
["击碎宝箱"] = {
62501,
62502,
},
["控制鱼叉炮"] = {
62503,
},
["鱼叉炮射击"] = {
62505,
62509,
63045,
},
["野火瓶"] = {
62506,
},
["统御之触"] = {
62507,
62565,
360382,
360430,
},
["丹莫罗熊宝宝"] = {
62508,
},
["提瑞斯法蝙蝠宝宝"] = {
62510,
62545,
62547,
},
["Of Their Own Design: Bathran's Corpse Fire"] = {
62511,
},
["Force Moonstalker Hair"] = {
62512,
},
["杜隆塔尔蝎子"] = {
62513,
62679,
},
["报警发条机器人"] = {
62514,
},
["Force Moonstalker Hair Dummy"] = {
62515,
},
["艾尔文小羊羔"] = {
62516,
62703,
62704,
},
["艾露恩的气息"] = {
62517,
},
["Elune's Presence Dummy"] = {
62518,
},
["自然协调"] = {
62519,
210590,
},
["Attuned to Nature 25 Dose Reduction"] = {
62521,
},
["Attuned to Nature 2 Dose Reduction"] = {
62524,
},
["Attuned to Nature 10 Dose Reduction"] = {
62525,
},
["符文爆裂"] = {
62526,
62527,
},
["艾欧娜尔之触"] = {
62528,
62892,
},
["监护者之握"] = {
62532,
},
["Harpoon Shot Dummy"] = {
62534,
},
["青蛙的吻"] = {
62536,
},
["青蛙的爱"] = {
62537,
},
["Healthy Spore Visual"] = {
62538,
},
["弹射乘客 2"] = {
62539,
64630,
},
["Ride Vehicle (Rope)"] = {
62540,
256491,
},
["强效信息素"] = {
62541,
64321,
},
["莫高雷小陆行鸟"] = {
62542,
62585,
62586,
},
["刺击"] = {
62544,
64588,
66479,
68505,
101031,
269900,
279461,
323390,
325240,
414943,
453142,
},
["灰木湖中的少女变形"] = {
62550,
445881,
},
["召唤灰木之剑"] = {
62554,
},
["自动生长"] = {
62559,
77354,
179049,
},
["沙滩蟹"] = {
62561,
62587,
62588,
},
["埃门谷花苗"] = {
62562,
},
["[DND] Scourge Minion Effect"] = {
62567,
},
["Lifebinder's Gift Summon"] = {
62568,
62869,
},
["生命缚誓者的礼物"] = {
62572,
64185,
92916,
},
["卡住长枪"] = {
62573,
},
["疣无忧唇膏"] = {
62574,
445525,
},
["碎盾"] = {
62575,
62626,
64342,
64590,
64595,
64686,
65147,
66480,
68504,
125492,
125493,
125506,
125507,
300626,
},
["Lifebinder's Gift Visual"] = {
62579,
},
["长疣了！"] = {
62581,
},
["Healthy Spore Summon - NW"] = {
62582,
},
["缚命治疗"] = {
62584,
},
["Creature - Healthy Spore Summon (NE)"] = {
62591,
},
["Creature - Healthy Spore Summon (SE)"] = {
62592,
},
["Creature - Healthy Spore Summon (SW)"] = {
62593,
},
["暴风城冠军的旗帜"] = {
62594,
62727,
62728,
},
["暴风城候选者的旗帜"] = {
62595,
},
["暴风城勇士的旗帜"] = {
62596,
},
["树妖之矛"] = {
62599,
},
["长枪攻击！"] = {
62607,
387155,
},
["银色侍从"] = {
62609,
258663,
},
["杜隆塔尔蝎刺"] = {
62610,
},
["Summon Scripted Hippogryph"] = {
62616,
},
["Forcecast Summon Scripted Hippogryph"] = {
62617,
},
["真言术：障"] = {
62618,
81782,
115725,
146810,
204756,
204760,
},
["信息素"] = {
62619,
122835,
123092,
123100,
123109,
123118,
123808,
128573,
129815,
129817,
130662,
357145,
357149,
},
["TAR Pedestal - Trainer, Death Knight"] = {
62621,
},
["TAR Pedestal - Runeforge"] = {
62622,
},
["阳光"] = {
62623,
62872,
64201,
78808,
122780,
122782,
122789,
},
["点燃碎矛物资"] = {
62624,
},
["大地猛击"] = {
62625,
74639,
74640,
120023,
125315,
125316,
126005,
133238,
150770,
150790,
150793,
150794,
187032,
187035,
188160,
193056,
193088,
193093,
196152,
200776,
208689,
211949,
212723,
217326,
218793,
218794,
218795,
224665,
226423,
247914,
252617,
303202,
309674,
310617,
332708,
341441,
361211,
378039,
378047,
449295,
449300,
449308,
449317,
1315268,
},
["NPC Hit Buffs"] = {
62627,
},
["自我恐惧"] = {
62628,
68326,
},
["献上礼品"] = {
62629,
},
["NPC - Fight Timer Expire Trigger"] = {
62638,
},
["Storm Lasher Visual"] = {
62639,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
