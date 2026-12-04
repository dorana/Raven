local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["召回他人之语"] = {
4,
},
["自杀"] = {
116325,
117455,
},
["抽取法力"] = {
14,
},
["Major Heal Self (TEST)"] = {
24,
},
["昏迷"] = {
131030,
},
["Bind Self (TEST)"] = {
26,
},
["冲锋"] = {
88539,
287039,
},
["变形术"] = {
166060,
173613,
189172,
334111,
360313,
1247629,
1264209,
},
["恢复"] = {
339329,
},
["防御"] = {
415971,
415975,
},
["猎豹形态"] = {
1276743,
1276807,
},
["逃脱"] = {
279332,
},
["充能"] = {
337889,
369100,
},
["旋风斩"] = {
223153,
1285976,
1285977,
},
["潜行"] = {
289748,
},
["地狱烈焰"] = {
1316454,
1316455,
1316456,
},
["斩击"] = {
467059,
},
["治疗"] = {
120962,
},
["狂乱"] = {
117752,
1292035,
1310722,
},
["毁灭"] = {
189427,
},
["点燃"] = {
285455,
},
["传送"] = {
47754,
115237,
143313,
150542,
211450,
211454,
217272,
226889,
226890,
237355,
279101,
280879,
280892,
280893,
288745,
292670,
303465,
321979,
322069,
322070,
332379,
333864,
345292,
356475,
356835,
358376,
368885,
369214,
430310,
430313,
430314,
430316,
461381,
1252811,
1253250,
1278019,
1278020,
1278141,
1278142,
1280559,
1280561,
1280603,
1280604,
1280613,
1280614,
1280637,
1280638,
1280643,
1280644,
1280656,
1280657,
1282749,
1282752,
1282754,
1282756,
1284148,
1284156,
1284164,
1284165,
1284166,
1284167,
1294898,
1297332,
},
["治疗光环"] = {
48200,
},
["逃跑"] = {
294974,
},
[""] = {
414785,
269039,
230508,
},
["爆炸"] = {
100626,
100627,
105380,
},
["践踏"] = {
163174,
},
["恐惧"] = {
246277,
},
["灵魂石"] = {
201060,
},
["关闭"] = {
241358,
247196,
},
["火炮"] = {
111530,
},
["投掷火炬"] = {
142251,
},
["相位潜行"] = {
1232207,
},
["失控"] = {
237357,
},
["决斗"] = {
62863,
},
["救赎"] = {
70012,
},
["变形"] = {
181483,
181698,
181699,
181752,
185255,
206406,
261830,
},
["召唤恶魔"] = {
308310,
},
["被遗忘者的意志"] = {
412757,
},
["召唤螃蟹"] = {
361043,
373504,
},
["鼓舞"] = {
336166,
},
["诅咒之血"] = {
314206,
},
["陷阱"] = {
1265545,
},
["电击"] = {
386031,
},
["伏击"] = {
271093,
271116,
},
["召唤效果"] = {
199249,
},
["炸弹"] = {
119342,
},
["月火术"] = {
428545,
},
["投石"] = {
150076,
},
["阅读卷轴"] = {
1264575,
},
["锁定"] = {
303152,
330967,
},
["击退"] = {
239315,
261481,
},
["土拨鼠"] = {
263897,
},
["烈焰喷射"] = {
1216286,
1216397,
},
["放置炸药"] = {
156329,
156360,
156361,
156362,
156364,
},
["奥术冲击"] = {
231899,
231902,
},
["传送到诺莫瑞根"] = {
288098,
},
["传送门：奥格瑞玛"] = {
345469,
},
["奥术强化"] = {
225055,
},
["剑刃乱舞"] = {
331851,
},
["神圣之火"] = {
1309090,
},
["乱舞"] = {
420955,
},
["喝下治疗药水"] = {
415444,
},
["放置诱饵"] = {
264310,
},
["灵魂支配"] = {
117543,
117544,
117545,
117546,
117547,
117548,
117549,
117687,
117688,
121068,
121070,
121071,
121072,
121089,
121091,
121111,
121112,
},
["腐烂胆汁"] = {
338681,
},
["暗影形态"] = {
284439,
},
["闪电打击"] = {
356745,
},
["燃烧"] = {
120161,
},
["吞噬魔法"] = {
182657,
},
["制造中空徽记"] = {
17269,
},
["制造骨尘"] = {
17270,
},
["灵魂回归"] = {
120715,
},
["气泡"] = {
258478,
429437,
},
["亡者复生"] = {
257846,
},
["集中"] = {
77442,
},
["召唤凤凰"] = {
361535,
361536,
},
["闪电"] = {
147804,
},
["诱捕"] = {
305926,
},
["瞄准射击"] = {
131024,
},
["火花"] = {
1237894,
},
["狂暴"] = {
169504,
},
["时间停止"] = {
246058,
},
["完全成长"] = {
352543,
352712,
352713,
352714,
352715,
352716,
352717,
},
["升级"] = {
385392,
385394,
385395,
385396,
},
["流星"] = {
120194,
120195,
},
["辉煌圣光"] = {
138811,
},
["制造灵魂碎片"] = {
24827,
},
["恶魔变形"] = {
138033,
},
["火焰喷射器"] = {
133377,
133618,
417851,
},
["发射火箭"] = {
135536,
135537,
294011,
294012,
294013,
294014,
},
["奥术洪流"] = {
297592,
},
["强风"] = {
76147,
},
["吞噬"] = {
38979,
354890,
},
["海妖之歌"] = {
186969,
},
["正义之怒"] = {
150626,
169368,
},
["梦魇生物"] = {
418110,
},
["能量虹吸"] = {
228342,
},
["虚空冲击"] = {
433974,
},
["漂浮"] = {
429473,
},
["能量涌动"] = {
137550,
},
["磁性牵引"] = {
120111,
},
["伪装"] = {
314025,
},
["灰烬使者之怒"] = {
184323,
},
["净化烈焰"] = {
286467,
},
["激活"] = {
291222,
411401,
422263,
1247306,
1247319,
1247321,
1263994,
1264474,
1266459,
1288951,
},
["召唤灰烬元素"] = {
319419,
},
["神圣之地"] = {
320737,
345059,
345062,
},
["旋风"] = {
37363,
42563,
1327112,
},
["引爆"] = {
117241,
},
["俯冲"] = {
188556,
188694,
},
["空间扭曲"] = {
1281444,
},
["邪能灌注"] = {
233482,
233994,
233995,
234402,
237733,
240368,
},
["刃舞"] = {
104995,
194257,
1241260,
},
["尖啸"] = {
1251461,
},
["修理"] = {
1241817,
},
["召唤孢子蝠"] = {
420777,
420778,
},
["毒伤"] = {
276245,
},
["风怒"] = {
163084,
},
["咆哮"] = {
1264632,
},
["吞噬精华"] = {
284891,
},
["传送到银月城"] = {
255827,
},
["风暴之力"] = {
385793,
},
["烈焰波"] = {
424918,
},
["自然之怒"] = {
1245149,
},
["引力失效"] = {
241902,
},
["暗影视界"] = {
34709,
225649,
422392,
},
["灌注"] = {
315696,
332921,
},
["水柱喷射"] = {
131548,
},
["奥术风暴"] = {
1227785,
},
["召唤灵魂图腾"] = {
116964,
},
["Dummy"] = {
279428,
279429,
279431,
279432,
289831,
289832,
289833,
289835,
289837,
289838,
289839,
289840,
289841,
},
["回响"] = {
127545,
},
["能量"] = {
289670,
289671,
289752,
289758,
289763,
289764,
},
["暗影步"] = {
296264,
},
["虚空吐息"] = {
1283430,
},
["镜像"] = {
109126,
118220,
391033,
},
["死亡印记"] = {
433421,
},
["正义祝福"] = {
254210,
},
["突刺"] = {
214666,
},
["暗影穹顶"] = {
235294,
},
["尘土飞扬"] = {
131721,
},
["溃烂之伤"] = {
1227025,
},
["强化"] = {
1301201,
},
["灵魂之盾"] = {
130679,
},
["放逐"] = {
116272,
177306,
},
["闪耀"] = {
460972,
},
["被曝光"] = {
1226632,
},
["闪电充能"] = {
434466,
},
["乘坐载具"] = {
120059,
137253,
},
["火焰"] = {
424110,
454734,
},
["划船"] = {
1261691,
},
["Camera Shake - Tremor"] = {
69235,
155371,
},
["灵魂飞弹"] = {
270476,
},
["奔踏"] = {
151358,
},
["击飞"] = {
52063,
},
["受伤"] = {
168215,
},
["Ride Vehicle"] = {
164314,
286660,
},
["任务完成"] = {
206864,
471360,
},
["Recently Inoculated"] = {
47675,
},
["Mole Machine Player Land"] = {
47676,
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
["Telestra Spawns Back In"] = {
47714,
},
["Gong Effect"] = {
47730,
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
},
["金亚拉克之怒"] = {
47744,
},
["Dark Iron Light Aura, Blue"] = {
47759,
},
["Dark Iron Light Aura, Red"] = {
47760,
},
["Headless Horseman Matron Quest Accepted"] = {
47768,
},
["Matron Event"] = {
47771,
},
["大领主的威严"] = {
47786,
47787,
},
["作战魔像充能"] = {
47799,
},
["战歌地雷"] = {
47839,
},
["Cosmetic - Purple Ghost Aura"] = {
47840,
},
["Scourge Beam"] = {
47850,
},
["EMP"] = {
47911,
},
["You're a ...! (Parent)"] = {
47912,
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
47963,
},
["[DND] Force Response - Salute (0. Aura)"] = {
47934,
},
["水晶之刺"] = {
47936,
47941,
47942,
47943,
47947,
47958,
57082,
57083,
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
["被营救的士兵"] = {
47967,
47968,
},
["督军的壁垒"] = {
47975,
},
["Scourge Conversion Beam"] = {
47976,
},
["乘坐角鹰兽前往冬拥湖"] = {
48013,
},
["释放灵魂"] = {
1314358,
},
["摧毁冬拥湖建筑"] = {
48034,
48035,
},
["Orb Visual"] = {
48044,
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
["Spirit of Competition: Participant (Effect)"] = {
48056,
},
["Spirit of Competition: Winner (Effect)"] = {
48057,
},
["放置供品"] = {
48059,
},
["遗忘光环"] = {
48143,
},
["Horseman's Conflagration Sound Throttle"] = {
48148,
},
["Horseman's Conflagration Sound"] = {
48149,
},
["竞争之魂：参与"] = {
48163,
},
["竞争之魂：获胜"] = {
48164,
},
["阿鲁高引导"] = {
48185,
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
},
["Arugal Hulk Out Channel"] = {
48202,
},
["交还科多兽"] = {
48203,
48204,
},
["重压"] = {
48222,
48223,
},
["抓起骷髅"] = {
48285,
},
["投掷骷髅"] = {
48284,
},
["选择灵魂"] = {
48306,
},
["Channel Ymiron -> Spirit"] = {
48307,
},
["King Spirit 01 Visual"] = {
48308,
},
["治愈感染"] = {
48309,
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
["Channel Spirit -> Ymiron"] = {
48316,
},
["厕所"] = {
48321,
48339,
},
["不适"] = {
48323,
53017,
},
["Indisposed II"] = {
48324,
},
["灰尘弥漫"] = {
48329,
},
["制造琥珀种子"] = {
48330,
},
["发狂"] = {
48333,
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
["呻吟"] = {
48343,
},
["Helpless Wintergarde Villager Aggro Aura"] = {
48361,
48362,
},
["厕所里的呻吟声"] = {
48382,
},
["感染伤口"] = {
354571,
},
["Kill Credit"] = {
284843,
287454,
1219013,
},
["湮灭"] = {
358640,
},
["火箭攻击"] = {
49058,
},
["极度易爆"] = {
49171,
},
["飞往群星之墓的狮鹫"] = {
49511,
},
["冰冷触摸"] = {
70589,
70591,
},
["火箭加速"] = {
142005,
142018,
},
["前往西部卫戍要塞"] = {
50028,
},
["虚灵利口酒变异"] = {
50368,
},
["骑乘训练师广告"] = {
50398,
50399,
},
["Crystal Spike Pre-visual"] = {
50442,
},
["Ride Wilhelm"] = {
50556,
},
["野蛮撕扯"] = {
50871,
},
["Rocket (Hits Target)"] = {
50892,
},
["Kyle's Test Spell 2(Internal Only)"] = {
51220,
},
["隐形"] = {
391028,
},
["源生石像的召唤"] = {
52081,
},
["元素大师"] = {
52290,
},
["冷却"] = {
398845,
},
["野蛮咆哮"] = {
52610,
62071,
},
["符文能量"] = {
138214,
195191,
},
["巫毒娃娃"] = {
115999,
116000,
120299,
120323,
122151,
},
["惊骇"] = {
290022,
},
["反魔法屏障"] = {
205727,
},
["闪电新星"] = {
57322,
140574,
},
["相位转移"] = {
1284352,
},
["传送到岩石大厅"] = {
288106,
},
["移除闹鬼的纪念品"] = {
54041,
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
230352,
},
["泰莱尔之舞"] = {
54398,
},
["达拉然焰火"] = {
243501,
},
["清理"] = {
1240460,
},
["风暴冲击"] = {
220379,
},
["To Icecrown Airship - Teleport to Airship (A)"] = {
56917,
},
["To Icecrown Airship - Teleport to Airship (H)"] = {
57417,
},
["To Icecrown Airship - Player - Aura - Teleport to Dalaran Trigger"] = {
57461,
},
["Icecrown Airship - A - Attack - 03 Cannon Fire"] = {
57945,
},
["Icecrown Airship - A - Attack - 01 Target Check"] = {
57962,
},
["Icecrown Airship - A - Attack - 02 Cannon Shield Fire"] = {
58021,
},
["Icecrown Airship - H - Attack - 01 Target Check"] = {
58112,
},
["惊恐"] = {
218958,
},
["鲜血虹吸"] = {
259195,
259222,
},
["大地之刺"] = {
381361,
},
["黑暗之握"] = {
151313,
},
["死疽打击"] = {
115803,
},
["碾压"] = {
317175,
},
["滑行"] = {
360868,
},
["触须"] = {
269430,
},
["火鸡填料"] = {
61813,
},
["嘭！"] = {
303327,
},
["宠物看管"] = {
61853,
},
["石化吐息"] = {
216065,
},
["泰达希尔树苗"] = {
62499,
62504,
},
["长枪攻击！"] = {
387155,
},
["自我恐惧"] = {
68326,
},
["将视野绑定至深水炸弹"] = {
62695,
},
["骑乘决斗"] = {
62875,
},
["火箭打击"] = {
283905,
298427,
298754,
298763,
302234,
302235,
456725,
},
["银色锦标赛邀请函"] = {
63823,
},
["银色锦标赛邀请函（效果）"] = {
63824,
},
["虚弱"] = {
376834,
},
["尝试近战目标"] = {
64204,
},
["尝试远程目标"] = {
64211,
},
["尝试冲锋目标"] = {
64212,
},
["兽群之力"] = {
359768,
},
["雪堆"] = {
401541,
},
["磁场"] = {
120099,
120100,
120102,
120118,
120119,
},
["搭乘"] = {
337456,
397463,
},
["开火！"] = {
125611,
1214601,
1216521,
},
["装饰锁链"] = {
65612,
71211,
73964,
75843,
75844,
76489,
77531,
141553,
},
["[DND] Explosion"] = {
65725,
},
["击退自己"] = {
348481,
},
["治疗弹"] = {
65886,
},
["虚空传送门"] = {
261615,
},
["Venomhide Raptor Spawn Check"] = {
66926,
},
["Riding Trainer Advertisement Effect"] = {
67109,
67110,
67111,
},
["C-14型电磁步枪"] = {
67366,
},
["跳虫冲刺"] = {
1224657,
},
["Zergling Attack"] = {
67400,
},
["死者记忆"] = {
67704,
},
["不稳定的空气新星"] = {
68922,
},
["奥妮克希亚雏龙"] = {
69006,
},
["召唤蝾螈"] = {
361068,
370139,
388975,
388977,
389552,
},
["[DND] Dustfall"] = {
70179,
},
["离开"] = {
460640,
472431,
1217012,
},
["硬着陆"] = {
70910,
},
["破坏"] = {
107268,
292785,
},
["窒息毒气"] = {
279197,
},
["机枪扫射"] = {
93479,
},
["冰霜洪流"] = {
103962,
104050,
},
["正在收集"] = {
361757,
},
["乘坐采矿车"] = {
261487,
},
["狩猎"] = {
202579,
},
["恐怖之雾"] = {
74061,
},
["水晶转化"] = {
74485,
},
["召唤树"] = {
418040,
418044,
418048,
424045,
},
["将视野绑定至伯纳德"] = {
74886,
},
["惊魂咆哮"] = {
377707,
},
["流沙"] = {
274234,
},
["Brian's 4.0 Taxi Start Spell"] = {
75812,
},
["土灵恢复"] = {
76144,
},
["复苏泼溅"] = {
76149,
},
["震地"] = {
128053,
},
["观察啮咬"] = {
76745,
},
["检查"] = {
187307,
228933,
},
["痛殴"] = {
347210,
},
["召唤图腾"] = {
118293,
118294,
118295,
118296,
},
["岩池绳子（右）"] = {
77455,
},
["出租车至萨达拉瞭望台"] = {
77600,
},
["投掷绳子"] = {
373068,
383055,
},
["Nemesis Crystal Red Glow Effect"] = {
77742,
},
["Nemesis Crystal Examination"] = {
77753,
},
["追踪"] = {
106476,
106865,
},
["岩池绳子（左）"] = {
79380,
},
["雷希耶尔之花"] = {
79382,
},
["抱摔"] = {
127342,
},
["血之狂热"] = {
378063,
},
["屏障"] = {
1226439,
},
["Ongolongo - Chain Visual"] = {
79806,
79807,
},
["红雾"] = {
302455,
},
["破门"] = {
127419,
127420,
127421,
},
["鲜血爆发"] = {
269907,
},
["装饰绳索"] = {
81759,
},
["寒冰宝珠"] = {
327137,
},
["取消召唤"] = {
365589,
},
["恶心"] = {
310979,
},
["战斗训练"] = {
323071,
},
["[DND] Branching Death"] = {
84592,
},
["腐化"] = {
463598,
},
["团队标记 1"] = {
84996,
},
["团队标记 2"] = {
84997,
},
["团队标记 3"] = {
84998,
},
["团队标记 4"] = {
84999,
},
["团队标记 5"] = {
85000,
},
["哈里森的绳子"] = {
85051,
},
["尘爆"] = {
133874,
138970,
298776,
327169,
393856,
440704,
},
["Harrison's Rope Beam 01"] = {
85316,
94020,
},
["Harrison's Rope Beam 02"] = {
85323,
94021,
},
["菲奥拉左手的绳子"] = {
85610,
},
["菲奥拉右手的绳子"] = {
85611,
},
["传送至地面"] = {
350876,
},
["Observe Gnaws 02"] = {
86437,
},
["收集中"] = {
314724,
},
["Copy Damage"] = {
125458,
},
["灵体形态"] = {
296497,
},
["坍缩之星"] = {
1244886,
},
["[DNT] Cancel"] = {
1239921,
1240087,
1241607,
},
["Cosmetic Rope"] = {
87926,
},
["拾取"] = {
383927,
},
["大门爆炸"] = {
148964,
},
["风暴充能"] = {
188372,
},
["饱餐"] = {
321402,
},
["战斗准备"] = {
210418,
427241,
},
["看打！"] = {
89442,
},
["洛斯贝格海鸥"] = {
90268,
},
["犰狳幼崽"] = {
96452,
},
["风之隧道"] = {
373173,
},
["幼狐"] = {
93698,
},
["Flamethrower Stream"] = {
91101,
},
["占位字符"] = {
181857,
182586,
183687,
184509,
184772,
185211,
186212,
186498,
186670,
186784,
187192,
188954,
188955,
189866,
191749,
191828,
192045,
193343,
199342,
200563,
200890,
201083,
202186,
203010,
203012,
203013,
203347,
203908,
204249,
204322,
204323,
204325,
204326,
206568,
215305,
217293,
218179,
218180,
218181,
229873,
229874,
},
["膜拜"] = {
91317,
},
["完成"] = {
1285472,
},
["Abandon Vehicle"] = {
116559,
},
["Cosmetic - Multicolor Ghost Aura"] = {
93853,
},
["Camera Shake - Demon Creator"] = {
94157,
},
["召唤德莱尼"] = {
94400,
},
["Drink Mana Potion"] = {
94527,
},
["召唤剑舞者"] = {
94691,
},
["毁灭之梦"] = {
424850,
427407,
},
["Camera Shake"] = {
151232,
151239,
151240,
},
["Moonkin Hatchling Sit [DND]"] = {
95800,
},
["Moonkin Hatchling Dance [DND]"] = {
95801,
},
["Wintersaber Cub Spawn Check"] = {
96108,
},
["布温巴的协助"] = {
96613,
},
["火刃之网"] = {
96661,
},
["[ph] Bwemba Cleanse Serpent Poison Credit"] = {
97295,
},
["烬网虫茧"] = {
97503,
97535,
97539,
},
["召唤被俘的海加尔德鲁伊"] = {
97518,
97986,
},
["召唤暗影守望者"] = {
97561,
},
["守望者之链"] = {
97586,
97994,
97996,
},
["Ping"] = {
120510,
120602,
120603,
133482,
166339,
},
["召唤火焰鞭笞者"] = {
98144,
98212,
98220,
98298,
},
["召唤窒息之藤"] = {
98217,
},
["血性狂乱"] = {
265069,
},
["泰蕾苟萨献祭"] = {
98271,
98425,
},
["召唤艾薇尔拉"] = {
98299,
},
["Summon Revived Tree"] = {
98372,
},
["泰蕾苟萨的精华"] = {
100169,
},
["骑乘载具"] = {
193555,
},
["Summon Burnt Tree Controller"] = {
99227,
},
["格罗姆高守卫者 - 失败"] = {
99420,
},
["许可"] = {
306614,
306671,
306674,
},
["Test Spell"] = {
182100,
},
["玛法里奥之种"] = {
100490,
},
["壮丽自然"] = {
100494,
},
["玛法里奥之赐"] = {
100507,
},
["召唤哨卫之树的种子"] = {
100510,
},
["种下哨卫之种"] = {
100603,
},
["莉吉特的火箭"] = {
100607,
},
["灰熊战利品"] = {
100776,
},
["搜寻"] = {
1226635,
},
["Cosmetic Rope Beam"] = {
103109,
119901,
119959,
},
["An Windfur (Boss Fight summon)"] = {
103715,
},
["[DND] Ritual Magic Beam"] = {
104158,
},
["[DND] Ritual of Spiritbinding Bolt PZ"] = {
104173,
},
["[DND] Ritual of Spiritbinding Bolt Golem"] = {
104175,
},
["元素之力"] = {
154458,
},
["点燃挑战者火炬"] = {
105151,
},
["[DND] Spooky Ghost Aura"] = {
105202,
},
["暗影"] = {
120767,
},
["Frightened Winds Offtime Aura"] = {
105678,
},
["塞拉摩旗帜"] = {
105690,
},
["火箭电台"] = {
105724,
},
["剑刃漩涡"] = {
105856,
},
["影踪派跳跃"] = {
115414,
115415,
115416,
},
["影踪派鞠躬"] = {
106046,
106211,
119054,
119060,
},
["召唤安度因"] = {
106077,
113825,
133981,
133992,
},
["水流长枪喷溅"] = {
106216,
},
["火之球"] = {
115324,
115325,
},
["招架姿态"] = {
106844,
},
["灵魂之握"] = {
116158,
},
["Shan Jitong Kill Credit"] = {
106557,
},
["钢铁漩涡"] = {
106699,
},
["坠落"] = {
307313,
351341,
351345,
358299,
},
["发射真气"] = {
106825,
},
["瓶中蟾蜍"] = {
106845,
},
["AICast: Bottle Toad"] = {
106846,
},
["Pick a Player"] = {
107097,
},
["The Golden Dream: Teleport"] = {
107972,
},
["打开绳索"] = {
108689,
},
["操控时间"] = {
348432,
},
["霜冻"] = {
154817,
},
["传送门"] = {
422197,
422198,
422199,
422200,
422201,
422202,
422203,
422204,
422205,
422206,
422207,
422208,
422209,
422210,
422211,
422212,
422258,
1270127,
},
["Placeholder"] = {
461147,
461148,
},
["影踪派匿踪"] = {
115410,
},
["哨兵的视界"] = {
110623,
},
["放置"] = {
411849,
},
["光明之刃"] = {
112955,
},
["Reset Dog"] = {
111674,
},
["恶魔传送门"] = {
130935,
207944,
210230,
},
["解除护甲"] = {
113969,
113970,
},
["Force Cast"] = {
112962,
},
["查看敌人"] = {
113384,
},
["绝望尖啸"] = {
113998,
},
["绝望召唤"] = {
114849,
},
["迷惑达金"] = {
114894,
},
["Player Farm - Plot 1 Harvest Cooldown"] = {
115641,
},
["Player Farm - Plot 2 Harvest Cooldown"] = {
115645,
},
["纵情狂欢"] = {
115674,
},
["Experienced Guide Despawn Trigger"] = {
116024,
},
["Despawn Experiended Guide"] = {
116025,
},
["灵魂越界"] = {
116161,
116166,
116195,
},
["生命如此脆弱"] = {
116227,
121475,
},
["灵魂剥离"] = {
116275,
116276,
131673,
131675,
131677,
},
["Player Farm - Plot 3 Harvest Cooldown"] = {
116337,
},
["Player Farm - Plot 4 Harvest Cooldown"] = {
116338,
},
["Player Farm - Plot 5 Harvest Cooldown"] = {
116339,
},
["Player Farm - Plot 6 Harvest Cooldown"] = {
116340,
},
["Player Farm - Plot 7 Harvest Cooldown"] = {
116341,
},
["垂死"] = {
436198,
},
["巨魔炸药"] = {
116545,
},
["巨魔冲锋"] = {
116606,
116607,
},
["通往灵魂世界的通道"] = {
116827,
122180,
122181,
},
["进入灵魂世界"] = {
117002,
},
["脆弱灵魂"] = {
117723,
},
["越界衰亡"] = {
117730,
},
["召唤暗影扫堂腿"] = {
117883,
117884,
},
["Troll Door Smasher Recoil"] = {
117985,
},
["巫毒伤害"] = {
118058,
118059,
},
["祥和之池"] = {
118369,
},
["Quest - Kiun-Lai Summit - Give Explosives"] = {
118245,
},
["Cosmetic - Red Ghost Aura"] = {
118265,
},
["钢铁之舞"] = {
272026,
},
["最终宿命"] = {
118469,
},
["Cannoneer Spawn"] = {
118511,
},
["猛咬"] = {
142996,
},
["Giant Growth - 500%"] = {
118652,
141920,
},
["乘坐大篷车"] = {
268492,
},
["追逐"] = {
118961,
},
["Activate a Clan Leader"] = {
119475,
},
["释放愤怒"] = {
354049,
},
["Initialize Clan Leaders Encounter"] = {
119501,
},
["Attack Rival Clan"] = {
119533,
},
["制造混乱"] = {
119679,
},
["高塔交互"] = {
119854,
},
["Quilen Pounce Targeting"] = {
119957,
},
["回旋风暴"] = {
119981,
119982,
120063,
},
["幸运硬币"] = {
1248971,
},
["Voodoo Doll Manager"] = {
120357,
},
["模型比例105-110%"] = {
120374,
123169,
},
["模型比例115-120%"] = {
120375,
123168,
},
["模型比例95-100%"] = {
120379,
123167,
},
["Challenge Mode Start - Send Event"] = {
120382,
},
["Interact Transition"] = {
120419,
},
["空桶"] = {
120448,
},
["Ran Dry"] = {
120450,
},
["Pick Shockwave Target"] = {
120499,
},
["影踪派龙枪"] = {
120964,
},
["Ping Aura"] = {
120915,
121256,
133481,
144354,
},
["Grunt Aura - Melee"] = {
121658,
},
["Grunt Reaction - Melee"] = {
121660,
},
["Grunt Reaction - Ranged"] = {
121661,
},
["Grunt Aura - Ranged"] = {
121662,
},
["Grunt Aura - Periodically Check for Players"] = {
121746,
},
["Grunt Aura - Periodic Check for Players"] = {
121748,
},
["Grunt Aura - Player Jump Charge"] = {
121752,
},
["Copy Health"] = {
122074,
},
["Proc on Any Harmful Hit"] = {
122077,
},
["查看炮兵"] = {
122247,
},
["Sonic Ring Visual [DNT]"] = {
122334,
},
["Summon Sonic Rings - Tri Shot"] = {
122362,
},
["Summon Sonic Rings - 4 Diagonals"] = {
122365,
122366,
122367,
122368,
},
["Summon Sonic Rings - Sprial Clockwise"] = {
122375,
},
["Summon Sonic Rings - Ripple"] = {
122377,
},
["Summon Sonic Rings - Zig Zag - Leg B"] = {
122426,
},
["Summon Sonic Rings - Zag Zig - Leg B"] = {
122427,
},
["Summon Sonic Rings - Zig Zag - Leg C"] = {
122428,
},
["Summon Sonic Rings - Zag Zig - Leg C"] = {
122429,
},
["Summon Sonic Rings - Zig Zag - Leg D"] = {
122430,
},
["Summon Sonic Rings - Zag Zig - Leg D"] = {
122431,
},
["Summon Sonic Rings - 72 Left"] = {
122432,
},
["Summon Sonic Rings - 72 Right"] = {
122433,
},
["Summon Sonic Rings - 90 Left"] = {
122434,
},
["Summon Sonic Rings - 90 Right"] = {
122435,
},
["Summon Sonic Rings - Quad Shot"] = {
122437,
},
["音波衰减"] = {
122440,
122444,
122448,
122454,
122474,
122479,
122496,
122497,
122513,
122514,
122970,
123721,
123722,
127834,
},
["Summon Sonic Rings - Five Spokes"] = {
122491,
},
["Summon Sonic Rings - 144 Left"] = {
122494,
},
["Summon Sonic Rings - 144 Right"] = {
122495,
},
["Summon Sonic Rings - Backwards"] = {
122511,
},
["Summon Sonic Rings - Forward and Back"] = {
122512,
},
["噪音取消"] = {
122706,
},
["抗噪力场"] = {
122707,
},
["力与魄"] = {
122713,
},
["Create Noise Cancelling Area Trigger"] = {
122731,
},
["策反"] = {
122740,
123119,
},
["吐气"] = {
122761,
},
["吸气"] = {
122852,
},
["清清喉咙"] = {
122933,
},
["惊慌"] = {
460927,
},
["Mogu'shan Palace - Loot Jade Quilen"] = {
123206,
},
["Mogu'shan Palace - Achievement - Jade Quilen Looted"] = {
123207,
},
["Mogu'shan Palace - Achievement - Jade Quilen Summon"] = {
123208,
},
["Referee Aura"] = {
123209,
},
["Worldstate Update"] = {
123210,
},
["Summon Jade Quilen for Looting"] = {
123224,
},
["狂吠"] = {
123251,
123253,
},
["Ambush Quest Credit"] = {
123337,
},
["Cancel Aura"] = {
285941,
298547,
},
["夺命连击"] = {
123421,
},
["Test"] = {
303089,
303094,
306308,
321184,
395073,
395384,
1213284,
1260213,
},
["飓风护甲"] = {
123491,
},
["不朽虔诚"] = {
123502,
},
["最后时刻"] = {
123619,
},
["狂热冲锋"] = {
123638,
},
["Summon Sonic Rings - Three Spokes"] = {
123719,
},
["狂热信息素"] = {
123811,
123833,
124018,
},
["Summon Shomi (Force Cast)"] = {
123897,
},
["模型比例95-120%"] = {
123978,
127595,
127596,
191450,
},
["Mogu'shan Palace - Achievement - Jade Quilen - Success"] = {
124352,
},
["夺取中"] = {
334950,
336121,
},
["Sonic Pulse Visual"] = {
124668,
},
["召唤声波脉冲"] = {
124669,
},
["Reunited Quest Abandon Clean-Up"] = {
125065,
},
["携带石斑鱼"] = {
333952,
},
["Rons's Test Misc"] = {
125255,
},
["Quilen Reaction - Melee"] = {
125332,
},
["Quilen Aura - Melee"] = {
125333,
},
["Quilen Aura - Periodic Check for Players"] = {
125334,
},
["Quilen Aura - Periodically Check for Players"] = {
125335,
},
["拉吉斯乘坐载具"] = {
125386,
},
["Burrow Charge - Pick a Target"] = {
125400,
},
["瞄准！"] = {
125609,
},
["鲁克鲁克的火箭"] = {
125613,
},
["test"] = {
244059,
},
["Heart of Fear - Zor'lok - Achievement - Loot Bug"] = {
125784,
},
["狂热寄生虫"] = {
125785,
},
["祝酒歌"] = {
125836,
},
["面向猴子！"] = {
125929,
},
["激活神器"] = {
126022,
},
["火把"] = {
281204,
},
["阴燃废墟"] = {
126287,
126296,
},
["Teleport (DNT)"] = {
1259832,
1259834,
},
["侧旋劈"] = {
126887,
},
["雷鸣之吼"] = {
127254,
},
["Collapsing Rock"] = {
127256,
},
["玉碾"] = {
127258,
},
["玉踏"] = {
127259,
},
["Pick Shock Therapy Target"] = {
127279,
},
["煞能漩涡"] = {
127336,
},
["长枪之煞"] = {
127339,
},
["Enraged Fixation"] = {
127340,
},
["胆液之池"] = {
127343,
},
["Pick Someone to Heal"] = {
127383,
},
["打破螳螂妖囚笼"] = {
127400,
},
["原始呼唤"] = {
127414,
},
["佐尔洛克的回响"] = {
127496,
},
["螳螂妖翅膀"] = {
127498,
},
["Only Hover Idle [DNT]"] = {
127603,
},
["Activate Mogu Runes [DNT]"] = {
127605,
},
["Horde Hub Swap Cancel"] = {
127613,
},
["Horde Hub Swap Complete"] = {
127614,
},
["煞之腐蚀"] = {
127887,
},
["[DNT] Explosion"] = {
428774,
},
["Mod Scale 95-120% + Sha Birth"] = {
128342,
},
["Shadow Geyser [DNT]"] = {
128420,
},
["Cosmetic - Green Ghost Aura"] = {
128665,
},
["[DNT]Change Seat - 3"] = {
128723,
},
["[DNT]Paoquin Hollow - Zijin Hollowfly spawn spell"] = {
129011,
},
["饮用生命药水"] = {
129130,
},
["[DNT] Kick Players into Play"] = {
129354,
},
["[DNT] Jump into Play"] = {
129355,
},
["[DNT] Mantid Jump Into Fly"] = {
129414,
},
["Zouchin Invasion Clean-UP"] = {
129509,
},
["Player Farm - Plot 8 Harvest Cooldown"] = {
129524,
},
["Player Farm - Plot 9 Harvest Cooldown"] = {
129525,
},
["Player Farm - Plot 10 Harvest Cooldown"] = {
129526,
},
["Player Farm - Plot 11 Harvest Cooldown"] = {
129527,
},
["Player Farm - Plot 12 Harvest Cooldown"] = {
129528,
},
["Player Farm - Plot 13 Harvest Cooldown"] = {
129529,
},
["Player Farm - Plot 14 Harvest Cooldown"] = {
129530,
},
["Player Farm - Plot 15 Harvest Cooldown"] = {
129532,
},
["Player Farm - Plot 16 Harvest Cooldown"] = {
129533,
},
["Create Bonus Noise Cancelling Area Trigger [DNT]"] = {
130303,
},
["火力攻击"] = {
130495,
},
["炮火"] = {
130496,
},
["跃入战场"] = {
130528,
},
["爆破"] = {
187545,
},
["forcecast"] = {
130921,
},
["make the crane do something"] = {
130922,
},
["恶魔传送门传送"] = {
130936,
130943,
130944,
130945,
130946,
130947,
},
["[DNT] Make Player Vehicle"] = {
131035,
},
["鲨鱼撕咬"] = {
131109,
223968,
},
["[DNT] Shark Attack"] = {
131111,
},
["Congealed Terror Visual"] = {
131348,
},
["余震"] = {
210712,
},
["Red"] = {
131687,
},
["Congealed Despair Visual"] = {
132094,
},
["[DNT] Summon Sonic Rings - 45 Left"] = {
132238,
},
["[DNT] Summon Sonic Rings - 45 Right"] = {
132239,
},
["[DNT] Summon Sonic Rings - 30 Left"] = {
132241,
},
["[DNT] Summon Sonic Rings - 30 Right"] = {
132242,
},
["[DNT] Summon Sonic Rings - 23 Right"] = {
132248,
},
["[DNT] Summon Sonic Rings - 23 Left"] = {
132249,
},
["Trap Crane Event (H)"] = {
133173,
},
["Trap Tiger Event (H)"] = {
133174,
},
["Trap Crane Event (A)"] = {
133178,
},
["Trap Tiger Event (A)"] = {
133179,
},
["地精火箭弹幕"] = {
133223,
},
["暗影毁灭"] = {
133341,
},
["Placeholder Spell"] = {
133665,
133666,
133667,
133668,
133669,
},
["集簇射击"] = {
246158,
},
["Open Chest"] = {
134337,
},
["Update Phase Shift"] = {
384178,
},
["重金属"] = {
448416,
},
["雷霆打击"] = {
399605,
},
["召唤萨拉哈"] = {
135119,
135126,
135198,
135208,
},
["召唤阿瓦图"] = {
135135,
},
["召唤达纳苏斯法师"] = {
135168,
},
["召唤伊什"] = {
135212,
135214,
},
["召唤野生藤蔓"] = {
135410,
},
["野蛮冲锋"] = {
135429,
},
["Update Phases"] = {
294488,
368681,
},
["口臭"] = {
142994,
},
["火炮射击"] = {
283218,
},
["迷惑安玻"] = {
135641,
},
["迷惑米希卡"] = {
135642,
},
["迷惑苏利"] = {
135653,
},
["卡拉克西奖章"] = {
275036,
},
["贝莎的迫击炮弹幕"] = {
135833,
},
["召唤达纳苏斯传送门"] = {
135888,
},
["圣言术：刑"] = {
135925,
},
["奥能迸发"] = {
135931,
136038,
},
["DLA Hotfix 000"] = {
135948,
},
["DLA Hotfix 001"] = {
135949,
},
["DLA Hotfix 002"] = {
135950,
},
["DLA Hotfix 003"] = {
135951,
},
["DLA Hotfix 004"] = {
135952,
},
["JLR Hotfix 001"] = {
135957,
},
["JLR Hotfix 002"] = {
135958,
},
["JLR Hotfix 003"] = {
135959,
},
["JLR Hotfix 004"] = {
135960,
},
["JLR Hotfix 005"] = {
135961,
},
["JLR Hotfix 006"] = {
135962,
},
["迷惑库姆萨尔"] = {
135968,
},
["魅惑利维特"] = {
136078,
},
["魅惑琪麟"] = {
136079,
},
["魅惑夏琪亚"] = {
136080,
},
["QA Test - Push Loot - Force Mailer"] = {
136651,
},
["召唤蜥蜴"] = {
361074,
},
["Test Spell 2"] = {
256466,
},
["Cosmetic - Ghost Aura"] = {
137135,
137321,
137549,
137649,
151033,
},
["头痛"] = {
1251622,
},
["Cosmetic - Buried Aura"] = {
137322,
},
["Scale Passengers"] = {
137324,
137325,
},
["Cosmetic - Turn Invisible"] = {
137358,
},
["Cosmetic - Soul Harvest"] = {
137383,
},
["求生意志"] = {
137551,
},
["Cosmetic - Health Equalize"] = {
137970,
},
["Cosmetic - Lightning Pillar Beam"] = {
138090,
},
["Cosmetic - Lightning Pillar Spark"] = {
138091,
138152,
138153,
},
["熔炉火焰"] = {
210347,
},
["Point of Light Visual"] = {
138725,
},
["Brilliant Light Visual"] = {
138807,
},
["被发现了！"] = {
168455,
},
["Cosmetic - Red Pool"] = {
139088,
180573,
},
["空中跳跃"] = {
231166,
},
["血池"] = {
151080,
153018,
},
["螳螂妖帝国旗帜"] = {
139775,
},
["多头蛇比例"] = {
140029,
},
["Defender Self Stun DND"] = {
140120,
},
["Anvil Active Cosmetic DND"] = {
140134,
},
["Find Anvil Stalker Dest Dummy"] = {
140140,
},
["Defender High HP Cosmetic (DND)"] = {
140337,
},
["裂石之毒"] = {
140486,
},
["召唤雷神岛传送门"] = {
140491,
140492,
},
["远视图腾"] = {
155101,
},
["游荡"] = {
433030,
},
["Reverse Cast Give Credit 1"] = {
141272,
},
["Reverse Cast Give Credit 2"] = {
141275,
},
["Reverse Cast Give Credit 3"] = {
141297,
},
["粉碎大地"] = {
150292,
150294,
150295,
},
["掷被诅咒的骰子"] = {
142061,
},
["Clear Dice Debuff"] = {
142467,
},
["凤头隼吐息"] = {
142643,
},
["补充能量"] = {
142645,
},
["Ghost Pirate Cosmetic"] = {
142873,
},
["Deactivated Spawn Handler"] = {
143486,
},
["Activated Spawn Handler"] = {
143488,
},
["准备战斗"] = {
287000,
},
["湮没"] = {
184592,
},
["Spawn Dragon Turtle Boss"] = {
144055,
},
["Stalker Clean-up Effect"] = {
144219,
},
["黑曜囚笼"] = {
144603,
144621,
},
["虎扑"] = {
226923,
},
["饥肠辘辘"] = {
333726,
},
["[DND] Moon Moon Dance"] = {
144764,
},
["食人魔灵感"] = {
145021,
},
["Launch Quest - Frostfire Ridge - Kill Guttra Wolfchew (JP3)"] = {
146579,
},
["召唤虚空幽魂"] = {
212870,
},
["Spawn"] = {
265296,
},
["Canh's Treasure"] = {
147020,
},
["Centrifuge NYI"] = {
147099,
},
["Complete Quest - Frostfire Ridge - Kill [Named Leader] (JP3)"] = {
147109,
},
["灵魂结界"] = {
310588,
},
["test - hw"] = {
147303,
},
["巨人屠夫的战利品"] = {
147753,
},
["护火者之誓"] = {
148387,
},
["Pet Roar (Zao)"] = {
149281,
},
["Shadowmoon Valley - Foreling Forest - Free Drainei event - (Jp3)"] = {
149604,
},
["投火"] = {
150078,
},
["Blink"] = {
150429,
},
["跳跃冲锋"] = {
190741,
},
["野猪人战士"] = {
150591,
150592,
150593,
},
["藤蔓网"] = {
150712,
},
["Shrink Cast"] = {
150814,
},
["Shadowmoon Valley 6.0 - Iron Horde - Trigger Summon Scouts finale in the Iron Horde area (JP3)"] = {
150835,
},
["Mod Scale 70-130%"] = {
151051,
},
["新鲜的尸体"] = {
151064,
151121,
},
["战利品白骨"] = {
151073,
151078,
},
["剧毒倾泻"] = {
1291497,
},
["Jagahari joins the group"] = {
151736,
},
["Jagahari Responds: Quest accepted Bully Beatdown (JP3)"] = {
151793,
},
["Jagahari Responds: Objective Completed- Spikey Shield (JP3)"] = {
151798,
},
["拖拽锁链"] = {
151806,
},
["Jagahari Responds: Objective Completed- Spikey Club (JP3)"] = {
151851,
},
["Jagahari Responds: Objective Completed- Jagahari's Charm (JP3)"] = {
151853,
},
["Big Plant Death Response"] = {
151877,
},
["Rooter joins the group"] = {
152206,
},
["Cosmetic - Smoke Transform"] = {
152491,
},
["Bird Attack on Pride Leader Response"] = {
152501,
},
["Cannot Move Aura"] = {
152503,
},
["Cannot Mine Aura"] = {
152505,
},
["戈隆追猎者的战利品"] = {
152512,
},
["Y'kish Responds: Greatscar Intro- (JP3)"] = {
152554,
},
["Tracking Quest Complete - Greatscar Intro"] = {
152565,
},
["盾返"] = {
152677,
},
["X Tracker"] = {
152681,
},
["Y Tracker"] = {
152682,
},
["Dummy Spell - Y'kish responds to Greatscar Final Fight"] = {
152734,
},
["死亡挣扎"] = {
272796,
},
["Mod Scale 135-150%"] = {
152765,
},
["Mod Scale 65-80%"] = {
152790,
},
["Send Event"] = {
229505,
258129,
284746,
398596,
},
["Forcecast"] = {
154408,
},
["Mod Scale 20-30%"] = {
152827,
},
["Send Sah'rhee Spawn Event"] = {
152900,
},
["狂乱之刺"] = {
152972,
},
["蒸汽动力"] = {
153066,
},
["Quest Start - Potion Preparation - Y'kish talks (Jp3)"] = {
153129,
},
["Quest Complete - Potion Preparation - Y'kish talks (Jp3)"] = {
153134,
},
["Objective Complete - Punishing the Pride - Find Skreek Dead - Y'kish talks (Jp3)"] = {
153135,
},
["Objective Complete - Punishing the Pride - Swiftshadow Escapes - Y'kish talks (Jp3)"] = {
153143,
},
["Quest Complete - Punishing the Pride -  Y'kish Paths to Final postion (Jp3)"] = {
153148,
},
["Tracking Quest Complete - Saberon Servent Snip Scene."] = {
153155,
},
["伊基什加入了队伍"] = {
153171,
},
["Cosmetic - Mini Dark Portal Shader"] = {
153219,
},
["Dark Portal Toy Summon Logic"] = {
153223,
},
["粘糊糊的"] = {
153270,
},
["Dummy Spell - Swiftshadow Lands"] = {
153507,
},
["Quest Complete - Punishing the Pride -  Y'kish Ending Text (Jp3)"] = {
153519,
},
["Event Controller Spawn Wave 1"] = {
153835,
165335,
},
["Event Controller Spawn Wave 2"] = {
153837,
165342,
},
["Dummy Spell - Thaelin Responds (Quest Start)"] = {
154077,
},
["Intreraction Spell - Greblin Sparkshift"] = {
154434,
},
["武装"] = {
291154,
291557,
396653,
441767,
453441,
1294843,
},
["State Applicator"] = {
154818,
},
["Test Interact Spell"] = {
154819,
},
["Tracking Quest Complete - Aklana Rescue"] = {
154937,
},
["Debug - Garrison - Event - Danger - Destroy Hiding Spots"] = {
154978,
},
["解除奴隶项圈"] = {
155083,
},
["摧毁采矿补给品"] = {
155218,
},
["虚空视界"] = {
302419,
},
["消耗黑石矿石"] = {
155862,
},
["Borisari Quest Accept"] = {
155863,
},
["UNUSED"] = {
316431,
},
["Mod Scale 10-30%"] = {
156328,
},
["Cosmetic"] = {
1249175,
},
["Placing Totem"] = {
158194,
},
["完成仪式"] = {
158202,
},
["Polymorph Flamebinder"] = {
158214,
},
["Send Event to Drek'Thar"] = {
158222,
},
["Cosmetic - Scary Ghost Form Aura"] = {
158254,
},
["Play Scene: End"] = {
158257,
},
["Allow Interact with Great Rylak"] = {
158359,
},
["光芒四射"] = {
449686,
449720,
},
["掉落"] = {
361520,
363158,
391985,
393390,
},
["Rexxar Throws Goblin"] = {
159351,
},
["Cosmetic - 6.0 Invasion Ghost Form Aura"] = {
159471,
},
["Dismiss Spirit"] = {
159553,
},
["Rexxar's Horn Blow"] = {
159559,
},
["Dismiss Haratha"] = {
159578,
},
["Dirty Rats Accepted"] = {
159789,
},
["Accept Quest \"Downsizing the Darktide\""] = {
159941,
},
["Force Cast - Garrison Trees Summon Loggers - Clearing 001"] = {
160221,
},
["Force Cast - Khadgar Opens the Portal"] = {
160395,
},
["Test - Give Sword"] = {
160441,
},
["Follower 001"] = {
160471,
},
["Dummy Spell - Accept Plant the Flag"] = {
160611,
},
["Mod Scale 140%"] = {
160758,
},
["Shadowmoon Opening"] = {
160811,
},
["Garrison Attack - Debug Event - Progress - Stage 1"] = {
160873,
},
["Garrison Attack - Debug Event - Progress - Stage 2"] = {
160874,
},
["上旋气流"] = {
160948,
},
["Trigger Multispells (Establish Garrison)"] = {
161031,
},
["Trigger Multi Spells - Qiana Moonshadow accepts (Follower 001 Mission)"] = {
161050,
},
["Trigger Multi Spell - Miners enter the cave"] = {
161216,
},
["Trigger Multi Spells - Clip King Deathbloom Complete"] = {
161658,
},
["Garrison - Attack - Lightning Strike - Cosmetic"] = {
283299,
},
["解散泥蛙"] = {
162262,
},
["雪暴"] = {
373198,
},
["标记投石车"] = {
162376,
},
["Mod Scale -50%"] = {
162428,
},
["Mod Scale -70%"] = {
162457,
},
["Trigger Multi Spells - Loola's Love Complete"] = {
162471,
},
["要塞：渔夫小屋"] = {
162524,
},
["Dummy- Bloom Trap"] = {
162987,
},
["Trigger Multi Spells - Paralyzed Herbalist"] = {
163115,
},
["取消"] = {
473419,
},
["Ritual Circle Credit A"] = {
163551,
},
["Start Genesaur Fight"] = {
163579,
},
["Ritual Circle Credit B"] = {
163648,
},
["Ritual Circle Credit C"] = {
163649,
},
["Reverse Cast Launch NPC Pet Battle"] = {
163778,
},
["天顶塌陷"] = {
163891,
},
["Shadows of Sketts: Complete"] = {
164046,
},
["Cancel Summons"] = {
164098,
},
["放置火焰炸弹"] = {
164385,
},
["要塞：矿井"] = {
164500,
},
["开始对话"] = {
1219014,
},
["Force Cast - Kill Credit - Baros Runs to Barracks"] = {
164562,
},
["小马枪"] = {
164607,
},
["Debug - Garrison - NPC Takes Break - Remove Break Aura"] = {
164748,
},
["召唤泰罗卡利爪卫士"] = {
164875,
},
["玩家选择"] = {
305226,
},
["要塞：药圃"] = {
165077,
},
["Mod Scale -20%"] = {
165091,
},
["连锁光束"] = {
226422,
},
["和虚空交流"] = {
1248060,
},
["摧毁孢子"] = {
165990,
},
["Rivett Ride Vehicle"] = {
166064,
},
["飞石"] = {
372908,
383057,
},
["Trigger Multi Spells- Summoned Rylak - Quest Accept - Q34354"] = {
166912,
},
["肮脏的铁币"] = {
166929,
166935,
166946,
166948,
166949,
166951,
166952,
166955,
166956,
166957,
166959,
166961,
166962,
166963,
178704,
},
["双头飞龙之狡诈"] = {
167165,
},
["钢铁钩"] = {
167252,
},
["眼睛"] = {
1296968,
},
["解开钩子"] = {
219203,
},
["Firefly Scene"] = {
167611,
},
["Cockroach Scene"] = {
168145,
},
["巨冲之力手套"] = {
168538,
},
["Start Converstion: Thorn vs Burning Blade Assassin 001"] = {
168585,
},
["Force Cast - Summon Burning Blade Assassin 003"] = {
168830,
},
["Trigger Multi Spells - Cancel Dummy Auras - Abandon Q36160 (Every Rose has its Thorn)"] = {
169055,
},
["Seed Tender Tomen - Sale"] = {
169213,
},
["Adventuring Desi and Pug"] = {
169353,
},
["Spawn Check"] = {
169510,
},
["Garrison - Attack - Victory - No Buildings Damaged"] = {
169636,
},
["Garrison - Attack - Victory - No Buildings Damaged - Breakers"] = {
169638,
},
["Garrison - Attack - Victory - No Buildings Damaged - Thunderlords"] = {
169639,
},
["Garrison - Attack - Victory - No Buildings Damaged - Shadowmoon"] = {
169640,
},
["Garrison - Attack - Victory - No Buildings Damaged - Iron Horde"] = {
169641,
},
["Garrison - Attack - Victory - No Buildings Damaged - Ogre"] = {
169642,
},
["Garrison - Attack - Victory - No Buildings Damaged - Shadow Council"] = {
169644,
},
["Garrison - Attack - Victory - Ecology Primals"] = {
169648,
},
["Garrison - Attack - Victory - Ecology Breakers"] = {
169649,
},
["Garrison - Attack - Victory - Ecology Thunderlords"] = {
169651,
},
["Garrison - Attack - Victory - Ecology Shadowmoon"] = {
169652,
},
["Garrison - Attack - Victory - Ecology Iron Horde"] = {
169653,
},
["Garrison - Attack - Victory - Ecology Ogre"] = {
169655,
},
["Garrison - Attack - Victory - Ecology Shadow Council"] = {
169656,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands)"] = {
169727,
},
["Trigger Multi Spell - Breadcrumb (Deeper into the Blasted Lands) (Maraad)"] = {
169739,
},
["进入钻探机"] = {
169974,
176641,
398460,
},
["Abandon Quest - Dirty Rats (Darktide Roost)"] = {
170768,
},
["虚空"] = {
400659,
},
["噬体虚空"] = {
1228182,
},
["[DND] Embedded Gold Icon"] = {
171242,
},
["Cured Ride Vehicle"] = {
171356,
},
["阿曼苏尔之眼"] = {
171458,
},
["Raid Marker 6"] = {
171555,
},
["Raid Marker 7"] = {
171556,
},
["Raid Marker 8"] = {
171557,
},
["虚空仪式"] = {
1214717,
},
["被击倒"] = {
297911,
},
["Garrison Attack - Max Level Quest"] = {
172806,
},
["Roben - Field Cook - Conversation"] = {
173041,
},
["Elodor Elder Dinner - Conversation"] = {
173171,
},
["喝下恢复药水"] = {
173848,
},
["Waygate Credit"] = {
173932,
},
["奔踏颤动"] = {
174797,
},
["Unused"] = {
194092,
247820,
},
["Garrison - Reset Guard Race"] = {
174977,
},
["意志摧毁者"] = {
227670,
},
["Jewelcrafting Quest Reward Amounts"] = {
176844,
},
["制造哨子"] = {
177251,
177252,
177253,
177254,
177255,
177256,
},
["Camera Shake - Large"] = {
209055,
},
["TEST - DND"] = {
177324,
177325,
177326,
177327,
},
["Garrison - Summon Lightning Strike, MANY"] = {
177426,
},
["Trigger Multispells - Complete quest - 34692 (Delegating on Draenor)"] = {
177500,
},
["Nagrand 6.0:JP3 - Launch Quest - News for Nixxie (Alliance)"] = {
177981,
},
["Kill Credit - Nagrand 6.0:JP3 - Broken Precipice - Brokyo's Prized Possession"] = {
177989,
},
["营救"] = {
370237,
386239,
410174,
},
["正在打开"] = {
242078,
287582,
287667,
287670,
287671,
287675,
287676,
287677,
287678,
287679,
287680,
},
["Quest Complete - Tracking Quest - See Closed Chest - Horde - Garrison Attack"] = {
178136,
},
["Trigger Multi Spells - Accept Quest - The Stolen Heart"] = {
178146,
},
["吃螃蟹"] = {
178181,
},
["Quest Failed - Finding a foothold"] = {
178783,
},
["Forcecast - Back up velen - Forces spell 160856 on player"] = {
178790,
},
["Tracking Quest Cleared - See Greblin Fastfizzle (Broken Precipice)"] = {
178846,
},
["Tracking Quest Cleared - See Shelly Hamby (Gloomshade Grove)"] = {
178855,
},
["Tracking Quest Cleared - See Thrall"] = {
178859,
},
["Ride Vehicle [DNT]"] = {
334956,
1281986,
},
["搜寻中"] = {
265602,
265608,
265609,
265611,
265612,
},
["Spirit Flames"] = {
251131,
},
["闪现充能"] = {
179823,
},
["军团入侵"] = {
384666,
},
["邪能闪电"] = {
183272,
193739,
},
["Cosmetic - Bloody Ghost Aura"] = {
180576,
},
["邪能腐蚀"] = {
236137,
239088,
239444,
},
["Tracking Quest Complete- Aggramar's Vault"] = {
180896,
},
["Tracking Quest Cleared- Aggramar's Vault"] = {
180900,
},
["飞往破碎海滩"] = {
233134,
233518,
233953,
},
["邪能之触"] = {
1293510,
1293546,
},
["召唤玛法里奥"] = {
181853,
},
["召唤埃洛瑟尔"] = {
181855,
},
["召唤科达·钢爪"] = {
181856,
},
["召唤妮雅达"] = {
181879,
},
["测试"] = {
430146,
453805,
},
["破坏赫利拉的灯笼"] = {
182107,
},
["Sneak by Guarm: Remove Kvaldir Disguise"] = {
182109,
},
["邪能狂乱"] = {
237307,
},
["Cosmetic - Drum Stick Hand Visual"] = {
182278,
},
["在赫利拉面前跪下"] = {
182599,
},
["石血冲锋"] = {
182871,
},
["召唤传染蛆虫"] = {
183087,
},
["暴风的召唤"] = {
183065,
191761,
},
["Set Invasion Type World State"] = {
183215,
},
["召唤军团传送门"] = {
183217,
183340,
},
["军团刷新"] = {
183219,
},
["Placing Sensor"] = {
183320,
190825,
},
["搭乘载具"] = {
250616,
250637,
250673,
252149,
253291,
253301,
253312,
253313,
253314,
254301,
254304,
254333,
254334,
254379,
254381,
264320,
264321,
264323,
266204,
270231,
270272,
270273,
272858,
272962,
276783,
276788,
276789,
276796,
276799,
276801,
305367,
305386,
305389,
307416,
308606,
308607,
308608,
333644,
334764,
365029,
374909,
396462,
396464,
407857,
432281,
443717,
452803,
464176,
1215210,
1223660,
},
["看见暗夜游魂"] = {
183613,
},
["腐化烈焰"] = {
419903,
},
["召唤随机入侵恶魔（小）"] = {
183770,
},
["放弃任务"] = {
185793,
186014,
186149,
186171,
188430,
205469,
206719,
206806,
207214,
208657,
208996,
214310,
216321,
223323,
223489,
398160,
398163,
398164,
398165,
398166,
},
["Mod Scale -17 to -23%"] = {
183953,
},
["取消光环"] = {
243156,
1231769,
},
["飞往达拉然"] = {
212077,
},
["宠物跳舞"] = {
184513,
},
["宠物使用效果"] = {
184514,
},
["宠物特殊效果"] = {
184515,
},
["Despawn Area Trigger"] = {
184666,
},
["木桶"] = {
271182,
},
["Mod Damage % Done +100% (All Magic Schools)"] = {
184868,
},
["7.0 Artifact Treasure - Altar - Prayer Master"] = {
184961,
},
["Fel Wall Prop Breaking - Earth"] = {
185273,
},
["Fel Wall Prop Breaking - Holy"] = {
185418,
190929,
},
["模块比例50-150%"] = {
186243,
1264218,
},
["Working"] = {
255134,
},
["拉索"] = {
363673,
363926,
},
["正在沟通"] = {
327943,
327944,
327945,
},
["Visual"] = {
371101,
371291,
436657,
},
["要塞：船坞，等级 2"] = {
187787,
},
["要塞：船坞，等级 3"] = {
187788,
},
["Xhul'horac Spawn Visual"] = {
187836,
},
["End Scene"] = {
239499,
},
["剃刀碎片"] = {
209718,
},
["模块比例125%"] = {
188236,
},
["召唤拉文凯斯的全息影像"] = {
188412,
},
["驱散加洛德的召唤光环"] = {
188509,
232600,
},
["暴风图腾火焰之涌"] = {
188653,
},
["拾起"] = {
386974,
},
["强化后勤"] = {
189189,
},
["Will Not be Targeted by Explosive Spear"] = {
189496,
189765,
},
["大地之涌"] = {
189797,
},
["传送至船坞"] = {
189842,
189843,
},
["Standing Beside Train [INTERNAL ONLY]"] = {
189954,
},
["与乌龟交朋友"] = {
190210,
},
["暗影传送门"] = {
282718,
297663,
},
["灵能冲击波"] = {
190764,
},
["堕落王子之剑场景结束"] = {
190794,
},
["卓格巴尔拳击"] = {
190980,
},
["激活万圣节"] = {
191036,
},
["激活冬幕节"] = {
191040,
},
["关闭节日"] = {
191041,
},
["模块比例200%"] = {
191779,
},
["搅拌炖肉"] = {
192176,
},
["传送至达拉然"] = {
206277,
},
["海拉的统御"] = {
192395,
},
["食用"] = {
267631,
},
["Cancel Aura - Holding Charon's Key"] = {
192685,
},
["大师之击"] = {
192967,
},
["强化塔莉萨"] = {
193045,
},
["喂食希尔格林"] = {
193130,
},
["强化希尔格林"] = {
193133,
},
["What spell number are we on?"] = {
193181,
},
["Nightmare Flight Test"] = {
193517,
},
["砰！"] = {
193697,
},
["模块比例-80%"] = {
194145,
},
["占位符"] = {
226891,
226892,
226893,
226894,
226895,
226896,
226897,
226898,
226899,
},
["多维镜像"] = {
194292,
},
["铁蒺藜"] = {
1315057,
},
["重新激活奥术构造体"] = {
194290,
},
["奔波尔霸涂抹污泥开始"] = {
194394,
},
["移除赛兰娜的灌注"] = {
194422,
},
["移除魔网亲和"] = {
194542,
},
["法力虹吸控制器"] = {
194870,
},
["魔光粘合剂 - 红色"] = {
195384,
},
["魔光粘合剂 - 橙色"] = {
195385,
},
["无害的宝箱陷阱"] = {
195492,
},
["无害的宝箱"] = {
195641,
},
["下一个宝箱"] = {
195654,
195664,
195665,
195666,
195667,
195668,
195671,
195674,
195675,
},
["最后一个宝箱"] = {
195680,
},
["二段跳"] = {
205354,
},
["传送门爆炸"] = {
196084,
},
["净化之力"] = {
318465,
},
["Pocket Friend Consume"] = {
196089,
},
["模块比例85-100%"] = {
196285,
},
["Starlight Focus Visual"] = {
196527,
},
["祝福之光"] = {
323070,
},
["卡德加的魔杖"] = {
196952,
},
["CSA Test Spell"] = {
197320,
},
["风暴天气"] = {
197420,
200699,
},
["单枪匹马"] = {
333672,
},
["喧闹之水"] = {
358298,
},
["触手"] = {
285205,
},
["专注法术反制"] = {
197913,
},
["Intro Conversation"] = {
198227,
},
["雷霆冲击"] = {
297457,
},
["Ping Vorgos For Liftoff"] = {
198746,
},
["飞往风暴峡湾"] = {
207807,
},
["里弗斯模块：虫洞发生器模式"] = {
200161,
},
["里弗斯模块：修理模式"] = {
200158,
},
["里弗斯模块：烟火表演模式"] = {
200160,
},
["里弗斯模块：零食发放模式"] = {
200157,
},
["里弗斯模块：华丽模式"] = {
200155,
},
["里弗斯模块：驾驶战斗模式"] = {
200162,
},
["奥术符文"] = {
254082,
},
["Larry Temp"] = {
199995,
},
["烟火表演模式"] = {
367411,
},
["零食发放模式"] = {
367415,
},
["华丽模式"] = {
367412,
},
["Weapon Trail Test"] = {
200577,
},
["与阿杜努交谈"] = {
200581,
},
["蜘蛛场景"] = {
200735,
},
["Flag Tracking Quest: Dorion Fed"] = {
201068,
},
["强化欧库勒斯"] = {
201451,
},
["海盗的欢呼"] = {
201461,
},
["黑暗帝国之刃"] = {
285297,
291288,
},
["Cancel Aura - Headgun Goggles"] = {
201982,
},
["沟通星界"] = {
450599,
},
["Boost 2.0 - Teleport Into Dungeon"] = {
202392,
},
["模块比例150%"] = {
202427,
},
["Toryl Random Lines Event"] = {
202547,
},
["邪恶之爪"] = {
203242,
},
["获取控制"] = {
203438,
},
["Despawn Mana Focuser"] = {
203572,
},
["毒苹果"] = {
203573,
},
["万物复苏"] = {
428937,
},
["正在传送"] = {
211120,
211584,
211593,
},
["驱散幻象"] = {
203887,
217756,
},
["嗅探"] = {
203759,
},
["弹射贾德维克火炮乘客"] = {
203781,
},
["Despawn Dummy"] = {
203841,
},
["竞技场传送"] = {
203911,
},
["召唤贾德维克战士大师"] = {
203934,
},
["进场对话"] = {
216102,
},
["离场对话"] = {
212419,
216104,
216742,
},
["_JKL - push action set to player"] = {
204038,
},
["Trigger Brandolf Comment"] = {
204055,
},
["强化瓦尔托伊"] = {
204178,
},
["拆除投石车"] = {
204214,
},
["水生亲和"] = {
204388,
},
["自然汇聚"] = {
204542,
},
["制造陷阱符文"] = {
204575,
},
["Dummy Ping"] = {
204721,
},
["AI Cast"] = {
277683,
281464,
298071,
310053,
311257,
311258,
311259,
317527,
319372,
329358,
342225,
342567,
343959,
344099,
},
["_JKL - Multiple Resource Type"] = {
205019,
},
["控制项圈"] = {
205061,
},
["飞向神射手营地"] = {
205366,
},
["领航"] = {
385340,
},
["移除候选者的效果"] = {
205586,
},
["修复的投石车"] = {
205837,
},
["Ballista Spawn Effect"] = {
205845,
},
["TEST Missile IMPACT"] = {
205889,
},
["火药桶自爆"] = {
206205,
},
["移除火药桶光环"] = {
206217,
},
["腐蚀荒芜"] = {
206362,
},
["Clear Tracking Quest: Where's Our Wine?"] = {
206606,
},
["Flag Tracking Quest: Where's Our Wine?"] = {
206670,
},
["觉醒"] = {
392453,
},
["引导神圣之怒"] = {
207099,
},
["Teleport Violet Citadel Spire Down - Deadwind"] = {
207371,
},
["Teleport Violet Citadel Spire Up - Deadwind"] = {
207374,
},
["鱼叉猛攻"] = {
207500,
},
["Malfurion Kill Credit"] = {
208446,
},
["自然的意志"] = {
208707,
},
["召唤恶魔猎犬"] = {
208759,
},
["血腥狂乱"] = {
209037,
},
["周期骷髅召唤 2"] = {
209557,
},
["准备不足"] = {
210421,
},
["剃刀之翼"] = {
210553,
},
["飞往风暴神殿"] = {
211653,
},
["酿酒师工具箱"] = {
211973,
},
["拔根而起"] = {
1244325,
},
["召唤哨兵"] = {
213210,
},
["宠物床"] = {
299578,
},
["生成"] = {
330539,
},
["Remove Masquerade"] = {
213462,
226740,
},
["召唤奥术憎恶"] = {
213885,
},
["骑乘驼鹿"] = {
214322,
},
["Mod Scale 90-110%"] = {
214567,
},
["邪能之握并传送"] = {
214719,
},
["进入暴风城"] = {
214723,
},
["接受任务：山谷行者的重担"] = {
215021,
},
["标枪投掷"] = {
351185,
},
["进入紫罗兰监狱"] = {
215687,
},
["_JKL - Aciton Set Focus Bug"] = {
215998,
},
["炽燃决断"] = {
216227,
},
["Through to the End"] = {
216293,
},
["邪恶亵渎"] = {
216408,
},
["Stomp Fruit Success Dialog Trigger"] = {
217506,
223158,
},
["Summon Wine Caravan Escorts"] = {
218159,
},
["投掷垃圾"] = {
324150,
},
["Cosmetic - Water Splash on Landing Interrupt 02 - Splash"] = {
220362,
},
["活化"] = {
317355,
},
["街霸爆裂枪"] = {
221027,
},
["狗跳鸡飞"] = {
221032,
},
["严酷射击"] = {
221076,
},
["接受任务：季节的变换"] = {
221339,
},
["军团力量"] = {
221808,
},
["哈格尔的利刃风暴斧"] = {
222331,
},
["反刍"] = {
237600,
},
["吹响迦拉尔之角"] = {
222701,
},
["进入虚空之光神殿"] = {
222727,
},
["模块比例175%"] = {
222912,
},
["拾取雷象"] = {
224398,
},
["拾取迅猛龙"] = {
224402,
},
["防护盾"] = {
225399,
},
["拾取鱼人"] = {
225687,
},
["乔尔的传送港口"] = {
226065,
},
["Ley Infusion Cover"] = {
226147,
},
["法力集束"] = {
226868,
},
["攻城"] = {
302450,
},
["IGC dissolve test"] = {
227352,
},
["7.0 - Class Hall - Mage - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228500,
},
["7.0 - Class Hall - Death Knight - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228501,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228502,
},
["7.0 - Class Hall - Paladin - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228503,
},
["7.0 - Class Hall - Warlock - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228504,
},
["7.0 - Class Hall - Warrior - Tech Tree - WQ Nuke - Build [DO NOT LOCALIZE]"] = {
228505,
},
["Mod Scale Increase"] = {
228831,
228832,
},
["_JKL - History Test"] = {
228901,
},
["搭船"] = {
229061,
},
["Dummy Spell"] = {
1287396,
},
["召唤愤怒的枯法者"] = {
229158,
229203,
},
["Teleport - Cloud Puzzle"] = {
229462,
},
["飞往黑鸦堡垒"] = {
229879,
},
["检查激活护盾"] = {
230004,
230053,
},
["吞噬邪能"] = {
230008,
},
["时间检查"] = {
230010,
},
["邪能护甲"] = {
230289,
},
["Gorgrond - Maddening Whorl Visual - PRK"] = {
230677,
},
["Shadowmoon Dungeon - Ner'zhul - Ritual of Bones Area Trigger - CRT"] = {
230678,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 4 - CRT"] = {
230679,
},
["Demon Vanguard - Boss - Malevolent Crash 2. Create Fel Pool"] = {
230680,
},
["Mage - Arcane Orb"] = {
230681,
},
["Foundry Raid - Beastmaster - Flame Infusion - KLH"] = {
230682,
},
["Foundry Raid - Beastmaster - Superheated Shrapnel - KLH"] = {
230683,
},
["Foundry Raid - Beastmaster - Inferno Breath - KLH"] = {
230684,
},
["Foundry Raid - Iron Maidens - Rogue - Withering Shadows 3. Area Trigger"] = {
230685,
},
["Gorgrond 6.0: zto - Goren Acid Pool"] = {
230686,
},
["Talador - Zorkra's Fall - Shadow Rift"] = {
230687,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 1 (Cosmetic) - CRT"] = {
230688,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 2 (Cosmetic) - CRT"] = {
230689,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 3 (cosmetic) - CRT"] = {
230690,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 3 (cosmetic SIDEWAYS) - CRT"] = {
230691,
},
["6.0 - Shadowmoon Dungeon - Shadow Rune 1 (Cosmetic SIDEWAYS) - CRT"] = {
230692,
},
["Talador 6.0 - Mage Tower - Nature Resist Mushroom - GJC"] = {
230693,
},
["Talador 6.0 - Mage Tower - Launch Up Mushroom - GJC"] = {
230694,
},
["Frostfire Ridge - Gronn Grotto - Slowfall - KLH"] = {
230695,
},
["Talador 6.x - Hami - Dash - 03 Area Trigger - Left - MRN"] = {
230696,
},
["TEST GJC"] = {
230697,
},
["Shadowmoon Valley 6.x:LWB - The Shimmering Mor - Vignette - The Crystal Blade of Torvath - Area Tri"] = {
230698,
},
["Foundry Raid - Shaman - Zerk - Cosmetic Fire Wave Right - MRN"] = {
230699,
},
["Foundry Raid - Shaman - Zerk - Cosmetic Fire Wave Left - MRN"] = {
230700,
},
["Talador 6.x - Hami - Dash - 03 Area Trigger - Right - MRN"] = {
230701,
},
["Ostrich - Tier 3 - Flap - 01 Area Trigger - MRN"] = {
230702,
},
["Highmaul Raid - DEBUG - Arena Teleport"] = {
230703,
},
["Auchindoun 6.0 - Azzakel - Demon Pool"] = {
230704,
},
["Blackrock Train Depot - Environment - Teleport To Train Trigger - KJD"] = {
230705,
},
["Spires of Arak:(LWB) - Vignette - The Egg of Varasha - Active VFX"] = {
230706,
},
["Shadowmoon Rune Trap - MRN"] = {
230707,
},
["Spires of Arak:(LWB) - Incense VFX"] = {
230708,
},
["6.0 Ashran - Toy - Proxy Bot"] = {
230709,
},
["Overgrown Outpost - Boss 1 - Trash Cosmetics - 0Xb Area Trigger - MRN"] = {
230710,
},
["Highmaul Raid - House Fire"] = {
230711,
},
["Shadowmoon POI - Safe Area - 5-man Zone - MRN"] = {
230712,
},
["Shadowmoon POI - Safe Area - Entry Point - MRN"] = {
230713,
},
["Shadowmoon POI - Safe Area - 3-man Area - MRN"] = {
230714,
},
["Ashran - Graveyard Immunity - Hallowed Ground (Alliance)"] = {
230715,
},
["Legendary 6.0 - Trail of Garona"] = {
230716,
},
["Sparring Arena - Thundering Heartbeats"] = {
230717,
},
["Ashran - Graveyard Immunity - Hallowed Ground (Horde)"] = {
230718,
},
["Everbloom - Big Fire"] = {
230719,
},
["Everbloom - Small Fire"] = {
230720,
},
["The Coliseum - Teleport to Coliseum Floor Battle Not Started"] = {
230721,
},
["Stormheim: (DLA) - Intro - Static Field Trap"] = {
230722,
},
["Isle of Conquest- Graveyard Immunity - Hallowed Ground (Horde)"] = {
230723,
},
["Isle of Conquest - Graveyard Immunity - Hallowed Ground (Alliance)"] = {
230724,
},
["6.2 Hellfire Raid - Gorefiend - Stomach Exit Trigger - MRN"] = {
230725,
},
["Spires of Arak - Lost Veil Anzu - Entrance Area Trigger"] = {
230726,
},
["6.2 Tanaan - Treasure 000 - Shadow Effect - LWB"] = {
230727,
},
["Broken Shore 7.0 - Ashbringer - Dest Avoidance - Fel Fire Area Trigger - GJC"] = {
230728,
},
["Legion Dungeon - Fel Stream Visual"] = {
230729,
},
["Legion Dungeon - Fel Stream Visual 2"] = {
230730,
},
["Legion Dungeon - Portal Visual"] = {
230731,
},
["6.2 Hellfire Raid - Kilrogg Deadeye - Fel Pool"] = {
230732,
},
["7.0 Legion - Fel - Fel Slagblast"] = {
230733,
},
["Foundry Raid - Hanz & Franz - Smoke Visual"] = {
230734,
},
["7.0 Kirin Tor Shore - Protective Dome - CRT"] = {
230735,
},
["Legion Dungeon - Fel Fire Visual"] = {
230736,
},
["7.0 Azsuna - Rift 01 - East Chasm -> West Chasm"] = {
230737,
},
["7.0 Azsuna - Rift 01 - West Chasm -> East Chasm"] = {
230738,
},
["7.0 Legion Invasion - Impassible Shield"] = {
230739,
},
["7.0 Highmountain - Thunder Totem - Teleport top to base"] = {
230740,
},
["7.0 Artifacts - DH - Havoc - Acquisition - Interrogation - Violet Hold Entrance - GJC"] = {
230741,
},
["7.0 Artifacts - DH - Havoc - Acquisition - Interrogation - Violet Hold Exit - GJC"] = {
230742,
},
["Fel Fire Area Trigger"] = {
230743,
},
["7.0 - Azsuna - Demon Invasion - Fel Beam - CRT"] = {
230744,
},
["7.0 Artifacts - Icecrown - Mal'Ganis Movement Aura - LWB"] = {
230745,
},
["7.0 Naga Dungeon - Wrath of Azshara - Tidal Wave - KLH"] = {
230746,
},
["Warden Dungeon - Trash - Boss 4 - Elune's Light - Ambient"] = {
230748,
},
["7.0 Artifacts - Monk - Start Order Formation - Dust Fall VFX"] = {
230749,
},
["7.0 Artifact - Demon Hunter - Varedis - Throw Glaive (2) Area Trigger 2 - CRT"] = {
230750,
},
["7.0 Artifacts - Druid Shrine - Toy - Aviana's Feather - GJC"] = {
230751,
},
["7.0 Artifacts - Hunter - Surv - Mist Damage - JMC"] = {
230752,
},
["Item - Stormheim - Static Field Trap"] = {
230753,
},
["7.0 Professions - Herbalism - Foxflower Scraps"] = {
230754,
},
["7.0 Artifacts - Frost Mage - Ebonchill Power - Frozen Orb Area Trigger"] = {
230755,
},
["Warden Dungeon - Trash - Spiderling - Barbed Web"] = {
230756,
},
["Creature - Holy Word: Sanctuary"] = {
230757,
},
["Legion Invasion - Legion Creep Test"] = {
230758,
},
["7.0 Artifact - Fury Warr - Thick Fog Area Trigger - CRT"] = {
230759,
},
["Valhallas - Teleporter - From Hunting Grounds - MRN"] = {
230760,
},
["Avenger's Shield (Creature, Scalable, Area Trigger Out and Return)"] = {
230761,
},
["7.0 Helheim Dungeon - Cosmetic - Soul Cage Visuals A - KJD"] = {
230762,
},
["7.0 Helheim Dungeon - Cosmetic - Soul Cage Visuals B - KJD"] = {
230763,
},
["Broken Shore Scenario 7.0 - Area Effects X"] = {
230764,
},
["Warden Dungeon - Boss 4 - Walkway"] = {
230765,
},
["Warden Dungeon - Boss 4 - Door Balcony"] = {
230766,
},
["7.0 Artifacts - Hunter - Surv - Boss Damage Mists - JMC"] = {
230767,
},
["7.0 Suramar: (DLA) - Teleporter Puzzle - Drift Charge"] = {
230768,
},
["7.0 Artifacts - Deadwind Harvester (Warlock) - Ariden Knockback Trigger - TSH"] = {
230769,
},
["Boost 2.0 [Mage] - Area Trigger - Short Cooldowns"] = {
230771,
},
["PvP Talent - Monk - Ride the Wind"] = {
230772,
},
["Darkbrul Arena - Deep Shadows"] = {
230774,
},
["7.0 Adventure - PvP Towers - Arcane Orb - DWAB"] = {
230775,
},
["Darkbrul Arena Exit"] = {
230776,
},
["Darkbrul Arena Exit (Visual Only)"] = {
230777,
},
["7.0 Highmountain - Adventure (\"Mists Take You\", Mistladen Windfury 00, Area Trigger ) - ZtO"] = {
230778,
},
["Azsuna Finale - Khadgar's Shield - PRK"] = {
230779,
},
["7.0 Artifact - Druid - Rest - Acquisition - Emerald Dream - Choking Fog Area Trigger - GJC"] = {
230780,
},
["7.0 Artifacts - Nexus Vault - Heated Ground Trigger - TSH"] = {
230781,
},
["Suramar Raid - Dooomlord - Treasure Trest Visuals - MRN"] = {
230782,
},
["7.0 Artifacts - Druid - Guardian - Claws of Ursoc Barrier - Active VFX - LWB"] = {
230783,
},
["7.0 Artifacts - Nexus Vault - Arcane Ground Trigger (Narrow) (CSA)"] = {
230784,
},
["7.0 Artifacts - Nexus Vault - Unstable Ground Trigger (CSA)"] = {
230785,
},
["7.0 Artifacts - Rogue - Subtlety - Stage 1 - Center Damage Trigger - GJC"] = {
230786,
},
["7.0 Artifacts - Rogue - Subtlety - Stage 4 - Center Damage Trigger - GJC"] = {
230787,
},
["7.0 Val'Sharah - Temple of Elune - Moonbeam Visual (JAK)"] = {
230788,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap Large - SBV"] = {
230789,
},
["7.0 Artifacts - Monk - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230790,
},
["7.0 Artifact - Holy Paladin - Light Sphere - CRT"] = {
230791,
},
["7.0 - Destiny Unfulfilled - Raid Marker Red  - CRT"] = {
230792,
},
["7.0 - Destiny Unfulfilled - Raid Marker Blue  - CRT"] = {
230793,
},
["7.0 - Destiny Unfulfilled - Raid Marker Purple - CRT"] = {
230794,
},
["Stormheim - Southern Coast - Drake Food - RZN"] = {
230795,
},
["7.0 Highmountain: zto - Skyhorn Strafing Run"] = {
230796,
},
["7.0 Artifacts - Rogue - Assass - Acquisition - Stage All - Crowd Concealment - GJC"] = {
230797,
},
["Stormheim - Gates of Valhallas - Holy Fog (Small)"] = {
230798,
},
["Stormheim - Gates of Valhallas - Holy Fog (Large)"] = {
230799,
},
["7.0 - Destiny Unfulfilled - Raid Marker Orange - CRT"] = {
230800,
},
["7.0 Suramar - Moon Guard - Bubble Visual (JAK)"] = {
230801,
},
["7.0 Azsuna Adventure - Rare Elite Forever Rise - Hippogryph - 03 Area Trigger - Right - KLH"] = {
230802,
},
["7.0 Azsuna Adventure - Rare Elite Forever Rise - Hippogryph - Left - KLH"] = {
230803,
},
["Mage - Frozen Orb <PvP Talent Version>"] = {
230804,
},
["7.0 Artifacts - Priest - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230805,
},
["7.0 Val'sharah: zto - \"Lost Wisp\" - Grouper Trigger"] = {
230806,
},
["7.0 Artifacts - Warrior - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230807,
},
["7.0 Artifacts - Shaman - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230808,
},
["7.0 Artifacts - Warlock - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230809,
},
["7.0 Val'sharah - Fog Beast Spawn Area Trigger (RKS)"] = {
230810,
},
["Mage - Frozen Orb"] = {
230811,
},
["7.0 Artifacts - Deadwind Executioner - Weapon Visual - TSH"] = {
230812,
},
["7.0 Artifacts - Paladin - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230813,
},
["7.0 Artifacts - DH - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230814,
},
["7.0 Nightmare Raid - UnGoro Trash - Nightmare Pool - SAN"] = {
230815,
},
["7.0 Nightmare Raid - Trash - Tainted Bloodpetal Lasher - Spores 1. Area Trigger - SAN"] = {
230816,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 1 (CSA)"] = {
230817,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 2 (CSA)"] = {
230818,
},
["7.0 Artifacts - Nexus Vault - Arcane Mage - Aluneth Scroll Area 3 (CSA)"] = {
230819,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap Rune - SBV"] = {
230820,
},
["7.0 Artifacts - DK - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230821,
},
["7.0 Artifacts - Rogue - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230822,
},
["7.0 Artifacts - Mage - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230823,
},
["7.0 Professions - Fishing - Margoss' Retreat - Glow - PRK"] = {
230824,
},
["7.0 Order Hall - Warrior - Ch 3 - Ulduar - Fel Barrier - SBV"] = {
230825,
},
["7.0 Order Hall - Warrior - Ch 3 - Ulduar - Fel Barrier Large - SBV"] = {
230826,
},
["7.0 Suramar - City - Chapter Four - Lightning Cloud Spell Visual (JAK)"] = {
230827,
},
["Suramar Raid - Doomlord - Fel Goop - MRN"] = {
230828,
},
["7.0 Artifacts - Order Hall Portal - Warrior (CSA)"] = {
230829,
},
["7.0 Val'Sharah - Black Rook Rumble - Damage Powerup "] = {
230830,
},
["7.0 Val'Sharah - Black Rook Rumble - Speed Powerup "] = {
230831,
},
["7.0 Val'Sharah - Black Rook Rumble - Defense Powerup "] = {
230832,
},
["7.0 Val'Sharah - Black Rook Rumble - Healing Powerup "] = {
230833,
},
["7.0 Val'Sharah - Black Rook Rumble - Stealth Powerup "] = {
230834,
},
["7.0 Suramar: (DLA) - Arcway Scenario - Thalyssra's Barrier"] = {
230835,
},
["7.0 Artifacts - Druid - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230836,
},
["7.0 Artifacts - Hunter - Appearance - Upgrade Unlock Scene - Button Aura Trigger - LWB"] = {
230837,
},
["7.0 Order Hall - Mage - Ch 3 - Nightborn Vault - Arcane Gate Trap - SBV"] = {
230838,
},
["召唤饥饿的枯法者"] = {
230840,
230841,
},
["Area Trigger Visual - Twilight's Hammer Vertical Portal Persistent"] = {
231276,
},
["艾利桑德传送"] = {
231470,
},
["雪球之雨"] = {
231487,
},
["正在询问"] = {
295816,
295826,
295827,
},
["召唤小型时光元素"] = {
232193,
232194,
},
["测试法术"] = {
242495,
},
["德宾"] = {
233541,
236560,
},
["捆绑光束"] = {
308574,
},
["选择职业大厅"] = {
234552,
},
["骨刺陷阱"] = {
244908,
},
["飞行逃离"] = {
235540,
},
["Jump Charge Dest Ground"] = {
235741,
},
["太阳掠夺者"] = {
236182,
},
["Creep Camp - On All Killed"] = {
236267,
},
["Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
236570,
},
["Drake Barrier Visual"] = {
237248,
},
["位面撕碎"] = {
237370,
},
["Conversation"] = {
278238,
281693,
281697,
1229004,
},
["Cosmetic - Red Ghost Aura State"] = {
237904,
},
["7.2 Broken Shore: zto - Drogbar Fists (RKS)"] = {
238426,
},
["Horse Race Portal Visual"] = {
238525,
},
["Doug test - new spell for visuals"] = {
238632,
},
["邪能精华升级"] = {
239139,
239140,
239141,
},
["战役冷却"] = {
239972,
},
["Broken Shore - Cosmetic - Army of the Dead - 2 - Periodic Effect"] = {
240011,
},
["Polymorph"] = {
246597,
255349,
255350,
259150,
},
["进入破碎海滩场景"] = {
240156,
},
["Blinding Rage - Light Fog"] = {
240241,
},
["Blinding Rage - Medium Fog"] = {
240242,
},
["Blinding Rage - Heavy Fog"] = {
240243,
},
["Cosmetic - Vision Orb State"] = {
240392,
},
["AI Gulch"] = {
240424,
},
["Magni Cosmetic"] = {
240441,
240442,
},
["AI Gulch Start"] = {
240504,
},
["AI Gulch Stop"] = {
240505,
},
["邪能雾气"] = {
240907,
},
["巨型顺劈"] = {
241179,
},
["部署复原矩阵"] = {
241512,
},
["Mod Scale -40% to -60%"] = {
241643,
},
["_JKL - Search Test word1word2"] = {
241707,
},
["Cosmetic - Nightmare State"] = {
241782,
245004,
},
["问心有愧"] = {
424856,
},
["驱散暗影"] = {
242695,
},
["Kul Tiras Zone Choice"] = {
242771,
},
["Mod Scale 175%"] = {
242845,
},
["Get Wyrmtongue's Cache Key DNT"] = {
243198,
},
["Mogu Rune Visual"] = {
243633,
250621,
},
["Spawn Bunny"] = {
243850,
},
["翼手龙"] = {
243919,
246244,
264306,
264307,
264731,
270258,
305241,
305242,
305243,
},
["恐角龙"] = {
243944,
},
["学习法术"] = {
435312,
},
["_JKL - Copy in place example"] = {
244409,
},
["召唤强化触须"] = {
245037,
},
["Camera: Test - IGC"] = {
245732,
},
["Inkrot Transmog Test Spell"] = {
245755,
},
["黑暗移形"] = {
245789,
},
["弹药上膛"] = {
246201,
246311,
},
["尤洛克的恐惧"] = {
246275,
},
["Flame State"] = {
246496,
},
["黄金"] = {
384520,
},
["行走"] = {
398149,
},
["Send Event: Meet Velen Complete"] = {
247385,
},
["兰达尔的船"] = {
247435,
},
["放置熏香"] = {
247502,
},
["幸运"] = {
1233389,
1233573,
},
["铁矿"] = {
261664,
},
["_JKL - AI Behavior Tree Test"] = {
248536,
},
["Boost 2.0 - Immune Damage - Cast Visual"] = {
248570,
},
["_JKL - Behavior Tree - Cancel Marker Aura - X"] = {
248726,
},
["Troll Forest Cafe: Area Trigger Rain F/X"] = {
249199,
},
["Shadow State"] = {
249500,
},
["离船"] = {
249568,
},
["Fel State"] = {
249595,
},
["Cover Spell"] = {
296427,
},
["Voidstream Visual"] = {
250522,
},
["活性之球"] = {
250716,
255731,
},
["Shadow Pounce Achievement Effect"] = {
250747,
},
["Void Orb Visual"] = {
250809,
},
["弗林的烧瓶"] = {
251027,
},
["Urok's Area Trigger"] = {
251629,
},
["重置法术"] = {
251720,
},
["海潮茎杆"] = {
270011,
},
["钻探机"] = {
390156,
},
["炼金泡剂"] = {
252927,
},
["军团轰炸"] = {
255713,
257364,
},
["淤泥之池"] = {
338870,
},
["Ju'ngo Area Trigger"] = {
254357,
},
["释放黑暗"] = {
474519,
},
["释放提帕托斯"] = {
254817,
},
["Larry VFX Test"] = {
255507,
},
["闪电涌流"] = {
444057,
},
["沙漠冲锋者爆炸"] = {
255698,
},
["7.3.5 Nightborne - Void Creep Trail (RKS)"] = {
255704,
},
["_JKL - Favorites Auto Add Test"] = {
256602,
},
["Move"] = {
256713,
},
["REUSE ME (DNT)"] = {
282541,
},
["艾泽里特灌注"] = {
275806,
275812,
275819,
},
["颠覆之击"] = {
273615,
},
["Ping Summons: End Rak'jan Bombing Run"] = {
280836,
},
["传送到阿塔达萨"] = {
257700,
},
["传送到自由镇"] = {
257701,
},
["女巫引导施法"] = {
266050,
},
["传送到太阳之井传送门"] = {
257999,
},
["塔兰吉之怒"] = {
258066,
},
["Generic - Demon Creator Full Heal"] = {
258193,
},
["Kill Credit (DNT)"] = {
289210,
289938,
320090,
361456,
386217,
399737,
406114,
},
["Port to End Scene Location"] = {
258348,
},
["护甲碎片"] = {
261713,
},
["下水道陷阱"] = {
258639,
},
["REUSEME"] = {
372867,
372889,
},
["Jeremy's Test Spell"] = {
258688,
},
["_JKL - SQL - Chain Cast 03a"] = {
258704,
},
["_JKL - SQL - Chain Cast 03b"] = {
258705,
},
["_JKL - SQL - Chain Cast 02"] = {
258706,
},
["_JKL - SQL - Chain Cast 01"] = {
258707,
},
["召唤盟友"] = {
294851,
},
["杀伤弹"] = {
259162,
},
["Client Scene Start (DNT)"] = {
259564,
},
["无边腐烂"] = {
273056,
},
["Start Personal Phase (DNT)"] = {
259685,
},
["完全填饱"] = {
259953,
},
["艾泽里特强化"] = {
275765,
295050,
296706,
302866,
},
["摧毁幼虫"] = {
260418,
},
["Mod Scale 130%"] = {
260742,
},
["地精小队，进攻！"] = {
261223,
},
["成功"] = {
383655,
},
["Interact - Doodad & Creature Test - Quest Complete Spell"] = {
261501,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 01"] = {
261502,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 02"] = {
261504,
},
["撞毁"] = {
463316,
},
["木材"] = {
261665,
},
["异种蝎冲锋"] = {
261959,
},
["水中鱼饵"] = {
262003,
},
["JKL - Overwrite test"] = {
262437,
},
["空投补给飞机声"] = {
262457,
},
["_JKL - Revert Test"] = {
262533,
},
["悬浮卷轴"] = {
263241,
},
["打火棒冲击"] = {
263403,
},
["挖掘中"] = {
324216,
},
["沙漠的化身"] = {
263633,
263851,
},
["Spawn Trash"] = {
263753,
},
["召唤被网缠住的伐木工"] = {
263955,
},
["Wisp Credit"] = {
264366,
},
["甲壳猛击"] = {
363729,
},
["攻击法术"] = {
264429,
},
["Cleanup Enraging Vapors"] = {
264873,
},
["酿造药水"] = {
265060,
265064,
},
["Francesco Test - Aura"] = {
265156,
},
["Summon Shredder Reset Cooldown"] = {
265188,
},
["8.0 Drustvar - Corlain - Summon Winston (Vehicle) - Blow Whistle - Audio"] = {
265380,
},
["Mod Scale 115%"] = {
265731,
},
["召唤金属废料"] = {
266078,
},
["打破锁链"] = {
266160,
266300,
272393,
272396,
272398,
272399,
},
["艾泽里特吸收"] = {
278126,
284976,
284978,
},
["推倒雕像"] = {
266987,
},
["沃里克之怒"] = {
267349,
},
["Disc Boss Phase One Token Dummy"] = {
267596,
},
["Disc Boss Default Token Dummy"] = {
267599,
},
["Disc Boss Phase Mythic  Token Dummy"] = {
267600,
},
["真菌占卜者死亡"] = {
267654,
},
["净化荡涤"] = {
269057,
},
["Cleanup Water Bucket"] = {
268390,
},
["_JKL - Spawn Spell Test"] = {
268760,
},
["盘旋激流"] = {
268768,
},
["鸣响"] = {
307434,
317238,
},
["_BUG - Revert Across Schemas With Clobber"] = {
268964,
},
["飞行到腐化祭坛"] = {
269323,
},
["达萨生命值百分比"] = {
269563,
},
["艾泽里特冲击"] = {
283405,
},
["鲜血之波"] = {
462268,
},
["召唤憎恶"] = {
344954,
344958,
344976,
344977,
344978,
344979,
344981,
344982,
344983,
344985,
344989,
346840,
347165,
347211,
347212,
},
["搭乘货车"] = {
270229,
},
["Friendly Troll Spirit Spawn"] = {
270691,
},
["阿昆达之噬充能"] = {
270885,
},
["Mythic Summon Adds"] = {
271099,
},
["打破水雷链条"] = {
271535,
},
["Action 4"] = {
271825,
},
["Action 5"] = {
271826,
},
["Mod Scale -23%"] = {
272359,
},
["高空突袭"] = {
403787,
},
["拣起鲨鱼饵的小吃"] = {
272722,
},
["拣起鲨鱼饵的食物"] = {
272725,
},
["Failed Jani's Challenge"] = {
273156,
},
["聚焦风暴"] = {
376117,
},
["利刃扭转"] = {
285436,
},
["_JKL - Stamp Test"] = {
273989,
},
["Nom to Nom Bump"] = {
274078,
},
["Siege Trigger"] = {
274114,
279613,
},
["狂野凶暴"] = {
274240,
},
["Zul Phase Transition DJ Entry"] = {
274401,
},
["嘀嗒"] = {
274430,
274431,
},
["远程关闭协议"] = {
274616,
},
["收集未被祝福的雷银"] = {
274691,
},
["火花闪烁"] = {
274744,
296259,
354839,
},
["P3 Transition Visual"] = {
275151,
275152,
275153,
},
["虚空奉献"] = {
275213,
},
["制造颅骨"] = {
276065,
},
["Generic Ping to Self"] = {
276818,
336798,
},
["压力"] = {
277034,
},
["移除压力"] = {
277268,
},
["生机迸发"] = {
286276,
},
["敲钟"] = {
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
},
["奥术师的遮罩"] = {
277748,
},
["[DNT] Jen's Flavor Spell"] = {
278686,
},
["Looted Treasure"] = {
278794,
},
["On the Eve - Kill Credit"] = {
278870,
281118,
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
["Phasing"] = {
279125,
279126,
279127,
279128,
},
["泽姆兰之灾"] = {
279237,
},
["狐人的勇士"] = {
279238,
},
["沙丘骑手"] = {
279239,
279240,
279241,
279242,
},
["神灵传说"] = {
279257,
},
["酒吧巡游"] = {
279258,
},
["[DNT] Kill Credit"] = {
324477,
324478,
324481,
328646,
328648,
328653,
328962,
359505,
444513,
447011,
1213844,
1217264,
1246101,
1247299,
1254087,
1258079,
1258897,
1286023,
1286647,
1291096,
1314386,
},
["[DNT] Cancel Aura"] = {
308093,
453891,
453907,
1290663,
1291829,
1325498,
1325752,
},
["[DNT] Flavor Spell"] = {
279295,
279296,
279297,
279298,
},
["Backup Spell [DNT]"] = {
396942,
397028,
397029,
},
["强化艾泽拉斯之心"] = {
279991,
280026,
280029,
284183,
},
["Firelands Lava Visual DNT"] = {
280090,
},
["艾泽拉斯之心物品等级提高"] = {
295717,
},
["追踪旗"] = {
1260255,
},
["Lil' Siege Tower Attack (DNT)"] = {
281220,
},
["Lil' War Machine Attack (DNT)"] = {
281232,
},
["Doug Test - Rampage"] = {
281316,
},
["Portal Effect: Dazar'alor"] = {
283546,
},
["[DNT] Interact"] = {
283856,
283859,
285456,
285458,
},
["[DNT] Send Event"] = {
432360,
432456,
432553,
1242888,
},
["[DNT] Finale Summons"] = {
281673,
281677,
281680,
281683,
281687,
},
["Fail Quest \"Cities in Dust\" [DNT]"] = {
281701,
},
["Minnow Vac - Spawn Fish"] = {
281948,
},
["百万深渊诱饵"] = {
281953,
},
["Erics Test"] = {
282000,
},
["深海三叉戟"] = {
283088,
},
["清理烟雾弹"] = {
282335,
},
["发明！"] = {
282591,
},
["找到海洋圣物"] = {
282698,
282712,
282714,
},
["活化碎片"] = {
282767,
},
["Our War Continues Kill Credit"] = {
282948,
},
["交出信件"] = {
282950,
},
["Portal Effect: Suramar Jeweled Estate"] = {
283001,
},
["Portal Effect: Northrend Bronze Dragonshrine"] = {
283081,
},
["三叉戟首"] = {
284416,
},
["三叉戟柄"] = {
284417,
},
["转移艾泽里特冲击"] = {
283224,
},
["frost nova cosmetic"] = {
283589,
},
["移除维持召唤"] = {
283605,
},
["找到虚空石"] = {
283669,
},
["喷漆器-绿色"] = {
284248,
},
["萨拉塔斯，黑暗帝国之刃"] = {
284289,
},
["阿昆达之语"] = {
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
},
["螺栓喷射器"] = {
292692,
297952,
},
["日光壁垒"] = {
284547,
},
["Arcane Teleport Beacon"] = {
284612,
284617,
284619,
},
["阿拉之焰"] = {
284638,
284640,
},
["召唤阿拉"] = {
284648,
},
["Ping Sira"] = {
284677,
},
["发信号给纳萨诺斯"] = {
285245,
},
["Cancel Auras (DNT)"] = {
285043,
},
["绿色重置"] = {
285138,
},
["AI Grant Healthstone Charges"] = {
285192,
},
["The Dead of Night Wrap Up"] = {
285463,
},
["Dead of Night Wrap Up"] = {
285464,
},
["Initial talk at Rastakhan's body (DNT)"] = {
285563,
291575,
},
["放置萨拉塔斯"] = {
285862,
},
["Starboard Boarding Party Spawn"] = {
286470,
},
["谐律之魂"] = {
286488,
},
["火箭狂飙"] = {
286860,
},
["轰炸机启动"] = {
286863,
},
["普兹克的轰炸机之旅"] = {
286926,
},
["传送至航空母舰"] = {
286952,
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
["取消：自动驾驶"] = {
286972,
},
["普兹克的轰炸机视觉"] = {
287002,
},
["取消：准备战斗"] = {
287011,
},
["旋翼机飞行员 - 男性01"] = {
287035,
},
["骑乘格洛恩"] = {
287061,
287393,
287394,
287395,
287396,
287397,
},
["Port Boarding Party Spawn"] = {
287189,
},
["魔药气体爆炸"] = {
287236,
},
["Tiki Army - Ride Aura (Ritual)"] = {
287326,
},
["Doomsoul - Ride Aura"] = {
288446,
},
["末日之魂视觉"] = {
288480,
},
["末日之魂视觉（仪式）"] = {
288489,
},
["推送战利品"] = {
456076,
},
["Rastakhan Teleport Cheat"] = {
288820,
},
["Prelate Teleport Cheat"] = {
288833,
},
["Headhunter Teleport Cheat"] = {
288834,
},
["Siegebreaker Teleport Cheat"] = {
288837,
},
["Bwonsamdi Teleport Cheat"] = {
288838,
},
["唤醒萨拉塔斯"] = {
289161,
},
["[DNT] - Flavor Spell 9"] = {
303150,
},
["光牢"] = {
289747,
},
["Zuldazar Reuse Spell 06"] = {
289795,
},
["护盾协议"] = {
289817,
},
["急速射击！"] = {
289845,
},
["诺莫瑞根最强王者"] = {
290039,
},
["放弃任务（没有传送）"] = {
290153,
},
["战斗机器人干扰器"] = {
290465,
},
["古代祭坛召唤"] = {
290503,
},
["远古力量微粒"] = {
290518,
},
["电击5000型"] = {
290592,
290628,
296296,
},
["动燃爆裂枪"] = {
290651,
293083,
},
["武器4"] = {
290612,
},
["机器人复变充能器"] = {
290600,
291809,
},
["Teleport [DNT]"] = {
332558,
389613,
397556,
397557,
397558,
397562,
397563,
397564,
439845,
440318,
440321,
451540,
1226778,
},
["Despawn Mechs"] = {
290706,
},
["Despawn Mechs 2"] = {
290767,
},
["重置兽人战斗"] = {
290782,
},
["Tutorial - Camera (DNT)"] = {
290800,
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
["进入宝库"] = {
400675,
400689,
},
["使用1个备用零件<10"] = {
290877,
},
["使用10个备用零件（生成）"] = {
290893,
},
["使用10个备用零件（补给）"] = {
290894,
},
["重置詹金斯战斗"] = {
290914,
},
["[DNT] Cancel Vehicle"] = {
422607,
},
["创造3个备用零件"] = {
291195,
},
["8.1.5 Magni - Open Sesame"] = {
291199,
},
["8.1.5 Magni - Activate Consoles"] = {
291206,
},
["给予铁砧"] = {
291312,
},
["金子堆"] = {
1227528,
},
["Class Bombastic Move (DNT)"] = {
292157,
292160,
292161,
292163,
292165,
292168,
},
["控制台激活反应"] = {
292265,
},
["死亡之笔 - 放弃试炼"] = {
292276,
},
["超级对撞器"] = {
292366,
297944,
},
["Start Conversation: Zandalari Start Accept"] = {
292535,
},
["传送到奥杜尔"] = {
292589,
},
["Destroy Items (DNT)"] = {
292656,
},
["莉吉特的特快专递"] = {
293066,
293069,
466453,
},
["理智尽失"] = {
292681,
},
["清理转移"] = {
292812,
},
["Portal Effect: Fate's End"] = {
292834,
},
["消灭进度-旋涡战鼓"] = {
292959,
},
["交给玩家毛皮"] = {
293049,
},
["Racetrack: Console 1 - Ride Aura"] = {
293122,
},
["Racetrack: Vehicle - Ride Aura"] = {
293163,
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
["末日雷"] = {
293867,
},
["重型刃弩"] = {
294108,
},
["喷洒油漆"] = {
294205,
295370,
},
["检查吸取电池"] = {
294233,
},
["激活保安塔"] = {
294235,
},
["“创造梦想”清理"] = {
294586,
},
["逃离障碍物"] = {
294975,
},
["熔炉结束"] = {
294997,
},
["中和运输中继器"] = {
295207,
},
["幻痛"] = {
295527,
},
["Cancel Golem Ritual Aura (DNT)"] = {
295468,
},
["模块比例-20%"] = {
295566,
},
["调试宝箱"] = {
295631,
},
["Summon Bag of Cloth (DNT)"] = {
295880,
},
["黑暗脉动"] = {
437476,
},
["净化图腾"] = {
296265,
},
["轮机隐天者骑乘"] = {
296463,
},
["增生珊瑚"] = {
299689,
},
["Cancel Cleansing Shards Aura"] = {
296618,
},
["时光置换"] = {
296644,
},
["电磁圈防御系统"] = {
296731,
},
["物品升级"] = {
296758,
297032,
306008,
306011,
306012,
},
["砮皂下凡"] = {
296818,
},
["去其他地方"] = {
297011,
},
["制造能量核心结构图"] = {
297068,
},
["剧烈火焰"] = {
297539,
},
["Cast Ice [DNT]"] = {
297583,
},
["取消维持召唤"] = {
298091,
},
["未完成团队副本"] = {
298243,
},
["对称骑乘"] = {
298248,
},
["Cancel Auras"] = {
298313,
298315,
330759,
},
["Choose to be Disloyal [DNT]"] = {
298408,
},
["Speak with Thrall Kill Credit [DNT]"] = {
298410,
},
["喷漆器-橙色"] = {
298469,
},
["喷漆器-蓝色"] = {
298471,
},
["投掷垃圾冲击（MDE)"] = {
298483,
},
["摧毁投石车"] = {
298501,
},
["Save Baine Credit [DNT]"] = {
298638,
},
["Speak with Nathanos Kill Credit [DNT]"] = {
298977,
},
["Reset Choice Quest [DNT]"] = {
299040,
},
["Speak with Lor'themar Credit [DNT]"] = {
299122,
},
["坦克大战"] = {
299209,
},
["虚空幻境"] = {
299218,
299227,
299278,
},
["Cosmetic - Void Conduit Influence"] = {
299244,
},
["鳄齿刀"] = {
299618,
},
["奈法利安"] = {
299660,
},
["波浪之舞"] = {
299826,
},
["涌泉激流"] = {
458166,
},
["[DNT] Credit - Objective Complete"] = {
315449,
},
["偷听"] = {
299908,
},
["装满空气的气囊"] = {
299997,
},
["大烛台"] = {
300093,
},
["心能之流"] = {
300112,
},
["跟随出租车的路径"] = {
300246,
},
["[DNT] Remove Item"] = {
381600,
381895,
381941,
382462,
},
["吞噬软泥"] = {
1225974,
1303526,
},
["Scott Test Interactible Conditions"] = {
301202,
},
["Follow Taxi Path"] = {
301203,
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
["同行者之门"] = {
301595,
},
["艾萨拉的影像"] = {
301597,
},
["Jake Test Interactible Conditions"] = {
301631,
},
["模型比例120%"] = {
301651,
},
["Seen Horde (DNT)"] = {
301707,
},
["Cosmetic Fire (Structure)"] = {
301908,
},
["硬币喷吐"] = {
302038,
302039,
},
["[DNT] Teleport"] = {
311095,
433558,
1225740,
1225811,
1227094,
1227433,
1246474,
1247373,
1250422,
1258119,
1259271,
1260727,
1262039,
1265365,
1265368,
1270578,
1278024,
1278031,
1278032,
1294893,
1294907,
},
["骑乘OOX-轰炸鸡/MG"] = {
302217,
},
["Solesa Naksu [DNT] Name"] = {
302257,
},
["Anti-Gravity Backpack Ride [DNT]"] = {
302764,
},
["[DNT] Flag Tracking Quest"] = {
367037,
406027,
},
["Placeholder [DNT]"] = {
303030,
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
["jkwon test 5a"] = {
303106,
},
["空中压制"] = {
303151,
},
["装备艾泽里特武器"] = {
303464,
},
["狂小鼠的烧烤枪"] = {
303785,
},
["Larry Testing 11508"] = {
303512,
},
["Kate's Dummy Spell [DNT]"] = {
303514,
},
["[DNT] Stealth Gauntlet Clean Up"] = {
303528,
},
["Flag Tracking Quest [DNT]"] = {
396944,
397059,
},
["掉落之卵"] = {
303962,
},
["培育虚悯者"] = {
303965,
},
["水母的响吻"] = {
303966,
},
["永恒"] = {
395074,
413624,
413659,
},
["暗影分身"] = {
342134,
},
["Ping [DNT]"] = {
1238022,
},
["交换战利品"] = {
304596,
304597,
304598,
},
["召唤毒鳍龙"] = {
361078,
},
["Soundtest Bag Open Sound Only"] = {
305279,
},
["船只安全传送"] = {
305310,
},
["Gyrocopter Pilot - Male 01"] = {
305608,
},
["指控者的责难"] = {
305987,
},
["返回大门"] = {
306170,
306182,
},
["[DNT] Start Conversation"] = {
422647,
},
["Doug Test - Enter Jailers Tower At Level X"] = {
306543,
},
["制造槌棒"] = {
306762,
},
["心能收集器"] = {
306882,
},
["典狱长之塔：到第5层的传送门"] = {
307184,
},
["典狱长之塔：到第10层的传送门"] = {
307188,
},
["典狱长之塔：到第15层的传送门"] = {
307190,
},
["典狱长之塔：到第20层的传送门"] = {
307191,
},
["Stonehead Pickup + Throw Outside"] = {
307296,
},
["Stonehead Pickup + Throw Inside"] = {
307323,
307346,
},
["Stonehead Pickup + Hold"] = {
307325,
},
["虚幻投影"] = {
307725,
},
["警报号角"] = {
307912,
},
["执政官碎片 - 生成敌人"] = {
307929,
},
["Kill Credit: Fronds"] = {
307935,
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
["重塑骨骼"] = {
308057,
},
["携带着茶壶"] = {
308049,
},
["摧毁蘑菇"] = {
308126,
},
["传送至浮空城"] = {
315789,
},
["狂乱碎缕"] = {
308675,
},
["激活灵魂之锚"] = {
308714,
308740,
},
["巨怪之力"] = {
327000,
},
["无脑打击"] = {
326999,
},
["[DNT]"] = {
462788,
463520,
463522,
1227720,
1227722,
1271334,
},
["重新定位"] = {
309322,
317259,
},
["取消潜行"] = {
309972,
},
["追捕审判官索林"] = {
310240,
},
["Maintain Summon Temel: Inquisitor 1 [DNT]"] = {
310244,
},
["追捕审判官皮特雷"] = {
310256,
},
["Maintain Summon Temel: Inquisitor 2 [DNT]"] = {
310257,
},
["追捕审判官奥提拉"] = {
310261,
},
["Maintain Summon Temel: Inquisitor 3 [DNT]"] = {
310262,
},
["追捕审判官特莱安"] = {
310266,
},
["Maintain Summon Temel: Inquisitor 4 [DNT]"] = {
310267,
},
["追捕高阶审判官加比"] = {
310272,
},
["Maintain Summon Temel: Inquisitor 5 [DNT]"] = {
310273,
},
["追捕高阶审判官拉度"] = {
310278,
},
["Maintain Summon Temel: Inquisitor 6 [DNT]"] = {
310279,
},
["追捕高阶审判官玛格达"] = {
310283,
},
["Maintain Summon Temel: Inquisitor 7 [DNT]"] = {
310284,
},
["追捕高阶审判官达西安"] = {
310290,
},
["Maintain Summon Temel: Inquisitor 8 [DNT]"] = {
310291,
},
["追捕大审判官尼库"] = {
310295,
},
["Maintain Summon Temel: Inquisitor 9 [DNT]"] = {
310297,
},
["追捕大审判官奥利卡"] = {
310303,
},
["Maintain Summon Temel: Inquisitor 10 [DNT]"] = {
310304,
},
["憎恶 - 选择"] = {
310429,
},
["50UL-TR4P型灵魂陷阱"] = {
343987,
},
["Cosmetic - Ardenweald Druid State [DNT]"] = {
310590,
},
["剧毒楼层"] = {
310619,
},
["Cancel: Soul Ward [DNT]"] = {
310625,
},
["Summon Abomination - Visual"] = {
310707,
},
["Carry Me Away [DNT]"] = {
310716,
},
["查看回忆"] = {
315330,
},
["[DNT] Unused"] = {
321983,
375702,
},
["扬洒心能"] = {
313090,
},
["召唤幽灵"] = {
311515,
1285973,
},
["Twigin's Ride Aura"] = {
311795,
},
["Cancel Take City"] = {
312115,
},
["Cosmetic - Possessed Fae State"] = {
312156,
320814,
},
["Cancel Aura [DNT]"] = {
454858,
467126,
467871,
468404,
1228191,
1240307,
},
["随机恐惧"] = {
312207,
},
["Control Location - Reset 1"] = {
312314,
},
["圣光弹幕"] = {
312633,
},
["Cosmetic - Wear Blindfold"] = {
312719,
},
["[DNT] Eject"] = {
312823,
},
["携带禁忌魔典"] = {
312993,
},
["扔下禁忌魔典"] = {
312997,
},
["Ping Self - At Library [DNT]"] = {
313005,
},
["放置孵化的灵茧"] = {
313013,
},
["闪光利齿"] = {
358726,
},
["已查看"] = {
313043,
},
["噬渊烈焰"] = {
313296,
},
["地精暗雷无人机"] = {
313467,
},
["食人魔变形"] = {
313583,
},
["Ogre Transformation (DNT)"] = {
313598,
},
["Abomination - Visual"] = {
313735,
},
["[DNT] Dummy"] = {
398407,
464205,
464522,
464574,
464576,
464577,
464910,
},
["[DNT] Credit - Rare Kill"] = {
313776,
313785,
},
["[DNT] Credit - Elite Kill"] = {
313777,
},
["放置渊石"] = {
314004,
},
["心能转移"] = {
324418,
},
["死灵仪式"] = {
314144,
316979,
325406,
325408,
326249,
},
["发现渊石的用途"] = {
314146,
314362,
321824,
},
["试着不要爆炸 放弃"] = {
314178,
},
["[DNT] Hold Mawstone"] = {
314210,
},
["取消所有“试着不要爆炸”机制"] = {
314354,
},
["德拉卡的指引"] = {
314465,
314641,
},
["Enter Dungeon (DNT)"] = {
314521,
},
["凯尔萨斯的定罪"] = {
314613,
314637,
},
["[DNT] Credit - 10% Defended"] = {
314674,
},
["Cosmetic - Drust Spectral Form"] = {
314761,
},
["绑定沉睡者的灵茧"] = {
315016,
},
["幻象形体"] = {
315052,
315053,
315110,
456478,
},
["回忆"] = {
434318,
442980,
443034,
443060,
1304189,
},
["进入梦境终点"] = {
315155,
},
["图书馆防御"] = {
315166,
},
["离开梦境终点"] = {
315160,
},
["白骨增生"] = {
323055,
},
["攻击神殿"] = {
315345,
},
["Ping Ysera"] = {
315348,
},
["完成梦境终点"] = {
315422,
},
["传送法术"] = {
320466,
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
["Cancel Shift Phase and Despawn [DNT]"] = {
315856,
343914,
},
["Cancel Shift Phase [DNT]"] = {
315896,
331352,
},
["通灵爆炸"] = {
315907,
},
["艾米妮移动"] = {
316033,
},
["受到诅咒！"] = {
1308503,
},
["取消寒影"] = {
316251,
},
["Test [DNT]"] = {
332441,
341806,
},
["ReviveCredit [DNT]"] = {
316673,
},
["Cosmetic - Ritual Component"] = {
316912,
},
["通灵吸收"] = {
317017,
},
["进入格伦仙林之战"] = {
317071,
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
["拖拽梅菲勒斯"] = {
320178,
},
["Doug Test - Cackle"] = {
317438,
},
["Cosmetic - Slime Lab"] = {
317574,
},
["Cosmetic - Ardenweald Kate tests Stuff Spell [DNT]"] = {
317632,
},
["Cosmetic - Bastion Hostile Memory State"] = {
317804,
},
["[DNT] Credit - Elite Objective Complete"] = {
317832,
},
["Cosmetic - Bastion Friendly Memory State"] = {
317987,
},
["进入月食之路"] = {
318008,
},
["携带心脏"] = {
318066,
},
["投掷心脏"] = {
318084,
},
["Maintain Summon Temel [DNT]"] = {
318089,
},
["[DNT] Summon Parts"] = {
318106,
},
["Cosmetic - Moonbeam State"] = {
318144,
},
["Cosmetic - Frozen Memory State"] = {
318150,
},
["Cosmetic - Night Warrior State"] = {
318183,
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
["Catch Renny: Ardenweald Credit"] = {
318805,
},
["Catch Renny: Bastion Credit"] = {
318806,
},
["Catch Renny: Maldraxxus Credit"] = {
318874,
},
["科伦加斯之拳非隐藏特效"] = {
319148,
},
["Summon Ash Elemental Add Unlurk FX"] = {
319272,
},
["召唤灰烬元素本地语音推送数据"] = {
319307,
},
["微光粉末"] = {
319308,
},
["消灭进度：末路"] = {
319312,
},
["Cosmetic - Slime Cauldron"] = {
319502,
},
["仔细剥皮"] = {
322727,
},
["[DNT] Reuse Me [MTMM]"] = {
319515,
},
["Teleport to Ledge [DNT]"] = {
356135,
},
["[DNT] Cancel Conversation"] = {
319759,
319768,
426100,
435099,
435346,
435530,
435562,
436301,
1308969,
},
["Grashaal Ride [DNT]"] = {
319948,
},
["Teleport to Balcony [DNT]"] = {
319950,
},
["拾取钥匙"] = {
355288,
355290,
355293,
},
["清理残骸"] = {
320426,
},
["发光轨迹"] = {
320427,
},
["Slime Siphon - Spawn Nodules"] = {
320633,
},
["Portal Down Visual"] = {
320684,
},
["哈夫"] = {
320695,
},
["杂物堆"] = {
334182,
},
["[DNT] Relocation"] = {
320977,
},
["炸弹套索"] = {
330555,
},
["教学飞行"] = {
321839,
},
["盲目烟尘"] = {
321986,
},
["塔宾斯的茶壶"] = {
322057,
},
["莫格莱尼的正义"] = {
322704,
322705,
},
["佐尔拉姆斯传送门"] = {
334907,
},
["追求宁静"] = {
322989,
},
["迷失在思考之中"] = {
323004,
},
["讨论茶水的味道"] = {
323005,
},
["享受香气"] = {
323007,
},
["审判：骄傲"] = {
323170,
},
["Right Answer [DNT]"] = {
323172,
},
["审判：残暴"] = {
323179,
},
["审判：懦弱"] = {
323181,
},
["审判：贪婪"] = {
323183,
},
["审判：虚伪"] = {
323185,
},
["Cancel: Accused Aura [DNT]"] = {
323196,
},
["Jake Test Spell [DNT]"] = {
323460,
},
["食物大战！"] = {
323562,
323574,
},
["玩家抉择1"] = {
323754,
},
["食腐武器"] = {
323956,
},
["Cosmetic - Cursed Ardenweald Druid State"] = {
324042,
},
["着色"] = {
324084,
353614,
},
["为健康干杯！"] = {
324126,
},
["Kill Credit [DNT]"] = {
324320,
372928,
372984,
373066,
378265,
382202,
382208,
382209,
382653,
382655,
383053,
383054,
383056,
386261,
399068,
399083,
},
["失落的西比尔的故事"] = {
324554,
},
["Teleport to Mad Duke's Parlor [DNT]"] = {
324558,
},
["西塔尔的故事"] = {
324573,
},
["沃尔卡的故事"] = {
324576,
},
["加宾斯和塔宾斯的故事"] = {
324582,
347809,
},
["宝箱"] = {
417624,
418005,
418006,
418007,
418259,
418309,
418312,
418320,
418321,
418323,
418324,
418325,
418326,
418327,
418367,
418381,
418383,
418384,
418385,
418386,
418387,
418388,
418389,
418390,
420623,
420626,
420760,
420761,
421191,
421192,
423150,
423152,
423213,
423214,
423217,
423220,
423985,
423986,
424078,
424079,
424270,
424271,
424278,
424280,
428383,
428384,
},
["奔袭冲锋"] = {
324913,
},
["利刃散雨"] = {
325082,
},
["灵魂锻炉"] = {
325487,
},
["发送流言事件"] = {
325864,
326300,
336505,
},
["投掷软泥"] = {
325946,
},
["剧毒小蜘蛛"] = {
325977,
},
["[DNT] Create Conversation"] = {
1296482,
},
["Cancel Curse [DNT]"] = {
326116,
},
["开始任务4"] = {
326250,
},
["[DNT] Quest Complete"] = {
1239296,
1239298,
1239299,
1239301,
1248018,
},
["[DNT] Credit: Mawforged Lock Opened"] = {
326604,
},
["Runecarver Backstory Converstation (DNT)"] = {
327074,
},
["冷锋"] = {
413292,
1316445,
1316446,
1316447,
},
["月莓跟随中"] = {
327560,
},
["[DNT] Conversation"] = {
472942,
473835,
473879,
473888,
473894,
473905,
1239381,
1240096,
1241605,
1286152,
1287007,
},
["[DNT] Teleport to Safe Loc"] = {
328052,
337273,
337279,
465544,
465691,
465797,
},
["完成的符文剑"] = {
328115,
},
["Trigger Portal Cosmetics A"] = {
328237,
},
["灵魂洪流"] = {
328323,
328377,
328378,
},
["锻造符文剑"] = {
328427,
},
["热情话语"] = {
328522,
},
["[DNT] Cauldron Escort"] = {
328597,
},
["[DNT] Kill Credit: Teleport to Second Floor"] = {
328638,
},
["AI Cast: Drink Tea [JDA]"] = {
328746,
},
["[DNT] Nightmare Mist"] = {
328855,
},
["Trigger Portal Cosmetics B"] = {
328989,
},
["取消聚集暗影"] = {
328999,
},
["Cancel Distance Check Aura"] = {
329070,
},
["[DNT] Play Conversation"] = {
429209,
429210,
429212,
429213,
429218,
1239341,
1247300,
1247369,
1262046,
},
["西塔尔的茶具"] = {
329473,
},
["端着西塔尔的茶盘"] = {
329474,
},
["西塔尔的祝酒杯"] = {
329568,
},
["Trigger Portal Cosmetics C"] = {
329828,
},
["[DNT] Test"] = {
449362,
},
["前往炽蓝仙野的传送门"] = {
370341,
},
["Drain Nightseed (DNT)"] = {
330450,
},
["Drust Magic Leak (DNT)"] = {
330460,
},
["Holding Animacone, 1 (DNT)"] = {
330583,
},
["Holding Animacone, 2 (DNT)"] = {
330594,
},
["Holding Animacone, 3 (DNT)"] = {
330617,
},
["Regal Mistdancer Cosmetic Hands + Growth"] = {
330754,
},
["放下"] = {
363134,
},
["灵种携带者"] = {
330984,
},
["小艾迪"] = {
331438,
},
["移除幽魂摇篮"] = {
331509,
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
["找到第一个玩具"] = {
331857,
},
["找到第二个玩具"] = {
331858,
},
["找到第三个玩具"] = {
331859,
},
["找到第四个玩具"] = {
331860,
},
["找到第五个玩具"] = {
331861,
},
["找到第六个玩具"] = {
331862,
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
["DNT WIP"] = {
331973,
},
["取消：一切"] = {
332221,
},
["Possession (DNT)"] = {
332285,
},
["[DNT] Speed Boost"] = {
421752,
425145,
},
["[DNT] Teleport Maw"] = {
332405,
},
["月莓之翼"] = {
332434,
},
["Patrol: Proc [DNT]"] = {
332565,
},
["收割者之怒"] = {
332891,
},
["Cosmetic - Slime Party Hat and Cake"] = {
333140,
},
["Cosmetic - Necromancer Party Hat"] = {
333151,
},
["Ride Random Dancer Vehicle [DNT]"] = {
333245,
},
["Activate Stage Element [DNT]"] = {
333310,
},
["Teleport: Iven Vehicle [DNT]"] = {
333409,
},
["舞蹈练习"] = {
333410,
},
["Bump Random Dancer [DNT]"] = {
333539,
},
["梦魇触须"] = {
333608,
},
["Water Sphere (Large) [DNT]"] = {
333655,
},
["TEST - Optional Reagent Messaging (DNT)"] = {
333656,
},
["Teleport: Gorm Vehicle [DNT]"] = {
333705,
},
["Burrowing [DNT]"] = {
333752,
},
["Ping Self - In Water [DNT]"] = {
333954,
},
["Teleport: Cleaner Vehicle [DNT]"] = {
333971,
},
["携带戈姆蛴"] = {
333992,
},
["Ping Self - In Crate [DNT]"] = {
333995,
},
["黑暗波浪"] = {
334187,
},
["Conversation [DNT]"] = {
470150,
470151,
470180,
470191,
1266186,
},
["_JKL - Favorite Auto Test"] = {
334543,
},
["土灵碎击"] = {
407590,
},
["塔·沙兰的陷阱"] = {
334588,
},
["隐蔽的妖精宝箱"] = {
334627,
},
["制造徽记"] = {
334787,
},
["Cosmetic - Drust Soul Shade"] = {
334958,
},
["开始盟约选择事件"] = {
335029,
},
["制造背包"] = {
335131,
},
["给我钱"] = {
336113,
},
["塔宾斯的幸运茶壶"] = {
336325,
},
["[DNT] Dummy Ping"] = {
450814,
},
["正式茶壶"] = {
336676,
336689,
},
["Choose Teapot [DNT]"] = {
336686,
},
["复制我"] = {
337615,
},
["暴露在危险中"] = {
344742,
},
["On Spawn, Ardenweald Soul Shader [DNT]"] = {
338310,
},
["已拾取工作原料"] = {
338675,
},
["朗诵中"] = {
338915,
},
["测试-设置格里恩"] = {
339431,
},
["测试-设置不显示"] = {
339432,
},
["测试-设置通灵领主"] = {
339433,
},
["测试-设置法夜"] = {
339434,
},
["On Spawn, Revendreth Soul Shader [DNT]"] = {
339915,
},
["真菌浮力"] = {
340178,
},
["Cancel anchoring rune barrier [dnt]"] = {
340298,
},
["赛·墨克斯阶段转换"] = {
340558,
},
["携带心能之罐"] = {
340656,
},
["Kael'thas Dummy Data"] = {
341241,
},
["[DNT] Otherside Broker Boss Achievement Visuals"] = {
341281,
},
["准备投掷"] = {
341464,
},
["把我高高抛起！"] = {
341465,
},
["把我抛得低些！"] = {
341466,
},
["把我抛向左边！"] = {
341467,
},
["把我抛向右边！"] = {
341468,
},
["魔力阳伞"] = {
341469,
},
["抛掷破空"] = {
341470,
},
["获救者的感激"] = {
342276,
},
["Random Thing Happens (DNT)"] = {
342548,
},
["Cancel Shift Phase only [DNT]"] = {
342551,
},
["击退卡尔 pt. 0 v2"] = {
342627,
},
["[DNT] Maw Gauntlet Clean Up"] = {
342692,
},
["[DNT] Drop Shard"] = {
342696,
},
["玛卓克萨斯"] = {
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
["[DNT] - Flavor 10"] = {
343337,
},
["[DNT] Pelagos Ascendant Spell VFX"] = {
343699,
},
["Out of Bounds! (Periodic - Warning)"] = {
344602,
344631,
344649,
},
["去晋升堡垒的飞行点"] = {
344960,
},
["去玛卓克萨斯的飞行点"] = {
344961,
},
["去炽蓝仙野的飞行点"] = {
344962,
},
["去雷文德斯的飞行点"] = {
344963,
},
["贵族的恩赐"] = {
345199,
},
["Visual Effect [DNT]"] = {
345731,
},
["宠物坐骑特效"] = {
346408,
},
["修复钟"] = {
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
["Debug (DNT)"] = {
397078,
},
["Repaired: Bell 01 [DNT]"] = {
346749,
},
["被压制"] = {
1266468,
},
["重新激活软泥铸造"] = {
346989,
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
["Visuals [DNT]"] = {
347194,
353850,
353893,
353913,
354418,
},
["召唤斯塔尼科斯"] = {
347196,
},
["缝合之拳"] = {
347209,
},
["希尔瓦娜斯"] = {
353660,
355148,
},
["放出动物"] = {
347739,
},
["Ping Random Unique Customer"] = {
348001,
},
["[DNT] Send Wave 01"] = {
348297,
},
["[DNT] Send Wave 02"] = {
348298,
},
["[DNT] Note Stacks"] = {
348563,
},
["Construction Finished [DNT]"] = {
348906,
},
["Cancel Entourage [ DNT]"] = {
349253,
},
["哨风之钩"] = {
349300,
},
["Construction Started [DNT]"] = {
349743,
},
["Foundation Spawned  [DNT]"] = {
349745,
},
["_JKL - test"] = {
349810,
},
["Test Sound - Broker Music Short Activate [DNT]"] = {
349915,
},
["完成炽蓝仙野之战"] = {
349960,
359263,
},
["离开炽蓝仙野之战"] = {
349961,
},
["进入炽蓝仙野之战"] = {
349973,
351736,
},
["Cosmetic - Slime Helmet"] = {
350125,
},
["斯凯亚的忠诚"] = {
350472,
356066,
356067,
356068,
},
["[DNT] Ceremony Trigger"] = {
350619,
},
["飞往苍穹要塞"] = {
350751,
},
["传送至埃索拉玛斯"] = {
350874,
},
["[DNT] Kill Credit: Incense"] = {
351048,
351784,
},
["[DNT] Kill Credit: Anima"] = {
351049,
},
["[DNT] Kah-Than Delay"] = {
351259,
},
["[DNT] Kill Credit: Offering"] = {
351312,
},
["响钟"] = {
351673,
351724,
351726,
351727,
351729,
351730,
351731,
351732,
},
["[DNT] Kill Credit: Journal"] = {
351783,
},
["[DNT] Kill Credit: Search Complete"] = {
351785,
},
["Teleport to Tremaculum Wall [DNT]"] = {
351934,
352298,
352544,
},
["塔宾斯来帮忙了！"] = {
351935,
},
["命运织环"] = {
352991,
},
["茶水独轮车"] = {
352228,
},
["Soulbind Trait [DNT]"] = {
352247,
},
["泰梅尔的任务"] = {
352299,
},
["艾·达里尔跳跃冲锋"] = {
352416,
},
["熔毁"] = {
419326,
},
["软泥怪外套"] = {
352870,
},
["[DNT] Kill Credit: Infected"] = {
353222,
},
["说明条"] = {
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
["沉重的回忆"] = {
353464,
},
["和丘法兜风"] = {
353796,
},
["Teleport to Crucible of the Damned [DNT]"] = {
353801,
},
["[DNT] Cancel Everything"] = {
354078,
354079,
354089,
375101,
417266,
417283,
419424,
419425,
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
["AI Cast Horn (DNT)"] = {
354134,
},
["传送门法术掩体"] = {
354220,
},
["[DNT] Spawn"] = {
468477,
},
["掉落的灵魂牢笼"] = {
354601,
354651,
354652,
354814,
354817,
354819,
},
["[DNT] Uther Death"] = {
354605,
354609,
358886,
},
["穿越裂隙"] = {
1216723,
},
["收发室门爆炸"] = {
354939,
},
["奔跑猛击"] = {
355186,
},
["过载之力"] = {
355364,
},
["渊誓镣铐"] = {
357843,
},
["重定向缓冲区"] = {
355607,
},
["Cancel Everything [DNT]"] = {
368807,
368808,
},
["驯服荒蚺"] = {
356137,
},
["邪咒镣铐"] = {
356568,
},
["护送突袭补给品"] = {
356670,
},
["[DNT] Area Trigger Visual"] = {
409390,
410347,
},
["稳稳抓握"] = {
357003,
371801,
400210,
406852,
},
["[DNT] Automa Sound Test - Talk Emote"] = {
357111,
},
["[DNT] Automa Sound Test - Talk Question Emote"] = {
357117,
},
["[DNT] Automa Sound Test - Talk Exclaim Emote"] = {
357118,
},
["[DNT] Test Spell"] = {
400151,
},
["增援突袭"] = {
357487,
357488,
357490,
},
["So'leah Health Threshold [DNT]"] = {
357693,
},
["晃吻跃足兽"] = {
357939,
359012,
},
["冲浪"] = {
358147,
358246,
},
["[DNT] Flame Vent Trigger Visuals"] = {
358202,
},
["阿威罗逐浪者"] = {
358251,
},
["地下城手册标记"] = {
358629,
},
["[DNT] Placeholder"] = {
358660,
358661,
358662,
},
["[DNT] Necklace Swap"] = {
358680,
},
["[DNT] Hexagon Movement 10 - Summon"] = {
359017,
},
["加速乐园场景战役步骤"] = {
359163,
},
["先磷之云"] = {
359212,
},
["[DND] Ride Vehicle"] = {
359810,
363302,
},
["正在控制元尊机器人"] = {
359826,
},
["手掌再生"] = {
361239,
},
["菲历姆的传送门"] = {
362367,
362368,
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
["侦察位置"] = {
360962,
366319,
366320,
366321,
366322,
},
["召唤淡水兽"] = {
361075,
},
["召唤多头蛇"] = {
361076,
},
["召唤蛞蝓"] = {
361077,
},
["召唤鸣脊蟹"] = {
361079,
361125,
},
["召唤火焰乌鸦"] = {
361538,
361540,
390337,
},
["召唤蜗牛"] = {
361541,
361543,
},
["召唤岩浆猛犸"] = {
361545,
361547,
390330,
},
["洞察的波可波克"] = {
361928,
},
["Blocker Aura: Ability 1 (Dirt) [DNT]"] = {
362140,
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
["自动绳钩"] = {
367105,
},
["角斗士的决心"] = {
366220,
366221,
366236,
},
["强大知识"] = {
369008,
},
["波可波克防御"] = {
362784,
362865,
},
["Lightning Pools Visual"] = {
362971,
},
["启动支援性协同程序"] = {
362993,
},
["飞艇"] = {
453847,
},
["[DND] Cancel Auras"] = {
363380,
},
["禁止跳跃"] = {
363456,
},
["[DNT] Override Trigger"] = {
363820,
},
["成熟的劳工"] = {
363836,
363838,
},
["宝藏猎人"] = {
363925,
},
["[DNT] Geyser Trigger"] = {
364104,
},
["恨意渐生"] = {
364648,
},
["米·欧贝特"] = {
364813,
},
["10.0 The Forbidden Reach - Raszageth the Storm-Eater Trigger 002 (Visual)"] = {
365059,
},
["Fire Rifle Periodically [DNT]"] = {
365435,
},
["遵守奈萨里奥的指令"] = {
365506,
},
["奇特的神器"] = {
1222222,
},
["证明原型"] = {
365977,
},
["[DNT] Teleport Trigger"] = {
365983,
},
["[DNT] Visual"] = {
437364,
},
["Learned Node Terrestrial 02"] = {
366577,
},
["古怪"] = {
366682,
},
["[DNT] Search"] = {
366717,
},
["增能射线"] = {
366798,
},
["向前跳"] = {
367328,
},
["[DNT] Complete Tracking Quest"] = {
384555,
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
["[DNT] Create Item"] = {
1259400,
},
["[DNT] Cancel Summons"] = {
367816,
367849,
367860,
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
1279018,
1279059,
1279737,
1281330,
1287160,
1287335,
},
["投掷魔法挖掘器"] = {
368253,
},
["魔法发掘"] = {
368256,
382012,
},
["解散豺狼人君主"] = {
368285,
},
["挥之不去的回忆"] = {
432892,
},
["地质元素愈合碎裂"] = {
368343,
},
["解散豺狼人君主骑乘"] = {
368505,
},
["空中导游！"] = {
368606,
},
["传送至克拉夫雷"] = {
368658,
},
["Cancel Tourguide [DNT]"] = {
368806,
},
["Boss Despawn Aura [DNT]"] = {
368928,
},
["[DNT] Destroy Yugosa's Bloody Journal Page"] = {
369104,
},
["Kill Count Advancement [DNT]"] = {
369131,
},
["Convo Starter [DNT]"] = {
369137,
},
["欧恩哈拉之风"] = {
369393,
},
["Temporal Mote Destroy"] = {
369614,
},
["Question>Exclamation [DNT]"] = {
369704,
},
["Talk>Exclamation [DNT]"] = {
369705,
},
["Create Temporal Mote Pt 2 - Create"] = {
369715,
},
["Create Temporal Mote Pt 1 - AICast"] = {
369716,
},
["誓言石碎片"] = {
369773,
},
["黑曜熔炉"] = {
369783,
},
["黑曜誓言石"] = {
369785,
},
["[DNT] Gleamfish Aura"] = {
369944,
},
["[DNT] Red Mist"] = {
370038,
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
["[DNT] Collect Screechflight Pendant"] = {
370195,
},
["[DNT] Cancel - Screechflight Disguises"] = {
370199,
},
["[DNT] Gorloc Historian - Create Items"] = {
370213,
},
["投掷降落伞"] = {
370219,
},
["使用调查镜"] = {
370275,
},
["[DND] Zoom 30"] = {
370277,
},
["[DND] Zoom 20"] = {
370278,
},
["[DND] Zoom 10"] = {
370281,
},
["[DNT] Curious Chest Found!"] = {
370282,
},
["通往翡翠花园的传送门"] = {
370352,
},
["抚慰药水"] = {
370376,
371502,
},
["睿智熏香"] = {
371234,
371250,
},
["悬空！"] = {
370906,
},
["Create Gnawbone Armaments [DNT]"] = {
371088,
},
["煮蛋"] = {
371285,
},
["[DNT] Cancel Screechflight Disguise"] = {
396082,
},
["End Climb [DNT]"] = {
371431,
},
["鱼跃"] = {
371542,
371544,
},
["[DNT] Spell"] = {
411852,
},
["rleask Test Empowered Spell"] = {
371749,
},
["Kill Credit: Ipko Found [DNT]"] = {
371781,
},
["[DND] Zoom Dummy"] = {
371795,
},
["Despawn summoned units [DNT]"] = {
371882,
},
["酸蚀喷发"] = {
462555,
},
["[DNT] Play Scene"] = {
426153,
},
["龙蛋爆炸"] = {
372333,
},
["[DNT] Barrier Argument + Kill Credit"] = {
372351,
},
["Geoscanner Test [DNS]"] = {
372758,
},
["绳索鞭笞"] = {
373072,
373092,
},
["[DNT] Kill Credit - Pulling Door Bubble"] = {
373187,
},
["[DNT] Chromie Change to Dragon Form - Spell Ping"] = {
373193,
},
["[DNT] Cancel Snowstorm"] = {
373199,
},
["[DNT] Kill Credit - Drain Time Crystals"] = {
373260,
},
["[DNT] RIVER RAPIDS RIDE: Fish Target Visual"] = {
373551,
},
["Mail Aura Cancel"] = {
373587,
},
["Cancel Tracks Periodic Aura"] = {
373650,
},
["[DNT] Ward Periodic"] = {
373889,
},
["生成收集首领"] = {
374069,
},
["[DNT] Ice Wyrm Avoidance Vis"] = {
374079,
},
["[DNT] Bound Shader"] = {
374589,
},
["冰冻迷雾"] = {
374628,
},
["[DNT] Net Visual"] = {
374749,
},
["Rescue Marmoset [DNT]"] = {
374818,
},
["[DNT]Titan Ward Ball Kill Credit 1"] = {
374978,
},
["[DNT]Corrupted Springwater Death"] = {
375224,
},
["青铜传送门"] = {
375488,
},
["Blade of the Storm-Eater Visual"] = {
375564,
},
["[DNT]Water Pylon Interact Spell"] = {
375566,
},
["营救路克"] = {
375589,
},
["[DNT]Cancel Carrying Aura"] = {
375595,
},
["暴怒龙卷风"] = {
375770,
},
["疾啸狂风"] = {
385154,
},
["Teleport to Conservatory Outpost [DNT]"] = {
376451,
},
["Windfiend Summoning Trigger Visual"] = {
376462,
},
["探险者的草药知识战旗"] = {
387229,
387249,
387251,
},
["探险者的地质学战旗"] = {
387909,
387933,
387934,
},
["雪盲免疫"] = {
376830,
},
["[DNT]Lasher Emerge and Submerge Cosmetic"] = {
377049,
},
["Cower From Lightning [DNT]"] = {
377110,
},
["巨龙飞行"] = {
377123,
},
["[DND] Cancel Stasis"] = {
377132,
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
377352,
377425,
},
["Toddy Knows What to Do at the Central Stasis Console"] = {
377196,
},
["Bubble Stasis Failure [DNT]"] = {
377211,
},
["烈焰彩饰"] = {
394405,
394409,
397346,
},
["癫狂伤逝火炬"] = {
395703,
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
["梦境投影"] = {
377913,
},
["Artisan's Consortium Supply"] = {
377621,
},
["大地之触打击"] = {
377661,
},
["芝麻开门"] = {
377698,
},
["气泡停滞恢复"] = {
377817,
},
["黄金奔袭"] = {
378206,
},
["Has Orb [DNT]"] = {
378252,
},
["引诱始祖龙"] = {
378253,
},
["清除固定"] = {
378263,
},
["Kill Credit: Captured ANY Proto-dragon [DNT]"] = {
378300,
},
["Kirin Tor Air Defense (DNT)"] = {
378308,
},
["Cosmetic - Lunar Aura"] = {
381242,
},
["Generic Target Visual [DNT]"] = {
381422,
},
["Ipko Target Visual [DNT]"] = {
381426,
},
["[DNT]Whelpling Despawn"] = {
381453,
},
["Playtest Teleport to Waking Shores"] = {
381499,
381510,
},
["Playtest Teleport to Ohn'ahran Plains"] = {
381505,
},
["Playtest Teleport to Azure Span"] = {
381508,
},
["Playtest Teleport to Thaldraszus"] = {
381509,
},
["[DNT] Summon Rift - Exit"] = {
381735,
},
["10.0 Explorers - Ch1 - Naleidea Offers Next Steps and then Leaves"] = {
381984,
},
["投掷赫菲伊斯塔的矿锄"] = {
382013,
},
["[DNT] Spectral Camera"] = {
382047,
},
["纯净腐朽神像"] = {
382116,
388611,
},
["Teleport to Embassy [DNT]"] = {
382181,
},
["Blocker Aura: Primalists [DNT]"] = {
382184,
},
["Blocker Aura: Dragonriders [DNT]"] = {
382185,
},
["Blocker Aura: Djaradin [DNT]"] = {
382186,
},
["Return to Ground [DNT]"] = {
382187,
},
["[DNT] Fire Prof Gear Conversation"] = {
382439,
},
["Vehicle Defense (DNT)"] = {
382534,
382635,
382637,
},
["Yes to Picking Up Kit [DNT]"] = {
382543,
},
["[DNT] Thomas New Bottle Cleanup"] = {
382568,
},
["Photo Spot Visual 1 [DNT]"] = {
382594,
},
["Photo Spot Visual 2 [DNT]"] = {
382599,
},
["Photo Spot Visual 3 [DNT]"] = {
382600,
},
["Summon Spheres (DNT)"] = {
382651,
},
["Event Test [DNT]"] = {
382807,
},
["Kill Credit: Flare [DNT]"] = {
382809,
},
["Kill Credit: Arrival [DNT]"] = {
382810,
},
["Q70041 Abandoned (DNT)"] = {
382915,
},
["[DNT] Kill Credit Jimothy"] = {
383144,
},
["[DNT] Kill Credit Jimothy Main"] = {
383145,
},
["Remove ALL Gear Auras [DNT]"] = {
383380,
},
["[DNT] Get Pulled"] = {
383434,
392328,
},
["Reaction Minigame (DNT)"] = {
383498,
383557,
},
["游戏完成！"] = {
383662,
},
["[DNT]Titan Ward Ball Kill Credit 2"] = {
383713,
},
["[DNT]Titan Ward Ball Kill Credit 3"] = {
383715,
},
["停留一会"] = {
384091,
},
["烧蚀屏障"] = {
389726,
},
["奥术迅疾"] = {
383997,
},
["Smoky poof - area vfx [DNT]"] = {
384334,
},
["原始火焰"] = {
397114,
},
["[DNT]Cancel Sack Carrying Aura"] = {
384556,
},
["[DNT] Alchemy Spec Point Mentor"] = {
384722,
},
["[DNT] Blacksmith Spec Point Mentor"] = {
384746,
},
["[DNT] Enchanting Spec Point Mentor"] = {
384747,
},
["[DNT] Engineering Spec Point Mentor"] = {
384748,
},
["[DNT] Herbalism Spec Point Mentor"] = {
384749,
},
["[DNT] Inscription Spec Point Mentor"] = {
384750,
},
["[DNT] Jewelcrafting Spec Point Mentor"] = {
384751,
},
["[DNT] Leatherworking Spec Point Mentor"] = {
384753,
},
["[DNT] Mining Spec Point Mentor"] = {
384754,
},
["[DNT] Skinning Spec Point Mentor"] = {
384755,
},
["[DNT] Tailoring Spec Point Mentor"] = {
384756,
},
["推送炼金宝藏"] = {
384806,
},
["取消窒息一"] = {
384934,
},
["掀桌"] = {
386206,
},
["[DNT] Personality Quiz Drop Aura"] = {
385858,
},
["Aura Kill [DNT]"] = {
386065,
},
["Carrying Slyvern Kits [DNT]"] = {
386238,
},
["[DNT] Honey Plum Visual (LQM)"] = {
386280,
},
["Revealed [DNT]"] = {
386345,
},
["[DNT] Collect Honey Plum"] = {
386351,
},
["弃置图腾[DND]"] = {
386643,
},
["载幼崽一程"] = {
386805,
},
["气泡浮鱼"] = {
387188,
},
["标记注释"] = {
387226,
},
["[DNT] Cancel Aura - Time Traveling"] = {
387378,
},
["[DNT] Cancel Aura - Cooling Off"] = {
387380,
},
["Administer Medicine Gossip Cast [DNT]"] = {
388189,
},
["把球扔回去[DND]"] = {
388803,
},
["抓住[DND]"] = {
388806,
},
["Duck Standing on Turtle [DNT]"] = {
388833,
},
["测试传送至瓦德拉肯"] = {
388916,
},
["Kill Credit: Power Core Fully Attuned"] = {
389012,
},
["能量核心完全调谐"] = {
389023,
},
["Ottuk Ping [DNT]"] = {
389145,
},
["喷火者兜帽"] = {
389173,
},
["[DNT] Spirit Form"] = {
389485,
},
["幻象枝条：熔火"] = {
389777,
},
["伊里度斯的碎片"] = {
389785,
},
["[DNT] Risen Heroes Weapon Kill Credit"] = {
389901,
},
["和你的猎鹰一起休息"] = {
390285,
},
["君主的仪式石"] = {
390638,
390652,
390829,
390830,
390863,
390866,
390884,
390887,
},
["碧蓝焰火"] = {
390641,
},
["焰鳞塔拉赛"] = {
390716,
},
["局部暴雪"] = {
391038,
},
["快乐海象人派对"] = {
391067,
391069,
391070,
391071,
391072,
391073,
391074,
},
["快乐海象人鱼类派对"] = {
391053,
},
["终极祈咒"] = {
391132,
},
["黑曜石雏龙"] = {
391334,
},
["[DNT] Kill Credit - Rebellious Cliffs WQ"] = {
391173,
},
["经济型半人马装束"] = {
391605,
},
["[DNT] Flag Tracking Quest: Garden Party - 0X - Start"] = {
391778,
},
["[DNT] Flag Tracking Quest: Garden Party - XX - End"] = {
391779,
},
["Gorloc Shore Field Experiment Cancel [DNT]"] = {
391824,
},
["莱萨杰丝阶段转换信息假人"] = {
392000,
},
["格鲁菲的冲锋"] = {
392011,
},
["不稳定的奥术单元"] = {
392148,
},
["[DNT] Despawn Aura"] = {
392154,
433387,
},
["[DNT] Pushed Snowball"] = {
392155,
},
["[DNT] Controller 2 hour timer"] = {
392604,
},
["Perform Actionset [DNT]"] = {
392676,
},
["治疗效果"] = {
392746,
},
["[DND] Cancel Not Valid for Storms"] = {
393423,
},
["粗犷龙鳞号瞭望台"] = {
393468,
},
["返回甲板"] = {
393469,
393477,
},
["抗争龙鳞号瞭望台"] = {
393475,
},
["[DNT] Force Mount into Ready Anim"] = {
393837,
},
["[DNT] Yeti Wear Hard Construction Hat"] = {
394210,
},
["[DNT] Yeti Hold hobo Sack"] = {
394211,
},
["Review Box Positive response [DNT]"] = {
394353,
},
["排出粘液"] = {
394666,
394668,
394691,
},
["Turn in Convo [DNT]"] = {
395276,
},
["[DNT] Cancel Player Stormbuff"] = {
395356,
},
["[DNT] Show Menu"] = {
395822,
},
["Surf Exit [DNT]"] = {
395890,
},
["焰鳞队长"] = {
396039,
},
["捕捉一些光线"] = {
396170,
},
["探险者旗帜"] = {
396255,
396256,
396257,
},
["Slippery Salmon Despawn Timer (DNT)"] = {
396421,
},
["Clear Highlights (DNT)"] = {
396510,
},
["[DNT] Reward Baby Turtle"] = {
396747,
},
["冻泉"] = {
396804,
},
["[DNT] Fire Cloud Area Trigger Spell Visual"] = {
396852,
},
["[DNT] Cutting Winds Trigger Visual"] = {
397018,
},
["投掷土狼大餐"] = {
397042,
},
["鲸骨长矛"] = {
397065,
397066,
},
["先祖茶"] = {
397069,
},
["猎人的口哨"] = {
397071,
},
["[DNT] Boulder Vehicle Area Trigger Visual"] = {
397126,
},
["[DNT]Boulder Spawn"] = {
397158,
},
["[DNT] Dirt Cloud Spell Visual"] = {
397162,
},
["[DNT] Storm Buff Air Visual"] = {
397422,
},
["[DNT] Storm Buff Earth Visual"] = {
397423,
},
["[DNT] Storm Buff Fire Visual"] = {
397424,
},
["[DNT] Storm Buff Water Visual"] = {
397425,
},
["进入霜狼要塞"] = {
397489,
},
["安波莎护卫取消"] = {
397731,
398706,
},
["[DNT] Kill Credit to Party"] = {
397760,
},
["进入宝窟"] = {
397822,
},
["离开宝库"] = {
397823,
400692,
},
["[PH] Enter Vehicle Tyr - Empty"] = {
398058,
},
["[PH] Exit Vehicle Tyr - Empty"] = {
398060,
},
["[PH] Forced Exit Vehicle Tyr - Empty"] = {
398062,
},
["Trading Post Customer 2 [DNT]"] = {
398125,
},
["Trading Post Customer 3 [DNT]"] = {
398126,
},
["Trading Post Customer 5 [DNT]"] = {
398128,
},
["Trading Post Customer 1 [DNT]"] = {
398129,
},
["Sent Event [DNT]"] = {
398551,
398664,
},
["Kill Credit for Zone Chosen (DNT)"] = {
398606,
398610,
399077,
400338,
403046,
},
["撼地飞跃"] = {
420961,
},
["Arcane Erupt Delay (DNT)"] = {
398979,
},
["[DNT] Gathered Propoganda Kill Credit"] = {
399023,
},
["[DNT] Alex Maldra Conversation Kill Credit"] = {
399030,
},
["[DNT] Bronze Dragon Magic Burst"] = {
399318,
},
["[DNT] Cancel Deep Sniff"] = {
399660,
},
["掘入深处"] = {
411041,
},
["Teleport - return to quest start [DNT]"] = {
400152,
},
["[DNT] Elemental Full of Snakes"] = {
400231,
},
["[DNT] Release Snake Missile"] = {
400281,
},
["[DNT] Summon Relocated Watersnakes"] = {
400282,
},
["[DNT] Alexstrasza and Belaphon Conversation Credit"] = {
400299,
},
["[DNT] Elemental Release Snakes"] = {
400390,
},
["[DNT] Out of Bounds"] = {
1280120,
},
["Lava Visual"] = {
400476,
},
["进入破土而入"] = {
400637,
},
["离开破土而入"] = {
400638,
},
["完成破土而入"] = {
400639,
},
["匠械安全"] = {
400743,
},
["英雄留步"] = {
400902,
},
["加入龙鳞小队"] = {
401369,
},
["Start Dig: Puzzle 23 [DNT]"] = {
401413,
410209,
},
["[DND] Teleport to Caldera Instantly"] = {
403116,
},
["(DNT) Kill Credit - Djaradin Forces Defeated"] = {
403126,
},
["(DNT) Kill Credit - Dragon Nests Zone Inspected"] = {
403128,
},
["[DNT] Remove Aura Stack"] = {
403276,
},
["卷轴藏品"] = {
403407,
},
["开始仪式"] = {
403555,
},
["服饰"] = {
403597,
},
["10.1 - Ch01 - B1 - Abandon Spell"] = {
404179,
},
["驻足聆听"] = {
404337,
410989,
417802,
441114,
453613,
},
["[DNT]将拉希奥移动至终点"] = {
404489,
},
["撤销鼹鼠人气味"] = {
404511,
},
["始源之石"] = {
404861,
},
["[DNT]将萨贝里安移动至终点"] = {
404633,
},
["左满舵"] = {
404653,
},
["[DND] Forbidden Racing: Reach 01 Complete Credit"] = {
404731,
},
["10.1 - Ch01 - D3 - Abandon Spell"] = {
404768,
},
["[DNT]锁定拉希奥——前厅——第一个走廊对话"] = {
404811,
},
["[DNT]锁定拉希奥——前厅——第二个走廊对话"] = {
404817,
},
["[DNT]锁定萨贝里安——找到筋疲力尽的贾拉丁对话"] = {
404822,
},
["[DNT]锁定拉希奥——上层平台入口台阶对话"] = {
404850,
},
["[DNT]锁定拉希奥——下层平台台阶对话"] = {
404857,
},
["[DNT] Wind Resistance"] = {
404858,
},
["[DNT] Ping Wrathion - Talonstalker Kavia Conversation"] = {
404953,
},
["[DNT] Ping Kavia - Talonstalker Kavia Conversation"] = {
404963,
},
["气阀冷却"] = {
404984,
},
["[DNT]团队副本结局重播完成"] = {
405119,
},
["[DNT]锁定萨贝里安——消灭贾拉丁"] = {
405164,
},
["[DNT]锁定拉希奥——最终房间前对话"] = {
405177,
},
["Orb Visibility [DNT]"] = {
405258,
},
["Voraxian and Veritistrasz [DNT]"] = {
405259,
},
["奥术接合"] = {
405306,
},
["向前助推"] = {
405723,
},
["Taming the Elderwing [DNT]"] = {
405858,
},
["与艾米索拉决斗"] = {
405972,
},
["Rune Lock Aura Ping [DNT]"] = {
406029,
},
["[DND] Forbidden Racing: Reach 02 Complete Credit"] = {
406166,
},
["[DND] Forbidden Racing: Reach 03 Complete Credit"] = {
406167,
},
["[DND] Forbidden Racing: Reach 04 Complete Credit"] = {
406168,
},
["[DND] Forbidden Racing: Reach 05 Complete Credit"] = {
406169,
},
["[DND] Forbidden Racing: Reach 06 Complete Credit"] = {
406170,
},
["[DND] Kill Credit: Above Easy"] = {
406171,
},
["梦境爆发"] = {
433850,
1246652,
},
["[DNT]锁定萨贝里安——解救第一个贾拉丁"] = {
406402,
},
["火焰拜荒者引导"] = {
412185,
412191,
412198,
},
["[DND] Grab Nearest Handhold"] = {
406866,
},
["时间流"] = {
415803,
},
["[DNT] Bolster"] = {
407134,
},
["Teleport to Safety [DNT]"] = {
407186,
},
["烈焰升涌"] = {
407577,
},
["[DNT]中央导体激活视觉效果"] = {
407824,
},
["埃瑞克的相机"] = {
407901,
},
["波动的孢子披风"] = {
408391,
},
["[DNT] Hellsteel Bunker Buster"] = {
408389,
},
["[DNT] Ping Wrathion - Mount Up"] = {
408663,
},
["[DNT] Ping Sabellian - Mount Up"] = {
408664,
},
["[DNT] Ping Wrathion's Mount - Start Flight Path"] = {
408910,
},
["Dummy Spell Event"] = {
409006,
},
["Q02 - Abandon/Complete"] = {
409187,
},
["Test Kill Credit Spell [DNT]"] = {
409318,
},
["Push Conversation [DNT]"] = {
409392,
},
["[DNT]熏香消灭软泥怪进度和光环取消"] = {
409529,
},
["安波莎卫士"] = {
409735,
},
["Push Loot [DNT]"] = {
1256594,
1257862,
1257971,
1257972,
1257973,
1257974,
1257975,
1257976,
1257977,
1257978,
1257979,
1258413,
},
["[DNT] Cancel Control Aura"] = {
410151,
},
["Start Dig [DNT]"] = {
410211,
},
["Start Dig: Puzzle 24 [DNT]"] = {
410408,
410410,
},
["Start Dig: Puzzle 25 [DNT]"] = {
410421,
410423,
},
["Start Dig: Puzzle 26 [DNT]"] = {
410424,
410426,
},
["Start Dig: Puzzle 27 [DNT]"] = {
410427,
410429,
},
["Start Dig: Puzzle 28 [DNT]"] = {
410430,
410432,
},
["Start Dig: Puzzle 01 [DNT]"] = {
410433,
410435,
},
["Start Dig: Puzzle 02 [DNT]"] = {
410436,
410438,
},
["Start Dig: Puzzle 03 [DNT]"] = {
410439,
410444,
},
["Start Dig: Puzzle 04 [DNT]"] = {
410440,
410442,
},
["Start Dig: Puzzle 05 [DNT]"] = {
410445,
410447,
},
["Start Dig: Puzzle 06 [DNT]"] = {
410448,
410450,
},
["Start Dig: Puzzle 08 [DNT]"] = {
410451,
410453,
},
["Start Dig: Puzzle 09 [DNT]"] = {
410454,
410456,
},
["Start Dig: Puzzle 10 [DNT]"] = {
410457,
410459,
},
["Start Dig: Puzzle 11 [DNT]"] = {
410460,
410462,
},
["Start Dig: Puzzle 12 [DNT]"] = {
410463,
410465,
},
["Start Dig: Puzzle 13 [DNT]"] = {
410466,
410468,
},
["Start Dig: Puzzle 14 [DNT]"] = {
410469,
410471,
},
["Start Dig: Puzzle 15 [DNT]"] = {
410472,
410474,
},
["Start Dig: Puzzle 16 [DNT]"] = {
410475,
410477,
},
["Start Dig: Puzzle 17 [DNT]"] = {
410478,
410480,
},
["Start Dig: Puzzle 18 [DNT]"] = {
410481,
410483,
},
["Start Dig: Puzzle 19 [DNT]"] = {
410484,
410486,
},
["Start Dig: Puzzle 20 [DNT]"] = {
410487,
410489,
},
["Start Dig: Puzzle 21 [DNT]"] = {
410490,
410492,
},
["Start Dig: Puzzle 22 [DNT]"] = {
410493,
410495,
},
["Start Dig: Puzzle 07 [DNT]"] = {
410523,
410525,
410974,
410976,
},
["将向前突进放入动作条"] = {
410627,
},
["将冲天升腾放入动作条"] = {
410630,
},
["将回旋急冲放入动作条"] = {
410632,
},
["将青铜时光之锁放入动作条"] = {
410633,
},
["将空中急停放入动作条"] = {
410634,
},
["要塞之门"] = {
410801,
},
["Madam Shadow's Grimoire Cancel [DNT]"] = {
410957,
},
["[DNT]弹射自己"] = {
411037,
},
["召唤泰坦知识矩阵"] = {
411293,
},
["Cancel Auras [DNT]"] = {
1234704,
1240477,
},
["卵石粉尘"] = {
411484,
},
["Eye of Kilrogg Cancel [DNT]"] = {
411567,
},
["邪能水晶投掷"] = {
411571,
},
["Flag Cave Coupon Purchased [DNT]"] = {
411572,
},
["[DNT] Stink Cloud"] = {
411598,
411963,
},
["难闻的味道"] = {
411600,
},
["光鲜的燃焰之环"] = {
411827,
411831,
411833,
411846,
},
["[DNT]Self Damage"] = {
412006,
},
["Cosmetic Visual [DNT]"] = {
412010,
412648,
},
["Soulstone Cancel [DNT]"] = {
412098,
413956,
},
["脏污净化器光束"] = {
412301,
},
["脏污净化器"] = {
412315,
},
["天空上尉库拉格"] = {
412329,
},
["开裂大地"] = {
412370,
},
["[DNT] Cancel Convo"] = {
412384,
412392,
412439,
},
["Subjugate Cancel [DNT]"] = {
412458,
},
["捐献光耀残渣"] = {
415778,
431257,
431945,
442523,
},
["[DNT] Legion You Active Aura"] = {
412641,
},
["Clone Testing [DNT]"] = {
412741,
},
["暗影烈焰残渣袋"] = {
412880,
},
["大型暗影烈焰残渣袋"] = {
412881,
},
["血肉和骨头"] = {
412916,
},
["迷失云间"] = {
413167,
},
["扔！"] = {
413702,
},
["烈焰转化"] = {
413840,
420056,
427135,
},
["[DNT] Oil Puddle Visual"] = {
413849,
},
["Party Imp Burning Rush [DNT]"] = {
413911,
},
["[DNT] To the Black Empire Timeway"] = {
413930,
},
["(DNT) Kill Credit: Leave the City (MA)"] = {
414052,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger"] = {
414058,
},
["Summon Clue Morsels [DNT]"] = {
414126,
415774,
415973,
416308,
416347,
416626,
418366,
418693,
421560,
},
["时间流汇聚"] = {
414216,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger - Org"] = {
414232,
},
["[DNT] Thorny Vine Visual"] = {
414596,
},
["保护树木"] = {
415512,
},
["Event Push [DNT]"] = {
1265401,
},
["梦境生物"] = {
416811,
420351,
424811,
429610,
434250,
},
["[DNT] Test Force Equip"] = {
416997,
},
["清理水桶"] = {
417331,
},
["[DNT] Cancel Scene"] = {
417398,
},
["NAK Test Spell 6 [DNT]"] = {
417804,
},
["合作精神"] = {
417805,
},
["梦境转移"] = {
417809,
},
["注定的友谊"] = {
417815,
},
["增幅生命"] = {
418012,
},
["时光漏洞"] = {
418102,
},
["[DNT] Final conversation complete"] = {
418409,
},
["[DNT] Gnolls Defeated"] = {
418594,
},
["捐献 A"] = {
418634,
418646,
418648,
},
["捐献 B"] = {
418660,
418661,
418662,
},
["捐献 C"] = {
418663,
418664,
418665,
},
["捐献 D"] = {
418666,
418669,
418672,
},
["捐献 E"] = {
418667,
418670,
418673,
},
["捐献 F"] = {
418668,
418671,
418674,
418675,
},
["界限突破"] = {
418683,
430849,
},
["捐献 G"] = {
418728,
418734,
418737,
},
["捐献 H"] = {
418788,
418800,
418801,
},
["迷时神器"] = {
419187,
},
["陨星坠天"] = {
419507,
},
["勇敢泡泡"] = {
420589,
},
["混沌裂口"] = {
419292,
419370,
},
["[DNT] Remove 1 stack"] = {
419311,
},
["替换眼镜"] = {
419376,
},
["[DNT] Done"] = {
444992,
457884,
},
["摆放书典"] = {
419967,
},
["打包午餐"] = {
420132,
},
["[DNT] Despawn"] = {
454196,
},
["扭曲封印"] = {
420492,
},
["化身：枭兽"] = {
420540,
},
["[DNT] Druid Totem Energy Release - COSMETIC"] = {
420607,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Fertilizer Complete Credit"] = {
420704,
},
["抵达地下堡"] = {
420786,
},
["[DNT] 10.2.0 Mount Unlock - Q3 - Scene Watch Phasing 1. Cover/Delay Spell"] = {
421103,
},
["[DNT] Depart Tyrhold"] = {
421123,
},
["捐献 I"] = {
421124,
421125,
421126,
},
["捐献 J"] = {
421129,
421130,
421132,
},
["捐献 K"] = {
421139,
421144,
421157,
},
["捐献 L"] = {
421150,
421151,
421154,
},
["捐献 M"] = {
421194,
421195,
421198,
},
["[DNT] Carpe Diem Complete Cancel Aura"] = {
421232,
},
["[DNT] Sylvan Slalom Abandon Cancel Aura"] = {
421237,
},
["提尔近卫冲锋"] = {
421314,
},
["[DNT] Edge Area Trigger Visual"] = {
421504,
},
["Transition Info Dummy"] = {
421528,
},
["一瓶月井之水"] = {
421612,
422282,
422298,
422314,
426003,
426004,
},
["[DNT]Yeet Area Trigger Visual"] = {
421657,
},
["商量后备计划"] = {
421678,
},
["艾利桑德的时空逃脱"] = {
421680,
},
["Lilian guardian trigger"] = {
421885,
},
["燃焰之树"] = {
424089,
},
["[DNT] AdvFlyDown"] = {
421943,
},
["Capture Point Timer [DNT]"] = {
421980,
},
["存放食材"] = {
422418,
422433,
422435,
},
["Rain Bubble Interact [DNT]"] = {
422194,
},
["[DNT] Repairing The Bellows Cover"] = {
422281,
},
["携带橙根"] = {
422391,
},
["携带野生青菜"] = {
422425,
},
["烈焰古树"] = {
424313,
},
["强能之羽"] = {
422509,
422510,
425095,
},
["捐献 N"] = {
423229,
423232,
423233,
},
["捐献 P"] = {
423307,
423308,
423309,
424004,
},
["捐献 O"] = {
423310,
423311,
423312,
430030,
430032,
},
["[DNT] Heal Flower Visual"] = {
423565,
},
["裂额射击"] = {
423703,
424254,
},
["蜡油滩"] = {
423931,
},
["紧绷缚影"] = {
424812,
424830,
424832,
},
["捐献 Q"] = {
423998,
424001,
},
["[DNT]Area Trigger Visuals - Green Column of Light"] = {
424059,
},
["召唤梦爪獍"] = {
424705,
424707,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Remove Corrupting Flames"] = {
424722,
},
["召唤钳蟹"] = {
424789,
424790,
},
["狂野不羁之梦"] = {
424848,
},
["魔化惊怖"] = {
424849,
},
["元素预示"] = {
424851,
},
["卡利姆多的顽强"] = {
424853,
},
["梦境救助"] = {
424854,
425127,
},
["地底之梦"] = {
424855,
},
["[DNT] Dream Surge Diminishing Returns Reset"] = {
425342,
},
["蜕落之羽"] = {
425657,
},
["将复苏之风放入动作条"] = {
425783,
},
["Collision Warning Trigger"] = {
425786,
},
["测试目标掩盖法术"] = {
426170,
},
["库尔提拉斯浪涛"] = {
426274,
},
["赞达拉荒野赐福"] = {
426276,
},
["诺森德的耳语"] = {
426279,
},
["东部王国之辉"] = {
426280,
},
["暗夜井的痕迹"] = {
426281,
},
["熊猫人香料造诣"] = {
426282,
},
["[DNT] Send Local Event"] = {
426499,
430757,
},
["光明"] = {
426766,
},
["10.2 Raid - Dream - Critter - Firelands Moth - JZM"] = {
426807,
},
["蜂拥狂乱"] = {
427035,
},
["[DNT] Fungarian Mind Rot"] = {
427094,
},
["[DNT] Platform Portal Visual"] = {
427246,
},
["[DNT] Lightning Aura"] = {
427264,
},
["天然步履"] = {
427324,
},
["暗影融合"] = {
427411,
427442,
},
["莫路德"] = {
427798,
},
["[DNT] Test Conversation"] = {
428154,
},
["10.2.5 AA Technoscrying - Scenario - Step 6578 - Conversation - Hidden Runes Instructions"] = {
428536,
},
["10.2.5 AA Technoscrying - Scenario - Step 6195 - Conversation - Relic Analysis Instructions"] = {
428537,
},
["月照树人"] = {
428544,
},
["自然之威"] = {
428859,
428866,
449001,
},
["正在离开超然盛放"] = {
428931,
},
["[DNT] Special Attack Enable Aura"] = {
429094,
},
["丰裕之花"] = {
429215,
},
["自然耐性"] = {
429227,
},
["[DNT] Replay Conversation"] = {
429236,
463898,
},
["广袤延伸"] = {
429399,
},
["树妖的祝福"] = {
429415,
},
["大型场地 - 发掘 - 对话头像"] = {
429439,
429441,
429448,
429452,
429453,
429458,
},
["大型场地 - 科技占卜 - 对话头像"] = {
429440,
429447,
429449,
},
["Large Site - Generic - Talking Head"] = {
429442,
429444,
429454,
429455,
429456,
429457,
430353,
430354,
430356,
},
["大型场地 - 研究 - 对话头像"] = {
429443,
429445,
429446,
429450,
429451,
},
["大型场地 - 首领预备 - 对话头像"] = {
429465,
},
["Conversation / Kill Credit"] = {
429817,
},
["灼烧尖叫"] = {
430444,
},
["[DNT] Rubble Spawn Trigger"] = {
430145,
},
["[DNT] Bone Pile Spawn Trigger"] = {
430233,
},
["[DNT] Knockback on Spawn"] = {
430997,
},
["[DNT] Credit"] = {
1286312,
},
["水上路径指示"] = {
431824,
},
["燃灯者的祝福"] = {
431963,
},
["鸭子伪装"] = {
437723,
437729,
437731,
437735,
437736,
437738,
1292630,
},
["Training Spell - Kill Credit"] = {
432808,
},
["测试炼金类别"] = {
432817,
},
["结晶化"] = {
433666,
433667,
433668,
433670,
433673,
},
["梦境涌现"] = {
433831,
},
["Crystal Cover Just for Spell FX [DNT]"] = {
433876,
},
["梦境之力"] = {
434220,
},
["[DNT] Ping Guardian"] = {
441389,
445939,
448320,
448945,
1238268,
1261479,
1268968,
},
["[DNT] Teleport Out Of Scenario"] = {
434515,
},
["雷鸫之宠"] = {
465354,
},
["[DNT] Kill Credit Clay"] = {
435098,
435529,
436300,
},
["[DNT] Kill Credit Combine Honey + Clay"] = {
435345,
},
["无拘欢愉血清"] = {
435487,
},
["瓶剂带"] = {
435496,
},
["[DNT] Kill Credit Throw Honey"] = {
435561,
},
["山岭巨人飞溅"] = {
436273,
},
["萤火虫飞散"] = {
436591,
},
["ZZ调查能量站"] = {
436716,
},
["<DNT> Spawn Portal"] = {
436755,
},
["[DNT] Brew Pick Ups"] = {
436846,
},
["列队"] = {
436997,
},
["休眠的渎神玉"] = {
437034,
},
["传送结局"] = {
437038,
},
["修饰"] = {
437127,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Quest Accept Conversation"] = {
437536,
},
["用StringID标记附近的一个生物"] = {
437548,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 1"] = {
437588,
},
["ZZ调查管道室"] = {
437667,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Pipe Room Conversation"] = {
437672,
},
["守护者取消"] = {
437706,
},
["[DNT] Fire Explosion"] = {
438448,
},
["血之激涌"] = {
438824,
},
["NPC Teleport [DNT]"] = {
438664,
},
["[DNT] Endless Possbility Fixup Flag Account Quest"] = {
439032,
},
["职业 - 死亡骑士 - 召唤 - 血兽"] = {
439193,
},
["Abandon ZZ Vehicle and Return [DNT]"] = {
439402,
},
["召唤驭雷者"] = {
439433,
},
["噬肉残渣"] = {
439569,
},
["与瓦纳西亚交谈"] = {
439805,
},
["11.0第2区域 - 满级 - 第3章 - 任务2 - 进入管道1交通"] = {
440512,
},
["11.0第2区域 - 满级 - 第3章 - 任务2 - 进入管道 - Fpath版"] = {
440535,
},
["[DNT] Drop Loot In Place"] = {
440587,
},
["Pink Elekk Aura Cancel"] = {
440686,
},
["强化信息素"] = {
441015,
},
["腐臭信息素"] = {
441019,
441021,
},
["[DNT]Send Event - Ping Kalecgos and Cindrethresh to Walk"] = {
441102,
},
["<DNT> Start Private Conversation"] = {
441509,
},
["旧忆河爪豺狼人"] = {
449777,
},
["[DNT] Summon Monster"] = {
441650,
441712,
441755,
441998,
441999,
447531,
448083,
},
["11.0第2区域 - 满级 - 第3章任务11 - 失灵魔像互动"] = {
441768,
},
["11.0第2区域 - 满级 - 第3章任务11 - G1 - 最后波次就绪"] = {
441797,
},
["11.0第2区域 - 满级 - 第3章任务11 - G2 - 最后波次就绪"] = {
441828,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 Ping to ZZ Interact"] = {
441831,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 Ping to ZZ Interact"] = {
441832,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 Ping to ZZ Interact"] = {
441834,
},
["11.0第2区域 - 满级 - 第3章任务11 - G3 - 最后波次就绪"] = {
441836,
},
["11.0第2区域 - 满级 - 第3章任务11 - G4 - 最后波次就绪"] = {
441837,
},
["<DNT> Placeholder Text"] = {
442137,
},
["<DNT> Placeholder text"] = {
442160,
},
["附近随机出口"] = {
442361,
},
["阴织囚笼"] = {
442457,
},
["11.0第2区域 - 满级 - 巅峰 - 个人 - 唤醒作战魔像"] = {
442937,
},
["标志任务测试"] = {
443474,
},
["[DNT] Kill Credit Sheep"] = {
443822,
},
["虚空导能器"] = {
451802,
},
["Teleport to Hillside [DNT]"] = {
444006,
},
["Stay a While [DNT]"] = {
1235106,
1240473,
1252763,
},
["<DNT> Start Conversation"] = {
1226931,
},
["[DND]Kill Credit"] = {
445022,
},
["[DNT] Blood Shader"] = {
445499,
},
["[DNT] Despawn Summons"] = {
1263413,
},
["[DNT] Clear Auras"] = {
1251808,
1284517,
},
["<DNT> Area Trigger"] = {
463669,
},
["[DNT] Shine On"] = {
445859,
},
["离开暗影球"] = {
446626,
},
["[DNT]爆竹拉响视觉效果"] = {
446795,
},
["<DNT> Test"] = {
447052,
},
["[DNT] Kill Credit Scanner 1"] = {
447449,
},
["[DNT] Kill Credit Scanner 2"] = {
447450,
},
["[DNT] Kill Credit Scanner 3 Containment Break"] = {
447451,
},
["[DNT] Activate Scanner"] = {
447518,
},
["[DNT] Deactivate Scanner"] = {
447536,
},
["胖乎乎的钳蟹"] = {
447969,
},
["通往安德麦的传送门"] = {
474404,
},
["可怕的怪物"] = {
448382,
},
["Teleport to Starting Loc [DNT]"] = {
448423,
1248296,
},
["11.0 Z2 - Max Level - Q8 - PING - Zee-Zee Stationary - Quest Accept Conversation"] = {
448486,
},
["GUR Port (DNT)"] = {
448802,
448806,
},
["[DNT] Ping Haranir"] = {
448951,
},
["土灵所有物拾取"] = {
449150,
},
["达格兰 - 前往影脉 - 任务接受"] = {
449241,
},
["[DNT] Spy Trail"] = {
449408,
},
["蓄势待发"] = {
449538,
},
["[DNT] 11.0 Z1 - Guarding Against Quest Cheaters (RPS)"] = {
449688,
},
["驭雷栖巢"] = {
473232,
},
["火成岩"] = {
450741,
450742,
450744,
},
["[DNT] Grant Kill Credit"] = {
457355,
},
["礼物骚动"] = {
452188,
},
["黑暗巨兽"] = {
451417,
},
["已购买邃渊协盟的精良地下堡钥匙"] = {
451846,
},
["ZZ重启能量站"] = {
452088,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 2"] = {
452089,
},
["[DNT] Activate Console"] = {
452426,
},
["[DNT] Deactivate Console"] = {
452427,
},
["[DNT]Dead Red Dragon"] = {
452549,
},
["Water Pulse Trap (DNT)"] = {
452672,
},
["[DNT]Dead Red Dragon Center"] = {
452751,
},
["Call Down Beam Visual"] = {
453033,
},
["Awful [DNT]"] = {
453378,
},
["Poor [DNT]"] = {
453380,
},
["Ok [DNT]"] = {
453382,
},
["Good [DNT]"] = {
453383,
},
["根除者的标记"] = {
454673,
454677,
},
["光耀和弦"] = {
454043,
},
["[DNT] Lava Pit Visual"] = {
454284,
},
["斯卡丁狂潮 - 跳跃冲锋撞击地面"] = {
454678,
},
["Can See Lynx Treasure [DNT]"] = {
454713,
},
["Cat on a Walk [DNT]"] = {
454717,
},
["[DNT] Kill Credit Scanner 3"] = {
454800,
},
["乘坐丝线"] = {
455092,
},
["[DNT] Collect Page"] = {
455151,
},
["[DNT] Kill Credit Golf Ball"] = {
455208,
},
["[DNT] Bunny Ping"] = {
455235,
},
["[DNT] Deepsflayer Patrol Ping Spell"] = {
455592,
},
["[DNT] Clear Quest - Go Take Candle!"] = {
455880,
},
["[DNT] Collect Fragment"] = {
457197,
},
["[DNT] Unseeming Enemy Active Aura"] = {
457261,
},
["[DNT] Nizrek Trail"] = {
457523,
},
["喷吐水球"] = {
457565,
},
["11.0 Z1 - Max Level - Spell - TEST (RPS)"] = {
458495,
},
["Egg Swell (DNT)"] = {
458906,
},
["离开盒子"] = {
459063,
},
["[DNT] Dome Visuals"] = {
459226,
},
["[DNT] Ritual Summoning VFX"] = {
459298,
},
["[DNT] Lich Spawn Visuals"] = {
459301,
},
["停止攀爬"] = {
459357,
},
["Cosmetic - Slime Trash"] = {
459645,
},
["(DNT) Credit for Map Choice"] = {
459967,
},
["Crafting Order - Kill Credit"] = {
460118,
},
["[DNT] Activate Dummy Scanner"] = {
460318,
},
["[DNT] Deactivate Dummy Scanner"] = {
460319,
},
["Teleport to Station [DNT]"] = {
460650,
},
["Teleport to Undermine [DNT]"] = {
461277,
},
["Create Pamphlet [DNT]"] = {
461445,
},
["阅读宣传册"] = {
461448,
},
["传承火花"] = {
462005,
},
["霜裂箭矢"] = {
462006,
},
["[DNT][DNT] Remove Mail Aura"] = {
462013,
},
["倒刺箭矢"] = {
462017,
},
["渗流"] = {
462327,
462332,
468485,
},
["[DNT] Thoughtful Pursuits - Give Crystal Ocular Lenses"] = {
462420,
},
["[DNT] Thoughtful Pursuits - Give Thought Calculating Apparatus"] = {
462446,
},
["[DNT] Thoughtful Pursuits - Give Downy Helmet Liner"] = {
462448,
},
["小芯"] = {
462733,
},
["Inside Bay - Teleport to Pipe 1 [DNT]"] = {
463239,
},
["[DNT] Collect Projection"] = {
463292,
},
["[DNT] Grant Talent"] = {
463326,
},
["岩石苏生器"] = {
463623,
463947,
1216896,
},
["幻象界限"] = {
463508,
},
["破碎时光"] = {
464041,
},
["精品中的精品完成法术"] = {
464045,
},
["[DNT][DNT] Rep with Meerah"] = {
464069,
},
["[DNT][DNT] Reset Rep with Meerah"] = {
464077,
},
["[DNT] Floating Projections Jumpad Visuals"] = {
464167,
},
["[DNT] Stay Awhile"] = {
1286646,
},
["电磁分拣"] = {
464589,
465453,
},
["继续"] = {
1285473,
},
["[DNT] Burning Oil"] = {
464977,
},
["设置数据"] = {
465259,
465260,
469068,
472943,
474254,
1219674,
1220451,
1220452,
1220453,
1225241,
1226447,
},
["心能真空吸取器"] = {
465336,
1221227,
1249897,
1249905,
},
["[DNT]Ping Alveria to Fight"] = {
466645,
},
["为战栗窟捐献"] = {
465565,
},
["为排水道捐献"] = {
465572,
},
["为漫水之巢捐献"] = {
465574,
},
["[DNT][DNT] Rep with Flynn"] = {
465673,
},
["召唤悲惨的土狼"] = {
465711,
},
["召唤食腐鸟"] = {
465712,
},
["Dummy plant attack"] = {
465852,
},
["name :D"] = {
466082,
},
["[DNT] Lightning Floor Visuals"] = {
466120,
1225007,
},
["接手"] = {
466433,
},
["[ph] Detonate Bomb"] = {
466497,
},
["[DNT]Cancel Faerin Summon After Fight"] = {
466705,
},
["上古之神"] = {
466712,
467277,
467284,
472348,
1237902,
},
["[DNT] Push Loot: Decoded Notes"] = {
467039,
},
["试验性出行包"] = {
467295,
},
["N.U.K.U.L.A.R.目标标定器"] = {
467516,
471518,
},
["[DNT] Tracking Quest: Learn where to go"] = {
468126,
},
["[DNT] Tracking Quest: Learn Cooktholomew's Real Name"] = {
468127,
},
["[DNT] Push Loot: Case Notes for Pirate Gastronomy"] = {
468130,
},
["准备爆炸"] = {
468549,
},
["Balloon Burst (DNT)"] = {
468718,
1213237,
1213262,
1213264,
1213265,
1213266,
1213267,
1213293,
1213294,
1213295,
1213296,
},
["[DNT] Push Loot: Lost & Found Chest"] = {
468742,
},
["[DNT] Abandoned Quest: Lost & Found"] = {
468937,
},
["[DNT] Remove Item: Well-Worn Journal"] = {
468992,
},
["[DNT] Remove Item: Jade Amulet"] = {
469007,
},
["[DNT] Remove Item: Potion Bottle"] = {
469013,
},
["[DNT] Remove Item: Mechanical Mouse"] = {
469018,
},
["[DNT] Remove Item: Ivory Locket"] = {
469019,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Kelsey"] = {
469419,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Mrs.G"] = {
469423,
},
["劲爆过头……"] = {
469662,
},
["[DNT] Blood Stain Visual"] = {
469826,
},
["Give Lime [DNT]"] = {
469973,
},
["跳蚤浴液"] = {
470238,
},
["狂飙！"] = {
470253,
},
["加里维克斯"] = {
1223277,
1223363,
1223393,
1223406,
1223408,
1225712,
1225720,
1225721,
1225722,
1229312,
},
["地精机械核心"] = {
470674,
},
["<DNT> Knockback"] = {
470751,
},
["无人机消失"] = {
471410,
},
["标记驱散"] = {
471499,
},
["[DNT] Ambush Jump"] = {
471540,
},
["萨拉塔斯的凝视"] = {
471606,
471635,
471641,
472453,
472463,
472471,
472472,
472492,
472493,
},
["天界弹幕"] = {
472881,
1214831,
},
["[DNT] Biker Weapons Destroyed Kill Credit"] = {
471639,
},
["模组尺寸95-105%"] = {
471891,
},
["[DNT] Ping Bargus"] = {
472690,
},
["[DNT][DNT] Desolace Credit Check"] = {
472205,
},
["[DNT] Geological Report"] = {
473301,
},
["[DNT] Technician Report"] = {
473305,
},
["[DNT] Botanical Report"] = {
473306,
},
["信息素扩散器"] = {
473352,
474033,
},
["通往西部荒野的传送门"] = {
473366,
},
["地雷场"] = {
473415,
},
["打开控制台 - AI施法"] = {
473749,
},
["动用武力 - AI施法"] = {
473783,
},
["放置虚空防御矩阵"] = {
473917,
},
["[DNT]Void Wall"] = {
474358,
},
["[DNT] Knockup Hole Cosmetics"] = {
474409,
},
["[DNT] zzVO - Test"] = {
474445,
},
["独行伙伴"] = {
474747,
474751,
},
["[DNT] Ping Nearby"] = {
1214074,
1223228,
1237126,
},
["[DNT] Conveyor Area Trigger Visual"] = {
1213468,
1213472,
1213475,
},
["灵魂存在"] = {
1213779,
1213780,
1250990,
1265128,
},
["封冻"] = {
1214015,
},
["Learn Warband Scene Test"] = {
1214228,
},
["Arthas Transform [DNT]"] = {
1214456,
},
["机械核心增幅器"] = {
1216035,
1216036,
},
["Push Test (DNT)"] = {
1215069,
},
["RTC - Cancel All Player Actions (DNT)"] = {
1215070,
},
["止渴的苔绒羱"] = {
1215759,
},
["超级磁吸"] = {
1216504,
},
["[DNT] Party Zone Visual - White"] = {
1216715,
},
["[DNT] Oil Canister Soak Visual"] = {
1216736,
},
["[DNT] Party Zone Visual - Rainbow"] = {
1216766,
},
["虚空脉冲星"] = {
1216821,
},
["伊崔格的记忆"] = {
1217534,
},
["驱逐领域"] = {
1224082,
},
["[DNT] Ballista Missiles"] = {
1218602,
},
["绿洲宣传员"] = {
1219196,
},
["Q4 Complete [DNT]"] = {
1219259,
},
["Pompous Mage Add Name Override Refresh [DNT]"] = {
1219335,
},
["VFX"] = {
1219495,
},
["鸣笛"] = {
1219600,
1219601,
1219602,
1219603,
1219604,
},
["Enter Phase Diving"] = {
1219692,
},
["Exit Phase Diving"] = {
1219701,
1233909,
},
["11.2.7 - Horde Housing District - Test Endeavor - Reset Gather Quest - (JKM)"] = {
1220374,
},
["协议：净化"] = {
1224420,
},
["[DNT] Eject Landro"] = {
1221737,
},
["Ping Aggro (DNT)"] = {
1221229,
1238237,
1244207,
1246620,
1249283,
1249320,
1270884,
1286466,
},
["Ping Fans (DNT)"] = {
1221346,
},
["Ping Fans Start (DNT)"] = {
1221349,
},
["Onboarding Training Spell Grants Kill Credit (DAS)"] = {
1221682,
},
["Onboarding Training Spell Starts Convo (DAS)"] = {
1221723,
},
["Onboarding Training Spell Starts Convo and Kill Credit (DAS)"] = {
1222790,
},
["狂乱挥斩"] = {
1311850,
},
["RTC Complete [DNT]"] = {
1223142,
1224207,
1235137,
},
["Teleport to Eagle Temple [DNT]"] = {
1223836,
},
["Inside Cave [DNT]"] = {
1223864,
},
["[DNT] Lightning Torrent Precast Area Trigger Visual"] = {
1224439,
},
["跳虫攻击"] = {
1224656,
1224665,
},
["呼吸表"] = {
1224700,
1271613,
1271614,
1271615,
1289396,
},
["选择区域"] = {
1225400,
},
["相位迁跃"] = {
1232328,
1247601,
},
["Cancel Scene 01 (DNT)"] = {
1225422,
},
["Cancel Guardian (DNT)"] = {
1225432,
1225609,
1294104,
},
["Abandon Q08 (DNT)"] = {
1225433,
},
["幻象行走"] = {
1280882,
},
["深渊钓客"] = {
1225598,
},
["[DNT] Kid Reading Map"] = {
1225959,
},
["泰坦视界"] = {
1226323,
1226328,
1226338,
},
["传送门崩塌"] = {
1226741,
},
["[DNT] Q02ab Turn In Event"] = {
1227027,
},
["蕾欧娜信号 - 拉蒙塔被击败"] = {
1227575,
},
["模型比例200-300%"] = {
1227630,
},
["Cancel combat target (DNT)"] = {
1227646,
},
["抽打目标追踪者"] = {
1227698,
},
["撕下"] = {
1227756,
},
["Prey Hunt Meter - Periodic Aura [DNT]"] = {
1227769,
1230202,
1231637,
},
["彼岸的侵袭"] = {
1227786,
},
["无挑战"] = {
1227787,
},
["仪式溢能"] = {
1227951,
1227952,
1227953,
},
["无拘"] = {
1227956,
},
["Prey Hunt Meter - Proc Trigger [DNT]"] = {
1228514,
1230259,
1231643,
},
["棱光聚焦之虹"] = {
1252411,
},
["Event send if Condition Met and Cancel Timepiece Aura [DNT]"] = {
1230591,
},
["空无炸弹 - 覆盖"] = {
1230622,
},
["模组尺寸105-130%"] = {
1231038,
},
["无拘能量"] = {
1231043,
},
["Enemy Aura Test"] = {
1231089,
},
["Ping the Void Elf for Credit and Clone Scene"] = {
1232319,
},
["卡尔欣"] = {
1232635,
},
["指示阿拉托尔支援虚空精灵"] = {
1232531,
},
["取回被窃取的科技"] = {
1232984,
},
["牢固信息保全容器"] = {
1233261,
},
["Test Spell (BJS)"] = {
1233420,
},
["木料处理"] = {
1233580,
},
["交易咔啡果"] = {
1233612,
},
["Wind Visual"] = {
1233875,
},
["诱导宠物覆盖"] = {
1234072,
},
["[DNT] Cosmetic Plant"] = {
1234218,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Spell Visual (Hufton)"] = {
1234296,
},
["Cancel Scene 02 (DNT)"] = {
1234829,
},
["Cancel Scene 03 (DNT)"] = {
1234838,
},
["[DNT] End Run"] = {
1315703,
},
["资源巧用"] = {
1235067,
},
["Complete Q08 (DNT)"] = {
1235051,
},
["海军"] = {
1235081,
},
["Cancel All Scenario Auras [DNT]"] = {
1235285,
},
["[DNT] Ccsmetic Fire"] = {
1235695,
},
["以太晶塔"] = {
1235778,
1235835,
},
["部署防御"] = {
1236096,
1236113,
1236114,
1236117,
},
["Tracking Quest (DNT)"] = {
1236533,
},
["过度繁茂"] = {
1237200,
},
["[DNT] Phased Souls"] = {
1237927,
},
["Captured Cultist (DNT)"] = {
1239163,
},
["学习玩具：萨拉塔斯，黑暗帝国之刃的回响"] = {
1239110,
},
["色彩喷发"] = {
1239387,
},
["[DNT] In Plot"] = {
1239847,
},
["Ping Paladin (DNT)"] = {
1240039,
},
["[DNT] Is in OC Delve"] = {
1240093,
},
["以太护板"] = {
1241382,
},
["烁光界门传送"] = {
1241112,
},
["[DNT] Modify Gravity"] = {
1241422,
},
["11.2 - Renown - Renown UI Unlock"] = {
1241660,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Interact (Hufton)"] = {
1242183,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Part 3 Interact (Hufton)"] = {
1242369,
},
["12.0 Delves - DevouringHost01 - V01 - Barricade: Part 3 Interact (Hufton)"] = {
1242370,
},
["Ping Abandon (DNT)"] = {
1242417,
},
["指示阿拉托尔从任务返回"] = {
1242544,
},
["[DNT] Reuse Me"] = {
1242624,
},
["祝福：凯旋驮包兽"] = {
1273359,
},
["祝福：狩猎驮包兽"] = {
1273360,
},
["祝福：烈火驮包兽"] = {
1273361,
},
["祝福：战争驮包兽"] = {
1273362,
},
["相位传送"] = {
1243437,
1243438,
1243439,
1243441,
1243442,
1243444,
1243445,
1250106,
},
["路障"] = {
1243715,
},
["[DNT] AICast - Phase-Port"] = {
1243878,
1243884,
1243886,
1243888,
1243889,
1243891,
1243895,
1243896,
},
["Kristy Test"] = {
1244185,
},
["Pipe Test Repro"] = {
1244375,
},
["[DNT] Luke Test AT Create"] = {
1244968,
},
["[DNT] Ping Blooming Corpse"] = {
1245133,
},
["临时拼凑的奥术装置"] = {
1245134,
1283899,
1284488,
},
["Pipe Test Repro Copy 1"] = {
1245401,
},
["Pipe Test Repro Copy 2"] = {
1245403,
},
["[DNT] K'aresh Fox Noise"] = {
1245435,
},
["[DNT]净化玛尔加尼斯对话触发 - 对话"] = {
1245533,
},
["[DNT]净化玛尔加尼斯对话触发"] = {
1245534,
},
["痛苦精粹"] = {
1252451,
},
["将动作设为机械侏儒访客"] = {
1246311,
},
["Dream Burst - Periodic [DNT]"] = {
1246650,
},
["鬼花茶"] = {
1246776,
},
["痛苦之箭"] = {
1247197,
},
["受到自然的保护。"] = {
1247255,
},
["焕新羁绊之鼓"] = {
1247625,
1247626,
1247627,
1247628,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Uninteractable Script (Hufton)"] = {
1247906,
},
["[DNT] Cancel Trail 01"] = {
1248110,
},
["[DNT] Cancel Trail 02"] = {
1248202,
},
["[DNT] Cancel Trail 03"] = {
1248203,
},
["[DNT] Cancel Trail 04"] = {
1248204,
},
["[DNT] Waves On"] = {
1301745,
},
["[DNT] Cosmetic AreaTrigger"] = {
1249598,
},
["Valeera Test Add Rep"] = {
1249855,
},
["Teleport to Docks Start[DNT]"] = {
1249976,
1290057,
},
["充满电鳗"] = {
1250406,
},
["[DNT] Release Eel Missile"] = {
1250496,
},
["[DNT] Summon Cosmetic Eel"] = {
1250497,
},
["Ping Repeat Path (DNT)"] = {
1250649,
},
["享用点心"] = {
1250723,
},
["货币"] = {
1251296,
1251591,
1254073,
},
["Cancel {DNT}"] = {
1251117,
},
["虚空传送"] = {
1255858,
},
["防御样本"] = {
1251344,
},
["鲁斯苏拉的幻象"] = {
1251679,
},
["虚空石护盾阵列"] = {
1252022,
},
["解散宝典"] = {
1252088,
},
["Ping RP (DNT)"] = {
1252113,
1269293,
1269295,
1269299,
1271670,
},
["生物吸尘器"] = {
1252799,
},
["雪莉的欢笑玫瑰"] = {
1253300,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Circle Visual"] = {
1254047,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide - Circle Visual"] = {
1254049,
},
["奇点坍缩"] = {
1254159,
},
["咔啡果拾取"] = {
1254962,
},
["火焰投影"] = {
1255547,
},
["[DNT] Player Count Threshold 01 - Cancel"] = {
1256072,
},
["[DNT] Player Count Threshold 02 - Cancel"] = {
1256073,
},
["[DNT] Player Count Threshold 03 - Cancel"] = {
1256074,
},
["[DNT] Player Count Threshold 04 - Cancel"] = {
1256075,
},
["[DNT] Player Count Threshold 05 - Cancel"] = {
1256076,
},
["[DNT] Harbinger Conversation"] = {
1256250,
},
["[DNT] Harbinger Cover"] = {
1256251,
},
["[DNT]  About the Radiant Song Conversation"] = {
1256264,
},
["虚无之潮"] = {
1256629,
},
["[DNT] Arrival in Dornegal/Coreway Conversation"] = {
1256332,
},
["[DNT]  Post echoes of compassion/Pre-Rookery Conversation"] = {
1256343,
},
["[DNT] Post Rookery Nerubian attack conversation"] = {
1256347,
},
["[DNT] To Taelloch"] = {
1256361,
},
["[DNT] Next Move/Find the Foreman"] = {
1256362,
},
["[DNT] Highspeakers Secret/Into the Machine"] = {
1256363,
},
["[DNT] Ringing Deeps Ending"] = {
1256516,
},
["[DNT] To Mereldar"] = {
1256529,
},
["[DNT] Pre Rise of the Reckoning"] = {
1256532,
},
["[DNT] to the Weaver's lair conversation"] = {
1256536,
},
["[DNT] back to Dornegal conversation"] = {
1256541,
},
["[DNT] Ansurek 2.5d"] = {
1256659,
},
["[DNT] Ansurek Story mode conversation"] = {
1256675,
},
["[DNT] Pre Boardroom Cinematic"] = {
1256719,
},
["[DNT] Post Boardroom Cinematic"] = {
1256720,
},
["[DNT] To K'aresh Conversation"] = {
1256724,
},
["[DNT] To Reshii Ribbons Conversation"] = {
1256728,
},
["DNT - Kill Credit"] = {
1256731,
},
["[DNT] More Reshii Ribbons Conversation"] = {
1256733,
},
["[DNT] Manipulated Wastelander Conversation"] = {
1256745,
},
["[DNT] Like a Knife Through Aether Conversation"] = {
1256756,
},
["Template - Trinket - Use"] = {
1256791,
},
["艾林莎兰的赠礼"] = {
1256801,
},
["幸运符拾取"] = {
1257162,
},
["[DNT] Summon Drust Native Female"] = {
1257205,
},
["[DNT] Summon Drust Realm Monster"] = {
1257174,
1257201,
},
["[DNT] Pre Dawntower Conversation"] = {
1257594,
},
["[DNT] Post Rise of the Reckoning"] = {
1257645,
},
["[DNT] Post Into a Skittering City conversation"] = {
1257659,
},
["Housing Teleport (DNT)"] = {
1263365,
},
["幸运符奖励"] = {
1258346,
},
["[DNT] Teleport to Seeker Waiting Room"] = {
1260595,
},
["[DNT] Teleport to Tower Entrance"] = {
1260600,
},
["[DNT] Teleport to Hider Start"] = {
1260621,
},
["执事者的饰物"] = {
1260809,
1260815,
},
["蕾欧娜信号 - 瑞文诺尔已被击败"] = {
1261722,
},
["[DNT] Death of Hakkar Convo Trigger - Conversation"] = {
1261819,
},
["[DNT] Death of Hakkar Convo Trigger"] = {
1261820,
},
["[DNT] End Convo Trigger - Conversation"] = {
1261855,
},
["[DNT] Q05 End Convo Trigger"] = {
1261856,
},
["Kaiju Egg Visual"] = {
1261924,
},
["[DNT] WQ 12 - Completion"] = {
1261977,
},
["[DNT] Ping End Leona"] = {
1262027,
},
["将血色花瓣加入混合物"] = {
1262104,
},
["Decorating Mode (DNT)"] = {
1263381,
},
["柔光之种"] = {
1263648,
},
["神秘霓彩"] = {
1263918,
},
["Cosmetic - Unicorn Bunny"] = {
1264081,
},
["纳洛拉克的援助"] = {
1264172,
1266573,
1266574,
},
["Vehicle Touchdown [DNT]"] = {
1264313,
},
["提供声望"] = {
1264371,
},
["[DNT] Chest Looted Event"] = {
1264814,
},
["洞窟毁灭"] = {
1265978,
},
["12.0 Devourer - LLS - Q06 - Leona Returns Conversation + Scene"] = {
1266259,
},
["Skybridge Air Defense (DNT)"] = {
1266276,
1266277,
},
["传送自隐匿与捕获训练塔"] = {
1266422,
},
["传送至隐匿与捕获训练塔"] = {
1266429,
},
["[DNT] Summon Sparring Partner"] = {
1266588,
},
["[DNT] Clear Hole 1"] = {
1266567,
},
["[DNT] Ping Past Amani"] = {
1266569,
},
["[DNT] Clear Hole 2"] = {
1266575,
},
["[DNT] Clear Hole 3"] = {
1266576,
},
["埃基尔松的援助"] = {
1266613,
},
["加亚莱的援助"] = {
1266615,
},
["[DNT] Ping Child"] = {
1266639,
},
["太阳井之卵"] = {
1266795,
},
["加亚莱的呼吸"] = {
1269342,
1273039,
1275803,
1306269,
},
["[DNT] Teleporting"] = {
1267156,
},
["爆裂视觉光环"] = {
1268951,
},
["[DNT] Ping Big Mon"] = {
1268991,
},
["[DNT] Vulpera Squad Spawner Spell"] = {
1269075,
},
["[DNT] Double Charge Generic"] = {
1269114,
},
["[DNT] Aelric Puppetshow conversation"] = {
1269941,
},
["[DNT] Ping Combat Leona"] = {
1271238,
},
["星辰漩涡"] = {
1272603,
},
["虚影风暴军粮"] = {
1272997,
},
["终局必需品"] = {
1272998,
},
["Mod Scale 90-110% + Illusion Cosmetic"] = {
1273079,
},
["阿塔阿曼传家宝：箭袋"] = {
1273365,
},
["拾起熏香"] = {
1276079,
},
["凯旋爆发"] = {
1276175,
},
["伏击爆发"] = {
1276176,
},
["狂暴爆发"] = {
1276180,
},
["12.0 [DNT] OLD (JKP)"] = {
1276290,
},
["[DNT] Anu'shalla, Shadow's Guidance Unlocked"] = {
1276806,
},
["烈毒余波"] = {
1277665,
1277666,
},
["林多尔米的指引"] = {
1284818,
},
["(DNT) Post Arcantina TLS Event"] = {
1278760,
},
["奥术溶解"] = {
1278930,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Interact Spell"] = {
1279112,
},
["[DNT] Voidling Shader"] = {
1279439,
},
["[DNT] 12.0 Prey First Four Hunts Bonus Anguish"] = {
1279779,
},
["花朵火花"] = {
1280273,
},
["[DNT] Build Hex Brazier"] = {
1280303,
},
["[DNT] On Complete"] = {
1280920,
},
["[DNT] Ping Ambush"] = {
1281122,
},
["传送到主宰者之座"] = {
1281818,
1281819,
},
["Housing - Area Trigger Visuals - Medium Plot"] = {
1282351,
},
["暗影蛇泉"] = {
1283829,
},
["燃烧蛇泉"] = {
1283830,
},
["流血蛇泉"] = {
1283831,
},
["[DNT] Collected one lost animal"] = {
1285004,
},
["[DNT] Remove collected one lost animal aura"] = {
1285009,
},
["已检查"] = {
1285677,
},
["Play movie [DNT]"] = {
1286104,
1286122,
1286160,
1298000,
},
["Generator - Aqir Larva - Mature Action Set"] = {
1286245,
},
["[DNT] Ping Memory Amani"] = {
1286666,
},
["取消传送至安全地点"] = {
1287093,
},
["[DNT] Ping Amani at Battle Start"] = {
1287169,
},
["Teleport Normal (DNT)"] = {
1287348,
1287349,
},
["Teleport Far Away (DNT)"] = {
1287352,
},
["随机名称"] = {
1287698,
},
["住宅区商贩"] = {
1287729,
1287783,
},
["孪蛇"] = {
1288046,
},
["[DNT] Diver - Fresh Start"] = {
1288215,
1288216,
1288220,
},
["[DNT] Cast spells"] = {
1288516,
1289567,
1289571,
1289578,
},
["[DNT]烈焰营火"] = {
1289219,
},
["烈毒屏障"] = {
1289294,
},
["Locate Prey Cancel [DNT]"] = {
1289418,
1329160,
},
["[DNT] Aol'ggin to Tekkan - After Wave"] = {
1289525,
},
["捕魂者"] = {
1290327,
1290627,
1290630,
},
["[DNT] Area Visuals"] = {
1290391,
1290461,
1290465,
},
["[DNT] Void Creature Portal Pointer"] = {
1290781,
},
["穿刺冰霜"] = {
1297952,
},
["巨力重击"] = {
1311871,
},
["弹帽蘑菇群"] = {
1297800,
},
["[DNT] PushLoot + Cancel Participation Aura"] = {
1292676,
1299108,
},
["[DNT] Summon Canoe"] = {
1294113,
},
["[DNT] Item Create"] = {
1294042,
},
["DNT 12.0.5 Event - Prop Hunt - Seeking - Ability - 2 - Dispel Magic - NEW TEST Impact"] = {
1294521,
},
["[DNT] Ping Target"] = {
1294956,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Impact"] = {
1297113,
},
["Cate Test Damage"] = {
1297214,
},
["[DNT] Cancel Override - Infuse With Void (JTL)"] = {
1297593,
},
["钝顿的异形"] = {
1297821,
},
["Play Conversation then launch scenario [DNT]"] = {
1298002,
},
["Seamless Test (DNT)"] = {
1299126,
1299131,
},
["[DNT] Ritual Barrier Visual"] = {
1299263,
},
["[DNT] Lost Arvillo Event"] = {
1300133,
},
["充能唾液"] = {
1300400,
},
["猩红收割"] = {
1301139,
1301140,
},
["酒馆推销员"] = {
1301172,
},
["腐蚀法典"] = {
1301269,
},
["[DNT] Corruption Aura"] = {
1301553,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 1. Area Trigger Create"] = {
1301819,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 1. Area Trigger Create"] = {
1301822,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 1. Area Trigger Create"] = {
1301826,
},
["毒液戒断"] = {
1302078,
},
["[DNT] Generic - Cosmic - Void Cosmic Shield"] = {
1303073,
1303074,
},
["[DNT] Test Transfer 02"] = {
1303464,
},
["[DNT] Test Transfer 03"] = {
1303465,
},
["[DNT] Void Cosmic Shield"] = {
1303888,
},
["Leave Vehicle - Teleport - Cancel Aura [DNT]"] = {
1304728,
1318543,
},
["套装：烈毒好战者的布甲"] = {
1305268,
},
["套装：烈毒好战者的皮甲"] = {
1305269,
},
["套装：烈毒好战者的锁甲"] = {
1305270,
},
["套装：烈毒好战者的板甲"] = {
1305271,
},
["征收血税"] = {
1306727,
},
["缩放范围调节"] = {
1306263,
},
["纳吉库拉的护身符"] = {
1306656,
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
["焕生寒意"] = {
1308624,
},
["巨化术 - 300%"] = {
1308642,
},
["12.1.5 - Aqir Invasions - Set Player Data Element Character - Final Boss Kill"] = {
1309365,
},
["取消场景"] = {
1310351,
},
["[DNT] Cancel Jeytha Aura"] = {
1310537,
1310538,
1310539,
1310540,
1310541,
1310542,
},
["侧翼突进"] = {
1311848,
1311849,
},
["[DNT] Shared Entrance Tooltip - Normal"] = {
1315274,
},
["[DNT] Kindo Fanfare"] = {
1315424,
},
["[DNT] Periodic Eye Spawn"] = {
1315762,
},
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316300,
},
["[DNT] Clear Interact Blocker"] = {
1316320,
},
["[DNT] 12.1.5 Labyrinth - (1) Door - Final Boss Room - Chamber Counter - Visual - 1)"] = {
1316867,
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
["[DNT] Shared Entrance Tooltip - Veteran"] = {
1320663,
1320664,
1320665,
},
["[DNT] 12.1.5 Labyrinth - Door - Area Trigger - Dummy - ZGS"] = {
1322161,
},
["12.1.5 Kithix - Campaign - Epilogue - Lor'themar Zul'jarra Convo (AS)"] = {
1301309,
},
["12.1.5 Kithix - Campaign - Epilogue - What the World Sees - Turn In (AS)"] = {
1302513,
},
["[DNT] Golly Chest Ride Vehicle"] = {
1315365,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
