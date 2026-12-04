local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["[DNT] Soridormi Skip Fx"] = {
1279709,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Spawn Spell"] = {
1279712,
},
["12.1 Delves - All - Fungal Pharmacon: Spawn Spell"] = {
1279713,
},
["成为虚影风暴炮台的目标"] = {
1279714,
1279716,
},
["格罗夫关于祖尔加的发言"] = {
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
["托卡关于失踪者的发言"] = {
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
["远行者斥候的急信"] = {
1279788,
},
["Cosmetic - TRIBUTE - Jeff Liu - Fel Channel [DNT]"] = {
1279794,
},
["钩索降落伞"] = {
1279801,
},
["引导：绞袭"] = {
1279803,
},
["Necro Explosion - Destroyed [DNT]"] = {
1279804,
},
["玛拉科尔的发言"] = {
1279814,
},
["[DNT]Player Check"] = {
1279817,
},
["[DNT]Player Check Ping"] = {
1279818,
},
["取消障碍光环"] = {
1279821,
},
["[DNT] emote proc aura"] = {
1279913,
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
["先祖激励"] = {
1279935,
},
["通往暗矛冲刺赛的传送门"] = {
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
["取回魔网聚焦器以激活"] = {
1279951,
},
["软骨抽取"] = {
1279953,
1287683,
},
["[DNT] Create Cure"] = {
1279962,
},
["[DNT] Z4 Scouting Map Breadcrumb Complete"] = {
1279963,
},
["深渊的宝藏"] = {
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
["背叛导师"] = {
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
["暗矛冲刺者"] = {
1280078,
1280079,
},
["磁静电充能"] = {
1280095,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell"] = {
1280097,
},
["赐福"] = {
1280098,
},
["集结部队"] = {
1280103,
},
["庞大碎片"] = {
1280125,
},
["[DNT] Fixate on Pit"] = {
1280108,
1280111,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Stuns - Your Personal"] = {
1280110,
},
["仅限头部"] = {
1280114,
},
["[DNT] Talking Head: Scenario C2 S3"] = {
1280123,
},
["彩虹尾迹"] = {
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
["奥菲的烈焰魔宠"] = {
1280143,
},
["召唤奥菲的烈焰魔宠"] = {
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
["软骨抽取（面具版）"] = {
1280153,
},
["标记奥菲面具"] = {
1280154,
},
["Ofi Mask Goes HAM [DNT]"] = {
1280156,
},
["[DNT] Cancel SAW In Progress Aura"] = {
1280157,
},
["12.0.5 Prop Hunt - Reward Chest - Base"] = {
1280164,
},
["满目征兆"] = {
1280165,
},
["彩虹翻滚"] = {
1280170,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large"] = {
1280171,
},
["沙蚀"] = {
1280187,
},
["恶性爆发"] = {
1280199,
},
["抓住她……"] = {
1280190,
},
["祖尔加 - 过场动画后"] = {
1280200,
},
["[Test ] Death Visual"] = {
1280204,
},
["轻跃恩赐"] = {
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
["开始滑行"] = {
1280280,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Periodic > Missile > Summon"] = {
1280283,
},
["[DNT] Magnostatic Charge Share (current target - 5 stacks)"] = {
1280284,
},
["阿曼尼部族名望"] = {
1280327,
},
["哈籁提名望"] = {
1280328,
},
["奇点特勤名望"] = {
1280329,
},
["[DNT] Take Incense"] = {
1280334,
},
["通往诺莫瑞根马拉松的传送门"] = {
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
["黎明粉碎"] = {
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
["神经抑制"] = {
1280436,
},
["首领预警 - 关键"] = {
1280439,
},
["首领预警 - 中等"] = {
1280440,
},
["首领预警 - 轻微"] = {
1280441,
},
["[DNT] Charter Complete"] = {
1280446,
},
["诺莫发射器"] = {
1280615,
},
["[DNT] Grant Kill Credit To Self - Turn in Hen"] = {
1280450,
},
["jktest1a"] = {
1280454,
},
["随买随到"] = {
1280462,
},
["巨魔翻滚"] = {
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
["建造！"] = {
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
["走私者的斗篷"] = {
1280541,
},
["银月城特工的披风"] = {
1280542,
},
["斥候的披风"] = {
1280543,
},
["远行者的刺绣罩布"] = {
1280544,
},
["淬血披风"] = {
1280545,
},
["破法者的罩衣"] = {
1280546,
},
["抛光武器"] = {
1280547,
},
["圣光先锋军"] = {
1280554,
},
["卑劣腐茎"] = {
1280560,
},
["临时工事"] = {
1280562,
},
["[DNT] BCT Lines"] = {
1280567,
},
["[DNT] Cosmetic - Anim Kit"] = {
1280589,
},
["棘藤之握"] = {
1280590,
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
["侏儒投影"] = {
1280607,
},
["[DNT] 12.0 - Housing - Endeavors - Available - Steward FX (RPS)"] = {
1280608,
},
["银日协定装束"] = {
1280609,
},
["魔汁传送"] = {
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
["Diver -取消/重置点"] = {
1280630,
},
["即将爆发！"] = {
1280640,
},
["侏儒之力！"] = {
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
["蛇母之怒"] = {
1280852,
1282454,
},
["[DNT] Drowned"] = {
1280867,
},
["绑架施法者"] = {
1280870,
},
["虚空再生"] = {
1280880,
},
["生成烟雾（德鲁伊）"] = {
1280888,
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
["掠食者的豪赌"] = {
1280905,
},
["沉沦盐沫"] = {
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
["蒙蒙细雨"] = {
1280926,
},
["[DNT] Build! Special Action Highlight"] = {
1280927,
},
["滴毒之牙"] = {
1280935,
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
["姿态掌握"] = {
1280961,
},
["收集坚固高塔"] = {
1280962,
},
["收集优雅高塔"] = {
1280964,
},
["收集奢华烟囱"] = {
1280965,
},
["收集钟形烟囱"] = {
1280966,
},
["收集坚固飞翼烟囱"] = {
1280967,
},
["收集皇家烟囱"] = {
1280968,
},
["收集飞翼烟囱"] = {
1280969,
},
["收集圆顶天窗"] = {
1280970,
},
["收集皇家天窗"] = {
1280971,
},
["收集皇家凤凰窗"] = {
1280972,
},
["收集圆顶凤凰窗"] = {
1280973,
},
["收集低调入口"] = {
1280974,
},
["收集宏伟入口"] = {
1280975,
},
["收集优雅入口"] = {
1280976,
},
["收集圆顶屋顶"] = {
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
["收集雕饰"] = {
1280978,
1280989,
1280990,
},
["收集多面屋顶"] = {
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
["收集工匠"] = {
1280980,
1280986,
1280995,
},
["收集拱门"] = {
1280981,
1280987,
1280993,
},
["收集多层屋顶"] = {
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
["收集掐丝窗户"] = {
1280996,
},
["收集花槽窗户"] = {
1280997,
},
["收集飞翼窗户"] = {
1280998,
},
["收集优雅天窗"] = {
1280999,
},
["收集简易高塔"] = {
1281000,
},
["收集多面高塔"] = {
1281001,
},
["收集拱形高塔"] = {
1281002,
},
["收集圆顶凤凰窗 - 梅红"] = {
1281004,
},
["收集皇家凤凰窗 - 梅红"] = {
1281005,
},
["收集圆顶凤凰窗 - 炭黑"] = {
1281006,
},
["收集皇家凤凰窗 - 炭黑"] = {
1281007,
},
["收集圆顶凤凰窗 - 翡翠"] = {
1281008,
},
["收集皇家凤凰窗 - 翡翠"] = {
1281009,
},
["收集圆顶凤凰窗 - 海洋蓝"] = {
1281011,
},
["收集皇家凤凰窗 - 海洋蓝"] = {
1281012,
},
["收集圆顶凤凰窗 - 蓝玉"] = {
1281014,
},
["收集皇家凤凰窗 - 蓝玉"] = {
1281015,
},
["收集皇家天窗 - 梅红"] = {
1281016,
},
["收集皇家天窗 - 炭黑"] = {
1281017,
},
["收集皇家天窗 - 翡翠"] = {
1281018,
},
["收集皇家天窗 - 海洋蓝"] = {
1281019,
},
["收集皇家天窗 - 蓝玉"] = {
1281020,
},
["收集拱形高塔 - 梅红"] = {
1281021,
},
["收集拱形高塔 - 炭黑"] = {
1281022,
},
["收集拱形高塔 - 翡翠"] = {
1281023,
},
["收集拱形高塔 - 海洋蓝"] = {
1281024,
},
["收集拱形高塔 - 蓝玉"] = {
1281025,
},
["收集优雅天窗 - 梅红"] = {
1281027,
},
["收集圆顶天窗 - 梅红"] = {
1281028,
},
["收集优雅天窗 - 炭黑"] = {
1281029,
},
["收集圆顶天窗 - 炭黑"] = {
1281030,
},
["收集优雅天窗 - 翡翠"] = {
1281031,
},
["收集圆顶天窗 - 翡翠"] = {
1281032,
},
["收集优雅天窗 - 海洋蓝"] = {
1281033,
},
["收集圆顶天窗 - 海洋蓝"] = {
1281034,
},
["收集优雅天窗 - 蓝玉"] = {
1281035,
},
["收集圆顶天窗 - 蓝玉"] = {
1281036,
},
["收集简易高塔 - 梅红"] = {
1281038,
},
["收集多面高塔 - 梅红"] = {
1281039,
},
["收集坚固高塔 - 梅红"] = {
1281040,
},
["收集优雅高塔 - 梅红"] = {
1281041,
},
["收集简易高塔 - 炭黑"] = {
1281042,
},
["收集多面高塔 - 炭黑"] = {
1281043,
},
["收集坚固高塔 - 炭黑"] = {
1281044,
},
["收集优雅高塔 - 炭黑"] = {
1281045,
},
["收集简易高塔 - 翡翠"] = {
1281046,
},
["收集多面高塔 - 翡翠"] = {
1281047,
},
["收集坚固高塔 - 翡翠"] = {
1281049,
},
["收集优雅高塔 - 翡翠"] = {
1281050,
},
["收集简易高塔 - 海洋蓝"] = {
1281051,
},
["收集多面高塔 - 海洋蓝"] = {
1281052,
},
["收集坚固高塔 - 海洋蓝"] = {
1281053,
},
["收集优雅高塔 - 海洋蓝"] = {
1281054,
},
["收集简易高塔 - 蓝玉"] = {
1281056,
},
["收集多面高塔 - 蓝玉"] = {
1281057,
},
["收集坚固高塔 - 蓝玉"] = {
1281058,
},
["收集优雅高塔 - 蓝玉"] = {
1281060,
},
["收集优雅入口 - 梅红"] = {
1281112,
},
["收集优雅入口 - 炭黑"] = {
1281113,
},
["收集优雅入口 - 翡翠"] = {
1281114,
},
["收集优雅入口 - 海洋蓝"] = {
1281115,
},
["收集优雅入口 - 蓝玉"] = {
1281116,
},
["收集宏伟入口 - 梅红"] = {
1281117,
},
["收集宏伟入口 - 炭黑"] = {
1281118,
},
["收集宏伟入口 - 翡翠"] = {
1281119,
},
["收集宏伟入口 - 海洋蓝"] = {
1281120,
},
["收集宏伟入口 - 蓝玉"] = {
1281121,
},
["收集石质烟囱 - 豆蔻棕"] = {
1281125,
},
["收集石质烟囱 - 锈色橙"] = {
1281126,
},
["收集石质烟囱 - 海洋蓝"] = {
1281127,
},
["收集石质烟囱 - 芥末黄"] = {
1281128,
},
["收集石质烟囱 - 森林绿"] = {
1281129,
},
["收集废金属入口 - 豆蔻棕"] = {
1281130,
},
["收集废金属入口 - 锈色橙"] = {
1281132,
},
["收集废金属入口 - 海洋蓝"] = {
1281133,
},
["收集废金属入口 - 芥末黄"] = {
1281134,
},
["收集废金属入口 - 森林绿"] = {
1281135,
},
["收集吊桥入口 - 锈色橙"] = {
1281136,
},
["收集吊桥入口 - 豆蔻棕"] = {
1281137,
},
["收集吊桥入口 - 海洋蓝"] = {
1281138,
},
["收集吊桥入口 - 芥末黄"] = {
1281139,
},
["收集吊桥入口 - 森林绿"] = {
1281140,
},
["收集遮蔽式入口 - 豆蔻棕"] = {
1281141,
},
["收集遮蔽式入口 - 锈色橙"] = {
1281142,
},
["收集遮蔽式入口 - 海洋蓝"] = {
1281143,
},
["收集遮蔽式入口 - 芥末黄"] = {
1281144,
},
["收集遮蔽式入口 - 森林绿"] = {
1281145,
},
["收集林地"] = {
1281146,
1281149,
1281152,
},
["收集装饰"] = {
1281147,
1281150,
1281153,
},
["收集石质"] = {
1281148,
1281151,
1281154,
},
["收集林地烟囱 - 紫罗兰"] = {
1281155,
},
["收集林地烟囱 - 豆蔻棕"] = {
1281156,
},
["收集林地烟囱 - 森林绿"] = {
1281157,
},
["收集林地烟囱 - 梅红"] = {
1281158,
},
["收集林地烟囱 - 海洋蓝"] = {
1281159,
},
["收集林地烟囱 - 赭色"] = {
1281160,
},
["收集高大遗迹烟囱 - 紫罗兰"] = {
1281161,
},
["收集高大遗迹烟囱 - 豆蔻棕"] = {
1281162,
},
["收集高大遗迹烟囱 - 森林绿"] = {
1281163,
},
["收集高大遗迹烟囱 - 梅红"] = {
1281164,
},
["收集高大遗迹烟囱 - 海洋蓝"] = {
1281165,
},
["收集高大遗迹烟囱 - 赭色"] = {
1281166,
},
["收集质朴烟囱 - 紫罗兰"] = {
1281167,
},
["收集质朴烟囱 - 豆蔻棕"] = {
1281168,
},
["收集质朴烟囱 - 森林绿"] = {
1281169,
},
["收集质朴烟囱 - 梅红"] = {
1281170,
},
["收集质朴烟囱 - 海洋蓝"] = {
1281171,
},
["收集质朴烟囱 - 赭色"] = {
1281172,
},
["收集装饰烟囱 - 紫罗兰"] = {
1281173,
},
["收集装饰烟囱 - 豆蔻棕"] = {
1281174,
},
["收集装饰烟囱 - 森林绿"] = {
1281175,
},
["收集装饰烟囱 - 梅红"] = {
1281176,
},
["收集装饰烟囱 - 海洋蓝"] = {
1281177,
},
["收集装饰烟囱 - 赭色"] = {
1281179,
},
["收集矮小遗迹烟囱 - 紫罗兰"] = {
1281180,
},
["收集矮小遗迹烟囱 - 豆蔻棕"] = {
1281181,
},
["收集矮小遗迹烟囱 - 森林绿"] = {
1281182,
},
["收集矮小遗迹烟囱 - 梅红"] = {
1281183,
},
["收集矮小遗迹烟囱 - 海洋蓝"] = {
1281185,
},
["收集矮小遗迹烟囱 - 赭色"] = {
1281186,
},
["收集林地入口 - 紫罗兰"] = {
1281187,
},
["收集林地入口 - 豆蔻棕"] = {
1281188,
},
["收集林地入口 - 森林绿"] = {
1281189,
},
["收集林地入口 - 赭色"] = {
1281190,
},
["收集林地入口 - 梅红"] = {
1281191,
},
["收集林地入口 - 海洋蓝"] = {
1281192,
},
["收集装饰入口 - 紫罗兰"] = {
1281193,
},
["收集装饰入口 - 豆蔻棕"] = {
1281195,
},
["收集装饰入口 - 森林绿"] = {
1281196,
},
["收集装饰入口 - 赭色"] = {
1281197,
},
["收集装饰入口 - 梅红"] = {
1281198,
},
["收集装饰入口 - 海洋蓝"] = {
1281199,
},
["收集质朴入口 - 紫罗兰"] = {
1281200,
},
["收集质朴入口 - 豆蔻棕"] = {
1281201,
},
["收集质朴入口 - 森林绿"] = {
1281202,
},
["收集质朴入口 - 赭色"] = {
1281203,
},
["收集质朴入口 - 梅红"] = {
1281204,
},
["收集质朴入口 - 海洋蓝"] = {
1281205,
},
["收集林地屋顶"] = {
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
["收集装饰屋顶"] = {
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
["收集质朴屋顶"] = {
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
["收集林地天窗 - 紫罗兰"] = {
1281261,
},
["收集林地天窗 - 豆蔻棕"] = {
1281262,
},
["收集林地天窗 - 森林绿"] = {
1281263,
},
["收集林地天窗 - 赭色"] = {
1281264,
},
["收集林地天窗 - 梅红"] = {
1281265,
},
["收集林地天窗 - 海洋蓝"] = {
1281266,
},
["收集遗迹天窗"] = {
1281267,
},
["收集装饰天窗 - 紫罗兰"] = {
1281268,
},
["收集装饰天窗 - 豆蔻棕"] = {
1281269,
},
["收集装饰天窗 - 森林绿"] = {
1281270,
},
["收集装饰天窗 - 赭色"] = {
1281271,
},
["收集装饰天窗 - 梅红"] = {
1281272,
},
["收集装饰天窗 - 海洋蓝"] = {
1281273,
},
["收集林地塔楼 - 紫罗兰"] = {
1281274,
},
["收集林地塔楼 - 豆蔻棕"] = {
1281275,
},
["收集林地塔楼 - 森林绿"] = {
1281276,
},
["收集林地塔楼 - 赭色"] = {
1281277,
},
["收集林地塔楼 - 梅红"] = {
1281278,
},
["收集林地塔楼 - 海洋蓝"] = {
1281279,
},
["收集装饰木质塔楼 - 紫罗兰"] = {
1281280,
},
["收集装饰木质塔楼 - 豆蔻棕"] = {
1281281,
},
["收集装饰木质塔楼 - 森林绿"] = {
1281282,
},
["收集装饰木质塔楼 - 赭色"] = {
1281283,
},
["收集装饰木质塔楼 - 梅红"] = {
1281284,
},
["收集装饰木质塔楼 - 海洋蓝"] = {
1281285,
},
["收集质朴石质塔楼 - 紫罗兰"] = {
1281286,
},
["收集质朴石质塔楼 - 豆蔻棕"] = {
1281287,
},
["收集质朴石质塔楼 - 森林绿"] = {
1281288,
},
["收集质朴石质塔楼 - 赭色"] = {
1281289,
},
["收集质朴石质塔楼 - 梅红"] = {
1281290,
},
["收集质朴石质塔楼 - 海洋蓝"] = {
1281291,
},
["收集质朴木质塔楼 - 紫罗兰"] = {
1281292,
},
["收集质朴木质塔楼 - 豆蔻棕"] = {
1281293,
},
["收集质朴木质塔楼 - 森林绿"] = {
1281294,
},
["收集质朴木质塔楼 - 赭色"] = {
1281295,
},
["收集质朴木质塔楼 - 梅红"] = {
1281296,
},
["收集质朴木质塔楼 - 海洋蓝"] = {
1281297,
},
["收集装饰石质塔楼 - 紫罗兰"] = {
1281298,
},
["收集装饰石质塔楼 - 豆蔻棕"] = {
1281299,
},
["纳洛拉克的低吼"] = {
1281300,
},
["收集装饰石质塔楼 - 森林绿"] = {
1281301,
},
["收集装饰石质塔楼 - 赭色"] = {
1281302,
},
["收集装饰石质塔楼 - 梅红"] = {
1281303,
},
["收集装饰石质塔楼 - 海洋蓝"] = {
1281304,
},
["收集林地窗户"] = {
1281305,
},
["收集遗迹窗户"] = {
1281306,
},
["收集拱形窗户"] = {
1281307,
},
["收集格构窗户"] = {
1281308,
},
["收集装饰窗户"] = {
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
["制造羊皮纸"] = {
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
["沉没于虚空中"] = {
1281371,
1281375,
1287837,
},
["抵御"] = {
1281377,
},
["汲取虚空"] = {
1281379,
},
["Wave Event Convo C [DNT]"] = {
1281384,
},
["Wave Event Convo F [DNT]"] = {
1281385,
},
["首领阵亡剧情事件"] = {
1281387,
},
["[DNT] Blue Armor"] = {
1281395,
},
["上古圣物"] = {
1281397,
1281398,
},
["TESTING VFX [DNT]"] = {
1281400,
},
["至暗之夜季前赛地下堡"] = {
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
["幽影之锋"] = {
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
["装饰部件"] = {
1281498,
1281505,
1281507,
1281508,
1306322,
1306324,
1306326,
1306331,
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
["紧急护盾"] = {
1281506,
},
["[DNT] Give Ability - Command Lynx - Aura"] = {
1281514,
},
["命令山猫"] = {
1281515,
},
["注虚武器"] = {
1281517,
1281760,
},
["湮灭突进"] = {
1281533,
1281534,
},
["Necro Light Chest [DNT]"] = {
1281571,
},
["收割指引"] = {
1281572,
1281573,
},
["虚空之光对戒"] = {
1281574,
1281580,
},
["引力横扫"] = {
1281582,
},
["屠蛇者"] = {
1281600,
},
["闪光俯冲"] = {
1281602,
},
["[DNT]On Enter Combat Jump Charge"] = {
1281654,
},
["差点就抓住她了"] = {
1281658,
},
["帮助努特"] = {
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
["附魔的银月城水晶"] = {
1281676,
},
["银月城补给箱"] = {
1281677,
},
["附魔的萨拉斯灯笼"] = {
1281678,
},
["附魔的萨拉斯魔典"] = {
1281679,
},
["附魔的信纸套装"] = {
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
["正在培育"] = {
1281689,
},
["正在滋养"] = {
1281690,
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
["妖精界之门"] = {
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
["寒冰光束"] = {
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
["观测台"] = {
1281747,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Feign Death"] = {
1281752,
},
["[DNT] Mass Flower Sparkles"] = {
1281768,
},
["好学者的补给包"] = {
1281792,
},
["风暴奔涌"] = {
1281841,
},
["小型粉碎狂乱目标"] = {
1281850,
},
["星象庭"] = {
1281855,
},
["[DNT] Cancel All Convos + Cancel ALO TLS"] = {
1281877,
},
["正在激活"] = {
1281880,
1281881,
1281882,
1297586,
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
["瘟疫泡沫"] = {
1281907,
1281910,
1282078,
1295672,
},
["回想"] = {
1281915,
},
["坚韧之风"] = {
1281919,
},
["乌拉特克解毒剂A"] = {
1281936,
},
["乌拉特克解毒剂B"] = {
1281938,
},
["乌拉特克解毒剂C"] = {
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
["恍然忆起"] = {
1281998,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - onSpawn"] = {
1282003,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Exit"] = {
1282015,
},
["活化长椅"] = {
1282100,
},
["召唤加06"] = {
1282025,
1282026,
},
["[DNT] Mask VFX"] = {
1282030,
},
["Flag Tracker [DNT]"] = {
1282033,
},
["弗拉希乌斯"] = {
1282041,
},
["陨落之王萨哈达尔"] = {
1282042,
},
["攻城武器"] = {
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
["乌拉特克的凝视"] = {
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
["传世花蜜"] = {
1282111,
},
["适应性感染"] = {
1282159,
1282184,
},
["阿塔乌特克之焰"] = {
1282118,
1308806,
},
["[dnt] Quest Item Usable"] = {
1282121,
},
["绝境扑袭"] = {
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
["繁盛爆发"] = {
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
["虚空天启"] = {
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
["暗影蕴力"] = {
1282201,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Subtract Minute"] = {
1282205,
},
["哈籁尼语"] = {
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
["二段斩"] = {
1282271,
1282417,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Turn Evil"] = {
1282273,
},
["[DNT] Backup Tomb Time"] = {
1282277,
},
["紧抓猎物"] = {
1282285,
},
["烈性毒液"] = {
1282419,
1292156,
1292157,
1292287,
1292289,
1292576,
1310005,
},
["光绽泛滥"] = {
1282296,
},
["[DNT] No Tokka"] = {
1282297,
},
["奥菲的闪电魔宠"] = {
1282299,
},
["召唤奥菲的闪电魔宠"] = {
1282310,
},
["阿塔乌特克之怒雷"] = {
1282313,
1308975,
},
["传送门效果：暴风城"] = {
1282340,
},
["[DNT] Cosmetic - Light Explosion Self"] = {
1282341,
},
["Cosmetic - TRIBUTE - Chris Burnett - Hold Magnifying Glass [DNT]"] = {
1282342,
},
["哨兵援助"] = {
1282344,
},
["[DNT] Charter Quest Relaunch"] = {
1282349,
},
["无情漩涡"] = {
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
["装饰 - Alpha状态15%潜行"] = {
1282379,
},
["Scenario Transition - Apply [DNT]"] = {
1282391,
},
["Scenario Transition - Cancel [DNT]"] = {
1282392,
},
["凝结的毒液"] = {
1282403,
1299781,
},
["渗血创伤"] = {
1282427,
1282480,
1282499,
},
["制造超载的魔法晶格"] = {
1282438,
1283540,
1289848,
},
["示意希尔瓦"] = {
1282439,
},
["[DNT] Event Bonus - Random Event Triggered"] = {
1282443,
1282445,
1282446,
},
["剧毒之握"] = {
1283131,
},
["光眩"] = {
1282462,
},
["AI Brains - Talk, Question, Yes, No [STANDING] - Pt 01 - Breakable [DNT]"] = {
1282472,
},
["[dnt] Idago Freed Sound"] = {
1282479,
},
["盘卷祭坛之牙"] = {
1282487,
1282500,
1282526,
1283242,
1289895,
1306584,
1306586,
},
["坚韧恩典"] = {
1282488,
1282490,
},
["迅捷恩典"] = {
1282491,
1282492,
},
["繁荣恩典"] = {
1282493,
1282494,
1286184,
1286218,
},
["荣耀恩典"] = {
1282496,
1282497,
},
["[DND] Throne - Enter - Summon Clone"] = {
1282514,
},
["双牙毒素"] = {
1282520,
},
["[DNT] Restored Coffer Key"] = {
1282521,
1282530,
},
["[DNT] 动画替换"] = {
1282568,
},
["通用光束 [DNT]"] = {
1282569,
},
["[DNT] 任务高亮可见性"] = {
1282572,
},
["[DNT] 表情触发光环"] = {
1282574,
},
["装饰 - 使用扳手可破坏"] = {
1282575,
},
["广告 (DNT)"] = {
1282577,
},
["幽魂自尽"] = {
1282578,
},
["正在制造冰冷冲击枪"] = {
1282583,
},
["[DNT] Cosmetic - Holy Meditation"] = {
1282584,
},
["放下冲击枪"] = {
1282586,
},
["疯狂之源"] = {
1282613,
1282673,
},
["召唤行李"] = {
1282592,
},
["[DNT] Loot Summon to Threat List"] = {
1282594,
},
["催化胆汁"] = {
1282874,
1282931,
},
["法力干扰"] = {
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
["怒气冲天！"] = {
1282633,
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
["投掷煤块"] = {
1282650,
1282651,
},
["[DNT] Cosmetic - Holyfire Hand"] = {
1282652,
1312031,
},
["近程范围"] = {
1282658,
},
["12.0.1_[TAZ] Play Bartender Cameo Timeline Scene (DNT)"] = {
1282669,
},
["分表必争"] = {
1282696,
},
["受污残骸"] = {
1282739,
},
["[DNT] Encounter - Despawn unit if no active encounter"] = {
1282772,
},
["晋升虚空核心"] = {
1282778,
},
["晋升虚空铸造"] = {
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
["格罗尔的涉水靴"] = {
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
["魔网爆发"] = {
1282880,
},
["时尚试炼情景"] = {
1282881,
},
["装备时尚试炼幻化套装"] = {
1282882,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Spawn Spell"] = {
1282884,
},
["致病撕咬"] = {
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
["坐下+钓鱼"] = {
1282907,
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
["沸腾巫锅"] = {
1285455,
1288466,
},
["[DNT] - BETA - Flag Unlock Content Scaling"] = {
1282922,
},
["[DNT] Talking Head: ZA Scenario C3 S3"] = {
1282923,
},
["大门标记"] = {
1282928,
1291124,
1291125,
1291126,
},
["风暴灵魂之泉"] = {
1282932,
1282934,
1282942,
1282963,
},
["[DNT] Ambush Alert"] = {
1282933,
},
["冰刃乱舞"] = {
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
["群集虚弱"] = {
1282944,
},
["英雄宝库"] = {
1282946,
},
["大门开启者"] = {
1282952,
1282958,
1291127,
1291128,
1291129,
},
["看门者"] = {
1282959,
},
["大门检查"] = {
1282960,
1282961,
1282962,
},
["风暴逸散宝珠"] = {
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
["获得的供品达到上限"] = {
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
["魔网撕裂天空"] = {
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
["斯索拉克"] = {
1283077,
},
["诱变畸体"] = {
1283090,
},
["[DNT] Consumptor Summon On Matrean - Periodic Aura"] = {
1283091,
},
["突变体再生"] = {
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
["浸透水波"] = {
1283149,
},
["痛饮"] = {
1283164,
1284663,
1284669,
1284670,
1284671,
1292137,
1292138,
1292143,
1292197,
1292201,
1292208,
1293172,
1308956,
},
["组合晋升虚空碎片"] = {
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
["剧毒之地"] = {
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
["攻击这个"] = {
1283282,
},
["精魂凝聚"] = {
1283291,
1283292,
1283294,
1283302,
1283309,
},
["狂暴之潮"] = {
1283296,
1299530,
},
["衰减的艾林之尘结界"] = {
1283314,
},
["控制神龛"] = {
1283317,
},
["圣光倦怠"] = {
1283367,
},
["Subduer Cleanup [DNT]"] = {
1283369,
},
["祝福的圣光碎片"] = {
1283378,
},
["圣物过载"] = {
1283381,
},
["[DNT] Gate Visual"] = {
1283383,
1283384,
},
["[DNT] Gather Zapgut Glands"] = {
1283388,
},
["倾泻法力"] = {
1283396,
1283397,
},
["位移光束"] = {
1283411,
},
["12.1 Delves - TwilightsBlade01 - V04 - Placed T1s: Spawn [Periodic Missile]"] = {
1283408,
},
["AI Brain - Generic - Spell Visual: Sleep"] = {
1283415,
},
["移动至此处"] = {
1283417,
},
["至暗之夜终局"] = {
1283431,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Convo"] = {
1283438,
},
["终局弹窗"] = {
1283440,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Go T3 Patrol"] = {
1283450,
},
["[DNT] Ping Stray for Flee"] = {
1283452,
},
["侏儒奔跑者"] = {
1283453,
1283454,
},
["[DNT] Flying Ethereal Ping"] = {
1283456,
},
["干得漂亮！"] = {
1283458,
},
["艾林尘雨"] = {
1283468,
},
["艾林之尘结界"] = {
1283469,
},
["被诅咒"] = {
1283470,
1283474,
},
["[dnt] Channel: Anguish Beam to Target (reversed)"] = {
1283472,
},
["信仰将熄"] = {
1283473,
},
["[DNT] Clone Stray"] = {
1283516,
},
["[DNT] Stray Befriended"] = {
1283518,
},
["节点小艇"] = {
1283519,
},
["抚摸流浪动物"] = {
1283524,
},
["布雷封路"] = {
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
["节点反馈"] = {
1283538,
},
["节点屏障"] = {
1283539,
1283543,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Victory"] = {
1283548,
},
["牵引幼崽"] = {
1283549,
1283550,
1310790,
1310791,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Summon"] = {
1283551,
},
["汲取苦痛"] = {
1283553,
},
["正在潜入！"] = {
1283556,
},
["携带古怪的“配料”"] = {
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
["毒池陷阱"] = {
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
["Mount Fix Up (DNT)"] = {
1284090,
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
["最最喜欢的玩具"] = {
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
["晋升虚无之锤"] = {
1283706,
1283779,
},
["[DNT] Poison Missile Cosmetic"] = {
1283714,
},
["水豚猛击"] = {
1283722,
},
["查看流浪动物"] = {
1283724,
},
["Portal [DNT]"] = {
1283728,
},
["传送到阿斯塔洛的圣殿"] = {
1283730,
},
["躲猫猫陷阱选择：虚空宝珠"] = {
1283748,
},
["[DNT] Ping Stray for Follow"] = {
1283752,
},
["凯旋的奖赏"] = {
1283753,
},
["凯旋的代价"] = {
1283754,
},
["躲猫猫陷阱选择：流沙陷阱"] = {
1283759,
},
["躲猫猫陷阱选择：烟雾幻镜"] = {
1283760,
},
["躲猫猫陷阱选择：鸣禽"] = {
1283762,
},
["[dnt] Health reduction no regen"] = {
1283764,
},
["[DNT] Script-Spawned Creature Monitor"] = {
1283766,
},
["转化饥渴湮灭物"] = {
1283781,
},
["12.0.5 Prop Hunt - Reward Chest - No Reward"] = {
1283789,
},
["膨肺气泡"] = {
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
["拴住幼崽"] = {
1283819,
1287395,
},
["[DNT] Ping Leasher"] = {
1283820,
},
["重置确认"] = {
1283824,
1283827,
},
["[DNT] Player Cred for Poop Pickup"] = {
1283826,
},
["碎斧"] = {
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
["零食站就绪"] = {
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
["兴奋的土元素周期性光环"] = {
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
["编织网格"] = {
1283886,
},
["[DNT] Aura Never Secret Test Spell"] = {
1283888,
},
["法师网格 - 墙"] = {
1283890,
},
["巨型岩石"] = {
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
["宿敌入侵"] = {
1283918,
},
["Use Hotel Back Entrance (DNT)"] = {
1283927,
},
["[DNT] Accept Treats"] = {
1283931,
},
["凝聚魔法"] = {
1283942,
},
["净化增效"] = {
1283944,
},
["生命丰饶"] = {
1283946,
},
["迅捷魔法"] = {
1283947,
},
["疾速逃离"] = {
1283948,
},
["仪式韧性"] = {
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
["仪式能量"] = {
1283983,
},
["吞噬军团首领"] = {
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
["地刺"] = {
1284020,
},
["搬运篮子"] = {
1284028,
},
["盘魂之井"] = {
1284032,
1285620,
1285623,
1300735,
},
["盘魂仪式"] = {
1284033,
1288780,
1290407,
},
["溃散之怒"] = {
1284034,
1308583,
1308711,
},
["传送至奥达曼"] = {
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
["辐射波"] = {
1284059,
},
["[DNT] Push Loot: Zapgut Gland - Dummy Missile"] = {
1284065,
},
["不谐映像"] = {
1284081,
1284082,
1289906,
},
["正在清洗"] = {
1284084,
},
["[DNT] Alliance Pup Guardian"] = {
1284088,
},
["遛幼崽"] = {
1284089,
1284100,
1291661,
1306222,
1306223,
},
["束缚星云"] = {
1284101,
1284104,
1284105,
1284106,
},
["[DNT] Horde Pup Guardian"] = {
1284099,
},
["附身弹幕"] = {
1284103,
1292055,
1306988,
},
["摄魂打击"] = {
1284110,
},
["略微掏空"] = {
1284120,
},
["严重掏空"] = {
1284121,
},
["彻底掏空"] = {
1284122,
},
["触须缠绕"] = {
1284130,
},
["缓慢生长"] = {
1284131,
},
["干枯尸骸"] = {
1284132,
},
["毒素抗性"] = {
1284133,
},
["已给予卷轴"] = {
1284134,
},
["恩典干扰"] = {
1284137,
},
["增益转换"] = {
1284138,
},
["强力防护"] = {
1284139,
},
["仪式全能"] = {
1284141,
},
["监视之下"] = {
1284144,
},
["常规战斗"] = {
1284145,
},
["谨小慎微"] = {
1284146,
},
["危险清除"] = {
1284147,
},
["魂灵消隐"] = {
1284151,
},
["逆转魔力"] = {
1284152,
},
["战旗平衡"] = {
1284153,
},
["干扰军心"] = {
1284154,
},
["仪式技艺"] = {
1284155,
},
["理智警觉"] = {
1284160,
},
["减压魔法"] = {
1284163,
},
["[DNT] Interstitial 02 - Complete"] = {
1284170,
},
["魔法间隙"] = {
1284171,
},
["威胁频现"] = {
1284172,
},
["威胁削减"] = {
1284173,
},
["财宝探秘"] = {
1284174,
},
["财宝漫天"] = {
1284175,
},
["[DNT] Arm Clue"] = {
1284184,
},
["[DNT] Collar Clue"] = {
1284185,
},
["幽灵出现"] = {
1284186,
},
["光环：可点击鳞片"] = {
1284187,
},
["光环：可点击内脏"] = {
1284188,
},
["光环：可点击珍珠"] = {
1284189,
},
["刺鼻的混合物"] = {
1284190,
},
["活体毒液"] = {
1284207,
1284430,
1284431,
1284432,
1284445,
1284446,
1284455,
1291368,
},
["鲜血毒液"] = {
1284208,
1284470,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 3: Throw Ingredient"] = {
1284218,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 5: Throw Ingredient"] = {
1284219,
},
["深渊能量的祝福"] = {
1284220,
},
["深渊能量"] = {
1284226,
1284227,
},
["[DNT] Flag Havoc Tracking Event"] = {
1284233,
},
["毒液凝块"] = {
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
["扔进火里"] = {
1284304,
},
["添加配料"] = {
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
["放置卵"] = {
1284378,
},
["幼体"] = {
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
["阿曼尼之力"] = {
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
["剧毒水滴"] = {
1284441,
1284443,
1284444,
1284447,
1284449,
1285799,
},
["强化猛击"] = {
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
["凋零之血"] = {
1284484,
},
["接受晦暗虚空核心教程"] = {
1284478,
},
["鲜血毒液注射"] = {
1284487,
},
["酸液印记"] = {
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
["携带烈毒软泥"] = {
1284546,
},
["转圈视觉"] = {
1284549,
},
["投掷烈毒软泥"] = {
1284553,
},
["[DNT] Cancel Sniffenseeker Guardian"] = {
1284555,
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
["幼虫之死"] = {
1284572,
},
["[DNT] Cancel Vehicle Auras"] = {
1284581,
},
["失血"] = {
1284586,
},
["携带精魂之瓮"] = {
1284587,
},
["强酸静滞"] = {
1284610,
1284626,
1284719,
1284721,
1284735,
1284736,
},
["螺旋毒素"] = {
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
["投掷精魂之瓮"] = {
1284596,
1284657,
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
["携带石化的卵"] = {
1284624,
},
["投掷石化的卵"] = {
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
["金色烬灭灾变者"] = {
1284656,
},
["精魂精华"] = {
1284646,
1293072,
1293091,
},
["烈毒软泥"] = {
1284651,
},
["Bloodsoaked FX"] = {
1284653,
},
["石化的卵"] = {
1284654,
},
["魔宠死亡"] = {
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
["弹跳法力炸弹"] = {
1284714,
1284718,
},
["法力之池"] = {
1284715,
},
["娴熟佯攻"] = {
1284726,
1284730,
},
["毒液能量"] = {
1284728,
},
["剧毒能量"] = {
1284729,
1285190,
},
["不稳定的导管"] = {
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
["念诵法术"] = {
1284779,
},
["幽暗喷射"] = {
1284785,
1284795,
},
["爆燃喷射"] = {
1284815,
},
["[DNT]Route Messaging"] = {
1284820,
1284821,
1284990,
},
["终结矩阵"] = {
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
["将走失的猫送回家"] = {
1284979,
},
["[DNT] Cancel Conversations"] = {
1284982,
},
["爆裂昏迷触发"] = {
1284991,
},
["+20 至暗之夜钓鱼"] = {
1284998,
},
["Endeavor Vendor [DNT]"] = {
1285005,
},
["[DNT] Collect lost animals"] = {
1285006,
},
["灵魂宝珠释放"] = {
1285012,
1285597,
1285902,
1285946,
1291526,
1291527,
},
["开启吉安娜的故事"] = {
1285045,
1285046,
1285048,
1285049,
},
["召唤超自然飞行"] = {
1285050,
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
["腐沼的孢子之心"] = {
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
["水域障碍"] = {
1285145,
},
["飞刀掠袭"] = {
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
["剧毒烟气"] = {
1285210,
1285751,
},
["将走失的迅猛龙送回家"] = {
1285373,
},
["[DNT] Gathering Credit"] = {
1285382,
},
["初始恶魔猎手"] = {
1285383,
},
["[DNT] Movement Test"] = {
1285391,
},
["多曼纳尔的面纱"] = {
1285392,
},
["[DNT] Smash Target Warning"] = {
1285399,
},
["击破面纱"] = {
1285401,
1297522,
},
["多曼纳尔的洞察"] = {
1285403,
},
["打破面纱"] = {
1285404,
},
["压扁"] = {
1285405,
1285909,
1293730,
},
["[DNT] Smash - Near Hit"] = {
1285406,
1293729,
},
["虚空夺取"] = {
1285418,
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
["开启萨拉塔斯的故事"] = {
1285470,
1285737,
1285749,
1285850,
},
["寒霜彻骨"] = {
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
["星辰瀑布"] = {
1285580,
},
["虚空项圈"] = {
1285496,
},
["On Public Scenario 01 (DNT)"] = {
1285502,
},
["精魂狂笑"] = {
1286449,
1286498,
1310751,
},
["[DNT] Ramp Boost - Air Control"] = {
1285568,
},
["积蓄速度"] = {
1285570,
},
["极速狂飙"] = {
1285571,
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
["冷静一下"] = {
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
["恢复原状"] = {
1285609,
1285611,
1315104,
1315106,
},
["节点尖塔"] = {
1285621,
},
["跳向地面"] = {
1285628,
},
["强化奋进"] = {
1285629,
},
["[DNT] Tick - Spawn Idle"] = {
1285632,
},
["不稳定驱除"] = {
1285633,
1285634,
1285635,
},
["[DNT]Show Icons On Map"] = {
1285638,
},
["恐惧行军"] = {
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
["尾流"] = {
1285779,
},
["护送水豚幼崽"] = {
1285642,
},
["Play StayAwhile AKW - 2 [DNT]"] = {
1285648,
},
["Play StayAwhile AKW - 1 [DNT]"] = {
1285649,
},
["可疑的蠕动袋子"] = {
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
["开启提尔的故事"] = {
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
["强化奔跑"] = {
1285669,
1285686,
},
["躲在袋子里！"] = {
1285671,
},
["取消躲在袋子里！"] = {
1285673,
},
["盘魂点燃"] = {
1285681,
1290569,
1293660,
1293664,
},
["[DNT] Klaxid Idle"] = {
1285682,
},
["[DNT] Arcane Aura"] = {
1285689,
},
["[DNT] Nexus Charged"] = {
1285690,
},
["权宜"] = {
1285691,
},
["死灵渐隐"] = {
1285693,
},
["[DNT] Siphoid Idle"] = {
1285694,
},
["炫目瑟银"] = {
1285705,
},
["[DNT] Ethereal Trail Aura"] = {
1285706,
},
["[DNT] Whirlwind Hazard"] = {
1285730,
1285731,
},
["呼啸旋涡"] = {
1301549,
1309058,
},
["贪婪猛扑"] = {
1285744,
1285746,
1285791,
},
["滑行逃脱"] = {
1285752,
1285759,
},
["滑行逃脱冲击"] = {
1285753,
1285760,
},
["群蛇逃脱！"] = {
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
["取消钉图相机"] = {
1285768,
},
["开启巫妖王的故事"] = {
1285800,
},
["开启阿尔萨斯的故事"] = {
1285801,
},
["12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel (RRN)"] = {
1285803,
},
["清理玩具"] = {
1285809,
},
["正在营救"] = {
1285812,
1288510,
},
["[DNT][Not show]"] = {
1285822,
},
["毒蛇之怒"] = {
1285834,
1297367,
1301161,
1305620,
1305621,
1305624,
1305680,
},
["[DNT] Toss Battery - Pylon Self Damage"] = {
1285837,
},
["恐惧具象"] = {
1285840,
1285842,
1285844,
1285846,
1290316,
1308729,
},
["开启精灵的故事"] = {
1285851,
},
["修理补给"] = {
1286983,
1287019,
1288212,
},
["[DNT] Race Start"] = {
1285880,
1285881,
1293777,
1293779,
1293795,
},
["结束竞速"] = {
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
["返回赛道！"] = {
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
["投下毒药"] = {
1285901,
},
["人像构图模式"] = {
1285910,
},
["正方形构图模式"] = {
1285913,
},
["[DNT] Course Boundary 01"] = {
1285916,
},
["12.0.1 Devourer - Q07 - Override Name (SMART) [DNT]"] = {
1285917,
},
["开启泰坦的故事"] = {
1285927,
1285928,
1285929,
1285930,
},
["Void - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1285932,
},
["小艇爆炸"] = {
1285966,
1297371,
},
["腐蚀涌动"] = {
1285985,
},
["毒素飞弹"] = {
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
["完美凡图斯符文"] = {
1286013,
},
["完美公函"] = {
1286014,
},
["完美研磨"] = {
1286015,
},
["完美墨水"] = {
1286016,
},
["完美合约"] = {
1286017,
},
["完美密文"] = {
1286018,
},
["[DNT] Aura - Collision"] = {
1286019,
},
["[DNT] Summon - Collision"] = {
1286020,
},
["掘地固守"] = {
1286033,
1296226,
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
["传送：托尔达戈或游学基地"] = {
1286061,
},
["[DNT]Visual Improvement Aura"] = {
1286068,
},
["[DNT] Teleport to Uldaman"] = {
1286069,
},
["显示小部件"] = {
1286088,
1286091,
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
["更改宽高比"] = {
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
["狂乱凋零"] = {
1286161,
1286168,
},
["去石头！"] = {
1286180,
},
["Generator - Aqir Larva - Mature into Drone"] = {
1286191,
},
["Generator - Aqir Egg - Summon Larva - Larva Aura"] = {
1286193,
1286235,
},
["去石头2！"] = {
1286198,
},
["Generator - Aqir Larva - Mature into Scarab"] = {
1286202,
},
["进入控制"] = {
1286228,
},
["虚空枷锁"] = {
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
["幽灵侦测触发器"] = {
1286269,
},
["[DNT] Cosmetic battle roar"] = {
1286270,
},
["复仇追击"] = {
1286272,
1286274,
},
["[DNT] Cam Shake"] = {
1286302,
},
["Cosmetic - On Fire - 3 seconds current target [DNT]"] = {
1286307,
},
["影牙"] = {
1286308,
1286310,
1286324,
1286326,
},
["[DNT] Medium Event Selector"] = {
1286313,
},
["溶解延迟和传送"] = {
1286314,
},
["镣铐法杖"] = {
1286315,
},
["携带镣铐法杖"] = {
1286317,
1287067,
},
["禁锢镣铐"] = {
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
["离开倒计时"] = {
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
["鲜血反应"] = {
1286355,
1291547,
},
["携带毒液法杖"] = {
1286359,
1286364,
},
["毒液法杖"] = {
1286360,
},
["[DNT]  Fire + Blood Active Aura"] = {
1286365,
},
["燃烧反应"] = {
1286368,
},
["邪恶滴液"] = {
1286369,
1286775,
1294652,
},
["场景战役完成"] = {
1286378,
},
["[DNT] Shadow Fountain Pool"] = {
1286384,
},
["访问档案"] = {
1286385,
1286387,
1292074,
},
["新近治愈"] = {
1286395,
1286401,
},
["恐惧哀嚎"] = {
1308011,
},
["Cosmic Void Poof [DNT]"] = {
1286405,
},
["躲避雷击"] = {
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
["雷电舞者"] = {
1286434,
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
["坚韧胜利祝福"] = {
1286499,
},
["怨毒盘魂者"] = {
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
["复制玩家外观"] = {
1286563,
},
["[DNT] Fake You Guardian"] = {
1286564,
},
["[DNT] Fake You Guardian Aura - Alliance"] = {
1286567,
},
["巨口裂隙"] = {
1286572,
},
["[DNT] Serpent-Caller Cosmetic"] = {
1286579,
},
["Toast Complete (DNT)"] = {
1286581,
1288515,
},
["装满老兵迷雾纹章的口袋"] = {
1296002,
},
["亚基之怒"] = {
1286619,
},
["分裂结块"] = {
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
["嘟嘟"] = {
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
["借得说书人之力"] = {
1286663,
},
["附身结束"] = {
1286662,
1307883,
},
["幻象硬币"] = {
1286664,
},
["传送到西门外"] = {
1286676,
},
["传送到西门内"] = {
1286678,
},
["[DNT] Spirit Flame Dunk"] = {
1286679,
1289315,
},
["精魂活化"] = {
1286681,
1289369,
},
["[DNT] Add to Major01"] = {
1286684,
},
["收集鱼群"] = {
1286691,
1286697,
1286698,
},
["Broken Amani Urn - Treasure Tracking"] = {
1286695,
},
["深渊钓客钓鱼"] = {
1286703,
1286820,
1293613,
1293615,
1293618,
},
["召唤深渊气泡"] = {
1286705,
},
["On Boss Finale Scenario 01 (DNT)"] = {
1286707,
},
["A Tarnished Amani Glaive - Quest Tracking"] = {
1286732,
},
["献祭标记"] = {
1286734,
1291027,
1291030,
1291031,
},
["幽影喷射"] = {
1286735,
1286736,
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
["奥尔加隆"] = {
1286758,
1291177,
},
["[DNT] Summon Spirit Flame - Summon"] = {
1286759,
},
["冰霰风暴"] = {
1286763,
1286769,
1286949,
1287414,
},
["[DNT] Spirit Flame - Summoned"] = {
1286761,
},
["灌魔仪式"] = {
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
["护送补给马车"] = {
1286783,
},
["颤栗之茧"] = {
1286794,
1286843,
},
["[DNT] Spirit Flame - Bonfire Complete Aura"] = {
1286798,
},
["[DNT] Necromantic Blight Aura"] = {
1286821,
},
["收集深渊气泡"] = {
1286822,
},
["蛇群伏击"] = {
1286825,
},
["取消浮标"] = {
1286826,
1293619,
},
["标记钓鱼气泡 - 消失"] = {
1286830,
},
["Jaktu's Cursed Blade - Quest Tracking"] = {
1286836,
},
["墓缚"] = {
1286837,
1286840,
},
["[DNT] Fire Dunk"] = {
1286844,
1286845,
},
["极寒感染"] = {
1286853,
1286861,
1286888,
1286891,
},
["[DNT] Fire Dissolve + transform invis stalker"] = {
1286848,
},
["爆尸毒蛇"] = {
1286849,
},
["[DNT] Score - Fish Points V2"] = {
1286862,
},
["队伍轮廓"] = {
1286865,
},
["补给马车受到威胁"] = {
1286870,
},
["贾克图大笑 - 事件"] = {
1286879,
},
["Cast Feign Death (Poison FX)"] = {
1286882,
},
["幽暗炸弹"] = {
1286901,
1310881,
},
["暮光之帷"] = {
1286912,
},
["永恒夜幕"] = {
1310752,
1313534,
},
["Boss Finale Toast Complete (DNT)"] = {
1286920,
},
["Transfer into Scenario (DNT)"] = {
1286939,
1298359,
},
["Transfer back to Overworld (DNT)"] = {
1286941,
},
["钓客钩爪"] = {
1286943,
},
["无羁之怒"] = {
1286945,
1301000,
1301007,
},
["雷雪"] = {
1286948,
},
["孢子浮标"] = {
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
["妖术领主印记"] = {
1286971,
},
["Loa Trinket - Quest Tracking"] = {
1286976,
},
["School of Fish - Visual"] = {
1286981,
},
["鱼叉绳 -跳跃冲锋"] = {
1286995,
1293633,
},
["[DNT] Remove Item - Loa Trinket"] = {
1287016,
},
["毒液潮汐"] = {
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
["放置毒液法杖"] = {
1287040,
1287048,
},
["潜藏的教徒"] = {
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
["放置镣铐法杖"] = {
1287061,
1287062,
},
["力量平衡"] = {
1287063,
1287075,
1287076,
1287096,
1293956,
1293957,
1293967,
1294229,
1294230,
1294283,
1294284,
},
["向祖尔加拉发出信号"] = {
1287064,
},
["毒蛇法杖"] = {
1287066,
},
["Place Staff of Serpents [DNT]"] = {
1287068,
},
["放置毒蛇法杖"] = {
1287069,
},
["洛阿恩典"] = {
1287070,
},
["额外防护"] = {
1287079,
},
["Forgotten Mask - Quest Tracking"] = {
1287084,
},
["坚木防御"] = {
1287085,
1287101,
},
["Cracked Skull - Quest Tracking"] = {
1287092,
},
["[DNT] Damaged Loa Trinket - Quest Tracking"] = {
1287097,
},
["携带毒蛇法杖"] = {
1287098,
1287163,
},
["元素屏障"] = {
1287117,
},
["充盈生命"] = {
1287119,
},
["[DNT] Shadow Fountain Pool area trigger"] = {
1287144,
},
["幽影反应"] = {
1287145,
1287146,
},
["盘旋烈焰"] = {
1287147,
1294018,
1294020,
},
["旋转寒冰"] = {
1287148,
1294073,
1294074,
},
["力量仪式"] = {
1287153,
},
["[DNT] Banners of Might - Reduce Stack"] = {
1287154,
1288084,
},
["扯断电线"] = {
1287159,
1288140,
},
["[DNT] Snake Shoulders"] = {
1287164,
},
["断裂电线"] = {
1287166,
1288139,
},
["[DNT] Speak to Dying Warrior"] = {
1287167,
},
["麦贾伊之心"] = {
1287170,
},
["[DNT] Speak to Vengeful Spirit"] = {
1287179,
1289526,
},
["[DNT] Frost Grub Spawn Aura"] = {
1287188,
},
["毒蛇复苏"] = {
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
["剧毒喷瀑"] = {
1287195,
1287223,
},
["[DNT] Enrage"] = {
1287197,
1287212,
},
["凋零毒素"] = {
1287200,
1287222,
},
["[DNT] Speak to Scout"] = {
1287202,
},
["余烬标记"] = {
1287209,
1289240,
1289252,
},
["[DNT] Riding Yak - Summon 2"] = {
1287214,
},
["装备"] = {
1287235,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual (Purple)"] = {
1287237,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Purple)"] = {
1287238,
},
["正在回收"] = {
1287241,
},
["幽魂盘卷"] = {
1300012,
1300530,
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
["镣铐神龛"] = {
1287269,
},
["咬碎剥离"] = {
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
["附身祖尔加"] = {
1287284,
1287290,
1287673,
},
["萨格拉斯之力"] = {
1287291,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso"] = {
1287292,
},
["毒液突袭"] = {
1287312,
1287314,
1287316,
1287320,
},
["寒意冲击"] = {
1287815,
},
["虹吸毒液"] = {
1287331,
1287355,
},
["冰霜裂隙"] = {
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
["呼吸补给"] = {
1287404,
1287408,
},
["呼吸表 - 增加30"] = {
1287405,
},
["[DNT] Breath Refill B"] = {
1287406,
},
["[DNT] Breath Refill C"] = {
1287407,
},
["预载训练"] = {
1287409,
1287410,
1287411,
1287412,
},
["屏障B3怪物"] = {
1287415,
1287432,
},
["屏障B怪物"] = {
1287416,
1287441,
},
["屏障C怪物"] = {
1287423,
1287424,
},
["虚空之触宝珠"] = {
1287425,
},
["屏障B2怪物"] = {
1287429,
1287442,
},
["虚空破裂"] = {
1287451,
},
["Supply Wagon Destination - Circle + Arrow [DNT]"] = {
1287473,
},
["能量摄入"] = {
1287483,
1300737,
1300738,
},
["[DNT] Summon Soulcoiler Soul - Missile"] = {
1287481,
},
["[DNT] Summon Soulcoiler Soul - Summon"] = {
1287482,
},
["灵魂湮灭"] = {
1287486,
},
["Ping Soulcoiler Soul [DNT]"] = {
1287487,
},
["[DNT] Cancel Client Scene Aura"] = {
1287494,
},
["空中疾冲"] = {
1287500,
},
["[DNT] Destroying"] = {
1287501,
},
["践踏蛇卵"] = {
1287505,
},
["制作诱饵"] = {
1287507,
},
["send event (DNT)"] = {
1287510,
1287712,
},
["Spawn Feather [DNT]"] = {
1287532,
},
["墓缚推进"] = {
1287558,
1288792,
},
["[DNT] Create Orange Swamp Leech"] = {
1287538,
},
["装饰品 - 自身虚空爆炸"] = {
1287554,
},
["萦绕符文"] = {
1287555,
},
["Destroy Repair Supplies Items [DNT]"] = {
1287556,
},
["孵化之召"] = {
1287563,
1287567,
1287577,
},
["奥术残像"] = {
1287566,
1287658,
1287694,
},
["狂暴雷劈"] = {
1287568,
1287575,
},
["解除附身"] = {
1287572,
1287580,
},
["被扰动"] = {
1287574,
},
["[DNT] Abandon Q3"] = {
1287589,
},
["[DNT] Abandon Q2"] = {
1287590,
},
["弹性反弹"] = {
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
["遗失的仪式长矛"] = {
1287611,
1287703,
},
["念力移石"] = {
1287615,
1287616,
1287636,
1288330,
1288331,
},
["[DNT] Time of Day - Midnight"] = {
1287630,
},
["腐蚀扩散"] = {
1287641,
1287642,
1287644,
1287660,
1287661,
},
["[DNT] Collar"] = {
1287646,
},
["解除束缚"] = {
1287647,
1292525,
1292543,
},
["巨像释放"] = {
1287655,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Missle/Beam"] = {
1287657,
},
["怒火拒死"] = {
1287666,
},
["[DNT] Jan'alai"] = {
1287668,
},
["呼出死亡"] = {
1287670,
},
["[DNT] Talking Head: Scenario C4 S3"] = {
1287674,
},
["洛阿之渴"] = {
1287676,
},
["Cosmetic - Necro Teleport In"] = {
1287691,
},
["渊猎毒鳍龙"] = {
1287693,
},
["随机名称"] = {
1287697,
1287707,
1287757,
1287948,
},
["[DNT] Spellvis for Gal'fon's Bow"] = {
1287701,
},
["交还"] = {
1287705,
},
["[DNT]Paladins Door"] = {
1287710,
},
["[DNT]Paladins Door Visual"] = {
1287714,
},
["被甩下"] = {
1287717,
1292702,
},
["收回精华"] = {
1287718,
1309979,
},
["虚空谕令"] = {
1287725,
},
["住宅区商贩"] = {
1287726,
1288307,
},
["技能1"] = {
1287736,
},
["大地之墓"] = {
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
["乐趣爱好者"] = {
1287755,
},
["奔涌裂隙"] = {
1287761,
1287763,
1287764,
},
["质朴玩具"] = {
1287767,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Honor Credit"] = {
1287775,
},
["[DNT] Talking Head: Scenario C1 S5"] = {
1287782,
},
["丁达尔出芽光环免疫"] = {
1287784,
},
["咸牙浅滩冲浪板"] = {
1287788,
},
["迷失的骷髅"] = {
1287789,
},
["毒刃挥砍"] = {
1287794,
},
["<DNT> Slow Fall"] = {
1287795,
},
["藤蔓之握"] = {
1306206,
1306214,
1311017,
},
["<DNT> Remove Clone"] = {
1287800,
},
["<DNT> Cancel Invis"] = {
1287804,
},
["解除盘卷"] = {
1287805,
1290001,
1290003,
1306133,
1307890,
},
["[DND] Invis Clone"] = {
1287816,
},
["冰寒血肉"] = {
1287819,
},
["仪式标记"] = {
1287820,
},
["灿星"] = {
1287843,
},
["随机圆周点脊骨"] = {
1287844,
},
["随机圆周点暗骨"] = {
1287846,
},
["随机圆周点高清骨头"] = {
1287848,
},
["随机圆周点死灵头骨"] = {
1287850,
},
["随机圆周点骷髅手臂"] = {
1287851,
},
["随机圆周点高清头骨"] = {
1287852,
},
["技能2"] = {
1287853,
},
["星际吸引"] = {
1287857,
1287862,
1287871,
},
["丰盛的肉派切片配脆面包"] = {
1287864,
},
["召唤蛇群"] = {
1287866,
1287868,
1287869,
},
["涡轮蜂蜜"] = {
1287870,
},
["成瘾毒液"] = {
1287874,
},
["12.0.7 Showdowns - Naigtal - Skiff Ride"] = {
1287875,
1302200,
},
["开花多肉盆景"] = {
1287877,
},
["技能3"] = {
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
["位移新星"] = {
1287892,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Ability 01"] = {
1287895,
},
["技能4"] = {
1287898,
},
["魔吉托"] = {
1287902,
},
["12.0.7 Showdowns - Naigtal - Skiff - Start Route"] = {
1287903,
},
["技能5"] = {
1287904,
},
["[DNT] Option - Overworked"] = {
1287906,
},
["[DNT] Option - Sad"] = {
1287907,
},
["狼裘毯"] = {
1287909,
},
["宇宙齐射"] = {
1287913,
},
["召唤阿曼尼访客"] = {
1287914,
},
["Cosmetic - Titan Waygate Teleport [DNT]"] = {
1287916,
},
["克服虚空"] = {
1287917,
1287919,
},
["强制创魔者乘骑"] = {
1287920,
},
["Cosmetic - Ofi Staff"] = {
1287928,
},
["连环震地"] = {
1287929,
1287930,
1287931,
1287932,
1288031,
1288032,
1288033,
1288034,
},
["龟壳风暴"] = {
1287936,
1290357,
},
["错误答案"] = {
1287951,
},
["闪电飞跃"] = {
1287954,
1287970,
},
["木制品爱好者"] = {
1287958,
},
["好奇"] = {
1287959,
},
["自然爱好者"] = {
1287960,
},
["植物爱好者"] = {
1287965,
},
["家具爱好者"] = {
1287971,
},
["格罗尔的印记"] = {
1287977,
1288012,
1290337,
},
["地窟传送门"] = {
1287979,
1287981,
1287982,
1287984,
},
["[DNT] Survival Progress"] = {
1288009,
},
["虚无空间求生"] = {
1288010,
},
["蜡雕"] = {
1288011,
1289472,
},
["死疽汲取"] = {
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
["转换1"] = {
1288042,
},
["[DNT] Ice Block - Mount"] = {
1288043,
1288109,
1288113,
1288114,
1288137,
},
["转换2"] = {
1288044,
},
["转换3"] = {
1288045,
},
["孪蛇"] = {
1288401,
1288425,
1292593,
1294225,
1308193,
1308513,
},
["中心冲锋"] = {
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
["能量源"] = {
1288077,
},
["[DNT] Banners of Might - Dissipate"] = {
1288085,
},
["熔岩附魔靴"] = {
1288095,
},
["The Boots are Lava (DNT)"] = {
1288096,
},
["鼹鼠大作战"] = {
1288098,
},
["Scarab Missile Launch (DNT)"] = {
1288100,
1288107,
},
["虚空传送门开启"] = {
1288101,
},
["乌拉特克布道"] = {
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
["虚空传送门关闭"] = {
1288106,
},
["虚空传送门切换"] = {
1288108,
},
["What a Mole Summon (DNT)"] = {
1288110,
1288111,
1288112,
1288116,
},
["查看符文"] = {
1288122,
1288187,
},
["乌拉特克的回响"] = {
1288125,
1298876,
},
["乌拉特克之怒"] = {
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
["号角之盾"] = {
1288178,
1288180,
},
["Cancel Aqir Special Abilities (DNT)"] = {
1288186,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun"] = {
1288188,
},
["菲莉帕的友谊形态"] = {
1290351,
},
["重随"] = {
1288210,
1300040,
},
["空中制动"] = {
1288217,
},
["沃尔多的疣术"] = {
1288218,
},
["空中悬停"] = {
1288224,
},
["[DNT] Despawn Periodic"] = {
1288238,
},
["[DNT] Cursed Curios - Simulate NHS Choices"] = {
1288239,
},
["霍格之饥"] = {
1288241,
1290342,
},
["[DNT] NHS Controller Start"] = {
1288256,
},
["小行星带"] = {
1288257,
},
["设置生命值25-45"] = {
1288258,
},
["穆戈尔的粉碎宝珠"] = {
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
["精魂充能"] = {
1288300,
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
["木制玩具"] = {
1288310,
},
["酥脆羊肉沙拉碗"] = {
1288312,
},
["conversation {DNT}"] = {
1288313,
1289742,
1289959,
1290190,
1290495,
},
["花卉盆景"] = {
1288315,
},
["Latch (DNT)"] = {
1288316,
},
["咔啡苹果酒"] = {
1288317,
},
["迷人的坐垫"] = {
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
["法力风暴的鱼人末世"] = {
1288323,
1288324,
1288337,
1290349,
},
["Biting Larvae Stomp [DNT]"] = {
1288329,
},
["蛇皮内衬"] = {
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
["指令冲突"] = {
1288369,
},
["幽魂作祟"] = {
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
["狂风充能"] = {
1288452,
},
["[DNT] Thrall Vehicle"] = {
1288453,
1288642,
1290659,
1290668,
1322093,
},
["穿戴装备"] = {
1288454,
},
["取消召唤物"] = {
1288456,
},
["投掷装备"] = {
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
["屈膝"] = {
1288473,
},
["尼比的合同义务援助"] = {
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
["碎石击"] = {
1288484,
1288533,
1288538,
1289092,
1289153,
1289154,
1302772,
1310371,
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
["造火石"] = {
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
["始祖龟武僧的狡诈"] = {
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
["紧急纸杯蛋糕"] = {
1288541,
1288544,
1288570,
},
["失物招领"] = {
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
["轻松骑行"] = {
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
["恐惧威仪"] = {
1288624,
},
["通往联盟住宅区的传送门"] = {
1288631,
},
["通往部落住宅区的传送门"] = {
1288632,
},
["召唤烈毒软泥怪"] = {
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
["排队等待原始壁垒"] = {
1288699,
},
["排队等待注能岩洞"] = {
1288706,
},
["排队等待风暴之怒"] = {
1288707,
},
["[DNT] Aura Removals"] = {
1288708,
},
["排队等待被遗弃的造物"] = {
1288710,
},
["排队等待巨人之怒"] = {
1288714,
},
["排队等待奈萨里奥之影"] = {
1288715,
},
["排队等待虚空之缘"] = {
1288716,
},
["排队等待化身余波"] = {
1288717,
},
["排队等待茏葱织纹"] = {
1288718,
},
["排队等待阿梅达希尔的命运"] = {
1288720,
},
["封存腐化"] = {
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
["排队等待熔火侵攻"] = {
1288750,
},
["[DNT] Reservation"] = {
1288754,
},
["精魂行走"] = {
1292540,
1310216,
1316746,
},
["Inspiration Banner 01 - Trigger Spell on Missile Impact [DNT]"] = {
1288770,
},
["毒液灌注"] = {
1288781,
1288782,
1288783,
1288785,
1288786,
1294756,
1296184,
1305687,
1305688,
1305689,
1307817,
1315065,
1315187,
},
["精华陷阱"] = {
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
["蝰风神像"] = {
1288794,
1288796,
1288797,
1288798,
1313649,
1314550,
1314570,
1314573,
},
["蒙尘的洛阿图腾"] = {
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
["正在调查力量碎片"] = {
1288808,
},
["施放"] = {
1288824,
},
["地窟"] = {
1288825,
},
["腐化精魂"] = {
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
1305004,
1305036,
1310494,
1314214,
},
["已耗尽"] = {
1288858,
},
["护壳已耗尽"] = {
1288859,
1288861,
},
["[DNT] Use Shield"] = {
1288863,
},
["菌丝绽放"] = {
1288875,
},
["[DNT] Scenario: Cursed Keepsake"] = {
1288876,
},
["(DNT) Void Assaults - Hostile Activity"] = {
1288886,
},
["星河虚空矩阵"] = {
1288902,
1296214,
},
["解锁挑战：触须"] = {
1288893,
},
["解锁挑战：受污残骸"] = {
1288895,
},
["解锁挑战：具象"] = {
1288900,
},
["[DNT] Summon Soulcoiler Elite - Summon"] = {
1288909,
},
["[DNT] Summon Soulcoiler Elite - Missile"] = {
1288911,
},
["解锁挑战：增援"] = {
1288912,
},
["悬挂蛛网"] = {
1288913,
1288946,
},
["Ping Sarcophagus Bunny [DNT]"] = {
1288915,
},
["解锁挑战：魔法警钟"] = {
1288916,
},
["解锁挑战：巡逻"] = {
1288917,
},
["解锁挑战：恶毒恩典"] = {
1288918,
},
["解锁挑战：余烬"] = {
1288920,
},
["角落蛛网"] = {
1288922,
1288938,
},
["[DNT] Medium Event Scheduler - Lower"] = {
1288925,
},
["烹饪鱼类"] = {
1288927,
},
["传送至档案馆"] = {
1288928,
},
["Pillar Emerge Effect [DNT]"] = {
1288958,
1289048,
1289054,
},
["清除屏障"] = {
1288959,
},
["暗影格栅区域触发器"] = {
1288960,
},
["Recently Demon Has Been Summoned [DNT]"] = {
1288970,
},
["[DNT] Venom  Creation - Shadow - Multi Summon- ENHANCED"] = {
1288997,
},
["疲惫的蜘蛛"] = {
1289038,
},
["[DNT] Venom  Creation - Blood - ENHANCED"] = {
1289047,
},
["[DNT] 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - Treasure - Got Loot"] = {
1289050,
},
["正在打包"] = {
1289052,
},
["[DNT] Summon Thaze'ala - Annihilation Time"] = {
1289066,
},
["柱子消失视觉效果"] = {
1289070,
1289071,
},
["通用强化喷泉激活"] = {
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
["多头蛇仪式"] = {
1289093,
1289251,
},
["Defense (DNT)"] = {
1289094,
1289095,
1289096,
1289097,
},
["毒氤之纱"] = {
1289098,
},
["雷霆喷吐"] = {
1289587,
},
["[DO NOT USE]Thunder Breathing"] = {
1289110,
},
["天降雷霆"] = {
1289111,
},
["Void Old God Dissolve - Visual - KM"] = {
1289120,
},
["正在研究黑暗粒子"] = {
1289146,
1289150,
},
["乌拉特克的恩赐"] = {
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
["根须生长"] = {
1289166,
1289170,
},
["饰品4已激活"] = {
1289172,
1295028,
},
["饰品3已激活"] = {
1289173,
1295023,
},
["饰品2已激活"] = {
1289174,
1295020,
},
["饰品1已激活"] = {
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
["仪式强化"] = {
1289234,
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
["乌拉特克之牙"] = {
1308808,
},
["返回银月城"] = {
1289222,
},
["多头蛇打击"] = {
1298675,
1298677,
1298683,
},
["[DNT]Blood Stain"] = {
1289233,
},
["[DNT]Bug Juice"] = {
1289235,
},
["精魂祈求"] = {
1289239,
1289245,
},
["爪牙消失视觉效果"] = {
1289247,
},
["[DNT] I Don't Feel So Well..."] = {
1289257,
},
["腐棘奔涌"] = {
1289268,
1289270,
},
["固化毒液"] = {
1289282,
},
["[DNT]Summon Poison"] = {
1289289,
},
["[DNT]Summon Sand"] = {
1289291,
},
["交织步"] = {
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
["发射穿梭射线"] = {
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
["复仇狩猎"] = {
1289350,
},
["显化苦痛"] = {
1289354,
},
["收集住宅固件：繁茂花园树屋大门"] = {
1289359,
},
["收集住宅固件：繁茂花园树屋屋顶"] = {
1289361,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override"] = {
1289368,
},
["正在燃烧"] = {
1289372,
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
["打断施法"] = {
1289398,
},
["[DNT] Conditional Visibility"] = {
1289399,
},
["搅动深渊"] = {
1289400,
},
["腐蚀强化"] = {
1289423,
1292295,
1293602,
},
["提尔的安保圆盘"] = {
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
["委托人："] = {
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
["摆姿势"] = {
1289473,
},
["[DNT] Community Wax Player Choice"] = {
1289474,
},
["捐献社区蜡"] = {
1289475,
},
["领取社区蜡"] = {
1289476,
},
["最近收到的蜡捐献"] = {
1289477,
},
["最近捐献的蜡"] = {
1289478,
},
["[DNT] Wax Cauldron Bunny Donation Trigger"] = {
1289479,
},
["扔进煮蜡锅！"] = {
1289480,
1291573,
},
["[DNT] Wax Cauldron Override"] = {
1289481,
},
["更闪亮！"] = {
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
["精魂向导"] = {
1289508,
},
["[DNT] Hot/Cold - Summon"] = {
1289509,
},
["迅捷安保"] = {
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
["怨灵步"] = {
1289558,
1320553,
},
["[DNT] Jump Attack"] = {
1289559,
},
["怨灵传送"] = {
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
["标记萨尔"] = {
1289576,
1289703,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Firing Burst"] = {
1289581,
},
["[DNT] Artifact Channel"] = {
1289582,
},
["钻地出现"] = {
1289585,
},
["吐息与鲜血"] = {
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
["拿着蜡锅"] = {
1289663,
},
["珍珠装饰"] = {
1289685,
},
["觉醒之缚"] = {
1289696,
1293197,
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
["乌拉特克之嗣"] = {
1289715,
1289770,
},
["[DND] Firework - Blue - Straight or Triburst"] = {
1289719,
},
["更新区域光环与相位转换（恶魔创造者）"] = {
1289720,
},
["[DNT] Summon Large Rock Object"] = {
1289721,
},
["神圣军备"] = {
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
["枯木战熊缰绳"] = {
1289737,
1289799,
},
["铁汁液之握"] = {
1289743,
},
["[DNT] Large Rock Interact [4] Player is Carrying"] = {
1289748,
},
["丰裕宝匣额外拾取"] = {
1289751,
},
["[DNT] Carry-Check Aura"] = {
1289763,
},
["12.0.7 Showdowns - Naigtal - Skiff - End Looping Route"] = {
1289765,
},
["通往托卡的登陆点的传送门"] = {
1289768,
},
["战斗幻容"] = {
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
["收集列王之书"] = {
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
["秘密护送"] = {
1289883,
1289884,
1289885,
},
["[DNT] Balloon Scale - Periodic"] = {
1289887,
},
["秘密护送距离追踪器"] = {
1289893,
},
["[DNT] Toss Hot Wax"] = {
1289905,
1292677,
},
["永恒梦魇"] = {
1289915,
},
["无眠的阿曼尼"] = {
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
["虔诚呼唤"] = {
1289971,
1291558,
},
["唤藤者秽息"] = {
1289925,
1290166,
},
["[DNT] Demonic Language Comprehension"] = {
1289930,
},
["寒冰决意"] = {
1289932,
},
["[DNT] Spilled Wax trigger visual"] = {
1289933,
},
["放置蜡烛"] = {
1289934,
},
["蜡很黏"] = {
1289935,
},
["[DNT] Toss Wax Miss Summon"] = {
1289936,
},
["[DNT] Wax Cauldron Active"] = {
1289952,
},
["[DNT] Speak to Quartermaster"] = {
1289956,
},
["皱巴巴的卷轴"] = {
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
["捕魂者"] = {
1290469,
},
["锅里有蜡！"] = {
1290027,
},
["死疽之握"] = {
1290032,
},
["毒液液滴"] = {
1290033,
},
["剧毒洪流"] = {
1290179,
1299960,
1299967,
1300126,
1300131,
1300142,
1309275,
1309277,
},
["[DNT] Recording Start"] = {
1290048,
},
["被丢弃的药水"] = {
1290049,
},
["受损的遗物"] = {
1290053,
},
["侦察相机"] = {
1290055,
},
["超出范围警告"] = {
1290062,
},
["距离太近警告"] = {
1290087,
},
["精魂解放"] = {
1290093,
},
["[DNT] Pot Pile Visuals"] = {
1290097,
},
["回到最佳范围内"] = {
1290098,
},
["呕吐活蛇"] = {
1290108,
},
["咬一口"] = {
1290111,
},
["12.1 Ula'tek - LS5 - Name Override for Med'jai [DNT]"] = {
1290112,
},
["现在执行“同时摇响两侧的铃铛”"] = {
1290141,
1331085,
},
["同时摇响两侧的铃铛"] = {
1290142,
},
["继续移动"] = {
1290143,
},
["乐盈心扉"] = {
1290148,
1290204,
},
["等待斯罗姆尼尔"] = {
1290158,
},
["更新相位变换和交互"] = {
1290177,
},
["Start Conversation - Laborer 1"] = {
1290182,
},
["乌拉特克的统御"] = {
1290189,
1290193,
},
["Cosmetic - EmoteWave"] = {
1290200,
},
["Light Beacon Event"] = {
1290206,
},
["藤华之韧"] = {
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
["瘴气"] = {
1290231,
},
["[DNT] Candle Pot - Summon"] = {
1290233,
},
["[DNT] Wax Pot Cleanup"] = {
1290234,
},
["满锅！"] = {
1290236,
1290247,
},
["[DNT] Major Event - PushLoot"] = {
1290237,
},
["锅里有灯芯！"] = {
1290238,
},
["蜡太烫了！"] = {
1290239,
},
["[DNT] Wick Pickup Visual"] = {
1290243,
},
["未满的锅！"] = {
1290246,
},
["热灯芯的锅！"] = {
1290248,
},
["冷却的锅！"] = {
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
["正在搜索海藻"] = {
1290262,
},
["体内的恶物"] = {
1290266,
},
["叮当"] = {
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
["锅不烫了！"] = {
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
["盘魂"] = {
1292751,
1292760,
1311788,
1313728,
},
["搜索草丛"] = {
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
["送出礼物02"] = {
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
["熄灭凝结之影"] = {
1290397,
},
["凝结之影光环"] = {
1290399,
},
["[DNT] Imperator Pertinax - Area Trigger - On Player Enter - Ping"] = {
1290404,
},
["法力熔炉物资"] = {
1290406,
},
["爆炸虫卵"] = {
1290408,
},
["冲锋的亚基"] = {
1290412,
},
["剧毒空气"] = {
1290415,
},
["安度因与菲琳的援助"] = {
1290416,
},
["贵族聚会"] = {
1290417,
},
["阿斯塔洛的好奇心"] = {
1290418,
},
["Egg Proc (DNT)"] = {
1290430,
},
["Collect Loot (DNT)"] = {
1290444,
},
["过载传送门"] = {
1290452,
},
["仔细重新校准"] = {
1290457,
},
["[DNT] Ger'Lok Cosmetic Idle"] = {
1290467,
},
["[DNT] Cosmetic Corpse"] = {
1290470,
},
["解开烛芯网"] = {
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
["偷听谈话"] = {
1290501,
},
["倾听"] = {
1290502,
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
["诱变邪雨"] = {
1290548,
1290549,
1290551,
1290562,
},
["二副之盾"] = {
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
["凡图斯符文：潮汐"] = {
1303170,
1303171,
},
["Client Scene (DNT)"] = {
1290563,
1290731,
},
["双连撕咬"] = {
1290570,
1299067,
},
["琥珀胶残渣"] = {
1290572,
},
["正在解开……"] = {
1290580,
},
["已解开！"] = {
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
["不稳定的亡者"] = {
1290632,
1290649,
1290658,
},
["[DNT] Ride Vehicle - SpawnGroup Only"] = {
1290607,
},
["癫狂虫鸣"] = {
1290611,
},
["准备清洗幼崽"] = {
1290615,
},
["明奇的骨哨"] = {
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
["瞬间冻结"] = {
1290646,
},
["测量隐形力场"] = {
1290653,
},
["毒液气泡"] = {
1290655,
},
["标签 - 抓捕阶段（延迟）"] = {
1290657,
},
["召唤小动物生物"] = {
1290660,
},
["潜入 -> 钻出"] = {
1290661,
},
["[DNT] Remove Agility Course Auras"] = {
1290664,
},
["建立系缚"] = {
1290665,
},
["卵簇喷吐"] = {
1290666,
1290676,
1290723,
1290960,
},
["[DNT] Fake You Guardian Aura - Horde"] = {
1290670,
},
["系缚测试完毕"] = {
1290677,
},
["复仇嘶鸣"] = {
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
["伊米拉的隐形术"] = {
1290707,
},
["闪现新星"] = {
1290711,
1290740,
1290742,
1290743,
1292793,
1292794,
1296021,
1296025,
},
["不稳定的能量核心"] = {
1290730,
},
["通往闪霜战地的传送门"] = {
1290741,
},
["<DNT> Play Intro"] = {
1290745,
},
["Arator Combat (DNT)"] = {
1290746,
},
["兆吨冲击"] = {
1290775,
},
["Halduron Combat (DNT)"] = {
1290752,
1290772,
},
["学习光束！"] = {
1290759,
},
["[DNT] Candlepot Despawn Ping"] = {
1290763,
},
["蜡烛罐在哪里？"] = {
1290764,
},
["通往穆贾巴山的传送门"] = {
1290765,
},
["切断隐形系缚"] = {
1290768,
},
["通往沃顿的传送门"] = {
1290769,
},
["拿取蜡锅"] = {
1290773,
},
["[DNT] Complete Conversation"] = {
1290776,
},
["[DNT] Pot aura cleanup"] = {
1290784,
},
["小猫扑抓"] = {
1290795,
},
["制作蜡烛！"] = {
1290796,
},
["[DNT] candle making zone trigger visual"] = {
1290799,
},
["奥术偏斜"] = {
1290808,
},
["蕾欧娜的幽灵协调"] = {
1290807,
},
["[DNT] Controller"] = {
1291243,
1292030,
1332652,
1332654,
},
["巢群觉醒"] = {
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
["搭车行"] = {
1290873,
},
["准备飞行"] = {
1290874,
},
["[DNT] Spirit Eagle - Maintain"] = {
1290876,
},
["[DNT] Spirit Eagle - Summon"] = {
1290877,
},
["幽影幽灵协调"] = {
1290886,
1290971,
},
["无违宿命"] = {
1290890,
},
["彻骨之寒"] = {
1290894,
},
["众目睽睽之下起舞"] = {
1290939,
1309902,
1309904,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to Center [DNT]"] = {
1290958,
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
["绝境怒吼"] = {
1290984,
},
["殆希莫斯的投影"] = {
1291025,
},
["显现的朗多雷卷轴"] = {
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
["将圣物置于祭坛"] = {
1291079,
},
["持有圣物：烈焰战刃"] = {
1291090,
},
["[DNT] Cosmetic Cosmic Missile - Complete Scenario"] = {
1291091,
},
["12.0.5 Event - Prop Hunt - Tagged Hider onSpawn"] = {
1291092,
},
["检查圣物"] = {
1291094,
},
["丢弃圣物"] = {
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
["交互假人"] = {
1291131,
},
["风暴环阵"] = {
1319391,
1319392,
1319393,
},
["研究珍藏"] = {
1291155,
},
["渎神仪式"] = {
1291492,
},
["准备抗击！"] = {
1291158,
},
["投掷热汤！"] = {
1291159,
1291443,
},
["当心爆炸！"] = {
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
["标记隐形鹰"] = {
1291165,
},
["12.1 Ula'tek - Temple Traversal - Flightmaster Phase for Eagles [DNT]"] = {
1291166,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to East Entrance [DNT]"] = {
1291171,
},
["捕魂者：释放"] = {
1291178,
},
["深渊援军"] = {
1291221,
},
["迎面重击"] = {
1291241,
1291242,
1291273,
1293159,
1293160,
1293161,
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
["中场下潜"] = {
1291260,
},
["放置黑暗粒子锚点"] = {
1291263,
1291428,
},
["拾取圣物"] = {
1291265,
1291430,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to East Entrance [DNT]"] = {
1291270,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to Hub [DNT]"] = {
1291271,
},
["持有圣物：匕首"] = {
1291272,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Hub [DNT]"] = {
1291279,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Center [DNT]"] = {
1291288,
},
["现实裂隙"] = {
1291303,
1291423,
},
["持有圣物：巨斧"] = {
1291307,
},
["持有圣物：长矛"] = {
1291314,
},
["[DNT] Hour of Need"] = {
1291332,
},
["开启裂隙"] = {
1291333,
1291424,
},
["穿过裂隙"] = {
1291336,
1291337,
1291401,
1291402,
1292912,
1297837,
1297841,
1303679,
},
["光帷披风"] = {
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
["剧毒涌现"] = {
1291397,
},
["锯齿冲锋"] = {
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
["拾取战斧"] = {
1291451,
},
["拾取匕首"] = {
1291453,
},
["酸液倾盆"] = {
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
["破甲猛击"] = {
1291468,
},
["[DNT] Find Walkable Pup"] = {
1291486,
},
["复制幼崽外观"] = {
1291487,
},
["[DNT] Agility Course End - Cover"] = {
1291490,
},
["[DNT]Dead Players Check"] = {
1291493,
},
["灵魂球体"] = {
1291520,
},
["时空发电机"] = {
1291522,
},
["[DNT] Cancel Walkable Pup Only"] = {
1291528,
},
["Slime Encounter 2 Aura for Shadow Adds"] = {
1291529,
},
["猩红坚韧"] = {
1291530,
},
["Slime Encounter 3 Aura for Fire Adds"] = {
1291531,
},
["崭新魂香"] = {
1291532,
1291533,
1291541,
1291550,
1297363,
},
["Collect Full_Layout_Human_Prefab_M01 room"] = {
1291546,
},
["易爆飞羽"] = {
1291559,
1291603,
1291610,
},
["腐蚀灵魂"] = {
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
["传送到魔导师平台"] = {
1291578,
1312047,
},
["蛇裔巨口"] = {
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
["蛇群爆炸"] = {
1291608,
},
["Kill Big Egg - Damage Spell [DNT]"] = {
1291609,
},
["你是最后一个躲藏者！"] = {
1291616,
},
["盘旋精魂"] = {
1291619,
1291620,
1291621,
1300468,
1301487,
1309288,
1309541,
},
["携带圣物箱"] = {
1291623,
1292285,
1292286,
},
["[DNT] Resummon Walkable Pup"] = {
1291639,
},
["复制幼崽载具外观"] = {
1291643,
},
["[DNT] Clone Pup Vehicle - Cover"] = {
1291645,
},
["融入水中"] = {
1291651,
},
["放下蜡锅！"] = {
1291653,
},
["[UNUSE]风暴触媒"] = {
1291654,
},
["设定速度2.5"] = {
1291655,
},
["设定速度10"] = {
1291656,
},
["绿色圆环"] = {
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
["踉跄和昏迷"] = {
1291674,
},
["[DNT] Soul Channel"] = {
1291679,
1291681,
},
["猎人仪式石"] = {
1295897,
},
["[DNT] Blood Elf Orphan Time Paradox 3"] = {
1291684,
},
["盘卷蛇眼"] = {
1297385,
},
["抛光斑彩石"] = {
1301037,
1301039,
},
["盘卷集结"] = {
1291693,
},
["释放蜡烛！"] = {
1291695,
},
["巢主召唤"] = {
1291699,
1291703,
1291707,
1291708,
},
["腐蚀之翼"] = {
1291863,
},
["[DNT] Arcantina Portal Visuals"] = {
1291713,
},
["毒尖长枪"] = {
1291716,
},
["伊卡洛斯突袭"] = {
1291722,
1291765,
1291766,
1291774,
},
["毒蝰之缚"] = {
1291869,
1291878,
1291899,
1303471,
},
["蛇妖凝视"] = {
1302873,
1303469,
},
["祖尔加之咬"] = {
1291726,
},
["喂食山猫鱼"] = {
1291731,
},
["[DNT] Reset Key to Arcantina Cooldown"] = {
1291732,
},
["腐化涌动"] = {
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
["毒液倾泻"] = {
1292032,
},
["明奇"] = {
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
["腐蚀之牙"] = {
1291832,
},
["Ping Minchi [DNT]"] = {
1291835,
},
["腐蚀之凝视"] = {
1291861,
},
["腐蚀鳞甲"] = {
1291862,
},
["[DNT] Create Gear"] = {
1291874,
},
["盘魂者仪式容器"] = {
1307599,
},
["[DNT] Unlock Challenges"] = {
1291897,
},
["黏性丝线"] = {
1291986,
1291995,
1292000,
},
["巨力重击"] = {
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
["稳固打击"] = {
1291929,
1291930,
},
["[DNT] Workshop Ready Aura"] = {
1291936,
},
["卡在锅里了！"] = {
1291937,
},
["蜡烛成型！"] = {
1291947,
},
["[DNT] Crafted Candle visual"] = {
1291948,
},
["[DNT] Candle Pull Success ping"] = {
1291956,
},
["正在通讯"] = {
1291985,
1292496,
1292759,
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
["死兆召引"] = {
1291998,
},
["软泥毒液"] = {
1292007,
},
["[DNT] Cancel the Cancel Aura"] = {
1292014,
},
["[DNT] Reward Treats - 5"] = {
1292026,
},
["[DNT] Reward Treats - 10"] = {
1292027,
},
["拾取探测器"] = {
1292037,
},
["物品栏"] = {
1292038,
1292632,
},
["扶起"] = {
1292043,
},
["放置遥测信标"] = {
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
["系缚屏障"] = {
1292051,
1296065,
},
["腐蚀动量"] = {
1292053,
},
["英勇之力"] = {
1292058,
},
["物品栏移除"] = {
1292061,
},
["剧毒诱饵"] = {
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
["无法安息的遗骸"] = {
1292085,
},
["正在沉睡"] = {
1292086,
1292092,
},
["[DNT] cancel donation channel"] = {
1292090,
},
["Rope [DNT]"] = {
1292097,
},
["[DNT] Shrine Cosmetic"] = {
1292103,
},
["蘑菇投掷"] = {
1292104,
1292105,
1300378,
},
["万奥枢纽记忆"] = {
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
["腐蚀幻影"] = {
1292112,
1292144,
},
["万奥枢纽火花"] = {
1292113,
},
["苦痛风暴"] = {
1292127,
1292128,
1292129,
1292140,
1292146,
1292178,
1292659,
1292663,
},
["腐蚀赫克特"] = {
1292153,
},
["石质翎羽"] = {
1292166,
1303467,
},
["Poison Cloud Obstacle - Area Trigger Visual [DNT]"] = {
1292161,
},
["虔诚回归"] = {
1292162,
},
["Grant Kill Credit: Commission Sculpture [DNT]"] = {
1292187,
},
["始祖龟卷轴"] = {
1292189,
},
["12.0 Max Campaign - Ch 1 - Lightblood - Cosmetic Phase Add"] = {
1292192,
},
["剧毒之力"] = {
1292200,
1298955,
},
["萦绕打击"] = {
1292202,
1298972,
},
["奥术破绽"] = {
1292204,
1298978,
},
["深创裂口"] = {
1292205,
1298984,
},
["喷发瘴气"] = {
1292207,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route"] = {
1292210,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route - Start"] = {
1292216,
},
["冰寒之触"] = {
1292217,
},
["觉醒图腾"] = {
1292218,
1295150,
},
["菌丝网络"] = {
1292221,
},
["重力枷锁"] = {
1293565,
1293843,
},
["奥术牺牲"] = {
1292227,
1295987,
},
["虚空之喉"] = {
1292231,
1293947,
1294004,
},
["蘑菇术"] = {
1292238,
},
["衔尾蛇轮环"] = {
1292249,
1303468,
},
["[DNT] Relic Interact Blocker"] = {
1292259,
},
["拾取沙德拉科之斧"] = {
1292269,
},
["宇宙惊骇"] = {
1292272,
1294643,
},
["盘旋类星体"] = {
1292273,
1294681,
},
["棘藤"] = {
1292274,
1297708,
1297711,
1297720,
},
["弹帽蘑菇群"] = {
1292275,
1297754,
1297755,
1297756,
},
["毒液升降机"] = {
1292276,
1292544,
},
["精华平衡"] = {
1292277,
1297829,
},
["Fire Aura - Boss Emote [DNT]"] = {
1292283,
},
["漂浮气室"] = {
1292288,
},
["残余气泡"] = {
1292290,
},
["[DNT] Reacting"] = {
1292294,
},
["极其锋利的海贝"] = {
1292299,
1308341,
},
["易碎的托加图腾"] = {
1292300,
},
["正在获取精神控制套索"] = {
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
["贾瓦埃的回响"] = {
1292313,
},
["释缚烈焰"] = {
1292323,
},
["拾取雄鹰守望长杖"] = {
1292337,
},
["[DNT] Wake Up"] = {
1292341,
},
["正在拾取长明烈焰火盆"] = {
1292347,
},
["正在拾取七重宣称之冠"] = {
1292351,
},
["吞噬者精神控制 - 套索"] = {
1292354,
1292355,
},
["正在拾取寻路之骨"] = {
1292359,
},
["[DNT] Force Cast Tap List"] = {
1292362,
},
["正在拾取赞贾里倒影之刃"] = {
1292364,
},
["咚咚，谁在敲门呀？"] = {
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
["[DNT] 12.1 Delves - Season 2 - Renown - 01 - Reward Rank 1 - Decor"] = {
1292393,
},
["控制一只吞噬者"] = {
1292408,
},
["夺命奔袭"] = {
1292428,
1292429,
1292430,
1292431,
1292469,
1292529,
1292549,
1292550,
},
["[DNT] Boss Kill"] = {
1292438,
},
["抛鱼"] = {
1292439,
1292440,
1292470,
1292791,
1292792,
1295817,
1295819,
1295821,
},
["吞噬残骸"] = {
1292442,
1292479,
1292483,
},
["[DNT] Relic At Altar"] = {
1292444,
},
["紧勒"] = {
1306132,
1306134,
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
["烈焰火枪"] = {
1292487,
},
["恶心的鱼"] = {
1292490,
1296535,
1296872,
},
["[DNT] Erupt"] = {
1292492,
},
["鱼类探测器"] = {
1292494,
1295448,
},
["召唤精魂"] = {
1292495,
1294565,
},
["上古之矛"] = {
1292500,
1292501,
1292502,
1292504,
1292530,
},
["虚空螺旋"] = {
1292509,
1292511,
},
["混乱闪光光环"] = {
1292516,
},
["[DNT] Vehicle Entrance"] = {
1292520,
},
["[DNT] Create Acid Pool"] = {
1292527,
},
["调查妖术骷髅堆"] = {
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
["改变心智的瘴气"] = {
1292557,
},
["[DNT] Player Inside WMO - Corpse Catcher"] = {
1292559,
1292561,
},
["奈格塔尔孢子"] = {
1292563,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Heavy Damage"] = {
1292565,
},
["正在解除精神控制"] = {
1292584,
},
["[DNT] Hex Pile Knocked Over"] = {
1292589,
},
["装饰性隐形"] = {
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
["加载物品栏"] = {
1292631,
},
["[DNT] Active Participant Check"] = {
1292640,
},
["[DNT] Is Active Participant"] = {
1292641,
},
["麦贾伊的庇护"] = {
1292645,
1292664,
},
["[DNT] Safe Zone"] = {
1292646,
1293535,
1309832,
},
["算了。"] = {
1292658,
},
["[DNT] Ping Shrine"] = {
1292660,
},
["用力猛拉"] = {
1292661,
},
["已传送！"] = {
1292662,
},
["死疽横扫"] = {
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
["急迫传送"] = {
1292680,
},
["[DNT] Fear on Death"] = {
1292681,
},
["惊恐末日"] = {
1292682,
},
["怒火诱饵"] = {
1292689,
},
["Shaja Gives Vial [DNT]"] = {
1292693,
},
["附魔大乱斗"] = {
1292697,
},
["专业搏动"] = {
1292704,
},
["附魔烈焰"] = {
1292740,
},
["Generic Blue - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1292741,
},
["无眠之魂"] = {
1292744,
},
["腐化的影响"] = {
1292776,
},
["埃普变形"] = {
1292784,
},
["内玛变形"] = {
1292785,
},
["盖博变形"] = {
1292786,
},
["埃普被击败"] = {
1292787,
},
["盖博被击败"] = {
1292789,
},
["内玛被击败"] = {
1292790,
},
["诡异火焰"] = {
1292796,
},
["[DNT] 12.0.7 Event - Prop Hunt - Tutorial - Seeker"] = {
1292801,
},
["[DNT] Destroy Crab Tomalley"] = {
1292802,
},
["沙加的祝福"] = {
1292803,
1302381,
},
["[DNT] Sky is Falling - 2"] = {
1292808,
},
["掘地冰爆"] = {
1292826,
},
["[DNT] Sky is Falling - 1"] = {
1292819,
},
["[DNT] Sky is Falling - Aura"] = {
1292821,
},
["抗毒外壳"] = {
1292822,
},
["已冻结"] = {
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
["配重套索"] = {
1292841,
1293095,
1293417,
1293419,
},
["冰霜毒素"] = {
1292844,
},
["放置聚焦锚点"] = {
1292845,
},
["锯齿捕兽夹"] = {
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
["正在连接聚焦锚点"] = {
1292860,
},
["[DNT] Rift Vortex - 2"] = {
1292861,
},
["[DNT] Rift Vortex - Aura"] = {
1292862,
},
["灵落"] = {
1292863,
1305692,
},
["灵质减速"] = {
1292867,
},
["不稳定的精魂"] = {
1292869,
},
["锚点连接"] = {
1292872,
1292877,
1292878,
1293037,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Camera Scene - Waiting to Launch"] = {
1292873,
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
["锚点门廊"] = {
1292888,
},
["猛烈钻击"] = {
1292889,
1292890,
1293004,
},
["控制毒液"] = {
1292892,
},
["变形玩家"] = {
1292909,
},
["可协商契约"] = {
1292996,
},
["[DNT] Jump Back 4 yd"] = {
1293009,
},
["[DNT] Summon Decoy"] = {
1293016,
},
["虚空显现"] = {
1293017,
},
["乌拉特克的嘶鸣祭雨"] = {
1293018,
},
["吞噬者控制中"] = {
1293019,
},
["Corpse Trap - Visual"] = {
1293026,
},
["妖术传送"] = {
1293029,
},
["[DNT] Decoy You"] = {
1293032,
},
["苦痛洪流"] = {
1293043,
1293191,
},
["[DNT] Corpse Trap - 1"] = {
1293047,
1293081,
},
["毒蛇风暴"] = {
1296895,
1296897,
1296899,
},
["反叛之魂"] = {
1293052,
1293055,
},
["加速炸弹"] = {
1293054,
1293056,
1293060,
1293116,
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
["虚空占卜"] = {
1293066,
},
["[DNT] Channeling Wax Cauldron"] = {
1293086,
},
["残余气室"] = {
1293097,
},
["启用灵魂陷阱"] = {
1293114,
},
["向上漂浮"] = {
1293119,
},
["携带赞贾里倒影之刃"] = {
1293120,
},
["跃动"] = {
1293122,
},
["血腥响尾"] = {
1298559,
1304527,
},
["[DNT] Clear Voidspire"] = {
1293124,
1294168,
1295592,
},
["毒蛇唤雷"] = {
1293131,
},
["嗜血之瓶"] = {
1293135,
1293138,
},
["12.0.7 Week 4 Timer Widget (DNT)"] = {
1293152,
},
["[DNT] Push Out Visual"] = {
1293192,
},
["携带沙德拉科之斧"] = {
1293193,
},
["携带雄鹰守望长杖"] = {
1293195,
},
["携带长明烈焰火盆"] = {
1293200,
},
["携带寻路之骨"] = {
1293201,
},
["携带七重宣称之冠"] = {
1293202,
},
["深坠"] = {
1293203,
1293205,
},
["紧攫深渊"] = {
1293212,
1300470,
1300508,
},
["解开魔法结界"] = {
1293215,
1293364,
1293367,
},
["乌拉特克宝珠"] = {
1293216,
},
["劫持漩涡"] = {
1293217,
1293226,
1293328,
},
["组合材料"] = {
1293231,
},
["[DNT] Kill Credit - Destroy Ethereal Tools"] = {
1293234,
},
["[DNT] Destroy Harvester Machine"] = {
1293237,
},
["痛苦之波"] = {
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
["破损的阿曼尼战旗"] = {
1295770,
},
["邪恶实验"] = {
1293338,
1293339,
},
["亡魂反噬"] = {
1293343,
},
["虚空穿刺者"] = {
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
["立即消灭自己 - 毒药"] = {
1293365,
},
["毒液活力"] = {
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
["登堂入室"] = {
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
["掌舵！"] = {
1293430,
},
["召唤托卡"] = {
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
["行刑横斩"] = {
1293457,
},
["开启宝库"] = {
1293463,
},
["踢开"] = {
1293466,
1293469,
},
["与萨泽阿拉同行"] = {
1293470,
1300158,
},
["召唤萨泽阿拉"] = {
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
["哈尔哈达尔精华灌注"] = {
1293498,
},
["卡布波"] = {
1293503,
1293504,
},
["Arcane Beam Generic - [DNT]"] = {
1293531,
},
["火语者的结界"] = {
1293534,
},
["骨球踢击"] = {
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
["溢流黑暗"] = {
1293564,
},
["[DNT] Standing In Fishing Spot"] = {
1293572,
},
["死亡印痕启动器"] = {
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
["乘坐墨尾的加固独木舟"] = {
1293587,
1293590,
},
["[DNT] Abyss Angler - Reward - Scaling"] = {
1293593,
},
["[DNT] Ride Aura"] = {
1293596,
},
["破裂投掷标亮"] = {
1293603,
},
["碎裂投掷标亮"] = {
1293610,
},
["驱散黑暗"] = {
1293614,
},
["长矛"] = {
1293620,
},
["[DNT] Fel Grub Spawn Aura"] = {
1293622,
},
["[DNT] Kill Credit: Find Hatchling"] = {
1293679,
},
["抓取灯芯"] = {
1293680,
},
["[DNT] Freed Candle Channel"] = {
1293683,
},
["[DNT] Floating Candle Visuals"] = {
1293684,
},
["虚假表象"] = {
1293691,
1293707,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Change State"] = {
1293702,
},
["[DNT] Void Stone"] = {
1293703,
},
["循环免疫"] = {
1293713,
1293715,
1293716,
1293717,
1293721,
1293723,
1293725,
},
["救生索"] = {
1293731,
1293759,
},
["[DNT] Lifeline Connection"] = {
1293732,
},
["聆听另一段故事"] = {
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
["邪恶洪流"] = {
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
["修理小艇"] = {
1293797,
},
["毒蛇猛击"] = {
1293825,
1294982,
},
["[DNT] Remove Lifeline Connection"] = {
1293832,
},
["[DNT] Death World"] = {
1293837,
},
["[DNT] Life Shielded Area Trigger"] = {
1293841,
},
["摇晃的独木舟"] = {
1293869,
1294083,
},
["投掷蛆虫"] = {
1293873,
},
["强化之池"] = {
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
["破法者的结界长矛"] = {
1293894,
},
["难度"] = {
1293896,
},
["玩家选择推送"] = {
1293897,
},
["世界难度 - 英雄"] = {
1293898,
1295714,
},
["世界难度 - 史诗"] = {
1293899,
1295715,
},
["12.1 Delves - Fungarians03 - V04 - Taxi: T3 Patrol A"] = {
1293903,
},
["毒裔双子"] = {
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
["等级提升"] = {
1293923,
1298939,
1319504,
1319506,
1333369,
1333371,
1333376,
},
["制造德兹的催吐剂"] = {
1293933,
1293936,
},
["净化毒液"] = {
1293939,
1294829,
1296183,
1296329,
1296336,
1308203,
},
["解谜奖励"] = {
1293943,
},
["Balance Points Mini-Game 07 - Kill Credit to Player Only [DNT]"] = {
1293944,
},
["在左侧添加毒液"] = {
1293951,
},
["在中间添加毒液"] = {
1293952,
},
["在右侧添加毒液"] = {
1293953,
},
["屠戮冲击波"] = {
1293960,
},
["虚空集结"] = {
1293961,
1293963,
1293964,
},
["凋零之瀑"] = {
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
["贪婪之怒"] = {
1294002,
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
["真菌处理器爆炸"] = {
1294049,
},
["哀恸之波"] = {
1294050,
1294394,
1294467,
1294469,
},
["[DNT] Empowerment Tether - Summon"] = {
1294052,
},
["精魂之步"] = {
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
["毒液结界"] = {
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
["“神射手”巴拉特"] = {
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
["被遗忘的炼金术"] = {
1294172,
},
["[DNT] Brazier Aura Trigger"] = {
1294181,
},
["[DNT] Naigtal Fungal Spores VFX"] = {
1294193,
},
["潮汐火花"] = {
1305974,
},
["驱除腐化"] = {
1294216,
},
["[DNT] Ghostly"] = {
1294224,
1310097,
},
["[DNT] Ghostly Slime Puddle"] = {
1294227,
},
["斯索拉克的鲜血"] = {
1294235,
},
["斯索拉克的狂怒"] = {
1294237,
},
["瓦什尼克的混合物"] = {
1294244,
1294250,
},
["灵翼突刺"] = {
1294245,
1305697,
},
["[DNT] Nascent Objectives Passed"] = {
1294249,
},
["[DNT] Exit Stairs Attained"] = {
1294257,
},
["死亡敕令"] = {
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
["黑暗延伸"] = {
1294279,
},
["引魂护符"] = {
1294286,
},
["装饰性治疗引导"] = {
1294294,
},
["猩红胆汁"] = {
1294296,
1294298,
1294306,
1295951,
},
["正在放置圣物"] = {
1294309,
},
["[DNT] Collect Full_Layout_BloodElf_Prefab_S02 Room"] = {
1294317,
},
["[DNT]Arcane Rift Visual"] = {
1294325,
},
["脉动搜寻者之眼"] = {
1296971,
},
["蛇裔骨哨"] = {
1296890,
},
["撕魂毒液"] = {
1297099,
},
["精魂结界"] = {
1306737,
},
["[DNT]Void Infusion"] = {
1294337,
},
["漆黑胆汁"] = {
1294346,
1294355,
1294359,
1294553,
1295949,
},
["切换得分显示"] = {
1294424,
},
["摧毁中央平台"] = {
1294433,
1294434,
1300532,
1301513,
1307268,
1307521,
1312399,
1312411,
},
["攻击蜡锅！"] = {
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
["孢子风暴"] = {
1294464,
},
["[DNT] Vehicle Exit Spell"] = {
1294473,
},
["Fledgling Corpseburster 01 - Summon [DNT]"] = {
1294474,
},
["传染敕令"] = {
1294478,
1294480,
},
["封存腐化追踪器"] = {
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
["医用草药"] = {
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
["复活精魂"] = {
1294556,
1294558,
1294559,
1294560,
},
["刺耳嘶鸣"] = {
1294557,
},
["制作治疗卷轴"] = {
1294564,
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
["乌拉内脏"] = {
1294614,
},
["不可名状的畸魔"] = {
1294616,
},
["压倒毁灭"] = {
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
["剧毒波纹"] = {
1294637,
},
["推进湮灭"] = {
1294641,
},
["[DNT]Arcane Rift"] = {
1294647,
},
["投掷寒冰"] = {
1294649,
1294651,
1294653,
},
["剧毒浪潮"] = {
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
["占位光环"] = {
1294691,
},
["困住哈尔哈达尔"] = {
1294733,
},
["生物被困"] = {
1294734,
},
["玩家被困"] = {
1294735,
},
["可部署"] = {
1294741,
},
["王者不屈之风"] = {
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
["烈毒狂乱"] = {
1294762,
1294764,
},
["Generic: Interact"] = {
1294772,
},
["轰鸣虫群"] = {
1294775,
},
["[DNT]Warlock Visual"] = {
1294781,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Horizontal"] = {
1294783,
},
["结晶石化"] = {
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
["剧毒恶气"] = {
1294797,
},
["12.0.7 Showdowns - Naigtal - Skiff - Enter Phase DISABLED"] = {
1294814,
},
["Skiff Rider Aura - Gun / Repair"] = {
1294817,
},
["苦痛回响"] = {
1295585,
1301407,
1301500,
},
["振响"] = {
1294849,
1294859,
1294876,
1294920,
},
["极寒之爪"] = {
1294851,
1294852,
},
["贬低嘲讽"] = {
1294855,
1295117,
},
["星河震波"] = {
1294858,
},
["Egg Kill Credit [DNT]"] = {
1294863,
},
["Cosmetic - Small Squish [DNT]"] = {
1294865,
},
["战龟"] = {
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
["正在净化"] = {
1294872,
},
["制作治疗卷轴，第二次尝试"] = {
1294885,
},
["暮光唤醒"] = {
1294886,
},
["Skiff Rider Aura - Bomb"] = {
1294891,
},
["鲁玛的感染根除秘卷"] = {
1295253,
},
["龟壳喷火器"] = {
1294908,
},
["无双勇武"] = {
1294905,
},
["丰盛的粮草"] = {
1294926,
1297381,
},
["蛇行烈焰"] = {
1295395,
},
["无双还击"] = {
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
["战龟歼灭"] = {
1294962,
1294974,
},
["Kill Credit x30 (DNT)"] = {
1294970,
},
["洗澡时间"] = {
1294985,
},
["回收的军械"] = {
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
["阿兹塔雷克"] = {
1295038,
1295148,
},
["Cancel Conversations & Update Phase Shift [DNT]"] = {
1295044,
1308570,
1299300,
},
["锚定仪式"] = {
1295056,
},
["躁动水晶"] = {
1295061,
},
["无阶段转换"] = {
1295074,
},
["[DNT] Summon Battery"] = {
1295075,
},
["爆炸感染"] = {
1295082,
1295166,
1299949,
},
["虹吸感染"] = {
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
["南侧前厅"] = {
1295118,
},
["计数"] = {
1295127,
},
["璀璨微光"] = {
1295147,
},
["被遗忘的探索地带"] = {
1295151,
},
["[DNT] Break Targeting + Uninteractible"] = {
1295154,
},
["爪击顺劈"] = {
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
["皮甲"] = {
1295220,
},
["[DNT] Teleport to Siege"] = {
1295241,
},
["注入冰霜的蒸汽"] = {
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
["虚空饥饿者的蒸汽"] = {
1295256,
1295575,
},
["真菌孢子蒸汽"] = {
1295262,
},
["觉醒宿主"] = {
1295263,
1297631,
1297632,
1313131,
},
["毒液中和"] = {
1295265,
},
["切断束缚蒸汽"] = {
1295266,
1295536,
},
["Escape Rope [DNT]"] = {
1295291,
1310526,
},
["逃生绳"] = {
1295292,
1295294,
1310528,
1310529,
},
["进球"] = {
1295293,
1295331,
1299355,
1299362,
},
["法力屏障投射器"] = {
1295295,
},
["震荡波放大器"] = {
1295296,
},
["灵翼羽毛"] = {
1295297,
},
["骨球"] = {
1295299,
1295300,
1295302,
1305887,
1305888,
},
["能量恢复"] = {
1295303,
},
["[DNT] Pause Energy"] = {
1295306,
},
["[DNT] slime prisoner EAB"] = {
1295309,
},
["抵抗！"] = {
1295310,
},
["界外球"] = {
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
["挤压孢子"] = {
1295372,
},
["[DNT] Spore Eject"] = {
1295391,
},
["[DNT] Exit Spore"] = {
1295394,
},
["领地狂乱"] = {
1295399,
},
["终极钳夹"] = {
1295402,
},
["异常本能"] = {
1295403,
},
["斑点鳉鱼"] = {
1295404,
1295412,
},
["剧毒特拉皮鱼"] = {
1295405,
1295413,
},
["乌拉特克蛇头鱼"] = {
1295406,
1295414,
},
["硫磺泥浆鱼"] = {
1295407,
1295415,
},
["盘卷吞星鱼"] = {
1295408,
1295416,
},
["泥污镖鲈"] = {
1295409,
1295417,
},
["被污染的河豚"] = {
1295410,
1295418,
},
["凋零群聚鱼"] = {
1295411,
1295419,
},
["盘卷蛇岛"] = {
1295420,
},
["烈毒钓鱼"] = {
1295421,
1306775,
},
["神殿钓鱼"] = {
1295422,
1306779,
},
["金色海星"] = {
1295424,
},
["剥离"] = {
1295426,
1295427,
},
["[DNT] Summon Wick"] = {
1295438,
},
["消耗鱼"] = {
1295442,
},
["晶棱蝎毒液"] = {
1295446,
},
["恶毒威仪"] = {
1295449,
},
["仲夏传送"] = {
1295458,
1296289,
},
["星系动荡"] = {
1295468,
},
["[DNT] Where Do I Go"] = {
1295461,
},
["传送至贫瘠之地"] = {
1295466,
1297706,
},
["虚空加速剂"] = {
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
["虚空牢笼"] = {
1295496,
1303942,
},
["[DNT] Void Corruption Aura"] = {
1295547,
},
["挖掘枯萎的根块"] = {
1295573,
},
["乌拉特克的专注"] = {
1295582,
},
["[DNT] No Take Candle! [OLD VERSION]"] = {
1295587,
},
["喷射推进"] = {
1295593,
1295594,
},
["虚空切割者"] = {
1295599,
},
["恶意干扰"] = {
1295600,
},
["星云轰炸"] = {
1295602,
1295642,
1295646,
1295648,
1295652,
},
["抱头缠附"] = {
1295604,
1295605,
},
["蜿蜒打击"] = {
1295619,
},
["迷宫探索已激活"] = {
1295616,
},
["暮色坠落"] = {
1295618,
},
["迷宫房间已完成"] = {
1295620,
},
["暖愈二型"] = {
1295625,
},
["迁跃步"] = {
1295631,
1295634,
1295637,
},
["防真菌面具"] = {
1295660,
1295686,
},
["抚慰附魔"] = {
1295662,
},
["上，咬他们！"] = {
1295669,
},
["抓钩箭"] = {
1295677,
},
["[DNT] Pot Retaliate"] = {
1295680,
},
["阿兹塔雷克传送门"] = {
1295693,
},
["获取情报"] = {
1295709,
1301248,
},
["骇入控制台"] = {
1295712,
},
["5分钟消耗"] = {
1295726,
},
["不是懦夫"] = {
1295729,
},
["[DNT] Screen Effect - Legion"] = {
1295746,
},
["[DNT] Screen Effect - Scourge"] = {
1295747,
},
["熵能打击"] = {
1295748,
},
["跨越空间"] = {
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
["剧毒长枪"] = {
1295790,
1295799,
1295800,
},
["瘟疫浪潮"] = {
1306875,
1312427,
},
["衔尾蛇馈赠"] = {
1295803,
},
["喷涌烈焰"] = {
1295806,
},
["科技装置已转移"] = {
1295810,
},
["[DNT] Earthen Hammer Work"] = {
1295813,
},
["正在放置"] = {
1295820,
},
["风暴阵营"] = {
1295827,
},
["弹力弹簧藤"] = {
1295830,
},
["[DNT] Vine Knockback"] = {
1295847,
1295849,
},
["[DNT] Vine Knockdown"] = {
1295850,
},
["困倦毒气"] = {
1295851,
1295877,
},
["松开弹簧藤"] = {
1295853,
},
["孢子沉睡"] = {
1295855,
},
["抓住弹簧藤"] = {
1295871,
},
["霜火连射"] = {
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
["魔导师的法术信函"] = {
1295896,
1303933,
1309638,
},
["全能仪式"] = {
1295898,
},
["爆击仪式"] = {
1295899,
},
["仓促仪式"] = {
1295900,
},
["精通仪式"] = {
1295901,
},
["投影星图"] = {
1295915,
1300236,
1303893,
},
["托卡的多重结界"] = {
1305857,
},
["棱彩飞弹"] = {
1295944,
1295946,
},
["林多尔米的光辉"] = {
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
["元素爆炸"] = {
1309818,
},
["毒素云"] = {
1295955,
1309108,
},
["12.1 Delves - DevouringHost01 - V04 - Slime: Spawn"] = {
1295956,
},
["[DNT] Lindormi's Glow - Enable"] = {
1295957,
},
["迅捷幽灵鹰"] = {
1295958,
},
["[DNT] Pick Up Goober"] = {
1295982,
},
["为我而死"] = {
1298270,
},
["传送到虚影风暴"] = {
1295992,
1295993,
1297765,
1297766,
},
["剧毒命令"] = {
1295996,
},
["12.0 - Housing - Jukebox - Play Song from Criteria"] = {
1295999,
1296038,
},
["命令野兽"] = {
1296000,
},
["孢子飞弹"] = {
1296007,
},
["水豚屏障"] = {
1296032,
},
["亚基的诅咒"] = {
1296548,
1296549,
1296669,
1296903,
1296910,
1297366,
1312692,
},
["关闭点唱机"] = {
1296044,
1296074,
},
["临时屏障"] = {
1296064,
},
["武装远程引爆器"] = {
1296075,
},
["遥测转移"] = {
1296082,
},
["齐射协议"] = {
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
["安放远程引爆器"] = {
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
["强制装备阿曼尼长矛"] = {
1296142,
},
["Battle-Ready Amani Name Override [DNT]"] = {
1296144,
},
["被追猎"] = {
1296161,
},
["触发引爆器"] = {
1296194,
1297375,
},
["士兵的骄傲"] = {
1296209,
},
["死疽突袭"] = {
1296213,
1296229,
1296230,
1296387,
1296436,
},
["嘶嘶食腐"] = {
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
["无情加剧"] = {
1296227,
1296228,
},
["[DNT] Throw Umbral Attuning Shard"] = {
1296232,
},
["数据传输"] = {
1296233,
},
["[DNT] Kill Credit Unused"] = {
1296234,
},
["爆炸惊喜"] = {
1296235,
1296245,
1296249,
1297625,
},
["按键绑定"] = {
1296236,
},
["闪避与时机"] = {
1296237,
},
["识别消耗品"] = {
1296239,
},
["生命、屏障和治疗"] = {
1296240,
},
["能量和集中值"] = {
1296241,
},
["敌人增援"] = {
1296242,
},
["防御和规避伤害"] = {
1296246,
},
["粉碎铁锹"] = {
1296251,
1296252,
},
["召唤卵"] = {
1296281,
},
["[DNT] Tortollan Collectible Visual"] = {
1296287,
},
["传送到东部王国"] = {
1296288,
1297353,
},
["(DNT) Showdowns"] = {
1296293,
},
["哈尔哈达尔防火墙协议"] = {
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
["挥镰之刃"] = {
1296318,
1296366,
1296388,
},
["脱屑毒液"] = {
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
["准备撤离"] = {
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
["喷发躯壳"] = {
1296391,
},
["刺击长矛"] = {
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
["脱屑软泥"] = {
1296415,
1299149,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - Grapple - level 1 (and 2)"] = {
1296421,
},
["基希克斯的毁灭之力"] = {
1296435,
1296437,
},
["[DNT] Observation"] = {
1296442,
},
["赛猪肉"] = {
1296449,
},
["植物蛋白"] = {
1296450,
},
["神秘蘑菇"] = {
1296454,
1296457,
1296517,
},
["躁动锁定"] = {
1296458,
1296459,
},
["阿斯塔洛的苦痛"] = {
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
["中和的毒液块"] = {
1296472,
},
["阿斯塔洛的标记"] = {
1296474,
},
["死灵渐显"] = {
1296477,
},
["神秘迅捷"] = {
1296480,
},
["神秘精准"] = {
1296485,
},
["神秘迟缓"] = {
1296487,
},
["复活的躯壳"] = {
1296490,
},
["窃魂强化"] = {
1296492,
1296552,
1296587,
},
["光帷帷幕"] = {
1296516,
},
["住宅区"] = {
1296528,
1319119,
1319120,
},
["节点传送门"] = {
1296530,
},
["风暴水域"] = {
1296538,
},
["卵克隆体消失"] = {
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
["连绵武律"] = {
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
["乌拉特克之信念"] = {
1296714,
},
["血腥陷阱"] = {
1296727,
},
["倒计时中！"] = {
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
["变幻的原型毒液"] = {
1297011,
},
["尖牙奔涌"] = {
1296884,
},
["虚空残影"] = {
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
["奥能积蓄"] = {
1296930,
},
["斯托颂天气控制器"] = {
1296939,
},
["阴云"] = {
1296941,
},
["莫尔扎希的命令"] = {
1296975,
1297022,
1297024,
},
["眼瞳扩张"] = {
1296976,
},
["原型毒液"] = {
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
["装备不良！"] = {
1297020,
},
["净化毒液喷发"] = {
1297021,
1297215,
},
["安放传送器"] = {
1297023,
},
["饥饿！"] = {
1297032,
},
["Light - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1297039,
},
["[DNT] End Cutscene - Update Zone Auras and Phase Shift"] = {
1297040,
},
["光帷手持道标"] = {
1297041,
},
["点燃的暗影火炬"] = {
1297043,
},
["点燃的幽影火炬"] = {
1297044,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Hovering Orb"] = {
1297057,
},
["闪现新星驱散"] = {
1297059,
},
["[DNT]Arena Trigger Visual"] = {
1297072,
},
["阿曼尼灵魂"] = {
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
["永恒联结"] = {
1297317,
1297320,
1297326,
1303519,
1303523,
},
["狩猎：折磨"] = {
1297318,
1311952,
},
["秘法爆发"] = {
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
["灵魂枷锁"] = {
1307800,
1307803,
},
["[DNT] 12.0.7 Showdowns - Ch1 Q03 - Final - Kill Credit"] = {
1297383,
},
["全能之眼"] = {
1297386,
},
["爆击之眼"] = {
1297387,
},
["急速之眼"] = {
1297388,
},
["精通之眼"] = {
1297389,
},
["引导奥术能量"] = {
1297390,
},
["大开杀戒"] = {
1297414,
1298343,
1298344,
1299540,
1299592,
1301227,
},
["跟随飞行路线——创始者之角"] = {
1297419,
},
["跟随飞行路线——烈风海岸"] = {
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
["In Founders Point (DNT)"] = {
1297444,
1297452,
},
["重归安宁"] = {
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
["霜心毒液"] = {
1298011,
1298137,
1305912,
1305914,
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
["注入虚空"] = {
1297591,
},
["[DNT] Spell Override - Infuse with Void"] = {
1297592,
},
["[DNT] Dummy Cast"] = {
1297595,
},
["丰饶神龛"] = {
1297609,
1297610,
},
["延迟死亡"] = {
1297618,
},
["一击必杀"] = {
1297621,
},
["黯淡的灵魂宝石"] = {
1297635,
},
["[DNT] Climb Ladder override"] = {
1297640,
},
["受过爬梯教育"] = {
1297643,
},
["联合防御"] = {
1297644,
1297645,
1297646,
1300175,
},
["延烧之火"] = {
1314061,
},
["哈谢仪式"] = {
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
["惩罚挥击"] = {
1297675,
1297677,
},
["惩罚之力"] = {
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
["下水"] = {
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
["治疗波图腾"] = {
1297764,
},
["[DNT] Abundance - Area Trigger"] = {
1297768,
},
["丰饶 - 飞弹"] = {
1297770,
},
["[DNT] Abundance - Area Trigger Visual"] = {
1297771,
},
["唤醒灵魂守卫"] = {
1297772,
},
["骤裂"] = {
1297779,
1297780,
1297781,
},
["受制"] = {
1297785,
},
["丰饶，何其荣耀！"] = {
1297788,
1299207,
},
["盘魂者的共鸣"] = {
1297789,
1297949,
1297950,
1298033,
1298061,
1298062,
1298063,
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
["抓钩技巧"] = {
1297804,
},
["[DNT]Shield Visual"] = {
1297805,
},
["钝顿的异形"] = {
1297815,
},
["宠物保护免疫"] = {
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
["摧毁蛇卵"] = {
1297850,
},
["光帷抓钩射击"] = {
1297853,
1302777,
},
["[DNT] Interact Blocker"] = {
1297855,
},
["击破孢子浮标"] = {
1297857,
},
["可击破孢子浮标"] = {
1297858,
},
["虚空迷乱"] = {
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
["丰裕满盈"] = {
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
["致死流血"] = {
1297918,
},
["[DNT] Beach ball visual"] = {
1297927,
},
["饱腹"] = {
1297945,
},
["轻盈落地"] = {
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
["爆裂蟾毒"] = {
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
["幻影孢子毒素"] = {
1298052,
1298149,
1305920,
1305924,
},
["召唤地下堡机器人8002型"] = {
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
["简斯拉泽，灵魂之牙"] = {
1305366,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Missile Targeting Aura"] = {
1298086,
},
["搬运阿曼尼路障木料"] = {
1298088,
},
["测试主平台破坏"] = {
1298096,
},
["[DNT] Generic Timer (30 sec)"] = {
1298098,
},
["被大副内玛的船员征召"] = {
1298099,
},
["[DNT] Generic Timer Expired"] = {
1298100,
},
["Kill Credit x1 (DNT)"] = {
1298129,
},
["[DNT] Generic Timer (3 mins)"] = {
1298136,
},
["精英监工"] = {
1298148,
},
["精英幻影 - 黑星军团"] = {
1298150,
},
["精英幻影 - 迁跃骑手"] = {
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
["鳞裔先驱之笛"] = {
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
["能量汲取"] = {
1298227,
1303899,
},
["鱼腥反噬"] = {
1298228,
},
["瓦尔世界任务"] = {
1298232,
},
["奈格塔尔世界任务"] = {
1298233,
},
["[DNT] Quest Complete: World Boss Heroic - Val"] = {
1298234,
},
["[DNT] Quest Complete: World Boss Heroic - Naigtal"] = {
1298235,
},
["冰川指令"] = {
1298248,
},
["穿刺指令"] = {
1298249,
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
["凋零撕裂"] = {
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
["双重撕咬"] = {
1298361,
1301065,
},
["毒液屏障"] = {
1298372,
},
["盘卷祭坛亵渎"] = {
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
["阅读阿曼尼石板"] = {
1298382,
1303897,
},
["腐化毒素"] = {
1298395,
},
["保护者壁垒"] = {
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
["腐蚀凯旋"] = {
1298432,
},
["魔精迸发"] = {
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
["水花飞溅！"] = {
1298522,
1298523,
1304370,
},
["弹跳2"] = {
1298524,
},
["[DNT] Beach ball charge 2"] = {
1298525,
},
["碰碰船"] = {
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
["分叉吐息"] = {
1298603,
},
["小洛慢游"] = {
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
["哈谢战令"] = {
1298647,
1298656,
},
["Dezi's Emetic Created - Push Loot [DNT]"] = {
1298652,
},
["传送到奈格塔尔"] = {
1298653,
1298655,
},
["传送到瓦尔"] = {
1298657,
1298658,
},
["飞斧弹幕"] = {
1298668,
1298669,
1298670,
1298762,
1298765,
},
["残余丧钟"] = {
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
["鲁玛的传送卷轴"] = {
1298793,
1299297,
},
["迷失"] = {
1298796,
1313487,
},
["狂躁毒液"] = {
1298812,
},
["方阵冲锋"] = {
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
["托克贾拉的祝福"] = {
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
["哄骗现身"] = {
1298904,
},
["回旋炮"] = {
1298926,
},
["同步响尾"] = {
1298931,
1298935,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: Talk to Me + Area Trigger"] = {
1298937,
},
["被钝顿了"] = {
1298943,
1299019,
},
["镰尾"] = {
1298949,
},
["正在钝顿"] = {
1298950,
},
["壳州老窖195"] = {
1298954,
},
["说服罗曼斯"] = {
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
["弹簧步符文"] = {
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
["强化协议"] = {
1298989,
},
["改装的影接项圈"] = {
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
["血怒风暴"] = {
1299025,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Summon"] = {
1299028,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Interact, Missile"] = {
1299029,
},
["传说前有单挑：阿兹塔雷克"] = {
1299041,
1299681,
},
["乌拉特克的壁垒"] = {
1299043,
},
["濒死喘息"] = {
1299053,
1299080,
},
["混乱坠击"] = {
1299077,
1299078,
},
["装饰 - 坐骑特殊动作（有目标）"] = {
1299097,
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
["凶猛飞跃"] = {
1299125,
1299133,
},
["12.1 Delves - HexTrolls01 - V04 - Rune Chest: Targeting"] = {
1299152,
},
["净化之焰目标"] = {
1299183,
1299198,
1299229,
1299231,
},
["为我而杀！"] = {
1299217,
},
["佩佩装饰"] = {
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
["丰饶 - 回转飞弹"] = {
1299254,
},
["冷酷处斩"] = {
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
["第二阶段视觉"] = {
1299304,
},
["Quest Completion Clone Event Spell - Ruma's Satchel Teleport VFX [DNT]"] = {
1299305,
},
["仲夏烟花秀"] = {
1299311,
1299912,
1299928,
},
["[DNT] Cleansing Progress in Scenario"] = {
1299312,
},
["查看矛刺之门"] = {
1299319,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: End Second Taxi"] = {
1299320,
},
["踢球"] = {
1299338,
},
["正在收割"] = {
1299380,
1308936,
},
["召唤丰裕宝藏"] = {
1299386,
1299387,
1299388,
},
["眼镜蛇利牙"] = {
1299389,
},
["携带长杖"] = {
1299394,
},
["破袭"] = {
1299405,
},
["眼镜蛇顺劈"] = {
1299409,
},
["[DNT] Val - Impotus - Post-Questline Title Change"] = {
1299412,
},
["修复结界。"] = {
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
["晶格系缚"] = {
1299457,
1299458,
1299543,
},
["雨伞柜台"] = {
1299459,
},
["阶段控制器"] = {
1299471,
},
["首领阶段间恢复生命值"] = {
1299472,
},
["首领阶段生命值归零"] = {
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
["生物词缀"] = {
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
["碎冰打击"] = {
1299493,
1299494,
},
["暗物质主宰"] = {
1299496,
1299497,
},
["逐日者万奥枢纽模型"] = {
1299503,
1300727,
},
["远古审判"] = {
1299506,
},
["真菌人幼体"] = {
1299508,
},
["光帷炉石道标"] = {
1299514,
},
["光帷召回道标"] = {
1300188,
1300189,
},
["烈毒之心"] = {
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
["丰裕晦幽铸币"] = {
1299537,
},
["丰裕同伴经验"] = {
1299553,
},
["丰裕装饰"] = {
1299554,
},
["丰裕物资"] = {
1299555,
},
["沥血注气"] = {
1299572,
},
["受诅土地与水域"] = {
1299580,
},
["[DNT] Kite Ping"] = {
1299599,
},
["汇聚毒药"] = {
1299619,
},
["祈求"] = {
1299673,
1299722,
},
["聚饮酒馆"] = {
1299690,
},
["释放阿曼尼精魂"] = {
1299704,
1299706,
1299708,
1299709,
1299712,
1299747,
1299748,
},
["数据解密模拟器"] = {
1299723,
},
["盘魂者诅咒"] = {
1303159,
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
["剧毒孵化"] = {
1299759,
1299760,
1299761,
1299762,
1299763,
1300011,
},
["蛇母恩赐"] = {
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
["从受诅信物传送返回"] = {
1299774,
},
["巨熊暴袭"] = {
1299828,
1299955,
1299959,
1300045,
1300769,
1304641,
1305055,
},
["星火漩涡"] = {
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
["投掷圆盘"] = {
1299903,
},
["邪能秘术：噬灭专精已选"] = {
1299931,
},
["复仇猛攻"] = {
1299940,
},
["灼燃火核"] = {
1299975,
},
["乌拉特克头部潜入"] = {
1299977,
},
["不朽缠绕"] = {
1299988,
1300514,
1300521,
1300524,
1300976,
1301030,
1303157,
},
["电涌熔断"] = {
1299991,
},
["Cosmetic - UseStanding Breakable (Holy)"] = {
1300007,
},
["召唤加尔冯"] = {
1300041,
},
["被加尔冯看守"] = {
1300042,
1300159,
},
["召唤莱塔卡"] = {
1300056,
},
["莱塔卡幻影的温暖"] = {
1300057,
1300160,
},
["乌拉特克蛇怪"] = {
1300061,
},
["暗影棋局"] = {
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
["猎影诡谋"] = {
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
["保持召唤：测试"] = {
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
["软泥践踏"] = {
1300166,
},
["凡图斯符文：腐沼"] = {
1300173,
1300174,
},
["角色扮演聊天气泡"] = {
1300208,
1302719,
1302722,
},
["[DNT] Talking Head Conversation Root of Survival"] = {
1300213,
},
["元素奔涌"] = {
1300219,
},
["钻地之震"] = {
1300227,
1300228,
},
["暗化"] = {
1300246,
},
["黑暗绽放"] = {
1300260,
1300261,
},
["Ohn'ahran Plains Endeavor [DNT]"] = {
1300295,
},
["投下巨卵"] = {
1300324,
},
["贪婪的厄鳞"] = {
1300325,
1303405,
},
["埃基尔松的印记"] = {
1300348,
1313723,
1313740,
},
["[DNT] Send Soul"] = {
1300363,
},
["冷厉骑手的力量"] = {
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
["风暴将临"] = {
1300374,
1300376,
1301993,
1304644,
},
["空虚的警戒者"] = {
1300386,
},
["试炼证明"] = {
1300397,
},
["充能唾液"] = {
1301229,
1301552,
},
["[DNT] Vine Grip Movement Force"] = {
1300421,
},
["削切利刃"] = {
1300463,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Spawn, FX"] = {
1300476,
},
["孢子俯冲"] = {
1300482,
},
["渗流的淤泥"] = {
1300486,
},
["[DNT] Showdowns - Val - Ch1 Q03 - On Abandon (JTL)"] = {
1300487,
},
["[DNT] Ping Soul Guardian"] = {
1300492,
},
["怨毒狩猎"] = {
1300503,
1308781,
},
["传送到第3阶段起点"] = {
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
["[SNT] 咸味纪念品"] = {
1300542,
},
["系紧"] = {
1300547,
1300555,
1300558,
1300574,
1300577,
1300651,
},
["赐予的恩典"] = {
1300559,
},
["踢击"] = {
1300560,
},
["恩典飞弹"] = {
1300572,
},
["微醉"] = {
1300575,
1303890,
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
["凝雨"] = {
1300642,
},
["取消关联任务"] = {
1300645,
},
["战意满弦"] = {
1300670,
},
["[DNT] Mosquito Cosmetic"] = {
1300673,
1303889,
},
["怒火坚盾"] = {
1300681,
},
["[DNT] Reform Boss Cosmetic"] = {
1300683,
1305417,
},
["浴血责罚"] = {
1300690,
},
["荷枪实弹：爆炸射击"] = {
1300701,
},
["暗影鞭笞者"] = {
1300702,
},
["测试移除卵"] = {
1300741,
},
["[DNT] Place Tomalley"] = {
1300745,
},
["召唤迫近恩典"] = {
1300756,
},
["标记迫近恩典"] = {
1300757,
},
["[DNT] Self-Stacking Slow"] = {
1300788,
},
["[DNT] Self-Stacking Slow (vehicle hierarchy target)"] = {
1300790,
},
["钻圈"] = {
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
["污秽打击"] = {
1300803,
},
["[DNT] Open Player Choice"] = {
1300826,
},
["熄灭熏香"] = {
1300836,
},
["测试幽魂盘卷位置"] = {
1300845,
},
["[DNT] Scenario Paused"] = {
1300852,
},
["[DNT] Offered Escape"] = {
1300854,
},
["腐蚀生命力"] = {
1300869,
1300879,
1301021,
1301025,
1301026,
1301027,
1301029,
},
["毒牙仪式"] = {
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
["重新配置中……"] = {
1300889,
},
["净化的生命力"] = {
1300906,
1302857,
1302859,
1303134,
1303138,
1303148,
1314094,
1314095,
},
["消耗生命力"] = {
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
["猩红洪流"] = {
1300980,
1300982,
1300997,
1308540,
},
["竞技场面具"] = {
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
["猩红之池"] = {
1301052,
},
["[DNT] Reapply Splash!"] = {
1301055,
},
["成就死亡之触"] = {
1301056,
},
["召唤固态蛇毒"] = {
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
["八重蚀日"] = {
1301108,
1305870,
1305873,
1310731,
},
["[DNT]Impact Check"] = {
1301109,
},
["冥河怒嚎"] = {
1301110,
},
["[DNT] Jump Back 4 yd (high)"] = {
1301134,
},
["猩红收割"] = {
1301136,
1301137,
1301138,
},
["渎圣飞升"] = {
1301295,
1329236,
},
["饥血会众"] = {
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
["暗影蜕皮"] = {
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
["烈毒献祭"] = {
1301192,
1301631,
1301646,
1301652,
},
["听好！"] = {
1301228,
1302370,
},
["[DNT] Promoter Credit"] = {
1301238,
1319153,
},
["塞塔里斯的痛楚"] = {
1301245,
1301254,
1301256,
},
["圣光的选民"] = {
1301244,
1313959,
1313960,
1313961,
1313962,
},
["[DNT] Miniboss Totem Interact"] = {
1301246,
},
["腐蚀恩赐"] = {
1301266,
1304849,
1306440,
1310675,
1311162,
1311607,
},
["腐蚀法典"] = {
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
["染血利爪"] = {
1301286,
},
["加亚莱的精魂"] = {
1301289,
1301344,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Entrance: Cancel Aura"] = {
1301297,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Midpoint: Cancel Aura"] = {
1301302,
},
["高空惊魂"] = {
1301304,
1301323,
1301325,
1301327,
1313538,
1321888,
1329772,
},
["[DNT] Boss Controller"] = {
1301306,
1314903,
1314906,
},
["[DNT] Arena Controller"] = {
1301307,
},
["幽闭惊魂"] = {
1301310,
1301565,
1301929,
1301931,
1301932,
1301933,
},
["砍倒"] = {
1301350,
1301353,
},
["召唤魔物"] = {
1301360,
1301363,
1301364,
1301365,
1322493,
},
["阿曼尼战盾"] = {
1301376,
1301380,
1301394,
},
["[DNT] Free Miniboss"] = {
1301377,
},
["饥饿追猎"] = {
1330111,
},
["[DNT] Bumper Blocker"] = {
1301399,
},
["切骨者"] = {
1301413,
1301416,
1301507,
1301508,
1301509,
},
["醉火连天"] = {
1301417,
},
["[DNT] Large Rock Interact [3]"] = {
1301473,
},
["飞火传酒"] = {
1301477,
},
["受诅矿脉"] = {
1301480,
},
["受诅辉熠银矿"] = {
1301486,
},
["受诅耀辉铜矿"] = {
1301492,
},
["受诅幽影锡矿"] = {
1301494,
},
["过载受诅矿脉"] = {
1301495,
},
["毒液生成"] = {
1301498,
},
["[DNT] Spawn Ignedus"] = {
1301502,
},
["虚空虫群"] = {
1301511,
1301793,
1301794,
1302096,
1302098,
1310729,
},
["黑暗蜕变"] = {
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
["汇聚毒液箭"] = {
1301595,
},
["洞窟障壁"] = {
1301577,
1301578,
1301579,
1301580,
1301582,
1301583,
1301584,
1301585,
},
["松动的牙齿"] = {
1301586,
},
["蛛影惊魂"] = {
1301593,
1301594,
1329771,
},
["开始幽森仪式"] = {
1301596,
1301597,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 2. Aura"] = {
1301610,
},
["爆燃酒渣"] = {
1301619,
},
["受诅草药"] = {
1301643,
},
["受诅白银叶"] = {
1301647,
},
["受诅艾泽之根"] = {
1301649,
},
["受诅法力百合"] = {
1301651,
},
["受诅血艳蓟"] = {
1301654,
},
["受诅宁心花"] = {
1301655,
},
["过载受诅草药"] = {
1301657,
},
["[DNT] Pathway Rock Bumper FX"] = {
1301660,
},
["守门员"] = {
1301666,
1301671,
1301687,
},
["血色猎杀"] = {
1301674,
1305801,
1305802,
1305805,
1305808,
},
["圣佑箴言"] = {
1301732,
1301739,
},
["浮空视野"] = {
1301740,
},
["[DNT] Spawn Health Pickup - 3"] = {
1301801,
},
["心脏防御"] = {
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
["勇士咆哮"] = {
1301848,
},
["嗜血飞斧"] = {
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
["营救宠物"] = {
1301889,
1323513,
},
["[DNT] Recently Dreadmarched Aura"] = {
1301895,
},
["恢复腐化"] = {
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
["来吧，阿曼尼！"] = {
1302036,
},
["生成节点"] = {
1302041,
},
["Test Thisalee And Zen'Tabra Scene (DNT)"] = {
1302044,
},
["血腥反刍"] = {
1302047,
},
["特提乌斯"] = {
1302055,
},
["[DNT] Venom Pool"] = {
1302058,
},
["塞昆德斯"] = {
1302060,
},
["普利穆斯"] = {
1302061,
},
["[DNT] Darkness - Room Atmosphere"] = {
1302074,
},
["正在踢飞……"] = {
1302080,
},
["游荡的精魂"] = {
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
["呱！"] = {
1302099,
},
["|cnIQ4:晦暗虚空核心|h|R"] = {
1302116,
},
["[DNT] Check Totals"] = {
1302125,
},
["[DNT] Cleanse Corruption"] = {
1302126,
},
["害羞！"] = {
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
["零食！"] = {
1302149,
1302150,
1302159,
1302163,
},
["哈谢遁去"] = {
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
["12.1 Delves - Ethereals02 - V04 - Ula'tek Poison Pool, Summoned, Electrified: Spawn [FX]"] = {
1302188,
},
["放置多头蛇诱饵"] = {
1302234,
},
["Key to the Arcantina - KM Test [DNT]"] = {
1302235,
},
["祈祷"] = {
1302243,
},
["万奥宝典"] = {
1302265,
},
["夺命使徒"] = {
1302277,
},
["困惑"] = {
1302282,
1306667,
},
["折磨涌动"] = {
1302287,
1302289,
},
["虹吸弱者"] = {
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
["虚空编织"] = {
1302335,
},
["[DNT] Club Promoted"] = {
1302373,
},
["[DNT] Remove Auras from Vehicle"] = {
1302377,
},
["造访海底酒馆！"] = {
1302395,
1302396,
},
["Generic - Kneel (Dismount, breaks on movement/combat/damage, Channeled) [DNT]"] = {
1302483,
},
["冥河爆发"] = {
1302487,
},
["我们都会飘"] = {
1302494,
},
["乌拉特克之羁绊"] = {
1302504,
1302505,
1303189,
1303347,
},
["瓦莉拉的讲述"] = {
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
["幽冥之暗"] = {
1302519,
},
["瘟疫泡沫浪潮防护"] = {
1302520,
},
["[DNT] Corruption Stacks Hack Aura"] = {
1302523,
},
["12.1 Delves - HexTrolls01 - V04 - Rune, Intro: Interact [no cast]"] = {
1302531,
},
["获得腐化"] = {
1302546,
},
["导管"] = {
1302550,
},
["<DNT> 100"] = {
1302575,
},
["剧毒黏液"] = {
1302686,
1303473,
1319270,
},
["<DNT> 200"] = {
1302579,
},
["受诅毒药"] = {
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
["暮光帷幕"] = {
1302590,
1302592,
},
["瘴气喷泉"] = {
1302831,
1302840,
1303476,
},
["邪恶冲锋"] = {
1302619,
},
["刺击冲锋"] = {
1302645,
1302649,
1302658,
},
["乌拉特克的祝福"] = {
1302646,
},
["离开故事"] = {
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
["不稳定腐化"] = {
1302757,
1314093,
},
["狂火"] = {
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
["腐臭陷阱"] = {
1302794,
1302795,
1302796,
},
["集中光束"] = {
1302809,
1302811,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: FX"] = {
1302821,
},
["洛阿封锁"] = {
1302823,
},
["[DNT] Visible"] = {
1302830,
},
["[DNT]Fire Venom Orbs"] = {
1302839,
},
["剧毒灼烧"] = {
1302842,
},
["[DNT] Apply Small Magnet"] = {
1302851,
},
["洛阿封锁：哈尔拉兹"] = {
1302860,
},
["洛阿封锁：埃基尔松"] = {
1302861,
},
["洛阿封锁：加亚莱"] = {
1302862,
},
["洛阿封锁：纳洛拉克"] = {
1302863,
},
["穿刺裂隙"] = {
1302872,
},
["驾，骡子！"] = {
1302879,
},
["烈毒咆哮"] = {
1302884,
1302917,
},
["[DNT] Impotus Cage Despawn"] = {
1302889,
},
["[DNT] Swap Brazier Model to On"] = {
1302912,
},
["正在点燃加亚莱火盆"] = {
1302928,
1308381,
},
["辉光壁垒"] = {
1302952,
},
["扭动监视者"] = {
1302965,
},
["<DNT> - In warning trigger"] = {
1302967,
},
["挤取毒液"] = {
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
["狩猎：岛屿诅咒"] = {
1302988,
},
["[DNT] Cosmetic - Eat Meat"] = {
1303025,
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
["毒瀑"] = {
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
["贾克图的诅咒"] = {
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
["凌空猛击"] = {
1303101,
1303105,
1303108,
1303111,
1303115,
1303120,
},
["岛屿的祝福"] = {
1303107,
},
["[DNT]Pedestal Stalker Highlight Left"] = {
1303127,
},
["激活职业"] = {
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
["消失！"] = {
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
["凡图斯符文：盘魂者内克扎莉"] = {
1303172,
1303180,
},
["凡图斯符文：陵寝哨兵"] = {
1303173,
1303181,
},
["凡图斯符文：始祖龟探险者"] = {
1303174,
1303182,
},
["凡图斯符文：瓦什尼克"] = {
1303175,
1303183,
},
["凡图斯符文：斯索拉克"] = {
1303176,
1303184,
},
["凡图斯符文：维克苏尔与伊斯拉兹"] = {
1303177,
1303185,
},
["凡图斯符文：祖尔加"] = {
1303178,
1303186,
},
["凡图斯符文：乌拉特克"] = {
1303179,
1303187,
},
["在岸边寻找求知者！"] = {
1303203,
1303206,
},
["燃烧祭品"] = {
1303221,
1303225,
},
["神秘祭品"] = {
1303259,
},
["镀金毁灭"] = {
1303268,
1303283,
1303288,
},
["[DNT] Time Remaining"] = {
1303277,
},
["蛇径"] = {
1303279,
},
["[DNT] Timer Removal"] = {
1303281,
},
["迅捷涌动"] = {
1303284,
},
["遮蔽迷雾"] = {
1303285,
},
["KC：收集战利品"] = {
1303287,
},
["巨蛇源生"] = {
1303330,
1311499,
1311500,
},
["Venomborne Boss Despawn [DNT]"] = {
1303341,
},
["[DNT] Cosmetic - Fishing"] = {
1303343,
},
["灵魂牢笼视觉效果"] = {
1303349,
},
["[DNT] Clear Buffs"] = {
1303352,
},
["灼金"] = {
1303372,
},
["倒刺壁垒"] = {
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
["个人最佳"] = {
1303395,
},
["制作窗口：盛宴"] = {
1303404,
},
["缺陷：虚弱"] = {
1303410,
},
["石化钉刺"] = {
1305163,
},
["舒适营火"] = {
1303439,
},
["毒刃斩击"] = {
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
["血色深仇"] = {
1303479,
},
["颜面尽失"] = {
1303494,
},
["残酷刺击"] = {
1303496,
},
["生成面板"] = {
1303524,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake, Double Beam"] = {
1303527,
},
["击退免疫"] = {
1303536,
},
["剧毒传送门"] = {
1303547,
},
["变幻锋刃"] = {
1303548,
},
["浮空孢子"] = {
1303550,
},
["蜕下的外皮"] = {
1303601,
1303611,
1306480,
},
["光铸抓钩"] = {
1303597,
},
["法力熔炉传送网络"] = {
1303600,
},
["传送门桥梁"] = {
1303602,
},
["裂隙滑行器"] = {
1303604,
},
["科技法师商品"] = {
1303605,
},
["[DNT] Maintain Summon: Pamphlet Vehicle"] = {
1303628,
1303629,
},
["咸水翘楚"] = {
1303630,
},
["蛇卵生长"] = {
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
["扛矛"] = {
1303818,
},
["[DNT] Fire Beam Channel"] = {
1303825,
},
["持握刻刀"] = {
1303828,
},
["扬沙"] = {
1303831,
},
["擦地板（刷子+泡沫）（精灵）"] = {
1303850,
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
["躁动束缚"] = {
1303955,
},
["[DNT] Green Shader"] = {
1303970,
},
["Flag Fishing Daily Blocker [DNT"] = {
1303993,
},
["毒液旋风"] = {
1303995,
},
["Flag Fishing Daily Blocker + Clear All Quests [DNT]"] = {
1304011,
},
["惊惧再生"] = {
1304498,
1311082,
},
["缚脑蛰刺"] = {
1304035,
},
["不可名状之怖"] = {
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
["光之引导"] = {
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
["恶性肿瘤视觉光环"] = {
1304329,
},
["剧毒尖啸"] = {
1304373,
1304374,
},
["血契拒斥"] = {
1304378,
},
["测试阶段转换间歇01 -> 阶段02"] = {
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
["棘刺侵袭"] = {
1329363,
},
["生成方块"] = {
1304621,
1307026,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Step Begin"] = {
1304631,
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
["渗流践踏"] = {
1304839,
},
["灵体竞技场"] = {
1304852,
1306600,
},
["AI Brains - Attack 1H Breakable (DNT)"] = {
1304855,
},
["幽魂角斗士"] = {
1304856,
},
["哈谢潜没"] = {
1304891,
},
["哈谢现身"] = {
1304896,
},
["附身骨灰瓮"] = {
1304919,
},
["Follow Leaf Trail (DNT)"] = {
1304958,
},
["统帅威仪"] = {
1305007,
1305008,
},
["驾驭腐蚀"] = {
1305026,
},
["[DNT] Miniboss Door Locked FX"] = {
1305060,
},
["[DNT] Miniboss Door Unlocked FX"] = {
1305062,
},
["投掷毒液"] = {
1305068,
1307365,
},
["幽魂之风"] = {
1305075,
},
["妖精之火"] = {
1329030,
},
["育巢者"] = {
1305084,
},
["地窟竞速"] = {
1305107,
},
["软泥召唤"] = {
1305120,
},
["自豪之光"] = {
1305147,
},
["盐水"] = {
1305160,
},
["盘卷祝福"] = {
1305165,
},
["大地铸击"] = {
1305215,
},
["阿曼尼战意"] = {
1305218,
},
["地壳震击"] = {
1305223,
1305225,
},
["翻胃者"] = {
1305224,
1305354,
1305378,
1305380,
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
["毒液的礼物"] = {
1305348,
},
["12.1 Delves - TwilightsBlade02 - V02 - Crypt Door: Spawn [FX]"] = {
1305349,
},
["阿拉希孩童目标02"] = {
1305370,
},
["[DNT]Pedestal Stalker Highlight Intro"] = {
1305373,
},
["吞噬残块"] = {
1305374,
},
["噬灭之力"] = {
1305376,
},
["腐蚀风暴"] = {
1305382,
1305383,
1305385,
1305386,
1305387,
1305404,
1305407,
},
["暗掘"] = {
1313472,
},
["[DNT]Poison Tornado"] = {
1305406,
},
["[DNT] Create Grant Vine Grip Trigger"] = {
1305423,
},
["最后的圣光"] = {
1308834,
1317724,
},
["光耀恩典"] = {
1305428,
},
["放逐黑暗"] = {
1305430,
},
["淬毒疾步"] = {
1305440,
},
["征收血税"] = {
1306199,
1306200,
1306305,
},
["灵翼空运"] = {
1305613,
},
["隐匿死亡触发"] = {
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
["求援号令"] = {
1305655,
1305716,
},
["不稳定的毒囊"] = {
1305678,
1305710,
1305714,
1305717,
1305720,
},
["外观破坏"] = {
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
["狂战士辅助传送V2"] = {
1305707,
},
["猩红瘴雾"] = {
1305735,
1305769,
1305778,
},
["剧毒血小板"] = {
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
["浴血坠击"] = {
1305821,
1305825,
},
["凝结之箭"] = {
1305826,
1305832,
1307614,
},
["毒蛇践踏"] = {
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
["彼界低语"] = {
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
["饥血子嗣"] = {
1305933,
},
["[DNT] Large Rock Interact [2]"] = {
1305935,
},
["乌拉特克之嗣旗帜"] = {
1305961,
},
["[DNT] Out of Combat AreaTrigger Aura"] = {
1305970,
},
["[DNT] Out of Combat Boulder Toss Periodic Aura"] = {
1305971,
},
["渗流虾虎鱼"] = {
1305972,
1305984,
},
["窃笑颅骨"] = {
1305973,
1305985,
},
["怪诞鲟鱼"] = {
1305975,
1305986,
},
["多眼鲽鱼"] = {
1305976,
1305987,
},
["晦暗虚空核心"] = {
1305977,
},
["双头鹬嘴鱼"] = {
1305978,
1305988,
},
["憎恶琵琶鱼"] = {
1305979,
1305989,
},
["巨龙军团之兆"] = {
1305981,
},
["生成宝石块"] = {
1306001,
},
["[DNT] Uncoiling"] = {
1306010,
},
["[DNT] Soul Transfer"] = {
1306012,
},
["测试触发法术"] = {
1306018,
},
["[DNT] Pathway Visual"] = {
1306066,
},
["野蛮翼击"] = {
1306074,
},
["孤立内爆"] = {
1309532,
},
["头衔：圣光信徒"] = {
1306123,
1307647,
},
["地壳激变移除信号"] = {
1306130,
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
["排出衰朽"] = {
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
["召唤阿兹塔雷克的回响"] = {
1306256,
},
["库尔吉的恩典"] = {
1306259,
1306260,
},
["沉重步伐"] = {
1306278,
},
["新型毒药"] = {
1306290,
},
["扭曲毒液"] = {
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
["摧毁中央平台蛇卵"] = {
1306334,
},
["[DNT] Talking - Stage 02"] = {
1306343,
},
["不站立"] = {
1306348,
},
["沉思"] = {
1306360,
},
["占据之钵"] = {
1306365,
},
["Bowl Vehicle Visuals [DNT"] = {
1306367,
},
["Spill [UNUSED]"] = {
1306377,
},
["初生饥饿"] = {
1306382,
1306383,
},
["已完成任务“棱镜潜能”"] = {
1306427,
},
["[DNT] Ghostly Visage"] = {
1306435,
},
["占据火炬"] = {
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
["妖术：龙鹰"] = {
1306489,
1306491,
1307029,
},
["收集阿曼尼熔炉主管的战刃"] = {
1306496,
},
["收集阿曼尼熔炉主管的武器架"] = {
1306497,
},
["收集附魔永歌鳟鱼"] = {
1306500,
},
["收集盘卷阿曼尼抓钩"] = {
1306501,
},
["收集精良的船长之瓶"] = {
1306502,
},
["收集以太流明战地灯"] = {
1306503,
},
["收集穿刺阿曼尼青金石"] = {
1306504,
},
["收集拉伸的蛇皮架子"] = {
1306509,
},
["收集莫比鱼标本壁挂"] = {
1306510,
},
["收集始祖龟单肩包"] = {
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
["完美处斩"] = {
1306624,
},
["紫色住宅染料"] = {
1306629,
},
["毒咒碎片"] = {
1306630,
},
["12.1 Ulatek - L01 - Ground Pearl - Aura"] = {
1306633,
},
["黑色住宅染料"] = {
1306642,
},
["击败巨蛇"] = {
1306643,
},
["[DNT]Zul'jan Transform"] = {
1306649,
},
["纳吉库拉的护身符"] = {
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
["波涛呼唤"] = {
1306673,
1306674,
1309613,
},
["践踏探测器"] = {
1306688,
1310034,
1311983,
},
["始祖龟账本"] = {
1306716,
},
["[DNT]Mor'zahi Possession"] = {
1306741,
1306745,
},
["恶念图腾"] = {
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
["卵簇传送门"] = {
1306774,
},
["跳跃冲锋至目标点"] = {
1306782,
},
["[DNT]Beams To Coffins"] = {
1306791,
},
["蓝色住宅染料"] = {
1306796,
},
["棕色住宅染料"] = {
1306797,
},
["绿色住宅染料"] = {
1306799,
},
["橙色住宅染料"] = {
1306801,
},
["红色住宅染料"] = {
1306802,
},
["白色住宅染料"] = {
1306803,
},
["黄色住宅染料"] = {
1306804,
},
["哈尔拉兹的印记"] = {
1306805,
1313741,
},
["纳洛拉克的印记"] = {
1306806,
1313739,
},
["[DNT] Punch Tree"] = {
1306807,
},
["加亚莱的印记"] = {
1306808,
1313724,
},
["[DNT]Mummy Spawning"] = {
1306809,
},
["恢复之风"] = {
1306823,
},
["破土爆裂"] = {
1306830,
1306831,
},
["不稳定的虚空能量"] = {
1306843,
},
["飞天壳"] = {
1306848,
1306849,
1306850,
1306851,
},
["剧毒射线"] = {
1306854,
1306855,
},
["暴怒坠击"] = {
1306861,
},
["烈毒归巢药水"] = {
1306865,
},
["残破的始祖龟卷轴"] = {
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
["闪金镇"] = {
1306886,
},
["[DNT]Zul'jan Sacrifice Nova"] = {
1306887,
},
["第二阶段结束"] = {
1306904,
},
["幽暗城"] = {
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
["[DNT] Summon Secret Souvenir 26"] = {
1306995,
},
["小型鱼类"] = {
1306999,
1307046,
},
["虫群来袭！"] = {
1307010,
},
["[DNT] Masked"] = {
1307012,
},
["亚基精英"] = {
1307015,
},
["织网者"] = {
1307017,
},
["[DNT]Orweyna Transform"] = {
1307034,
},
["灵魂诞生效果"] = {
1307041,
},
["[DNT] Melee Damage Down"] = {
1307064,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Right: Periodic"] = {
1307069,
},
["掠夺武器"] = {
1307085,
},
["贪婪之重"] = {
1307091,
},
["[DNT] Stir Pot"] = {
1307094,
},
["崩裂苍穹"] = {
1307102,
1307108,
1307142,
1307150,
},
["投掷手榴弹"] = {
1307121,
1307126,
1307137,
1309741,
},
["召唤眼镜蛇"] = {
1307122,
1307147,
},
["泰然自若"] = {
1307145,
},
["Jeytha Dummy 02 (DNT)"] = {
1307149,
},
["Labyrinth Seamless Transfer Screen Effect (DNT)"] = {
1307158,
},
["晦涩书卷"] = {
1307164,
},
["毒牙之扇"] = {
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
["魔网激光"] = {
1307422,
},
["Trigger Jeytha 02"] = {
1307355,
},
["快弄下来！"] = {
1307357,
},
["只管尖叫"] = {
1307360,
},
["杀戮本能"] = {
1307361,
},
["泄漏"] = {
1307374,
1307378,
1307380,
1307381,
},
["[DNT] Ignited"] = {
1307377,
},
["点燃火把"] = {
1307379,
},
["排队等待乌拉特克之心"] = {
1307382,
},
["[DNT] Taplist Participant Ping"] = {
1307413,
},
["[DNT] Nearby Players are Active"] = {
1307414,
1307415,
},
["费用结清"] = {
1307424,
},
["[DNT] Fare Paid - Hub"] = {
1307429,
},
["炽烈强袭"] = {
1307438,
1307539,
1307542,
1307550,
1312370,
1312371,
1312372,
1312374,
},
["荡尽邪秽"] = {
1307453,
1307454,
1320475,
},
["好战的方阵兵"] = {
1307440,
1308807,
1320422,
1320468,
1320886,
},
["不灭圣歌"] = {
1307522,
1307525,
1307528,
},
["[DNT] Fare Paid - East"] = {
1307456,
},
["启用成就"] = {
1307458,
},
["[DNT] Fare Paid - Center"] = {
1307459,
},
["提炼结晶玻璃|A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307462,
},
["提炼暮胧石|A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307466,
},
["[DNT] Amani Windcaller Crouching"] = {
1307472,
},
["雷霆践踏者"] = {
1307476,
},
["[DNT] Spiritwalk Cosmetic Ping"] = {
1307477,
},
["12.1.5 Labyrinth - Breakable - Ice Wall - ZGS"] = {
1307495,
},
["击碎冰墙"] = {
1307533,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Spawn [FX]"] = {
1307534,
},
["燃烧面具"] = {
1307545,
},
["精魂打击"] = {
1307557,
1307563,
1307588,
1307595,
1307596,
},
["[DNT] Convert Water to Corruption"] = {
1307559,
},
["盘魂壁障"] = {
1307650,
},
["灼热喷吐"] = {
1307603,
},
["颤搐之卵"] = {
1307633,
},
["[DNT]Kings' Rest Teleport To Entrance"] = {
1307634,
},
["无害"] = {
1307636,
},
["宿敌的影响"] = {
1307638,
},
["扰乱力场"] = {
1307643,
1309811,
},
["(DNT) Vaults of Atal'Utek"] = {
1307645,
},
["血骑士领袖之刃"] = {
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
["竞技场训练场"] = {
1307766,
},
["Push Actionset - Send Event [DNT"] = {
1307769,
},
["锋利斧套"] = {
1307775,
1307776,
},
["[DNT] Invisible Relocate"] = {
1307777,
1307783,
},
["黑暗转移"] = {
1307795,
},
["毒液涂层"] = {
1307809,
},
["Jeytha Dummy 03 (DNT)"] = {
1307821,
},
["烈毒狩猎"] = {
1307823,
},
["挥发溢流"] = {
1307833,
},
["Jeytha Dummy 04 (DNT)"] = {
1307844,
},
["盘卷蛇岛世界任务"] = {
1307877,
},
["仪式失误"] = {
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
["毒咒爆击"] = {
1317036,
},
["鱼人绒毛玩具"] = {
1307929,
},
["传递绒毛玩具"] = {
1307930,
1307932,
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
["阿布杜马提的奖章"] = {
1308010,
},
["溜滑的格罗尔石"] = {
1308012,
},
["50磅重的午夜鲑鱼"] = {
1308013,
},
["腐烂的虚空鳍鱼"] = {
1308014,
},
["群体孕育"] = {
1308038,
},
["[DNT] Cursed Curios - Scenario Entry - Scourge"] = {
1308062,
},
["合阵推进"] = {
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
["亚基潜伏者"] = {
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
["词缀决定者"] = {
1308126,
},
["Test Fire Dest Cone"] = {
1308134,
},
["Test Fire Target Cone"] = {
1308135,
},
["蛛网魔物"] = {
1308139,
},
["Jeytha Dummy 07 (DNT)"] = {
1308150,
},
["梦境通导"] = {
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
["报复恶念"] = {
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
["唤醒子嗣"] = {
1308355,
},
["鲜血主教"] = {
1308368,
1322480,
1329151,
},
["迷失相位的锈栓火箭背包"] = {
1308395,
},
["Jetpack (With Flames - Cast From Vehicle)"] = {
1308407,
},
["取消：喷气背包"] = {
1308408,
},
["[DNT]Zul'jan Jump Charge"] = {
1308428,
1308431,
1308436,
},
["训练场任务"] = {
1308434,
1308654,
},
["倾听者"] = {
1308448,
1308653,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Missile"] = {
1308498,
},
["被暗影所笼罩"] = {
1308499,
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
["荒野守护者之魂"] = {
1308522,
},
["[DNT] Ral'kala Treasure Table Push"] = {
1308525,
},
["排出的诅咒"] = {
1308538,
1308549,
},
["[DNT] Push Action Set Check"] = {
1308541,
1308545,
},
["屠戮深坑"] = {
1308544,
},
["[DNT] Normal + Hard Unlock"] = {
1308554,
},
["暗影碎片裂片"] = {
1308745,
},
["Anim Replace - State_Ready1H"] = {
1308575,
},
["[DNT] Boss 2 Trash Creatures Stop Fighting WS"] = {
1308579,
},
["液态亡灵药水"] = {
1308590,
1308594,
},
["世界首领伤害降低"] = {
1308596,
1308726,
},
["远古寒霜"] = {
1308598,
},
["[DNT] Eat Heart"] = {
1308606,
},
["生成宝石"] = {
1308613,
},
["加亚莱的暖意"] = {
1308662,
},
["蚀日碎片"] = {
1308671,
1308672,
1308673,
1314849,
},
["根须之怒强袭"] = {
1308737,
1308747,
},
["团队副本首领免疫 - 免疫驱散效果"] = {
1308723,
},
["受威胁"] = {
1308724,
},
["驱除诅咒"] = {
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
["烈焰妖术面具魔宠"] = {
1308804,
},
["召唤烈焰妖术面具魔宠"] = {
1308805,
},
["劳累过度"] = {
1308827,
},
["[DNT]Tortollans Spawn Checker"] = {
1308840,
},
["Exit Ghost Vehicle - Aura Check Cover Spell [DNT]"] = {
1308848,
},
["木刺炸裂"] = {
1308853,
1312363,
1312853,
1312868,
1313394,
},
["血雨消散"] = {
1308871,
},
["虚无之门"] = {
1308872,
1308873,
1308878,
1308879,
},
["虚无碎片"] = {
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
["冰封妖术面具魔宠"] = {
1308967,
1309122,
},
["雷霆妖术面具魔宠"] = {
1308968,
},
["召唤雷霆妖术面具魔宠"] = {
1308972,
},
["召唤冰封妖术面具魔宠"] = {
1308981,
1309121,
},
["阿塔乌特克的刺骨寒风"] = {
1308984,
},
["无法逃脱之握"] = {
1309006,
1309008,
},
["引诱软泥"] = {
1309022,
},
["驱散中断"] = {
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
["岩石形态"] = {
1309116,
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
["烈毒珠宝师的底座"] = {
1309156,
1309157,
1309160,
},
["[DNT] God Ray"] = {
1309155,
},
["提示"] = {
1309167,
},
["[DNT] Cursed Energy Deposited"] = {
1309173,
},
["苛性分泌物"] = {
1309174,
1309211,
1309218,
},
["烈毒囊肿"] = {
1309255,
},
["晋升毒液石"] = {
1309282,
1309508,
},
["统帅卫阵"] = {
1309284,
1309285,
1318214,
1318215,
1318218,
},
["晋升毒液铸造"] = {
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
["逆转符咒"] = {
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
["扼喉毒蛇"] = {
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
["迷宫之旅经验值"] = {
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
["[DNT] Naga Boss - Entrance Spell 01 - Landing"] = {
1309510,
},
["[DNT] Naga Boss - Entrance Spell 02"] = {
1309516,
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
["鱼类清理"] = {
1309656,
},
["召唤逼近的诱变者 - 仅限声音"] = {
1309707,
},
["[DNT] Binding Snare"] = {
1309716,
},
["烈毒变异体"] = {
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
["下跪并手持火炬"] = {
1309750,
},
["诱变毒液"] = {
1309758,
1309953,
1309956,
1309959,
1310498,
},
["异动遗骸"] = {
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
["受祝凯旋"] = {
1309826,
},
["纪念品支持"] = {
1309839,
},
["死亡箭矢"] = {
1309845,
1315058,
},
["Ping Er'inye [DNT]"] = {
1309859,
},
["延缓终焉"] = {
1309963,
},
["仪式试剂"] = {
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
["[DNT] MawPowerTest"] = {
1309954,
},
["清理洒出的蜡"] = {
1309960,
},
["已清理蜡"] = {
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
["扰动白骨"] = {
1309983,
},
["变异药剂"] = {
1310271,
},
["[DNT]Sarcophagus Room Door Open"] = {
1310016,
},
["扭曲诅咒"] = {
1310017,
},
["发狂追击"] = {
1310019,
},
["[DNT]Assign Left Doors With Entry String ID"] = {
1310024,
},
["遗物爆裂"] = {
1310028,
1310031,
},
["传送（脱离战斗时）"] = {
1310035,
1310036,
1310037,
1310634,
},
["传送（首领战成功时）"] = {
1310038,
1310039,
1310040,
},
["[DNT] Necro Fade"] = {
1310065,
},
["Daakajin Health Trigger"] = {
1310108,
},
["北阿曼尼堡垒"] = {
1310125,
},
["追踪照明弹"] = {
1310127,
1310130,
},
["[DNT] Book Channel"] = {
1310135,
},
["东阿曼尼岗哨"] = {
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
["腐蚀祭坛"] = {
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
["虫巢之裔炉石变形"] = {
1310241,
},
["[DNT] Read Book, Standing"] = {
1310246,
},
["快速复冻"] = {
1310248,
},
["未完成的混合物"] = {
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
["生成战利品"] = {
1310312,
},
["阿塔乌特克地窟"] = {
1310359,
},
["可重复任务"] = {
1310375,
},
["[DNT] 12.1 - Housing - Endeavor - The Ringing Deeps - Teleport (REM)"] = {
1310379,
1313457,
1313458,
1313464,
1313465,
},
["修正移动速度100%"] = {
1310383,
},
["扭曲恐兽触须"] = {
1310830,
},
["[DNT] Cleaning Supplies Acquired"] = {
1310419,
},
["设置为友善"] = {
1310432,
},
["凡图斯符文：尼姆瑞莎·唤波者"] = {
1310437,
1310439,
},
["Spirit Burst [DNT]"] = {
1310464,
},
["[DNT] Channel Necromancy"] = {
1310465,
},
["次级加亚莱之光"] = {
1310471,
},
["[DNT] Enervating Chill Blocker"] = {
1310472,
},
["[DNT] Fear the Light"] = {
1310475,
},
["重置玛诺洛斯战斗"] = {
1310545,
},
["斯卡丁的呼唤"] = {
1310549,
},
["萦绕之魂"] = {
1310558,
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
["训练场"] = {
1310637,
},
["[DNT] Spawn In Ice Block"] = {
1310664,
},
["准备鲜血"] = {
1310665,
},
["准备火焰"] = {
1310670,
},
["准备暗影"] = {
1310672,
},
["寒冰征召"] = {
1310674,
1310682,
1310688,
},
["[DNT] Herald Boss - Entrance Spell 03 - Boss Essence Visual"] = {
1310685,
},
["七斥候箭袋"] = {
1310689,
},
["恶毒共鸣"] = {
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
["拾取加亚莱之泪"] = {
1310768,
},
["正在携带加亚莱之泪"] = {
1310771,
1327707,
},
["香脆开胃点心"] = {
1310824,
1310825,
},
["[DNT] Corrosive UI Test"] = {
1310896,
},
["奢华浓汤"] = {
1310952,
1310955,
},
["美味粘液团"] = {
1310956,
1310957,
},
["已完成任务 - 解锁毒液石"] = {
1310970,
},
["[DNT] AI - Advert - Aura - Start Chase"] = {
1310972,
},
["弹爽甜点"] = {
1310977,
1310978,
},
["巨熊之神面具"] = {
1311005,
},
["山猫之神面具"] = {
1311006,
},
["龙鹰之神面具"] = {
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
["诅咒垂钓"] = {
1311030,
},
["[DNT] Malacrass Mask"] = {
1311036,
},
["附身霍吉"] = {
1311066,
1311078,
},
["[DNT] I dropped you"] = {
1311076,
},
["锋利之甲"] = {
1311136,
},
["[DNT] I dropped you 2.0"] = {
1311188,
},
["能量达到100"] = {
1311506,
},
["[DNT] Energy To Zero"] = {
1311538,
},
["祖尔加"] = {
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
["急流奔涌"] = {
1311644,
},
["召唤地下堡祭坛"] = {
1311713,
},
["瓦解宝珠"] = {
1311726,
},
["拍去尘土"] = {
1311761,
},
["合作诅咒"] = {
1311795,
1311798,
1311800,
},
["面具链接控制器"] = {
1311796,
},
["战斗管理员"] = {
1311811,
1311813,
1311816,
},
["鲜血环阵"] = {
1311843,
1311861,
1311867,
1330825,
1330826,
1330827,
},
["唤醒屠夫"] = {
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
["肆虐"] = {
1311858,
1311862,
1311864,
1312406,
},
["[DNT] THIS IS A TEST"] = {
1311905,
},
["进入烈毒之渊团队副本剧情模式"] = {
1311939,
},
["[DNT]Targeting CD"] = {
1311959,
},
["收集首任酋长的故事"] = {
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
["第2阶段完成"] = {
1312000,
},
["随机厄鳞之卵灌注表情"] = {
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
["震魂怒吼"] = {
1312028,
},
["[DNT] Look At"] = {
1312029,
},
["[DNT] Look At - AIAdvert - Social - Conversation Advertise"] = {
1312058,
},
["烈焰倾泻"] = {
1312068,
1312072,
1312073,
1312076,
1312077,
},
["首次转换"] = {
1312088,
1312094,
},
["[DNT] Wave Event bypass"] = {
1312100,
},
["灵体帷幔"] = {
1312131,
},
["覆盖法力条颜色 - 神圣"] = {
1312135,
},
["[DNT] No More Spells"] = {
1312136,
},
["觉醒猛击"] = {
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
["神圣剑刃"] = {
1312383,
},
["攻击姿态"] = {
1312389,
},
["净化地窟"] = {
1312393,
},
["错乱护盾"] = {
1312409,
1317213,
1317215,
1317216,
},
["[DNT] Proximity Bubble"] = {
1312415,
},
["引擎过载"] = {
1312418,
},
["面具追随者"] = {
1312419,
1312422,
},
["[DNT] Shadow Tumor Lockout"] = {
1312421,
},
["地脉爆破"] = {
1312481,
1313484,
},
["终极灌注[PH]"] = {
1312426,
},
["正在准备传送"] = {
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
["灵魂断裂"] = {
1312824,
1312825,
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
["失去连结"] = {
1312815,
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
["灵魂之门"] = {
1312937,
},
["我在看你"] = {
1312989,
},
["岩石视觉效果"] = {
1313032,
1313485,
},
["[DNT] No Spells After Fight"] = {
1313122,
},
["黑暗合一"] = {
1313123,
1313125,
1313126,
},
["维迪卡尔召回"] = {
1313124,
},
["[DNT] Venom Channel"] = {
1313132,
1313133,
1313134,
},
["毒液封锁"] = {
1313135,
},
["乌拉特克的印记"] = {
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
["绿蓟林"] = {
1313323,
},
["魅夜王庭林地"] = {
1313325,
},
["暗湾镇"] = {
1313326,
1318344,
1318345,
},
["格雷威克的远征"] = {
1313327,
},
["特质"] = {
1313331,
},
["刺骨寒霜"] = {
1313391,
1313395,
},
["稀释之血"] = {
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
["钻头冲锋"] = {
1313492,
1313498,
1313501,
1313581,
1313631,
1313634,
1313637,
1320759,
},
["德莱尼全息枢纽"] = {
1313520,
},
["闪耀光铸熔炉"] = {
1313521,
},
["艾瑞达斯工匠工作台"] = {
1313522,
},
["装饰性光织布卷"] = {
1313524,
},
["闪烁的光铸罐"] = {
1313525,
},
["阿古尼特吊灯"] = {
1313526,
},
["光铸召回道标"] = {
1313527,
},
["游荡的梦魇"] = {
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
["埃基尔松的利爪"] = {
1313759,
1313761,
1319080,
1319081,
},
["瘟疫使徒"] = {
1313767,
},
["凶残瘟疫"] = {
1316099,
},
["[DNT] Intro Sequence"] = {
1313780,
},
["魔法垃圾"] = {
1313800,
},
["屏障完整度"] = {
1313802,
},
["汲取屏障"] = {
1313804,
},
["生成上古钥匙守护者的背包"] = {
1313829,
1313830,
},
["一锁一钥"] = {
1313845,
},
["埃基尔松的迅捷"] = {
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
["纳洛拉克的威仪"] = {
1313938,
},
["[DNT] Barrel Hold"] = {
1313877,
},
["[DNT] 恐惧箭"] = {
1313909,
},
["[DNT] set seat 1 - 01 AH"] = {
1313930,
},
["倦意尽消"] = {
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
["焚烬"] = {
1314283,
},
["[DNT] Dissolving"] = {
1314284,
},
["灵风导体"] = {
1314332,
},
["旧绳索"] = {
1314334,
1314360,
},
["恶性强化"] = {
1314345,
},
["灵地导体"] = {
1314346,
},
["灵雾导体"] = {
1314353,
},
["哈尔拉兹之幕"] = {
1314390,
},
["[DNT] Bar Tend"] = {
1314385,
},
["猎鹰猛击"] = {
1315100,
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
["迷失侵袭"] = {
1314745,
1314751,
},
["[DNT] Den'Zara Death"] = {
1314757,
},
["洛阿赐福战装"] = {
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
["雾中迷失"] = {
1314781,
},
["硬化毒液"] = {
1314837,
},
["[DNT] Teach Taxi Node"] = {
1314843,
},
["洛阿之灵导体"] = {
1314910,
},
["迷宫房间"] = {
1314915,
},
["金多赞"] = {
1314916,
1318593,
},
["染血狂怒"] = {
1314932,
},
["洛阿之力"] = {
1314933,
},
["洛阿的恩典"] = {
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
["瘟疫喷发"] = {
1315049,
1315050,
},
["[DNT] Zzyg'ee"] = {
1315081,
},
["巨熊铁躯"] = {
1315094,
1315096,
},
["龙鹰炎浪"] = {
1315101,
},
["山猫锐眼"] = {
1315099,
},
["[DNT] Gloombomb"] = {
1315157,
},
["被怨恨吞噬"] = {
1315202,
},
["领袖之翼雕文"] = {
1315210,
},
["二段跳！"] = {
1315219,
},
["可打断的敌人攻击"] = {
1315220,
},
["按住施法"] = {
1315221,
},
["[DNT] Mansion Road - Shrine Storm"] = {
1315262,
},
["雾中隐匿"] = {
1315266,
},
["混沌狂乱"] = {
1315278,
1315279,
1315293,
},
["心能驱动的铁砧"] = {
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
["法夜月枝卷轴"] = {
1315335,
},
["蹒跚幻影"] = {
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
["游牧者营火烤架"] = {
1315426,
},
["[DNT] FlySleep"] = {
1315429,
},
["被撞翻了！"] = {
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
["游牧民圆形坐垫"] = {
1315445,
},
["合上的狐人卷轴"] = {
1315465,
},
["游牧者钢铁锻炉"] = {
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
["被炸了！"] = {
1315489,
},
["[DNT] Bomb Crate Lit"] = {
1315499,
},
["[DNT] Clear Cosmetic Auras"] = {
1315522,
},
["Spectral Coils"] = {
1315702,
1315705,
1315706,
},
["[DNT] Crucible - Void Shrine Death"] = {
1315658,
},
["灵魂试炼"] = {
1315721,
},
["右侧座位更换冷却"] = {
1315743,
},
["左侧座位更换冷却"] = {
1315745,
},
["心爱的毛绒娃娃"] = {
1315757,
},
["蜘蛛跳跃动画"] = {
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
["沙德拉诛令"] = {
1315949,
1316401,
1316411,
1316419,
},
["[DNT] Spawn Visuals - Murloc"] = {
1316060,
},
["米莎的伪装"] = {
1316155,
},
["霍弗的伪装"] = {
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
["悬浮的巫妖书库"] = {
1316306,
},
["[DNT] Void Corpse"] = {
1316312,
},
["[DNT] Teleport to Lor'themar"] = {
1316321,
},
["温西尔炼金架"] = {
1316323,
},
["[DNT] Play Drum"] = {
1316326,
},
["[DNT] Gnoll - Work"] = {
1316340,
},
["权威光环"] = {
1316390,
},
["僵骨之霜"] = {
1328989,
},
["沙德拉审度"] = {
1316461,
},
["Interaction Test"] = {
1316468,
},
["[DNT] Decomposer Flier Channel"] = {
1316502,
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
["生成中"] = {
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
["[DNT] Knock Up"] = {
1316738,
},
["索命毒丝"] = {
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
["神圣践踏"] = {
1316820,
},
["定罪波"] = {
1316859,
},
["Teleport (On Leave Combat)"] = {
1316834,
1316835,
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
["洛阿尊崇战装"] = {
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
["奥术师研究黑板"] = {
1317428,
},
["神话灵魂残片"] = {
1317439,
},
["潜猎之矛"] = {
1317449,
},
["[DNT] Death Checker"] = {
1317585,
},
["穿心蛰刺"] = {
1317753,
},
["暴虐审判官"] = {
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
["地雷总动员"] = {
1317917,
1317928,
1317935,
1317937,
1317939,
},
["[DNT] Crier with Scroll"] = {
1317953,
},
["正义之路"] = {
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
["大爆爆"] = {
1318122,
},
["[DNT] Void Shrine - On Enter"] = {
1318141,
1318170,
},
["[DNT] Beg - Looping"] = {
1318142,
},
["爆爆棍"] = {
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
["暗影疾行者"] = {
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
["莉亚德琳的保护祝福"] = {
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
["获取抓鬼用具"] = {
1318403,
},
["[DNT] Vampire Hover"] = {
1318405,
},
["Professions Sparks - Zone Aura: Data Cleanup [DNT]"] = {
1318413,
},
["传说前有单挑：金多赞"] = {
1318449,
},
["[DNT] Invis Transform + Stun"] = {
1318451,
},
["[DNT] Jump Charge - Forward - Rat Explosion"] = {
1318452,
},
["服装师"] = {
1318455,
1331586,
},
["爆炸复稳"] = {
1318473,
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
["古物商"] = {
1318564,
1331608,
},
["铭文师"] = {
1318577,
1331606,
},
["血骑士庇护"] = {
1318606,
},
["[DNT] Start Storyteller Conversation"] = {
1318736,
1318739,
},
["撼地猛袭"] = {
1318796,
},
["[DNT] Wave Event - Ping Spawned Creature"] = {
1318809,
},
["自定义生成 - 青蛙"] = {
1318812,
1318845,
},
["迷宫藏宝室"] = {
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
["自定义生成 - 蜘蛛"] = {
1318853,
1318854,
},
["[DNT] Conversation: Undead Defeated"] = {
1318862,
},
["惊惧迷雾"] = {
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
["血染箭羽"] = {
1319011,
1319015,
1319016,
},
["Hide sword [DNT]"] = {
1319018,
},
["稻草人佩佩"] = {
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
["嗡鸣涡流"] = {
1319192,
},
["[DNT] OJF - Override Geoset Visibility Test"] = {
1319194,
},
["凡图斯符文：基希克斯"] = {
1319284,
1319286,
},
["帝国之爪"] = {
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
["合成修复的宝匣钥匙"] = {
1319581,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Kindo'jan Unlock"] = {
1319738,
},
["迷宫灵魂残片"] = {
1319741,
},
["[DNT] Mass Death Touch"] = {
1319752,
},
["[DNT] Tortollan Souvenirs Cleanup"] = {
1319865,
},
["远古阿曼尼钥匙"] = {
1319919,
},
["[DNT] Wave Event - Cam Shake"] = {
1319950,
},
["返回棘坟镇"] = {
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
["棘坟镇匠师"] = {
1320450,
},
["[DNT] Seasworn Lantern"] = {
1320456,
},
["瞄准敌人"] = {
1320481,
},
["死亡和复活"] = {
1320500,
},
["经验值和升级"] = {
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
["终极技能"] = {
1320712,
},
["Drilling Charge [DNT]"] = {
1320740,
},
["阿曼尼部族声望券"] = {
1320744,
},
["哈籁提声望券"] = {
1320745,
},
["银月宫廷声望券"] = {
1320747,
},
["祖尔加拉的部队声望券"] = {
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
["不能再戴蝴蝶结"] = {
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
["生成者"] = {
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
["莫博格砸！"] = {
1321842,
1321872,
},
["嶙峋之松"] = {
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
["血雾"] = {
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
["黑暗浸染"] = {
1322131,
},
["喊话"] = {
1322315,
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
["恶毒肿瘤"] = {
1322739,
1323041,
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
["[DNT] Nightmare King Shade"] = {
1322920,
},
["围攻劈砍"] = {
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
["乘风回响"] = {
1323444,
},
["风缚同命"] = {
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
["强化符文"] = {
1324888,
},
["临界爆发符文"] = {
1324904,
1325478,
},
["[DNT] Nightmare King Idle"] = {
1325098,
},
["暗湾镇篇章"] = {
1325157,
},
["[DNT] Cancel Tracker"] = {
1325175,
},
["说书人的故事"] = {
1325221,
1325222,
1325223,
1325224,
},
["绿蓟林篇章"] = {
1325242,
},
["格雷威克篇章"] = {
1325247,
},
["[DNT] Sound Cast - Sad"] = {
1325303,
},
["方向指引"] = {
1325378,
1325584,
},
["引路光迹"] = {
1325430,
1325551,
1325605,
},
["[DNT] Ambiance"] = {
1325437,
1325684,
1325702,
1326200,
1326219,
},
["乐声谢礼"] = {
1325472,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - State"] = {
1325581,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event"] = {
1325591,
},
["魅夜王庭篇章"] = {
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
["落雪"] = {
1325695,
},
["[DND] Parachute Delay"] = {
1325698,
},
["[DNT] Unnerving Fixation"] = {
1325706,
},
["旅团赠礼"] = {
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
["屏障药水"] = {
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
["棘坟镇的命运"] = {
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
["翻涌秘酿"] = {
1328985,
1332154,
1332166,
1332167,
},
["[DNT] Boneguard Spotlight"] = {
1329138,
},
["收集邪魂巢穴"] = {
1329320,
},
["[DNT] Level Up - Player Choice - Spell Visual"] = {
1329428,
},
["掉牙惊魂"] = {
1329773,
},
["(PH) Template Maw Power"] = {
1330014,
},
["充能饮剂"] = {
1330028,
},
["强韧合剂"] = {
1330031,
},
["[DNT] Start Combat Music"] = {
1330088,
},
["[DNT] End Combat Music"] = {
1330089,
},
["药水计数追踪"] = {
1330107,
},
["振奋守势"] = {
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
["汲血专注"] = {
1331078,
},
["汲血反击"] = {
1331080,
},
["奔涌之血"] = {
1331263,
1331266,
1331274,
},
["[DNT] Delayed Aura Cancel"] = {
1331281,
},
["妖精迷雾"] = {
1331313,
1331342,
1331371,
1331372,
},
["妖精之饮"] = {
1331344,
},
["通往Z5的传送门"] = {
1331355,
},
["妖精庇护"] = {
1331361,
},
["焕神迷雾"] = {
1331367,
1331368,
},
["迷雾弥漫"] = {
1331432,
},
["侵蚀迷雾"] = {
1331461,
1331462,
},
["雾中迷途"] = {
1331468,
1331470,
},
["诡秘猛击"] = {
1331562,
1331571,
1331579,
},
["诡秘活力"] = {
1331589,
},
["集中之球"] = {
1331600,
1331603,
},
["[DNT] Heart Beat Controller Aura"] = {
1331614,
},
["[DNT] Portal Controller - Selected Portals - Save as Points"] = {
1331626,
},
["诡秘专注"] = {
1331714,
},
["巨震猛击"] = {
1331716,
},
["狂乱猛击"] = {
1331731,
1331732,
},
["贪噬猛击"] = {
1331742,
},
["潜能解放"] = {
1331772,
1333366,
},
["[DNT] Event Tutorial Black Out"] = {
1331784,
},
["骇人余震"] = {
1331800,
1331802,
},
["[DNT] Sheathe"] = {
1332074,
1332075,
},
["巨人之芽"] = {
1332124,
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
["Glass Cannon"] = {
1333209,
},
["Quickening Pulse"] = {
1333213,
1333217,
},
["Riposte"] = {
1333221,
1333222,
1333224,
},
["[DNT] The Heart - Supressed Aura"] = {
1333315,
},
["世界之魂辉闪"] = {
1302263,
},
["Collect Full_Layout_Rugged_Prn room"] = {
1294676,
},
["Collect Full_Layout_Prefab_S room"] = {
1294710,
},
["制造潮誓强化符文"] = {
1295330,
},
["[DND] Conjure Tidesworn Augment Rune"] = {
1295341,
},
["冰洞"] = {
1294446,
},
["冰洞钓鱼"] = {
1294463,
},
["[DNT] Shen'dorei Windwell"] = {
1313400,
},
["血污覆身"] = {
1315935,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
