local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "zhCN" then return end

local spells = {
["坚韧魔线"] = {
274973,
279182,
},
["炽焱附体"] = {
274975,
},
["生命球"] = {
274978,
274980,
274982,
1240636,
1240640,
},
["充血寄生虫"] = {
274983,
275053,
},
["战斗打断"] = {
274985,
274987,
274988,
},
["终级喷发"] = {
274989,
},
["破裂损伤"] = {
274990,
274999,
},
["腐败之水"] = {
274991,
275014,
275051,
},
["强化鲜血"] = {
274994,
},
["召唤凯瑟琳"] = {
274995,
274996,
277984,
277985,
},
["Armor Visual - Shaman - Rank 1"] = {
274997,
},
["Armor Visual - Shaman - Rank 2"] = {
275001,
},
["Kul Tiras Arena VO Cooldown Aura"] = {
275002,
},
["朗姆酒呕吐"] = {
275003,
},
["Armor Visual - Shaman - Rank 3"] = {
275005,
},
["喋喋回声"] = {
275008,
},
["Ping Gilnean Refugee RP"] = {
275016,
},
["淤血之池"] = {
275017,
},
["持有手枪"] = {
275018,
},
["骑乘狮鹫"] = {
275021,
293087,
293092,
298495,
298497,
304498,
326307,
373563,
421770,
},
["滚桶冲锋"] = {
275022,
275023,
420946,
420947,
420948,
420951,
420956,
420958,
420967,
420979,
422052,
422055,
423420,
459776,
459779,
460965,
460966,
461998,
470015,
470022,
472781,
1215616,
1216692,
},
["巨兽咀嚼"] = {
275026,
},
["凝结腐化"] = {
275027,
275057,
275061,
},
["Void Portal (Caster Summon)"] = {
275028,
},
["Activate Summon Swarm"] = {
275030,
},
["Deactivate Summon Swarm"] = {
275031,
},
["蓝宝石的阿玛莱纳"] = {
275032,
},
["8.0 Carry Barrel - Hozen"] = {
275033,
},
["兽性嗥叫"] = {
275034,
333929,
1223079,
},
["寒霜之咬"] = {
275037,
},
["泽斯吉尔海潮长枪"] = {
275041,
275042,
},
["邦桑迪的忿怒"] = {
275046,
},
["邦桑迪之语"] = {
275047,
301757,
},
["深渊信徒"] = {
275050,
275116,
},
["震动缰绳"] = {
275052,
},
["卡格瓦之怒"] = {
275054,
},
["生成寄生虫"] = {
275055,
442261,
},
["传送：劫掠港"] = {
275058,
},
["石花"] = {
275059,
},
["鲜血膨胀"] = {
275064,
275065,
},
["超安全电化羊驼拉索"] = {
275066,
275071,
275073,
},
["治疗精华"] = {
275083,
},
["默许宝石"] = {
275089,
},
["哨兵的支援"] = {
275093,
},
["Face Dest"] = {
275101,
},
["Generate Event"] = {
275104,
275106,
},
["Vugthuth Cosmetic Skirt"] = {
275108,
},
["腐化之爪"] = {
275110,
},
["疾病挥砍"] = {
275112,
},
["General Trigger 66"] = {
275117,
},
["General Trigger 88"] = {
275119,
},
["合成深渊碎片"] = {
275121,
},
["隐形合剂"] = {
275122,
276676,
276702,
280850,
280863,
280864,
280871,
},
["吸血鬼落地"] = {
275124,
275126,
},
["Really Go Fishin' Credit"] = {
275125,
},
["吸血鬼隐形"] = {
275127,
280355,
},
["携带着鱼"] = {
275128,
},
["臃肿肥胖"] = {
275129,
},
["吸血鬼起飞"] = {
275130,
},
["迅捷的哈利"] = {
275131,
},
["General Trigger 89"] = {
275134,
},
["General Trigger 90"] = {
275136,
},
["P3 Transition Visual"] = {
275138,
275151,
275152,
275153,
},
["召唤闪目"] = {
275139,
275202,
280616,
},
["符文外皮"] = {
275140,
},
["Armor Visual - Footman - Rank 1"] = {
275141,
},
["Armor Visual - Footman - Rank 2"] = {
275142,
},
["Armor Visual - Footman - Rank 3"] = {
275143,
},
["吉安娜过场"] = {
275145,
275146,
281359,
281361,
},
["联盟选择"] = {
275150,
285975,
},
["沉默寂静"] = {
275154,
301952,
},
["破裂喷射"] = {
275155,
275157,
},
["祖乔斯古尔的召唤"] = {
275158,
275161,
275163,
275218,
275348,
275349,
},
["硬化血脉"] = {
275165,
275182,
275189,
275191,
275193,
},
["Ping Jaina"] = {
275167,
},
["抽打"] = {
275168,
317511,
},
["Drill, Baby, Drill (Up)"] = {
275169,
},
["不可阻挡的腐化"] = {
275173,
275204,
},
["音波轰鸣"] = {
275175,
275177,
},
["Drill, Baby, Drill (Down)"] = {
275176,
},
["珠光喷射"] = {
275179,
275181,
},
["黄沙喷吐"] = {
275183,
411158,
},
["玛法里奥回归"] = {
275185,
},
["Ping Night Elf Refugee RP (Bank)"] = {
275187,
},
["Personal Phase"] = {
275195,
275198,
283674,
283694,
284681,
290300,
331052,
},
["变大的心脏"] = {
275203,
275205,
275209,
},
["Armor Visual - Knight - Rank 1"] = {
275206,
},
["Armor Visual - Knight - Rank 2"] = {
275207,
},
["Armor Visual - Knight - Rank 3"] = {
275208,
},
["Carry Crate"] = {
275211,
284050,
284903,
},
["等分打击"] = {
275212,
},
["虚空奉献"] = {
275213,
},
["吸血鬼屏障"] = {
275214,
},
["吸血鬼冲击"] = {
275221,
275674,
280340,
},
["精灵吐息"] = {
275222,
280620,
280621,
280622,
},
["Cosmetic - SitHigh and Drink Breakable (Tankard)"] = {
275224,
},
["Armor Visual - Rifleman - Rank 1"] = {
275225,
},
["Armor Visual - Rifleman - Rank 2"] = {
275226,
},
["Armor Visual - Rifleman - Rank 3"] = {
275227,
},
["Cosmetic - Eel Submerged"] = {
275229,
},
["解放村民"] = {
275237,
},
["荆棘牢笼"] = {
275241,
},
["Countdown to Despawn"] = {
275247,
},
["Fire Visual Yaungol 1"] = {
275249,
},
["Summon Void Elf - Rogue"] = {
275250,
},
["Summon Void Elf - Hunter"] = {
275251,
},
["Summon Void Elf - Priest"] = {
275252,
},
["Death Visual"] = {
275253,
275380,
},
["放下艾泽里特"] = {
275257,
},
["Armor Visual - Priest - Rank 1"] = {
275259,
},
["Armor Visual - Priest - Rank 2"] = {
275260,
},
["Armor Visual - Priest - Rank 3"] = {
275261,
},
["投入虚空"] = {
275265,
},
["飞行钓鱼"] = {
275266,
},
["Fire Visual Yaungol 2"] = {
275267,
},
["Shadow Visual Mogu 1"] = {
275268,
},
["Spore Credit"] = {
275272,
},
["Bunny - Void"] = {
275273,
},
["Ride Void Portal  Bunny"] = {
275274,
},
["Seat 1 Void Bunny"] = {
275275,
},
["收集艾泽里特"] = {
275278,
},
["正在收集……"] = {
275279,
275280,
278722,
278723,
311733,
311734,
312965,
312966,
377887,
401199,
438781,
1295768,
1295784,
1295787,
},
["虚空传送门已打开"] = {
275282,
},
["Cosmetic - Void Hands + UseStanding"] = {
275283,
},
["到达阿塔达萨"] = {
275288,
},
["Carry Treasure Chest (Zandalari, Gold) - Goblin"] = {
275293,
},
["召唤戴勒琳"] = {
275294,
},
["传送到忘忧宫"] = {
275299,
},
["找到加里维克斯"] = {
275303,
},
["Summon Gallywix's Hobgoblin (Wild)"] = {
275304,
},
["Summon Gallywix (Wild)"] = {
275305,
},
["解开……"] = {
275306,
281256,
281257,
},
["试着打开斯威提的箱子"] = {
275309,
},
["召唤魔导师乌布里克"] = {
275312,
},
["自然之风"] = {
275322,
275323,
408421,
},
["移除外壳"] = {
275331,
305393,
},
["推动海洋贝壳"] = {
275332,
},
["Dummy Interact"] = {
275333,
},
["狂雷奔涌"] = {
275336,
},
["光明喷射"] = {
275342,
},
["暗夜喷射"] = {
275343,
},
["黑化冲击"] = {
275345,
},
["刚硬甲壳"] = {
275350,
275351,
275352,
275354,
},
["共鸣之柱"] = {
275360,
275362,
},
["雷霆震怒"] = {
275363,
275365,
},
["一个微型巫毒面具"] = {
275369,
},
["灾难瀑流"] = {
275372,
275376,
275378,
1261124,
1261125,
},
["灰烬元素"] = {
275385,
},
["火花元素"] = {
275386,
},
["Ping Night Elf Refugee RP (Tavern)"] = {
275392,
},
["爆破潜能"] = {
275395,
275398,
388827,
1246030,
1246032,
},
["8.0 Raid World Boss Bonus Roll"] = {
275396,
275399,
275400,
275401,
275402,
275403,
275404,
275405,
},
["深渊光环"] = {
275397,
},
["8.0 Raid World Boss - Bonus Roll Prompt"] = {
275407,
275408,
275409,
275411,
275413,
275414,
275415,
275416,
},
["闪点"] = {
275425,
275429,
387259,
387263,
428019,
431708,
},
["次级食尸鬼"] = {
275430,
1242998,
1254252,
1255830,
1277098,
1282535,
1294026,
1294029,
1294180,
},
["提高格挡几率"] = {
275434,
},
["艾泽里特之枪"] = {
275435,
275447,
},
["Carry Drink Tray"] = {
275437,
275444,
278078,
281012,
},
["熔火之颚"] = {
275442,
419374,
},
["微型潜水盔"] = {
275446,
},
["火山嗥叫"] = {
275453,
275455,
275457,
},
["召唤艾泽里特元素"] = {
275454,
},
["恶馋亡灵"] = {
275460,
275461,
},
["邪恶炸弹"] = {
275462,
},
["神圣启示"] = {
275463,
275466,
275468,
275469,
387808,
387810,
387812,
},
["血肉兽陷阱"] = {
275464,
275465,
},
["内视之光"] = {
275477,
275481,
275483,
342809,
342813,
344009,
386553,
386556,
386568,
},
["起爆"] = {
275479,
},
["巨魔森林咖啡馆：赞达拉面具之眼"] = {
275482,
},
["大惊喜！"] = {
275486,
318791,
318859,
318873,
320566,
},
["戈霍恩的腐蚀"] = {
275487,
},
["扩散之泉"] = {
275488,
275495,
275499,
275502,
},
["艾泽里特动荡"] = {
275491,
275493,
275494,
},
["重建能量矩阵"] = {
275492,
},
["不屈审判"] = {
275496,
},
["Cosmetic - Water Splash on Landing Interrupt (Small)"] = {
275508,
},
["环轨精准"] = {
275509,
275514,
275517,
},
["World PvP - New Bounty Horde Sound Only"] = {
275512,
},
["World PvP - New Bounty Alliance Sound Only"] = {
275513,
},
["放置鲜血元素"] = {
275515,
275516,
},
["Spawn Bwonsamdi"] = {
275522,
},
["艾泽里特喷涌"] = {
275523,
},
["衣柜故障"] = {
275524,
275565,
},
["邦桑迪在场"] = {
275525,
},
["力量的考验"] = {
275529,
275531,
275532,
275540,
385008,
385009,
385012,
385013,
},
["服饰残留"] = {
275530,
},
["Ping Night Elf Refugee RP (Auction House)"] = {
275535,
},
["Summon Gyrocopter Vehicle"] = {
275538,
},
["暗影深渊"] = {
275541,
275542,
275544,
},
["调校通话频道"] = {
275547,
},
["确认设备定向"] = {
275548,
},
["和小鲸共游"] = {
275550,
},
["General Trigger 3 to Vehicle"] = {
275551,
},
["灵魂呼唤"] = {
275555,
},
["戈霍恩低语"] = {
275556,
},
["沃顿爆炸场景"] = {
275559,
},
["炽燃刺激"] = {
275560,
},
["炽烈之皮"] = {
275561,
275562,
},
["麻木之手"] = {
275566,
},
["束缚水晶冲击"] = {
275567,
},
["厚重毛皮"] = {
275573,
},
["Keeshan - Hold  Rifle"] = {
275575,
},
["Earth Visual 3"] = {
275578,
},
["Fire Visual Ogre 1"] = {
275579,
},
["Void FX"] = {
275580,
275586,
},
["Ping Umbric - Ready To Leave"] = {
275582,
},
["蟾蜍飞弹"] = {
275585,
},
["进入虚空"] = {
275587,
280944,
303852,
},
["传送到风之救赎号"] = {
275590,
},
["Cosmetic - Ready Rifle Upper (Breakable)"] = {
275595,
},
["“飞升”"] = {
275598,
},
["召唤戈比什·切械"] = {
275599,
},
["Trigger Whale Shark Attack"] = {
275600,
},
["Kill Credit: Kua'fon"] = {
275601,
},
["漫长祈祷"] = {
275602,
391209,
},
["纯粹恐惧"] = {
275607,
390919,
},
["吃草"] = {
275610,
449763,
1295094,
},
["艾泽里特烟雾"] = {
275613,
275614,
275616,
},
["投掷气泡"] = {
275615,
},
["Troll Forest Cafe: Lightning & Thunder"] = {
275618,
},
["Deadliest Cache: Summon Finale"] = {
275622,
},
["纳沙塔尔鲜血巨蛇"] = {
275623,
},
["Guzbert Return Scene"] = {
275625,
},
["神殿之息"] = {
275630,
275633,
275640,
275646,
275660,
275661,
275662,
275666,
},
["碾压打击"] = {
275632,
275670,
275672,
275689,
387951,
387952,
387953,
387954,
},
["_JKL - Scaling Test"] = {
275635,
},
["灼足者"] = {
275636,
275638,
275639,
275644,
275650,
275653,
},
["投掷树叶"] = {
275641,
},
["投掷火球"] = {
275649,
},
["Cosmetic - Stand and Drink Breakable (Tankard)"] = {
275652,
},
["冰霜投掷"] = {
275659,
},
["骇人咆哮"] = {
275671,
},
["冰霜驱逐"] = {
275675,
304213,
371979,
},
["Lever Test"] = {
275676,
},
["艾泽里特地狱火"] = {
275678,
},
["被偷走的箱子"] = {
275679,
},
["巨石重击"] = {
275680,
},
["不羁之怒"] = {
275681,
},
["奖励征服点数"] = {
275682,
},
["Ping Night Elf Refugee RP (Landscaper Ed)"] = {
275683,
},
["山羊重踢"] = {
275688,
},
["疯狂梦境"] = {
275690,
275717,
275718,
},
["召唤狂风之心载具"] = {
275691,
278168,
},
["召唤弗林·法温德"] = {
275695,
283812,
283813,
430243,
430244,
},
["毁灭思维"] = {
275700,
},
["种植南瓜"] = {
275711,
275714,
275715,
},
["火焰之弓"] = {
275719,
},
["激活传送器"] = {
275721,
310196,
},
["被诅咒者的低语"] = {
275722,
275725,
275726,
},
["Play Scene: Arrival at Daelin's Gate"] = {
275723,
275728,
},
["Deadliest Cache: Desummon Finale"] = {
275730,
},
["火箭兵NX-01高跳靴"] = {
275731,
},
["持有南瓜"] = {
275732,
},
["Cosmetic - House Smoke"] = {
275734,
},
["Facing Channel"] = {
275736,
},
["召唤狂风之心"] = {
275741,
},
["镰刀"] = {
275746,
296436,
327953,
343616,
343617,
343619,
343620,
343621,
},
["麻痹之牙"] = {
275748,
},
["检测伊格瑞达的任务是否完成"] = {
275751,
},
["Test Dummy Aura - BJI"] = {
275754,
},
["便携示踪之眼"] = {
275755,
},
["爆破腐化"] = {
275756,
275759,
275781,
},
["Rocket Boots: Smoke & Ground Effect"] = {
275763,
},
["敏捷的爬虫"] = {
275772,
},
["多刺荆棘"] = {
275776,
},
["Sethrak Missiles (Spiral Vortex - FINAL EXPLOSION)"] = {
275780,
},
["背着笛子"] = {
275785,
},
["大型炸弹"] = {
275786,
275799,
275800,
275803,
275805,
},
["Ping Night Elf Refugee RP (Farmer Wollerton)"] = {
275787,
},
["Boon of Gonk: Hearbeat Ping"] = {
275788,
},
["抱齿兽魔精"] = {
275790,
},
["Cancel Krag'wa Mojo"] = {
275791,
},
["熔火光环"] = {
275797,
275798,
345521,
345522,
},
["传送：普罗德摩尔要塞"] = {
275801,
},
["火箭兵NX-02高跳靴"] = {
275827,
},
["Cosmetic - Smoking Feet"] = {
275830,
},
["Mortar Protection Aura"] = {
275831,
275856,
},
["Ping Questgivers"] = {
275833,
},
["钉刺之毒覆膜"] = {
275835,
},
["钴蓝翼手龙"] = {
275837,
},
["捕获的沼泽追猎者"] = {
275838,
},
["腐化计量"] = {
275839,
},
["沃顿奈破沙者"] = {
275840,
},
["远征队群居血虱"] = {
275841,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Breakable"] = {
275842,
},
["潮汐之怒冲击"] = {
275843,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Effect"] = {
275845,
},
["Summon Spirit Vehicle"] = {
275851,
},
["阿戈罗克迫击炮"] = {
275852,
275870,
},
["帕库之风"] = {
275857,
286408,
},
["薄暮维克雷斯狮鹫"] = {
275859,
},
["坚不可破"] = {
275860,
275864,
275867,
},
["斯托颂眺海狮鹫"] = {
275866,
},
["普罗德摩尔观潮狮鹫"] = {
275868,
},
["Energy Bar Cosmetics"] = {
275872,
},
["闪电皮肤"] = {
275874,
},
["火箭靴：柯达的火箭"] = {
275875,
},
["未知装置"] = {
275876,
},
["Zandalari Mask 01"] = {
275878,
},
["Sit + Hold Sign"] = {
275879,
},
["切削之风"] = {
275880,
328540,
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
["大型清扫机器人"] = {
275884,
275885,
},
["Ping Flynn, Reached Chest"] = {
275890,
},
["决斗投降"] = {
275891,
},
["内力澎湃"] = {
275892,
275893,
275894,
},
["吉布尔的撕裂"] = {
275895,
},
["影中利刃"] = {
275896,
279752,
279754,
},
["火花皮肤"] = {
275900,
},
["超强持久"] = {
275901,
},
["Simon Confronted"] = {
275902,
},
["猪鼻子"] = {
275903,
},
["找到尸体"] = {
275904,
},
["扭曲之爪"] = {
275906,
275908,
275909,
},
["Ping Flynn, Take Chest"] = {
275910,
},
["涡轮松露"] = {
275911,
},
["Ping Undead Refugee RP"] = {
275912,
},
["重启安全警卫"] = {
275913,
},
["恢复起源重组引擎"] = {
275914,
},
["邦桑迪的交易"] = {
275915,
275916,
284245,
288186,
289422,
289424,
289918,
},
["凛风怒号"] = {
275917,
275918,
403319,
410247,
},
["Door Click Prevention"] = {
275920,
},
["寒冰喷吐"] = {
275923,
392724,
},
["黑暗堕落者之拥"] = {
275924,
275926,
},
["锯齿旋风"] = {
275927,
275993,
},
["苦痛衰败"] = {
275929,
275930,
275931,
},
["沸腾之力"] = {
275934,
275935,
275936,
},
["熔火胆汁"] = {
275940,
},
["劫掠港至旗舰"] = {
275954,
},
["劫掠港至舰船"] = {
275955,
},
["旗舰至劫掠港"] = {
275956,
},
["舰船至劫掠港"] = {
275957,
},
["舰船至旗舰"] = {
275958,
},
["旗舰至舰船"] = {
275959,
},
["白骨呕吐"] = {
275960,
},
["Spawn Scaling"] = {
275961,
},
["大地喷吐"] = {
275962,
411162,
},
["Armor Visual - Raider - Rank 1"] = {
275963,
},
["Armor Visual - Raider - Rank 2"] = {
275964,
},
["Armor Visual - Raider - Rank 3"] = {
275965,
},
["烟熏喷射"] = {
275967,
},
["蒸汽之痕"] = {
275971,
},
["迷雾之峰"] = {
275975,
276025,
280386,
388682,
},
["召唤死去的鱼人"] = {
275977,
},
["毒性烟雾"] = {
275982,
275985,
},
["Auto-Complete"] = {
275988,
278037,
283830,
},
["爆燃残渣"] = {
275990,
},
["催化剂溢出"] = {
275992,
275994,
275999,
},
["暮光新星"] = {
275997,
},
["Nature Visual 3 - Grow Flowers Nearby"] = {
276001,
},
["Nature Visual 3 - Target"] = {
276002,
},
["深渊闪电"] = {
276003,
},
["Nature Visual 4 - Flower Footsteps"] = {
276004,
},
["Nature Visual 5 - Petals"] = {
276005,
},
["苛责"] = {
276007,
276027,
},
["蒸汽喷泉"] = {
276008,
276011,
276015,
276019,
},
["Minion of Zul Autoattack Override"] = {
276013,
},
["乌贼飞弹"] = {
276018,
},
["钢铁之颚"] = {
276021,
276026,
410973,
410978,
410980,
410981,
},
["末日使者"] = {
276023,
},
["绛紫松露"] = {
276024,
},
["祖尔的爪牙自动攻击重载"] = {
276032,
},
["Templar's Verdict - DO NOT USE"] = {
276033,
},
["狂野挥舞"] = {
276036,
283900,
283901,
293580,
341349,
395841,
395842,
1315567,
1315568,
},
["白骨震地"] = {
276037,
276038,
},
["颓废"] = {
276040,
296840,
327344,
327451,
},
["美味松露"] = {
276041,
},
["召唤破潮者号"] = {
276045,
},
["撼动摇摆"] = {
276046,
276053,
276055,
},
["剧毒爆发"] = {
276048,
276054,
276159,
435437,
435440,
},
["投掷颅骨"] = {
276057,
},
["海豚印记"] = {
276058,
},
["海豚雕文"] = {
276059,
},
["制造颅骨"] = {
276065,
},
["巨魔颅骨"] = {
276066,
276089,
},
["Nature Visual 6 - Nature Missiles"] = {
276069,
},
["Nature Visual 6 - Target"] = {
276070,
},
["口中颅骨"] = {
276071,
},
["淬毒之线"] = {
276072,
276076,
276083,
},
["召唤巨魔颅骨"] = {
276074,
},
["召唤青年翼手龙"] = {
276078,
},
["死亡延伸"] = {
276079,
},
["Arcane Visual - Moonkin"] = {
276085,
276086,
276101,
},
["跃潮者印记"] = {
276087,
},
["跃潮者雕文"] = {
276088,
},
["探测石"] = {
276090,
276168,
276169,
276170,
281396,
281398,
},
["血色镜像"] = {
276093,
276094,
},
["熵能陷阱"] = {
276095,
276097,
},
["挥砍之匕"] = {
276099,
},
["Will of the Corruptor Cosmetic"] = {
276115,
},
["赞达拉真正的领袖"] = {
276119,
},
["谦卑飞鸟印记"] = {
276120,
},
["谦卑飞鸟雕文"] = {
276121,
281323,
},
["狂风之一"] = {
276124,
},
["狂风之二"] = {
276125,
},
["狂风之三"] = {
276126,
},
["狂风之四"] = {
276127,
},
["狂风之五"] = {
276128,
},
["狂风之六"] = {
276129,
},
["狂风之七"] = {
276130,
},
["狂风之八"] = {
276131,
},
["窒息尖啸"] = {
276132,
},
["Ping Taelia for Ride"] = {
276133,
},
["Area Trigger Suppression"] = {
276134,
},
["浪涛之一"] = {
276136,
},
["浪涛之二"] = {
276137,
},
["浪涛之三"] = {
276138,
},
["浪涛之四"] = {
276139,
},
["浪涛之五"] = {
276140,
},
["浪涛之六"] = {
276141,
},
["浪涛之七"] = {
276142,
},
["浪涛之八"] = {
276143,
},
["Rejuvenating Tides (KILL THIS DNT)"] = {
276145,
},
["复苏之潮"] = {
276146,
},
["破晓之阳"] = {
276152,
276153,
276154,
},
["粗糙树皮"] = {
276155,
276156,
276157,
},
["Goggle Cosmetic"] = {
276158,
},
["流水隔离"] = {
276163,
276774,
277827,
},
["Distance Triggers"] = {
276171,
},
["Carrying Rug"] = {
276172,
},
["远离"] = {
276173,
276174,
296988,
296992,
334819,
334820,
},
["取走颅骨"] = {
276175,
},
["使用装备"] = {
276177,
276178,
276179,
276180,
276181,
276182,
276183,
276184,
276185,
276186,
276228,
276230,
285840,
335832,
},
["深渊之一"] = {
276187,
},
["深渊之二"] = {
276188,
},
["深渊之三"] = {
276189,
},
["深渊之四"] = {
276190,
},
["深渊之五"] = {
276191,
},
["深渊之六"] = {
276192,
},
["深渊之七"] = {
276193,
},
["深渊之八"] = {
276194,
},
["深度坠落"] = {
276196,
276199,
},
["神圣之力"] = {
276197,
},
["提供冰淇淋"] = {
276201,
},
["投掷卷心菜"] = {
276203,
277335,
331465,
331472,
429919,
},
["封锁之一"] = {
276204,
},
["封锁之二"] = {
276205,
},
["封锁之三"] = {
276206,
},
["封锁之四"] = {
276207,
},
["封锁之五"] = {
276208,
},
["封锁之六"] = {
276209,
},
["封锁之七"] = {
276210,
},
["封锁之八"] = {
276211,
},
["召唤王牌轰炸机"] = {
276212,
},
["骑乘迅翼"] = {
276220,
276221,
276761,
276906,
276909,
277173,
277175,
280789,
280790,
280791,
280792,
},
["Ride Swiftwing (DNT)"] = {
276222,
281079,
},
["微型飞弹"] = {
276229,
276231,
276234,
1214800,
},
["部落船只"] = {
276232,
},
["Can't See Kelsey"] = {
276235,
},
["Can't See Keeshan"] = {
276236,
},
["河蚌肉"] = {
276237,
},
["Cancel Can't See Kelsey"] = {
276238,
},
["Cancel Can't See Keeshan"] = {
276239,
},
["Rowing (Right, Undead Male)"] = {
276241,
},
["Rowing (Left, Undead Male)"] = {
276242,
},
["事件"] = {
276251,
308214,
442739,
1230108,
},
["TESTING"] = {
276253,
},
["Cannon Shot - Aura"] = {
276254,
},
["风暴皮包"] = {
276256,
},
["牵引之足"] = {
276257,
317509,
},
["乌贼触手光束"] = {
276261,
},
["乌贼喷溅"] = {
276264,
},
["Squid Pull Complete"] = {
276267,
},
["Search offices credit"] = {
276275,
},
["寄生释放"] = {
276276,
},
["Ping Flynn, Show Contract"] = {
276279,
276295,
276296,
},
["寄生生长"] = {
276281,
},
["旋转猛击"] = {
276292,
},
["阅读合同"] = {
276293,
276298,
},
["充血爆发"] = {
276299,
},
["乌贼营救"] = {
276300,
},
["一枚铜板"] = {
276303,
276304,
},
["阅读合同的细节"] = {
276305,
},
["检查合同"] = {
276306,
},
["阅读重点部分"] = {
276307,
},
["Ping Flynn, 03 Accepted"] = {
276310,
},
["Teleport to Jaina (Self)"] = {
276311,
294917,
},
["Carry Treasure Chest (TreasureChest01HD)"] = {
276320,
},
["凯尔希的弹跳鞋"] = {
276421,
},
["放置伪造文件"] = {
276423,
},
["噬灭饥饿"] = {
276424,
401443,
},
["Ping Nightborne"] = {
276430,
},
["腐烂血肉"] = {
276432,
276434,
319831,
319998,
1261396,
},
["Despawn Loh"] = {
276437,
},
["深渊残留"] = {
276440,
},
["凯尔希·钢烁的水上行走靴"] = {
276442,
},
["8.0 Islands - Questgiver - Royston - Volatile Cure-all"] = {
276443,
},
["8.0 Islands - Questgiver - Royston - Key"] = {
276444,
},
["8.0 Islands - Questgiver - Royston - Pickaxe"] = {
276445,
},
["8.0 Islands - Questgiver - Royston - Knife"] = {
276446,
},
["8.0 Islands - Questgiver - Royston - Runestone"] = {
276447,
},
["8.0 Islands - Questgiver - Royston - Shovel"] = {
276448,
},
["8.0 Islands - Questgiver - Royston - Torch"] = {
276449,
},
["8.0 Islands - Questgiver - Aerin - Volatile Cure-all"] = {
276450,
},
["8.0 Islands - Questgiver - Aerin - Generic Aid"] = {
276451,
},
["8.0 Islands - Questgiver - Aerin - Key"] = {
276452,
},
["8.0 Islands - Questgiver - Aerin - Pickaxe"] = {
276453,
},
["8.0 Islands - Questgiver - Aerin - Knife"] = {
276454,
},
["8.0 Islands - Questgiver - Aerin - Runestone"] = {
276455,
},
["8.0 Islands - Questgiver - Aerin - Shovel"] = {
276456,
},
["8.0 Islands - Questgiver - Aerin - Torch"] = {
276457,
},
["8.0 Islands - Questgiver - Arwan - Volatile Cure-all"] = {
276458,
},
["8.0 Islands - Questgiver - Arwan - Generic Aid"] = {
276459,
},
["8.0 Islands - Questgiver - Arwan - Key"] = {
276460,
},
["8.0 Islands - Questgiver - Arwan - Pickaxe"] = {
276461,
},
["8.0 Islands - Questgiver - Arwan - Knife"] = {
276462,
},
["8.0 Islands - Questgiver - Arwan - Runestone"] = {
276463,
},
["8.0 Islands - Questgiver - Arwan - Shovel"] = {
276464,
},
["8.0 Islands - Questgiver - Arwan - Torch"] = {
276465,
},
["8.0 Islands - Questgiver - Brunold - Volatile Cure-all"] = {
276466,
},
["8.0 Islands - Questgiver - Brunold - Generic Aid"] = {
276467,
},
["8.0 Islands - Questgiver - Brunold - Key"] = {
276468,
},
["8.0 Islands - Questgiver - Brunold - Pickaxe"] = {
276469,
},
["8.0 Islands - Questgiver - Brunold - Knife"] = {
276470,
},
["8.0 Islands - Questgiver - Brunold - Runestone"] = {
276471,
},
["8.0 Islands - Questgiver - Brunold - Shovel"] = {
276472,
},
["8.0 Islands - Questgiver - Brunold - Torch"] = {
276473,
},
["8.0 Islands - Questgiver - Burgle - Volatile Cure-all"] = {
276474,
},
["8.0 Islands - Questgiver - Burgle - Generic Aid"] = {
276475,
},
["8.0 Islands - Questgiver - Burgle - Key"] = {
276476,
},
["8.0 Islands - Questgiver - Burgle - Pickaxe"] = {
276477,
},
["8.0 Islands - Questgiver - Burgle - Knife"] = {
276478,
},
["8.0 Islands - Questgiver - Burgle - Runestone"] = {
276479,
},
["8.0 Islands - Questgiver - Burgle - Shovel"] = {
276480,
},
["8.0 Islands - Questgiver - Burgle - Torch"] = {
276481,
},
["8.0 Islands - Questgiver - Deshi - Volatile Cure-all"] = {
276482,
},
["8.0 Islands - Questgiver - Deshi - Generic Aid"] = {
276483,
},
["8.0 Islands - Questgiver - Deshi - Key"] = {
276484,
},
["8.0 Islands - Questgiver - Deshi - Pickaxe"] = {
276485,
},
["8.0 Islands - Questgiver - Deshi - Knife"] = {
276486,
},
["8.0 Islands - Questgiver - Deshi - Runestone"] = {
276487,
},
["8.0 Islands - Questgiver - Deshi - Shovel"] = {
276488,
},
["8.0 Islands - Questgiver - Deshi - Torch"] = {
276489,
},
["8.0 Islands - Questgiver - Flickerwick - Volatile Cure-all"] = {
276490,
},
["8.0 Islands - Questgiver - Flickerwick - Generic Aid"] = {
276491,
},
["8.0 Islands - Questgiver - Flickerwick - Key"] = {
276492,
},
["8.0 Islands - Questgiver - Flickerwick - Pickaxe"] = {
276493,
},
["8.0 Islands - Questgiver - Flickerwick - Knife"] = {
276494,
},
["8.0 Islands - Questgiver - Flickerwick - Runestone"] = {
276495,
},
["8.0 Islands - Questgiver - Flickerwick - Shovel"] = {
276496,
},
["8.0 Islands - Questgiver - Flickerwick - Torch"] = {
276497,
},
["8.0 Islands - Questgiver - Frankie - Volatile Cure-all"] = {
276498,
},
["8.0 Islands - Questgiver - Frankie - Generic Aid"] = {
276499,
},
["8.0 Islands - Questgiver - Frankie - Key"] = {
276500,
},
["8.0 Islands - Questgiver - Frankie - Pickaxe"] = {
276501,
},
["8.0 Islands - Questgiver - Frankie - Knife"] = {
276502,
},
["8.0 Islands - Questgiver - Frankie - Runestone"] = {
276503,
},
["8.0 Islands - Questgiver - Frankie - Shovel"] = {
276504,
},
["8.0 Islands - Questgiver - Frankie - Torch"] = {
276505,
},
["8.0 Islands - Questgiver - Gimzy - Volatile Cure-all"] = {
276506,
},
["8.0 Islands - Questgiver - Gimzy - Generic Aid"] = {
276507,
},
["8.0 Islands - Questgiver - Gimzy - Key"] = {
276508,
},
["8.0 Islands - Questgiver - Gimzy - Pickaxe"] = {
276509,
},
["8.0 Islands - Questgiver - Gimzy - Knife"] = {
276510,
},
["8.0 Islands - Questgiver - Gimzy - Runestone"] = {
276511,
},
["8.0 Islands - Questgiver - Gimzy - Shovel"] = {
276512,
},
["8.0 Islands - Questgiver - Gimzy - Torch"] = {
276513,
},
["8.0 Islands - Questgiver - Gregg - Volatile Cure-all"] = {
276514,
},
["8.0 Islands - Questgiver - Gregg - Generic Aid"] = {
276515,
},
["8.0 Islands - Questgiver - Gregg - Key"] = {
276516,
},
["8.0 Islands - Questgiver - Gregg - Pickaxe"] = {
276517,
},
["8.0 Islands - Questgiver - Gregg - Knife"] = {
276518,
},
["8.0 Islands - Questgiver - Gregg - Runestone"] = {
276519,
},
["8.0 Islands - Questgiver - Gregg - Shovel"] = {
276520,
},
["8.0 Islands - Questgiver - Gregg - Torch"] = {
276521,
},
["Pre-Bridge Visual"] = {
276522,
},
["8.0 Islands - Questgiver - Grubby - Volatile Cure-all"] = {
276523,
},
["8.0 Islands - Questgiver - Grubby - Generic Aid"] = {
276524,
},
["8.0 Islands - Questgiver - Grubby - Key"] = {
276525,
},
["8.0 Islands - Questgiver - Grubby - Pickaxe"] = {
276526,
},
["8.0 Islands - Questgiver - Grubby - Knife"] = {
276527,
},
["8.0 Islands - Questgiver - Grubby - Runestone"] = {
276528,
},
["8.0 Islands - Questgiver - Grubby - Shovel"] = {
276529,
},
["8.0 Islands - Questgiver - Grubby - Torch"] = {
276530,
},
["8.0 Islands - Questgiver - Karyn - Volatile Cure-all"] = {
276531,
},
["8.0 Islands - Questgiver - Karyn - Generic Aid"] = {
276532,
},
["8.0 Islands - Questgiver - Karyn - Key"] = {
276533,
},
["8.0 Islands - Questgiver - Karyn - Pickaxe"] = {
276534,
},
["8.0 Islands - Questgiver - Karyn - Knife"] = {
276535,
},
["8.0 Islands - Questgiver - Karyn - Runestone"] = {
276536,
},
["8.0 Islands - Questgiver - Karyn - Shovel"] = {
276537,
},
["8.0 Islands - Questgiver - Karyn - Torch"] = {
276538,
},
["8.0 Islands - Questgiver - Longpaws - Volatile Cure-all"] = {
276541,
},
["8.0 Islands - Questgiver - Longpaws - Generic Aid"] = {
276542,
},
["8.0 Islands - Questgiver - Longpaws - Key"] = {
276543,
},
["8.0 Islands - Questgiver - Longpaws - Pickaxe"] = {
276544,
},
["8.0 Islands - Questgiver - Longpaws - Knife"] = {
276545,
},
["8.0 Islands - Questgiver - Longpaws - Runestone"] = {
276546,
},
["8.0 Islands - Questgiver - Longpaws - Shovel"] = {
276547,
},
["8.0 Islands - Questgiver - Longpaws - Torch"] = {
276548,
},
["8.0 Islands - Questgiver - Manape - Volatile Cure-all"] = {
276549,
},
["8.0 Islands - Questgiver - Manape - Generic Aid"] = {
276550,
},
["8.0 Islands - Questgiver - Manape - Key"] = {
276551,
},
["8.0 Islands - Questgiver - Manape - Pickaxe"] = {
276552,
},
["8.0 Islands - Questgiver - Manape - Knife"] = {
276553,
},
["8.0 Islands - Questgiver - Manape - Runestone"] = {
276554,
},
["8.0 Islands - Questgiver - Manape - Shovel"] = {
276555,
},
["8.0 Islands - Questgiver - Manape - Torch"] = {
276556,
},
["8.0 Islands - Questgiver - Nizhoni - Volatile Cure-all"] = {
276557,
},
["8.0 Islands - Questgiver - Nizhoni - Generic Aid"] = {
276558,
},
["8.0 Islands - Questgiver - Nizhoni - Key"] = {
276559,
},
["8.0 Islands - Questgiver - Nizhoni - Pickaxe"] = {
276560,
},
["8.0 Islands - Questgiver - Nizhoni - Knife"] = {
276561,
},
["8.0 Islands - Questgiver - Nizhoni - Runestone"] = {
276562,
},
["8.0 Islands - Questgiver - Nizhoni - Shovel"] = {
276563,
},
["8.0 Islands - Questgiver - Nizhoni - Torch"] = {
276564,
},
["8.0 Islands - Questgiver - Old Li - Volatile Cure-all"] = {
276565,
},
["8.0 Islands - Questgiver - Old Li - Generic Aid"] = {
276566,
},
["8.0 Islands - Questgiver - Old Li - Key"] = {
276567,
},
["8.0 Islands - Questgiver - Old Li - Pickaxe"] = {
276570,
},
["8.0 Islands - Questgiver - Old Li - Knife"] = {
276571,
},
["8.0 Islands - Questgiver - Old Li - Runestone"] = {
276572,
},
["8.0 Islands - Questgiver - Old Li - Shovel"] = {
276573,
},
["8.0 Islands - Questgiver - Old Li - Torch"] = {
276574,
},
["8.0 Islands - Questgiver - Spooner - Volatile Cure-all"] = {
276575,
},
["8.0 Islands - Questgiver - Spooner - Generic Aid"] = {
276576,
},
["8.0 Islands - Questgiver - Spooner - Key"] = {
276577,
},
["8.0 Islands - Questgiver - Spooner - Pickaxe"] = {
276578,
},
["8.0 Islands - Questgiver - Spooner - Knife"] = {
276579,
},
["8.0 Islands - Questgiver - Spooner - Runestone"] = {
276580,
},
["8.0 Islands - Questgiver - Spooner - Shovel"] = {
276581,
},
["8.0 Islands - Questgiver - Spooner - Torch"] = {
276582,
},
["8.0 Islands - Questgiver - Sylvester - Volatile Cure-all"] = {
276583,
},
["8.0 Islands - Questgiver - Sylvester - Generic Aid"] = {
276584,
},
["8.0 Islands - Questgiver - Sylvester - Key"] = {
276585,
},
["8.0 Islands - Questgiver - Sylvester - Pickaxe"] = {
276586,
},
["8.0 Islands - Questgiver - Sylvester - Knife"] = {
276587,
},
["8.0 Islands - Questgiver - Sylvester - Runestone"] = {
276588,
},
["8.0 Islands - Questgiver - Sylvester - Shovel"] = {
276589,
},
["8.0 Islands - Questgiver - Sylvester - Torch"] = {
276590,
},
["8.0 Islands - Questgiver - Taz'anga - Volatile Cure-all"] = {
276591,
},
["8.0 Islands - Questgiver - Taz'anga - Generic Aid"] = {
276592,
},
["8.0 Islands - Questgiver - Taz'anga - Key"] = {
276593,
},
["8.0 Islands - Questgiver - Taz'anga - Pickaxe"] = {
276594,
},
["8.0 Islands - Questgiver - Taz'anga - Knife"] = {
276595,
},
["8.0 Islands - Questgiver - Taz'anga - Runestone"] = {
276596,
},
["8.0 Islands - Questgiver - Taz'anga - Shovel"] = {
276597,
},
["8.0 Islands - Questgiver - Taz'anga - Torch"] = {
276598,
},
["8.0 Islands - Questgiver - Tinny - Volatile Cure-all"] = {
276599,
},
["8.0 Islands - Questgiver - Tinny - Generic Aid"] = {
276600,
},
["8.0 Islands - Questgiver - Tinny - Key"] = {
276601,
},
["8.0 Islands - Questgiver - Tinny - Pickaxe"] = {
276602,
},
["8.0 Islands - Questgiver - Tinny - Knife"] = {
276603,
},
["8.0 Islands - Questgiver - Tinny - Runestone"] = {
276604,
},
["8.0 Islands - Questgiver - Tinny - Shovel"] = {
276605,
},
["8.0 Islands - Questgiver - Tinny - Torch"] = {
276606,
},
["8.0 Islands - Questgiver - Tweets - Volatile Cure-all"] = {
276607,
},
["8.0 Islands - Questgiver - Tweets - Generic Aid"] = {
276608,
},
["8.0 Islands - Questgiver - Tweets - Key"] = {
276609,
},
["8.0 Islands - Questgiver - Tweets - Pickaxe"] = {
276610,
},
["8.0 Islands - Questgiver - Tweets - Knife"] = {
276611,
},
["8.0 Islands - Questgiver - Tweets - Runestone"] = {
276612,
},
["8.0 Islands - Questgiver - Tweets - Shovel"] = {
276613,
},
["8.0 Islands - Questgiver - Tweets - Torch"] = {
276614,
},
["8.0 Islands - Questgiver - Two-Socks - Volatile Cure-all"] = {
276615,
},
["8.0 Islands - Questgiver - Two-Socks - Generic Aid"] = {
276616,
},
["8.0 Islands - Questgiver - Two-Socks - Key"] = {
276617,
},
["8.0 Islands - Questgiver - Two-Socks - Pickaxe"] = {
276618,
},
["8.0 Islands - Questgiver - Two-Socks - Knife"] = {
276619,
},
["8.0 Islands - Questgiver - Two-Socks - Runestone"] = {
276620,
},
["8.0 Islands - Questgiver - Two-Socks - Shovel"] = {
276621,
},
["8.0 Islands - Questgiver - Two-Socks - Torch"] = {
276622,
},
["8.0 Islands - Questgiver - Valero - Volatile Cure-all"] = {
276623,
},
["8.0 Islands - Questgiver - Valero - Generic Aid"] = {
276624,
},
["8.0 Islands - Questgiver - Valero - Key"] = {
276625,
},
["8.0 Islands - Questgiver - Valero - Pickaxe"] = {
276626,
},
["8.0 Islands - Questgiver - Valero - Knife"] = {
276627,
},
["8.0 Islands - Questgiver - Valero - Runestone"] = {
276628,
},
["8.0 Islands - Questgiver - Valero - Shovel"] = {
276629,
},
["8.0 Islands - Questgiver - Valero - Torch"] = {
276630,
},
["8.0 Islands - Questgiver - Vizio - Volatile Cure-all"] = {
276631,
},
["8.0 Islands - Questgiver - Vizio - Generic Aid"] = {
276632,
},
["8.0 Islands - Questgiver - Vizio - Key"] = {
276633,
},
["8.0 Islands - Questgiver - Vizio - Pickaxe"] = {
276634,
},
["8.0 Islands - Questgiver - Vizio - Knife"] = {
276635,
},
["8.0 Islands - Questgiver - Vizio - Runestone"] = {
276636,
},
["8.0 Islands - Questgiver - Vizio - Shovel"] = {
276637,
},
["8.0 Islands - Questgiver - Vizio - Torch"] = {
276638,
},
["Alliance Intro Convo"] = {
276639,
},
["8.0 Islands - Questgiver - Yuke - Volatile Cure-all"] = {
276640,
},
["8.0 Islands - Questgiver - Yuke - Generic Aid"] = {
276641,
},
["8.0 Islands - Questgiver - Yuke - Key"] = {
276642,
},
["8.0 Islands - Questgiver - Yuke - Pickaxe"] = {
276643,
},
["8.0 Islands - Questgiver - Yuke - Knife"] = {
276644,
},
["8.0 Islands - Questgiver - Yuke - Runestone"] = {
276645,
},
["8.0 Islands - Questgiver - Yuke - Shovel"] = {
276646,
},
["8.0 Islands - Questgiver - Yuke - Torch"] = {
276647,
},
["Test Override"] = {
276649,
},
["Alliance Boss 01 Defeated Convo"] = {
276650,
},
["Alliance Boss 02 Approach Convo"] = {
276651,
},
["Alliance Boss 02 Defeated Convo"] = {
276652,
},
["移除深渊残留"] = {
276654,
},
["鲜血联结"] = {
276655,
276667,
277162,
},
["Alliance Boss 03 Approach Convo"] = {
276656,
},
["激流堡炮轰"] = {
276658,
276715,
276718,
},
["鲜血回响"] = {
276659,
},
["Alliance Boss 03 Defeated Convo"] = {
276660,
281342,
281353,
},
["Alliance Boss 04 Approach Convo"] = {
276665,
},
["Alliance Boss 04 Defeated Convo 01"] = {
276666,
},
["具有风暴激流"] = {
276673,
281450,
281454,
},
["收集风暴"] = {
276674,
},
["Squid on me Explodes"] = {
276678,
},
["驱散潜行"] = {
276679,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Alliance"] = {
276681,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Horde"] = {
276682,
},
["沃金的沾血战刃"] = {
276686,
},
["净化萧湾镇市民"] = {
276687,
},
["制造虚空裂隙"] = {
276689,
},
["Kneel and Water Heal"] = {
276690,
},
["凝血咆哮"] = {
276691,
},
["破除迷雾"] = {
276693,
},
["界限"] = {
276697,
},
["乘上迅翼"] = {
276700,
278321,
},
["帕库的笑声"] = {
276703,
},
["未使用"] = {
276704,
276706,
429430,
438768,
},
["Ping Dark Iron"] = {
276708,
},
["Cosmetic - Alpha State 15% With Stealth"] = {
276713,
279802,
},
["Swiftwing - Exit Vehicle"] = {
276714,
},
["No Phase"] = {
276723,
},
["风暴激流"] = {
276726,
},
["Horde Intro Convo"] = {
276730,
},
["Horde Boss 01 Approach Convo"] = {
276731,
},
["Horde Boss 01 Defeated Convo"] = {
276732,
},
["Horde Boss 02 Approach Convo"] = {
276733,
},
["Horde Boss 02 Defeated Convo"] = {
276734,
},
["Horde Boss 03 Approach Convo"] = {
276736,
},
["Horde Boss 03 Defeated Convo"] = {
276737,
},
["Horde Boss 04 Approach Convo"] = {
276738,
},
["Horde Boss 04 Defeated Convo"] = {
276739,
},
["传送至无尽之海"] = {
276740,
},
["召唤迅翼"] = {
276752,
277452,
278338,
279726,
},
["Ping Self - 1. Intro"] = {
276753,
},
["向猴子舞动"] = {
276757,
276758,
},
["熔岩风暴"] = {
276762,
276763,
276765,
376768,
376774,
408492,
408493,
408494,
408495,
408562,
408581,
408583,
408585,
420782,
420788,
420789,
421754,
421757,
421759,
},
["破坏屏障"] = {
276769,
331138,
334135,
},
["开始聊天"] = {
276770,
},
["Merciless Launch to Player"] = {
276778,
},
["召唤弗斯塔德"] = {
276782,
},
["召唤海盗格斗者"] = {
276786,
},
["弧形释放"] = {
276791,
276794,
276795,
276825,
276829,
276833,
276834,
276836,
},
["Summon Gryphon Rider 1"] = {
276792,
},
["把它拿掉"] = {
276797,
336795,
393514,
},
["Summon Gryphon Rider 2"] = {
276798,
},
["Summon Gryphon Rider 3"] = {
276800,
},
["Summon Gryphon Rider 4"] = {
276802,
},
["粗糙的回旋标"] = {
276804,
276810,
},
["阴孢蘑菇"] = {
276805,
276814,
},
["低矮荆棘"] = {
276806,
276813,
},
["粗糙的网"] = {
276807,
276811,
},
["沉重的巨石"] = {
276808,
276812,
},
["粗糙的矛"] = {
276809,
276815,
},
["Generic Ping to Self"] = {
276818,
336798,
342313,
372251,
372252,
372253,
372255,
1244495,
},
["头灯关闭"] = {
276819,
287239,
},
["Swiftwing Abilities - Empty"] = {
276820,
},
["前往终点"] = {
276822,
},
["Kill Credit: Tap List"] = {
276823,
},
["POW-R Amp Platform Visual Passive"] = {
276828,
},
["返回伯拉勒斯"] = {
276830,
278273,
},
["Ping Lordaeron Scenario RP (Child)"] = {
276832,
},
["侏儒潜行降落伞"] = {
276835,
},
["紧急降落伞"] = {
276838,
339156,
},
["镀银武器"] = {
276840,
276846,
276852,
},
["Swiftwing Abilities - Go to Crimson Squall"] = {
276841,
},
["Swiftwing Abilities - Return + Drops"] = {
276842,
},
["Swiftwing Abilities - Bombing Run"] = {
276844,
},
["Alliance World Quest #2 Intro Convo"] = {
276845,
},
["Horde World Quest #2 Intro Convo"] = {
276847,
},
["Alliance World Quest #2 Outro Convo"] = {
276848,
},
["Horde World Quest #2 Outro Convo"] = {
276849,
},
["地精机器人防御"] = {
276851,
},
["Ping Genn and Katherine, Suggest Flynn"] = {
276856,
},
["收割机"] = {
276858,
281384,
},
["银灰圣典"] = {
276859,
276891,
},
["超级炸弹"] = {
276860,
},
["粉碎湮灭"] = {
276863,
},
["Alliance World Quest #1 Intro Convo"] = {
276864,
},
["Alliance World Quest #1 Outro Convo"] = {
276865,
},
["Horde World Quest #1 Intro Convo"] = {
276866,
},
["Horde World Quest #1 Outro Convo"] = {
276867,
},
["Alliance World Quest #3 Intro Convo"] = {
276869,
},
["Alliance World Quest #3 Outro Convo"] = {
276870,
},
["Horde World Quest #3 Intro Convo"] = {
276872,
},
["Horde World Quest #3 Outro Convo"] = {
276874,
},
["审判官的活力"] = {
276880,
277080,
},
["Add 2000 Rep"] = {
276881,
},
["Add 1000 Rep"] = {
276883,
},
["Add 100 Rep"] = {
276885,
},
["Add 200 Rep"] = {
276886,
},
["琥珀箭"] = {
276892,
304376,
313630,
313680,
},
["召唤泽林"] = {
276895,
284460,
},
["泽林就在附近"] = {
276897,
},
["活体兵器"] = {
276905,
276912,
276922,
},
["是在水下"] = {
276916,
},
["承受压力"] = {
276919,
},
["Summon Swiftwing - Extra Action Button"] = {
276920,
},
["隐匿屏障"] = {
276924,
},
["大型臭虫炸弹"] = {
276928,
},
["向弗斯塔德发信号"] = {
276935,
},
["鲜血冲击"] = {
276936,
276938,
276958,
465871,
},
["虐待狂"] = {
276939,
},
["Ride Swiftwing - Player (Reverse Cast)"] = {
276942,
},
["丧失目标"] = {
276943,
},
["吞噬现实"] = {
276944,
},
["制造水壶"] = {
276947,
},
["无法看到哈尔弗"] = {
276949,
276951,
},
["制造空水壶"] = {
276952,
},
["恐惧无措"] = {
276953,
},
["删除水壶"] = {
276956,
},
["Cannon Barrage w/ Shot FX"] = {
276960,
},
["鲜血消散"] = {
276962,
},
["紧急滑翔伞"] = {
276964,
276967,
},
["秘法合剂"] = {
276970,
},
["秘法药锅"] = {
276971,
276972,
276975,
276976,
276977,
},
["Ping Self - 2. Before Shandris Leaves"] = {
276978,
},
["解锁仪式"] = {
276980,
},
["Chest Exclusion Aura"] = {
276981,
},
["Swiftwing Abilities - Empty (Cancel)"] = {
276982,
},
["Chest Exclusion Aura Cancel"] = {
276987,
},
["Chest Exclusion Aura Cancel and Update"] = {
276990,
},
["爆裂囊肿"] = {
276994,
277005,
277007,
277092,
277094,
},
["Indicator Aura"] = {
277002,
},
["舞台设置完毕"] = {
277013,
},
["女妖之啸号"] = {
277018,
},
["Swiftwing Abilities - Go To Banshee's Wail"] = {
277019,
},
["Swiftwing Abilities - Escort (Cancel)"] = {
277021,
},
["Boost 2.0 [Priest|Discipline] - On Atonement Heal"] = {
277024,
},
["Water Trail (Cosmetic)"] = {
277028,
},
["Boost 2.0 [All] - Pause Health Regen"] = {
277029,
},
["Cancel Chair Aura"] = {
277033,
},
["压力"] = {
277034,
},
["盐渍齐射"] = {
277042,
},
["腐化凝视"] = {
277047,
454006,
},
["See Dark Iron Dwarves Running In"] = {
277051,
},
["Ping Self - 3. Need Banshee's Wail"] = {
277052,
},
["召唤哈尔弗·维姆班恩"] = {
277053,
277054,
},
["召唤爆裂囊肿"] = {
277057,
277071,
},
["Cancel Ping Halford Aura"] = {
277067,
},
["无法在低层看到哈尔弗"] = {
277068,
},
["Speed Trail (Cosmetic)"] = {
277078,
277687,
},
["Ping Katherine, RP"] = {
277095,
},
["Cosmetic - Reciting a Spell"] = {
277096,
433541,
},
["粘稠践踏"] = {
277109,
387481,
},
["Carp Water Validate"] = {
277110,
},
["断脊打击"] = {
277114,
},
["Rot Slime Cosmetic"] = {
277117,
},
["活化感染"] = {
277120,
277121,
277128,
277130,
277131,
277132,
277133,
277140,
},
["献上让人厌恶的深渊精华"] = {
277122,
},
["传送门：荆棘谷"] = {
277125,
},
["传送门：嚎风峡湾"] = {
277126,
},
["深海潜游"] = {
277129,
279891,
},
["Descent Anim Replacement"] = {
277136,
},
["渗透腐化"] = {
277147,
277148,
},
["侦察报告"] = {
277149,
277151,
277152,
277153,
277154,
277157,
277158,
278587,
278589,
278591,
278607,
278610,
278612,
},
["低语黑暗"] = {
277150,
277165,
436257,
436985,
441345,
443971,
464995,
},
["Cosmetic - Corrupting the Waters"] = {
277156,
},
["取消哈尔福德召唤"] = {
277159,
},
["Ping Zul Loyalist"] = {
277160,
284337,
},
["恶臭迷雾"] = {
277167,
},
["离开坐骑并传送"] = {
277168,
277172,
277174,
277184,
},
["正在腐蚀"] = {
277169,
277170,
294262,
294263,
294273,
299674,
},
["Ride Old K'zlotech (Force Cast 05)"] = {
277178,
},
["Ping Flynn and Taelia, RP"] = {
277180,
},
["角斗士徽记"] = {
277181,
277182,
345229,
345230,
},
["角斗士徽章"] = {
277185,
345228,
},
["角斗士纹章"] = {
277187,
},
["狂野之锤"] = {
277188,
},
["光辉新星"] = {
277195,
430218,
430224,
430226,
},
["Ping Orphan"] = {
277200,
},
["取消隐形合剂"] = {
277205,
},
["急弯河"] = {
277212,
},
["Mista Nice Abandon"] = {
277213,
},
["Set Vignette Icon"] = {
277217,
277222,
},
["法术冰霜箭"] = {
277218,
},
["Living Infection Death Cosmetic"] = {
277219,
},
["Living Infection Self Damage"] = {
277220,
},
["法术打击"] = {
277221,
},
["假人本体"] = {
277226,
},
["萤光闪烁"] = {
277227,
},
["被腐蚀占据"] = {
277232,
},
["Blood Orb Jump Charge"] = {
277240,
},
["可靠的潜水头盔"] = {
277241,
279190,
},
["戈霍恩共生体"] = {
277242,
277261,
277264,
277566,
},
["Summon Pursuit 2"] = {
277243,
},
["Tell Player to Summon Pursuit"] = {
277244,
},
["腐化泼溅"] = {
277245,
},
["Nazmir Raid Blood Orb Cosmetic Visual"] = {
277246,
},
["剧毒倒刺"] = {
277248,
1217535,
1217549,
},
["腐化箭"] = {
277250,
364649,
404904,
404905,
},
["艾泽里特弹丸"] = {
277251,
277252,
280610,
280611,
288142,
288143,
},
["召唤派克和泰莉亚"] = {
277256,
277257,
277263,
},
["爆炸 1"] = {
277258,
},
["爆炸 2"] = {
277262,
},
["爆炸 3"] = {
277265,
},
["最终对话"] = {
277266,
},
["爆炸 4"] = {
277267,
},
["移除压力"] = {
277268,
},
["第2章"] = {
277270,
},
["自然毁灭"] = {
277276,
277277,
},
["日光毁灭"] = {
277278,
277279,
},
["靠在花圃镰刀上"] = {
277283,
},
["锈刃割裂"] = {
277301,
},
["弹跳之锤"] = {
277305,
},
["血法箭"] = {
277308,
},
["Ping Undead Refugee RP (Bank)"] = {
277313,
},
["Blocker: Do Not Spawn Additional Deckhands For Me Yet"] = {
277314,
},
["Spawn Deckhand For Me"] = {
277316,
},
["Give Blocker Aura to Tap List"] = {
277330,
277928,
},
["黄色光芒"] = {
277331,
},
["Ping Undead Refugee RP (Auction House)"] = {
277333,
},
["死亡装饰"] = {
277337,
},
["被船员追杀"] = {
277341,
},
["压力缓解"] = {
277343,
},
["小型艾泽里特喷发"] = {
277344,
},
["Ping Undead Refugee RP (Cleft of Shadows)"] = {
277346,
},
["盘旋毒液"] = {
277347,
},
["检查书籍"] = {
277348,
},
["Ping Undead Refugee RP (Valley of Spirits)"] = {
277349,
},
["召唤垃圾"] = {
277360,
},
["魔法风暴吐息"] = {
277361,
},
["私人锚钩"] = {
277362,
277406,
277425,
},
["强化镇压"] = {
277365,
},
["Trap Triggered"] = {
277367,
319446,
354273,
},
["开场对话"] = {
277368,
277370,
},
["Drag Dust"] = {
277372,
},
["Ride Trap - Demon Creator (Reverse Cast)"] = {
277374,
},
["Trap - Ride"] = {
277377,
},
["Quest Cleared"] = {
277378,
277379,
277381,
277382,
},
["艾泽里特炸弹"] = {
277387,
277390,
277686,
277946,
281161,
},
["召唤盖亚拉"] = {
277388,
277389,
},
["法术碾压"] = {
277391,
},
["影缚之箭"] = {
277392,
},
["追踪冲锋"] = {
277397,
277403,
277404,
277405,
},
["Summon Pursuit 1"] = {
277398,
},
["艾泽里特飞弹吸收"] = {
277401,
277408,
277410,
277411,
278690,
278701,
278740,
278741,
278745,
278749,
278750,
278762,
278763,
280430,
280451,
287807,
},
["穿刺艾泽里特羽毛"] = {
277414,
277417,
},
["泽巴罗的笔记"] = {
277416,
},
["Ping Wartime Cities RP (Father/Son)"] = {
277420,
},
["Trapped! (Cancel)"] = {
277421,
},
["不稳定的朗姆酒齐射"] = {
277422,
277423,
277426,
},
["猎手毒素"] = {
277424,
277431,
},
["钢铁箭雨"] = {
277429,
277432,
277434,
277435,
277436,
277437,
},
["安全超载"] = {
277439,
},
["艾泽里特射击"] = {
277441,
299723,
},
["图尔，高莱克之影"] = {
277443,
},
["Summon Bunny Trap"] = {
277444,
},
["叛变"] = {
277447,
},
["艾泽里特火炮"] = {
277450,
277465,
},
["加时！"] = {
277451,
},
["Summon Bounty Object"] = {
277453,
277456,
},
["巴尔"] = {
277461,
278060,
278061,
},
["英雄之灾"] = {
277463,
},
["喷射空气"] = {
277467,
},
["集火射击"] = {
277469,
277470,
},
["微操作"] = {
277472,
},
["鲜肉打击"] = {
277475,
277477,
},
["断离"] = {
277476,
1266946,
1274455,
1275057,
1275429,
1275539,
1276173,
1276202,
1286897,
},
["鞭笞之叶"] = {
277478,
277487,
},
["加速符文"] = {
277484,
277485,
},
["不稳定的生长"] = {
277488,
277492,
277493,
277494,
277503,
277555,
},
["Credit - Speak to Ulfar"] = {
277489,
},
["Credit - Ulfar Defended"] = {
277490,
},
["致残打击"] = {
277491,
},
["心灵奴隶"] = {
277498,
290743,
298069,
298267,
300054,
},
["Ping Self - 4. Rescue Trapped Player"] = {
277502,
},
["Summon Falstad (Rescue)"] = {
277504,
},
["传送到无尽之海"] = {
277510,
},
["Final Scene"] = {
277512,
},
["突袭猛击"] = {
277515,
},
["维克雷斯的遗产"] = {
277522,
},
["触摸羽翼"] = {
277531,
},
["维格戈斯之怒"] = {
277537,
},
["8.0 Raid - Uldir - Push Loot - Boss 02"] = {
277539,
},
["Conversation - Hammer Throw"] = {
277543,
},
["点燃引线！"] = {
277544,
277549,
277550,
277552,
289587,
289588,
289591,
289592,
},
["控制治愈"] = {
277546,
},
["套装：海贤法衣"] = {
277554,
311272,
},
["Large Add Warp In Cosmetic"] = {
277557,
},
["炼金疲惫"] = {
277558,
},
["Boss Warp In Cosmetic"] = {
277559,
},
["Ping Brother Pike to move"] = {
277561,
},
["登陆艇"] = {
277563,
},
["Cosmetic - Stun Permanent (Freeze Anim - other, Do Not Face)"] = {
277565,
},
["共生"] = {
277567,
307340,
312810,
455392,
455534,
455535,
455536,
455537,
463232,
463610,
},
["嗜血裂劈"] = {
277569,
},
["维库男性盾牌"] = {
277570,
449827,
},
["霍利的辣椒"] = {
277572,
},
["杀戮齐射"] = {
277577,
277579,
},
["心智融合"] = {
277582,
},
["辣椒燃烧"] = {
277583,
},
["鲜血驱逐"] = {
277589,
277590,
},
["震颤践踏"] = {
277599,
277734,
295741,
295742,
365961,
},
["推动符文石"] = {
277609,
},
["毒蛇弹幕"] = {
277611,
},
["Water Wall (Caster Only)"] = {
277612,
},
["钩锤冲击"] = {
277617,
},
["Kill Credit: Defend Spies"] = {
277619,
277620,
},
["问你个斧子"] = {
277622,
277627,
277629,
277707,
277709,
},
["Ping Brother Pike 09/10 Quest Accept RP"] = {
277624,
},
["燃烧树林"] = {
277628,
},
["法术鲜血新星"] = {
277633,
},
["眼镜蛇之咬"] = {
277634,
277635,
},
["抵御冲击"] = {
277636,
278122,
278124,
386029,
386030,
},
["无尽怒火"] = {
277638,
278130,
278134,
347416,
347417,
347519,
413622,
413623,
},
["地震波"] = {
277639,
278495,
278497,
278506,
358970,
425027,
},
["本占位符强得一匹"] = {
277641,
},
["粉碎混沌"] = {
277644,
277705,
277706,
387355,
387356,
417234,
417282,
},
["稳固瞄准"] = {
277651,
277957,
277959,
},
["迅疾爪击"] = {
277653,
277966,
277969,
},
["灰烬轨迹"] = {
277656,
277700,
277703,
},
["溢流海滩"] = {
277658,
278077,
278095,
383222,
383223,
},
["Cancel Conversations"] = {
277662,
},
["寒冰隧道"] = {
277663,
277902,
277904,
},
["砮皂的祝福"] = {
277665,
278535,
},
["先祖共鸣"] = {
277666,
277926,
277942,
277943,
},
["生机迸发"] = {
277667,
278564,
286276,
287472,
399226,
399230,
},
["Cancel Conversation"] = {
277668,
278199,
278203,
278393,
279590,
280369,
280370,
280371,
280452,
280942,
281418,
299913,
320642,
335397,
337177,
339271,
339496,
345174,
353941,
},
["神龙摆尾"] = {
277669,
278707,
278710,
},
["痛饮消愁"] = {
277670,
277924,
281255,
},
["神经电激"] = {
277671,
277958,
277960,
},
["Summoned NPC for Ritual"] = {
277672,
},
["洞穿"] = {
277673,
277719,
277720,
},
["炽热闪耀"] = {
277674,
278138,
278142,
278145,
278147,
},
["防御判决"] = {
277675,
278573,
278574,
278642,
},
["狂徒闪击"] = {
277676,
277723,
277724,
277725,
},
["Void Tentacle Cosmetic Base"] = {
277677,
},
["神圣权利"] = {
277678,
278519,
278523,
},
["宽恕之赐"] = {
277680,
},
["永续之光"] = {
277681,
1249233,
},
["怨恨的魂影"] = {
277682,
},
["MOTHER Trash Start"] = {
277688,
},
["敲钟"] = {
277689,
281716,
335055,
335200,
346845,
346874,
346883,
346884,
346885,
346886,
346887,
346888,
346889,
346890,
351674,
},
["MOTHER Trash End"] = {
277690,
},
["Pre Faceless Devourer"] = {
277691,
277693,
},
["Pre Zul"] = {
277692,
277694,
},
["Pre Disc Boss Intro"] = {
277696,
},
["Pre Disc Boss Cats Intro"] = {
277697,
},
["Pre Disc Boss Selfies"] = {
277698,
},
["Pre Blood Elemental"] = {
277699,
},
["钢铁寻光者"] = {
277704,
},
["Swiftwing Abilities - Start Bombing Run"] = {
277710,
},
["仪式装扮"] = {
277712,
},
["水肤"] = {
277713,
},
["Swiftwing Abilities - Bombing Run (Cancel Both)"] = {
277716,
},
["Ping Self - 5. Need Bombing Run"] = {
277718,
},
["Ping Self - 6. Do Default Path"] = {
277722,
},
["Lost Sailor Visual"] = {
277736,
},
["Cosmetic - Hold Tray"] = {
277738,
},
["暴风城炉石"] = {
277745,
},
["Mother Override Display Power"] = {
277746,
},
["奥术师的遮罩"] = {
277748,
},
["水上灯光"] = {
277749,
278064,
},
["或许没那么坏"] = {
277753,
},
["破龙者的意志"] = {
277755,
277756,
},
["Kill Credit: Crimson Gale Fire"] = {
277761,
},
["Large Fire (Cosmetic)"] = {
277763,
281157,
},
["Small Fire (Cosmetic)"] = {
277766,
},
["戈霍恩的意志"] = {
277768,
277770,
},
["Smoldering Fire (Cosmetic)"] = {
277771,
},
["狮子形态"] = {
277773,
},
["源生淤泥怪"] = {
277775,
},
["猛禽形态"] = {
277776,
},
["横扫利爪"] = {
277794,
},
["End Bombing Run - Go to Crimson Gale"] = {
277798,
},
["傲之咆哮"] = {
277799,
},
["凝聚瘟疫"] = {
277808,
277809,
277810,
},
["Send Event - Shandris Runs Into Cabin"] = {
277815,
},
["戈霍恩的容器"] = {
277816,
},
["狂野之刃"] = {
277817,
277818,
},
["极地之珠"] = {
277824,
277825,
},
["浸霜匕首"] = {
277829,
277862,
},
["小刀"] = {
277866,
279413,
282785,
},
["寒冰毒素"] = {
277870,
388304,
},
["瓦雷罗"] = {
277873,
},
["布鲁诺德"] = {
277874,
},
["艾林"] = {
277875,
},
["斯普纳"] = {
277876,
},
["罗伊斯顿"] = {
277877,
},
["小锡"] = {
277878,
},
["提兹"] = {
277879,
},
["吉姆奇"] = {
277880,
},
["弗兰基"] = {
277881,
},
["TwoSocks"] = {
277882,
},
["凯琳"] = {
277883,
},
["脏须"] = {
277885,
},
["塞尔文斯特"] = {
277886,
},
["戴师"] = {
277887,
},
["火芯"] = {
277888,
},
["布格勒"] = {
277889,
},
["维齐奥"] = {
277890,
},
["格瑞格"] = {
277891,
},
["老李"] = {
277892,
},
["尤科"] = {
277893,
},
["长爪"] = {
277894,
},
["尼佐尼"] = {
277895,
},
["塔兹安加"] = {
277896,
},
["马纳佩"] = {
277897,
},
["阿尔万"] = {
277898,
},
["Increased Auto Attack Crit"] = {
277903,
},
["仁慈奖赏"] = {
277906,
},
["缰绳领域"] = {
277908,
277919,
},
["眼镜蛇撕咬"] = {
277916,
},
["浸水劈砍"] = {
277917,
},
["Carry Azerite Chuck"] = {
277918,
279668,
279682,
},
["War Supply Chest Looted Credit"] = {
277923,
},
["袖剑旋风"] = {
277925,
1264764,
},
["Blocker: Do Not Spawn Additional Vampires For Me Yet"] = {
277927,
},
["8.0 Stormsong - Aura [DNT] - 00 - (MDE)"] = {
277929,
},
["Fettered Sea Jelly"] = {
277930,
},
["海龟汤罐"] = {
277931,
},
["8.0 Stormsong - Aura [DNT] - 03 - (MDE)"] = {
277932,
},
["8.0 Carry Two Rag Dolls"] = {
277933,
},
["Sabertron Activate"] = {
277934,
},
["8.0 Stormsong - AOE Effect [DNT] - 01- (MDE)"] = {
277935,
},
["Soap Bubbles"] = {
277936,
},
["8.0 Stormsong - AOE Effect [DNT] - 03- (MDE)"] = {
277937,
},
["投掷苹果"] = {
277938,
},
["布娃娃"] = {
277940,
},
["8.0 Carry Crab Trap"] = {
277941,
},
["狂风之心"] = {
277945,
},
["魔兽世界十四周年"] = {
277952,
},
["暗夜恐怖"] = {
277953,
},
["玩具护甲套装"] = {
277955,
277956,
},
["持有鱼叉"] = {
277962,
},
["无法承受的负担"] = {
277971,
},
["淤泥箭"] = {
277974,
298212,
338011,
339925,
},
["淤泥箭雨"] = {
277975,
},
["病毒爆发"] = {
277977,
},
["Disc Boss Achievement Tester"] = {
277978,
277979,
277988,
},
["剧毒诅咒"] = {
277981,
},
["Cosmetic - Blood Channel (Breakable)"] = {
277983,
},
["Summon Achievement Yogg-Saron Puzzle Box"] = {
277987,
},
["召唤萨莱因"] = {
277993,
},
["激活尤格萨隆的谜之匣"] = {
278000,
278001,
},
["Award Fetid Devourer Achievement"] = {
278002,
},
["Fetid Devourer Achievement Checker"] = {
278003,
},
["被萨莱因猎杀"] = {
278004,
},
["Send Event: Galeheart Arrives"] = {
278005,
},
["Hide Player Scene"] = {
278009,
285779,
},
["Light on the Waters, ping RP"] = {
278011,
},
["Cosmetic - Combat Dummy Pirate Hat"] = {
278013,
},
["Cancel Aura: Hide Player Scene"] = {
278015,
},
["仪式装扮取消"] = {
278016,
},
["活跃的义肢"] = {
278017,
278018,
},
["Override Display Power"] = {
278021,
279748,
279749,
310957,
310958,
317552,
324185,
},
["Rune 01 Activated"] = {
278030,
},
["Rune 02 Activated"] = {
278031,
},
["Cosmetic - Raider Dummy Pirate Hat"] = {
278032,
},
["Rune 03 Activated"] = {
278033,
},
["Rune 04 Activated"] = {
278034,
},
["8.0 Carry Cannonball New Anim"] = {
278036,
},
["前往命途之末的船只"] = {
278041,
},
["麦格尼的驱散"] = {
278042,
435178,
},
["Credit - Effigy Placed"] = {
278043,
},
["光缚到达"] = {
278046,
},
["Death Catch-All"] = {
278050,
278051,
},
["塑血"] = {
278053,
},
["Actionset"] = {
278054,
},
["充能的塑血者宝珠"] = {
278055,
},
["不稳定的鲜血爆炸"] = {
278057,
},
["火箭靴"] = {
278058,
278069,
291588,
292586,
456028,
457424,
},
["泰坦动能"] = {
278067,
},
["泰坦过载"] = {
278070,
382822,
},
["Dreven Personal Phase"] = {
278071,
},
["闪电撕咬"] = {
278072,
1290797,
1308838,
},
["Rune 01 State Toggle"] = {
278073,
},
["有难同当"] = {
278075,
},
["变异抗体接种"] = {
278081,
},
["Rune 02 State Toggle"] = {
278083,
},
["Rune 03 State Toggle"] = {
278084,
},
["Rune 04 State Toggle"] = {
278085,
},
["变异抗体"] = {
278086,
278088,
278102,
},
["TEST - Always Clear Sky - Debug Mode"] = {
278091,
},
["符文背砍"] = {
278094,
402884,
},
["Credit - Activated First Rune"] = {
278097,
},
["Credit - Puzzle Failed Lots"] = {
278098,
},
["TEST - Always Storm Sky - Debug Mode"] = {
278099,
},
["致命勇猛"] = {
278108,
278109,
},
["污秽感染"] = {
278110,
},
["血源疫病注射器"] = {
278112,
},
["移除瓦格里"] = {
278114,
},
["学习瓦格里"] = {
278116,
},
["心之秘室变暗"] = {
278129,
283760,
},
["雷钢军刀"] = {
278131,
278132,
278133,
},
["风暴之锤打击"] = {
278137,
278189,
278191,
},
["狂热血珠"] = {
278140,
},
["私人锚钩拖动灰尘"] = {
278141,
},
["血珠狂怒"] = {
278143,
},
["丧心病狂"] = {
278144,
},
["狂热重击"] = {
278148,
},
["重蹄"] = {
278149,
},
["系统复原"] = {
278152,
},
["虚空之扇"] = {
278153,
},
["残留之力"] = {
278154,
345905,
},
["夏尔扎克斯的残留之力"] = {
278155,
},
["力量解放"] = {
278156,
},
["Flame Gun"] = {
278157,
},
["夏尔扎克斯的凝视"] = {
278158,
279924,
293822,
},
["夏尔扎克斯的帷幕"] = {
278159,
},
["被征服的戈霍恩的触须"] = {
278161,
278163,
279667,
},
["Search Area Credit"] = {
278162,
},
["来自命途之末的船只"] = {
278165,
},
["荆棘毛皮"] = {
278173,
278174,
},
["召唤……泽布阿里"] = {
278187,
},
["召唤……回到阿塔格罗尔"] = {
278197,
},
["大地吐息"] = {
278198,
285200,
285231,
416879,
416880,
},
["荆棘球"] = {
278200,
278202,
},
["湮灭凝视"] = {
278201,
278764,
},
["萨莱因的防护"] = {
278208,
},
["萨莱因飞行"] = {
278211,
},
["缰绳"] = {
278216,
285621,
286334,
},
["引领"] = {
278217,
},
["虚空超脱"] = {
278220,
},
["Check Bobber"] = {
278221,
},
["后脊"] = {
278227,
},
["森林之王的愤怒"] = {
278231,
},
["被咬过的苹果"] = {
278234,
},
["海之祝福"] = {
278235,
},
["Ping Self - 7. Need Crimson Gale"] = {
278240,
},
["死羊"] = {
278241,
},
["冬天爷爷的炉石"] = {
278244,
},
["赤红风暴号"] = {
278245,
},
["Alliance Boss 04 Defeated Convo 02"] = {
278247,
},
["刀叶风暴"] = {
278248,
278249,
},
["Event - Taelia Arrives"] = {
278250,
},
["群鸟风暴"] = {
278251,
},
["永恒之光的祝福"] = {
278254,
},
["Ping Self - 8. Boss Is Dead"] = {
278256,
},
["死去的骑士"] = {
278259,
},
["振动强化"] = {
278260,
},
["Dummy Will of the Corruptor Expires"] = {
278262,
},
["Dead Pig to Villager - Cosmetic Explosion"] = {
278266,
},
["森林之王的智慧"] = {
278267,
},
["Fire Dissolve In"] = {
278268,
},
["提兹的飞机"] = {
278269,
},
["Civilian Jump into Water"] = {
278270,
},
["Civilian Gets Eaten by Shark"] = {
278274,
},
["Teleport to the Wind's Redemption (Fly In)"] = {
278277,
},
["选择邦桑迪"] = {
278278,
},
["选择卡格瓦"] = {
278282,
},
["将玩家传送出地下城"] = {
278283,
470968,
470969,
1217414,
1258907,
},
["永恒祝福"] = {
278285,
},
["深渊的恐惧"] = {
278286,
},
["克劳洛克之力"] = {
278287,
278288,
},
["深渊召唤"] = {
278289,
278294,
310766,
311266,
},
["Walk Replacement"] = {
278291,
},
["腐烂的玉米"] = {
278292,
},
["召唤土灵信使"] = {
278293,
278315,
},
["Teleport Horde Players Out of Dungeon"] = {
278298,
},
["腐烂的土豆"] = {
278299,
},
["腐烂的苹果"] = {
278300,
312264,
312310,
313135,
317252,
},
["腐烂的南瓜"] = {
278301,
},
["腐烂的橙子"] = {
278302,
},
["腐烂的甜瓜"] = {
278304,
},
["腐烂的大蒜"] = {
278305,
},
["腐烂的芜菁"] = {
278306,
},
["腐烂的青瓜"] = {
278307,
},
["腐烂的香蕉"] = {
278308,
},
["墓穴啃噬"] = {
278316,
},
["末日余波"] = {
278317,
},
["地精船长大喊"] = {
278319,
},
["身背猿猴"] = {
278320,
},
["海族斩击"] = {
278322,
400439,
},
["猎鲸矛钩"] = {
278323,
},
["邪术推搡"] = {
278332,
312712,
},
["摄魂密咒"] = {
278343,
},
["[DNT] Jen's Flavor Spell"] = {
278344,
278345,
278346,
278347,
278349,
278351,
278353,
278354,
278355,
278357,
278686,
278687,
278688,
278689,
278691,
278692,
278693,
278694,
278695,
278696,
},
["鲜血憎恨"] = {
278356,
},
["血之憎恨"] = {
278359,
},
["怒鬃冲冠"] = {
278364,
},
["涂了沥青的火把"] = {
278367,
},
["暗淡光线"] = {
278369,
401503,
},
["暗影四伏"] = {
278370,
},
["潮汐撞击"] = {
278371,
},
["纯粹黑暗"] = {
278372,
},
["漆黑无光"] = {
278373,
},
["往复切削"] = {
278376,
},
["无情强化"] = {
278377,
278831,
},
["黑暗炽烈"] = {
278378,
278379,
},
["海上风暴"] = {
278381,
278382,
},
["风暴涌动"] = {
278383,
},
["狂风之唤"] = {
278385,
},
["冷血本能"] = {
278388,
278389,
},
["召唤……希巴拉"] = {
278391,
},
["召唤……祖达萨港口"] = {
278395,
},
["钳断动脉"] = {
278396,
},
["Warlock - Demonology - Shadow Dissolve In FX"] = {
278398,
},
["Teleport Shredder to Start"] = {
278399,
},
["Teleport to the Great Sea (Backup)"] = {
278404,
279728,
},
["Ping Luci to Move"] = {
278405,
},
["复仇爆发"] = {
278406,
},
["Weather - Heavy Rain (Unique)"] = {
278408,
},
["蹒跚横扫"] = {
278409,
},
["歪斜棚屋"] = {
278410,
278412,
},
["临时艾泽里特探测器"] = {
278411,
},
["镍铜探鱼器"] = {
278413,
},
["草草缝合的浪息亚麻布"] = {
278414,
},
["雷银马刺"] = {
278415,
},
["磁性矿工锄"] = {
278416,
},
["白金磨石"] = {
278417,
},
["分解杖"] = {
278418,
},
["万花筒镜片"] = {
278419,
},
["草药追踪药水"] = {
278420,
},
["放错地方的丧葬者祭品"] = {
278421,
},
["赤红墨水罐"] = {
278422,
},
["琥珀集结号角"] = {
278423,
},
["Ping Luci and Cleardawn"] = {
278424,
},
["收集电虫器"] = {
278425,
},
["Ping Luci for Cleanup"] = {
278426,
},
["化学家的笔记"] = {
278428,
},
["寄生虫"] = {
278431,
},
["无尽虚空"] = {
278442,
278473,
278477,
317627,
317630,
317631,
317634,
317699,
},
["选择吉布尔"] = {
278446,
278797,
},
["选择阿昆达"] = {
278447,
278471,
},
["Lightning FX"] = {
278455,
},
["守卫引导"] = {
278457,
},
["雕像重筑"] = {
278474,
278476,
278602,
},
["已损坏"] = {
278478,
},
["永恒符文武器"] = {
278479,
278534,
278543,
},
["杀戮之冰"] = {
278480,
278603,
},
["溃疡伤口"] = {
278482,
},
["丧钟"] = {
278483,
},
["诅咒之骨"] = {
278484,
279502,
279503,
},
["最后的惊喜"] = {
278489,
279606,
},
["嗜血之刃"] = {
278493,
278729,
278736,
},
["Cosmetic - Sit (WASit01) - Kmart"] = {
278498,
},
["风暴滑翔机"] = {
278499,
},
["狂怒之眼"] = {
278500,
279442,
},
["咒符之环"] = {
278502,
278766,
278769,
389718,
},
["月光弹片"] = {
278507,
279641,
415169,
},
["庸医之手"] = {
278508,
},
["涌血裂伤"] = {
278509,
279468,
279471,
},
["溶血回复"] = {
278510,
279536,
279537,
},
["守护者之怒"] = {
278511,
279540,
279541,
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
["午夜鲑鱼"] = {
278512,
278517,
},
["疟疾"] = {
278516,
},
["拿取卡亚可乐"] = {
278518,
},
["超强版卡亚可乐"] = {
278524,
},
["投掷超强版卡亚可乐"] = {
278525,
278526,
},
["领导兽群"] = {
278528,
},
["快速装填"] = {
278530,
378771,
378772,
385646,
431156,
},
["荒野生存"] = {
278532,
279589,
},
["鱼叉连击"] = {
278533,
279591,
279593,
},
["刺激火花"] = {
278536,
279080,
279081,
},
["爆炸回响"] = {
278537,
},
["复制焚化"] = {
278538,
279084,
},
["烈火意志"] = {
278539,
279715,
383499,
383501,
},
["海沙酒吧"] = {
278545,
},
["Carrying War Trike Battery"] = {
278547,
},
["无头骑士的炉石"] = {
278559,
},
["砮皂的试炼"] = {
278569,
278767,
383714,
383733,
},
["如煎似熬"] = {
278570,
},
["醉踪步"] = {
278571,
279605,
387046,
387047,
},
["双臂无力"] = {
278572,
},
["钢趾皮靴"] = {
278575,
},
["铲球"] = {
278579,
278621,
278644,
},
["精湛拳法"] = {
278580,
391330,
},
["Tooltip Test"] = {
278588,
},
["钩逮上船"] = {
278592,
278601,
278604,
},
["审判官的优雅"] = {
278593,
278784,
278785,
},
["破晓"] = {
278594,
279406,
387879,
1253363,
1253364,
1253370,
},
["飞舞之盾"] = {
278605,
278951,
278954,
378457,
},
["Ping Treasure Chest"] = {
278606,
},
["Transform - Druid Bear Form - Night Elf"] = {
278608,
},
["激励勇士"] = {
278609,
279387,
279397,
393019,
393020,
393022,
},
["Cosmetic - Stand and Drink Breakable (Meat)"] = {
278613,
},
["Personal Clone Desummon"] = {
278616,
280853,
},
["无情审讯"] = {
278617,
279201,
279204,
337297,
337315,
383388,
383389,
},
["Cosmetic - Eat Loop, Breakable"] = {
278620,
},
["[DNT] AOE Force Cast"] = {
278623,
278624,
278625,
278626,
278627,
278630,
278631,
278632,
278633,
278634,
278635,
278636,
278638,
278639,
321167,
},
["轻蔑的训诫"] = {
278629,
278904,
313267,
},
["持久之光"] = {
278643,
279245,
390685,
},
["愈合之语"] = {
278645,
},
["Taloc Override Display Power"] = {
278647,
},
["加尼的恩惠"] = {
278650,
},
["幽灵凤凰"] = {
278656,
},
["红牌"] = {
278660,
278669,
278673,
},
["狂乱合唱"] = {
278661,
279572,
},
["暗影窒息"] = {
278666,
279703,
385478,
394664,
},
["飞羽屠杀"] = {
278672,
278679,
},
["攻击卡灵顿"] = {
278674,
},
["祸兮福兮"] = {
278675,
278962,
},
["袖里乾坤"] = {
278676,
279712,
279714,
381828,
394120,
1257886,
},
["浸水的烈酒"] = {
278678,
},
["第一支舞"] = {
278681,
278981,
382505,
470677,
470678,
},
["惊骇轰鸣"] = {
278682,
},
["命中注定"] = {
278683,
279720,
305128,
321432,
411784,
},
["自然和谐"] = {
278697,
279027,
281823,
443442,
},
["烈酒投掷"] = {
278699,
278702,
278706,
},
["Zandalar Arena VO Cooldown Aura"] = {
278700,
},
["深渊之涌"] = {
278704,
440615,
440617,
455978,
456052,
470587,
1227704,
1227710,
1227713,
},
["撼地余震"] = {
278709,
279522,
279523,
279553,
279556,
},
["瓦芒迪的呼唤"] = {
278712,
},
["可憎构造体"] = {
278714,
},
["喷涌灵魂"] = {
278715,
279504,
279505,
288384,
462383,
462384,
},
["快速充能"] = {
278716,
},
["淤血之握"] = {
278717,
278724,
278742,
278746,
},
["Pressure Point (Passive)"] = {
278718,
},
["钻心剧痛"] = {
278721,
1260209,
},
["电虫器过载"] = {
278728,
},
["献出供品"] = {
278730,
},
["音波回响"] = {
278731,
},
["恶魔流星"] = {
278737,
387396,
},
["禁断知识"] = {
278738,
279665,
279666,
300053,
300055,
324113,
324114,
355811,
356029,
359015,
371352,
371356,
371357,
371358,
389840,
389842,
394766,
1242158,
1242223,
1244516,
1256565,
1256566,
},
["面粉炸弹过载"] = {
278739,
},
["海妖和声"] = {
278743,
278744,
},
["翻滚浩劫"] = {
278747,
278931,
387569,
387570,
},
["混乱狱火"] = {
278748,
279672,
279673,
1244788,
1244860,
},
["战争之王"] = {
278752,
279202,
279203,
},
["哀嚎绝望"] = {
278755,
},
["被强化的艾泽拉斯之心"] = {
278756,
},
["怒气冲天"] = {
278757,
278840,
278841,
},
["鲁莽劈砍"] = {
278758,
279632,
283810,
293104,
293105,
1279954,
1279955,
},
["蜜蜂信息素过载"] = {
278759,
},
["无情报复"] = {
278760,
278991,
278999,
},
["钢铁要塞"] = {
278765,
279141,
279142,
},
["Ping Nigel to Appear"] = {
278768,
},
["Zandalar Arena Reaction Trigger - Low Health"] = {
278770,
},
["Zandalar Arena Reaction Trigger"] = {
278771,
},
["野蛮血浆"] = {
278772,
278773,
},
["Arena Reaction Trigger - Low Health"] = {
278775,
},
["Arena Reaction Trigger"] = {
278776,
},
["恐惧气息"] = {
278777,
},
["检查珊瑚"] = {
278778,
},
["畅饮"] = {
278779,
},
["侏儒扭曲装置"] = {
278780,
279275,
},
["奔流鲜血"] = {
278781,
278783,
278787,
},
["收集蜜蜂信息素"] = {
278782,
},
["击杀灵魂荆棘"] = {
278792,
},
["Cancel All Azeroth Scene Spells"] = {
278793,
},
["Looted Treasure"] = {
278794,
},
["Ping Amaki Trolls"] = {
278798,
},
["菇妖王的命令"] = {
278799,
278802,
278805,
},
["激活发射器"] = {
278800,
278801,
403791,
403815,
403819,
403821,
403823,
403824,
},
["无尽之海鳐鱼"] = {
278803,
},
["雄狮谋略"] = {
278806,
},
["剧毒之水"] = {
278811,
},
["雄狮圣恩"] = {
278812,
278815,
},
["脑部冻结"] = {
278813,
280605,
},
["麻痹之池"] = {
278816,
},
["琥珀诱捕"] = {
278818,
279558,
},
["雄狮之力"] = {
278819,
391972,
},
["沉重的网"] = {
278822,
},
["死菌缠绕"] = {
278825,
},
["争霸艾泽拉斯探路者"] = {
278833,
281576,
},
["菌之哀伤饿了"] = {
278837,
278847,
},
["血色喷薄"] = {
278848,
278850,
278853,
278857,
278861,
},
["传送门：暴风城，码头区"] = {
278851,
},
["签名售书"] = {
278858,
},
["符文之凛"] = {
278859,
278862,
},
["潮汐之血反应"] = {
278863,
},
["切削喷吐"] = {
278866,
},
["实用发条晶塔"] = {
278869,
},
["On the Eve - Kill Credit"] = {
278870,
281118,
},
["投掷蒂基不倒翁"] = {
278872,
278879,
},
["幽魂帷幔"] = {
278873,
},
["导电触角"] = {
278874,
278875,
},
["剧毒触须"] = {
278876,
278877,
},
["嗡鸣露水"] = {
278878,
},
["刀瓣"] = {
278880,
278883,
},
["剧烈失血"] = {
278881,
278884,
278886,
278890,
278893,
},
["Milk Pail Override"] = {
278892,
},
["Herbalism Trap - Siren's Sting - Alliance"] = {
278896,
},
["瓶装狂风"] = {
278897,
278898,
},
["Herbalism Trap - Siren's Sting - Horde"] = {
278900,
},
["萤火虫腹部"] = {
278903,
},
["碎石者之鳞"] = {
278907,
},
["神准箭羽"] = {
278908,
278930,
},
["上佳锯刃齿"] = {
278909,
278911,
},
["争霸艾泽拉斯考古学"] = {
278912,
},
["投掷荧光河豚"] = {
278913,
291110,
291112,
291114,
291117,
291119,
},
["鬼灵符文监牢"] = {
278914,
},
["冷酷之颅雕像"] = {
278915,
},
["海曼的炉石"] = {
278916,
278949,
},
["闪光之尘"] = {
278917,
},
["凝胶鱼卵"] = {
278918,
},
["Send Pike Event"] = {
278921,
},
["赠送巨魔之恨"] = {
278922,
},
["赠送岩洞潘趣酒"] = {
278923,
},
["赠送邦桑迪僵尸酒"] = {
278924,
},
["赠送祖尔琴酒"] = {
278925,
},
["Kul Tiras Arena Crowd Boos (Sound Only)"] = {
278926,
},
["赠送魔吉托"] = {
278928,
},
["赠送加尼汁"] = {
278929,
},
["赠送阿曼尼鸡尾酒"] = {
278932,
},
["喷发涌动"] = {
278933,
278934,
},
["Kul Tiras Arena Crowd Cheers (Sound Only)"] = {
278937,
305253,
},
["恶毒幻象"] = {
278938,
278995,
},
["静滞蘑菇"] = {
278939,
},
["沉重横扫"] = {
278947,
329698,
},
["猛扑之爪"] = {
278948,
278950,
},
["衰落意志"] = {
278961,
},
["Lightning Dissolve Out"] = {
278965,
283844,
},
["炽焰炉石天马"] = {
278966,
},
["振翅冲锋"] = {
278967,
},
["吉安娜消失"] = {
278970,
278983,
278984,
},
["威慑气场"] = {
278972,
278974,
},
["风暴之雷"] = {
278977,
278978,
},
["拍浪水母"] = {
278979,
},
["召唤被束缚的潮汐元素"] = {
278986,
},
["溅血之怒"] = {
278990,
},
["追随者：珊蒂斯·羽月"] = {
278996,
},
["精华碎裂"] = {
279013,
},
["心脏震击"] = {
279014,
279015,
279016,
},
["燃烧淤泥"] = {
279017,
1301198,
},
["Teleport + Abandon"] = {
279018,
},
["找到第一块碎片"] = {
279021,
},
["找到第二块碎片"] = {
279022,
},
["找到第三块碎片"] = {
279023,
},
["找到第四块碎片"] = {
279024,
},
["召唤女巫"] = {
279025,
280244,
280273,
280275,
},
["自然和谐：火焰"] = {
279028,
},
["自然和谐：冰霜"] = {
279029,
},
["刀刃散射"] = {
279030,
284945,
289818,
1291385,
},
["燃烧洪流"] = {
279031,
279032,
292902,
},
["自然和谐：自然"] = {
279033,
},
["泽姆兰独木舟旗帜"] = {
279038,
},
["G6火箭！"] = {
279040,
279041,
},
["L3型精英修理机器人"] = {
279044,
},
["World Quest Boat (Empty)"] = {
279046,
},
["Arena Low Health Dying Trigger"] = {
279047,
},
["黑暗拥抱"] = {
279048,
},
["召唤骑乘用鹦鹉"] = {
279049,
300175,
},
["Ship Enters Dungeon 2"] = {
279050,
},
["移除隐形合剂"] = {
279053,
},
["涌动粗粝"] = {
279055,
279064,
279068,
},
["活化神秘武器"] = {
279057,
279059,
},
["诅咒视觉"] = {
279058,
},
["酒杯痛殴"] = {
279060,
303467,
305027,
},
["豺狼人标靶木桶"] = {
279063,
},
["幽魂宠物饼干"] = {
279065,
},
["Weary Spirit Binding Return"] = {
279066,
},
["加速时间"] = {
279067,
348062,
348171,
376908,
403912,
405671,
},
["聆听音乐的韵律"] = {
279069,
279074,
279075,
281789,
291109,
291116,
},
["召唤聚会图腾"] = {
279072,
},
["迪斯科海蜇"] = {
279073,
},
["阿昆达营火"] = {
279076,
},
["阿昆达的星火"] = {
279077,
},
["净化挥舞"] = {
279078,
},
["旅行者的徽记"] = {
279083,
281781,
281782,
281783,
281784,
281785,
281787,
281788,
},
["佐卡罗广场"] = {
279085,
},
["被困的洛阿神灵"] = {
279086,
},
["工匠平台"] = {
279088,
},
["终局的启幕"] = {
279089,
},
["深水潜游"] = {
279090,
},
["下锚"] = {
279091,
},
["小动物燃烧"] = {
279092,
},
["投掷爆炸装置"] = {
279100,
},
["显示洞穴中的沃里克"] = {
279102,
},
["脱离潜行"] = {
279104,
},
["Cancel/Start Conversation"] = {
279108,
},
["Despawn (with Delay)"] = {
279109,
},
["召唤水手"] = {
279111,
287763,
},
["End Conversation"] = {
279115,
279117,
},
["骑乘雷象"] = {
279119,
},
["召唤爆破装置"] = {
279120,
},
["爆炸装置"] = {
279121,
},
["Skybox Aura"] = {
279122,
},
["Phasing"] = {
279123,
279124,
279125,
279126,
279127,
279128,
},
["断根鼠"] = {
279129,
},
["乘坐潜水艇"] = {
279130,
279131,
},
["油腻喷溅"] = {
279137,
402237,
},
["洪亮呼号"] = {
279139,
279144,
},
["召唤补给"] = {
279143,
},
["召唤战斗雷象"] = {
279148,
},
["Deadliest Cache: Desummon Vehicle"] = {
279149,
},
["智力战斗药水"] = {
279151,
279162,
279163,
279164,
},
["敏捷战斗药水"] = {
279152,
279159,
279160,
279161,
},
["力量战斗药水"] = {
279153,
279168,
279169,
279170,
},
["耐力战斗药水"] = {
279154,
279165,
279166,
279167,
},
["Crawg Eating"] = {
279156,
},
["海曼的避风港"] = {
279158,
},
["布鲁图斯"] = {
279171,
},
["血律"] = {
279172,
279193,
279194,
},
["防晒霜喷洒"] = {
279173,
},
["围攻伯拉勒斯"] = {
279174,
},
["召唤钢铁板箱"] = {
279175,
279176,
},
["让开！"] = {
279177,
},
["诸王之眠"] = {
279178,
},
["扳手猛击"] = {
279199,
473691,
},
["深海鳗鱼"] = {
279205,
},
["海风大黄蜂"] = {
279206,
},
["克莱因猎隼"] = {
279207,
},
["德鲁斯瓦猪崽"] = {
279208,
},
["疯狂短尾兔"] = {
279209,
},
["怨齿掠行者"] = {
279210,
},
["巨翼鹦鹉"] = {
279211,
},
["机械土拨鼠"] = {
279212,
},
["柳魔幼兽"] = {
279213,
},
["小小恐角龙"] = {
279214,
},
["赞达拉嚼膝者"] = {
279215,
},
["吸血蛛幼虫"] = {
279216,
},
["好奇的特拉格"] = {
279217,
},
["小本冯"] = {
279218,
},
["球潮虫幼崽"] = {
279219,
},
["加尼的子嗣"] = {
279220,
},
["沼泽蟾蜍"] = {
279221,
},
["被诅咒的妖术师"] = {
279224,
372390,
},
["巨蜥幼体"] = {
279225,
},
["蓝色蝴蝶"] = {
279226,
},
["淡水钳爪蟹"] = {
279227,
},
["赤红蛙"] = {
279228,
},
["托加的旅馆"] = {
279229,
},
["长满藤壶的寄居蟹"] = {
279230,
},
["沙漠黄蜂"] = {
279231,
},
["寇帕"] = {
279232,
},
["食肉鞭笞者"] = {
279233,
},
["艾泽里提"] = {
279234,
},
["更多轰炸"] = {
279235,
},
["炸弹碎片"] = {
279236,
},
["泽姆兰之灾"] = {
279237,
279324,
},
["狐人的勇士"] = {
279238,
279327,
},
["沙丘骑手"] = {
279239,
279240,
279241,
279242,
279328,
},
["恶心黏液"] = {
279244,
},
["击晕意志"] = {
279246,
},
["以神灵之名！"] = {
279251,
280779,
},
["辐射热量"] = {
279252,
},
["钙化甲壳"] = {
279254,
},
["The Coup, Replay"] = {
279255,
},
["Zandalar Forever - Closing Scene, Replay"] = {
279256,
},
["神灵传说"] = {
279257,
},
["酒吧巡游"] = {
279258,
},
["闪光页岩"] = {
279259,
},
["Blood Gate Cinematic, Replay"] = {
279261,
},
["Replay Blood Troll Threat"] = {
279263,
279493,
},
["Flag Rosaline Story"] = {
279265,
279798,
279799,
},
["银色镶边"] = {
279266,
},
["下颚"] = {
279268,
},
["魅力四射"] = {
279270,
},
["打开蛛网大门"] = {
279271,
},
["穿刺之指"] = {
279272,
},
["驯龙高手"] = {
279273,
},
["帕库追随者"] = {
279274,
},
["修理攻城坦克"] = {
279276,
279277,
},
["致死命运"] = {
279278,
296146,
},
["[DNT] Boralus Conversation"] = {
279281,
},
["[DNT]  Pride of Azshara Aura"] = {
279282,
284179,
},
["[DNT] Cosmetic - Falconer Aura"] = {
279283,
281023,
},
["[DNT] Cosmetic - Chimney Sweep"] = {
279284,
281055,
281056,
},
["[DNT] Kill Credit"] = {
279285,
289440,
294736,
294737,
294738,
294911,
294925,
295270,
300386,
307546,
312447,
315139,
315379,
315791,
316955,
317311,
320152,
320384,
321298,
321418,
321439,
321730,
321733,
324477,
324478,
324481,
325714,
328646,
328648,
328653,
328962,
329708,
332740,
335800,
335874,
347103,
347104,
347105,
347115,
347116,
347117,
347118,
347119,
347120,
347121,
347122,
347123,
347124,
347125,
348712,
349237,
349241,
349362,
349431,
349434,
349435,
349436,
349443,
349662,
351620,
355649,
355652,
359478,
359505,
359596,
359609,
359644,
360353,
361411,
361497,
362438,
363304,
365713,
365926,
365943,
365944,
366562,
369348,
369349,
369350,
369941,
370492,
372257,
372999,
373800,
373823,
373824,
374103,
374167,
374331,
374363,
374370,
374452,
374536,
374595,
375024,
375267,
375597,
375627,
376977,
377228,
377812,
381704,
383511,
383528,
383694,
385080,
385626,
385629,
386347,
390101,
390479,
390794,
395119,
395909,
400219,
402961,
405238,
405240,
405241,
405242,
405244,
405245,
405246,
405247,
405248,
405249,
405250,
405251,
405252,
405470,
405888,
406782,
407337,
407549,
407643,
407644,
407705,
408050,
408758,
409977,
411184,
413797,
413816,
414004,
414080,
414082,
414084,
414087,
414494,
414592,
415626,
417017,
417294,
417390,
418191,
419069,
419350,
419357,
419360,
419362,
419363,
419834,
420167,
421357,
422279,
422285,
422287,
422289,
422290,
422644,
423516,
423836,
424863,
425326,
425750,
427584,
430275,
430303,
430767,
431289,
431290,
432324,
432325,
432461,
433814,
433942,
433943,
434293,
434295,
434381,
434383,
434384,
434385,
434749,
434846,
435439,
436033,
436706,
437662,
439041,
439809,
441789,
443276,
443573,
444513,
444520,
444846,
446013,
446511,
447011,
449565,
450709,
451264,
455389,
455969,
456449,
459810,
459811,
459821,
459926,
459959,
460081,
460383,
460413,
462294,
462367,
462405,
462412,
463014,
463191,
463230,
463245,
463261,
463304,
463310,
463311,
463315,
464466,
464474,
464625,
464651,
464689,
464958,
465088,
465090,
465092,
465132,
465135,
465141,
465146,
465563,
465889,
465901,
467100,
468683,
468684,
468685,
468686,
468697,
468705,
468740,
468914,
468930,
469127,
469187,
469195,
469248,
470817,
470912,
470936,
471609,
471762,
472500,
473216,
473358,
474280,
1213844,
1215762,
1216144,
1217264,
1219175,
1219237,
1219719,
1220470,
1220697,
1220704,
1221760,
1221817,
1225566,
1229473,
1230617,
1231427,
1231429,
1235670,
1239449,
1241849,
1243841,
1246101,
1246148,
1247299,
1249486,
1249567,
1249635,
1249930,
1249952,
1250069,
1250277,
1250295,
1250296,
1250297,
1250298,
1250299,
1251588,
1251800,
1251864,
1252902,
1253967,
1254087,
1258079,
1258897,
1260758,
1260922,
1262412,
1262679,
1263934,
1264308,
1264323,
1266163,
1267099,
1267103,
1267106,
1270969,
1270970,
1271093,
1271095,
1271096,
1271097,
1272347,
1273041,
1276272,
1277690,
1278273,
1278792,
1279382,
1279383,
1279384,
1279410,
1279739,
1281710,
1282132,
1286023,
1286451,
1286647,
1287469,
1288589,
1289673,
1290460,
1291033,
1291093,
1291096,
1293296,
1293363,
1293368,
1294771,
1294773,
1295347,
1298509,
1299081,
1299082,
1299856,
1301515,
1301566,
1301925,
1301996,
1305785,
1305797,
1305817,
1305818,
1305820,
1310064,
1310071,
1311702,
1314386,
},
["[DNT] Cancel Aura"] = {
279286,
289656,
305424,
306240,
306446,
308093,
313760,
317597,
325581,
331534,
333661,
337608,
338028,
339488,
340367,
340370,
340795,
342775,
347714,
351873,
356478,
369000,
369001,
369002,
369003,
369004,
398537,
399990,
424525,
426549,
452275,
453891,
453907,
455513,
458883,
465472,
467483,
467982,
471614,
472048,
1216917,
1226695,
1226938,
1235598,
1239365,
1268740,
1270374,
1270388,
1270389,
1270390,
1272291,
1284812,
1288755,
1290663,
1290693,
1291711,
1291829,
1291864,
1293595,
1294047,
1295194,
1296171,
1300592,
1302387,
1315463,
1318911,
1325498,
1325752,
},
["[DNT] Large Boat Jump"] = {
279287,
281560,
},
["[DNT] Cancel Thresher Aura"] = {
279288,
},
["[DNT] Set Proudmoore Admiralty to Friendly"] = {
279289,
},
["[DNT] Area Trigger 3"] = {
279290,
},
["[DNT] Flavor Spell"] = {
279291,
279292,
279295,
279296,
279297,
279298,
345037,
},
["[DNT] Cosmetic - Paintbrush in Mouth"] = {
279293,
},
["[DNT] Aura Test"] = {
279300,
},
["展现绝望"] = {
279301,
},
["托卡纳塔设置"] = {
279304,
},
["饿疯的球潮虫"] = {
279305,
279310,
},
["棘语者月光酒"] = {
279308,
},
["狩猎侏罗纪"] = {
279309,
},
["第七军团间谍捕手"] = {
279311,
},
["把水果蛋糕喂给雷龙"] = {
279312,
},
["菌菇大丰收"] = {
279314,
},
["赞达拉间谍捕手"] = {
279315,
279377,
279378,
279380,
},
["石上沙，血中画"] = {
279316,
},
["真的失控了"] = {
279317,
279376,
},
["青蛙报仇，十年不晚"] = {
279318,
279375,
},
["末日启示录"] = {
279319,
279374,
},
["片刻喘息"] = {
279320,
},
["向你的主人低头"] = {
279321,
},
["多吃蔬菜"] = {
279322,
},
["沙海捕手"] = {
279323,
},
["沃里克的勇士"] = {
279325,
},
["Flag Ancel Chat"] = {
279326,
},
["沙丘拾荒者"] = {
279329,
},
["炸弹黑科技"] = {
279330,
},
["山地野餐曲"] = {
279333,
},
["松露例餐"] = {
279335,
},
["蝇群"] = {
279336,
},
["成就的黑暗精华"] = {
279337,
},
["传送到激流堡"] = {
279340,
279518,
279519,
285403,
285404,
},
["急救队"] = {
279341,
},
["心惊肉跳"] = {
279342,
296921,
},
["+20 库尔提拉斯工程学"] = {
279347,
},
["+20 赞达拉工程学"] = {
279349,
},
["长线骗局"] = {
279353,
},
["天降正义"] = {
279358,
},
["数字化助手"] = {
279359,
},
["海贤传说"] = {
279360,
},
["挑剔之手"] = {
279361,
},
["开除军籍"] = {
279364,
},
["艾泽里特液滴"] = {
279365,
},
["机械巨口蛙"] = {
279368,
},
["最危险的战利品"] = {
279369,
},
["大型狼蛛"] = {
279371,
},
["女王眼镜蛇"] = {
279372,
},
["前进！刃兽王！"] = {
279373,
},
["真漂亮！"] = {
279379,
},
["传送至阿戈罗克"] = {
279382,
279499,
279500,
285379,
285380,
},
["NPC Ping"] = {
279383,
279384,
279385,
279386,
279571,
279599,
279698,
279710,
280759,
280760,
280761,
280762,
280763,
280764,
280765,
280766,
280767,
280768,
},
["Gorak Tul Exit [DNT]"] = {
279388,
},
["备用法术"] = {
279389,
279390,
279391,
279392,
279393,
279394,
279395,
},
["Backup Spell [DNT]"] = {
279396,
289658,
289659,
289660,
289661,
289875,
290835,
290864,
290871,
343462,
343463,
343464,
343465,
343466,
343467,
344621,
358665,
358666,
358667,
358668,
358669,
358670,
358671,
358672,
358673,
358674,
359066,
359067,
359068,
396940,
396941,
396942,
397028,
397029,
400068,
426816,
426861,
},
["Flag Icon Unlock"] = {
279398,
},
["远古外皮"] = {
279399,
279400,
},
["投掷手雷！"] = {
279404,
279409,
},
["狐人废品商的护甲"] = {
279407,
},
["沃顿奈战旗"] = {
279408,
},
["坚强"] = {
279411,
341114,
341115,
},
["抚慰弦律"] = {
279412,
},
["战争前线：激流堡之战"] = {
279414,
279443,
},
["瘟疫狂乱"] = {
279415,
1259132,
1259141,
1259143,
},
["切骨刀"] = {
279416,
279426,
},
["百战老兵"] = {
279423,
},
["失落的栉龙"] = {
279433,
},
["抱齿兽宝宝"] = {
279435,
},
["Quest Launch"] = {
279445,
279446,
279497,
285877,
285965,
410292,
},
["禁止移动"] = {
279448,
},
["摄影闪光灯"] = {
279451,
},
["绞杀射击"] = {
279452,
279453,
},
["征服者的镰牙之喉"] = {
279454,
},
["高地野马"] = {
279456,
},
["失意高地野马"] = {
279457,
},
["丢失的笛子"] = {
279458,
},
["眩目仪容"] = {
279462,
279463,
},
["暮光复仇者"] = {
279466,
},
["岩角跃渊者"] = {
279467,
},
["秦薛的永恒魁麟"] = {
279469,
},
["盐壳打击"] = {
279470,
279472,
},
["灰皮恐角龙"] = {
279474,
},
["黑暗符文战斧"] = {
279479,
},
["时间扰动"] = {
279482,
},
["撒网器5000型"] = {
279490,
},
["一个女巫！"] = {
279509,
279545,
},
["传送到伯拉勒斯"] = {
279520,
},
["血腥之雾"] = {
279524,
279525,
1263729,
1263743,
1263752,
1263774,
},
["狂野撕裂"] = {
279527,
},
["吉恩"] = {
279530,
},
["沉没步伐"] = {
279535,
381321,
},
["破裂射击"] = {
279538,
},
["盐水膨胀"] = {
279539,
279542,
279543,
},
["船锚打击"] = {
279544,
},
["Shadow Visual State"] = {
279551,
},
["层叠鬃毛"] = {
279552,
279555,
340605,
384721,
},
["君王之剑"] = {
279554,
},
["附近有火"] = {
279562,
},
["迅捷白化迅猛龙"] = {
279569,
},
["窒息沼气"] = {
279575,
},
["恐虱吸血者"] = {
279576,
},
["旋转之刃"] = {
279581,
279582,
279584,
},
["Blooming Star Moss Visual (DNT)"] = {
279583,
280159,
},
["Blooming Star Moss Credit (DNT)"] = {
279587,
},
["小毛驴"] = {
279608,
},
["啮颅者"] = {
279611,
},
["轰炸阿戈罗克"] = {
279612,
},
["双月"] = {
279620,
281847,
},
["传送门效果：阿斯特兰纳"] = {
279623,
},
["传送门：阿斯特兰纳"] = {
279624,
},
["蠕行绒蛛"] = {
279631,
},
["奥德鲁斯幼苗"] = {
279638,
},
["Bar Tend Stand"] = {
279639,
281819,
},
["活跃精神"] = {
279642,
279646,
279647,
279648,
289335,
},
["虚空蠕动者"] = {
279643,
},
["Nazmir Raid - Disc Boss - Temp Teleport"] = {
279644,
},
["微型泰坦宝珠"] = {
279657,
},
["战俘"] = {
279658,
},
["风土病毒"] = {
279660,
279661,
279662,
},
["传播感染"] = {
279663,
},
["鲜血胆汁"] = {
279664,
},
["细菌爆发"] = {
279669,
},
["Blooming Siren's Sting Credit (DNT)"] = {
279676,
},
["Blooming Siren's Sting Visual (DNT)"] = {
279677,
280160,
},
["Winter's Kiss Cluster Credit (DNT)"] = {
279679,
},
["Winter's Kiss Cluster Visual (DNT)"] = {
279681,
},
["小痂"] = {
279686,
},
["激光笔"] = {
279704,
279711,
279713,
312050,
340811,
},
["狂怒之鸣"] = {
279723,
},
["腐臭之羽"] = {
279724,
},
["Teleport to the Wind's Redemption (Fly In Backup)"] = {
279727,
},
["召唤元素卫士"] = {
279730,
279755,
279756,
279757,
},
["准备作战！"] = {
279737,
290165,
},
["豪华召回卷轴"] = {
279741,
},
["内心真相"] = {
279742,
},
["Energy Gain [DNT]"] = {
279747,
},
["离开钻探机"] = {
279753,
288162,
},
["机械老鼠"] = {
279765,
},
["奥尔法之赐"] = {
279766,
},
["柳魔皮肤"] = {
279767,
},
["有害气体"] = {
279769,
279776,
},
["悚然角斗士的奖赏"] = {
279772,
},
["悚然决斗士的奖赏"] = {
279773,
281083,
281087,
281091,
281804,
},
["悚然竞争者的奖赏"] = {
279774,
281085,
281089,
281093,
281802,
},
["悚然挑战者的奖赏"] = {
279775,
281084,
281088,
281092,
281803,
},
["林地护理"] = {
279778,
279779,
279793,
383193,
},
["Blocker [DNT]"] = {
279781,
279785,
397871,
397875,
399743,
411421,
419396,
},
["骨头投掷"] = {
279786,
279791,
},
["促进命运"] = {
279787,
279794,
279801,
279805,
},
["战刃横扫"] = {
279788,
},
["Abandon Quest: Rig Robbing"] = {
279789,
},
["悚然争斗者的奖赏"] = {
279790,
281086,
281090,
281094,
281801,
},
["蛮锤劫掠者"] = {
279817,
},
["滋养生长"] = {
279818,
},
["坐在阿薯中"] = {
279819,
},
["召唤阿薯"] = {
279820,
},
["铁木根须"] = {
279821,
},
["狮鹫骑士"] = {
279823,
},
["艾露恩之甲"] = {
279828,
},
["火岩潜能"] = {
279829,
279830,
},
["坐在东克手中"] = {
279832,
},
["召唤东克"] = {
279834,
},
["War Campaign Auto-Launch"] = {
279835,
279836,
279837,
279838,
279839,
279840,
279841,
279842,
279844,
},
["碎裂之跃"] = {
279847,
453585,
453586,
453589,
},
["召唤生命之树"] = {
279849,
281466,
281467,
281518,
281519,
},
["冰河突击"] = {
279854,
279855,
279856,
378947,
379024,
379029,
},
["异常冲击"] = {
279867,
},
["枯木恐翼蝠"] = {
279868,
},
["神火射线"] = {
279870,
279871,
279932,
},
["光明之浴"] = {
279872,
279873,
279874,
},
["最高指挥官"] = {
279878,
279879,
279884,
279885,
305599,
},
["托加的迅捷"] = {
279882,
},
["轧柄的麦酒"] = {
279888,
},
["返回海墙"] = {
279892,
},
["Launch Underwater Quests"] = {
279894,
},
["拿着钥匙"] = {
279898,
},
["柳魔形态"] = {
279903,
},
["获得隐形合剂"] = {
279905,
},
["8.0 Carry Small Turtle"] = {
279906,
},
["爆发耀斑"] = {
279909,
279911,
279913,
},
["紧急着陆"] = {
279912,
1281745,
},
["栖木"] = {
279916,
},
["开阖掌法"] = {
279918,
279921,
279922,
392970,
392972,
392973,
},
["Shut Down Scenario"] = {
279919,
279920,
},
["大地链接"] = {
279926,
279927,
279928,
395061,
},
["小弗兹"] = {
279929,
},
["小聒"] = {
279930,
},
["Sporonite Bomb Achievement Credit"] = {
279931,
},
["Discordant Cadenza Trigger Aura"] = {
279933,
},
["火盆之帽"] = {
279934,
},
["刚刚好"] = {
279935,
},
["升降机高度"] = {
279936,
},
["召唤铁砧守卫"] = {
279938,
279939,
},
["制造公式"] = {
279944,
},
["小伙计"] = {
279945,
},
["无法拒绝的建议"] = {
279946,
},
["肮脏之腹"] = {
279963,
},
["传送至破灭沉降梯底层"] = {
279964,
},
["剧毒腐化"] = {
279965,
279994,
},
["仪式献祭"] = {
279966,
279972,
279974,
1259785,
1259786,
1259789,
1259794,
1265767,
1270245,
},
["强化艾泽拉斯之心"] = {
279969,
279970,
279971,
279990,
279991,
280025,
280026,
280028,
280029,
280083,
280100,
280102,
280150,
280153,
280156,
280424,
280442,
280584,
284183,
295708,
304787,
},
["石头 "] = {
279973,
},
["幽魂之面"] = {
279977,
},
["辛迪加面具"] = {
279983,
},
["空的食物袋"] = {
279984,
},
["投出魔法趣味石块"] = {
279989,
279995,
},
["毒心诅咒"] = {
279997,
},
["Kul Tiras: Skip Intro"] = {
279998,
293943,
},
["进行仪式"] = {
280004,
280067,
280068,
},
["进行仪式：第一步"] = {
280005,
},
["进行仪式：第二步"] = {
280006,
},
["德鲁斯特捕魂法器"] = {
280007,
},
["使用捕魂法器"] = {
280008,
},
["烈火装甲"] = {
280009,
},
["娴熟掩护"] = {
280014,
280169,
280170,
},
["地堂腿法"] = {
280016,
280182,
280184,
280187,
},
["壮士烈马"] = {
280017,
280189,
280191,
280192,
},
["扭曲魔法"] = {
280018,
280198,
352027,
352033,
363239,
},
["Cancel Shredder Summon"] = {
280019,
},
["隐匿斗篷"] = {
280020,
280199,
280200,
280201,
},
["绝望之力"] = {
280022,
280207,
280208,
},
["光荣时刻"] = {
280023,
280209,
280210,
311203,
311206,
311207,
311209,
311302,
311303,
327193,
393899,
},
["嫩化光环"] = {
280030,
},
["Remove Brutosaur Food and Grant Kill Credit"] = {
280038,
280054,
280055,
},
["Rappelling Rope - Up"] = {
280042,
},
["Rappelling Rope Beam"] = {
280043,
},
["Snake Statue [DNT]"] = {
280045,
},
["把一块原始西瓜喂给雷龙"] = {
280050,
},
["把蛇肉串喂给雷龙"] = {
280051,
},
["考格雷什的冷却用品"] = {
280053,
},
["时光回响"] = {
280057,
281224,
281225,
281629,
435263,
},
["深炉装甲"] = {
280058,
},
["黑石装甲"] = {
280059,
},
["恶臭肢干 "] = {
280061,
297575,
297580,
},
["群体混乱"] = {
280062,
297421,
},
["鼠须的幸运符"] = {
280064,
},
["兔子的咒符"] = {
280065,
},
["跳足可乐"] = {
280070,
},
["麦粒块"] = {
280071,
},
["绿薄荷口香糖"] = {
280073,
},
["“健康”薯片"] = {
280074,
},
["库卡隆钢铁之星"] = {
280075,
280076,
},
["Stop Toll"] = {
280077,
},
["Stop Lantern"] = {
280078,
},
["Stop Blood"] = {
280079,
},
["摧毁装甲"] = {
280080,
},
["被遗弃的徽戒"] = {
280081,
},
["瓦格里形态"] = {
280082,
},
["枯木之锣"] = {
280084,
280086,
},
["心之强化"] = {
280087,
296483,
296764,
302907,
},
["Firelands Lava Visual DNT"] = {
280090,
},
["工程望远镜"] = {
280091,
},
["艾泽拉斯之心物品等级提高"] = {
280094,
295717,
295720,
},
["传送至塔兰吉的惩戒"] = {
280096,
},
["Ping Vulpera Boss Fight Allies - Start Fight"] = {
280099,
},
["凯尔希到达"] = {
280103,
},
["追踪法术"] = {
280105,
},
["缚魂迷雾"] = {
280106,
281123,
297160,
},
["任务"] = {
280108,
292255,
292256,
292257,
292258,
292259,
292699,
292710,
292858,
292859,
292866,
292867,
295597,
295632,
295633,
295635,
295636,
295924,
295925,
295926,
296487,
296488,
296489,
296490,
296491,
296606,
296607,
296608,
296609,
296610,
296699,
296703,
296710,
296711,
296906,
296907,
296908,
304858,
304874,
304892,
304958,
304960,
304961,
304962,
304963,
304964,
304965,
304990,
305077,
305078,
305079,
305080,
305081,
305589,
305910,
306647,
306649,
306650,
306651,
306658,
306669,
307246,
307247,
307248,
307249,
307841,
308399,
309565,
309663,
309735,
309788,
310027,
310384,
310460,
387574,
398564,
398565,
398567,
398568,
398569,
398570,
405128,
405129,
405130,
405132,
405133,
405135,
456530,
},
["追踪旗"] = {
280114,
1260255,
},
["被遗弃的监狱钥匙"] = {
280118,
280124,
},
["考沃克装束"] = {
280121,
},
["胜利宣言"] = {
280128,
280211,
280212,
},
["8.0 Fishmonger - Fish and Scroll"] = {
280129,
},
["训练有素的猎隼"] = {
280130,
},
["召唤凯尔希"] = {
280131,
311852,
},
["穆罗克头盔"] = {
280133,
},
["闪火佳酿"] = {
280134,
},
["钢铁之翼"] = {
280135,
280136,
},
["召唤蛇人火炮"] = {
280145,
},
["沙丘阔步者"] = {
280151,
},
["毒心卷轴"] = {
280152,
280158,
},
["邦邦"] = {
280157,
},
["Council of Captains Intro Conversation"] = {
280162,
},
["分裂炸弹"] = {
280163,
280662,
280663,
280984,
282825,
},
["柳魔护符"] = {
280164,
280171,
289319,
289320,
289327,
},
["炽热弹射油锯"] = {
280168,
},
["自动灼疗机"] = {
280172,
},
["突触火花电容"] = {
280174,
},
["相对性常态化装置"] = {
280178,
},
["Spawn Wreckage"] = {
280179,
280180,
},
["个人护盾机"] = {
280181,
280660,
280661,
},
["迷你攻城塔"] = {
280185,
},
["迷你战争机器"] = {
280188,
},
["玩具攻城塔"] = {
280190,
},
["Cosmetic - SitGround and Drink Breakable (Vulpera Gourd)"] = {
280194,
},
["玩具战争机器"] = {
280196,
},
["传送到格罗尔之唤号"] = {
280215,
},
["拾取艾泽里特"] = {
280216,
},
["重置艾泽里特强化的物品"] = {
280220,
},
["传送到伯拉勒斯港"] = {
280222,
},
["取消鸟类召唤"] = {
280225,
},
["传送至赞达拉港"] = {
280228,
289902,
},
["清除鸟类"] = {
280239,
},
["末日启示"] = {
280267,
280268,
280269,
},
["强化怒击"] = {
280270,
383854,
},
["妖术香肠"] = {
280271,
280276,
},
["毒心妖肠"] = {
280282,
},
["影中暗刃"] = {
280284,
280285,
280286,
},
["迅捷复仇"] = {
280288,
280289,
280290,
280291,
},
["Sailor Interact"] = {
280300,
},
["Send Event - Meerah + Kiro Leave Vorrik's Sanctum"] = {
280305,
},
["乌古特仪祭之鼓"] = {
280308,
},
["灭绝小精灵"] = {
280309,
},
["制造妖术傀儡"] = {
280310,
},
["黑暗之咬"] = {
280311,
},
["Council of Captains Outro Conversation"] = {
280314,
280341,
280342,
},
["Don't Stalk Me"] = {
280315,
280318,
280319,
280339,
280343,
280344,
},
["Nathaniel Test FullScreen FX"] = {
280316,
},
["Garrote - Silence"] = {
280322,
},
["要你命5000"] = {
280327,
280328,
280329,
},
["赤鳞幼崽"] = {
280331,
},
["血石掘洞虫"] = {
280332,
},
["小鼻"] = {
280333,
},
["麝腹幼犊"] = {
280334,
},
["幼年盐壳龙虾人"] = {
280335,
},
["恐虫幼体"] = {
280336,
},
["寒光浪行者"] = {
280337,
},
["沃卢卡尔吸血蛛"] = {
280338,
},
["Vulpera Kid - Helmet"] = {
280349,
},
["幽灵附身"] = {
280360,
323597,
323743,
},
["移除幽灵附身"] = {
280364,
},
["同袍战友"] = {
280366,
280376,
417887,
},
["Kill Credit: Event Complete"] = {
280374,
},
["Akunda's Bite Cluster Credit (DNT)"] = {
280377,
},
["Akunda's Bite Cluster Visual (DNT)"] = {
280379,
},
["火炮烈酒"] = {
280382,
280387,
},
["压力渐增"] = {
280385,
},
["幽灵附身射线"] = {
280388,
},
["Cosmetic - Void Tendrils"] = {
280390,
},
["血肉顺劈"] = {
280392,
},
["莱克拉靠近了"] = {
280396,
},
["库尔提拉斯热舞"] = {
280401,
280535,
280537,
280538,
},
["血祭之力"] = {
280407,
280408,
280409,
},
["激励兽群"] = {
280410,
280411,
280412,
280413,
},
["玛格汉的传承"] = {
280416,
},
["黑铁的传承"] = {
280417,
},
["艾泽里特齐射"] = {
280418,
280437,
280612,
280613,
288144,
288145,
},
["修理黑铁砧"] = {
280420,
},
["恐惧压迫"] = {
280422,
281439,
351117,
351118,
357886,
},
["食尸畸兽"] = {
280428,
},
["呼啸狂沙"] = {
280429,
280432,
280433,
366091,
366092,
366097,
},
["释放艾泽拉斯之心"] = {
280431,
},
["德鲁斯特之王的祸患"] = {
280434,
280435,
280445,
280446,
},
["Ping Cogbutton"] = {
280438,
},
["地平线上的船"] = {
280448,
280449,
},
["花式滑行"] = {
280456,
},
["冰冻自由式"] = {
280457,
},
["滑坡"] = {
280458,
},
["Teleport to the Wind's Redemption (Deck)"] = {
280459,
},
["协和宝珠"] = {
280461,
280490,
},
["神圣波"] = {
280462,
},
["携带战刃"] = {
280464,
},
["设置能量"] = {
280465,
},
["试跑"] = {
280466,
},
["Last Stand: Krennan Aranas Guardian Aura - Bug fix WOW8-28953"] = {
280468,
},
["需要在女妖之啸号上使用"] = {
280477,
},
["设置能量为0"] = {
280479,
},
["Quest RP"] = {
280480,
},
["切割甲板"] = {
280487,
},
["穿刺战刃"] = {
280488,
},
["拖拽计时器"] = {
280498,
},
["Drag Race Credit"] = {
280499,
},
["乌布里克的外观"] = {
280511,
},
["闪避身法"] = {
280515,
},
["怨毒尖刺"] = {
280521,
},
["冷酷印记"] = {
280523,
},
["恐惧迫近"] = {
280525,
280526,
},
["World - Generic (Cut to Black - 5 seconds)"] = {
280527,
},
["拿着库尔提拉斯杯子"] = {
280529,
},
["乌布里克传送"] = {
280536,
},
["强化皮革"] = {
280541,
},
["快步鞋垫"] = {
280542,
},
["折弯的钢铁装甲"] = {
280543,
},
["弹簧尖刺"] = {
280544,
280545,
},
["迷惑符文"] = {
280546,
},
["虹壳坠饰"] = {
280547,
},
["攻击附近敌人"] = {
280548,
},
["强能饮剂"] = {
280549,
},
["Set Health (Random 30%-55%)"] = {
280552,
},
["坚固护甲涂装"] = {
280553,
},
["泰坦档案库"] = {
280555,
280708,
280709,
},
["激光矩阵"] = {
280559,
280702,
280703,
280705,
280706,
280707,
},
["Abyssal Scepter Preview"] = {
280562,
},
["Energy Color Override"] = {
280563,
},
["社“喙”老大"] = {
280564,
},
["斯威提的甜美战利品"] = {
280566,
281850,
281852,
281986,
},
["重组阵列"] = {
280573,
281237,
},
["Skyscorcher Death"] = {
280575,
280576,
280589,
},
["战斗荣耀"] = {
280577,
280778,
280780,
},
["Credit - Bloodfly"] = {
280578,
},
["反击之怒"] = {
280579,
280785,
280787,
280788,
},
["团结之力"] = {
280580,
280848,
311210,
311211,
311212,
311213,
311304,
311306,
313643,
},
["集体意志"] = {
280581,
280830,
280837,
},
["战场集火"] = {
280582,
280816,
280817,
282724,
},
["点燃所有火炬"] = {
280592,
281061,
},
["调整火炬"] = {
280593,
280594,
280595,
281039,
},
["希尔瓦娜斯的决心"] = {
280598,
280806,
280809,
280810,
},
["召唤海潮贤者"] = {
280599,
280600,
},
["检查独特性"] = {
280608,
352230,
},
["迅捷洪流"] = {
280614,
280615,
390290,
},
["弹簧跃蟾"] = {
280617,
},
["吃撑的吸血蛛"] = {
280618,
},
["解放者之力"] = {
280623,
280851,
280852,
},
["最终赠礼"] = {
280624,
280860,
280861,
280862,
},
["众志成城"] = {
280625,
280865,
},
["团结一致"] = {
280626,
280856,
280858,
},
["战场精准"] = {
280627,
280854,
280855,
282720,
},
["安度因的奉献"] = {
280628,
280872,
280874,
280876,
},
["须蜡火烛"] = {
280632,
},
["悸草"] = {
280635,
},
["渣客城特别礼花"] = {
280639,
},
["绿皮惊心烟花"] = {
280640,
},
["时光之眼"] = {
280641,
},
["标准化提升"] = {
280653,
},
["标准化降低"] = {
280654,
},
["火花线圈"] = {
280655,
280846,
280847,
},
["安息导弹"] = {
280656,
},
["9.0 Blacksmithing - Crafted Reagent 08"] = {
280657,
},
["愈伤导弹"] = {
280658,
},
["9.0 Blacksmithing - Crafted Reagent 07"] = {
280659,
},
["Harbor Cannon Fire Cosmetic"] = {
280665,
280666,
280995,
},
["Harbor Azerite Cannon Fire Cosmetic"] = {
280667,
280668,
281013,
},
["Azerite Kill Credit"] = {
280669,
},
["“逝去之蜂”年鉴学识"] = {
280670,
},
["野人铁护胸"] = {
280671,
},
["兰多伊的敏锐之眼"] = {
280672,
},
["谨慎守卫"] = {
280675,
},
["Dungeon Intro"] = {
280680,
280685,
},
["Boss 3 Defeated"] = {
280681,
280686,
},
["Boss 4 Intro"] = {
280682,
280687,
},
["Boss 3 Intro"] = {
280683,
280688,
},
["Boss 4 Defeated"] = {
280684,
280689,
373396,
},
["INTERNAL BOT - 2 Minute Drain"] = {
280701,
},
["屏息袖剑"] = {
280717,
},
["影分身"] = {
280719,
280720,
281786,
282438,
282439,
282440,
282448,
282449,
282480,
1269560,
1269663,
1305994,
},
["炉石退场"] = {
280726,
},
["桶壳蟹"] = {
280727,
},
["剪子爵士"] = {
280728,
},
["狂暴的邪能之爪"] = {
280729,
},
["纯心骏马"] = {
280730,
},
["Legion Legendary - Increase Damage Done"] = {
280737,
},
["Legion Legendary - Reduces Damage Taken"] = {
280738,
},
["Legion Legendary - Increase Healing Done"] = {
280739,
},
["Legion Legendary - Increase Healing Done and Damage Done"] = {
280740,
},
["Legion Legendary - Reduce Damage Taken and Increase Damage Done"] = {
280741,
},
["Backup Spell"] = {
280758,
},
["破城者"] = {
280772,
280773,
},
["Riding Transport"] = {
280781,
},
["Invasion"] = {
280793,
280801,
280802,
280807,
280823,
280826,
280831,
280832,
280838,
280839,
},
["黑暗升华"] = {
280800,
313264,
314312,
391109,
},
["连接中……"] = {
280825,
},
["奥格瑞玛英雄战旗"] = {
280827,
},
["暴风城勇士战旗"] = {
280828,
},
["修复中……"] = {
280834,
},
["破坏中……"] = {
280835,
},
["兽人之力"] = {
280841,
},
["巨魔之力"] = {
280842,
},
["牛头人之力"] = {
280843,
},
["被遗忘者之力"] = {
280844,
416272,
},
["辛多雷之力"] = {
280845,
},
["Spinning Dazar'alor Disk Scene"] = {
280857,
},
["人类之力"] = {
280866,
},
["暗夜精灵之力"] = {
280867,
},
["矮人之力"] = {
280868,
},
["德莱尼之力"] = {
280869,
},
["侏儒之力"] = {
280870,
},
["洛阿神灵传说"] = {
280875,
280878,
280881,
280882,
280883,
280884,
280885,
280886,
280894,
280895,
280896,
280897,
280898,
280899,
280900,
},
["Inv"] = {
280903,
},
["Enter Mole Machine"] = {
280928,
},
["Barrage Of Many Bombs - Random (DNT)"] = {
280983,
},
["Sorry Bud"] = {
280985,
281414,
},
["[DNT] Gryphon Ride"] = {
280989,
},
["船锚"] = {
280993,
},
["Taloc Effects [DNT]"] = {
281003,
},
["Last Chance at Humanity: Despawn Personal Summons - Extended fix for WOW8-28953 [DNT]"] = {
281009,
},
["[DNT] Azerite Powder Keg"] = {
281011,
},
["[DNT] Keg Drop"] = {
281021,
281022,
},
["怒气补充"] = {
281038,
},
["声威血铸骏马"] = {
281044,
},
["Launch Quest (DNT)"] = {
281050,
1242034,
},
["[DNT] Fallhaven Scene"] = {
281051,
281070,
281071,
},
["跳过"] = {
281052,
281550,
281553,
},
["[DNT] Raptari Rider"] = {
281054,
281060,
},
["Despawn Personal Phase: Out Like Flynn"] = {
281062,
},
["[DNT] Brannon is Near"] = {
281072,
},
["水手道标"] = {
281073,
281082,
281097,
},
["使用强效控制护符"] = {
281095,
},
["不稳定的机关"] = {
281104,
},
["[DNT] Return to Play Area"] = {
281111,
281112,
341769,
341772,
342199,
342200,
},
["[DNT] Reset Ping"] = {
281113,
281212,
328163,
387567,
},
["联盟控制"] = {
281114,
281115,
},
["部落控制"] = {
281116,
281117,
},
["Mole Machine DNT"] = {
281124,
},
["卡多雷精魂"] = {
281126,
422024,
422029,
422032,
428366,
431392,
431394,
431886,
},
["[DNT] Revenant Inactive"] = {
281127,
},
["古银币"] = {
281128,
290479,
},
["Hezrel Message to Talanji (DNT)"] = {
281132,
},
["Azerite Wound (DNT)"] = {
281136,
},
["Foolish Endeavors: Quest Abandon [DNT]"] = {
281137,
},
["[DNT]Cancel Cannon Aura"] = {
281138,
},
["可破坏的卡牌"] = {
281139,
},
["[DNT] Move Quest Abandoned"] = {
281142,
},
["[DNT] Shell Game Match Sound"] = {
281147,
},
["Ettin - Client Scene - DNT"] = {
281148,
},
["PvP Supply Drop Open - Horde Wins"] = {
281158,
},
["PvP Supply Drop Open - Alliance Wins"] = {
281159,
},
["[DNT] Event - Winston Fly In - TSH"] = {
281162,
},
["8.0 PVP - End of Rated Match - Bonus Roll Prompt - Dread Gladiator's Gear"] = {
281164,
285666,
285668,
},
["8.0 PVP - End of Rated Match - Bonus Roll - Dread Gladiator's Gear"] = {
281166,
285665,
285667,
},
["Throw Paper Zeppelin"] = {
281169,
},
["Mission Improbable: Krokk Guardian Aura"] = {
281172,
},
["召唤棘语者"] = {
281173,
},
["[DNT] Norwington Aura"] = {
281175,
},
["召唤至高岭保卫者"] = {
281176,
},
["戈霍恩的折磨"] = {
281181,
},
["Quest Complete: Loaded For Bear"] = {
281183,
},
["Azerite Wound Force Cast (DNT)"] = {
281185,
},
["召唤驮马"] = {
281192,
281193,
},
["荣光旗帜"] = {
281194,
281215,
281216,
412524,
},
["[DNT] Ping Witches"] = {
281198,
},
["Force Low LOD (Do Not Translate, No Display)"] = {
281206,
},
["Lil' Siege Tower Attack (DNT)"] = {
281220,
},
["Lil' Siege Tower Focus (DNT)"] = {
281221,
},
["Lil' Siege Tower (DNT)"] = {
281222,
},
["Cosmetic - On Fire (DNT)"] = {
281226,
},
["香蕉贮藏"] = {
281227,
},
["一车弯刀"] = {
281228,
},
["黑齿佳酿"] = {
281229,
},
["斯威提的大餐"] = {
281230,
},
["雾气精通"] = {
281231,
},
["Lil' War Machine Attack (DNT)"] = {
281232,
},
["Lil' War Machine Focus (DNT)"] = {
281233,
},
["Lil' War Machine (DNT)"] = {
281234,
},
["[DNT] Transition"] = {
281235,
432571,
444002,
},
["Lil' Siege Tower Pet Death (DNT)"] = {
281236,
},
["迅捷着陆"] = {
281240,
281413,
},
["异域美味"] = {
281241,
},
["Suicide (DNT)"] = {
281243,
},
["[DNT] Use Abilities Check"] = {
281244,
},
["[DNT] Use Abilities Allowed"] = {
281245,
},
["Despawn Spirits"] = {
281246,
340509,
},
["[DNT] Cancel Abilities Allowed Aura"] = {
281250,
},
["Can't See Falstad (DNT)"] = {
281251,
281252,
},
["Test Spell Token - Enchantment (DNT)"] = {
281260,
},
["食人魔大使"] = {
281266,
},
["野牛人火油炉"] = {
281286,
},
["锦鱼光球"] = {
281288,
},
["Play Scene: Pirates Fall Back"] = {
281292,
},
["[DNT] The Secret Weapon"] = {
281294,
},
["穴居人伪装"] = {
281298,
},
["猢狲伪装"] = {
281302,
},
["亡灵猴子面具"] = {
281303,
},
["制造熟透的香蕉"] = {
281306,
},
["Preload Personal Phase"] = {
281307,
},
["Doug Test - Rampage"] = {
281316,
},
["[DNT] Blood Gate Cinematic"] = {
281321,
},
["Cancel Client Scene (DNT)"] = {
281322,
},
["信风活力"] = {
281329,
},
["Deadliest Cache: Hide Sinker"] = {
281333,
},
["In Water"] = {
281334,
},
["Deadliest Cache: Desummon Sinker"] = {
281336,
},
["Conversation: Post Movie (Tides of War)"] = {
281343,
},
["Trash Event Outro Conversation"] = {
281345,
281346,
},
["召唤崇拜者"] = {
281360,
281367,
281368,
},
["Achievement Complete [DNT]"] = {
281363,
315703,
315704,
315705,
315706,
315707,
315708,
316199,
316201,
316202,
316203,
316204,
316205,
316206,
316207,
316208,
316209,
316332,
316333,
317515,
317516,
317517,
317518,
317519,
1228445,
1228447,
1228452,
1228459,
1228466,
1229079,
1229080,
1229161,
1229163,
1229164,
1229398,
1229399,
1229400,
1229401,
1229404,
1229410,
1229411,
1229413,
1229415,
1229417,
1229419,
1229420,
1229428,
1229429,
1229431,
1229434,
1229435,
1229436,
1229438,
1229439,
1229440,
1229471,
1229701,
1229710,
1229712,
1230561,
1230562,
},
["Player Catcher: Teleport to Stormwind Keep"] = {
281364,
},
["崇拜者"] = {
281372,
},
["On Jaina's Ship"] = {
281378,
},
["Cleanup: Loaded For Bear"] = {
281379,
},
["Farmhand Cleanup"] = {
281380,
},
["Larry Test Polymorph Morag Brute"] = {
281383,
},
["[DNT] Alpha State 0%"] = {
281387,
},
["绝望一搏"] = {
281390,
},
["德鲁斯特回响"] = {
281392,
},
["Event"] = {
281395,
298250,
},
["传送门：达萨罗"] = {
281402,
},
["传送：达萨罗"] = {
281404,
289283,
},
["Portal Effect: Boralus"] = {
281405,
283145,
},
["Portal Effect: Dazar'alor"] = {
281406,
283546,
},
["Battleboar Cleanup"] = {
281408,
},
["Brug Check"] = {
281417,
},
["[DNT] Phase"] = {
281435,
410914,
410915,
411148,
411151,
465784,
1224557,
1245120,
1245138,
1253532,
1265126,
1265349,
1283800,
},
["[DNT] Area Trigger 2"] = {
281436,
},
["[DNT] Area Trigger 1"] = {
281437,
},
["[DNT] Cancel Aura - Phase"] = {
281443,
},
["Nothing"] = {
281447,
},
["和蔼之灵"] = {
281470,
},
["[DNT] Validated Quest Accept"] = {
281471,
},
["[DNT] Send Event Summon Boat"] = {
281477,
},
["[DNT] Malfurion Arrival"] = {
281478,
},
["[DNT] Boat to Fate's End Exclusion Aura"] = {
281480,
},
["[DNT] Boat to Fate's End Exclusion Aura Cancel and Update"] = {
281481,
},
["Client Scene - DNT"] = {
281485,
281486,
281505,
},
["[DNT] Escape Fate's End"] = {
281487,
},
["[DNT] Clear Quest"] = {
281489,
1247659,
1251769,
1252221,
},
["选中最近的小动物"] = {
281502,
},
["不稳定的催化剂"] = {
281514,
281515,
281516,
281517,
},
["Uldir Control Node - 01"] = {
281523,
},
["Uldir Control Node - 02"] = {
281524,
},
["Uldir Control Node - 03"] = {
281525,
},
["[DNT] Viq'Goth Attack Scene"] = {
281533,
},
["Talking Head"] = {
281535,
281536,
},
["[DNT] Trogg Attack Scene"] = {
281537,
},
["[DNT] Trogg Defeat Scene"] = {
281538,
},
["[DNT] Play RTC: SLC"] = {
281540,
281612,
},
["过程优化"] = {
281543,
281797,
},
["兰多伊的审视"] = {
281544,
281545,
},
["兰多伊的显圣"] = {
281546,
},
["雷萧克的鸿篇汇编"] = {
281547,
},
["非争夺中"] = {
281561,
},
["Zul Spawn"] = {
281562,
},
["[DNT] The Start of Something Good"] = {
281569,
},
["Elric Whalgrene Spawn (DNT)"] = {
281571,
},
["[DNT] Carrying Azerite"] = {
281572,
},
["[DNT] Interact"] = {
281575,
283855,
283856,
283857,
283858,
283859,
285447,
285449,
285450,
285456,
285458,
286153,
432693,
432862,
434322,
434325,
434327,
434330,
434627,
434628,
434630,
454561,
454562,
454563,
454565,
454566,
455218,
455355,
455358,
455365,
461454,
462497,
1307011,
1307260,
},
["学习争霸艾泽拉斯探路者"] = {
281577,
284751,
},
["Blood Screen Effect"] = {
281578,
},
["Clear the Deck"] = {
281579,
},
["Start Shell Game [DNT]"] = {
281580,
},
["添加"] = {
281581,
336124,
417162,
417164,
417165,
417169,
456535,
456550,
456551,
456552,
456553,
456554,
456555,
456556,
456557,
456558,
456559,
456560,
456561,
456957,
456958,
456959,
456960,
456962,
456963,
456965,
456966,
456967,
456969,
456970,
456971,
456972,
456979,
456980,
456981,
456982,
456983,
456984,
456987,
456988,
456989,
456990,
456991,
456993,
456994,
456995,
456996,
456997,
456998,
456999,
457001,
457002,
457003,
457004,
457005,
457006,
457007,
457008,
464659,
464725,
464726,
464727,
474559,
474561,
474562,
474563,
474572,
474573,
474574,
474576,
474577,
474578,
474579,
474580,
474581,
474582,
474583,
474584,
474585,
474586,
474587,
474588,
474589,
474590,
474591,
474592,
474593,
474594,
474595,
474596,
474599,
474600,
474601,
474605,
474606,
474607,
474608,
474609,
474610,
474611,
474612,
474613,
474614,
474615,
474616,
474617,
474618,
474619,
474620,
474621,
474622,
474623,
474624,
474625,
474626,
474627,
474628,
474629,
1224959,
1224961,
1224962,
1224963,
1224964,
1224965,
1224967,
1224968,
1224970,
1224972,
1224973,
1224974,
1224978,
1224979,
1224981,
1224982,
1224983,
1224985,
1224988,
1224989,
1224990,
1224991,
1224993,
1224994,
1224995,
1224996,
1224998,
1225000,
1225001,
1225061,
1225062,
1225063,
1225064,
1225065,
1225066,
1225067,
1225068,
1225069,
1225070,
1225072,
1225073,
1225076,
1225077,
1225079,
1225080,
1225081,
1225082,
1225083,
1225084,
1225085,
1225087,
1225088,
1225089,
1225090,
1225091,
1225092,
1225093,
1248523,
1248525,
1248526,
1248527,
1248529,
1248531,
1248532,
1248551,
1248552,
1248553,
1248554,
1248555,
1248556,
1248557,
1248558,
1248559,
1248560,
1248561,
1248562,
1248564,
1248565,
1248566,
1248577,
1248578,
1248579,
1248580,
1248581,
1248582,
1248583,
1248584,
1248585,
1248586,
1248587,
1248588,
1248589,
1248590,
1248591,
1248592,
1248593,
1248594,
1256170,
1261812,
1261816,
1261817,
1261818,
1262069,
1262070,
1262071,
1262072,
1262113,
1262186,
1262188,
1262189,
1262268,
1262270,
1262271,
1262272,
1283695,
1288603,
1288604,
1288605,
1288606,
1288609,
1288610,
1288611,
1288612,
1288613,
1288614,
1288615,
1288616,
1288617,
1288618,
1288619,
1288620,
1314571,
1314982,
1315161,
1315163,
1315173,
1315184,
1315186,
1315188,
},
["招募兽人步兵"] = {
281582,
},
["Nazmir Stairs Scene"] = {
281583,
},
["BFA Launch Patch Magni Quest Launch"] = {
281585,
},
["部落掷斧者"] = {
281594,
281596,
},
["马秀结束！"] = {
281601,
281602,
281603,
},
["无尽之塔"] = {
281613,
},
["Ping Priscilla Outro"] = {
281622,
},
["Carry Goat (DNT)"] = {
281628,
},
["Drop Goat (DNT)"] = {
281630,
281631,
},
["Anduin Throne Sit"] = {
281643,
},
["战狂精华"] = {
281648,
281727,
281728,
281729,
281730,
281737,
281740,
281741,
281742,
281743,
281750,
281751,
281752,
281753,
281754,
281765,
281766,
281767,
281768,
281769,
281770,
281771,
281772,
281773,
281774,
283435,
283436,
283437,
283438,
283439,
283446,
283447,
283448,
283449,
283450,
283479,
283480,
283481,
283482,
283483,
283484,
283485,
283486,
283487,
283488,
285997,
286066,
286067,
286068,
286069,
296822,
306009,
306014,
306016,
306017,
306018,
306029,
306030,
306031,
306032,
306033,
306039,
306040,
306041,
306042,
306043,
306049,
306050,
306051,
306052,
306053,
306059,
306060,
306061,
306062,
306063,
308248,
308269,
309909,
309910,
309911,
309912,
309913,
309919,
309920,
309921,
309922,
309923,
309940,
309941,
309942,
309943,
309944,
},
["[DNT] Send Event"] = {
281650,
287587,
289504,
299684,
299691,
305376,
311606,
315059,
318302,
318304,
320710,
320722,
320744,
321151,
321798,
330501,
330535,
332288,
333034,
333195,
333308,
333664,
333849,
334024,
335201,
335781,
340789,
343865,
343879,
343920,
344377,
346473,
359151,
373855,
385681,
404469,
405635,
405636,
417025,
418109,
419461,
420037,
424307,
424309,
430530,
430630,
430955,
431216,
432360,
432456,
432553,
434393,
434498,
434881,
434915,
435013,
436042,
436046,
443646,
443941,
446754,
448240,
455383,
461485,
461491,
464982,
466046,
468118,
469245,
470234,
472001,
472606,
472607,
472673,
472877,
473830,
473907,
474660,
474673,
1224550,
1225417,
1226812,
1227915,
1227933,
1228160,
1231369,
1231457,
1231461,
1231464,
1234327,
1234349,
1236930,
1237311,
1241824,
1242506,
1242667,
1242888,
1251333,
1252426,
1259080,
1259081,
1261269,
1261270,
1261271,
1261272,
1261273,
1261274,
1264119,
1264759,
1265124,
1265757,
1266769,
1270269,
1277660,
1277678,
1277746,
1277834,
1278234,
1281424,
1281425,
1281427,
1281428,
1281429,
1282222,
1282573,
1285920,
1289668,
1293761,
1293999,
1296488,
1296524,
1297410,
1318288,
1323977,
},
["联盟步兵"] = {
281653,
281656,
},
["联盟火枪手"] = {
281658,
281660,
},
["联盟牧师"] = {
281662,
281664,
},
["联盟骑士"] = {
281666,
281668,
},
["招募部队"] = {
281669,
},
["[DNT] Finale Summons"] = {
281673,
281674,
281675,
281676,
281677,
281678,
281679,
281680,
281682,
281683,
281684,
281685,
281686,
281687,
281688,
281805,
},
["Cosmetic Scene - Ships Attacking Daelin's Gate"] = {
281681,
},
["白银之手假人"] = {
281695,
},
["Fail Quest \"Cities in Dust\" [DNT]"] = {
281701,
},
["呼啸风暴之盾"] = {
281702,
},
["Zul Jump Pad Visual [DNT]"] = {
281703,
},
["战痕精华"] = {
281708,
281731,
281732,
281733,
281734,
281745,
281746,
281747,
281748,
281749,
281755,
281756,
281757,
281758,
281759,
281760,
281761,
281762,
281763,
281764,
281775,
281776,
281777,
281778,
281779,
283452,
283453,
283454,
283456,
283457,
283463,
283464,
283465,
283466,
283467,
283468,
283469,
283470,
283471,
283472,
283473,
283474,
283475,
283477,
283478,
286022,
286024,
286070,
286071,
286072,
286073,
286074,
288770,
288771,
306013,
306019,
306021,
306022,
306023,
306034,
306035,
306036,
306037,
306038,
306044,
306045,
306046,
306047,
306048,
306054,
306055,
306056,
306057,
306058,
306064,
306065,
306066,
306067,
306068,
306104,
306105,
309914,
309915,
309916,
309917,
309918,
309924,
309925,
309926,
309927,
309928,
309945,
309946,
309947,
309948,
309949,
311093,
311094,
},
["Force Cast Fail State Spells [DNT]"] = {
281710,
},
["死界之伤"] = {
281711,
281712,
},
["死界之赏"] = {
281713,
},
["粗暴唤醒"] = {
281719,
},
["恶毒胆汁"] = {
281720,
281721,
},
["海风"] = {
281723,
281724,
},
["船长的验尘手套"] = {
281725,
},
["锚链护腰"] = {
281726,
},
["无眠"] = {
281735,
281736,
281738,
281739,
281744,
},
["Flask of Invisibility (DNT)"] = {
281790,
},
["精准模块"] = {
281791,
},
["迭代电容器"] = {
281792,
},
["Play Music (DNT)"] = {
281793,
290710,
290713,
290715,
290716,
291105,
294681,
318226,
318229,
318230,
318231,
318232,
359038,
369013,
373278,
388457,
407783,
413384,
413389,
413390,
425238,
464260,
},
["效能装置"] = {
281794,
},
["适应性回路"] = {
281795,
},
["\"Cities in Dust\" Quest Accept [DNT]"] = {
281811,
},
["Under Cover of Darkness/The Imposter: Mod Stealth Level [DNT]"] = {
281836,
},
["汇帆"] = {
281841,
281842,
281843,
281844,
},
["邦桑迪的大日子"] = {
281848,
},
["Root & Ignore Gravity [DNT]"] = {
281855,
},
["Bounds"] = {
281859,
},
["Boulder"] = {
281860,
281861,
281862,
281863,
},
["[DNT] Death Trigger"] = {
281867,
281869,
},
["7.0 Artifacts - Warlock Order Formation - Start Scenario - Backup Area Trigger Teleport [DNT]"] = {
281868,
},
["飞行管理员的哨子升级：战争前线"] = {
281872,
},
["Test Pet"] = {
281878,
},
["Blood Troll Cannibalize (DNT)"] = {
281885,
},
["黑色邪恶作战刃豹"] = {
281887,
},
["白色邪恶作战刃豹"] = {
281888,
},
["白色邪恶骨骥"] = {
281889,
},
["黑色邪恶骨骥"] = {
281890,
},
["_JKL - Mod Stat Test [DNL]"] = {
281896,
},
["格里兹克的火箭跳装置"] = {
281901,
281902,
281917,
281920,
281921,
281922,
},
["艾泽里特炸药"] = {
281906,
283371,
454437,
454438,
454439,
},
["Taunt Proc Aura"] = {
281908,
},
["隐秘之鱼"] = {
281910,
345099,
},
["凶残横扫"] = {
281913,
281914,
},
["进入黑海岸队列"] = {
281915,
},
["狩猎之影"] = {
281919,
},
["超级英雄着陆"] = {
281923,
},
["飞艇燃烧"] = {
281924,
},
["清朗天气"] = {
281929,
},
["致命伏击"] = {
281932,
},
["愤怒猿猴"] = {
281938,
},
["护送其波"] = {
281941,
281945,
},
["合理的鲁莽"] = {
281942,
},
["机械干扰器"] = {
281944,
281947,
290091,
},
["安置其波"] = {
281946,
},
["Minnow Vac - Spawn Fish"] = {
281948,
},
["炽燃弹"] = {
281949,
},
["文明抽击"] = {
281950,
},
["百万深渊诱饵"] = {
281953,
},
["翼手龙滑翔"] = {
281954,
289674,
},
["FX - Test - Mind Blast + Stun"] = {
281957,
},
["FX - Test - Mind Blast + Stun (5 sec)"] = {
281958,
},
["联合能量"] = {
281959,
},
["剧毒的河豚"] = {
281964,
281976,
281977,
281988,
},
["破坏地雷"] = {
281966,
},
["关闭伐木机"] = {
281974,
},
["诱惑之焰"] = {
281980,
281981,
281982,
281989,
281992,
281995,
},
["食人鱼旋风"] = {
281983,
281984,
281985,
281990,
281996,
},
["河豚毒素"] = {
281993,
},
["其波受伤"] = {
281994,
},
["激荡治疗"] = {
281998,
284505,
},
["Erics Test"] = {
282000,
},
["[DNT] Despawn and Slow Fall"] = {
282006,
282008,
},
["重新加入战斗"] = {
282015,
},
["爱在箭中"] = {
282024,
282027,
},
["双连掌"] = {
282028,
},
["砮皂的铁蹄"] = {
282029,
},
["万相拳"] = {
282030,
284028,
284064,
284065,
284066,
284067,
284068,
284069,
284074,
285672,
285818,
286995,
287308,
287310,
287312,
287314,
287943,
290069,
290070,
},
["雾中雷火"] = {
282031,
288639,
},
["敌意之环"] = {
282032,
284146,
284656,
284668,
290308,
},
["碧玉游龙"] = {
282033,
284155,
284157,
284159,
},
["烈焰投"] = {
282034,
},
["升腾之焰"] = {
282037,
},
["烈焰凤凰"] = {
282040,
},
["精神映像"] = {
282048,
284173,
284174,
284425,
284426,
284427,
284428,
},
["未暴露"] = {
282070,
},
["Philip Carter Tracey - Send Event"] = {
282075,
},
["圣光化身"] = {
282078,
282091,
},
["神灵的契约"] = {
282079,
282080,
},
["宽衣袭击"] = {
282081,
},
["蛮兽连击"] = {
282082,
289556,
},
["蛮兽猛击"] = {
282083,
283078,
},
["自动砰砰装置9000型"] = {
282086,
282123,
282125,
286694,
377676,
377680,
383995,
383996,
},
["啜食"] = {
282087,
290290,
},
["衣服碎片"] = {
282088,
},
["复仇之锤"] = {
282092,
282096,
282097,
282108,
282127,
282132,
},
["风之恩赐"] = {
282098,
288304,
288305,
290570,
},
["解衣风暴"] = {
282099,
282100,
282101,
282102,
282103,
},
["周期性火焰伤害"] = {
282106,
},
["帕库的愤怒"] = {
282107,
282109,
282118,
282827,
283690,
},
["英雄化身：凋零骑士"] = {
282111,
},
["持久复仇"] = {
282112,
},
["Ghostly Cosmetic"] = {
282117,
287328,
288296,
290508,
290565,
291175,
291176,
291177,
317493,
326088,
332899,
414412,
429079,
474318,
1295163,
},
["恢复替代能量"] = {
282120,
},
["憎恶狂怒"] = {
282122,
},
["Carry Sack (Peasant)"] = {
282130,
},
["恶意妖术"] = {
282135,
282136,
283193,
290572,
290573,
290610,
},
["诱惑麝香"] = {
282137,
},
["引诱提议"] = {
282138,
},
["快速膨胀"] = {
282141,
},
["诱人爱意"] = {
282145,
},
["染疫溃烂"] = {
282146,
},
["紧急疏散"] = {
282150,
},
["毁灭加农炮"] = {
282153,
282182,
283004,
287851,
287890,
288166,
289928,
290502,
290704,
},
["神圣破城者"] = {
282154,
},
["贡克的愤怒"] = {
282155,
282830,
290700,
},
["虚空石"] = {
282158,
284684,
284716,
285885,
286764,
286765,
286766,
287240,
},
["风暴召唤者"] = {
282162,
284569,
284597,
285884,
286748,
286749,
286750,
287233,
291370,
291376,
291441,
291453,
454021,
},
["惊恶争斗者的绸缎护腕"] = {
282164,
282165,
282166,
},
["惊恶争斗者的绸缎腰带"] = {
282168,
282169,
282170,
},
["深海三叉戟"] = {
282171,
283088,
284768,
284769,
285883,
286688,
286689,
286690,
287237,
},
["WA Carry Log Stack (Upper Body Anim Kit)"] = {
282172,
1230804,
},
["卡多雷哨兵"] = {
282173,
282274,
},
["惊恶争斗者的绸缎长裤"] = {
282175,
282176,
282177,
},
["回旋猛击"] = {
282179,
282180,
289055,
311116,
},
["震荡回波"] = {
282181,
},
["破坏瘟疫炸弹"] = {
282189,
},
["原子猎杀飞弹"] = {
282190,
282212,
282213,
282215,
},
["惊恶争斗者的绸缎手套"] = {
282191,
282192,
282193,
},
["惊恶争斗者的绸缎软鞋"] = {
282194,
282195,
282196,
},
["携带瘟疫炸弹"] = {
282197,
282232,
},
["浪涛药水"] = {
282198,
},
["召唤尖尖"] = {
282200,
},
["Abomination In Combat Spells"] = {
282201,
},
["惊恶争斗者的绸缎披风"] = {
282204,
282275,
282276,
},
["喷气发射"] = {
282205,
287441,
},
["烧坏"] = {
282207,
},
["风暴药水"] = {
282219,
282224,
},
["Pandaria Human Peasant Box Carry"] = {
282221,
},
["Grant Abomination In Combat Spells"] = {
282226,
},
["Abomination Out of Combat Spells"] = {
282231,
},
["黑潮鱼叉"] = {
282234,
282239,
282240,
},
["猿猴折磨者3000型"] = {
282236,
282247,
},
["WA Carry Bomb Thunder Hold New Peasant"] = {
282237,
},
["投掷瘟疫炸弹"] = {
282238,
},
["猿猴折磨者"] = {
282243,
},
["推动矿车"] = {
282244,
},
["毁灭坠击"] = {
282245,
283394,
287796,
287797,
321035,
321036,
321090,
428775,
435457,
435513,
435514,
435737,
435742,
435761,
435763,
},
["Drew's Test Spell"] = {
282246,
},
["卡多雷弓兵"] = {
282251,
282267,
},
["卡多雷猎人"] = {
282253,
282273,
},
["铁枝德鲁伊"] = {
282256,
282272,
},
["被遗忘者炼金师"] = {
282258,
282279,
},
["被遗忘者长枪兵"] = {
282260,
282280,
},
["被遗忘者亡灵卫兵"] = {
282262,
282282,
},
["被遗忘者神枪手"] = {
282265,
282283,
},
["Keeper of the Grove Out of Combat Spells"] = {
282266,
},
["Keeper of the Grove In Combat Spells"] = {
282268,
},
["惊恶争斗者的强弓"] = {
282277,
282278,
282281,
},
["英雄化身：丛林守护者"] = {
282284,
},
["惊恶争斗者的锁甲护臂"] = {
282287,
282288,
282289,
},
["惊恶争斗者的锁甲护腰"] = {
282290,
282291,
282292,
},
["黑潮宝珠"] = {
282294,
282295,
},
["Abominable Enrage Ready"] = {
282297,
},
["召唤卡多雷奇美拉"] = {
282300,
},
["卡多雷奇美拉"] = {
282301,
282304,
},
["惊恶争斗者的锁甲护腿"] = {
282302,
282303,
282305,
},
["惊恶争斗者的锁甲手套"] = {
282306,
282307,
282308,
},
["惊恶争斗者的锁甲长靴"] = {
282309,
282310,
282311,
},
["惊恶争斗者的皮甲护臂"] = {
282312,
282313,
282314,
},
["惊恶争斗者的皮甲护腰"] = {
282318,
282319,
282320,
},
["惊恶争斗者的皮甲护腿"] = {
282321,
282322,
282323,
},
["惊恶争斗者的皮甲手套"] = {
282324,
282325,
282326,
},
["惊恶争斗者的皮甲长靴"] = {
282327,
282328,
282329,
},
["紧握之根"] = {
282332,
},
["一袋烟雾弹"] = {
282333,
282350,
},
["清理烟雾弹"] = {
282335,
},
["海巨人形态"] = {
282336,
287619,
},
["惊恶争斗者的直觉法杖"] = {
282343,
282344,
282345,
},
["兽人步兵守卫"] = {
282348,
},
["Abomination: Summon Vehicle"] = {
282355,
},
["使用炮艇"] = {
282357,
},
["压力释放"] = {
282362,
473245,
},
["召唤普罗德摩尔狮鹫"] = {
282366,
282369,
},
["Proudmore Gryphon - Exit at Ship"] = {
282367,
},
["米尔简的神奇药剂"] = {
282368,
},
["英雄化身：憎恶"] = {
282374,
},
["Proudmore Gryphon - Exit at Target"] = {
282375,
},
["Cosmetic - Ice Bridge"] = {
282376,
},
["暴怒猿猴"] = {
282379,
},
["狂怒猿猴"] = {
282380,
},
["哨兵的战刃"] = {
282381,
284213,
290163,
290164,
290174,
},
["纳迦女巫形态"] = {
282383,
},
["精神割裂"] = {
282384,
},
["龙虾人形态"] = {
282385,
287686,
},
["无光冲击"] = {
282386,
283524,
},
["螃蟹海盗形态"] = {
282387,
287613,
},
["女猎手"] = {
282388,
},
["联动之爪"] = {
282393,
282394,
},
["捐献铁矿"] = {
282396,
282455,
282457,
282461,
282492,
282501,
282529,
282971,
},
["捐献木材"] = {
282397,
282456,
282458,
282462,
282496,
282503,
282531,
282972,
},
["末日丧钟"] = {
282399,
282412,
},
["侏儒力场护盾"] = {
282401,
},
["火花脉冲"] = {
282406,
282408,
284283,
289226,
289228,
289232,
289233,
},
["末日之触"] = {
282415,
284851,
295479,
},
["Combat Phase Aura"] = {
282421,
353039,
},
["成熟的绿色卷心菜"] = {
282426,
},
["可口的蔬菜"] = {
282429,
},
["裂爪猛击"] = {
282444,
289560,
1244632,
},
["训练部队"] = {
282445,
284910,
},
["吉布尔的愤怒"] = {
282446,
282447,
282597,
282834,
283500,
283508,
283691,
290617,
},
["召唤火爆的炸弹机器人"] = {
282460,
282554,
282555,
282556,
},
["Shadowy Ghost Visual State, Purple"] = {
282464,
299145,
},
["Synchronous Thread - Aura"] = {
282465,
},
["巫毒轰炸"] = {
282467,
282468,
282469,
282471,
},
["召唤浪巅狮鹫"] = {
282470,
282600,
},
["Wavecrest Gryphon - Exit at Target"] = {
282472,
282601,
290064,
},
["修复时间"] = {
282473,
},
["长者祭坛"] = {
282478,
282849,
},
["时空加速"] = {
282482,
},
["林地孢子"] = {
282483,
},
["致残创裂"] = {
282484,
284221,
},
["召唤Ub3r强化目标假人"] = {
282485,
},
["征用部队"] = {
282494,
},
["Ping Assassin"] = {
282504,
},
["时光召回"] = {
282505,
282506,
},
["藤握"] = {
282507,
},
["CK Test Heartbeat Buff"] = {
282510,
},
["Miranda's Test Aura"] = {
282512,
},
["时光传送门"] = {
282513,
411957,
1220764,
},
["彼岸的幻象"] = {
282515,
287817,
},
["Ub3r之息"] = {
282516,
},
["恐惧回响"] = {
282517,
},
["召唤Ub3r哨卫Mk.X8.0型"] = {
282519,
},
["惊惧幻象"] = {
282521,
},
["死神之灵"] = {
282523,
282526,
},
["联结虚空"] = {
282524,
},
["发明！"] = {
282525,
282539,
282591,
298196,
298221,
},
["死亡强化"] = {
282533,
},
["Synchronous Thread - Mend Rift - Effect"] = {
282534,
294228,
},
["死亡化身"] = {
282540,
415130,
415245,
},
["致命猛击"] = {
282543,
282544,
1285974,
},
["致命回波"] = {
282545,
},
["Iron Stores - Can Collect"] = {
282550,
},
["虚空震颤"] = {
282552,
},
["军械库"] = {
282557,
285157,
},
["黑暗通报者"] = {
282561,
},
["力量应许"] = {
282562,
282566,
287770,
},
["Unlearn First Aid Bandages - Tailoring Not Present"] = {
282563,
},
["Unlearn First Aid Anti-Venoms - Alchemy Not Present"] = {
282564,
},
["月夜疯狂"] = {
282574,
},
["召唤攻城火炮"] = {
282575,
318237,
},
["Wood Stores - Can Collect"] = {
282576,
},
["资源储备"] = {
282577,
},
["Error - Too Much Wood"] = {
282579,
},
["Summon Siege Cannon - Aura"] = {
282580,
},
["Error - No Wood to Collect"] = {
282581,
},
["篝火闪光"] = {
282583,
},
["德洛尔米的光耀"] = {
282587,
},
["脑髓侵袭"] = {
282589,
285154,
},
["Summon Siege Cannon - Aura - Cancel"] = {
282593,
},
["Cosmetic - ChannelCastDirected Breakable (With Arcane)"] = {
282595,
},
["祭坛"] = {
282598,
285156,
},
["瘟疫炸弹弹幕"] = {
282602,
282612,
},
["传送门：旧行商大道"] = {
282603,
},
["不稳定的艾泽里特光焰"] = {
282604,
},
["厚甲糙皮"] = {
282605,
},
["Unlearn Feathered Luffa - Tailoring Not Present"] = {
282606,
},
["纪元之树"] = {
282607,
},
["永恒之树"] = {
282608,
},
["恐怖启示"] = {
282617,
282619,
282623,
},
["终焉见证"] = {
282621,
283540,
291580,
291582,
},
["不稳定的艾泽里特冲击"] = {
282624,
},
["召唤布雷泽"] = {
282626,
},
["未完成形态"] = {
282630,
361934,
362020,
},
["卡格瓦的愤怒"] = {
282633,
282635,
282636,
282683,
284709,
},
["光枭"] = {
282662,
282663,
},
["Gear Pile Effect"] = {
282665,
},
["不安之契"] = {
282675,
},
["Unlearn Inscription Recipes - Draenor Inscription Not Learned (DNT)"] = {
282677,
},
["库尔提拉斯军马"] = {
282682,
},
["林地奔跑"] = {
282687,
},
["修复三叉戟"] = {
282688,
},
["艾泽里特燃烧"] = {
282691,
},
["Synchronous Thread - Mend Rift - Visual"] = {
282697,
},
["找到海洋圣物"] = {
282698,
282712,
282714,
},
["投掷闪电"] = {
282700,
282706,
},
["应征士兵"] = {
282701,
282704,
},
["Void Stone Combat Area"] = {
282705,
},
["Breathe Deep Marker Buff"] = {
282707,
},
["召唤克拉科布的气球"] = {
282708,
},
["海盗之家"] = {
282711,
},
["授粉毒气"] = {
282713,
},
["深入匕首"] = {
282717,
},
["使用传送门"] = {
282722,
282987,
},
["骑乘路径测试"] = {
282725,
},
["持有部落战旗"] = {
282732,
},
["Breathe Deep Marker Periodic"] = {
282733,
},
["Breathe Deep Marker Search"] = {
282734,
},
["凋零覆盖"] = {
282735,
},
["神灵的愤怒"] = {
282736,
},
["Energy Tracker"] = {
282737,
282745,
282747,
282749,
282752,
286645,
},
["Zanchul Seance Phase"] = {
282739,
},
["Local Transportation - Boralus [DNT]"] = {
282740,
},
["暗影之壳"] = {
282741,
284722,
286771,
295179,
295271,
1251586,
1258176,
1260199,
1291714,
},
["风暴湮灭"] = {
282742,
282743,
284583,
284601,
286754,
286755,
},
["Local Transportation - Zuldazar [DNT]"] = {
282744,
},
["时间结构"] = {
282746,
},
["伊文的附魔棒"] = {
282748,
287494,
},
["深渊护持"] = {
282750,
283066,
283070,
283075,
283092,
284772,
284801,
284803,
284804,
284806,
286696,
286698,
286701,
286704,
292650,
292653,
292675,
},
["精灵龙脱离战斗法术"] = {
282754,
},
["英雄化身：精灵龙"] = {
282756,
},
["战斗法术中的精灵龙"] = {
282757,
},
["Altar Combat Area"] = {
282758,
},
["部落战旗（小）"] = {
282759,
},
["炸弹已投"] = {
282761,
},
["炸弹消失"] = {
282762,
},
["月光喷吐"] = {
282763,
},
["呆滞的魔像昏迷"] = {
282764,
},
["再次活化潮汐观察者"] = {
282765,
},
["星击"] = {
282766,
},
["活化碎片"] = {
282767,
},
["宁静月光"] = {
282768,
},
["活化潮汐观察者"] = {
282769,
},
["海洋之拥"] = {
282770,
282777,
282788,
282940,
},
["纳迦之皮"] = {
282771,
298441,
298442,
298461,
298466,
300789,
300797,
300800,
301076,
},
["坦克射击"] = {
282776,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual)"] = {
282787,
},
["Trigger Pa'ku's Wrath"] = {
282789,
},
["移除旗帜"] = {
282790,
},
["Loa Wrath Controller"] = {
282792,
},
["Trigger Akunda's Wrath"] = {
282793,
},
["喂服万能药剂"] = {
282794,
},
["不稳定的万能药剂"] = {
282796,
287420,
},
["Defender - Has Discovered Attacker's Portal Camp"] = {
282797,
},
["妖精之光"] = {
282798,
},
["飞行的精灵"] = {
282799,
},
["白金外壳"] = {
282801,
299869,
},
["惊恶争斗者的蚀刻之皿"] = {
282803,
282804,
282805,
},
["惊恶争斗者的扰动器"] = {
282806,
282807,
282808,
},
["惊恶争斗者的雷钢破坏者"] = {
282809,
282810,
282811,
},
["割裂痛楚"] = {
282812,
282813,
282814,
282817,
},
["吞噬思维"] = {
282818,
282819,
318771,
},
["火焰 - 大型外观"] = {
282821,
},
["召唤帕库"] = {
282822,
},
["陨落哭嚎"] = {
282823,
286060,
286077,
286164,
286168,
286209,
286211,
286212,
286213,
},
["被盗的隐形侠55型"] = {
282824,
},
["地精电击结界"] = {
282826,
},
["召唤蛛形地雷"] = {
282829,
285728,
287343,
287349,
287350,
287373,
287374,
287375,
287376,
287433,
287434,
287435,
287436,
470541,
470547,
470558,
470559,
},
["快速行走"] = {
282832,
},
["[REUSE ME] MTMM"] = {
282836,
},
["Crawler Mine - Abandon Vehicle"] = {
282837,
285734,
},
["建造投刃车"] = {
282838,
},
["库尔提拉斯孤儿哨"] = {
282840,
},
["寒甲术"] = {
282841,
287282,
287284,
287418,
},
["召唤阿昆达施法者"] = {
282846,
},
["Harpoon Launcher - Naga Visual"] = {
282848,
},
["Attacker - Has Gone Through Portal"] = {
282850,
},
["惊恶争斗者的巫术权杖"] = {
282851,
282855,
282857,
},
["Darktide Cannon Death"] = {
282852,
},
["Summon Crawler Mine - Aura"] = {
282856,
},
["惊恶争斗者的长戟"] = {
282859,
282860,
282861,
},
["惊恶争斗者的军刺"] = {
282862,
282863,
282864,
},
["惊恶争斗者的法术之刃"] = {
282865,
282866,
282867,
},
["惊恶争斗者的甲板锤"] = {
282868,
282869,
282870,
},
["惊恶争斗者的利剑"] = {
282871,
282872,
282873,
},
["战刃轰炸"] = {
282875,
282877,
282880,
282881,
282882,
282883,
282884,
282885,
282890,
282891,
282892,
283312,
284334,
288042,
288043,
288044,
},
["惊恶争斗者的护盾"] = {
282876,
282878,
282879,
},
["深渊崩塌"] = {
282886,
284809,
},
["地雷制动器"] = {
282888,
},
["惊恶争斗者的板甲护臂"] = {
282889,
283237,
283238,
},
["投掷石头"] = {
282893,
1214711,
},
["Summon Crawler Mine - Aura - Bridge Approach"] = {
282897,
},
["可以使用传送门"] = {
282899,
},
["液压碾锤"] = {
282900,
282942,
282943,
},
["传送门：时光之穴"] = {
282905,
},
["Carry Stone"] = {
282906,
},
["Capture Point Credit"] = {
282911,
334875,
},
["远古圣物"] = {
282912,
283157,
},
["虚空调和"] = {
282913,
},
["风暴调和"] = {
282915,
393359,
},
["深海调和"] = {
282916,
},
["把它装满！"] = {
282917,
},
["召唤多莉苏尔"] = {
282919,
282920,
},
["Trigger Gonk's  Wrath"] = {
282922,
},
["不准摸"] = {
282924,
},
["取消多莉苏尔"] = {
282925,
},
["风味法术"] = {
282928,
},
["碎片艾泽里特"] = {
282929,
282933,
282958,
282959,
282961,
},
["样本"] = {
282930,
363587,
},
["召唤纺时者德洛尔米"] = {
282931,
},
["纺时者德洛尔米就在附近"] = {
282932,
},
["Trigger Kimbul's  Wrath"] = {
282937,
283523,
},
["惩罚烈焰"] = {
282939,
283063,
287513,
287659,
},
["召唤艾泽里特宝箱"] = {
282941,
},
["Our War Continues Kill Credit"] = {
282948,
},
["交出信件"] = {
282950,
},
["附近的破坏者"] = {
282951,
},
["调查……"] = {
282953,
282954,
282955,
},
["裂碎的艾泽里特"] = {
282956,
282960,
},
["无处可藏2000型"] = {
282957,
},
["可以识破间谍"] = {
282967,
},
["海洋之赦"] = {
282968,
},
["Ub3r扳手"] = {
282975,
},
["时间光环"] = {
282977,
},
["Always Fail Aura"] = {
282984,
},
["召唤地精恶火"] = {
282988,
},
["Goblin Hellion - Exit at Target"] = {
282989,
},
["召唤蝙蝠坐骑"] = {
282990,
},
["召唤拉斯提·西芬奇"] = {
282991,
282992,
},
["召唤吟游诗人罗素"] = {
282993,
282994,
},
["旋律弹幕"] = {
282995,
282996,
},
["召唤厄玛·米尔福斯"] = {
282997,
282998,
},
["暴掠龙缰绳"] = {
283000,
},
["Portal Effect: Suramar Jeweled Estate"] = {
283001,
},
["On Deck Cosmetic"] = {
283003,
},
["召唤调整过的边界哨卫"] = {
283007,
},
["刃能打击"] = {
283013,
309757,
},
["水花践踏"] = {
283017,
},
["泥浆践踏"] = {
283018,
},
["喷射盐水"] = {
283024,
283064,
},
["Trigger On Deck Cosmetic"] = {
283028,
283029,
283030,
283031,
284600,
284603,
},
["Store Combat Area"] = {
283034,
},
["Trigger Infinite Shade of Delormi Exit"] = {
283047,
},
["召唤哈迪斯·普雷斯科特"] = {
283057,
283058,
},
["Unholy Aura"] = {
283060,
},
["Phasing Aura"] = {
283068,
283937,
},
["原子烈焰"] = {
283069,
},
["召唤时空裂隙"] = {
283074,
},
["退化光线"] = {
283076,
},
["海盐护盾"] = {
283080,
},
["Portal Effect: Northrend Bronze Dragonshrine"] = {
283081,
},
["命令炮手"] = {
283082,
283083,
},
["部落炮手待命"] = {
283084,
},
["Ub3r模块：训练假人"] = {
283094,
},
["Increase Size - Cosmetic"] = {
283095,
426033,
449967,
},
["Ub3r模块：火爆的炸弹机器人"] = {
283098,
283399,
},
["纺时者德洛尔米引导"] = {
283099,
},
["Ub3r模块：Ub3r哨卫Mk.X8.0型"] = {
283100,
283401,
},
["三叉戟首"] = {
283101,
284416,
},
["三叉戟柄"] = {
283102,
284417,
},
["Holding Treasure Sack + Pirate Flag (Vulpera Male)"] = {
283103,
},
["机甲爆炸"] = {
283113,
},
["风险投资公司烤枪"] = {
283117,
283118,
},
["英雄化身：女妖"] = {
283121,
},
["Banshee Out of Combat Spells"] = {
283122,
},
["Banshee In Combat Spells"] = {
283123,
},
["风暴一击"] = {
283124,
},
["隐形的"] = {
283126,
},
["致命嚎叫"] = {
283127,
283129,
286919,
286920,
286947,
287101,
287102,
},
["正在安装艾泽里特炸弹"] = {
283128,
},
["坟墓爆发"] = {
283130,
},
["时光传送门增加"] = {
283131,
},
["时光传送门减少"] = {
283132,
},
["死灵脉动"] = {
283136,
},
["圣物导能"] = {
283139,
283141,
},
["墓裔之力"] = {
283140,
},
["万磁臂"] = {
283143,
283146,
283534,
283551,
295699,
305278,
305281,
},
["苦痛冲撞"] = {
283147,
},
["召唤联盟旋翼机"] = {
283148,
283162,
},
["骑乘奇美拉"] = {
283150,
},
["幕裔标记"] = {
283151,
283152,
},
["Alliance Gyro Copter - Exit at Target"] = {
283158,
},
["召唤宝宝"] = {
283159,
},
["骑乘狮鹫宝宝"] = {
283160,
},
["巨型螃蟹"] = {
283161,
},
["巨蟹"] = {
283164,
},
["小船机枪"] = {
283165,
283166,
},
["纺时者德洛尔米引导传送门：时光之穴"] = {
283168,
},
["Ping Timeweaver Delormi - Activate Channel"] = {
283169,
},
["Ping Timeweaver Delormi - Deactivate Channel"] = {
283170,
},
["骑乘米莎"] = {
283171,
283172,
},
["Summon Rexxar  (DNT)"] = {
283175,
},
["Summon Zelling   (DNT)"] = {
283176,
},
["纺时者德洛尔米3秒引导"] = {
283177,
},
["Ride Misha  (DNT)"] = {
283178,
},
["弧形跳跃"] = {
283182,
283183,
283184,
},
["一捆斧头"] = {
283186,
283203,
283205,
},
["酒桶掷击"] = {
283188,
},
["麦酒糟"] = {
283192,
286161,
},
["Kill Credit: Declaration Witnessed"] = {
283194,
},
["对话：宣告"] = {
283195,
},
["取消对话：宣告"] = {
283198,
},
["冷浸"] = {
283199,
286117,
286167,
},
["货物绳"] = {
283200,
283201,
283204,
},
["Azerite Missile Blast (DNT)"] = {
283210,
},
["转移艾泽里特冲击"] = {
283213,
283220,
283221,
283224,
},
["定向艾泽里特冲击"] = {
283214,
},
["维持紫色火焰"] = {
283217,
},
["集结呐喊！"] = {
283222,
283223,
305509,
305510,
},
["英雄化身：树妖"] = {
283225,
},
["树妖脱离战斗法术"] = {
283226,
},
["战斗魔法中的树妖"] = {
283227,
},
["对话：介绍"] = {
283228,
},
["邦桑迪的灌注"] = {
283232,
},
["林地毒药"] = {
283233,
},
["翠绿长矛"] = {
283234,
},
["海洋之手"] = {
283235,
284525,
},
["惊恶争斗者的板甲护腰"] = {
283239,
283240,
283241,
},
["惊恶争斗者的板甲护腿"] = {
283242,
283243,
283244,
},
["惊恶争斗者的板甲手套"] = {
283245,
283247,
283248,
},
["Anims: Stand/Run/Fly/Swim/Walk/Sprint -> Hover"] = {
283246,
},
["惊恶争斗者的板甲战靴"] = {
283249,
283250,
283251,
},
["对话：进攻"] = {
283253,
},
["前往尖角码头的船"] = {
283254,
283607,
},
["巫医引导"] = {
283256,
},
["灵魂行者引导"] = {
283257,
},
["啮咬藤蔓"] = {
283258,
},
["吓人的螃蟹"] = {
283261,
},
["Rp Credit"] = {
283263,
289993,
290041,
290098,
290202,
290252,
290306,
290309,
291568,
291955,
294591,
},
["Rp Event Trigger"] = {
283265,
287646,
},
["离开钢铁之星（传送）"] = {
283267,
},
["钢铁之星法术"] = {
283268,
},
["Seance - Zanchul"] = {
283269,
283270,
},
["Apply Phase"] = {
283273,
283533,
284299,
284461,
290887,
293978,
293979,
293981,
356700,
},
["自然强化"] = {
283277,
},
["自然的召唤"] = {
283278,
283279,
286445,
},
["Cosmetic - Sethrak Wear Radar Dish Helm"] = {
283281,
},
["女妖术祭司引导"] = {
283283,
},
["召唤顾问贝尔格拉姆"] = {
283284,
},
["Taxi Nodes"] = {
283288,
},
["维持顾问贝尔格拉姆召唤"] = {
283289,
},
["投掷战斗进度"] = {
283292,
},
["Enable Aura (DNT)"] = {
283295,
283296,
283297,
283387,
283389,
287789,
},
["召唤受过训练的翼手龙"] = {
283313,
},
["装备精良"] = {
283315,
},
["皇家巨蟹"] = {
283316,
},
["召唤驯服的翼手龙"] = {
283317,
},
["Boatride Credit"] = {
283319,
},
["骑乘加氏灭世机甲"] = {
283322,
283325,
283334,
283335,
},
["量子风暴"] = {
283323,
283344,
},
["上！"] = {
283327,
},
["水流飞行"] = {
283328,
283346,
283357,
},
["按下箭头"] = {
283329,
},
["乱斗者的钱袋"] = {
283330,
},
["飞往德鲁斯瓦"] = {
283331,
292469,
},
["Iron Star Area Trigger - Damage"] = {
283332,
},
["海军统帅的帮助"] = {
283339,
},
["驾驶加氏灭世机甲"] = {
283340,
283360,
283361,
283881,
283882,
283886,
284694,
284695,
284755,
285182,
285183,
},
["Player Credit Aura"] = {
283343,
316670,
},
["龙鹰骑乘"] = {
283348,
285614,
},
["快叶"] = {
283349,
},
["活力之跃"] = {
283353,
},
["拳手钱袋 - GG工程公司"] = {
283354,
},
["拳手钱袋 - 赛莱瑟尔勋爵"] = {
283364,
},
["拳手钱袋 - 夏安-萨利什"] = {
283365,
},
["审判官诺特利"] = {
283366,
},
["荆棘之心"] = {
283368,
283370,
284554,
},
["Void Monster Visual"] = {
283369,
},
["米莎冲锋"] = {
283373,
283641,
},
["艾泽里特践踏"] = {
283374,
283382,
283385,
},
["召唤奥古斯都·霍克斯"] = {
283378,
283379,
},
["艾泽里特大歼灭"] = {
283395,
283396,
},
["Ub3r模块：Ub3r强化目标假人"] = {
283403,
},
["千兆伏特轰炸"] = {
283411,
288806,
288810,
},
["Aviash - Exit at Target"] = {
283415,
290088,
},
["传送玛多兰的书房"] = {
283416,
},
["传送旧铁炉堡"] = {
283418,
},
["全速前进"] = {
283421,
283422,
283565,
283593,
288279,
1285572,
},
["Send Trigger 42"] = {
283428,
},
["发射T恤"] = {
283434,
283451,
285329,
},
["召唤标志"] = {
283455,
291486,
354894,
},
["瘟疫易伤"] = {
283495,
},
["征战地精扳手"] = {
283502,
},
["苦痛的灵魂"] = {
283504,
},
["修理攻城载具"] = {
283506,
},
["投掷琥珀种子包"] = {
283511,
},
["强化萨拉塔斯"] = {
283517,
},
["Infinite Delormi Exit Visual"] = {
283519,
},
["永恒之龙转换"] = {
283531,
},
["麋鹿形态"] = {
283536,
},
["飞鸟形态"] = {
283537,
},
["海豹形态"] = {
283539,
},
["永恒德洛尔米引导"] = {
283545,
},
["终极灭亡"] = {
283548,
},
["Frontal Area Trigger"] = {
283549,
290295,
},
["Infinite Delormi Channel (3 SEC)"] = {
283550,
},
["灭亡之诅"] = {
283552,
283554,
},
["圣洁之刃"] = {
283572,
283573,
},
["Frost Nova Credit"] = {
283575,
},
["Time Portal Despawn"] = {
283577,
},
["Clone Jaina Passenger"] = {
283581,
},
["frost nova cosmetic"] = {
283589,
283591,
},
["骑乘旋翼机"] = {
283594,
283599,
386968,
},
["召唤吉安娜来驾船"] = {
283603,
},
["移除维持召唤"] = {
283605,
},
["飞翔的风筝龙"] = {
283613,
},
["Check if part 4 quests have all been accepted"] = {
283615,
},
["赞达拉孤儿哨"] = {
283620,
},
["Sparring Ping"] = {
283622,
283632,
},
["神圣轰击"] = {
283626,
},
["炫目信仰"] = {
283650,
283651,
},
["弹簧附肢"] = {
283653,
},
["弹射猛击"] = {
283654,
283657,
},
["_JKL - SQL Helper 2"] = {
283656,
},
["召唤暗铸十字军"] = {
283663,
},
["召唤祝圣信徒"] = {
283664,
},
["所有单位攻击"] = {
283666,
},
["猩红风暴"] = {
283668,
1247227,
},
["找到虚空石"] = {
283669,
},
["奇美拉的召唤"] = {
283683,
283684,
},
["阿昆达的愤怒"] = {
283685,
283692,
286811,
286821,
},
["纯净圣印"] = {
283686,
},
["振翅加速"] = {
283688,
289072,
},
["Teleport Ulduar"] = {
283696,
},
["玛卡卢暗流"] = {
283701,
},
["Summon Targets"] = {
283704,
283707,
283725,
283758,
},
["苦工等级2"] = {
283705,
},
["守护圣印"] = {
283709,
283780,
},
["资深苦工"] = {
283710,
},
["首席苦工"] = {
283711,
},
["火焚（击退）"] = {
283722,
360037,
},
["马形气球"] = {
283740,
},
["鱼人气球"] = {
283741,
},
["狼形气球"] = {
283744,
},
["Cosmetic - MountFlightIdle"] = {
283756,
},
["苦工藏身处"] = {
283761,
},
["操控一门火炮"] = {
283765,
},
["被阿尔萨斯束缚"] = {
283767,
},
["风暴喷射"] = {
283769,
283793,
283794,
},
["Kill Credit: Spirit of Vol'jin"] = {
283785,
},
["Black-out"] = {
283786,
284602,
},
["沃金之魂"] = {
283791,
283797,
283902,
284773,
284774,
285366,
285368,
287950,
},
["勇士之光"] = {
283795,
},
["召唤尺子"] = {
283796,
},
["贝恩·血蹄"] = {
283798,
},
["Ping Self - Explode"] = {
283800,
},
["Cosmetic Time Bubble"] = {
283801,
},
["Ping Time Bubble - Deactivate"] = {
283802,
},
["Decrowned"] = {
283806,
},
["黑体辐射"] = {
283809,
},
["召唤火车王里诺艾"] = {
283814,
283815,
},
["[DNT] Catch-All Completion"] = {
283816,
},
["Visual Aura"] = {
283819,
283835,
},
["AzerMEK Prototype Out of Combat Spells"] = {
283823,
},
["英雄化身：艾泽机甲原型机"] = {
283824,
},
["AzerMEK Prototype In Combat Spells"] = {
283825,
},
["试验性运动"] = {
283826,
},
["唤醒古树"] = {
283827,
},
["机甲毁灭者"] = {
283829,
},
["纳米机甲"] = {
283831,
},
["纳米燃烧"] = {
283837,
283838,
284762,
},
["进攻推进器"] = {
283840,
},
["Reset Quest"] = {
283843,
},
["召唤联盟囚犯"] = {
283847,
283848,
},
["Lithia Mech [DNT]"] = {
283849,
283850,
},
["General Trigger 1 to Dori'thur"] = {
283860,
},
["Cancel Maintain Summons"] = {
283861,
290071,
},
["碎片冲击"] = {
283868,
283869,
},
["翠绿歼灭"] = {
283877,
288660,
},
["钻头"] = {
283880,
},
["召唤梅卡托克"] = {
283885,
311853,
},
["Force Player Into Seat 3 (DNT)"] = {
283887,
283888,
},
["蒸汽大炮"] = {
283893,
},
["分解被打断"] = {
283896,
},
["Spirit of Vol'jin - Clean Up"] = {
283898,
},
["Xal Talk 01"] = {
283906,
},
["Shadowy Ghost Visual State, Blue"] = {
283907,
294848,
},
["召唤萨拉塔斯"] = {
283908,
},
["拉恩卡的逃脱计划"] = {
283910,
},
["暗鳞的绝望之歌"] = {
283911,
},
["飞行管理员的哨子升级：黑海岸战争前线"] = {
283919,
285261,
},
["拿着碗"] = {
283920,
},
["长枪冲锋"] = {
283921,
464600,
},
["Xal Talk 02"] = {
283922,
},
["Xal Talk 03"] = {
283923,
},
["Xal Talk 04"] = {
283924,
},
["Xal Talk 05"] = {
283925,
},
["Xal Talk 06"] = {
283926,
},
["Summon Sef Iwen Escort (DNT)"] = {
283927,
},
["保护吉安娜·普罗德摩尔"] = {
283931,
},
["Defending Jaina Proudmoore"] = {
283932,
},
["审判：正义"] = {
283933,
},
["圣洁祝福"] = {
283934,
283936,
},
["守护祝福"] = {
283940,
},
["Xal Talk 07"] = {
283943,
},
["Xal Talk 08"] = {
283944,
},
["Xal Talk 09"] = {
283945,
},
["Xal Talk 10"] = {
283946,
},
["Summon Exploding Magmite Dummy Spell"] = {
283954,
},
["圣印爆发"] = {
283955,
},
["召唤爆发的熔灵"] = {
283956,
},
["召唤部落囚犯"] = {
283963,
283964,
},
["Hold Disenchantable Item (DNT)"] = {
283967,
283968,
},
["Teleport: Horde Duo"] = {
283971,
},
["Teleport: Alliance Duo"] = {
283972,
},
["Teleport: Monkey Boss"] = {
283973,
283974,
},
["Scenario Teleport"] = {
283975,
},
["投注单"] = {
283982,
},
["失窃的补给品"] = {
283983,
},
["浸血的礼帽"] = {
283984,
},
["三角恋"] = {
283987,
291791,
},
["掩盖犯罪"] = {
283988,
291792,
},
["债台高筑"] = {
283989,
291793,
},
["赛莱瑟尔勋爵"] = {
283990,
},
["萨尔"] = {
283991,
},
["一大袋灵魂"] = {
283993,
},
["暗影卷轴"] = {
283994,
},
["签字的认罪书"] = {
283995,
},
["塔兰吉驱散"] = {
283998,
},
["心脏"] = {
284000,
291795,
},
["帽子"] = {
284001,
291796,
421635,
},
["出价最高者"] = {
284002,
},
["巫妖王"] = {
284003,
},
["隐形的暗影怪物"] = {
284004,
},
["镶满珠宝的剑"] = {
284005,
},
["吃了一半的琥珀种子包"] = {
284006,
},
["红裙子的纤维"] = {
284007,
},
["联盟间谍"] = {
284010,
},
["无聊所致"] = {
284012,
291800,
},
["雷龙形态"] = {
284013,
},
["伪造"] = {
284014,
291801,
},
["栉龙形态"] = {
284015,
},
["Fade to Black and Teleport"] = {
284016,
284019,
284450,
},
["偷东西"] = {
284017,
291802,
},
["空中吐痰"] = {
284020,
},
["赌场老板巴克多格尔"] = {
284022,
},
["暗影大师斯基兹克"] = {
284023,
},
["莉比亚拉·疫星"] = {
284024,
},
["证词"] = {
284025,
284029,
284030,
284031,
284032,
284033,
284034,
284035,
284036,
284037,
284038,
284039,
284040,
284041,
284047,
284048,
291812,
291813,
291814,
291815,
291816,
291817,
291818,
291819,
291820,
291821,
291822,
291823,
291824,
291825,
291826,
291827,
},
["无从知晓"] = {
284026,
291807,
},
["部署火花机器人"] = {
284042,
284049,
287691,
288410,
},
["Fire Lob Aura"] = {
284054,
},
["Play RTC: [TSW] Tyrande's Denial Credit"] = {
284056,
},
["Play RTC: [TSW] Tyrande's Denial"] = {
284057,
},
["火焰试炼"] = {
284058,
},
["Ancient Drust Relic Visual (DNT)"] = {
284060,
},
["走入暗影"] = {
284063,
},
["自然缠根"] = {
284071,
284109,
284110,
284122,
284123,
},
["移除个人阶段"] = {
284079,
313650,
364970,
365083,
367020,
},
["藏在桶内"] = {
284080,
},
["红宝石射线"] = {
284081,
284105,
284422,
},
["艾泽机甲激光"] = {
284082,
284127,
284128,
284133,
},
["离开藏身地"] = {
284085,
},
["水之基地"] = {
284086,
},
["成功防御"] = {
284089,
},
["太阳之井的腐化"] = {
284090,
},
["赞达拉的传承"] = {
284091,
294134,
},
["Send Event - Recruit Ignis"] = {
284092,
},
["库尔提拉斯的传承"] = {
284093,
294135,
},
["潜入安全区"] = {
284095,
286123,
},
["神灵的注视"] = {
284098,
},
["AzerMEK Lazer Area"] = {
284100,
284102,
},
["召唤塔兰吉"] = {
284104,
285363,
},
["召唤根须"] = {
284111,
},
["Lithia Respawn Event [DNT]"] = {
284114,
},
["对话：指挥官莫库尔"] = {
284115,
},
["对话：剑卫桑吉"] = {
284119,
},
["Ping Spell"] = {
284124,
},
["Lithia Clear Mechs [DNT]"] = {
284125,
},
["AzerMEK Beam Channeling"] = {
284129,
},
["Quest Credit: Bitterstone Quarry Captured"] = {
284130,
},
["车辆"] = {
284132,
},
["惊恶挑战者的赏金"] = {
284134,
284136,
284137,
284138,
284139,
},
["Targeted by AzerMEK Beam"] = {
284140,
},
["Kali - Cone Area Test Spell"] = {
284142,
},
["开启宝藏"] = {
284143,
},
["重型推进器"] = {
284145,
},
["亮闪闪！"] = {
284147,
284148,
},
["召唤破碎的记忆"] = {
284150,
},
["Quest Credit: Gloomtide Strand Captured"] = {
284156,
},
["圆锯"] = {
284158,
1214653,
},
["Fade Out + In (Until Canceled)"] = {
284160,
},
["Voltaic Flash Visual"] = {
284161,
},
["流电耀光"] = {
284165,
284262,
284285,
287183,
287184,
288938,
288941,
288943,
288968,
},
["Genn Leaves War Room"] = {
284170,
},
["Kill AzerMEK Beam Endpoint"] = {
284172,
},
["超能放电"] = {
284177,
},
["飞艇爆炸"] = {
284178,
},
["Ping Kimbul"] = {
284181,
},
["失意横扫"] = {
284185,
},
["Kill Credit: Roles Collect"] = {
284186,
},
["一天的水鼠帮成员"] = {
284195,
},
["水鼠帮战旗"] = {
284199,
284343,
459996,
},
["不稳定的时空转移"] = {
284206,
},
["惊恶争斗者的赏金"] = {
284207,
284208,
284209,
284210,
284211,
284318,
284319,
284320,
284321,
284322,
},
["遁入黑暗并传送"] = {
284222,
290451,
291608,
291660,
299934,
299938,
299941,
410216,
410409,
410422,
410425,
410428,
410431,
410434,
410437,
410441,
410443,
410446,
410449,
410452,
410455,
410458,
410461,
410464,
410467,
410470,
410473,
410476,
410479,
410482,
410485,
410488,
410491,
410494,
410524,
410975,
},
["阿扎拉守护者光环"] = {
284229,
},
["利亚姆守护者光环"] = {
284230,
},
["Gonk Event 01"] = {
284231,
},
["Gonk Event 02"] = {
284233,
},
["Gonk Event 03"] = {
284234,
},
["攀爬"] = {
284235,
287428,
288445,
291200,
299545,
311726,
311727,
311731,
334234,
334242,
337589,
347549,
388277,
398273,
417664,
417670,
440041,
449796,
449802,
465806,
465814,
466610,
466611,
466613,
468800,
1215418,
1293627,
1293642,
1293645,
1293648,
1297639,
},
["Kill Credit: Wine Delivered"] = {
284237,
},
["诺米的酒"] = {
284238,
},
["尸弹"] = {
284241,
284242,
284246,
284247,
},
["葡萄酒杯"] = {
284243,
345895,
1264653,
},
["Opening Statements Conversation"] = {
284244,
291828,
},
["喷漆器-绿色"] = {
284248,
},
["[DNT] Capper RTC"] = {
284250,
284252,
289960,
289961,
292606,
292607,
293785,
293798,
294484,
},
["召唤布琳佳"] = {
284261,
284413,
286656,
286658,
},
["弹射之刃"] = {
284263,
},
["魔法转移"] = {
284264,
},
["护送小托加"] = {
284265,
},
["Cancel Summon Brynja"] = {
284272,
},
["召唤沃里克"] = {
284274,
},
["合约：第七军团"] = {
284275,
284292,
284293,
284294,
},
["合约：荣耀战团"] = {
284277,
284295,
284296,
284297,
},
["Embody Hero Dummy Aura"] = {
284278,
},
["对话：欢迎"] = {
284281,
},
["召唤第二只宠物"] = {
284284,
287972,
292140,
292142,
414256,
419167,
451888,
},
["On Ship A"] = {
284286,
},
["On Ship B"] = {
284287,
},
["萨拉塔斯，黑暗帝国之刃"] = {
284289,
},
["召唤塞塔里斯"] = {
284300,
},
["风暴鞭笞"] = {
284302,
284305,
},
["鼓舞冲锋"] = {
284308,
286193,
287870,
460033,
},
["水鼠狂乱"] = {
284309,
},
["没有坠落伤害"] = {
284310,
351342,
397777,
},
["Kill Credit - Body Exhumed (DNT)"] = {
284314,
},
["Cooking: Impossible Drop Flag When Stunned Trigger"] = {
284315,
},
["潮汐截击"] = {
284316,
},
["清除风暴"] = {
284317,
},
["惊恶决斗者的赏金"] = {
284323,
284324,
284325,
284326,
284327,
},
["惊恶精锐的赏金"] = {
284328,
},
["Kill Event"] = {
284329,
},
["Heavy Ash + Embers"] = {
284331,
},
["Inspiring Charge - End"] = {
284336,
286203,
287875,
},
["召唤加尼"] = {
284339,
},
["净化遗体"] = {
284340,
},
["闪烁的红眼"] = {
284344,
},
["禁止拉扯"] = {
284348,
},
["命令布琳佳"] = {
284351,
286667,
},
["复活黑暗游侠"] = {
284353,
284364,
284386,
284387,
291133,
291135,
},
["鱼人采矿"] = {
284355,
284356,
},
["阿昆达之语"] = {
284357,
284358,
289052,
289054,
289104,
289106,
289107,
289108,
289109,
289110,
289111,
289112,
289113,
289114,
289115,
289116,
289117,
289118,
289119,
289120,
289121,
289122,
289123,
289124,
289126,
299653,
},
["海洋暴风"] = {
284360,
284361,
284362,
284365,
284367,
284369,
284370,
},
["Invisible Man Transform Cancel"] = {
284368,
},
["Dust Puff (DNT)"] = {
284372,
},
["死亡的存在"] = {
284376,
},
["无息"] = {
284377,
},
["邦桑迪的激励"] = {
284380,
},
["Night Warrior Skybox"] = {
284382,
290853,
},
["海洋的诱惑"] = {
284383,
289160,
289178,
},
["Crescent Moon Skybox"] = {
284385,
291501,
},
["诱惑之歌"] = {
284404,
284405,
284406,
284410,
284616,
286495,
286496,
},
["海洋湮灭"] = {
284407,
},
["炼化符文能量核心"] = {
284415,
},
["真气震荡波"] = {
284434,
},
["召唤冰霜宝珠"] = {
284435,
},
["Seal of Reckoning Generate Stack"] = {
284437,
},
["沃金死亡场景"] = {
284444,
},
["收集灵魂"] = {
284447,
285222,
305306,
305311,
305312,
},
["传送洛克莫丹"] = {
284452,
},
["亡者领域"] = {
284455,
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
["三人陪伴"] = {
284456,
},
["风雷震"] = {
284463,
},
["信号灯"] = {
284464,
},
["裂地震"] = {
284465,
},
["熔岩震"] = {
284467,
},
["惩戒圣印"] = {
284469,
},
["昏睡妖术"] = {
284470,
},
["致命妖术"] = {
284472,
},
["审判：清算"] = {
284474,
},
["Void Stone Combat Area End"] = {
284477,
},
["释放收割者"] = {
284482,
},
["查特"] = {
284483,
},
["Loa Wrath Controller (Mythic)"] = {
284484,
},
["传送至亡者领域"] = {
284486,
},
["绿色护盾"] = {
284487,
},
["惩戒之潮"] = {
284488,
},
["Trigger Krag'wa's Wrath"] = {
284490,
},
["禁用绿色护盾"] = {
284491,
},
["Trigger Bwonsamdi's Wrath"] = {
284492,
284690,
},
["脉冲加速毒素"] = {
284493,
},
["Cancel Death Phase"] = {
284494,
},
["Spawn Nugg/Jussho"] = {
284497,
},
["Mass Teleport Effect"] = {
284498,
},
["Cosmetic - Void Base"] = {
284499,
},
["螺栓喷射器"] = {
284501,
284502,
284503,
292691,
292692,
297952,
},
["萨拉塔斯终结"] = {
284504,
},
["修复协议"] = {
284507,
286309,
300171,
},
["禁用红色护盾"] = {
284509,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping"] = {
284510,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping"] = {
284515,
},
["加速脉冲"] = {
284519,
1266845,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping"] = {
284520,
},
["Woodland Poison Notify Caster"] = {
284523,
},
["End Multi-Sided Strike"] = {
284526,
},
["坚毅守护者的钻石"] = {
284527,
},
["炫目信仰号召"] = {
284528,
},
["紫色护盾"] = {
284532,
},
["禁用紫色护盾"] = {
284534,
},
["召唤惩戒幻影"] = {
284540,
},
["召唤狂怒幻影"] = {
284542,
},
["召唤屠戮幻影"] = {
284543,
},
["召唤毁灭幻影"] = {
284544,
284545,
},
["枯竭的钻石"] = {
284546,
},
["日光壁垒"] = {
284547,
284548,
284552,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping for Last Question"] = {
284550,
},
["黄色护盾"] = {
284551,
},
["禁用黄色护盾"] = {
284553,
},
["蓝色护盾"] = {
284555,
},
["暗影之王紫水晶"] = {
284558,
},
["禁用蓝色护盾"] = {
284560,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping for Last Question"] = {
284564,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping for Last Question"] = {
284566,
},
["顺风蓝宝石"] = {
284567,
},
["橙色护盾"] = {
284570,
},
["Play Scene, Lightforged Support (DNT)"] = {
284571,
},
["禁用橙色护盾"] = {
284572,
},
["为了安纳斯特里亚！"] = {
284579,
},
["Trigger Aura"] = {
284580,
284581,
435417,
},
["Red Queen - Room One"] = {
284585,
},
["狂野艾泽里特射击"] = {
284589,
289994,
},
["艾泽里特轰炸"] = {
284590,
},
["重塑能量"] = {
284598,
},
["谨慎分解"] = {
284604,
},
["Black-out Conversation"] = {
284605,
},
["Ping Quest Complete (DNT)"] = {
284606,
},
["振奋精神"] = {
284608,
},
["聚焦敌意红宝石"] = {
284611,
},
["Arcane Teleport Beacon"] = {
284612,
284617,
284619,
},
["天然亡者领域"] = {
284613,
},
["聚焦敌意"] = {
284614,
284624,
},
["阳台飞行"] = {
284615,
290410,
},
["尘土轰鸣"] = {
284623,
},
["免提"] = {
284626,
},
["分解德鲁斯特遗物"] = {
284627,
285279,
285506,
},
["萨拉塔斯离开匕首"] = {
284629,
},
["Uldir Defensive Beam"] = {
284631,
284632,
284633,
},
["放置三叉戟"] = {
284634,
},
["放置王冠"] = {
284635,
},
["放置石头"] = {
284636,
},
["操作一把鱼叉枪"] = {
284637,
},
["阿拉之焰"] = {
284638,
284639,
284640,
},
["Return with Bombs Credit"] = {
284641,
},
["覆海虚空"] = {
284642,
},
["璀璨日光黄晶"] = {
284645,
},
["空虚的匕首"] = {
284646,
},
["Aura of Krag'wa"] = {
284647,
284650,
284655,
},
["召唤阿拉"] = {
284648,
},
["召唤阿什阿拉"] = {
284649,
285209,
},
["Test Team Up 1"] = {
284651,
},
["飞艇对决"] = {
284652,
288147,
289607,
289889,
},
["Test Team Up 2"] = {
284653,
284654,
},
["Stand Aside Trigger"] = {
284659,
},
["COSMETIC - Bonfire W/ Smoke  (2.0, Low Performance) (DNT)"] = {
284660,
},
["净化之印"] = {
284662,
284676,
286537,
290448,
290450,
},
["邦桑迪的愤怒"] = {
284663,
284666,
284673,
284687,
286672,
},
["Summon Rideable Ship A Pterrordax"] = {
284665,
},
["制造矮人烈酒"] = {
284667,
},
["凤凰耀光"] = {
284669,
},
["Cancel Summon Wisp"] = {
284670,
},
["Ping Sira"] = {
284677,
286729,
},
["流星飞跃"] = {
284686,
284688,
284691,
284715,
293439,
296039,
296047,
296049,
296051,
298307,
},
["Summon Rideable Ship B Pterrordax"] = {
284689,
},
["Random Explosions (DNT)"] = {
284692,
284693,
},
["Endless Tincture of Fractional Power (DNT)"] = {
284696,
},
["Surging Alchemist Stone (DNT)"] = {
284697,
},
["纳迦旗帜"] = {
284698,
},
["强化石像形态"] = {
284699,
284913,
285650,
},
["轰炸控制器"] = {
284714,
284717,
},
["持有紫色火焰"] = {
284718,
},
["Bundle of Hard Wood Trap (DNT)"] = {
284729,
},
["Crystal Aura"] = {
284731,
},
["Summon Lumberjack (DNT)"] = {
284732,
},
["重斧掷击"] = {
284740,
284781,
290955,
},
["孵化阴影"] = {
284743,
284745,
},
["死疽溢流"] = {
284748,
284749,
284750,
285252,
},
["超强磁化器"] = {
284753,
},
["Shade Small Spawn"] = {
284754,
},
["Cancel Personal Phase (DNT)"] = {
284757,
324428,
},
["纳米燃烧提示施法者"] = {
284758,
},
["潮汐强化"] = {
284765,
286563,
288114,
},
["Aggro Convo"] = {
284771,
284777,
284778,
284779,
},
["Convo Cooldown"] = {
284775,
},
["Crackling Power Cosmetic Beam"] = {
284782,
},
["召唤投石车"] = {
284783,
},
["渴望之魂"] = {
284786,
},
["风暴祭坛"] = {
284792,
},
["墓穴闪光"] = {
284796,
},
["无骨之韵"] = {
284797,
},
["极度炽热！"] = {
284798,
},
["Derek Proudmoore Revived (DNT)"] = {
284800,
},
["闪耀光环"] = {
284802,
},
["原型版多层最优泰坦护甲"] = {
284811,
},
["离开加氏灭世机甲"] = {
284813,
},
["地之根系绿宝石"] = {
284814,
},
["地之根系"] = {
284817,
},
["建造被遗忘者魔药战车"] = {
284819,
},
["Death Convo"] = {
284821,
284822,
284823,
284824,
},
["Kills Player Convo 01"] = {
284825,
284827,
284832,
284834,
},
["Kills Player Convo 02"] = {
284826,
284828,
284833,
284835,
},
["护送赛芙·伊文"] = {
284829,
},
["炽焰引爆"] = {
284831,
284846,
289915,
289916,
376200,
401525,
401628,
},
["Leaves Combat Convo"] = {
284836,
284838,
284839,
284841,
284845,
},
["Activation Area Aura"] = {
284842,
},
["Ability Callout Gift of Wind Convo 01"] = {
284847,
},
["Ability Callout Gift of Wind Convo 02"] = {
284848,
},
["凋零轰炸"] = {
284849,
284852,
284853,
284855,
284859,
284861,
284865,
284866,
285048,
285049,
288926,
},
["Ability Callout Gift of Wind Convo 03"] = {
284850,
},
["Ability Callout Lacerating Claws Convo 01"] = {
284854,
},
["Ability Callout Lacerating Claws Convo 02"] = {
284856,
},
["Ability Callout Lacerating Claws Convo 03"] = {
284857,
},
["Ability Callout Mark of Prey Convo 01"] = {
284862,
},
["Ability Callout Mark of Prey Convo 02"] = {
284863,
},
["强效潮汐强化"] = {
284864,
},
["Tidepriest Soul Visual"] = {
284867,
289247,
},
["迷雾之墙"] = {
284868,
1229233,
},
["Ability Callout Mark of Prey Convo 03"] = {
284869,
},
["Ability Callout Thundering Storm Convo 01"] = {
284870,
},
["Ability Callout Thundering Storm Convo 02"] = {
284872,
},
["Teleport To Jaina Fight"] = {
284876,
},
["Ability Callout Thundering Storm Convo 03"] = {
284878,
},
["舰船控制器"] = {
284880,
},
["怒意释放欧泊"] = {
284881,
},
["怒意释放"] = {
284883,
297925,
297929,
297931,
297936,
},
["幽灵之眼"] = {
284884,
},
["自我修剪措施"] = {
284885,
292332,
292333,
292985,
294954,
},
["虚空之环"] = {
284892,
},
["Sira Threat 1"] = {
284893,
},
["Sira Threat 2"] = {
284894,
},
["Sira Threat 3"] = {
284895,
},
["拉里1"] = {
284896,
},
["Sira's Glaive Swipe Visual"] = {
284899,
},
["Deep Horde - Rep Dude Reputation 1"] = {
284900,
},
["携带古代金属"] = {
284908,
},
["流星步"] = {
284914,
},
["Nazjatar Rep Dude 1 - XP Bar"] = {
284916,
},
["蟾蜍之疫"] = {
284917,
284918,
284933,
285041,
291126,
291127,
291128,
291129,
291130,
},
["夺回岗哨"] = {
284919,
284920,
284921,
284922,
284923,
284924,
284925,
284926,
284927,
284928,
284929,
284930,
284932,
},
["Translocation Pedestal Visual (Brackish Orb)"] = {
284931,
},
["巨大苦痛"] = {
284935,
284936,
284939,
},
["贪欲哀鸣"] = {
284941,
284942,
},
["守望者的监牢"] = {
284946,
284947,
284948,
284949,
315383,
},
["玛维的战刃"] = {
284951,
284952,
},
["死亡鹦鹉"] = {
284954,
},
["携带熔化的古代金属"] = {
284955,
},
["玛维的向导"] = {
284956,
},
["痛苦的终结"] = {
284957,
},
["流星步伐"] = {
284960,
},
["离开暗影"] = {
284962,
284963,
},
["Vol'jin Escorted"] = {
284964,
},
["传送至电梯"] = {
284967,
},
["Kill Credit: Delaryn's Body Found"] = {
284969,
},
["Lantern Aura"] = {
284970,
284980,
},
["Purified Shard of the Scale - Equip Effect - New Version 8.1"] = {
284971,
},
["Kill Credit: Level Up Training"] = {
284972,
285068,
},
["升级：训练完成"] = {
284974,
285067,
},
["Kill Credit: Training Skill - Normal Wildlife"] = {
284981,
},
["Blight Trigger"] = {
284985,
285011,
},
["使拉米纳利亚移动到位"] = {
284993,
},
["僵尸尘"] = {
284994,
284995,
292269,
},
["拉里1就在附近"] = {
284996,
},
["覆藻之拳"] = {
284997,
285378,
},
["熔铸！"] = {
284999,
285001,
},
["海藻缠裹"] = {
285000,
285002,
},
["僵尸尘图腾"] = {
285003,
},
["走进回忆"] = {
285004,
},
["Larry Rep Dude 1 - Interact Credit"] = {
285008,
},
["蟾蜍粘液毒素"] = {
285010,
},
["发信号给纳萨诺斯"] = {
285012,
285013,
285189,
285245,
289249,
},
["金币雨"] = {
285014,
285027,
285046,
405493,
405616,
405617,
},
["Cancel Signal Nathanos"] = {
285016,
},
["深渊之忿"] = {
285017,
285040,
285064,
285070,
285071,
285072,
288061,
288109,
288113,
288115,
},
["回旋刀锋"] = {
285020,
},
["Shiny Shard of the Scale - Equip Effect - New Version 8.1"] = {
285023,
},
["弹射剃刀"] = {
285028,
285047,
285050,
285055,
285056,
285058,
285134,
},
["Larry Rep Dude 2 - Interact Credit"] = {
285033,
},
["拉里2"] = {
285035,
},
["拉里2就在附近"] = {
285036,
},
["Cancel Auras (DNT)"] = {
285043,
353496,
354014,
354301,
363285,
},
["蟾蜍毒素"] = {
285044,
},
["制造未被祝福的雷银矿石"] = {
285051,
},
["凡人，安静点！"] = {
285057,
},
["吓呆了"] = {
285059,
},
["恩佐斯之赐"] = {
285061,
295689,
313334,
313609,
},
["恩赐给予"] = {
285062,
},
["Nazjatar Rep Dude 2 - XP Bar"] = {
285065,
},
["冰封潮汐池"] = {
285075,
},
["维持布莱恩召唤"] = {
285076,
},
["强化的深海马裤"] = {
285077,
},
["强化的深海手套"] = {
285078,
},
["强化的雾鳞长靴"] = {
285079,
},
["强化的雾鳞护胫"] = {
285080,
},
["强化的雷钢腰带"] = {
285081,
},
["强化的雷钢护腿"] = {
285082,
},
["强化的风暴皮靴"] = {
285083,
},
["强化的风暴皮裤"] = {
285084,
},
["加固的深海马裤"] = {
285085,
},
["加固的深海手套"] = {
285086,
},
["加固的雾鳞长靴"] = {
285087,
},
["加固的雾鳞护胫"] = {
285088,
},
["加固的雷钢腰带"] = {
285089,
},
["加固的雷钢护腿"] = {
285090,
},
["加固的风暴皮靴"] = {
285091,
},
["加固的风暴皮裤"] = {
285092,
},
["调和的深海马裤"] = {
285093,
},
["调和的深海手套"] = {
285094,
},
["调和的雾鳞长靴"] = {
285095,
},
["调和的雾鳞护胫"] = {
285096,
},
["调和的雷钢腰带"] = {
285097,
},
["调和的雷钢护腿"] = {
285098,
},
["调和的风暴皮靴"] = {
285099,
},
["调和的风暴皮裤"] = {
285100,
},
["海潮汹涌"] = {
285118,
285125,
287900,
288258,
290692,
290693,
290694,
},
["漆黑如墨 - 重置"] = {
285137,
},
["绿色重置"] = {
285138,
},
["开始任务光环"] = {
285139,
398575,
},
["痛苦无常 - 传染"] = {
285149,
},
["索敌击飞"] = {
285150,
285152,
285153,
},
["大厅"] = {
285159,
},
["据点"] = {
285160,
},
["堡垒"] = {
285161,
316605,
},
["Tidal Empowerment Dummy"] = {
285164,
285174,
},
["目标完成 - 征伐"] = {
285170,
},
["挖骨头"] = {
285171,
},
["冻结冲击"] = {
285173,
285177,
285179,
285181,
285184,
336046,
336047,
336148,
336149,
336282,
336313,
352378,
352379,
352380,
352381,
356249,
},
["邪恶攻击"] = {
285175,
},
["蛇焰吐息"] = {
285176,
285178,
},
["湮灭裂隙"] = {
285180,
285185,
285210,
285214,
285225,
285226,
329835,
332375,
1263625,
1282133,
1282134,
1282135,
1282136,
},
["发信号给赛拉"] = {
285188,
},
["分离式锯刃"] = {
285191,
},
["AI Grant Healthstone Charges"] = {
285192,
},
["寂灭凋零"] = {
285195,
289926,
},
["投掷抓地荆棘"] = {
285198,
285218,
285219,
285220,
285870,
286148,
286149,
286172,
286571,
289329,
},
["布雷装置"] = {
285199,
},
["酋长之力"] = {
285208,
285216,
},
["召唤莉安娜"] = {
285211,
285238,
285262,
285337,
285338,
285935,
285936,
},
["骑乘阿什阿拉"] = {
285217,
},
["Kill Credit: Training Skill - Large Wildlife"] = {
285235,
},
["Cleansing"] = {
285240,
},
["割裂猛击"] = {
285250,
407125,
},
["召唤潮汐元素"] = {
285257,
},
["萨拉塔斯吞噬"] = {
285258,
},
["拿着兽人徽记"] = {
285260,
},
["Kill Credit: Training Skill - Normal Naga"] = {
285263,
},
["Kill Credit: Training Skill - Large  Naga"] = {
285264,
},
["Kill Credit: Training Skill - Normal Ghost"] = {
285265,
},
["净化我！"] = {
285273,
},
["恩赐移除"] = {
285278,
297664,
},
["冰寒潮水"] = {
285280,
285281,
},
["投掷兽人头颅"] = {
285282,
},
["加里维克斯逃生包"] = {
285283,
285284,
285286,
285287,
285288,
285289,
},
["刷新兽人头颅"] = {
285291,
},
["冻结之潮"] = {
285292,
285302,
285305,
},
["正在激活侏儒定位装置"] = {
285293,
285294,
285312,
285313,
285314,
286180,
286181,
286182,
286183,
286184,
286185,
},
["照亮道路"] = {
285295,
285486,
285937,
351491,
352981,
452895,
452903,
452905,
460269,
},
["准备使用灯笼"] = {
285296,
285487,
285938,
},
["陨落之地"] = {
285298,
},
["面对邦桑迪"] = {
285300,
},
["Embassy Credit"] = {
285303,
285317,
},
["Order Army (DNT)"] = {
285304,
288863,
289217,
},
["Order Fleet (DNT)"] = {
285306,
},
["Launch Next Quest"] = {
285308,
},
["莱克拉的军队"] = {
285309,
},
["低语帷幕"] = {
285310,
292590,
292594,
},
["Cancel G.P.G. Aura"] = {
285315,
285316,
},
["Order Flyers (DNT)"] = {
285320,
},
["Kali - Test Channel"] = {
285328,
},
["非自然再生"] = {
285333,
},
["赞达拉飞行者"] = {
285336,
},
["唤醒充能"] = {
285342,
285348,
},
["人类药水"] = {
285343,
285429,
287431,
290426,
290429,
290685,
},
["恩佐斯的癫狂之眼"] = {
285345,
285932,
285951,
286110,
295737,
},
["赤焰瘟疫"] = {
285346,
285347,
285349,
285355,
290212,
},
["风暴哀嚎"] = {
285350,
285426,
287144,
},
["Play RTC: [TNW] Tyrande's Darkening Event"] = {
285352,
},
["Play RTC: [TNW] Tyrande's Darkening"] = {
285354,
291099,
},
["T恤爱好者"] = {
285357,
},
["塔兰吉的帮助"] = {
285358,
},
["恩佐斯的穿刺凝视"] = {
285359,
285367,
},
["皎白女士的顶点"] = {
285360,
},
["春节长者的炉石"] = {
285362,
},
["塔兰吉和贝恩"] = {
285364,
287935,
},
["Summon Talanji Ride (DNT)"] = {
285365,
288348,
288354,
288668,
},
["Electric Wake Freezing Tidepool Absorb Visual"] = {
285371,
},
["恩佐斯之眼"] = {
285376,
309961,
311454,
},
["B.4.T.T.L.3.地雷"] = {
285377,
1215039,
1215072,
1216431,
1216432,
1216433,
},
["原始之怒"] = {
285381,
468881,
},
["海藻之牢"] = {
285382,
},
["解散贝恩和塔兰吉"] = {
285387,
},
["取消贝恩和塔兰吉"] = {
285389,
},
["电磁场"] = {
285391,
285888,
291142,
291143,
291144,
291145,
303430,
303433,
303436,
},
["面对瓦格里"] = {
285392,
285395,
},
["取消沃金"] = {
285396,
},
["巫毒联结"] = {
285397,
285401,
},
["Oblivion Sphere Exploit Stop"] = {
285398,
285399,
},
["[DNT] GY's test spell"] = {
285400,
},
["巫毒人偶"] = {
285402,
289948,
},
["Energized Remnant Visual"] = {
285419,
},
["邦桑迪的死亡之门"] = {
285421,
285422,
285439,
285480,
},
["小匹德菲特的可爱炉石"] = {
285424,
},
["召唤充能残迹"] = {
285425,
},
["迷雾之火"] = {
285428,
},
["Heroic Only Monk"] = {
285430,
},
["“隐秘”烈焰火炮"] = {
285437,
285440,
285443,
294977,
},
["石化星光"] = {
285441,
285442,
},
["恩佐斯之赐：渊黯"] = {
285446,
285453,
285457,
285461,
285462,
285465,
285467,
},
["脉冲榴弹"] = {
285454,
285460,
},
["The Dead of Night Wrap Up"] = {
285463,
},
["Dead of Night Wrap Up"] = {
285464,
},
["雷电震击"] = {
285469,
285470,
},
["冻结之流"] = {
285471,
285472,
},
["T恤发射器"] = {
285473,
285474,
},
["卡亚矿涌流"] = {
285475,
285476,
},
["渊黯"] = {
285477,
},
["电流干涉"] = {
285478,
},
["海巨人的凶猛"] = {
285482,
285483,
},
["吞噬根须"] = {
285488,
285613,
286416,
286499,
286776,
},
["黑喉之力"] = {
285489,
285490,
},
["面对巫妖王"] = {
285491,
285492,
287930,
},
["开始下一个任务"] = {
285493,
286592,
287178,
},
["月触"] = {
285495,
285496,
},
["古拉巴什之傲"] = {
285499,
285500,
},
["Focusing Ruby Visual"] = {
285502,
},
["Arcane Amethyst Visual"] = {
285505,
},
["弹药桶"] = {
285507,
285508,
285566,
292899,
292900,
},
["憎恶鞭笞"] = {
285510,
},
["正在操纵弩车"] = {
285511,
},
["“暗夜之死”开始"] = {
285517,
},
["“暗夜之死”文本冷却"] = {
285518,
},
["蓝色龙头装束"] = {
285519,
},
["绿色龙头装束"] = {
285520,
},
["蓝色龙身装束"] = {
285521,
},
["绿色龙身装束"] = {
285522,
},
["蓝色龙尾装束"] = {
285523,
},
["绿色龙尾装束"] = {
285524,
},
["凡图斯符文：圣光勇士"] = {
285535,
285553,
},
["凡图斯符文：格洛恩"] = {
285536,
285554,
},
["凡图斯符文：玉火大师"] = {
285537,
285555,
289195,
289196,
},
["凡图斯符文：丰灵"] = {
285538,
285556,
},
["凡图斯符文：神选者教团"] = {
285539,
285557,
},
["凡图斯符文：拉斯塔哈大王"] = {
285540,
285558,
},
["凡图斯符文：大工匠梅卡托克"] = {
285541,
285559,
},
["凡图斯符文：风暴之墙阻击战"] = {
285542,
285560,
},
["凡图斯符文：吉安娜·普罗德摩尔"] = {
285543,
285561,
},
["不可知的恐惧"] = {
285562,
285713,
},
["Initial talk at Rastakhan's body (DNT)"] = {
285563,
291575,
},
["腐蚀胆汁"] = {
285565,
388349,
460976,
470612,
1292185,
},
["兔妖"] = {
285568,
286187,
},
["后燃余烬"] = {
285569,
},
["枯萎射击"] = {
285570,
285866,
1221717,
},
["暗夜之死开始"] = {
285571,
},
["灭灵箭"] = {
285572,
288693,
},
["描绘敌人"] = {
285573,
285574,
},
["穿云飞踢"] = {
285579,
},
["传送到赞达拉珍宝间"] = {
285580,
},
["英雄之跃"] = {
285581,
},
["_JKL - Test Confirmation Prompt"] = {
285583,
},
["瓦古男性盾牌"] = {
285589,
},
["邦桑迪之印"] = {
285590,
285592,
286664,
286669,
286671,
286695,
291156,
},
["凡图斯符文：达萨罗之战"] = {
285591,
285639,
285640,
285641,
},
["Ghost Trap Stealth (DNT)"] = {
285593,
},
["黑暗觉醒"] = {
285599,
285807,
286784,
453271,
},
["Invis Self"] = {
285601,
},
["幽影束缚"] = {
285603,
285604,
285605,
285618,
285635,
285636,
286493,
286494,
286517,
1233470,
1233482,
1233953,
1235862,
1237844,
},
["巨化"] = {
285622,
285841,
285999,
286179,
286220,
286228,
286230,
286248,
286559,
287425,
287430,
},
["瓦格里仪式"] = {
285625,
},
["保卫瓦格里仪式"] = {
285626,
285627,
},
["_JKL - Item Targeting Test"] = {
285631,
},
["取消所有的瓦格里仪式"] = {
285633,
},
["虎爪功"] = {
285634,
},
["恩佐斯之赐：癔乱"] = {
285638,
285642,
},
["战斗尖啸"] = {
285643,
},
["魔化蒂基面具"] = {
285644,
},
["雪怒之魂"] = {
285645,
285647,
286497,
287015,
287016,
},
["Cancel Auras Clean Up"] = {
285648,
291585,
},
["贪食折磨"] = {
285652,
295609,
},
["能者为尊"] = {
285653,
285676,
},
["闪电爆炸"] = {
285654,
},
["挖地"] = {
285655,
286242,
286244,
286245,
},
["Clear threat from other boat"] = {
285656,
},
["猿猴折磨者核心"] = {
285658,
285659,
285661,
},
["释放猿猴折磨者核心"] = {
285660,
},
["Kill Credit: Val'kyr Ritual Defended"] = {
285664,
},
["弹射锋刃"] = {
285673,
},
["Quizla Sitting On Post (Goblin Female)"] = {
285675,
},
["净化黑暗"] = {
285677,
},
["幼年匕鞘鲶鲨鱼"] = {
285678,
},
["热起来了！"] = {
285682,
},
["踢鲨鱼"] = {
285684,
},
["恩佐斯之赐：疯狂"] = {
285685,
},
["爆炸酸液"] = {
285691,
1312138,
1312139,
1312140,
1312141,
1312142,
1312143,
},
["Periodic Energy Check"] = {
285692,
},
["静态隐形矩阵"] = {
285693,
285731,
},
["酸液轰炸机法术"] = {
285695,
},
["Ancient Drust Ash Visual (DNT)"] = {
285698,
},
["[DNT] Cosmetic Bruto Passengers"] = {
285705,
},
["猩红鲱鱼饵"] = {
285706,
285895,
},
["AI Buff Watcher"] = {
285707,
},
["Frozen Solid Summon"] = {
285709,
},
["[DNT] Crowd Scene"] = {
285710,
},
["Translocation Pedestal Visual (Arcane Orb)"] = {
285714,
},
["Cancel Acid Bomber Spells"] = {
285715,
},
["Grain Sack Visual"] = {
285723,
},
["维莎拉的碎片"] = {
285724,
285729,
285730,
287498,
},
["Cosmetic - Lava Geyser"] = {
285733,
},
["Cosmetic - Lava Bubble"] = {
285735,
},
["灼烧日蚀"] = {
285738,
285812,
},
["Exit Iron Star (No Teleport)"] = {
285740,
},
["激活基座"] = {
285744,
},
["\"Dark Ranger Round-up\" Text Cooldown"] = {
285746,
},
["Shift Phase"] = {
285747,
287056,
292143,
309818,
350756,
417553,
},
["塔兰吉解除坐骑"] = {
285749,
},
["Fire Ship to Ship Cannons Checker"] = {
285751,
285754,
},
["Play IGC: [TOD] Terror of Darkshore"] = {
285752,
286006,
},
["Cosmetic - Boss Submerged"] = {
285753,
},
["逃离托尔达戈"] = {
285755,
},
["紧张对峙"] = {
285758,
},
["守望者的战刃"] = {
285765,
285766,
285791,
285794,
287048,
},
["8.0 Raid - Uldir - Reorigination Array - Boss Killed Credit"] = {
285767,
},
["Warn Players of Release Seal (Retribution) - Frida"] = {
285768,
},
["Warn Players of Release Seal (Reckoning) - Frida"] = {
285769,
},
["Warn Players of Blinding Faith"] = {
285771,
},
["召唤乌沙·凿眼"] = {
285772,
285778,
},
["Conversation: Megs and Morton's Plan"] = {
285781,
},
["变成普罗德摩尔家的人"] = {
285783,
285796,
286083,
},
["地精跟踪器"] = {
285784,
},
["Temp Kill Credit"] = {
285785,
},
["地精小队探测"] = {
285786,
285787,
285788,
285789,
},
["流速控制"] = {
285797,
},
["化身杀手"] = {
285798,
},
["Marker Flag Ping"] = {
285802,
},
["艾泽里特提取器"] = {
285806,
285848,
},
["地精火钳"] = {
285809,
285824,
},
["部署提取器"] = {
285811,
285850,
},
["召唤不死卫士"] = {
285820,
286165,
},
["Phase"] = {
285821,
},
["Real Big Power: Cosmetic Phase"] = {
285830,
},
["提取艾泽里特"] = {
285836,
285837,
285856,
},
["领袖的士气"] = {
285838,
},
["Jump Starting"] = {
285839,
},
["Apply Equipment"] = {
285842,
},
["赤脊山狼蛛"] = {
285843,
},
["正在跨接启动"] = {
285845,
},
["附近有守卫"] = {
285847,
285849,
285851,
285852,
285872,
},
["正在提取艾泽里特"] = {
285854,
},
["衰弱飞踢"] = {
285855,
286486,
},
["高踢腿"] = {
285857,
},
["放置萨拉塔斯"] = {
285862,
},
["格洛恩的岩洞"] = {
285863,
},
["骑乘灭世机甲"] = {
285864,
285865,
285914,
288468,
288471,
288476,
288583,
288584,
288585,
288586,
288591,
},
["Maiev's Melee Range"] = {
285869,
},
["格洛恩在附近"] = {
285876,
},
["岗哨升级物品"] = {
285881,
285962,
286355,
286412,
286668,
286756,
},
["Credit - Soul Absorbed"] = {
285886,
},
["Soul Energy Big Fill"] = {
285887,
},
["野性重殴"] = {
285893,
285894,
289489,
},
["饱食的萨拉塔斯"] = {
285896,
},
["凡图斯符文：无眠秘党"] = {
285897,
285900,
},
["凡图斯符文：乌纳特，虚空先驱"] = {
285898,
285901,
},
["Hide Boat Ride NPCs"] = {
285899,
},
["凡图斯符文：风暴熔炉"] = {
285902,
285925,
285926,
285927,
},
["Teleport Pad"] = {
285905,
},
["[DNT] Ping"] = {
285906,
285908,
299183,
305775,
368423,
368561,
368562,
368873,
369027,
369315,
369430,
369464,
396946,
396947,
396949,
396950,
396951,
396952,
396953,
396955,
396956,
412039,
418511,
419080,
420352,
421477,
423553,
424971,
428989,
434746,
435212,
435463,
435542,
441719,
441787,
442203,
443647,
445953,
445954,
445956,
456615,
456917,
457350,
457647,
457649,
459661,
459862,
463757,
467845,
467846,
467847,
468505,
468533,
469581,
1214365,
1214366,
1214942,
1221924,
1222885,
1225659,
1227021,
1227067,
1237914,
1238927,
1250911,
1254045,
1254068,
1254069,
1254091,
1256538,
1256539,
1256797,
1258859,
1260238,
1266334,
1266672,
1279702,
1300522,
1300700,
1300726,
1302389,
1306078,
},
["月夜战神的祝福"] = {
285907,
290834,
},
["Blight Visual"] = {
285909,
},
["Kill Credit + Teleport"] = {
285912,
},
["Telaamon Duel"] = {
285913,
},
["疲劳状态"] = {
285920,
285922,
},
["过顶曲球"] = {
285921,
},
["Teleport: Dwarf Paladin"] = {
285930,
},
["Teleport: Zandalari Paladin"] = {
285931,
},
["Water Channel Omni"] = {
285934,
},
["急速之风"] = {
285945,
},
["Air Channel Omni"] = {
285946,
},
["Soul Missile (DNT)"] = {
285947,
},
["Fire Channel Omni"] = {
285952,
288781,
},
["标志旗帜"] = {
285955,
},
["战旗嘲讽"] = {
285956,
},
["Horde Crate Visual"] = {
285957,
},
["勇往直前"] = {
285958,
285959,
290186,
},
["召唤格洛恩"] = {
285960,
287170,
},
["Exit (DNT)"] = {
285961,
285992,
290204,
290205,
290206,
},
["新鲜活力"] = {
285966,
},
["Dust Cloud Impact (Massive)"] = {
285967,
},
["WIP Trap Announce"] = {
285969,
},
["赞达拉军队"] = {
285970,
},
["破碎树皮"] = {
285971,
},
["毁灭加农炮连射"] = {
285972,
},
["洛阿神灵之赐"] = {
285974,
290263,
290264,
},
["Earth Channel Omni"] = {
285977,
},
["Kill Credit: Hopper Phase Survived"] = {
285983,
},
["Shared - Arena - On Match End - Both Teams"] = {
285984,
},
["Shared - Arena - On Match End - Winning Team"] = {
285985,
},
["Shared - Arena - On Match End - Losing Team"] = {
285986,
},
["Worship Cosmetic"] = {
285987,
285988,
},
["格洛恩"] = {
285990,
286216,
286365,
},
["Finish Ride (DNT)"] = {
285991,
},
["凶狠咆哮"] = {
285994,
285996,
285998,
290574,
290575,
456146,
},
["龙群猎手"] = {
286001,
286007,
},
["Outpost Upgrade: Zul'jan Ruins"] = {
286005,
},
["打我！"] = {
286023,
286553,
287398,
287406,
290477,
295586,
296337,
},
["引导黄金"] = {
286026,
},
["Stun Bot Self Destruct Timer"] = {
286030,
286034,
},
["复活节的炉石"] = {
286031,
},
["跑"] = {
286032,
286061,
286062,
},
["爆裂的黄金"] = {
286033,
286035,
286038,
286039,
},
["WIP Dire Bat Escape Emote"] = {
286036,
},
["黄金冲击"] = {
286040,
},
["Stun Bot High Energy Warning Visual"] = {
286041,
},
["Teleport: Treasure Guardian"] = {
286043,
},
["Teleport: Loa Council"] = {
286044,
},
["Teleport: King Rastakhan"] = {
286045,
},
["Teleport: Mekkatorque"] = {
286048,
},
["Sanguinated Feast Bunny Cosmetic"] = {
286049,
},
["鲜血大餐"] = {
286050,
287108,
287110,
287112,
},
["Teleport: Sea Priest Harbor"] = {
286052,
},
["Teleport: Jaina"] = {
286053,
},
["令人痛苦的伤害量"] = {
286059,
},
["Heroes Active Aura"] = {
286076,
},
["不再是普罗德摩尔家的人"] = {
286078,
286151,
},
["玛纳波夫链接：诺莫瑞根"] = {
286079,
},
["进入托尔达戈"] = {
286080,
},
["WIP Stand and Defend Emote"] = {
286088,
},
["Teleport Players"] = {
286090,
286114,
297567,
},
["召唤乌布里克"] = {
286093,
},
["Summon Kelsey in Tank"] = {
286095,
286097,
},
["Summon Umbric"] = {
286096,
},
["Talk to Warden"] = {
286100,
},
["Marker Reached"] = {
286101,
},
["Waiting"] = {
286102,
},
["干涉！"] = {
286105,
},
["Summons Dismount (DNT)"] = {
286112,
},
["Quest Credit: Lornesta Mine Captured"] = {
286113,
288234,
},
["Conversation: Reach the Marker"] = {
286115,
},
["Orange Visual"] = {
286116,
},
["Conversation: Test Intelligence"] = {
286118,
},
["净化阴影"] = {
286119,
},
["Kill Credit: Marker Reached"] = {
286120,
},
["暗影增生"] = {
286121,
286130,
286131,
286175,
382506,
},
["Conversation: Test Strength"] = {
286128,
},
["End Barrier"] = {
286132,
},
["Barrier Spawn Spell"] = {
286133,
286137,
287759,
},
["战场额外奖励机会"] = {
286134,
},
["可以变身"] = {
286136,
290258,
},
["更新技能"] = {
286141,
},
["恩佐斯之触"] = {
286146,
},
["可以看到标记"] = {
286150,
},
["橙色扳手"] = {
286152,
},
["Conversation: Testing Complete"] = {
286155,
},
["传送台"] = {
286160,
286162,
286200,
397264,
1213592,
1213609,
},
["Holding Treasure Sack + Pirate Flag (Kul Tiran Skinny Male)"] = {
286173,
},
["雾帆劫掠者旗帜"] = {
286177,
},
["正在校准"] = {
286178,
372769,
377620,
377636,
440722,
440726,
440727,
440756,
458102,
1232058,
1232059,
1232060,
1232100,
1232101,
1232102,
1232132,
},
["Kill Credit: Core Calibrated"] = {
286188,
},
["紫色小鸡"] = {
286192,
},
["霸王震"] = {
286194,
},
["Purple Visual"] = {
286195,
},
["雾帆狂乱"] = {
286196,
},
["旗帜光环"] = {
286197,
},
["Use GPG Target Mirror Image"] = {
286198,
286205,
286238,
286240,
},
["Use GPG 1 Target Mirror Image"] = {
286199,
286239,
286243,
},
["Use GPG Target Visual"] = {
286201,
286237,
286241,
},
["漂浮之灵"] = {
286202,
},
["Green Visual"] = {
286214,
},
["绿色弹簧"] = {
286215,
},
["Yellow Visual"] = {
286217,
},
["黄色螺丝"] = {
286219,
},
["Blue Visual"] = {
286223,
},
["骑乘大篷车"] = {
286224,
},
["蓝色齿轮"] = {
286226,
},
["圣光赦令"] = {
286229,
286231,
286232,
395605,
},
["PvP Flag - Alliance Cosmetic"] = {
286233,
},
["PvP Flag - Horde Cosmetic"] = {
286234,
},
["Ghost Trap Activated (DNT)"] = {
286236,
},
["Conversation: Marker Reached"] = {
286246,
},
["说话"] = {
286247,
286249,
286250,
308215,
},
["等待中：不推荐"] = {
286251,
},
["Conversation: Not Recommended"] = {
286252,
},
["Conversation: Noted"] = {
286253,
},
["等待中：已记录"] = {
286254,
},
["传送：赛芙·伊文的密室"] = {
286255,
},
["当一天的雾帆劫掠者"] = {
286257,
},
["召唤雾帆劫掠者"] = {
286258,
},
["Shield Generator Spawn Visual"] = {
286259,
},
["Lantern Target Visual Mirror Image"] = {
286261,
286264,
286286,
},
["Lantern Target Visual"] = {
286265,
286266,
286287,
286288,
},
["咸饼干船长"] = {
286268,
},
["Conversation: He's Big!"] = {
286273,
},
["旧披风"] = {
286277,
},
["扎根"] = {
286278,
},
["雾帆弹幕"] = {
286280,
},
["Shield Generator Killed Debuff"] = {
286282,
},
["Shield Generator Killed Debuff Tester"] = {
286283,
},
["Kill Shield Generator"] = {
286285,
},
["守护者生命追踪器"] = {
286291,
},
["AI Cast - Cannon Barrage"] = {
286293,
},
["火箭飞弹"] = {
286295,
},
["虚晃一招"] = {
286305,
},
["希尔瓦娜斯出发"] = {
286308,
},
["Summon Mole Machine 01"] = {
286311,
},
["Summon Mole Machine 02"] = {
286312,
},
["乘坐原型轰炸机"] = {
286323,
},
["召唤火焰卫士"] = {
286325,
286359,
},
["吞火者的炉石"] = {
286331,
},
["给炮手发信号"] = {
286332,
},
["角斗士的护徽"] = {
286341,
286342,
288756,
293809,
},
["角斗士的咒徽"] = {
286348,
286349,
294127,
302144,
305105,
305106,
305108,
305109,
305249,
305251,
305252,
358259,
360090,
363715,
},
["包裹蜂蜜"] = {
286351,
},
["等待中：暂时足够"] = {
286352,
},
["美酒节狂欢者的炉石"] = {
286353,
},
["惊恐！"] = {
286363,
},
["亡界召唤"] = {
286371,
287124,
},
["死亡战栗"] = {
286373,
1252813,
1252816,
},
["Scroll Visual"] = {
286376,
},
["长矛突刺"] = {
286377,
286386,
286389,
286391,
},
["裹蜜馅饼"] = {
286381,
},
["苍穹之力"] = {
286390,
286392,
286393,
326732,
326733,
},
["召唤收割者"] = {
286398,
},
["抓地荆棘"] = {
286404,
},
["被收割者举着"] = {
286406,
},
["吉安娜70%生命值"] = {
286411,
287968,
},
["向迫击炮发出信号"] = {
286413,
},
["Kill Shield Generator Instakill and Visual"] = {
286417,
},
["取消个人阶段"] = {
286419,
286456,
},
["右舷登船突击队"] = {
286421,
},
["Driver Visual"] = {
286422,
},
["死灵消散"] = {
286430,
321266,
344898,
},
["死疽之核"] = {
286431,
286433,
286434,
},
["释放死疽之核"] = {
286435,
},
["翡翠风暴"] = {
286436,
286439,
},
["多维宠物传送门"] = {
286438,
},
["海洋"] = {
286442,
286444,
},
["死疽连击"] = {
286450,
289568,
},
["机器人干扰器"] = {
286455,
},
["反馈：海洋"] = {
286457,
},
["反馈：风暴"] = {
286458,
},
["反馈：虚空"] = {
286459,
},
["Conversation: Abort!"] = {
286460,
},
["充能机器人"] = {
286462,
286463,
286720,
286722,
},
["部署护盾生成器"] = {
286465,
},
["Starboard Boarding Party Spawn"] = {
286470,
},
["机械狼蛛"] = {
286472,
286478,
286514,
},
["乱羽"] = {
286474,
302954,
},
["Stun Bot Death Visual"] = {
286479,
},
["反干涉震击"] = {
286480,
286516,
},
["雷霆蜥蜴幼崽"] = {
286482,
},
["帕库的子嗣"] = {
286483,
},
["卡格瓦的子嗣"] = {
286484,
},
["Conversation: Enough for Now"] = {
286485,
},
["谐律之魂"] = {
286487,
286488,
},
["蔓延烈火"] = {
286501,
},
["召唤火炮射击"] = {
286506,
},
["重斧掷击风暴"] = {
286509,
},
["已接受任务"] = {
286515,
},
["传送：梅卡托克"] = {
286519,
},
["戴林要塞刺杀相位调整"] = {
286522,
},
["Check if quests accepted (DNT)"] = {
286530,
286933,
305995,
306109,
325586,
},
["Conversation: My Choice"] = {
286535,
},
["召唤海潮祭司之魂"] = {
286544,
},
["召唤海潮女祭司之魂"] = {
286545,
},
["利爪撕咬"] = {
286546,
},
["转化：草药到锚"] = {
286547,
},
["Light's Judgment (DNT)"] = {
286557,
},
["潮汐遮罩"] = {
286558,
},
["塔兰吉的微风"] = {
286564,
286566,
},
["暗流汹涌"] = {
286567,
},
["塔兰吉放逐"] = {
286568,
},
["战歌峡谷部落音乐"] = {
286572,
},
["公事公办"] = {
286573,
286579,
286581,
289467,
},
["机械蟑螂"] = {
286574,
},
["战歌峡谷联盟音乐"] = {
286575,
},
["麻风鼠"] = {
286576,
},
["Scepter Swapped Credit"] = {
286578,
},
["警报犬"] = {
286582,
},
["逃命吧！"] = {
286583,
},
["准备音乐"] = {
286584,
},
["赤精之舞"] = {
286585,
286586,
286587,
325201,
325202,
438439,
438443,
},
["手持长矛"] = {
286590,
},
["Cancel Fog (DNT)"] = {
286591,
},
["Zuldazar Attack (DNT)"] = {
286594,
},
["千兆伏特充能"] = {
286597,
286646,
287757,
},
["AI Cast - Gyrocopter Bomb"] = {
286598,
},
["发信号给旋翼机飞行员"] = {
286599,
},
["Hide Rakera (DNT)"] = {
286600,
288673,
},
["Hide Talanji (DNT)"] = {
286601,
},
["Hide Rokhan (DNT)"] = {
286602,
288670,
},
["拉兹敦克的红色大按钮"] = {
286603,
358833,
},
["汹涌潮袭"] = {
286606,
286618,
286619,
286626,
286627,
286629,
286633,
287571,
},
["Cancel Hide Rakera (DNT)"] = {
286607,
},
["Cancel Hide Talanji (DNT)"] = {
286608,
},
["Cancel Hide Rokhan (DNT)"] = {
286609,
},
["Cancel Raptor Summon (DNT)"] = {
286610,
},
["Trigger Raal"] = {
286611,
},
["Mole Machine Cosmetics"] = {
286614,
},
["Ride Raal's Pterrordax (DNT)"] = {
286628,
286632,
},
["血之稀释"] = {
286630,
},
["血之重铸"] = {
286631,
},
["Cancel Pterrordax Summon (DNT)"] = {
286634,
},
["Teleport: Zuldazar Raid"] = {
286635,
},
["埃索达传送门通道"] = {
286636,
},
["Teleport: Crucible of Storms"] = {
286637,
},
["能量圣物"] = {
286638,
286639,
286642,
286643,
},
["Send Event: Flying Machine Arrives"] = {
286640,
},
["Play Blood Moon Cinematic"] = {
286641,
},
["血之祷告"] = {
286644,
},
["血之降解"] = {
286647,
},
["向前击飞"] = {
286648,
},
["血之色谱"] = {
286649,
},
["血之校准"] = {
286651,
},
["血之更换"] = {
286652,
},
["血之蚀变"] = {
286654,
},
["Trainned Pterrordax - Exit at Target"] = {
286655,
290081,
},
["投掷南瓜"] = {
286661,
286681,
1236628,
1236629,
},
["Scenario Complete"] = {
286662,
299154,
},
["Wipe Teleport"] = {
286663,
288396,
288397,
},
["血之驱除"] = {
286665,
},
["投掷青瓜"] = {
286683,
},
["艾露恩的祈祷"] = {
286687,
286691,
},
["邦桑迪的凝视"] = {
286699,
},
["生成能量核心"] = {
286702,
286712,
},
["全局自然引导"] = {
286705,
},
["潘达利亚传送门通道"] = {
286709,
},
["X-52型除悬机"] = {
286710,
286711,
286713,
},
["Ruby Visual"] = {
286715,
},
["Opal Visual"] = {
286716,
},
["Cosmetic - Gnome w/ Gun"] = {
286717,
},
["Emerald Visual"] = {
286721,
},
["Topaz Visual"] = {
286723,
},
["复活的游魂"] = {
286724,
1247992,
1247995,
1247996,
1248005,
},
["Mekkatorque Phase Token Dummy"] = {
286728,
},
["Cosmetic - Black Smoke + Fire"] = {
286730,
},
["反干涉协议"] = {
286735,
},
["灰烬之怒"] = {
286737,
},
["骑乘到海岸"] = {
286738,
},
["灰烬骑士团的祝福"] = {
286739,
},
["死疽碎击"] = {
286742,
},
["月亮引导"] = {
286743,
},
["Always Hit Effect Flag Test"] = {
286745,
},
["Always Hit Effect Flag Test (Heartbeat Resist)"] = {
286746,
},
["Ping Dissenter: Reason"] = {
286759,
},
["Ping Dissenter: Threaten"] = {
286760,
},
["Ping Dissenter: Attack"] = {
286761,
},
["Kill Credit: Zocalo Dissenter"] = {
286762,
},
["月夜战神之怒"] = {
286777,
289156,
289157,
289159,
290285,
319712,
338295,
},
["死亡聚焦"] = {
286779,
},
["恐怖之啸"] = {
286780,
},
["周期性投掷箱子"] = {
286781,
},
["命令布非亚"] = {
286782,
},
["艾泽里特弹药"] = {
286783,
286800,
286801,
286890,
286918,
},
["Cancel Conversation (DNT)"] = {
286787,
287458,
287479,
},
["迷你蜘蛛坦克"] = {
286790,
},
["枯萎锋刃"] = {
286802,
286803,
286805,
},
["棕掌治疗"] = {
286804,
},
["Diamond Visual"] = {
286806,
},
["排队等待暗枝"] = {
286808,
},
["Sapphire Visual"] = {
286812,
},
["排队等待饱受折磨的守护者"] = {
286813,
},
["排队等待艾林裂隙"] = {
286814,
},
["排队等待魔力水渠"] = {
286815,
},
["排队等待皇家图书馆"] = {
286816,
},
["排队等待暗夜之塔"] = {
286817,
},
["排队等待背叛者的崛起"] = {
286818,
},
["排队等待勇气试炼"] = {
286819,
},
["排队等待地狱之门"] = {
286820,
},
["排队等待哀嚎大厅"] = {
286822,
},
["排队等待化身密室"] = {
286823,
},
["排队等待欺诈者之陨"] = {
286824,
},
["Cosmetic - Blue Smoke"] = {
286825,
},
["排队等待圣光突破口"] = {
286826,
},
["排队等待禁忌深渊"] = {
286827,
},
["排队等待希望的终末"] = {
286828,
},
["排队等待万神之座"] = {
286829,
},
["Amethyst Visual"] = {
286831,
},
["冥狱锁链"] = {
286832,
286834,
286835,
286836,
286954,
286978,
286979,
287142,
290813,
290814,
},
["柳魔怨灵"] = {
286837,
},
["对话：抱怨"] = {
286839,
},
["回荡脉冲"] = {
286840,
},
["共鸣聚焦"] = {
286844,
286848,
},
["强化节杖"] = {
286849,
},
["排队等待黑海岸之战"] = {
286850,
},
["前往黑海岸"] = {
286852,
},
["交互（召唤归西6000型）"] = {
286853,
286891,
},
["传送门：赞达拉港"] = {
286854,
},
["地精火箭 - 玩家（逆向施放）"] = {
286858,
},
["取消对话：抱怨"] = {
286859,
},
["火箭狂飙"] = {
286860,
},
["共鸣涌流"] = {
286861,
286862,
286888,
},
["轰炸机启动"] = {
286863,
},
["潮涌生化眼镜"] = {
286864,
},
["SP1-R1-73D生化眼镜"] = {
286865,
},
["充能SP1-R1-73D生化眼镜"] = {
286866,
},
["潮涌转齿护目镜"] = {
286867,
},
["SP1-R1-73D转齿护目镜"] = {
286868,
},
["充能SP1-R1-73D转齿护目镜"] = {
286869,
},
["潮涌正交偏光镜"] = {
286870,
},
["SP1-R1-73D正交偏光镜"] = {
286871,
},
["充能SP1-R1-73D正交偏光镜"] = {
286872,
},
["潮涌合成眼镜"] = {
286873,
},
["SP1-R1-73D合成眼镜"] = {
286874,
},
["充能SP1-R1-73D合成眼镜"] = {
286875,
},
["炮轰"] = {
286876,
286885,
286892,
},
["强制反应：选民之台"] = {
286879,
},
["Kill Credit: Prelate Kaj'ra"] = {
286893,
},
["Kill Credit: Terrace Priest"] = {
286895,
},
["Kill Credit: Terrace Dissenter"] = {
286896,
},
["火焰瓶"] = {
286898,
},
["元素集中"] = {
286899,
395694,
},
["共鸣护盾"] = {
286900,
},
["共鸣反冲"] = {
286901,
},
["不稳定的喷泉"] = {
286902,
286903,
},
["触发武器"] = {
286908,
},
["Void Channel Omni"] = {
286909,
286910,
},
["交互（召唤普兹克的实验型轰炸机）"] = {
286912,
},
["Drew Test"] = {
286914,
358608,
},
["汐辉炼金石"] = {
286921,
},
["风发炼金石"] = {
286922,
},
["永恒炼金石"] = {
286923,
},
["哈弗德船长"] = {
286924,
},
["普兹克的轰炸机 - 玩家（逆向施放）"] = {
286925,
},
["普兹克的轰炸机之旅"] = {
286926,
},
["统治元素"] = {
286927,
290658,
},
["稀有"] = {
286928,
396396,
},
["Pterrordax Fly to String ID Point"] = {
286929,
},
["失落的记忆"] = {
286930,
286937,
286939,
286941,
287003,
},
["稀有精英"] = {
286931,
},
["Warn Players of Release Seal (Retribution) - Ra'wani"] = {
286934,
},
["Warn Players of Release Seal (Reckoning) - Ra'wani"] = {
286935,
},
["Paladin Dummy Retribution Warning"] = {
286936,
},
["Paladin Dummy Reckoning Warning"] = {
286938,
},
["Warmachine Cosmetics"] = {
286940,
},
["爆炸媒介"] = {
286942,
},
["熵能昏睡"] = {
286944,
},
["铜须的传承"] = {
286946,
290845,
},
["辛多雷的传承"] = {
286948,
290839,
},
["地壳震怒"] = {
286949,
286967,
286976,
319343,
},
["Rp Start Credit"] = {
286950,
290135,
},
["Rp Done Credit"] = {
286951,
297056,
298340,
},
["传送至航空母舰"] = {
286952,
},
["棘刺之锋"] = {
286953,
290480,
},
["泰坦鱼人"] = {
286955,
},
["元素恢复"] = {
286956,
},
["Teleport to Darkshore"] = {
286957,
286958,
286959,
286960,
286961,
286962,
},
["自动驾驶"] = {
286964,
313079,
},
["出界！（传送）"] = {
286966,
},
["出界（警告）"] = {
286968,
344601,
344652,
428935,
449230,
},
["出界！（周期 - 警告）"] = {
286969,
},
["指挥水元素"] = {
286970,
},
["取消：自动驾驶"] = {
286972,
},
["丢失的记忆1"] = {
286977,
},
["Omnibot Aura"] = {
286982,
},
["Water Gun Aura"] = {
286983,
},
["丢失的记忆2"] = {
286984,
},
["丢失的记忆3"] = {
286985,
},
["丢失的记忆4"] = {
286986,
},
["炽热余烬"] = {
286987,
286988,
},
["爆燃余烬"] = {
286989,
},
["Army Leaves (DNT)"] = {
286990,
},
["潮汐之拳"] = {
286997,
},
["Cargo Bot Aura"] = {
287001,
},
["普兹克的轰炸机视觉"] = {
287002,
},
["Finish Water Fight (DNT)"] = {
287006,
},
["Cancel Water Elemental Summon (DNT)"] = {
287007,
287219,
288903,
288912,
289946,
289947,
},
["取消：准备战斗"] = {
287011,
},
["炸弹投掷"] = {
287021,
},
["切换相位"] = {
287024,
291604,
292496,
303037,
305177,
305178,
305410,
305411,
306300,
306632,
313648,
317939,
321775,
413095,
1275542,
1275543,
},
["Spawn Shield Visual"] = {
287025,
},
["感到恶心"] = {
287027,
},
["走私者"] = {
287028,
287113,
},
["旋翼机飞行员 - 男性01"] = {
287035,
},
["金币横扫"] = {
287037,
405491,
},
["引领虚空"] = {
287050,
},
["泰匹斯蒂安天气"] = {
287051,
},
["重复扰动器"] = {
287052,
},
["雪怒之怒"] = {
287055,
287062,
287063,
396166,
396167,
396168,
440833,
440837,
},
["怨毒祷告"] = {
287059,
287060,
},
["骑乘格洛恩"] = {
287061,
287393,
287394,
287395,
287396,
287397,
},
["黑箭齐发"] = {
287064,
287066,
287067,
287068,
287069,
287075,
289968,
290023,
},
["离开托尔达戈"] = {
287065,
1216229,
1217895,
},
["储存能量"] = {
287070,
},
["储存的能量"] = {
287071,
},
["液态黄金"] = {
287072,
287073,
1218152,
1218155,
1218156,
1303396,
1303397,
1303399,
},
["萨拉塔斯的指挥"] = {
287076,
},
["市民军旅成员"] = {
287079,
},
["市民军旅哨"] = {
287080,
},
["寒霜裂隙"] = {
287082,
287083,
287084,
},
["放置木材"] = {
287085,
},
["Ghost Trap Periodic Search (DNT)"] = {
287086,
},
["放置蜘蛛丝"] = {
287088,
},
["放置符文能量核心"] = {
287089,
},
["控制战争兽"] = {
287090,
287091,
305069,
},
["激励小精灵"] = {
287092,
},
["凶暴后果"] = {
287093,
287097,
},
["猎人之网"] = {
287094,
},
["驯服熊"] = {
287095,
},
["虫洞发生器"] = {
287098,
287226,
287952,
288232,
},
["心弦"] = {
287104,
287105,
287106,
},
["Warn Players of Ire of the Deep - Laminaria"] = {
287107,
},
["恐惧收割"] = {
287109,
287116,
287147,
},
["错位传送"] = {
287114,
},
["紧急修复"] = {
287118,
291077,
305129,
362308,
430128,
430148,
432837,
1218295,
},
["[DNT] Visibility Aura - Talanji"] = {
287121,
},
["Golem Assembly FX (DNT)"] = {
287123,
},
["正义判罪"] = {
287126,
},
["[DNT] Cancel Vis + Send eVent"] = {
287128,
},
["[DNT] Kill Credit, Despawn Clones, Cancel Conversation"] = {
287131,
},
["Vehicle Riding Aura"] = {
287132,
},
["呼叫援军"] = {
287133,
332076,
},
["借来的潜水头盔"] = {
287137,
356076,
},
["Cannon Aura"] = {
287138,
},
["生死对决"] = {
287143,
},
["安全通行权"] = {
287146,
},
["[DNT] Pa'ku Priest Blessing"] = {
287149,
},
["原型轰炸机火炮"] = {
287150,
287152,
287157,
287164,
287204,
287207,
288830,
438302,
438441,
},
["驾驶潜水艇"] = {
287151,
},
["[DNT] Akunda Priest Blessing"] = {
287153,
},
["[DNT] Bwonsamdi Priest Blessing"] = {
287154,
},
["[DNT] Krag'wa Priest Blessing"] = {
287155,
},
["[DNT] Kimbul Priest Blessing"] = {
287156,
},
["[DNT] Gonk Priest Blessing"] = {
287158,
},
["King Rastakhan P1 -> P2 Conversation"] = {
287165,
},
["Proudmore Gryphon - Exit at End"] = {
287166,
},
["基因解组"] = {
287167,
},
["弹药架爆炸"] = {
287168,
},
["颤雷齐射"] = {
287169,
},
["灌注巫毒"] = {
287173,
287182,
},
["Finish Blood Gate Fight (DNT)"] = {
287176,
},
["与风交流"] = {
287177,
},
["Cancel Battlebeast (DNT)"] = {
287180,
},
["Interact (Summon Pozzik's Experimental Bomber)"] = {
287186,
},
["沙塔斯传送门通道"] = {
287187,
288540,
},
["港口登船突击队"] = {
287188,
},
["Port Boarding Party Spawn"] = {
287189,
},
["阿苏纳传送门通道"] = {
287193,
288451,
},
["赦免战斗区域"] = {
287195,
},
["Generic Pointer Arrow"] = {
287196,
},
["步兵守卫"] = {
287197,
},
["发射鱼雷"] = {
287201,
},
["Credit - Highborne Relic Destroyed"] = {
287206,
},
["Golem Assembled Event (DNT)"] = {
287211,
},
["Pollen-Coated Swarm Cosmetic"] = {
287212,
},
["凋零之云"] = {
287214,
287215,
},
["The Hunt for Sylvanas: Tobias Mistmantle Guardian Aura"] = {
287217,
},
["Evil Twin Force Cast"] = {
287222,
},
["灭世机甲火力攻击"] = {
287227,
287228,
},
["仪式棱柱（蓝/黑）"] = {
287230,
},
["支配头盔"] = {
287231,
},
["水之稀释"] = {
287234,
},
["水之重铸"] = {
287235,
},
["魔药气体爆炸"] = {
287236,
},
["Ritual Beam (Yellow/Black)"] = {
287241,
},
["Ritual Beam (Red/Black)"] = {
287242,
},
["原型武器"] = {
287246,
},
["Wavecrest Gryphon - Exit at End"] = {
287249,
},
["早收"] = {
287251,
287253,
287255,
},
["束缚雪人"] = {
287252,
},
["榴弹炮"] = {
287256,
},
["法力之盂"] = {
287259,
287260,
287261,
},
["圣光闪烁"] = {
287268,
287269,
287280,
287285,
287286,
325966,
325983,
325984,
414593,
416618,
416619,
418339,
},
["水之祷告"] = {
287270,
},
["水之色谱"] = {
287271,
},
["水之校准"] = {
287272,
},
["水之更换"] = {
287273,
},
["水之蚀变"] = {
287274,
},
["虚空瞬步"] = {
287275,
473215,
473293,
473294,
473295,
1223157,
1227299,
1227355,
1227359,
1227361,
1237205,
1239520,
1239526,
},
["Cosmetic - Gnomish Mind Control Cap"] = {
287278,
},
["水之降解"] = {
287279,
},
["冰霜雏龙之怒"] = {
287283,
287303,
287320,
287321,
287331,
287334,
287338,
377251,
},
["收集的法力水晶"] = {
287287,
},
["迷惑之瓶"] = {
287288,
},
["Clone Ping Nearby Clones - Cancel Ritual Beams"] = {
287290,
},
["终结渴望"] = {
287291,
287292,
},
["上紧发条"] = {
287293,
290338,
465120,
465127,
465128,
466715,
469675,
469917,
},
["上满发条"] = {
287297,
289186,
},
["恩佐斯的领域"] = {
287298,
},
["照亮"] = {
287299,
292878,
294468,
294469,
294470,
303992,
417970,
417971,
},
["潮汐扭转"] = {
287300,
287302,
},
["Play Blood Moon"] = {
287304,
},
["Clone Ping Nearby Clones - Despawn Bunny"] = {
287306,
},
["被照亮"] = {
287307,
1273512,
},
["Twilight Reagent Visual"] = {
287311,
},
["攻城玩家监控器"] = {
287315,
},
["Cancel Horde cannoneers (DNT)"] = {
287317,
},
["Summon: Tiki Army (Bunny)"] = {
287318,
},
["倾听嗜血"] = {
287323,
287324,
1246381,
1246383,
1246465,
1246467,
},
["Tiki Army - Ride Aura (Ritual)"] = {
287326,
},
["Tiki Army - Reverse Cast Ride Aura (Ritual)"] = {
287327,
},
["防御火箭"] = {
287329,
287335,
287341,
},
["生成事件"] = {
287332,
339487,
345336,
359500,
374063,
},
["必然归宿"] = {
287333,
288576,
454434,
1261409,
},
["救赎许诺"] = {
287336,
287337,
287340,
},
["鲜血之月"] = {
287339,
355995,
360258,
},
["传送至召唤师"] = {
287344,
},
["蛛形地雷 - 放弃载具"] = {
287345,
},
["蒂基军团"] = {
287346,
},
["Cancel Vehicle Auras + Teleport"] = {
287351,
290147,
},
["召唤：蒂基军团（万灵面具）"] = {
287352,
},
["灵光神启"] = {
287355,
287356,
287360,
},
["被感染的步兵"] = {
287358,
},
["召唤：蒂基军团（暗影面具）"] = {
287359,
},
["召唤：蒂基军团（力量面具）"] = {
287361,
},
["灼热焦油"] = {
287363,
287365,
287896,
287921,
290889,
},
["代理人"] = {
287364,
287366,
287367,
287495,
288317,
288323,
288467,
290414,
290420,
291596,
291597,
307275,
312085,
312086,
},
["暗影切割"] = {
287369,
296447,
361057,
362653,
362654,
},
["压制力量"] = {
287370,
287478,
},
["疯狂之灵"] = {
287371,
287453,
},
["千钧堡垒"] = {
287377,
287378,
287379,
},
["召唤资源"] = {
287382,
287532,
287533,
287534,
},
["耀光"] = {
287386,
333976,
452222,
},
["召唤铁矿"] = {
287387,
287388,
287389,
287390,
},
["邪恶符文"] = {
287391,
},
["Placeholder RTC Announce"] = {
287399,
287407,
287416,
352290,
352291,
355478,
},
["AI - High Value Target"] = {
287400,
},
["命令苦工"] = {
287401,
287403,
},
["蔓生真菌"] = {
287402,
},
["穿甲火箭"] = {
287404,
},
["穿甲火箭发射器"] = {
287408,
},
["暗影面具"] = {
287409,
},
["伯拉勒斯传送门通道"] = {
287413,
},
["净化符文"] = {
287414,
},
["Fallen Soldier Visual"] = {
287415,
},
["圣天使恢复"] = {
287419,
},
["虚空隧道"] = {
287423,
},
["窃贼的报应"] = {
287424,
},
["万灵面具"] = {
287429,
},
["银月城传送门通道"] = {
287432,
},
["冰冻射线"] = {
287437,
375401,
375573,
391825,
},
["混沌位移"] = {
287438,
289383,
290369,
291146,
},
["揭示之眼药水"] = {
287443,
287447,
287448,
287449,
},
["Change Seats (DNT)"] = {
287451,
},
["力量面具"] = {
287462,
},
["Maintain Phase"] = {
287463,
},
["控制地雷"] = {
287464,
470564,
},
["艾露恩之影"] = {
287467,
287468,
287471,
},
["陨落祷告"] = {
287469,
},
["赞达拉传送门通道"] = {
287470,
},
["上交补给品"] = {
287474,
287572,
},
["补给品掉落"] = {
287475,
287477,
287483,
},
["Horde Cannoneers Firing (DNT)"] = {
287488,
},
["补给品1"] = {
287491,
},
["补给品2"] = {
287492,
},
["冰霜牢笼"] = {
287496,
},
["配方：伊文的附魔棒"] = {
287499,
},
["补给品3"] = {
287500,
},
["补给品4"] = {
287501,
},
["补给品5"] = {
287502,
},
["虎中之王"] = {
287503,
287504,
},
["唤风者"] = {
287506,
290500,
290501,
357633,
},
["碎心咆哮"] = {
287507,
},
["Chilling Touch Exclusion Aura"] = {
287508,
},
["吞噬之喉"] = {
287509,
},
["非自然涌动"] = {
287511,
},
["灼烧树皮"] = {
287520,
},
["轰隆！"] = {
287525,
287526,
448666,
448681,
},
["觅风者"] = {
287527,
287528,
},
["召唤潮汐之怒"] = {
287536,
},
["瘟疫泥沼"] = {
287538,
287539,
288483,
},
["投掷凋零"] = {
287540,
287541,
287542,
},
["召唤凋零幼体"] = {
287551,
287552,
287553,
341790,
},
["遮蔽护盾"] = {
287566,
287568,
287603,
},
["Water FX"] = {
287567,
},
["[DNT] Despawn Personal Phase"] = {
287569,
321872,
350823,
362570,
397728,
},
["Test Reputation"] = {
287570,
},
["地精式降落"] = {
287574,
},
["解散苦工"] = {
287578,
289253,
289275,
},
["翻页"] = {
287579,
},
["[DNT] Preload Personal Phase"] = {
287583,
},
["鲜血宝珠"] = {
287593,
},
["召唤V-1337型哨兵"] = {
287595,
},
["命令水手"] = {
287596,
287597,
},
["旋翼机锁链"] = {
287598,
},
["正中死穴"] = {
287599,
450432,
457389,
},
["驾驶蜘蛛坦克"] = {
287600,
},
["火箭发射器自毁"] = {
287601,
},
["古树壁垒"] = {
287604,
287605,
},
["狂怒之拳"] = {
287606,
},
["火箭发射器自毁瞄准"] = {
287607,
},
["拔根"] = {
287608,
373356,
373365,
373402,
454568,
},
["超级侏儒工程学"] = {
287614,
},
["砮皂迷踪"] = {
287615,
287616,
287623,
},
["等待砮皂"] = {
287617,
},
["萨拉塔斯的意见"] = {
287620,
},
["召唤被驯服的暴掠龙"] = {
287621,
},
["冰霜掌控"] = {
287626,
1292206,
1297953,
},
["Tree Regrowth Phase One"] = {
287627,
},
["艾泽里特抽取器"] = {
287630,
287634,
287635,
287636,
287682,
287690,
},
["药剂师的独家配方"] = {
287631,
287633,
},
["轨道射击"] = {
287632,
287666,
},
["混沌碎片"] = {
287637,
287656,
287658,
287660,
387386,
387387,
387390,
},
["药剂师的疫病"] = {
287638,
},
["药剂师的药膏"] = {
287639,
},
["Ping Jaina to Start RP Leaving Docks"] = {
287641,
},
["Rp Depart Event Trigger for Okri and Taelia"] = {
287647,
},
["进入恩佐斯的幻象"] = {
287655,
287991,
294620,
294651,
302608,
305200,
},
["无尽饥饿"] = {
287662,
287664,
287665,
287668,
287669,
287674,
297255,
297294,
297302,
362576,
362581,
362582,
1303124,
},
["怒雷叶轮"] = {
287681,
},
["纳迦形态"] = {
287684,
},
["为了血神！"] = {
287688,
},
["隐性联结"] = {
287692,
287693,
},
["召唤泽坎"] = {
287694,
287698,
},
["Credit - Fuel Full"] = {
287695,
},
["快速维修"] = {
287697,
},
["致胜筹谋"] = {
287699,
287700,
287701,
},
["搭乘走私者的船只"] = {
287704,
},
["激涌射击"] = {
287707,
287711,
287715,
336867,
336869,
391559,
391561,
},
["搭便车"] = {
287709,
317093,
317243,
317244,
317543,
},
["[DNT] Clear All"] = {
287716,
287726,
287728,
287738,
287753,
294506,
295562,
310671,
421184,
422663,
429470,
435279,
},
["绝境重生"] = {
287717,
287719,
287722,
287723,
352950,
352951,
352952,
354527,
},
["[DNT] Summon Prey of Krag'wa"] = {
287725,
},
["[DNT] Summon Talanji"] = {
287727,
},
["以太结界"] = {
287729,
287730,
287731,
387791,
387792,
},
["[DNT] Summon Spawn 01"] = {
287734,
},
["[DNT] Summon Spawn 02"] = {
287735,
},
["[DNT] Summon Spawn 03"] = {
287736,
},
["[DNT] Summon Spawn 04"] = {
287737,
},
["Cosmetic - Lamp Post Aura"] = {
287741,
287743,
287746,
},
["理智 - 能量计量条"] = {
287742,
319942,
321135,
321140,
321398,
},
["[DNT] Frog Tracker"] = {
287744,
},
["超力之球"] = {
287747,
},
["[DNT] Completion Ping"] = {
287748,
287936,
294399,
339764,
1284362,
},
["规避机动！"] = {
287751,
},
["[DNT] Summon Controller"] = {
287752,
1318237,
1318242,
1318252,
1318253,
1318254,
1318273,
1318274,
1318275,
},
["[DNT] Summon Start"] = {
287754,
},
["Rider Visual"] = {
287755,
},
["穴居人变形"] = {
287756,
287758,
290530,
},
["桑德兰之怒"] = {
287768,
287801,
287802,
},
["恩佐斯的意识"] = {
287769,
301125,
},
["反向伤害"] = {
287771,
290461,
342928,
},
["奥能脉冲星"] = {
287773,
287784,
287790,
305179,
},
["上古十字章护符"] = {
287774,
287775,
287777,
287778,
287786,
},
["Cosmetic Sparks"] = {
287776,
288139,
288154,
292560,
339898,
},
["闪电仪式"] = {
287779,
287783,
433847,
},
["穿越寒冰之桥"] = {
287782,
},
["Objective Complete - Incursions (Update Auras/Phase)"] = {
287785,
},
["地精油泵"] = {
287787,
},
["地精火枪"] = {
287791,
466973,
466974,
},
["左右互搏"] = {
287803,
287805,
287808,
287809,
287810,
287811,
},
["扰乱钻探机"] = {
287812,
},
["击穿船体"] = {
287814,
288268,
},
["使用临时配备的手炮"] = {
287816,
},
["可战可散"] = {
287818,
287821,
287827,
},
["卡格瓦的意志"] = {
287819,
},
["[DNT] Periodic Decrease Scale"] = {
287820,
},
["心灵之惧"] = {
287822,
287828,
},
["[DNT] Transition Visual"] = {
287823,
287892,
287893,
287894,
312423,
},
["[DNT] Fade From Black"] = {
287824,
300473,
},
["[DNT] Mod Scale -10% Stacking"] = {
287826,
},
["秘术传功"] = {
287829,
287830,
287831,
287835,
287836,
287837,
388491,
388496,
388497,
388498,
388499,
388500,
},
["临时配备的手炮"] = {
287838,
287868,
},
["Marker Flag Visual"] = {
287839,
},
["邦桑迪的契约"] = {
287840,
287841,
287849,
288375,
288383,
288385,
288389,
288684,
288685,
288686,
288692,
289876,
289877,
289878,
289879,
289880,
289881,
289882,
289883,
289884,
289913,
289914,
289917,
290024,
356391,
356959,
364915,
},
["超载电荷"] = {
287850,
},
["重磅炮弹"] = {
287854,
287855,
287881,
},
["瓦尔托伊姿态"] = {
287865,
287866,
},
["暗影神殿"] = {
287869,
},
["沃顿奈旗帜"] = {
287871,
},
["死亡裂隙"] = {
287872,
288048,
289893,
318999,
319091,
319126,
360702,
360703,
360704,
360705,
360706,
360742,
},
["沃顿奈狂乱"] = {
287873,
},
["生物爆炸"] = {
287877,
287885,
},
["围攻！"] = {
287878,
},
["[DNT] Combat Ping"] = {
287879,
305676,
},
["[DNT] Dummy Ping Periodic"] = {
287880,
},
["Storm's Empowerment Dummy"] = {
287883,
287884,
},
["GMOD Damaged - (STM)"] = {
287886,
287888,
},
["风暴强化"] = {
287887,
383496,
387191,
391713,
},
["强效风暴强化"] = {
287889,
},
["绵羊弹片"] = {
287891,
},
["按下按钮"] = {
287897,
287899,
287918,
287919,
},
["反应堆启动"] = {
287915,
287916,
290042,
290051,
290052,
},
["振荡过载"] = {
287917,
},
["利刃横扫"] = {
287926,
},
["流水之缚"] = {
287927,
},
["定时自爆绵羊"] = {
287929,
},
["狐人一日游"] = {
287932,
},
["召唤狐人"] = {
287933,
},
["自然药膏"] = {
287938,
287940,
},
["[DNT] Talanji Force Cast"] = {
287944,
},
["终极惩戒"] = {
287947,
290786,
355614,
355718,
355772,
},
["[DNT] Credit Delay"] = {
287949,
},
["[DNT] Kill Credit + Ping Talanji"] = {
287951,
},
["反应堆冷却"] = {
287967,
},
["[DNT] Windwrap State"] = {
287969,
},
["召唤尘魔"] = {
287971,
457434,
},
["取消载具"] = {
287975,
},
["AI Cast - Dousing Totem"] = {
287977,
},
["熄灭图腾"] = {
287979,
},
["Ping Rosaline to Start RP Leaving landing"] = {
287980,
},
["Rp Depart Event Trigger for NPCs by Rosaline"] = {
287981,
},
["安努的根须"] = {
287983,
},
["熄灭之泉"] = {
287984,
},
["宁静生长"] = {
287986,
},
["Warn Players of Catastrophic Tides- Laminaria"] = {
287987,
},
["宠物攻击"] = {
287988,
},
["召唤荒芜犬"] = {
287990,
},
["鼓声"] = {
287992,
},
["惊魂迷雾"] = {
287994,
},
["电流护罩"] = {
287995,
},
["赞达拉迅猛龙宝宝"] = {
287996,
},
["达希尔"] = {
287997,
},
["纠缠命运之镜"] = {
287999,
291170,
},
["Ping Plumeria Freed"] = {
288001,
},
["恩佐斯的低语"] = {
288002,
288005,
294060,
300022,
300023,
300734,
300736,
315395,
315396,
315520,
315521,
315645,
315647,
316737,
317375,
317377,
317380,
321426,
},
["特雷科"] = {
288006,
},
["Aviah - 结束时退出"] = {
288007,
},
["坦基尔"] = {
288009,
},
["Corsair Picker"] = {
288013,
},
["致命"] = {
288017,
},
["哀嚎"] = {
288019,
},
["混沌"] = {
288020,
},
["钻石屏障"] = {
288024,
288034,
295643,
},
["玩家进入地下城"] = {
288025,
},
["野莓面包"] = {
288027,
288028,
288029,
},
["调味牛排土豆"] = {
288030,
288032,
288033,
},
["A Frozen Path Through Time: On Aura Removed Start Quest"] = {
288031,
},
["吞噬魔法宠物施放"] = {
288035,
},
["Cosmetic - Chef's Hat visual for Ghoul"] = {
288036,
},
["被标记的目标"] = {
288037,
288038,
},
["潮汐箭"] = {
288040,
},
["汹涌的水元素"] = {
288045,
288046,
288083,
},
["法术锁定宠物施放"] = {
288047,
},
["涌动的水滴"] = {
288052,
},
["凋零爆裂"] = {
288053,
},
["体面的鹦鹉"] = {
288054,
},
["不羁狂野"] = {
288056,
288060,
389603,
},
["Ire of the Deep Targeting Aura (No Players)"] = {
288069,
},
["伺机而动"] = {
288079,
288146,
288158,
288202,
302331,
},
["寒光热血"] = {
288080,
288084,
288085,
288087,
383959,
383978,
},
["混沌流星"] = {
288081,
288082,
},
["汹涌冲击"] = {
288086,
},
["Rastkhan Room Light"] = {
288088,
},
["隐藏自己"] = {
288089,
},
["Rastkhan Room Dark"] = {
288092,
},
["召唤沙暴元素"] = {
288093,
},
["凋零割裂"] = {
288094,
289163,
},
["Blink to Intermission Spot"] = {
288096,
289886,
},
["闷烧余烬"] = {
288101,
288102,
},
["衰弱诅咒"] = {
288103,
},
["COSMETIC - Bonfire W/ Smoke  (1.0, Low Performance) (DNT)"] = {
288107,
},
["大地之根"] = {
288108,
},
["Ire of the Deep Orb Visual"] = {
288110,
},
["Icecrown Arrival Aura"] = {
288112,
},
["炽热啄击"] = {
288116,
1307095,
},
["炽热尖喙"] = {
288120,
426951,
429580,
429599,
466064,
466091,
1283541,
1283544,
},
["敏锐思考"] = {
288121,
288125,
288126,
},
["Cosmetic - ChannelCastOmni Breakable (Mage - Fire)"] = {
288130,
},
["禁用昏迷机器人"] = {
288132,
},
["Cosmetic - ChannelCastOmni Breakable (Warlock - Fire)"] = {
288134,
},
["诅咒狱卒 - 放弃"] = {
288135,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Lightning)"] = {
288136,
},
["On the Strider (DNT)"] = {
288137,
},
["A Burning Path Through Time: On Aura Removed Start Quest"] = {
288138,
},
["翼手龙 - 结束时退出"] = {
288140,
},
["龙爪"] = {
288149,
},
["考验后遗症"] = {
288151,
},
["召唤雷鳞幼崽"] = {
288153,
},
["放置灯笼"] = {
288155,
288157,
288512,
},
["增幅千兆怒火引擎"] = {
288156,
288173,
288286,
288295,
290048,
290722,
290723,
},
["艾泽里特虚弱"] = {
288159,
},
["Remove All Visuals"] = {
288160,
},
["被动"] = {
288161,
288177,
288178,
288179,
288180,
288181,
302612,
302793,
428569,
},
["Abandon Quest (DNT)"] = {
288163,
339501,
343773,
344209,
},
["装备火炮"] = {
288168,
},
["严寒之唤"] = {
288170,
},
["状态变换药水"] = {
288176,
},
["耐久药水"] = {
288182,
},
["以武僧攻击取代徒手攻击"] = {
288185,
},
["火花齐射"] = {
288188,
383917,
383935,
384351,
},
["风暴印记"] = {
288190,
288192,
377771,
},
["海洋印记"] = {
288191,
288195,
},
["邦桑迪的应许"] = {
288193,
},
["邦桑迪的交易完成"] = {
288194,
},
["Kill Credit Exit Not via Quest Transport"] = {
288200,
},
["停止操控火炮"] = {
288208,
},
["死祭仪式"] = {
288217,
288290,
328362,
328363,
},
["折射寒冰"] = {
288219,
},
["A Shattered Path Through Time: On Aura Removed Start Quest"] = {
288222,
},
["Talk to Jaina Credit"] = {
288224,
},
["A Shrouded Path Through Time: On Aura Removed Start Quest"] = {
288225,
},
["设置钥石等级：14"] = {
288227,
},
["设置钥石等级：13"] = {
288228,
},
["设置钥石等级：12"] = {
288229,
},
["设置钥石等级：11"] = {
288230,
},
["设置钥石等级：10"] = {
288231,
},
["设置钥石地图：阿塔达萨"] = {
288235,
},
["供应炸药"] = {
288236,
},
["设置钥石地图：自由镇"] = {
288237,
},
["设置钥石地图：诸王之眠"] = {
288239,
},
["设置钥石地图：风暴神殿"] = {
288241,
},
["设置钥石地图：围攻伯拉勒斯"] = {
288242,
},
["设置钥石地图：塞塔里斯神庙"] = {
288243,
},
["设置钥石地图：暴富矿区！！"] = {
288244,
},
["Spawn of Laminaria Controller"] = {
288245,
},
["设置钥石地图：地渊孢林"] = {
288246,
},
["设置钥石地图：托尔达戈"] = {
288247,
},
["设置钥石地图：维克雷斯庄园"] = {
288248,
},
["添加钥石词缀：共生"] = {
288250,
},
["烈焰割裂"] = {
288256,
},
["铜栓特快专递"] = {
288270,
288272,
},
["漏汽"] = {
288271,
288334,
},
["冰霜大法师"] = {
288274,
},
["战争横财"] = {
288275,
},
["玉珑之怒"] = {
288282,
},
["玉珑之祈"] = {
288283,
289521,
},
["烈焰之索"] = {
288288,
288291,
},
["极寒之地"] = {
288297,
288408,
288409,
288510,
},
["松动面板"] = {
288299,
},
["死灵乱射"] = {
288300,
},
["爆裂之骨"] = {
288306,
288316,
288318,
288359,
},
["天灾食尸鬼"] = {
288314,
},
["Test Glacial Shards"] = {
288322,
},
["冰川碎片"] = {
288324,
288325,
303779,
303781,
303782,
327492,
327498,
},
["修理传送器"] = {
288326,
354878,
356547,
},
["吉布尔的利爪"] = {
288328,
288330,
288332,
288333,
},
["卡兹的生锈鬣蜥人诱饵"] = {
288335,
},
["召唤鬣蜥人"] = {
288336,
},
["散热"] = {
288337,
288338,
288366,
},
["冰川射线"] = {
288345,
288347,
288363,
288400,
298269,
300083,
303575,
303576,
303577,
340769,
340770,
1280958,
},
["鬣蜥人扎堆！"] = {
288346,
},
["Summon Rokhan  Ride (DNT)"] = {
288349,
},
["Cancel Hide Talanji  (DNT)"] = {
288350,
},
["Cancel Hide Rokhan  (DNT)"] = {
288351,
},
["Play Scene - Shen-zin Su"] = {
288353,
},
["充能回路"] = {
288356,
},
["召唤蛛形地雷宠物"] = {
288357,
},
["WQ05 Aura: Is In Quest Area"] = {
288361,
},
["铜栓特快专递就绪"] = {
288362,
},
["Water Check"] = {
288369,
288370,
},
["破城者炮击"] = {
288372,
288374,
288377,
288379,
288380,
},
["暗影浩劫"] = {
288381,
288382,
},
["暴戾之海"] = {
288392,
289905,
},
["热量"] = {
288394,
398849,
},
["奥术魔法"] = {
288398,
288399,
},
["Ability Callout Corsair on the Port Side"] = {
288401,
288405,
},
["Citizen Brigade - Orc Mask"] = {
288402,
},
["侏儒油泵"] = {
288404,
},
["Ability Callout Corsair on the Starboard Side"] = {
288406,
288407,
},
["寒冰之手"] = {
288412,
288414,
288416,
288419,
288434,
288569,
288676,
1262769,
1262935,
1262981,
1263249,
1263263,
},
["Jump Starting (DNT)"] = {
288413,
},
["亡者魔导师"] = {
288417,
288544,
290187,
390196,
},
["Ice Wall Sound Bunny [DNT]"] = {
288418,
291183,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Shadow Spirits)"] = {
288427,
},
["召唤末日之魂"] = {
288435,
},
["Play Zandalari Transport IGC"] = {
288436,
},
["Rakera's Army (DNT)"] = {
288437,
},
["黑掌"] = {
288438,
},
["设置理智"] = {
288439,
},
["陨冰"] = {
288441,
288475,
288479,
288484,
288507,
303569,
303571,
},
["Doomsoul - Reverse Cast Ride Aura"] = {
288442,
},
["Doomsoul - Ride Aura"] = {
288446,
},
["Jaina RP Intro"] = {
288447,
},
["召唤驾驶坦克的凯尔希"] = {
288448,
},
["Exit Doomsoul (Teleport)"] = {
288450,
},
["趁热打铁"] = {
288452,
288455,
},
["Doomsoul Spells (Launch)"] = {
288453,
},
["Doomsoul Spells (In Air)"] = {
288454,
},
["疯狂：惊骇"] = {
288457,
},
["Player Proxy"] = {
288458,
288461,
288465,
},
["阿什兰传送门通道"] = {
288462,
},
["召唤上层精灵之魂"] = {
288463,
288464,
},
["Ping Teammate"] = {
288469,
},
["代理人消失"] = {
288470,
},
["钥尘"] = {
288472,
},
["标志旗帜视觉"] = {
288474,
},
["暗影抗性光环"] = {
288477,
288509,
295668,
295669,
},
["释放末日之魂！"] = {
288478,
},
["末日之魂视觉"] = {
288480,
},
["黑海岸哨卫"] = {
288486,
},
["末日之魂视觉（仪式）"] = {
288489,
},
["提供木材"] = {
288490,
},
["烈焰驱除"] = {
288491,
},
["灰谷奇美拉"] = {
288495,
},
["Quintin Cosmetic Cast"] = {
288498,
},
["惊恐的科多兽"] = {
288499,
},
["珀色夜刃豹"] = {
288503,
},
["卡多雷夜刃豹"] = {
288505,
},
["沙色夜刃豹"] = {
288506,
},
["末日之魂区域触发器"] = {
288508,
},
["推送战利品"] = {
288513,
291208,
297222,
297226,
297263,
319986,
319988,
319989,
327197,
357674,
357675,
357681,
368570,
368575,
368589,
374076,
377468,
377515,
377571,
377721,
377757,
377905,
456076,
1232106,
},
["Cancel: Doomsoul Spells (Launch)"] = {
288514,
},
["暴掠龙食物"] = {
288515,
288528,
288680,
},
["末日之魂爆炸"] = {
288519,
288547,
288678,
},
["熔火地精核心"] = {
288520,
},
["迅猛旋风"] = {
288526,
288534,
},
["虚空支配"] = {
288550,
},
["魔法生命"] = {
288555,
},
["疯狂：昏沉"] = {
288559,
},
["疯狂折磨"] = {
288566,
},
["结束仪式"] = {
288567,
323946,
323947,
324050,
},
["Cancel: Doomsoul Spells (In Air)"] = {
288568,
},
["原始直觉"] = {
288570,
288571,
288573,
},
["延迟“希望之死”演员"] = {
288574,
},
["Talanji Talks (DNT)"] = {
288577,
},
["召唤风暴之羽狮鹫 - 退出"] = {
288578,
},
["加尼的青睐"] = {
288579,
288614,
},
["寻找贡品"] = {
288580,
288593,
},
["塞克拉鲁斯的狂风"] = {
288582,
},
["靛蓝沼泽跃蛙"] = {
288587,
},
["土黄沼泽跃蛙"] = {
288589,
},
["侦探雷伊"] = {
288592,
},
["心"] = {
288594,
288607,
},
["海德拉斯小水滴"] = {
288595,
},
["Arcane Harpoon Visual Effect [DNT]"] = {
288596,
},
["永燃树人"] = {
288597,
},
["虚空水母"] = {
288598,
},
["强效减速术"] = {
288599,
},
["无力的祖阿其"] = {
288600,
},
["第七军团侦察地图"] = {
288601,
288605,
},
["荣耀战团侦察地图"] = {
288602,
288608,
},
["魔法挖掘"] = {
288606,
},
["加尼的化身"] = {
288610,
288632,
},
["Jani Laugh"] = {
288611,
},
["Jani accept tribute"] = {
288612,
},
["Carrying Munitions  Ready to Toss"] = {
288615,
},
["Tribute Received Tracker"] = {
288620,
},
["Carrying Munitions Status"] = {
288622,
},
["Vengeance Aura"] = {
288624,
288638,
},
["投掷贡品"] = {
288625,
},
["携带贡品"] = {
288626,
},
["传送至吉安娜"] = {
288627,
},
["偷金窃玉"] = {
288630,
1259737,
},
["旭日峥嵘"] = {
288634,
288636,
392958,
392959,
},
["第二阶段"] = {
288643,
466706,
1272966,
1280127,
1293480,
1293481,
},
["Stun Bot No Rider Visual"] = {
288646,
},
["Doomsoul Restart (Teleport)"] = {
288648,
},
["虚空构造体"] = {
288649,
},
["神灵净化"] = {
288650,
},
["停止操控鱼叉炮"] = {
288655,
},
["Jaina Skybox"] = {
288662,
290269,
},
["碎裂之枪"] = {
288665,
288666,
288671,
288799,
298270,
337120,
337124,
337126,
339724,
},
["雾化喷射"] = {
288669,
},
["Mekkatorque Death Effects"] = {
288672,
305412,
},
["[DNT] Carry Barrel"] = {
288674,
344821,
},
["清洗泡沫"] = {
288677,
},
["削土豆"] = {
288679,
},
["乘坐狮鹫前往贸风"] = {
288683,
},
["Create Conversation: Ask about Shipwright"] = {
288687,
},
["虚空侣伴"] = {
288689,
},
["召唤虚锻暴掠龙"] = {
288690,
},
["“法术配方”完成"] = {
288691,
},
["Goblin Hellion - Exit during Flight"] = {
288695,
},
["Mekkatorque Feign Death"] = {
288708,
},
["骑乘蝙蝠"] = {
288709,
},
["咸水海马"] = {
288711,
},
["石皮大角鹿"] = {
288712,
},
["Blink to Intermission Spot Center"] = {
288713,
},
["嗜血恐翼蝠"] = {
288714,
},
["棱彩镜像"] = {
288715,
288734,
288747,
289254,
289589,
},
["落焰"] = {
288716,
288717,
288718,
},
["充血猎蝠"] = {
288720,
},
["海岛雷鳞龙"] = {
288721,
},
["复活的骒马"] = {
288722,
},
["Army Moving (DNT)"] = {
288730,
},
["死后消融"] = {
288732,
},
["暗影无形"] = {
288733,
},
["赤壳三叶虫"] = {
288735,
},
["靛壳三叶虫"] = {
288736,
},
["召唤愤怒的小精灵"] = {
288737,
288738,
},
["跃动巨石"] = {
288739,
288741,
},
["女祭司的月刃豹"] = {
288740,
},
["Cancel All Scenes (DNT)"] = {
288743,
288866,
288879,
289218,
},
["自然之护"] = {
288744,
290056,
454027,
454029,
},
["Zandalari Army in Nazmir (DNT)"] = {
288746,
},
["诱惑之力"] = {
288749,
288757,
288777,
288784,
289190,
290519,
290522,
290523,
},
["Alliance Fleet in Nazmir (DNT)"] = {
288751,
},
["混沌变身"] = {
288754,
388112,
},
["瘤木冲浪板"] = {
288758,
288818,
},
["Kill Credit: Fog Ward"] = {
288759,
292015,
},
["[DNT] Cosmetic - Fog Stalker Aura"] = {
288760,
288763,
288764,
},
["隐形护盾"] = {
288761,
},
["侏儒隐形科技"] = {
288767,
288768,
},
["Anim Replacement - Mount Ride - Ready Joust"] = {
288772,
},
["动物替代"] = {
288773,
328749,
},
["Ride Stun Bot Final Stage"] = {
288775,
},
["Summon Dark Iron Support (DNT)"] = {
288776,
288785,
},
["卡多雷战刃"] = {
288778,
288779,
288782,
},
["愿意复活的灵魂"] = {
288783,
},
["储物袋"] = {
288787,
},
["千兆伏特辐射区域"] = {
288792,
},
["Dark Ranger Ready"] = {
288794,
},
["解救艾什凡"] = {
288797,
},
["羁绊之魂"] = {
288802,
288804,
288839,
288841,
},
["Cancel Conversation: Approach Mask"] = {
288817,
},
["Rastakhan Teleport Cheat"] = {
288820,
},
["奇美拉法术"] = {
288821,
},
["取消奇美拉法术"] = {
288823,
},
["标准型轰炸机火炮"] = {
288824,
288825,
292542,
},
["强化狂奔怒吼"] = {
288826,
},
["电化黏液"] = {
288827,
288877,
},
["生命供给"] = {
288831,
},
["毁灭加农炮Mk.II型"] = {
288832,
},
["Prelate Teleport Cheat"] = {
288833,
},
["Headhunter Teleport Cheat"] = {
288834,
},
["撕咬大坏蛋"] = {
288835,
},
["掠食凝视"] = {
288836,
},
["Siegebreaker Teleport Cheat"] = {
288837,
},
["Bwonsamdi Teleport Cheat"] = {
288838,
},
["恶魔之拥"] = {
288843,
},
["复生之魂"] = {
288844,
},
["染血符文剑"] = {
288845,
288846,
288847,
289339,
289347,
289348,
289349,
},
["通灵师的狡诈"] = {
288848,
1278154,
},
["缝合大师"] = {
288849,
1281529,
},
["米尔拉的点唱机"] = {
288851,
288865,
},
["培育憎恶"] = {
288853,
1237676,
1242608,
},
["易碎之骨"] = {
288854,
288904,
},
["Alliance in Zalamar (DNT)"] = {
288861,
290082,
},
["米尔拉的音乐盒"] = {
288862,
290701,
},
["石皮鹿宝宝"] = {
288867,
},
["皮翼尖啸者"] = {
288868,
},
["On Death Aura"] = {
288869,
},
["腐烂的食尸鬼"] = {
288870,
},
["暗林木材已砍伐"] = {
288871,
288881,
},
["瓦格里的祝福"] = {
288872,
},
["Alliance Outside Zul'jan (DNT)"] = {
288873,
},
["针背幼崽"] = {
288875,
},
["Alliance Army Charges (DNT)"] = {
288876,
},
["收割之刻"] = {
288878,
288880,
288882,
},
["影羽雏鸦"] = {
288889,
},
["白化观暮鸦"] = {
288890,
},
["月蚀打击"] = {
288891,
},
["焰刺鸣蜂"] = {
288895,
},
["不死猿猴"] = {
288900,
},
["汪汪勋爵"] = {
288901,
},
["死疽猿猴"] = {
288902,
},
["致死猿猴"] = {
288905,
},
["鞭舌蛙"] = {
288910,
},
["阿挠"] = {
288914,
},
["雷鳞幼崽"] = {
288916,
},
["猩红八爪鱼"] = {
288919,
},
["敲一棵树"] = {
288923,
},
["死疽冲击"] = {
288927,
470602,
},
["[DNT] Carry Toolbox"] = {
288929,
},
["沸腾衰变"] = {
288930,
},
["咚，咚……咚"] = {
288931,
},
["理智 - 位于负面区域内时理智降低"] = {
288932,
},
["Safety Aura (DNT)"] = {
288934,
288935,
288936,
},
["8.1 Incursions - Drustvar - Holy Beam Channel 1 - Cosmetic (JRC)"] = {
288937,
},
["千兆伏特辐射"] = {
288939,
288940,
288982,
},
["点燃营火"] = {
288945,
},
["恢复理智"] = {
288946,
316459,
1226774,
},
["浸血的黑暗低语宝典"] = {
288956,
},
["奥术榨取"] = {
288957,
1295980,
},
["渐近低语"] = {
288958,
},
["心灵坚韧"] = {
288961,
},
["不死现身"] = {
288965,
},
["解开根须"] = {
288967,
288972,
1255985,
},
["[DNT] Lumber Interact"] = {
288971,
289053,
},
["乱战主宰"] = {
288973,
288997,
288999,
},
["[DNT] Create Conversation: To Drop-Off Point"] = {
288974,
},
["审时度势"] = {
288979,
288985,
288988,
},
["[DNT] Maintain Summons"] = {
288984,
321720,
325732,
368516,
368771,
368779,
368781,
368783,
368787,
368871,
369170,
375096,
375478,
399782,
399980,
417263,
419514,
434230,
435651,
435718,
436014,
436026,
437180,
437212,
437214,
437218,
441727,
444448,
456795,
1231783,
1258740,
1279054,
1279387,
1279392,
1279417,
},
["Gigavolt Charge Dummy"] = {
288986,
},
["[DNT] Summon Units"] = {
288987,
288990,
288991,
288992,
288993,
292171,
},
["召唤恶毒尖啸者"] = {
288994,
},
["[DNT] Area Trigger"] = {
288995,
342660,
343763,
419199,
434482,
434484,
434678,
440079,
448418,
1214495,
1215145,
1223855,
1237656,
1250412,
1250912,
1250958,
1255740,
},
["沉重的木材"] = {
289000,
},
["很沉重的木材"] = {
289001,
},
["非常沉重的木材"] = {
289003,
},
["Exit Doomsoul (End - No Teleport)"] = {
289005,
},
["Scream Sound FX"] = {
289006,
},
["贪婪的诅咒"] = {
289009,
289011,
289016,
},
["For the Queen"] = {
289013,
},
["Not My Table"] = {
289015,
},
["恶毒尖啸者"] = {
289017,
289018,
},
["人高马大"] = {
289023,
},
["飞弹形态"] = {
289031,
},
["嘀嗒嘀嗒"] = {
289033,
392434,
},
["Award Conquest 500"] = {
289035,
},
["加尼的第一个供品"] = {
289039,
},
["极其沉重的木材"] = {
289040,
},
["贪婪的惩戒"] = {
289041,
289042,
},
["A Call to Battle: On Aura Removed Start Quest"] = {
289044,
},
["酸性吐息"] = {
289047,
289048,
311831,
311832,
404514,
439558,
},
["[DNT] Log Carry"] = {
289057,
289903,
296055,
296056,
},
["选择加尼"] = {
289059,
},
["召唤猿猴"] = {
289060,
},
["阿昆达之息"] = {
289064,
289860,
},
["猿猴恐惧"] = {
289065,
},
["Safe Path [DNT]"] = {
289066,
},
["蝙蝠骑手的召唤"] = {
289074,
289075,
},
["召唤弩炮"] = {
289076,
},
["Jaina Transition to Iceberg"] = {
289077,
290346,
},
["The Arena Calls: On Aura Removed Start Quest"] = {
289081,
},
["加氏灭世机甲"] = {
289083,
},
["Jaina RP Alliance Embellish Intro"] = {
289089,
},
["Kill All Tidepriests"] = {
289091,
},
["Despawn Ballista"] = {
289096,
},
["Jaina RP Alliance Embellish Phase Change"] = {
289100,
},
["达萨罗破风龙"] = {
289101,
},
["离开战争兽"] = {
289102,
},
["海怪之眼指环"] = {
289105,
},
["战歌号角"] = {
289133,
},
["被遗忘者战争号角"] = {
289134,
},
["Exit Doomsoul (Abandon - No Teleport)"] = {
289135,
},
["达拉然传送门通道"] = {
289141,
},
["Loa Wrath Controller (Heroic)"] = {
289152,
},
["流金涌动"] = {
289155,
},
["唤醒萨拉塔斯"] = {
289161,
},
["无情不朽"] = {
289162,
},
["月夜战神的赐福"] = {
289164,
},
["Summon Free Cheat Glaive Thrower"] = {
289166,
},
["制服小精灵"] = {
289167,
},
["Summon Free Cheat Catapult"] = {
289171,
},
["[DNT] Ping Dorian"] = {
289172,
289189,
296073,
},
["灌魔海怪之眼指环"] = {
289174,
},
["纹饰海怪之眼指环"] = {
289175,
},
["汐辉海怪之眼指环"] = {
289179,
},
["风发海怪之眼指环"] = {
289180,
},
["永恒海怪之眼指环"] = {
289181,
},
["Jaina RP Phase Change 01"] = {
289183,
290915,
},
["黑暗游侠的备用罩帽"] = {
289184,
291147,
291148,
},
["Mythic Soul Controller"] = {
289187,
},
["[DNT] Stage 2"] = {
289191,
289192,
},
["凡图斯符文：还魂者格洛恩"] = {
289193,
289194,
},
["困顿之酒"] = {
289197,
},
["返回巴莎兰"] = {
289198,
289201,
},
["寒冰弹幕"] = {
289199,
289208,
300552,
300553,
300554,
300555,
300556,
375716,
375717,
375718,
1276948,
1276959,
1276967,
1276973,
},
["残暴不朽"] = {
289200,
289213,
},
["黑暗战刃"] = {
289202,
289204,
289205,
289206,
289207,
289295,
304404,
304460,
},
["释放憎恶"] = {
289203,
},
["柯尔普萨气泡"] = {
289209,
},
["Alliance in Fallen Outpost (DNT)"] = {
289216,
},
["All Weekly Bonus Quests: Controller Aura"] = {
289234,
},
["静力闪电"] = {
289236,
289238,
289239,
1227639,
1227641,
1227642,
1227778,
1227793,
1234699,
1242310,
},
["Jaina Iceberg Transition"] = {
289244,
},
["炮击飞舰"] = {
289246,
},
["原型版多层光学泰坦护盾"] = {
289248,
},
["Clear up Dissonance"] = {
289250,
},
["Update Phases - To Kill a Warden"] = {
289251,
},
["Battling Sira Moonwarden"] = {
289268,
},
["\"Where Hope Dies\" - Sira Fight Begun"] = {
289270,
},
["\"Where Hope Dies\" - Sira Fight Done"] = {
289272,
},
["召唤古树"] = {
289273,
},
["Remove Fighting Aura - To Kill a Warden"] = {
289274,
},
["Despawn Ancient"] = {
289276,
},
["灵魂医者：布琳佳"] = {
289277,
},
["Gol'Bolar Mine Aura"] = {
289278,
},
["RPPM Debug 1"] = {
289281,
289282,
},
["RPPM Debug 2"] = {
289285,
289286,
},
["RPPM Debug 3"] = {
289287,
289288,
},
["RPPM Debug 4"] = {
289289,
289290,
},
["蛮兽压掷"] = {
289292,
289294,
289305,
289317,
289401,
289403,
289406,
},
["Jaina RP Phase Change 02"] = {
289293,
},
["Generic Quest Invisibility - No Standing - RMV"] = {
289296,
},
["火花机器人锁定"] = {
289297,
},
["正在恢复理智"] = {
289298,
294167,
},
["闷燃复仇的化身"] = {
289299,
},
["闷燃复仇"] = {
289304,
289306,
311979,
},
["Bestial Throw Target"] = {
289307,
},
["海潮雕文"] = {
289311,
289312,
289313,
},
["野蛮暴烈"] = {
289314,
289315,
},
["走为上计"] = {
289322,
289323,
289324,
},
["潮汐元素变形"] = {
289326,
},
["不羁的水元素变形"] = {
289328,
},
["暴躁的螃蟹"] = {
289330,
},
["菲兹兰克航班"] = {
289333,
289460,
},
["法力残渣"] = {
289336,
289338,
},
["手锚"] = {
289337,
},
["Death of Rastakhan"] = {
289344,
},
["阿昆达的召唤"] = {
289350,
},
["风暴之末雕文"] = {
289351,
289356,
},
["阴燃骸骨"] = {
289352,
289353,
},
["阴燃撕裂"] = {
289355,
},
["斯托颂水元素变形"] = {
289358,
},
["缭夜监视者"] = {
289359,
},
["吉布尔的召唤"] = {
289360,
},
["疫灾祷告"] = {
289364,
289367,
289368,
386759,
386760,
386762,
},
["Raid Buff and Debuff applications [DNT]"] = {
289369,
},
["泰达希尔的复仇"] = {
289371,
289374,
289375,
},
["撕裂猛扑"] = {
289372,
289373,
},
["Mekkatorque Achievement Tester"] = {
289376,
289377,
289378,
},
["暴风雪汇聚"] = {
289379,
289425,
},
["[DNT] Cosmetic Wicker Channel"] = {
289380,
},
["史诗地下城：光环移除起始任务"] = {
289381,
},
["冰霜雪人"] = {
289382,
289413,
},
["灵魂斜掠"] = {
289385,
},
["受难之墙"] = {
289389,
289390,
289397,
289399,
289407,
289414,
},
["拉斯塔哈之死"] = {
289394,
314558,
},
["隐藏宝箱"] = {
289395,
289396,
289398,
289402,
},
["确认任务完成"] = {
289404,
},
["聚集之雪"] = {
289405,
289408,
289411,
},
["蛮兽撞击"] = {
289412,
},
["群集本能"] = {
289415,
289416,
},
["贡克的召唤"] = {
289417,
},
["群体妖术"] = {
289419,
},
["帕库的召唤"] = {
289420,
},
["帕库之怒"] = {
289421,
},
["死亡的重担"] = {
289423,
},
["免疫践踏"] = {
289426,
},
["感染顺劈"] = {
289430,
},
["花式骑乘"] = {
289433,
1213951,
},
["Ride Unamed Wat - Generic"] = {
289434,
384151,
},
["德鲁斯特法器"] = {
289435,
},
["互动（召唤被窃的三叶虫WAT)"] = {
289436,
},
["灌注法器"] = {
289438,
289450,
289451,
289452,
289453,
},
["德鲁斯特法器1"] = {
289441,
},
["德鲁斯特法器2"] = {
289442,
},
["德鲁斯特法器3"] = {
289443,
},
["过来挨揍"] = {
289444,
290394,
},
["灌满的德鲁斯特法器"] = {
289446,
},
["互动 (召唤装甲山羊WAT)"] = {
289454,
},
["Snow Mound Parent"] = {
289456,
},
["互动 (召唤结实的战马WAT)"] = {
289457,
},
["双色视界"] = {
289458,
},
["战刃爱好者"] = {
289459,
},
["投掷测试"] = {
289462,
},
["Pyramid Screen Effect"] = {
289463,
},
["Snow Mound Child"] = {
289464,
},
["Intro Horn and Rumble - Sound"] = {
289466,
},
["Lurker Be'loa appearance"] = {
289468,
},
["[DNT] Summon Arthur"] = {
289470,
},
["[DNT] Cosmetic Transform"] = {
289473,
312464,
},
["艾露恩的回响"] = {
289474,
},
["互动 (召唤荣耀战团战狼WAT)"] = {
289477,
},
["吞噬之息"] = {
289480,
},
["宠物检查"] = {
289481,
},
["群体复仇"] = {
289483,
289485,
289486,
289492,
314745,
},
["冰封之器"] = {
289488,
289853,
289855,
},
["灼热爆裂"] = {
289493,
},
["Cosmetic - ShaReadyCast Breakable (Shaman - Wind)"] = {
289499,
},
["沙鸣图腾"] = {
289503,
289505,
},
["沙鸣图腾（刷新）"] = {
289506,
},
["Ping to Waves At Dock"] = {
289508,
},
["粉碎跃击"] = {
289509,
289510,
},
["熔火之地"] = {
289513,
289514,
358464,
358465,
369117,
369118,
},
["岩浆炸弹"] = {
289516,
289517,
289518,
358482,
358484,
358486,
358488,
369538,
370780,
370803,
370806,
370807,
372926,
373438,
376259,
388601,
389104,
458651,
458657,
458659,
},
["耀辉之光"] = {
289522,
289523,
289590,
},
["耀辉之灿"] = {
289524,
},
["永冻之寒"] = {
289525,
289526,
},
["8.1 Warfront - World Boss - Bonus Roll"] = {
289527,
289529,
},
["8.1 Warfront - World Boss - Bonus Roll Prompt"] = {
289528,
289530,
},
["普罗德摩尔音乐盒"] = {
289531,
289532,
},
["金牙自助早餐"] = {
289533,
289534,
290762,
},
["一碗闪光的河豚"] = {
289536,
291106,
291121,
291122,
},
["潜龙在渊"] = {
289542,
},
["接收"] = {
289549,
},
["冰川狂潮"] = {
289555,
},
["Interact  (Summon Rocket Ride WAT)"] = {
289557,
},
["简介开头"] = {
289558,
289559,
289561,
289562,
289564,
289565,
289566,
289608,
289609,
289610,
289611,
289612,
289613,
289614,
289615,
},
["简介结尾"] = {
289563,
},
["Interact  (Summon Forsaken War Charger WAT)"] = {
289569,
},
["还原工程"] = {
289571,
},
["转移精华"] = {
289573,
387943,
387982,
387997,
388029,
388198,
388202,
397431,
},
["Goblin Ping (DNT)"] = {
289579,
289582,
289583,
289584,
},
["Set Scale to Master's Scale"] = {
289580,
},
["为了国王！"] = {
289596,
290352,
418180,
418184,
},
["漩涡水渊"] = {
289600,
289617,
289618,
289619,
289621,
},
["重组的机械大猩猩"] = {
289604,
},
["重组的机械蜘蛛"] = {
289605,
},
["信天翁幼鸟"] = {
289606,
},
["紧急出口"] = {
289616,
1221540,
1222883,
1222887,
1271709,
1279785,
},
["赤红蝙蝠宝宝"] = {
289622,
},
["巨型收获"] = {
289624,
},
["Finish Airship Showdown (DNT)"] = {
289628,
},
["钴蓝渡鸦"] = {
289629,
},
["Stun Bot Victory Immunity"] = {
289630,
},
["[DNT] Drust Vessel FX"] = {
289631,
},
["Abandon Vehicle (DNT)"] = {
289632,
289634,
},
["紫晶深渊鳗鱼"] = {
289633,
},
["利刃突刺"] = {
289636,
},
["布鲁斯"] = {
289639,
},
["[DNT] Bar Fill Aura"] = {
289643,
},
["火花护盾"] = {
289644,
289648,
},
["Lurker Attack Controller"] = {
289646,
},
["低鸣猛击"] = {
289649,
289672,
},
["[DNT] Tree Grow 01"] = {
289651,
},
["[DNT] Deplete Energy Slow"] = {
289652,
},
["Boss Emerge Cutscene [DNT]"] = {
289653,
},
["8.1 Alliance Finale Cutscene [DNT]"] = {
289654,
},
["[DNT] Tree Die"] = {
289664,
},
["[DNT] Fill Energy Slow"] = {
289665,
},
["Power"] = {
289667,
289668,
289669,
289676,
289677,
289678,
289679,
289680,
289681,
289682,
289683,
289684,
289685,
289686,
289687,
343868,
344613,
344687,
344831,
344871,
344902,
345279,
345280,
346061,
346418,
346514,
347675,
347725,
347979,
},
["[DNT] Deplete Energy Fast"] = {
289688,
},
["[DNT] Tree Grow 02"] = {
289689,
},
["[DNT] Deplete Energy Wonky"] = {
289691,
},
["[DNT] Deplete Energy Wonky Cover"] = {
289692,
},
["[DNT] Fill Energy Wonky"] = {
289693,
},
["[DNT] - Flavor Spell 1"] = {
289694,
},
["[DNT] - Flavor Spell 2"] = {
289695,
},
["电能打击"] = {
289696,
289705,
},
["[DNT] - Flavor Spell 3"] = {
289697,
},
["[DNT] - Flavor Spell 4"] = {
289698,
},
["电能增幅"] = {
289699,
},
["[DNT] - Flavor Spell 6"] = {
289701,
305197,
305198,
},
["[DNT] - Flavor Spell 7"] = {
289702,
},
["[DNT] - Flavor Spell 8"] = {
289703,
},
["[DNT] - Flavor Spell 9"] = {
289704,
303146,
303147,
303148,
303149,
303150,
},
["Interact  (Summon Sky Screamer WAT)"] = {
289706,
},
["[DNT] - Flavor Spell 11"] = {
289708,
},
["[DNT] - Flavor Spell 12"] = {
289709,
},
["[DNT] - Flavor Spell 13"] = {
289710,
},
["[DNT] - Flavor Spell 14"] = {
289711,
},
["[DNT] - Flavor Spell 15"] = {
289712,
},
["[DNT] - Flavor Spell 16"] = {
289713,
},
["[DNT] - Flavor Spell 17"] = {
289714,
},
["[DNT] - Flavor Spell 18"] = {
289715,
},
["[DNT] - Flavor Spell 19"] = {
289716,
},
["[DNT] - Flavor Spell 20"] = {
289717,
289904,
},
["[DNT] Tree Grow/Die"] = {
289719,
},
["[DNT] Deplete All Energy"] = {
289723,
},
["地精降落伞"] = {
289724,
},
["Jump Charge Point 1"] = {
289726,
289729,
},
["卡格瓦的召唤"] = {
289730,
289733,
},
["Cosmetic Effects - Clever Kumali"] = {
289731,
289734,
},
["Jump Charge Point 3"] = {
289732,
},
["Clever Kumali Spawn (DNT)"] = {
289735,
},
["布罗德塞的鼓舞"] = {
289736,
289770,
289775,
},
["防御力场生成器"] = {
289737,
},
["Crawler Mine: Leaving Area Warning"] = {
289740,
289769,
289787,
},
["防御力场"] = {
289742,
357738,
},
["[DNT] Ulfar 01"] = {
289746,
},
["光牢"] = {
289747,
},
["[DNT] Ulfar 02"] = {
289765,
},
["[DNT] Ulfar 03"] = {
289766,
},
["[DNT] Ulfar 04"] = {
289767,
},
["充能之爪"] = {
289768,
289771,
466296,
466298,
},
["苦工存活"] = {
289773,
},
["灼热月光"] = {
289774,
},
["金色光辉"] = {
289776,
},
["氮气助推器"] = {
289777,
},
["防御能量力场"] = {
289778,
},
["Tree Regrowth Phase Two"] = {
289781,
},
["Tree Regrowth Phase Three"] = {
289782,
},
["Blight the Forest Phase One"] = {
289786,
},
["Blight the Forest Phase Two"] = {
289788,
},
["Zuldazar Reuse Spell 01"] = {
289789,
},
["Blight the Forest Phase Three"] = {
289790,
},
["Zuldazar Reuse Spell 02"] = {
289791,
},
["Zuldazar Reuse Spell 03"] = {
289792,
},
["Zuldazar Reuse Spell 04"] = {
289793,
},
["Zuldazar Reuse Spell 05"] = {
289794,
},
["Zuldazar Reuse Spell 06"] = {
289795,
},
["Zuldazar Reuse Spell 07"] = {
289796,
},
["Zuldazar Reuse Spell 08"] = {
289798,
},
["Zuldazar Reuse Spell 09"] = {
289799,
},
["Zuldazar Reuse Spell 10"] = {
289800,
},
["Zuldazar Reuse Spell 11"] = {
289801,
},
["Zuldazar Reuse Spell 12"] = {
289802,
},
["Zuldazar Reuse Spell 13"] = {
289803,
},
["Zuldazar Reuse Spell 14"] = {
289804,
},
["Zuldazar Reuse Spell 15"] = {
289805,
},
["Zuldazar Reuse Spell 16"] = {
289806,
},
["Zuldazar Reuse Spell 17"] = {
289807,
},
["Zuldazar Reuse Spell 18"] = {
289808,
},
["Zuldazar Reuse Spell 19"] = {
289810,
},
["制造机械蜘蛛"] = {
289815,
},
["制造机械猩猩"] = {
289816,
},
["护盾协议"] = {
289817,
},
["格洛恩跑动"] = {
289819,
},
["弦月打击"] = {
289822,
},
["月夜之怒"] = {
289823,
},
["阻挡死亡"] = {
289834,
},
["拔除利矛"] = {
289836,
},
["玛拉丝·夜影"] = {
289842,
},
["急速射击！"] = {
289845,
},
["灵体行走"] = {
289849,
},
["Crawler Mine Mission Area"] = {
289851,
},
["火焰陷阱烈焰"] = {
289854,
289856,
289857,
},
["准备行动"] = {
289859,
},
["日月之蚀"] = {
289862,
289865,
289868,
289871,
1239669,
},
["Achievement: One Shot, One Kill"] = {
289863,
289873,
},
["闪光风暴"] = {
289864,
289867,
},
["战法精通"] = {
289869,
},
["黄金闪电链"] = {
289870,
},
["精妙战术"] = {
289872,
},
["凋零轰炸者"] = {
289887,
},
["掷刃车"] = {
289888,
},
["死亡万象"] = {
289890,
289892,
},
["[DNT] Thornspeaker Channel"] = {
289899,
},
["Wind Up Periodic (Do Not Translate)"] = {
289900,
},
["[DNT] Credit - Buzzbox Destroyed"] = {
289901,
},
["传送门抵达"] = {
289907,
453728,
},
["8.2 Nazjatar - PVP"] = {
289908,
},
["传送门离开"] = {
289909,
453730,
},
["[DNT] Death Countdown"] = {
289919,
},
["Leave Warfront [DNT]"] = {
289921,
},
["Enter Tol Dagor"] = {
289923,
},
["Gigavolt Charge Tank Cover (DNT)"] = {
289930,
},
["Gigavolt Charge Tank Secondary Cover (DNT)"] = {
289934,
},
["Gigavolt Charge Raid Cover (DNT)"] = {
289935,
},
["Cancel Battling Sira Moonwarden [DNT]"] = {
289939,
},
["寒晶之尘"] = {
289940,
472146,
1292553,
1298109,
},
["Player Test"] = {
289942,
},
["Ballista Barrel Safety Check"] = {
289949,
289950,
},
["[DNT] Kill Credit: Anduin's Wrath"] = {
289955,
},
["[DNT] Kill Credit: Dawnsailor"] = {
289956,
},
["[DNT] Kill Credit: Tiffin's Melody"] = {
289957,
},
["[DNT] Kill Credit: The Lionheart"] = {
289958,
},
["[DNT] Abandon"] = {
289962,
397481,
416282,
417206,
420651,
435444,
473058,
1265095,
},
["潮汐元素之光"] = {
289966,
},
["传送到平台"] = {
289977,
},
["[DNT] Teleport to Stormwind Harbor"] = {
289979,
289990,
},
["充能旋风"] = {
289980,
289981,
289983,
289988,
289989,
},
["十地饮剂"] = {
289982,
},
["传送到灵魂世界"] = {
289992,
},
["理智 - 每秒损失"] = {
289995,
},
["不稳定的鳞茎"] = {
289997,
289999,
290004,
290012,
290013,
},
["战斗法则"] = {
290008,
290009,
290010,
},
["不稳定的鳞茎燃烧"] = {
290016,
290017,
},
["不安"] = {
290019,
},
["Resolved"] = {
290020,
},
["女王法令：反冲"] = {
290026,
290027,
},
["原始附魔"] = {
290028,
},
["薄暮之粉"] = {
290031,
},
["狂热赞美诗"] = {
290032,
},
["激励嘶吼"] = {
290033,
},
["菲兹兰克航班取消"] = {
290034,
},
["诺莫瑞根最强王者"] = {
290039,
},
["奥术全局"] = {
290040,
},
["利矛横扫"] = {
290045,
393426,
},
["赞达拉万古长存！"] = {
290047,
},
["召唤棱彩镜像"] = {
290050,
},
["[DNT] Summon Glaive Thrower"] = {
290054,
},
["[DNT] Despawn Glaive Thrower"] = {
290055,
},
["[DNT] Ballista Bolt"] = {
290059,
},
["End All Scenes"] = {
290065,
},
["填饱肚子"] = {
290068,
},
["恐惧变形"] = {
290072,
290074,
},
["Cosmetic Spell [Do Not Translate]"] = {
290073,
290191,
290562,
290563,
290653,
290844,
290849,
290850,
290851,
290856,
},
["冰山撞击"] = {
290075,
},
["Close Door"] = {
290076,
},
["Move to Zul'jan (DNT)"] = {
290086,
},
["碎裂冰霜"] = {
290087,
290166,
},
["圣光封锁"] = {
290093,
290096,
290100,
290101,
290102,
290103,
290107,
},
["列举法术"] = {
290094,
},
["飞行魔典"] = {
290095,
1259827,
1259833,
1303812,
},
["防御激光"] = {
290104,
},
["净化核心"] = {
290113,
},
["Eject Passenger 4"] = {
290116,
},
["生命汲取"] = {
290118,
},
["摘取宝石"] = {
290119,
},
["Ub3r构造体"] = {
290121,
},
["Summon Mount (DNT)"] = {
290122,
},
["敲响战鼓"] = {
290123,
},
["配方：卡兹格里安锻工锤"] = {
290124,
},
["Cancel Explosives Pack"] = {
290127,
},
["希尔维安神游者"] = {
290132,
},
["狡狐魔使"] = {
290133,
},
["霍格鲁斯，鸿运亥客"] = {
290134,
},
["Boss Emote Passed Points 0 @ Zone [DNT]"] = {
290137,
},
["部落之力烟花"] = {
290151,
},
["狮王之傲烟花"] = {
290152,
300368,
307956,
},
["放弃任务（没有传送）"] = {
290153,
},
["虚灵幻变者"] = {
290154,
290215,
},
["取消载具光环+没有传送"] = {
290155,
},
["射击区域"] = {
290162,
},
["船只消灭进度"] = {
290168,
290171,
},
["[DNT]召唤角鹰兽 "] = {
290170,
},
["训练假人-暗夜精灵面具"] = {
290181,
},
["训练假人-男性巨魔面具"] = {
290182,
},
["Mindwarper Control Visual"] = {
290184,
},
["肉弹行走"] = {
290185,
},
["Cosmetic - UseStanding Breakable"] = {
290188,
},
["Play RTC: [TDF] Tyrande's Ascension Credit"] = {
290194,
},
["Play RTC: [TDF] Tyrande's Ascension"] = {
290195,
},
["[DNT] Ready Rifle"] = {
290196,
},
["[DNT] Work w/ Wrench"] = {
290197,
},
["周期性欢呼"] = {
290198,
290199,
},
["取消吞噬根须"] = {
290200,
},
["俘获之魂"] = {
290207,
290208,
290214,
290219,
},
["异彩纷呈"] = {
290213,
},
["尖塔的赐福"] = {
290216,
},
["尖塔的强效赐福"] = {
290217,
},
["变身"] = {
290218,
290886,
290908,
290911,
290918,
290921,
290924,
290927,
290930,
290933,
290936,
290939,
290942,
290945,
290948,
290951,
290954,
290958,
290961,
290964,
290967,
290970,
290976,
290979,
290982,
290985,
290988,
290991,
290994,
290997,
291000,
291003,
291006,
291009,
291012,
291015,
291018,
291021,
291024,
291027,
291030,
291033,
291036,
291039,
291042,
291045,
291048,
291051,
291054,
291057,
291631,
291632,
291633,
291634,
291635,
291636,
291637,
291638,
291639,
291640,
291642,
291643,
291644,
291645,
291646,
291647,
291648,
291649,
291650,
291651,
291652,
291653,
291654,
291655,
291656,
291657,
291658,
291659,
291661,
291662,
291663,
291664,
291665,
291666,
291667,
291668,
291669,
291670,
291671,
291672,
291673,
291674,
291675,
291676,
291677,
291678,
291679,
1237987,
1237988,
},
["尖塔的极效赐福"] = {
290220,
},
["Escape from Tol Dagor"] = {
290221,
},
["Azerite Flare Quest Complete"] = {
290222,
},
["已消毒的凋零手榴弹"] = {
290225,
},
["旋转吧！"] = {
290226,
290251,
290262,
290265,
},
["战争前线：黑海岸之战"] = {
290228,
290253,
},
["造币冲压"] = {
290234,
290235,
},
["大工匠的精准"] = {
290240,
},
["鎏金之途"] = {
290243,
290244,
},
["海洋之光"] = {
290249,
},
["先祖恩赐"] = {
290254,
290641,
},
["机甲驾驶员"] = {
290255,
290256,
},
["损坏的逃生包"] = {
290259,
},
["未引爆的军火"] = {
290260,
},
["拿着头盔"] = {
290261,
359486,
},
["Demon Blades and other AI Passives"] = {
290271,
},
["最大能量值"] = {
290275,
},
["上层精灵的信物"] = {
290279,
290280,
290283,
},
["Cheering Orcs Retreat (DNT)"] = {
290298,
},
["Horde Cheerers (DNT)"] = {
290299,
},
["[DNT] Vignette Area Triggers"] = {
290301,
290302,
290303,
290304,
290305,
290307,
290310,
290311,
290312,
290313,
290314,
290315,
290316,
290317,
290318,
290319,
290320,
290321,
290860,
290861,
},
["Dispersion Cosmetic"] = {
290325,
},
["奇迹之翼2.0版"] = {
290328,
},
["撬下宝石"] = {
290333,
},
["丰裕王冠"] = {
290334,
},
["胜利的滋味"] = {
290337,
290340,
292137,
},
["Wear Winter Veil Hat, Red, Citizens Brigade [DNT]"] = {
290344,
},
["Trial Camera Scene"] = {
290348,
294056,
},
["Mekkatorque Army (DNT)"] = {
290350,
},
["幽界碎裂"] = {
290360,
},
["萦雾碎裂"] = {
290361,
},
["坚定指挥官的纪念品"] = {
290362,
},
["Spark Bot Ride Blocker"] = {
290363,
},
["薄暮琥珀"] = {
290364,
290397,
},
["辉煌蓝宝石"] = {
290365,
},
["指挥官的寒风"] = {
290366,
},
["活力翡翠"] = {
290367,
},
["Love Heart [DNT]"] = {
290368,
},
["饱腹钻石"] = {
290370,
},
["星辰黄晶"] = {
290371,
},
["闪电红玉"] = {
290372,
},
["反魔法液体"] = {
290374,
},
["[DNT]  Test Aura"] = {
290375,
},
["繁花祝福"] = {
290376,
},
["鲁莽狂怒"] = {
290377,
365187,
369806,
369807,
370094,
},
["生命之岩"] = {
290378,
},
["传送至联盟追猎者"] = {
290398,
},
["减速效果"] = {
290409,
},
["Teleport to Transport"] = {
290419,
},
["AzerMEK Prototype Powerful Spell Ready to Use [DNT]"] = {
290436,
},
["Zekhan Guardian Aura"] = {
290440,
},
["Remove Powerful Spell Ready to Use [DNT]"] = {
290442,
},
["Dryad Powerful Spell Ready to Use [DNT]"] = {
290444,
},
["寒冰之墙"] = {
290445,
290446,
},
["传送到远眺台地"] = {
290452,
},
["Praise the Sunflower Tracker"] = {
290453,
},
["Keeper of the Grove Powerful Spell Ready to Use [DNT]"] = {
290454,
},
["Slurp Marker Buff [DNT]"] = {
290456,
290457,
290458,
},
["Abomination Powerful Spell Ready to Use [DNT]"] = {
290459,
},
["战斗机器人冠军"] = {
290460,
},
["充能步伐"] = {
290463,
401477,
},
["战斗机器人干扰器"] = {
290465,
},
["舒哈鲁的传承"] = {
290470,
291621,
},
["伯拉勒斯血肠"] = {
290471,
290472,
290473,
},
["Block Modifier"] = {
290475,
},
["Azerite Flare Quest Abandon"] = {
290481,
},
["Azerite Flare Quest Inactive"] = {
290482,
},
["迷魅茶具"] = {
290483,
290790,
291140,
291141,
},
["守护者之手"] = {
290492,
315924,
},
["Ancient Shrine Summon Trigger"] = {
290499,
},
["古代祭坛召唤"] = {
290503,
},
["传送到轰炸机中"] = {
290509,
},
["摧毁屏障"] = {
290510,
},
["Targeting Aura"] = {
290511,
},
["最近被挑战过"] = {
290512,
},
["远古力量微粒"] = {
290513,
290516,
290517,
290518,
},
["Flag Quest - Battletorn Blue"] = {
290520,
},
["电击5000型"] = {
290524,
290525,
290529,
290560,
290592,
290628,
296296,
},
["[DNT] Summoning"] = {
290559,
},
["Death Knight AI Passives"] = {
290561,
},
["[DNT] Soggoth Aggro Whisper"] = {
290569,
},
["遗失的零件"] = {
290576,
},
["邦桑迪的匕首"] = {
290578,
},
["锁定最近的目标"] = {
290585,
290589,
1217657,
},
["动燃爆裂枪"] = {
290587,
290642,
290643,
290651,
293083,
300892,
},
["武器4"] = {
290588,
290611,
290612,
290638,
},
["Kneel + Use"] = {
290590,
},
["机器人复变充能器"] = {
290594,
290600,
291809,
298667,
},
["Transmorphed"] = {
290597,
290598,
290883,
290884,
290906,
290907,
290909,
290910,
290916,
290917,
290919,
290920,
290922,
290923,
290925,
290926,
290928,
290929,
290931,
290932,
290934,
290935,
290937,
290938,
290940,
290941,
290943,
290944,
290946,
290947,
290949,
290950,
290952,
290953,
290956,
290957,
290959,
290960,
290962,
290963,
290965,
290966,
290968,
290969,
290974,
290975,
290977,
290978,
290980,
290981,
290983,
290984,
290986,
290987,
290989,
290990,
290992,
290993,
290995,
290996,
290998,
290999,
291001,
291002,
291004,
291005,
291007,
291008,
291010,
291011,
291013,
291014,
291016,
291017,
291019,
291020,
291022,
291023,
291025,
291026,
291028,
291029,
291031,
291032,
291034,
291035,
291037,
291038,
291040,
291041,
291043,
291044,
291046,
291047,
291049,
291050,
291052,
291053,
291055,
291056,
291680,
291681,
291682,
291683,
291684,
291685,
291686,
291687,
291688,
291689,
291690,
291691,
291692,
291693,
291694,
291695,
291696,
291697,
291698,
291699,
291700,
291701,
291702,
291703,
291704,
291705,
291706,
291707,
291708,
291709,
291710,
291711,
291712,
291713,
291714,
291715,
291716,
291717,
291718,
291719,
291720,
291721,
291722,
291723,
291724,
291725,
291726,
291727,
291728,
291729,
291730,
291731,
291732,
291733,
291734,
291735,
291736,
291737,
291738,
291739,
291740,
291741,
291742,
291743,
291744,
291745,
291746,
291747,
291748,
291749,
291750,
291751,
291752,
291753,
291754,
291755,
291756,
291757,
291758,
291759,
291760,
291762,
291763,
291764,
291765,
291766,
291767,
291772,
291773,
291774,
291775,
291776,
291777,
291778,
},
["[DNT] Quest Highlight"] = {
290607,
292026,
},
["十字军恐角龙"] = {
290608,
},
["Teleport [DNT]"] = {
290613,
290614,
290615,
290616,
304999,
305419,
325122,
332558,
332600,
332601,
333648,
336970,
337935,
342355,
343568,
343571,
372850,
372854,
389613,
397458,
397556,
397557,
397558,
397562,
397563,
397564,
400994,
400996,
401459,
404371,
407303,
414939,
423055,
428072,
428074,
435586,
439845,
440318,
440321,
447211,
448076,
451540,
456609,
461614,
472702,
474304,
1217890,
1217892,
1217893,
1217894,
1217898,
1217899,
1217900,
1217901,
1226778,
1230322,
1231183,
1231185,
1231186,
1243859,
1256910,
1257854,
1269488,
1280218,
},
["大师版龟壳游戏"] = {
290618,
},
["[DNT] Highlight Me"] = {
290619,
292025,
453948,
},
["漂浮的心"] = {
290620,
333622,
382291,
},
["Clean Up"] = {
290622,
290708,
344667,
},
["石头牢笼"] = {
290623,
353983,
1304171,
},
["死疽瘫痪"] = {
290624,
308511,
},
["蠕行腐朽"] = {
290625,
},
["衰弱之嚎"] = {
290626,
},
["艾泽里特焰火发射器"] = {
290627,
291134,
},
["Storm"] = {
290629,
},
["Earth"] = {
290630,
},
["Fire"] = {
290631,
},
["Choose Weapon (DNT)"] = {
290632,
},
["收到剑"] = {
290633,
292237,
},
["集结战旗"] = {
290636,
291080,
291082,
291083,
291087,
291098,
291101,
291138,
291139,
},
["Shadow FX"] = {
290639,
},
["Trigger Player Mirroring"] = {
290647,
},
["黑暗学识"] = {
290648,
},
["Spawn Jaina Iceberg Client Trigger"] = {
290649,
},
["Mirror Player Appearance"] = {
290652,
},
["Validated Completion Conversation"] = {
290659,
},
["散开的零件"] = {
290661,
},
["通往祖达萨的传送门"] = {
290662,
290669,
429298,
464560,
1230162,
1230163,
},
["奥格瑞玛：通往祖达萨的部落传送门"] = {
290670,
},
["Cosmetic - Painting Strider"] = {
290672,
},
["Transition Visual 1"] = {
290681,
},
["Ship Knockdown"] = {
290682,
},
["开启危急机制"] = {
290683,
},
["碟中碟胜利"] = {
290687,
},
["金色光芒"] = {
290688,
455486,
},
["Sheep Mod Scale (DNT)"] = {
290689,
},
["Control Stalker Trigger"] = {
290690,
290691,
},
["Channel Gold Visual"] = {
290696,
},
["金色的海萤"] = {
290697,
290703,
290707,
},
["传送到奥迪尔"] = {
290698,
290842,
},
["Unmasking the False Boss Accept"] = {
290702,
},
["Despawn Mechs"] = {
290706,
},
["召唤机甲"] = {
290709,
},
["地精“心灵强化器”"] = {
290711,
},
["Maintain Mech Aura 2"] = {
290712,
},
["Maintain Mech Aura 3"] = {
290714,
},
["Ghost Visual Spawn Spell"] = {
290717,
355045,
1257709,
1257772,
1262575,
},
["R-21/X型空中单位"] = {
290718,
},
["艾泽里特订婚戒指"] = {
290719,
},
["雷霆之嚎"] = {
290720,
},
["翠绿翔龙"] = {
290721,
},
["出芽的海萤"] = {
290727,
290748,
290750,
},
["耀眼的海萤"] = {
290728,
290746,
290751,
},
["收到法杖"] = {
290729,
292698,
},
["No Abilities (DNT)"] = {
290734,
},
["[DNT] Summon Baine"] = {
290735,
327521,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual, no movement)"] = {
290736,
},
["艾泽里特光芒"] = {
290745,
},
["草药光芒"] = {
290747,
},
["肿胀的海萤"] = {
290752,
290753,
294199,
294200,
},
["Set Up Fight (DNT)"] = {
290756,
},
["食人魔攻击"] = {
290757,
},
["Summon Orc (DNT)"] = {
290758,
290759,
},
["Cosmetic - Player Wear Radar Dish Helm"] = {
290760,
},
["Kill Credit - Goblin Mind Enhancer"] = {
290761,
},
["召唤机甲2"] = {
290765,
},
["召唤机甲3"] = {
290766,
},
["Despawn Mechs 2"] = {
290767,
},
["[DNT] Vignette Intro"] = {
290769,
},
["战斗模式"] = {
290772,
},
["旅行模式"] = {
290775,
},
["Sword Abilities (DNT)"] = {
290780,
},
["Cosmetic - Holo Image"] = {
290781,
},
["重置兽人战斗"] = {
290782,
},
["已救赎"] = {
290792,
},
["Quest Credit: Meet Magni in Nazmir"] = {
290795,
},
["AI Cast Quest Credit: Meet Magni in Nazmir"] = {
290796,
},
["Tutorial - Camera (DNT)"] = {
290798,
290800,
},
["Tutorial - Player Controls (DNT)"] = {
290799,
},
["King Rastakhan P2 -> P3 Conversation [DO NOT TRANSLATE]"] = {
290801,
},
["Tutorial - Objects  (DNT)"] = {
290803,
},
["Tutorial - Turn In Quest  (DNT)"] = {
290804,
},
["Tutorial - Minimap (DNT)"] = {
290805,
},
["Tutorial - Select an Enemy (DNT)"] = {
290806,
},
["Tutorial - Attack an Enemy (DNT)"] = {
290807,
},
["Harbor Ship"] = {
290810,
},
["Hidden Timer Cast [DO NOT TRANSLATE]"] = {
290811,
},
["Harbor Ship Arrive"] = {
290812,
},
["杂音错乱"] = {
290815,
},
["Trigger Event"] = {
290816,
468875,
},
["进入宝库"] = {
290821,
296883,
400675,
400689,
},
["Construction - Gears Visual - Drill Rig"] = {
290823,
},
["建造窗口：烈焰炮塔1"] = {
290824,
},
["Teleport to Anglepoint Finale Loc"] = {
290826,
},
["世界状态"] = {
290830,
300757,
300935,
},
["Near Boat"] = {
290836,
},
["On Accept Conversation"] = {
290837,
},
["AI Cast: Teleport to Uldir"] = {
290840,
},
["捐献货币（100）- 烈焰炮塔1"] = {
290846,
},
["King Rastakhan P3 -> P4 Conversation [DO NOT TRANSLATE]"] = {
290852,
},
["制造加热的矿石"] = {
290855,
},
["Update Phases / Zone Auras - Demon Creator - Long Range"] = {
290859,
398698,
},
["结构图：Ub3r扳手"] = {
290863,
},
["Dust Puff Aura (DNT)"] = {
290868,
},
["打造铁砧"] = {
290870,
},
["金属成形"] = {
290874,
291238,
291248,
291251,
},
["Troll Canoe"] = {
290876,
},
["使用1个备用零件<10"] = {
290877,
},
["冰缚逃脱"] = {
290878,
},
["Spark Bot Complete (DNT)"] = {
290882,
},
["能量较低"] = {
290888,
},
["审判席"] = {
290891,
},
["使用10个备用零件（生成）"] = {
290893,
},
["使用10个备用零件（补给）"] = {
290894,
},
["切开"] = {
290896,
296625,
296646,
296647,
296663,
326449,
},
["捆绑恐龙"] = {
290897,
},
["大海之力"] = {
290898,
291107,
291108,
297063,
297064,
297065,
297066,
},
["光芒已删除"] = {
290899,
},
["注意！"] = {
290901,
290904,
},
["调试-向右看"] = {
290903,
},
["Summon Jenkins (DNT)"] = {
290912,
290913,
},
["重置詹金斯战斗"] = {
290914,
},
["Summon Wall Collision"] = {
291059,
291219,
},
["死神之蚀"] = {
291060,
291061,
},
["召唤微型机器人已删除"] = {
291063,
},
["机械覆盖"] = {
291065,
291180,
},
["Spirit Event Sender Aura"] = {
291069,
},
["Spirit Event - Kodo"] = {
291070,
},
["Spirit Event - Swoop"] = {
291071,
},
["Spirit Event - Plainstrider"] = {
291072,
},
["Spirit Event - Gazelle"] = {
291073,
},
["[DNT] Dial Visual"] = {
291079,
},
["[DNT] Button Visual"] = {
291081,
},
["血色炼金石"] = {
291084,
},
["灌魔炼金石"] = {
291085,
},
["纹饰炼金石"] = {
291086,
},
["[DNT] Solving"] = {
291088,
},
["灌魔合成眼镜"] = {
291089,
},
["纹饰合成眼镜"] = {
291090,
},
["灌魔转齿护目镜"] = {
291091,
},
["纹饰转齿护目镜"] = {
291092,
},
["灌魔生化眼镜"] = {
291093,
},
["纹饰生化眼镜"] = {
291094,
},
["灌魔正交偏光镜"] = {
291095,
},
["纹饰正交偏光镜"] = {
291096,
},
["[DNT] Cancel Vehicle"] = {
291097,
422607,
1225020,
},
["控制魔暴龙"] = {
291124,
},
["Play Cinematic"] = {
291125,
},
["\"Necessity is the MOTHER\" On Abandon"] = {
291131,
},
["_JKL - Pogo test - 1. Cover"] = {
291136,
},
["_JKL - Pogo test - 2. Launch"] = {
291137,
},
["召唤捣蛋鬼已删除"] = {
291149,
},
["播放音乐"] = {
291152,
291157,
291158,
291159,
291160,
291161,
},
["状态升级器v2型"] = {
291155,
},
["_JKL - Pogo test - 3. Counter"] = {
291171,
},
["Spawn Loot Rush Pile"] = {
291172,
291173,
291174,
291467,
291471,
},
["为充能型扳手机器人充能"] = {
291178,
},
["已装备扳手"] = {
291179,
303142,
473144,
},
["准备钻探"] = {
291181,
},
["召唤双钻头机器人已删除"] = {
291182,
},
["Turn In Circle - UNUSED"] = {
291186,
},
["Scrapper Zap Visual"] = {
291187,
},
["拆解机放电"] = {
291188,
291190,
292481,
},
["召唤锈蚀螺栓车床工"] = {
291189,
},
["Spare Parts (Visual)"] = {
291191,
},
["检查机器人"] = {
291192,
},
["扭动动作"] = {
291194,
},
["创造3个备用零件"] = {
291195,
},
["用电力充能"] = {
291196,
},
["建造窗口：充能站1"] = {
291197,
},
["8.1.5 Magni - Open Sesame"] = {
291199,
},
["Cosmetic - Raven with Scroll"] = {
291201,
},
["蟹蟹先生"] = {
291203,
},
["消灭机械狼"] = {
291204,
291205,
},
["8.1.5 Magni - Activate Consoles"] = {
291206,
},
["激活界门控制台"] = {
291209,
},
["咖啡脉冲器"] = {
291210,
},
["\"One-Way Ticket to the Heart\" On Abandon"] = {
291211,
},
["捐献备用零件（250）-充能站1"] = {
291213,
},
["喙喙"] = {
291214,
},
["跳跳蛙"] = {
291215,
},
["捐献能量电池（1）-充能站1"] = {
291216,
},
["Kill Credit: Power/West Console Activated"] = {
291218,
},
["Kill Credit: Targeting/East Console Activated"] = {
291220,
},
["艾泽里特调配茶"] = {
291221,
},
["阿鳞"] = {
291223,
},
["彩虹"] = {
291224,
1280007,
1280077,
1280149,
},
["temp"] = {
291225,
},
["安全屋"] = {
291226,
},
["狂野奥术轰炸"] = {
291228,
291229,
},
["取消灵魂世界"] = {
291232,
},
["为能量电池充能"] = {
291234,
294527,
},
["\"One-Way Ticket to the Heart\" Wrap Up"] = {
291235,
292384,
292386,
},
["“心路单程票”圆满完成，旧密室"] = {
291236,
},
["Titanic Forging - Channel Cosmetic"] = {
291240,
},
["Titanic Forging - Bunny Channeler - Periodic Missile Trigger"] = {
291241,
291243,
},
["Trigger Event: Quest \"Tooling Around Vol'dun\""] = {
291242,
},
["格里兹克装扮"] = {
291244,
},
["召唤穴居人"] = {
291245,
291473,
},
["强迫施放：自己和召唤1"] = {
291246,
},
["报废"] = {
291254,
1254825,
},
["召唤穴居人首领"] = {
291255,
},
["Trogg Caster Passive Visual"] = {
291264,
},
["加热的金属 - 熔解"] = {
291265,
},
["制造加热的金属"] = {
291266,
},
["跟随领袖"] = {
291269,
},
["卡兹格里安铁砧——溶解"] = {
291270,
},
["骸骨软泥效果"] = {
291271,
},
["激活控制台"] = {
291272,
444901,
1231394,
},
["召唤探险队旋翼机"] = {
291274,
},
["遭虫害的蔬菜"] = {
291275,
},
["遭虫害的魔古南瓜"] = {
291277,
},
["Summon NPC"] = {
291279,
294053,
299503,
299897,
300115,
334461,
},
["猎人阿卡纳"] = {
291281,
294052,
},
["制造铁砧"] = {
291282,
},
["Test Summon Tank"] = {
291283,
},
["Test Summon DPS"] = {
291284,
291285,
291287,
},
["Test Summon Healer"] = {
291286,
},
["降服"] = {
291289,
339408,
339843,
},
["Oily Visual"] = {
291290,
429330,
},
["召唤液态金属"] = {
291292,
},
["加固"] = {
291293,
303952,
409463,
410951,
},
["Code Breaker"] = {
291294,
},
["受保护的心灵"] = {
291295,
},
["Clone Ormhun and Anvil - Therazane's Choice"] = {
291297,
},
["_JKL - Periodic Test - 1"] = {
291298,
},
["_JKL - Periodic Test - 2A"] = {
291299,
},
["_JKL - Periodic Test - 2B"] = {
291300,
},
["炽烈卤岩"] = {
291301,
},
["Therazane Capture Cosmetic"] = {
291302,
},
["Anvil and Ormhun Captured - Quest Complete"] = {
291303,
},
["珀色卤岩"] = {
291304,
},
["碧玉卤岩"] = {
291305,
},
["蔚蓝卤岩"] = {
291309,
},
["紫晶卤岩"] = {
291310,
},
["给予铁砧"] = {
291312,
},
["解救奥姆哈恩"] = {
291313,
},
["Free Ormhun - Give Anvil"] = {
291314,
},
["机甲部件"] = {
291315,
291333,
291379,
291393,
291997,
},
["疯狂：失神呢喃"] = {
291317,
},
["弹跳猛击"] = {
291327,
458080,
458086,
},
["离开幻象"] = {
291330,
291611,
295020,
295021,
295250,
299193,
315147,
470890,
1235231,
1277447,
},
["疯狂：怀疑"] = {
291337,
},
["Cosmetic - Falconer Aura"] = {
291340,
},
["疯狂：饮血者"] = {
291341,
},
["Cosmetic - Altar Aura"] = {
291346,
},
["Staff Abilities (DNT)"] = {
291347,
},
["Healer Abilities (DNT)"] = {
291352,
},
["Rogue Abilities (DNT)"] = {
291357,
},
["Stealth Rogue Abilities (DNT)"] = {
291358,
},
["移除潜行"] = {
291359,
},
["开采卤岩"] = {
291360,
},
["已被幻形"] = {
291362,
},
["灵魂行者的神圣法器"] = {
291371,
},
["澄澈光线"] = {
291374,
},
["建造窗口：钻机1"] = {
291375,
},
["捐献备用零件（25）-钻机1"] = {
291377,
},
["Warlords Timewalking Marker"] = {
291378,
295950,
},
["黑暗喷吐"] = {
291382,
1221186,
},
["[DNT] Boss Emote"] = {
291383,
},
["捐献能量电池（1）-钻机1"] = {
291385,
},
["Hunter Abilities (DNT)"] = {
291388,
},
["召唤达利乌斯"] = {
291389,
291390,
292331,
},
["黑暗喷涌"] = {
291394,
291400,
},
["拉动阿尔法型线缆"] = {
291395,
294916,
},
["为线束充能"] = {
291397,
291404,
291456,
291459,
292921,
292922,
294960,
294962,
304484,
304486,
304490,
304491,
311328,
},
["为线缆完全充能"] = {
291398,
},
["恐怖冲击"] = {
291406,
},
["[DNT] Cosmetic - Falconer Take Off"] = {
291407,
},
["恐怖冲击光环"] = {
291408,
},
["Dark/Eldritch Picker"] = {
291409,
},
["机甲树鸥"] = {
291410,
},
["机甲蜂鸥"] = {
291414,
},
["机甲雏鸥"] = {
291415,
291418,
},
["黑暗倾泻"] = {
291416,
},
["水手之韵"] = {
291417,
},
["By the Book - Abandon Spell"] = {
291419,
},
["召唤柯基"] = {
291424,
},
["召唤盛宴"] = {
291425,
},
["召唤小鸡"] = {
291426,
},
["召唤大黄蜂"] = {
291427,
},
["召唤乌龟"] = {
291429,
},
["召唤水母"] = {
291431,
},
["召唤蟾蜍"] = {
291432,
},
["连接阿尔法线缆"] = {
291433,
},
["暗影残余"] = {
291434,
},
["理智之池"] = {
291435,
293072,
},
["选择线索"] = {
291439,
},
["多面手"] = {
291442,
333910,
},
["同盟种族：赞达拉巨魔"] = {
291443,
},
["幸免于难"] = {
291444,
291445,
},
["取消为线缆充能"] = {
291446,
},
["为线缆充能火花"] = {
291448,
},
["探索挖掘"] = {
291454,
297332,
300938,
},
["为线缆飞弹充能"] = {
291455,
291457,
292923,
294982,
304485,
304487,
304492,
304493,
311329,
},
["拉动贝塔型线缆"] = {
291458,
},
["连接贝塔型线缆"] = {
291461,
},
["制造邪气鞍座"] = {
291466,
},
["Potion of Concealment (DNT)"] = {
291472,
},
["奥术燃烧"] = {
291474,
291475,
291476,
291477,
291479,
291480,
1222202,
},
["高招"] = {
291481,
},
["Gas Trap"] = {
291482,
},
["[DNT] Summon Zelling's Boat"] = {
291487,
},
["[DNT] Cancel Exclusion Aura"] = {
291488,
},
["[DNT] Exclusion Aura"] = {
291489,
432096,
},
["生锈的机械爬蛛"] = {
291492,
},
["Ping - Kill Constructed Object (With Visuals)"] = {
291494,
},
["_JKL - Rez Trigger测试"] = {
291495,
},
["Start RTC - Gnome Vault"] = {
291496,
296696,
},
["Death Event Manager"] = {
291497,
},
["Resurrect Sanity Energize"] = {
291498,
291499,
},
["[DNT] 撞击贝恩"] = {
291503,
},
["额外行动：释能"] = {
291505,
},
["[DNT] 召唤贝恩"] = {
291507,
},
["先祖的指引"] = {
291508,
305138,
305140,
},
["Cosmetic - Bonfire Aura"] = {
291509,
},
["鲜血珍珠"] = {
291510,
},
["Kill Credit - RTC Finished"] = {
291511,
},
["石掌"] = {
291513,
},
["任性的幽魂"] = {
291515,
},
["守护纯净圣母"] = {
291518,
},
["取消守护纯净圣母"] = {
291519,
},
["Blue"] = {
291522,
},
["[DNT] 准备阶段"] = {
291523,
},
["废铁陷阱"] = {
291524,
291552,
291554,
378041,
396650,
},
["Purple"] = {
291525,
},
["Green"] = {
291526,
},
["Yellow"] = {
291527,
},
["Orange"] = {
291528,
},
["Cosmetic - Wave Spawn"] = {
291529,
291539,
291612,
},
["汲取"] = {
291530,
293028,
294980,
302333,
319735,
322695,
324004,
329307,
},
["Exit"] = {
291531,
},
["庖曦"] = {
291533,
},
["休克"] = {
291534,
355683,
358168,
1240378,
},
["Remove Aura-Learn Special Recipes - The Beat Goes On (DNT)"] = {
291536,
},
["碧蓝觅风者"] = {
291537,
},
["破镣者海波鳐"] = {
291538,
},
["Client Scene - Intro - Fade In/Out"] = {
291541,
},
["Spirit Sky Visual"] = {
291542,
},
["放下书页"] = {
291543,
},
["Zone Aura - Leave the Book"] = {
291546,
},
["阳春之灵"] = {
291547,
},
["库尔提克宝宝"] = {
291548,
},
["珀炎钉刺者"] = {
291549,
},
["Add Key (DNT)"] = {
291550,
},
["加拉隆的子嗣"] = {
291553,
},
["活化琥珀"] = {
291556,
},
["风暴碎裂"] = {
291558,
},
["废铁陷阱爆炸"] = {
291559,
396658,
},
["贪婪的骄灵"] = {
291560,
},
["欢欢"] = {
291561,
},
["Cosmetic - Throw Flowers"] = {
291562,
},
["召唤被奴役的土元素"] = {
291563,
},
["穴霸装束"] = {
291564,
},
["跃入拆解机"] = {
291569,
},
["给保险箱上锁"] = {
291572,
},
["风暴破碎"] = {
291576,
},
["黄金爆炸"] = {
291578,
},
["龙虾人锁链"] = {
291581,
},
["Confronting Bwonsamdi"] = {
291583,
},
["无可束缚"] = {
291584,
},
["金子堆"] = {
291586,
434613,
434732,
434771,
434772,
434857,
434871,
437365,
437366,
447105,
451886,
452963,
452965,
452966,
452967,
452968,
452969,
452970,
452971,
457256,
457258,
457259,
1216297,
1227528,
1247249,
1282108,
},
["Inert Voodoo Mask Aura"] = {
291587,
},
["全息影像系统"] = {
291589,
},
["哈提重生"] = {
291590,
292689,
},
["机器人报废"] = {
291591,
},
["雷霆的羁绊"] = {
291592,
292690,
},
["魔化巫毒面具"] = {
291593,
},
["Ping Spirit"] = {
291594,
},
["删除纪念品"] = {
291595,
},
["500S-网源能量核心"] = {
291598,
},
["Client Scene - Dissolve Spell"] = {
291599,
},
["应急能量背包"] = {
291600,
},
["应急维修工具包"] = {
291601,
},
["Cosmetic Look Spell"] = {
291605,
},
["离开灵魂世界"] = {
291607,
},
["传送到雷霆崖"] = {
291609,
},
["净化纪念品"] = {
291610,
471034,
},
["发射升空！"] = {
291613,
},
["Client Scene - Blood Bolt 01"] = {
291614,
},
["[DNT] Credit - Report to Nathanos"] = {
291616,
},
["比兹莫的贵宾室"] = {
291617,
},
["[DNT] Credit - Don't Report to Nathanos"] = {
291618,
},
["再次活化"] = {
291620,
},
["大海的孩子"] = {
291622,
},
["鳗鱼群"] = {
291623,
291811,
291830,
291831,
},
["快速高效型"] = {
291625,
},
["Prototype Dummy Spell"] = {
291627,
},
["英勇无畏"] = {
291628,
291843,
},
["Client Scene - Intro - Teleport Player to Book Dungeon"] = {
291641,
},
["捐献货币(100)-回收设备"] = {
291761,
},
["晶塔防御"] = {
291768,
},
["建造窗口：关闭回收设备"] = {
291769,
},
["[DNT] Credit - Clue Found"] = {
291779,
},
["再次魔化巫毒面具"] = {
291781,
},
["被幻象控制"] = {
291782,
300686,
300689,
},
["Shift Phase Remove"] = {
291787,
292144,
},
["保险柜机钥匙"] = {
291788,
},
["锈栓留声机"] = {
291789,
},
["黑西装外套的纤维"] = {
291797,
},
["部落间谍"] = {
291798,
},
["贵宾室吐痰"] = {
291803,
},
["温弗雷德·布朗爵士"] = {
291804,
},
["暗影大师欧凡纳提"] = {
291805,
},
["格兰特·拉扎比"] = {
291806,
},
["Submit"] = {
291808,
},
["事件计时器"] = {
291810,
},
["机械（可被修理）"] = {
291834,
},
["召唤等离子球"] = {
291837,
},
["超奥能超纳米有机器材护盾"] = {
291838,
},
["离子校正"] = {
291839,
291845,
291856,
291865,
296243,
302377,
302378,
},
["[DNT] Ping Baine"] = {
291840,
291850,
291862,
291889,
292119,
},
["[DNT] Horn"] = {
291841,
},
["[DNT] Event - Spawn Zelling"] = {
291842,
},
["摆脱深渊缚心魔"] = {
291844,
},
["[DNT] Event - Set Sail"] = {
291846,
},
["Sha Battle Pet AoE Dummy"] = {
291847,
},
["[DNT] Set Sail"] = {
291848,
291849,
},
["撞开大门"] = {
291852,
},
["需要能量"] = {
291853,
},
["替换能量电池"] = {
291854,
300431,
},
["Solving the Mystery Accept"] = {
291857,
},
["[DNT] Create Letter"] = {
291858,
},
["[DNT] Holding Letter"] = {
291860,
1285063,
},
["丢出麦卡贡点心"] = {
291863,
},
["龙虾人采矿"] = {
291866,
},
["机械零食"] = {
291869,
},
["召唤工匠大师欧沃斯巴克"] = {
291870,
291871,
298181,
},
["废料压缩块"] = {
291872,
},
["校正飞行推进器"] = {
291873,
},
["空投"] = {
291874,
291880,
291916,
291918,
291922,
291930,
361595,
361596,
371090,
381677,
384380,
},
["召唤吉拉·交线"] = {
291876,
291877,
},
["脉冲爆炸"] = {
291878,
},
["召唤考古工程学家"] = {
291882,
291883,
291884,
291885,
291911,
291912,
291932,
291933,
291934,
292630,
},
["进入宝库Pt3"] = {
291886,
},
["向左开火"] = {
291887,
},
["[DNT] Create Key"] = {
291888,
},
["[DNT] Carry Derek"] = {
291890,
},
["Destroying"] = {
291891,
},
["Cosmetic: Point Mount Special"] = {
291892,
},
["By the Book - Story Event - Intro Scene Finale 01"] = {
291894,
},
["By the Book - Story Event - Intro Scene Finale 02"] = {
291895,
},
["By the Book - Story Event - Intro Scene Finale 03"] = {
291896,
},
["吸取理智"] = {
291897,
291898,
295957,
306358,
},
["Kill Credit: Find Dorian's Location"] = {
291899,
},
["[DNT] Kill Credit Delay"] = {
291900,
291901,
},
["[DNT] Rumor Conversation"] = {
291902,
},
["[DNT] Hold Crate"] = {
291903,
322437,
365260,
1216276,
1231826,
1254814,
},
["8.2 Junkyard Dungeon - Lieutenant Bot Comsetics"] = {
291904,
},
["向前开火"] = {
291905,
},
["向右开火"] = {
291906,
},
["By the Book - Story Event - Locked Door Tried"] = {
291913,
},
["By the Book - Story Event - Big Room Entered"] = {
291923,
},
["艾泽里特矿石"] = {
291924,
},
["戈德林的祝福"] = {
291927,
},
["巨力震击"] = {
291928,
291939,
292064,
292264,
292267,
},
["垃圾掩体"] = {
291931,
291937,
291940,
},
["Ouroboros Earth Dust Cloud Base"] = {
291935,
},
["Ouroboros Arcane Dust Cloud Base"] = {
291936,
},
["踪迹"] = {
291938,
},
["追寻"] = {
291942,
},
["再生！"] = {
291944,
},
["打开第一扇门"] = {
291945,
},
["喷射烈焰"] = {
291946,
291949,
1219086,
1219087,
},
["烤土豆"] = {
291947,
},
["绝望精魄"] = {
291948,
},
["怒气日增"] = {
291950,
},
["破坏方块"] = {
291951,
295497,
296095,
},
["销毁方块"] = {
291952,
296096,
},
["垃圾炸弹"] = {
291953,
419926,
419929,
419930,
419931,
},
["震岩装束"] = {
291956,
},
["传送到麦卡贡（安全）"] = {
291957,
},
["Rumblerocks Spinner Outfit"] = {
291958,
},
["Set Sail Credit"] = {
291960,
},
["EMP冲击"] = {
291961,
},
["RP Credit"] = {
291962,
291963,
},
["隐形科技"] = {
291964,
},
["By the Book - Story Event - Viscous Sludges Slain"] = {
291965,
},
["爆燃之跃"] = {
291967,
291972,
291973,
292020,
292022,
292031,
292035,
306001,
306004,
306010,
},
["刺耳独白"] = {
291974,
},
["富氧膜"] = {
291977,
},
["套上马鞍"] = {
291979,
291980,
291984,
291990,
},
["超级安全传送器：麦卡贡"] = {
291981,
291987,
},
["传送到麦卡贡（滑翔）"] = {
291983,
},
["超安全紧急滑翔伞"] = {
291985,
},
["传送到麦卡贡（山顶）"] = {
291986,
},
["[DNT] Rope Lead"] = {
291988,
},
["携带工具箱"] = {
291989,
},
["[DNT] Neigh, You Shall Not Touch"] = {
291991,
},
["The Prison of Ink - Dungeon Controller"] = {
291992,
},
["The Prison of Ink - Dungeon Controller - Rune 01 Activated"] = {
291993,
},
["The Prison of Ink - Dungeon Controller - Rune 02 Activated"] = {
291994,
},
["The Prison of Ink - Dungeon Controller - Rune 03 Activated"] = {
291995,
},
["The Prison of Ink - Dungeon Controller - Rune 04 Activated"] = {
291996,
},
["起点标记"] = {
291998,
},
["The Prison of Ink - Dungeon Controller - Spawn Red Slimes"] = {
292000,
},
["实际路径"] = {
292002,
},
["Kill Credit - Wrench Bot"] = {
292004,
292007,
},
["By the Book - Story Event - Skeleton Observed"] = {
292005,
},
["By the Book - Story Event - Ink Collected Progression"] = {
292006,
},
["By the Book - Story Event - Ink Collected"] = {
292008,
},
["By the Book - Story Event - Final Room Entered"] = {
292009,
},
["鲜血契约：染血"] = {
292012,
292013,
},
["Kill Credit: Fog Ward 02"] = {
292014,
},
["Client Scene - Intro - Hide Player"] = {
292016,
},
["幽魂消散"] = {
292019,
},
["疯狂：灌铅脚步"] = {
292021,
306579,
},
["[DNT] Ping Spectator"] = {
292023,
292024,
292036,
292037,
},
["By the Book - Story Event - Food Eaten"] = {
292028,
},
["表扬"] = {
292044,
337842,
},
["AOE Kill Credit: Flame Turrets"] = {
292045,
},
["已捐献烈焰炮塔"] = {
292046,
},
["吉尔尼斯的传承"] = {
292047,
313601,
},
["Play 8.1.5 IGC"] = {
292048,
},
["已捐献充能站"] = {
292049,
},
["已捐献钻机"] = {
292050,
},
["AOE Kill Credit: Charging Stations"] = {
292051,
},
["AOE Kill Credit: Drill Rigs"] = {
292052,
},
["召唤渣客技师宠物"] = {
292053,
},
["战士装备"] = {
292059,
},
["截油器\013\010"] = {
292061,
},
["Phase: Robot Pests"] = {
292062,
},
["Outpost"] = {
292067,
},
["伐木场"] = {
292068,
},
["熔炼师"] = {
292069,
},
["铁匠"] = {
292070,
},
["开始好友警察"] = {
292071,
},
["Injured Operative Credit"] = {
292073,
},
["孵化乌龟"] = {
292075,
},
["Cosmetic - Carry Body"] = {
292076,
},
["Grease Trap Ping"] = {
292077,
},
["废物机器人控制器"] = {
292078,
},
["滑油团"] = {
292085,
},
["Summon Creature 01 (DNT)"] = {
292086,
},
["Center Rune Bunny - Cosmetic 01"] = {
292087,
},
["Summon Creature 02 (DNT)"] = {
292088,
},
["Summon Creature 03 (DNT)"] = {
292089,
},
["Summon Creature 04 (DNT)"] = {
292090,
},
["Center Rune Bunny - Cosmetic 02"] = {
292092,
},
["Center Rune Bunny - Cosmetic 03"] = {
292093,
},
["Center Rune Bunny - Cosmetic 04"] = {
292094,
},
["Choose Your Class (DNT)"] = {
292097,
},
["Cosmetic - Holy Channel"] = {
292098,
},
["Unable to Choose (DNT)"] = {
292099,
},
["[DNT] Credit - Device Destroyed"] = {
292101,
},
["岗哨炉石"] = {
292103,
},
["屠猎者火炮"] = {
292104,
310444,
},
["亚瑟·贸风"] = {
292105,
},
["[DNT] See Meeting"] = {
292107,
296247,
},
["Collect Buff"] = {
292108,
},
["[DNT] Ping Spies"] = {
292110,
},
["传送：托加斯特"] = {
292112,
},
["来到"] = {
292113,
292580,
},
["微光宝箱"] = {
292114,
300337,
300344,
300345,
306850,
306851,
306852,
306853,
306854,
},
["Despawn Animkit"] = {
292118,
},
["无法左移"] = {
292122,
},
["无法右移"] = {
292123,
},
["探测到艾泽里特"] = {
292124,
},
["墨黑深渊"] = {
292127,
},
["Cosmetic - Sacred Flames"] = {
292129,
},
["生物体荧光"] = {
292133,
292426,
295260,
301968,
},
["辐光生物质"] = {
292138,
295412,
},
["Follow Shaw"] = {
292145,
},
["诺拉的复制"] = {
292147,
},
["Play Scene ZDB"] = {
292153,
},
["Class Bombastic Move (DNT)"] = {
292157,
292160,
292161,
292163,
292165,
292168,
},
["剧毒脊刺"] = {
292159,
292162,
292167,
298052,
455546,
},
["[DNT] Log Stalker Aura"] = {
292170,
292175,
292185,
},
["Turn In Circle Visual"] = {
292177,
354034,
355781,
359724,
378100,
408515,
431853,
473554,
1219337,
1257776,
1257779,
},
["眼刺"] = {
292181,
292191,
292192,
294932,
326640,
326643,
326664,
},
["Naga Ping"] = {
292184,
},
["疯狂：崩溃向前"] = {
292186,
},
["虎藻"] = {
292187,
},
["Ping Tempestion"] = {
292188,
},
["狂小鼠装扮"] = {
292189,
},
["Sludge Boss Cosmetic"] = {
292195,
},
["Class Appearance (DNT)"] = {
292196,
},
["召唤好奇的松鼠"] = {
292204,
},
["荧光之云"] = {
292205,
302135,
},
["艾泽里特激光"] = {
292206,
},
["艾泽里特激光：等级4"] = {
292207,
},
["不当行为"] = {
292208,
292209,
292210,
292211,
},
["[DNT] Carrying Lumber"] = {
292212,
},
["Escort Trigger"] = {
292213,
},
["别叫醒纳拉雷克斯"] = {
292214,
},
["招募追随者"] = {
292215,
299495,
300117,
},
["设置生命值（随机15%-25%）"] = {
292219,
},
["请求治疗"] = {
292220,
},
["[DNT] Dorian Randomizer"] = {
292221,
},
["塔可饼时间"] = {
292228,
},
["[DNT] Complete"] = {
292231,
292233,
292456,
297460,
297461,
418275,
420656,
467524,
1258849,
},
["生物电触须"] = {
292232,
292247,
297932,
305330,
305405,
305406,
},
["海滨爆炸"] = {
292234,
},
["Client Scene - Outro - Spawn Avatar"] = {
292236,
},
["Boss 1 Stone"] = {
292239,
},
["昆虫恐惧症"] = {
292240,
},
["Avatar Spawn Cosmetic"] = {
292241,
},
["疯狂：幻视"] = {
292244,
},
["生物电脉冲"] = {
292245,
292246,
},
["Play RTC: Magni Meets MOTHER"] = {
292249,
292250,
292262,
295216,
295217,
},
["取消不省人事"] = {
292251,
},
["Power Drain [DNT]"] = {
292252,
296385,
},
["成熟"] = {
292253,
},
["黑暗过量"] = {
292260,
292261,
},
["投掷龟壳"] = {
292263,
292287,
},
["控制台激活反应"] = {
292265,
},
["冲击震波"] = {
292270,
292279,
},
["阶段0-选择水"] = {
292271,
},
["阶段0-选择火"] = {
292272,
},
["阶段0-选择大地"] = {
292273,
},
["Frost Bolt - Sound Test - (TEMP)"] = {
292275,
},
["死亡之笔 - 放弃试炼"] = {
292276,
},
["Rescue Ping"] = {
292281,
292289,
},
["阶段1-选择水"] = {
292283,
},
["阶段1-选择火"] = {
292284,
},
["阶段1-选择地"] = {
292285,
},
["阶段1-没有选择"] = {
292286,
},
["[DNT] Chatty Arthur 01"] = {
292288,
},
["第九十九号协议"] = {
292290,
},
["No Melee"] = {
292291,
},
["自身伤害1%"] = {
292292,
},
["Ping米露恩"] = {
292296,
},
["阶段2-重置选择"] = {
292298,
},
["[DNT]多嘴的亚瑟强制施放01"] = {
292299,
},
["[DNT]多嘴的亚瑟02"] = {
292302,
},
["[DNT]多嘴的亚瑟强制施放02"] = {
292303,
},
["[DNT]多嘴的亚瑟03"] = {
292304,
},
["[DNT]多嘴的亚瑟强制施放03"] = {
292305,
},
["A Test of Quills - Rune 01 Active Cosmetic (DNT)"] = {
292308,
},
["深渊灭亡"] = {
292310,
293001,
},
["Tutorial (DNT)"] = {
292311,
292312,
292313,
292383,
292482,
292556,
292562,
296195,
299142,
300260,
303214,
303236,
303237,
303238,
316377,
316454,
316505,
316809,
},
["召唤酋长"] = {
292314,
},
["酋长就在附近"] = {
292315,
},
["客户端场景 - 结尾 - 安装"] = {
292317,
},
["以书为鉴 - 结尾 - 触发咆哮"] = {
292318,
},
["以书为鉴 - 结尾 - 化身形成"] = {
292319,
},
["鲜血契约：血卫"] = {
292320,
292321,
},
["鲜血契约：湮灭"] = {
292322,
292323,
},
["小型拆解机脉冲器"] = {
292325,
},
["Scrapper Zap Small Visual"] = {
292326,
},
["羽毛笔测试 - 米玖试炼外观"] = {
292328,
},
["羽毛笔测试 - 鲜血外观"] = {
292329,
},
["放置德鲁斯特法器"] = {
292338,
},
["召唤斯坦利"] = {
292339,
},
["[DNT]全部清除"] = {
292340,
},
["暂无飞机"] = {
292341,
},
["鲜血冲锋"] = {
292344,
},
["[DNT]召唤奥尔法"] = {
292346,
},
["[DNT]维持召唤"] = {
292347,
},
["超级对撞器"] = {
292352,
292353,
292366,
292367,
297944,
},
["[DNT] Completion Visuals"] = {
292354,
292379,
},
["界门激活"] = {
292355,
302470,
},
["[DNT] Credit - Mission Started"] = {
292356,
},
["[DNT] Deplete Energy One-Shot"] = {
292357,
},
["[DNT] Positive Area Trigger"] = {
292358,
},
["阿昆达之拥"] = {
292359,
292474,
},
["邦桑迪之拥"] = {
292360,
292380,
},
["帕库之拥"] = {
292361,
292463,
},
["贡克之拥"] = {
292362,
},
["吉布尔之拥"] = {
292363,
292473,
},
["卡格瓦之拥"] = {
292364,
292486,
},
["封印梦魇"] = {
292365,
},
["Battle Ring Gang Defeated Credit"] = {
292369,
},
["帕斯卡K1N6的私人自动机械"] = {
292372,
},
["[DNT] Grant Energy, Summon Critter"] = {
292376,
},
["[DNT] Negative Area Trigger"] = {
292377,
},
["[DNT] Pretty Plant"] = {
292381,
},
["从场景中移除"] = {
292382,
306688,
315326,
346586,
351065,
},
["[DNT] Credit - Mission Completed"] = {
292390,
},
["[DNT] Upside-Down Web"] = {
292397,
},
["[DNT] Upside-Down Bang"] = {
292398,
},
["[DNT] Upside-Down Turn In"] = {
292399,
},
["[DNT] Upside-Down Incomplete"] = {
292400,
},
["场景中"] = {
292401,
401255,
},
["[DNT] Bang Keys"] = {
292403,
},
["Kill Credit: Waygate Activated"] = {
292405,
},
["剑鱼人海波鳐"] = {
292407,
},
["海岩花"] = {
292408,
},
["毒蛇之吻"] = {
292409,
},
["王者之花"] = {
292410,
},
["[DNT] Maintain Summon"] = {
292411,
292434,
294871,
324142,
463040,
1300724,
1300725,
},
["[DNT] Summon Wicker Beast"] = {
292412,
292435,
},
["8.1.5 Brawler's Guild - Boss - Spymaster - Clue Spawn 1. Cast"] = {
292413,
},
["[DNT] Ping Doggo"] = {
292416,
292452,
292453,
292454,
292455,
},
["艾萨莉膨水鳐"] = {
292419,
},
["[DNT] Area Trigger Aura"] = {
292420,
292430,
312900,
411778,
414049,
416558,
416813,
},
["[DNT] Enter Ping"] = {
292421,
},
["[DNT] Leave Ping"] = {
292422,
},
["碱泥根须"] = {
292423,
},
["海叶"] = {
292424,
},
["潮浪花"] = {
292425,
},
["[DNT] Start Ping"] = {
292428,
},
["添加到场景"] = {
292429,
1286248,
},
["动画：跑/飞/游/走/冲刺 -> 战力"] = {
292432,
},
["失败场景"] = {
292436,
},
["关闭场景"] = {
292438,
},
["Kill Credit: Find a Recipe"] = {
292440,
},
["被滑油盖住"] = {
292443,
},
["蓝色-基本"] = {
292447,
},
["Increment Jaina Flying Ship Stalkers [DNT]"] = {
292448,
},
["正义鼓舞"] = {
292460,
},
["建造窗口：钻机任务"] = {
292464,
},
["巫师帽"] = {
292466,
320901,
321634,
},
["[DNT] Boat Stops"] = {
292471,
},
["建造窗口：跑道"] = {
292476,
},
["已经对跑道进行了捐献"] = {
292477,
},
["捐献备用零件（25）-跑道"] = {
292478,
},
["捐献能量电池（1）-跑道"] = {
292479,
},
["召唤充能的废钢猎犬"] = {
292480,
294016,
},
["Construction - Gears Visual - Charging Station"] = {
292484,
},
["Kill Credit and Clone Events"] = {
292487,
293975,
},
["AOE Kill Credit: Racetrack Generator"] = {
292488,
},
["神灵之拥"] = {
292492,
292751,
292752,
296451,
},
["Leap to Target - UNUIUSED"] = {
292500,
},
["箱子的防御赛道"] = {
292502,
},
["Crate Defense Attacker Ping"] = {
292503,
},
["箱子的防御赛道庇护所"] = {
292504,
},
["清洁液"] = {
292507,
},
["Quest Ping [DNT]"] = {
292508,
},
["8.0 Carry Goblin Battery"] = {
292509,
},
["召唤火箭主管"] = {
292511,
292512,
},
["Mechagon - Weaponbuilder Minigame Tracking Aura"] = {
292513,
},
["Trigger Remove Batteries"] = {
292514,
},
["Trigger Remove Explosives"] = {
292515,
},
["Trigger Remove Cogs and Springs"] = {
292516,
},
["Trigger Remove Volatile Liquid"] = {
292517,
},
["Remove a Stack of Mechagon- Weaponbuilder Minigame Tracking Aura"] = {
292518,
},
["Trigger Cogs and Springs Visual"] = {
292519,
},
["投掷弹簧和齿轮"] = {
292520,
},
["Trigger Explosives Visual"] = {
292521,
},
["Trigger Batteries Visual"] = {
292522,
},
["Trigger Volatile Liquid Visual"] = {
292523,
},
["投掷挥发性液体"] = {
292525,
},
["Weapon Table Visual 1"] = {
292527,
},
["Weapon Table Visual 2"] = {
292528,
},
["Weapon Table Visual 3"] = {
292529,
},
["Mechagon - Weaponbuilder Minigame Skaggit - Comment Aura"] = {
292530,
},
["需要材料 C"] = {
292531,
},
["需要材料 B"] = {
292532,
},
["需要材料 A"] = {
292533,
},
["需要材料 D"] = {
292534,
},
["Start Conversation: Zandalari Start Accept"] = {
292535,
},
["诺莫瑞根的传承"] = {
292536,
296926,
},
["Correspondence Collected Credit"] = {
292537,
292564,
},
["Mount Construction Tracking Quest 1"] = {
292538,
300599,
},
["Alliance Intro (DNT)"] = {
292539,
292798,
292831,
},
["[DNT] Elemental Channel Wind"] = {
292540,
},
["[DNT] Elemental Channel Log Carry"] = {
292541,
},
["兽人面具"] = {
292543,
},
["云游节灯笼"] = {
292544,
},
["[DNT] Carry Metal Bars"] = {
292545,
},
["[DNT] Throw Barrel"] = {
292547,
300991,
},
["[DNT] Picked Anduin's Wrath"] = {
292550,
},
["[DNT] Picked Dawnsailor"] = {
292551,
},
["[DNT] Picked Tiffin's Melody"] = {
292552,
},
["[DNT] Picked The Lionheart"] = {
292553,
},
["亚瑟接手"] = {
292559,
292561,
292583,
},
["碾压之握"] = {
292563,
292565,
292566,
292570,
292571,
292572,
301141,
},
["一声悲鸣"] = {
292574,
},
["不同的视角"] = {
292577,
},
["营火在附近"] = {
292579,
},
["充能的粒子"] = {
292585,
},
["Cosmetic Energized"] = {
292588,
},
["传送到奥杜尔"] = {
292589,
},
["Cosmetic Hologram Energized"] = {
292591,
},
["铁甲术"] = {
292592,
},
["偷取的能量"] = {
292597,
292605,
},
["[DNT] Name Ship Convo"] = {
292602,
},
["Ping Tess"] = {
292603,
296498,
296500,
296501,
296505,
},
["疯狂：溺水"] = {
292612,
},
["捐献货币（20）-钻机教学"] = {
292614,
},
["[DNT] Placeholder RTC"] = {
292615,
292616,
298475,
321981,
372733,
},
["On Second Quest Backup"] = {
292617,
},
["捐献货币（1）-钻机教学"] = {
292618,
},
["Reform FX"] = {
292619,
},
["钻机完成"] = {
292620,
},
["同盟种族：库尔提拉斯人"] = {
292621,
},
["Play RTC: [HIR] Hati's Rebirth Credit"] = {
292622,
},
["Play RTC: [HIR] Hati's Rebirth"] = {
292623,
},
["召唤艾蕾利亚"] = {
292631,
292632,
},
["标出艾蕾利亚"] = {
292634,
},
["闪电飞弹"] = {
292637,
292638,
},
["重塑哈提"] = {
292639,
292660,
},
["哈提灵魂的变形"] = {
292642,
},
["灵云之箭"] = {
292643,
295811,
},
["BM Spec Confirmation Dialogue"] = {
292645,
},
["风暴灵云"] = {
292648,
295157,
295812,
},
["驯服哈提备份"] = {
292651,
},
["灵云之雨"] = {
292652,
},
["Destroy Items (DNT)"] = {
292656,
},
["塑形中"] = {
292661,
359199,
},
["Leaky Gunpowder Barrel (DNT)"] = {
292662,
292674,
},
["已塑形"] = {
292665,
},
["疯狂：暴露"] = {
292667,
},
["莉吉特的特快专递"] = {
292671,
292672,
293066,
293069,
466453,
467787,
467788,
471522,
471530,
},
["捐献货币（75）-钻机教学"] = {
292676,
},
["雷皮之槌"] = {
292677,
292686,
293076,
},
["Cancel Leaky Gunpowder Barrel (DNT)"] = {
292678,
},
["Delormi Teleport Cosmetic 01"] = {
292679,
},
["Delormi Teleport Cosmetic - Spawn Point"] = {
292680,
},
["理智尽失"] = {
292681,
},
["Delormi Teleport Cosmetic 02"] = {
292682,
},
["Delormi - Shadowy Ghost Visual 01 (DNT)"] = {
292683,
},
["Delormi - Shadowy Ghost Visual 02 (DNT)"] = {
292684,
},
["Delormi - Shadowy Ghost Visual 03 (DNT)"] = {
292685,
},
["Delormi - Shadowy Ghost Visual 04 (DNT)"] = {
292687,
},
["推动任务"] = {
292688,
},
["中和力场"] = {
292693,
292695,
292719,
303141,
303848,
303850,
304374,
1256010,
1269640,
},
["召唤微型机器人护盾者"] = {
292694,
292697,
},
["Summon Microbot Shielder - Aura - Cancel"] = {
292696,
},
["怒之利刃"] = {
292705,
},
["蓝色-V1"] = {
292706,
},
["蓝色-V2"] = {
292707,
},
["蓝色-V3"] = {
292708,
},
["Two Handed Mace Abilities (DNT)"] = {
292709,
},
["能量弹幕"] = {
292713,
368076,
368077,
368243,
427616,
429987,
},
["德鲁伊调查"] = {
292715,
292940,
},
["黄色-基本"] = {
292723,
},
["黄色-V1"] = {
292724,
},
["黄色-V2"] = {
292725,
},
["黄色-V3"] = {
292726,
},
["红色-基本"] = {
292727,
},
["红色-V1"] = {
292728,
},
["红色-V2"] = {
292729,
},
["红色-V3"] = {
292730,
},
["泰坦之击的精华"] = {
292731,
},
["召唤哈提的精华"] = {
292732,
292762,
292787,
292789,
292791,
292793,
},
["Delormi Right Herself (DNT)"] = {
292735,
},
["[DNT] Brewing Storm"] = {
292737,
292738,
292739,
},
["困难模式"] = {
292741,
292744,
292745,
292746,
292747,
292750,
292781,
292782,
292783,
292784,
292805,
292806,
296468,
296469,
297139,
297140,
345065,
},
["Maintained Summon Guardian - Delormi (DNT)"] = {
292743,
},
["Summon Guardian - Delormi (DNT)"] = {
292749,
},
["收到双手锤"] = {
292753,
},
["解除召唤哈提"] = {
292754,
},
["收到狩猎步枪"] = {
292755,
},
["宠物对战地下城：斯坦索姆"] = {
292759,
302082,
},
["雄鹰之眼的精华"] = {
292761,
},
["Delormi Close Portal (DNT)"] = {
292765,
},
["A Stitch in Time - Delormi Mend Rift (DNT)"] = {
292766,
},
["时光的针脚 - 德洛尔米的共时之线"] = {
292767,
},
["Create Delormi's Thread - (DNT)"] = {
292768,
},
["A Stitch in Time - Delormi's Synchronous Thread - Effect (DNT)"] = {
292770,
},
["雷象之怒的精华"] = {
292786,
},
["野猪火炮的精华"] = {
292788,
},
["毒蛇之噬的精华"] = {
292790,
},
["哈提的牺牲的精华"] = {
292792,
},
["唤醒螃蟹"] = {
292795,
},
["Delormi Cast Teleport Spell (DNT)"] = {
292796,
},
["Teleport to Caverns of Time - Cosmetic"] = {
292797,
},
["移动教学延迟"] = {
292799,
},
["TUTORIAL (DNT)"] = {
292802,
292803,
299429,
},
["隐藏其他玩家"] = {
292804,
447535,
1323026,
1323028,
1328516,
},
["Cancel Skull Aura"] = {
292807,
},
["机械归源器"] = {
292808,
303155,
},
["计时器重置"] = {
292809,
},
["螃蟹转移"] = {
292811,
},
["清理转移"] = {
292812,
},
["Sarah's Test 9.0 Missile"] = {
292813,
},
["Delormi - Cosmetic Aura (DNT)"] = {
292814,
},
["和乱羽一起飞翔"] = {
292819,
292827,
},
["Time Rift Cast - Beam"] = {
292820,
},
["心灵干扰"] = {
292826,
1216901,
},
["End"] = {
292829,
293109,
},
["[DNT] Failsafe Rowboat"] = {
292830,
},
["[DNT] Rowboat Failsafe"] = {
292832,
292833,
},
["Portal Effect: Fate's End"] = {
292834,
},
["传送：A层"] = {
292835,
298271,
},
["传送：B层"] = {
292836,
},
["传送：C层"] = {
292837,
},
["传送：D层"] = {
292838,
},
["传送：E层"] = {
292839,
},
["传送：F层"] = {
292840,
},
["传送：首领层A"] = {
292842,
},
["传送：首领层B"] = {
292843,
},
["[DNT] Ship Blessing"] = {
292845,
},
["Seam Stress - Delormi Freed (DNT)"] = {
292851,
},
["救命！"] = {
292853,
292854,
434379,
434386,
},
["Reprogramming Complete Credit"] = {
292855,
},
["Reprogramming Step Credit"] = {
292856,
},
["Seam Stress - Trigger Portal Rift"] = {
292861,
},
["Seam Stress - Abandon Spell"] = {
292862,
},
["[DNT] Phasing Dummy Aura"] = {
292864,
},
["召唤奈莉"] = {
292865,
301804,
301805,
},
["Home Sweet Home Ping"] = {
292869,
},
["永恒变形"] = {
292871,
},
["Neri Ping"] = {
292872,
},
["粘液攻击"] = {
292873,
},
["粘液找到目标"] = {
292874,
},
["粘液被动"] = {
292876,
},
["召唤蓝色蜗牛"] = {
292877,
},
["Return to Main"] = {
292879,
},
["Debugging Complete"] = {
292881,
},
["Debugging Feathers"] = {
292882,
},
["鲸鲨撕咬"] = {
292883,
},
["正在装备"] = {
292885,
},
["等待输入"] = {
292886,
},
["召唤饥饿的粘液"] = {
292887,
},
["拉动德尔塔型线缆"] = {
292905,
},
["NRG-100"] = {
292906,
},
["被腐化的寒冰碎片"] = {
292907,
},
["虚空寒冷之触"] = {
292908,
},
["系统过载！"] = {
292915,
474437,
},
["错误代码37"] = {
292916,
},
["按下任意键"] = {
292917,
294076,
},
["连接德尔塔型线缆"] = {
292918,
},
["清除缓存"] = {
292919,
},
["重启系统"] = {
292920,
},
["外观-照本宣科"] = {
292924,
},
["永恒折磨"] = {
292926,
295777,
318449,
318450,
318451,
318464,
350075,
355790,
356952,
356953,
358962,
},
["Cosmetic Spirit Hold"] = {
292928,
},
["[DNT]传送：荆棘谷"] = {
292929,
},
["视觉"] = {
292930,
393888,
393890,
393906,
393918,
393929,
393932,
393934,
393936,
458527,
458528,
458529,
458530,
458531,
458532,
458533,
458534,
458535,
458536,
458537,
458539,
458540,
458541,
458542,
458544,
458547,
458548,
458550,
458551,
458552,
458553,
458554,
458555,
458556,
458557,
458558,
458559,
458560,
458561,
458563,
458564,
458565,
458566,
458567,
458568,
458569,
458570,
458571,
1244323,
1244352,
1244358,
1244363,
1244368,
1244369,
1244370,
1244371,
1258068,
1258632,
1267005,
1268702,
1268715,
1268717,
1268720,
1268721,
1268723,
1268724,
1268726,
1268728,
1268732,
1268734,
1268736,
1268737,
1268738,
1268739,
1268743,
1268745,
1268746,
1268748,
1268751,
1268753,
1268754,
1268757,
1268758,
1268761,
1268762,
1268763,
1268765,
1268767,
1268768,
1268931,
1268934,
1268935,
1268937,
1268938,
1268940,
1268942,
1268943,
1268944,
1268945,
1285032,
1285155,
1291778,
1294468,
1294475,
1300789,
},
["[DNT]传送：安戈洛环形山"] = {
292933,
},
["[DNT]消灭进度：跟随灵魂"] = {
292934,
},
["Delormi - Teleport Player Home (DNT)"] = {
292936,
},
["暗影冰霜地面"] = {
292939,
},
["Cosmetic Spirit Hold - Giant"] = {
292941,
},
["共时之线"] = {
292946,
},
["配方：共时之线"] = {
292948,
},
["外观-引导奥术"] = {
292949,
},
["克里斯测试修复"] = {
292951,
},
["[DNT]传送：瓦尔莎拉"] = {
292953,
},
["兔子幻象"] = {
292954,
},
["[DNT]传送：祖达萨"] = {
292955,
},
["烟火幻象"] = {
292956,
},
["消灭进度-旋涡战鼓"] = {
292959,
},
["惊惧"] = {
292963,
299966,
302503,
303619,
404300,
404307,
404310,
450097,
1301354,
1320915,
1329781,
1329859,
},
["[DNT]旗帜追踪任务"] = {
292967,
},
["重新充能已删除"] = {
292969,
},
["沸腾之水"] = {
292970,
},
["污秽具象-突现"] = {
292973,
},
["Hysteria Exclusion Aura"] = {
292976,
},
["冲刷房间"] = {
292978,
},
["能量追踪"] = {
292979,
325852,
331565,
},
["恩佐斯的信徒"] = {
292981,
292982,
307234,
307235,
},
["[DNT]喂食恐角龙"] = {
292983,
292988,
},
["乱羽计程车"] = {
292984,
},
["[DNT]增加250点声望"] = {
292986,
},
["[DNT]增加500点声望"] = {
292987,
},
["制造《原始种族》"] = {
292989,
},
["[DNT] Intro Complete"] = {
292992,
},
["制造《杜恩加德抄本》"] = {
292995,
},
["狂乱爆发"] = {
292996,
294957,
294963,
295076,
295079,
295414,
295416,
302145,
316307,
316308,
},
["呼叫奈莉"] = {
292997,
292998,
292999,
295268,
295269,
305307,
306847,
},
["Level 1 Aura"] = {
293002,
293533,
},
["Level 2 Aura"] = {
293003,
293538,
},
["Level 3 Aura"] = {
293004,
293539,
},
["Level 4 Aura"] = {
293005,
293540,
},
["Level 5 Aura"] = {
293006,
293541,
},
["闻嗅地面"] = {
293009,
},
["Tap List: Force Cast Aura"] = {
293010,
351514,
352905,
},
["I Can Drain This Scraphound [DNT]"] = {
293011,
},
["传送门：暴风城大使馆"] = {
293013,
1242136,
},
["军械宝箱"] = {
293018,
},
["艾泽拉斯的不朽赐福"] = {
293019,
294650,
294653,
294655,
294951,
295872,
298080,
298081,
298278,
298279,
298280,
},
["焰心精华"] = {
293020,
},
["召唤维姆"] = {
293021,
293213,
293243,
},
["召唤鲍恩"] = {
293022,
293212,
293234,
},
["选择好友"] = {
293023,
},
["奥伯勒隆之耐"] = {
293025,
298370,
298383,
303846,
308205,
347943,
352100,
},
["奥伯勒隆之耐x2"] = {
293026,
},
["奥伯勒隆之耐x3"] = {
293027,
},
["坚壁结界"] = {
293030,
296003,
296004,
296031,
296032,
299538,
299539,
299540,
299541,
299544,
310422,
310426,
},
["抑制冲动"] = {
293031,
296203,
300009,
300010,
},
["生命缚誓者之祈"] = {
293032,
296213,
296214,
296220,
296221,
299510,
299511,
299512,
299513,
299520,
299521,
299943,
299944,
},
["麦卡贡的审判"] = {
293033,
301013,
301014,
301017,
301018,
301019,
301057,
301074,
},
["粘液拖拽"] = {
293034,
293497,
},
["食用目标"] = {
293035,
},
["精华虹吸"] = {
293037,
},
["NRG-100-电磁圈"] = {
293038,
},
["已吞噬蜗牛"] = {
293040,
},
["Dragon Flying (DNT)"] = {
293043,
},
["损坏的棍子"] = {
293045,
},
["Shrines - Fixed Cosmetic Transition"] = {
293046,
},
["[DNT] Hatchling Growth Bar"] = {
293047,
},
["交给玩家毛皮"] = {
293049,
},
["惊恐的松鼠"] = {
293051,
},
["剃刀尖刺"] = {
293053,
314698,
314727,
316679,
316680,
374619,
},
["侦测算法"] = {
293056,
294313,
},
["[DNT] Kill Credit: Play"] = {
293059,
},
["Swap Auras on Corpse"] = {
293060,
352912,
},
["碎甲之墙"] = {
293063,
293064,
293065,
},
["配方：雷皮之槌"] = {
293067,
},
["能量电池已充能"] = {
293070,
},
["可疑的爪印"] = {
293071,
368125,
},
["乐于助人的路人"] = {
293077,
},
["吱！"] = {
293078,
},
["[DNT] Create Fruit"] = {
293079,
},
["[DNT] Kill Credit: Treat"] = {
293080,
},
["[DNT] AICast Pet"] = {
293082,
},
["骑乘阿维亚什"] = {
293096,
},
["进入赛道"] = {
293103,
293324,
293374,
293375,
293376,
293377,
293378,
293379,
},
["更多载具"] = {
293114,
293182,
293183,
293185,
},
["设计宠物-召唤单元1"] = {
293120,
},
["Racetrack: Console 1 - Ride Aura"] = {
293122,
},
["Racetrack: Console 1 - Reverse Cast Ride Aura"] = {
293124,
},
["原始之力战鼓"] = {
293135,
},
["子程序：超频"] = {
293136,
},
["惊悚坦克"] = {
293150,
},
["Remove Aura-Learn Special Recipes - Make Some Noise (DNT)"] = {
293161,
},
["Racetrack: Summoned Vehicle - Reverse Cast Ride Aura"] = {
293162,
},
["Racetrack: Vehicle - Ride Aura"] = {
293163,
},
["鲦鱼抽取器"] = {
293171,
293172,
293178,
293303,
293547,
293556,
293773,
},
["移除军械库升级"] = {
293188,
},
["Start Tracing"] = {
293224,
},
["眼棱2.0"] = {
293227,
293230,
293335,
293371,
},
["Exit Vehicle (Ping Summons)"] = {
293228,
},
["离开载具（控制台1-传送）"] = {
293235,
},
["离开载具（控制台1-清空世界状态）"] = {
293236,
},
["召唤鲦鱼水缸"] = {
293249,
},
["一只海龟成功入水"] = {
293252,
},
["鲦鱼分导管"] = {
293260,
},
["代理人（控制台1）"] = {
293265,
343957,
},
["载具选择正在进行"] = {
293318,
},
["代理人（控制台2）"] = {
293327,
},
["代理人（控制台3）"] = {
293328,
},
["代理人（控制台4）"] = {
293329,
},
["代理人（控制台5）"] = {
293330,
},
["代理人（控制台6）"] = {
293333,
},
["代理人（控制台7）"] = {
293334,
},
["代理人（控制台8）"] = {
293336,
},
["Racetrack: Console 2 - Ride Aura"] = {
293337,
},
["Racetrack: Console 3 - Ride Aura"] = {
293338,
},
["Racetrack: Console 4 - Ride Aura"] = {
293340,
},
["Racetrack: Console 5 - Ride Aura"] = {
293341,
},
["Racetrack: Console 6 - Ride Aura"] = {
293342,
},
["Racetrack: Console 7 - Ride Aura"] = {
293343,
},
["Racetrack: Console 8 - Ride Aura"] = {
293344,
},
["Racetrack: Console 2 - Reverse Cast Ride Aura"] = {
293345,
},
["Racetrack: Console 3 - Reverse Cast Ride Aura"] = {
293346,
},
["Racetrack: Console 4 - Reverse Cast Ride Aura"] = {
293347,
},
["Racetrack: Console 5 - Reverse Cast Ride Aura"] = {
293348,
},
["Racetrack: Console 6 - Reverse Cast Ride Aura"] = {
293349,
},
["Racetrack: Console 7 - Reverse Cast Ride Aura"] = {
293350,
},
["Racetrack: Console 8 - Reverse Cast Ride Aura"] = {
293351,
},
["离开载具（控制台2-传送）"] = {
293353,
},
["离开载具（控制台3-传送）"] = {
293355,
},
["离开载具（控制台4-传送）"] = {
293356,
},
["离开载具（控制台5-传送）"] = {
293357,
},
["离开载具（控制台6-传送）"] = {
293358,
},
["离开载具（控制台7-传送）"] = {
293359,
},
["离开载具（控制台8-传送）"] = {
293360,
},
["离开载具（控制台2-清空世界状态）"] = {
293363,
},
["离开载具（控制台3-清空世界状态）"] = {
293364,
},
["离开载具（控制台4-清空世界状态）"] = {
293365,
},
["离开载具（控制台5-清空世界状态）"] = {
293367,
},
["离开载具（控制台6-清空世界状态）"] = {
293368,
},
["离开载具（控制台7-清空世界状态）"] = {
293369,
},
["离开载具（控制台8-清空世界状态）"] = {
293370,
},
["结束比赛（世界状态）"] = {
293388,
},
["百尺诱饵"] = {
293394,
},
["幻灵催眠"] = {
293404,
},
["等级 1"] = {
293406,
},
["等级 2"] = {
293407,
},
["等级 3"] = {
293408,
},
["等级 4"] = {
293409,
},
["等级5"] = {
293410,
},
["Cancel Level Selection Auras"] = {
293411,
},
["电磁圈1蓝色-区域"] = {
293415,
},
["能量1"] = {
293417,
},
["A Savage Path Through Time: On Aura Removed Start Quest"] = {
293440,
},
["虚空精华"] = {
293454,
293461,
293514,
423686,
423689,
463767,
1233445,
1233475,
1266008,
},
["海洋精华"] = {
293455,
293459,
293464,
293465,
293468,
293475,
293478,
293488,
293489,
},
["电磁圈2-区域"] = {
293457,
},
["能量2"] = {
293460,
},
["电磁圈3-区域"] = {
293466,
},
["能量3"] = {
293471,
},
["电磁圈4-区域"] = {
293476,
},
["Racetrack: Finish (Area Trigger)"] = {
293481,
},
["火箭邪能冲撞"] = {
293482,
293595,
},
["跑道：完成（检查结果）"] = {
293484,
},
["昏迷！"] = {
293485,
316298,
316326,
},
["跑道：完成（地点1）"] = {
293486,
},
["回旋冲击波"] = {
293491,
},
["新生狂热"] = {
293503,
},
["等级 6"] = {
293508,
},
["梦魇之影"] = {
293509,
293517,
293701,
303585,
303609,
303610,
303612,
},
["谐波蒸发器"] = {
293512,
306393,
312058,
},
["跑道：完成（地点2）"] = {
293515,
},
["跑道：完成（地点3）"] = {
293518,
},
["跑道：完成（地点4）"] = {
293520,
},
["跑道：完成（地点5）"] = {
293521,
},
["跑道：完成（地点6）"] = {
293522,
},
["跑道：完成（地点7）"] = {
293523,
},
["跑道：完成（地点8）"] = {
293524,
},
["破碎红宝石"] = {
293527,
},
["让所有跑道的载具消失"] = {
293530,
},
["Friend Aura"] = {
293532,
},
["可用的吸管"] = {
293537,
},
["狂路续能"] = {
293548,
},
["幼年始祖龟 - 你好"] = {
293552,
},
["电浪"] = {
293573,
293577,
293578,
293579,
},
["坦克冲锋"] = {
293574,
},
["火焰之路"] = {
293594,
393537,
393539,
393546,
393548,
393567,
393577,
393578,
393581,
},
["与艾露恩交流"] = {
293603,
},
["泰坦的火花"] = {
293613,
},
["狂怒精华"] = {
293614,
293615,
},
["自动造氧"] = {
293620,
},
["希拉斯的运输之球"] = {
293642,
},
["动荡共鸣"] = {
293653,
293665,
},
["翻腾水面"] = {
293656,
},
["动荡共鸣：风暴"] = {
293661,
},
["动荡共鸣：海洋"] = {
293662,
},
["动荡共鸣：虚空"] = {
293663,
},
["神经自控"] = {
293664,
},
["侵蚀火花"] = {
293666,
293830,
293835,
293839,
293841,
},
["Despawn Oculus"] = {
293668,
},
["末日雷爆炸"] = {
293669,
},
["链刃"] = {
293670,
},
["隐秘之鱼护目镜"] = {
293671,
293698,
293713,
293715,
293719,
293740,
293768,
293769,
293770,
293772,
303719,
303728,
},
["传送到阿塔格罗尔"] = {
293674,
},
["传送到船难者营地"] = {
293675,
},
["传送到希巴拉 - 联盟"] = {
293676,
},
["传送到求知者岗哨"] = {
293678,
},
["传送到鳞商驿站"] = {
293679,
},
["锁链战刃"] = {
293680,
},
["传送到奈辛瓦里之途"] = {
293681,
},
["传送到洛阿神灵之园"] = {
293682,
},
["传送到毒牙岛"] = {
293684,
},
["传送到赞达拉港"] = {
293685,
},
["传送到先知神殿"] = {
293686,
},
["传送到巨擘封印"] = {
293687,
},
["传送到穆贾巴拉"] = {
293688,
},
["传送到战兽栏"] = {
293689,
},
["传送到希巴拉 - 部落"] = {
293690,
},
["传送到泽布阿里"] = {
293693,
},
["Play Movie"] = {
293695,
342162,
382634,
382711,
382714,
382715,
},
["收起锁链战刃"] = {
293706,
},
["Remove Gem Test"] = {
293707,
},
["势不可挡的鸣叫者"] = {
293711,
},
["内部生成器"] = {
293717,
293718,
},
["调校"] = {
293728,
293729,
293926,
301714,
},
["噬液者喂食追踪器"] = {
293775,
},
["Anodized Coilbearer Visual"] = {
293782,
304275,
},
["Ping for Collection"] = {
293783,
},
["[DNT] Turn Statue"] = {
293786,
},
["Mod Scale -15%"] = {
293787,
},
["过山车音效 - 慢"] = {
293788,
},
["过山车音效 - 中"] = {
293789,
},
["过山车音效 - 快"] = {
293790,
},
["过山车音效 - 超快"] = {
293791,
},
["过山车音效 - 爬升"] = {
293792,
},
["过山车音效 - 刹车"] = {
293793,
},
["过山车音效 - 启动"] = {
293794,
},
["希拉斯的延继治疗之瓶"] = {
293795,
},
["黑暗腐化"] = {
293796,
293924,
295155,
300709,
307516,
},
["过山车音效 - 清场"] = {
293797,
},
["传送到胜利要塞"] = {
293799,
},
["传送到雷德菲尔德的哨所"] = {
293800,
},
["达拉然光辉雕文"] = {
293801,
},
["传送到祖尔加废墟"] = {
293802,
},
["传送到佐巴尔废墟"] = {
293803,
},
["传送到林荫巨木"] = {
293804,
},
["Cancel Theramore Time Travelling [DNT]"] = {
293806,
},
["注视着塞拉摩废墟"] = {
293807,
398925,
},
["精华迸发"] = {
293808,
293923,
359565,
359618,
361519,
369297,
369299,
392268,
396187,
417402,
430835,
},
["传送到死木湾"] = {
293811,
},
["传送到虔敬者圣殿"] = {
293812,
},
["传送到沙灼岗哨"] = {
293813,
},
["传送到碎石码头"] = {
293815,
},
["传送到沃里克的圣殿"] = {
293816,
},
["传送到托塔卡避难所"] = {
293817,
},
["传送到狐人藏身处"] = {
293818,
},
["传送到阿昆达神殿"] = {
293820,
},
["传送到安利港"] = {
293821,
},
["过山车音效 - 急速下降"] = {
293823,
},
["Gnomebot Coil Visual"] = {
293824,
},
["Overengineered Coilbot Visual"] = {
293825,
},
["Cancel Viewing Destruction [DNT]"] = {
293826,
398926,
},
["超荷冲击波"] = {
293827,
},
["噬液者1已喂食"] = {
293828,
},
["Toa Spell Ping"] = {
293829,
},
["Double Vision Aura"] = {
293831,
294990,
294991,
296412,
},
["Lightning Orb Visual"] = {
293832,
},
["电弧护盾"] = {
293833,
},
["风暴之地"] = {
293834,
293855,
},
["海洋之地"] = {
293836,
293857,
},
["虚空之地"] = {
293837,
293860,
},
["传送到卡兹弗拉兹岗哨"] = {
293842,
},
["传送到猎泥海湾"] = {
293843,
},
["传送到疾风岗哨"] = {
293844,
},
["传送到木工湾岸"] = {
293845,
},
["传送到绞刑手海角"] = {
293846,
},
["传送到商人营地"] = {
293847,
},
["传送到萧湾镇"] = {
293848,
},
["传送到阿罗姆之台"] = {
293849,
},
["传送到隼林镇"] = {
293850,
},
["Roller Coaster Sound - Dummy"] = {
293851,
},
["激活反步兵松鼠"] = {
293854,
},
["传送到护卫高地"] = {
293856,
},
["反步兵松鼠"] = {
293861,
},
["巨化！"] = {
293862,
},
["Leaving Spell Ping"] = {
293863,
},
["与大地母亲交流"] = {
293864,
},
["末日雷"] = {
293867,
},
["召唤微型机器人强化器"] = {
293868,
293869,
},
["传送到桥港"] = {
293870,
},
["Summon Microbot Enhancer - Aura - Cancel"] = {
293871,
},
["传送到船难海角"] = {
293872,
},
["传送到海瑟福特"] = {
293873,
},
["强化力场"] = {
293874,
293886,
},
["传送到凯宁斯营地"] = {
293875,
},
["传送到诺文顿庄园"] = {
293876,
},
["传送到风舷岗哨"] = {
293877,
},
["传送到劫掠港"] = {
293878,
},
["传送到石拳岗哨"] = {
293879,
},
["传送到落木哨站"] = {
293880,
},
["传送到汇帆市场"] = {
293881,
},
["传送到戒卫岭"] = {
293882,
},
["传送到消逝冰川"] = {
293883,
},
["传送到狼穴"] = {
293885,
},
["被困"] = {
293892,
},
["过山车音效 - 下降"] = {
293897,
},
["Slime Cosmetic"] = {
293898,
},
["清除边缘光亮"] = {
293901,
},
["继承剑和盾"] = {
293902,
},
["Sword and Shield Abilities (DNT)"] = {
293903,
},
["传送到石牙岗哨"] = {
293904,
},
["传送到丘冠牧场"] = {
293905,
},
["传送到铁锤哨点"] = {
293906,
},
["传送到落风洞窟"] = {
293907,
},
["传送到战牙要塞"] = {
293908,
},
["传送到恐牙洞窟"] = {
293909,
},
["传送到求知者眺海营地"] = {
293910,
},
["传送到戴林要塞"] = {
293912,
},
["传送到米尔斯通小村"] = {
293913,
293918,
},
["传送到死亡浅滩"] = {
293914,
},
["传送到布伦纳丹"] = {
293915,
},
["传送到米登霍尔蜜酒庄"] = {
293916,
},
["传送到潮浪海口"] = {
293917,
},
["能量泄露"] = {
293921,
1219227,
1228079,
},
["废铁之王"] = {
293922,
},
["[DNT] Auto-Complete"] = {
293927,
},
["虚空裂破"] = {
293931,
},
["Inanis Spell Ping"] = {
293942,
},
["希拉斯的兴盛药水"] = {
293945,
293946,
},
["在军械库"] = {
293950,
},
["暗影定身"] = {
293955,
},
["渊石"] = {
293956,
294113,
294114,
},
["活力提高"] = {
293958,
},
["召唤充能的拳机"] = {
293972,
},
["加尔鲁什：召唤载具"] = {
293973,
},
["Base Choice (DNT)"] = {
293974,
},
["灵体事件-瞪羚"] = {
293976,
},
["灵体事件-平原陆行鸟"] = {
293977,
},
["灵体事件-猛禽"] = {
293983,
},
["灵体事件-科多兽"] = {
293984,
},
["继承奥术魔法"] = {
293987,
},
["Arcane Abilities (DNT)"] = {
293989,
},
["Rifle Abilities (DNT)"] = {
293993,
},
["高爆火箭"] = {
293996,
294058,
294098,
303157,
304319,
396183,
466314,
473436,
473438,
473440,
},
["探求者的音乐盒"] = {
294001,
},
["打造战鼓"] = {
294002,
},
["探寻者之歌"] = {
294003,
},
["服从离开"] = {
294004,
},
["穴居人防毒面具"] = {
294006,
},
["发射高爆火箭"] = {
294015,
},
["活力动荡"] = {
294017,
},
["穴居人头盔1"] = {
294019,
300624,
},
["召唤充能的捣蛋鬼(负)"] = {
294021,
},
["召唤充能的拳机(负)"] = {
294023,
},
["召唤充能的微型机器人(负)"] = {
294024,
},
["焦油吐息"] = {
294026,
},
["设置生命值（随机75%-100%）"] = {
294030,
},
["火花头"] = {
294033,
},
["生气！"] = {
294036,
472335,
},
["摇摆翻滚"] = {
294037,
},
["皇家毒鳍龙"] = {
294038,
},
["劈背凿孔蟹"] = {
294039,
},
["传送到奈萨里奥的巢穴（HoA场景）"] = {
294040,
295056,
295069,
},
["传送至翡翠梦境之路"] = {
294044,
},
["移除剑和盾"] = {
294045,
},
["Reset Player (DNT)"] = {
294046,
},
["召唤守护者：黑角"] = {
294048,
},
["Cosmetic - Stunned Breakable"] = {
294049,
},
["Cosmetic - Stunned Breakable (Lower Visual)"] = {
294050,
},
["坦克爆破"] = {
294051,
},
["死亡的机器人"] = {
294054,
},
["传送离开翡翠梦境之路"] = {
294057,
},
["召唤充能的废钢猎犬(负)"] = {
294059,
},
["冲天飞跃"] = {
294061,
294064,
294073,
},
["召唤充能的拳机（精英-火花头）"] = {
294062,
},
["Enchants - Weapon - Bow - LIA"] = {
294066,
},
["Carrot Daggers Visual Aura"] = {
294067,
},
["剧毒胡萝卜吐息"] = {
294070,
},
["继承魔法近战"] = {
294074,
},
["Magical Melee Abilities (DNT)"] = {
294075,
},
["Second Choice (DNT)"] = {
294077,
},
["清除缓存！"] = {
294078,
},
["PvP Supply Drop Open - Horde Wins (Nazmir)"] = {
294079,
},
["重启系统！"] = {
294080,
},
["PvP Supply Drop Open - Horde Wins (Stormsong)"] = {
294081,
},
["PvP Supply Drop Open - Horde Wins (Tiragarde)"] = {
294082,
},
["PvP Supply Drop Open - Horde Wins (Vol'dun)"] = {
294083,
},
["PvP Supply Drop Open - Horde Wins (Zuldazar)"] = {
294084,
},
["PvP Supply Drop Open - Alliance Wins (Nazmir)"] = {
294085,
},
["PvP Supply Drop Open - Alliance Wins (Stormsong)"] = {
294086,
},
["PvP Supply Drop Open - Alliance Wins (Tiragarde)"] = {
294087,
},
["PvP Supply Drop Open - Alliance Wins (Vol'dun)"] = {
294088,
},
["PvP Supply Drop Open - Alliance Wins (Zuldazar)"] = {
294089,
},
["移除魔法近战"] = {
294090,
},
["Paladin Abilities (DNT)"] = {
294093,
294149,
},
["胡萝卜飞弹"] = {
294094,
294095,
294099,
294102,
},
["NRG-100-周期性伤害"] = {
294097,
},
["抽干"] = {
294100,
328897,
356372,
},
["[DNT] Communing with Jani Clean-up"] = {
294106,
},
["金属撕咬"] = {
294107,
},
["重型刃弩"] = {
294108,
},
["震荡跳跃"] = {
294110,
294115,
},
["元素之石"] = {
294117,
},
["长子之视"] = {
294130,
},
["红色小队"] = {
294136,
295934,
295935,
},
["奥伯勒隆装备"] = {
294138,
362182,
},
["已制作战鼓"] = {
294139,
294344,
},
["拥抱疯狂"] = {
294140,
294141,
295026,
},
["原始之力：猎豹之敏"] = {
294142,
},
["X-995型机械猫"] = {
294143,
},
["继承圣骑士技能"] = {
294144,
},
["Third Choice (DNT)"] = {
294145,
},
["移除圣骑士技能"] = {
294146,
},
["扳手机器人备注"] = {
294147,
},
["Final Reset Player (DNT)"] = {
294150,
},
["自身延迟并召唤1"] = {
294153,
},
["原始之力：野兽之怒"] = {
294155,
},
["统御生物"] = {
294156,
},
["可怕的虚无"] = {
294157,
294158,
},
["原始之力：乌龟之耐"] = {
294161,
},
["Enchant Test Aura"] = {
294163,
},
["动画：跑/飞/游->走"] = {
294164,
},
["诅咒之力"] = {
294165,
350765,
355062,
358260,
},
["通往现实的传送门"] = {
294166,
},
["原始之力"] = {
294168,
371572,
371573,
371577,
371580,
},
["Meatball - Howl"] = {
294172,
},
["巨人冲锋"] = {
294173,
295932,
295933,
468884,
468904,
468912,
468926,
468929,
},
["从虚空中苏醒"] = {
294176,
294191,
294196,
},
["反抗烈焰"] = {
294180,
294227,
},
["Spark - Visual Only"] = {
294181,
403653,
},
["饥饿的软泥怪检索"] = {
294182,
},
["热键栏空槽01"] = {
294184,
},
["Jury - Swear In"] = {
294186,
294487,
},
["暮光传送"] = {
294188,
},
["热键栏空槽02"] = {
294189,
},
["热键栏空槽03"] = {
294190,
},
["学习法术空槽02"] = {
294192,
295573,
},
["机械猫激光笔"] = {
294193,
},
["法杖技能"] = {
294194,
295658,
},
["电弧波动炮"] = {
294195,
},
["黑曜石灭世者"] = {
294197,
},
["蒸汽隐匿"] = {
294198,
294201,
294212,
294215,
294267,
294270,
294272,
},
["解毒药瓶"] = {
294202,
},
["水合作用"] = {
294203,
365873,
},
["喷洒油漆"] = {
294205,
295370,
},
["小奈法"] = {
294206,
},
["铛铛"] = {
294211,
},
["Dummy Aura Spell"] = {
294217,
},
["虚空梦境"] = {
294218,
},
["Energy Cell Drained [NOT USED]"] = {
294223,
},
["熔炉践踏"] = {
294226,
294232,
294657,
384623,
},
["Portal Cosmetic"] = {
294229,
},
["朵蒂"] = {
294231,
},
["检查吸取电池"] = {
294233,
},
["激活保安塔"] = {
294235,
},
["黑暗编织"] = {
294236,
},
["刷成橙色"] = {
294248,
},
["涂成蓝色"] = {
294249,
406953,
},
["涂成绿色"] = {
294250,
318198,
406954,
},
["拾取失窃的零件"] = {
294251,
},
["树木生长"] = {
294252,
},
["颤雷牛肉干"] = {
294253,
},
["充电的火花石"] = {
294254,
},
["铁脊协议"] = {
294255,
294936,
294939,
294940,
294941,
294942,
294943,
294944,
295522,
},
["橡皮球"] = {
294256,
294710,
294712,
295535,
295538,
},
["电纹毡帽"] = {
294257,
},
["Successful Remove Aura Visual [DNT]"] = {
294258,
294259,
294260,
294261,
296620,
},
["翱翔之速"] = {
294264,
338395,
},
["严寒之曝"] = {
294265,
296570,
300549,
},
["[DNT] Working"] = {
294268,
294269,
294528,
},
["粘滑的海蛞蝓"] = {
294274,
},
["粘滑的水獭"] = {
294275,
},
["粘滑的八爪鱼"] = {
294276,
},
["粘滑的狼牙鲷"] = {
294277,
},
["粘滑的鳗鱼"] = {
294278,
},
["粘滑的狩暗者"] = {
294279,
},
["粘滑的寄居蟹"] = {
294280,
},
["运送箱子（侏儒）"] = {
294281,
},
["爪击跳跃"] = {
294283,
294284,
294286,
},
["Jury - Reaction"] = {
294285,
},
["[DNT] Suntouched"] = {
294287,
},
["爪击风暴"] = {
294288,
294289,
},
["处理废料"] = {
294290,
294291,
1213148,
1213149,
},
["获得活力"] = {
294295,
},
["秘制香料"] = {
294296,
295694,
298397,
313174,
},
["VFX Test"] = {
294299,
1244408,
1246507,
},
["偷裤子"] = {
294300,
},
["影步"] = {
294302,
294303,
294304,
294353,
294541,
294993,
295002,
297100,
363976,
},
["偷手套"] = {
294306,
},
["偷鞋子"] = {
294307,
},
["被偷的护甲"] = {
294308,
},
["Generic Pet Trigger - 120s"] = {
294309,
},
["Battle Pet - Generic - Jump Charge"] = {
294310,
},
["冷光石斑鱼"] = {
294314,
},
["冷光鳗"] = {
294318,
},
["冷光水母"] = {
294319,
},
["传送到古树之眠"] = {
294321,
},
["Enchants - Weapon - Gun - LIA"] = {
294322,
},
["找到希萨莉"] = {
294323,
},
["超级电钻"] = {
294324,
1215409,
1215410,
},
["暴躁猛推"] = {
294325,
},
["充盈精力精华"] = {
294331,
},
["锯齿鱼叉"] = {
294338,
295188,
295189,
295241,
295295,
295405,
},
["消散活力精华"] = {
294340,
},
["浸没裂片"] = {
294348,
},
["易爆废料"] = {
294349,
},
["浸没碎片"] = {
294350,
},
["召唤先祖酋长"] = {
294352,
294357,
294358,
294359,
},
["克己"] = {
294354,
},
["Jury - Reaction - Interruption"] = {
294355,
},
["罐装鲦鱼"] = {
294360,
},
["苦痛浪潮"] = {
294362,
336262,
},
["跟随踪迹"] = {
294364,
294382,
294452,
294457,
315143,
},
["高音喇叭"] = {
294367,
294374,
},
["甜瓜"] = {
294368,
294370,
294379,
294419,
},
["Enchants - Weapon - Knife - Swords - LIA"] = {
294372,
},
["寡妇之毒"] = {
294376,
},
["上古牛头人护符"] = {
294378,
},
["引领回家"] = {
294381,
295555,
},
["联盟滑翔器"] = {
294383,
},
["部落滑翔器"] = {
294384,
},
["希萨莉接手"] = {
294385,
294386,
294390,
},
["冷光研究笔记"] = {
294387,
},
["[DNT] Ping Direhorn - Place Bribe"] = {
294388,
},
["缠网炸弹"] = {
294391,
294398,
294403,
439838,
439990,
439992,
449804,
451609,
451610,
454316,
1219640,
},
["Grix Cosmetic Roar"] = {
294392,
},
["Zak'aal Cosmetic Roar"] = {
294394,
},
["[DNT] Dummy Periodic Self Ping - Check for Grass"] = {
294395,
},
["亲水性"] = {
294396,
},
["[DNT] Dummy Periodic"] = {
294397,
},
["Enchants - Weapon - Fist - LIA"] = {
294400,
},
["混乱弹幕"] = {
294401,
294402,
294405,
1293519,
1293520,
1293528,
1293529,
},
["终结法球"] = {
294410,
},
["G99.99陆行鲨"] = {
294420,
302861,
},
["Enchants - Weapon - Axe - LIA"] = {
294421,
},
["鼓胀饲料"] = {
294422,
298372,
},
["鼓胀饲料爆裂"] = {
294423,
},
["正在拖拽血眼"] = {
294425,
294474,
},
["召唤狼人"] = {
294426,
301798,
},
["Kill Credit: Ma'haat Arm Open"] = {
294427,
},
["Enchants - Weapon - Mace - LIA"] = {
294428,
},
["Regrowing - Visual"] = {
294429,
},
["NPC Interact Aura"] = {
294433,
425841,
},
["Jury - Mumble Loop - Aura - Sound Only"] = {
294435,
},
["Burning Cosmetic"] = {
294436,
},
["恶毒的凶手"] = {
294440,
},
["噬液者2已喂食"] = {
294442,
},
["噬液者3已喂食"] = {
294443,
},
["噬液者4已喂食"] = {
294445,
},
["Judge - Gavel"] = {
294446,
},
["狼接近"] = {
294450,
},
["侦测到威胁"] = {
294455,
294739,
294740,
401078,
},
["带刺的网"] = {
294456,
},
["失调"] = {
294458,
294478,
362313,
},
["美化"] = {
294459,
294467,
},
["正在被拖拽"] = {
294461,
317436,
},
["潜水恶化"] = {
294462,
},
["战利品1"] = {
294463,
},
["战利品2"] = {
294464,
},
["战利品3"] = {
294465,
},
["战利品4"] = {
294466,
},
["鲁伯特离开"] = {
294476,
},
["飘忽的思绪"] = {
294477,
294483,
},
["装备锯刃"] = {
294486,
294703,
},
["可选目标"] = {
294489,
294490,
344516,
},
["相位之沙"] = {
294493,
},
["Fight Start - Sound Only"] = {
294494,
},
["骚动"] = {
294497,
294498,
},
["盗取时间"] = {
294499,
294500,
294502,
},
["召唤跳跳兔"] = {
294501,
},
["池中腐蚀"] = {
294503,
294504,
},
["自然之火"] = {
294509,
294581,
294583,
294866,
},
["投掷甜瓜"] = {
294511,
},
["Cancel NRG-100 Auras"] = {
294513,
},
["黑暗通道"] = {
294515,
299615,
299702,
299703,
299705,
299706,
473023,
473629,
473631,
},
["迸发梦魇"] = {
294516,
},
["相位咆哮"] = {
294517,
},
["[DNT] Chained"] = {
294520,
294521,
326527,
326529,
342630,
},
["套装：拳手战服"] = {
294522,
294523,
},
["[DNT] Ball Visual"] = {
294524,
},
["黑曜石强化"] = {
294525,
304495,
},
["联盟马匹"] = {
294529,
296275,
},
["潜影妖术"] = {
294530,
},
["魂爆新星"] = {
294533,
},
["PvP Rune Rejuv Visual"] = {
294534,
},
["重铸精华"] = {
294536,
},
["移动光环-玩家移动时取消"] = {
294538,
},
["移动光环-玩家停止移动时取消"] = {
294539,
},
["“无毒”润滑剂"] = {
294540,
},
["追击！"] = {
294543,
},
["顶住！"] = {
294544,
},
["狂乱！\013\010"] = {
294546,
},
["开始移动提醒"] = {
294547,
},
["扳手风暴"] = {
294554,
294556,
294558,
294559,
},
["维护：黑角"] = {
294555,
},
["[DNT] Hatchling Daily Tracking Quest"] = {
294560,
},
["探寻魔杖"] = {
294562,
344590,
348708,
},
["心灵强化"] = {
294565,
},
["PvP Rune Cooldown Reset Visual"] = {
294566,
},
["米露恩的回春之术"] = {
294567,
},
["兽王的钢牙雷象"] = {
294568,
},
["兽王的战狼"] = {
294569,
},
["第一天"] = {
294570,
},
["毁灭溅射"] = {
294573,
},
["Portal Room Controller"] = {
294574,
},
["虚空瞬移"] = {
294575,
294596,
294612,
294614,
},
["奥伯勒隆尖刺"] = {
294578,
298363,
298379,
303842,
347944,
352102,
},
["哈提之跃"] = {
294580,
},
["充能舔舐"] = {
294582,
},
["回火！"] = {
294585,
},
["“创造梦想”清理"] = {
294586,
},
["奥伯勒隆尖刺x2"] = {
294587,
},
["奥伯勒隆尖刺x3"] = {
294588,
},
["Boiling Cauldron Cosmetic - Zandalar"] = {
294589,
},
["奥伯勒隆之风"] = {
294592,
298368,
298381,
303844,
347945,
358020,
},
["奥伯勒隆之风x2"] = {
294593,
},
["奥伯勒隆之风x3"] = {
294594,
},
["奥伯勒隆护符"] = {
294597,
298369,
298382,
303845,
347946,
},
["电化火焰"] = {
294599,
294613,
298355,
},
["奥伯勒隆护符x2"] = {
294600,
},
["奥伯勒隆护符x3"] = {
294601,
},
["奥伯勒隆蜉蝣"] = {
294602,
298371,
298384,
303847,
347947,
},
["奥伯勒隆蜉蝣x2"] = {
294603,
},
["奥伯勒隆蜉蝣x3"] = {
294604,
},
["[DNT] Hold Spear"] = {
294605,
},
["转变"] = {
294606,
294956,
295029,
},
["死亡之池"] = {
294607,
294608,
294618,
294647,
295007,
298681,
308159,
},
["奥伯勒隆毒液"] = {
294609,
298365,
298380,
303843,
347948,
358015,
},
["奥伯勒隆毒液x2"] = {
294610,
},
["奥伯勒隆毒液x3"] = {
294611,
},
["Blood Cosmetic"] = {
294615,
327480,
},
["Altering - TEST SPELL"] = {
294616,
},
["从奈萨里奥的巢穴传送（HoA场景）"] = {
294621,
295059,
},
["拳手的海滨治疗药水"] = {
294622,
},
["制造消耗品"] = {
294624,
},
["拳手的敏捷战斗药水"] = {
294625,
},
["拳手的力量战斗药水"] = {
294626,
},
["拳手的智力战斗药水"] = {
294627,
},
["召唤守护者 - 染血化身"] = {
294628,
},
["召唤守护者 - 血卫化身"] = {
294629,
},
["召唤守护者 - 湮灭化身"] = {
294630,
},
["场景传送"] = {
294631,
},
["染血化身"] = {
294632,
},
["湮灭化身"] = {
294633,
},
["血卫化身"] = {
294634,
},
["Phase: Guards Pre-Rescue"] = {
294635,
},
["Phase: Guards Post-Rescue"] = {
294636,
},
["猩红冲击"] = {
294637,
},
["Cosmetic - Custom Spell 01 Loop Aura"] = {
294641,
},
["猩红箭矢"] = {
294643,
},
["召唤废品拾荒者"] = {
294644,
},
["残忍仪式准备完毕"] = {
294646,
},
["颤栗之爪"] = {
294652,
},
["蜘蛛收割者-嘲讽"] = {
294654,
},
["[DNT] Completion Conversation"] = {
294656,
},
["蜘蛛电击"] = {
294661,
},
["蜘蛛震击"] = {
294664,
294679,
},
["鸦人流亡者奖章"] = {
294666,
},
["硬化的艾泽里特"] = {
294668,
294685,
294687,
294688,
294689,
295883,
298082,
298083,
},
["觉醒教派奖章"] = {
294671,
},
["驯服哈提"] = {
294672,
},
["热砂保护协会奖章"] = {
294675,
},
["刃牙追猎者奖章"] = {
294678,
},
["霜狼兽人奖章"] = {
294680,
},
["Boiling Cauldron Cosmetic - Kul Tiras"] = {
294682,
},
["辐射增长"] = {
294683,
},
["Cosmetic - Cauldron Fixed - Kul Tiras"] = {
294684,
},
["Game Object Force Cast"] = {
294690,
},
["正在召唤戈德林"] = {
294691,
},
["清洗鱼人脏袜子"] = {
294692,
},
["贡克神龛"] = {
294694,
},
["漫游者的祝福"] = {
294695,
},
["阿昆达神龛"] = {
294696,
},
["邦桑迪神龛"] = {
294697,
},
["吉布尔神龛"] = {
294698,
},
["卡格瓦神龛"] = {
294699,
},
["帕库神龛"] = {
294700,
},
["主教议会奖章"] = {
294702,
},
["嘲颅兽人奖章"] = {
294704,
},
["沙塔尔防御者奖章"] = {
294705,
},
["活力庇护"] = {
294706,
},
["捡起海螺"] = {
294708,
},
["冰霜烙印"] = {
294711,
295284,
302588,
},
["8.2 Junkyard Dungeon - Damaged Bot Comsetics"] = {
294713,
},
["胀气鱼"] = {
294714,
295297,
},
["剧毒烙印"] = {
294715,
295285,
302589,
},
["巢穴"] = {
294716,
366625,
367446,
},
["放屁"] = {
294717,
},
["注入艾泽拉斯之心"] = {
294718,
300948,
},
["瓶装谜团"] = {
294719,
294720,
356916,
356917,
},
["可以使用龟壳"] = {
294721,
},
["闪耀配枪"] = {
294722,
},
["伪造的硬币"] = {
294723,
},
["[DNT] Empowering"] = {
294725,
315648,
315658,
315732,
},
["奇美拉印记"] = {
294726,
294733,
294734,
294735,
},
["交互（召唤纳瓦罗格之手载具）"] = {
294727,
},
["转化有价值者"] = {
294728,
},
["纳瓦罗格之手"] = {
294729,
},
["搭乘载具-纳瓦罗格之手"] = {
294730,
},
["排队等待英雄激流堡战役"] = {
294731,
},
["超沉的石头"] = {
294732,
},
["电池动力"] = {
294744,
},
["致残切削"] = {
294745,
},
["Maw - Override Spell Power by AP"] = {
294747,
297099,
},
["罪邪争斗者的板甲战靴"] = {
294748,
294749,
294750,
},
["罪邪争斗者的板甲手套"] = {
294751,
294752,
294753,
},
["罪邪争斗者的板甲护腿"] = {
294754,
294755,
294756,
},
["罪邪争斗者的护盾"] = {
294757,
294758,
294759,
},
["罪邪争斗者的板甲护腰"] = {
294760,
294761,
294762,
},
["罪邪争斗者的板甲护臂"] = {
294763,
294764,
294765,
},
["罪邪争斗者的利剑"] = {
294766,
294767,
294768,
},
["罪邪争斗者的甲板锤"] = {
294769,
294770,
294771,
},
["罪邪争斗者的法术之刃"] = {
294772,
294773,
294774,
},
["罪邪争斗者的军刺"] = {
294775,
294776,
294777,
},
["罪邪争斗者的长戟"] = {
294778,
294779,
294780,
},
["罪邪争斗者的巫术权杖"] = {
294781,
294782,
294783,
},
["罪邪争斗者的扰动器"] = {
294784,
294785,
294786,
},
["罪邪争斗者的雷钢破坏者"] = {
294787,
294788,
294789,
},
["罪邪争斗者的蚀刻之皿"] = {
294790,
294791,
294792,
},
["罪邪争斗者的直觉法杖"] = {
294793,
294794,
294795,
},
["罪邪争斗者的皮甲长靴"] = {
294796,
294797,
294798,
},
["罪邪争斗者的皮甲手套"] = {
294799,
294800,
294801,
},
["罪邪争斗者的皮甲护腿"] = {
294802,
294803,
294804,
},
["罪邪争斗者的皮甲护腰"] = {
294805,
294806,
294807,
},
["罪邪争斗者的皮甲护臂"] = {
294808,
294809,
294810,
},
["罪邪争斗者的锁甲长靴"] = {
294811,
294812,
294813,
},
["罪邪争斗者的锁甲手套"] = {
294814,
294815,
294816,
},
["罪邪争斗者的锁甲护腿"] = {
294817,
294818,
294819,
},
["罪邪争斗者的锁甲护腰"] = {
294820,
294821,
294822,
},
["罪邪争斗者的锁甲护臂"] = {
294823,
294824,
294825,
},
["罪邪争斗者的强弓"] = {
294826,
294827,
294828,
},
["罪邪争斗者的绸缎披风"] = {
294829,
294830,
294831,
},
["罪邪争斗者的绸缎软鞋"] = {
294832,
294833,
294834,
},
["罪邪争斗者的绸缎手套"] = {
294835,
294836,
294837,
},
["罪邪争斗者的绸缎长裤"] = {
294838,
294839,
294840,
},
["罪邪争斗者的绸缎腰带"] = {
294841,
294842,
294843,
},
["罪邪争斗者的绸缎护腕"] = {
294844,
294845,
294846,
},
["地之甲壳"] = {
294849,
403681,
},
["不起眼的盆栽"] = {
294850,
},
["沉默者"] = {
294852,
},
["激活盆栽"] = {
294853,
},
["触发对话"] = {
294854,
296217,
296299,
},
["电荷绽放"] = {
294855,
294860,
},
["书法大师 - 圆圈"] = {
294857,
},
["书法大师 - 方块"] = {
294858,
},
["书法大师 - 三角"] = {
294859,
},
["Kill Credit: Keep feeding!"] = {
294861,
},
["烈油之泉"] = {
294863,
340274,
340275,
340277,
340278,
396451,
},
["一盎司重的子弹"] = {
294864,
},
["水疱药水"] = {
294872,
},
["[DNT] Summon Hatchling"] = {
294873,
317621,
},
["Lumber Mill Area Aura"] = {
294874,
},
["Tussel Tonks Arena Intro Conversation"] = {
294877,
301347,
306587,
},
["[DNT] Ping Direhorn: North"] = {
294878,
},
["Reset Last Aura Variable"] = {
294879,
},
["[DNT] Ping Direhorn: Central"] = {
294880,
},
["[DNT] Ping Direhorn: South"] = {
294881,
},
["[DNT] Digging"] = {
294883,
294885,
374521,
398733,
441900,
1304194,
},
["旋翼风暴"] = {
294884,
294890,
300159,
300160,
},
["吵得令人心烦的鱼人号角"] = {
294886,
},
["暴食者的围脖"] = {
294887,
294888,
294889,
294891,
},
["故障火花"] = {
294892,
294894,
294896,
300156,
},
["超力轰击"] = {
294897,
},
["捐献备用零件（25）-钻机2"] = {
294898,
},
["捐献能量电池（1）-钻机2"] = {
294899,
},
["建造窗口：钻机2"] = {
294900,
},
["Activate Hedge"] = {
294905,
},
["沉抑之球"] = {
294906,
294907,
294908,
294909,
294910,
294912,
294919,
294920,
294922,
298292,
298418,
298419,
298420,
300012,
300013,
},
["[DNT] Interact Aura"] = {
294921,
},
["哈提"] = {
294923,
},
["Enchants - Weapon - Glaive - LIA"] = {
294924,
},
["死亡心能"] = {
294926,
294945,
294946,
295306,
295307,
300002,
300003,
},
["沉力射击"] = {
294927,
},
["烈焰撕咬"] = {
294929,
294961,
},
["不稳定的法力珍珠"] = {
294930,
294935,
294965,
294979,
295003,
295004,
},
["克瓦迪尔"] = {
294937,
294973,
},
["[DNT] Ping Direhorn: Flower Nearby"] = {
294938,
},
["TEST - Altering (DNT)"] = {
294948,
},
["供电"] = {
294949,
},
["放下能量电池"] = {
294950,
294952,
},
["Aggro Radius Aura"] = {
294953,
},
["无惧"] = {
294955,
},
["连接伽玛型电缆"] = {
294958,
},
["拉动伽马型线缆"] = {
294959,
},
["生命心能"] = {
294964,
294966,
294969,
294970,
294972,
300004,
300005,
302847,
},
["一堆臭糊"] = {
294967,
},
["Enchants - Weapon - Polearm - LIA"] = {
294968,
},
["[DNT] Validated Event Send"] = {
294971,
295096,
302818,
321027,
321030,
},
["逃离障碍物"] = {
294975,
},
["接近软泥怪"] = {
294976,
},
["拿走我的东西"] = {
294978,
},
["放下空的能量电池"] = {
294981,
294983,
},
["潜水传动装置"] = {
294985,
},
["水母果酱"] = {
294986,
294994,
},
["放下备用零件"] = {
294987,
294988,
},
["废废"] = {
294989,
},
["Enchants - Weapon - Staff  - LIA"] = {
294992,
},
["钻探"] = {
294995,
294999,
},
["熔炉结束"] = {
294997,
},
["血腥斩杀者"] = {
295008,
295009,
},
["动画：飞->游"] = {
295010,
},
["绞肉"] = {
295013,
},
["铁头装扮"] = {
295014,
},
["埃匹希斯聚焦碎片"] = {
295017,
},
["嗅盐"] = {
295018,
},
["艾泽里特过载"] = {
295019,
299990,
302922,
},
["眼凝"] = {
295022,
},
["灌木焚烧者9000型"] = {
295028,
295030,
},
["纳迦"] = {
295031,
},
["喷洒柴油"] = {
295032,
295034,
295035,
},
["铁匠蜷缩"] = {
295033,
},
["[DNT] Pilot Boat"] = {
295036,
},
["火刃旗帜"] = {
295037,
},
["携带中"] = {
295038,
317297,
339364,
365923,
365939,
365946,
},
["召唤充能的迅足"] = {
295039,
},
["下一层"] = {
295040,
305481,
305494,
305626,
321251,
321274,
321673,
321678,
323473,
326313,
326322,
326360,
326362,
326367,
326368,
326369,
326370,
326371,
326372,
326373,
326374,
326412,
326413,
326420,
326421,
326422,
326423,
326424,
326425,
326427,
326428,
326650,
326651,
327128,
327129,
327632,
327633,
327634,
327635,
327636,
327637,
327638,
327639,
327640,
327641,
327642,
327643,
327644,
327645,
327665,
327666,
327667,
327668,
327669,
327670,
327671,
327672,
327678,
327679,
327681,
327682,
327684,
327685,
327686,
327687,
327688,
327689,
327690,
327691,
329186,
329188,
329190,
329191,
329194,
329195,
329196,
329198,
329199,
331222,
333006,
333007,
333008,
341213,
341231,
341234,
341703,
341704,
341705,
341706,
341707,
341708,
342673,
344019,
344020,
344237,
344238,
344250,
344251,
344252,
344253,
344254,
344255,
344258,
344259,
344260,
344261,
344262,
344263,
344264,
344265,
344268,
344269,
344270,
344271,
344272,
344273,
344274,
344275,
344276,
344277,
344278,
344279,
344280,
344281,
344282,
344283,
344284,
344285,
344286,
344287,
344288,
344289,
344290,
344291,
344293,
344294,
344295,
344296,
344297,
344298,
344299,
344300,
344367,
344368,
344369,
344370,
344371,
344372,
344373,
344374,
344605,
344728,
344842,
348341,
348342,
348343,
348344,
348345,
348346,
348347,
348348,
348690,
348951,
348952,
350338,
350660,
352019,
352021,
352022,
352023,
352025,
352026,
352028,
352029,
352030,
352031,
352032,
352034,
352035,
352036,
352038,
352039,
352040,
352041,
352042,
352043,
352044,
352045,
352046,
352048,
357742,
359580,
359630,
359631,
359632,
359633,
359634,
359635,
361867,
361870,
361871,
361872,
361874,
361875,
361876,
361877,
362232,
362236,
362237,
362238,
362239,
362240,
362241,
362242,
362243,
362244,
362245,
362246,
362247,
362248,
362249,
362250,
362251,
362252,
362253,
362254,
362255,
362256,
362257,
362258,
363788,
367372,
},
["维修传送道标"] = {
295041,
},
["染邪酒具"] = {
295042,
},
["武器2"] = {
295043,
},
["召唤压缩海洋"] = {
295044,
296238,
424067,
424071,
},
["压缩海洋"] = {
295045,
},
["永生之触"] = {
295046,
295047,
295048,
295098,
295119,
295129,
295308,
298412,
298414,
298415,
298416,
299984,
299988,
},
["Deep in the Core - Deepholm Arrival Credit"] = {
295060,
295061,
},
["魔法骰子"] = {
295062,
},
["星系智慧"] = {
295064,
},
["周期性能量获取"] = {
295065,
299956,
306936,
319661,
322803,
},
["大型幻灭心能"] = {
295067,
},
["幻灭心能丰饶"] = {
295068,
},
["增幅幻灭心能"] = {
295070,
},
["强大幻灭心能"] = {
295071,
},
["幻灭心能口袋"] = {
295072,
},
["幻灭心能背包"] = {
295073,
},
["Smash Pillar (DNT)"] = {
295074,
},
["Tesla Coil Visuals"] = {
295075,
},
["源血"] = {
295078,
295117,
295132,
295137,
295165,
295166,
298627,
299333,
305694,
},
["幻灭心能之云"] = {
295080,
295081,
295083,
295085,
295095,
},
["阴翳视线药水"] = {
295084,
},
["终极拘押"] = {
295086,
295089,
295100,
},
["[DNT] Ping Direhorn"] = {
295088,
295617,
},
["鞭笞脊背"] = {
295090,
},
["[DNT] Ping Direhorn: Thrash Spine"] = {
295091,
},
["氤氲思绪"] = {
295092,
},
["鲍恩"] = {
295097,
},
["穿透黑暗"] = {
295099,
},
["沃金之锋奖章"] = {
295101,
},
["先知之手奖章"] = {
295102,
},
["暂缓步调"] = {
295109,
295150,
},
["优雅躲避"] = {
295110,
},
["[DNT] Flower"] = {
295111,
},
["闪耀的奖赏"] = {
295112,
},
["闪耀之刃"] = {
295113,
},
["源血碎片"] = {
295114,
309562,
},
["Thumper Thump - Big Add"] = {
295115,
},
["召唤大虫子"] = {
295116,
},
["传送到奥格瑞玛地下堡垒"] = {
295121,
295122,
295300,
},
["穆勒尔就在附近"] = {
295124,
},
["召唤穆勒尔"] = {
295125,
},
["缩小并再生（5秒）"] = {
295126,
},
["坚韧神经"] = {
295127,
},
["疏浚活力"] = {
295131,
295134,
},
["噬灭之唤"] = {
295133,
295141,
},
["[DNT] Fire Bow at Target"] = {
295135,
},
["致命弹幕"] = {
295138,
295144,
295159,
296551,
298122,
298484,
},
["黑曜石人偶"] = {
295139,
},
["腐蚀状态"] = {
295140,
},
["护盾手镯"] = {
295145,
},
["Enchant Golem Ritual Buff (DNT)"] = {
295146,
},
["反射装甲"] = {
295147,
},
["维修运输中继器"] = {
295148,
},
["超越死亡"] = {
295149,
1289360,
},
["协助店主"] = {
295152,
},
["原油喷吐"] = {
295153,
295172,
},
["深渊踏行者"] = {
295154,
295167,
295221,
},
["世界血脉共鸣"] = {
295160,
295186,
295206,
295208,
295209,
295210,
298606,
298607,
298609,
298611,
298628,
299334,
313310,
},
["渗流震荡"] = {
295161,
},
["恐惧领域"] = {
295173,
},
["虚空环绕"] = {
295174,
1253234,
1253238,
},
["恶意捆绑"] = {
295175,
295178,
},
["虚空反冲"] = {
295176,
432805,
1254248,
1255700,
},
["油坑"] = {
295177,
},
["移除鱼叉"] = {
295180,
},
["点燃焦油"] = {
295181,
},
["正在骇入中和者中继器"] = {
295184,
},
["噬渊鼠缰绳"] = {
295185,
295187,
295190,
342780,
},
["建造窗口：烈焰炮塔2"] = {
295191,
},
["建造窗口：烈焰炮塔3"] = {
295192,
},
["不死契约"] = {
295193,
295198,
295199,
295245,
295608,
295638,
},
["建造窗口：烈焰炮塔4"] = {
295194,
},
["建造窗口：烈焰炮塔5"] = {
295195,
},
["建造窗口：烈焰炮塔6"] = {
295196,
},
["建造窗口：烈焰炮塔7"] = {
295197,
},
["捐献货币（100）-烈焰炮塔2"] = {
295200,
},
["捐献货币（100）-烈焰炮塔3"] = {
295201,
},
["捐献货币（100）-烈焰炮塔4"] = {
295202,
},
["捐献货币（100）-烈焰炮塔5"] = {
295203,
},
["Contribute Currency (100) - Flame Turret 6 [DNT]"] = {
295204,
},
["Contribute Currency (100) - Flame Turret 7 [DNT]"] = {
295205,
},
["中和运输中继器"] = {
295207,
},
["鱼人恐怖"] = {
295218,
},
["深海潜袭"] = {
295224,
295237,
},
["_JKL - Aura Stacking Test"] = {
295227,
},
["Spider Tank Tesla Coil Visuals"] = {
295230,
},
["_JKL - Aura Stacking Test - Summon"] = {
295232,
},
["_JKL - Aura Stacking Test - Button"] = {
295233,
},
["蹂躏伤口"] = {
295242,
},
["我是海螺"] = {
295247,
},
["谵妄领域"] = {
295249,
},
["聚焦之虹的精华"] = {
295253,
298618,
298620,
298621,
298623,
},
["淹溺之潮"] = {
295254,
295257,
295279,
295280,
},
["[DNT] Training"] = {
295255,
295256,
342539,
342542,
382105,
382107,
},
["聚能艾泽里特射线"] = {
295258,
295261,
295262,
295263,
295264,
295272,
295273,
299336,
299338,
299564,
},
["关闭机械兽"] = {
295259,
},
["激活机械兽"] = {
295265,
295266,
298600,
},
["增益"] = {
295267,
338379,
},
["羊膜流液"] = {
295274,
},
["[DNT] Ping Direhorn: Accept"] = {
295275,
},
["羊水喷发"] = {
295276,
298459,
},
["无法触碰"] = {
295277,
295278,
},
["污秽具象"] = {
295287,
},
["锈栓美酒生成器"] = {
295288,
},
["碎屑手榴弹"] = {
295290,
295294,
295302,
298094,
298095,
299109,
299525,
299534,
299562,
},
["海螺掉落"] = {
295292,
},
["Cancel Movie"] = {
295314,
},
["Tesla Coil Beam Cosmetic (C to A)"] = {
295316,
295326,
},
["虚空烈焰"] = {
295318,
1242815,
1257572,
1257573,
1257578,
1257583,
1257646,
},
["Tesla Coil Beam Cosmetic (A to B)"] = {
295321,
},
["Kill Credit: Brinestone Shards collected"] = {
295322,
},
["碎裂心智"] = {
295327,
308340,
344662,
344663,
344664,
391090,
391092,
},
["[DNT] Ascension"] = {
295329,
},
["传送到血色大厅"] = {
295330,
449426,
},
["Book and Pen Visual"] = {
295331,
},
["碾压回响"] = {
295332,
300817,
304829,
},
["深暗领域"] = {
295335,
298192,
},
["Small Tesla Coil Cosmetic Zap"] = {
295340,
},
["Summon Guardian - Bloodshed Recorder"] = {
295344,
},
["Maintained Summon Guardian - Bloodshed Recorder"] = {
295345,
},
["溢流"] = {
295346,
299704,
299713,
422815,
422820,
422821,
},
["溢流寒霜"] = {
295348,
295415,
438600,
438611,
},
["Cancel All Phases (Encounter Reset)"] = {
295361,
},
["机械兽能量背包"] = {
295362,
},
["铁甲霜爪狼"] = {
295386,
},
["血肋战马"] = {
295387,
},
["[DNT] Ritual Participation"] = {
295388,
295406,
296717,
},
["[DNT] Credit - Ritual of Ascension"] = {
295389,
},
["湮灭之矛"] = {
295391,
295392,
295393,
295394,
295395,
},
["Brush With Death - Scene Complete/Canceled (DNT)"] = {
295400,
},
["鳗鱼串"] = {
295402,
303788,
},
["大地之盾冲击"] = {
295407,
},
["险恶赐福"] = {
295408,
295501,
295504,
295505,
295508,
295513,
297572,
},
["苦楚"] = {
295410,
295413,
},
["水手结界"] = {
295411,
295423,
296456,
},
["溢流毒液"] = {
295417,
295421,
},
["传送：戈尔科瓦尔"] = {
295424,
},
["墨黑降诞"] = {
295426,
295448,
295581,
295591,
296249,
296298,
296318,
296319,
296332,
296333,
296343,
296345,
296346,
296347,
296349,
296358,
296359,
296361,
296362,
296363,
296364,
296366,
296367,
296368,
296369,
296373,
296860,
},
["不羁痛楚"] = {
295427,
295428,
295866,
},
["短暂活力"] = {
295430,
295431,
},
["扳手机器人探测器"] = {
295434,
},
["取回鱼叉"] = {
295435,
},
["肆意侵吞"] = {
295440,
295962,
297668,
},
["心智锁链"] = {
295444,
295480,
295495,
295498,
295537,
295539,
295550,
295642,
},
["幻痛"] = {
295446,
295450,
295527,
296154,
467941,
468019,
},
["套装：不朽之途铠甲"] = {
295447,
},
["狼群形态"] = {
295449,
},
["Miju - Blood Bolt Cosmetic - Rune 01 (DNT)"] = {
295451,
},
["Miju - Blood Bolt Cosmetic - Rune 02 (DNT)"] = {
295452,
},
["Miju - Blood Bolt Cosmetic - Rune 03 (DNT)"] = {
295453,
},
["Miju - Blood Bolt Cosmetic - Rune 04 (DNT)"] = {
295454,
},
["乐于助人的路人第2部分"] = {
295455,
},
["捐献能量电池（1）-回收设备"] = {
295456,
},
["对自己造成相当于生命值25%的伤害"] = {
295457,
},
["A Test of Quills - Rune 02 Active Cosmetic (DNT)"] = {
295460,
},
["A Test of Quills - Rune 03 Active Cosmetic (DNT)"] = {
295461,
},
["A Test of Quills - Rune 04 Active Cosmetic (DNT)"] = {
295462,
},
["[DNT] Ping Direhorn: Milestone Complete"] = {
295463,
},
["套装：永恒追猎链甲"] = {
295464,
},
["[DNT] Grant Rep + Flag Tracking Quest"] = {
295466,
},
["Tarragrue Cosmetic"] = {
295467,
},
["Cancel Golem Ritual Aura (DNT)"] = {
295468,
},
["套装：无眠缚梦战甲"] = {
295471,
},
["模型比例40%"] = {
295472,
},
["模型比例-30%"] = {
295473,
295565,
},
["A Test of Quills - Kill Credit Aura - Rune Cosmetics (DNT)"] = {
295474,
295476,
},
["模型比例35%"] = {
295475,
295564,
},
["[DNT] Juvenile Growth Bar"] = {
295477,
},
["清除炉石冷却时间"] = {
295478,
},
["A Test of Quills - Boss Kill Credit"] = {
295481,
},
["召唤中"] = {
295482,
295486,
295487,
295488,
307730,
317656,
317666,
329659,
341652,
341656,
341659,
343489,
350572,
371417,
},
["Golem Destroyed (DNT)"] = {
295483,
},
["A Test of Quills - Spawn Avatar of the Bloodguard (DNT)"] = {
295485,
},
["A Test of Quills - Spawn Avatar of Oblivion (DNT)"] = {
295489,
},
["A Test of Quills - Spawn Avatar of Bloodshed (DNT)"] = {
295490,
},
["A Test of Quills - Spawn Avatar of Sacrifice (DNT)"] = {
295491,
},
["Summon Avatar - Bloodguard (DNT)"] = {
295494,
},
["Golem Turns Evil (DNT)"] = {
295502,
},
["[DNT] Feed Direhorn"] = {
295503,
295598,
},
["治疗马克"] = {
295514,
},
["Relearn Engineering Quests - Tool of the Trade (DNT)"] = {
295515,
},
["Relearn Inscription Quests - Tool of the Trade (DNT)"] = {
295516,
},
["攀登塔楼"] = {
295518,
305167,
},
["哈提湿巾"] = {
295523,
},
["鲍文"] = {
295549,
},
["Digging Through the Past - Zooey Inksprocket Place Book"] = {
295551,
},
["幽灵战马"] = {
295556,
},
["模块比例-20%"] = {
295566,
},
["安全区"] = {
295569,
353117,
370481,
370482,
},
["剑盾技能"] = {
295572,
},
["电化的蛋"] = {
295578,
295585,
},
["Stage 2 Area Trigger End [DNT]"] = {
295588,
},
["套装：宁静缚魂法衣"] = {
295589,
},
["Stage 2 Area Trigger End Cancel [DNT]"] = {
295590,
},
["[DNT] Facing Straight"] = {
295592,
},
["[DNT] Facing Right"] = {
295593,
},
["[DNT] Facing Rear"] = {
295594,
},
["[DNT] Facing Left"] = {
295595,
},
["Mototender Egg Zap"] = {
295596,
},
["[DNT] Solar Beam at Beacon"] = {
295599,
},
["Begin Tutorial (DNT)"] = {
295600,
},
["霜毒标枪"] = {
295601,
295616,
295619,
295731,
},
["[DNT] Ping Statues"] = {
295603,
},
["Obliterate"] = {
295604,
},
["Scene Witnessed"] = {
295605,
295911,
296286,
},
["剧毒箭"] = {
295607,
295622,
295703,
295705,
295719,
345494,
345495,
1215660,
},
["深海珊瑚荚"] = {
295610,
},
["深海珊瑚气体"] = {
295612,
},
["深海珊瑚苗"] = {
295614,
},
["血鳍之怒"] = {
295625,
296415,
},
["噬渊宝箱"] = {
295627,
295628,
295629,
295630,
},
["调试宝箱"] = {
295631,
},
["装备盾牌"] = {
295646,
390587,
426047,
},
["周期-根据等级变化更新区域光环"] = {
295648,
},
["装备腰带"] = {
295649,
},
["取消愤怒层数"] = {
295650,
295651,
},
["增加"] = {
295652,
},
["Choose Sword or Staff (DNT)"] = {
295653,
},
["收到锤"] = {
295656,
},
["收到魔法之杖"] = {
295657,
295659,
},
["返回区域"] = {
295660,
},
["装备战袍"] = {
295661,
},
["装备手套"] = {
295662,
},
["Create Haste Rune Buff Area Trigger"] = {
295663,
},
["选择3个武器"] = {
295665,
},
["恩佐斯的燃烧幻象"] = {
295666,
300261,
305075,
},
["收到奥法之杖延迟"] = {
295673,
},
["收到奥法之杖"] = {
295674,
},
["制造战利品"] = {
295683,
302978,
},
["收到步枪延迟"] = {
295684,
},
["收到步枪"] = {
295685,
},
["收到魔杖延迟"] = {
295686,
},
["收到魔杖"] = {
295687,
},
["支援技能"] = {
295688,
},
["收到斧子延迟"] = {
295691,
},
["收到斧子"] = {
295692,
},
["Shadowy Ghost Visual (Red)"] = {
295713,
},
["螺栓钢"] = {
295716,
},
["解锁熔炉"] = {
295726,
297321,
},
["压缩海洋钓鱼"] = {
295727,
},
["心之熔炉"] = {
295728,
305161,
305229,
305230,
305231,
305232,
305233,
316858,
},
["制造宝箱"] = {
295729,
295823,
296159,
296313,
302790,
310973,
326782,
326785,
},
["携带宝箱"] = {
295730,
296158,
310856,
326780,
326784,
},
["金色雕像"] = {
295732,
},
["战斗风格切换"] = {
295739,
},
["职责切换"] = {
295740,
},
["强化虚无屏障"] = {
295746,
300015,
300016,
},
["虚无粹源"] = {
295747,
295748,
295844,
295845,
295846,
296000,
297384,
298281,
298282,
298284,
467233,
467286,
467287,
467289,
467291,
},
["虚无屏障"] = {
295749,
295750,
295842,
296061,
300018,
300020,
},
["暗礁狂犬病"] = {
295752,
},
["每日包装材料追踪任务"] = {
295753,
},
["净化者烈焰"] = {
295754,
295755,
300707,
316599,
},
["不息之步引擎"] = {
295756,
295783,
295785,
295787,
295788,
295828,
295898,
295899,
295900,
295901,
295927,
299359,
299360,
299361,
299364,
},
["Flag Quest Complete: Jewel of the Tides (H) (55578) (DNT)"] = {
295757,
},
["Flag Quest Complete: Cracking the Surface (H) (55579) (DNT)"] = {
295758,
},
["Flag Quest Complete: High Prospect (H) (55580) (DNT)"] = {
295759,
},
["Flag Quest Complete: Sun-Speckled Dunes (A) (55581) (DNT)"] = {
295760,
},
["Flag Quest Complete: Not All That Glitters (A) (55582) (DNT)"] = {
295761,
},
["急速引擎"] = {
295762,
},
["Flag Quest Complete: Out With the Old (A) (55583) (DNT)"] = {
295763,
},
["爆击引擎"] = {
295764,
},
["Flag Quest Block: Shrine of Storms Block (A) (DNT)"] = {
295765,
},
["精通引擎"] = {
295767,
},
["Flag Quest Block: Shrine of the Eventide Block (A) (DNT)"] = {
295768,
},
["Flag Quest Block: Shrine of the Sea Block (A) (DNT)"] = {
295770,
},
["Flag Quest Block: Shrine of the Dawning Block (H) (DNT)"] = {
295771,
},
["Flag Quest Block: Shrine of the Sands Block (H) (DNT)"] = {
295772,
},
["Flag Quest Block: Shrine of Nature Block (H) (DNT)"] = {
295774,
},
["水舞长枪"] = {
295779,
295799,
295808,
},
["开始决斗"] = {
295780,
447063,
447065,
464146,
464147,
},
["Kyrian Prisoner - Visibility and Conversation"] = {
295782,
305478,
},
["Post TRC Conversation"] = {
295784,
},
["[DNT] Beam Tracker"] = {
295789,
},
["[DNT] Beam Tracker Cancel"] = {
295790,
},
["命运逆位"] = {
295791,
304872,
},
["Alliance Introduction (DNT)"] = {
295792,
},
["丢出鱼饵"] = {
295793,
},
["鱼饵"] = {
295794,
296017,
300479,
377850,
},
["漫毒之血"] = {
295796,
},
["[DNT] Beacon Participation"] = {
295797,
295798,
},
["Frozen Blood Energize"] = {
295800,
},
["预先隐藏界面"] = {
295801,
},
["[DNT] Credit - Beacon 01"] = {
295802,
},
["Frozen Blood Power Burn"] = {
295803,
},
["漫毒之血能量"] = {
295804,
},
["漫毒之血能量燃烧"] = {
295805,
},
["取消过场，触发一切"] = {
295806,
},
["灵云之池"] = {
295809,
},
["Corroded Coilbearer Visual"] = {
295813,
},
["精神崩裂"] = {
295814,
295815,
295817,
295819,
295821,
295829,
295831,
295908,
295909,
301068,
301106,
301112,
301113,
},
["Corroded Coilbot Visual"] = {
295820,
},
["导雷脉冲"] = {
295822,
},
["Post Intro Conversation"] = {
295824,
315773,
318334,
318432,
},
["弧光电流"] = {
295825,
298413,
298421,
303440,
303441,
305048,
305857,
307167,
307224,
448249,
456027,
},
["光之火盆"] = {
295833,
338707,
338709,
},
["生命之凝力"] = {
295834,
295836,
295837,
295838,
295839,
295892,
299312,
299313,
299314,
299315,
299354,
299357,
},
["艾泽里特突刺"] = {
295835,
295856,
302555,
},
["艾泽拉斯守护者"] = {
295840,
295841,
295843,
295855,
299355,
299358,
300091,
300566,
302335,
302337,
302352,
303347,
303349,
},
["Post Grizzek Conversation"] = {
295847,
},
["[DNT] Credit - Beacon 02"] = {
295848,
},
["[DNT] Credit - Beacon"] = {
295849,
},
["Post Iggy Conversation"] = {
295853,
},
["蜕下的壳"] = {
295858,
305066,
},
["投石车移动速度"] = {
295859,
296979,
},
["Ghost Chains (DNT)"] = {
295864,
},
["投石车武器"] = {
295865,
},
["A Test of Quills - Update Interactions"] = {
295868,
},
["护送守卫"] = {
295876,
},
["Summon Bag of Cloth (DNT)"] = {
295880,
},
["Risen Ghoul Self Dummy Passive"] = {
295881,
},
["潜伏图腾"] = {
295885,
},
["Kyrian Escort - Visibility and Conversation"] = {
295886,
},
["Intro - Neri Go Home"] = {
295890,
},
["解散奈莉"] = {
295891,
},
["[DNT] Push Scarab Loot"] = {
295905,
},
["远古风暴"] = {
295907,
295916,
295920,
295921,
296341,
296342,
300307,
},
["Play Scene Meet Other Faction (Horde)"] = {
295910,
},
["Ping Chromie"] = {
295913,
},
["[DNT] Emerge"] = {
295917,
296603,
315358,
317432,
410131,
455650,
1213245,
1314959,
1314992,
},
["老鼠！"] = {
295929,
295930,
},
["Cancel Conversationl [DNT]"] = {
295936,
295937,
296494,
296496,
298342,
298464,
},
["歼灭射线"] = {
295939,
296043,
303246,
},
["先知训诫"] = {
295948,
},
["烁壳蛋液"] = {
295949,
},
["[DNT] Wave Event Participation"] = {
295955,
295956,
},
["[DNT] Credit - Seal the Tomb"] = {
295958,
},
["净化区域"] = {
295960,
386635,
412601,
},
["Twilight Credit"] = {
295961,
296242,
},
["崩毁之护"] = {
295963,
298391,
308204,
},
["奇特的瘴气"] = {
295965,
295967,
298393,
308201,
},
["Killing Time - Begin Boss Fight (DNT)"] = {
295968,
},
["保护幻灭心能"] = {
295969,
295971,
},
["摧毁宝典"] = {
295970,
},
["Expedition Gyrocopter - Exit at Start"] = {
295972,
},
["Piercing Gaze of N'Zoth [DNT]"] = {
295975,
},
["Brush With Death - Scene Begin Setup (DNT)"] = {
295977,
},
["艾泽拉斯的回响"] = {
295978,
295980,
},
["Brush With Death - Client Scene Cover Spell (DNT)"] = {
295979,
},
["Remove Summon Aura [DNT]"] = {
295981,
},
["Remove Taxi Aura [DNT]"] = {
295986,
},
["坦克混战"] = {
295989,
295990,
},
["迟缓之力"] = {
295991,
355802,
},
["Starting [DNT]"] = {
295993,
},
["Kill Credit: Chum collected"] = {
295996,
},
["金坚之冠"] = {
295997,
308203,
},
["金坚"] = {
295998,
},
["腐蚀谵妄"] = {
295999,
296014,
296015,
},
["Expedition Gyro Copter - Exit at End"] = {
296002,
},
["红龙军团的祝福"] = {
296008,
297204,
},
["Ride Taxi"] = {
296009,
447077,
463681,
463697,
},
["[DNT] Fire Effect"] = {
296010,
313235,
},
["癫狂惊惧"] = {
296012,
296018,
296021,
296022,
302504,
},
["[DNT] Fire Tracker"] = {
296013,
},
["[DNT] Ship Burned"] = {
296016,
296058,
},
["Seam Stress - Delormi Freed Phase Aura (DNT)"] = {
296020,
},
["歼灭冲击"] = {
296025,
},
["多雨天气"] = {
296026,
},
["续能水晶"] = {
296027,
},
["征服者之捷"] = {
296033,
296438,
},
["正义执政官"] = {
296034,
296441,
},
["唤引武装"] = {
296035,
296440,
},
["守护屏障"] = {
296036,
296038,
296104,
299542,
310425,
310442,
310443,
312130,
313001,
},
["征伐扫荡"] = {
296040,
296437,
},
["Step 1 Move 1 (grudging)"] = {
296041,
},
["Step 1 Move 1 (Diplomatic) [DNT]"] = {
296044,
},
["Step 1 Move 1 (Prideful) [DNT]"] = {
296045,
},
["Step 1 Move 1 (Warning) [DNT]"] = {
296046,
},
["永恒之潮"] = {
296050,
296059,
296062,
296065,
296067,
299514,
299515,
299516,
299517,
299523,
299878,
299879,
},
["正义之基"] = {
296053,
},
["探索者之歌"] = {
296057,
},
["法力过载"] = {
296072,
296074,
296075,
299522,
299624,
299875,
299876,
},
["黑暗脉动"] = {
296078,
296085,
303971,
303972,
303978,
328137,
437025,
437476,
437489,
437533,
441395,
441885,
},
["正义之翼"] = {
296079,
},
["时空奇思"] = {
296081,
296089,
296091,
296102,
296103,
299506,
299507,
299508,
299509,
299518,
299519,
299885,
299887,
},
["刷新横扫"] = {
296082,
},
["[DNT] Speed Up"] = {
296083,
},
["神智破碎"] = {
296084,
},
["学习双武器"] = {
296088,
},
["[DNT] Summon Adds 01"] = {
296090,
},
["共鸣：裁罚者的毅力"] = {
296092,
},
["Cosmetic - Nightmare Aura"] = {
296093,
},
["救赎之灵"] = {
296097,
},
["召唤受折磨的灵魂"] = {
296099,
},
["伊莉斯·逐星的服装"] = {
296100,
},
["收到塔盾延迟"] = {
296107,
},
["收到塔盾"] = {
296108,
},
["一堆漂浮物"] = {
296110,
},
["传送到麦卡贡（招股湾）"] = {
296111,
},
["老旧的大靴子"] = {
296112,
296113,
},
["靴子打击"] = {
296114,
},
["理智将失"] = {
296115,
},
["雷诺·杰克逊的服装"] = {
296116,
},
["强力劲敌——全能与对话"] = {
296117,
},
["Shade Boss 01 - Visibility and Conversation"] = {
296118,
},
["传送到赞达拉港（麦卡贡附属）"] = {
296119,
},
["自然施放（全局）"] = {
296121,
420836,
},
["纠缠的渔网"] = {
296122,
296123,
},
["翡翠强化"] = {
296126,
298161,
},
["共鸣：裁罚者的封锁"] = {
296127,
},
["坚韧横扫"] = {
296129,
},
["共鸣：裁罚者的精通"] = {
296132,
},
["碾压之翼"] = {
296133,
},
["Boss Spawn - Sound Only"] = {
296134,
319486,
319958,
319959,
319960,
344970,
},
["存续之井"] = {
296136,
296138,
296184,
296192,
296193,
298305,
298346,
298348,
298349,
299524,
299526,
299527,
299528,
299530,
299935,
299936,
},
["稀有金属收集器"] = {
296137,
},
["颤兽之心"] = {
296140,
347975,
},
["死亡的知识"] = {
296141,
},
["透金矿层"] = {
296143,
296144,
296145,
},
["透金矿脉"] = {
296147,
296148,
296149,
},
["喷涌冲击"] = {
296150,
299957,
299960,
299961,
299962,
299994,
301079,
301083,
301084,
301087,
301094,
301096,
301098,
301099,
301104,
301107,
301110,
301115,
301116,
301118,
301120,
},
["复仇利矛"] = {
296151,
},
["共鸣：元首的意志"] = {
296152,
},
["Circle Test"] = {
296153,
},
["迅捷之矛"] = {
296156,
},
["充能长矛"] = {
296157,
298320,
298422,
298425,
300605,
301078,
321009,
321034,
321088,
322137,
324663,
328462,
328463,
328466,
333887,
334207,
342652,
},
["共鸣：元首的敌意"] = {
296160,
},
["治愈之矛"] = {
296161,
},
["拉出海草"] = {
296164,
},
["稀有金属飞弹3"] = {
296165,
},
["炉石新手冷却时间"] = {
296166,
},
["海草射线"] = {
296167,
},
["kramer test spell2 - crit buff"] = {
296168,
},
["灵魂长矛"] = {
296170,
},
["稀有金属（备用零件）飞弹1"] = {
296171,
},
["General Trigger 17 to Dogs [DNT]"] = {
296173,
},
["投掷浆果"] = {
296174,
1249627,
1255235,
},
["跪下搬运桶（艾泽里特）"] = {
296175,
},
["瓦解屏障"] = {
296176,
},
["火焰充能"] = {
296177,
374673,
403670,
406716,
},
["躲闪充能"] = {
296179,
},
["跪下搬运艾泽里特"] = {
296180,
},
["闪烁充能"] = {
296181,
},
["共鸣：征服者之路"] = {
296183,
},
["风选充能"] = {
296185,
},
["凶暴处决"] = {
296186,
},
["稀有金属飞弹1"] = {
296187,
296311,
},
["跪下搬运炸弹堆"] = {
296188,
},
["平分活力"] = {
296190,
},
["跪下搬运卡亚可乐"] = {
296191,
},
["跪下搬运引擎（钢铁部落）"] = {
296194,
},
["喷气设备（无火焰）"] = {
296196,
},
["喷气设备（只有火焰）"] = {
296198,
},
["Cancel All Carry Auras"] = {
296205,
},
["天使之光"] = {
296206,
},
["艾欧娜尔之种"] = {
296207,
296211,
296212,
299939,
299940,
305500,
},
["艾泽拉斯之心精华"] = {
296208,
298554,
},
["警戒机器人"] = {
296215,
296218,
296219,
296227,
296443,
296445,
296446,
},
["触发警戒机器人"] = {
296216,
296444,
},
["橙色爆炸"] = {
296222,
},
["活力导管"] = {
296223,
296225,
296228,
296229,
296230,
296232,
296233,
299550,
299551,
299552,
299554,
299559,
299560,
299951,
299954,
299955,
299958,
299959,
303460,
303463,
303472,
304722,
314008,
314018,
314022,
},
["绿色爆炸"] = {
296224,
},
["果汁"] = {
296226,
},
["活力导管（未使用）"] = {
296231,
},
["Color Hater Attacker Ping"] = {
296236,
},
["色彩怀恨者攻击玩家"] = {
296237,
},
["未经压缩"] = {
296239,
},
["屠猎者坠毁"] = {
296244,
},
["战鼓（赞达拉）"] = {
296248,
},
["传送至暮色森林"] = {
296251,
},
["深渊之光火把"] = {
296252,
},
["Severed Thread - Conversation 01 (DNT)"] = {
296253,
},
["毒鳍龙剧毒"] = {
296254,
296897,
},
["兄弟的帮助"] = {
296256,
},
["打开恐惧领域"] = {
296257,
},
["Large Tesla Coils Area Trigger and Periodic"] = {
296258,
},
["净化图腾"] = {
296265,
},
["Severed Thread - Conversation 02 (DNT)"] = {
296268,
},
["Severed Thread - Conversation 03 (DNT)"] = {
296269,
},
["镜子护符"] = {
296271,
296273,
},
["统御轰击"] = {
296272,
},
["召唤普朗克"] = {
296274,
},
["共鸣：执政官的全能"] = {
296277,
},
["反侵入传送"] = {
296279,
},
["无限执政官"] = {
296280,
},
["炽热执政官"] = {
296282,
},
["召唤被腐化的元素"] = {
296283,
296293,
296312,
},
["坚韧执政官"] = {
296284,
},
["召唤按钮"] = {
296285,
},
["Play Scene To Announce Boss Fight Start"] = {
296287,
},
["狂怒执政官"] = {
296288,
},
["狂怒堆叠"] = {
296289,
},
["共鸣：执政官的飞行"] = {
296290,
},
["拥抱正义"] = {
296291,
},
["被重击"] = {
296297,
},
["返回现实"] = {
296300,
},
["莫洛戈的神奇之帽"] = {
296301,
296435,
},
["学习魔杖"] = {
296302,
},
["Hunter-Killer Arena Visual"] = {
296304,
},
["棱光碎屑"] = {
296307,
},
["棱光之魂"] = {
296309,
},
["掠夺来的心能单元"] = {
296316,
},
["激活欧米茄破坏者"] = {
296323,
},
["完美愿景"] = {
296325,
296326,
296327,
296328,
297736,
297737,
297738,
297739,
297745,
297866,
297868,
297869,
298084,
298130,
299296,
299297,
299298,
299299,
299368,
299370,
302585,
302656,
302657,
303342,
303344,
303345,
304185,
},
["取消愤怒"] = {
296329,
},
["月之明澈"] = {
296334,
296475,
},
["触发光环"] = {
296335,
296352,
},
["警告与警惕"] = {
296336,
},
["Large Tesla Coil - Nearby Player Visual"] = {
296339,
},
["强迫驾驶者切换至座位2"] = {
296351,
},
["征服灵体"] = {
296355,
},
["Maintain Summon Guardian - Avatar of Sacrifice (DNT)"] = {
296357,
},
["侦查宫殿"] = {
296360,
300994,
303749,
305280,
},
["征服精华"] = {
296365,
},
["Totem of Concealment Trigger [DNT]"] = {
296370,
},
["征服灵魂"] = {
296372,
296374,
},
["Maintain Summon Guardian - Avatar of Oblivion (DNT)"] = {
296376,
},
["Maintain Summon Guardian - Avatar of Bloodshed (DNT)"] = {
296377,
},
["Post Duel Conversation [DNT]"] = {
296378,
296689,
},
["Maintain Summon Guardian - Avatar of Bloodguard (DNT)"] = {
296379,
},
["Award PvP Participation Currency 500"] = {
296381,
},
["大型电磁圈能量槽"] = {
296382,
},
["大型电磁圈能量槽充能"] = {
296384,
},
["加密的电台接收器"] = {
296386,
},
["一次性收音机"] = {
296387,
},
["电击昏迷强化"] = {
296390,
},
["Play Exit RTC (horde) [DNT]"] = {
296394,
},
["[DNT] Ship Burned Tracker"] = {
296397,
},
["[DNT] Check Ships"] = {
296403,
},
["[DNT] Raider Ships Participation"] = {
296404,
296405,
},
["[DNT] Credit - Raider Ships Burned"] = {
296407,
},
["风暴怨灵"] = {
296408,
},
["Kill Credit - Visitor 3 - Clue"] = {
296409,
296519,
296520,
296521,
},
["召唤芬利·莫格顿爵士"] = {
296410,
296411,
},
["召唤血鳍哨卫"] = {
296416,
},
["奥寒风暴"] = {
296419,
296421,
304068,
304070,
},
["召唤血鳍占水师"] = {
296425,
},
["奥寒冲击"] = {
296428,
296430,
296449,
304065,
304066,
304067,
},
["自然一些"] = {
296429,
},
["虚空之浴"] = {
296439,
},
["能量束缚"] = {
296450,
330884,
330894,
},
["暴食追踪"] = {
296452,
402914,
403039,
426662,
426663,
},
["无影无形"] = {
296454,
341907,
341918,
},
["轻而易举"] = {
296458,
},
["飓风陷阱"] = {
296459,
296460,
296462,
296506,
296508,
296509,
300098,
},
["Greasemonkey Skysneaker - Player (Reverse Cast)"] = {
296461,
},
["轮机隐天者骑乘"] = {
296463,
},
["增援中继器"] = {
296464,
299937,
301351,
302165,
302166,
302169,
302272,
303552,
303553,
303554,
},
["传送至祖达萨海港（使用载具）"] = {
296466,
},
["交互（召唤轮机隐天者）"] = {
296467,
},
["破碎珊瑚"] = {
296470,
296471,
},
["[DNT] Growth Stages"] = {
296472,
},
["大祭司的传承"] = {
296485,
313892,
},
["二次天气变化"] = {
296486,
296574,
},
["终极抉择"] = {
296493,
},
["暗影之刃的传承"] = {
296499,
313836,
},
["大领主的传承"] = {
296502,
313843,
},
["战争领主的传承"] = {
296503,
313857,
},
["屠魔者的传承"] = {
296504,
313821,
},
["死亡领主的传承"] = {
296507,
313850,
},
["恐怖爬行者"] = {
296510,
319417,
319440,
319443,
329238,
329239,
345414,
346862,
346863,
},
["电磁圈"] = {
296511,
305038,
305040,
305041,
454912,
},
["超级炸弹9000型"] = {
296513,
},
["意志突破"] = {
296515,
},
["[DNT] Reality Boss FX"] = {
296516,
},
["区域封锁机器人电池寿命"] = {
296517,
},
["饥饿爪击"] = {
296525,
296593,
320803,
},
["鹰身人攻击"] = {
296526,
},
["[DNT] Credit - Sun Prophet Epaphos"] = {
296527,
},
["鹰身人攻击传送"] = {
296528,
},
["[DNT] Credit - Menepthah the Warbringer"] = {
296529,
},
["[DNT] Credit - Kames, Blade of the Dawn"] = {
296530,
},
["生命值降低"] = {
296531,
1280600,
},
["“原子”Mk.II型自爆"] = {
296533,
296541,
304719,
},
["增生珊瑚"] = {
296534,
296554,
296555,
296556,
296569,
299584,
299689,
302858,
440424,
},
["[DNT] Credit - Minor Interact"] = {
296535,
316413,
},
["[DNT] Credit - Major Interact"] = {
296536,
316434,
},
["Standard Ghost Visual + FX"] = {
296538,
},
["旋叶剧毒"] = {
296539,
},
["消耗理智"] = {
296540,
},
["[DNT] Credit - Small Treasure"] = {
296542,
319591,
},
["[DNT] Credit - Large Treasure"] = {
296543,
},
["海潮之拳"] = {
296546,
296566,
},
["锥壳护甲"] = {
296547,
},
["Imp Despawn"] = {
296557,
},
["附着静电"] = {
296560,
},
["超能护盾"] = {
296571,
},
["Destroying Tumor Credit"] = {
296572,
},
["PvP Rune Rejuv Visual (New)"] = {
296579,
},
["Summon Rejuv Power Up"] = {
296580,
},
["PvP Rune Berserking Visual (New)"] = {
296582,
},
["PvP Rune Speed Visual (New)"] = {
296583,
},
["Summon Berserking Power Up"] = {
296584,
},
["Summon Speed Power Up"] = {
296585,
},
["PvP Rune Haste Visual (New)"] = {
296588,
},
["PvP Rune Defense Visual (New)"] = {
296589,
},
["Summon Haste Power Up"] = {
296591,
},
["Summon Defense Power Up"] = {
296592,
},
["鲸鲨快速通道"] = {
296594,
305379,
},
["BAWLD-371"] = {
296595,
296597,
},
["[DNT] Rumbling Earth"] = {
296604,
296619,
},
["鼓（巨怪）"] = {
296605,
},
["Update Phases - The Stuff Dreams Are Made Of"] = {
296612,
297205,
303386,
},
["清理碎片"] = {
296615,
},
["[DNT] Check Scorplings"] = {
296616,
},
["Cosmetic - Stand and Drink Breakable (Zandalari Bottle)"] = {
296617,
},
["Cancel Cleansing Shards Aura"] = {
296618,
},
["格罗尔进入"] = {
296621,
},
["深渊勾爪"] = {
296623,
},
["被刺穿"] = {
296624,
445864,
449857,
450172,
451572,
1253879,
1265842,
1266621,
},
["[DNT] Ping Device"] = {
296628,
},
["传送到麦卡贡（部落潜水艇）"] = {
296630,
},
["Enforcer Aura"] = {
296634,
},
["组装"] = {
296635,
298060,
299619,
307281,
358278,
359607,
359716,
360521,
366956,
370297,
370298,
370299,
401085,
405896,
471342,
1213755,
1213756,
1214328,
1214329,
1272083,
1272104,
},
["Destroying Statue Credit"] = {
296638,
},
["拉出藤蔓"] = {
296639,
381850,
412032,
413970,
414125,
414226,
1288383,
},
["符文石飞弹"] = {
296640,
},
["鞭笞者藤蔓射线"] = {
296642,
413987,
429600,
441534,
},
["鞭笞飞溅"] = {
296643,
414141,
430012,
1270904,
1271190,
},
["时光置换"] = {
296644,
299137,
299138,
299139,
299894,
},
["部署区域封锁机器人"] = {
296645,
302167,
304805,
304859,
304861,
},
["正在控制守护者"] = {
296649,
296652,
},
["升级（快）"] = {
296655,
},
["升级（慢）"] = {
296656,
},
["交互（骑乘喷气设备到海滩）"] = {
296657,
297451,
},
["喷气设备（有火焰）"] = {
296658,
},
["取消：喷气设备（有火焰）"] = {
296659,
},
["翻滚涟漪"] = {
296662,
296671,
296688,
296913,
404819,
404821,
404829,
404830,
},
["移动条"] = {
296666,
},
["倾向律法"] = {
296667,
},
["潜伏附肢"] = {
296669,
296670,
296674,
},
["Loyalist Post Duel Conversation [DNT]"] = {
296672,
},
["Stage 5 Area Trigger [DNT]"] = {
296675,
},
["Stage 5 Area Trigger Cancel [DNT]"] = {
296676,
},
["传送到大漩涡"] = {
296681,
},
["传送出大漩涡"] = {
296682,
},
["共鸣：粉碎践踏"] = {
296683,
},
["炽燃审判"] = {
296684,
},
["喷气设备（有火焰-从载具施放）"] = {
296685,
},
["取消：喷气设备（有火焰-从载具施放）"] = {
296686,
},
["交互（骑乘喷气设备到潜水艇）"] = {
296690,
},
["Jailer Boss 02 - Visibility and Conversation"] = {
296694,
},
["Shade Boss 02 - Visibility and Conversation"] = {
296695,
},
["震颤回响"] = {
296698,
},
["狂风猛击"] = {
296701,
304098,
},
["洪荒圣火"] = {
296702,
},
["权力制衡"] = {
296704,
296716,
},
["8.2 Junkyard Dungeon - Teleport Effect"] = {
296719,
},
["交互（召唤守护者圆盘）"] = {
296720,
},
["守护者圆盘"] = {
296721,
},
["搭乘载具-守护者圆盘"] = {
296722,
},
["[DNT] Solar Channel Omni"] = {
296723,
},
["Telonis' Prized Leather - Aggressive Faction (DNT)"] = {
296724,
},
["壶蔓猛击"] = {
296725,
},
["锋利的珊瑚"] = {
296726,
296752,
302534,
},
["[DNT] Solar Channel Directed"] = {
296727,
},
["Sheza's Prized Leather - Aggressive Faction (DNT)"] = {
296728,
},
["传送：高塔尖顶"] = {
296730,
297103,
},
["电磁圈防御系统"] = {
296731,
},
["治疗地卜师"] = {
296749,
},
["拆解鱼"] = {
296750,
},
["突破极限"] = {
296755,
304396,
},
["理智破坏者"] = {
296756,
},
["物品升级"] = {
296758,
297032,
306008,
306011,
306012,
},
["日灼猎隼"] = {
296759,
},
["引导艾泽拉斯之心"] = {
296760,
296761,
296763,
296765,
296766,
296776,
298076,
},
["Balance of Power"] = {
296767,
296768,
},
["沉重触须"] = {
296769,
296854,
296857,
296873,
},
["玩家即时演算动画：纯净圣母、麦格尼和巨龙"] = {
296771,
296772,
},
["玩家即时演算动画：麦格尼致敬"] = {
296773,
296775,
},
["奥术导管"] = {
296774,
297938,
301647,
301648,
},
["太阳王之怒"] = {
296778,
321866,
},
["太阳王的选民"] = {
296779,
},
["玉珑下凡"] = {
296783,
},
["Summon Mechaspider - Test Drive"] = {
296787,
},
["机轮车W型"] = {
296788,
304162,
},
["Cancel Mechaspider - Test Drive"] = {
296789,
},
["充气护蹄"] = {
296790,
296863,
299971,
301413,
},
["赤精之恩"] = {
296793,
299726,
},
["希望之焰"] = {
296794,
426958,
429604,
429633,
436975,
},
["权力平衡"] = {
296795,
296797,
},
["队列"] = {
296796,
306470,
306471,
306473,
1305941,
1305942,
},
["疯狂：黑暗恐惧"] = {
296798,
},
["热忱凝视"] = {
296799,
},
["“原子”诱捕模块"] = {
296801,
296803,
},
["召唤赤精"] = {
296802,
},
["拉穆卡恒军旗"] = {
296804,
296806,
296808,
},
["领地剧毒"] = {
296807,
296812,
296836,
296853,
},
["疯狂：畏惧死亡"] = {
296809,
},
["Titanic Forging - Check Demon Creator Range (DNT)"] = {
296811,
},
["Titanic Forging - Periodic Demon Creator Range Check (DNT)"] = {
296813,
},
["朱鹤的祝福"] = {
296814,
},
["Titanic Forging - Ping Despawn (DNT)"] = {
296816,
},
["砮皂下凡"] = {
296818,
296819,
296820,
},
["紧急刹车"] = {
296825,
296826,
},
["[DNT] Sealing Tomb"] = {
296828,
},
["Reclamation Device Threat Aura"] = {
296830,
},
["周期性威胁"] = {
296831,
},
["立即消灭自己"] = {
296832,
326096,
455323,
1253906,
1255709,
},
["癫狂教条"] = {
296833,
296834,
},
["丧魂"] = {
296835,
},
["舒心驭手骑甲"] = {
296837,
299293,
300027,
301411,
324735,
},
["Check Repair Cost (DNT)"] = {
296843,
},
["暗影生成"] = {
296844,
297007,
},
["装备已修复"] = {
296845,
},
["压迫光环"] = {
296846,
296847,
},
["狂热裁决"] = {
296850,
296851,
296852,
},
["最高速度"] = {
296855,
},
["麦卡贡 - 机甲蛛追踪光环"] = {
296858,
},
["Remove a Stack of Mechagon- Mechaspider Tracking Aura"] = {
296859,
},
["阅读信件"] = {
296862,
},
["加兹鲁维的藏身处"] = {
296867,
},
["速效生长"] = {
296868,
369920,
},
["Kill Credit - Brake"] = {
296869,
},
["异生爆发"] = {
296870,
},
["暮光静滞"] = {
296871,
300648,
},
["Start Move Event [DNT]"] = {
296872,
},
["召唤斯卡基特"] = {
296878,
296917,
299857,
},
["召唤“锤子”杰克"] = {
296879,
297554,
299859,
},
["召唤轮机工程师1"] = {
296880,
},
["召唤轮机工程师2"] = {
296881,
},
["召唤轮机工程师3"] = {
296882,
},
["Cosmetic - Attack1H (Target Parry)"] = {
296885,
1213247,
1253041,
},
["Personal Clone Desummon (DNT)"] = {
296889,
},
["Generic Ping Current Target (Same Creator)"] = {
296891,
},
["Generic Ping Current Target (Same Creator) - Throw Dynamite"] = {
296893,
},
["不羁能量"] = {
296894,
302465,
349918,
},
["Shell Game Chest Aura"] = {
296899,
},
["Place Wood Cover (DNT)"] = {
296919,
},
["Cosmetic - Reading Blueprint Breakable"] = {
296922,
},
["开启生长室"] = {
296923,
},
["Cosmetic - Using Microscope Breakable (Goblin Female)"] = {
296924,
},
["“原子”眼花缭乱"] = {
296925,
296927,
296928,
},
["艾泽里特弧光"] = {
296930,
296938,
296939,
296940,
296941,
296942,
296943,
296944,
297229,
},
["[DNT] Test Set - Alliance Banner"] = {
296932,
},
["[DNT] Dragon Flight"] = {
296934,
},
["[DNT] Test Set - Alliance Accessory Right"] = {
296936,
},
["[DNT] Test Set - Alliance Accessory Left"] = {
296937,
},
["Generic Ping AOE 100 (Same Creator)"] = {
296945,
},
["实体化全息影像"] = {
296946,
},
["[DNT] Test Set - Alliance Accessory Back"] = {
296948,
},
["[DNT] Test Set - Horde  Banner"] = {
296949,
},
["[DNT] Test Set - Horde Accessory Right"] = {
296950,
},
["[DNT] Test Set - Horde Accessory Left"] = {
296951,
},
["[DNT] Test Set - Horde Accessory Back"] = {
296953,
},
["[DNT] Test Set - Rogue Accessory Right"] = {
296960,
},
["潜能奥术"] = {
296962,
296971,
305190,
},
["导电墨汁"] = {
296963,
296964,
302491,
302565,
302597,
},
["Clear Shell Aura"] = {
296965,
},
["强化熔炉"] = {
296966,
296968,
296998,
296999,
297009,
300966,
301199,
301200,
304967,
304968,
422939,
},
["Warning"] = {
296969,
},
["摧残灵魂"] = {
296978,
},
["[DNT] Test Set - Rogue Accessory Back"] = {
296980,
},
["玩具"] = {
296982,
296989,
},
["制造玩具"] = {
296984,
},
["嘴里的玩具"] = {
296985,
300563,
},
["召唤玩具"] = {
296986,
},
["全部消失"] = {
296987,
445908,
},
["拿上玩具"] = {
296991,
},
["[DNT] Ping Kirin Tor 1"] = {
296993,
},
["[DNT] Ping Kirin Tor 2"] = {
296994,
},
["[DNT] Ping Kirin Tor 3"] = {
296995,
},
["[DNT] Ping Kirin Tor BOSS"] = {
296996,
},
["[DNT] Test Set - Rogue  Banner"] = {
296997,
},
["[DNT] Test Set - Fishing Banner"] = {
297004,
},
["[DNT] Ping Sparring Targets"] = {
297005,
},
["寻找平民"] = {
297006,
},
["[DNT] Ping Kalec 1"] = {
297008,
},
["传送到希利苏斯"] = {
297010,
297269,
297270,
301590,
301591,
316727,
321713,
321714,
460271,
},
["去其他地方"] = {
297011,
},
["缚于现实"] = {
297013,
},
["巢父吼叫"] = {
297016,
},
["打破苦痛锁链"] = {
297022,
},
["苦痛锁链"] = {
297023,
297036,
297038,
297104,
},
["穿刺之眼"] = {
297027,
},
["Battle Ring Robot Defeated Credit"] = {
297029,
297030,
},
["死亡宝珠"] = {
297041,
297046,
297047,
297111,
321360,
},
["“饿了没”点心桌"] = {
297048,
297105,
297106,
297107,
},
["召唤风暴火花"] = {
297049,
297052,
297062,
304193,
},
["Start RP Event [DNT]"] = {
297055,
298338,
298344,
},
["纯白雕像"] = {
297060,
},
["瑟拉斯之眼"] = {
297061,
},
["斯伦的药剂"] = {
297067,
},
["制造能量核心结构图"] = {
297068,
},
["[DNT] Test Set - Fishing Accessory Back"] = {
297069,
},
["[DNT] Test Set - Fishing Accessory Right"] = {
297071,
},
["镇压弱小"] = {
297072,
297073,
297076,
},
["芬芳的鱼汤"] = {
297074,
297075,
297077,
},
["麦贡门的“机无霸”"] = {
297078,
297079,
297080,
},
["烘焙港口山药"] = {
297081,
297082,
297083,
},
["深炸咸肉饼"] = {
297084,
297085,
297086,
},
["干肉条"] = {
297087,
297088,
297089,
},
["鞍座降落伞"] = {
297090,
300031,
301409,
},
["[DNT] Test Set - Fishing Accessory Left"] = {
297094,
},
["[DNT] Test Set - Rogue Accessory Left"] = {
297101,
},
["[DNT] Blue Dragon"] = {
297102,
},
["仇敌之血"] = {
297108,
297120,
297122,
297969,
297970,
297971,
298182,
298183,
298273,
298277,
299039,
},
["[DNT] Phase Shift"] = {
297109,
297112,
1239683,
1297368,
},
["自动屏幕抖动"] = {
297110,
368230,
1275674,
1304446,
},
["力量结界"] = {
297113,
297306,
299178,
300551,
300828,
300829,
},
["[DNT] Green Dragon"] = {
297123,
},
["[DNT] Purple Dragon"] = {
297124,
},
["[DNT] Red Dragon"] = {
297125,
},
["[DNT] Ping Kalec 2"] = {
297129,
},
["复仇狂乱"] = {
297131,
297138,
},
["防御性反制机关"] = {
297133,
299428,
300996,
303941,
},
["[DNT] Ping Kalec 3"] = {
297136,
},
["[DNT] Test Set - No Banner"] = {
297141,
},
["[DNT] Test Set - No Accessory Back"] = {
297142,
},
["[DNT] Test Set - No Accessory Right"] = {
297143,
},
["[DNT] Test Set - No Accessory Left"] = {
297144,
},
["观战者"] = {
297145,
299996,
299998,
299999,
300000,
363287,
},
["浸血"] = {
297147,
297162,
297168,
297177,
297178,
298274,
298275,
},
["巢母的召唤"] = {
297149,
297151,
},
["光明强化"] = {
297150,
},
["被抛弃的护身符"] = {
297154,
},
["虚空魔杖"] = {
297155,
},
["锈废漂移者"] = {
297157,
},
["深渊野兽"] = {
297158,
},
["建造窗口：钻机3"] = {
297167,
},
["层数过渡效果"] = {
297170,
},
["投掷样本"] = {
297171,
},
["理智几乎丧失"] = {
297173,
},
["逆位宝珠"] = {
297175,
297180,
297182,
297183,
297186,
297188,
297189,
297191,
},
["捐献备用零件（25）-钻机3"] = {
297179,
},
["套上鞍座"] = {
297193,
443898,
443899,
},
["潮湿拍击"] = {
297194,
430149,
},
["翡翠烈焰"] = {
297195,
},
["皇家扈从"] = {
297196,
},
["酒保"] = {
297197,
},
["艾泽里特辐射"] = {
297201,
297203,
297206,
366703,
},
["易爆焚烧"] = {
297202,
297213,
297245,
313271,
},
["束缚无信者"] = {
297207,
297211,
297214,
297221,
297223,
297232,
297233,
},
["重获理智"] = {
297209,
},
["召唤小型虚空元素"] = {
297215,
},
["捐献能量电池（1）-钻机3"] = {
297216,
},
["倾向力量"] = {
297217,
},
["倾向魔法"] = {
297218,
},
["心智已收集"] = {
297219,
},
["扭曲闪电"] = {
297220,
},
["释放毒气"] = {
297230,
},
["[DNT] Charge Barrier"] = {
297235,
},
["黑暗之吻"] = {
297236,
297268,
297271,
},
["无尽饥饿图腾"] = {
297237,
},
["珊瑚复生"] = {
297238,
302836,
302844,
302851,
302855,
},
["[DNT] Ping Barricade"] = {
297239,
},
["心智复原"] = {
297241,
305074,
313478,
},
["号角刺击"] = {
297242,
297418,
},
["残渣气体"] = {
297244,
297252,
},
["失落之心已收集"] = {
297247,
},
["[DNT] AI Cast Ping"] = {
297253,
},
["失落之心面容"] = {
297258,
297260,
},
["水之弃绝"] = {
297267,
},
["冷光液体"] = {
297273,
},
["召唤冷光液体"] = {
297274,
},
["阿莱克斯塔萨的仪式"] = {
297275,
},
["麦琳瑟拉的仪式"] = {
297276,
},
["卡雷苟斯的仪式"] = {
297277,
},
["黑角的仪式"] = {
297278,
},
["取消仪式光环"] = {
297279,
},
["释放鲍文"] = {
297280,
},
["克罗米的仪式"] = {
297281,
},
["黏糊糊的海草"] = {
297282,
},
["黑色幼龙的召唤"] = {
297285,
},
["撤退协议"] = {
297286,
302460,
302493,
304218,
306465,
306466,
306552,
306553,
311020,
311036,
311042,
311043,
312522,
},
["熔炉调和"] = {
297289,
},
["失落之心的视野"] = {
297291,
},
["荆棘甲壳"] = {
297292,
297304,
},
["Summon Admiral Garrick Guardian (DNT)"] = {
297295,
305596,
305660,
305661,
305749,
344382,
344383,
},
["召唤守护者鲁伯特"] = {
297296,
298935,
},
["召唤守护者布洛克"] = {
297297,
297298,
},
["囫囵饮下"] = {
297303,
},
["潮汐腐蚀"] = {
297307,
},
["窃取活力"] = {
297310,
1301641,
1301644,
},
["Push Conversation"] = {
297317,
},
["能量强化！"] = {
297318,
},
["狂热爆发"] = {
297319,
297320,
297323,
300500,
301807,
301808,
},
["猛烈爆发"] = {
297325,
},
["[DNT] Flying Barriers"] = {
297328,
297329,
},
["召唤哨卫"] = {
297331,
},
["油腻的地狱火"] = {
297339,
},
["抛掷巨大的石头"] = {
297340,
297341,
},
["[DNT] Summoned Vehicle"] = {
297342,
},
["等级6光环"] = {
297343,
297474,
297507,
297604,
297634,
297675,
},
["等级7光环"] = {
297344,
297475,
297508,
297605,
297635,
297676,
},
["等级8光环"] = {
297345,
297476,
297509,
297606,
297636,
297677,
},
["等级9光环"] = {
297346,
297478,
297510,
297607,
297637,
297678,
},
["等级10光环"] = {
297347,
297479,
297511,
297608,
297638,
297679,
},
["等级11光环"] = {
297348,
297480,
297513,
297609,
297639,
297680,
},
["等级12光环"] = {
297349,
297481,
297514,
297610,
297640,
297681,
},
["等级13光环"] = {
297350,
297482,
297515,
297611,
297641,
297682,
},
["等级14光环"] = {
297351,
297483,
297520,
297612,
297642,
297683,
},
["等级15光环"] = {
297352,
297484,
297521,
297613,
297643,
297684,
},
["等级16光环"] = {
297353,
297485,
297522,
297614,
297644,
297685,
},
["[DNT] N'Zoth Effect"] = {
297354,
},
["等级17光环"] = {
297355,
297486,
297523,
297615,
297645,
297686,
},
["等级18光环"] = {
297356,
297487,
297524,
297616,
297646,
297687,
},
["等级19光环"] = {
297357,
297488,
297525,
297617,
297647,
297688,
},
["等级20光环"] = {
297359,
297489,
297526,
297618,
297649,
297690,
},
["等级21光环"] = {
297360,
297490,
297527,
297619,
297650,
297691,
},
["等级22光环"] = {
297361,
297491,
297528,
297620,
297651,
297692,
},
["等级23光环"] = {
297362,
297492,
297529,
297621,
297652,
297693,
},
["等级24光环"] = {
297363,
297493,
297530,
297622,
297653,
297694,
},
["等级25光环"] = {
297364,
297494,
297531,
297623,
297654,
297695,
},
["生死心能"] = {
297365,
298286,
298287,
298288,
},
["等级26光环"] = {
297366,
297495,
297532,
297624,
297655,
297696,
},
["等级27光环"] = {
297367,
297496,
297533,
297625,
297657,
297697,
},
["等级28光环"] = {
297368,
297497,
297534,
297626,
297658,
297698,
},
["等级29光环"] = {
297369,
297498,
297535,
297627,
297659,
297699,
},
["等级30光环"] = {
297370,
297499,
297536,
297628,
297660,
297700,
},
["命运逆转"] = {
297371,
339495,
339498,
1219323,
},
["强力命运逆转"] = {
297372,
},
["列阵"] = {
297373,
297377,
298022,
298050,
303123,
303179,
303180,
303182,
303199,
303203,
303227,
303245,
303247,
408811,
408813,
408838,
},
["注入心之熔炉"] = {
297374,
},
["救世之魂"] = {
297375,
297546,
297547,
297935,
297961,
297964,
297965,
298184,
298309,
298312,
299149,
},
["命运决意"] = {
297376,
},
["品尝美酒"] = {
297379,
298012,
303241,
},
["召唤孵巢"] = {
297381,
297400,
1307133,
1307135,
},
["阵列崩塌"] = {
297385,
298070,
},
["主要结界设置"] = {
297386,
},
["心智下降"] = {
297387,
},
["油腻之池"] = {
297389,
},
["已进入幻象"] = {
297394,
297408,
307783,
},
["穴居人击退与死亡"] = {
297395,
},
["胡乱投掷手雷"] = {
297399,
297401,
298874,
298875,
},
["终焰者5000"] = {
297405,
},
["虔诚之灵"] = {
297411,
297412,
297542,
297544,
298185,
298302,
298304,
310530,
316007,
319919,
},
["列阵无效"] = {
297419,
},
["托卡利之怒"] = {
297420,
297422,
},
["穴居人跳跃冲锋"] = {
297424,
},
["暴风城的幻象"] = {
297427,
},
["游泳"] = {
297428,
303487,
333688,
403075,
},
["苏拉玛标枪"] = {
297432,
297434,
301995,
303748,
},
["Spell Visual [DNT]"] = {
297433,
},
["[DNT] Barrier Trigger"] = {
297435,
297436,
},
["艾什凡女勋爵法术选择"] = {
297437,
},
["海螺Vis"] = {
297438,
},
["海螺无Vis"] = {
297439,
304380,
},
["Cosmetic - Fence Aura"] = {
297441,
},
["棍棒上的诱饵"] = {
297445,
},
["龙息精华"] = {
297446,
},
["汲咬之齿"] = {
297447,
},
["[DNT] Phase Aura"] = {
297448,
428304,
429756,
429761,
429852,
1230336,
1230357,
1237216,
1243329,
1243330,
1248081,
1281703,
1281704,
},
["[DNT] Voluntary Dismount"] = {
297449,
297450,
297452,
297453,
},
["尖针"] = {
297454,
},
["[DNT] Despawn All"] = {
297462,
},
["点焊机"] = {
297463,
297467,
},
["火箭背包（火焰+动画——大地精）"] = {
297464,
},
["搞定他们！"] = {
297465,
},
["[DNT] Abandon Ping"] = {
297468,
},
["等级1光环"] = {
297469,
297501,
297599,
297629,
297661,
},
["等级2光环"] = {
297470,
297503,
297600,
297630,
297669,
},
["等级3光环"] = {
297471,
297504,
297601,
297631,
297670,
},
["等级4光环"] = {
297472,
297505,
297602,
297632,
297671,
},
["等级5光环"] = {
297473,
297506,
297603,
297633,
297674,
},
["找到奈露"] = {
297502,
},
["美味的香肠"] = {
297517,
},
["找到艾拉兹敏王子"] = {
297518,
298190,
},
["剧烈火焰"] = {
297537,
297539,
390530,
458775,
458778,
},
["雷电之王的魔棒"] = {
297545,
},
["找到鲍文"] = {
297550,
},
["找到杉德尔"] = {
297552,
},
["收集剧毒"] = {
297559,
},
["托卡利的子嗣"] = {
297560,
},
["海螺外部隐藏"] = {
297561,
},
["吃香肠"] = {
297563,
297963,
303240,
},
["Ring of Hostility"] = {
297568,
},
["Ethereal Transmorpher"] = {
297571,
},
["鱼人工作"] = {
297573,
},
["颤兽之牙"] = {
297576,
297577,
297579,
300318,
},
["机械侏儒状态"] = {
297581,
},
["Cast Ice [DNT]"] = {
297583,
},
["服从或受苦"] = {
297585,
303124,
},
["承受折磨"] = {
297586,
329383,
},
["艾泽里特武器"] = {
297587,
298310,
299734,
299738,
299739,
299740,
299741,
303450,
},
["护送单位框架"] = {
297589,
},
["撞击被窃取的科技"] = {
297596,
297597,
},
["出列"] = {
297648,
297656,
297672,
297673,
303121,
312811,
312824,
312826,
},
["轻微钳夹"] = {
297662,
412669,
},
["猛烈钳夹"] = {
297665,
1214246,
},
["\"Smelly's Luckydo\" Phase"] = {
297667,
},
["充能之击能量槽"] = {
297689,
297701,
},
["已捐献给发射台"] = {
297702,
},
["范围消灭进度发射台"] = {
297703,
},
["捐献货币（20）-发射台1"] = {
297704,
},
["建造窗口：发射台1"] = {
297705,
},
["捐献货币（20）-发射台2"] = {
297707,
},
["捐献货币（20）-发射台3"] = {
297708,
},
["捐献货币（20）-发射台4"] = {
297709,
},
["捐献货币（20）-发射台5"] = {
297710,
},
["捐献货币（20）-发射台6"] = {
297711,
},
["捐献货币（20）-发射台7"] = {
297712,
},
["建造窗口：发射台2"] = {
297714,
},
["建造窗口：发射台3"] = {
297715,
},
["建造窗口：发射台4"] = {
297716,
},
["建造窗口：发射台5"] = {
297717,
},
["建造窗口：发射台6"] = {
297718,
},
["建造窗口：发射台7"] = {
297719,
},
["征服者的镣铐"] = {
297721,
297722,
},
["快步护蹄"] = {
297729,
299712,
301412,
},
["锈栓火箭背包"] = {
297735,
1299345,
},
["垂钓翁的踏水板"] = {
297744,
297871,
299583,
},
["克里奇召唤"] = {
297802,
},
["增加得分"] = {
297815,
},
["虚空喷涌"] = {
297819,
1231935,
1239677,
1264531,
1264532,
1264569,
1278983,
1282587,
1282625,
1287354,
},
["毒性粘液"] = {
297821,
297913,
298223,
},
["Void Crash [DNT]"] = {
297824,
297827,
297828,
297830,
},
["线圈猛击"] = {
297825,
297826,
},
["强能火花"] = {
297831,
297832,
297836,
297851,
301947,
301949,
304047,
},
["附魔的盗贼工具"] = {
297833,
},
["剧毒波浪"] = {
297834,
437704,
438475,
438481,
441740,
457981,
464669,
464673,
},
["清理皮肉"] = {
297837,
297839,
388952,
388953,
},
["面对疯狂"] = {
297838,
297845,
},
["适应虚空"] = {
297840,
},
["召唤超大型蹦蹦"] = {
297847,
},
["寒晶秘环"] = {
297849,
},
["熔化碎片射击"] = {
297853,
297855,
},
["召唤废铁火炮"] = {
297856,
},
["废铁箭矢"] = {
297858,
},
["殴底的轰炸器"] = {
297860,
297974,
},
["肾上腺素爆发"] = {
297863,
},
["散落的线圈"] = {
297864,
297865,
},
["来抓我！"] = {
297867,
297881,
},
["召唤Ub3r线圈"] = {
297870,
},
["准备抓取"] = {
297874,
},
["莫比斯移植"] = {
297876,
297877,
297878,
298838,
},
["沸腾的能量"] = {
297882,
297883,
297899,
},
["道路相位光环"] = {
297888,
},
["幼崽训练"] = {
297889,
},
["海泳喷射器"] = {
297890,
297891,
},
["海绵投掷"] = {
297894,
},
["诅咒之心"] = {
297898,
297900,
297907,
342239,
342252,
343416,
343421,
},
["消毒喷雾"] = {
297901,
297904,
298133,
},
["Final Decree Visual"] = {
297905,
},
["隐藏的纳迦"] = {
297906,
},
["见证攻击"] = {
297908,
},
["饱受煎熬"] = {
297912,
},
["Stand Alone Decree Visual"] = {
297915,
},
["Obey or Suffer Decree Visual"] = {
297916,
},
["Deferred Sentence Decree Visual"] = {
297917,
},
["Form Ranks Decree Visual"] = {
297918,
},
["Repeat Performance Decree Visual"] = {
297919,
},
["瓦格里信物"] = {
297921,
},
["藤壶屏障"] = {
297923,
},
["视线"] = {
297933,
299860,
299862,
},
["渴望"] = {
297934,
304260,
},
["痛苦的回忆"] = {
297937,
304267,
324831,
326824,
326833,
327432,
},
["虚空饱和"] = {
297939,
},
["准备鱼叉"] = {
297940,
},
["遥控电路继断器"] = {
297941,
},
["[DNT] Ping Bee"] = {
297943,
298015,
},
["玩家离开了地下城"] = {
297946,
},
["[DNT] Send Event: Fly In"] = {
297948,
297949,
},
["盟友携带"] = {
297950,
},
["惩罚投掷"] = {
297953,
297955,
297956,
297957,
297958,
306071,
},
["取消毒性粘液"] = {
297954,
},
["虚空投影"] = {
297959,
1299284,
},
["宣读法令"] = {
297960,
},
["疯狂具象"] = {
297962,
},
["吞噬奥伯勒隆装备"] = {
297966,
},
["召唤格里恩护卫"] = {
297967,
297968,
},
["Eye of Fire Scene (DNT)"] = {
297973,
},
["洪水魔杖"] = {
297977,
},
["[DNT] Seat Preparation"] = {
297978,
},
["8.2 - Mission - Darkmoon Faire - Contest - Cooldown"] = {
297979,
},
["哽噎指示条"] = {
297980,
303051,
303232,
},
["吐出"] = {
297982,
374765,
},
["法令：终审判决"] = {
297984,
},
["奥伯勒隆吞噬者"] = {
297988,
},
["急速之符"] = {
297989,
297994,
298016,
},
["毁灭撞击"] = {
297990,
297992,
},
["全能之符"] = {
297991,
297993,
297999,
},
["精通之符"] = {
297995,
298001,
298002,
},
["玩家位置"] = {
297996,
297997,
},
["标出鲁伯特和布洛克"] = {
297998,
},
["Kill Credit - Brok"] = {
298004,
},
["麦卡贡市政油厂"] = {
298007,
},
["爆击之符"] = {
298009,
298010,
298011,
},
["延迟乘客1"] = {
298019,
},
["辟邪肩甲"] = {
298020,
},
["撤销施法骑乘座位3"] = {
298023,
},
["延迟乘客3"] = {
298024,
},
["重槌捕掠"] = {
298026,
},
["鳌钳猛咬"] = {
298029,
},
["女王之幕"] = {
298030,
},
["Tracking Quest Complete - Weapon - Special Delivery"] = {
298032,
},
["深渊之触"] = {
298033,
299243,
},
["Trigger Tracking Quest"] = {
298035,
},
["Tracking Quest Complete - Weapon - Double Barrel"] = {
298036,
},
["Tracking Quest Complete - Weapon - Lightning Zap"] = {
298038,
},
["Tracking Quest Complete - Weapon - Super Collider"] = {
298039,
},
["Tracking Quest Complete - Weapon - Bolt Thrower"] = {
298040,
},
["8.2 Missions - Horde - Troops Unlocked"] = {
298041,
},
["8.2 Missions - Alliance - Troops Unlocked"] = {
298042,
},
["奥术之锁"] = {
298047,
298565,
298654,
298657,
298659,
},
["奥术符文锁"] = {
298048,
298598,
298661,
298663,
298665,
300496,
300857,
300927,
302286,
304095,
},
["激涌"] = {
298054,
298055,
298056,
298057,
},
["传送到顶层"] = {
298058,
},
["Disenchanting (DNT)"] = {
298065,
},
["Jeff Test"] = {
298066,
},
["全息投影"] = {
298067,
339778,
438103,
1226711,
1237355,
},
["全息数字化炉石"] = {
298068,
299411,
},
["光辉能量"] = {
298072,
352386,
352394,
},
["流液渗漏"] = {
298077,
298087,
298100,
298102,
298103,
299095,
305225,
305227,
},
["混沌射线"] = {
298079,
},
["召唤肖尔"] = {
298089,
},
["Form Ranks Hidden Safe Aura"] = {
298090,
},
["取消维持召唤"] = {
298091,
298406,
298498,
305506,
305921,
318912,
347828,
347832,
347834,
347835,
},
["新盘子"] = {
298096,
298129,
303242,
},
["拳机猛击"] = {
298098,
},
["Small Fire (Cosmetic) (Smaller)"] = {
298099,
},
["战斗开火"] = {
298101,
298118,
},
["幽影斩击"] = {
298104,
298105,
418294,
418295,
418296,
427022,
427025,
427100,
427102,
1226945,
1315573,
},
["不稳定的喷口"] = {
298106,
},
["兔子消灭"] = {
298108,
},
["海底密封剂"] = {
298109,
},
["标枪"] = {
298110,
298113,
298114,
},
["潮汐宝珠"] = {
298111,
298115,
298116,
},
["闪电宝珠"] = {
298119,
298120,
298121,
298132,
},
["束缚粘液"] = {
298124,
298125,
298259,
303530,
1304935,
},
["粘液自身传送"] = {
298126,
},
["粘液机器人掩护"] = {
298127,
},
["霜毒标枪光环"] = {
298128,
},
["协议转移装置"] = {
298134,
},
["应急火箭鸡"] = {
298136,
299099,
374206,
374207,
},
["战斗箱"] = {
298137,
},
["锈栓抵抗军徽记"] = {
298138,
298151,
420222,
},
["锈栓回收品"] = {
298140,
},
["子程序：优化"] = {
298141,
299464,
306242,
},
["龙眼珊瑚"] = {
298142,
298143,
298144,
},
["撞击喷射机器人"] = {
298145,
298216,
},
["超强敏捷战斗药水"] = {
298146,
298729,
298730,
298731,
},
["超强智力战斗药水"] = {
298152,
298741,
298742,
298743,
},
["超强耐力战斗药水"] = {
298153,
298747,
298748,
298749,
},
["超强力量战斗药水"] = {
298154,
298750,
298751,
298752,
},
["超强钢肤药水"] = {
298155,
298734,
298735,
298736,
},
["复原药水"] = {
298157,
298737,
298738,
298740,
},
["泄露的能量"] = {
298159,
298171,
298214,
298236,
298322,
298323,
},
["[DNT] Sausage Tracking"] = {
298162,
303207,
},
["麻痹心悸"] = {
298164,
},
["取消部分翡翠强化"] = {
298165,
},
["取消全部翡翠强化"] = {
298166,
},
["深渊之护"] = {
298168,
298169,
298174,
298186,
298353,
298503,
299237,
299238,
299239,
299240,
299273,
299275,
304693,
},
["爆炸回响装置"] = {
298175,
},
["On Abandon, Clean up RP"] = {
298176,
},
["对话：纳迦军团"] = {
298177,
},
["爆炸回响数据"] = {
298179,
298203,
},
["客户端场景"] = {
298180,
},
["Ub3r模块：超大型蹦蹦"] = {
298188,
298255,
},
["Ub3r模块：Ub3r线圈"] = {
298189,
298257,
},
["Ub3r模块：废铁火炮"] = {
298191,
298256,
},
["战斗空间"] = {
298194,
298195,
354030,
},
["颠覆意识"] = {
298201,
},
["鱼人快跑！"] = {
298206,
},
["转移协议"] = {
298208,
},
["投掷剧毒"] = {
298209,
331842,
},
["高压剧毒"] = {
298210,
},
["被卡片覆盖"] = {
298211,
},
["巨人朋友"] = {
298217,
298361,
},
["法令主宰者"] = {
298218,
},
["8.2 Professions - REUSE ME"] = {
298224,
},
["邻位强化药水"] = {
298225,
298726,
298727,
298728,
},
["视野冻结效果"] = {
298226,
},
["Vision Arc Area Trigger"] = {
298227,
},
["Eye Stalker Cosmetic"] = {
298230,
},
["Summon Prisoners (DNT)"] = {
298232,
326231,
},
["召唤嘉里克上将"] = {
298233,
},
["召唤守护者考克"] = {
298234,
},
["Summon Henry Garrick (DNT)"] = {
298235,
},
["巨人离开"] = {
298237,
303827,
},
["交互（召唤对称）"] = {
298239,
},
["食人魔伪装"] = {
298241,
},
["孵化培养液"] = {
298242,
298306,
298314,
},
["未完成团队副本"] = {
298243,
},
["对称骑乘"] = {
298248,
},
["Symmetry - Player (Reverse Cast)"] = {
298249,
},
["抚慰大地"] = {
298254,
1247203,
},
["携带垃圾方块"] = {
298258,
310961,
},
["法令：缓刑"] = {
298260,
},
["法令：列阵"] = {
298261,
},
["法令：出列"] = {
298262,
},
["法令：服从或受苦"] = {
298263,
},
["免疫毒性粘液"] = {
298264,
},
["清醒梦境"] = {
298268,
298318,
298321,
298324,
298325,
298327,
298328,
298329,
298330,
298331,
298332,
298333,
298334,
298337,
298339,
298343,
298373,
298404,
298405,
299058,
299371,
299373,
304501,
304632,
304633,
378935,
378959,
},
["巨大的石头"] = {
298272,
},
["准备三叉戟"] = {
298276,
},
["被淘汰"] = {
298293,
326160,
328807,
392728,
},
["潮汐之石连接"] = {
298294,
},
["Small Fire (Cosmetic) (Smaller) (Duration Short)"] = {
298299,
},
["Cancel Auras"] = {
298313,
298315,
305604,
330759,
347989,
},
["专注决心药水"] = {
298317,
298744,
298745,
298746,
},
["基因体剪辑"] = {
298326,
},
["[DNT] Chowdown Vision"] = {
298335,
},
["荧光淤泥怪"] = {
298336,
},
["碾压机器人"] = {
298345,
},
["潮汐冲击"] = {
298356,
},
["清醒梦境之忆"] = {
298357,
298376,
298377,
299300,
299302,
299304,
299305,
299372,
299374,
300120,
303399,
303412,
},
["Ping Followers to Finish"] = {
298359,
},
["骑乘巨人"] = {
298362,
},
["扔出甲壳"] = {
298364,
},
["灵体冲击"] = {
298366,
},
["茉莉"] = {
298367,
},
["Send Event - Group Splits Up"] = {
298374,
},
["添加钥石词缀：收割"] = {
298378,
},
["[DNT] Reset Chowdown"] = {
298392,
},
["沉溺黑暗"] = {
298394,
372972,
},
["召唤艾拉兹敏王子"] = {
298395,
},
["Warn Players of Enact Decrees"] = {
298401,
},
["警告玩家小心狂热爆发"] = {
298402,
},
["支援抵达"] = {
298403,
},
["无畏之力"] = {
298407,
298409,
298444,
298445,
298448,
298449,
298450,
299375,
299377,
302917,
302932,
304038,
},
["Choose to be Disloyal [DNT]"] = {
298408,
},
["Speak with Thrall Kill Credit [DNT]"] = {
298410,
},
["精华之力"] = {
298423,
},
["蛋击"] = {
298426,
},
["焕发生机"] = {
298429,
302659,
},
["羊水飞溅"] = {
298430,
298435,
298443,
298458,
298465,
302049,
305246,
305248,
307253,
},
["机械师的智慧"] = {
298431,
298433,
300693,
300718,
300761,
300762,
300769,
300770,
},
["剧毒波浪能量槽"] = {
298432,
298434,
},
["海洋之慰"] = {
298437,
298438,
298512,
298515,
300786,
},
["增幅冲击"] = {
298439,
298440,
300690,
300691,
300788,
300795,
300801,
300802,
300809,
300893,
},
["受到加兹鲁维保护"] = {
298451,
},
["不羁之力"] = {
298452,
298453,
298455,
298456,
298457,
299321,
299322,
299323,
299324,
299376,
299378,
},
["受到工匠大师欧沃斯巴克的保护"] = {
298454,
},
["加兹鲁维的空中打击"] = {
298460,
},
["喷漆器-橙色"] = {
298469,
},
["[DNT] Arcane State"] = {
298470,
},
["喷漆器-蓝色"] = {
298471,
},
["积怨幼崽生成"] = {
298472,
},
["瀑布掉落"] = {
298474,
},
["Remove Gossip from Self [DNT]"] = {
298476,
},
["穴居人头盔2"] = {
298478,
300625,
},
["穴居人垃圾武器1"] = {
298479,
},
["穴居人垃圾武器2"] = {
298480,
},
["穴居人垃圾武器3"] = {
298481,
},
["穴居人头盔3"] = {
298482,
},
["投掷垃圾冲击（MDE)"] = {
298483,
},
["欧沃斯巴克的空中打击"] = {
298487,
},
["召唤吉恩"] = {
298489,
302562,
302563,
},
["保持召唤：突袭潮汐之石"] = {
298492,
},
["获得潮汐之石"] = {
298500,
303750,
},
["摧毁投石车"] = {
298501,
},
["[DNT] Ping Kalec 4"] = {
298507,
},
["永恒之倦"] = {
298508,
298509,
},
["亚基心灵毒素"] = {
298510,
298514,
315973,
},
["Stage 2 Area Trigger Loc 1 [DNT]"] = {
298517,
},
["Stage 2 Area Trigger Loc 1 Cancel [DNT]"] = {
298518,
},
["碧蓝军团的赐福"] = {
298519,
},
["Stage 2 Area Trigger Loc 2 [DNT]"] = {
298520,
},
["Stage 2 Area Trigger Loc 2 Cancel [DNT]"] = {
298521,
},
["孵化蜕变"] = {
298522,
298525,
298526,
},
["Stage 2 Area Trigger Loc 3 [DNT]"] = {
298523,
},
["Stage 2 Area Trigger Loc 3 Cancel [DNT]"] = {
298524,
},
["Boiling Cauldron Phase Aura (DNT)"] = {
298530,
},
["虫群领袖"] = {
298532,
},
["为虫群而战！"] = {
298533,
},
["变形：卡雷苟斯"] = {
298537,
},
["汲取上古结界"] = {
298539,
300205,
300334,
300365,
300491,
302031,
302032,
302497,
303456,
303692,
},
["击败敌人"] = {
298540,
},
["[DNT] Ping Ebonhorn"] = {
298546,
},
["超规模孵化"] = {
298548,
304347,
305347,
},
["Prison Cell Visuals"] = {
298549,
},
["巨龙之拥"] = {
298556,
},
["残留回响"] = {
298561,
},
["破损裂隙"] = {
298562,
},
["裂世者之力"] = {
298564,
298568,
},
["充能上古结界"] = {
298567,
},
["干涸灵魂"] = {
298569,
},
["穴居人垃圾武器4"] = {
298570,
},
["构造风暴"] = {
298572,
},
["冰霜之枪"] = {
298574,
299222,
299235,
299414,
356414,
},
["Larry Test Polymorph Centaur"] = {
298575,
},
["大地共鸣"] = {
298576,
298578,
},
["结界吸取"] = {
298577,
},
["完成挖掘"] = {
298579,
},
["动摇根基"] = {
298581,
298582,
338252,
338266,
385513,
385514,
},
["Burnout Visuals"] = {
298586,
},
["坐骑建造追踪任务1(无阶段转换)"] = {
298589,
},
["图腾震地"] = {
298590,
},
["发光的钉刺"] = {
298594,
298595,
305337,
305404,
},
["扎雷莎的凝视"] = {
298599,
299413,
},
["烈焰熔炉"] = {
298601,
298603,
298604,
298605,
},
["Arcane Ritual (DNT)"] = {
298608,
},
["放电光环"] = {
298612,
},
["专注决心"] = {
298614,
},
["凡图斯符文：深渊指挥官西瓦拉"] = {
298622,
298629,
},
["凡图斯符文：永恒王宫"] = {
298625,
298639,
298647,
298648,
},
["凡图斯符文：艾萨拉之辉"] = {
298631,
298640,
},
["凡图斯符文：黑水巨鳗"] = {
298632,
298642,
},
["凡图斯符文：艾什凡女勋爵"] = {
298633,
298643,
},
["凡图斯符文：奥戈佐亚"] = {
298635,
298644,
},
["凡图斯符文：女王法庭"] = {
298636,
298645,
},
["凡图斯符文：扎库尔，尼奥罗萨先驱"] = {
298637,
298646,
},
["Save Baine Credit [DNT]"] = {
298638,
},
["恢复之潮"] = {
298641,
305451,
},
["腐化之池"] = {
298649,
},
["动荡大地"] = {
298650,
},
["Kill Credit: Attrition"] = {
298652,
},
["消灭进度：消耗"] = {
298653,
298673,
},
["重新定向能量"] = {
298655,
},
["免费备用零件"] = {
298678,
},
["[DNT] Channel Necro Directed"] = {
298679,
},
["制造螃蟹"] = {
298684,
},
["冰火调和"] = {
298685,
},
["吸收液体"] = {
298689,
},
["埃霍恩的祝福"] = {
298692,
},
["黑客入侵"] = {
298693,
304630,
},
["线圈承载者干扰"] = {
298695,
},
["线圈承载者视觉干扰"] = {
298696,
},
["被腐化的元素"] = {
298697,
299447,
},
["Vision of Perfection - DPS/Tank Test"] = {
298698,
},
["Vision of Perfection - healer Test"] = {
298699,
},
["金属探测器"] = {
298700,
},
["气流发生器"] = {
298703,
},
["冲流"] = {
298705,
301180,
301190,
301428,
302036,
305085,
309840,
309841,
309842,
315626,
315637,
322893,
388569,
415041,
441257,
1254359,
},
["首领进度"] = {
298708,
},
["击败屠猎者"] = {
298709,
},
["氧气补充装置"] = {
298710,
},
["准备好桶"] = {
298711,
},
["[DNT] Unearthing"] = {
298714,
},
["Kill Credit - Ritual Complete"] = {
298715,
},
["战斗赞美诗"] = {
298717,
},
["超能跳电"] = {
298718,
302681,
302682,
302687,
304452,
304465,
},
["[DNT] Skeleton Break"] = {
298720,
},
["暮光粉末"] = {
298721,
},
["潮汐附魔"] = {
298722,
},
["在1秒后更新玩家交互"] = {
298724,
},
["召唤瑟洛纳尔"] = {
298733,
},
["巨龙攻击"] = {
298753,
298755,
},
["地震术过载"] = {
298765,
},
["Summon Enemy"] = {
298766,
},
["山峦将倾"] = {
298767,
381726,
},
["统治践踏"] = {
298774,
},
["对瑟洛纳尔整体触发50"] = {
298779,
},
["Target Dummy"] = {
298784,
},
["艾泽里特结界"] = {
298785,
298802,
298805,
299681,
299682,
299683,
300065,
300066,
300067,
302929,
302930,
302931,
},
["星界幻灭心能"] = {
298789,
},
["全能暗色欧泊"] = {
298794,
},
["[DNT] Drowned Spirit"] = {
298795,
},
["迅捷沙色尖晶石"] = {
298796,
},
["精湛深海醋栗石"] = {
298797,
},
["致命熔岩青金石"] = {
298798,
},
["力量海兽之眼"] = {
298799,
},
["敏捷海兽之眼"] = {
298800,
},
["智力海兽之眼"] = {
298801,
},
["活化烈焰之奥秘"] = {
298803,
},
["召唤肉堆"] = {
298804,
298809,
298817,
},
["被烈焰吞噬"] = {
298806,
298810,
298811,
298813,
422641,
},
["以特殊动画假死"] = {
298807,
328382,
},
["巨龙攻击传送"] = {
298808,
},
["[DNT] Objective 01 Participation"] = {
298812,
298814,
},
["[DNT] Ping Spirits"] = {
298815,
},
["[DNT] Credit - Objective 01"] = {
298818,
},
["亵渎结界"] = {
298822,
298824,
298825,
298858,
298868,
},
["紧急反重力装置"] = {
298823,
},
["赋予克雷伦心能"] = {
298827,
},
["克雷伦"] = {
298828,
},
["虚空转化"] = {
298829,
},
["巨龙攻击完成"] = {
298830,
},
["电流滑步"] = {
298833,
298849,
298881,
298882,
298888,
298889,
298890,
299422,
},
["结束旅程"] = {
298834,
298944,
299125,
},
["强效湍流合剂"] = {
298836,
298842,
298843,
298845,
},
["强效无尽深邃合剂"] = {
298837,
298846,
298847,
298848,
},
["强效广阔天涯合剂"] = {
298839,
298850,
298851,
298852,
},
["强效暗潮合剂"] = {
298841,
298853,
298854,
298855,
},
["鞭笞触手"] = {
298856,
298857,
298866,
312258,
},
["强效秘法合剂"] = {
298859,
},
["强效秘法药锅"] = {
298860,
298861,
298862,
298863,
298864,
},
["海洋模拟器"] = {
298869,
},
["风暴撕裂"] = {
298870,
396617,
},
["束缚萨满"] = {
298871,
306322,
306323,
306324,
306325,
},
["哀嚎啼哭"] = {
298872,
298876,
},
["BfA8.2补丁任务开始"] = {
298879,
},
["吉拉·交线-记笔记"] = {
298880,
},
["先知密文"] = {
298883,
},
["先知馈赠"] = {
298884,
},
["先知祈求"] = {
298885,
},
["先知神话"] = {
298886,
},
["先知通牒"] = {
298887,
},
["噬界耀光"] = {
298891,
298905,
298963,
},
["碎裂之喉"] = {
298893,
},
["钢铁下颚"] = {
298894,
331548,
},
["Temp Scene (DNT)"] = {
298896,
},
["跨接启动"] = {
298897,
},
["开工！"] = {
298898,
298900,
},
["Light Fog (DNT)"] = {
298899,
},
["通灵伪装"] = {
298906,
306095,
},
["反抗之风"] = {
298910,
},
["熔火震击"] = {
298911,
402831,
465097,
465225,
465229,
465234,
},
["布林顿7000"] = {
298926,
298930,
},
["批量研磨龙眼珊瑚"] = {
298927,
},
["分辨敌友"] = {
298928,
},
["绛紫墨水"] = {
298929,
},
["激活艾泽拉斯之心熔炉"] = {
298931,
},
["堵塞"] = {
298933,
},
["元素伪装"] = {
298934,
378814,
378887,
},
["召唤守护者莱莉雅"] = {
298937,
},
["封印火焰屏障"] = {
298939,
},
["螺栓爆破"] = {
298940,
298942,
},
["标出鲁伯特和莱莉雅"] = {
298941,
},
["爆汽"] = {
298943,
},
["破裂爪击"] = {
298945,
},
["交通事故"] = {
298946,
298947,
298957,
},
["廉价的克熙尔伪装"] = {
298948,
},
["电磁阻断器"] = {
298950,
},
["席卷强风"] = {
298951,
},
["焰烽献祭"] = {
298952,
},
["野兽狂热"] = {
298954,
},
["裂隙深潜器"] = {
298955,
},
["腐蚀喷发"] = {
298956,
358058,
358059,
358060,
},
["正在占领……"] = {
298962,
298967,
298987,
300844,
300845,
300846,
},
["Pristy - Advice - Polite (JDA)"] = {
298964,
},
["硬化战争甲壳"] = {
298966,
298968,
},
["Pristy - Advice - Angry (JDA)"] = {
298970,
},
["纳沙塔尔开场影片"] = {
298972,
298976,
299078,
299079,
299081,
},
["携带里克特"] = {
298973,
},
["Speak with Nathanos Kill Credit [DNT]"] = {
298977,
},
["Christy - Advice - Polite (JDA)"] = {
298980,
},
["Christy - Advice - Angry (JDA)"] = {
298981,
},
["Prince - Advice - Polite (JDA)"] = {
298982,
},
["Prince - Advice - Angry (JDA)"] = {
298983,
},
["使用站立"] = {
298986,
},
["溺亡天空"] = {
298988,
},
["让火焰净化一切"] = {
298991,
},
["深渊炼金石"] = {
298995,
},
["碾压炼金石"] = {
298996,
},
["升腾炼金石"] = {
298997,
},
["透金护腿"] = {
298998,
},
["强固透金护腿"] = {
298999,
},
["捆扎透金护腿"] = {
299000,
},
["透金腰带"] = {
299001,
},
["强固透金腰带"] = {
299002,
},
["捆扎透金腰带"] = {
299003,
},
["深渊合成眼镜"] = {
299004,
},
["A5C-3N-D3D合成眼镜"] = {
299005,
},
["充能A5C-3N-D3D合成眼镜"] = {
299006,
},
["深渊转齿护目镜"] = {
299007,
},
["A5C-3N-D3D转齿护目镜"] = {
299008,
},
["充能A5C-3N-D3D转齿护目镜"] = {
299009,
},
["深渊生化眼镜"] = {
299010,
},
["A5C-3N-D3D生化眼镜"] = {
299011,
},
["充能A5C-3N-D3D生化眼镜"] = {
299012,
},
["深渊正交偏光镜"] = {
299013,
},
["A5C-3N-D3D正交偏光镜"] = {
299014,
},
["充能A5C-3N-D3D正交偏光镜"] = {
299015,
},
["海兽之眼指环"] = {
299016,
},
["碾压海兽之眼指环"] = {
299017,
},
["升腾海兽之眼指环"] = {
299018,
},
["浚皮长靴"] = {
299019,
},
["强固浚皮长靴"] = {
299020,
},
["捆扎浚皮长靴"] = {
299021,
},
["浚皮护腿"] = {
299022,
},
["强固浚皮护腿"] = {
299023,
},
["捆扎浚皮护腿"] = {
299024,
},
["壁鳞长靴"] = {
299025,
},
["强固壁鳞长靴"] = {
299026,
},
["捆扎壁鳞长靴"] = {
299027,
},
["壁鳞护胫"] = {
299028,
},
["强固壁鳞护胫"] = {
299029,
},
["捆扎壁鳞护胫"] = {
299030,
},
["鎏金海纹手套"] = {
299031,
},
["强固海纹手套"] = {
299032,
},
["捆扎海纹手套"] = {
299033,
},
["鎏金海纹马裤"] = {
299034,
},
["强固海纹马裤"] = {
299035,
},
["捆扎海纹马裤"] = {
299036,
},
["滑跑"] = {
299037,
299043,
},
["Reset Choice Quest [DNT]"] = {
299040,
},
["超控电路终端"] = {
299042,
},
["Construction - Gears Visual - Flame Turret"] = {
299044,
},
["Construction - Gears Visual - Launch Pad"] = {
299045,
},
["子程序：碎片整理"] = {
299047,
},
["Scene Linger (DNT)"] = {
299052,
305665,
306153,
306288,
344301,
344303,
344385,
344934,
354006,
357533,
361474,
},
["弹道分析"] = {
299053,
299054,
},
["子程序：重校"] = {
299062,
299064,
},
["鼓动"] = {
299067,
299107,
},
["场景延迟"] = {
299070,
},
["放弃任务：56043"] = {
299071,
299073,
299074,
},
["[DNT] 8.1.5 Outland Shadowmoon Valley Hotfix for Kul Tiran Netherwing Rep Bug WOW8-91333 (ELM)"] = {
299082,
},
["蛛网闪电"] = {
299086,
},
["惊人效率"] = {
299087,
},
["领地控制"] = {
299090,
},
["飞向雷文德斯"] = {
299092,
344599,
},
["鸣脊响沙蟹"] = {
299100,
},
["吸收魔杖"] = {
299101,
},
["向左推"] = {
299103,
},
["虫洞发生器：库尔提拉斯"] = {
299105,
},
["虫洞发生器：赞达拉"] = {
299106,
},
["跳跃启动"] = {
299112,
},
["向右推"] = {
299113,
},
["向前推"] = {
299114,
},
["放弃任务：56044"] = {
299116,
299117,
299118,
},
["飞向晋升堡垒"] = {
299119,
344595,
},
["飞向玛卓克萨斯"] = {
299120,
334503,
344589,
},
["飞向炽蓝仙野"] = {
299121,
344600,
},
["Speak with Lor'themar Credit [DNT]"] = {
299122,
},
["20% Wrapper - Rustbolt Rebellion"] = {
299123,
},
["5% Wrapper - Rustbolt Rebellion"] = {
299124,
},
["黑市机器人装扮"] = {
299126,
},
["加密的黑市电台"] = {
299127,
299128,
300275,
},
["平行未来"] = {
299129,
},
["NRG-100 Interact Creature Visuals"] = {
299130,
},
["召唤易吉拉的单轮机车"] = {
299132,
},
["骑乘机轮车W型"] = {
299134,
},
["Anim Replacement - Gnome Bar"] = {
299136,
},
["扫描数据库"] = {
299140,
299143,
},
["GLOBAL - Hide Players (DNT)"] = {
299141,
322722,
},
["麦卡贡维和者"] = {
299158,
},
["废铁机甲蛛"] = {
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
["离子脉冲"] = {
299167,
},
["沙击"] = {
299169,
},
["锈栓抵抗者"] = {
299170,
},
["合成蜂蜜"] = {
299176,
299177,
},
["踩扁！"] = {
299182,
1251018,
},
["恩佐斯的幻象"] = {
299184,
306114,
307237,
307254,
308880,
318448,
417520,
1243106,
1243114,
},
["Exclude Mechacycle Charge Point"] = {
299185,
299187,
},
["实验型冒险者强化器"] = {
299186,
299536,
299537,
},
["英勇充能"] = {
299190,
299191,
299195,
299197,
},
["迷雾之力"] = {
299196,
},
["电容器冲击"] = {
299198,
},
["校准飞行模式"] = {
299199,
},
["离子焊接"] = {
299201,
299210,
},
["_JKL - ChangeVehicleTest - Ride"] = {
299202,
},
["格里恩盟约"] = {
299204,
299294,
},
["温西尔盟约"] = {
299205,
299295,
},
["法夜盟约"] = {
299206,
299351,
},
["通灵领主盟约"] = {
299207,
},
["坦克大战"] = {
299208,
299209,
299211,
},
["虚空幻境"] = {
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
["取消光环清理"] = {
299245,
},
["[DNT] Carry Weapons"] = {
299247,
},
["受苦！"] = {
299249,
},
["服从！"] = {
299251,
},
["前进！"] = {
299252,
303480,
305387,
305399,
},
["别动！"] = {
299253,
305488,
305499,
},
["出列！"] = {
299255,
305365,
},
["Cosmetic - SitGround and Drink Breakable (Kaja Cola)"] = {
299262,
},
["载具骑乘光环"] = {
299263,
},
["烤炙"] = {
299284,
401533,
},
["镍铜减重护蹄"] = {
299291,
},
["空间涟漪"] = {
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
["虚空残骸"] = {
299327,
299394,
299395,
299401,
},
["[DNT] Keg Tapping"] = {
299339,
},
["死亡领主盟约"] = {
299352,
},
["鱼人进军"] = {
299362,
299363,
299365,
299366,
},
["章鱼缠绕"] = {
299379,
},
["Victory Scene (DNT)"] = {
299380,
},
["……还有鲨鱼！"] = {
299381,
},
["持有部落战争旌旗"] = {
299384,
},
["极电雨云"] = {
299388,
299389,
},
["Fog Cloud [DNT]"] = {
299390,
},
["闪电的召唤"] = {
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
["脉动暗影"] = {
299412,
299435,
428510,
},
["超压线圈"] = {
299415,
299416,
299417,
301689,
301691,
301692,
456617,
456619,
},
["烈焰长枪"] = {
299419,
},
["Jump out of Smoke"] = {
299420,
},
["故障：伺服系统错误！"] = {
299431,
},
["故障：抑制错误！"] = {
299432,
},
["愤怒践踏"] = {
299434,
299806,
299807,
440448,
},
["故障：致命错误！"] = {
299437,
},
["保护法令"] = {
299440,
},
["Cosmetic - Chef's Hat visual for Ogres"] = {
299441,
},
["Totem Of Concealment Area Trigger Cancel [DNT]"] = {
299442,
},
["观蜂者的目镜"] = {
299445,
},
["[DNT] Despawn Stalker"] = {
299446,
},
["拆解机"] = {
299449,
299450,
},
["子程序：应急修理"] = {
299453,
},
["地震术升级"] = {
299454,
},
["复制协议"] = {
299455,
},
["Pylon 1"] = {
299456,
},
["拆解协议"] = {
299457,
301990,
},
["魔古雕像"] = {
299461,
},
["再生电容"] = {
299467,
},
["奥能之刃"] = {
299468,
299470,
1252909,
1252910,
1265561,
},
["创伤撕咬"] = {
299474,
},
["音速咆哮"] = {
299475,
299477,
299479,
},
["Pylon 2"] = {
299476,
},
["正在放置蚌肉"] = {
299478,
},
["Ping Green Drakes"] = {
299480,
},
["泰坦充能"] = {
299481,
299493,
299614,
},
["禁止进入"] = {
299482,
},
["Around Front Door (DNT)"] = {
299483,
},
["Around Cooking Area (DNT)"] = {
299486,
},
["草药学技术：龙眼珊瑚（等级3）"] = {
299487,
306371,
306372,
},
["Pylon 3"] = {
299488,
},
["飞冲射击"] = {
299496,
299497,
299500,
},
["科技之旅"] = {
299498,
},
["剑客伊诺瓦里"] = {
299501,
299896,
},
["纳米切割者"] = {
299502,
},
["[DNT] Ping Stalker"] = {
299505,
325615,
335824,
},
["重振精神"] = {
299529,
299932,
299933,
302119,
},
["碎屑爆炸"] = {
299535,
302178,
},
["采矿技术：透金矿脉（等级3）"] = {
299543,
306361,
306362,
},
["Ping Kalec"] = {
299547,
300213,
},
["传送：I层"] = {
299548,
},
["移动雕像"] = {
299549,
299553,
},
["第一个位置"] = {
299556,
},
["第二个位置"] = {
299558,
},
["第三个位置"] = {
299561,
},
["指挥官之怒"] = {
299563,
299575,
},
["暴风城传送"] = {
299565,
},
["Arcane Beam A to B [DNT]"] = {
299567,
},
["爆发能量卷轴"] = {
299569,
299576,
299577,
299589,
299693,
300366,
300384,
},
["奥术传送"] = {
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
["上古残渣"] = {
299585,
301759,
301764,
},
["水母弹性"] = {
299586,
299592,
},
["死灵迷雾"] = {
299590,
},
["恐惧笼罩"] = {
299591,
299616,
366441,
366476,
},
["恐惧之门"] = {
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
["鳄齿刀"] = {
299618,
},
["在恐惧领域召唤可怖生物"] = {
299621,
},
["消灭腐化"] = {
299622,
},
["齿轮检查者齿星"] = {
299623,
},
["痒痒"] = {
299626,
},
["Prismatic Barrier, Cosmetic [DNT]"] = {
299627,
},
["纳沙塔尔之战胜利"] = {
299631,
299632,
},
["PVP活动纳沙塔尔之战的介绍音乐（联盟）"] = {
299645,
},
["PVP活动纳沙塔尔之战的介绍音乐（部落）"] = {
299646,
},
["纳沙塔尔之战战败"] = {
299647,
299648,
},
["胡乱发射手雷"] = {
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
["采矿技术：透金矿层（等级3）"] = {
299659,
306363,
306364,
},
["奈法利安"] = {
299660,
},
["合约：剑鱼人"] = {
299661,
299665,
299666,
299667,
},
["合约：破镣者"] = {
299662,
299668,
299669,
299670,
},
["液态养料"] = {
299663,
},
["合约：锈栓抵抗军"] = {
299664,
299671,
},
["合约：莱加尼"] = {
299672,
308188,
},
["合约：奥丹姆联军"] = {
299673,
308189,
},
["xxxDummy Visual Spell"] = {
299690,
},
["火箭背包（火焰+动画）"] = {
299692,
},
["永久假死（溺水 0%）"] = {
299700,
},
["选择一个传送门"] = {
299711,
},
["命令杰克"] = {
299715,
},
["玉珑之恩"] = {
299725,
299810,
},
["雪怒之恩"] = {
299727,
299853,
},
["砮皂之恩"] = {
299728,
299812,
},
["动画自定义"] = {
299729,
},
["Cosmetic - Hold Salute (Gnome)"] = {
299730,
},
["天神的选择"] = {
299732,
},
["召唤猎物"] = {
299733,
},
["召唤小对"] = {
299735,
299736,
299737,
},
["双重挥砍"] = {
299742,
},
["波涛之刃"] = {
299743,
},
["剑鱼人之歌"] = {
299744,
},
["战斗呐喊"] = {
299745,
304224,
},
["寒冰射线"] = {
299748,
299801,
398874,
1250168,
1250170,
1250382,
},
["流水射线"] = {
299749,
299800,
304221,
367557,
368149,
368172,
368308,
436053,
},
["心狠手辣"] = {
299750,
},
["倒钩鱼叉"] = {
299751,
299799,
},
["鳗鱼陷阱"] = {
299752,
299802,
304211,
},
["大型鳗鱼陷阱"] = {
299753,
299803,
},
["猎渊者光环"] = {
299754,
304212,
},
["台风漩涡"] = {
299755,
299804,
304222,
},
["波浪之舞"] = {
299756,
299826,
304225,
},
["回春之拥"] = {
299758,
},
["臃肿珊瑚伪装"] = {
299759,
},
["赞齐尔招架之盾"] = {
299762,
},
["潮汐水晶"] = {
299764,
},
["幸运毒鳍龙之爪"] = {
299766,
},
["战略感应"] = {
299767,
299872,
},
["痛击突刺"] = {
299768,
449768,
},
["下削"] = {
299769,
299871,
},
["深渊之鳍"] = {
299770,
},
["深渊獠牙"] = {
299771,
},
["海啸挥击"] = {
299772,
299904,
},
["海螺猛击"] = {
299773,
},
["甲壳砸击"] = {
299774,
},
["藤壶护符"] = {
299776,
},
["潮汐之雨"] = {
299779,
299880,
299899,
},
["涌泉激流"] = {
299780,
387719,
458166,
},
["咸水箭矢"] = {
299781,
},
["石纹贝壳"] = {
299783,
},
["炼金师的力量"] = {
299788,
},
["炼金师的敏捷"] = {
299789,
},
["炼金师的智力"] = {
299790,
},
["神秘延迟"] = {
299793,
},
["拥有数据"] = {
299794,
299795,
299797,
368221,
},
["数据库为空"] = {
299796,
},
["艾萨拉的青睐"] = {
299808,
},
["沉积吐息"] = {
299809,
299811,
},
["鱼人携带"] = {
299814,
1287350,
},
["[DNT] Teleport - Halls of Origination"] = {
299816,
306696,
},
["最终晶塔"] = {
299817,
299916,
},
["[DNT] Ping Wolf"] = {
299820,
},
["腐蚀獠牙"] = {
299821,
},
["变形——狼"] = {
299823,
},
["投下捕网"] = {
299827,
},
["冰川爆裂"] = {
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
["汽摩蛛复制器"] = {
299841,
299842,
299847,
301499,
},
["锈栓旗帜"] = {
299846,
},
["天神坚定"] = {
299849,
},
["霜冻倒钩"] = {
299850,
},
["[DNT] Credit - Objective Complete"] = {
299851,
313446,
315449,
},
["雪怒下凡"] = {
299852,
},
["蜂蜜磁石"] = {
299858,
},
["高级冒险者强化器"] = {
299864,
},
["心灵陷阱"] = {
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
["传送门：纳沙塔尔"] = {
299873,
300292,
},
["传送门效果：纳沙塔尔"] = {
299874,
300293,
},
["在港口降落"] = {
299877,
},
["冲向力量结界"] = {
299886,
},
["恩佐斯的防护"] = {
299898,
301799,
},
["熔火灼烧"] = {
299905,
299906,
},
["Fake Rock - Player (Reverse Cast)"] = {
299907,
},
["偷听"] = {
299908,
},
["维护逻辑指环"] = {
299909,
},
["重启比特指环"] = {
299910,
301861,
},
["Kill Credit - Mechanized Chest"] = {
299912,
},
["召唤充能的碎林者"] = {
299920,
},
["玩家就在心之熔炉附近"] = {
299921,
},
["召唤充能的锈痕机器人"] = {
299924,
},
["召唤充能的汽摩蛛"] = {
299926,
299927,
},
["深渊炼金术"] = {
299928,
},
["玄牛屏障"] = {
299929,
},
["开关"] = {
299945,
311809,
1293357,
},
["王者残片"] = {
299950,
},
["卓越冒险者强化器"] = {
299952,
},
["交互（骑乘喷气背包前往潜水艇甲板）"] = {
299953,
},
["向女王鞠躬"] = {
299963,
299964,
},
["盐渍冲击"] = {
299965,
},
["召集血鳍部族"] = {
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
["蜂鸣之刃"] = {
299979,
299983,
},
["Tussel Tonks Boss Defeated Conversation"] = {
299980,
},
["装满空气的气囊"] = {
299997,
303326,
},
["深渊珠宝加工"] = {
300006,
},
["深渊附魔"] = {
300007,
},
["深渊铭文"] = {
300008,
300014,
},
["召唤电涌宝珠"] = {
300017,
300059,
},
["过载宝珠"] = {
300019,
300069,
},
["Mount Construction Tracking Quest 1 (no Phase Shift) (Right Bot Job)"] = {
300021,
},
["酸蚀防护"] = {
300025,
304105,
},
["Prince Area Trigger"] = {
300029,
},
["鹰身人阻碍布洛克"] = {
300030,
},
["克雷伦被动"] = {
300033,
},
["深渊烹饪"] = {
300034,
300036,
},
["KUJO Intro Conversation"] = {
300042,
305684,
},
["深渊锻造"] = {
300044,
},
["Conveyor Gauntlet Conversation"] = {
300045,
},
["行骗者的五彩披风"] = {
300047,
},
["深渊制皮"] = {
300048,
},
["深渊裁缝"] = {
300051,
},
["深渊工程"] = {
300056,
},
["Quest Boss Hunter Killer - Player Tester"] = {
300060,
300084,
},
["深渊钓鱼"] = {
300068,
},
["深渊草药学"] = {
300070,
},
["世界血脉之赐"] = {
300071,
300843,
300851,
324052,
},
["深渊剥皮"] = {
300072,
},
["深渊采矿"] = {
300073,
},
["压力激涌"] = {
300074,
302208,
},
["灾难衰竭"] = {
300076,
385572,
},
["发言"] = {
300085,
},
["终止时，召唤触须"] = {
300090,
},
["大烛台"] = {
300093,
},
["暂时清醒"] = {
300100,
},
["耗尽"] = {
300102,
300177,
},
["技能台词：打开所有领域"] = {
300103,
},
["联盟战争旌旗"] = {
300104,
300922,
},
["吉菈的支援"] = {
300107,
},
["联盟战争旗帜"] = {
300108,
300314,
},
["心能之流"] = {
300112,
300113,
},
["先知奥利"] = {
300116,
},
["上传：废铁大师的喷灯"] = {
300121,
},
["废铁大师的喷灯"] = {
300122,
},
["协同逻辑指环"] = {
300123,
},
["分布逻辑指环"] = {
300124,
},
["递归逻辑指环"] = {
300125,
},
["超频比特指环"] = {
300126,
301886,
},
["短路比特指环"] = {
300127,
301887,
},
["防护比特指环"] = {
300128,
301884,
},
["自毁协议"] = {
300129,
},
["穴居人头盔4（护目镜）"] = {
300130,
},
["折断"] = {
300133,
},
["垃圾大师"] = {
300134,
},
["占卜石"] = {
300135,
300328,
300539,
},
["爆裂蛋"] = {
300137,
},
["机械爬蛛炮塔"] = {
300138,
},
["天然泉水"] = {
300139,
300157,
},
["阳极处理的偏转护臂"] = {
300140,
},
["部落战争旗帜"] = {
300141,
300925,
},
["超线程护腕"] = {
300142,
301564,
},
["覆金超导护腕"] = {
300143,
},
["部落战争旌旗"] = {
300144,
300923,
},
["静电感应"] = {
300145,
},
["毒鳍龙猎藻者"] = {
300146,
},
["深瑚毒鳍龙"] = {
300147,
},
["喑声翔渊者"] = {
300149,
},
["法比乌斯"] = {
300150,
},
["墨鳞觅暗者"] = {
300151,
},
["浪骁"] = {
300152,
},
["赤红浪骁"] = {
300153,
},
["银白浪骁"] = {
300154,
},
["[DNT] Chowdown Organizer"] = {
300158,
},
["[DNT] Cosmetic - Flower Base (Medium)"] = {
300164,
},
["人机界面"] = {
300168,
},
["检查宝藏"] = {
300169,
},
["发条之心"] = {
300170,
300173,
300174,
300210,
},
["上传：实验型冒险者强化器"] = {
300176,
},
["上传：机械兽能量背包"] = {
300178,
},
["上传：机械猫激光笔"] = {
300179,
},
["Riding Macaw - Exit at Start"] = {
300180,
},
["上传：G99.99陆行鲨"] = {
300181,
},
["上传：应急火箭鸡"] = {
300182,
},
["上传：废铁陷阱"] = {
300183,
},
["上传：锈栓抵抗军徽记"] = {
300184,
},
["上传：锈栓回收品"] = {
300185,
},
["上传：锈栓美酒生成器"] = {
300186,
},
["上传：锈栓留声机"] = {
300187,
},
["废铁火炮"] = {
300188,
},
["上传：协议转移装置"] = {
300189,
},
["上传：机械零食"] = {
300190,
},
["上传：全息数字化中继器"] = {
300191,
},
["上传：应急维修工具包"] = {
300192,
},
["上传：应急能量背包"] = {
300193,
},
["上传：罐装鲦鱼"] = {
300194,
},
["Scrap Cannon Cosmetic"] = {
300195,
},
["上传：BAWLD-371"] = {
300196,
},
["上传：战斗箱"] = {
300197,
},
["上传：卓越冒险者强化器"] = {
300198,
},
["上传：高级冒险者强化器"] = {
300199,
},
["震击线圈"] = {
300207,
},
["上传：个人时光置换器"] = {
300208,
},
["上传：橙色喷洒机器人"] = {
300209,
},
["飞行已解锁：库亚冯"] = {
300214,
},
["上传：绿色喷洒机器人"] = {
300215,
},
["上传：蓝色喷洒机器人"] = {
300216,
},
["上传：实用型机械爪"] = {
300217,
},
["上传：微型机器人XD"] = {
300218,
},
["上传：完美同步的差速齿轮"] = {
300219,
},
["上传：反重力背包"] = {
300220,
},
["上传：锈栓口袋炮塔"] = {
300221,
},
["上传：吵吵帮"] = {
300222,
},
["理智之墙"] = {
300223,
300264,
305934,
},
["上传：加密的黑市电台"] = {
300224,
},
["上传：算法重制的打孔卡"] = {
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
},
["狂怒急流"] = {
300244,
},
["跟随出租车的路径"] = {
300246,
},
["关闭上古结界"] = {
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
},
["私语"] = {
300259,
},
["个人时光置换器"] = {
300265,
},
["橙色喷洒机器人"] = {
300266,
},
["绿色喷洒机器人"] = {
300267,
},
["蓝色喷洒机器人"] = {
300268,
},
["实用型机械爪"] = {
300269,
301054,
},
["微型机器人XD"] = {
300270,
301055,
},
["完美同步的差速齿轮"] = {
300271,
},
["反重力背包"] = {
300272,
302677,
303841,
},
["锈栓口袋炮塔"] = {
300273,
302841,
302843,
},
["吵吵帮"] = {
300274,
302882,
302883,
378032,
},
["孵化场的卵"] = {
300276,
},
["算法重制的打孔卡"] = {
300277,
},
["电流振荡器"] = {
300278,
},
["连锁点火线圈"] = {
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
["S.P.A.R.E.零件箱"] = {
300291,
},
["[DNT] Chowdown Winner"] = {
300295,
},
["俯冲炸弹"] = {
300302,
322724,
322725,
324480,
324482,
},
["炸蛋"] = {
300308,
},
["潮汐飞沫"] = {
300309,
300373,
},
["漂浮之水"] = {
300313,
},
["提醒阿莱克丝塔萨"] = {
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
["点子——加兹鲁维——部落"] = {
300320,
},
["点子——加兹鲁维——联盟"] = {
300321,
},
["点子——艾拉兹敏王子"] = {
300322,
},
["点子——欧沃斯巴克——联盟"] = {
300323,
},
["点子——欧沃斯巴克——部落"] = {
300324,
},
["金色蟋蟀"] = {
300325,
},
["点子——瓦伦·盖哈特"] = {
300326,
},
["点子——克里斯蒂·拳齿"] = {
300331,
},
["点子——格里兹克"] = {
300333,
},
["点子——萨菲"] = {
300336,
},
["点子——回收者科强克"] = {
300338,
},
["熊灵精锐"] = {
300346,
},
["克罗米传送"] = {
300347,
343942,
},
["麦琳瑟拉传送"] = {
300348,
},
["灵猫精锐"] = {
300349,
},
["涌动之拳"] = {
300351,
300353,
300354,
300355,
320759,
},
["点子——弗利普·快充"] = {
300356,
},
["点子——普莉斯蒂·快充"] = {
300357,
},
["点子——莉吉特"] = {
300358,
},
["点子——柯克·斯塔加德"] = {
300360,
},
["点子——博尔登·弹闪"] = {
300361,
},
["Final Word Visual"] = {
300362,
},
["魅影龙宝宝"] = {
300367,
},
["前往提拉加德"] = {
300372,
},
["清除战斗减益效果"] = {
300376,
},
["骑乘碧蓝穹翼者"] = {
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
["词缀控制器"] = {
300383,
},
["屠戮者"] = {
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
},
["袖珍通灵师"] = {
300387,
},
["[DNT] Cosmetic - Hozen Squid Hat"] = {
300389,
},
["向克里斯蒂·拳齿寄信"] = {
300390,
},
["10%包装材料——锈栓起义军"] = {
300391,
},
["召唤易吉拉·轮誓"] = {
300392,
300393,
},
["狂热箭矢"] = {
300395,
},
["Ping Dragons"] = {
300397,
},
["阿莱克丝塔萨传送"] = {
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
["仪式场景"] = {
300402,
},
["[DNT] Cosmetic - Hozen Squid Head"] = {
300405,
},
["[DNT]酿造通道"] = {
300406,
},
["狂热的巨兽"] = {
300408,
},
["Cosmetic - Hozen Idol"] = {
300413,
},
["涌泉"] = {
300417,
300590,
300593,
300595,
},
["[DNT] Create Complimentary Brewfest Sampler"] = {
300418,
},
["[DNT] Brew Omni"] = {
300422,
},
["增援"] = {
300423,
300984,
300985,
300986,
300987,
1278773,
1291104,
1309499,
},
["[DNT] Brew Explosion"] = {
300425,
},
["王宫入口"] = {
300430,
305611,
305613,
},
["传送：麦卡贡行动"] = {
300433,
},
["纠缠妖术"] = {
300436,
},
["净化堕落之心"] = {
300437,
},
["略微提高移动速度+"] = {
300438,
},
["活性气泡"] = {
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
["口袋计算装置"] = {
300465,
},
["显示所有配方"] = {
300467,
},
["[DNT] Kua Kill Credit"] = {
300468,
},
["[DNT]活动生物存活"] = {
300469,
},
["决意之护"] = {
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
["召唤面包师"] = {
300475,
},
["Jump Trigger Visual"] = {
300477,
332479,
338297,
},
["各个击破"] = {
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
["传送：麦卡贡地下城出口"] = {
300481,
},
["首领01已被击败"] = {
300482,
305618,
305619,
},
["艾萨拉女王嘲讽"] = {
300483,
},
["假的任务给予者"] = {
300484,
},
["为力量结界充能"] = {
300490,
303175,
303697,
},
["跳跃冷却"] = {
300495,
},
["警告玩家小心癫狂教条"] = {
300501,
},
["奥术掌握"] = {
300502,
385441,
},
["[DNT] Unpowered"] = {
300505,
},
["[DNT] Maintain Summon: Kelya"] = {
300506,
300509,
},
["新发明头脑风暴"] = {
300507,
},
["弱化妖术"] = {
300508,
},
["安静自杀（火焰）"] = {
300510,
},
["隐藏锁定的配方"] = {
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
["活动生物被击败"] = {
300517,
},
["艾萨拉之歌"] = {
300524,
303706,
303712,
303717,
},
["心灵雕刻者"] = {
300526,
300529,
300530,
},
["认知失调"] = {
300527,
},
["认知毁灭"] = {
300528,
},
["购物！"] = {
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
["放置祝福"] = {
300541,
},
["召唤旅店守护者"] = {
300542,
},
["希望之歌"] = {
300543,
300544,
},
["力量决裂"] = {
300545,
300546,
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
["已发现中心室"] = {
300567,
},
["鳗鱼首领入口"] = {
300568,
},
["档案过载"] = {
300569,
300572,
},
["首个能量之泉已被摧毁"] = {
300570,
},
["玩家雕像"] = {
300571,
300583,
300589,
},
["毅力"] = {
300573,
300575,
300576,
300577,
308443,
312927,
312928,
},
["召唤玩家雕像"] = {
300574,
300588,
},
["狂怒首领入口"] = {
300578,
},
["最后一个能量之泉已被摧毁"] = {
300580,
},
["王宫内出现了一个黑暗生物"] = {
300581,
},
["艾什凡已背叛"] = {
300582,
},
["现实传送门"] = {
300584,
302198,
302200,
302202,
302219,
303297,
},
["艾什凡已被击败"] = {
300585,
},
["孵化场入口"] = {
300586,
},
["纳迦议会入口"] = {
300591,
},
["纳迦议会已被击败"] = {
300594,
},
["恩佐斯的传令官入口"] = {
300597,
},
["档案腐化"] = {
300598,
},
["[DNT] Summon Alemental Keg"] = {
300603,
302811,
},
["恩佐斯的传令官已被击败"] = {
300608,
},
["海藻束缚"] = {
300611,
300614,
300653,
300684,
},
["强化突触"] = {
300612,
},
["坐骑装备登录检查"] = {
300617,
},
["透金批量选矿"] = {
300619,
},
["访问：充能站"] = {
300623,
300627,
300765,
300794,
},
["虚空龙卷风"] = {
300629,
300630,
1227482,
},
["召唤珊蒂斯·羽月"] = {
300632,
301420,
},
["珊蒂斯·羽月就在“附近”"] = {
300633,
301415,
},
["正在收集梦魇"] = {
300635,
300636,
300732,
},
["渡鸦——杀了我"] = {
300637,
},
["取消+开始对话"] = {
300639,
},
["首席奥术师塔莉萨就在“附近”"] = {
300641,
302227,
},
["强制允许地面坐骑"] = {
300644,
},
["[DNT] Conversation - First Pack Death"] = {
300649,
},
["窒息毒雾"] = {
300650,
443850,
443851,
443852,
446328,
446332,
458430,
},
["20%包装材料——锈栓起义军"] = {
300652,
300654,
},
["召唤鳞片"] = {
300655,
300823,
},
["[DNT] Ping - Trap Room RP"] = {
300658,
},
["吞噬软泥"] = {
300659,
319780,
1225974,
1252058,
1303526,
},
["召唤守护者林迪"] = {
300664,
},
["核子假人"] = {
300669,
},
["[DNT] Ping Direhorn - Near Grass"] = {
300673,
},
["召唤守护者艾蕾利亚"] = {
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
["制造晋荣花"] = {
300692,
},
["坚韧之魂"] = {
300695,
316911,
340843,
457427,
},
["自动漩涡打击装置"] = {
300696,
300708,
},
["召唤守护者比约恩"] = {
300697,
300700,
},
["沾有冰霜剧毒"] = {
300698,
300699,
},
["[DNT] Conversation - First Trap Deactivated"] = {
300703,
},
["[DNT] Conversation - Last Trap Deactivated"] = {
300704,
},
["脓毒污染"] = {
300705,
},
["剧毒卷须"] = {
300706,
},
["传送：艾萨拉之辉"] = {
300710,
},
["传送：黑水巨鳗"] = {
300711,
},
["传送：艾什凡女勋爵"] = {
300712,
},
["传送：孵化场"] = {
300713,
},
["无拘之怒药水"] = {
300714,
300717,
300749,
300750,
300751,
},
["召唤激光兔"] = {
300716,
315359,
},
["败血之地"] = {
300719,
300962,
},
["传送：纳迦议会"] = {
300720,
},
["自动漩涡打击装置射线"] = {
300721,
},
["传送：扎库尔"] = {
300723,
},
["传送：艾萨拉"] = {
300724,
},
["Cancel NRG-100 Auras + Flag Tracking Quest"] = {
300726,
},
["召唤守护者吉菈"] = {
300727,
},
["活力处刑"] = {
300730,
300731,
},
["满足处刑"] = {
300733,
},
["[DNT] Ping - Watcher Boss Defeated"] = {
300737,
},
["电能攀升"] = {
300739,
300740,
},
["狂野愈合药水"] = {
300741,
300744,
300752,
300753,
300754,
},
["Insatiable Torment [DNT]"] = {
300742,
},
["腐蚀者之盾"] = {
300746,
},
["天界之爪"] = {
300747,
},
["制造夜影花"] = {
300748,
},
["漩涡冲击"] = {
300755,
},
["跨界贤者玛瑙石"] = {
300756,
},
["[DNT] Console Visual"] = {
300758,
359941,
},
["[DNT] Powered"] = {
300763,
},
["粘液箭"] = {
300764,
},
["拿着小鸡"] = {
300766,
},
["窃命利刃"] = {
300771,
300772,
347976,
347977,
},
["粘液之潮"] = {
300774,
300777,
300787,
300816,
371967,
371970,
371973,
372028,
372039,
},
["传送：纳沙塔尔团队副本"] = {
300775,
},
["已购买通行证"] = {
300790,
},
["[DNT] Cooldown"] = {
300792,
397482,
},
["敞开之门"] = {
300793,
},
["隐形之触"] = {
300796,
300803,
},
["制造髓根草"] = {
300798,
},
["[DNT] Wayshrine Vehicle"] = {
300799,
},
["漩潮"] = {
300805,
300806,
},
["技能台词：诸界全开"] = {
300808,
},
["秘壁"] = {
300813,
300814,
},
["阿畅-抱怨（JDA)"] = {
300815,
},
["鹰身人阻碍部落"] = {
300819,
},
["上层精灵的裂击纲要"] = {
300830,
302188,
},
["Kill Credit: Heart Forge"] = {
300831,
},
["火山之压"] = {
300832,
},
["Kill Credit: Major Interact"] = {
300833,
},
["[DNT] Summon Dark Iron Cog"] = {
300834,
302812,
},
["散发之力"] = {
300835,
},
["Ping Alliance to Summon Harpy (DNT)"] = {
300836,
},
["被困的喷射机器人"] = {
300838,
},
["燃烧粘液"] = {
300840,
300841,
},
["液体囚笼"] = {
300842,
},
["虚空残渣"] = {
300847,
329575,
329577,
1233825,
1242553,
1276978,
1277015,
1277029,
},
["Ping Rupert to Summon Harpy (DNT)"] = {
300849,
},
["泰坦控制台"] = {
300850,
301632,
},
["烈焰喷发"] = {
300852,
300853,
300865,
300868,
300910,
383665,
},
["Cover Spell - Trigger Explosives"] = {
300854,
},
["苦痛箭雨"] = {
300855,
304870,
304875,
},
["痛苦之咬"] = {
300856,
},
["[DNT] Cosmetic - Shield Visual"] = {
300862,
},
["标出鲁伯特以取消召唤（STM）"] = {
300863,
},
["艾泽拉斯的精华"] = {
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
["倒置之疾"] = {
300882,
300883,
300888,
300889,
300957,
},
["摧毁能量之泉"] = {
300884,
},
["腐臭新星"] = {
300885,
},
["喷射机器人路径计时器"] = {
300886,
300950,
},
["亚基之荚"] = {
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
["摧毁上古结界"] = {
300891,
},
["净化喷雾"] = {
300894,
},
["虚铸护甲"] = {
300896,
},
["[DNT] Direhorn Transfer"] = {
300897,
},
["侵蚀魂核"] = {
300898,
300908,
300909,
300945,
},
["警戒哨卫"] = {
300905,
300911,
300912,
},
["上层精灵的风暴纲要"] = {
300913,
300919,
302189,
},
["溺亡宝珠"] = {
300914,
300916,
300926,
300931,
},
["Cancel Whimsy Realm"] = {
300915,
},
["风暴清剿"] = {
300917,
},
["卤岩"] = {
300918,
},
["爱水者"] = {
300921,
},
["暗影界草药学"] = {
300932,
},
["冒险跳跳兔"] = {
300934,
},
["5%包装材料——锈栓抵抗军"] = {
300936,
},
["召唤拳机"] = {
300937,
},
["发光的绿色法力珍珠"] = {
300939,
},
["发光的红色法力珍珠"] = {
300940,
},
["Cosmetic - Ranishu Eat Trash Cube - Breakable"] = {
300941,
},
["里面有什么？"] = {
300942,
},
["被强夺"] = {
300947,
},
["艾泽拉斯之心插槽解锁"] = {
300949,
},
["[DNT] Credit - Step 5 Complete"] = {
300951,
},
["腐灼"] = {
300954,
},
["赶走"] = {
300956,
1298258,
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
["新颖的法力电池"] = {
300969,
300970,
300971,
300989,
307216,
},
["Naga Spawn Visual"] = {
300973,
},
["发光的黄色法力珍珠"] = {
300974,
},
["Not Ready For Quest Credit"] = {
300977,
300981,
},
["[DNT] Emerald Dragonscale"] = {
300979,
},
["沸燃残渣"] = {
300982,
300983,
},
["[DNT] Hold Barrel"] = {
300988,
322471,
370110,
370798,
},
["Rage Boss Approach"] = {
300992,
},
["[DNT] Ping - Lift Taken"] = {
300995,
},
["艾萨拉之忿"] = {
300997,
303944,
},
["火花震击"] = {
300999,
301002,
301004,
301005,
301006,
314682,
},
["沸燃新星"] = {
301000,
301003,
},
["黑暗脓液"] = {
301008,
301147,
301154,
323461,
323462,
323464,
},
["Placeholder's Teleport Start"] = {
301011,
301062,
},
["Placeholder's Teleport"] = {
301012,
301063,
},
["赞齐尔戳刺者"] = {
301015,
},
["藻鳍"] = {
301020,
},
["闪光的钻壳蟹"] = {
301021,
},
["沙爪觅巢蟹"] = {
301022,
},
["珠芒烁壳蟹"] = {
301023,
},
["辉光烁壳蟹"] = {
301024,
},
["灿耀烁壳蟹"] = {
301025,
},
["鸣脊针刺蟹"] = {
301026,
},
["窟晦梦魇"] = {
301027,
},
["鸣脊吞噬者"] = {
301028,
},
["盲眼伏击者"] = {
301029,
},
["纳拉达之裔"] = {
301030,
},
["失心血怒鱼"] = {
301031,
},
["刀齿狂鱼"] = {
301032,
},
["无名章鱼"] = {
301033,
},
["紫晶软壳蜗牛"] = {
301034,
},
["棱彩软壳蜗牛"] = {
301035,
},
["潮光蛞蝓"] = {
301036,
},
["蠕蝓"] = {
301037,
},
["海怒"] = {
301038,
},
["雷狂"] = {
301039,
},
["护沙者"] = {
301040,
},
["鳞巢多头蛇"] = {
301041,
},
["姆格勒"] = {
301042,
},
["亡鳍蝌蚪"] = {
301043,
},
["卤岩藻魔"] = {
301044,
},
["萌芽藻魔"] = {
301045,
},
["珊瑚鞭笞者幼苗"] = {
301046,
},
["掠行鳗"] = {
301047,
},
["溺亡的角鹰兽宝宝"] = {
301048,
},
["金色的斯诺夫"] = {
301049,
},
["柔雪啃食者"] = {
301050,
},
["霉裘水豚"] = {
301051,
},
["OOX-35/MG"] = {
301052,
302102,
302148,
},
["失落的机械之握"] = {
301053,
},
["微型机器人8D"] = {
301056,
},
["审判延迟"] = {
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
["传送：心之秘室"] = {
301072,
},
["[DNT] Summon Interrogator's Whisper"] = {
301077,
},
["收集战利品"] = {
301080,
301085,
301086,
301090,
},
["更新阶段 - 黑翼阴影"] = {
301082,
},
["温泉巨口鲑钓鱼"] = {
301092,
},
["进入墓穴"] = {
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
["充能翻滚"] = {
301119,
301123,
},
["黑色撕咬"] = {
301121,
301124,
},
["虚空气泡"] = {
301126,
301247,
1234321,
1256022,
1256043,
1256044,
},
["咬骨者"] = {
301136,
},
["蜘蛛掠行机"] = {
301137,
},
["准备狮鹫"] = {
301139,
},
["追随者：船长"] = {
301140,
},
["Cheat Death - test spell DNT"] = {
301144,
},
["山巅西风"] = {
301157,
},
["分裂的小软泥怪"] = {
301162,
},
["不平衡"] = {
301163,
301164,
},
["Gryphon Ride Complete (DNT)"] = {
301165,
},
["重复行动"] = {
301169,
301244,
303126,
304409,
304410,
},
["能量线"] = {
301171,
301172,
301173,
},
["选择终极技能"] = {
301179,
},
["机器人死亡"] = {
301181,
},
["Cosmetic - Sleep Zzz - Back Sleeper"] = {
301182,
},
["Cosmetic Crash"] = {
301183,
},
["检查伤口"] = {
301186,
},
["控制台"] = {
301188,
1232540,
},
["死亡交涉"] = {
301192,
},
["Play Scene - Waterfall Ship"] = {
301198,
},
["Scott Test Vehicle Record"] = {
301201,
},
["Scott Test Interactible Conditions"] = {
301202,
},
["Follow Taxi Path"] = {
301203,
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
},
["填充光"] = {
301275,
301276,
301277,
301997,
301998,
302000,
},
["深渊治疗药水"] = {
301308,
301310,
301311,
301312,
},
["召唤溺亡者"] = {
301309,
304377,
},
["长型电路"] = {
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
["General Trigger 1 (AE)"] = {
301348,
},
["锯齿金属麦片"] = {
301358,
},
["海风鞍毯"] = {
301367,
301378,
301403,
},
["污泥光环"] = {
301372,
},
["[DNT] All Waves Complete"] = {
301390,
},
["[DNT] Wave Counter"] = {
301391,
301464,
},
["机甲点心"] = {
301392,
},
["浚皮囊袋"] = {
301405,
},
["法令：重复行动"] = {
301408,
},
["高速齿轮"] = {
301418,
301423,
301473,
},
["控制爆炸"] = {
301424,
301425,
305787,
},
["Tussel Tonks Boss Aggro Conversation"] = {
301429,
},
["召唤水墙"] = {
301432,
},
["临时力场"] = {
301434,
301561,
},
["追踪纳萨诺斯"] = {
301463,
301720,
301746,
301747,
},
["蜂王浆激怒"] = {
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
["离开墓穴"] = {
301472,
},
["强化之水"] = {
301474,
301481,
},
["破坏之水"] = {
301475,
301482,
301763,
},
["引导能量"] = {
301476,
301478,
301749,
301752,
1293867,
1303967,
},
["尖锐脊刺"] = {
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
["免费能量电池"] = {
301479,
},
["Revival Vehicle Record"] = {
301480,
},
["Ritual Complete - Trigger Attack (DNT)"] = {
301485,
},
["家禽之眼"] = {
301487,
},
["狂野电路"] = {
301490,
},
["碾压之斧"] = {
301496,
301498,
301533,
456655,
456656,
456658,
},
["升级披风"] = {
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
["竞技场内部"] = {
301501,
},
["安装压力安全阀"] = {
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
["越限测试"] = {
301514,
301515,
},
["不安之雾"] = {
301516,
},
["巨型能量电压"] = {
301518,
},
["强化之火"] = {
301519,
301563,
372979,
},
["破坏之火"] = {
301520,
301568,
},
["获取充能之鳞"] = {
301522,
301654,
},
["生物电化"] = {
301524,
304183,
},
["强化休眠之鳞"] = {
301527,
},
["取消强化休眠之鳞"] = {
301529,
},
["超导"] = {
301531,
},
["强化之地"] = {
301546,
301571,
},
["破坏之地"] = {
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
314011,
314098,
314189,
315620,
317379,
},
["释放压力"] = {
301552,
301556,
301569,
},
["飞行管理员：凯尔雅·坠月"] = {
301553,
},
["阳极偏转"] = {
301554,
},
["Cosmetic - Smoking"] = {
301560,
301565,
301567,
},
["按下红色大按钮"] = {
301572,
},
["颤栗毒素"] = {
301576,
301624,
},
["解散珊蒂斯"] = {
301577,
},
["灵魂治疗药水"] = {
301578,
307192,
},
["清除附近场地"] = {
301582,
},
["目标裂伤"] = {
301583,
},
["同行者之门"] = {
301584,
301593,
301595,
},
["艾萨拉嘲讽01"] = {
301585,
},
["Toxic Wave Precast Yell"] = {
301586,
},
["携带纳迦书籍"] = {
301588,
},
["机械陷阱-玩家（撤销施法）"] = {
301594,
},
["艾萨拉的影像"] = {
301597,
},
["Statue (DNT)"] = {
301614,
},
["酒吧常客"] = {
301615,
},
["传播中"] = {
301616,
},
["取消：传播中"] = {
301617,
},
["艾萨拉嘲讽02"] = {
301618,
},
["[DNT] Mug Offhand"] = {
301619,
},
["召唤同行者"] = {
301620,
},
["Discard Robo-Waste"] = {
301623,
301872,
},
["元素爆破"] = {
301625,
},
["黑暗帝国圣物"] = {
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
["增加世界状态"] = {
301636,
348834,
348835,
},
["同行者死亡"] = {
301637,
},
["任务隐形6"] = {
301639,
},
["Chitterspine Corpse Pile"] = {
301640,
},
["格斗回声"] = {
301641,
},
["Walton Conversation"] = {
301645,
},
["捐献：资源价值（40%）"] = {
301646,
},
["捐献：资源价值（16%）"] = {
301649,
},
["捐献：资源价值（80%）"] = {
301650,
},
["模型比例120%"] = {
301651,
},
["捐献：资源价值（6%）"] = {
301652,
},
["被遗忘的命运"] = {
301653,
301665,
},
["[DNT] Scale of the Blue Aspect"] = {
301655,
},
["意志崩溃"] = {
301656,
301771,
301773,
301774,
301795,
},
["冲向目的地"] = {
301664,
},
["自然爆裂"] = {
301666,
301668,
},
["卡雷苟斯的传送"] = {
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
["灵魂法力药水"] = {
301683,
307193,
},
["生命监视"] = {
301685,
474287,
},
["Drill Rig Tutorial: Send Event"] = {
301688,
},
["远行者箭雨"] = {
301690,
301694,
301721,
},
["远行者之眼"] = {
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
["Seen Horde (DNT)"] = {
301707,
},
["无尽末日"] = {
301709,
301716,
301717,
301729,
301748,
},
["奥术之忆"] = {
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
["远行者的箭雨"] = {
301723,
},
["契约之忆"] = {
301727,
314461,
},
["[DNT] Tankard Main Hand"] = {
301728,
},
["无尽毁灭"] = {
301730,
},
["贝恩传闻更新"] = {
301731,
},
["充气碾压"] = {
301734,
},
["底栖奥能水晶-激活"] = {
301736,
301761,
305204,
},
["底栖奥能水晶-关闭"] = {
301738,
301762,
},
["底栖奥能水晶"] = {
301739,
301758,
},
["全是垃圾"] = {
301740,
},
["锁定苔丝"] = {
301750,
},
["废物排泄"] = {
301751,
},
["网格闪电"] = {
301753,
301754,
},
["火焰奥能水晶"] = {
301765,
301900,
},
["火焰奥能水晶-激活"] = {
301766,
301898,
305205,
},
["火焰奥能水晶-关闭"] = {
301767,
301899,
},
["青翠之心"] = {
301768,
},
["黑暗折磨"] = {
301769,
},
["追踪苔丝"] = {
301775,
},
["播放过场-发现军队"] = {
301776,
},
["空-基础"] = {
301777,
},
["Construction - Gears Visual - Reclamation Rig"] = {
301782,
},
["召唤人类战士"] = {
301783,
},
["已捐献开垦钻机"] = {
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
["召唤敌人"] = {
301790,
},
["锂石奥能水晶"] = {
301791,
301859,
},
["[DNT] Check for Toy"] = {
301792,
},
["锂石奥能水晶-激活"] = {
301793,
301896,
305207,
},
["锂石奥能水晶-关闭"] = {
301794,
301897,
},
["召唤斗士"] = {
301796,
},
["召唤暗夜精灵战士"] = {
301797,
},
["20%包装材料——锈栓抵抗军"] = {
301803,
},
["任务首领屠戮者-添加玩家到威胁列表"] = {
301811,
301812,
301813,
},
["Summon Cosmetic"] = {
301814,
},
["淤泥喷射"] = {
301816,
302196,
332723,
332725,
332735,
332747,
},
["捐献：资源价值（60%）"] = {
301824,
},
["希里瓦兹之触"] = {
301825,
301828,
},
["快搞定他们！"] = {
301827,
},
["帕什玛之触"] = {
301829,
301830,
},
["忍无可忍"] = {
301831,
},
["疯狂热诚"] = {
301832,
314383,
},
["剧毒颤栗"] = {
301834,
305290,
},
["强化喷发"] = {
301836,
301849,
301851,
301862,
},
["液压重拳"] = {
301844,
451128,
456611,
},
["召唤诺比特"] = {
301845,
301848,
302310,
},
["理智丢失，移除交互能力"] = {
301846,
},
["Summoned Nuke Bot - Abandon Vehicle"] = {
301852,
},
["海盗机器人跳跃"] = {
301860,
},
["军队集结"] = {
301863,
},
["水下漫游"] = {
301865,
},
["强力闷棍"] = {
301866,
},
["找到玩家"] = {
301868,
},
["留声机：诺莫瑞根"] = {
301873,
},
["音乐选择：没有音乐"] = {
301874,
},
["音乐选择：诺莫瑞根"] = {
301878,
},
["群体击退"] = {
301880,
316883,
},
["强化深水"] = {
301883,
301885,
},
["强化大地之箭"] = {
301889,
301890,
},
["橙色喷机"] = {
301892,
},
["蓝色喷机"] = {
301893,
},
["绿色喷机"] = {
301894,
},
["投影状态"] = {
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
["艾萨拉嘲讽03"] = {
301909,
},
["艾萨拉嘲讽04"] = {
301910,
},
["上去！"] = {
301912,
369954,
370397,
},
["已经完成"] = {
301926,
},
["接受“马蒂瓦斯的实验室”"] = {
301927,
},
["召唤奥卡尼"] = {
301934,
302607,
},
["准备敬酒"] = {
301939,
},
["玛纳波夫链接：斯坦索姆"] = {
301941,
},
["已经锁定"] = {
301942,
},
["[DNT] Honey Smash"] = {
301943,
},
["敬抵抗军"] = {
301945,
},
["暮光火焰风暴"] = {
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
["播放艾萨拉过场"] = {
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
["召唤欧库勒斯"] = {
301978,
301983,
},
["传送到心之秘室"] = {
301979,
315926,
},
["放弃任务-“他们做出了选择”"] = {
301980,
},
["清醒神智药水"] = {
301981,
},
["充水囊袋"] = {
301984,
301987,
301988,
302635,
},
["肮脏喷毒怪"] = {
301985,
},
["Gunker Pool Knockback"] = {
301989,
},
["兹基"] = {
301992,
},
["地穴恶魔"] = {
301996,
},
["潮汐之石清理"] = {
302002,
},
["尖啸者"] = {
302003,
},
["浚皮"] = {
302007,
302010,
302011,
},
["剥皮技巧：浚皮（等级1）"] = {
302008,
},
["剥皮技巧：浚皮（等级2）"] = {
302012,
},
["剥皮技巧：浚皮（等级3）"] = {
302013,
},
["壁鳞"] = {
302014,
302015,
302016,
},
["尝试重新制造"] = {
302017,
302018,
},
["已拆除"] = {
302019,
313781,
},
["和加留斯交谈"] = {
302020,
},
["炸开花3000型"] = {
302021,
},
["诺比特火箭"] = {
302022,
302147,
},
["残骸旁的奈莉"] = {
302024,
},
["被低语压制"] = {
302026,
},
["女王的青睐"] = {
302029,
},
["女王的厌恶"] = {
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
["硬币喷吐"] = {
302038,
302039,
},
["出列正确"] = {
302041,
},
["列阵正确"] = {
302042,
},
["缓刑正确"] = {
302043,
},
["服从或受苦正确"] = {
302044,
},
["重复行动正确"] = {
302045,
},
["音波震荡"] = {
302046,
302051,
302085,
},
["女王的不满"] = {
302047,
},
["暗血吐息"] = {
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
["闪雷弹雨"] = {
302060,
302088,
302103,
302125,
302128,
},
["罪邪角斗士的奖赏"] = {
302061,
302062,
302063,
302064,
302065,
},
["罪邪挑战者的奖赏"] = {
302066,
302067,
302068,
302069,
302070,
},
["罪邪决斗者的奖赏"] = {
302071,
302072,
302073,
302074,
302075,
},
["罪邪争斗者的奖赏"] = {
302076,
302077,
302078,
302079,
302080,
},
["罪邪精英奖赏"] = {
302081,
},
["引导魔网"] = {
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
["奈莉藻莓"] = {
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
["HK-8型空中压制单位在你头上"] = {
302111,
},
["虚空毒牙"] = {
302112,
},
["Music Choice: TBD"] = {
302115,
302116,
302118,
302120,
302122,
},
["老獠冲锋"] = {
302117,
302121,
302124,
302126,
},
["音乐选择：完整的播放列表"] = {
302123,
},
["黑胶唱片：永远的诺莫瑞根"] = {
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
["黑胶唱片：米米尔隆的头脑风暴"] = {
302133,
},
["黑胶唱片：诺莫瑞根之战"] = {
302134,
},
["黑胶唱片：奥杜尔的深渊"] = {
302136,
},
["黑胶唱片：诺莫瑞根大捷"] = {
302137,
},
["Trap Open State"] = {
302138,
302142,
302151,
302152,
},
["纯净的虚空之翼"] = {
302143,
},
["Blackmane Supercharged Cosmetic State"] = {
302149,
},
["泽姆兰的失落藏宝图"] = {
302150,
302933,
},
["已褪色"] = {
302155,
302156,
},
["疯狂蜗牛！"] = {
302163,
302168,
302174,
},
["奈莉奴隶魔囊"] = {
302164,
},
["不羁的奥能畸裔"] = {
302171,
302176,
302177,
},
["[DNT] Halls of Origination Image"] = {
302172,
},
["奇怪的黏滑"] = {
302179,
302180,
302215,
},
["废铁炸弹"] = {
302183,
302195,
302199,
1286942,
},
["[DNT] Mogu'shan Vaults Image"] = {
302184,
},
["上层精灵的漩潮纲要"] = {
302187,
},
["上层精灵的秘壁纲要"] = {
302190,
},
["中心混乱"] = {
302191,
302193,
302203,
302207,
},
["插入内脏"] = {
302194,
},
["Cosmetic - Dance Aura"] = {
302212,
},
["达芙妮·诡拍：播放音乐"] = {
302214,
},
["骑乘OOX-轰炸鸡/MG"] = {
302217,
},
["OOX-Bomber/MG - Player (Reverse Cast)"] = {
302218,
},
["召唤诺比特法术界面"] = {
302220,
},
["茁壮生长"] = {
302222,
328015,
328016,
},
["挖掘树根"] = {
302224,
302226,
302251,
339936,
339937,
339938,
},
["召唤首席奥术师塔莉萨"] = {
302228,
},
["解散塔莉萨"] = {
302229,
},
["PTR ONLY Template Character War Campaign fixup [DNT]"] = {
302231,
},
["取消：捆绑光束"] = {
302233,
},
["调查传言"] = {
302238,
302239,
},
["找到钥匙"] = {
302245,
302246,
},
["追踪世界血脉"] = {
302247,
},
["Solesa Naksu [DNT] Name"] = {
302257,
},
["回收的机甲摩托护片"] = {
302258,
},
["堕落仆从：湮灭元素"] = {
302259,
},
["幻象钻研者的知识"] = {
302260,
},
["幻象钻研者的知识：+10%净化的纪念品"] = {
302261,
},
["奈莉口袋"] = {
302264,
},
["鲍恩口袋"] = {
302265,
},
["女王的赐福"] = {
302268,
302269,
302271,
374546,
},
["勇士之心"] = {
302273,
},
["不稳定图像"] = {
302280,
},
["分裂箭"] = {
302282,
338593,
340641,
},
["女王的愤怒"] = {
302284,
440188,
},
["意志吸取"] = {
302289,
302294,
302304,
},
["Usha Eyegouge Conversation"] = {
302290,
},
["纳米机器人维修单元"] = {
302291,
},
["诺比特：离开区域警告"] = {
302292,
},
["切割之爪"] = {
302295,
388745,
454922,
464825,
},
["Grumbol Grimhammer Conversation"] = {
302296,
},
["Cosmetic - SitGround and Drink Breakable (Gnome Mug)"] = {
302298,
},
["20%包装材料——退出诺比特"] = {
302306,
},
["远程导航装置"] = {
302307,
302308,
302311,
302312,
},
["Kill Credit: Kalecgos Met"] = {
302313,
},
["收到战士装备"] = {
302316,
},
["[UNUSED]Controlling"] = {
302320,
},
["[UNUSED]Enter Mine-Bot Vehicle [DNT]"] = {
302321,
},
["精华吸收"] = {
302326,
319687,
319688,
330468,
},
["[UNUSED]Remove Mine"] = {
302328,
},
["The Restless Cabal [DNT]"] = {
302334,
},
["暮光碎片"] = {
302336,
},
["Moving Mine-Bot 5000 Knockback Effect [DNT]"] = {
302345,
},
["完美强化变速箱"] = {
302348,
},
["深海甲壳"] = {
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
["捕鱼能手"] = {
302358,
},
["海底特技"] = {
302359,
},
["交互式海洋导航仪"] = {
302360,
},
["大理石暴风之爪"] = {
302361,
},
["大理石雷霆之翼"] = {
302362,
},
["暮光缠绕"] = {
302364,
302368,
},
["虚空深渊"] = {
302365,
302366,
1235531,
1237929,
1238128,
},
["Rare Checker"] = {
302370,
},
["聚焦生命心能"] = {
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
343816,
},
["疯狂洗礼"] = {
302373,
},
["Looted Letter"] = {
302376,
},
["商人的存货"] = {
302380,
},
["元素直觉"] = {
302381,
},
["畸变怪克星"] = {
302382,
},
["海床神行者"] = {
302383,
},
["复活生命值"] = {
302385,
305670,
},
["迷你艾泽拉斯：易吉拉·轮誓"] = {
302389,
302506,
303052,
},
["迷你艾泽拉斯底座"] = {
302391,
},
["迷你艾泽拉斯-战斗扫描"] = {
302392,
},
["迷你艾泽拉斯-来战斗吧"] = {
302393,
},
["虚空流泻"] = {
302394,
302395,
},
["Cosmetic - ChannelCastOmni Breakable (Priest - Void)"] = {
302397,
},
["Cosmetic - ChannelCastOmni Breakable (Druid - Nature)"] = {
302400,
},
["迷你艾泽拉斯爆炸"] = {
302401,
303143,
},
["Cosmetic - Using Wrench Breakable"] = {
302403,
},
["迷你艾泽拉斯：邦多·巨块"] = {
302404,
302511,
303058,
},
["迷你艾泽拉斯：扳手机器人"] = {
302405,
303144,
303145,
},
["一叶障目"] = {
302406,
},
["迷你艾泽拉斯：穴霸"] = {
302407,
302551,
303035,
},
["迷你艾泽拉斯展示底座：麦卡贡"] = {
302408,
302445,
},
["穴霸装束（迷你）"] = {
302409,
},
["奥术镜像"] = {
302410,
401648,
1228033,
1228034,
},
["虚空影像"] = {
302411,
1266776,
},
["水之影像"] = {
302412,
},
["能量控制器"] = {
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
["迷你艾泽拉斯展示底座"] = {
302414,
},
["传送：永恒王宫"] = {
302415,
},
["迷你艾泽拉斯：欧沃斯巴克"] = {
302416,
302557,
303054,
},
["女王法令：势不可挡"] = {
302417,
302418,
},
["女王法令：隐藏"] = {
302420,
302421,
},
["迷你艾泽拉斯：加兹鲁维"] = {
302422,
302518,
303053,
},
["迷你艾泽拉斯：HK-8"] = {
302423,
302559,
303057,
},
["迷你艾泽拉斯：麦卡贡国王"] = {
302424,
302572,
303055,
},
["迷你艾泽拉斯：艾拉兹敏"] = {
302425,
302519,
303056,
},
["迷你艾泽拉斯：柯克·斯塔加德"] = {
302426,
302574,
303060,
},
["屠猎者火炮（迷你）"] = {
302427,
},
["心灵炸弹"] = {
302429,
302431,
},
["可以治疗黑角"] = {
302430,
},
["迷你艾泽拉斯：齿星"] = {
302444,
302582,
303062,
},
["寒冰之路"] = {
302452,
302453,
302522,
},
["堕落冰霜碎片"] = {
302454,
},
["堕落烈焰碎片"] = {
302456,
},
["[DNT] Summon Eye Spy Whisper"] = {
302458,
},
["泳者之足"] = {
302459,
},
["[DNT] Pheromone Trail"] = {
302462,
},
["迷你艾泽拉斯——立即消灭"] = {
302464,
},
["内置海洋导航仪"] = {
302467,
},
["幻影裂伤"] = {
302474,
},
["准多面体扫描仪"] = {
302476,
302485,
305256,
},
["严惩"] = {
302477,
316612,
319212,
319215,
319221,
322554,
322567,
418297,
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
["召唤手掌"] = {
302486,
},
["奥术休憩"] = {
302490,
},
["生成塔莉萨"] = {
302492,
},
["虚空溢出物"] = {
302494,
},
["达芙妮·诡拍：DJ耳机"] = {
302495,
},
["沧海圣匣"] = {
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
["战败者的凝结之血"] = {
302498,
},
["燎原战场之狂"] = {
302499,
},
["迷你艾泽拉斯第二次机会"] = {
302501,
},
["底栖环保人士"] = {
302502,
},
["迷你艾泽拉斯：耐诺·万坠"] = {
302505,
302576,
303059,
},
["最后一刺"] = {
302507,
305996,
},
["Trogg Defeated Conversation"] = {
302510,
},
["暗黑法球"] = {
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
["暴露躯体"] = {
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
["丢下淤泥罐"] = {
302528,
},
["HK enroute to Junkwatt Depot"] = {
302532,
},
["淤泥罐"] = {
302533,
},
["活化淤泥"] = {
302535,
302649,
},
["汹涌潮汐"] = {
302538,
302539,
302542,
},
["Players Enter Bondo's Yard"] = {
302544,
},
["Javelin of Suramar (DNT)"] = {
302545,
302548,
},
["破裂海床"] = {
302546,
},
["Zone Intro RP"] = {
302549,
},
["涌动之潮"] = {
302550,
302579,
302580,
306146,
},
["镇静之尘"] = {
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
["Play Scene - Seeing the Army"] = {
302567,
},
["Naga Channel"] = {
302569,
},
["迷你艾泽拉斯旗帜：狂小鼠"] = {
302575,
},
["鸣脊蜕变"] = {
302578,
},
["Players Enter The Heaps"] = {
302581,
},
["迷你艾泽拉斯：爆破金刚"] = {
302584,
302586,
303061,
},
["[DNT] Teleport - Mogu'shan Palace"] = {
302590,
},
["退出载具"] = {
302598,
},
["前线坚韧"] = {
302599,
},
["耐普图隆之手"] = {
302602,
},
["Play Scene - Meeting Azshara"] = {
302609,
304957,
},
["test knockback"] = {
302613,
},
["奈莉藻莓短缺"] = {
302615,
},
["迷你艾泽拉斯箭头"] = {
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
["奈莉口味01"] = {
302626,
},
["奈莉口味08"] = {
302634,
},
["Naga Centaur Lieutenant Present"] = {
302638,
},
["Poen Pocket Trigger"] = {
302641,
},
["潮汐之赐"] = {
302642,
},
["迷你艾泽拉斯展示底座：纳沙塔尔"] = {
302643,
302644,
},
["凯帕腐化"] = {
302647,
302741,
},
["迷你艾泽拉斯：茜拉姬女士-X"] = {
302652,
},
["迷你艾泽拉斯：图尔格-X"] = {
302653,
},
["Finished Ralia's Ritual Aura (DNT)"] = {
302654,
},
["迷你艾泽拉斯：奥玛斯-X"] = {
302655,
},
["Cosmetic Unlock"] = {
302658,
},
["Neri POI Gate"] = {
302660,
},
["奈莉鸣脊之脊"] = {
302661,
},
["Vim POI Gate"] = {
302663,
},
["Vim POI Tidestone"] = {
302665,
},
["奈里海藻草，满"] = {
302666,
},
["奈里海藻草，短缺"] = {
302667,
},
["推动"] = {
302668,
302676,
317354,
345848,
359132,
362165,
362166,
372998,
373002,
1309457,
},
["现实流转"] = {
302669,
302670,
302916,
302952,
302953,
302957,
302961,
302962,
302984,
302985,
},
["奈莉毒鳍龙"] = {
302672,
},
["[DNT] Statue Visual"] = {
302673,
306901,
},
["海达希亚"] = {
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
["奈莉-破蛋"] = {
302684,
},
["Anti-Gravity Pack[DNT]"] = {
302685,
},
["等待"] = {
302686,
310814,
310843,
310844,
312032,
312033,
312035,
330845,
333028,
410543,
1290160,
},
["Poen POI Nar'anan"] = {
302688,
},
["虚空媾和"] = {
302696,
302702,
302960,
303104,
},
["[DNT] Puzzle Solved"] = {
302705,
},
["奈莉口味02"] = {
302715,
},
["奈莉口味03"] = {
302716,
},
["奈莉口味04"] = {
302717,
},
["奈莉口味05"] = {
302719,
},
["奈莉口味06"] = {
302720,
},
["太阳光环"] = {
302721,
317445,
},
["美酒节大胃王奖杯"] = {
302723,
302750,
362988,
},
["[DNT] Summon Collision"] = {
302725,
},
["回到海达希亚身边"] = {
302726,
},
["奈莉口味07"] = {
302727,
},
["奈莉口味09"] = {
302728,
},
["奈莉口味10"] = {
302729,
},
["美酒节大胃王冠军"] = {
302730,
},
["鲍恩口味01"] = {
302737,
},
["鲍恩口味02"] = {
302738,
},
["鲍恩口味03"] = {
302739,
},
["鲍恩口味04"] = {
302740,
},
["鲍恩口味05"] = {
302742,
},
["鲍恩口味06"] = {
302743,
},
["鲍恩口味07"] = {
302744,
},
["鲍恩口味08"] = {
302745,
},
["鲍恩口味09"] = {
302746,
},
["鲍恩口味10"] = {
302747,
},
["脑摩蛛爆炸"] = {
302748,
},
["鲍恩鳗鱼肉"] = {
302749,
},
["鲍恩甲壳"] = {
302751,
},
["鲍恩水流"] = {
302752,
},
["鲍恩项圈"] = {
302753,
},
["鲍恩深水鳐卵"] = {
302754,
},
["鲍恩深水鳐肉"] = {
302755,
},
["Aura - Ground/Swim Interrupt"] = {
302756,
},
["鲍恩卷轴"] = {
302757,
},
["美酒节大胃王荣耀"] = {
302758,
302759,
304930,
},
["位于结界内"] = {
302761,
302762,
},
["海兽嘶吼"] = {
302763,
302773,
},
["Anti-Gravity Backpack Ride [DNT]"] = {
302764,
},
["Anti-Gravity Backpack - Reverse Cast Ride [DNT]"] = {
302765,
},
["携带无助的小动物"] = {
302766,
302787,
},
["Stand Alone Change Duration"] = {
302767,
},
["充能撕咬"] = {
302768,
302772,
447921,
},
["反抗重力"] = {
302771,
1239219,
},
["荧光海藻"] = {
302775,
302776,
},
["[UNUSED]Remove Mine Success Visual [DNT]"] = {
302777,
},
["强化翻滚涟漪"] = {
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
["导电唾液"] = {
302792,
302798,
},
["迅捷幽灵深水鳐"] = {
302794,
},
["迅捷幽灵磁力飞行器"] = {
302795,
},
["迅捷幽灵装甲狮鹫"] = {
302796,
},
["迅捷幽灵翼手龙"] = {
302797,
},
["Gossip Cooldown [DNT]"] = {
302801,
},
["[DNT] Bee On Wall"] = {
302802,
},
["掉落无助的小动物"] = {
302803,
},
["[DNT] Bee On Wall 02"] = {
302804,
},
["[DNT] Bee On Wall 03"] = {
302805,
},
["活动猢狲被击败"] = {
302806,
},
["8.2 Junkyard Dungeon - Sludge Boss - Achievement Critter - 01 Cosmetics"] = {
302817,
},
["维姆口味01"] = {
302821,
},
["维姆口味02"] = {
302822,
},
["维姆口味03"] = {
302823,
},
["维姆口味04"] = {
302824,
},
["维姆口味05"] = {
302825,
},
["维姆口味06"] = {
302826,
},
["维姆口味07"] = {
302827,
},
["维姆口味08"] = {
302828,
},
["维姆口味09"] = {
302829,
},
["维姆口味10"] = {
302830,
},
["维姆任务吹响"] = {
302831,
},
["维姆任务嬉闹"] = {
302832,
},
["维姆任务多头蛇"] = {
302833,
},
["维姆任务发现"] = {
302834,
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
["多重苦痛钉刺"] = {
302842,
},
["全息影像球"] = {
302845,
},
["生成威胁"] = {
302846,
},
["生物电化吸收"] = {
302852,
302857,
302862,
304835,
},
["陶矢就在附近"] = {
302854,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
