local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["腐蚀之咬"] = {
102224,
260147,
},
["Trial of the Crypt: Set Argent Dawn Faction To Min Revered"] = {
81778,
},
["召唤双足飞龙"] = {
81779,
262172,
262183,
},
["Force Cast Summon Wyvern"] = {
81780,
},
["Damsel's Bad Luck: Summon Boarding Bunny"] = {
81783,
},
["Damsel's Bad Luck: Summon Disembarking Bunny"] = {
81784,
},
["Damsel's Bad Luck: Force Board"] = {
81785,
},
["Damsel's Bad Luck: Force Disembark"] = {
81786,
},
["Damsel's Bad Luck: Rope Visual"] = {
81787,
},
["Damsel's Bad Luck: Force Rope"] = {
81788,
},
["Damsel's Bad Luck: Cancel Rope"] = {
81789,
},
["为了吉尔尼斯！"] = {
81790,
},
["Doane Credit"] = {
81791,
},
["Detect: Quest Invis Zone 15"] = {
81794,
85513,
},
["Apply Quest Invis Zone 15"] = {
81795,
85514,
},
["传送（LF）"] = {
81796,
},
["传送（RF）"] = {
81798,
},
["传送（RB）"] = {
81799,
},
["传送（LB）"] = {
81800,
},
["凶猛冲击"] = {
81801,
81816,
81828,
},
["Detect: Quest Invis Zone 16"] = {
81804,
85598,
},
["Apply Quest Invis Zone 16"] = {
81805,
81806,
85599,
},
["召唤B连攻城坦克"] = {
81808,
},
["大地之光"] = {
81810,
},
["召唤先知加德拉的灵魂计时光环"] = {
81811,
},
["灵魂幻象3"] = {
81812,
},
["制造干扰锥体"] = {
81813,
},
["AoBB: Cannon Fire NE 02"] = {
81815,
81818,
},
["AoBB: Cannon Fire NE 03"] = {
81819,
},
["Reverse Cast Ride Camera Bunny (Seat 3)"] = {
81820,
84301,
},
["AoBB: Cannon Fire NW 01"] = {
81821,
},
["AoBB: Cannon Fire NW 02"] = {
81822,
},
["AoBB: Cannon Fire NW 03"] = {
81823,
},
["AoBB: Cannon Fire SW 01"] = {
81825,
},
["AoBB: Cannon Fire SW 02"] = {
81826,
},
["AoBB: Cannon Fire SW 03"] = {
81827,
},
["腐蚀：疫病"] = {
81829,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 08"] = {
81832,
},
["AoBB: Cannon Fire from Cape"] = {
81833,
},
["Face Random Direction"] = {
81834,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 10"] = {
81835,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 12"] = {
81837,
},
["凶猛冲击传送"] = {
81838,
81839,
81864,
},
["海角顺劈斩"] = {
81850,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 15"] = {
81859,
},
["Alliance Submarine Camera Tracking Beam"] = {
81860,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 17"] = {
81862,
},
["Anim Kit Replacement"] = {
81865,
},
["Horde Submarine Camera Tracking Beam"] = {
81867,
},
["召唤角鹰兽"] = {
81877,
203034,
219844,
222257,
222258,
222259,
222260,
229743,
279480,
285745,
337767,
},
["Kill Credit Blackrock Invader"] = {
81878,
},
["Update Interactions"] = {
94482,
95926,
111845,
125433,
134730,
186527,
187114,
228471,
238589,
239063,
241945,
287223,
},
["The Final Voyage of the Brashtide: Summon Wind Rider"] = {
81883,
},
["Final Voyage of the Brashtide: Explosives Impact"] = {
81885,
},
["返回藏宝海湾"] = {
81887,
},
["Summon Camera Channel Test Case"] = {
81889,
},
["Final Voyage of the Brashtide: Force AoBB Phase"] = {
81890,
},
["Final Voyage of the Brashtide: Strip AoBB Phase Aura"] = {
81891,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 19"] = {
81892,
},
["Cosmetic - Deepholm Lightning Beam Channel Test 21"] = {
81893,
},
["Final Voyage of the Brashtide: Explosives Effect"] = {
81895,
},
["双足飞龙退出法术"] = {
81896,
},
["Apply Quest Invis Zone 17"] = {
81897,
},
["Detect: Quest Invis Zone 17"] = {
81898,
},
["狼人变化"] = {
81908,
},
["Bloodsail's End: Summon Explosion 01"] = {
81909,
},
["Bloodsail's End: Huge Explosion"] = {
81912,
},
["Bloodsail's End: Summon Explosion 02"] = {
81916,
},
["Bloodsail's End: Summon Explosion 03"] = {
81918,
},
["Bloodsail's End: Summon Explosion 04"] = {
81920,
},
["Bloodsail's End: Summon Explosion 05"] = {
81921,
},
["Bloodsail's End: Summon Explosion 06"] = {
81922,
},
["Bloodsail's End: Summon Explosion 07"] = {
81923,
},
["Bloodsail's End: Summon Explosion 08"] = {
81924,
},
["Bloodsail's End: Summon Explosion 09"] = {
81925,
},
["Bloodsail's End: Summon Explosion 10"] = {
81926,
},
["Seat 2"] = {
236859,
},
["Force Cast Seat 2"] = {
81928,
},
["侏儒X光瞄准镜"] = {
84428,
},
["R19型威胁搜寻器"] = {
84408,
},
["保险器移除工具"] = {
84410,
},
["便携式世界毁灭者"] = {
84412,
},
["天堂之怒"] = {
81939,
81940,
81941,
232861,
},
["巫毒行动"] = {
81944,
},
["昏迷突袭"] = {
81949,
81957,
},
["Summon Personal Guardian (Friendly)"] = {
81950,
},
["Reverse Cast Ride - Seat 2"] = {
81951,
},
["召唤黑暗烈焰"] = {
81953,
82066,
82097,
},
["Showdown Phase Shift"] = {
81955,
},
["Cosmetic - Panic Arms"] = {
81959,
},
["Bloodsail's End: Summon Explosion Self"] = {
81963,
},
["Free Wil'hai: Shrunken Tentacle Horror - Constrict Cover"] = {
81965,
},
["Rope 1"] = {
81974,
},
["Bloodsail's End: Stun Self"] = {
81981,
},
["Bloodsail's End: Spacer Aura"] = {
81986,
},
["Bloodsail's End: Teleport"] = {
81991,
},
["Rope 2"] = {
81992,
},
["Summon Personal Guardian (Keeshan)"] = {
82002,
82091,
},
["Summon Personal Guardian (Messner)"] = {
82004,
82090,
},
["Summon Personal Guardian (Jorgensen)"] = {
82005,
82089,
},
["Summon Personal Guardian (Danforth)"] = {
82007,
82088,
},
["Summon Personal Guardian (Krakauer)"] = {
82008,
82087,
},
["摊牌"] = {
82010,
82086,
},
["贵族"] = {
82020,
},
["Player Summon Naga HORDE"] = {
82021,
},
["Final Confrontation: Ultimate Footbomb Uniform Aura 01"] = {
82022,
},
["Final Confrontation: Ultimate Footbomb Uniform Aura 02"] = {
82023,
},
["Taking Care of Business: Sassy's Incentive"] = {
82025,
},
["Bloodsail's End: Summon Yell"] = {
82026,
},
["Close Escort: Summon Needlerock Pummeller"] = {
82027,
},
["巫毒符咒"] = {
82028,
},
["摔角重击"] = {
82036,
82040,
},
["Something that Burns: Summon Magmatooth"] = {
82043,
},
["土灵投石车"] = {
82046,
82261,
},
["莫格霍尔劈杀"] = {
82048,
82049,
82050,
},
["Bloodsail's End: Summon Wind Rider"] = {
82051,
},
["目标警告"] = {
82052,
},
["Bloodsail's End: Sleeping"] = {
82054,
},
["召唤Oliver Harris"] = {
82055,
},
["召唤基特斯"] = {
82056,
},
["召唤处斩"] = {
82057,
},
["哈瑞斯的针剂"] = {
294343,
},
["Apply Quest Invis Zone 18"] = {
82059,
},
["Detect: Quest Invis Zone 18"] = {
82060,
},
["B连广播"] = {
82065,
},
["Darkblaze Transform"] = {
82067,
},
["Stitches Attacks - Fire Skybox"] = {
82071,
},
["击败黑暗烈焰"] = {
82077,
},
["清除黑暗烈焰光环"] = {
82092,
},
["召唤潜望镜车辆"] = {
82093,
},
["基沙恩触发"] = {
82095,
},
["Darkblaze Kill Credit"] = {
82096,
},
["骑乘黑暗烈焰"] = {
82098,
},
["Apply Quest Invis Zone 19"] = {
82099,
},
["Detect: Quest Invis Zone 19"] = {
82100,
},
["大地震动"] = {
82102,
259721,
304196,
304199,
304201,
},
["潜艇镜头光柱"] = {
82103,
},
["珊蒂斯的标记"] = {
82108,
},
["月光射线"] = {
145312,
},
["沙德拉嘲讽光环"] = {
82121,
},
["嘲讽脉冲"] = {
82122,
},
["腐蚀：畸变"] = {
82125,
82167,
},
["呼救"] = {
82137,
149218,
158197,
158590,
173233,
184038,
194861,
218535,
249306,
255209,
257554,
299784,
299903,
330039,
338471,
342378,
1227400,
1318983,
},
["召唤唤地者托伦斯卡"] = {
82138,
},
["Therazane Ping 000"] = {
82141,
},
["Therazane Ping 000, Master"] = {
82142,
},
["Therazane Ping 001"] = {
82143,
},
["Therazane Ping 001, Master"] = {
82144,
},
["Therazane Ping 002"] = {
82145,
},
["Therazane Ping 002, Master"] = {
82146,
},
["Therazane Ping 003"] = {
82147,
},
["Therazane Ping 003, Master"] = {
82148,
},
["Therazane Ping 004"] = {
82149,
},
["Therazane Ping 004, Master"] = {
82150,
},
["Therazane Ping 005"] = {
82152,
},
["Therazane Ping 005, Master"] = {
82153,
},
["Therazane Ping 006"] = {
82154,
},
["Therazane Ping 006, Master"] = {
82155,
},
["Therazane Ping 007"] = {
82156,
},
["Therazane Ping 007, Master"] = {
82157,
},
["Therazane Ping 008"] = {
82159,
},
["Therazane Ping 008, Master"] = {
82160,
},
["Therazane Ping 009"] = {
82161,
},
["Therazane Ping 009, Master"] = {
82162,
},
["Therazane Ping 010"] = {
82164,
},
["Therazane Ping 010, Master"] = {
82165,
},
["锚住"] = {
82166,
262924,
262925,
262930,
269509,
269649,
},
["腐蚀：绝对"] = {
82193,
},
["艾露恩的反应"] = {
82171,
},
["Elune's Response Effect"] = {
82172,
},
["解除武装的机甲伙伴"] = {
84413,
},
["脊骨治疗注射器"] = {
82184,
82200,
},
["Z50法力补充器"] = {
82186,
},
["抚慰熏香云"] = {
82198,
82199,
},
["黑暗哀嚎"] = {
82195,
82197,
82203,
},
["撕裂俯冲"] = {
82202,
391308,
},
["Stone Dragon Attack Me Ping"] = {
82208,
},
["Soothing Incense Threat Transfer Reaction"] = {
82211,
},
["Spared From Madness: Summon Berrin"] = {
82212,
},
["Spared From Madness: Summon Junis"] = {
82213,
},
["Spared From Madness: Summon Osborn"] = {
82214,
},
["Stone Drake Ping Master"] = {
82222,
},
["传送至反抗军营地"] = {
82223,
},
["魔刃重击"] = {
82228,
82247,
},
["Naz'jar vs. Sub 00"] = {
82229,
},
["Force Player to Summon Guillotine"] = {
82231,
},
["Generic Quest Invisibility 1 Cancel (CURRENT TARGET)"] = {
82232,
},
["鞭尾龙幼雏：接近蜥蜴肉"] = {
82233,
},
["Force Player to Summon Oliver Harris"] = {
82234,
},
["Force Player to Summon Jitters"] = {
82236,
},
["更新相位变换"] = {
1285945,
1299477,
},
["第三章相位变换光环"] = {
82239,
},
["Camera Transform - Vashj'ir - Naz'jar vs Submarine"] = {
82251,
},
["窒息的基特斯"] = {
82262,
},
["Duskwood - Choked By Sven"] = {
82266,
},
["Strip See Quest Invis 1"] = {
82270,
},
["Forcecast: See Quest Invis 2"] = {
82271,
},
["召唤最终扎伊拉以及升级隐形"] = {
82273,
},
["召唤最终克罗格"] = {
82274,
},
["Generic - Dummy to Demon Creator"] = {
82279,
},
["Update Phase Shift and Summon NPCs"] = {
82283,
},
["元素静止"] = {
82285,
},
["Cry For The Moon - Regain Quest Invis Detection"] = {
82286,
},
["已冷却"] = {
82287,
},
["Raven Hill Questgiver Vision (Quest 01)"] = {
82288,
},
["Raven Hill Questgiver Vision (Quest 02)"] = {
82289,
},
["Player Cues Garrosh 01"] = {
82290,
},
["Player Cues Garrosh 02"] = {
82291,
},
["Force Garrosh Cue 01"] = {
82292,
},
["Cry For The Moon Quest Invis - Accept Cancel"] = {
82293,
},
["飞行幼龙之死"] = {
82295,
},
["Force Garrosh Cue 02"] = {
82296,
},
["脓血"] = {
82333,
82337,
},
["Alliance Sub Camera Bunny Beam"] = {
82302,
},
["Reverse Cast Ride - Seat 2 - Generic"] = {
82315,
},
["A Lashtail Hatchling: Approach Buried Fetish (A)"] = {
82323,
},
["A Lashtail Hatchling: Create Fetish (A)"] = {
82324,
},
["Cue Dragonmaw Minions to Despawn"] = {
82325,
},
["A Lashtail Hatchling: Fetish in Mouth Visual (A)"] = {
82328,
},
["传送（地）"] = {
82329,
},
["传送（风）"] = {
82330,
},
["传送（火）"] = {
82331,
},
["传送（水）"] = {
82332,
},
["兽人携带石块"] = {
82334,
},
["Bloodlord Mandokir: Summon Mandokir Running (A)"] = {
82340,
},
["Generic Quest Invisibility 4"] = {
82343,
},
["合并生命"] = {
82344,
},
["暗影虹吸"] = {
82354,
82355,
136319,
136987,
138312,
138313,
},
["Corruption of the Old God Visual"] = {
82356,
},
["Generic Quest Invisibility 6"] = {
82358,
},
["泥泞"] = {
82383,
},
["Post-Sub Drown Effect"] = {
82398,
},
["See Raptor: Teleport Out A"] = {
82399,
},
["Transfer to Neptulon Event - Alliance"] = {
82400,
},
["See Raptor: Teleport Out H"] = {
82401,
},
["地磁引力！"] = {
82403,
},
["See Raptor: Teleport Out Master"] = {
82404,
},
["盾牌拿反了"] = {
82406,
},
["痛苦震击"] = {
82407,
},
["衰弱光线"] = {
324744,
346257,
},
["黑暗造物"] = {
82433,
},
["Flying Drake Death, Ground"] = {
82418,
},
["Post-Sub Drown Effect (Alliance)"] = {
82440,
},
["Teleport Alliance Camera Vehicle 01"] = {
82449,
},
["龙喉哨站到到奥格瑞玛的传送门"] = {
82450,
},
["变形眼球触须"] = {
82451,
},
["Therazane Audience Credit"] = {
82453,
},
["Portal to Orgrimmar Visual"] = {
82454,
},
["召唤小船"] = {
82457,
},
["Sprout No More: Ground Eruption then Despawn Aura"] = {
82458,
},
["龙喉哨站庆祝"] = {
82472,
},
["Dragonmaw Portal Visibility"] = {
82477,
},
["我的工资付不起：飞行"] = {
82501,
},
["探险者协会挖掘场：飞行"] = {
82504,
},
["反复鞭笞"] = {
82506,
},
["古加尔的冲击波"] = {
82518,
86028,
},
["古加尔之怒"] = {
82524,
86027,
},
["Cosmetic - Earth Channel (Omni w/World effects)"] = {
82526,
},
["潜水艇气泡侧路"] = {
82527,
},
["化石冲击波"] = {
82528,
82534,
},
["Face Random Player"] = {
82530,
82532,
},
["黑暗吞噬"] = {
287876,
},
["Sprout No More: Summon War Guardian"] = {
82535,
},
["战争卫士"] = {
82537,
},
["OLD_Kill Command"] = {
82538,
},
["Summon Zoltrik + Drake"] = {
82553,
},
["投掷巨石光环"] = {
82555,
82556,
},
["Camera Channel Beam"] = {
82557,
106506,
},
["Canyon Ettin Spawn Spell"] = {
82558,
},
["Canyon Ettin Despawns"] = {
82561,
},
["减缓"] = {
82562,
126159,
333108,
333109,
372704,
372705,
},
["举起石头骑乘"] = {
82566,
},
["Generic Guardian Aura, Trigger 99"] = {
82568,
},
["制造宠物等待"] = {
82569,
},
["制造宠物跟随"] = {
82570,
},
["Cosmetic - Shaman Rocks"] = {
82571,
},
["暮光圈捕器北"] = {
82572,
},
["暮光圈捕器西"] = {
82573,
},
["暮光圈捕器南"] = {
82574,
},
["暮光圈捕器东"] = {
82575,
},
["暮光圈捕器光柱"] = {
82576,
},
["Reverse Cast Ride Camera Bunny (Seat 4)"] = {
82581,
84318,
},
["Kraken Camera Bunny Beam"] = {
82583,
},
["召唤Stone Drake车辆"] = {
82586,
},
["窒息的烟雾弹"] = {
82589,
},
["Forcecast Summon Drakes"] = {
82590,
},
["取消B连战地工具"] = {
82591,
82592,
},
["暴躁"] = {
82604,
131910,
169710,
229621,
399777,
441848,
442034,
1292203,
1298974,
},
["High Priest Venoxis: Summon Balloon (H)"] = {
82605,
},
["High Priest Venoxis: Summon Plane (A)"] = {
82606,
},
["High Priest Venoxis: Teleport Out A"] = {
82607,
},
["野猪人冲锋"] = {
82610,
},
["兽人携带草垛"] = {
82612,
},
["割草"] = {
82614,
},
["Portal to Dragonmaw Visual"] = {
82620,
},
["奥格瑞玛传送门至龙喉"] = {
82621,
},
["Rescue the King... and the Prince: Left Hand Chains"] = {
82623,
},
["Rescue the King... and the Prince: Right Hand Chains"] = {
82624,
},
["接地离子护盾"] = {
82626,
84427,
},
["Forcecast Despawn Trigger"] = {
82628,
},
["塔楼攻击奖励"] = {
82629,
},
["消耗古神之血"] = {
82630,
82634,
82659,
},
["烈焰跳劈"] = {
82635,
},
["萨乌拉诺克可见"] = {
82638,
},
["源质幼龙"] = {
84418,
},
["Be Raptor: Freeze Hatchling"] = {
82646,
},
["天气——大雨"] = {
82651,
},
["Ride Vehicle (Force Owner to Ride, No Restrictions)"] = {
82653,
88197,
213174,
},
["烈焰充盈"] = {
413977,
},
["刀叶盾刺"] = {
82671,
},
["故障传送"] = {
1220498,
},
["Teleport (DND)"] = {
82677,
82678,
82679,
82680,
82681,
94962,
95063,
95064,
95065,
95066,
95067,
95068,
95069,
95070,
95071,
95072,
95073,
95074,
95075,
95076,
95077,
95078,
95079,
95080,
95081,
95082,
95083,
95084,
95085,
95086,
95087,
95088,
95089,
95090,
95091,
95092,
95093,
95094,
95095,
95096,
95097,
95098,
95099,
95100,
95101,
95102,
95103,
95104,
95105,
95106,
95107,
95108,
95109,
95110,
95111,
95112,
95113,
95114,
95115,
95116,
95117,
95118,
95119,
95120,
95121,
95122,
95123,
95124,
95125,
95126,
95127,
95128,
95129,
95130,
95131,
95132,
95133,
95134,
95135,
95136,
95137,
95138,
95139,
95140,
95141,
95142,
95143,
95144,
95145,
95146,
95147,
95148,
95149,
95150,
95151,
95152,
95153,
95154,
95155,
95156,
95157,
95158,
95159,
95160,
95161,
95162,
147465,
147467,
147468,
147469,
147470,
147471,
147472,
147473,
147475,
210765,
210767,
210771,
210775,
210776,
210778,
210782,
210785,
210793,
},
["水炸弹"] = {
405555,
405619,
},
["引爆的地雷"] = {
82702,
},
["狂潮拖曳"] = {
82703,
},
["猛咬甩飞"] = {
82704,
},
["皮普的混合剂"] = {
82705,
91106,
},
["熟睡"] = {
82706,
169668,
},
["占位符传送开始"] = {
82709,
128799,
},
["软泥帽子"] = {
82710,
466070,
},
["遁入暗影"] = {
82715,
131233,
131235,
183789,
245856,
245864,
245871,
422965,
1257880,
},
["召唤迷你水元素"] = {
82718,
82719,
},
["Reverse Cast Ride Vehicle (HC)"] = {
82721,
203470,
},
["风暴之眼"] = {
82724,
89107,
200911,
203955,
211127,
263795,
381708,
387620,
420610,
1323050,
},
["暮光轰击"] = {
82727,
},
["寒冰宝珠"] = {
165443,
165501,
},
["水流长枪"] = {
106097,
106098,
106241,
106250,
125988,
396904,
},
["血祭"] = {
119561,
143280,
143282,
143283,
143284,
143287,
143288,
143289,
143318,
143319,
143320,
143321,
163586,
},
["邪恶水蛭"] = {
82754,
},
["召唤邪恶水蛭"] = {
82757,
},
["强猛之怒混剂"] = {
82759,
},
["巨兽跳跃"] = {
82761,
},
["浸水"] = {
215887,
283779,
298107,
},
["Flight Start Trigger"] = {
82770,
},
["Deepholm - Stormstone Visual"] = {
82771,
82780,
},
["Flight Start Yell Trigger"] = {
82773,
},
["巨匠级工程学"] = {
82775,
},
["跃向幼龙!"] = {
82776,
93808,
},
["Reverse Cast Ride Vehicle, Seat 2"] = {
82778,
106617,
},
["Recover the Fallen: Loot FX"] = {
82781,
},
["Naz'jar's Beam 01"] = {
82787,
},
["口部隧道"] = {
82790,
},
["飞跃啮咬"] = {
82797,
98701,
248471,
},
["工头之锄"] = {
82801,
},
["抽击风暴"] = {
82802,
82803,
207658,
207659,
415568,
415570,
},
["Anduin Wrynn Quest Invis"] = {
82804,
},
["Murloc Pheromone Mass Trigger"] = {
82805,
},
["护送王子"] = {
82806,
},
["自然之辉"] = {
82807,
},
["王座上的安度因"] = {
82809,
},
["野性孢子"] = {
82810,
},
["Wind-devil Escort Credit"] = {
82814,
},
["Face Away From Current Target"] = {
82818,
},
["Face Away From Me"] = {
82819,
},
["隐形场"] = {
84424,
},
["强猛气流"] = {
82821,
82822,
83083,
126019,
},
["召唤安度因[王座大厅]"] = {
82823,
},
["Recover the Fallen: Summon Laughing Sister's Corpse"] = {
82824,
},
["Force Player to Update Auras"] = {
82826,
103068,
},
["毁灭重击"] = {
82830,
126905,
126906,
155673,
169158,
280155,
},
["Dust Explosion State"] = {
82831,
},
["毒物学"] = {
82832,
82833,
},
["易伤"] = {
82840,
118676,
170967,
179512,
183239,
229495,
238247,
286004,
286186,
307197,
373702,
373705,
389976,
1257011,
1289510,
},
["岩石重击"] = {
82841,
257549,
},
["奥丹姆雷雨云（大）"] = {
82843,
},
["The Axe of Earthly Sundering: Axe Return"] = {
82845,
},
["Cosmetic - Target Impact Emote - Point (Animation Only)"] = {
82849,
},
["One With the Ground: Summon Ground Vehicle"] = {
82852,
},
["融合大地"] = {
82853,
},
["力场干扰"] = {
82854,
},
["光彩夺目"] = {
82855,
},
["地狱飞跃"] = {
82856,
87645,
87650,
},
["地狱冲击"] = {
82859,
194100,
},
["召唤拾骨狂战士"] = {
82861,
},
["One With the Ground: Ground Vehicle Burrow Aura"] = {
82863,
},
["穿刺猛击保护"] = {
82864,
},
["空气元素变形"] = {
82865,
},
["幽灵出生"] = {
82866,
85981,
},
["暮光圈捕器"] = {
82869,
},
["召唤安度因的狮鹫"] = {
82870,
},
["召唤拾骨狂战士：飞弹"] = {
82875,
},
["奇美隆近战攻击"] = {
82879,
},
["暗影烈焰状态"] = {
82880,
109245,
},
["突破"] = {
82881,
151482,
274570,
274571,
},
["双重攻击"] = {
82882,
88826,
282254,
286275,
},
["高弗雷的眼镜"] = {
82888,
},
["至死方休"] = {
82890,
82934,
},
["召唤瓦丝琪尔漩涡交通工具"] = {
82891,
},
["Update Bind to Greymane Manor"] = {
82892,
},
["Update Zone Auras - AoE"] = {
82896,
},
["传送至漩涡下"] = {
82903,
},
["奇美隆技能"] = {
82904,
},
["Summon Vashj'ir Whirlpool Vehicle Trigger"] = {
82905,
},
["化脓之血"] = {
82914,
},
["Respect for the Fallen: Loot FX - Delgren the Purifier"] = {
82917,
},
["狂轰滥炸"] = {
82921,
106885,
119512,
119798,
378880,
386875,
405804,
412251,
430222,
430228,
1288342,
1288348,
1296949,
1296951,
},
["Ever So Lonely: Rope Channel"] = {
82922,
},
["活动炸弹爆炸"] = {
82923,
},
["Twin Peaks Instakill"] = {
82927,
135352,
135354,
},
["小小的吸引力：Cauldron Explosion"] = {
82933,
},
["小小的吸引力：Cauldron Projectile"] = {
82936,
},
["Cosmetic Ice Block"] = {
82950,
},
["AoBB: Drunken Singing Worgen Pirate"] = {
82951,
},
["弹簧"] = {
82952,
},
["厄祖玛特墨水"] = {
82953,
},
["召唤深水猎手艾金图斯"] = {
82956,
},
["Sira'kess Ping 000"] = {
82957,
},
["Sira'kess Ping 000 (Master)"] = {
82958,
},
["The Wolf - Player Switches Seats"] = {
82959,
},
["乌索克介绍跳跃"] = {
82960,
},
["吃糖"] = {
82961,
82962,
82966,
},
["Durak Trigger"] = {
82963,
},
["Lady Naz'jar Ping 000"] = {
82964,
},
["Lady Naz'jar Ping 000 (Master)"] = {
82965,
},
["Lady Naz'jar Ping 001"] = {
82967,
},
["Lady Naz'jar Ping 001 (Master)"] = {
82968,
},
["Durak's Transform"] = {
82969,
},
["吃糖——我能吃糖吗？"] = {
82970,
},
["电波冲击"] = {
289153,
},
["窗口破碎"] = {
82974,
},
["召唤金加塔尔深水猎手"] = {
82975,
},
["召唤埃卓凯丝奴隶"] = {
82976,
},
["召唤希拉柯丝海潮女祭司"] = {
82977,
},
["Cosmetic - Alpha State 25%"] = {
82978,
110277,
110533,
},
["Generic Quest Invisibility, Magic"] = {
82979,
},
["潜水艇环境"] = {
82983,
},
["北方隧道禁区光环"] = {
82990,
},
["西北区禁区光环"] = {
82991,
},
["利亚姆镜头"] = {
82993,
},
["Forcecast Liam Camera"] = {
82994,
},
["召唤救援气球，部落"] = {
82995,
},
["骑乘触须"] = {
184070,
},
["Forcecast Summon Rescue Balloon, Horde"] = {
82997,
},
["萨比诺的气球支持绳"] = {
82998,
},
["See Quest Invis 14"] = {
82999,
83365,
84035,
84501,
86876,
89153,
91947,
98352,
98549,
105157,
106475,
119306,
124264,
},
["Defending the Rift Kill Credit"] = {
83000,
},
["战争期盼"] = {
83020,
83022,
},
["变形检测"] = {
83023,
},
["Naz'jar vs. Sub 01"] = {
83024,
},
["勘测员死亡"] = {
83025,
},
["Camera Transform - Vashj'ir - Naz'jar vs HORDE Sub"] = {
83026,
},
["传送部落照相车辆"] = {
83028,
},
["Horde Sub Camera Bunny Beam"] = {
83029,
},
["Horde Sub Camera Bunny Beam 01"] = {
83030,
},
["Post-Sub Drown Effect (HORDE)"] = {
83031,
},
["Transfer to Neptulon Event - HORDE"] = {
83032,
},
["Phase 20 - Neptulon Event - Alliance"] = {
83033,
},
["AOE Summon Player Camera HORDE"] = {
83034,
},
["Summon Camera Bunny - HORDE"] = {
83035,
},
["Naz'jar Camera Bunny Beam H"] = {
83036,
},
["Kraken Camera Bunny Beam HORDE"] = {
83037,
},
["Naz'jar's Beam HORDE 00"] = {
83038,
},
["Naz'jar's Beam 01 HORDE"] = {
83041,
},
["Quest Invisibility Detection 6"] = {
83042,
102612,
},
["Invisibility Detection 8"] = {
83043,
},
["AOE See Quest Invis 8"] = {
83044,
},
["AOE See Quest Invis 6"] = {
83045,
},
["黑云压境"] = {
83048,
83790,
124065,
420131,
},
["Dun Morogh - Coldridge Valley - Judgment Credit Force Cast"] = {
83052,
},
["Dun Morogh - Coldridge Valley - Judgment Credit Periodic"] = {
83053,
},
["Cosmetic Frost Effect"] = {
83056,
},
["Cosmetic Frost Cloud Effect"] = {
83065,
},
["哀嚎之风"] = {
329526,
},
["Baby Back"] = {
83072,
109810,
404278,
},
["Player Bails Cue"] = {
83075,
96614,
96746,
115558,
},
["I Ain't Sayin'...: Corn Aura"] = {
83076,
},
["I Ain't Sayin'...: Apple Aura"] = {
83079,
},
["Generic Quest Invisibility 15"] = {
83080,
},
["See Quest Invis 15"] = {
83081,
83671,
84712,
86879,
89184,
91948,
98361,
98550,
105158,
106493,
119307,
124265,
},
["大地下陷"] = {
83095,
118646,
164276,
194175,
202142,
281397,
361396,
460183,
},
["闪电魔棒"] = {
105342,
116569,
156498,
156501,
156505,
156509,
156733,
168466,
},
["Cancel Mod Aura Vision"] = {
83102,
85559,
131366,
},
["Latent Disease: Summon Plague Tangle"] = {
83105,
},
["手榴弹"] = {
135592,
273918,
},
["The Endless Flow: Kill Credit"] = {
83109,
},
["Tol'vir Land Mine Visual"] = {
83110,
},
["Land Mine Player Search Trigger"] = {
83111,
},
["玩家搜寻地雷效果"] = {
83112,
},
["Irresistible Pool Pony: Summon Naga Hatchling 03"] = {
83115,
},
["Irresistible Pool Pony: Summon Naga Hatchling 04"] = {
83116,
},
["I am a Twilight Portal"] = {
83117,
},
["厄祖玛特骑乘光环"] = {
83119,
},
["厄祖玛特公共冲击周期"] = {
83120,
83126,
},
["召唤安多哈尔亡灵卫兵"] = {
83121,
},
["投掷地雷"] = {
258224,
285356,
472633,
},
["召唤安多哈尔防御者"] = {
83135,
},
["开膛劈砍"] = {
83136,
83939,
},
["Mod Speed 100%"] = {
83141,
},
["Irresistible Pool Pony: Loot FX"] = {
83142,
},
["Forsaken Trooper Master Script"] = {
83149,
83997,
84139,
84140,
},
["Forsaken Trooper (Male, Human 01)"] = {
83150,
},
["Forsaken Trooper (Female, Human 01)"] = {
83152,
},
["Forsaken Trooper (Male, Human 02)"] = {
83163,
},
["Forsaken Trooper (Male, Human 03)"] = {
83164,
},
["Forsaken Trooper (Male, Human 04)"] = {
83165,
},
["Forsaken Trooper (Female, Human 02)"] = {
83166,
},
["Forsaken Trooper (Female, Human 03)"] = {
83167,
},
["Forsaken Trooper (Female, Human 04)"] = {
83168,
},
["暴风雨"] = {
83170,
83406,
83414,
84512,
84616,
148539,
148543,
161112,
272538,
385909,
429196,
434285,
1229074,
1250268,
},
["找到"] = {
83172,
},
["唤醒被遗忘者"] = {
83173,
83993,
84143,
84197,
85197,
85411,
85950,
274625,
},
["Find Whitetail Fox Aura"] = {
83174,
},
["Who Needs Cauldrons: Drum Placed"] = {
83230,
},
["Felstone Field - Green Radiation (Very Large)"] = {
83234,
},
["抛掷"] = {
83235,
83236,
183466,
183536,
184057,
184297,
190342,
190414,
190415,
190428,
241192,
246621,
284950,
285166,
285186,
285759,
285880,
287034,
287036,
288320,
288321,
288969,
289084,
289129,
289139,
289252,
289255,
289291,
289365,
289370,
314492,
323682,
357187,
357198,
384498,
384503,
472466,
472468,
1280594,
1280599,
1280623,
1280653,
1280654,
},
["Cosmetic - Purple Vertex State"] = {
83237,
},
["白色黑洞"] = {
83238,
},
["向窗口冲锋"] = {
83240,
83653,
},
["跳到地上"] = {
83241,
83652,
144956,
162742,
},
["召唤宠物 2"] = {
83242,
321186,
},
["召唤宠物 3"] = {
83243,
},
["召唤宠物 4"] = {
83244,
},
["召唤宠物 5"] = {
83245,
},
["See Quest Invis 11"] = {
83304,
83937,
84890,
84907,
85356,
85753,
85806,
86836,
87007,
87425,
87692,
89700,
90845,
91868,
97466,
98510,
102400,
106472,
109100,
117501,
124261,
127678,
129211,
131438,
151381,
},
["Generic Quest Invisibility 11"] = {
83305,
},
["See Quest Invis 12"] = {
83322,
83938,
85797,
85967,
86837,
87428,
97523,
98512,
102521,
106473,
124262,
127679,
},
["Generic Quest Invisibility 12"] = {
83323,
},
["严重撞伤"] = {
83339,
},
["Summon Murloc Add Periodic"] = {
83357,
83416,
},
["Summon Murloc Add Effect"] = {
83358,
},
["Summon Murloc Add Trigger"] = {
83360,
},
["火焰图腾"] = {
83361,
},
["Deepholm - Intro Camera"] = {
83362,
},
["Generic Dummy Channel"] = {
83363,
},
["See Quest Invis 13"] = {
83364,
84019,
85818,
86875,
91898,
98344,
98513,
105156,
106474,
119305,
124263,
127680,
},
["Throw Visual"] = {
83371,
},
["大地图腾"] = {
83373,
},
["水图腾"] = {
83374,
},
["空气图腾"] = {
83375,
},
["Seat 3"] = {
236860,
},
["Force Cast Seat 3"] = {
83377,
},
["Seat 4"] = {
236861,
},
["Force Cast Seat 4"] = {
83380,
},
["蒸汽喷吐"] = {
92399,
92401,
147865,
153160,
222092,
437107,
},
["Welcome to Silverpine Credit"] = {
83384,
},
["Forcecast Intro Camera"] = {
83390,
},
["Maruut Conversation Credit"] = {
83407,
},
["I Ain't Sayin': Summon Thrashing Pumpkin"] = {
83409,
},
["I Ain't Sayin': Summon Pome Wraith"] = {
83410,
},
["I Ain't Sayin': Summon Corn Stalker"] = {
83411,
},
["强制飞行"] = {
83412,
},
["Dark Ranger Velonara Shadow Channel Cathedral gjc"] = {
83413,
},
["束缚意志"] = {
83432,
84246,
},
["Summon Lt Add Effect"] = {
83435,
},
["Summon Lt Add Periodic"] = {
83436,
},
["Summon Lt Add Trigger"] = {
83437,
},
["Summon Caster Add Periodic"] = {
83440,
},
["Summon Caster Add Trigger"] = {
83441,
},
["Summon Caster Add Effect"] = {
83442,
},
["救龙"] = {
83447,
83589,
83590,
83591,
},
["Aquatic Form (Visual)"] = {
83448,
},
["Force Player to Summon Anduin"] = {
83451,
},
["护送赞吉吉"] = {
83456,
83819,
},
["无法力消耗，法力回复"] = {
83458,
},
["魔法锁链"] = {
83464,
83467,
84238,
86802,
86803,
86805,
},
["Shockwave Summon Search"] = {
83466,
},
["Elemental Spawn Effecct"] = {
83469,
},
["奥术飞弹训练师"] = {
83470,
},
["Eject Passengers 3-8"] = {
83477,
},
["水中爆炸（下）"] = {
83479,
},
["Stormcaller Ping"] = {
83483,
},
["The Worst Druid: Wildlife Kill"] = {
83484,
},
["赞吉吉守卫光环"] = {
83485,
},
["Sharpbeak Taxi - Camp to Jintha'Alor - Force Cast"] = {
83486,
},
["终结"] = {
83489,
83490,
305600,
403535,
403810,
1284932,
},
["呼风"] = {
83491,
},
["奥拉基尔的祝福"] = {
83493,
},
["Taxi: Aerie Peak to Stormfeather Outpost"] = {
83496,
},
["永恒之火"] = {
83503,
315209,
},
["厄祖玛特的枯萎"] = {
83506,
83525,
83585,
83607,
83672,
},
["非自然之力"] = {
83507,
299150,
299151,
},
["无法力消耗"] = {
83511,
},
["治疗我！"] = {
83514,
83517,
84281,
},
["末日草之雾"] = {
83523,
},
["召唤厄祖玛特的枯萎"] = {
83524,
83606,
},
["[DND] Falling"] = {
83569,
},
["凋零化合药剂"] = {
83573,
},
["融入大地"] = {
83581,
},
["召唤亡灵蝙蝠"] = {
83584,
},
["疯狂游荡"] = {
83586,
},
["Question Slave"] = {
83588,
},
["亡灵蝙蝠光环"] = {
83600,
},
["时间膨胀"] = {
83601,
233296,
233297,
233298,
361029,
393828,
},
["石化碰触"] = {
83603,
},
["召唤壁炉谷野马"] = {
83604,
},
["嘶鸣"] = {
83605,
139296,
139298,
140129,
140227,
140570,
162981,
275745,
},
["萎缩毒液"] = {
83609,
},
["扛桶的人类"] = {
83610,
},
["虚空失明"] = {
83611,
},
["扛木板的人类"] = {
83615,
},
["蜘蛛捕杀"] = {
83621,
},
["浴血奋战"] = {
83639,
83640,
90394,
90395,
90923,
90925,
113344,
186727,
186728,
197039,
335096,
461288,
},
["Spider Slay Kill Credit"] = {
83642,
},
["光滑泡沫"] = {
274516,
},
["Throw Land Mines Target Trigger"] = {
83646,
},
["Summon Kite Add Effect"] = {
83647,
},
["Summon Kite Add Trigger"] = {
83648,
},
["Summon Kite Add Periodic"] = {
83649,
},
["狂怒碎击"] = {
83650,
},
["Kite Add Spawn Speed"] = {
83651,
},
["锤拳"] = {
83654,
83655,
141104,
},
["召唤燃烧之灵"] = {
83656,
},
["召唤神殿最终镜头"] = {
83659,
},
["克莉丝塔萨的气息"] = {
83664,
},
["寒冰之王检查"] = {
83674,
},
["Cue Anduin Interrogation"] = {
83679,
},
["设定生命值（随机75-100%）"] = {
83680,
},
["火舌"] = {
176034,
},
["狂乱攻击"] = {
83693,
107120,
107121,
125900,
125902,
134983,
146527,
146531,
146535,
146536,
236720,
236725,
279051,
279052,
279056,
279061,
340056,
391140,
},
["弗莱拉斯先驱"] = {
83694,
},
["Temple Finale Camera Timer"] = {
83696,
},
["Phase Shift: Temple Completion"] = {
83700,
},
["Cosmetic - Uldum Statue Anim Kit"] = {
83702,
87617,
87640,
},
["水面之上"] = {
83704,
},
["灼热气息"] = {
247401,
251801,
369799,
371017,
402048,
402049,
407393,
412556,
417312,
},
["安度因的审讯"] = {
83708,
},
["大地碎裂"] = {
84175,
153600,
153632,
153636,
153637,
185372,
258188,
},
["天灾炸弹"] = {
83716,
},
["Cosmetic - Fire Beam State Base"] = {
83740,
},
["Cosmetic - Frost Beam State Base"] = {
83741,
},
["Cosmetic - Lightning Beam State Base"] = {
83742,
},
["Cosmetic - Twilight Fire Beam State Base"] = {
83743,
},
["水结界"] = {
83745,
},
["空气结界"] = {
83746,
},
["收缩蘑菇"] = {
83747,
},
["召唤死亡猎手尤瑞克"] = {
83751,
},
["召唤克罗雷"] = {
83752,
84055,
85877,
187008,
187011,
187020,
},
["召唤血牙"] = {
83753,
84054,
85878,
90209,
},
["Despawn All Summons"] = {
83754,
83770,
83840,
83935,
84011,
84065,
84066,
84173,
84174,
84940,
85080,
85165,
85166,
85520,
85865,
88763,
88794,
89294,
89982,
90127,
90131,
90204,
90414,
90749,
91392,
91606,
94430,
97583,
110766,
129857,
168608,
362926,
},
["取消召唤"] = {
83755,
207723,
247973,
247974,
247975,
247976,
247977,
352272,
363900,
365363,
365364,
387696,
1215860,
1225124,
1226346,
1269362,
},
["召唤隐藏点"] = {
83756,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Waterbolt"] = {
83757,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Firebolt"] = {
83758,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Airbolt"] = {
83759,
},
["蜘蛛捕杀光环"] = {
83761,
},
["召唤克罗雷/血牙主人"] = {
83762,
},
["Armoire Camera"] = {
83763,
83764,
84103,
84111,
},
["Fight Fire and Water and Air with...: Haethen Kaul - Dummy Earthbolt"] = {
83765,
},
["Bear Form (Visual)"] = {
83766,
},
["Armore Camera"] = {
83768,
83769,
84104,
84112,
},
["壁炉谷野马"] = {
83771,
},
["Conversation Trigger 01"] = {
83773,
83774,
83782,
84076,
},
["Conversation Trigger 02"] = {
83775,
83777,
83955,
84077,
85602,
},
["Conversation Trigger 03"] = {
83779,
83787,
85604,
},
["Reverse Cast Ride Vehicle"] = {
83781,
83904,
84109,
84470,
84898,
91945,
119963,
183933,
192549,
198177,
211703,
255427,
255428,
258344,
289028,
292278,
296886,
304226,
305113,
},
["Conversation Trigger 04"] = {
83784,
85202,
85606,
},
["Kill Credit Yorick"] = {
83786,
},
["藏在衣橱里"] = {
83788,
},
["踩扁蘑菇"] = {
83789,
},
["Armoire Invis"] = {
83793,
},
["异种真菌"] = {
83796,
},
["基尔图诺斯唾弃"] = {
83797,
},
["大地之箭"] = {
83799,
164951,
164952,
164953,
275820,
302275,
385166,
385171,
409016,
},
["Gargoyle Spit Aura"] = {
83800,
},
["便池"] = {
83803,
},
["拖曳块菌"] = {
83805,
},
["Cosmetic - Air Channel"] = {
83809,
},
["Cosmetic - Water Channel"] = {
83810,
237594,
279908,
},
["Cosmetic - Fire Channel"] = {
83811,
},
["释放被困住的疫病熊"] = {
83813,
},
["破碎大地"] = {
240653,
240688,
409258,
},
["游丝罗网"] = {
83826,
83827,
},
["Cow Innards Visible"] = {
83828,
},
["喝醉的水兵"] = {
83829,
83831,
83832,
},
["装饰蛮锤迷雾"] = {
83830,
},
["召唤兽人箱子"] = {
83835,
},
["召唤暮光袭击者"] = {
83836,
},
["捡起兽人箱子"] = {
83837,
83838,
},
["兽人海军新兵"] = {
83839,
},
["Kill Credit Sea Dog Crate"] = {
83843,
},
["结束伏击"] = {
83846,
},
["北海流之火"] = {
83859,
},
["Sea Pup Trigger"] = {
83865,
},
["剩余1.25秒——爆炸"] = {
83880,
83881,
},
["恶心"] = {
83885,
89491,
247441,
255503,
338183,
},
["Twilight Gate Complete"] = {
83886,
},
["元素之门完成"] = {
83887,
},
["Mulgore - Coldridge Valley - Judgment Credit Periodic"] = {
83888,
},
["装饰炉石"] = {
83889,
},
["剩余1.50秒——爆炸"] = {
83890,
83891,
},
["剩余1.75秒——爆炸"] = {
83892,
83893,
},
["剩余2秒——爆炸"] = {
83894,
83895,
},
["Consumption Effect"] = {
83900,
},
["炸药桶重击"] = {
83901,
},
["清理海潮涌动"] = {
83909,
},
["Cancel Consumption Ride"] = {
83911,
},
["Entering Aura"] = {
83912,
},
["离开光环"] = {
83913,
},
["Eavesdropping Credit"] = {
83916,
},
["投掷攻击"] = {
83918,
193411,
193412,
},
["释放蛛网受害者"] = {
83919,
83921,
83927,
},
["胡扔乱扔"] = {
83920,
},
["召唤小破喉咙"] = {
83932,
},
["耐久装备"] = {
83942,
83943,
},
["急速炉石"] = {
83944,
},
["亡命疾速"] = {
83950,
84559,
},
["公会邮件"] = {
83951,
},
["暗影环绕"] = {
101841,
},
["为了崇高正义"] = {
83953,
118483,
},
["跳动烈焰"] = {
180468,
},
["移动银行"] = {
83958,
},
["荣誉传诵"] = {
83959,
83960,
},
["阿加萨广播"] = {
83978,
},
["瓦格里的联结"] = {
83979,
84204,
},
["召唤天行者"] = {
83980,
},
["召唤Agatha"] = {
83982,
},
["天行者耗竭火焰"] = {
83984,
},
["枯萎喷射"] = {
88945,
89441,
96365,
192614,
283878,
},
["清除灵魂力量"] = {
83987,
},
["通报阿加萨"] = {
83990,
},
["侧滑"] = {
83991,
},
["召唤黑锋石像鬼"] = {
83994,
},
["侧滑效果"] = {
83995,
},
["Summon FTM 01"] = {
83998,
},
["Summon FTM 02"] = {
83999,
},
["Summon FTM 03"] = {
84000,
},
["Summon FTM 04"] = {
84001,
},
["Summon FTF 01"] = {
84002,
},
["Summon FTF 02"] = {
84003,
},
["Summon FTF 03"] = {
84004,
},
["Summon FTF 04"] = {
84005,
},
["源质绳钩破坏"] = {
84008,
},
["末日之吼"] = {
84012,
84992,
},
["召唤归降的瓦格里"] = {
84016,
84149,
84198,
},
["飞翔的女武神"] = {
84017,
1252190,
1252191,
1252517,
1252527,
},
["空气护盾"] = {
84018,
},
["Generic Quest Invisibility 13"] = {
84020,
},
["Close Escort: Earthen Catapult Arm"] = {
84023,
},
["Close Escort: Earthen Catapult Trunk 01"] = {
84024,
},
["Close Escort: Earthen Catapult Trunk 02"] = {
84025,
},
["Close Escort: Earthen Catapult Wheel"] = {
84026,
},
["Close Escort: Earthen Catapult Beam 01"] = {
84027,
},
["Close Escort: Earthen Catapult Beam 02"] = {
84028,
},
["起立！召唤效果"] = {
84029,
},
["脊骨刺穿"] = {
84031,
96099,
},
["撕下伪装的萨缪尔森"] = {
84033,
},
["Update Zone Auras and Phase Shift (Demon Creator)"] = {
84034,
},
["熔炼黑曜石"] = {
84038,
},
["Diamant Ping 001"] = {
84040,
},
["Diamant Ping 000, Master"] = {
84041,
},
["Diamant Ping 002"] = {
84042,
},
["Diamant Ping 001, Master"] = {
84043,
},
["Diamant Ping 003"] = {
84044,
},
["Diamant Ping 002, Master"] = {
84045,
},
["Diamant Ping 004"] = {
84046,
},
["Diamant Ping 003, Master"] = {
84047,
},
["Diamant Ping 005"] = {
84048,
},
["Diamant Ping 004, Master"] = {
84049,
},
["Diamant Ping 006"] = {
84050,
},
["Diamant Ping 005, Master"] = {
84051,
},
["召唤芬里斯演员"] = {
84053,
},
["召唤费恩·奥德利克"] = {
84056,
},
["召唤巴图罗·吉塞提"] = {
84057,
},
["召唤博学者迪布斯"] = {
84058,
},
["召唤赫尼·马雷布镇长"] = {
84059,
},
["召唤看护者斯密瑟斯"] = {
84060,
},
["召唤索菲亚"] = {
84061,
},
["Emote State - Applause / Cheer"] = {
84062,
},
["Cosmetic - State Dead (Animation Kit)"] = {
84063,
359824,
364075,
},
["大地之刺爆炸"] = {
84064,
},
["召唤芬里斯镜头"] = {
84068,
},
["召唤塞拉赞恩"] = {
84069,
},
["Emote State - Shout / Cheer"] = {
84070,
},
["Emote State - Exclaim / No"] = {
84072,
},
["Deepholm Intro Teleport"] = {
84073,
},
["General Trigger 08"] = {
84078,
},
["General Trigger 09"] = {
84079,
},
["Seat 02"] = {
84090,
84091,
90791,
90792,
91658,
91659,
},
["Forcecast Teleport"] = {
84093,
},
["猎头者长矛"] = {
84100,
},
["Deepholm Intro Taxi"] = {
84101,
},
["General Trigger 10"] = {
84102,
84107,
},
["泥泞爆溅"] = {
84105,
},
["厄祖玛特向后引导"] = {
84110,
},
["Force Cast Fenris Camera"] = {
84113,
},
["General Trigger 11"] = {
84114,
253555,
263800,
281053,
},
["水晶吸收引导"] = {
84115,
},
["让塞拉赞恩阵营保持中立"] = {
84116,
},
["See Quest Invis 16"] = {
84117,
87015,
89340,
91970,
98415,
98539,
105160,
106494,
124266,
},
["Sit Ground / Sit Loop / Ground Up on fade"] = {
84119,
},
["传送——东部尖塔"] = {
84383,
},
["Cosmetic - Strike Impact (Visual Only - Base - no sound)"] = {
84121,
},
["召唤洛丹伦演员"] = {
84127,
},
["召唤希尔瓦娜斯和马"] = {
84128,
},
["Summon FT Felstone 01"] = {
84129,
},
["Summon FT Felstone 02"] = {
84130,
},
["Summon FT Felstone 03"] = {
84131,
},
["Summon FT Andorhal 01"] = {
84132,
},
["Summon FT Andorhal 02"] = {
84133,
},
["Summon FT Andorhal 03"] = {
84134,
},
["Summon FT Andorhal 04"] = {
84135,
},
["货物投掷"] = {
84136,
84138,
84141,
84142,
84144,
},
["通报瓦格里"] = {
84145,
84195,
},
["锋刃旋击"] = {
84146,
},
["凄厉哀嚎"] = {
84152,
},
["Petrified Delicacies Complete Trigger"] = {
84153,
},
["战斗的召唤"] = {
84155,
160051,
161332,
161334,
161337,
161340,
161341,
161363,
161364,
161368,
161369,
161370,
161371,
161676,
161677,
161678,
161679,
161904,
161929,
161930,
161931,
164978,
166291,
166331,
173678,
174884,
174888,
176427,
176429,
176455,
176456,
188735,
272774,
272972,
272973,
272974,
273004,
283662,
284524,
338387,
339625,
339626,
339637,
339646,
345917,
348123,
},
["Cancel Pebble Summon Aura"] = {
84156,
},
["堕落幼龙"] = {
84160,
},
["能量获取"] = {
84163,
89841,
89898,
244697,
280467,
280557,
280572,
297121,
298031,
305475,
309606,
310179,
319016,
319311,
353701,
382062,
386219,
396431,
404561,
408411,
408446,
409574,
409579,
422983,
440613,
445999,
464949,
1217173,
},
["召唤被遗忘者战马"] = {
84164,
},
["骑乘希尔瓦娜斯马匹"] = {
84166,
},
["Depleted Totem Credit"] = {
84170,
},
["被遗忘者步兵"] = {
84177,
},
["Petrified Gloom Bat Cover"] = {
84178,
},
["General Trigger 01"] = {
84179,
84194,
270887,
287761,
},
["杀我"] = {
84180,
84181,
244898,
},
["洛丹伦完成"] = {
84185,
},
["Stand Anim w/ No Variants"] = {
84188,
110851,
},
["洛丹伦区域光环"] = {
84189,
},
["Despawn Enthralled Val'kyr Guardian"] = {
84191,
},
["恐怖卫士之礼"] = {
84199,
84200,
},
["The Reckoning: Summon Sylvanas"] = {
84208,
},
["The Reckoning: Summon Koltira"] = {
84209,
},
["偏斜雕文"] = {
84210,
},
["The Reckoning: Summon Camera"] = {
84211,
},
["The Reckoning: Channel Target Sylvanas"] = {
84214,
},
["纳迦崇拜"] = {
84216,
},
["Twilight Sermon Completion Credit"] = {
84217,
},
["The Reckoning: Summon Portal"] = {
84218,
},
["The Reckoning: Channel Target Koltira"] = {
84219,
},
["The Reckoning: Channel Target Portal"] = {
84221,
},
["Vehicle - Switch to Seat 1"] = {
84223,
281427,
},
["Vehicle - Switch to Seat 2"] = {
84224,
},
["Vehicle - Switch to Seat 3"] = {
84225,
},
["Vehicle - Switch to Seat 4"] = {
84226,
},
["野性狼魂联结"] = {
84230,
84231,
84236,
84237,
},
["The Reckoning: Chain 01"] = {
84239,
},
["潜入"] = {
84244,
303381,
303398,
307002,
327354,
342366,
343019,
360337,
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
440319,
457883,
461166,
},
["The Reckoning: Force Phase"] = {
84252,
},
["The Reckoning: Master Script"] = {
84255,
},
["The Reckoning: Cancel Phase and Teleport"] = {
84257,
},
["The Reckoning: Summon Your Doppelganger"] = {
84258,
},
["火药桶"] = {
84265,
119034,
133393,
196318,
205237,
205291,
396301,
1298916,
},
["召唤马"] = {
84267,
},
["驼背淑女"] = {
84268,
86753,
},
["Reverse Cast Ride - CUSTOM"] = {
84273,
},
["Dust Explosion State Small"] = {
84277,
},
["召唤哈里森"] = {
84278,
87673,
91527,
92855,
94010,
94051,
94249,
94276,
94576,
},
["Summon Chest 00"] = {
84279,
},
["Summon Chest 01"] = {
84280,
},
["Summon Brazier Bunny"] = {
84284,
},
["召唤被复制的影像"] = {
84285,
},
["Reverse Cast Mirror Image"] = {
84287,
85913,
86271,
86783,
87669,
90745,
93995,
97281,
97650,
98066,
98580,
111233,
153034,
},
["Release Ebon Gargoyle Credit"] = {
84289,
},
["A Different Approach: Bunny to Zen'Kiki"] = {
84290,
},
["Summon Pygmy"] = {
84291,
},
["相位计时器"] = {
84292,
},
["Phase Quest 1 and Transform"] = {
84293,
},
["Ping All Summons 01"] = {
84295,
},
["自我眩晕"] = {
84296,
87691,
},
["点燃的引线"] = {
84299,
},
["Fuse Mod Aura Vision"] = {
84300,
},
["Ping All Summons 02"] = {
84302,
},
["Ping Harrison 00"] = {
84303,
},
["Reverse Cast - Ping Harrison"] = {
84304,
},
["黑暗复活"] = {
84307,
332830,
333031,
},
["投掷钱币"] = {
84309,
84766,
118497,
139849,
145552,
214726,
255523,
255639,
255640,
280148,
},
["The Good People of Hearthglen: Vant Credit"] = {
84312,
},
["The Good People of Hearthglen: Mendelev Credit"] = {
84313,
},
["召唤宝箱"] = {
84314,
95386,
101095,
178237,
178238,
178239,
},
["The Good People of Hearthglen: Bree Credit"] = {
84315,
},
["The Good People of Hearthglen: Alphus Credit"] = {
84316,
},
["Player Spawn Nuke"] = {
84320,
},
["踢掉"] = {
84321,
},
["Summon Nuke Bunny"] = {
84322,
},
["播放警报声"] = {
84326,
},
["燃烧的祭品"] = {
84327,
},
["Player Spawn Chests Vehicle"] = {
84328,
},
["Chests Invisible Beam"] = {
84329,
},
["Summon Chests Vehicle"] = {
84330,
},
["Metamorphosis Visual"] = {
84332,
},
["召唤巨槌"] = {
84333,
},
["Teleport Camera"] = {
84334,
84830,
86952,
89322,
89351,
90802,
91427,
93475,
93944,
93948,
94018,
94056,
94190,
94250,
95489,
97399,
98080,
},
["Reverse Cast Ride Camera Bunny (Seat 5)"] = {
84335,
},
["弹出创魔者"] = {
84337,
},
["Teleport Player"] = {
84338,
89349,
90093,
90341,
90496,
90812,
94546,
94670,
94689,
95222,
129947,
141311,
290972,
},
["Camera Bunny Eject"] = {
84339,
},
["不稳定的爆盐炸药"] = {
84409,
},
["自我弹出"] = {
84341,
},
["远程拾取器"] = {
84421,
},
["全息影像放映机"] = {
84349,
},
["刺耳噪音"] = {
84350,
},
["地精烤肉野餐"] = {
84351,
84352,
84429,
},
["大快朵颐"] = {
84354,
142788,
},
["Stone Visual"] = {
84355,
},
["制造传送门（蓝色传送门）"] = {
84358,
},
["蓝色传送门"] = {
84359,
},
["骑上载具"] = {
84495,
84499,
96561,
308981,
},
["骑乘风暴比克"] = {
84362,
},
["没有队长或成员完成"] = {
84363,
},
["镜头 1"] = {
84364,
},
["镜头 2"] = {
84365,
},
["传送——巴拉丁监狱"] = {
84367,
},
["魔法镣铐"] = {
84368,
210603,
1246756,
1246997,
1247000,
1247001,
},
["召唤金子堆"] = {
84369,
376858,
},
["Zeppy Cosmetic"] = {
84371,
},
["召唤桶和火焰"] = {
84373,
},
["水中爆炸"] = {
84376,
100598,
226848,
268989,
385293,
464509,
},
["Uther's Blessing: Area Aura"] = {
84377,
},
["乌瑟尔的祝福"] = {
84378,
187359,
},
["收集被遗忘者的徽记"] = {
84379,
},
["传送——熔渣车间"] = {
84380,
},
["传送——典狱官岗哨"] = {
84381,
},
["传送——铁甲兵营"] = {
84382,
},
["传送——南部尖塔"] = {
84384,
},
["传送——西部尖塔"] = {
84385,
},
["奥菲莉亚的光晕"] = {
84388,
},
["Tawn Winterbluff Credit"] = {
84397,
},
["Stormcaller Mylra Credit"] = {
84398,
},
["Hargoth Dimblaze Credit"] = {
84399,
},
["奥菲莉亚的变形"] = {
84400,
},
["枯骨肩膀"] = {
84401,
},
["一把黑曜石螺栓"] = {
84403,
},
["正牌初级工程师护目镜"] = {
84406,
},
["大火力推膛枪"] = {
84411,
},
["捕鱼大师的工具箱"] = {
84415,
},
["源质工具箱"] = {
84416,
},
["不稳定的毛瑟枪"] = {
84417,
},
["调校过的刺喉弩"] = {
84420,
},
["纸板刺客"] = {
94548,
},
["耐热疾旋型诱饵"] = {
84430,
},
["超强懦夫粉碎弓"] = {
84431,
},
["反冲器5000型"] = {
84432,
},
["发起任务"] = {
84437,
106467,
112086,
},
["抓脸"] = {
84440,
89217,
},
["血腥爆裂（绿色）（世界）"] = {
84444,
},
["晶化壁垒"] = {
84445,
153326,
363962,
},
["Summon Provincial Minuteman 1 (Pet)"] = {
84452,
},
["General Trigger 1 on Rocks"] = {
84453,
},
["Summon Provincial Minuteman 2"] = {
84456,
},
["Summon Provincial Minuteman 3"] = {
84457,
},
["Summon Provincial Minuteman 4"] = {
84458,
},
["Detect Sparkle Aura"] = {
84459,
},
["战斗训练"] = {
84460,
343235,
},
["Sparkle Aura"] = {
84461,
93096,
},
["大地交流"] = {
84462,
},
["通往大漩涡的传送门"] = {
84463,
84464,
},
["丢掷炸弹"] = {
84467,
84468,
88264,
127329,
208005,
255431,
273204,
275557,
346683,
412254,
412258,
412259,
414401,
419743,
419867,
},
["General Trigger 2 to Current Target"] = {
84471,
},
["护送哈里森开始"] = {
84473,
},
["Summon Harrison 00"] = {
84475,
},
["Harrison Escort Periodic"] = {
84476,
},
["哈里森光环"] = {
84477,
},
["Harrison Ping Self Applied"] = {
84478,
},
["Harrison Ping Self Removed"] = {
84479,
},
["农场民兵"] = {
84480,
},
["Generic Quest Invisibility Detection 11"] = {
84481,
96737,
105362,
},
["Summon Provincial Minuteman 1 (Guardian)"] = {
84482,
},
["The Depravity of the Forsaken: Summon Camera"] = {
84483,
},
["The Depravity of the Forsaken: Summon Aradne"] = {
84484,
},
["晶化涌动"] = {
84493,
},
["General Trigger 4 to Current Target"] = {
84494,
},
["The Depravity of the Forsaken: Summon Val'kyr 2"] = {
84503,
},
["传送至深岩之洲"] = {
84513,
84515,
},
["一桶易爆麦酒"] = {
84516,
84517,
},
["落雷"] = {
188644,
},
["[DND] Immune"] = {
84523,
},
["The Depravity of the Forsaken: Force Phase"] = {
84525,
},
["酒之狂乱"] = {
84528,
},
["Generic Camera Channeling Beam"] = {
84530,
88168,
},
["装饰网"] = {
84531,
84536,
112838,
},
["The Depravity of the Forsaken: Aradne Lightning"] = {
84532,
},
["静电缠握"] = {
171094,
171098,
},
["驾驶兽人攻城车"] = {
84549,
84569,
},
["Lying Wounded 1"] = {
84557,
},
["Lying Wounded 2"] = {
84558,
},
["水中鲜血"] = {
84563,
128014,
153237,
153248,
175378,
175379,
},
["利刃屏障"] = {
84567,
103419,
149661,
149664,
149696,
},
["丢弃攻城车"] = {
84573,
},
["喷气"] = {
84576,
84577,
84578,
84610,
89771,
90675,
90676,
390949,
390956,
390995,
391000,
391001,
405103,
},
["偏转风向"] = {
84589,
},
["石化术"] = {
84591,
125090,
125092,
},
["风暴喷涌"] = {
84596,
88055,
88056,
201846,
466486,
},
["Summon Harrison 01"] = {
84600,
},
["哈里森投掷法杖"] = {
84602,
},
["卫士控制加成"] = {
84606,
},
["防御壁垒"] = {
84608,
199128,
369597,
369601,
369603,
},
["Summon Staff Bunny"] = {
84624,
},
["On To Something Quest Complete"] = {
84625,
},
["Staff Impact"] = {
84639,
},
["刺骨寒风"] = {
326787,
326795,
449731,
},
["载具计时光环"] = {
84648,
},
["Norsala Interact Credit"] = {
84649,
},
["变形法杖"] = {
84656,
},
["菲拉斯哨兵"] = {
84657,
},
["乱风岗卫士"] = {
84658,
},
["Moonbeam Visual"] = {
84660,
96433,
98717,
128281,
193218,
240200,
240977,
},
["Generic Quest Invisibility 16"] = {
84667,
},
["Phase Shift 2"] = {
84676,
},
["Staff Camera Beam"] = {
84681,
},
["Reverse Cast Ride S2"] = {
84686,
},
["Player Cast Beam"] = {
84688,
},
["Short Circuit Visual"] = {
84689,
93530,
94659,
},
["Short Circuit Visual 01"] = {
84690,
},
["飞行的瓦格里"] = {
84691,
84692,
84693,
84695,
85073,
85074,
},
["[DND] Create Item - Sapta (H)"] = {
84694,
},
["[DND] Create Item - Sapta (A)"] = {
84696,
},
["[DND] Create Item - Totem (H)"] = {
84697,
},
["[DND] Create Item - Totem (A)"] = {
84698,
},
["传送至塞拉赞恩的王座"] = {
84699,
100335,
},
["传送至大地神殿"] = {
84700,
},
["闪电效果"] = {
84701,
},
["蓝色闪烁"] = {
84702,
},
["Staff to Watcher Beam"] = {
84703,
},
["See Quest Invis 17"] = {
84704,
90941,
91971,
94680,
98218,
105161,
109067,
124267,
},
["See Quest Invis 18"] = {
84707,
87236,
89216,
94477,
98071,
105162,
124268,
175590,
},
["塞纳留斯的气息"] = {
86464,
},
["控制滩头"] = {
84719,
84720,
},
["捕捉"] = {
84743,
136657,
138627,
191246,
191273,
251723,
298558,
312508,
334675,
343564,
345178,
357094,
451402,
463043,
470702,
1249075,
1253891,
1267204,
1269002,
},
["蓝色闪烁基础"] = {
84744,
},
["Staff to Watcher Beam Backup"] = {
84750,
},
["化石迅猛龙"] = {
90619,
},
["化石幼兽"] = {
89693,
},
["Quest Invisibility 10"] = {
84753,
348617,
},
["Quest Invisibility 15"] = {
84755,
},
["Quest Invisibility 5"] = {
84756,
88195,
},
["Quest Invisibility 20"] = {
84757,
},
["Invisibility Detection Quest 6"] = {
84758,
89969,
},
["Invisibility Detection Quest 10"] = {
84759,
},
["Invisibility Detection Quest 21"] = {
84760,
},
["Invisibility Detection Quest 1"] = {
84761,
},
["Beam Test"] = {
84764,
},
["Invisibility Detection Quest 10 PLAYER"] = {
84771,
},
["Invisibility Detection Quest 5 PLAYER"] = {
84772,
},
["Timer Aura - Invis Detect 10"] = {
84773,
},
["Invisibility Detection Quest 15 PLAYER"] = {
84774,
},
["Timer Aura - Invis Detect 20"] = {
84775,
},
["Invisibility Detection Quest 20 PLAYER"] = {
84777,
},
["Timer Aura - Cancel See Invis 5 and 10"] = {
84778,
},
["Reverse Cast Ride S3 (DEMON CREATOR)"] = {
84779,
101334,
},
["Camera to Statue Beam"] = {
84781,
85333,
},
["Timer Aura - Add See Invis 15"] = {
84787,
},
["Fleshburner Cosmetic Fire Aura"] = {
84788,
},
["Fleshburner Cosmetic Fire Start"] = {
84789,
},
["被遗忘者的通讯装置"] = {
84793,
},
["Dwarven Drinking Cup 2"] = {
84796,
},
["奥弗"] = {
84805,
84808,
84809,
},
["兽人利刃"] = {
84818,
},
["Female Dwarf Carrying a Twilight Barrel"] = {
84823,
},
["Sound FX 00"] = {
84826,
},
["盾牌掌握"] = {
84827,
165340,
},
["利刃打击"] = {
84834,
},
["飞来的炮弹"] = {
84841,
},
["灵魂之刃"] = {
84849,
189188,
},
["黑暗之池"] = {
272024,
273360,
},
["炮弹弹幕"] = {
175840,
175856,
175858,
175859,
175860,
175861,
175862,
175863,
175870,
175874,
177852,
177864,
177877,
177878,
177879,
177880,
177881,
177882,
177900,
246110,
467424,
467426,
467427,
},
["Tentacle Ground Burst Effects"] = {
84860,
},
["Tentacle of Isorath Transform"] = {
84861,
},
["Start Quest: Master Sergeant Zaren"] = {
84870,
},
["泥浴"] = {
392833,
392836,
},
["Generic Quest Invisibility 1 (Vehicle)"] = {
84877,
},
["错乱"] = {
139324,
246185,
246897,
246965,
254391,
463331,
466093,
467542,
472990,
1216193,
1217752,
1217756,
},
["Gilneas Camera 01"] = {
84882,
84884,
},
["Gilneas Camera 02"] = {
84885,
},
["Generic Quest Invisibility 9"] = {
84886,
},
["See Quest Invis 9"] = {
84889,
84894,
94050,
98115,
99040,
102398,
108842,
108879,
114608,
131437,
},
["土灵之翼飞行光环"] = {
84895,
},
["召唤菲奥拉的马车"] = {
84897,
85066,
85393,
},
["腐化"] = {
84900,
144421,
146559,
147800,
199198,
210239,
287042,
318555,
427764,
1244030,
1255821,
1270475,
1300808,
1301022,
},
["旅行小队"] = {
84901,
},
["召唤塔伦纳·射日者"] = {
84902,
85217,
85402,
85405,
},
["The Rattle of Bones: Summon Arikara"] = {
84903,
},
["The Writ of History: Summon Arikara"] = {
84905,
},
["The Drums of War: Summon Arikara"] = {
84906,
},
["Generic Quest Invisibility 2 (Vehicle)"] = {
84908,
},
["约瑟夫的猎刀"] = {
84910,
},
["熔岩之核"] = {
84913,
150678,
},
["液冰"] = {
84914,
},
["Seat 03"] = {
84920,
84921,
90794,
90795,
91660,
91661,
},
["Seat 01"] = {
84926,
84927,
},
["Quest Credit: What Tomorrow Brings"] = {
84929,
},
["传送至望远镜"] = {
84930,
},
["Summon Gilneas Camera"] = {
84936,
},
["召唤阿尔苏拉"] = {
84941,
85154,
85869,
},
["阿尔苏拉/贝尔蒙特广播"] = {
84942,
},
["吉尔尼斯召唤主人光环"] = {
84943,
},
["召唤贝尔蒙特"] = {
84944,
85079,
},
["重力碾压"] = {
84948,
156305,
229611,
314054,
315576,
465905,
},
["Invoking the Serpent: The Rattle of Bones"] = {
84949,
},
["Invoking the Serpent: The Writ of History"] = {
84953,
},
["Invoking the Serpent: The Drums of War"] = {
84954,
},
["See Quest Invis 19"] = {
84955,
94478,
94683,
98070,
108694,
124269,
},
["Generic Quest Invisibility 19"] = {
84957,
},
["Amidst Death, Life: Flower Aura"] = {
84961,
},
["异端裁决"] = {
200439,
202527,
204239,
207028,
219697,
},
["气流"] = {
84965,
84978,
84980,
84988,
84989,
85016,
85017,
85021,
85063,
85394,
85395,
85396,
85397,
87713,
87740,
89498,
89499,
89500,
89501,
95911,
95912,
207065,
207067,
207090,
207095,
207119,
207146,
212034,
212058,
214244,
255809,
},
["超速"] = {
84971,
88481,
88484,
},
["超载效果"] = {
84972,
},
["部署攻城模式"] = {
84974,
},
["General Trigger 01 => Belmont"] = {
84975,
},
["Tower Range Finder"] = {
84979,
},
["No Weapons for You!: Weapon Rack Fire"] = {
84981,
},
["Creator See Invis"] = {
84984,
},
["Cosmetic - Chains (Base -> Left Hand)"] = {
84990,
},
["Cosmetic - Chains (Base -> Right Hand)"] = {
84991,
},
["Rayne Transform"] = {
84995,
},
["破狼草油"] = {
85003,
},
["征服之涌"] = {
182072,
},
["初始化事件"] = {
85012,
106268,
},
["统御之涌"] = {
85013,
85027,
92218,
99719,
99742,
102435,
105137,
126705,
182057,
182067,
182070,
190027,
},
["胜利之涌"] = {
85014,
182071,
},
["Summon Harrison 02"] = {
85018,
},
["Summon Watcher 00"] = {
85019,
},
["Godfrey Quest Credit"] = {
85036,
},
["更新高弗雷的交流"] = {
85037,
},
["大十字军"] = {
85043,
85416,
},
["Thunderbrew's Hard Ale Grow"] = {
85070,
},
["编织暗影"] = {
344471,
},
["Generic Quest Invisibility 3 (Vehicle)"] = {
85076,
},
["退出攻城模式"] = {
85078,
},
["General Trigger 03"] = {
85081,
},
["Quest Credit: The Great Escape"] = {
85091,
},
["更新玩家光环"] = {
85092,
},
["Honor and Strength: Summon Rogues"] = {
85093,
},
["Honor and Strength: Summon Rogue SW"] = {
85094,
},
["Honor and Strength: Summon Rogue SE"] = {
85095,
},
["Generic Quest Invisibility 7"] = {
85096,
},
["See Quest Invis 7"] = {
85097,
90431,
91950,
92033,
94704,
97747,
98542,
102396,
102875,
105307,
105396,
118028,
127437,
},
["Creator Summon Debris"] = {
85116,
},
["Thrown Visual"] = {
85118,
},
["攻城火炮"] = {
85122,
85123,
85125,
85167,
183699,
224969,
235536,
235542,
260164,
263277,
},
["Summon Watcher Mount Bunny MAIN"] = {
85142,
},
["Summon Neferset Infantry 1"] = {
85148,
},
["Summon Forsaken Front Actors"] = {
85149,
},
["召唤克鲁姆什"] = {
85151,
85868,
},
["召唤阿加萨"] = {
85152,
},
["召唤达丝琪拉"] = {
85153,
85871,
},
["召唤沃登"] = {
85155,
85518,
85926,
},
["召唤高弗雷"] = {
85156,
85517,
85925,
},
["召唤灰葬男爵"] = {
85157,
85519,
85927,
},
["Summon Neferset Infantry 2"] = {
85162,
},
["Summon Neferset Infantry 3"] = {
85163,
},
["Summon Forsaken Front Camera"] = {
85164,
},
["Summon Neferset Watcher 1"] = {
85168,
},
["Summon Neferset Watcher 2"] = {
85169,
},
["纳奥姆战场军官"] = {
85171,
},
["Cosmetic - Cauldron Explosion (AOE)"] = {
85172,
},
["Cosmetic - BIG Cauldron Explosion (AOE)"] = {
85173,
},
["Godfrey Kill Credit"] = {
85177,
},
["Summon Ramkahen Infantry 1"] = {
85180,
},
["Ping Ramkahen Infantry"] = {
85187,
},
["移动拉穆卡恒步兵"] = {
85188,
},
["对话"] = {
85192,
86781,
109518,
109519,
109520,
109521,
109522,
109523,
109524,
109644,
109645,
109646,
109647,
109648,
109652,
109653,
109675,
110440,
186822,
186823,
186824,
186832,
186834,
195173,
195174,
195180,
195190,
195192,
195193,
195194,
195195,
195196,
195198,
195199,
195200,
195201,
195202,
195203,
195204,
195205,
195206,
195207,
195210,
195211,
195229,
195261,
195262,
195274,
195275,
195276,
195277,
195278,
195280,
195281,
195414,
195466,
195469,
195496,
195522,
195524,
195563,
195565,
195569,
195629,
195788,
195887,
195889,
195890,
195891,
195892,
195946,
195951,
195952,
195953,
195954,
195955,
195956,
195957,
195958,
195960,
195961,
195963,
195964,
195965,
195966,
195967,
195968,
195969,
195971,
195972,
195973,
195976,
195977,
195979,
195980,
195981,
195982,
196109,
196110,
196112,
196113,
196119,
196124,
196139,
196140,
196141,
196165,
196377,
196378,
197402,
197580,
197583,
197592,
197658,
197659,
197660,
197661,
197662,
197663,
197664,
197668,
197675,
197837,
197838,
197840,
197841,
197842,
199066,
199068,
199069,
199070,
199071,
199072,
199073,
199074,
199076,
199077,
199078,
199079,
199080,
199211,
199218,
199222,
199225,
199244,
199320,
199321,
199322,
199323,
199493,
199588,
199611,
199628,
199633,
199634,
199636,
199647,
199648,
199669,
199670,
199729,
199730,
199731,
199732,
199733,
199774,
199924,
199925,
199926,
199927,
199928,
199929,
199930,
199931,
199933,
199934,
199936,
199937,
199938,
199939,
199940,
199941,
199943,
199945,
199946,
199947,
199949,
199950,
200012,
200118,
200119,
200120,
200121,
200123,
200124,
200125,
200130,
200131,
200132,
200133,
200140,
200142,
200233,
200234,
200235,
200455,
200519,
201650,
203291,
203989,
204941,
205328,
209578,
209822,
209823,
213487,
213493,
213514,
214091,
214094,
214100,
214296,
214300,
214703,
214710,
216382,
216383,
216386,
216388,
216390,
216392,
216393,
216394,
216395,
216396,
216398,
216399,
216400,
216401,
216402,
219658,
220325,
220327,
220328,
220329,
220330,
220331,
220337,
220338,
220339,
220341,
220342,
220343,
220344,
220346,
220347,
220348,
220349,
220350,
221252,
222170,
222497,
222833,
222834,
222835,
222837,
222838,
222839,
222840,
222843,
222849,
222882,
222884,
222885,
222887,
222888,
222890,
222893,
222894,
222901,
222911,
222914,
222916,
222917,
222918,
222919,
222920,
223706,
223788,
223789,
223790,
223791,
223792,
223793,
223794,
223795,
223796,
223797,
223798,
223987,
224010,
224193,
224217,
224287,
224294,
224296,
226428,
226429,
226430,
226431,
226432,
226433,
226434,
226435,
226436,
226437,
226438,
226439,
226462,
226463,
226464,
226466,
226468,
226470,
226472,
226473,
226474,
226475,
226476,
226477,
226517,
226518,
226519,
226520,
226521,
226522,
226532,
226534,
226537,
226539,
226541,
226542,
226543,
226544,
226546,
226547,
226548,
226549,
226551,
226554,
226556,
226559,
226561,
226563,
226597,
226598,
226602,
226604,
226606,
226609,
226612,
226614,
226616,
226617,
226620,
226623,
226628,
226630,
226631,
226632,
226664,
226665,
226671,
226672,
226673,
226674,
226675,
226676,
227746,
228496,
229494,
229671,
230012,
231195,
231253,
231496,
232264,
233529,
233992,
234447,
234448,
234692,
235835,
236552,
236554,
236557,
236620,
236625,
236785,
236787,
236789,
237193,
237212,
237213,
237697,
237698,
237699,
237700,
237958,
237959,
237960,
237961,
237962,
237963,
237964,
237965,
237966,
237967,
237968,
237969,
237970,
237971,
237972,
237973,
237975,
237977,
237978,
237979,
237980,
237981,
237982,
237983,
237984,
237985,
237986,
237987,
237988,
237989,
237990,
237991,
238010,
238011,
238487,
238488,
239064,
239065,
239074,
239075,
240021,
240024,
240044,
240049,
240053,
240056,
240057,
240058,
240060,
241439,
242336,
242337,
242338,
242339,
242340,
242342,
242349,
242354,
243494,
244109,
244116,
246802,
248994,
250094,
250180,
250181,
250972,
251348,
252491,
252492,
252604,
253637,
253638,
253792,
253800,
253811,
253812,
253835,
253836,
254520,
254522,
254524,
254525,
254526,
254527,
254528,
254529,
254530,
254531,
255003,
255766,
255823,
256541,
256839,
256840,
256844,
256904,
256905,
256906,
256907,
256908,
258350,
258542,
259238,
259636,
259637,
259638,
259639,
259640,
259641,
259642,
259643,
259644,
259645,
259646,
259647,
259648,
259649,
259650,
259651,
259652,
259653,
259987,
260423,
260429,
260435,
260436,
260437,
260438,
260637,
260862,
260863,
261408,
261449,
261450,
261451,
261452,
261453,
261454,
261455,
261456,
261493,
261494,
261495,
262179,
262180,
262181,
263044,
263045,
263047,
263048,
263061,
263062,
263131,
263132,
263161,
263162,
263230,
263233,
263298,
263300,
263387,
263388,
263456,
263457,
263507,
263508,
263602,
263605,
263650,
263651,
263689,
263693,
263694,
263695,
263711,
263712,
263727,
263728,
263731,
263732,
263735,
263736,
263737,
263738,
263756,
263757,
263787,
263788,
264041,
264042,
264196,
264197,
264269,
264272,
264291,
264292,
264293,
264371,
264372,
264424,
264425,
264553,
267698,
267708,
267709,
267710,
267711,
267712,
267713,
267714,
267715,
267716,
267717,
267718,
267719,
267720,
267721,
267722,
267723,
267724,
267726,
267727,
267728,
267729,
267730,
267731,
267732,
267733,
267734,
267735,
267736,
267737,
267738,
267739,
267740,
267741,
267742,
267743,
267744,
267745,
267746,
267747,
267748,
267749,
267750,
267751,
267752,
267753,
267754,
267755,
267756,
267757,
267767,
275133,
286065,
286140,
304050,
304052,
304053,
304054,
304057,
304058,
304059,
304060,
304061,
304069,
304071,
304072,
304073,
304078,
304080,
304082,
304084,
304085,
304090,
304091,
304092,
304920,
305624,
306156,
306188,
306205,
306231,
306438,
306550,
306555,
306780,
307035,
307820,
308254,
308255,
308256,
308440,
308465,
308564,
310680,
315251,
315354,
316819,
316876,
319488,
319489,
325071,
325287,
333025,
333026,
334620,
391860,
391861,
396546,
419587,
433220,
435027,
435036,
435037,
435038,
435039,
435040,
435042,
435043,
435045,
435046,
435047,
435048,
435049,
435050,
435051,
435052,
435053,
435054,
435056,
435057,
435058,
435059,
435060,
435061,
435062,
435063,
435064,
435065,
435066,
435067,
435068,
435069,
435070,
435071,
435072,
435073,
435074,
435075,
435076,
435077,
435078,
435079,
454221,
455677,
470432,
1251302,
1251431,
1251460,
1251463,
1251468,
1251469,
1251471,
1251473,
1251483,
1251484,
1251485,
1251486,
1251487,
1251488,
1251489,
1251490,
1251491,
1251492,
1264967,
1266131,
1266132,
1266135,
1266137,
1266162,
1266166,
1266167,
1266171,
1266176,
1277753,
1286383,
1299936,
1307000,
},
["兽人携带红龙蛋"] = {
85193,
},
["错误开始"] = {
85194,
},
["Orc Shouldering Red Dragon Egg"] = {
85196,
},
["高弗雷变形"] = {
85198,
},
["灰葬男爵变形"] = {
85200,
},
["沃登变形"] = {
85201,
},
["Target Demon Creator"] = {
85203,
},
["Forcecast Nahom Battle Master"] = {
85204,
},
["取消 85149"] = {
85206,
},
["Summon Nahom Camera"] = {
85208,
},
["Move Ramkahen Infantry"] = {
85212,
},
["Quest Invis 13"] = {
85213,
},
["召唤斧咬步兵"] = {
85214,
},
["Despawn Same Creator"] = {
85215,
},
["召唤吉德文·金须"] = {
85218,
85404,
96564,
},
["Summon Ramkahen Archers 1"] = {
85224,
},
["Ping Light Bunny"] = {
85225,
},
["Move Ramkahen Archers"] = {
85226,
},
["烈日照佑"] = {
85227,
90113,
92728,
},
["Human Carrying Red Dragon Egg"] = {
85229,
},
["Human Shouldering Red Dragon Egg"] = {
85230,
},
["Dwarf Carrying Red Dragon Egg"] = {
85231,
},
["闪烁效果"] = {
85237,
},
["尘爆"] = {
85238,
89199,
120296,
165427,
276683,
283759,
436179,
},
["Summon Dust Bunny 00"] = {
85239,
},
["密林之子"] = {
85246,
},
["Magic Burst Impact"] = {
85249,
134651,
},
["圣殿骑士的裁决"] = {
138169,
404427,
},
["鲁坎的附魔"] = {
85262,
},
["Summon Argent Warden NW"] = {
85263,
},
["Summon Argent Warden NE"] = {
85264,
},
["Summon Argent Warden SE"] = {
85265,
},
["Summon Argent Warden SW"] = {
85266,
},
["抓住掉落"] = {
85268,
85269,
85274,
85275,
85282,
},
["召唤莉拉斯塔萨"] = {
85270,
},
["Lirastrasza High Elf Transform"] = {
85271,
},
["Portal Cosmetic Beam"] = {
85273,
97703,
},
["Portal Beam Periodic Effect Summon"] = {
85276,
},
["双拳迎头痛击"] = {
85279,
85280,
},
["潜伏复活"] = {
85281,
},
["传送相位光环"] = {
85287,
},
["怒击"] = {
85288,
85384,
96103,
316452,
316453,
},
["Pooled Blood Puddle Visual"] = {
85290,
102254,
},
["潜伏寻找"] = {
85291,
85294,
86456,
86493,
413555,
413557,
413565,
},
["Vermillion Sentinel Grab State"] = {
85292,
},
["幼龙猛扑"] = {
85293,
},
["召唤朱红哨兵"] = {
85295,
},
["Summon Ride Bunny - Foot"] = {
85296,
},
["Load Screen Phase Aura"] = {
85297,
},
["Ping Foot Seat"] = {
85298,
},
["Reverse Cast Ride Seat 1"] = {
85299,
192114,
280937,
280938,
280963,
280964,
280965,
280966,
280967,
280968,
280969,
280970,
280971,
280972,
280973,
280974,
280975,
280976,
280977,
280978,
280979,
281699,
438460,
438461,
438462,
438463,
438464,
438465,
438466,
438467,
438468,
438469,
438470,
},
["Summon Ride Bunny - Calf"] = {
85300,
},
["Ping Calf Seat"] = {
85301,
},
["Summon Ride Bunny - Hand"] = {
85302,
},
["Ping Hand Seat"] = {
85303,
},
["Summon Ride Bunny - Arm"] = {
85304,
},
["Ping Arm Seat"] = {
85305,
},
["Summon Ride Bunny - Neck"] = {
85306,
},
["Ping Neck Seat"] = {
85307,
},
["Watcher Ping Head Seat"] = {
85309,
},
["Ping Head Seat"] = {
85310,
},
["Summon Ride Bunny - Head"] = {
85312,
},
["Ping Jump Seat"] = {
85313,
},
["Generic Quest Invisibility 4 (Vehicle)"] = {
85314,
},
["到达拉然巨坑的传送门"] = {
85317,
},
["到瑟伯切尔的传送门"] = {
85318,
},
["召唤弹跳座椅"] = {
85321,
},
["Forcecast Summon Lirastrasza"] = {
85324,
},
["Ping Watcher Mount"] = {
85326,
},
["残废效果"] = {
85328,
},
["Camera to Harrison Beam"] = {
85329,
},
["Creator Summon Camera"] = {
85331,
},
["Lirastrasza Credit"] = {
85332,
},
["召唤维克斯图"] = {
85334,
},
["维克斯图死亡"] = {
85337,
},
["Summon Chest Target"] = {
85338,
},
["巨龙疗愈"] = {
85340,
85343,
85344,
85345,
294204,
294210,
300294,
363986,
376247,
},
["Ping Dust Bunnies"] = {
85341,
},
["Cosmetic - Alpha State 0% - Allow While Dead"] = {
85342,
},
["Summon Dust Bunny 01"] = {
85346,
},
["Ping Watcher Rider"] = {
85347,
},
["Summon Dust Bunny 02"] = {
85348,
},
["严重受伤"] = {
85352,
148491,
204237,
208093,
210985,
211699,
286289,
1251027,
},
["Vermillion Mender Credit"] = {
85353,
},
["河豚呼吸"] = {
85354,
},
["Ping Finale Actors"] = {
85357,
},
["Transport Phase Bunny Spell"] = {
85358,
},
["狼人德鲁伊形态"] = {
85359,
},
["到安伯米尔的传送门"] = {
85360,
},
["跨空间转换"] = {
85361,
},
["奥拉基尔之怒"] = {
85365,
85367,
},
["Blowdart Anim Replacement"] = {
85370,
},
["营救幸存者"] = {
85372,
},
["空间光柱"] = {
85373,
},
["Skeleton Spawn Effect"] = {
85374,
},
["Kill Credit: TD Warfare Chapter III"] = {
85376,
},
["沙涌"] = {
85377,
85843,
},
["召唤索尔顿"] = {
85378,
},
["Kill Credit for Wildhammer Escort"] = {
85382,
},
["重归大地"] = {
85390,
85454,
85456,
},
["Update Player Phase/Auras"] = {
85398,
85954,
89457,
94634,
134209,
150096,
152542,
153431,
221842,
387852,
1228505,
},
["Generic Quest Invisibility 5 (Vehicle)"] = {
85399,
},
["空间垮塌"] = {
85400,
},
["Detect: Quest Invis Zone 20 (Ambermill Shield)"] = {
85406,
},
["Ogres & Ettins: Cosmetic Throw Boulder - South"] = {
85407,
},
["严重受伤昏睡状态"] = {
85408,
},
["安伯米尔法师变形"] = {
85409,
},
["大法师阿尔特里克变形"] = {
85410,
},
["邪血之池"] = {
85412,
85470,
85476,
},
["Pooled Blood Grow Visual"] = {
85413,
85414,
},
["See Thordun in the Shores"] = {
85426,
},
["See Thordun in Highbank"] = {
85427,
},
["Pooled Blood Transform"] = {
85430,
},
["Duskwing's Flare Visual"] = {
85432,
},
["兰德鲁的战利品之盒"] = {
85435,
},
["凶残之刃"] = {
85436,
115024,
333376,
333387,
344230,
},
["Summon Flower, Red"] = {
85439,
},
["Summon Flower, Red Stemmed"] = {
85440,
},
["Summon Flower, Blurple"] = {
85441,
},
["Summon Flower, Blurple Stemmed"] = {
85442,
},
["Summon Flower, Green"] = {
85443,
},
["Summon Flower, Green Stemmed"] = {
85444,
},
["娜利安的附魔"] = {
85447,
},
["Detonation Master"] = {
85450,
},
["Stray Land Mine - Summon Explosion Bunny"] = {
85452,
},
["天灾攻城技师信息"] = {
85453,
},
["Ogres & Ettins: Cosmetic Throw Boulder - North"] = {
85465,
},
["Hand Cast Visual"] = {
85469,
85475,
},
["Laser Beam Force Reset"] = {
85472,
},
["[DND] Hide Text"] = {
85474,
},
["凝固的血液"] = {
85477,
258525,
},
["Call in the Artillery: Cannonball - South"] = {
85485,
},
["Call in the Artillery: Cannonball - Southwest"] = {
85486,
},
["Call in the Artillery: Cannonball - Northeast"] = {
85489,
},
["Force Vermillion Egg"] = {
85491,
},
["Call in the Artillery: Cannonball - North"] = {
85493,
},
["圣光之速"] = {
1227878,
1253055,
},
["奥丹姆雇佣兵装备"] = {
85500,
},
["Vermillion Strafe Master"] = {
85507,
},
["战斗前线广播"] = {
85515,
},
["战斗前线召唤主人光环"] = {
85516,
},
["卑劣之盾"] = {
85521,
},
["Land Mine Periodic"] = {
85523,
},
["定形传送门"] = {
85528,
},
["Portal to Stormwind Visual"] = {
85530,
},
["See Portal in Highbank"] = {
85533,
},
["邪恶之拳"] = {
85534,
186692,
248353,
},
["丛生藤蔓"] = {
85535,
},
["暴风城到滩头堡的传送门"] = {
85545,
},
["滩头堡到暴风城的传送门"] = {
85546,
},
["Mod Aura Vision - Scout's Journal"] = {
85548,
},
["Cosmetic - Loot Sparkles (Mod Aura Vision 1)"] = {
85549,
112882,
116228,
},
["Reanimate Corpsebeast"] = {
85550,
},
["SI:7 Drop: Summon Wildhammer Gryphon"] = {
85552,
},
["贸易巨头的大炮——降落伞效果"] = {
85557,
86686,
},
["The Baron's Cannon - Force Cast Fall Aura"] = {
85558,
},
["Loot Sparkles (Mod Aura Vision 1)"] = {
85560,
},
["Portal to Highbank Visual"] = {
85561,
},
["Summon Baron's Cannon Bunny"] = {
85565,
},
["呼啸狂风"] = {
314123,
429877,
429879,
},
["Quest Credit: Of No Consequence"] = {
85580,
},
["Of No Consequence Dummy"] = {
85581,
},
["热砂冲击滑管"] = {
85582,
},
["闪烁的光明之泉"] = {
85591,
},
["光弹幕"] = {
85593,
258051,
258052,
258055,
288481,
},
["神圣过载"] = {
85594,
1271077,
},
["Light Barrage Visual"] = {
85601,
},
["Force Trigger"] = {
85603,
85605,
85607,
85744,
},
["菲奥拉的好运符"] = {
85612,
},
["吉德文的武器油"] = {
85613,
},
["塔伦纳的护符"] = {
85614,
},
["帕米拉的洋娃娃"] = {
85615,
},
["维克斯图的臂章"] = {
85616,
},
["阿古斯的日记"] = {
85617,
},
["雷布拉特的石块"] = {
85618,
},
["比吉尔的齿轮"] = {
85619,
},
["Quest Invis 7"] = {
85629,
},
["Slower Tentacle Stand"] = {
85630,
85632,
85633,
},
["Kor'kron Drop: Summon Crushblow Wind Rider"] = {
85631,
},
["小伙伴持续性治疗"] = {
85642,
},
["GFR: Summon Gidwin Goldbraids"] = {
85649,
},
["GFR: Summon Baroness Anastari"] = {
85650,
},
["GFR: Summon Tarenar Sunstrike"] = {
85651,
},
["GFR: Summon Fiona"] = {
85652,
},
["GFR: Summon Rimblat Earthshatter"] = {
85653,
},
["Azil Visual"] = {
85654,
},
["GFR: Summon Argus Highbeacon"] = {
85655,
},
["GFR: Summon Vex'tul (Live)"] = {
85656,
},
["GFR: Summon Lord Raymond George"] = {
85657,
},
["GFR: Summon Vex'tul (Dead)"] = {
85658,
},
["GFR: Summon Pamela Redpath"] = {
85659,
},
["GFR: Summon Camera"] = {
85663,
},
["Move the Mountain: Hidden Explosives Detonated"] = {
85665,
},
["护卫嘲讽"] = {
85667,
},
["回旋踢"] = {
85668,
108262,
115156,
121250,
128304,
128305,
128436,
131761,
138708,
165553,
182680,
255288,
1238360,
},
["仇恨保护者脚本"] = {
85670,
},
["Tower Range Finder Periodic"] = {
85671,
},
["仇恨保护者"] = {
85672,
},
["召唤德姆西"] = {
85678,
},
["GFR: Summon Doppelganger"] = {
85680,
},
["掷靴"] = {
85681,
},
["GFR: Mirror Image Aura"] = {
85682,
},
["GFR: Script Effect Player Cast Mirror Image"] = {
85683,
},
["Stand Anim Variation 0 Only"] = {
85684,
},
["仇恨保护者光环"] = {
85688,
},
["灵狐之诈"] = {
85690,
},
["灵魂沟通"] = {
140251,
},
["Move the Mountain: Summon Skullcrusher the Mountain"] = {
85698,
},
["龙喉打击"] = {
85700,
146704,
146747,
},
["Move the Mountain: Purple Cloud"] = {
85701,
},
["取消蓝玉视线"] = {
85703,
},
["Choking Sands Visual"] = {
85704,
},
["神圣能量！"] = {
85705,
},
["地之祝福"] = {
404243,
},
["火焰花"] = {
166489,
166490,
166560,
166562,
166567,
166572,
},
["坠天"] = {
85719,
87850,
124084,
},
["爆炸玉米"] = {
85723,
85724,
85729,
},
["徒手猛击"] = {
85732,
},
["砸南瓜"] = {
85735,
},
["切骨"] = {
85736,
},
["Conversation Trigger 06"] = {
85743,
},
["被制伏并抓获的克罗雷"] = {
85750,
},
["召唤愤怒的穴居人"] = {
85754,
},
["Winds Distance Checker"] = {
85763,
},
["天灾炸弹迷雾"] = {
85764,
},
["TAD Tractor Beam"] = {
85771,
},
["Ride TAD"] = {
85772,
},
["Force Cast Ride TAD"] = {
85775,
},
["Summon Mortar Bunny"] = {
85778,
},
["Cosmetic - Alpha State 50% (Allow While Dead)"] = {
85779,
},
["坚韧符文卷轴 II"] = {
85785,
112045,
},
["腐化的灵魂"] = {
85790,
155229,
184700,
},
["暗云之怒"] = {
85791,
},
["灵魂破碎"] = {
318349,
1317491,
1317564,
},
["制造斥候的日志"] = {
85796,
},
["制造破损的眼镜"] = {
85798,
},
["伤害输出施法者爆击伤害加成"] = {
85801,
},
["无私治愈"] = {
85804,
216777,
469434,
},
["取消召唤塔伦纳·射日者"] = {
85807,
},
["Generic Quest Invisibility 6 (Vehicle)"] = {
85809,
},
["See Quest Invis 20"] = {
85810,
87867,
89215,
89949,
91953,
98304,
99354,
107027,
108695,
152426,
},
["酋长的召唤"] = {
85812,
85814,
85815,
},
["Generic Quest Invisibility 21"] = {
85813,
87871,
},
["GFR: Summon Beezil Linkspanner"] = {
85833,
},
["先祖坚韧"] = {
85838,
85856,
},
["小伙伴聊天法术"] = {
85848,
},
["帕米拉的洋娃娃——召唤"] = {
85849,
},
["虚空灵魂"] = {
85850,
85852,
140521,
140522,
},
["Chain Visual 2"] = {
85861,
},
["Mortar Being Fired"] = {
85862,
},
["召唤阿加莎"] = {
85870,
91768,
},
["Silverpine Finale Master Summon Script"] = {
85872,
85955,
},
["感恩之水"] = {
85873,
},
["召唤维姆班恩"] = {
85879,
},
["Silverpine Finale Master Summon Script (Bad Guys)"] = {
85880,
},
["AICast Bad Guy Summon"] = {
85881,
},
["Powder Keg Mod Aura Vision"] = {
85884,
},
["Summon Watcher 01"] = {
85885,
},
["Deathblade Shredder - Missile Launcher Visual"] = {
85886,
},
["Summon Watcher Mount Bunny 01"] = {
85887,
},
["Argent Flare Visual"] = {
85888,
},
["银色信号弹"] = {
85889,
},
["Ping Watcher Mount 02"] = {
85890,
},
["Camera to Statue Beam 02"] = {
85893,
},
["Summon Watcher 02"] = {
85895,
},
["Summon Watcher Mount Bunny 02"] = {
85896,
},
["召唤抢修专家"] = {
85897,
},
["召唤滩头堡散兵"] = {
85899,
},
["Up to the Citadel: Summon SI:7 Squad Commander"] = {
85902,
},
["Up to the Citadel: Summon SI:7 Agent"] = {
85903,
},
["Ping Finale Actors 02"] = {
85905,
},
["Summon Watcher 03"] = {
85907,
},
["Summon Watcher Mount Bunny 03"] = {
85908,
},
["召唤复制影像"] = {
85911,
86266,
86782,
87668,
},
["召唤死亡锯刃伐木机"] = {
85914,
},
["Up to the Citadel: Summon Kor'kron Squad Commander"] = {
85916,
},
["Up to the Citadel: Summon Kor'kron Assassin"] = {
85917,
},
["守卫伐木机"] = {
85921,
},
["Pre-Tipping Aura"] = {
85923,
},
["Silverpine Finale Master Summon Script (Godfrey+)"] = {
85924,
},
["AICast Godfrey+ Summon"] = {
85928,
},
["变形制造器"] = {
85929,
},
["Summon Falling Rocks 00"] = {
85930,
},
["Sylvanas Trigger 01"] = {
85931,
},
["Reverse Cast Summon Rocks"] = {
85932,
},
["Summon Rocks Script"] = {
85933,
},
["瓦格里之盾"] = {
85934,
},
["Summon Falling Rocks 01"] = {
85935,
},
["Summon Falling Rocks 02"] = {
85936,
},
["Summon Dust Bunny 03"] = {
85937,
},
["Summon Dust Bunny 04"] = {
85938,
},
["Summon Dust Bunny 05"] = {
85939,
},
["Summon Dust Bunny 06"] = {
85940,
},
["Summon Dust Bunny 07"] = {
85941,
},
["Summon Dust Bunny 08"] = {
85942,
},
["Summon Dust Bunny 09"] = {
85943,
},
["See Invis 11"] = {
85945,
91764,
},
["Creator Cast See Invis"] = {
85947,
},
["脓疮打击"] = {
85948,
295871,
},
["Camera Eject"] = {
85949,
},
["Ping Clone"] = {
85951,
86841,
87399,
87686,
97653,
},
["死灰之城"] = {
85952,
},
["AICast Arthura & Co. Summon"] = {
85956,
},
["取消达丝琪拉"] = {
85957,
},
["取消阿尔苏拉"] = {
85958,
},
["取消阿加莎"] = {
85959,
},
["取消克鲁姆什"] = {
85960,
},
["BFF Finale Zone Aura"] = {
85961,
},
["开始任务"] = {
85968,
101618,
115508,
227326,
231367,
234651,
235106,
235665,
235715,
235716,
235722,
235858,
236050,
236051,
236052,
236053,
254294,
264733,
273245,
273250,
275292,
278113,
281532,
284076,
285241,
285242,
285244,
285249,
310656,
321200,
321201,
325496,
326143,
336364,
337925,
345901,
349792,
364846,
368801,
368804,
368887,
369119,
389706,
394401,
398560,
444445,
1290739,
},
["Summon Air Ravagers 01"] = {
85969,
},
["Summon Air Ravagers 02"] = {
85970,
},
["Summon Air Ravagers 03"] = {
85971,
},
["Summon Ramkahen Infantry 0"] = {
85972,
},
["Summon Sandstorm Elemental 01"] = {
85973,
},
["Summon Sandstorm Elemental 02"] = {
85974,
},
["焦痕原野战场军官"] = {
85975,
},
["Forcecast Scorched Expanse Battle Master"] = {
85976,
},
["Summon Scorched Expanse Camera"] = {
85977,
},
["Camera Invisibility 20"] = {
85978,
},
["Up to the Citadel: Summon Cho'gall - Alliance"] = {
85998,
},
["恶臭吸收"] = {
86002,
},
["没有反应"] = {
86003,
86022,
},
["秋闲墨水"] = {
86004,
},
["炼狱墨水"] = {
86005,
},
["巨匠级铭文"] = {
86009,
},
["暮光陨星"] = {
88518,
},
["Up to the Citadel: Cho'gall's Backhand"] = {
86032,
},
["古尔丹之手"] = {
206844,
1250273,
},
["大地释放"] = {
99708,
},
["Cancel See Invis 11"] = {
86060,
},
["Up to the Citadel: Summon Cho'gall - Horde"] = {
86062,
},
["火焰喷射器背包"] = {
86066,
158495,
},
["Decontaminate Stage 1"] = {
86075,
},
["嗜血挥砍"] = {
86076,
},
["普通B连科技"] = {
86078,
},
["抽打地面"] = {
86079,
},
["清理炮弹清理残骸"] = {
86080,
},
["Lightning Nova Periodic"] = {
86083,
},
["Decontaminate Stage 2"] = {
86084,
},
["Decontaminate Stage 4"] = {
86086,
},
["高能射击"] = {
86090,
},
["驾驭虚空"] = {
86091,
},
["皮甲专精"] = {
86092,
86093,
86096,
86097,
86104,
120224,
120225,
120227,
178976,
226359,
1277734,
},
["Decontaminate Stage 2 (alternate)"] = {
86098,
},
["锁甲专精"] = {
86099,
86100,
86108,
86538,
366524,
},
["板甲专精"] = {
86101,
86102,
86103,
86110,
86113,
86535,
86536,
86537,
86539,
},
["浮冰"] = {
1246982,
1246984,
},
["召唤南海鹦鹉"] = {
86109,
86114,
86196,
86197,
86198,
},
["Hillbreaker AoE"] = {
86112,
},
["召唤南海工程师"] = {
86115,
86225,
},
["召唤南海掷弹兵"] = {
86116,
86117,
86186,
86187,
86188,
},
["召唤南海纵火者"] = {
86118,
86119,
86120,
86178,
86179,
},
["Greymane Combat Transform FX"] = {
86141,
},
["摇晃"] = {
86145,
444659,
444841,
454765,
1249735,
1254354,
1254378,
},
["A Fiery Reunion: Initiate Goldmine Channel at Magmatooth"] = {
86201,
},
["抚慰轻风"] = {
374426,
},
["跳"] = {
86215,
116572,
143942,
143950,
143952,
154052,
164103,
168479,
178262,
198211,
203329,
213699,
213701,
218584,
220985,
238661,
238662,
246042,
248225,
267058,
267059,
267380,
268761,
268767,
268775,
268777,
285736,
296887,
296888,
297198,
297199,
297200,
297210,
300476,
300486,
305089,
320958,
326590,
338712,
},
["暮光灭绝"] = {
86227,
},
["丢掷"] = {
86249,
87832,
},
["Right Check, Master"] = {
86252,
},
["Left Check, Master"] = {
86253,
},
["Speed Check, Master"] = {
86254,
},
["Buck Left Warning"] = {
86255,
},
["Buck Right Warning"] = {
86256,
},
["速度警告"] = {
86257,
},
["繁星宝珠"] = {
86263,
},
["最大射击"] = {
86265,
87021,
},
["旋风之盾"] = {
414573,
},
["Camera to Clone Beam"] = {
86269,
},
["Apply Dummmy Aura"] = {
86272,
},
["传送至地面"] = {
86278,
},
["Move the Mountain: Skullcrusher's Jump Anim Kit"] = {
86283,
},
["风暴边缘"] = {
86310,
413156,
},
["Liam Camera Channel"] = {
86285,
},
["挥砍箱子"] = {
86286,
},
["坍塌的暮光传送门"] = {
86291,
86296,
},
["[DND] Vehicle Force Passenger 1 Send Event Points"] = {
86294,
},
["Refresh Gnomeregan Zone Aura"] = {
86297,
},
["Force Cast Refresh Gnomeregan Zone Aura"] = {
86298,
},
["Forged Documents Trigger Spell"] = {
86300,
},
["不稳定的暮光"] = {
86301,
86302,
103766,
},
["恢复力量"] = {
245754,
1260245,
1260302,
},
["Portal Overload: Lightning Xplosion"] = {
86313,
},
["Portal Overload: Fire Xplosion"] = {
86322,
},
["Portal Overload: Frost Xplosion"] = {
86323,
},
["点击以骑上触发器"] = {
86324,
},
["Smuggler's Hole Kill Credit"] = {
86325,
},
["Gimme Shelter Qualification Aura"] = {
86326,
},
["向埃达尔拉发出信号"] = {
86327,
},
["Peck Pufferfish"] = {
86328,
},
["Unbinding: Enslaved Inferno On Death"] = {
86333,
},
["地狱火的祈祷"] = {
86334,
},
["Unbinding: Enslaved Tempest On Death"] = {
86335,
},
["风暴的祝福"] = {
86336,
},
["Unbinding: Enslaved Waterspout On Death"] = {
86337,
},
["龙卷水涌之偏爱"] = {
86338,
},
["召唤风暴"] = {
86340,
179090,
205074,
224842,
224846,
224847,
224848,
241329,
246243,
262113,
262116,
376046,
376097,
376332,
377414,
377426,
381305,
394936,
394937,
413150,
413152,
413153,
413154,
413155,
},
["Warden's Game: Summon Pawn"] = {
86342,
},
["Warden's Game: Summon Controller"] = {
86343,
},
["海马骑乘说明"] = {
86358,
},
["龙喉军旗"] = {
86366,
86409,
},
["Warden's Game: Teleport Effect"] = {
86368,
},
["装饰壳"] = {
86370,
},
["Erunak Success Ping"] = {
86372,
},
["Ult Checker"] = {
86373,
},
["横扫旋风"] = {
86374,
},
["迅钢铭文"] = {
86375,
},
["蛮锤战旗"] = {
86376,
86393,
},
["眩光毁灭"] = {
86379,
86386,
},
["Dazzling Destruction Stalker Visual"] = {
86383,
},
["Distract Them for Me: Alys Finnsson's Worgen Transform"] = {
86384,
},
["Dazzling Destruction Summon"] = {
86385,
},
["哈卡的气息"] = {
86390,
},
["左右开弓"] = {
86392,
201203,
201225,
},
["Warden's Game: Despawn All Summons"] = {
86394,
},
["SUMMON DRAGONSPAWN VEHICLE (RENAME)"] = {
86399,
},
["Leper Gnome Slime Drip"] = {
86400,
},
["狮鬃铭文"] = {
86401,
},
["大地公主的铭文"] = {
86402,
},
["邪火铭文"] = {
86403,
},
["乳光监狱"] = {
86407,
},
["水泡爆炸"] = {
86411,
86413,
},
["Leper Gnome Zombie Anim"] = {
86414,
},
["Twilight Protection Buff"] = {
86415,
},
["拆解"] = {
193019,
193023,
193024,
265742,
291207,
413418,
446926,
458494,
470895,
1245653,
1292242,
1296386,
1296390,
1296393,
1314070,
},
["Cayden Ambush Quest Credit"] = {
86417,
},
["召唤聚变核心"] = {
86418,
},
["聚变核心"] = {
86419,
86427,
261164,
261740,
},
["Fusion Core Aura"] = {
86420,
},
["Gnaws to Bait Beam Ping"] = {
86423,
},
["Sentinel's Game: Summon Start Pawn"] = {
86429,
},
["Sentinel's Game: Summon Complete Pawn"] = {
86430,
},
["Sentinel's Game: Summon Pawn 02"] = {
86431,
86546,
},
["Sentinel's Game: Beam"] = {
86432,
},
["利颚之痛"] = {
86433,
},
["Sentinel's Game: Validated Beam"] = {
86435,
},
["传送格拉布"] = {
86436,
},
["Bloody Explosion LARGE"] = {
86438,
},
["风暴"] = {
86453,
86455,
136799,
136812,
136826,
156515,
156840,
165820,
167561,
188369,
192234,
199920,
200198,
210822,
252934,
272331,
274435,
285151,
286452,
286453,
304367,
381911,
403706,
419923,
419924,
1218183,
1239182,
1256649,
1256650,
1287059,
},
["Mount Speed Mod: Standard Ground Mount"] = {
86457,
307623,
},
["Mount Speed Mod: Epic Ground Mount"] = {
86458,
307622,
},
["Mount Speed Mod: Standard Flying Mount"] = {
86459,
307621,
},
["Mount Speed Mod: Epic Flying Mount"] = {
86460,
307620,
},
["Mount Speed Mod: Legendary Flying Mount"] = {
86461,
307619,
},
["Launch Shark Weak Aura"] = {
86462,
},
["Launch Shark Weak"] = {
86463,
},
["一条彩虹"] = {
86483,
},
["[DND] Gossip NPC Master Appearance"] = {
86484,
442190,
},
["Coup de Grace: Lirastrasza's Fireball - Trigger"] = {
86485,
},
["Coup de Grace: Lirastrasza's Fireball - Effect"] = {
86486,
},
["卓越之焰"] = {
86495,
86503,
86506,
},
["Mount Speed Mod: Walking Speed Ground Mount"] = {
86496,
86518,
},
["生命之水"] = {
308296,
308303,
},
["Gnaws II Timer"] = {
86509,
},
["Mount Speed Mod: Epic Swimming Mount"] = {
86510,
},
["Gnaws II to Bait Beam Ping"] = {
86511,
},
["Ping Self"] = {
86515,
95842,
147307,
155739,
161564,
161565,
190267,
190910,
210243,
261944,
265932,
307906,
311099,
364242,
376877,
},
["Gnaws Stun Player"] = {
86517,
},
["Invisible Beam - track channel target"] = {
86520,
},
["Ride Gnaws II"] = {
86521,
},
["利颚死罪"] = {
86523,
},
["Loot Coilshell Sifter Ping"] = {
86527,
},
["气球充气"] = {
86533,
},
["Coup de Grace: Loot FX + Stun"] = {
86540,
},
["Summon Harpoon Chain Bunny"] = {
86542,
},
["Ramkahen Prisoner Credit"] = {
86544,
},
["Sentinel's Game: Summon Pawn 03"] = {
86547,
},
["Sentinel's Game: Summon Pawn 04"] = {
86548,
},
["Sentinel's Game: Summon Pawn 05"] = {
86549,
},
["Sentinel's Game: Summon Pawn 06"] = {
86550,
},
["Sentinel's Game: Summon Pawn 07"] = {
86551,
},
["Sentinel's Game: Summon Pawn 08"] = {
86552,
},
["Sentinel's Game: Summon Pawn 09"] = {
86553,
},
["Sentinel's Game: Despawn All Summons"] = {
86555,
},
["Summon Nar'shola Ward Bunny"] = {
86556,
},
["TDDC 1: Summon Theldurin"] = {
86557,
},
["Bloody Explosion (HUGE - Purple)"] = {
86558,
},
["杀死我！"] = {
86559,
},
["Detect Exclamation!"] = {
86560,
89811,
},
["塞尔杜林之拳"] = {
86561,
},
["TDDC 1: Knockback Elemental"] = {
86563,
},
["TDDC 1: Destroy Rock Heap"] = {
86564,
},
["传送至月光林地"] = {
86565,
86587,
224881,
},
["改良的土元素"] = {
86566,
},
["Cancel Spirit Vision"] = {
86567,
},
["背景光环"] = {
86568,
86576,
},
["尖利的乳牙！"] = {
86569,
86593,
},
["碎石迸溅"] = {
86570,
86571,
},
["摆脱鳄鱼"] = {
86573,
},
["骑乘光环"] = {
86577,
430214,
},
["一桶鳄鱼"] = {
86578,
},
["木筏"] = {
86579,
},
["杀死抓获的狮鹫"] = {
86586,
},
["Ping Caimas"] = {
86588,
},
["Forcecast Ping Caimas"] = {
86590,
},
["Launch Quest"] = {
86592,
87965,
93079,
93217,
97334,
97335,
97336,
102470,
102796,
103090,
105423,
111622,
118019,
118577,
124050,
128267,
129199,
129202,
129207,
129209,
129214,
130044,
130057,
130058,
130059,
130064,
130072,
130565,
130566,
130567,
130568,
130570,
130572,
130578,
130582,
131745,
131749,
175328,
175354,
175363,
176352,
180189,
180190,
180191,
180194,
180201,
180206,
279850,
279851,
285147,
285251,
285782,
},
["Caimas Activate Egg"] = {
86594,
},
["Caimas Periodic"] = {
86595,
},
["Cancel Phase Binding"] = {
86596,
},
["See MacHurley's Ambush"] = {
86597,
},
["Kill Credit Backup"] = {
86598,
},
["Ping Budd"] = {
86599,
},
["Dwarf Carrying a Keg"] = {
86600,
},
["火化龙喉尸体"] = {
86601,
},
["恶意切割"] = {
86604,
87337,
1223111,
},
["低吼冲锋"] = {
86606,
},
["噬体魔法"] = {
86607,
},
["神秘的财富卡"] = {
86609,
},
["水晶踢"] = {
86610,
},
["TDDC 1: Skybox Effect"] = {
86612,
},
["暗月毁灭卡片"] = {
86615,
},
["鲜血之书"] = {
86616,
},
["翡翠坠落"] = {
86617,
},
["疯狂咆哮"] = {
86620,
1223112,
},
["TDDC 1: Theldurin Transform"] = {
86621,
},
["Mr. Goldmine's Wild Ride: Summon Mine Cart"] = {
86625,
},
["驾驶矿车"] = {
86626,
},
["TDDC 1: Summon Deathwing"] = {
86628,
},
["洛廷顿领主的精灵禁锢之册"] = {
86640,
},
["地下城探索指南"] = {
86641,
},
["神圣书典"] = {
86642,
},
["战争宝典"] = {
86643,
},
["纸折甲虫"] = {
89187,
},
["位面之钥"] = {
86648,
},
["符文杖"] = {
86649,
},
["荆棘玫瑰之杖"] = {
86652,
},
["镶银短杖"] = {
86653,
},
["伪造的文件"] = {
86654,
89244,
},
["SOTS Summon"] = {
86658,
},
["远古列王守卫"] = {
175548,
181074,
},
["哈萨尔送走了他的坐骑"] = {
86671,
},
["TDDC 3: Summon Martek's Hog"] = {
86675,
},
["TDDC 3: Martek's Hog Transform"] = {
86680,
},
["TDDC 2: Summon Deathwing"] = {
86681,
},
["Vehicle - Switch to Seat 6"] = {
86683,
},
["Summon Baron's Cannon Bunny (South)"] = {
86685,
},
["The Baron's Cannon - Force Cast Fall Aura (South To Baba's)"] = {
86687,
},
["强力挥舞"] = {
86709,
},
["暮光打击"] = {
86713,
},
["TDDC 2: Channel to Deathwing"] = {
86714,
},
["极限风暴"] = {
413191,
},
["TDDC 2: Weather"] = {
86723,
},
["狂野穿刺"] = {
86726,
86727,
},
["Mr. Goldmine's Wild Ride: Summon Initiate Goldmine QG"] = {
86730,
},
["Cosmetic - Thin Rope (Base -> Left Hand)"] = {
86731,
},
["Cosmetic - Thin Rope (Base -> Right Hand)"] = {
86732,
},
["割噬乱舞"] = {
86733,
86734,
},
["见习萨满“金矿”"] = {
86735,
},
["深度瘀伤"] = {
86738,
},
["Mr. Goldmine's Wild Ride: Resummon Initiate Goldmine QG"] = {
86739,
},
["肮脏偷袭"] = {
86740,
},
["Mr. Goldmine's Wild Ride: Mine Cart Sound 02"] = {
86742,
},
["链钩"] = {
86744,
302173,
343369,
346608,
},
["Begin Croc Pit Event"] = {
86746,
},
["Tahet Freed Credit"] = {
86747,
},
["Initialize Uldum Intro"] = {
86748,
},
["Player Prep"] = {
86750,
},
["召唤车队"] = {
86752,
87170,
93641,
118780,
286221,
},
["召唤运货的骡子"] = {
86754,
},
["召唤巴德的骆驼"] = {
86755,
},
["召唤萨米尔的骆驼"] = {
86756,
},
["召唤马克的骆驼"] = {
86757,
},
["召唤埃达尔拉的骆驼"] = {
86758,
},
["搜查平民"] = {
86762,
87143,
},
["召唤暴风城卫兵"] = {
86764,
},
["水银吸收"] = {
86766,
},
["Show Me Your Papers Completion Inquiry"] = {
86775,
87190,
},
["火热炸药麦酒"] = {
86776,
},
["制造可疑的笔记"] = {
86779,
},
["水银腐蚀"] = {
86790,
},
["Cosmetic - Nature Beam State Base"] = {
86794,
},
["水晶飞弹"] = {
325779,
},
["野蛮能量"] = {
136738,
232020,
232021,
},
["野蛮能量被动"] = {
86801,
},
["磁力吸引"] = {
86804,
},
["反斥力场"] = {
173922,
},
["骑乘部落运输队"] = {
86807,
},
["水银雨"] = {
86810,
86811,
},
["Player Transform"] = {
86813,
},
["敲头"] = {
86814,
215535,
},
["Ping Camera 00"] = {
86815,
},
["巨人之灾"] = {
86816,
},
["疯狂冲锋"] = {
86820,
161088,
161089,
161090,
161102,
162160,
169225,
175726,
311074,
311081,
311084,
},
["Talk (With UseStanding impact)"] = {
86823,
},
["[DND] Cloned Cultist - 01 - Summon"] = {
86828,
},
["[DND] Cloned Cultist - 02 - Visual Appearance"] = {
86831,
},
["试验钻地"] = {
86842,
},
["Ping All Actors 00"] = {
86843,
},
["Master Ping All Actors"] = {
86848,
},
["Cosmetic Green Cloud"] = {
86853,
},
["收集中"] = {
86855,
143394,
149927,
162411,
170102,
170122,
170161,
173973,
173984,
173987,
173991,
174001,
180123,
188951,
197697,
200098,
220364,
221238,
221250,
233060,
233885,
238572,
238573,
238575,
243708,
243709,
243710,
250662,
252532,
252557,
252665,
254800,
256161,
258249,
258250,
258252,
258288,
258290,
260488,
262752,
263030,
263032,
265253,
267985,
268054,
269490,
269638,
270057,
272498,
272616,
279588,
279674,
279680,
280378,
280859,
282183,
282616,
284400,
290581,
291920,
292180,
295877,
296433,
298960,
301108,
301658,
311162,
311583,
311674,
312942,
315433,
315455,
315457,
315458,
320827,
320847,
320848,
321890,
324033,
328639,
333938,
333989,
335400,
335479,
335502,
335530,
335784,
335798,
335837,
336188,
336199,
336203,
336271,
336272,
336273,
339961,
339965,
340591,
340822,
342275,
342293,
353079,
355140,
355152,
355178,
355182,
355193,
355213,
355227,
355242,
},
["锡镴酒杯"] = {
86857,
},
["陶瓷骨灰坛"] = {
86864,
},
["破旧的猎刀"] = {
86865,
},
["骨制游戏骰"] = {
86866,
},
["碎裂大地的折磨"] = {
86867,
},
["召唤比克"] = {
86868,
},
["Beak Guardian Aura"] = {
86869,
},
["醉酒之怒"] = {
86872,
},
["霍尔克"] = {
86878,
},
["铭记珠宝加工设计"] = {
86887,
},
["铭记制皮图样"] = {
86889,
},
["铭记附魔设计"] = {
86891,
},
["[DND] Arrested Cultist Credit"] = {
86897,
},
["破裂水晶铭文"] = {
86906,
},
["[DND] Arrest Cultist Credit Aura"] = {
86910,
},
["Take Off Anim Kit"] = {
86915,
92569,
},
["[DND] Arrested Cultist Delivery Credit"] = {
86924,
},
["大地之环秘药"] = {
86931,
},
["海加尔秘药"] = {
86932,
},
["高地秘药"] = {
86933,
},
["拉穆卡恒秘药"] = {
86934,
},
["被捕"] = {
86938,
87177,
99365,
},
["放置教派蜡烛"] = {
86940,
},
["Summon Beam Target Bunny"] = {
86942,
105109,
105270,
105668,
},
["Ping Camera 01"] = {
86943,
},
["Ping Beam Target"] = {
86944,
},
["Rune Ruination: Twilight Rune of Fire"] = {
86945,
},
["Rune Ruination: Twilight Rune of Air"] = {
86946,
},
["灸灼"] = {
86949,
},
["Ping Detained Cultist"] = {
86950,
},
["Detained Cultist Credit"] = {
86951,
},
["Ping All Actors 01"] = {
86953,
},
["法术弹出"] = {
86954,
},
["Rune Ruination: Twilight Rune of Water"] = {
86955,
},
["Rune Ruination: Twilight Rune of Earth"] = {
86957,
},
["Master Summon Beam Target 03"] = {
86960,
},
["按图索骥"] = {
86963,
},
["Summon Beam Target Bunny 02"] = {
86964,
},
["Switch to Seat 4"] = {
86967,
},
["Forcecast Switch to Seat 4"] = {
86968,
},
["Ping Camera 02"] = {
86970,
97927,
},
["Pre-Forcecast Switch to Seat 3"] = {
86971,
},
["地形专家"] = {
86972,
},
["允许飞行区域"] = {
86973,
},
["斩魔者"] = {
86974,
},
["龙灾"] = {
86975,
},
["火与水"] = {
86976,
},
["敲膝者"] = {
86977,
},
["Invisible Beam TEST"] = {
86979,
},
["致命动力"] = {
86980,
},
["机械才能"] = {
86982,
},
["惊变28章"] = {
86983,
},
["托维尔石像形态"] = {
86985,
},
["Donnelly Ping"] = {
86987,
},
["永生"] = {
86988,
},
["传送驼背淑女"] = {
86990,
},
["大狩猎"] = {
86992,
},
["传送埃达尔拉的骆驼"] = {
86993,
},
["Cosmetic - Goblin Lightbulb"] = {
86994,
},
["传送骡子"] = {
86995,
},
["Donnelly Ping from Player"] = {
86996,
},
["传送车队"] = {
86997,
},
["Donnelly Ping from Player, Master"] = {
86998,
},
["传送马克的骆驼"] = {
86999,
},
["传送萨米尔的骆驼"] = {
87001,
},
["传送巴德的骆驼"] = {
87002,
},
["Dwarf Pushing a Wheelbarrow [Looks bad - don't use]"] = {
87005,
},
["Master Summon Skarf"] = {
87010,
},
["Beak Timer Aura"] = {
87011,
},
["召唤斯卡尔夫"] = {
87012,
},
["Epicus Shrink"] = {
87016,
},
["召唤全息影像放映机"] = {
87017,
87018,
87019,
},
["布拉姆式炮台"] = {
87027,
},
["Troggish Troubles: Summon Ruffian (Random)"] = {
87029,
},
["Troggish Troubles: Summon Goon (Random)"] = {
87031,
},
["Hacking the Gibson Visual"] = {
87032,
},
["Hacking the Gibson Animkit"] = {
87033,
},
["能量爆破"] = {
226937,
229496,
353245,
353291,
376772,
},
["Master Summon Pygmies"] = {
87035,
},
["Summon Pygmy 00"] = {
87036,
},
["Summon Pygmy 01"] = {
87037,
},
["Summon Pygmy 02"] = {
87039,
},
["Summon Pygmy 03"] = {
87040,
},
["Summon Pygmy 04"] = {
87041,
},
["Summon Pygmy 05"] = {
87042,
},
["Hacking the Gibson FX 01"] = {
87043,
},
["Summon Hyena 00"] = {
87044,
},
["Summon Hyena 01"] = {
87045,
},
["Summon Hyena 02"] = {
87046,
},
["Summon Hyena 03"] = {
87047,
},
["Hacking the Gibson FX 02"] = {
87048,
},
["Summon Hyena 04"] = {
87049,
},
["Summon Hyena 05"] = {
87050,
},
["Summon Hyena 06"] = {
87051,
},
["Hacking the Gibson FX 03"] = {
87052,
},
["冰雪风暴"] = {
87053,
87055,
87103,
87406,
87408,
87469,
87472,
88239,
190201,
1294028,
},
["干扰仪式：矮人区"] = {
87054,
},
["干扰仪式：教堂广场"] = {
87056,
},
["干扰仪式：花园"] = {
87058,
},
["Cosmetic - Gift of the Water Spirit"] = {
87062,
},
["Periodic Water Visual"] = {
87063,
},
["Portal Backfire"] = {
87064,
},
["Cancel Hacking the Gibson Visual"] = {
87072,
},
["Summon Pygmy 06"] = {
87078,
},
["Summon Pygmy 07"] = {
87079,
},
["召唤小蜘蛛"] = {
87082,
87084,
98893,
99281,
155215,
203499,
217622,
221381,
227307,
239946,
257498,
260892,
260893,
266141,
339540,
394918,
394920,
},
["聚变核心加速"] = {
87094,
},
["网住"] = {
87097,
134111,
278820,
294329,
296135,
453317,
453318,
453349,
453818,
459041,
},
["洛丹伦之力"] = {
87104,
},
["Marshtide Knight - Kill Ogre Instantly"] = {
87105,
},
["Stonard Ogre - Kill Knight Instantly"] = {
87106,
},
["遁入黑暗"] = {
87107,
88267,
89147,
89315,
89321,
90060,
90092,
91102,
93371,
93481,
93488,
93949,
100025,
165407,
167161,
171505,
177484,
200621,
204817,
234405,
240188,
260099,
267543,
267544,
268065,
283894,
283895,
287160,
287221,
287934,
288141,
296001,
299285,
310198,
313007,
347845,
360319,
363275,
363276,
382682,
382683,
392153,
396550,
407836,
418973,
460120,
1227390,
1239421,
1241663,
1242630,
1256099,
1285146,
},
["Teleport Camera 02"] = {
87108,
94287,
},
["Master Summon Scene"] = {
87109,
},
["Summon Beam Target Bunny 03"] = {
87110,
},
["Ping Camera 03"] = {
87111,
},
["Teleport Clone"] = {
87112,
97652,
},
["Ritual of Summoning - Summon Portal"] = {
87116,
},
["召唤纳顿亲王"] = {
87119,
89077,
},
["Summon Final Pygmy 00"] = {
87120,
},
["Summon Final Pygmy 01"] = {
87121,
},
["Holographic Projector Effect - Eredar"] = {
87122,
},
["Summon Neferset Guardian 00"] = {
87123,
},
["Summon Neferset Guardian 01"] = {
87124,
},
["Holographic Projector Effect - Strider"] = {
87125,
},
["Holographic Projector Effect - Shark"] = {
87126,
},
["Summon Warden"] = {
87127,
},
["Summon Samir FINAL"] = {
87128,
},
["Summon Adarrah FINAL"] = {
87129,
},
["Summon Mack FINAL"] = {
87130,
},
["Summon Budd FINAL"] = {
87131,
},
["Ping All Actors 02"] = {
87132,
},
["Master Ping All Actors 02"] = {
87133,
},
["Ancient Protectors: Guardian Freeze Aura"] = {
87134,
},
["干扰仪式：暗巷区"] = {
87144,
},
["干扰仪式：荣誉谷"] = {
87145,
},
["干扰仪式：西门"] = {
87146,
},
["守护古树：唤醒"] = {
87147,
},
["召唤奥格瑞玛步兵"] = {
87148,
},
["Summon Tanzar FINAL"] = {
87150,
},
["Summon Harkor FINAL"] = {
87157,
},
["Ping All Actors 03"] = {
87165,
},
["马车准备就绪"] = {
87167,
},
["尼克森德拉的监狱"] = {
87169,
},
["法网恢恢"] = {
87172,
205279,
},
["Enable Caravan Event"] = {
87181,
},
["Summon Bandit"] = {
87183,
},
["Player Summon Bandit Aura"] = {
87184,
},
["Return to Blam: Summon Whelp Corpse + Aura"] = {
87186,
},
["Return to Blam: Summon Wild Egg"] = {
87196,
},
["Return to Blam: Summon Nyxondra's Egg"] = {
87197,
},
["Return to Blam: Eye Visual"] = {
87199,
},
["Return to Blam: Summon Eye"] = {
87203,
},
["罪与罚"] = {
131556,
},
["Return to Blam: Corruption Visual"] = {
87206,
},
["Return to Blam: Summon Corruption 1"] = {
87207,
},
["Return to Blam: Summon Corruption 2"] = {
87208,
},
["Return to Blam: Summon Corruption 3"] = {
87209,
},
["I am a Wheelbarrow"] = {
87211,
},
["向左倾！"] = {
87217,
},
["Return to Blam: Summon Viable Egg"] = {
87218,
},
["向右倾！"] = {
87219,
},
["火热决心"] = {
425653,
},
["丢掷巫师之刃"] = {
87222,
},
["Overseer Idra'kess: Nespirah Abscess"] = {
87227,
},
["火热壁垒"] = {
87231,
},
["Copy Damage"] = {
87230,
},
["光柱冲压"] = {
87234,
},
["Generic Quest Invisibility 18"] = {
87237,
},
["零点力量"] = {
87239,
123476,
},
["奥术驱除"] = {
1249133,
},
["Water of Life: Ribbon of Souls"] = {
87254,
},
["Water of Life: Loot FX + Ghost State"] = {
87256,
},
["Cancel Event"] = {
87258,
},
["Permanent Feign Death (Drowned Anim Kit)"] = {
87259,
153706,
167503,
195137,
231580,
256136,
},
["Aggro Bandit"] = {
87260,
87261,
},
["The Lost Vikings: Summon Eric"] = {
87262,
},
["The Lost Vikings: Summon Baelog"] = {
87263,
},
["The Lost Vikings: Summon Olaf"] = {
87264,
},
["Lost Vikings: Guardian Aura - Alliance"] = {
87265,
},
["The Hammer of Twilight: Hammer Visual State + Invis"] = {
87266,
},
["持有水桶"] = {
87270,
},
["Player Water Bucket Check"] = {
87271,
},
["Give Player Water Bucket"] = {
87272,
},
["奥拉夫的无畏咆哮"] = {
87274,
87283,
},
["奥拉夫的盾墙"] = {
87275,
87282,
},
["巴尔洛戈的英灵神殿射击"] = {
87276,
87281,
},
["巴尔洛戈的战吼"] = {
87280,
},
["埃瑞克的冲锋"] = {
87278,
},
["埃瑞克的随身药水"] = {
87279,
},
["艾瑞克的随身药水"] = {
87284,
},
["Stonard Attack - Skybox"] = {
87292,
},
["Play Sound: Rock Loop"] = {
87297,
},
["Only Swimming/Surface Swimming Mounts Underwater"] = {
87300,
},
["Harrison Cast Sound Foot Seat"] = {
87301,
},
["Harrison Foot Seat Sound"] = {
87302,
},
["Harrison Cast Sound Calf Seat"] = {
87303,
},
["Harrison Calf Seat Sound"] = {
87304,
},
["Harrison Cast Sound Hand Seat"] = {
87306,
},
["Harrison Hand Seat Sound"] = {
87307,
},
["Harrison Cast Sound Shoulder Seat"] = {
87308,
},
["Harrison Arm Seat Sound"] = {
87311,
},
["Harrison Shoulder Seat Sound"] = {
87312,
},
["Harrison Head Seat Sound"] = {
87313,
},
["Harrison Cast Sound Head Seat"] = {
87314,
},
["[PH] Enchanted Lantern Passive"] = {
87315,
},
["Holographic Projector Periodic - Shark"] = {
87316,
},
["Holographic Projector Periodic - Eredar"] = {
87317,
},
["Holographic Projector Periodic - Strider"] = {
87318,
},
["Rock Fall Sound"] = {
87319,
},
["Rock Fall Timer"] = {
87320,
},
["闪烁沙帘"] = {
87322,
},
["Harrison Rope Sound"] = {
87331,
},
["Force Player to Ride Goldrinn"] = {
87332,
},
["Harrison Cast Sound Calf Seat EXIT"] = {
87333,
},
["Harrison Calf Seat Exit Sound"] = {
87334,
},
["Harrison Long Swing Sound"] = {
87340,
},
["飞镖"] = {
87341,
193258,
307335,
},
["Harrison Cast Sound Calf Seat EXIT 03"] = {
87343,
},
["Harrison Calf Seat ROPE Sound"] = {
87345,
},
["Statue Impact Sound 02"] = {
87348,
},
["Statue Impact Sound 03"] = {
87349,
},
["Statue Impact Sound 04"] = {
87350,
},
["[DND] Cloned Cultist - 02 - Summon"] = {
87353,
},
["灵体形态"] = {
87354,
208258,
236067,
},
["Skullcrusher the Mountain: Summon Skullcrusher the Mountain"] = {
87357,
},
["Skullcrusher the Mountain: Summon Cho'gall"] = {
87358,
},
["盗墓者打击"] = {
87360,
},
["Skullcrusher the Mountain: Cast Mirror Image"] = {
87361,
},
["Skullcrusher the Mountain: Summon Mirror Image"] = {
87362,
},
["Skullcrusher the Mountain: Summon Camera Vehicle"] = {
87363,
},
["解除炸弹机器人"] = {
87365,
},
["Starting Emote"] = {
87371,
},
["Victory Emote"] = {
87372,
},
["Quest Invisibility 25"] = {
87375,
90510,
},
["I am a Twilight Cage"] = {
87380,
},
["墓穴之咒"] = {
87382,
},
["海盗盔"] = {
87391,
},
["星辰能量"] = {
87397,
},
["Master Cast See Invis"] = {
87400,
},
["Invisibility Detection Quest 25"] = {
87401,
89323,
90511,
93947,
94259,
},
["冒险者的冲锋"] = {
87402,
},
["坍缩之星"] = {
87405,
136800,
227161,
227236,
311985,
353632,
1223174,
1223183,
1223186,
1224785,
1226096,
1226098,
1227308,
1227349,
1227352,
1227429,
1227431,
1227432,
1227434,
1227460,
1227476,
1233093,
1233098,
1233165,
1233175,
},
["虹吸之星"] = {
87409,
},
["Summon Worgen Vandal 01"] = {
87411,
},
["Summon Worgen Vandal 02"] = {
87412,
},
["Summon Worgen Vandal 03"] = {
87413,
},
["Summon Worgen Vandal 04"] = {
87414,
},
["Summon Worgen Vandal 05"] = {
87415,
},
["Summon Worgen Vandal 06"] = {
87416,
},
["Invisibility Detection Quest 24"] = {
87418,
},
["暗影烈焰冲击"] = {
422264,
},
["冲锋和杀戮"] = {
87421,
},
["Camera Dummmy Aura"] = {
87422,
},
["Camera to Big Beam"] = {
87423,
},
["RG: Summon Rhea"] = {
87433,
},
["RG: Summon Player Mirror Image"] = {
87434,
},
["RG: Summon Camera"] = {
87435,
},
["RG: Master Force Phase/Invis"] = {
87436,
},
["RG: Cancel Phase and Teleport"] = {
87437,
},
["RG: Mirror Image Aura"] = {
87439,
},
["RG: Script Effect Player Cast Mirror Image"] = {
87440,
},
["庇护所"] = {
344661,
},
["RG: Summon Deathwing"] = {
87442,
},
["木料"] = {
87443,
291925,
},
["RG: Channel to Deathwing"] = {
87444,
},
["RG: Trigger to Deathwing"] = {
87445,
},
["RG: Channel to Player Mirror Image"] = {
87446,
},
["Skullcrusher the Mountain: Skullcrusher's Backhand"] = {
87448,
},
["RG: Summon Note"] = {
87456,
},
["RG: Hold Egg"] = {
87457,
},
["Deathwing FlySitGround"] = {
87458,
},
["RG: Summon Egg"] = {
87460,
},
["Cosmetic - Emote State: Fall"] = {
87462,
},
["Cosmetic - Stand Variation 3"] = {
87463,
},
["神圣的力量"] = {
87464,
},
["Stormwind Citizen: Update Interacitons"] = {
87473,
},
["Released Gryphon Ping"] = {
87475,
},
["Orgrimmar Citizen: Update Interacitons"] = {
87476,
},
["Periodic Player Search Trigger"] = {
87482,
},
["Periodic Player Search Effect"] = {
87483,
},
["Periodic Player Search Event"] = {
87484,
},
["Summon Goldrinn Hub Ysera"] = {
87486,
},
["Exodar Portal State"] = {
87488,
},
["Mullan Gryphon Credit"] = {
87513,
},
["Summon Tortolla Hub Ysera"] = {
87516,
},
["公主的丝带"] = {
87519,
},
["Summon Aviana Hub Ysera"] = {
87522,
},
["超级软药膏"] = {
87524,
},
["与圣光同在"] = {
87525,
},
["Remember the Light - Master Summon Trigger"] = {
87530,
},
["Remember the Light - Summon Anchorite Avuun"] = {
87534,
},
["Remember the Light - Summon Prophet Velen"] = {
87536,
},
["Remember the Light - Summon Magtoor"] = {
87538,
},
["Harrison Anim Replacement"] = {
87541,
},
["Shadow Volley Boss Emote"] = {
87542,
},
["背脊一凉"] = {
87569,
294293,
},
["Shadow's Orders Periodic Trigger"] = {
87576,
},
["Flame's Orders Periodic Trigger"] = {
87581,
},
["Ex-KEF: Summon Amakkar"] = {
87589,
},
["Ex-KEF: Summon Gargal"] = {
87590,
},
["Ex-KEF: Summon Jurrix"] = {
87591,
},
["Ex-KEF: Active Aura"] = {
87592,
},
["朱里克斯的火焰冲击"] = {
87612,
},
["朱里克斯的时间扭曲"] = {
87611,
},
["Shadowstride Reversecast"] = {
87600,
},
["Summon Shadowstride Bunny"] = {
87605,
},
["加戈尔的无畏咆哮"] = {
87606,
87614,
},
["加戈尔的盾墙"] = {
87607,
87613,
},
["阿玛卡尔的肾击"] = {
87608,
},
["阿玛卡尔的随身药水"] = {
87609,
87610,
},
["泰坦守卫火球术"] = {
87620,
},
["活跃暗影"] = {
87624,
},
["Gripping Shadows Search Periodic"] = {
87625,
},
["[DNT] Cancel"] = {
87626,
367625,
368565,
372676,
375202,
398955,
399791,
406226,
406248,
407340,
416274,
416724,
417267,
417305,
417389,
417719,
417850,
419515,
419525,
421498,
421582,
421871,
422231,
423091,
423112,
423492,
429367,
429369,
430449,
434238,
434239,
434392,
434882,
434959,
434988,
435545,
437220,
444464,
445472,
455965,
455999,
456009,
456014,
456015,
456016,
456019,
456484,
456921,
463336,
1231193,
1231269,
1231791,
1239462,
1239465,
1239796,
1241891,
1246646,
1266226,
1276886,
1279776,
1281346,
1282102,
1286030,
1286031,
1286032,
},
["幸运饼干"] = {
87628,
},
["嗜血状态"] = {
87631,
},
["震荡冲击波"] = {
87632,
212127,
},
["Concussive Blast Search Periodic"] = {
87633,
},
["Remember the Light - Reapply Quest Invis"] = {
87639,
},
["公会盛宴：烤全龙"] = {
87763,
},
["公会盛宴：海鲜大餐"] = {
87806,
},
["满足"] = {
109891,
1276012,
},
["Ex-KEF: Guardian Aura - Horde"] = {
87651,
},
["暮光龙鳞"] = {
87654,
},
["暮光注入"] = {
87655,
95564,
},
["破旧废墟"] = {
87656,
},
["燃烧的冲动"] = {
87657,
},
["几乎摔死"] = {
87658,
},
["灼热瞪视"] = {
87661,
87662,
87663,
87665,
89001,
89002,
89013,
89208,
209268,
209282,
},
["Tailgunner Initialize"] = {
87664,
},
["注意捕猎者的气息"] = {
87674,
},
["召唤强壮的水兵"] = {
87675,
},
["召唤失去知觉的步兵"] = {
87681,
},
["召唤轰炸机"] = {
87682,
185760,
186131,
186139,
311398,
319344,
},
["龙的复仇"] = {
87683,
},
["Skullcrusher the Mountain: Lightning Storm Cloud"] = {
87685,
},
["Reverse Cast Generic Invisible Beam"] = {
87687,
},
["Phase Player"] = {
87688,
88111,
130750,
},
["Harrison Ping Plane"] = {
87695,
},
["Clone Ping Plane"] = {
87696,
},
["Reverse Cast Ride S2 (Current Target)"] = {
87700,
},
["骑手头盔"] = {
87703,
},
["Brawler Explosion"] = {
87705,
},
["Brawler Parts 00"] = {
87706,
},
["Brawler Parts 01"] = {
87708,
},
["Brawler Parts 02"] = {
87711,
},
["传送伊萨里奥斯"] = {
87712,
},
["[DND] Summon Mossflayer Abducter"] = {
87714,
87715,
95995,
},
["风暴图腾"] = {
114569,
127010,
},
["召唤军官"] = {
87730,
},
["召唤水兵"] = {
87731,
},
["Transform Player"] = {
87734,
},
["TDDC 2: Summon Lucien"] = {
87737,
},
["Summon Trooper 01"] = {
87738,
},
["Helgrum - Master Summon Trigger"] = {
87739,
},
["TDDC 2: Lucien Transform 1"] = {
87741,
},
["缩小世界"] = {
87743,
},
["Summon Trooper 02"] = {
87744,
},
["Walk (Anim Replacement)"] = {
87745,
361671,
},
["Put It On: Camera Channel"] = {
87746,
},
["发射流星"] = {
87747,
},
["TDDC 2: Lucien Transform 2"] = {
87748,
},
["Put It On: Summon Quartermaster Rallings"] = {
87752,
},
["烈焰喷薄"] = {
162576,
162577,
216375,
375059,
},
["发现潮汐王座"] = {
87758,
},
["Put It On: Summon Darkbreak Guard"] = {
87760,
},
["Cloud Visual"] = {
87769,
},
["阵风冲击"] = {
189766,
275877,
370138,
392424,
427045,
},
["可靠攻击"] = {
87771,
103693,
},
["Diamant Ping 007"] = {
87773,
},
["Diamant Ping 006, Master"] = {
87774,
},
["Diamant Ping 008"] = {
87775,
},
["Diamant Ping 007, Master"] = {
87776,
},
["搜索云雾"] = {
87777,
},
["召唤炮台"] = {
87781,
246078,
272111,
351290,
},
["See Quest Invis 1 - Vehicle"] = {
87785,
},
["TDDC 2: Lucien Boss Whisper 08"] = {
87786,
},
["Put It On: Summon Taley"] = {
87787,
},
["TDDC 2: Sunny Weather Effect"] = {
87788,
},
["Put It On: Summon Innkeeper Nerius"] = {
87789,
},
["TDDC 2: Summon the Sun"] = {
87790,
},
["Put It On: Summon Cavern Grunt"] = {
87792,
},
["取消变形"] = {
87797,
},
["Reverse Cast Ride Tailgun"] = {
87798,
},
["TDDC 2: Lucien Boss Whisper 09"] = {
87799,
},
["TDDC 2: Lucien Boss Whisper 10"] = {
87800,
},
["TDDC 2: Summon Cowardly Deathwing"] = {
87802,
},
["Spider Egg Aura"] = {
87803,
},
["TDDC 2: Helm Visual"] = {
87808,
},
["TDDC 2: Lucien Boss Whisper 11"] = {
87809,
},
["TDDC 2: Lucien Boss Whisper 12"] = {
87810,
},
["TDDC 2: Force Summon Cowardly Deathwing"] = {
87814,
},
["Free Wil'hai: Tentacle Horror - Base Effect"] = {
87815,
},
["Lens of the Sun - Completion Effect"] = {
87817,
},
["TDDC 2: Deathwing Falling Effect"] = {
87818,
},
["Ignition Completion Spell"] = {
87819,
},
["Script See invis 10"] = {
87821,
},
["TDDC 3: Summon Attractive Night Elf"] = {
87823,
},
["TDDC 3: Summon Attractive Human"] = {
87824,
},
["TDDC 3: Summon Attractive Orc"] = {
87825,
},
["TDDC 3: Summon Attractive Blood Elf"] = {
87826,
},
["Invisibility Speed"] = {
87833,
},
["狂野奔跑"] = {
87840,
94098,
223350,
262421,
},
["蛮力跳跃"] = {
87844,
87846,
140080,
140081,
140082,
278976,
278988,
334239,
},
["TDDC 3: Fly"] = {
87853,
},
["TDDC 3: Summon Theldurin"] = {
87857,
},
["TDDC 3: Summon Lucien"] = {
87858,
},
["Death State Visual"] = {
87862,
},
["See Quest Invis 21"] = {
87868,
89950,
90742,
99355,
107028,
129240,
152492,
152494,
},
["See Quest Invis 22"] = {
87869,
89951,
94525,
97995,
107032,
129241,
},
["Generic Quest Invisibility 22"] = {
87872,
},
["TDDC 3: Martek Boss Whisper 04a"] = {
87876,
},
["TDDC 3: Martek Boss Whisper 04b"] = {
87877,
},
["TDDC 3: Martek Boss Whisper 04c"] = {
87878,
},
["TDDC 3: Martek Boss Whisper 04d"] = {
87879,
},
["TDDC 3: Martek Boss Whisper 05"] = {
87881,
},
["TDDC 3: Martek Boss Whisper 06"] = {
87882,
},
["TDDC 3: Martek Boss Whisper 07"] = {
87883,
},
["TDDC 3: Martek Boss Whisper 08"] = {
87885,
},
["TDDC 3: Martek Boss Whisper 09a"] = {
87886,
},
["TDDC 3: Martek Boss Whisper 09b"] = {
87888,
},
["TDDC 3: Martek Boss Whisper 09c"] = {
87889,
},
["TDDC 3: Martek Boss Whisper 09d"] = {
87890,
},
["TDDC 3: Martek Boss Whisper 10"] = {
87892,
},
["TDDC 3: Martek Boss Whisper 11"] = {
87893,
},
["TDDC 3: Martek Boss Whisper 12"] = {
87894,
},
["TDDC 3: Martek Boss Whisper 13"] = {
87895,
},
["TDDC 3: Martek Boss Whisper Empty"] = {
87911,
},
["TDDC 3: Punch Deathwing"] = {
87912,
},
["地精烧烤盛宴"] = {
87916,
},
["化石皮肤"] = {
87917,
},
["Ambassador Kill Credit"] = {
87924,
87936,
},
["Artist Kill Credit"] = {
87938,
},
["Starlet Kill Credit"] = {
87939,
},
["Cancel Whirly-wind Guardian Aura"] = {
87940,
},
["Lorvarius' Whirly-wind, Summoned Red"] = {
87941,
},
["报告跳跃控制器"] = {
87942,
},
["Teleport: Temple Completion"] = {
87943,
},
["Temple Finale Phase Timer"] = {
87944,
},
["光线照射"] = {
87949,
},
["Mr. Goldmine's Wild Ride: Mine Cart Visual"] = {
87955,
},
["Rocket Ride to Badlands"] = {
87956,
142902,
},
["制造沙漠狐"] = {
87960,
},
["Create Desert Fox Cover"] = {
87961,
},
["See Desert Fox Sparkles"] = {
87962,
},
["制造狐狸"] = {
87963,
},
["Desert Fox Interact"] = {
87964,
},
["喂食幼崽"] = {
87966,
},
["激活光柱"] = {
87968,
},
["释放光柱"] = {
87970,
87979,
87980,
},
["Fashionism Interact"] = {
87974,
},
["Create Uniform Cover"] = {
87975,
},
["爬行者的卵"] = {
87978,
},
["See Trooper Sparkles"] = {
87981,
},
["爬行者的体液"] = {
87982,
},
["Dead Trooper Transform 01"] = {
87983,
},
["Dead Trooper Transform 02"] = {
87984,
},
["Dead Trooper Transform 03"] = {
87986,
},
["Dead Trooper Transform 04"] = {
87987,
},
["箱子状态"] = {
87992,
},
["风暴战锤"] = {
87998,
},
["烟熏大餐"] = {
88006,
},
["银环劲能水"] = {
88008,
88416,
},
["黑啤窖酒"] = {
88015,
},
["金色罩袍"] = {
88023,
},
["风暴护盾"] = {
88027,
93059,
411742,
438597,
438598,
},
["被偷走的银罐冰酒"] = {
88038,
},
["Attack Me Ping"] = {
88051,
},
["Attack Me Aura"] = {
88052,
},
["巨匠级烹饪"] = {
88054,
},
["风之苏醒"] = {
88057,
88058,
},
["芒塔乌"] = {
88059,
88062,
88069,
88070,
},
["元素充能"] = {
372665,
},
["制作制服"] = {
88068,
},
["狂风鞭笞"] = {
88081,
114089,
},
["召唤拥有的木兰狮鹫"] = {
88083,
},
["投弹"] = {
88094,
102209,
102210,
102211,
133329,
153802,
153805,
155913,
155917,
287277,
},
["带着木喉幼崽"] = {
88095,
},
["Miss Me Aura"] = {
88103,
},
["Miss Me Ping"] = {
88104,
},
["暮光闪电箭"] = {
88106,
},
["Gobbles Initialize"] = {
88107,
},
["Summon Schnottz 00"] = {
88108,
},
["召唤维娃"] = {
88109,
},
["Firebeard's Attack Flight Aura"] = {
88110,
},
["See Invis Q1"] = {
88112,
},
["Creator Summon Gobbles"] = {
88116,
},
["Summon Gobbles"] = {
88117,
},
["对哥培尔发射特许质子加速炮"] = {
88118,
},
["Gobbles Ping"] = {
88119,
},
["Schnottz Ping"] = {
88121,
},
["Forgotten Hill - Force Cast"] = {
88122,
},
["Static Charge Boss Emote"] = {
88125,
},
["Clean-up Ping"] = {
88128,
96450,
96451,
},
["剑刃旋风"] = {
88133,
88136,
90396,
90397,
90960,
90962,
91294,
91295,
198641,
198781,
198782,
209378,
273910,
273911,
273916,
273922,
313160,
313631,
327270,
327296,
327315,
327336,
336995,
336996,
337000,
337005,
337037,
338875,
338953,
338956,
338957,
338958,
339052,
339053,
339054,
343692,
343698,
344549,
344550,
344552,
344553,
344567,
417430,
417511,
417512,
417513,
417514,
417516,
417517,
417540,
1235113,
},
["Teleport to Cutscene"] = {
88139,
},
["绽放瞄准"] = {
88140,
},
["暮光精华"] = {
89284,
},
["Forgotten Hills Summons"] = {
88149,
},
["蜘蛛之咬"] = {
88151,
97370,
154447,
},
["召唤隆克"] = {
88152,
88166,
88212,
88291,
88292,
88450,
96601,
},
["腹部毒液"] = {
88154,
},
["Firebeard's Attack Objective Check"] = {
88156,
},
["Firebeard's Attack Boss Elibility Ping"] = {
88158,
},
["Frost Blossom Visual"] = {
88165,
},
["Searing Gorge Guardian Aura"] = {
88167,
},
["豪雨"] = {
100751,
100756,
100758,
100759,
},
["Faction Override -> Horde"] = {
88172,
},
["Faction Override -> Alliance"] = {
88174,
},
["Teleport from Cutscene"] = {
88179,
89484,
93065,
},
["狮鹫石像"] = {
88180,
},
["银质颈环"] = {
88181,
},
["昏睡毒药"] = {
88184,
},
["被抓获"] = {
88200,
239823,
269824,
273341,
283602,
299731,
300960,
316734,
340104,
356130,
387561,
398902,
405602,
445773,
473831,
1260230,
1260243,
},
["放置掩护"] = {
88205,
},
["Plant Cover Periodic"] = {
88206,
},
["制服"] = {
88210,
310586,
311775,
311848,
330931,
330938,
330948,
},
["Static Flux Reversecast"] = {
88216,
},
["Summon Image of Archduke Calcinder"] = {
88220,
},
["Calcinder Fire Visual"] = {
88221,
},
["Static Flux Boss Emote"] = {
88222,
},
["Wild Mine Cart Ride: Mine Cart Visual"] = {
88223,
},
["Make Yourself Useful - Uniform 01"] = {
88225,
},
["火红烈焰"] = {
88231,
295376,
295377,
295378,
295379,
295380,
299349,
299353,
},
["携带着暮光之眼"] = {
88237,
},
["Ping Slacker"] = {
88240,
},
["Boss Landing Ping"] = {
88245,
},
["Boss Landing Rider Ping"] = {
88246,
},
["惧风即将到来"] = {
88247,
},
["Force Cast Ping Slacker"] = {
88249,
},
["放置炸弹"] = {
135655,
155308,
220137,
220215,
220216,
220217,
231508,
240502,
240697,
251112,
251174,
251175,
342679,
474546,
1214337,
1233414,
},
["古加尔的瞪视"] = {
88252,
},
["大力撞击"] = {
88253,
88287,
},
["夜龙之迅"] = {
88257,
},
["召唤拥有的焰须狮鹫"] = {
88258,
},
["赞达拉巫毒人偶"] = {
88262,
},
["召唤炸弹"] = {
88265,
302488,
},
["丢掷炸弹瞄准"] = {
88268,
},
["Water Bucket Quest Aura"] = {
88269,
},
["Force Player to Ride Oaf"] = {
88278,
},
["Cosmetic - Chains (Base -> Right Hand, Thinner)"] = {
88283,
},
["Cosmetic - Chains (Base -> Left Hand, Thinner)"] = {
88284,
},
["巨怪对准抓取目标"] = {
88289,
},
["酸雨"] = {
134378,
139845,
139847,
139848,
378443,
378463,
474168,
474175,
474184,
474187,
474188,
},
["Cancel Water Bucket Quest Aura"] = {
88293,
},
["Gauntlent Started Event 01"] = {
88294,
},
["摧毁米艾拉的玫瑰"] = {
88297,
},
["摧毁阿普里卡的玩偶"] = {
88298,
},
["摧毁帕尔兰的锤子"] = {
88299,
},
["巨怪碾打"] = {
88300,
},
["Gauntlent Started Event 02"] = {
88302,
},
["召唤术士指引"] = {
88303,
},
["公会宝箱"] = {
88304,
88306,
},
["Cranky Little Dwarfs: Suffocating"] = {
88305,
},
["扭曲之风"] = {
414574,
},
["Arming Visual Yellow"] = {
88315,
},
["Arming Visual Orange"] = {
88316,
},
["Arming Visual Red"] = {
88317,
},
["镜像物品等级"] = {
88318,
},
["Sticky Bomb Armed State"] = {
88319,
},
["持有拾取物"] = {
88320,
117990,
},
["召唤战士指引"] = {
88326,
},
["召唤潜行者指引"] = {
88328,
},
["Sticky Bomb Periodic Trigger"] = {
88329,
},
["强化伏魔袋"] = {
88330,
},
["与伽格尔食人魔变得友好"] = {
88334,
},
["Portal Effect: Tol Barad - Fail - Too Low Level"] = {
88336,
},
["赫利克斯驾驶载具"] = {
88337,
},
["Portal Effect: Tol Barad"] = {
88339,
88341,
},
["召唤法师指引"] = {
88340,
},
["传送：托尔巴拉德"] = {
218595,
},
["拾取"] = {
88343,
259057,
262767,
262820,
267328,
271755,
312244,
312290,
312291,
312292,
312293,
312294,
312295,
312296,
312297,
312298,
312299,
312300,
312301,
312302,
312303,
312304,
312305,
312306,
312307,
312308,
329193,
338268,
342833,
343139,
344794,
346732,
361181,
361728,
361814,
361821,
361827,
363759,
365920,
365938,
365945,
366755,
366775,
390903,
390905,
390906,
390991,
420810,
425085,
439016,
439017,
439757,
443866,
449121,
452956,
452957,
452958,
452959,
452960,
452961,
452962,
454516,
454517,
454518,
459628,
465774,
467471,
467472,
467473,
467474,
467475,
467476,
467477,
467478,
467479,
1218106,
1231621,
1240806,
1241211,
1250844,
1253756,
1261772,
1282123,
1286986,
1290975,
1302186,
},
["传送门：托尔巴拉德"] = {
333312,
},
["召唤牧师指引"] = {
88347,
},
["离线"] = {
88348,
91732,
},
["Ride Face Targetting"] = {
88349,
},
["Helix Ride Face Timer Aura"] = {
88351,
},
["Force Cast Eject Passenger 1"] = {
88353,
},
["Master Ping Ve'vah 01"] = {
88355,
},
["召唤保镖"] = {
88356,
},
["Ping Ve'vah"] = {
88358,
},
["扛运木材"] = {
88361,
},
["Master Ping Ve'vah 02"] = {
88364,
},
["Ping Ve'vah 02"] = {
88365,
},
["邪能屏障"] = {
88366,
157297,
184053,
185249,
202955,
202971,
234222,
235424,
1250238,
1250240,
},
["Duel Aura Check"] = {
88368,
192124,
},
["Hold Thrown"] = {
88373,
236750,
},
["Attack Thrown"] = {
88374,
},
["致命性分析器"] = {
88375,
},
["掩护！"] = {
88379,
},
["Patch: Rifle Unready"] = {
88389,
},
["Patch: Rifle Ready"] = {
88390,
},
["Nonsense Trigger"] = {
88391,
},
["Gob Squad Master Heartbeat"] = {
88401,
},
["地精小队主人召唤"] = {
88409,
},
["See Garona in Bloodgulch"] = {
88413,
},
["See Eye in Bloodgulch"] = {
88414,
},
["See Eye in Black Sunder"] = {
88415,
105968,
},
["制造银环劲能水"] = {
88417,
},
["木桩碾压"] = {
88421,
220955,
},
["蜜蜂！有蜜蜂！"] = {
88425,
},
["Splash Bees"] = {
88426,
},
["召唤奈瑟匹拉流体"] = {
88429,
},
["免疫回应"] = {
88431,
},
["转换"] = {
1312091,
},
["Scrap Master Summon"] = {
88443,
},
["恶魔重生"] = {
193897,
},
["引诱"] = {
115588,
260160,
355131,
355181,
389153,
394239,
},
["隆克的感染之舞"] = {
88451,
88586,
},
["Location Marker (Green)"] = {
88455,
95474,
},
["召唤公会大锅——部落"] = {
88456,
},
["Summon Dancer 1"] = {
88457,
},
["Location Marker (Yellow)"] = {
88458,
},
["Summon Dancer 2"] = {
88459,
},
["Summon Dancer 3"] = {
88460,
},
["召唤上钩的黑色幼龙"] = {
88463,
},
["相位控制"] = {
88465,
},
["小鬼爆炸"] = {
88468,
},
["Quest Giver"] = {
88476,
},
["Cancel Questgiver"] = {
88477,
88574,
},
["We All Scream for Ice Cream... and then Die!: Hook Dead Employee"] = {
88478,
},
["We All Scream for Ice Cream... and then Die!: Tow Hook"] = {
88479,
},
["Down in the Deeps: Speedbarge Diving Helm - Underwater Secondary"] = {
88480,
},
["Twilight's Hammer Wagon, 4 Wheel Covered"] = {
88483,
},
["Twilight's Hammer Wagon, 4 Wheel"] = {
88485,
},
["Twilight's Hammer Wagon, 2 Wheel"] = {
88486,
},
["Summon Ramkahen Traitor 01"] = {
88487,
},
["Summon Ramkahen Traitor 02"] = {
88488,
},
["召唤高阶预言者"] = {
88489,
},
["死神打击"] = {
88490,
91723,
},
["Dragonmaw Straggler Ping"] = {
88494,
},
["收割"] = {
88495,
88497,
88501,
202509,
202511,
275196,
275197,
278063,
328994,
332867,
337392,
337576,
342559,
343187,
345448,
391760,
403730,
434412,
436749,
436759,
1220859,
1223815,
1223830,
1223832,
1223838,
1223839,
1223870,
1226731,
1228053,
1228055,
1245040,
1245042,
1250845,
1250847,
1295749,
1295754,
1311839,
1311840,
1311841,
},
["召唤兄弟会飞行器"] = {
88498,
},
["Dragonmaw Straggler Mercy Ping"] = {
88499,
},
["Holding Lance Test Aura"] = {
88500,
},
["召唤熔炉守卫"] = {
88502,
},
["Knockback (hw)"] = {
88504,
},
["Lost City Intro"] = {
88505,
},
["召唤龙喉武器"] = {
88506,
},
["准备收割"] = {
88508,
},
["恐怖的彩虹"] = {
88509,
89620,
},
["Summon Lost City Intro Betrayal Camera"] = {
88510,
},
["Forcecast Uldum Intro Betrayal Master"] = {
88513,
},
["Hittin' Ya Proc Effect"] = {
88519,
},
["Hittin' Ya Proc Trigger"] = {
88520,
},
["横扫收割"] = {
88521,
},
["安全限制离线"] = {
88522,
},
["Summon Ramkahen Traitor 03"] = {
88523,
},
["Forcecast Summon Lost City Intro Betrayal Camera"] = {
88525,
},
["释放风巢幼龙"] = {
88527,
},
["Twilight Sermon Screen Effect"] = {
88528,
},
["Free the Pridelings: Summon Highperch Prideling"] = {
88532,
},
["雪人跳劈"] = {
88533,
},
["雪人重击"] = {
88535,
125330,
125331,
},
["Heavy Hands"] = {
88537,
},
["Charge"] = {
88540,
150502,
236599,
240180,
},
["召唤骸骨战马"] = {
88542,
},
["骑乘骷髅战马"] = {
88543,
},
["From Whence He Came: Banish Effect"] = {
88545,
},
["征服者之绳"] = {
88548,
},
["From Whence He Came: Summon Banish Visual"] = {
88549,
},
["Red Dragon Strafe Cosmetic Aura"] = {
88550,
},
["Generic Camera Channel - LAB"] = {
88552,
107340,
107341,
},
["Free the Pridelings: Loot FX"] = {
88554,
},
["We All Scream for Ice Cream... and then Die!: Loot FX"] = {
88556,
},
["召唤杜马斯"] = {
88559,
88564,
},
["召唤奥尔库斯"] = {
88560,
88575,
89983,
90000,
90132,
90205,
358793,
358795,
},
["Lost City - Transform Channel"] = {
88561,
},
["召唤强尼·傲森"] = {
88562,
96611,
},
["召唤高级执行官达萨利亚"] = {
88563,
},
["Betrayal Dummy"] = {
88565,
},
["Free the Pridelings: Prideling Diving Helm Visual"] = {
88567,
},
["Trigger to Dumass"] = {
88571,
},
["召唤强尼"] = {
88576,
89296,
},
["Trigger to Orkus"] = {
88577,
},
["Trigger to Johnny"] = {
88581,
},
["哈特拉斯"] = {
88590,
},
["The Twilight Skymaster: Summon Heartrazor 1b"] = {
88591,
},
["The Twilight Skymaster: Summon Heartrazor 2b"] = {
88592,
},
["The Twilight Skymaster: Cower Anim Kit"] = {
88598,
},
["The Twilight Skymaster: Summon Richtofen's Wind Rider"] = {
88601,
},
["The Twilight Skymaster: Richtofen's Hover"] = {
88602,
},
["I am a Firelands Egg"] = {
88604,
},
["斥敌脚踢"] = {
88605,
},
["骑着守卫"] = {
88606,
},
["喷射"] = {
88607,
95002,
98293,
98295,
141415,
231856,
272239,
282071,
306803,
459016,
461107,
},
["Floating Death"] = {
88613,
},
["疫病喷发"] = {
88614,
287732,
},
["Vehicle Camera Channel - Camera 3"] = {
88621,
},
["Vehicle Camera Channel - Camera 4"] = {
88623,
},
["The Twilight Skymaster: Summon Aerie Gunner Wind Rider"] = {
88624,
},
["Fade to Black"] = {
88629,
94044,
94053,
94198,
94642,
95942,
97710,
98819,
98894,
99989,
100039,
100046,
100047,
100139,
102687,
102846,
102852,
104363,
104948,
104982,
105129,
105278,
111015,
114426,
125471,
130411,
154008,
},
["Mirror Image Aura"] = {
88630,
93996,
97283,
97579,
179401,
179402,
179403,
287843,
},
["Baron's Cannon - Safe Fall"] = {
88632,
},
["Summon Baron's Cannon Bunny (Ship to Shore)"] = {
88633,
},
["雕像"] = {
88636,
88637,
88638,
88639,
88640,
88641,
88642,
88643,
88644,
200924,
210319,
211130,
309993,
310594,
},
["Operation: Stir the Cauldron: Plane Boss Whisper"] = {
88645,
},
["Remember the Light - Drop Player from Invis"] = {
88647,
},
["Sit Throne"] = {
88648,
},
["发射火炮"] = {
88651,
88890,
113932,
271766,
286527,
1237749,
1247175,
1288547,
1289771,
},
["Dragonmaw Gate Invis Switch/Credit"] = {
88652,
},
["Summon Turret SCRIPT"] = {
88659,
88892,
},
["卢姆波笨拙的舞姿"] = {
88665,
},
["相位反馈"] = {
88692,
},
["Glorious Harvest Dummy"] = {
88694,
},
["制造爬行者之卵"] = {
88695,
},
["机关枪打击"] = {
88698,
},
["饮用红瓶"] = {
88699,
},
["饮用蓝瓶"] = {
88700,
},
["See Narkrall in Bloodgulch"] = {
88701,
},
["See Zaela in Bloodgulch"] = {
88702,
},
["Master Summon Fighter Planes 00"] = {
88705,
},
["Summon Schnottz Fighter Plane 00"] = {
88706,
},
["Summon Highbank Sniper"] = {
88707,
},
["Summon Highbank Demolitionist"] = {
88708,
},
["Summon Highbank Lieutenant"] = {
88709,
},
["Summon Highbank Medic"] = {
88710,
},
["Summon Highbank Marine"] = {
88711,
},
["Alliance Squad Master Summon"] = {
88712,
},
["迷草装"] = {
88715,
},
["草药变形特殊效果"] = {
88717,
},
["Slime State"] = {
88729,
},
["Patch Action Record Switch"] = {
88730,
},
["嗜血成性"] = {
88736,
88737,
104753,
104754,
220533,
266107,
266108,
266124,
1295741,
1295743,
},
["释放囚犯：召唤暮光狱卒"] = {
88738,
},
["野性蘑菇"] = {
324846,
},
["迷雾"] = {
88755,
88768,
88783,
106100,
126429,
126430,
137086,
165644,
179354,
312242,
},
["Cosmetic - Twilight Fire Channel"] = {
88757,
},
["See Torth Attack Bloodgulch"] = {
88758,
},
["Cancel Creeper Ride Aura"] = {
88759,
},
["I Shot Web"] = {
88760,
},
["饥饿的矿洞潜伏者"] = {
88762,
},
["采集到的标本"] = {
88769,
},
["Winna Slime Room State"] = {
88770,
},
["暮光献祭"] = {
95390,
},
["Winna's Slime Drips"] = {
88774,
},
["传送到旋云之巅"] = {
88775,
88776,
},
["Lieutenant: Rifle Ready"] = {
88777,
},
["Lieutenant: Rifle Unready"] = {
88778,
},
["恶魔之链"] = {
201237,
201242,
201266,
226150,
226174,
226183,
226198,
226200,
236687,
},
["被锁链捆住"] = {
88791,
88795,
265458,
285764,
},
["被俘获的希尔斯布莱德人类"] = {
88793,
88799,
88800,
88801,
88802,
88803,
88804,
88805,
88807,
},
["See Zaela in Gullet"] = {
88798,
},
["Behind You!: Bulwark Disguise 03"] = {
88806,
},
["Grim Batol Completion Credit"] = {
88808,
},
["CSA Area Trigger Dummy Timer Aura"] = {
88811,
92571,
100340,
151266,
},
["Trigger Action"] = {
88815,
88816,
},
["音量"] = {
88824,
89683,
},
["音量提高"] = {
88827,
},
["Summon Vermillion Skyscreamer Vehicle"] = {
88829,
},
["Vermillion Skyscreamer Flight Aura"] = {
88830,
},
["召唤雾气"] = {
229999,
279731,
},
["Cancel Vermillion Skyscreamer Flight Aura"] = {
88832,
},
["Summon Vapor Targeting"] = {
88833,
},
["音量降低"] = {
88834,
},
["Wind Bosses All Dead"] = {
88835,
},
["直取要害"] = {
88836,
104750,
212670,
441845,
459550,
1248172,
1249933,
},
["The Elder Crone: Invisibility & Anim Kit"] = {
88837,
},
["Go For the Throat Targeting"] = {
88838,
104751,
},
["风暴充能"] = {
88845,
391989,
394572,
394581,
439476,
},
["See Quest Invis 23"] = {
88847,
89952,
92835,
95525,
107033,
129242,
},
["Blitzkrieg Initialize"] = {
88851,
},
["系统当机"] = {
88853,
},
["闪电噪声"] = {
88856,
},
["The Elder Crone: Controller Disabled"] = {
88857,
},
["穿刺钳"] = {
88859,
336315,
},
["能量重新连接"] = {
88861,
},
["无情风暴"] = {
88866,
89104,
201643,
201652,
201848,
398536,
470490,
470491,
},
["麻沸散"] = {
88867,
},
["巨匠级钓鱼"] = {
88869,
},
["召唤攻城坦克"] = {
88870,
277910,
279618,
303496,
},
["召唤攻城坦克炮台"] = {
88871,
},
["争执"] = {
88872,
},
["曲奇的帽子"] = {
88873,
},
["召唤攻城坦克驾驶员"] = {
88874,
},
["无情风暴引导"] = {
88875,
},
["To the Withering: Invisibility, See Invisibility & Storm Cloud"] = {
88877,
},
["The Elder Crone: Chain - Left"] = {
88880,
},
["The Elder Crone: Chain - Right"] = {
88881,
},
["黑暗契约"] = {
108416,
200816,
441741,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR)"] = {
88885,
256487,
416113,
},
["Send General Trigger to Tapper"] = {
88889,
},
["致密烬丝绷带"] = {
88893,
},
["Coastal Delicacies Credit"] = {
88894,
},
["Unbound: Bound Fury Fire Beam"] = {
88895,
},
["吞噬鱼人"] = {
88898,
},
["Storm Distance Check"] = {
88899,
88903,
},
["Reverse Cast Ride Seat 1 (MASTER)"] = {
88905,
},
["Cosmetic - Stand Variation 0"] = {
88906,
},
["希里克神像"] = {
88907,
},
["蜥蜴脚足咒符"] = {
88908,
},
["木制口哨"] = {
88909,
},
["安威玛尔纹饰带扣"] = {
88910,
},
["简易的暮光伪装"] = {
88911,
},
["通往野性之心哨站的传送门"] = {
88912,
},
["召唤至野性之心哨站的传送门"] = {
88913,
},
["Passthrough for Kill Credit"] = {
88918,
},
["Cosmetic - Frosty Circle"] = {
88919,
},
["Cosmetic - Frosty Circle Fire"] = {
88920,
},
["Cosmetic - Frosty Circle Nature"] = {
88921,
},
["Cosmetic - Frosty Circle Sand"] = {
88922,
},
["Cosmetic - Twilight's Hammer Portal (Vertical)"] = {
88923,
},
["Cosmetic - Twilight's Hammer Portal (Horizontal)"] = {
88924,
},
["Unbound: Bound Vortex Air Beam"] = {
88925,
},
["黑色三叶虫"] = {
88929,
},
["美丽的蕨类化石"] = {
88930,
},
["Crude Twilight Disguise 2"] = {
88931,
},
["Riding Chain"] = {
88947,
},
["Meteor Slash Visual"] = {
88949,
217951,
},
["Meteor Slash Visual Effect"] = {
88950,
217950,
},
["The Doomstone: Animus Enlarge"] = {
88953,
},
["黑暗噬体"] = {
308061,
},
["See Quest Invis 10 (Gnomer)"] = {
88957,
},
["See Quest Invis 11 (Gnomer)"] = {
88958,
},
["尼斐塞特方尖塔"] = {
88960,
88966,
},
["伊利丹——变形"] = {
88967,
},
["邪火风暴"] = {
88972,
88973,
88977,
88987,
88996,
103888,
103889,
103894,
103895,
103896,
176574,
182050,
182053,
},
["The Doomstone: Doomstone Visual"] = {
88978,
},
["Carrying Light of Souls Aura"] = {
88980,
},
["Light of Souls Target Spell"] = {
88982,
},
["净化光芒"] = {
103565,
103578,
336559,
336561,
},
["召唤布努"] = {
88984,
},
["召唤装载室说明"] = {
88988,
},
["Set Quest Invis 12"] = {
88989,
},
["Cosmetic - Blacksmith Smoke (World - scale x0.10)"] = {
88997,
},
["物品等级：359"] = {
88998,
},
["法老的印记"] = {
89005,
},
["Summon Obsidian Whelp"] = {
89006,
},
["上层精灵的小盒"] = {
89009,
},
["象牙嵌镶梳"] = {
89012,
},
["不体面的丝质长袍"] = {
89014,
},
["召唤拉穆卡恒战士"] = {
89016,
89017,
},
["召唤法奥瑞斯国王"] = {
89018,
},
["AI Clear Target"] = {
89020,
161356,
202588,
202599,
208743,
208744,
294330,
},
["Mod Speed 5%"] = {
89025,
},
["Mod Speed 8%"] = {
89026,
},
["Mod Speed 10%"] = {
89027,
},
["Mod Speed 13%"] = {
89028,
},
["Mod Speed 15%"] = {
89029,
},
["Mod Speed 18%"] = {
89030,
},
["Mod Speed 20%"] = {
89031,
},
["Obsidian Whelp Spawn"] = {
89033,
},
["群体复制物品等级"] = {
89034,
},
["托尔巴拉德——大洞传送"] = {
89035,
},
["Forcecast Despawn Same Creator"] = {
89036,
},
["托尔巴拉德——恶魔监狱传送"] = {
89037,
},
["托尔巴拉德到咒怨地牢传送"] = {
89038,
},
["Growing Flower, Redish 1"] = {
89041,
},
["Growing Flower, Redish 2"] = {
89042,
},
["Growing Flower, Green 1"] = {
89043,
},
["Growing Flower, Green 2"] = {
89044,
},
["Growing Flower, Blurple 1"] = {
89045,
},
["Growing Flower, Blurple 2"] = {
89046,
},
["Flower Scaling"] = {
89047,
},
["召唤公会大锅——联盟"] = {
89051,
},
["Summon Lost City Intro MANTAUR Camera"] = {
89074,
},
["Summon Mantaur 01"] = {
89075,
},
["Summon Mantaur 02"] = {
89076,
},
["Forcecast Uldum Intro MANTAUR Master"] = {
89080,
},
["Lost City Intro MANTAUR Master"] = {
89081,
},
["MANTAUR Custom Ride"] = {
89082,
},
["火山"] = {
176144,
192520,
192622,
248598,
248601,
251935,
},
["铁铲"] = {
277868,
316688,
316712,
},
["Fade to Black - LAB"] = {
89092,
89120,
89404,
91966,
228590,
},
["Despawn Same Creator with Fade to Black"] = {
89093,
89414,
},
["Summon Mantaur Camera Target 02"] = {
89094,
},
["正确的抉择"] = {
89095,
89197,
},
["闪烁的光环"] = {
89097,
},
["Seedling Anim Replacement"] = {
89098,
},
["Vehicle Exit Safe Fall"] = {
89099,
122154,
132011,
},
["Assassination Event Initialize"] = {
89100,
},
["Summon Adarrah - Mantaur Event"] = {
89101,
},
["Summon Mantaur Smoke"] = {
89106,
},
["Summon Explosion Bunny 01"] = {
89108,
94156,
},
["Summon Explosion Bunny 02"] = {
89109,
94172,
},
["Summon Explosion Bunny 03"] = {
89110,
94173,
},
["Summon Explosion Bunny 04"] = {
89111,
94175,
},
["无情风暴守卫"] = {
89112,
},
["Summon Explosion Bunny 05"] = {
89113,
94176,
},
["Summon Explosion Bunny 06"] = {
89114,
94177,
},
["刺杀爆炸"] = {
89115,
},
["传送至拉穆卡恒"] = {
89116,
},
["Forcecast Fade to Black Passenger 1"] = {
89117,
},
["Item Level Cheat"] = {
89118,
},
["Assassination Kill Credit and Knockback"] = {
89119,
},
["在线"] = {
89121,
89198,
},
["Micro Mechachicken: Grow"] = {
89125,
},
["返回基地"] = {
89128,
89134,
288238,
},
["中级考古学"] = {
89129,
},
["太阳火焰"] = {
89131,
90919,
1258218,
1258219,
},
["Lightning Beam Bunny: Lightning Beam"] = {
89138,
},
["Lightning Impact Bunny: Lightning Impact"] = {
89139,
},
["恶魔重生：冷却"] = {
89140,
},
["Player Eject Self"] = {
89141,
},
["思绪混乱"] = {
89142,
},
["Generic Camera Channel"] = {
89143,
},
["Summon Sludge Fields Camera"] = {
89144,
},
["传送至药渣农场实验室"] = {
89148,
},
["Sludge Field Camera"] = {
89149,
},
["Fiery Aura"] = {
89150,
103159,
},
["罪行者眼罩"] = {
89152,
},
["No One Here Gets Out Alive Credit"] = {
89154,
},
["能量之盾"] = {
89159,
},
["Nomarch Conversation Credit"] = {
89162,
},
["Sun Priest Conversation Credit"] = {
89163,
},
["The Slave Pits: Summon Footbomb Uniform"] = {
89164,
},
["Asaq Conversation Credit"] = {
89165,
},
["Summon Vermillion Skyscreamer 1"] = {
89166,
},
["Summon Vermillion Skyscreamer 2"] = {
89167,
},
["Summon Vermillion Skyscreamer 3"] = {
89168,
},
["Summon Vermillion Skyscreamer 4"] = {
89169,
},
["Summon Vermillion Skyscreamer 5"] = {
89170,
},
["Summon Vermillion Skyscreamer 6"] = {
89171,
},
["Summon Vermillion Skyscreamer 7"] = {
89172,
},
["Summon Vermillion Skyscreamer 8"] = {
89173,
},
["足球炸弹制服"] = {
89174,
},
["Red Flight Master Summon"] = {
89175,
},
["Cosmetic - Channel Cast Omni (Anim Kit)"] = {
89176,
122011,
},
["Missed Me Initialize"] = {
89177,
},
["Summon Commander Schnottz"] = {
89178,
},
["Update Zone Auras DEMON CREATOR"] = {
89180,
},
["收集"] = {
89185,
155095,
160470,
182302,
262501,
262504,
313052,
347785,
347787,
368334,
388727,
408789,
411452,
416681,
431489,
431680,
432526,
432527,
432528,
433978,
434065,
434534,
434643,
434644,
437470,
437639,
437682,
437683,
448404,
449771,
451190,
452228,
452312,
452315,
452698,
453234,
453260,
454453,
456758,
456927,
457319,
457914,
457919,
458911,
458983,
458989,
459247,
461493,
462691,
464304,
464709,
465893,
470131,
474250,
474270,
474508,
474518,
474558,
1213605,
1213606,
1213999,
1216847,
1216849,
1216850,
1217112,
1217117,
1217781,
1219563,
1221103,
1224360,
1224362,
1226259,
1226375,
1226430,
1226433,
1226434,
1226435,
1226438,
1226481,
1226490,
1226495,
1231449,
1231508,
1233199,
1239068,
1239073,
1242423,
1243407,
1243414,
1243436,
1243440,
1243468,
1243469,
1243565,
1243810,
1243812,
1243913,
1243992,
1244003,
1244027,
1244041,
1244047,
1244052,
1244060,
1244063,
1244072,
1244086,
1245660,
1245766,
1245781,
1245785,
1245973,
1245977,
1246000,
1246007,
1246012,
1246014,
1246043,
1246045,
1246046,
1246049,
1246050,
1246051,
1246052,
1246054,
1246055,
1246454,
1246641,
1246710,
1246719,
1248480,
1248482,
1248484,
1248485,
1248486,
1250115,
1250116,
1250117,
1250118,
1250124,
1250180,
1256061,
1257321,
1258229,
1258748,
1258766,
1258846,
1258936,
1259065,
1259092,
1259445,
1260761,
1275597,
1275599,
1275624,
1275627,
1275661,
1276333,
1277248,
1283568,
1283683,
1283698,
1286607,
1314198,
1317829,
1318729,
},
["击溃"] = {
89189,
89190,
89271,
89272,
138413,
138414,
220986,
220987,
},
["Up in Flames"] = {
89191,
},
["Summon Nespirah Seahorse"] = {
89192,
},
["Voice of Nespirah State"] = {
89194,
},
["Summon Tamed Sea Horse"] = {
89195,
91114,
91172,
91200,
},
["Anim Kit Dead"] = {
89196,
},
["Isorath Blackout"] = {
89203,
},
["Falling Into Iso'rath"] = {
89204,
},
["Isorath Nightmare Phase"] = {
89206,
},
["Isorath Nightmare Phase Timer"] = {
89207,
},
["Up in Ooze"] = {
89209,
},
["Isorath Awakened Phase"] = {
89213,
},
["Runestones of Binding: Compelled Elemental Transform 2"] = {
89214,
},
["Summon Writer"] = {
89218,
},
["Summon Artist"] = {
89219,
},
["召唤名媛"] = {
89220,
},
["召唤商人"] = {
89221,
294512,
},
["召唤绅士"] = {
89222,
},
["Summon Starlet"] = {
89223,
},
["Polymorph Poof"] = {
89224,
},
["The Great Escape Initialize"] = {
89225,
},
["All that Rises: Hallazeal's Anim Kit"] = {
89227,
},
["召唤焰生毁灭者"] = {
89242,
},
["Ripsnarl's Fog Aura"] = {
89247,
},
["曲奇的大锅"] = {
89250,
},
["Cookie's Cauldron Spawn Visual"] = {
89251,
},
["黑石兽人装束"] = {
89253,
89254,
},
["火腹食人魔装束"] = {
89255,
89256,
},
["地精雇佣兵装束"] = {
89257,
89258,
},
["燃棘巨魔装束"] = {
89259,
89260,
},
["丢掷食物"] = {
89263,
89264,
89266,
89269,
89736,
89737,
89738,
89739,
90555,
90556,
90557,
90559,
90560,
90566,
90567,
90568,
90569,
90570,
90571,
90572,
90573,
90574,
90575,
90576,
90577,
90578,
90579,
90580,
90587,
90588,
90589,
90590,
90591,
90592,
90593,
90594,
90595,
90596,
90597,
90598,
90599,
90600,
90601,
90602,
90603,
90604,
90605,
90606,
90680,
90682,
90683,
90684,
121725,
121726,
121727,
121728,
121729,
348575,
386061,
420253,
420274,
},
["饱餐"] = {
99359,
176850,
335367,
457359,
457388,
1217381,
1220890,
1235079,
1310096,
},
["Throw Food Targeting - Corn"] = {
89268,
},
["Mod Aura Vision - Quest Zone-Specific 01"] = {
89270,
91982,
91983,
94011,
157882,
163468,
172457,
245482,
290971,
},
["Winna's Slime State"] = {
89273,
},
["征募"] = {
89278,
},
["Sitting"] = {
89279,
},
["追踪猎物"] = {
89281,
412021,
412022,
415954,
1282382,
},
["呕吐黏液"] = {
89282,
},
["Summon Purged Slime"] = {
89287,
},
["药渣农场召唤控制"] = {
89292,
},
["林度恩/强尼广播"] = {
89293,
},
["召唤林度恩"] = {
89295,
},
["萨赫特"] = {
89298,
},
["Hyena Ping Salhet"] = {
89300,
},
["Hyena Kill Credit"] = {
89301,
},
["Generic Quest Invisibility 27"] = {
89302,
},
["Generic Quest Invisibility 28"] = {
89303,
},
["Generic Quest Invisibility 29"] = {
89304,
},
["Quest Invisibility Detection 27"] = {
89305,
100616,
},
["Quest Invisibility Detection 28"] = {
89306,
100615,
},
["Quest Invisibility Detection 29"] = {
89307,
89981,
},
["See Invis Auras"] = {
89308,
},
["Cancel See Invis 27"] = {
89309,
},
["Cancel See Invis 28"] = {
89310,
},
["Cancel See Invis 29"] = {
89311,
},
["萨赫特周期伤害光环"] = {
89312,
},
["Strip See Invis Auras"] = {
89313,
},
["Camera to Beam Beam"] = {
89316,
},
["囚禁！"] = {
89318,
404192,
},
["Quest Invisibility 22"] = {
89319,
},
["Invisibility Detection Quest 22 TEMP"] = {
89320,
},
["召唤尼斐塞特狱卒"] = {
89325,
},
["埃达尔拉的爆发"] = {
89326,
},
["Summon Adarrah - Breakout"] = {
89327,
},
["Adarrah's Breakout Cage Master"] = {
89328,
},
["Uldum Activate Adarrah Cage"] = {
89329,
},
["Uldum - Forcecast - Activate Adarrah Cage"] = {
89330,
},
["藤蔓缠绕"] = {
89332,
89333,
89334,
1221105,
1221154,
1221156,
},
["Felwood 4.x - RVM Test Camera"] = {
89336,
},
["Tyrande Event Camera"] = {
89337,
},
["召唤保护者幼苗"] = {
89338,
},
["那是谁？"] = {
89339,
},
["优质磨砺"] = {
89352,
},
["战斗准备"] = {
89353,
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
["奥术增幅器"] = {
140024,
140034,
140055,
140057,
140058,
},
["完美调谐"] = {
89355,
},
["召唤保护者幼树"] = {
89356,
89558,
},
["Summon Fluorishing Protector"] = {
89357,
},
["Strip See Harrison"] = {
89359,
},
["Summon Harrison"] = {
89360,
90384,
90727,
},
["训练"] = {
89361,
258859,
},
["Irontree Woods Guardian Aura"] = {
89362,
},
["Only Swimming/Surface Swimming/Ground Mounts"] = {
89363,
},
["强尼和烁影"] = {
89364,
89365,
},
["智力卷轴 IX"] = {
89368,
},
["力量卷轴 IX"] = {
89369,
},
["敏捷卷轴 IX"] = {
89370,
},
["全能卷轴 IX"] = {
89371,
},
["耐力卷轴 IX"] = {
89372,
},
["保护卷轴 IX"] = {
89373,
},
["Summon Adarrah CAGE - Breakout"] = {
89382,
},
["Trigger Chiseled Golem"] = {
89383,
},
["Summon Wasp Glob Bunny"] = {
89387,
},
["释放小精灵"] = {
89399,
89782,
280297,
},
["Lost City Intro Betrayal"] = {
89400,
},
["Forcecast Fade to Black Passenger 2"] = {
89405,
},
["传送至暮光高地"] = {
89412,
294068,
300131,
302182,
},
["Create War Reaver Parts AB"] = {
89413,
},
["Create War Reaver Parts AC"] = {
89416,
},
["Create War Reaver Parts AD"] = {
89417,
},
["Create War Reaver Parts BC"] = {
89418,
},
["Exit Tailgun"] = {
89419,
},
["Send General Trigger 5 => Lydon"] = {
89422,
89423,
},
["暴露"] = {
176145,
282050,
282055,
282056,
282057,
282058,
282059,
282060,
282062,
282063,
282085,
331989,
430199,
432965,
435401,
438845,
},
["Send General Trigger 1 => Lydon/Johnny"] = {
89426,
89427,
},
["Relentless Storm Initial Vehicle Visual"] = {
89428,
},
["看打！"] = {
89445,
},
["Pygmy Knockback"] = {
89432,
89433,
89434,
},
["SI:7 Drop: Target Visual"] = {
89436,
},
["Kor'kron Drop: Target Visual"] = {
89437,
},
["Iso'rath Death Prevention Aura"] = {
89444,
},
["杀！"] = {
89450,
175011,
},
["Iso'rath Fake Death Aura"] = {
89458,
},
["Summon Boot Spiders - 50% Hit"] = {
89465,
},
["Summon Boot Spiders"] = {
89466,
},
["Iso'rath Fake Death Aura 2"] = {
89470,
},
["Maelstrom Nightmare Teleport"] = {
89471,
},
["洛斯贝格海鸥"] = {
90270,
},
["Thrall Post Death Ping"] = {
89473,
},
["Cosmetic - Freeze at Stand 0.0 sec Anim Kit"] = {
89476,
1284961,
},
["公会战旗"] = {
89481,
90216,
90708,
},
["召唤公会战旗"] = {
89482,
},
["See Eye in Thundermar"] = {
89486,
},
["Iso'rath Fake Death Aura 3"] = {
89487,
},
["重力井"] = {
175931,
175932,
186085,
246334,
246335,
246336,
246338,
246339,
395771,
396052,
396460,
396478,
1285594,
1285595,
},
["大地毁灭冲击"] = {
89497,
},
["萨赫特的冲锋"] = {
89516,
},
["Catch Fall"] = {
89517,
89522,
89524,
89525,
89526,
214109,
214110,
255634,
255635,
255636,
255637,
391049,
},
["地精迷你改装车"] = {
89520,
},
["Invisibility Detection Quest 5"] = {
89521,
89531,
89559,
91416,
},
["Relentless Storm Initial Vehicle Ride"] = {
89527,
89661,
90654,
90655,
90656,
90657,
},
["Relentless Storm Initial Vehicle Ride Trigger"] = {
89528,
},
["海洋飓风"] = {
89529,
},
["召唤萨赫特的狮子"] = {
89532,
},
["Summon Salhet Lion Camera"] = {
89533,
},
["驯狮人萨赫特"] = {
89534,
},
["Forcecast Salhet Lion Master"] = {
89535,
},
["召唤巴赫隆"] = {
89537,
},
["Ella Ping 000, Master"] = {
89540,
},
["Ella Ping 000"] = {
89541,
},
["熔融屏障"] = {
89542,
},
["肥沃的土壤"] = {
89545,
135323,
},
["葡萄酒"] = {
89546,
},
["Seedling Grows to Sapling"] = {
89552,
},
["暗影长矛"] = {
89555,
},
["闪电云层"] = {
89564,
89565,
89567,
89569,
89575,
89577,
89583,
89584,
89592,
89628,
95783,
},
["跃起抓脸"] = {
89566,
},
["受过训诫"] = {
89568,
},
["充能射击"] = {
89571,
89574,
262522,
262593,
289820,
289843,
289844,
},
["Battle Camera Custom Ride"] = {
89573,
},
["Summon Hyenas Left"] = {
89578,
},
["Forcecast Summon Hyenas Left"] = {
89579,
},
["Summon Salhet's Lion Controller"] = {
89585,
},
["沐浴在光明中"] = {
89590,
},
["抓扯"] = {
89593,
},
["Unmask Effect"] = {
89594,
},
["摘掉面罩"] = {
89596,
},
["凶猛咆哮"] = {
89599,
89600,
150759,
204990,
223503,
286810,
290605,
471287,
473533,
},
["制造帐篷"] = {
89602,
},
["Maelstrom Nightmare Credit"] = {
89606,
},
["Summon Thrall"] = {
89607,
},
["Bloodsnarl Scavenger Credit"] = {
89608,
},
["Forcecast Bloodsnarl Scavenger Credit"] = {
89609,
},
["Summon Aggra"] = {
89610,
},
["Summon Muln"] = {
89611,
},
["Summon Nobundo"] = {
89612,
},
["Summon Deathwing"] = {
89613,
},
["大漩涡噩梦主召唤"] = {
89614,
},
["Maelstrom Nightmare Despawn"] = {
89615,
},
["Summon Hyenas Right"] = {
89616,
},
["The Rattle of Bones: Rattle of Bones Visual Aura"] = {
89617,
},
["Forcecast Summon Hyenas Right"] = {
89618,
},
["召唤彩虹"] = {
132615,
258635,
},
["Summon Hyenas Left - SINGLE"] = {
89623,
},
["Forcecast Summon Hyenas Left - SINGLE"] = {
89624,
},
["Summon Hyenas Right - SINGLE"] = {
89625,
},
["Forcecast Summon Hyenas Right - SINGLE"] = {
89626,
},
["水之召唤"] = {
89629,
},
["王牌炸药"] = {
95707,
},
["着火"] = {
89640,
111995,
141369,
141388,
177625,
192355,
192357,
213334,
223692,
250227,
261604,
273686,
279506,
283112,
283862,
288801,
290125,
293784,
},
["Periodic Flame Aura"] = {
89643,
},
["Muln Teleport"] = {
89647,
},
["Aggra Teleport"] = {
89649,
},
["努波顿传送"] = {
89650,
},
["Deathwing Teleport"] = {
89651,
},
["食人魔激励"] = {
89652,
92747,
},
["Maelstrom Death Prevention Aura"] = {
89655,
},
["Maelstrom Fake Death Aura"] = {
89656,
},
["Maelstrom Fake Death Aura 2"] = {
89657,
},
["Maelstrom Fake Death Aura 3"] = {
89658,
},
["Iso'rath Awakening Teleport"] = {
89659,
},
["Yevaa Post Death Ping"] = {
89660,
},
["Fel Portal"] = {
89664,
},
["Forcecast Summon Salhet Lion Camera"] = {
89665,
},
["犰狳幼崽"] = {
96453,
},
["Burning Steppes Guardian Aura (A)"] = {
89672,
},
["Generic Quest Invisibility Detection 1 to Demon Creator"] = {
89673,
},
["Summon Personal Guardian (Keeshan 01)"] = {
89674,
},
["Summon Blood of Iso'rath"] = {
89675,
89676,
89677,
89678,
},
["Summon Blood of Iso'rath Aura 1"] = {
89679,
},
["Summon Blood of Iso'rath Aura 2"] = {
89680,
},
["Summon Blood of Iso'rath Aura 3"] = {
89681,
},
["Summon Blood of Iso'rath Aura 4"] = {
89682,
},
["Twilight Shift"] = {
89684,
},
["Summon Blood of Iso'rath Timer Aura 2"] = {
89686,
},
["Summon Blood of Iso'rath Timer Aura 3"] = {
89687,
},
["Summon Blood of Iso'rath Timer Aura 4"] = {
89688,
},
["奥丹姆精英雇佣兵装备"] = {
89695,
},
["镶角披风"] = {
89696,
},
["风之隧道"] = {
89698,
173915,
267878,
267885,
267945,
275919,
281715,
286394,
373023,
373074,
373124,
},
["红目玉角蝰"] = {
89701,
},
["Anti-Magic Zone (Cosmetic, Green, Giant)"] = {
89703,
},
["点燃的蜡烛"] = {
363426,
},
["狼人伏击"] = {
89707,
89708,
201478,
201479,
201480,
201481,
201482,
201483,
201484,
},
["萨赫特失误光环"] = {
89709,
},
["羽饰黄金耳环"] = {
89711,
},
["跃起抓扯"] = {
89712,
},
["别无他法"] = {
89713,
},
["Hose Pulse"] = {
89715,
},
["Firehose"] = {
89716,
},
["火拳的宝石杯"] = {
89717,
},
["高级考古学"] = {
89723,
},
["专家级考古学"] = {
89724,
},
["大师级考古学"] = {
89725,
},
["宗师级考古学"] = {
89726,
},
["巨匠级考古学"] = {
89727,
},
["Throw Food Targeting - Rotten Corn"] = {
89740,
},
["巫术"] = {
89744,
288018,
},
["神秘主义"] = {
89745,
},
["魔刃风暴"] = {
89751,
89753,
},
["Iso'roth Maw Credit"] = {
89754,
},
["传送至克斯特拉斯废墟"] = {
89755,
},
["Forcecast Iso'rath Fall Aura"] = {
89761,
},
["Summon Battle Camera Melee Move Bunny"] = {
89763,
},
["巨斧投掷"] = {
89766,
119914,
193824,
220857,
275709,
285679,
325818,
325820,
326220,
326222,
347008,
},
["玩家载具"] = {
89770,
},
["召唤小火"] = {
89779,
},
["Summon Flourishing Protector"] = {
89780,
},
["粘稠的怒火"] = {
89783,
89784,
89785,
},
["火炮轰击"] = {
160298,
160299,
162075,
162077,
164399,
188736,
217107,
217145,
246305,
252513,
252536,
253531,
253534,
278039,
278040,
},
["托尔巴拉德大捷"] = {
89789,
89791,
94665,
94763,
99337,
99338,
},
["I'm an Oil Balloon"] = {
89790,
},
["托尔巴拉德战败"] = {
89793,
},
["守卫托尔巴拉德"] = {
89794,
},
["托尔巴拉德塔遭重创"] = {
89795,
},
["托尔巴拉德塔被摧毁"] = {
89796,
},
["大冒险家奖励"] = {
89798,
},
["Summon Battle Camera Ranged Move Bunny"] = {
89799,
},
["Thrall Quest Ready Ping"] = {
89800,
},
["Thrall Quest Ready Aura"] = {
89801,
},
["Summon Battle Camera Ranged Target Bunny"] = {
89802,
},
["火矢"] = {
89803,
92715,
92721,
},
["爆破箭矢"] = {
89805,
89816,
},
["Ping Ramkahen Archers - Shoot"] = {
89806,
},
["I'm an Oil Gusher!"] = {
89807,
},
["Cancel Thrall Quest Ready Aura"] = {
89810,
},
["深度潜行"] = {
89812,
},
["罗莫的死亡之握效果"] = {
89819,
},
["罗莫的死亡之握跳跃冲锋"] = {
89820,
},
["Summon Earthen Ring Gryphon Exit"] = {
89823,
},
["赫尔库拉之怒"] = {
89824,
},
["制造铁木油罐"] = {
89825,
},
["Romo's Vaporizing Explosion"] = {
89826,
},
["Forcecast Iso'rath Exit"] = {
89827,
},
["加满油"] = {
89829,
},
["抽打吓呆的工人"] = {
89830,
},
["Flame Geyser"] = {
89833,
},
["Cosmetic - Flame Patch 1.0 (WhileDead)"] = {
89834,
},
["巴拉丁典狱官奖章"] = {
200707,
},
["地狱咆哮近卫军奖章"] = {
200710,
},
["能量吸取"] = {
89840,
117707,
134843,
309607,
317740,
1214022,
1215376,
1215382,
1215541,
},
["饮料托盘"] = {
89842,
90909,
278657,
279180,
},
["Teleport To Center (North)"] = {
89843,
},
["Teleport To Center (West)"] = {
89844,
},
["Summon Personal Guardian (Keeshan 02)"] = {
89868,
},
["Summon Personal Guardian (Keeshan 03)"] = {
89869,
},
["Summon Personal Guardian (Troteman)"] = {
89871,
},
["诡异的燃棘神像"] = {
89890,
},
["赤红宝石"] = {
89891,
},
["埃雷萨拉斯硬币"] = {
89893,
},
["破损的战刃"] = {
89894,
},
["扭曲的鹦鹉螺壳"] = {
89895,
},
["绿龙之环"] = {
89896,
},
["周期性能量吸取"] = {
89897,
},
["正义审判"] = {
89899,
},
["古罗维塔隐藏"] = {
89903,
},
["毒蛇打击"] = {
89904,
468701,
1282710,
},
["勇者审判"] = {
198798,
},
["Elemental Gate State"] = {
89907,
},
["地精鸡尾酒"] = {
89908,
},
["Item - Priest T11 Healer 2P Bonus"] = {
89910,
},
["Item - Priest T11 Healer 4P Bonus"] = {
89911,
},
["Item - Priest T11 Shadow 2P Bonus"] = {
89915,
},
["AODR: Summon Xi'lun"] = {
89916,
},
["Nature Zone State"] = {
89917,
98676,
},
["猛砸地面"] = {
89918,
},
["AODR: Summon Neeralak"] = {
89919,
},
["AODR: Summon Thorg'izog"] = {
89921,
},
["Item - Priest T11 Shadow 4P Bonus"] = {
89922,
},
["Item - Hunter T11 2P Bonus"] = {
89923,
},
["Munch"] = {
89924,
},
["Item - Hunter T11 4P Bonus"] = {
89925,
96411,
},
["翻滚岩灵"] = {
89929,
},
["呼啸风灵"] = {
89930,
},
["涡流水灵"] = {
89931,
},
["裂痕"] = {
89932,
89933,
89936,
90078,
96619,
96620,
96621,
141418,
141419,
141420,
185855,
186594,
186890,
205437,
220874,
247012,
288265,
381575,
414506,
459560,
1216467,
},
["Item - Warlock T11 2P Bonus"] = {
89934,
},
["Item - Warlock T11 4P Bonus"] = {
89935,
},
["灭世者结界"] = {
89942,
90055,
101309,
},
["Summon Colin to Summit"] = {
89943,
},
["AODR: Summon Camera/Phase"] = {
89947,
},
["Generic Quest Invisibility 23"] = {
89954,
},
["Whisperwind Lasher Trigger Spell"] = {
89960,
},
["Force Update Auras"] = {
89963,
},
["清除雕文"] = {
89964,
90647,
111621,
},
["Two Tents Completion"] = {
89965,
},
["Arms Behind Back"] = {
89967,
},
["Orkus Camera"] = {
89970,
},
["Summon Orkus Camera"] = {
89971,
},
["Summon Sullah"] = {
89973,
},
["召唤烽焰"] = {
89975,
},
["Forcecast Summon Baleflame"] = {
89976,
},
["AODR: Summon Hellmondath"] = {
89977,
},
["GRANT TRACKING QUEST CREDIT"] = {
89979,
},
["See Two Tents"] = {
89980,
},
["召唤卡莎"] = {
89985,
90002,
90123,
90278,
},
["召唤巴琳达"] = {
89986,
90003,
90211,
},
["Cancel Cinematic"] = {
89987,
90061,
90128,
90711,
94625,
94681,
},
["Ogre - Owie Tummy Cosmetic"] = {
90043,
},
["不屈"] = {
324725,
324734,
457529,
},
["变节之力"] = {
90047,
91009,
},
["Dragon Fall"] = {
90049,
},
["Fire Torpedo Trigger"] = {
90050,
},
["这是南海镇"] = {
90057,
},
["无"] = {
90065,
237140,
240978,
240983,
240984,
240990,
424987,
},
["Quest Invisibility 29"] = {
90066,
},
["AODR: Summon Obsidian-Cloaked Dragon"] = {
90069,
},
["Move Alliance Occupants Blackout"] = {
90070,
},
["黑曜石蔽体龙"] = {
90071,
},
["Ozumat Cavern Attack"] = {
90072,
},
["Red Exclamation"] = {
90080,
},
["AoDR: Player Teleport"] = {
90081,
},
["召唤哈里森·琼斯"] = {
90082,
94201,
},
["托维尔背包"] = {
90085,
},
["召唤灵魂引擎"] = {
90086,
},
["灵魂引擎"] = {
90087,
90168,
},
["Move Horde Occupants Blackout"] = {
90088,
},
["简化生产完成度检查"] = {
90089,
},
["失落残片完成检查"] = {
90090,
},
["Chapter 1 Completion Event"] = {
90091,
},
["Axe to the Head Targeting"] = {
90097,
},
["劈头斧"] = {
90098,
},
["Watch Targeting"] = {
90100,
},
["Scorch Mark Animkit"] = {
90101,
},
["Squirrel Scrubber Vehicle Aura"] = {
90102,
},
["Squirrel Gets Scrubbed"] = {
90103,
},
["Squirrel Scrubber Forcecast to Squirrel"] = {
90104,
},
["Squirrel Scrubber Vehicle Aura (No Summon)"] = {
90105,
},
["吸收精华"] = {
223322,
223451,
404157,
404219,
404221,
1262529,
},
["Explosion (Fire) (3.00)"] = {
90109,
},
["Summon Battle Camera Light Bunny"] = {
90110,
},
["Warning Timer"] = {
90111,
},
["抓获小精灵"] = {
90112,
240125,
},
["Sun's Radiance Effect"] = {
90118,
},
["Ride to Purgation"] = {
90122,
},
["Eject Passenger 3"] = {
90124,
94673,
95204,
256485,
290115,
},
["Taxi: Whisperwind Grove to Irontree Clearing"] = {
90126,
},
["Orkus Broadcast"] = {
90129,
},
["崔泽尔逃脱"] = {
90133,
},
["Myzerian Stealth Detection"] = {
90136,
},
["Threat Periodic"] = {
90141,
},
["Chapter 2 Completion Event"] = {
90142,
},
["Summon Nahom Battle Controller"] = {
90143,
},
["Forcecast Summon Neferset Infantry 1"] = {
90144,
},
["Sindweller's Summon"] = {
90147,
},
["Forcecast Summon Neferset Infantry 2"] = {
90149,
},
["Forcecast Summon Neferset Infantry 3"] = {
90150,
},
["Deputy Clunky Force Cast"] = {
90152,
},
["Forcecast Summon Colossus 1"] = {
90153,
},
["Forcecast Summon Colossus 2"] = {
90154,
},
["Taxi: Whisperwind Grove to Talonbranch Glade"] = {
90155,
},
["Item - Druid T11 Restoration 2P Bonus"] = {
90157,
},
["Item - Druid T11 Restoration 4P Bonus"] = {
90158,
},
["绽放"] = {
236129,
413545,
418227,
423710,
423714,
426692,
429860,
},
["Item - Druid T11 Balance 2P Bonus"] = {
90160,
},
["Generic Quest Invisibility Detection 5"] = {
90161,
94566,
},
["Item - Druid T11 Feral 2P Bonus"] = {
90162,
},
["Item - Druid T11 Balance 4P Bonus"] = {
90163,
},
["Item - Druid T11 Feral 4P Bonus"] = {
90165,
},
["黑豹之力"] = {
90166,
},
["重锤"] = {
90207,
90208,
217051,
217053,
217065,
},
["Summon Purgation Actors"] = {
90213,
},
["<INTERNAL>Old Friends: On Exit Back Seat"] = {
90246,
},
["Generic - Stop Playing Current Music"] = {
90247,
},
["Hotfix Prep"] = {
90248,
},
["Send General Trigger 1"] = {
90252,
90253,
146292,
149695,
149922,
150120,
150169,
150172,
150178,
150180,
150374,
151722,
155697,
157593,
159041,
},
["Send General Trigger 2"] = {
90254,
149714,
149961,
150171,
150183,
155561,
285968,
},
["召唤巡山人"] = {
90258,
},
["Detect Invisibility 21"] = {
90260,
},
["Glopgut Rescue Phase"] = {
90261,
},
["Fire State - Chest"] = {
90263,
},
["No Gloves/Bracers/Tabard/Shirt"] = {
90264,
},
["大师级骑术"] = {
90265,
90266,
},
["飞行大师执照"] = {
90267,
90269,
},
["Send General Trigger 3"] = {
90276,
90277,
150191,
},
["Flight, Quest Invis"] = {
90281,
},
["Cancel Quest Invisibility 10"] = {
90284,
},
["Force Cast Blessing of Fire"] = {
90285,
},
["Summon Stone Drake Vehicle"] = {
90287,
},
["Summon Elder Twilight Pyremaw"] = {
90288,
},
["Item - Mage T11 2P Bonus"] = {
90290,
},
["Item - Mage T11 4P Bonus"] = {
90291,
},
["Item - Warrior T11 DPS 2P Bonus"] = {
90293,
},
["Item - Warrior T11 DPS 4P Bonus"] = {
90295,
},
["Item - Warrior T11 Protection 2P Bonus"] = {
90296,
},
["Item - Warrior T11 Protection 4P Bonus"] = {
90297,
},
["Item - Paladin T11 Retribution 2P Bonus"] = {
90298,
},
["Item - Paladin T11 Retribution 4P Bonus"] = {
90299,
},
["Item - Paladin T11 Protection 2P Bonus"] = {
90301,
},
["Item - Paladin T11 Protection 4P Bonus"] = {
90306,
},
["Item - Paladin T11 Holy 2P Bonus"] = {
90310,
},
["光耀"] = {
414308,
414309,
1226805,
1226806,
},
["Item - Paladin T11 Holy 4P Bonus"] = {
90313,
},
["Do it Yourself: Cat's Mark - Jack"] = {
90316,
},
["Do it Yourself: Cat's Mark - Bruno"] = {
90317,
},
["Do it Yourself: Cat's Mark - Frankie"] = {
90318,
},
["Summon Elder Twilight Pyremaw, Master"] = {
90324,
},
["灵魂行走"] = {
90328,
273062,
296637,
441574,
441576,
},
["Phase Push Aura"] = {
90330,
},
["Phase Qualifying Aura"] = {
90331,
},
["熔岩裂涌"] = {
90333,
90334,
},
["Grinch Sled"] = {
90336,
},
["硬化甲壳"] = {
90339,
210282,
275082,
275186,
296650,
296861,
297240,
297299,
300672,
438706,
445528,
448050,
450447,
1214238,
},
["Put Them to Rest - Completion Event"] = {
90340,
},
["删除计划"] = {
90343,
},
["月之水晶"] = {
90344,
},
["共享生命值"] = {
90345,
90346,
101502,
101503,
103057,
103058,
104821,
109547,
109548,
193241,
193242,
212403,
212404,
216895,
216896,
216897,
216898,
244098,
244103,
244711,
257743,
},
["Criteria Complete"] = {
90349,
125470,
243037,
},
["召唤 - Farson Prisoner"] = {
90350,
},
["背着琵琶"] = {
90353,
90699,
90716,
131771,
},
["召唤 - Farson Horse"] = {
90354,
},
["Force Cast - Farson Horse"] = {
90356,
92227,
},
["Guardian Phase Aura"] = {
90357,
},
["Ping - Farson Prisoner"] = {
90358,
},
["Permanent Feign Death (Orkus Special)"] = {
90359,
},
["Swim State"] = {
90360,
},
["Apply Quest Invis Zone 20"] = {
90362,
},
["Remove Blackrock Disguise"] = {
90365,
},
["Necessary Roughness: Spawned Bilgewater Buccaneer Invisibility"] = {
90366,
},
["Summon Freed Red Whelpling"] = {
90368,
},
["Summon Freed Green Whelpling"] = {
90369,
},
["Summon Freed Blue Whelpling"] = {
90370,
},
["Summon Freed Bronze Whelpling"] = {
90371,
},
["Summon Slider Cider-Marinated Meat"] = {
90374,
},
["Summon Clear Glass Orb"] = {
90375,
},
["Summon Bag of Sleeping Flamekin"] = {
90376,
},
["Falling Dust A"] = {
90377,
},
["Quest Complete 28401"] = {
90379,
},
["Falling Dust B"] = {
90380,
},
["冲刷"] = {
106329,
106331,
115575,
220437,
227790,
289550,
289551,
289553,
},
["Bad Datas Initialize"] = {
90383,
},
["Ping Harrison"] = {
90386,
},
["Bad Datas Abandon"] = {
90388,
},
["鲜血引导"] = {
90389,
180561,
243129,
255549,
256524,
259353,
309029,
309058,
430554,
},
["明月之心"] = {
90393,
},
["Master Summon Tho'kesh"] = {
90400,
},
["Summon Tho'kesh"] = {
90402,
},
["Summon Cromush"] = {
90407,
90408,
},
["Activate Pools"] = {
90409,
},
["救赎者图纳迪尔的残剑"] = {
90410,
},
["显眼的门环"] = {
90411,
},
["纹饰靴跟"] = {
90412,
},
["纯金夜壶"] = {
90413,
},
["锤核翼盔"] = {
90415,
},
["Eject Passenger All"] = {
90416,
},
["Volcanic Skybox"] = {
90418,
},
["铁星的化石盾牌"] = {
90419,
},
["头骨形种植器"] = {
90420,
},
["玉币手镯"] = {
90421,
},
["巨像横扫"] = {
90422,
},
["加兹瑞拉雕像"] = {
90423,
},
["Glubtok Transition Invisibility"] = {
90424,
},
["Carried by Cromush"] = {
90427,
},
["阿塔莱节杖"] = {
90429,
},
["魔暴龙的牙齿"] = {
90432,
},
["琥珀里的昆虫"] = {
90433,
},
["明月打击"] = {
90434,
241097,
241104,
282486,
282488,
282489,
282491,
},
["Master See Harrison"] = {
90438,
},
["Generic Quest Invisibility 17"] = {
90442,
},
["Quest Accept"] = {
90450,
356686,
},
["卡多雷土罐"] = {
90451,
},
["远古鲨鱼颌骨"] = {
90452,
},
["银质镶石发簪"] = {
90453,
},
["Item - Death Knight T11 Blood 2P Bonus"] = {
90454,
},
["Item - Death Knight T11 Blood 4P Bonus"] = {
90456,
},
["Item - Death Knight T11 DPS 2P Bonus"] = {
90457,
},
["精致的八音盒"] = {
90458,
},
["Item - Death Knight T11 DPS 4P Bonus"] = {
90459,
},
["Item - Rogue T11 2P Bonus"] = {
90460,
},
["上层精灵的灵魂镜"] = {
90464,
},
["夺命阴谋"] = {
90472,
},
["Item - Rogue T11 4P Bonus"] = {
90473,
},
["Summon Personal Guardian (Ariok 01)"] = {
90481,
},
["Summon Personal Guardian (Ariok 02)"] = {
90482,
},
["Summon Personal Guardian (Ariok 03)"] = {
90483,
},
["Summon Personal Guardian (Eitrigg)"] = {
90485,
},
["The Makers' Engine - Completion Event"] = {
90492,
},
["德鲁伊和牧师雕像组"] = {
90493,
},
["Item - Shaman T11 Restoration 2P Bonus"] = {
90494,
},
["汹涌狂潮"] = {
279181,
279187,
},
["Item - Shaman T11 Restoration 4P Bonus"] = {
90499,
},
["Item - Shaman T11 Enhancement 2P Bonus"] = {
90501,
},
["Item - Shaman T11 Enhancment 4P Bonus"] = {
90502,
},
["Item - Shaman T11 Elemental 2P Bonus"] = {
90503,
},
["屠龙勇士霍鲁兹的破盾"] = {
90504,
},
["Item - Shaman T11 Elemental 4P Bonus"] = {
90505,
},
["暗影牧师安努德的焦枯手杖"] = {
90506,
},
["死亡吞食者"] = {
90507,
},
["Burning Steppes Guardian Aura (H)"] = {
90508,
},
["卡尔加·刺肋的节杖"] = {
90509,
},
["怒炉的秘银链"] = {
90518,
},
["暗炉骨杖"] = {
90519,
},
["发条侏儒"] = {
90521,
},
["水体防护层"] = {
103686,
124428,
},
["巨怪守护"] = {
90546,
},
["压制之力"] = {
353242,
},
["山丘之王的圣杯"] = {
90553,
},
["镶金假牙"] = {
90558,
},
["Throw Food Targeting - Melon"] = {
90561,
},
["Throw Food Targeting - Steak"] = {
90562,
},
["Throw Food Targeting - Mystery Meat"] = {
90563,
},
["Throw Food Targeting - Loaf"] = {
90564,
},
["Throw Food Targeting - Bun"] = {
90565,
},
["达卡莱献祭之刃"] = {
90581,
},
["Throw Food Targeting - Rotten Melon"] = {
90582,
},
["Throw Food Targeting - Rotten Steak"] = {
90583,
},
["Throw Food Targeting - Rotten MM"] = {
90584,
},
["Throw Food Targeting - Rotten Loaf"] = {
90585,
},
["Throw Food Targeting - Rotten Bun"] = {
90586,
},
["辛洛斯，诸界的毁灭者"] = {
90608,
},
["粉珠串饰"] = {
90609,
},
["一箱精致的玻璃动物"] = {
90610,
},
["开裂的水晶瓶"] = {
90611,
},
["萨维斯的节杖"] = {
90612,
},
["卡多雷风铃"] = {
90614,
},
["Fourth and Goal: Character Earthquake"] = {
90615,
},
["艾萨拉女王的便袍"] = {
90616,
},
["长羽毛的迅猛龙前肢"] = {
90617,
},
["始祖食人鱼"] = {
90618,
},
["Enormous Gyreworm State"] = {
90620,
},
["小巧的青铜蝎"] = {
90622,
},
["Falling Rock, Anim 0"] = {
90624,
},
["Enormous Gyreworm Spawn/Death"] = {
90627,
},
["Enormous Gyreworm Transform"] = {
90629,
},
["Fourth and Goal: Panicked Citizen Invis"] = {
90636,
},
["幼狐"] = {
93699,
},
["Ruby Crystal Cluster Interaction"] = {
90644,
},
["Summon Fallen Flamekin"] = {
90645,
},
["AOE Kill Credit"] = {
90646,
1215758,
},
["Summon Whirlpool Camera Bunny"] = {
90648,
},
["Whirlpool Camera Timer"] = {
90649,
},
["Generic Loot FX - Quest Zone-Specific 1 Vision Required"] = {
90650,
},
["Too Close Knockback"] = {
90658,
},
["Too Close Knockback Effect"] = {
90663,
},
["Vortex Water Splash"] = {
90670,
},
["Create Flamefly"] = {
90672,
},
["水体护盾"] = {
110189,
110190,
110198,
},
["达斯多恩的祝福"] = {
90685,
},
["Throw Food Targeting - Murloc"] = {
90681,
},
["巴拉丁典狱官战旗"] = {
90718,
},
["地狱咆哮近卫军战旗"] = {
90725,
},
["Summon Arcane Sphere"] = {
90700,
},
["发射奥术之球"] = {
90701,
},
["Summon Tarren Mill Camera"] = {
90713,
},
["Tarren Mill Camera"] = {
90714,
},
["Summon Cloned Image"] = {
90717,
94055,
94141,
},
["石头守卫莫奥格之槌"] = {
90720,
},
["灰烛残端"] = {
90728,
},
["锈迹斑斑的切肉刀"] = {
90730,
},
["碎颅者耐克鲁斯的节杖"] = {
90732,
},
["Vortex Blackout"] = {
90733,
},
["凶猛的战狼塑像"] = {
90734,
},
["恢复场"] = {
90736,
},
["Vortex Teleport"] = {
90740,
},
["火团"] = {
90743,
90751,
90752,
100702,
100703,
101225,
141373,
269155,
269402,
},
["Cancel Vortex Water Splash"] = {
90748,
},
["净化腐蚀"] = {
90757,
267768,
1295157,
},
["燃烧剑刃"] = {
90759,
241970,
406163,
452408,
},
["Ride Confiscated Artillery"] = {
90763,
},
["Hovering Anim State"] = {
90766,
},
["消化腐蚀"] = {
90782,
},
["Vortex Exit"] = {
90784,
},
["宠物飞行"] = {
90786,
},
["Transform: Wisp"] = {
90793,
},
["Seat 04"] = {
90796,
90797,
91662,
91663,
},
["已释放上层精灵"] = {
90798,
},
["Reverse Cast Ride ARTILLERY SPECIAL"] = {
90799,
},
["Summon Artillery Vehicle"] = {
90800,
},
["Digestive Screen Effect 1"] = {
90803,
},
["Digestive Screen Effect 2"] = {
90804,
},
["Digestive Screen Effect 3"] = {
90805,
},
["Summon Personal Guardian (Hargoth)"] = {
90813,
},
["The New You: Cat's Mark - Gappy Silvertooth"] = {
90814,
},
["Isorath Squad Team Aura"] = {
90815,
},
["The New You: Cat's Mark - Szabo"] = {
90816,
},
["Earth Ring Team Broadcast"] = {
90817,
},
["The New You: Cat's Mark - Missa Spekkies"] = {
90818,
},
["烈焰盾"] = {
90819,
},
["Summon Personal Guardian (Jalara)"] = {
90820,
},
["Summon Personal Guardian (Duarn)"] = {
90822,
},
["Summon Personal Guardian (Mylra)"] = {
90823,
},
["恶魔之鞭"] = {
90831,
},
["釉土瓦片"] = {
90832,
},
["骨制酒杯"] = {
90833,
},
["首席萨满的头饰"] = {
90843,
},
["明镜"] = {
90847,
},
["金铃脚镯"] = {
90853,
},
["幻象"] = {
90854,
133119,
150693,
150694,
150695,
150696,
154137,
154219,
154260,
154280,
188821,
188828,
188879,
188880,
188882,
201765,
220140,
1232011,
},
["雕花瑰木琴"] = {
90860,
},
["奇特的银镇纸"] = {
90861,
},
["纳斯雷兹姆节杖"] = {
90864,
},
["女妖召唤"] = {
90871,
283782,
},
["Carried by Banshee"] = {
90873,
90874,
},
["Hooked Net Summon Effect"] = {
90882,
},
["Hooked Net Summon Trigger"] = {
90883,
},
["巫术时刻"] = {
90885,
90887,
},
["Item - Proc Haste Rating"] = {
95763,
},
["死亡之吻"] = {
90895,
105582,
},
["黑暗卷须"] = {
90896,
90898,
},
["女妖凝视"] = {
90903,
},
["Steaming"] = {
90911,
},
["Quest Credit: Hargoth"] = {
90922,
},
["Quest Credit: Jalara"] = {
90926,
},
["镇世者"] = {
90927,
},
["Quest Credit: Duarn"] = {
90934,
},
["Quest Invisibility 17"] = {
90940,
},
["Quest Credit: Mylra"] = {
90942,
},
["食人魔法师潜水头罩"] = {
90948,
},
["逆风"] = {
90953,
191771,
191772,
389495,
},
["巴洛克剑鞘"] = {
90968,
},
["Cancel Invisibility Detection"] = {
90969,
},
["精神吸收"] = {
90971,
},
["精致的水晶烛台"] = {
90974,
},
["庄严的肖像画"] = {
90975,
},
["Summon Spiritspeaker"] = {
90977,
},
["纳鲁来临"] = {
90983,
},
["阿古斯的最后一件圣物"] = {
90984,
},
["死亡之风"] = {
90985,
333294,
},
["镀金赶象棒"] = {
90987,
},
["精致的宝箱钥匙"] = {
90988,
},
["圣歌之力"] = {
90989,
90992,
},
["痛苦强音"] = {
90996,
91002,
},
["尼弗莱瓦长须斧"] = {
90997,
},
["哀歌"] = {
1252796,
},
["灾难魔法"] = {
91007,
92318,
},
["单刃猎刀"] = {
91008,
},
["燧石打火器"] = {
91012,
},
["Timeroot"] = {
91013,
},
["齿缘斗篷别针"] = {
91014,
},
["灵魂之力"] = {
116363,
195147,
197535,
274762,
274771,
274774,
387276,
1315556,
},
["洞悉弱点"] = {
91021,
91023,
165515,
316219,
316220,
1264521,
},
["Combat Check Aura"] = {
91022,
},
["心灵启示"] = {
91027,
92325,
},
["战斗魔法"] = {
91047,
},
["指定目标"] = {
91055,
166573,
166947,
},
["Bloody Explosion - Hands"] = {
91061,
},
["躁乱跳跃"] = {
91077,
200618,
263142,
263143,
357828,
},
["胃酸"] = {
91078,
},
["棘刺颈环"] = {
91084,
},
["始祖幼龙骨骼"] = {
91089,
},
["Update Phase Shift (Current Target)"] = {
91098,
},
["恶心的汁液"] = {
167533,
167534,
},
["胃酸翻滚"] = {
91100,
},
["胃液喷吐"] = {
91105,
},
["Artillery Impact"] = {
91108,
},
["Cosmetic - Xplosion"] = {
91117,
148006,
},
["禁用飞行坐骑"] = {
91124,
},
["Infantryman KC Dummy"] = {
91126,
},
["Summon Old God Brain"] = {
91131,
},
["海怪触角印痕"] = {
91132,
},
["细足日晷"] = {
91133,
},
["海兽慧眼"] = {
429221,
},
["占位字符"] = {
116151,
133511,
152977,
173433,
173743,
173765,
175864,
178285,
178706,
178714,
178756,
178806,
178836,
178860,
178884,
179431,
179592,
179769,
179770,
179814,
180028,
180465,
180497,
180865,
181030,
181109,
181110,
181111,
181199,
181485,
181795,
181898,
182014,
182363,
182377,
182385,
182386,
182394,
182396,
182397,
182402,
182403,
182474,
182481,
182482,
182501,
182553,
182555,
182607,
182610,
182818,
182827,
182850,
182859,
182881,
182919,
183084,
183177,
183178,
183184,
183186,
183193,
183247,
183380,
183382,
183384,
183387,
183388,
183570,
183627,
183688,
183689,
183690,
183714,
183716,
183718,
183750,
183755,
183772,
183773,
183777,
183807,
183819,
183851,
183875,
183939,
184002,
184004,
184151,
184208,
184210,
184349,
184387,
184423,
184445,
184466,
184516,
184650,
184731,
184736,
184776,
184782,
184790,
184829,
184856,
185120,
185133,
185174,
185179,
185225,
185264,
185266,
185289,
185308,
185333,
185532,
185540,
185560,
186003,
186043,
186050,
186058,
186150,
186151,
186184,
186186,
186291,
186297,
186336,
186373,
186375,
186395,
186422,
186442,
186475,
186550,
186586,
186664,
186707,
186886,
186888,
186998,
187046,
187104,
187149,
187176,
187178,
187193,
187195,
187201,
187211,
187222,
187236,
187270,
187345,
187360,
187363,
187401,
187597,
187662,
187795,
187799,
187823,
187860,
187882,
187971,
187977,
187978,
187992,
188022,
188052,
188055,
188102,
188195,
188197,
188242,
188357,
188406,
188464,
188521,
188535,
188569,
188572,
188628,
188631,
188658,
188709,
188827,
188834,
188835,
188849,
188899,
189002,
189153,
189214,
189442,
189653,
189678,
189685,
189693,
189718,
189721,
189732,
189733,
189840,
189841,
189968,
189970,
189972,
190005,
190023,
190031,
190055,
190092,
190116,
190213,
190352,
190361,
190363,
190365,
190366,
190409,
190412,
190425,
190431,
190432,
190502,
190756,
190918,
190924,
191060,
191065,
191154,
191257,
191262,
191315,
191345,
191356,
191398,
191399,
191400,
191575,
191576,
191679,
191763,
191780,
191787,
191790,
191791,
191801,
191802,
191831,
191832,
191851,
191860,
191899,
191932,
191979,
192025,
192026,
192062,
192069,
192147,
192170,
192228,
192232,
192261,
192275,
192277,
192302,
192309,
192338,
192396,
192426,
192429,
192500,
192564,
192604,
192668,
192669,
192670,
192671,
192672,
192699,
192735,
192858,
192957,
192958,
193000,
193003,
193174,
193362,
193387,
193405,
193441,
193485,
193493,
193498,
193504,
193519,
193525,
193593,
193685,
193723,
193742,
193917,
194020,
194127,
194132,
194181,
194326,
194338,
194339,
194340,
194341,
194353,
194376,
194494,
194572,
194802,
194876,
194938,
194954,
194955,
195010,
195056,
195110,
195468,
195612,
195613,
195626,
195678,
195713,
195733,
195736,
195825,
195841,
196050,
196051,
196066,
196116,
196334,
196399,
196455,
196464,
196466,
196493,
196499,
196500,
196520,
196561,
196571,
196588,
196589,
196590,
196619,
196620,
196646,
196650,
196692,
196761,
196825,
196826,
196850,
196872,
196878,
196886,
196887,
196909,
196966,
196972,
196975,
197001,
197063,
197065,
197068,
197079,
197092,
197120,
197132,
197133,
197174,
197175,
197177,
197229,
197280,
197337,
197338,
197339,
197340,
197356,
197458,
197516,
197519,
197587,
197600,
197616,
197635,
197636,
197654,
197665,
197669,
197680,
197682,
197684,
197722,
197755,
197756,
197760,
197761,
197770,
197790,
197791,
197794,
197830,
197893,
197902,
197921,
197944,
197955,
197958,
197994,
198043,
198044,
198045,
198046,
198047,
198048,
198066,
198113,
198147,
198208,
198274,
198287,
198403,
198452,
198516,
198522,
198523,
198531,
198532,
198536,
198537,
198538,
198539,
198540,
198542,
198562,
198574,
198575,
198578,
198581,
198582,
198593,
198609,
198611,
198612,
198624,
198822,
198823,
198824,
198825,
198826,
198829,
198881,
198893,
199028,
199039,
199046,
199047,
199052,
199057,
199149,
199262,
199289,
199316,
199326,
199357,
199439,
199487,
199533,
199535,
199538,
199584,
199605,
199610,
199632,
199644,
199660,
199664,
199694,
199696,
199757,
199796,
199826,
199830,
199841,
199868,
199889,
199891,
199897,
199898,
199899,
199900,
199901,
199902,
199903,
199913,
199932,
199961,
199962,
199964,
199996,
199997,
199999,
200000,
200065,
200089,
200096,
200097,
200116,
200126,
200138,
200141,
200165,
200168,
200206,
200229,
200231,
200239,
200275,
200276,
200283,
200456,
200521,
200522,
200523,
200524,
200578,
200579,
200585,
200610,
200611,
200613,
200622,
200624,
200633,
200644,
200882,
200903,
200925,
200967,
201057,
201073,
201074,
201109,
201111,
201132,
201154,
201160,
201161,
201162,
201164,
201204,
201218,
201232,
201239,
201261,
201280,
201306,
201320,
201322,
201373,
201388,
201418,
201575,
201576,
201577,
201659,
201661,
201663,
201665,
201666,
201675,
201791,
201894,
201911,
201917,
201942,
202016,
202150,
202151,
202153,
202159,
202219,
202234,
202250,
202283,
202356,
202469,
202492,
202617,
202629,
202630,
202632,
202641,
202649,
202651,
202657,
202720,
202798,
202926,
202930,
202935,
202945,
202962,
202992,
203015,
203016,
203017,
203042,
203181,
203262,
203265,
203287,
203307,
203345,
203417,
203420,
203421,
203422,
203424,
203444,
203446,
203476,
203488,
203496,
203604,
203606,
203773,
203889,
203899,
203900,
203901,
203902,
203903,
203904,
203905,
203906,
203907,
204000,
204124,
204129,
204130,
204131,
204134,
204158,
204191,
204193,
204194,
204200,
204202,
204203,
204318,
204346,
204347,
204363,
204364,
204467,
204489,
204503,
204595,
204699,
204705,
204743,
204746,
204781,
204782,
204783,
204784,
204785,
204786,
204787,
204788,
204789,
204815,
204861,
204918,
204981,
205009,
205060,
205098,
205130,
205156,
205167,
205168,
205193,
205194,
205195,
205203,
205206,
205210,
205211,
205212,
205249,
205262,
205285,
205314,
205324,
205382,
205542,
205548,
205576,
205577,
205597,
205620,
205699,
205717,
205722,
205730,
205925,
205973,
205974,
205975,
206009,
206010,
206389,
206454,
206626,
206630,
206633,
206635,
206754,
206924,
207070,
207185,
207408,
207538,
207597,
207598,
207632,
207641,
207651,
207653,
207657,
207668,
207669,
207877,
207878,
207950,
208312,
208315,
208316,
208317,
208324,
208491,
208496,
208982,
209061,
209101,
209257,
209352,
209815,
209918,
210017,
210019,
210020,
210090,
210190,
210218,
210520,
210560,
210565,
210566,
210568,
210599,
210735,
210736,
210737,
210779,
210784,
210851,
210915,
210936,
210938,
210939,
210940,
210941,
210944,
210949,
210950,
210951,
210952,
210953,
210956,
210957,
210958,
210959,
210960,
210961,
210962,
210963,
210964,
210965,
210966,
210967,
210968,
210981,
210982,
211009,
211114,
211116,
211295,
211320,
211334,
211514,
211567,
211576,
211590,
211635,
211645,
211708,
211711,
211743,
211821,
211871,
211925,
211966,
211969,
211971,
211998,
212062,
212079,
212206,
212209,
212212,
212213,
212222,
212279,
212280,
212281,
212300,
212394,
212395,
212543,
212545,
212550,
212560,
212659,
212682,
212771,
212789,
212805,
212809,
212820,
212824,
212996,
213009,
213018,
213020,
213021,
213311,
213348,
213563,
213695,
213706,
213751,
213922,
213923,
213964,
214059,
214084,
214085,
214086,
214107,
214108,
214113,
214132,
214148,
214192,
214243,
214306,
214314,
214318,
214321,
214331,
214343,
214360,
214398,
214405,
214432,
214446,
214465,
214466,
214467,
214474,
214498,
214536,
214546,
214563,
214586,
214592,
214722,
214724,
214727,
214729,
214762,
214773,
214780,
214833,
214835,
214902,
214908,
214941,
214944,
214945,
214946,
214947,
214948,
214949,
214950,
214951,
214952,
215002,
215003,
215004,
215006,
215071,
215080,
215145,
215180,
215190,
215255,
215295,
215308,
215339,
215356,
215368,
215411,
215465,
215483,
215522,
215524,
215526,
215529,
215541,
215542,
215543,
215544,
215595,
215597,
215673,
215674,
215682,
215685,
215718,
215719,
215855,
216288,
216420,
216524,
216954,
216956,
216972,
217359,
217371,
217374,
217445,
217552,
217592,
217636,
217672,
217722,
217767,
217847,
217999,
218010,
218300,
218302,
218330,
218365,
218366,
218373,
218374,
218376,
218551,
218590,
218653,
218661,
218695,
218705,
218709,
218742,
218744,
218754,
218818,
218833,
218849,
218880,
218905,
218908,
219168,
219225,
219280,
219330,
219438,
219621,
219743,
219765,
219776,
219787,
219790,
219792,
219796,
219801,
219870,
219886,
219888,
219903,
220223,
220224,
220446,
220483,
220593,
220737,
220740,
220742,
220744,
220745,
220747,
220748,
220749,
220750,
220751,
220752,
220753,
220754,
220755,
220756,
220757,
220758,
220759,
220760,
220761,
220762,
220766,
220768,
220770,
220771,
220773,
220774,
220776,
220777,
220778,
220779,
220780,
220781,
220782,
220783,
220791,
220960,
220962,
221233,
221281,
221359,
221574,
221858,
222154,
222296,
222391,
222436,
222574,
222577,
222579,
222580,
222733,
222735,
222741,
222746,
222767,
222804,
222806,
222808,
222811,
223150,
223398,
223673,
223675,
223830,
223969,
223970,
224275,
224945,
224946,
224948,
224950,
224951,
224967,
225109,
225117,
225150,
225199,
225239,
225397,
225430,
226278,
226282,
226288,
226360,
226449,
226456,
226523,
226524,
226525,
226526,
226528,
226533,
226535,
226536,
226538,
226550,
226552,
226553,
226555,
226557,
226558,
226560,
226564,
226565,
226566,
226567,
226568,
226569,
226570,
226571,
226572,
226573,
226574,
226575,
226576,
226577,
226578,
226579,
226580,
226581,
226582,
226583,
226584,
226585,
226586,
226587,
226588,
226589,
226590,
226591,
226592,
226593,
226594,
226595,
226599,
226600,
226603,
226605,
226607,
226608,
226610,
226611,
226613,
226615,
226618,
226619,
226621,
226622,
226624,
226625,
226626,
226627,
226629,
226636,
226637,
226638,
226639,
226640,
226641,
226642,
226643,
226644,
226645,
226646,
226647,
226648,
226649,
226652,
226653,
226654,
226655,
226656,
226657,
226658,
226659,
226660,
226661,
226662,
226663,
226769,
226780,
227454,
228178,
228414,
228522,
228529,
228560,
228573,
228695,
228702,
228719,
228745,
228746,
228747,
228759,
228873,
229085,
229113,
229825,
229972,
230863,
230864,
230865,
230972,
231247,
231800,
231906,
235172,
235571,
237625,
238486,
240155,
242018,
263617,
306443,
306939,
306950,
306951,
348144,
437149,
449225,
},
["净化之泪"] = {
91138,
91139,
},
["颂歌"] = {
91141,
},
["潺湲圣歌"] = {
91143,
},
["Infantryman Suicide"] = {
91146,
},
["伊希斯特的祝福"] = {
91147,
91149,
},
["Restricted Enable Flying Mounts"] = {
91151,
},
["大厨的帽子"] = {
91154,
},
["Self Stun Forever - Cower Emote"] = {
91166,
},
["妮萨阿兹雷的节杖"] = {
91170,
},
["传送至雪人洞"] = {
91178,
},
["天堂炽焰"] = {
91179,
91180,
91181,
91185,
91189,
91195,
95248,
},
["雪人伏击"] = {
91183,
},
["接地之魂"] = {
91184,
92332,
},
["受污染的红宝石指环"] = {
91188,
},
["Yeti Knockdown"] = {
91190,
},
["阴森的心形盒子"] = {
91191,
},
["光之形兆"] = {
91192,
},
["Cosmetic - Stealth Anims"] = {
91194,
},
["六爪飞檐"] = {
91197,
},
["老者智慧"] = {
91198,
},
["Blackout"] = {
91202,
109672,
118261,
},
["Yeti Cave - Teleport Timer Aura"] = {
91204,
},
["一壶冰虫血"] = {
91209,
},
["蛛魔元老的草书条幅"] = {
91211,
},
["上古之神的祝福"] = {
91214,
},
["尤格萨隆的谜之匣"] = {
91215,
},
["考尔的银制短剑"] = {
91219,
},
["燃眼的战槌"] = {
91221,
},
["铁怒的钉刺手甲"] = {
91223,
},
["佐伊女皇之令"] = {
91224,
},
["铜须的节杖"] = {
91225,
},
["旅店老板的女儿"] = {
91226,
94727,
255210,
},
["巫王索瑞森的法杖"] = {
91227,
},
["Waltz Right In: Beam to Left Hand"] = {
91234,
},
["Waltz Right In: Beam to Breath"] = {
91235,
},
["Waltz Right In: Beam to Chest"] = {
91236,
},
["Waltz Right In: Beam to Base"] = {
91237,
},
["Wintergrasp Inactive Enable Flying Mounts"] = {
91262,
},
["Summon Earthen Ring Gryphon"] = {
91271,
},
["Transition Restricted Enable Flying Mounts"] = {
91276,
},
["燃烧之魂"] = {
238118,
268045,
268047,
},
["火腹红椒"] = {
91279,
},
["护送蛮锤信使"] = {
91281,
91282,
},
["Wintergrasp Restricted Enable Flying Mounts"] = {
91285,
},
["召唤雏龙"] = {
91297,
179810,
179816,
179862,
180722,
180728,
211475,
},
["Cosmetic - Sit (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
91298,
},
["奇异蛋"] = {
91305,
91306,
91310,
91311,
},
["焦虑"] = {
91315,
},
["膜拜"] = {
251603,
307003,
337359,
},
["进入战场"] = {
91318,
227882,
228688,
309649,
},
["慧眼"] = {
91320,
92329,
},
["暗影漩涡"] = {
119927,
119928,
150146,
218419,
299472,
},
["召唤德雷克塔尔/全队"] = {
91332,
91360,
},
["负重之力"] = {
410257,
},
["合理进食"] = {
91338,
},
["战斗！"] = {
211585,
211586,
298583,
1233817,
},
["Aid of the Frostwolf Camera"] = {
91354,
},
["致死"] = {
91355,
383703,
},
["Summon Aid of the Frostwolf Camera"] = {
91356,
},
["消除所有召唤生物"] = {
91357,
},
["终止影像"] = {
91358,
91383,
91607,
91657,
},
["See Decorations in Kirthaven"] = {
91359,
},
["Item - Proc Strength"] = {
91814,
},
["振奋"] = {
91363,
91364,
205607,
},
["召唤法奥瑞斯"] = {
91367,
91630,
},
["末日之眼"] = {
91368,
91370,
},
["召唤纳顿"] = {
91372,
},
["Summon Post-Orsis Event Camera"] = {
91377,
},
["Cosmetic - Shaman Unleash Frost State"] = {
91378,
},
["Post-Orsis Master"] = {
91379,
},
["Forcecast Post-Orsis Master"] = {
91380,
},
["General Trigger Self"] = {
91382,
},
["Ring 1"] = {
91384,
},
["Ring 2"] = {
91385,
},
["Ring 3"] = {
91386,
},
["Reset Ring List"] = {
91389,
},
["Cosmetic - Custom 01 State (Self)"] = {
91390,
},
["莉莉丝召唤控制器"] = {
91391,
},
["召唤莉莉丝"] = {
91393,
},
["军情七处特工形态"] = {
91395,
},
["军情七处变形"] = {
91396,
},
["水！"] = {
91399,
},
["提供水"] = {
256172,
},
["Ping Vehicle"] = {
91417,
104508,
105131,
115050,
183118,
267295,
339176,
},
["完成"] = {
91422,
247476,
287862,
290379,
290382,
290384,
290386,
290388,
290390,
1266472,
1286799,
1286803,
1290785,
1290786,
1298544,
1299083,
},
["传送计时器光环"] = {
91424,
},
["反向施放镜像"] = {
91429,
287844,
},
["Smoke From Fire Fast"] = {
91462,
110942,
},
["传送哈里森"] = {
91534,
91570,
},
["Fire From the Sky Initialize"] = {
91549,
},
["跑车的钥匙"] = {
91551,
},
["Ping Camera"] = {
91552,
93998,
94058,
94140,
97267,
97654,
97730,
102858,
},
["隐形光束"] = {
91553,
},
["腐臭之云"] = {
360017,
360181,
360189,
360386,
368033,
368063,
},
["召唤光束目标"] = {
91558,
202003,
},
["玩家召唤光束目标"] = {
91560,
},
["传送克隆体"] = {
91569,
},
["碎击型炮弹"] = {
91571,
},
["妖术匣炸弹"] = {
91572,
},
["召唤Darnell"] = {
91576,
},
["Loot Cannon Powder Ping"] = {
91586,
},
["Force Cannon Powder"] = {
91587,
},
["Summon The Bloody Wave (NPC)"] = {
91588,
},
["General Trigger (Override Points) (AE)"] = {
91589,
195331,
295385,
413171,
},
["General Trigger (Override Points)"] = {
91590,
132677,
},
["Summon Old Puttery"] = {
91591,
},
["Force Cast Summon the Bloody Wave"] = {
91592,
},
["婚礼阶段光环"] = {
91594,
},
["燃料补给"] = {
91595,
},
["Switch Passenger 1 to Seat (Override Points)"] = {
91596,
},
["结束"] = {
91597,
271942,
293630,
417182,
},
["传送玩家 - 最终"] = {
91598,
},
["任务失败"] = {
91599,
},
["尼斐塞特污染者"] = {
91600,
},
["Instant Boulder Poof Spawn"] = {
91601,
},
["Kill Credit - Race 1"] = {
91602,
},
["课题九：齿轮头盔"] = {
91603,
},
["赛道地图"] = {
91605,
},
["召唤雷矛天启"] = {
91608,
},
["Stormpike Apocalypse Camera"] = {
91609,
},
["扎卡汗的毒蛇"] = {
91614,
},
["兽王"] = {
91615,
215779,
223727,
378007,
},
["传送至过场动画"] = {
91616,
},
["奥术弹幕（冲击）"] = {
91618,
1265053,
},
["Force Cast Fail Quest"] = {
91621,
},
["Fade to Black - DGK"] = {
91627,
101901,
},
["Summon High Council Event Camera"] = {
91628,
},
["雷矛天启"] = {
91632,
91648,
},
["大地奔涌"] = {
410712,
410715,
414452,
455590,
457566,
},
["召唤高阶祭司"] = {
91634,
},
["Summon High Commander"] = {
91635,
},
["召唤麦格鲁德"] = {
91636,
},
["Summon Pixin"] = {
91637,
},
["召唤地精随身核弹"] = {
91638,
91640,
91641,
91642,
},
["Quest Invisibility Detection 10"] = {
91639,
102595,
},
["召唤维齐尔"] = {
91643,
},
["High Council Master"] = {
91645,
},
["种植向日葵"] = {
91646,
},
["种植喷酸草"] = {
91649,
257184,
},
["受惊的义勇民兵"] = {
91650,
92999,
},
["进度槽"] = {
91651,
92259,
92321,
92597,
92598,
},
["Forcecast High Council Master"] = {
91653,
},
["Summon Skyshredder Landing Bunny"] = {
91654,
},
["Forcecast Fade to Black Current Target"] = {
91656,
},
["Ride Skyshredder Landing Bunny"] = {
91666,
},
["莉莉丝的示范"] = {
91667,
},
["不稳定的力量"] = {
91668,
},
["Skyshredder Landing Eject, Passenger 1"] = {
91669,
},
["Skyshredder Eject Aura, Passenger 1"] = {
91670,
},
["Lilith's Demonstration (Final Blow)"] = {
91671,
},
["Landing Impact Visual"] = {
91672,
},
["火炮准备"] = {
91675,
100770,
101898,
102112,
102113,
},
["弗林特洛克火炮准备传送"] = {
91679,
},
["制造除草机"] = {
91680,
},
["弗林特洛克火炮准备击晕"] = {
91681,
},
["弗林特洛克火炮触发器"] = {
91682,
},
["制造植物学家载具"] = {
91683,
},
["头冲下被困"] = {
91684,
},
["弗林特洛克火炮飞行效果"] = {
91685,
},
["得到太阳能量"] = {
91687,
94068,
},
["制造太阳能"] = {
91688,
},
["个人隐形 - 雪人洞"] = {
91691,
},
["Coffer Shield Camo"] = {
91694,
},
["搬运一个地精"] = {
91695,
},
["礼物蛋"] = {
91696,
},
["引导冰冻地精"] = {
91698,
},
["种植岩石坚果"] = {
91704,
},
["Summon Envoy"] = {
91708,
},
["Forcecast Summon Envoy"] = {
91709,
},
["种植绞杀藤"] = {
91710,
},
["Flintlocke Cannon Trigger 2"] = {
91725,
},
["死神冲锋"] = {
91726,
},
["高压打击"] = {
91727,
},
["Forcecast Cannon Prep"] = {
91729,
},
["黑曜石合金"] = {
91731,
},
["着火了！"] = {
124521,
405677,
405720,
},
["自杀性爆炸"] = {
91738,
234741,
243257,
258148,
},
["制造僵尸"] = {
91739,
},
["制造目标猎手"] = {
91740,
},
["Coffer of Promise Completion Event"] = {
91746,
91882,
},
["传送玩家"] = {
91747,
91820,
92101,
93027,
95856,
97003,
97410,
97629,
97665,
97714,
97932,
97937,
98063,
98156,
98823,
102784,
102835,
104421,
104548,
105056,
106009,
110360,
110535,
110778,
110998,
113741,
114601,
116373,
116602,
117759,
125382,
129944,
137541,
139936,
140740,
170303,
170392,
187031,
217765,
236016,
239316,
239317,
246089,
248859,
248860,
272114,
305326,
305597,
306216,
306219,
316718,
319082,
320320,
320321,
347277,
347295,
},
["太阳能作弊器"] = {
91750,
},
["首席萨满的视野"] = {
91751,
},
["最后的圣物"] = {
91753,
},
["低语"] = {
170992,
170993,
},
["泰兰德最爱的玩偶"] = {
91757,
},
["Signal Flare Camo"] = {
91758,
105945,
},
["变形诅咒"] = {
1263573,
},
["扭曲骸骨"] = {
91761,
},
["百法师之宝石项圈"] = {
91762,
},
["Accept Spells"] = {
91763,
313494,
},
["See Invis 12"] = {
91765,
},
["白银卷轴匣"] = {
91766,
},
["See Invis 13"] = {
91767,
},
["暗月刀"] = {
91769,
},
["Signal Flare 02"] = {
91770,
},
["小精灵形态"] = {
241849,
241980,
242111,
242112,
267275,
267448,
},
["小精灵护符"] = {
91773,
},
["Signal Flare 01 Kill Credit"] = {
91774,
},
["沙城"] = {
91775,
},
["提瑞斯法守卫光环"] = {
91777,
},
["镶翡翠眼猫雕像"] = {
91779,
},
["皂石圣甲虫项链"] = {
91780,
},
["Signal Flare 03"] = {
91781,
},
["绿洲彩嵌"] = {
91782,
},
["Signal Flare 04"] = {
91783,
},
["Signal Flare 02 Kill Credit"] = {
91784,
},
["雕花弯刀柄首"] = {
91785,
},
["绞杀目标"] = {
91786,
},
["坎努匹克陶罐"] = {
91790,
},
["沙漠宫殿的草图"] = {
91792,
},
["弗兰克罗恩·铸铁的烟斗"] = {
91793,
},
["Signal Flare 03 Kill Credit"] = {
91794,
},
["蛮兽打击"] = {
91797,
},
["蹒跚冲锋"] = {
91802,
91807,
264951,
264952,
264956,
319266,
},
["Abandon Spell"] = {
91808,
262803,
},
["斩杀者"] = {
91810,
},
["狂怒之心"] = {
91816,
92345,
},
["Three if by Air Completion Event"] = {
91818,
},
["生死极速"] = {
91821,
92342,
},
["Defense of Nahom Credit"] = {
91824,
},
["Forcecast Defense of Nahom Credit"] = {
91825,
},
["Completion Check"] = {
91826,
},
["基尔拉姆的劈砍"] = {
91827,
},
["胜利之悦"] = {
296757,
1240173,
},
["注视瞄准"] = {
91831,
},
["制造食尸鬼"] = {
91834,
},
["腐臭壁垒"] = {
91837,
},
["Grundy Goes Berserk"] = {
91844,
},
["Life Savings: Quest Complete"] = {
91847,
},
["无面变形"] = {
91848,
},
["生成冰川寒冰"] = {
91850,
},
["手持花束"] = {
91852,
246112,
},
["佩戴花环"] = {
91855,
},
["镰刀打断"] = {
91856,
},
["召唤治安官雷德帕斯"] = {
91873,
},
["婚礼战斗阶段光环"] = {
91875,
},
["召唤瓦德雷·莫莱"] = {
91876,
},
["召唤游侠队长"] = {
91877,
91878,
},
["奥术反冲"] = {
196381,
},
["鲁特琴疯狂"] = {
91920,
},
["尼斐塞特伏击威胁"] = {
91934,
},
["倒地"] = {
91935,
155068,
},
["召唤达内尔"] = {
91938,
92229,
},
["弗拉克的火焰喷射器"] = {
91940,
},
["选择血色十字军尸体"] = {
91942,
},
["Smoke From Fire Slow, Large"] = {
91946,
},
["婚礼庆祝阶段光环"] = {
91949,
},
["过火"] = {
91951,
},
["Kill Credit and Phase Update"] = {
91955,
},
["Summon Fall of Neferset Camera"] = {
91956,
},
["Signal Flare 01 - Current Target"] = {
91958,
},
["Krazzworks Zeppelin Blackout"] = {
91959,
},
["Signal Flare 02 - Current Target"] = {
91960,
},
["Summon Falling Immortal"] = {
91961,
},
["Teleport to Krazzworks Attack Zeppelin"] = {
91962,
},
["Signal Flare 03 - Current Target"] = {
91963,
},
["Forcecast Summon Falling Immortal"] = {
91964,
},
["Ping Fall of Neferset City Camera"] = {
91967,
},
["Forcecast Ping Fall of Neferset City Camera"] = {
91968,
},
["直至死亡将我们分开"] = {
91969,
},
["召唤拉穆卡恒军团士兵"] = {
91972,
},
["Forcecast Summon Ramkahen Legionnaires"] = {
91973,
},
["召唤高阶指挥官卡姆塞斯"] = {
91974,
},
["Forcecast Summon Kamses"] = {
91975,
},
["临阵畏缩"] = {
91978,
385701,
385706,
1268673,
},
["传送至滩头堡"] = {
91984,
},
["制造喷酸草目标"] = {
91988,
},
["冷凝"] = {
92013,
92016,
92017,
92020,
92021,
92029,
},
["移除浓缩光环"] = {
92015,
92019,
92030,
},
["褪魔粉"] = {
92026,
},
["秒杀他人"] = {
92032,
1287274,
},
["Generic Quest Invisibility 7 (Vehicle)"] = {
92034,
},
["蒸汽畸体"] = {
92038,
},
["击中后修复（被动）"] = {
92039,
92040,
92041,
},
["凝结"] = {
1304656,
},
["Quest Invisibility Detection 12"] = {
92046,
102614,
105098,
105674,
},
["暗影导体"] = {
92053,
},
["末日之兆"] = {
92052,
92087,
144201,
},
["侦测到装备！"] = {
92055,
},
["Summon Cenarius Event Camera"] = {
92064,
},
["终极密钥"] = {
92069,
92091,
},
["Item - Proc Agility"] = {
150233,
},
["重力核心"] = {
92075,
},
["Firing Squad Completion Event"] = {
92082,
},
["疫病气体"] = {
262252,
},
["恩赐"] = {
92085,
92089,
},
["Lifebinder Foci - Off"] = {
92092,
},
["复仇之眼"] = {
92094,
92096,
},
["死亡之河"] = {
92104,
},
["鲁莽残杀"] = {
92108,
},
["Lifebinder Foci - Red"] = {
92109,
},
["邪恶导体已连接"] = {
92110,
},
["Lifebinder Foci - Twilight"] = {
92115,
},
["邪恶意图"] = {
92124,
92349,
},
["扭曲"] = {
92126,
92351,
300310,
1295381,
1295383,
},
["召唤伊瑟拉"] = {
92130,
99881,
189243,
189792,
189795,
189994,
},
["生命之环准备"] = {
92132,
},
["召唤亚罗德"] = {
92133,
},
["Summon Presence of Cenarius"] = {
92136,
},
["蠕行之爪"] = {
92137,
},
["召唤戈德林"] = {
92138,
},
["阿穆纳伊之杖"] = {
92139,
},
["召唤艾维娜"] = {
92140,
},
["Summon - Farson Prisoner"] = {
92141,
},
["召唤暮光巨龙"] = {
92142,
},
["Quality Construction: Oil Leak"] = {
92143,
},
["圣甲虫风暴坠饰"] = {
92145,
},
["Alexstrasza Humanoid Transform"] = {
92147,
},
["阿兹亚基节杖"] = {
92148,
},
["Mole Machine Anim"] = {
92149,
},
["Cenarius Event Master"] = {
92151,
},
["Forcecast Cenarius Event Master"] = {
92152,
},
["Cancel Phase - Zone-Specific 02"] = {
92156,
},
["种植南瓜炸弹"] = {
92157,
},
["回复全部法力值"] = {
92158,
},
["皮普的挖掘机驾驶"] = {
92160,
92161,
92247,
},
["热风弯刀"] = {
92163,
},
["硬化之壳"] = {
92166,
128406,
144203,
240315,
256069,
265169,
330500,
366202,
389258,
389271,
423323,
},
["Save Current HP"] = {
92167,
},
["孩童皇帝的戒指"] = {
92168,
},
["噩梦烈火"] = {
92169,
},
["Set Saved HP"] = {
92170,
},
["蟹化适性"] = {
92174,
},
["凯伦的人形变身"] = {
92178,
},
["铅锡护甲"] = {
92179,
92184,
},
["Apply Quest Invis Zone 26"] = {
92181,
},
["Detect: Quest Invis Zone 26"] = {
92183,
},
["剑圣"] = {
133969,
202628,
202631,
202633,
},
["Force Ride to Blackrock"] = {
92204,
},
["角斗士"] = {
92205,
92208,
},
["Summon - Farson Horse"] = {
92206,
},
["冰锥瞄准"] = {
92210,
},
["制造畸形体"] = {
92228,
},
["Cosmetic - Yellow Arrow (Mod Aura Vision 1)"] = {
92230,
},
["地壳漂移"] = {
92233,
},
["虫群翻涌"] = {
92235,
92355,
},
["召唤塔琳德拉光环"] = {
92237,
},
["召唤塔琳德拉"] = {
92238,
99021,
},
["塔琳德拉守卫光环"] = {
92239,
},
["生命的召唤"] = {
92249,
},
["水晶风暴"] = {
92251,
92265,
92301,
92305,
92306,
},
["力量 90"] = {
92252,
},
["力量 70"] = {
92253,
},
["韧性提高400"] = {
92254,
},
["敏捷 90"] = {
92257,
},
["敏捷 70"] = {
92258,
},
["皮普的多功能潜水盔"] = {
92263,
},
["冰霜宝珠"] = {
92267,
92269,
92270,
92302,
95883,
},
["瑟里尔之击"] = {
92280,
},
["召唤Statue Stalker"] = {
92281,
},
["Quest Bang"] = {
92282,
96766,
134265,
},
["Flag Night Elf Class Skill Tracker Quest"] = {
92298,
},
["死亡之翼的火墙"] = {
92304,
},
["团队嘲讽"] = {
92308,
356469,
},
["死亡之翼现身"] = {
92313,
},
["膜拜已关联"] = {
92314,
},
["应急小马泳圈"] = {
92335,
465122,
465123,
},
["Player Summon Camel Aura"] = {
92323,
},
["召唤骆驼"] = {
92324,
},
["召唤队长"] = {
92338,
},
["得到绞杀藤种籽"] = {
92339,
},
["随机种植绞杀藤"] = {
92340,
},
["召唤塞纳留斯"] = {
92347,
},
["Forcecast Summon Cenarius"] = {
92352,
},
["Forcecast Summon Cyclone"] = {
92354,
},
["Transform Meat"] = {
92365,
},
["保护阿莱克丝塔萨"] = {
92367,
},
["召唤布莱恩"] = {
92368,
268376,
268377,
285073,
},
["The Heart of the Matter Accept"] = {
92369,
},
["Orc Carrying Horde Crate"] = {
92372,
},
["生命光束"] = {
92374,
},
["飓风效果"] = {
92377,
},
["骑乘熔岩载具"] = {
92378,
92379,
},
["+5k Baradin's Wardens"] = {
92385,
},
["-5k Baradin's Wardens"] = {
92386,
},
["Curing Ivveron"] = {
92388,
},
["Cosmetic - Loot Sparkles (3.00)"] = {
92406,
},
["塔琳德拉的自然传送"] = {
92420,
},
["熔火岩浆"] = {
92424,
},
["得到冻结草种子"] = {
92434,
},
["随机种植冻结草"] = {
92435,
},
["熔岩陷阱投掷到位"] = {
92438,
},
["种植冻结草"] = {
92440,
},
["Cenarius Entrance Dummy"] = {
92444,
},
["强制施放熔岩陷阱投掷"] = {
92489,
},
["死亡光束"] = {
92515,
134223,
134233,
136172,
136173,
282702,
},
["Sonar Pulse Trigger"] = {
92519,
},
["伊瑟拉变形"] = {
92540,
374106,
374110,
374113,
374114,
},
["声纳炸弹"] = {
92557,
},
["噩梦减速"] = {
92559,
},
["噩梦光环"] = {
92563,
92565,
92566,
92567,
92568,
208474,
212515,
212521,
},
["取消埃沃隆模块光环视象"] = {
92570,
},
["火炮致命火力状态"] = {
92574,
},
["Quest - Break Icicle"] = {
92577,
},
["通往安多哈尔的传送门"] = {
92580,
92581,
},
["召唤托尔托拉"] = {
92582,
},
["取消噩梦光环"] = {
92583,
},
["取消噩梦光环（格拉布托克）"] = {
92584,
},
["取消噩梦光环（妖术）"] = {
92585,
},
["取消噩梦光环（机械）"] = {
92586,
},
["取消噩梦光环（撕心狼）"] = {
92587,
},
["召唤通往安多哈尔的传送门"] = {
92590,
92591,
},
["Forcecast Summon Tortolla"] = {
92592,
},
["巨人劈砍"] = {
92593,
},
["Start Over"] = {
92595,
},
["重获法力"] = {
92596,
},
["噩梦终结"] = {
92603,
},
["肾上腺素"] = {
92604,
93822,
97238,
185997,
235667,
262200,
},
["制造憎恶"] = {
92606,
},
["摧毁护盾"] = {
92607,
138903,
},
["取消噩梦药剂"] = {
92609,
},
["战斗药锅"] = {
92612,
92635,
92645,
},
["Pebble守卫光环"] = {
92613,
},
["召唤执行者"] = {
92616,
},
["召唤血巫师"] = {
92617,
},
["召唤暗影守卫"] = {
92618,
},
["背砍"] = {
92619,
159796,
206867,
},
["背砍目标确定"] = {
92620,
},
["死亡利刃"] = {
92622,
},
["Life Savings: Last Chance Yacht Boarding Mortar - Cover"] = {
92629,
},
["搏命登艇迫击炮"] = {
92633,
},
["大号战斗药锅"] = {
92652,
92654,
},
["Player Summon Gyrocopter Aura"] = {
92675,
93052,
},
["Abandon Vehicle"] = {
92678,
159424,
161563,
165117,
169643,
182693,
},
["探索者"] = {
92682,
},
["纠缠！"] = {
92685,
},
["Full Ride Credit"] = {
92686,
},
["布雷"] = {
92696,
},
["Everything But the Kitchen Sink: Storm Hammer Toss"] = {
92705,
},
["Summon Imp Portal"] = {
92707,
},
["Summon Imp Missile"] = {
92708,
92709,
},
["消散冲刺"] = {
92711,
},
["Tentacle One"] = {
92718,
},
["Tentacle Two"] = {
92719,
},
["触发底部轰击"] = {
92750,
},
["触发顶部轰击"] = {
92751,
},
["制造看守者斯蒂沃特"] = {
92767,
},
["召唤Alabster水晶"] = {
92791,
},
["暗影之雾"] = {
92792,
102054,
126433,
},
["卡拉兹加农炮"] = {
92793,
},
["灵魂交换"] = {
312084,
312087,
312088,
347655,
},
["利爪狂舞"] = {
92796,
97776,
97777,
147557,
147558,
147559,
147560,
219858,
219859,
317846,
317847,
454367,
454370,
1320835,
1320837,
},
["勘测精通"] = {
92806,
92807,
92808,
92809,
92810,
92811,
92812,
},
["制造电池"] = {
92816,
},
["召唤天青石水晶"] = {
92817,
},
["召唤紫水晶"] = {
92818,
},
["召唤血榴石水晶"] = {
92819,
},
["炸弹滴答声"] = {
92825,
},
["饮下黑瓶中液体"] = {
92828,
},
["投掷黑瓶"] = {
92837,
},
["Quest Invis 24"] = {
92836,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Food Container"] = {
92845,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Fuelcell"] = {
92846,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Kaja'Cola Can"] = {
92847,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Pool Pony"] = {
92848,
},
["Everything But the Kitchen Sink: NPC Fire Stuff - Tire"] = {
92849,
},
["秘密行动"] = {
92857,
253963,
},
["放置方尖碑"] = {
92862,
93023,
93024,
93025,
93030,
},
["方尖碑"] = {
92871,
},
["进攻创造者"] = {
92902,
},
["疯狂眼镜"] = {
92906,
},
["Ping Brann"] = {
92911,
},
["终结强击"] = {
92918,
},
["召唤朱红先锋"] = {
92932,
},
["残忍劈砍"] = {
92933,
152043,
169783,
306694,
306695,
306697,
1232216,
},
["强猛冲撞"] = {
92935,
},
["Pebble Escort Credit"] = {
92936,
},
["硬茧"] = {
92937,
},
["细剑疾刺"] = {
92945,
},
["Ping Brann 03"] = {
92992,
95915,
},
["生命值触发"] = {
93006,
},
["Lightning Impact State"] = {
93021,
},
["Halls of Origination Completion Event"] = {
93026,
},
["召唤暮光戒哨"] = {
93029,
93034,
93035,
},
["疫病气息"] = {
315077,
},
["Turn into Invisible Camera"] = {
93066,
},
["Get Our Boys Back Dummy"] = {
93072,
},
["艾露恩圣水"] = {
93073,
},
["神怪低语"] = {
93075,
},
["托维尔的秘密"] = {
93076,
},
["建筑师地图"] = {
93077,
},
["蛮锤的复仇"] = {
93078,
},
["黑铁应急方案"] = {
93080,
},
["Launch Quest Aura"] = {
93081,
93216,
97328,
111623,
281530,
281531,
349791,
},
["削弱棒击"] = {
93082,
},
["布尔吉·黑心的海盗帽"] = {
93083,
},
["掘地前往暗炉城"] = {
93084,
93087,
},
["掘地前往住宅区"] = {
93085,
93088,
},
["掘地前往入口"] = {
93086,
93089,
},
["绑在椅子上"] = {
93090,
},
["获得肥料"] = {
93100,
},
["制造肥料"] = {
93102,
},
["隐身和潜行探测"] = {
93105,
},
["暮光文件"] = {
93167,
},
["Cosmetic - Stun Permanent (Freeze Anim - other)"] = {
93199,
110550,
},
["光之拥抱"] = {
239646,
247237,
},
["无的放矢"] = {
93224,
},
["濒死之息"] = {
270723,
277944,
},
["铁桶头"] = {
93230,
},
["踢打"] = {
93235,
},
["铁桶"] = {
93236,
},
["Dormus Hold Camels Anim"] = {
93237,
},
["肠道泄漏"] = {
93244,
},
["骆驼冲撞"] = {
93249,
93252,
},
["制造方尖碑"] = {
93253,
},
["Completion Event - Alliance"] = {
93268,
},
["Hunter Pet Exotic Marker (DND)"] = {
93273,
},
["召唤泰勒"] = {
93274,
125942,
130522,
150556,
},
["Ping Gilnean Crow"] = {
93275,
},
["火焰护罩"] = {
93276,
},
["召唤纳兹戈林"] = {
93300,
125717,
130962,
131468,
221766,
444252,
454392,
},
["Completion Event - Horde"] = {
93302,
},
["蒸发"] = {
141507,
250847,
437450,
450853,
461542,
464311,
464315,
464320,
},
["Fargo Flintlocke Quest Invis A"] = {
93307,
},
["Fargo Flintlocke Quest Invis B"] = {
93308,
},
["Flintlocke in Harbor A (Prelude)"] = {
93309,
},
["Flintlocke in Harbor B (Seaplane)"] = {
93310,
},
["Anim Kit - Injured Orc"] = {
93314,
},
["Summon Spiked Tentacle Trigger"] = {
93315,
},
["召唤尖刺触须"] = {
93316,
93317,
},
["召唤弗林特洛克的海上飞机"] = {
93320,
},
["Summon Gyrocopter Exit Taxi"] = {
93323,
},
["Cosmetic - Stand Variation 2"] = {
93324,
},
["土埋"] = {
93327,
},
["熊之怒吼"] = {
93330,
},
["寒冰包裹"] = {
93335,
203218,
388858,
},
["燃烧结界"] = {
93336,
273533,
},
["大摇大摆"] = {
93338,
},
["Zuni Lvl 1 Trigger Aura"] = {
93342,
},
["After-Market Burners"] = {
93346,
},
["Open Tesseract Effect"] = {
93361,
},
["Tesseract Arc"] = {
93369,
},
["眩晕计时光环"] = {
93374,
},
["控制恶魔"] = {
93375,
93376,
},
["暮光喷发"] = {
93378,
},
["See Tower Portal"] = {
93380,
},
["Teleport to New Twilight Highlands Start"] = {
93390,
},
["坠毁的海上飞机FX"] = {
93393,
},
["Closed Tesseract Effect"] = {
93394,
},
["[DND] Love Heart - Generic"] = {
93397,
389296,
},
["Make Transparent"] = {
93403,
},
["Teleport Away"] = {
93416,
},
["道德楷模"] = {
93417,
93418,
},
["Update Zone Auras"] = {
118854,
245418,
259321,
269632,
306576,
309742,
309743,
344330,
},
["Umbranse Arc"] = {
93427,
},
["Umbranse State"] = {
93429,
},
["潜地攻击"] = {
361873,
},
["矮人婴儿短袜"] = {
93440,
},
["艾露恩坠饰项链"] = {
93441,
},
["化石树木碎片"] = {
93442,
},
["奇特的绒毛蠕虫"] = {
93443,
},
["精致的血顶餐具"] = {
93444,
},
["复活亡灵"] = {
93446,
229302,
},
["Summon Risen Dead"] = {
93447,
},
["Given Right Click Instruction"] = {
93450,
},
["Offhand Book Visual"] = {
93451,
},
["整理遗骸：生成遗骸"] = {
93455,
},
["复活亡灵变形"] = {
93460,
},
["兰德鲁的小拆"] = {
93461,
},
["Cosmetic - Shoot Bow"] = {
93465,
166682,
205562,
433191,
433542,
1241421,
1241423,
1241935,
1250395,
1254963,
1277984,
1303838,
},
["Camel Dust Transform"] = {
93470,
},
["Cosmetic - Shoot"] = {
93474,
168050,
},
["播放影片"] = {
93477,
},
["反步兵突击炮"] = {
93478,
},
["顶撞"] = {
93492,
},
["Cosmetic - Throw Axe"] = {
93496,
},
["泡沫冲击"] = {
93498,
},
["束缚烈焰"] = {
204142,
},
["海中逃脱"] = {
93504,
},
["Eoin's Keg"] = {
93503,
},
["Cannon Camera"] = {
93522,
},
["Summon Possessed Moore Gryphon"] = {
93523,
},
["赤红碾压"] = {
93524,
},
["水晶投掷"] = {
93525,
93526,
193128,
408541,
408542,
408550,
},
["赤红地震"] = {
93528,
93529,
},
["红宝石充能"] = {
93531,
},
["碎石割裂"] = {
93540,
},
["碎石护盾"] = {
93541,
},
["冰块割裂"] = {
93548,
93549,
},
["暮光飞行军的愤怒"] = {
93554,
},
["Forcecast Cannon Camera"] = {
93555,
},
["岩石地幔"] = {
94965,
},
["制造神秘毒剂"] = {
93562,
93563,
93695,
},
["机械爆炸"] = {
93569,
300092,
403636,
},
["催化毒液"] = {
93594,
},
["Summon Frost Instruction Bunny"] = {
93577,
},
["时间之沙"] = {
93579,
105215,
373770,
373771,
373921,
374224,
374228,
374334,
374844,
374845,
374847,
395153,
413525,
413566,
414914,
414915,
},
["Punting Season: Turtled Anim Kit"] = {
93588,
},
["Punting Season: Summon Punted Turtle"] = {
93591,
},
["犰狳怒火"] = {
93595,
93596,
},
["放下海龟"] = {
93593,
},
["尖刺冲锋"] = {
93598,
},
["Summon Fire Instruction Bunny"] = {
93601,
},
["Summon Shadow Instruction Bunny"] = {
93602,
},
["Summon Arcane Instruction Bunny"] = {
93603,
},
["踢海龟"] = {
93604,
},
["大型冲击波"] = {
93610,
93760,
148810,
148815,
},
["黑色气息"] = {
94633,
},
["魅惑凝视"] = {
93620,
94663,
94664,
94682,
},
["淤血"] = {
93622,
194038,
197863,
210706,
214424,
256077,
263861,
270139,
272441,
273436,
319127,
328904,
328940,
},
["婚礼赞美诗"] = {
93653,
93715,
},
["完全凝固!"] = {
93660,
},
["召唤幼龙"] = {
93679,
105748,
105749,
105750,
105916,
108584,
108650,
108651,
212603,
212604,
296120,
316728,
319269,
},
["Two Tents Completion Event"] = {
93684,
},
["邪恶能量"] = {
93686,
93730,
},
["不忠之盾"] = {
93693,
196187,
},
["Generic Quest Invisibility 29 (Vehicle)"] = {
93696,
},
["召唤嗜血食尸鬼"] = {
93707,
93709,
93714,
93727,
},
["毁灭痛苦"] = {
101258,
265148,
273045,
329183,
},
["Shredder Round, NPC"] = {
93724,
},
["传送至诅咒之地"] = {
93726,
93733,
},
["重踏"] = {
93738,
},
["胖虫先生"] = {
93748,
},
["鹿肉干"] = {
93741,
},
["力量符文卷轴"] = {
93743,
},
["胖虫先生之跃"] = {
93746,
},
["Explosive Sheep State"] = {
93751,
},
["巨石碾压"] = {
93752,
93754,
96834,
107596,
107597,
107629,
172722,
176228,
357697,
441926,
},
["掠天之爪"] = {
93756,
},
["驯服骆驼"] = {
93759,
},
["古加尔之拳"] = {
93764,
},
["霜之祈祷"] = {
93781,
},
["制造注能酒杯"] = {
93785,
},
["风之祈祷"] = {
93788,
},
["土之祈祷"] = {
93792,
},
["缓落"] = {
131962,
131963,
231618,
232040,
245070,
245076,
296422,
302369,
339159,
359746,
360328,
360329,
362661,
382692,
384053,
408948,
423817,
439802,
1214512,
1282489,
},
["注能酒杯"] = {
93793,
},
["暗影祈祷"] = {
93798,
},
["击打龙喉战鼓"] = {
93800,
},
["吹响蛮锤号角"] = {
93801,
},
["摔落猛袭"] = {
93802,
},
["Stone Dragon Dismount Me Ping"] = {
93803,
},
["Stone Drake Dismount Me Ping Aura"] = {
93804,
},
["泡泡"] = {
168922,
411145,
411168,
411169,
421484,
439954,
452485,
463209,
463233,
},
["古加尔的祝福"] = {
93835,
94491,
},
["压扁蘑菇"] = {
93839,
},
["重踩蘑菇"] = {
93840,
},
["取笑蘑菇"] = {
93842,
},
["嘲弄蘑菇"] = {
93845,
},
["对蘑菇大哭"] = {
93846,
},
["逃离蘑菇"] = {
93847,
},
["攻击蘑菇"] = {
93848,
},
["跃向蘑菇"] = {
93849,
},
["引爆蘑菇"] = {
93850,
},
["捣碎蘑菇"] = {
93851,
},
["召唤盲眼守卫奥杜的灵魂"] = {
93858,
93860,
1217426,
1217444,
},
["Update Zone Auras and Phase Shift"] = {
93862,
105318,
108387,
120004,
129394,
193815,
225956,
},
["DGK String Placeholder"] = {
93865,
93866,
93867,
93868,
93869,
93870,
93871,
93872,
93873,
93874,
93875,
93876,
93877,
93878,
93879,
93880,
93881,
93882,
93883,
93884,
93885,
93886,
93887,
93888,
93889,
93890,
93891,
93892,
93893,
93894,
},
["召唤狼王南杜斯的灵魂"] = {
93895,
93897,
},
["AODR: Teleport to Morgan's Vigil"] = {
93898,
},
["AODR: Teleport to Flame Crest"] = {
93900,
},
["AODR: Teleport Back Master"] = {
93901,
},
["AODR: Force Teleport Back"] = {
93902,
},
["Dummy Self"] = {
93903,
93904,
93905,
93906,
93907,
93908,
93909,
93910,
93911,
93912,
93913,
93915,
93916,
93917,
93918,
93919,
163887,
182735,
187439,
187686,
},
["鬼灵冲锋"] = {
93914,
227365,
227367,
227587,
306818,
306823,
},
["召唤屠夫拉佐克劳的灵魂"] = {
93922,
93923,
},
["召唤雷希戈尔的灵魂"] = {
93926,
93929,
1217425,
1217443,
},
["鬼灵抓咬"] = {
93928,
93930,
},
["回复法力"] = {
93933,
},
["战斗饮剂"] = {
93935,
},
["Ignition Completion Aura"] = {
93939,
},
["Teleport Player to Harrison"] = {
93943,
},
["Reverse Cast Ride S2 (DEMON CREATOR)"] = {
93945,
101335,
},
["Quill State"] = {
93946,
},
["自我定身"] = {
93960,
106649,
106741,
106822,
110521,
112080,
355868,
364535,
383027,
447431,
468674,
1222990,
1291369,
},
["僵尸咆哮"] = {
93961,
},
["食尸鬼咆哮"] = {
93962,
},
["憎恶咆哮"] = {
93963,
},
["首领低吼"] = {
93965,
},
["超级僵尸咆哮"] = {
93966,
},
["太阳光"] = {
93968,
},
["除草机启动声音（DND）"] = {
93969,
},
["向日葵 (DND)"] = {
93971,
},
["Summon Clone"] = {
93976,
94243,
94273,
94537,
94573,
97244,
97631,
98068,
98572,
99810,
99872,
171732,
},
["召唤司克诺兹"] = {
93979,
94395,
},
["Summon Menacing Emissary 00"] = {
93980,
},
["Summon Menacing Emissary 01"] = {
93981,
94333,
},
["Firing Squad Initialize"] = {
93984,
},
["迎头痛击"] = {
93985,
106839,
142657,
221514,
259478,
292596,
292598,
292599,
314330,
},
["Update Phase DEMON CREATOR"] = {
93997,
},
["Ping All Actors"] = {
93999,
97412,
97666,
97931,
98155,
102785,
},
["Dragon Smoke"] = {
94004,
},
["Dragon Transform"] = {
94005,
307024,
},
["Dragon Transform Aura"] = {
94008,
94094,
},
["特技"] = {
422318,
422319,
},
["Summon Harrison Swing Vehicle"] = {
94023,
},
["Reverse Cast Ride Seat 1 (CURRENT TARGET)"] = {
94024,
212965,
},
["Highlight (DND)"] = {
94025,
},
["Dust Explosion"] = {
94026,
},
["Beehive State"] = {
94029,
},
["Summon Schnottz Knockback Vehicle"] = {
94031,
},
["Quest Kill Credit (DND)"] = {
94033,
94035,
94036,
94040,
125192,
125253,
127427,
127428,
127429,
127430,
127431,
127432,
127453,
127472,
140169,
176806,
176814,
176815,
176816,
176817,
176818,
176819,
176820,
},
["投掷司克诺兹的枪"] = {
94039,
},
["Lady Lala's Vestaments"] = {
94048,
},
["Security Alert Initialize"] = {
94054,
},
["Player Summon Scene"] = {
94057,
94135,
94196,
94240,
94280,
94543,
94595,
98097,
102838,
},
["Summon Camera Target Bunny"] = {
94059,
94143,
94192,
},
["Summon Overseer"] = {
94060,
},
["Mod Aura Vision, Quest Zone-Specific 02"] = {
94062,
},
["Security Alert Phase Aura"] = {
94063,
},
["蜜蜂！"] = {
94064,
189909,
426710,
428753,
441137,
441185,
442054,
1255243,
},
["Reverse Cast Ride S4 (DEMON CREATOR)"] = {
94065,
98816,
},
["Summon Elite 01"] = {
94071,
},
["Player Summon Scene 02"] = {
94072,
102849,
},
["Ping Myzerian"] = {
94076,
},
["召唤麦泽利安"] = {
94080,
94153,
},
["Teleport Camera 01"] = {
94096,
94279,
},
["Stay Chill Achievement Credit"] = {
94119,
},
["Sharpbeak Taxi - Jintha'Alor to Camp"] = {
94120,
},
["Hittin Ya (15 Seconds)"] = {
94131,
94132,
243593,
},
["Obelisk Explosion Initialize"] = {
94133,
},
["Shoot [TXT - Do not localize]"] = {
94142,
},
["成就失败"] = {
94148,
278726,
},
["Summon Twilight Fiend Summon"] = {
94149,
},
["Summon Twilight Fiend Periodic Trigger"] = {
94150,
},
["流水合剂"] = {
94162,
},
["取消末日信使"] = {
94161,
},
["Create Elemental Fire for the Soul"] = {
94163,
},
["Create What Does the End..."] = {
94164,
},
["Create Finding Security and Comfort..."] = {
94166,
},
["Force Cast Create Elemental Fire for the Soul"] = {
94167,
},
["Force Cast Create What Does the End..."] = {
94168,
},
["Force Cast Create Finding Security and Comfort..."] = {
94169,
},
["抓住耐普图隆"] = {
94170,
94171,
},
["Explosion (Fire) (Enormous)"] = {
94174,
},
["Summon Explosion Bunny 07"] = {
94178,
},
["Summon Explosion Bunny 08"] = {
94179,
},
["Summon Explosion Bunny 09"] = {
94180,
},
["Summon Explosion Bunny 10"] = {
94181,
},
["Summon Explosion Bunny 11"] = {
94182,
},
["Quest Invisibility Detection 23 SPECIAL"] = {
94184,
},
["Cancel See Invis 24"] = {
94185,
},
["Special Helmet"] = {
94186,
},
["传送至阿尔萨斯"] = {
94187,
},
["Schnottz So Fast Initialize"] = {
94188,
},
["Krazzworks Ground Blackout"] = {
94191,
},
["Summon Zeppelin Camera Bunny"] = {
94193,
},
["Summon Reprisal Zeppelin"] = {
94194,
},
["Reprisal Zeppelin Aura Timer"] = {
94195,
},
["Zeppelin Visual Aura"] = {
94197,
},
["Player Summon Scene 01"] = {
94202,
},
["Lunge Animation [INTERNAL ONLY]"] = {
94204,
},
["Attack Animation [INTERNAL ONLY]"] = {
94205,
},
["Twilight Skies: Engine Startup Sound"] = {
94206,
},
["Emote State: Fall"] = {
94208,
},
["Twilight Skies: Engine Loop Sound"] = {
94209,
},
["Twilight Skies: Engine Loop Sound - Zep 2"] = {
94212,
},
["Twilight Skies: Engine Loop Sound - Zep 3"] = {
94213,
},
["Grow"] = {
94214,
120782,
259010,
},
["Cancel Wedding Auras"] = {
94216,
},
["Twilight Skies: Main Squadron Loop Sound"] = {
94217,
},
["Grit's Flamethrower Backpack"] = {
94218,
},
["Twilight Skies: Main Squadron Veer Away Sound"] = {
94219,
},
["Twilight Skies: Left Squadron Loop Sound"] = {
94220,
},
["Twilight Skies: Right Squadron Loop Sound"] = {
94221,
},
["Generic Quest Invisibility 26"] = {
94222,
},
["Generic Quest Invisibility 25"] = {
94223,
},
["Generic Quest Invisibility 24"] = {
94224,
},
["Twilight Skies: Zep Ambient Loop Sound"] = {
94225,
},
["See Quest Invis 26"] = {
94226,
115449,
},
["See Quest Invis 27"] = {
94227,
115448,
123317,
},
["See Quest Invis 28"] = {
94228,
115447,
},
["See Calen at Circle of Life [INTERNAL ONLY]"] = {
94231,
},
["Summon Calen [INTERNAL ONLY]"] = {
94232,
94327,
95196,
},
["Summon Possessed Firebeard Gryphon, Boss Exit"] = {
94234,
},
["Forcecast Servias Windterror Exit"] = {
94235,
},
["Sentinel's Game: Bunny Beam"] = {
94236,
},
["Do It By Hand Initialize"] = {
94237,
},
["Charged Stormhammer Boss Emote"] = {
94241,
},
["Summon Camera Target"] = {
94242,
101900,
108992,
109917,
110989,
111188,
111257,
},
["Summon Funeral Event Camera [INTERNAL]"] = {
94244,
},
["Gilneas Funeral Custom Ride [INTERNAL]"] = {
94245,
},
["Summon Genn [INTERNAL]"] = {
94246,
},
["Forcecast Summon Genn [INTERNAL]"] = {
94247,
},
["See Invis 25"] = {
94248,
97039,
97041,
109242,
109249,
},
["Gilneas Funeral Camera Channel - LAB [INTERNAL]"] = {
94251,
},
["Summon Crowley [INTERNAL]"] = {
94252,
},
["Forcecast Summon Crowley [INTERNAL]"] = {
94253,
},
["Summon Lorna [INTERNAL]"] = {
94254,
},
["Forcecast Summon Lorna [INTERNAL]"] = {
94255,
},
["Summon Clone [INTERNAL]"] = {
94256,
},
["Forcecast Summon Clone [INTERNAL]"] = {
94257,
},
["Small Threat Towards Ambushers"] = {
94258,
},
["Funeral Exit Spell [INTERNAL]"] = {
94260,
},
["Summon Sun's Radiance [INTERNAL]"] = {
94261,
},
["Summon Cinematic Fight [INTERNAL ONLY]"] = {
94263,
},
["Altar of Shadow State"] = {
94265,
},
["Vile Fin Guardian Aura"] = {
94266,
},
["Temple of Uldum Initialize"] = {
94267,
},
["Twilight Skies: Engine Out-of-Control Start Sound"] = {
94268,
},
["Altar of Air State"] = {
94269,
},
["Altar of Flame State"] = {
94271,
},
["Altar of Frost State"] = {
94272,
},
["Twilight Skies: Explosion Sound"] = {
94274,
},
["Altar of Earth State"] = {
94275,
},
["Twilight Skies: Engine Out-of-Control Loop Sound"] = {
94277,
},
["Twilight Skies: Klaxon Loop Sound"] = {
94278,
},
["Twilight Skies: Dragon Attack Sound"] = {
94290,
},
["Teleport Actor"] = {
94291,
},
["Twilight Skies: Deathwing Aggro Sound"] = {
94292,
},
["变身形态"] = {
94293,
97709,
},
["Summon Camera Target Bunny [INTERNAL ONLY]"] = {
94295,
},
["Frost Port"] = {
94296,
},
["Air Port"] = {
94298,
},
["Fire Port"] = {
94299,
},
["Earth Port"] = {
94300,
},
["Teleport to Cutscene [INTERNAL ONLY]"] = {
94301,
},
["See Coffer and Schnottz"] = {
94304,
},
["Twilight Skies: Dragon Attacks Zeppelin Sound"] = {
94308,
},
["Twilight Skies: Dragon Attacks Zeppelin Breath Sound"] = {
94309,
},
["Golden Orb Visual"] = {
94316,
},
["制造滑刃之魅"] = {
94325,
},
["制造滑刃三叉戟"] = {
94326,
},
["Coffer Sparkle, Large"] = {
94329,
},
["Coffer Sparkle"] = {
94330,
},
["Summon Schnottz Balloon"] = {
94332,
},
["Summon Menacing Emissary 02"] = {
94334,
},
["Deathwing Aflame [INTERNAL ONLY]"] = {
94341,
},
["Summon Alexstrasza [INTERNAL ONLY]"] = {
94344,
95195,
},
["Forcecast Phase Shift 2: Intro Cave, Self"] = {
94346,
},
["Cancel Spirit Vision, Self"] = {
94347,
},
["Mirror Image Aura [INTERNAL ONLY]"] = {
94348,
},
["Summon Drake Double [INTERNAL ONLY]"] = {
94350,
},
["Summon Player Stunt Double [INTERNAL ONLY]"] = {
94351,
95198,
},
["Summon Brann Bunny"] = {
94352,
},
["[DND] 急救"] = {
94355,
},
["Creature Sparkles (Bigger)"] = {
94357,
},
["Trogg Kill Credit"] = {
94359,
},
["Twilight Minion Kill Credit"] = {
94360,
},
["Forcecast Trogg Kill Credit"] = {
94361,
},
["Summon Alexstrasza Voice Bubble [INTERNAL ONLY]"] = {
94362,
},
["Summon Cofffer Bunny"] = {
94363,
},
["Forcecast Twilight Minion Kill Credit"] = {
94364,
},
["<INTERNAL>Unlimited Potential: Cage"] = {
94365,
},
["<INTERNAL>Unlimited Potential: Boss Whisper to Tap List"] = {
94367,
},
["Banish State Large Yellow"] = {
94368,
},
["Coffer of Promise Beam"] = {
94392,
},
["Fade to Black - DGK [INTERNAL ONLY]"] = {
94394,
},
["<INTERNAL>Put it On: Reverse Cast Ride"] = {
94397,
},
["Creator Summon Schnottz"] = {
94398,
},
["<INTERNAL>Skullcrusher the Mountain: Reverse Cast Ride"] = {
94422,
},
["Banish State Small Yellow"] = {
94424,
94602,
},
["<INTERNAL>Skullcrusher the Mountain: Fade to Black"] = {
94425,
},
["Coffer Beam Death"] = {
94426,
},
["Wild Camel Master Script"] = {
94429,
},
["被抓获的野骆驼"] = {
94431,
94432,
94435,
94436,
94437,
94438,
},
["Schnottz to Skeleton Transform"] = {
94433,
},
["Brann Transform"] = {
94434,
},
["Update Phase Shift (Current Target) and Zone Aura (Demon Creator)"] = {
94440,
},
["Twilight Speech Linked Aura [INTERNAL]"] = {
94441,
},
["炮艇传送门"] = {
94442,
},
["Arrival of the Naaru - summon naaru"] = {
94443,
},
["Arrival of the Naaru - summon visual"] = {
94444,
},
["Summon Warlord Krogg"] = {
94446,
},
["Deathwing Massive Crash [INTERNAL ONLY]"] = {
94448,
},
["制造地之石板"] = {
94449,
},
["Force Cast Create Tablets of Earth"] = {
94450,
},
["制造火之石板"] = {
94451,
},
["Force Cast Create Tablets of Fire"] = {
94452,
},
["召唤马迪亚斯·肖尔"] = {
94461,
},
["Force Cast Inspect Waiting Citizen"] = {
94464,
},
["Brew Barrel Aura Canceller"] = {
94465,
},
["Stun-Kneel (Skullcrusher)"] = {
94469,
},
["替换新兵之袍"] = {
94470,
},
["Dead Tentacle"] = {
94479,
},
["See Alexstrasza at Grim Batol [INTERNAL ONLY]"] = {
94480,
},
["Ulthok VO"] = {
94481,
94483,
94484,
},
["I am a Worgen Minecart [INTERNAL ONLY]"] = {
94489,
},
["Ride Vehicle: Tentacle of Iso'rath"] = {
94496,
},
["摧毁新兵之袍"] = {
94497,
},
["Forcecast Iso'rath Tentacle Grab"] = {
94498,
},
["Iso'rath Tentacle Exit Path"] = {
94499,
},
["Forcecast Iso'rath Tentacle Exit"] = {
94500,
},
["召唤蛮锤号角"] = {
94502,
},
["Coffer Activation Visual"] = {
94503,
},
["Play Gilneas Finale C [INTERNAL]"] = {
94504,
},
["Play Gilneas Finale D [INTERNAL]"] = {
94505,
},
["Play Gilneas Finale E [INTERNAL]"] = {
94506,
},
["Play Hyjal Intro Flight A [INTERNAL]"] = {
94508,
},
["Play Hyjal Intro Flight B [INTERNAL]"] = {
94509,
},
["Play Hyjal Intro Flight C [INTERNAL]"] = {
94510,
},
["Play Hyjal Intro Flight D [INTERNAL]"] = {
94511,
},
["Green Fuelbot Transform"] = {
94513,
},
["Forcecast Iso'rath Fall Aura, Master"] = {
94515,
},
["Clean Up Toxic Pool (2)"] = {
94516,
},
["Cancel Kristoff Aura"] = {
94522,
},
["Smoke - Dragon Corpse"] = {
94523,
},
["Tentacle Stomach Ground Effects"] = {
94524,
},
["Despawn Goblin Surveyor"] = {
94526,
},
["Cancel Detect: Quest Invis Zone 1"] = {
94529,
},
["Cancel Detect: Quest Invis Zone 2"] = {
94530,
},
["Cancel Detect: Quest Invis Zone 3"] = {
94531,
},
["Cancel Detect: Quest Invis Zone 4"] = {
94532,
},
["Voluntary Exit"] = {
94533,
94545,
94668,
97405,
102783,
},
["Update Phase Shift (Self) and Zone Aura (Demon Creator)"] = {
94535,
},
["召唤约克的直升机"] = {
94538,
},
["Summon Flare Bunny 01"] = {
94539,
},
["Summon Flare Bunny 02"] = {
94540,
},
["Summon Flare Bunny 03"] = {
94541,
},
["Three if by Air Initialize"] = {
94542,
},
["约克的信号弹"] = {
94544,
},
["Quest Abandon Aura"] = {
94547,
},
["等离子失效！"] = {
94549,
},
["Holy Light Targeting"] = {
94556,
},
["点我"] = {
94557,
94558,
95514,
95527,
110468,
110469,
127931,
},
["静电聚合器"] = {
95703,
},
["召唤龙喉战鼓"] = {
94560,
},
["Heal Targeting"] = {
94561,
},
["Dummy Aura"] = {
94562,
156603,
156897,
157433,
165023,
165024,
165029,
165030,
181028,
181041,
206717,
229674,
231051,
254798,
271315,
284239,
284240,
310971,
392404,
414940,
},
["Teleport to Uldum [INTERNAl]"] = {
94564,
},
["Teleport to Hyjal [INTERNAl]"] = {
94565,
},
["Generic Quest Invisibility Detection 6"] = {
94567,
},
["Generic Quest Invisibility Detection 7"] = {
94568,
},
["Generic Quest Invisibility Detection 8"] = {
94569,
},
["Generic Quest Invisibility Detection 9"] = {
94570,
},
["Coffer of Promise Initialize"] = {
94571,
},
["Summon Laser Emitter LEFT"] = {
94578,
},
["Summon Laser Emitter RIGHT"] = {
94579,
},
["Summon Laser Target"] = {
94581,
},
["[DND] Rock"] = {
94590,
},
["[DND] Scissors"] = {
94591,
},
["[DND] Paper"] = {
94592,
},
["[DND] Win"] = {
94593,
},
["[DND] Evaluate"] = {
94594,
94615,
},
["[DND] Search"] = {
94596,
94597,
},
["[DND] Busy"] = {
94598,
},
["Set Tracking Quest"] = {
94599,
},
["Titan to Coffer Beam"] = {
94600,
},
["Holy Impact State"] = {
94603,
},
["Quest Abandon Aura - Coffer of Promise"] = {
94605,
},
["Death? 2"] = {
94606,
},
["[DND] Paired Up"] = {
94608,
},
["ReadyUnarmed"] = {
94610,
258753,
1224866,
1231907,
},
["Summon Young Stone Drake"] = {
94614,
},
["Become Tapped by Target (1 dmg effect)"] = {
94619,
},
["Aeonaxx - Push Loot To Passenger"] = {
94621,
},
["Cancel Bat Mod Aura Vision"] = {
94624,
},
["Pillartumbler Knockback"] = {
94627,
},
["生长叠加"] = {
94639,
119937,
143463,
},
["Quest Aggro Check - Forcecast [Internal]"] = {
94646,
},
["Quest Aggro Check [Internal]"] = {
94649,
},
["Aeonaxx Whelp Summon"] = {
94652,
},
["Aeonaxx Fall Animation"] = {
94653,
},
["召唤火焰"] = {
94655,
154731,
155453,
451245,
},
["Deathwing Attack Looming"] = {
94656,
},
["Red Glow Silent"] = {
94657,
},
["Aeonaxx Whelp Damage Reduction Aura"] = {
94658,
},
["Timer Aura"] = {
94669,
94688,
97406,
114187,
170322,
},
["Share Health"] = {
94676,
},
["Despawn Expedition Event [INTERNAL]"] = {
94684,
},
["Camel Tow Completion"] = {
94685,
},
["先知之水"] = {
94687,
},
["剑舞"] = {
114449,
391683,
391688,
458120,
458125,
},
["ATTACK ME"] = {
94712,
94725,
},
["Maelstrom Movie"] = {
94713,
},
["Activate Movie Object"] = {
94714,
},
["Through the Dream Abandoned (INTERNAL)"] = {
94715,
},
["Cinematic Timer"] = {
94720,
},
["Maelstrom Fade to Black"] = {
94721,
},
["Return Teleport Aura"] = {
94722,
},
["Teleport Stormwind"] = {
94723,
},
["Teleport Orgrimmar"] = {
94724,
},
["Ozumat Special"] = {
94733,
},
["Abandon Script"] = {
94734,
95706,
},
["Despawn Companions"] = {
94735,
95704,
},
["Player Summon Sub - ALLIANCE"] = {
94736,
},
["Player Summon Sub - HORDE"] = {
94737,
},
["Fire Xplosion (DND)"] = {
94738,
},
["Frost Xplosion (DND)"] = {
94739,
},
["Hydro Lance Cosmetic (DND)"] = {
94740,
},
["Summon Bloodfang Stalker [INTERNAL]"] = {
94741,
},
["Forcecast Summon Bloodfang Stalker [INTERNAL]"] = {
94742,
},
["毁灭之梦"] = {
94743,
},
["愈心"] = {
94744,
317796,
327571,
346172,
},
["逝亡之丝"] = {
94745,
},
["Power Torrent (DND)"] = {
94746,
},
["Hurricane (DND)"] = {
94747,
},
["电化以太"] = {
94748,
},
["界外领域"] = {
94754,
118397,
118399,
128795,
128796,
152374,
152375,
156738,
156739,
166613,
166614,
225470,
228160,
232719,
274142,
274144,
281599,
281610,
327419,
327420,
335858,
372535,
377810,
377868,
382607,
382609,
382612,
382613,
431390,
442297,
460058,
},
["Submarine Sonar Sound"] = {
94758,
95526,
},
["See Fanny in Thundermar [INTERNAL ONLY]"] = {
94765,
},
["See Fanny in Kirthaven"] = {
94767,
},
["Camel Figurine Spell Effect"] = {
94793,
},
["Transform: Camel Dust Pile"] = {
94799,
},
["沙尘自爆"] = {
94824,
114827,
},
["火焰之王的饮剂"] = {
94825,
},
["Torpedo"] = {
94827,
95659,
},
["Forcecast Update Zone Auras (Passenger 1) [INTERNAL]"] = {
94828,
},
["Missile Impact"] = {
94829,
},
["Missile Impact 01"] = {
94830,
94887,
},
["Prarie Dog Soldier"] = {
94831,
},
["Rabbit Soldier"] = {
94833,
},
["Escape from the Lost City Exit Spell [INTERNAL]"] = {
94834,
347686,
},
["Mouse Soldier"] = {
94839,
},
["Wild Missile 01"] = {
94873,
},
["Speak to Fallen Spirit [INTERNAL]"] = {
94878,
94879,
},
["Missile Impact 02"] = {
94888,
},
["Wild Missile 02"] = {
94889,
},
["Missile Impact 03"] = {
94894,
},
["Wild Missile 03"] = {
94895,
},
["Missile Impact 04"] = {
94912,
},
["Wild Missile 04"] = {
94913,
},
["Missile Impact 05"] = {
94914,
},
["Wild Missile 05"] = {
94915,
},
["Missile Impact 06"] = {
94926,
},
["Wild Missile 06"] = {
94927,
},
["Exit Cutscene Early [Ally][Internal Only]"] = {
94940,
},
["Exit Cutscene Early [Horde][Internal Only]"] = {
94942,
},
["Despawn Spawn of Smolderos [INTERNAL]"] = {
94947,
},
["Escape from Cutscene [INTERNAL ONLY]"] = {
94952,
95484,
},
["[DND] Cosmetic Heroic Leap (Dest)"] = {
94954,
},
["Camera Shake"] = {
94955,
101106,
151230,
252041,
},
["In Chains"] = {
94956,
},
["传送到巴拉丁监狱"] = {
94963,
},
["巴拉丁监狱关闭警告"] = {
94964,
},
["Forcecast See Dormus Aura"] = {
94966,
},
["Engineering Discovery (DND)"] = {
94979,
},
["Dwarf Carrying Sack of Herbs [INTERNAL ONLY]"] = {
94980,
},
["Azshara Event Credit [INTERNAL]"] = {
94981,
},
["击中后闪电引导"] = {
94982,
},
["[DND] Vashj'ir Ghost"] = {
94993,
},
["See Tortolla's Camp [INTERNAL ONLY]"] = {
94997,
},
["抓取目标"] = {
94999,
},
["AI Clear Targets"] = {
95000,
100246,
136517,
211625,
},
["Herbouflage (DND)"] = {
95003,
95004,
},
["Morbidus Kill Credit [DND]"] = {
95006,
},
["Cosmetic - Alpha State 50% (DND)"] = {
95008,
},
["Soul Mirror (DND)"] = {
95010,
95011,
},
["Smoke From Fire Slow, HUGE"] = {
95034,
},
["召唤亚什护蛋虫"] = {
95036,
},
["Romo's Generic Summon Trigger (Radius 0050)"] = {
95037,
},
["迷彩"] = {
95047,
},
["千里眼"] = {
110896,
110897,
201626,
218869,
238468,
311928,
319629,
},
["[DND] Dismounting Shot"] = {
95163,
},
["Dragon to Humanoid Transform [INTERNAL ONLY]"] = {
95164,
},
["Dismount Target Aura"] = {
95167,
},
["Cancel Grinding Consumption"] = {
95170,
},
["Alexstreasza to Humanoid Transform Step 1 [INTERNAL ONLY]"] = {
95171,
},
["Alexstreasza to Humanoid Transform Step 2 [INTERNAL ONLY]"] = {
95174,
},
["Nahom Battle Camera Death Tracker [INTERNAL]"] = {
95182,
},
["Ride Hot Air Balloon"] = {
95187,
95247,
},
["Disabled Throne of the Four Winds Teleport"] = {
95200,
},
["Disabled Bastion of Twilight Teleport"] = {
95201,
},
["Disabled Blackwing Descent Teleport"] = {
95202,
},
["Egg Breaks"] = {
95228,
},
["Nahom Battlecamera Quest Failed [INTERNAL]"] = {
95231,
},
["Teleport Ozumat"] = {
95234,
},
["Cancel Nahom Death Tracker [INTERNAL]"] = {
95236,
95749,
},
["[DND] Instance Check"] = {
95237,
},
["Reverse Cast Ride S5 (DEMON CREATOR)"] = {
95238,
},
["Reverse Cast Ride S6 (DEMON CREATOR)"] = {
95239,
},
["Calen to Humanoid Transform Step 1 [INTERNAL ONLY]"] = {
95241,
},
["Calen to Humanoid Transform Step 2 [INTERNAL ONLY]"] = {
95242,
},
["Neptulon Submerge Visual"] = {
95250,
},
["Hive'Ashi Clue Credit Spell"] = {
95266,
},
["Pebble Ledge Jump"] = {
95267,
},
["Force Pebble Ledge Jump"] = {
95268,
},
["Force Force Pebble Ledge Jump"] = {
95269,
},
["[DND] Instance Check M"] = {
95270,
},
["Summon Deathwing [INTERNAL ONLY]"] = {
95273,
},
["Deathwing Explosion Effects [INTERNAL ONLY]"] = {
95279,
},
["Deathwing Explosion Aura [INTERNAL ONLY]"] = {
95281,
},
["Deathwing Transform to Dragon [INTERNAL ONLY]"] = {
95282,
},
["Deathwing Fire Effects [INTERNAL ONLY]"] = {
95292,
},
["Teleporter Base Visual"] = {
95293,
95299,
},
["Cenarion Hold Skybox <PH>"] = {
95294,
},
["Teleporter Active Visual"] = {
95296,
95298,
},
["See Deathwing's Fires [INTERNAL ONLY]"] = {
95297,
},
["传送到大厅"] = {
95300,
232287,
},
["传送到礼拜堂"] = {
95303,
},
["传送到城墙"] = {
95304,
},
["传送到实验室"] = {
95305,
},
["Ping Self [INTERNAL ONLY]"] = {
95306,
},
["Burrow Visual"] = {
95319,
},
["Ground Rupture"] = {
95321,
},
["Cooldown: Creature Special 1 (5s)"] = {
95323,
143813,
290733,
},
["The Skullcracker"] = {
95326,
},
["顶部爆炸"] = {
95328,
98233,
98235,
},
["厚厚的铁锈"] = {
95330,
},
["Ground Slam"] = {
95338,
},
["Rupture"] = {
95346,
95348,
},
["Shatter"] = {
95347,
177737,
177738,
},
["Therazane Base"] = {
95366,
},
["Cenarion Hold - Blackout"] = {
95378,
},
["Summon Quicksilver Submersion Camera [INTERNAL]"] = {
95391,
},
["Neptulon Emerge Visual"] = {
95392,
},
["Reverse Cast Ride S7 (DEMON CREATOR)"] = {
95395,
},
["Summon Millhouse [INTERNAL]"] = {
95397,
},
["Forcecast Summon Millhouse [INTERNAL]"] = {
95398,
},
["Summon Azil [INTERNAL]"] = {
95403,
},
["Forcecast Summon Azil [INTERNAL]"] = {
95404,
},
["Forcecast Summon Quicksilver Submersion Camera [INTERNAL]"] = {
95405,
},
["Ripsnarl Cannon Kill"] = {
95408,
},
["Lava Bomb"] = {
95422,
},
["Deathwing Fireburst Effects [INTERNAL ONLY]"] = {
95470,
},
["Avalanche (DND)"] = {
95472,
},
["See Deathwing's Fires 3 [INTERNAL ONLY]"] = {
95473,
},
["Tailgunner Music 01"] = {
95475,
},
["Tailgunner Music 02"] = {
95476,
},
["Quest Invis 5"] = {
95478,
},
["[DND] Hold Guild Pennant, Alliance"] = {
95479,
295077,
},
["[DND] Hold Guild Pennant, Horde"] = {
95480,
},
["Humanoid to Dragon Transform [INTERNAL ONLY]"] = {
95481,
},
["Teleport from Cutscene [INTERNAL ONLY]"] = {
95482,
},
["See Lirastrasza at Circle of Life [INTERNAL ONLY]"] = {
95483,
},
["Ping Periscope"] = {
95485,
},
["潜望镜"] = {
95486,
},
["Summon Periscope Bunny"] = {
95487,
},
["Periscope Initialize"] = {
95488,
},
["Teleport (Horde Sub) - Demon Creator"] = {
95490,
},
["Electrical Discharge Trigger"] = {
95499,
},
["Steam Aura"] = {
95503,
},
["枪击"] = {
95522,
163334,
167115,
188164,
},
["Ace: Play Goblin Movie"] = {
95523,
},
["Bounce Achievement Aura"] = {
95529,
},
["Bounce Achievement Apply Aura"] = {
95531,
},
["Transform: Scorch Mark"] = {
95533,
},
["Achievement Check - Fungalophobia"] = {
95540,
},
["Achievement Check Clear - Fungalophobia"] = {
95541,
},
["范克里夫的复仇"] = {
95542,
},
["撕心狼成就光环"] = {
95647,
},
["Remove Ripsnarl Achievement Aura"] = {
95648,
},
["Cookie Achievement Aura"] = {
95650,
},
["Remove Cookie Achievement Aura"] = {
95651,
},
["梵妮莎成就法术"] = {
95654,
},
["飞弹击中"] = {
95658,
},
["喝光全部瓶子"] = {
95662,
},
["不稳定的溶液"] = {
130154,
},
["Mount Speed Mod: Advanced Swimming Mount"] = {
95664,
},
["Clear Invis Detection"] = {
95670,
},
["巨浪"] = {
95672,
1307047,
1307048,
1307049,
},
["See Invis"] = {
95676,
},
["Bind to Stagecoach Crash Site [INTERNAL]"] = {
95679,
},
["Attack Animation DW [INTERNAL ONLY][Loud]"] = {
95691,
},
["Lunge Animation DW [INTERNAL ONLY]"] = {
95693,
},
["Wound Animation DW [INTERNAL ONLY][Loud]"] = {
95694,
},
["Wound Animation [INTERNAL ONLY][Loud]"] = {
95695,
},
["Play Movie [INTERNAL]"] = {
95696,
},
["侏儒重力井"] = {
95705,
},
["Coffer of Promise Initialize - from gossip"] = {
95708,
},
["X光瞄准"] = {
95712,
},
["侏儒X光"] = {
95713,
},
["Twilight Portal Visual"] = {
95716,
},
["Summon Baited Black Drake Vehicle [INTERNAL ONLY]"] = {
95722,
},
["副手剑刃风暴"] = {
95738,
225307,
},
["Instakill Valiona"] = {
95741,
},
["Instakill Theralion"] = {
95742,
},
["Clear Achievement Credit"] = {
95745,
98840,
},
["蚀能"] = {
95746,
},
["Player Summon Camera"] = {
95747,
},
["Battlecamera Threat [INTERNAL]"] = {
95748,
},
["Despawn All Summons LAB [INTERNAL]"] = {
95752,
105886,
120115,
246352,
},
["Forcecast Despawn All Summons LAB [INTERNAL]"] = {
95753,
},
["Learn Enable Worgen Altered Form [INTERNAl]"] = {
95758,
},
["Learn Darkflight [INTERNAL]"] = {
95759,
},
["Podium Invisibility [INTERNAL]"] = {
95761,
},
["痛苦与折磨"] = {
95762,
},
["传送到船桅室"] = {
95770,
},
["传送到铸造场"] = {
95771,
},
["传送到船上"] = {
95772,
234580,
251381,
},
["Artillery Setup Aura"] = {
95785,
},
["枭兽宝宝"] = {
243333,
243348,
244151,
244155,
244157,
244158,
244869,
247428,
},
["Twilight Xplosion (DND)"] = {
95789,
},
["Twilight Xplosion Birth (DND)"] = {
95790,
},
["Learning (DND)"] = {
95794,
},
["Blitzkrieg Initialize PREVENT SPELL 01"] = {
95795,
},
["[DND] LR"] = {
95802,
},
["[DND] LR 1"] = {
95803,
},
["[DND] LR 2"] = {
95804,
},
["[DND] Summon Basic Campfire"] = {
95811,
},
["Moonkin Hatchling Passive [DND]"] = {
95812,
},
["[DND] Despawn Basic Campfire"] = {
95813,
},
["Moonkin Hatchling Flower [DND]"] = {
95815,
},
["Winds Distance Checker, Reset Check"] = {
95816,
},
["Nazgrim's Re-Breather"] = {
95819,
},
["堕落的古加尔"] = {
95821,
},
["Lava Visual (DND)"] = {
95824,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR) - WITH WATER BREATHING"] = {
95829,
},
["Cancel Water Breathing"] = {
95831,
95835,
},
["瓦丝琪尔载具水下呼吸光环"] = {
95833,
},
["Worgen Enabler Cheat [INTERNAl]"] = {
95834,
},
["Summon Stunt Double [INTERNAL ONLY]"] = {
95837,
},
["Force Player to Cast Double [INTERNAL ONLY]"] = {
95838,
},
["Gilneas Quest Invisibility Detection - 10 min - 10 [INTERNAL]"] = {
95840,
},
["Smoke From Fire Slow (.3) [INTERNAL ONLY]"] = {
95843,
105104,
},
["Water Splash Timer Aura"] = {
95844,
},
["Dark Scout Tracker [INTERNAL]"] = {
95845,
},
["Enter Fight Phase Script"] = {
95848,
},
["Phase Aura - Briny Cutter and Honor's Tomb"] = {
95849,
},
["Phase Aura - Immortal Coil"] = {
95850,
},
["Killing Spree (DND)"] = {
95851,
96430,
101879,
101880,
101881,
101882,
109833,
110661,
110662,
140188,
140190,
140191,
140192,
143342,
148590,
},
["传送玩家部落"] = {
95857,
},
["刷新光环"] = {
95863,
},
["拼装巨人悬浮"] = {
95868,
},
["瓶中闪电"] = {
261636,
261642,
272697,
272698,
277659,
277661,
},
["Item - Proc Crit Rating - hw"] = {
95873,
},
["Fall of Neferset City Check"] = {
95908,
},
["Cosmetic - Ring of Frost Sound"] = {
95910,
},
["The Biggest Egg Ever: Mechachicken's Idle Sound"] = {
95913,
},
["The Biggest Egg Ever: Egg's Idle Sound"] = {
95914,
},
["AI Cast Summon Lunk"] = {
95916,
},
["HMC Test Spell - Powerful Mage Channel"] = {
95918,
},
["Cancel See Invis"] = {
95919,
103052,
},
["制造蓝鳞印记"] = {
95921,
},
["Summon Test Pet"] = {
95925,
},
["Bullet Time Credit (Achievement)"] = {
95929,
},
["Bullet Time Reset (Achievement)"] = {
95930,
},
["Blackout Instant"] = {
95941,
},
["钳爪打击"] = {
95948,
},
["抱起冬刃豹幼崽"] = {
95954,
97178,
},
["抱起冬泉豹幼崽"] = {
95955,
},
["Remove Negotiator Aura (Self)"] = {
95956,
},
["Hold Torch Visual"] = {
95957,
},
["丢火炬"] = {
95958,
},
["Force Cast Throw Torch Visual"] = {
95960,
},
["Cancel Flight Aura with Parachute"] = {
95965,
},
["刚刚被激怒"] = {
95966,
},
["无忧者"] = {
95987,
},
["火之威严"] = {
95988,
},
["[DND] Force Cast - Reverence for the Flame"] = {
95989,
},
["暴风城稻草狼人变形法术"] = {
95999,
},
["疯狂法师提尔希的灵魂"] = {
96000,
},
["吉尔尼斯狼人变形 - 男性"] = {
96001,
},
["吉尔尼斯狼人变形 - 女性"] = {
96002,
},
["准备发射"] = {
96003,
},
["传送到暴风城"] = {
96006,
100028,
192757,
208514,
298252,
},
["吉恩·格雷迈恩的狼人变形"] = {
96008,
},
["Wintersaber Cub Aura Periodic"] = {
96009,
},
["[DND] Hallow's End Event"] = {
96010,
100043,
},
["Wintersaber Cub Aura"] = {
96011,
},
["Burrow Credit to Master"] = {
96012,
},
["Clean Up Burrow"] = {
96013,
},
["Despawn Burrow"] = {
96015,
},
["Apply Burrow Aura to Cub"] = {
96018,
},
["Cancel Burrow Aura on Cub"] = {
96019,
},
["万圣节召唤"] = {
96020,
100042,
},
["Snowball Impact Visual (Large)"] = {
96023,
},
["Force Cast Horde Embers Buff"] = {
96025,
},
["Rabbit Quest Query"] = {
96031,
},
["洗涤"] = {
96040,
1247051,
},
["Wintersaber Toy - Signal to Cub"] = {
96060,
},
["Dismount Taxi Poof (Cosmetic)"] = {
96086,
},
["恐怖法师炎爆术"] = {
96088,
},
["烧掉稻草人"] = {
96090,
},
["黑暗女王之令"] = {
96092,
96165,
},
["Wintersaber Toy State"] = {
96093,
},
["寻找小孩 - 使其奔跑"] = {
96094,
},
["寻找小孩"] = {
96095,
},
["携带冬刃豹玩具"] = {
96096,
},
["虹吸油"] = {
96106,
},
["Wintersaber Cub Daily Counter"] = {
96110,
},
["Force Cast Clear Aura and Growth Credit"] = {
96111,
},
["咯咯笑"] = {
96116,
},
["[DND] Toss Stink Bomb Credit"] = {
96117,
},
["采集椰子"] = {
96120,
1262423,
},
["传送至真菌占卜者"] = {
96121,
},
["Aggra Ping [INTERNAL]"] = {
96122,
},
["Forcecast Aggra Ping [INTERNAL]"] = {
96123,
},
["溅射"] = {
96124,
146059,
146176,
216118,
241393,
247838,
247839,
265326,
277407,
277448,
284215,
289540,
289541,
289543,
289544,
289546,
299792,
326672,
378979,
395878,
},
["部署救生设备"] = {
96132,
},
["萨缪尔森已杀死"] = {
96126,
},
["乌瑞恩的劲能水"] = {
96145,
},
["加尔鲁什之冰"] = {
96146,
},
["卧底侍者"] = {
96147,
},
["Wyrmrest Guardian: Instant Kill Flame Breath"] = {
96150,
},
["Twilight Spy Information"] = {
96151,
},
["Accuse Guest"] = {
96153,
},
["愤怒昏迷"] = {
96154,
},
["宠物寄放器"] = {
96159,
},
["格雷迈恩的决心"] = {
96161,
96168,
},
["Force Cast Decree of the Dark Lady 80-85"] = {
96164,
},
["Force Cast Decree of the Dark Lady 1-79"] = {
96166,
},
["Aeosera Kill Credit"] = {
96167,
},
["Force Cast Greymane's Resolve 1-79"] = {
96169,
},
["Force Cast Greymane's Resolve 80-85"] = {
96170,
},
["Imprisoned Trigger [INTERNAL]"] = {
96180,
},
["Faerie Circle Base"] = {
96181,
},
["舒心"] = {
96184,
},
["Faerie Circle Wind Chimes"] = {
96186,
},
["Faerie Dragon's Song"] = {
96187,
101485,
},
["Fungalmancer Kill Credit"] = {
96188,
},
["逆风之网"] = {
96198,
96199,
},
["向我的控制者密语"] = {
96200,
},
["Swabbing Duty: Credit (Cheating)"] = {
96202,
},
["加尔鲁什的亲笔签名"] = {
96205,
},
["Emote State - ReclinedMount"] = {
96214,
},
["Force Reaction Gelkis (SELF)"] = {
96225,
},
["Start Quest: Good News... Bad News"] = {
96232,
},
["宠物甲虫"] = {
96233,
},
["宠物狗"] = {
96234,
},
["宠物狐狸"] = {
96235,
},
["宠物猴子"] = {
96236,
},
["宠物页岩蛛"] = {
96237,
},
["Joust Lance Cleanup"] = {
96238,
},
["Sub Cavern Kill Credit 3"] = {
96240,
},
["Forcecast Move Horde Occupants to Land 2"] = {
96241,
},
["蛮性智力秘药"] = {
96245,
},
["蛮性敏捷秘药"] = {
96246,
},
["蛮性力量秘药"] = {
96247,
},
["Twilight Totem Despawn"] = {
96248,
},
["烈性炼金石"] = {
96252,
},
["活泼炼金石"] = {
96253,
},
["活力炼金石"] = {
96254,
},
["召唤坠天新星"] = {
96260,
},
["冲锋定身"] = {
96273,
},
["Earthquake Camera Shake - Only Seen By Caster"] = {
96274,
96275,
},
["暂停 - 绳子效果"] = {
96276,
},
["暂停 - 跑开"] = {
96277,
},
["新生豆荚"] = {
96278,
},
["Vanessa Cosmetic Bomb State"] = {
96280,
},
["粉尘爆炸"] = {
146895,
},
["零法力回复"] = {
96301,
},
["See Buzzer Sparkles"] = {
96302,
},
["托尔托拉之子"] = {
96303,
97984,
},
["Summon Lucky Bucket Boat"] = {
96315,
},
["赞吉尔的复活药剂"] = {
96316,
96319,
},
["Lucky Bucket Quest Credit"] = {
96318,
},
["Tol Barad - Farson Hold Escort - Grant Credit Horde2"] = {
96322,
},
["Tol Barad - Farson Hold Escort - Grant Credit Alliance2"] = {
96323,
},
["Lucky Bucket Trigger 01"] = {
96327,
},
["海加尔传送门光环"] = {
96353,
},
["[DND] Quest Credit - Wickerman"] = {
96355,
},
["启动任务"] = {
96356,
},
["战争游戏"] = {
96357,
},
["制造哈卡之卵"] = {
96358,
},
["制造哈卡卷轴"] = {
96359,
},
["Summon Firebeak Vehicle"] = {
96360,
},
["考古箱"] = {
96362,
},
["桑拿"] = {
96372,
},
["传送门效果：诺莫瑞根"] = {
96380,
},
["丢掷铁矿石"] = {
96420,
},
["Brain of Iso'rath Kill Credit"] = {
96428,
},
["断牙"] = {
96432,
},
["暖气流跳跃"] = {
96441,
98132,
98506,
98574,
98832,
101848,
101852,
},
["Thermal Jump"] = {
96443,
},
["黑暗沉睡"] = {
96446,
},
["痛苦波浪"] = {
96457,
96459,
96461,
96532,
346831,
},
["Thermal Pocket"] = {
96463,
},
["召唤淤泥兽"] = {
96474,
},
["Muddy Tracks Identified"] = {
96479,
},
["血领主光环"] = {
96480,
},
["灵魂的复仇"] = {
96493,
96494,
},
["Fire Portal Visual"] = {
96495,
},
["玛洛恩的气息"] = {
96498,
101376,
},
["Punting Season: Child of Tortolla On Interact"] = {
96504,
},
["骑乘租赁摩托车"] = {
96505,
},
["Winds Pre-effect Warning"] = {
96508,
},
["补给袋"] = {
96510,
447392,
},
["愤怒的小橡果"] = {
96514,
},
["诺兹波特的传送"] = {
96522,
},
["Hyjal Blossom Forcecast"] = {
96523,
},
["Hyjal Blossom Visual"] = {
96524,
},
["Hyjal Blossom Effect"] = {
96525,
},
["召唤银子弹X-831"] = {
96526,
104960,
104966,
104969,
104970,
105042,
},
["Cosmetic - Entangling Roots Visual (Large, Instant)"] = {
96527,
},
["贝瑟克圣坛"] = {
96528,
},
["Thermal Pocket Visual State"] = {
96529,
},
["原始苏醒"] = {
96530,
96892,
1250701,
},
["蛇眼"] = {
96533,
275858,
275863,
},
["4.1 - ZG Event Phase"] = {
96535,
98688,
},
["Venom Totem Beam Left"] = {
96536,
96936,
},
["Venom Totem Beam Right"] = {
96537,
96937,
},
["Pipe Flush Knockback Search Effect"] = {
96538,
},
["Pipe Flush Knockback Search Trigger"] = {
96539,
},
["骑上运货的科多兽 （03部分）"] = {
96541,
},
["Sethria's Roost Squad Aura"] = {
96543,
},
["召唤海加尔保护者（坦克）"] = {
96544,
},
["召唤海加尔保护者（近战）"] = {
96545,
},
["召唤海加尔保护者（远程）"] = {
96546,
},
["召唤海加尔保护者（治疗）"] = {
96547,
},
["召唤一个载货科多兽 3"] = {
96548,
},
["Summon Kodo Part 3"] = {
96566,
},
["宠物坐下或睡觉"] = {
96573,
},
["召唤舰队指挥官海角"] = {
96584,
},
["召唤北郡骑士麦斯米兰"] = {
96585,
},
["召唤林克"] = {
96586,
},
["召唤托尼·双牙"] = {
96587,
},
["召唤高阶督军克鲁姆什"] = {
96588,
},
["召唤亡灵卫兵达内尔"] = {
96589,
},
["4.1 - ZG Event Phase - Bwemba"] = {
96591,
},
["复仇重击"] = {
96593,
},
["召唤赞吉吉"] = {
96595,
},
["召唤帕尔崔丝"] = {
96596,
},
["召唤诺莎拉"] = {
96597,
},
["召唤姆嘎姆嘎"] = {
96598,
},
["召唤莫戈多格"] = {
96599,
},
["召唤纳特·帕格"] = {
96600,
202775,
},
["Remove Dodge/Parry"] = {
96602,
},
["召唤瓦尼拉"] = {
96603,
},
["召唤塔伦纳"] = {
96604,
},
["召唤跳跃者"] = {
96606,
},
["召唤塞尔杜林"] = {
96607,
},
["召唤金矿"] = {
96608,
},
["召唤古尔戈索克"] = {
96610,
},
["召唤史莉琪"] = {
96612,
},
["Westfall Tour Credit"] = {
96615,
},
["Transform Removal Primer"] = {
96617,
},
["召唤楚伦娜"] = {
96622,
157942,
170413,
},
["召唤赫米特"] = {
96623,
},
["召唤克希雷姆"] = {
96624,
},
["召唤瓦格斯"] = {
96625,
},
["召唤兰达洛克"] = {
96626,
},
["召唤克罗米"] = {
96627,
},
["召唤卡尔德"] = {
96628,
202264,
202548,
},
["召唤霍巴特"] = {
96629,
},
["Venoxis Ult Cosmetic Missile"] = {
96634,
},
["寻找"] = {
96643,
},
["火刃伏击"] = {
96655,
96656,
96692,
},
["Force Cast Summon Burning Blade"] = {
96659,
},
["召唤并骑上旋风"] = {
96663,
},
["拿走莫尔杉商队货车"] = {
96664,
},
["Sand Vortex w/Whirlwind Anim"] = {
96665,
},
["绑架巴尔格·维普杉克"] = {
96677,
96701,
},
["剧毒渗透者"] = {
96678,
136644,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis"] = {
96695,
},
["软泥攻击！"] = {
96706,
},
["Air to Ground Lightning Visual"] = {
96708,
96709,
},
["召唤奥根"] = {
96717,
},
["Generic Quest Invisibility Detection 10"] = {
96718,
},
["移除火刃之网"] = {
96719,
},
["Slime Attack State"] = {
96720,
},
["奥根之令"] = {
96721,
96722,
},
["Submerged State Aura"] = {
96725,
},
["End Slime Attack"] = {
96726,
},
["Ohgan Heart Visual"] = {
96727,
},
["野火"] = {
171026,
171031,
173616,
173618,
173796,
173823,
173824,
240431,
260564,
260566,
288795,
288800,
288803,
380182,
383489,
383490,
383492,
383493,
412875,
412876,
412879,
414678,
414679,
414686,
414693,
414695,
421883,
430958,
1254828,
1278898,
1278953,
1278955,
1278956,
1278959,
},
["Permanent Feign Death (Stun)"] = {
96733,
108806,
135781,
},
["使守卫停止攻击"] = {
96734,
},
["仇恨归零"] = {
96735,
},
["毁灭猛击"] = {
96739,
96740,
96743,
96760,
96761,
97385,
133817,
133819,
133820,
149599,
156018,
156046,
156088,
156089,
169736,
169737,
186777,
186779,
186780,
224664,
279848,
337491,
347274,
356306,
372730,
382592,
382593,
382723,
384400,
},
["4.1 - ZG Event - Nessingwary - Summon Big Cat Vehicle"] = {
96747,
},
["骑上运货的科多兽 （04部分）"] = {
96748,
},
["Summon Kodo Part 4"] = {
96749,
},
["召唤一个载货科多兽 4"] = {
96750,
},
["4.1 - ZG Event Phase - Cat Hunter"] = {
96751,
},
["恶毒女牧师的伪装"] = {
96759,
},
["Signal to Honor Guard"] = {
96763,
},
["放置花束"] = {
96765,
},
["示意顾问贝尔格拉姆"] = {
96770,
},
["4.1 - ZG Event - Nessingwary - Big Cat Knockdown"] = {
96773,
},
["4.1 - ZG Event - Nessingwary - Big Cat Root"] = {
96775,
},
["Summon Chase Targets Cue"] = {
96782,
},
["Summon Chase Target"] = {
96783,
96784,
96938,
96939,
},
["Signal to Malfurion Stormrage"] = {
96787,
},
["Mor'shan Delivery Credit"] = {
96788,
},
["投毒"] = {
423819,
423826,
},
["Tiki Lord Visual"] = {
96798,
96851,
96853,
97147,
97148,
97236,
97237,
},
["Signal to Malfurion Stormrage 2"] = {
96805,
},
["玛法里奥使你获得了双翼！"] = {
96807,
},
["Tiki Torch Visual"] = {
96994,
},
["Spirit's Vengeance Cancel"] = {
96821,
},
["Generic Quest Invisibility Detection 12"] = {
96823,
},
["神秘生长"] = {
1296484,
},
["翻滚巨石"] = {
96826,
96833,
},
["Rolling Boulders Summon Left"] = {
96827,
},
["Rolling Boulders Summon Center"] = {
96828,
},
["Rolling Boulders Summon Right"] = {
96829,
},
["Rolling Boulders Visual"] = {
96831,
},
["Generic Quest Invisibility Detection 13"] = {
96832,
},
["爆裂巨石"] = {
96836,
},
["Rolling Boulders Search Effect"] = {
96839,
},
["火箭尾流"] = {
96840,
255019,
},
["Vehicle Passenger 1 Dummy"] = {
96841,
},
["[DND] Interaction Spell"] = {
96843,
96921,
},
["Generic Quest Invisibility Detection 15"] = {
96845,
98392,
},
["Blue Doll State"] = {
96847,
},
["玩具货车货物"] = {
96850,
},
["4.1 - ZG Event - Nessingwary - Summon Big Cat Vehicle - Force"] = {
96852,
},
["[DND] Launch Quest"] = {
96862,
},
["召唤风筝龙"] = {
96863,
96866,
},
["Blue Cauldron Skybeam"] = {
96867,
},
["Green Cauldron Skybeam"] = {
96868,
},
["Red Cauldron Skybeam"] = {
96869,
},
["Kite String (ACW)"] = {
96870,
},
["Remove See Quest Invis 10"] = {
96878,
149131,
},
["鸿毛"] = {
96881,
},
["蒂基之眼"] = {
96885,
},
["小队治疗"] = {
96900,
96901,
96904,
96905,
},
["美味的鱼"] = {
96894,
96895,
},
["美味的肉"] = {
96897,
160448,
160449,
160450,
160459,
160461,
},
["4.1 - ZG Event - Nessingwary - Summon Dirt Mound"] = {
96906,
},
["凯旋"] = {
96907,
97120,
},
["毒尖"] = {
96912,
},
["灼热暗影"] = {
150615,
},
["赞吉利之火"] = {
96914,
},
["4.1 - ZG Event - Nessingwary - Create Direhammer's Boots"] = {
96915,
},
["欧库塔尔之眼"] = {
96931,
96932,
97004,
97005,
},
["涅墨西斯之怒"] = {
96922,
},
["泰坦能量"] = {
96923,
211740,
214938,
355356,
385707,
404440,
},
["召唤火刃驭风者"] = {
96925,
},
["4.1 - ZG Event - Nessingwary - Summon Kilnara (Gossip)"] = {
96926,
},
["塑造者的祝福"] = {
96927,
96928,
96929,
},
["4.1 - ZG Event - Nessingwary - Summon Kilnara"] = {
96933,
},
["破碎裂隙"] = {
96959,
96970,
},
["玛洛恩鹿角"] = {
96960,
},
["旋转弹幕"] = {
96961,
},
["The Power of Malorne: Summon Stag"] = {
96965,
},
["The Power of Malorne: Stag Light Visual"] = {
96969,
},
["Broken Ground Animkit"] = {
96974,
},
["矩阵回稳"] = {
96977,
96978,
96979,
97139,
97140,
97141,
116591,
},
["Muddy Tracks Sparkle"] = {
96982,
},
["4.1 - ZG Event - RC/GG - Summon Bloodlord Mandokir"] = {
96983,
98003,
98477,
98478,
},
["催眠"] = {
96985,
300419,
},
["Curtain of Frost State"] = {
96986,
},
["死缓令"] = {
254222,
},
["淤泥兽爆炸"] = {
96989,
},
["The Power of Malorne: Guardian's Staff Lightning"] = {
96990,
},
["The Power of Malorne: Guardian's Staff Launch"] = {
96991,
},
["缓刑"] = {
96993,
297564,
297566,
302651,
302674,
303117,
304128,
},
["Eye of Occu'thar Visual"] = {
96995,
},
["反抗军营地防御者"] = {
96998,
96999,
97011,
97828,
97904,
97917,
98023,
98466,
},
["阿纳克洛斯的召唤"] = {
97006,
},
["暗影自杀"] = {
97013,
243260,
346847,
},
["Gub Fishing"] = {
97014,
},
["Cosmetic - Rope (Base -> Right Hand)"] = {
97015,
},
["终极巫毒"] = {
255775,
},
["理想宿主"] = {
97021,
101039,
101040,
101041,
101042,
101043,
101044,
101045,
101046,
101047,
101513,
},
["哈卡之链"] = {
97022,
97091,
},
["Sunder Rift Visual"] = {
97031,
},
["Sunder Rift Periodic Visual Effect"] = {
97036,
},
["暴戾"] = {
97064,
98958,
320261,
},
["破碎神器"] = {
97065,
},
["被诅咒的传送门"] = {
97081,
},
["Anachronos Vision Initialize"] = {
97090,
},
["恐怖蒂基面具"] = {
97095,
100315,
},
["男性兽人面具"] = {
228687,
},
["Venom Totem Beam Center"] = {
97098,
},
["露比骑着载具"] = {
97101,
},
["露比的款待"] = {
97102,
},
["女性狼人面具"] = {
470377,
},
["蛛卵背包"] = {
97118,
98924,
98955,
99264,
},
["Fire Attacker Portal"] = {
97124,
},
["恐怖的大南瓜面罩"] = {
97133,
},
["恐怖的巫师帽"] = {
97134,
},
["儿童面具化妆光环"] = {
97135,
},
["恐怖的南瓜面罩"] = {
97144,
},
["Clean Up Stink Bomb Quest Credit"] = {
97157,
},
["Fire Revenant Spawn"] = {
97168,
},
["Powder Keg TEST"] = {
97175,
},
["绿气"] = {
97180,
},
["蛛网细丝"] = {
97182,
97196,
98148,
98149,
98153,
98623,
100535,
},
["hotfixmejjs5"] = {
97200,
},
["烈焰织网"] = {
212057,
},
["Silver Bullet X-831 Rocket Loop Sound"] = {
97203,
},
["Hovering Animation"] = {
97207,
},
["哈卡自由了"] = {
97209,
},
["Grimfeather Kill Credit"] = {
97214,
},
["熔岩涌动"] = {
97225,
97230,
},
["骑乘火箭车"] = {
97227,
},
["召唤鸟群"] = {
97240,
100841,
100846,
100847,
121911,
270899,
270902,
270903,
270904,
270905,
270960,
270961,
270962,
270963,
270964,
},
["群鸟女王的翎羽"] = {
100893,
},
["Call the Flock: Summon Goldwing Hawk"] = {
97242,
},
["Call the Flock: Fly"] = {
97249,
},
["灵魂护盾"] = {
157017,
231388,
232761,
},
["召唤阿纳克洛斯"] = {
97251,
},
["火箭车起飞"] = {
97256,
},
["召唤时间看守者"] = {
97257,
},
["[DND] Voodoo Zombie - 00"] = {
97266,
},
["[DND] Voodoo Zombie - 01"] = {
97268,
98042,
},
["Call the Flock: Summon Alpine Songbird"] = {
97269,
},
["Call the Flock: Summon Forest Owl"] = {
97270,
},
["[DND] Voodoo Zombie Survivor - 01"] = {
97273,
},
["[DND] Voodoo Zombie Survivor - 02"] = {
97274,
98044,
},
["Call the Flock: Spin"] = {
97280,
},
["震荡践踏"] = {
223206,
},
["Shade Visual"] = {
97285,
},
["异界气息"] = {
97291,
},
["Initialization Timer Aura"] = {
97292,
},
["[DND] Voodoo Zombie - XX"] = {
97296,
},
["召唤扭曲之魂"] = {
97302,
},
["岩浆喷吐"] = {
119434,
145693,
145695,
412410,
},
["Boss Emote Anachronos 01"] = {
97310,
},
["Boss Emote Anachronos 02"] = {
97311,
},
["Boss Emote Anachronos 03"] = {
97312,
},
["Lava Burster Transform"] = {
97313,
97562,
},
["Boss Emote Anachronos 04"] = {
97314,
},
["召唤阿曼尼劫持者"] = {
97316,
},
["勒紧"] = {
97318,
177132,
},
["吸取灵魂精华"] = {
265741,
},
["[DND] Ring"] = {
97322,
98383,
98600,
98602,
98609,
98611,
98617,
98621,
98622,
98625,
98627,
98998,
99072,
99111,
99113,
99394,
99406,
99585,
99630,
99636,
99637,
99651,
99797,
230296,
230299,
230300,
230301,
230302,
230303,
230304,
230305,
230306,
230307,
230308,
230309,
230310,
230311,
230312,
230313,
230314,
230315,
230316,
230317,
230318,
230319,
230320,
281099,
290802,
290809,
296124,
296125,
296130,
296131,
319477,
319478,
319479,
319480,
319482,
319483,
319484,
319485,
},
["Eye of the Inferno Effect"] = {
97325,
},
["Lesser Priest Mask"] = {
97332,
},
["风噬"] = {
97346,
},
["控制中的兽人孤儿"] = {
97353,
},
["Remove Climbing Tree Aura"] = {
97364,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis - Force Cast"] = {
97365,
},
["召唤风噬"] = {
97366,
},
["4.1 - ZG Event - FL/Bam - Summon Venoxis - Gossip Trigger"] = {
97367,
},
["蜘蛛攻击"] = {
97369,
},
["正在夺取"] = {
97372,
97383,
97388,
97389,
98322,
98323,
98324,
112934,
133444,
156098,
166018,
184226,
184227,
184275,
184276,
190009,
190016,
1294640,
},
["Rocketway Quest Credit"] = {
97376,
},
["振颤"] = {
97380,
},
["Signal to Lady Sylvanas"] = {
97381,
},
["Signal to Lady Sylvanas 2"] = {
97382,
},
["Signal to Ambassador Sunsorrow"] = {
97384,
},
["研磨草药"] = {
452635,
},
["拴住的马"] = {
97390,
},
["使用马栓"] = {
97401,
},
["拴马"] = {
97402,
},
["Signal to Lady Sylvanas 3"] = {
97413,
},
["Ping All Actors II"] = {
97414,
},
["Player Summon Time Watcher"] = {
97415,
},
["Summon Beam Target"] = {
97416,
97780,
98568,
105995,
},
["脆骨壁垒"] = {
97417,
},
["Boss Emote Anachronos 05"] = {
97419,
},
["Boss Emote Anachronos 06"] = {
97420,
},
["Remove Climbing Tree Aura (Tree)"] = {
97422,
},
["召唤贪婪的狗头人"] = {
97423,
},
["Kilnara Hover"] = {
97428,
97459,
},
["Player Summon Azeroth"] = {
97458,
},
["Summon Azeroth"] = {
97460,
},
["Remove See Quest Invis 11"] = {
97467,
},
["Has Quest Invis 11"] = {
97468,
},
["Accept Kill Cat? Quest"] = {
97473,
},
["[DND] Complete Quest"] = {
97478,
97856,
},
["凝视目标"] = {
97487,
},
["Super Short Ejection Delay"] = {
97504,
},
["[DND] 4.1 - ZG Event - Flight"] = {
97506,
98026,
},
["哈尔拉兹成就法术"] = {
97519,
},
["Has Quest Invis 12"] = {
97522,
},
["Remove See Quest Invis 12"] = {
97525,
},
["褪黑"] = {
97526,
},
["4.1 - ZG Event - Booty Bay - Ghaliri Aura"] = {
97528,
},
["4.1 - ZG Event - Booty Bay - Ghaliri Aura Pulse"] = {
97529,
},
["4.1 - ZG Event - Booty Bay - Ghaliri Aura Result"] = {
97530,
},
["纳洛拉克技能"] = {
97531,
},
["烬网虫茧伤害"] = {
97532,
},
["Boss Emote Anachronos 07"] = {
97533,
},
["Ping Azeroth"] = {
97534,
},
["熔岩喷洒"] = {
97551,
280443,
375247,
393333,
},
["Summon Azeroth Bunny"] = {
97542,
},
["灼热的艾泽拉斯"] = {
97546,
},
["Summon Azeroth Burning"] = {
97548,
},
["对话/说"] = {
97553,
},
["使用愚人的金子"] = {
97554,
},
["愚人的金子"] = {
473857,
473883,
},
["召唤暗影守望者"] = {
100541,
100542,
100543,
100544,
},
["Boss Emote Anachronos 08"] = {
97563,
},
["Boss Emote Anachronos 09"] = {
97566,
},
["Boss Emote Anachronos 10"] = {
97567,
},
["Boss Emote Anachronos 11"] = {
97568,
},
["Boss Emote Anachronos 12"] = {
97569,
},
["Boss Emote Anachronos 13"] = {
97570,
},
["狗头人烛火"] = {
97571,
276422,
},
["Lava Burster Base"] = {
97572,
},
["Class Specific Boss Emote"] = {
97573,
},
["360防御技能"] = {
97574,
},
["Player Summon Big Clone"] = {
97575,
},
["Summon Big Clone"] = {
97576,
},
["Handle State"] = {
97577,
},
["Reverse Cast Mirror Image II"] = {
97578,
},
["Ping Camera Target"] = {
97580,
},
["4.1 - ZG Event - Bravo Company Tech"] = {
97582,
},
["布温巴喊话"] = {
97585,
},
["守望者之链"] = {
97607,
97991,
},
["握住诺兹多姆的法杖"] = {
97589,
},
["Boss Emote Anachronos 14"] = {
97594,
},
["Boss Emote Anachronos 15"] = {
97595,
},
["Ping Camera II"] = {
97596,
},
["灵魂战士的凝视"] = {
97597,
},
["光晕"] = {
97598,
244539,
244540,
268398,
283307,
320177,
320184,
},
["Alpha Self"] = {
97606,
},
["[DND] 4.1 - ZG Event - FL/Bam - Sick Dwarf"] = {
97608,
},
["Signal to Despawn Orphan"] = {
97611,
},
["Kite Credit"] = {
97612,
97613,
},
["Ice Cream Credit"] = {
97614,
97615,
},
["召唤派拉齐尼斯"] = {
97617,
},
["Pyrachnis: Remove Poison"] = {
97623,
},
["Tarecgosa Scene Initialize"] = {
97624,
},
["[DND] 4.1 - ZG Event - Bwemba Ghost Aura"] = {
97625,
},
["[DND] 4.1 - ZG Event - Big Cat Glowing Eyes Aura"] = {
97626,
},
["[DND] 4.1 - ZG Evet - Cat Hunter Spawn Check"] = {
97632,
},
["召唤泰蕾苟萨"] = {
97633,
98201,
99808,
99871,
100013,
},
["肆掠之风"] = {
97647,
97648,
97824,
97826,
309418,
417748,
},
["召唤旋风"] = {
97649,
142717,
208037,
211461,
364497,
},
["Boss Emote Tarecgosa 00"] = {
97655,
},
["Boss Emote Tarecgosa 01"] = {
97657,
},
["Boss Emote Tarecgosa 02"] = {
97658,
},
["Boss Emote Tarecgosa 03"] = {
97659,
},
["Signal to Despawn Orphan (H)"] = {
97660,
},
["自愿退出"] = {
97661,
97928,
98154,
},
["计时光环"] = {
97662,
98158,
98285,
},
["烧伤"] = {
97664,
156404,
},
["Completion Aura"] = {
97669,
},
["Conclusion Timer Aura"] = {
97677,
},
["火焰猎豹形态"] = {
97678,
},
["火焰毒蝎形态"] = {
97679,
},
["Force Cast Summon Orphan (A)"] = {
97680,
},
["Force Cast Summon Orphan (H)"] = {
97683,
},
["召唤阿曼尼山猫"] = {
97686,
},
["Periodic Ping Aura"] = {
97695,
},
["击落擂台成就"] = {
97696,
97697,
},
["火山雾"] = {
97699,
},
["4.1 - ZG Event - Bwemba Says [DND]"] = {
97705,
},
["Cosmetic - Swing (High/High Mount/Sit Chair Low)"] = {
97706,
},
["EoE Cutscene Initialize"] = {
97707,
},
["Scene Summon Script AURA"] = {
97711,
},
["4.1 - ZG Event - EDL/HH - Summon Zanzil"] = {
97712,
},
["传送计时器"] = {
97713,
132032,
132034,
190186,
},
["Flashback Screen Effect"] = {
97715,
},
["召唤阿瑞苟斯"] = {
97722,
98636,
},
["召唤死亡之翼"] = {
97724,
},
["传送死亡之翼"] = {
97726,
},
["传送阿瑞苟斯"] = {
97727,
},
["[DND] Voodoo Zombie - 01a"] = {
97728,
98050,
},
["[DND] Voodoo Zombie - 02a"] = {
97731,
},
["烈焰防护符石"] = {
97732,
97750,
97751,
97761,
97762,
97763,
97764,
97765,
97766,
97767,
97768,
97769,
97770,
97771,
97772,
100336,
100337,
},
["Summon Unbound Flamerager"] = {
97733,
},
["Summon Unbound Flamerager Aura"] = {
97734,
},
["Ohgan'aka Rope (LH)"] = {
97736,
},
["Ohgan'aka Rope (RH)"] = {
97737,
},
["4.1 - ZG Event - EDL/HH - Summon Zanzil - Force Cast"] = {
97739,
},
["精神指引"] = {
97749,
1250818,
1293772,
},
["日光增效"] = {
97752,
},
["Interact With Rune 1"] = {
97753,
},
["Interact With Rune 2"] = {
97754,
},
["Interact With Rune 3"] = {
97755,
},
["Interact With Rune 4"] = {
97756,
},
["Interact With Rune 5"] = {
97757,
},
["Interact With Rune 6"] = {
97758,
},
["Flame Protection Runes Extinguished Credit"] = {
97773,
},
["熔火喷溅"] = {
97775,
},
["Lashtail Hatchling: Bone in Mouth Visual"] = {
97801,
},
["Lashtail Hatchling: Throw Bone"] = {
97803,
},
["Ping Actors"] = {
97804,
285774,
292202,
},
["鞭尾幼龙被动"] = {
97809,
},
["信仰之跃"] = {
97817,
},
["太阳之核爆炸"] = {
97820,
},
["虚空之触"] = {
97821,
166166,
177303,
277754,
281184,
299171,
310956,
310967,
426298,
1264167,
1266856,
},
["Wave 1 Aggro Proc"] = {
97848,
},
["Wave 2 Aggro Proc"] = {
97849,
},
["Wave 3 Aggro Proc"] = {
97850,
},
["Wave 4 Aggro Proc"] = {
97851,
},
["4.1 - ZG Event - Booty Bay - Warning Booty Bay Quest Complete [DND]"] = {
97859,
},
["4.1 - ZG Event - Cancel Bwemba Aura [DND]"] = {
97864,
},
["Supplicant Channeling (Channel Anim)"] = {
97865,
},
["受伤的防御者治疗"] = {
97867,
},
["受伤的防御者治疗追踪"] = {
97868,
97869,
113376,
113377,
},
["Boss Emote Arygos 01"] = {
97878,
98657,
},
["Ping Deathwing 01"] = {
97879,
},
["Boss Emote Deathwing 01"] = {
97880,
},
["Boss Emote Deathwing 02"] = {
97881,
},
["Boss Emote Arygos 02"] = {
97883,
98660,
},
["中央火焰护盾"] = {
97885,
},
["保护老树干"] = {
97890,
},
["梅丽莎（埃达尔拉）成就光环"] = {
97905,
},
["玛瓦戈（曼努斯）成就光环"] = {
97906,
},
["泰兰（布雷南）成就光环"] = {
97907,
},
["米凯尔（克里斯蒂安）成就光环"] = {
97908,
},
["阿瑞诺思（矮人）成就光环"] = {
97909,
},
["卡尔德里克（迪斯）成就光环"] = {
97910,
},
["雷恩佐（法迪利克）成就光环"] = {
97911,
},
["梅拉桑（加拉瑟林）成就光环"] = {
97912,
},
["阿拉尔德（冈特尔）成就光环"] = {
97913,
},
["蕾莉莎（霍莉）成就光环"] = {
97914,
},
["尤琳达（凯雷）成就光环"] = {
97915,
},
["洛莎（米兹）成就光环"] = {
97916,
},
["4.1 - ZG Event Phase - Remove"] = {
97918,
},
["Ping Deathwing 02"] = {
97923,
},
["Boss Emote Deathwing 03"] = {
97924,
},
["Boss Emote Deathwing 04"] = {
97925,
},
["Boss Emote Deathwing 05"] = {
97926,
},
["Summon Fireborn Destruction"] = {
97935,
},
["[DND] Bwemba Root"] = {
97936,
},
["死亡之翼变形"] = {
97939,
401539,
},
["阿瑞苟斯变形"] = {
97940,
},
["4.1 - ZG Event - Bwemba Says - Location [DND]"] = {
97946,
},
["4.1 - ZG Event - Bwemba Says - Location (Bunny)[DND]"] = {
97947,
},
["返回标记"] = {
97952,
},
["纠缠之网"] = {
97955,
97961,
213484,
1292811,
1292817,
1293369,
1293454,
1293458,
},
["A Ritual of Flame: Power Bar (Player)"] = {
97956,
},
["Cosmetic Magic Aura"] = {
97960,
},
["暖气流喷管波动"] = {
97963,
97966,
97968,
98579,
98586,
98835,
101851,
},
["暖气流喷管"] = {
97964,
97965,
97967,
98501,
98502,
98575,
98578,
98585,
98833,
98834,
101849,
101850,
462679,
},
["The Sanctuary Must Not Fall: Summon Malorne"] = {
97976,
},
["Enable Tower Assault Unit Frame"] = {
97982,
},
["板块重构"] = {
97987,
},
["Suicide (No Log, Very Bloody, No Red State)"] = {
97997,
},
["Periodic Bloody Explosion Self Fear Suicide"] = {
97998,
},
["邪恶蛛网闪光"] = {
97999,
},
["先祖召唤"] = {
98000,
274738,
302904,
303075,
},
["格罗姆高守卫者"] = {
98004,
98005,
98009,
98011,
98012,
98013,
98022,
98470,
},
["See Kalecgos"] = {
98029,
},
["烈焰火雨"] = {
149387,
149389,
149396,
},
["Forlorn Spire Assault Credit"] = {
98041,
},
["Fire Druid: Summon Hamuul"] = {
98046,
},
["Fire Druid: Summon Leyara"] = {
98047,
},
["Summon Forlorn Spire Assault Camera"] = {
98048,
},
["Fire Druid: Burn"] = {
98049,
},
["Weather - Blizzard"] = {
98051,
},
["Forlorn Spire Assault Phase Timer"] = {
98052,
},
["Teleport: Forlorn Spire, Post Assault"] = {
98053,
},
["Emergency Extraction Initialize"] = {
98061,
},
["天气——暴雪"] = {
98062,
},
["阴燃根须"] = {
98064,
98078,
100643,
100658,
},
["Ping"] = {
98073,
110166,
114391,
144353,
159713,
171579,
187018,
190305,
190320,
191491,
191922,
192080,
192137,
193182,
193438,
194156,
194254,
194276,
194309,
194460,
194502,
194893,
194928,
195438,
195554,
195790,
195840,
197004,
197085,
197086,
197236,
197351,
197768,
198264,
198302,
198328,
198366,
198556,
198561,
198568,
198579,
198584,
199029,
199106,
199893,
199908,
203290,
206791,
209369,
210740,
210741,
212607,
212715,
214043,
218222,
218248,
218528,
218586,
219105,
219431,
220545,
220853,
221271,
225647,
225672,
233800,
234087,
237745,
239506,
239509,
239510,
239983,
240182,
241448,
241685,
241686,
242744,
243927,
243938,
244008,
244110,
244344,
244744,
244870,
244905,
245511,
245901,
246572,
246732,
246847,
247449,
248027,
250045,
250046,
250935,
250936,
251209,
251268,
251489,
251507,
252292,
253958,
254056,
254057,
254085,
254141,
254368,
254553,
254555,
254698,
255699,
256029,
256045,
256131,
256463,
256648,
257064,
257203,
258005,
258164,
258716,
258991,
259030,
259062,
259063,
259166,
259262,
259460,
259465,
259657,
259775,
260453,
261532,
261980,
262186,
262345,
263091,
263195,
263283,
263565,
263580,
263965,
263966,
264413,
265260,
265617,
265620,
265622,
265718,
266917,
267826,
268228,
268238,
268354,
268386,
268560,
268785,
268786,
268787,
269852,
272607,
272608,
275238,
275307,
275308,
276668,
278166,
278228,
279528,
281968,
281969,
281970,
281971,
282148,
283212,
283286,
283287,
283293,
283294,
283300,
283301,
283302,
283303,
283304,
283305,
283712,
283713,
283714,
283715,
283716,
283717,
283721,
283723,
283724,
283726,
283727,
283728,
283729,
283730,
283731,
283732,
283733,
283734,
283735,
283737,
283738,
283739,
283742,
283743,
283746,
283747,
283748,
283749,
283750,
283751,
283753,
283754,
283755,
284096,
284166,
285963,
286528,
287205,
287625,
290077,
290078,
290079,
290080,
291321,
291785,
292193,
292647,
292960,
294207,
294531,
295994,
296109,
298003,
299097,
299270,
299786,
299787,
300520,
300521,
300837,
300930,
305354,
305355,
305511,
305520,
306491,
306496,
306497,
306522,
306570,
306612,
307900,
308563,
308918,
309691,
310009,
310342,
311602,
311645,
311652,
311656,
311661,
311664,
311666,
311667,
311668,
311954,
315064,
318411,
318412,
318414,
318415,
318416,
318417,
318422,
319604,
319677,
320745,
321971,
329718,
331684,
331740,
332622,
332623,
332624,
332625,
333013,
333036,
334088,
335281,
335380,
335385,
335386,
343586,
343587,
343639,
364508,
364559,
364712,
364877,
365447,
385338,
388543,
392267,
398924,
},
["Ping 01"] = {
98074,
},
["Fire Druid: Summon Hyjal Protector"] = {
98082,
},
["Boss Emote Kalecgos 01"] = {
98086,
98689,
},
["Temp Portal to Hyjal"] = {
98092,
},
["Summon Portal 00 (MAIN)"] = {
98105,
},
["Summon Portal 01"] = {
98113,
},
["Summon Portal 02"] = {
98116,
},
["Summon Portal 03"] = {
98117,
},
["Summon Portal 04"] = {
98118,
},
["Summon Portal 05"] = {
98119,
},
["暮光龙裔变形"] = {
98120,
},
["Summon Wyrmkin Bunny (MAIN)"] = {
98121,
},
["Summon Wyrmkin Bunny 01"] = {
98127,
},
["Summon Wyrmkin Bunny 02"] = {
98128,
},
["Summon Wyrmkin Bunny 03"] = {
98129,
},
["Summon Wyrmkin Bunny 04"] = {
98130,
},
["Summon Wyrmkin Bunny 05"] = {
98131,
},
["暮光织法者变形"] = {
98134,
},
["召唤雷奥利斯的碎片"] = {
98135,
},
["暮光光束"] = {
434145,
},
["Boss Emote Kalecgos 02"] = {
98140,
98690,
},
["Supplicant Channel"] = {
98141,
},
["[DND] 4.1 - ZG Event - Bwemba Float Aura"] = {
98145,
},
["召唤石元素"] = {
98146,
},
["Emergency Extraction Triggered Script"] = {
98152,
105062,
124897,
},
["熔岩陷阱"] = {
98159,
98171,
98172,
98179,
282038,
284373,
},
["小精灵至传送门脉动光环"] = {
98161,
},
["Portal to Wisp Response"] = {
98162,
},
["龙族预光束效果"] = {
98163,
},
["被抓住"] = {
98169,
205044,
217969,
},
["Kalecgos Beam Impact"] = {
98173,
},
["Arcane Barrage Visual"] = {
98174,
},
["制造老鼠覆面"] = {
98177,
},
["制造老鼠"] = {
98178,
},
["丢老鼠"] = {
128806,
148092,
411630,
411814,
},
["召唤熔岩破坏者"] = {
98182,
},
["召唤焰鬼"] = {
98183,
},
["召唤焰鬼光环"] = {
98184,
},
["Portal Closed Credit"] = {
98186,
160712,
},
["Small Threat Towards Hyjal Wisp"] = {
98187,
},
["熔岩破坏者之花"] = {
98189,
},
["Dead Anim"] = {
98190,
},
["Portal Wisp Guardian Aura"] = {
98193,
},
["暮光炸弹投放光环"] = {
98194,
},
["Boss Emote Twilight 01"] = {
98195,
},
["奥术冲击宝珠"] = {
98196,
98199,
},
["Boss Emote Kalecgos Struggle"] = {
98197,
},
["Boss Emote Twilight 03"] = {
98198,
},
["传送泰蕾苟萨"] = {
98200,
},
["Reverse Cast Invis Beam"] = {
98202,
98828,
102532,
102816,
102841,
104558,
105273,
105286,
108021,
108073,
110342,
110991,
111037,
},
["泰蕾苟萨变形"] = {
98203,
98610,
},
["Summon Bomb Bunny"] = {
98209,
},
["Purple Lightning Periodic"] = {
98215,
},
["鼠肉落地"] = {
98216,
},
["Summon Bomb LIGHTNING Bunny"] = {
98225,
},
["平横条"] = {
98226,
},
["抛下副手武器"] = {
98227,
},
["Bomb Pulse Visual"] = {
98230,
},
["炸弹脉冲"] = {
98231,
},
["嘲讽最近攻击者"] = {
98234,
},
["鼠肉诱饵"] = {
98238,
},
["血性狂乱"] = {
98239,
143440,
143442,
144067,
156093,
156094,
156100,
160227,
167057,
198388,
203962,
214789,
216282,
221796,
250556,
250557,
250558,
250559,
253194,
254901,
269093,
277592,
317672,
444055,
453919,
467769,
1248073,
1248074,
1255765,
1256272,
1260192,
1260193,
1264342,
1264343,
1270875,
1295071,
1331311,
1331312,
},
["黑暗爆炸"] = {
98240,
},
["老鼠飞扑"] = {
98241,
},
["嚼食鼠肉"] = {
98242,
},
["窒息抓握：驾驶载具"] = {
98243,
},
["Smothering Grasp"] = {
98244,
},
["四级专注"] = {
98245,
},
["窒息抓握"] = {
98246,
},
["Smothering Submerge"] = {
98248,
},
["火山基地"] = {
98250,
},
["骑乘载具（忽略免疫）"] = {
98251,
},
["三级专注"] = {
98252,
},
["二级专注"] = {
98253,
},
["非凡专注"] = {
98254,
},
["Boss Emote Kalecgos 03"] = {
98257,
98692,
},
["喷发"] = {
159115,
170598,
170857,
174855,
213769,
213772,
236333,
236334,
236341,
236343,
263414,
266065,
266082,
266118,
266128,
267203,
273443,
273543,
273545,
273549,
281105,
326937,
341443,
341445,
368283,
378453,
388283,
388699,
393299,
393304,
397223,
398225,
455678,
1262437,
1290212,
1290213,
1290214,
},
["熔岩炽管"] = {
98265,
},
["召唤濒死的泰蕾苟萨"] = {
98267,
},
["燃烧饥饿"] = {
98268,
98283,
98284,
99200,
196432,
},
["泰蕾苟萨的攻击"] = {
98273,
},
["Force Worgen Altered Form"] = {
98274,
},
["Bomb Explosion Pulse"] = {
98278,
},
["阿曼尼的力量"] = {
98279,
98308,
},
["小型撕裂"] = {
98282,
},
["发射信号解散孤儿"] = {
98288,
98291,
},
["小型急奔"] = {
98292,
},
["召唤潜地熔岩虫"] = {
98294,
},
["冒泡"] = {
98296,
300407,
415131,
420507,
424674,
},
["自愿退出光环"] = {
98301,
100227,
},
["伪装效果"] = {
98306,
98312,
},
["Head Explode: Bloody Meat"] = {
98328,
},
["熔火之种"] = {
98333,
100141,
},
["Has Quest Invis 13"] = {
98345,
},
["Pulse Quest Invis 13"] = {
98347,
},
["Remove See Quest Invis 13"] = {
98349,
},
["See Cub Sparkles"] = {
98350,
},
["Summon Attachment Point 1"] = {
98351,
},
["Remove See Quest Invis 14"] = {
98353,
},
["Pulse Quest Invis 14"] = {
98354,
},
["Pulse Quest Invis 15"] = {
98362,
},
["Has Quest Invis 15"] = {
98363,
},
["Remove See Quest Invis 15"] = {
98364,
},
["Summon Attachment Point 2"] = {
98368,
},
["野蛮连射"] = {
98369,
98370,
98371,
100995,
100996,
},
["Summon Bunny Force Cast"] = {
98373,
},
["毒蝎形态"] = {
98379,
},
["孤儿的冰淇淋"] = {
98381,
},
["形态控制器"] = {
98386,
},
["At One Phase Aura"] = {
98389,
},
["群体确认"] = {
98399,
147126,
},
["火山爆发"] = {
98400,
98402,
},
["橡果种植"] = {
98403,
},
["元素冰淇淋 1"] = {
98404,
},
["The Furnace: Summon Rappelling Bunny"] = {
98428,
},
["The Furnace: Rope Visual"] = {
98429,
},
["The Furnace: Force Rope Visual"] = {
98430,
},
["The Furnace: Cancel Rope Visual"] = {
98431,
},
["At One Initialize"] = {
98432,
},
["Generic Quest Invisibility Detection 16"] = {
98433,
},
["龙类精华"] = {
98437,
},
["[DND] Generate Threat"] = {
98442,
},
["维库饮水角"] = {
98569,
},
["寄魂战鼓"] = {
98556,
},
["燃烧宝珠"] = {
98451,
98565,
},
["炽热山火"] = {
98462,
},
["岩浆"] = {
1239177,
},
["灼烧之速"] = {
98473,
99414,
},
["烈焰飞扑"] = {
98476,
101165,
},
["系住"] = {
98479,
},
["Summon Effect Vehicle"] = {
98480,
},
["Shield: Arcane Blue"] = {
98481,
},
["Initial Banish"] = {
98482,
},
["Qualifying Aura"] = {
98486,
},
["Tarecgosa intro Triggered Script"] = {
98487,
},
["触发火山喷发"] = {
98493,
},
["流星爆炸"] = {
98508,
98529,
98817,
},
["骑乘载具"] = {
156336,
308982,
},
["How Hot: Northwestern Credit"] = {
98514,
},
["How Hot: Northeastern Credit"] = {
98515,
},
["How Hot: Central Credit"] = {
98516,
},
["占领据点旗帜效果 - 联盟控制中"] = {
98519,
},
["How Hot: Northwestern Pool Trigger Aura"] = {
98521,
},
["How Hot: Northeastern Pool Trigger Aura"] = {
98522,
},
["How Hot: Central Pool Trigger Aura"] = {
98523,
},
["滚落的岩石"] = {
98524,
},
["流星警告"] = {
98525,
},
["占领据点旗帜效果 - 部落控制中"] = {
98527,
},
["绝种龟壳"] = {
98533,
},
["流星灼烧"] = {
98534,
99071,
99073,
99083,
99133,
99146,
99566,
},
["占领据点旗帜效果 - 联盟争夺中"] = {
98543,
},
["Invis Detection Swap"] = {
98544,
},
["占领据点旗帜效果 - 部落争夺中"] = {
98545,
},
["Generic Quest Invisibility Detection 17"] = {
98546,
},
["使用寄魂战鼓"] = {
98547,
},
["雷奥利斯的火花"] = {
98553,
},
["占领据点旗帜效果 - 中立"] = {
98554,
},
["占领据点旗帜 - 中立状态"] = {
98555,
},
["召唤护甲碎块"] = {
98558,
},
["远古琥珀"] = {
98560,
},
["Alignment Initialize"] = {
98563,
},
["Generic Quest Invisibility Detection 18"] = {
98564,
},
["翼手龙宝宝"] = {
98576,
98577,
98582,
262800,
262819,
265945,
},
["巫毒雕像"] = {
98588,
},
["召唤安伦"] = {
98590,
},
["Elemental Backwards Death"] = {
98591,
},
["地狱火之怒"] = {
98596,
1231256,
},
["Alignment Skybox Effect"] = {
98599,
},
["Kalecgos Casting"] = {
98603,
},
["Clone Transform Prep"] = {
98604,
},
["Kalecgos Transform"] = {
98612,
382168,
382169,
382172,
382175,
},
["保护希萨莉"] = {
98613,
},
["保护索罗和安伦"] = {
98614,
},
["标记位置"] = {
98616,
425220,
},
["蛛网抛掷"] = {
98618,
},
["烈焰之翼"] = {
98619,
98624,
98630,
170819,
170820,
221844,
},
["Feather Explosion"] = {
98629,
},
["戳鸟之矛命中"] = {
98633,
},
["Summon Tarecgosa Disc"] = {
98634,
},
["Carry Fire Hawk Egg Cancel"] = {
98637,
},
["Periodic Grow"] = {
98640,
},
["The Sanctuary Must Not Fall: Summon Controller"] = {
98644,
},
["The Sanctuary Must Not Fall: Summon Rhyolith"] = {
98645,
},
["Ping Demon Creator"] = {
98647,
260521,
},
["Periodic Ping"] = {
98648,
},
["Helen's Test Spell 2"] = {
98656,
},
["Boss Emote Arygos 03"] = {
98661,
},
["急救包扎"] = {
98662,
},
["Boss Emote Arygos 04"] = {
98663,
},
["Boss Emote Arygos 05"] = {
98664,
},
["Boss Emote Arygos 06"] = {
98665,
},
["Injured Druid of the Talon Credit"] = {
98666,
},
["Boss Emote Arygos 07"] = {
98667,
},
["Boss Emote Arygos 08"] = {
98668,
},
["Boss Emote Arygos 09"] = {
98669,
},
["Boss Emote Arygos 10"] = {
98670,
},
["Boss Emote Arygos 11"] = {
98671,
},
["Boss Emote Arygos 12"] = {
98672,
},
["The Sanctuary Must Not Fall: Summon Camera"] = {
98677,
},
["Fire Hawk Egg Retrieved"] = {
98680,
},
["Summon Storm Crow Rescue Vehicle"] = {
98693,
},
["Boss Emote Kalecgos 04"] = {
98694,
},
["Boss Emote Kalecgos 05"] = {
98695,
},
["Boss Emote Kalecgos 06"] = {
98696,
},
["Boss Emote Kalecgos 07"] = {
98697,
},
["Boss Emote Kalecgos 08"] = {
98698,
},
["Forcecast Summon Storm Crow Rescue"] = {
98699,
},
["Reverse Cast Generic Invisible Beam (DEMON CREATOR)"] = {
98700,
},
["CLICK ME"] = {
98702,
144833,
147479,
147481,
147483,
},
["萨弗拉斯重击"] = {
98713,
458249,
},
["Camera Beam Target"] = {
98704,
},
["Interrupt (PBTable)"] = {
98715,
},
["Player Summon Moonbeams"] = {
98720,
},
["Summon Small Moonbeam 01"] = {
98721,
},
["Moonbeam Visual (small)"] = {
98722,
},
["FlySwimRun Anim"] = {
98723,
},
["Summon Small Moonbeam 02"] = {
98724,
},
["Force Fire Hawk Hatchling"] = {
98725,
},
["Loot Fire Hawk Hatchling Ping"] = {
98726,
},
["Summon Small Moonbeam 03"] = {
98729,
},
["Summon Small Moonbeam 04"] = {
98730,
},
["Summon Small Moonbeam 05"] = {
98731,
},
["Summon Small Moonbeam 06"] = {
98732,
},
["Summon Small Moonbeam 07"] = {
98735,
},
["Lift Off"] = {
98737,
169803,
},
["Summon Rise Locale"] = {
98738,
},
["Summon Small Moonbeam 08"] = {
98739,
},
["Locket A: Summon Valstann"] = {
98741,
},
["Locket A: Summon Rajaxx"] = {
98742,
},
["See Quest Invis 29"] = {
98743,
100554,
105001,
115446,
119404,
128574,
},
["Locket B: Summon Leyara"] = {
98744,
},
["Locket B: Summon Fandral"] = {
98745,
},
["Locket B: Summon Istaria"] = {
98746,
},
["Locket C: Summon Leyara"] = {
98747,
},
["Locket C: Summon Fandral"] = {
98748,
},
["Reverse Cast Ride (First Available)"] = {
98749,
},
["Summon Large Moonbeam 02"] = {
98751,
},
["Locket A: Summon Controller"] = {
98752,
},
["Summon Large Moonbeam 03"] = {
98755,
},
["驯服的火鹰飞行光环"] = {
98756,
},
["召唤驯服的火鹰"] = {
98757,
},
["Summon Large Moonbeam 04"] = {
98758,
},
["Locket B: Summon Controller"] = {
98759,
},
["Locket C: Summon Controller"] = {
98760,
},
["Moonbeam Visual (Large)"] = {
98763,
},
["Summon Large Moonbeam 05"] = {
98772,
},
["Summon Large Moonbeam 06"] = {
98773,
},
["Summon Large Moonbeam 07"] = {
98774,
},
["重殴至死"] = {
98775,
},
["Summon Large Moonbeam 08"] = {
98776,
},
["Summon Large Moonbeam 09"] = {
98777,
},
["Summon Large Moonbeam 10"] = {
98778,
},
["Summon Large Moonbeam 11"] = {
98779,
},
["Summon Large Moonbeam 12"] = {
98780,
},
["Summon Large Moonbeam 13"] = {
98781,
},
["Cancel Fire Hawk Egg Retrieved"] = {
98782,
},
["Summon Large Moonbeam 14"] = {
98783,
},
["Summon Large Moonbeam 15"] = {
98784,
},
["Summon Large Moonbeam 16"] = {
98785,
},
["Summon Large Moonbeam 17"] = {
98786,
},
["Summon Large Moonbeam 18"] = {
98787,
},
["Summon Large Moonbeam 19"] = {
98788,
},
["Summon Large Moonbeam 20"] = {
98789,
},
["Summon Large Moonbeam 21"] = {
98790,
},
["Summon Large Moonbeam 22"] = {
98791,
},
["Summon Large Moonbeam 23"] = {
98792,
},
["Small Threat Towards Windcaller"] = {
98793,
},
["召唤火妖刺客"] = {
98794,
},
["Summon Flamewaker Assassin AICast"] = {
98795,
},
["Summon Flamewaker Assassin AICast Periodic"] = {
98796,
},
["Summon Large Moonbeam 24"] = {
98797,
},
["Summon Small Moonbeam 09"] = {
98798,
},
["Summon Small Moonbeam 10"] = {
98799,
},
["Summon Small Moonbeam 11"] = {
98800,
},
["Summon Small Moonbeam 12"] = {
98801,
},
["Summon Small Moonbeam 13"] = {
98802,
},
["Summon Small Moonbeam 14"] = {
98803,
},
["Summon Small Moonbeam 15"] = {
98804,
},
["Summon Small Moonbeam 16"] = {
98805,
},
["Summon Small Moonbeam 17"] = {
98806,
},
["Summon Small Moonbeam 18"] = {
98807,
},
["Summon Small Moonbeam 19"] = {
98808,
},
["Summon Small Moonbeam 20"] = {
98809,
},
["Summon Small Moonbeam 21"] = {
98810,
},
["Summon Small Moonbeam 22"] = {
98811,
},
["Summon Small Moonbeam 23"] = {
98812,
},
["Summon Small Moonbeam 24"] = {
98813,
},
["Kalecgos Aspect"] = {
98814,
},
["Boss Emote Arygos 13"] = {
98815,
},
["神射手的目标"] = {
98818,
},
["Alignment Completion"] = {
98820,
},
["Locket C: Fandral Transform"] = {
98821,
},
["Furnace Phase Update"] = {
98825,
},
["Furnace Assault Credit"] = {
98826,
},
["火鸦形态"] = {
98827,
},
["烈焰德鲁伊形态"] = {
98829,
},
["Cancel Skybox"] = {
98830,
},
["Post-Alignment Phase Aura"] = {
98831,
},
["Disciplines Excluded Aura"] = {
98836,
},
["火热之足"] = {
98837,
},
["束缚火元素"] = {
98838,
99044,
269918,
},
["[DND] Scared"] = {
98841,
},
["Immune CC+Stun+Move"] = {
98844,
},
["Drone Hover"] = {
98845,
},
["蛛网抛投"] = {
98847,
448362,
},
["Summon Descend Locale"] = {
98850,
99095,
99437,
},
["产卵"] = {
98851,
99097,
99442,
115254,
115259,
182834,
367469,
367473,
368265,
1298273,
1298282,
1306390,
1312181,
1312195,
},
["二重身"] = {
98852,
98854,
98865,
98866,
},
["Hate Master's Threat List"] = {
98855,
},
["爬行者"] = {
98858,
},
["Base Visual"] = {
98860,
106814,
},
["反抗军营地防御者 - 失败"] = {
98862,
},
["爆燃之火"] = {
98868,
98879,
98884,
},
["灼烧地面"] = {
98871,
},
["召唤织网蛛"] = {
98872,
},
["熔岩波浪"] = {
218674,
229313,
229327,
229328,
248761,
375492,
375501,
402822,
},
["Sanctuary"] = {
98877,
},
["召唤中尉"] = {
98878,
},
["Foothold Credit, See Invis, and Phase Switch"] = {
98890,
},
["训练假人制造者"] = {
98892,
},
["流星雨"] = {
98897,
130849,
138042,
138045,
139248,
140529,
140530,
165864,
1291769,
1291771,
},
["HMC Dummy Effect Self 2"] = {
98901,
},
["HMC Dummy Effect Self 3"] = {
98902,
},
["HMC Dummy Effect Self 4"] = {
98904,
},
["HMC Dummy Effect Self 5"] = {
98905,
},
["烈焰之女"] = {
98912,
},
["HMC Dummy Effect Current Target 2"] = {
98915,
},
["HMC Dummy Effect Current Target 3"] = {
98916,
},
["HMC Dummy Effect Periodic Aura"] = {
98917,
133347,
133365,
133366,
},
["磁力充能"] = {
98919,
399712,
},
["Generic Quest Invisibility Detection 19"] = {
98920,
},
["Flag Druid Tree, Stage 2 Tracking Quest"] = {
98922,
100553,
},
["Pick Up Valstann"] = {
98923,
},
["Switch Hands"] = {
98925,
},
["消灭瓦斯坦恩"] = {
98926,
},
["Invis"] = {
98929,
152540,
186932,
},
["召唤玛法里奥·怒风"] = {
98935,
},
["HMC Dummy Effect Passenger 1"] = {
98936,
},
["HMC Dummy Effect Passenger 2"] = {
98937,
},
["HMC Dummy Effect Vehicle Hierarchy 1"] = {
98938,
},
["Hallegosa Summon Disc"] = {
98939,
99094,
},
["召唤将军泰尔迪斯·月落"] = {
98941,
},
["Cosmetic - Polymorph Impact (visual only - very large)"] = {
98942,
},
["Summon Dragon Disc"] = {
98943,
99098,
},
["Player Cast Disc Summon"] = {
98944,
99096,
},
["HMC Dummy Effect Vehicle Hierarchy 2"] = {
98945,
},
["Disc Summon Aura"] = {
98946,
},
["黑曜石尖刺迸发"] = {
98947,
98974,
98984,
98986,
},
["哈蕾苟萨变形"] = {
98948,
},
["爆裂打击"] = {
99012,
},
["Item - Death Knight T12 Blood 2P Bonus"] = {
98956,
},
["Item - Death Knight T12 Blood 4P Bonus"] = {
98966,
},
["Item - Death Knight T12 DPS 2P Bonus"] = {
98970,
},
["阴燃符文"] = {
98971,
},
["猛拽"] = {
196672,
220599,
},
["黑曜石毁灭"] = {
98973,
98979,
},
["平台"] = {
98975,
230376,
232537,
},
["Leyara's Sorrow Skybox"] = {
98978,
},
["Invis Pre Visual"] = {
98983,
100153,
},
["召唤黑曜石畸体"] = {
98987,
},
["Forcecast Summon Obsidian Monstrosity"] = {
98988,
},
["Phase Shift: Foothold Completion"] = {
98990,
},
["Foothold Completion Phase Timer"] = {
98991,
},
["Phase Shift: Foothold Completion + Extra"] = {
98992,
},
["Item - Death Knight T12 DPS 4P Bonus"] = {
98996,
},
["清除烬网细丝"] = {
98997,
},
["Item - Druid T12 Feral 2P Bonus"] = {
99001,
},
["双翼"] = {
99004,
99005,
292875,
315502,
320816,
320818,
362973,
},
["心火"] = {
99007,
},
["Item - Druid T12 Feral 4P Bonus"] = {
99009,
},
["烟幕"] = {
99011,
311743,
312266,
312715,
411614,
411623,
441640,
445872,
},
["Item - Druid T12 Restoration 2P Bonus"] = {
99013,
},
["烈焰之子的力量"] = {
99014,
99050,
99051,
99054,
99056,
},
["Item - Druid T12 Restoration 4P Bonus"] = {
99015,
},
["Remove Foot Hold Completion Phase on Demon Creator"] = {
99016,
},
["Bind Fire Elemental Stalker Spell 1"] = {
99018,
},
["Item - Druid T12 Balance 2P Bonus"] = {
99019,
},
["拽回"] = {
99020,
},
["召唤格温"] = {
99022,
},
["召唤布罗尔"] = {
99023,
},
["召唤萨萨里安"] = {
99024,
192281,
192282,
192283,
222219,
},
["泰蕾苟萨的脉动"] = {
99025,
},
["火焰之种"] = {
357429,
357430,
},
["召唤基沙恩"] = {
99027,
274917,
},
["召唤克斯宾"] = {
99028,
},
["召唤法戈"] = {
99030,
},
["Start Foothold Completion Event"] = {
99031,
},
["召唤布鲁尔"] = {
99032,
},
["Tarecgosa's Pulse Aura 00"] = {
99033,
},
["Tarecgosa's Pulse Aura 01"] = {
99034,
},
["燃烧的树人"] = {
99035,
},
["Tarecgosa's Pulse 01"] = {
99036,
},
["磁棒闪光"] = {
99037,
},
["活动熔岩"] = {
99045,
100406,
100407,
100588,
269917,
},
["Bind Fire Elemental Stalker Spell 2"] = {
99046,
},
["Bind Fire Elemental Stalker Spell 3"] = {
99047,
},
["阴燃毁灭"] = {
99048,
},
["Item - Druid T12 Balance 4P Bonus"] = {
99049,
},
["Item - Hunter T12 2P Bonus"] = {
99057,
},
["Item - Hunter T12 4P Bonus"] = {
99059,
},
["Item - Mage T12 2P Bonus"] = {
99061,
},
["Item - Mage T12 4P Bonus"] = {
99064,
},
["玛法里奥护卫光环"] = {
99066,
},
["Item - Paladin T12 Holy 2P Bonus"] = {
99067,
},
["符文光环"] = {
99068,
},
["无上圣火"] = {
99069,
},
["Item - Paladin T12 Holy 4P Bonus"] = {
99070,
},
["Item - Paladin T12 Protection 2P Bonus"] = {
99074,
},
["正义烈焰"] = {
273140,
},
["烈焰庇护"] = {
99090,
},
["Item - Paladin T12 Protection 4P Bonus"] = {
99091,
},
["Item - Paladin T12 Retribution 2P Bonus"] = {
99093,
},
["Cosmetic Javelin"] = {
99106,
},
["孤儿的绿色气球"] = {
99110,
},
["Item - Paladin T12 Retribution 4P Bonus"] = {
99116,
},
["绿色气球示意孤儿"] = {
99120,
},
["[DND] 4.1 - ZG Evet - Cat Hunter - Abandon Quest"] = {
99121,
},
["Smoldering Strafe"] = {
99122,
99141,
},
["炽炎之热"] = {
99125,
100459,
401862,
406728,
},
["灼热伏击"] = {
99127,
},
["流淌毒液"] = {
99130,
},
["Item - Priest T12 Healer 2P Bonus"] = {
99134,
},
["Item - Priest T12 Healer 4P Bonus"] = {
99135,
},
["Strafe Bunny"] = {
99140,
},
["气球绳"] = {
99143,
},
["Item - Priest T12 Shadow 2P Bonus"] = {
99154,
},
["Item - Priest T12 Shadow 4P Bonus"] = {
99157,
},
["暗黑之焰"] = {
99158,
},
["孤儿的黄色气球"] = {
99160,
},
["黄色气球示意孤儿"] = {
99161,
},
["召唤部落气球"] = {
99162,
},
["孤儿的部落气球"] = {
99163,
},
["部落气球示意孤儿"] = {
99164,
},
["召唤联盟气球"] = {
99165,
},
["孤儿的联盟气球"] = {
99166,
},
["联盟气球示意孤儿"] = {
99167,
},
["Item - Rogue T12 2P Bonus"] = {
99174,
},
["Item - Rogue T12 4P Bonus"] = {
99175,
},
["康复之风"] = {
99176,
99177,
99178,
99179,
101854,
},
["召唤康复之风"] = {
99183,
99184,
},
["Burnt Tree Visual"] = {
99185,
},
["急速之焰"] = {
99186,
},
["灼热毁灭"] = {
99187,
},
["精通之焰"] = {
99188,
},
["烈焰之潮"] = {
99189,
},
["Item - Shaman T12 Restoration 2P Bonus"] = {
99190,
},
["Item - Shaman T12 Restoration 4P Bonus"] = {
99195,
},
["泰蕾苟萨的气息"] = {
99197,
},
["火祭"] = {
149274,
149275,
149624,
},
["Summon Enabler"] = {
99201,
},
["驯服火焰"] = {
99202,
},
["100%威胁值降低"] = {
99203,
282723,
},
["Item - Shaman T12 Elemental 2P Bonus"] = {
99204,
},
["Item - Shaman T12 Elemental 4P Bonus"] = {
99206,
},
["Item - Shaman T12 Enhancement 2P Bonus"] = {
99209,
},
["风暴火焰"] = {
99212,
},
["Item - Shaman T12 Enhancement 4P Bonus"] = {
99213,
},
["熔火流星"] = {
99215,
99274,
99553,
99554,
100055,
100059,
102109,
102110,
},
["Engulfing Flames Near Visual"] = {
99216,
422191,
},
["Engulfing Flames Middle Visual"] = {
99217,
},
["Engulfing Flames Far Visual"] = {
99218,
},
["粘性蛛网"] = {
99219,
99223,
99230,
99231,
126584,
224457,
372160,
372680,
378232,
397123,
436072,
436073,
436075,
456212,
456213,
},
["Item - Warlock T12 2P Bonus"] = {
99220,
},
["火焰小鬼"] = {
99221,
},
["Item - Warlock T12 4P Bonus"] = {
99229,
},
["钢铁之怒"] = {
99233,
159782,
161985,
},
["Item - Warrior T12 DPS 2P Bonus"] = {
99234,
},
["Item - Warrior T12 DPS 4P Bonus"] = {
99238,
},
["Item - Warrior T12 Protection 2P Bonus"] = {
99239,
},
["Item - Warrior T12 Protection 4P Bonus"] = {
99242,
},
["烈焰德鲁伊"] = {
99244,
},
["Stealing Credit"] = {
99249,
},
["荣耀烈焰"] = {
146038,
153926,
385528,
459453,
459469,
459472,
459475,
459586,
466040,
466042,
467230,
474193,
1219245,
1248723,
},
["磨难"] = {
99253,
99254,
99255,
99258,
},
["饱受磨难"] = {
99257,
99489,
212178,
312502,
350123,
356598,
},
["磨难碎片"] = {
99259,
},
["生命之焰"] = {
1262659,
},
["熔火巨石"] = {
99265,
99275,
252731,
252733,
252734,
315978,
315983,
315984,
315985,
332879,
372108,
372110,
384829,
},
["流星巨石"] = {
99266,
},
["Suicide"] = {
99270,
},
["挥发毒液"] = {
99280,
},
["Despawn Shark"] = {
99285,
},
["提供神圣米糕"] = {
99290,
},
["怒焰"] = {
99292,
388107,
390192,
428361,
428362,
428363,
428364,
},
["Meteor Impact Additional Missile"] = {
99293,
},
["奥术束缚"] = {
398970,
1255224,
},
["易燃"] = {
99296,
346296,
},
["联盟潜艇门传送"] = {
99299,
},
["部落潜艇门传送"] = {
99300,
},
["碾米"] = {
99314,
},
["立即消灭"] = {
99316,
},
["AOE Ping"] = {
99320,
99344,
},
["萨尔的气之光环"] = {
99324,
101161,
},
["Time for Slime: Create Slime Mold Cover"] = {
99325,
},
["Fire Worm Cosmetic"] = {
99327,
},
["Time for Slime: Create Slime Mold"] = {
99328,
},
["抱起小章鱼"] = {
99339,
99340,
},
["取消凯希尔的雷象"] = {
99341,
},
["贝尔洛克之刃"] = {
99342,
},
["Elemental Bonds (Uldum): Summon Controller"] = {
99345,
},
["地狱火之刃"] = {
99350,
},
["毁灭之刃"] = {
99352,
350422,
350448,
},
["Escargot A Go-Go: Create Snail Cover"] = {
99356,
},
["Escargot A Go-Go: Create Snail"] = {
99357,
},
["Elemental Bonds (Uldum): Power Bar"] = {
99358,
},
["Elemental Bonds (Uldum): Event Trigger Script/Skybox"] = {
99360,
},
["饥饿"] = {
99361,
134667,
142630,
143358,
165135,
204029,
213320,
252322,
302302,
313662,
334274,
338351,
1287956,
1307054,
},
["Summon Rise Locale 2"] = {
99366,
},
["Lava Worm Trigger Spell"] = {
99367,
},
["Elemental Bonds (Uldum): Summon Whirling Vortex"] = {
99377,
},
["Slow Spin"] = {
99380,
},
["General Trigger 1 on Platform"] = {
99382,
},
["Double Cyclone Visual"] = {
99385,
},
["移除尸虫幼儿"] = {
99387,
},
["印随目标"] = {
99388,
100358,
},
["印随"] = {
99389,
99390,
100359,
100360,
},
["蓝龙精华"] = {
99391,
},
["Elemental Bonds (Uldum): Summon Thrall"] = {
99415,
},
["捕捉龙虾"] = {
99424,
},
["龙虾骑乘光环"] = {
99425,
},
["焚烧之云"] = {
99426,
},
["燃尽"] = {
298571,
299085,
},
["Fisherman's Hat State"] = {
99434,
},
["取消格瑞诺尔的诱饵"] = {
99436,
},
["取消捕捉龙虾"] = {
99451,
99466,
},
["炽炎之能"] = {
99462,
100532,
100636,
},
["羽蜕"] = {
99464,
99465,
99504,
100836,
100839,
},
["[DND] Poisoned Adventurer Sparkles"] = {
99467,
},
["Mod Aura Vision - Quest Zone Specific 1"] = {
99468,
},
["Remove Mod Aura Vision - Quest Zone Specific 1"] = {
99470,
},
["美味小龙虾：制造石牛小龙虾覆面"] = {
99471,
},
["美味小龙虾：制造石牛小龙虾"] = {
99473,
},
["4.1 - ZG Event - Abandon Quest 01 [DND]"] = {
99475,
},
["提供食物"] = {
119916,
256177,
},
["Sleep (Ultra-High Priority)"] = {
99480,
},
["返回传送门"] = {
99481,
99482,
},
["Looping Stand Anim Kit, Variant 3"] = {
99484,
102428,
},
["Looping Stand Anim Kit, Variant 4"] = {
99485,
102427,
},
["抱起小鸡"] = {
99486,
99487,
},
["魔枢相位转换"] = {
99488,
},
["送酒"] = {
99491,
},
["取消送酒"] = {
99492,
},
["取消送酒（指定）"] = {
99493,
},
["黑暗光柱"] = {
173202,
},
["Sparkle"] = {
99495,
},
["Summon Beam Stalker"] = {
99499,
99501,
220654,
},
["Molten Feather Cosmetic"] = {
99507,
},
["丢青蛙"] = {
332533,
332537,
346389,
},
["[DND] Throw Frog - Credit"] = {
99513,
},
["研磨玉米"] = {
99514,
},
["倒计时"] = {
99515,
99516,
99517,
99519,
133933,
322436,
338309,
342689,
342891,
363644,
382003,
394884,
417579,
439894,
},
["拾起完好的土豆"] = {
99520,
},
["选择开胃香料"] = {
99521,
},
["寻找鲜鱼"] = {
99522,
},
["寻找新鲜禽肉"] = {
99523,
},
["[DND] Give Frog"] = {
99524,
},
["[DND] Give Decoy Kit"] = {
99525,
},
["炽炎之能召唤"] = {
99528,
},
["焚烧之云召唤"] = {
99529,
},
["恶毒兽皮斗篷"] = {
99535,
},
["恶毒毛皮斗篷"] = {
99536,
},
["恶毒烬丝斗篷"] = {
99537,
},
["召唤熔岩喷注"] = {
99538,
99555,
},
["恶毒蓝宝石之戒"] = {
99539,
},
["恶毒琥珀指环"] = {
99540,
},
["恶毒红宝石徽记"] = {
99541,
},
["恶毒蓝宝石挂坠"] = {
99542,
},
["恶毒琥珀坠饰"] = {
99543,
},
["恶毒红宝石项圈"] = {
99544,
},
["炽炎之爪新兵变形"] = {
99550,
100350,
},
["流星撞击"] = {
99558,
},
["Cosmetic Fire Portal"] = {
99564,
},
["Blazing Power Prevention Aura"] = {
99565,
},
["熔火喷涌"] = {
99572,
99581,
200509,
207292,
306789,
306898,
306899,
346209,
346210,
374366,
374367,
403101,
403110,
406593,
406594,
432277,
},
["无尽时光宝珠生成效果"] = {
99577,
},
["火种术"] = {
99587,
99588,
99727,
99728,
},
["许可"] = {
99594,
},
["Alysrazor Anim Replacement Set"] = {
99595,
},
["奥利瑟拉佐尔跑圈"] = {
99604,
},
["Phoenix Down"] = {
99620,
99738,
},
["弗林特洛克的土拨鼠瞄准镜"] = {
99621,
},
["Flintlocke's Woodchucker (DND)"] = {
99622,
},
["松鼠之眼"] = {
99624,
},
["无尽时光宝珠光束"] = {
99627,
101026,
},
["萨尔的水之光环"] = {
99628,
},
["无情跳跃"] = {
99629,
99633,
107526,
130188,
130189,
469646,
469773,
472052,
472053,
472054,
472081,
1253270,
1283244,
1283247,
1296448,
},
["无尽时光宝珠打击效果"] = {
99632,
},
["Elemental Bonds (Vashj'ir): Summon Controller"] = {
99635,
},
["Elemental Bonds (Vashj'ir): Power Bar"] = {
99642,
},
["无尽时光之眼侦测隐形15"] = {
99645,
},
["反馈火焰"] = {
99649,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event A)"] = {
99661,
},
["从火焰之地传送至复苏之地"] = {
99662,
},
["Elemental Bonds (Vashj'ir): Summon Varian (Event A)"] = {
99665,
},
["Elemental Bonds (Vashj'ir): Generic Swim Anim Overrides"] = {
99666,
},
["泰蕾苟萨传送"] = {
99670,
},
["Remove See Invis"] = {
99671,
},
["Fire Hawk Exit Blackout"] = {
99672,
},
["Return Teleport to The Furnace"] = {
99673,
},
["返回熔炉"] = {
99674,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event B)"] = {
99675,
},
["Elemental Bonds (Vashj'ir): Summon Aggra (Event B)"] = {
99676,
},
["Elemental Bonds (Vashj'ir): Summon Male Orc Kid (Event C)"] = {
99677,
},
["Elemental Bonds (Vashj'ir): Summon Female Orc Kid (Event C)"] = {
99678,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event C)"] = {
99679,
},
["Elemental Bonds (Vashj'ir): Summon Aggra (Event C)"] = {
99680,
},
["毁灭之锤"] = {
99681,
470132,
1229317,
},
["Elemental Bonds (Vashj'ir): Summon Doomhammer (Event A)"] = {
99682,
},
["Elemental Bonds (Vashj'ir): Camera Channel"] = {
99683,
},
["翻滚浪潮"] = {
99688,
},
["拯救阿格娜"] = {
99689,
},
["晚饭时间"] = {
99693,
99694,
347399,
},
["See Kurdran in Kirthaven [Internal Only]"] = {
99696,
},
["Elemental Bonds (Vashj'ir): Summon Aggra (Event D)"] = {
99697,
},
["Elemental Bonds (Vashj'ir) - Dream State"] = {
99698,
},
["Elemental Bonds (Vashj'ir): Summon Thrall (Event D)"] = {
99701,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius (Event D)"] = {
99703,
},
["考达拉传送门"] = {
99710,
},
["Sessile"] = {
99716,
237939,
},
["召唤饥饿的巢鸟"] = {
99723,
100363,
},
["Jump-to"] = {
99724,
99726,
},
["Blazing Broodmother Cosmetic"] = {
99734,
},
["火焰之地目标引导"] = {
99750,
},
["烈焰仪式"] = {
99751,
99759,
208873,
427974,
427984,
433846,
443727,
443734,
443775,
443824,
443825,
443901,
},
["火鹰之焰"] = {
99802,
99804,
},
["Spirit of Redemption"] = {
99755,
255270,
},
["炽热打击"] = {
99756,
166927,
403443,
},
["Boss Emote Tarecgosa 05"] = {
99774,
},
["弹出所有乘客"] = {
99792,
158747,
},
["火焰漩涡"] = {
99793,
},
["Camera Switch"] = {
99799,
},
["Player Trophy Initialize"] = {
99805,
99869,
},
["Ping Tarecgosa"] = {
99806,
99874,
},
["法术之焰"] = {
99809,
134234,
},
["烈焰之钳"] = {
99812,
100768,
},
["Destroy Clones"] = {
99815,
99873,
},
["火焰飓风"] = {
99817,
428986,
},
["米露恩的召唤 - 召唤生物"] = {
99820,
},
["投掷水晶牢笼陷阱"] = {
99836,
},
["投掷献祭陷阱"] = {
99839,
},
["熔喉裂隙"] = {
99841,
},
["炽热之爪"] = {
99843,
99844,
},
["Cosmetic - Chains (Felbeast)"] = {
99858,
},
["Lava Fire Ring"] = {
99870,
},
["注入"] = {
99875,
228795,
228820,
228821,
1234208,
1246956,
1256227,
1256228,
1264909,
1269187,
},
["烬网细丝"] = {
99879,
},
["召唤阿莱克丝塔萨"] = {
99880,
399759,
420864,
},
["召唤诺兹多姆"] = {
99883,
},
["召唤阿格娜"] = {
99887,
},
["召唤萨尔"] = {
99891,
134061,
149464,
154565,
154566,
154646,
154647,
154655,
154656,
154667,
154668,
154674,
161664,
168774,
338587,
338588,
350610,
356862,
},
["Summon Whole Cast And Phase Shift"] = {
99900,
108994,
109918,
},
["零点力量+零点再生"] = {
99905,
118357,
},
["甩开它！"] = {
99906,
99909,
},
["持续击退"] = {
99908,
351069,
},
["赤红之吻"] = {
99911,
},
["掷木桩"] = {
400796,
},
["炽热烈焰"] = {
99918,
442186,
},
["奥利瑟拉佐尔能量满"] = {
99920,
},
["炽炎之爪变形者变形"] = {
99923,
},
["炽炎之爪变形移除"] = {
99924,
},
["咬苹果"] = {
99926,
},
["[DND] Dousing Agent - Quest Credit"] = {
99930,
},
["烈焰之翼取消光环"] = {
99932,
},
["Molten Feather Aura Multi-Cancel"] = {
99933,
},
["锯裂"] = {
99936,
99937,
280569,
},
["木桩打击"] = {
99938,
193347,
203688,
},
["地面碎裂"] = {
99944,
},
["抓狂"] = {
99945,
99947,
99948,
100129,
},
["召唤暗影之门"] = {
99949,
99950,
},
["Cancel Shadow Gate Debuffs"] = {
99954,
},
["Elemental Bonds (Deepholm): Summon Controller"] = {
99955,
},
["Elemental Bonds (Deepholm): Power Bar"] = {
99961,
},
["烬网卵孵化"] = {
99967,
},
["地面猛击"] = {
99975,
119684,
121087,
121285,
121287,
135497,
},
["Elemental Bonds (Deepholm): Summon Thrall (Event D)"] = {
99983,
},
["温热之钳"] = {
99984,
},
["Spear Target"] = {
99988,
},
["易燃爆炸"] = {
290043,
1215156,
},
["灼热之血"] = {
137976,
},
["烬网防止"] = {
99995,
},
["阴燃光环"] = {
99997,
464532,
},
["Elemental Bonds (Deepholm): Thrall Explosion"] = {
100004,
},
["Elemental Bonds (Deepholm): Thrall Explosion 2"] = {
100006,
},
["召唤烬网幼蛛"] = {
100009,
111106,
},
["收养1只小狗"] = {
100018,
},
["收养10只小狗"] = {
100019,
},
["狠咬一口"] = {
100020,
},
["奥利瑟拉佐尔狂暴光环"] = {
100021,
},
["奥利瑟拉佐尔狂暴光环 2"] = {
100022,
},
["印随取消"] = {
100023,
100362,
},
["奥利瑟拉之锋"] = {
100029,
100038,
},
["Test Spell"] = {
162734,
164003,
198406,
291861,
292994,
317743,
342465,
},
["Generic Quest Invisibility Detection 22"] = {
100044,
},
["Boss Emote Tarecgosa Death"] = {
100045,
},
["召唤爆虫"] = {
100054,
},
["狂乱护主"] = {
100064,
},
["熔火齐射"] = {
121182,
},
["左侧拍击"] = {
100076,
100090,
},
["右侧拍击"] = {
100078,
100091,
},
["搔挠"] = {
100082,
100092,
},
["向右击退"] = {
100084,
},
["向左击退"] = {
100085,
},
["向前击退"] = {
100086,
281171,
},
["向后击退"] = {
100087,
462804,
},
["Generic Dummy Cast"] = {
100088,
},
["召唤浓烟雏鸟"] = {
100096,
},
["Molten Egg Trash Call"] = {
100097,
100098,
},
["Alysrazor Cosmetic Egg Xplosion"] = {
100099,
},
["折磨之焰"] = {
100102,
},
["狂暴挥砍"] = {
100130,
187342,
202539,
},
["Aggro Demon Creator"] = {
100142,
135995,
},
["米露恩的召唤 - 召唤蝴蝶"] = {
100148,
},
["米露恩的召唤 - 召唤兔子"] = {
100149,
},
["米露恩的召唤 - 召唤鹿"] = {
100151,
},
["石母的祝福"] = {
100152,
},
["炽热踩踏"] = {
205829,
},
["Tarecgosa Whisper 00"] = {
100159,
},
["炽热折磨"] = {
326796,
},
["Elemental Bonds (Deepholm): Summon Therazane Controller"] = {
100168,
},
["烈焰世界"] = {
100171,
203280,
422061,
422172,
422185,
422187,
422188,
422189,
422190,
422192,
422193,
422232,
422234,
422242,
422495,
},
["召唤爬行地狱火"] = {
100220,
},
["爬行地狱火"] = {
100221,
100223,
100237,
},
["Creeping Inferno Master Aura"] = {
100224,
},
["大地之路"] = {
100225,
},
["Elemental Bonds (Deepholm): Summon Path of Earth Vehicle"] = {
100226,
},
["Legendary Portal Cosmetic"] = {
100233,
},
["Stand Anim w/ No Variants - low priority"] = {
100241,
},
["Teleport Player to NEXUS LEGENDARY"] = {
100244,
},
["Branch of Nordrassil Boss Cosmetic"] = {
100255,
},
["烈火洪流"] = {
1265992,
},
["旋壳"] = {
100263,
126820,
126821,
139178,
139182,
147427,
147429,
147570,
147571,
147590,
147591,
202291,
202292,
250212,
250213,
394701,
394707,
424744,
424746,
427189,
427190,
454375,
454377,
1291759,
1291777,
1291916,
1291917,
1291918,
1291919,
1296061,
1296062,
1296070,
},
["融化"] = {
1269376,
},
["Legendary Dummy Cast"] = {
100266,
},
["传送至深渊裂口"] = {
100268,
},
["变形（玛法里奥）"] = {
100310,
},
["变形（哈缪尔）"] = {
100311,
},
["Legs Submerge"] = {
100312,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius (Opening)"] = {
100313,
},
["Elemental Bonds (Vashj'ir): Summon Hydrius Controller"] = {
100314,
},
["魔法法师帽"] = {
100320,
},
["华丽的礼帽"] = {
100321,
},
["熔火怪癖"] = {
100324,
},
["Branch of Nordrassil Win Cosmetic"] = {
100326,
},
["Create Caster Legendary Phase 1"] = {
100327,
},
["Sparkle Hands"] = {
100331,
145496,
},
["Igneous Depths Area Credit"] = {
100334,
},
["Interact With Rune 7"] = {
100338,
},
["Interact With Rune 8"] = {
100339,
},
["Activate Spawner"] = {
100341,
},
["节日之歌"] = {
100348,
},
["Legs Heal"] = {
100346,
},
["Blessed Defender of Nordrassil Cancel"] = {
100347,
},
["Suppress Immediate Regen"] = {
100364,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion A"] = {
100366,
},
["豪饮"] = {
100367,
274451,
274469,
451982,
1304391,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion B"] = {
100369,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion C"] = {
100370,
},
["Elemental Bonds (Deepholm): Thrall Stone Explosion D"] = {
100371,
},
["Bind Fire Elemental Whirl"] = {
100380,
},
["召唤月亮井"] = {
100393,
100622,
100623,
100638,
100988,
},
["[DND] Summon Gift"] = {
100396,
},
["[DND] Burning"] = {
100397,
100398,
432508,
434060,
},
["Add Players to Threat List"] = {
100400,
100401,
140744,
},
["[DND] Fireball"] = {
100404,
100405,
},
["稳定"] = {
211155,
221990,
408960,
1217320,
1219667,
1234024,
1264425,
1264462,
1264463,
},
["Elemental Bonds (Firelands): Air Beam"] = {
100417,
},
["Elemental Bonds (Firelands): Water Beam"] = {
100419,
},
["Elemental Bonds (Firelands): Earth Beam"] = {
100421,
},
["Elemental Bonds (Firelands): Fire Beam 4"] = {
100422,
},
["燃烧动力"] = {
100423,
},
["Elemental Bonds (Firelands): Fire Beam 3"] = {
100428,
},
["Elemental Bonds (Firelands): Fire Beam 2"] = {
100429,
},
["Elemental Bonds (Firelands): Fire Beam 1"] = {
100430,
},
["Elemental Bonds (Firelands): Summon Controller"] = {
100432,
},
["Elemental Bonds (Firelands): Power Bar"] = {
100439,
},
["受伤的防御者治疗光环"] = {
100444,
},
["极热"] = {
100445,
100566,
100593,
101377,
163776,
357223,
1219411,
},
["Elemental Bonds (Firelands): Air Totem Arrow"] = {
100448,
},
["萨弗拉斯"] = {
100456,
},
["惩罚行为"] = {
100457,
},
["Aggro Closest"] = {
100462,
},
["Elemental Bonds (Firelands): Water Totem Arrow"] = {
100469,
},
["Elemental Bonds (Firelands): Earth Totem Arrow"] = {
100470,
},
["Elemental Bonds (Firelands): Fire Totem Arrow"] = {
100471,
},
["冰障触发"] = {
100472,
},
["冰障召唤"] = {
100476,
},
["变形：充能火岩焦镜"] = {
100477,
},
["冰障"] = {
100478,
},
["萨尔的火之光环"] = {
100480,
},
["充能火岩焦镜"] = {
100481,
},
["Elemental Bonds (Firelands): Summon Thrall (Air)"] = {
100482,
},
["Elemental Bonds (Firelands): Summon Thrall (Water)"] = {
100485,
},
["Elemental Bonds (Firelands): Summon Thrall (Earth)"] = {
100486,
},
["Elemental Bonds (Firelands): Summon Thrall (Fire)"] = {
100487,
},
["Elemental Bonds (Firelands): Summon Thrall (Flesh)"] = {
100492,
},
["变形：充能烬石焦镜"] = {
100496,
},
["变形：充能赤壳焦镜"] = {
100497,
},
["变形：充能几丁焦镜"] = {
100498,
},
["充能烬石焦镜"] = {
100499,
},
["充能赤壳焦镜"] = {
100500,
},
["充能几丁焦镜"] = {
100501,
},
["召唤变异的蜘蛛"] = {
100504,
100624,
100760,
100788,
},
["传送至火焰之地"] = {
100508,
},
["传送至奥丹姆"] = {
100509,
},
["Spider Invisibility 1"] = {
100512,
},
["火焰冲撞"] = {
102499,
},
["制造烬石碎片"] = {
100518,
},
["制造赤壳碎片"] = {
100519,
},
["制造几丁碎片"] = {
100520,
},
["传送至海加尔山"] = {
100523,
243908,
},
["烧灼打击"] = {
100525,
},
["炙热灼伤"] = {
100526,
},
["Fencing the Goods Credit"] = {
100529,
},
["召唤猛禽德鲁伊"] = {
100530,
},
["召唤啸天者欧穆隆"] = {
100533,
},
["召唤希萨莉·黑鸦"] = {
100534,
158095,
158098,
158218,
},
["Elemental Bonds (Uldum): Summon Aggra's Whirling Vortex"] = {
100539,
},
["召唤萨伊娜·风驰队长"] = {
100540,
},
["召唤守望者"] = {
100545,
},
["Forcecast Summon Wardens"] = {
100547,
},
["Elemental Bonds (Firelands): Summon Aggra"] = {
100560,
},
["移除阴燃根须"] = {
100561,
},
["范达尔变形"] = {
100565,
},
["灵猫魔宠的扫帚"] = {
100568,
368797,
},
["酒雾喷吐"] = {
100569,
193581,
},
["Alysrazor Start Spell"] = {
100570,
},
["召唤老树干"] = {
100571,
},
["召唤远古海加尔保护者"] = {
100572,
100573,
100574,
},
["Forlorn Spire Camera Blackout"] = {
100575,
},
["Shop Around Credit"] = {
100578,
},
["Cosmetic Earthquake"] = {
100582,
},
["Elemental Bonds (Firelands): Thrall Fire Explosion"] = {
100584,
},
["Elemental Bonds (Firelands): Thrall Fire Wisp Aura"] = {
100589,
},
["Elemental Bonds (Firelands): Thrall Air Wisp Aura"] = {
100590,
},
["Elemental Bonds (Firelands): Thrall Water Wisp Aura"] = {
100591,
},
["Elemental Bonds (Firelands): Thrall Earth Wisp Aura"] = {
100592,
},
["喝下防护药水"] = {
100597,
},
["Cripple State"] = {
100600,
},
["召唤莉吉特"] = {
100601,
297553,
},
["召唤莉吉特的火箭"] = {
100602,
},
["强化萨弗拉斯"] = {
100605,
},
["Empower Sulfuras Visual Missile"] = {
100606,
},
["Spider Invisibility 2"] = {
100617,
},
["See Spider Invisibility 1"] = {
100618,
},
["See Spider Invisibility 2"] = {
100619,
},
["召唤气球儿童"] = {
100625,
100670,
},
["召唤特纳隆·雷拳"] = {
100629,
},
["Spider Trail State"] = {
100632,
},
["毁灭烈焰"] = {
218651,
248767,
426553,
},
["诱捕根须"] = {
100644,
100645,
100647,
},
["熔岩渠道"] = {
100650,
},
["争食"] = {
100655,
100656,
140608,
162424,
},
["爆裂之种"] = {
1263876,
},
["Phase Shift: Leyara Confrontation Completion"] = {
100661,
},
["Leyara Confrontation Completion See Invis 28"] = {
100662,
},
["Call the Flock: Call Visual"] = {
100665,
},
["召唤无束虚空"] = {
100668,
100789,
101379,
},
["安森的仪式"] = {
100671,
},
["恐惧烈焰"] = {
100673,
100679,
},
["Haunted Box Turnin"] = {
100674,
},
["See QZS 8"] = {
100676,
},
["石像鬼形态"] = {
100677,
},
["上层精灵的召唤"] = {
100686,
100862,
100867,
102581,
105766,
},
["雏龙形态"] = {
100694,
244979,
},
["恐惧烈焰控制光环"] = {
100695,
100696,
100823,
100905,
100906,
100965,
100966,
},
["寄生注射"] = {
166891,
},
["召唤烬网巢虫"] = {
100701,
},
["Elemental Bonds (Uldum): Thrall Lightning Explosion"] = {
100705,
},
["Fire Hawk Smoke Cosmetic"] = {
100712,
},
["熔岩脉动"] = {
100728,
},
["无畏光环"] = {
100743,
100779,
},
["[DND] Summon Target"] = {
100747,
},
["Launch Starting Quest"] = {
100750,
},
["灾变流星"] = {
100761,
102111,
},
["[DND] Despawn Target"] = {
100762,
},
["凋零之箭"] = {
101401,
101547,
101549,
101552,
101581,
},
["Deluge Aura Cancel"] = {
100771,
},
["熔岩喷泉"] = {
100820,
422742,
},
["猛虎掌"] = {
100780,
110650,
120911,
130782,
165132,
203859,
209178,
212151,
242685,
282249,
283768,
331433,
346602,
458588,
1251114,
},
["Elemental Bonds (Firelands): Strip Aggra Vision"] = {
100783,
},
["幻灭踢"] = {
100784,
109080,
110651,
118166,
119071,
127733,
128631,
129112,
129113,
130783,
164394,
165146,
178338,
205523,
212143,
228649,
242688,
261916,
282263,
283770,
317496,
322517,
326474,
458589,
},
["低语计时光环"] = {
100786,
},
["埃德加的仪式"] = {
100792,
},
["烈焰之劫"] = {
100797,
100799,
},
["Elemental Bonds (Vow): Summon Controller"] = {
100807,
},
["鲁莽打击"] = {
100821,
212033,
},
["誓约"] = {
100825,
216483,
216502,
},
["顺势打击"] = {
100849,
433003,
},
["召唤特技演员"] = {
100859,
},
["Elemental Bonds (Firelands): Summon Totem Effect"] = {
100860,
},
["Kalecgos Roar"] = {
100863,
},
["束缚打击"] = {
100864,
},
["Cosmetic Strike"] = {
100870,
100871,
},
["低语计时光环II"] = {
100874,
},
["Alignment Completion Aura"] = {
100886,
},
["Summon Ghoul N"] = {
100894,
},
["Summon Ghoul NE"] = {
100917,
},
["Summon Ghoul NW"] = {
100918,
},
["Summon Ghoul E"] = {
100919,
},
["Summon Ghoul W"] = {
100920,
},
["Summon Ghoul S"] = {
100921,
},
["萨纳斯的闪电"] = {
100922,
},
["Summon Ghoul SE"] = {
100923,
},
["Summon Ghoul SW"] = {
100924,
},
["Zul'Aman 4.x Bear Mount Achievement"] = {
100938,
},
["Summon Malfurion (Crow Form)"] = {
100939,
},
["吓人的箱子攻击"] = {
100945,
},
["吓人的箱子寻找目标"] = {
100946,
},
["吓人的箱子被动"] = {
100947,
},
["吓人的箱子抓取"] = {
100948,
},
["怪箱之握"] = {
100949,
100950,
},
["玛法里奥变形光环"] = {
100953,
},
["Malfurion Transform Cosmetic"] = {
100954,
},
["强化闪电之盾"] = {
100956,
},
["Crate Grip (Signal to Target)"] = {
100958,
},
["酒桶小马"] = {
100960,
},
["[DND] Landing Result! - Kill Credit"] = {
100962,
},
["Creature Chomp"] = {
100963,
},
["橡果"] = {
100964,
388485,
},
["制造美酒节佳酿"] = {
100967,
},
["坚果夹子"] = {
100972,
},
["坚果夹子光环"] = {
100973,
},
["不受束缚的烈焰"] = {
101313,
101314,
101324,
},
["清除野蛮连射"] = {
101003,
},
["[DND] Target Indicator - Quick Shot"] = {
101010,
},
["快枪手奖励！"] = {
101012,
},
["灼热变形"] = {
101014,
101064,
101065,
},
["Legendary Portal Opening"] = {
101029,
},
["触发桥上影片"] = {
101034,
},
["触发桥上视觉效果1"] = {
101035,
},
["触发桥上视觉效果2"] = {
101036,
},
["Borean Beam Impact"] = {
101037,
},
["宝珠法杖注入"] = {
101053,
},
["互动中"] = {
101054,
293048,
385007,
403481,
1286677,
},
["See Staff"] = {
101055,
},
["Generic Quest Invisibility 27 (Vehicle)"] = {
101058,
},
["投掷法杖"] = {
105983,
},
["流星之火"] = {
101071,
101072,
},
["召唤神秘的入侵者"] = {
101074,
},
["Summon Lackey 1"] = {
101075,
},
["Summon Lackey 2"] = {
101076,
},
["Summon Lackey 3"] = {
101077,
},
["召唤所有坏人"] = {
101079,
},
["召唤莱雅娜"] = {
101081,
},
["Force Player to Summon All the Bad Guys"] = {
101086,
},
["凝滞暗影"] = {
101087,
101116,
},
["阴燃"] = {
101089,
101092,
101093,
148468,
},
["Emote State - Dance"] = {
101090,
1224581,
1224641,
1224662,
1224668,
1224670,
1224671,
1224881,
1224915,
1231908,
1233951,
},
["无法进行火焰之地传送"] = {
101094,
},
["泰蕾苟萨传说光环"] = {
101105,
},
["坚定决心"] = {
101111,
276969,
},
["Cinderslither Aura"] = {
101112,
},
["焦躁"] = {
101114,
},
["灰舌喷射"] = {
101117,
},
["Ragnaros KC"] = {
101118,
},
["Fire Druid: Abandon"] = {
101122,
},
["拉格纳罗斯之心"] = {
101125,
101126,
101127,
101252,
101253,
101254,
},
["[PH]"] = {
101131,
1252873,
1252878,
1252881,
1253094,
1257684,
1257943,
1282629,
},
["Disarm Player"] = {
101132,
},
["Elemental Bonds (Intro): Summon Thrall (Air)"] = {
101141,
},
["Elemental Bonds (Intro): Summon Thrall (Water)"] = {
101145,
},
["Elemental Bonds (Intro): Summon Thrall (Earth)"] = {
101147,
},
["Elemental Bonds (Intro): Summon Thrall (Fire)"] = {
101148,
},
["低语计时光环最终"] = {
101154,
},
["水溅护幕"] = {
101156,
},
["Cosmetic - Closed State"] = {
101160,
},
["烈焰符文武器"] = {
101162,
},
["General Trigger 221 to Self"] = {
101163,
},
["被缠身"] = {
101164,
101168,
161460,
170953,
170954,
170955,
170956,
170957,
170958,
170960,
170961,
1255334,
},
["阿格娜引导"] = {
101180,
101652,
101654,
101656,
},
["莱雅娜的坠饰"] = {
101185,
101186,
},
["伊丝塔瑞亚光环"] = {
101187,
},
["Force Player to Cue Aggra's Line"] = {
101190,
},
["沸腾怒气"] = {
297126,
307128,
320702,
320703,
},
["See Thrall - Elemental Bonds Kickoff"] = {
101196,
},
["See Aggra - Elemental Bonds Kickoff"] = {
101197,
},
["Fixate Demon Creator"] = {
101199,
130357,
391004,
444706,
},
["重置传送门"] = {
101211,
},
["Stun + Hate"] = {
101224,
},
["致命外壳"] = {
101227,
101261,
},
["Force Player to Drop Phase"] = {
101232,
108995,
},
["熔火意志"] = {
101255,
},
["Force Player to Start Cutscene"] = {
101256,
108996,
},
["来入口！"] = {
101260,
103582,
},
["欢迎来到马戏团！"] = {
101263,
},
["The Sanctuary Must Not Fall: Fail Quest"] = {
101264,
},
["The Sanctuary Must Not Fall: Malorne Beam"] = {
101284,
},
["[DND] Root for Toy"] = {
101297,
},
["[DND] Darkmoon Dismount Check Aura"] = {
101300,
},
["[DND] Darkmoon Dismount"] = {
101301,
101308,
102169,
102170,
},
["See Alysra - Before She's Killed"] = {
101311,
},
["双武器（主动）"] = {
101315,
},
["大力冲锋"] = {
101319,
},
["混乱生长"] = {
171002,
171006,
},
["Instakill"] = {
101333,
102133,
118443,
},
["霜刃"] = {
101338,
101339,
102467,
102476,
},
["窒息猎物"] = {
101340,
},
["灵魂的复仇宠物寄放器"] = {
101349,
},
["Flag Quest"] = {
101358,
175287,
175293,
175296,
175299,
175306,
175313,
175344,
175346,
175350,
184971,
187081,
189764,
250307,
251520,
266317,
267099,
268254,
273167,
275710,
305258,
},
["Battle Pet Control Frames"] = {
101373,
},
["缠住"] = {
101385,
},
["跪下"] = {
101394,
197227,
259299,
316094,
},
["火岩冲锋"] = {
101395,
},
["渐隐"] = {
101400,
161015,
},
["示意气球消失"] = {
101402,
},
["熊熊怒火"] = {
101405,
},
["萨鲁法尔的复仇"] = {
101406,
101407,
},
["熔岩羽束"] = {
101410,
},
["灼热蛛网"] = {
151461,
},
["[dnd] Toss Stink Bomb"] = {
101418,
},
["Detect Quest Invis 4"] = {
101419,
},
["Tahet Imprisoned"] = {
101422,
},
["[DND] Voodoo Zombie - XX - Death Proc"] = {
101428,
101429,
},
["放下目标"] = {
101438,
427732,
},
["优势烈焰"] = {
101482,
},
["灼热状态"] = {
202722,
204258,
},
["织网大师"] = {
101489,
},
["Battle Pet Unlock Engine"] = {
101490,
},
["毒性气息"] = {
101491,
},
["召唤奥利瑟拉佐尔"] = {
101494,
},
["召唤水溅效果"] = {
101495,
},
["德丝缇拉克绝望光环"] = {
101497,
},
["Cosmetic - Splashing Waters"] = {
101499,
},
["[DND] Apple Bob - Create Apples"] = {
101507,
},
["克萨雷斯魔典"] = {
101508,
},
["充能打击"] = {
286473,
},
["磁性火球"] = {
101518,
},
["关闭传送门"] = {
101526,
172931,
172937,
173802,
173810,
173814,
173818,
178481,
178482,
186272,
190371,
233382,
233383,
236505,
240522,
295931,
342311,
350941,
418521,
419128,
},
["小精灵护盾"] = {
101529,
},
["Disable Stalker Search"] = {
101540,
},
["翔龙在天"] = {
101545,
115057,
118590,
119500,
120816,
123586,
127806,
127807,
131980,
131985,
206799,
229522,
344487,
397156,
397163,
397678,
397679,
397681,
397682,
397684,
397685,
},
["神鹤引项踢"] = {
101546,
107270,
114687,
116433,
117401,
117402,
118592,
118593,
119018,
119019,
125799,
125800,
127729,
127730,
128632,
129002,
129003,
129697,
130150,
130151,
130767,
130768,
131122,
131168,
131616,
131617,
138710,
138711,
148730,
148731,
162758,
162759,
178342,
207552,
207554,
211382,
212141,
212142,
241546,
282316,
282331,
283772,
283777,
291249,
291532,
322700,
322729,
330901,
330903,
343730,
458578,
458579,
1250997,
1250999,
},
["黑暗援助"] = {
101568,
178819,
222863,
},
["击退并击倒"] = {
101569,
106061,
},
["Bounce"] = {
101571,
},
["首领火焰传送门状态"] = {
101580,
},
["来点凉爽的"] = {
392894,
},
["火焰先知变形01"] = {
101583,
},
["贝尔洛克变形"] = {
101584,
},
["炙焰"] = {
1276394,
},
["时光倒转"] = {
101590,
404070,
415562,
},
["时间定格"] = {
101593,
},
["贝恩的图腾"] = {
101594,
},
["丢掷图腾"] = {
101601,
101602,
101603,
101613,
101614,
101615,
107837,
160853,
},
["打击！"] = {
101604,
102022,
},
["火焰先知变形02"] = {
101605,
105417,
},
["Magmaw Invis"] = {
101608,
},
["传说任务光环"] = {
101617,
},
["奖励声望值——首领击杀"] = {
101620,
},
["Baine Visuals"] = {
101624,
254729,
},
["割裂金属"] = {
101630,
},
["灵魂爪"] = {
101631,
},
["小型爆炸"] = {
101640,
},
["魂体双分"] = {
282016,
282017,
282018,
282023,
282042,
282044,
287563,
},
["更新绑定——祭品"] = {
101644,
},
["大型爆炸"] = {
101655,
271199,
348750,
397440,
411092,
463024,
},
["奥术储物结界"] = {
101667,
},
["召唤商队"] = {
101668,
132286,
},
["海加尔熊崽"] = {
101673,
},
["忧虑"] = {
101678,
},
["错误打击"] = {
101679,
},
["踌躇打击"] = {
101680,
122009,
},
["召唤扭曲气旋"] = {
101681,
128464,
132670,
},
["施法迟疑"] = {
101682,
},
["虚妄的渴求"] = {
101686,
},
["投掷巨岩"] = {
101689,
},
["失去耐心"] = {
101691,
},
["套圈圈"] = {
101695,
101696,
101697,
101698,
101699,
101700,
101734,
101736,
101737,
101738,
101807,
102431,
109765,
181457,
181458,
181467,
226340,
},
["Ground Slam Cosmetic"] = {
101806,
},
["Ring Toss Gossip"] = {
101808,
},
["花费代币"] = {
101814,
},
["熔岩！"] = {
101818,
},
["Debuff All Resist"] = {
101822,
},
["打击！定身"] = {
101829,
},
["奥术位面法术"] = {
101830,
},
["拾起肥美的青蛙"] = {
101832,
101833,
},
["熔岩之斧"] = {
101834,
},
["[DND] Whack-a-Gnoll Kill Credit"] = {
101835,
},
["龙息"] = {
101837,
190752,
191773,
},
["月影照耀"] = {
101842,
101946,
},
["Portal Kill"] = {
101856,
},
["Portal Kill Effect"] = {
101857,
},
["移除贝贝的旧马蹄铁"] = {
101858,
},
["心脏收缩"] = {
101873,
},
["百发百中"] = {
101871,
113845,
267022,
288613,
},
["莱雅娜的最终之歌"] = {
101875,
101876,
},
["没射中"] = {
101877,
},
["Anachronos Vision Music"] = {
101884,
},
["罪恶粉碎"] = {
101885,
101886,
},
["Tarecgosa Intro Music"] = {
101887,
},
["正踢"] = {
101888,
158665,
199645,
},
["Trained Fire Hawk Flight Aura"] = {
101889,
},
["Fire Hawk Bombing Run Song"] = {
101890,
},
["亡者的哭嚎"] = {
101891,
},
["EoE Scene Music"] = {
101892,
},
["清除绝望光环"] = {
101895,
},
["Foothold Assault Song"] = {
101896,
101897,
},
["召唤奇怪的雪人"] = {
101909,
},
["投掷奇怪的雪人"] = {
101910,
},
["召唤冬幕树"] = {
101911,
},
["Throw Winter Veil Tree Targeting"] = {
101912,
},
["Glowing Eyes Stalker Visual"] = {
101913,
},
["Emergency Extraction Music"] = {
101914,
},
["Throw Strange Snowman Targeting"] = {
101915,
},
["Alignment Music 01"] = {
101917,
},
["恶鬼投掷"] = {
101919,
},
["Music 02 Aura"] = {
101930,
},
["投掷冬幕树"] = {
101938,
},
["Throw Strange Snowman Trigger"] = {
101942,
},
["Throw Winter Veil Tree Trigger"] = {
101945,
},
["Alignment Music 03"] = {
101947,
},
["Legend Music 01"] = {
101949,
},
["Generic Camera Channeling Beam - Same Summoner"] = {
101975,
},
["扭曲炸弹"] = {
101983,
102516,
102652,
},
["部落气球"] = {
260462,
},
["Gossip Create Rifle"] = {
101990,
101991,
},
["打击！召唤光环"] = {
101994,
},
["打击！召唤豺狼人"] = {
101995,
},
["Gnoll Aura - Okay to Hit"] = {
101996,
},
["召唤暗月旗帜"] = {
102006,
},
["Molten Barrage Targeting 1"] = {
102023,
},
["Molten Barrage Targeting 2"] = {
102024,
},
["打击！召唤"] = {
102036,
102043,
102044,
},
["Dummy 5.0 Talent"] = {
102052,
},
["Frozen Servitor Spawn Missle"] = {
102059,
},
["大地冲击雷管"] = {
102117,
},
["取消魔法双翼"] = {
102120,
},
["冰墓"] = {
103248,
103252,
},
["传送到碧蓝巨龙圣地"] = {
247887,
},
["Whack-a-Gnoll - Gnoll Spawn"] = {
102136,
},
["Whack-a-Gnoll - Player - action bar removed"] = {
102137,
},
["灼烧躯体"] = {
126301,
},
["熔炼幽冥铁"] = {
102165,
},
["熔炼延极锭"] = {
102167,
},
["禅师级采矿"] = {
102168,
},
["坦克！"] = {
102178,
},
["女神之眼"] = {
102248,
102608,
},
["Frozen Servitor Spawn Aura"] = {
102185,
},
["召唤冻结仆从"] = {
102187,
},
["Mallet Gossip"] = {
102188,
102189,
},
["召唤暗月坦克"] = {
102190,
},
["Gossip for Tonk Controller"] = {
102191,
102192,
},
["Phase Shift: Training Master Completion"] = {
102195,
},
["冰冻巨石"] = {
102480,
105432,
107848,
},
["奥术之环"] = {
102206,
},
["召唤活体之气"] = {
102207,
},
["窒息香水"] = {
102208,
},
["Summon Blood"] = {
102213,
102214,
102215,
102217,
},
["禅师级剥皮"] = {
102220,
},
["搜寻"] = {
102222,
102223,
102225,
208755,
208765,
442126,
1213822,
1225738,
1242632,
},
["死亡昏迷"] = {
102229,
},
["Aggro"] = {
102230,
},
["Aggro Periodic"] = {
102231,
},
["Aggro Thrall"] = {
102232,
102235,
},
["Al'akir Knockback Fix"] = {
102234,
},
["嘲讽我"] = {
102236,
114915,
},
["利刺荆棘"] = {
415063,
},
["甜美的摇篮曲"] = {
102240,
102245,
102247,
},
["艾露恩之泪"] = {
102249,
},
["Grow Visual"] = {
102253,
102255,
},
["CPR: Power Bar"] = {
102261,
},
["推压"] = {
102268,
},
["形态转换"] = {
102269,
103765,
},
["[DND] Player exits Tonk"] = {
102270,
},
["电流震击"] = {
102274,
425512,
},
["Tentacle Visual"] = {
102279,
},
["野性位移"] = {
137452,
},
["魔化映像"] = {
102284,
102288,
102291,
102293,
102294,
},
["黑暗迷雾"] = {
102287,
362400,
},
["HMC Dummy Effect Vehicle 1"] = {
102290,
},
["Spawn Throwing Tentacle"] = {
102296,
},
["Dummy Facing Spell"] = {
102298,
},
["Frozen Servitor Spawn Disable Aura"] = {
102300,
},
["Tentacle Script"] = {
102302,
},
["CPR: Choking Trigger"] = {
102303,
},
["CPR: Choking Effect"] = {
102304,
},
["木偶十字轴"] = {
102310,
},
["木偶的提线"] = {
102312,
102315,
102318,
102319,
102333,
102345,
},
["通风"] = {
102313,
102314,
},
["压缩：玩家施法"] = {
102324,
},
["电流震击:玩家施法"] = {
102330,
},
["通风：玩家施法"] = {
102331,
},
["女王的奴仆"] = {
102334,
207357,
207654,
223039,
},
["大地之环出口"] = {
102336,
},
["起跳"] = {
102337,
},
["被标记！"] = {
102341,
},
["落地"] = {
102343,
151103,
166716,
186766,
204719,
230385,
427817,
448534,
448541,
449270,
449272,
449291,
449882,
449883,
449884,
450031,
1217856,
1217859,
1217862,
1217863,
1217864,
1232801,
1232803,
1250169,
1250182,
1281979,
1287497,
},
["群体缠绕"] = {
424496,
},
["Spawn Tentacle Trigger"] = {
102360,
},
["制造脆青蛙肉"] = {
102363,
},
["青铜龙军团的祝福"] = {
247100,
455050,
465631,
},
["雾触皮"] = {
124627,
},
["Detect Quest Invis 9"] = {
102367,
},
["Detect Quest Invis 10"] = {
102368,
},
["Detect Quest Invis 11"] = {
102369,
},
["Quest Invis 9"] = {
102370,
},
["Quest Invis 10"] = {
102371,
102389,
},
["果园之火"] = {
102372,
},
["水果盘"] = {
102386,
102426,
},
["暗月任务放弃"] = {
102391,
},
["Mulgore Quest Abandon"] = {
102392,
},
["Carry Keg (TEMP)"] = {
102402,
},
["Force Reaction Sparring Trainees"] = {
102403,
},
["放置炸药桶"] = {
102404,
},
["香水瓶"] = {
102408,
},
["金碗"] = {
102415,
},
["阅读夏焰卷轴"] = {
102419,
},
["阅读秋风卷轴"] = {
102423,
},
["阅读春雨卷轴"] = {
102424,
},
["阅读冬雾卷轴"] = {
102425,
},
["Force Reaction Jaomin Po"] = {
102429,
},
["Frozen Servitor Spawn Disable Effect"] = {
102443,
},
["Summon Master Li Fei"] = {
102445,
},
["Forcecast Summon Master Li Fei"] = {
102446,
},
["Cave of Scrolls Credit"] = {
102447,
},
["拯救蜜风农夫"] = {
102451,
},
["清算之锤"] = {
102453,
102454,
},
["Portal Status: Active"] = {
102456,
},
["Portal Status: Shutting Down"] = {
102457,
},
["Summon Hozu Chief"] = {
102459,
},
["Summon Hozu Chief Assistant 1"] = {
102461,
},
["Summon Hozu Chief Assistant 2"] = {
102462,
},
["The Art of War Initialize"] = {
102477,
},
["果园生存者守卫"] = {
102481,
},
["Summon Hozu Chief: Controller"] = {
102487,
},
["Tyrande Achievement Tracker"] = {
102491,
},
["果园生存者转入"] = {
102492,
},
["召唤镜像"] = {
102494,
105973,
127876,
146727,
252843,
252851,
252852,
252908,
315111,
315121,
315122,
315123,
315124,
315125,
},
["Voluntary Exit Aura"] = {
102495,
102817,
104547,
108017,
108072,
110359,
110997,
111052,
113739,
},
["Summon Spenny"] = {
102496,
},
["召唤加尔鲁什"] = {
102497,
120753,
173940,
306773,
},
["Summon Nazgrim"] = {
102498,
102948,
102954,
105974,
106181,
106192,
106409,
119719,
131592,
},
["Boss Emote - Spenny 01"] = {
102500,
},
["Boss Emote - Spenny 02"] = {
102501,
},
["Boss Emote - Spenny 03"] = {
102503,
},
["Boss Emote - Garrosh 01"] = {
102504,
},
["Boss Emote - Garrosh 02"] = {
102506,
},
["红色火焰祝福"] = {
102508,
},
["蓝色火焰祝福"] = {
102509,
},
["紫色火焰祝福"] = {
102510,
},
["制造征服之岛战袍"] = {
102512,
102513,
},
["Fire Crash Phase Shift"] = {
102515,
},
["Summon Mishka"] = {
102523,
107575,
113091,
119566,
119568,
},
["Boss Emote - Garrosh 03"] = {
102528,
},
["Boss Emote - Nazgrim 01"] = {
102529,
102903,
},
["沙漏压制"] = {
102534,
},
["HMC Dummy Effect Vehicle 2"] = {
102536,
},
["CPR: Kill Credit"] = {
102537,
},
["Tyrande Achievement Fail"] = {
102539,
},
["恶魔：发现敌人"] = {
102540,
},
["Track Master Helpful Auras"] = {
102541,
},
["Tyrande Achievement Spell"] = {
102542,
},
["化身：阿莎曼之灵"] = {
102543,
252071,
},
["CPR Target: Choking Aura"] = {
102549,
},
["Root Thrall"] = {
102550,
},
["抓起桔子"] = {
102553,
},
["携带桔子"] = {
102554,
102555,
},
["Boss Emote - Nazgrim 02"] = {
102556,
102904,
},
["Summon Ban Attacker"] = {
102557,
},
["化身：乌索克的守护者"] = {
102558,
394786,
},
["化身：艾露恩之眷"] = {
102560,
184747,
390414,
},
["燃火爆炸"] = {
102562,
},
["传送到入口"] = {
225796,
232295,
246190,
},
["Nazgrim Grant Vision 01"] = {
102566,
},
["寸劲"] = {
102568,
113833,
},
["永恒吐息"] = {
216134,
},
["Boss Emote - Nazgrim 03"] = {
102570,
102907,
},
["Clone Master Health"] = {
102571,
},
["Nazgrim Shake Camera"] = {
102575,
},
["Nazgrim Remove See Invis 10"] = {
102577,
},
["传送到红玉巨龙圣地"] = {
247886,
},
["Fiery Explosion Periodic Aura"] = {
102584,
},
["Ban Taunts A Mogu"] = {
102587,
},
["Quest Invisibility Detection 5"] = {
102594,
},
["Quest Invisibility Detection 15 - CUSTOM"] = {
102596,
},
["Boss Emote - Nazgrim 04"] = {
102597,
},
["Nazgrim Grant Vision 02"] = {
102611,
},
["Quest Invisibility Detection 11"] = {
102613,
},
["Quest Invisibility Detection 13"] = {
102615,
},
["Quest Invisibility Detection 16"] = {
102616,
},
["Scroll of the Summer Flame Text"] = {
102617,
},
["Scroll of the Autumn Breeze Text"] = {
102618,
},
["Scroll of the Spring Shower Text"] = {
102619,
},
["Scroll of the Silver Mist Text"] = {
102620,
},
["Timer Aura - LOSE See 11"] = {
102621,
},
["Quest Invisibility Detection 17"] = {
102622,
},
["Timer Aura - LOSE See 12"] = {
102623,
},
["Timer Aura - LOSE See 13"] = {
102624,
},
["Quest Invisibility Detection 18"] = {
102625,
},
["Nazgrim Shake Camera SELF"] = {
102628,
},
["燧焰的祝福"] = {
102630,
},
["Summon Undead Ship 01"] = {
102631,
},
["Summon Spirit of Fire"] = {
102632,
108984,
128700,
},
["Summon Undead Ship 02"] = {
102633,
},
["Boss Emote - Garrosh 04"] = {
102635,
},
["Boss Emote - Garrosh 05"] = {
102638,
},
["Mod Aura Vision, Holiday 1"] = {
102645,
},
["Perfection: Spell Bar"] = {
102646,
},
["踢"] = {
102648,
164440,
170014,
170015,
170029,
170030,
170059,
170062,
184447,
189468,
190709,
193853,
209989,
268812,
},
["Perfection: Kill Credit"] = {
102650,
},
["Remove Quest Invisibility Detection"] = {
102651,
},
["Boss Emote - Nazgrim 05"] = {
102654,
},
["Boss Emote - Nazgrim 06"] = {
102655,
},
["Summon Fizztrap"] = {
102656,
},
["时光之箭"] = {
102659,
},
["光辉念珠"] = {
102660,
},
["邪恶的馈赠"] = {
102662,
},
["瓦罗森的饰针"] = {
102664,
},
["谎言之幕"] = {
102667,
},
["时之沙"] = {
102668,
386475,
},
["停止训练"] = {
102669,
106795,
},
["Boss Emote - Fizztrap 01"] = {
102679,
},
["Boss Emote - Fizztrap 02"] = {
102680,
},
["RP 1"] = {
102681,
191255,
},
["Boss Emote - Fizztrap 03"] = {
102682,
},
["Boss Emote - Fizztrap 04"] = {
102683,
},
["RP 2"] = {
102684,
},
["RP 3"] = {
102685,
},
["Player Summon Zeppelin Scene"] = {
102686,
},
["风绒绷带"] = {
102697,
},
["厚风绒绷带"] = {
102698,
102699,
},
["Fiery Explosion Periodic Aura 02"] = {
102700,
},
["Boss Emote - Fizztrap 05"] = {
102704,
},
["Boss Emote - Fizztrap 06"] = {
102705,
},
["Boss Emote - Fizztrap 07"] = {
102707,
},
["Nazgrim Grant Vision 03"] = {
102709,
},
["困住了！"] = {
102723,
1288065,
},
["解开"] = {
102724,
257837,
275240,
413109,
463125,
1266024,
},
["沉默标记"] = {
102726,
103587,
},
["Summon Ship Vehicle"] = {
102727,
},
["Balance Pole Visual"] = {
102728,
},
["Player Summon Attack Planes"] = {
102729,
},
["Summon Attack Planes"] = {
102730,
},
["Remove Quest Invisibility Detection 20"] = {
102731,
},
["Summon Attack Planes 02"] = {
102733,
},
["Player Summon Attack Planes 02"] = {
102734,
},
["Ship Ping Zeppelins"] = {
102735,
},
["Fiery Explosion Periodic Aura 03"] = {
102736,
},
["腥鱼的诅咒"] = {
102737,
},
["Despawn Zeppelins"] = {
102739,
},
["勇气之力"] = {
102740,
},
["虎豹之敏"] = {
102747,
},
["睿智之灵"] = {
102746,
},
["贤哲之智"] = {
102748,
},
["Boss Emote - Garrosh 06"] = {
102753,
},
["Rescue Metzen Credit"] = {
102760,
},
["Boss Emote - Garrosh 07"] = {
102763,
},
["Boss Emote - Fizztrap 08"] = {
102764,
},
["被嘲讽"] = {
102768,
282477,
},
["Boss Emote - Nazgrim 07"] = {
102769,
},
["Boss Emote - Garrosh 08"] = {
102770,
},
["Boss Emote - Garrosh 09"] = {
102771,
},
["Crack Shot! - Vehicle Test"] = {
102774,
},
["夺回被偷走的礼品"] = {
102781,
},
["Crack Shot! - State Visual"] = {
102789,
},
["Over the Deep Blue Initialize"] = {
102798,
},
["Summon Zeppelin"] = {
102811,
},
["The Great Banquet: Kill Credit"] = {
102819,
},
["The Great Banquet: Summon High Elder Cloudfall"] = {
102828,
},
["High Elder Guardian Aura"] = {
102834,
},
["Fade to Black INSTANT"] = {
102839,
112885,
129809,
281479,
},
["Summon Zeppelin Jade Forest"] = {
102840,
},
["Summon Camera 02"] = {
102842,
},
["Balance Pole Bell Credit"] = {
102843,
},
["The Great Banquet: Quest Complete"] = {
102844,
},
["Dragon Soul Cosmetic"] = {
102845,
108544,
109731,
},
["The Great Banquet: Knockdown Stone Fist"] = {
102847,
},
["召唤联盟舰船"] = {
102850,
},
["Intro Verification Aura"] = {
102851,
},
["Balance Pole Exit Jump"] = {
102854,
},
["Forcecast Balance Pole Exit Jump"] = {
102856,
},
["Update Zone Auras + Boss Whisper"] = {
102863,
},
["来马戏团！"] = {
102864,
},
["扔桔子"] = {
102865,
},
["Xiao: Faction Change Players"] = {
102876,
},
["Xiao: Faction Reset Players"] = {
102877,
},
["Boiling Cauldron Aura"] = {
102878,
},
["召唤沸腾大锅"] = {
102879,
},
["Boiling Cauldron Threat"] = {
102880,
},
["大锅绳子"] = {
102881,
},
["NPC火炬杂耍"] = {
102882,
102888,
},
["仔细收集"] = {
102883,
},
["Boss Emote - Officer 01"] = {
102884,
},
["Collect Blushleaf Extract"] = {
102885,
102887,
},
["Boss Emote - Officer 02"] = {
102900,
},
["NPC火炬杂耍光环"] = {
102905,
},
["Boss Emote - Goblin 01"] = {
102906,
},
["大锅守卫光环"] = {
102908,
},
["喷火"] = {
102910,
102911,
242580,
266455,
},
["光辉斗篷"] = {
102915,
},
["传送玩家翡翠林"] = {
102917,
},
["Demon Portal Cosmetic"] = {
102918,
},
["Dragon Soul Cosmetic Beam"] = {
102919,
},
["扭曲虚空传送门"] = {
102920,
},
["魔能之速"] = {
102922,
},
["沉重的垃圾箱"] = {
102923,
},
["High Elder Aura"] = {
102928,
},
["Player to Crash [TEMP]"] = {
102929,
},
["传送玩家坠毁地"] = {
102930,
},
["青蛙的诅咒"] = {
102938,
109314,
},
["臭鼬的诅咒"] = {
102939,
},
["乌龟的诅咒"] = {
102940,
},
["仙鹤的诅咒"] = {
102941,
},
["鳄鱼的诅咒"] = {
102942,
},
["Elder Interaction"] = {
102944,
},
["Shadowcloak Stalker Cosmetic"] = {
102951,
},
["The Rumpus: Summon Combatant"] = {
102952,
},
["Forcecast Transform Crane"] = {
102955,
},
["Forcecast Transform Crocodile"] = {
102956,
},
["Forcecast Transform Fish"] = {
102957,
},
["Forcecast Transform Frog"] = {
102958,
},
["Forcecast Transform Skunk"] = {
102959,
},
["Forcecast Transform Turtle"] = {
102960,
},
["HMC Dummy Effect Demon Creator 1"] = {
102961,
},
["Cancel Transforms"] = {
102962,
},
["The Rumpus: Aura Complete"] = {
102963,
},
["CPR: General Trigger to Mishka"] = {
102964,
},
["Summon Mishka: Text Aura"] = {
102968,
102969,
},
["Kiryn Rescue Script"] = {
102970,
},
["Summon Kiryn"] = {
102971,
105977,
},
["Flag Kiryn Tracking Quest"] = {
102972,
},
["Higher Ground Abandon"] = {
102973,
},
["Clear Kiryn Tracking Quest"] = {
102974,
},
["暗影追踪"] = {
102983,
146864,
150470,
171126,
232060,
259632,
},
["Rivett Rescue Script"] = {
102986,
},
["Flag Rivett Tracking Quest"] = {
102987,
},
["Summon Rivett"] = {
102988,
105978,
106232,
113016,
},
["莽撞"] = {
102989,
},
["利维特的跳跃"] = {
102991,
},
["The Rumpus: Summon Brute"] = {
102993,
},
["暗遁"] = {
102994,
103020,
158783,
158785,
158786,
193595,
355675,
},
["扔大米"] = {
102998,
},
["Clear Rivett Tracking Quest"] = {
102999,
},
["Gorrok Rescue Script"] = {
103007,
},
["Flag Gorrok Tracking Quest"] = {
103014,
},
["Summon Gorrok"] = {
103015,
105980,
},
["暗影伏击者"] = {
103018,
131262,
},
["Clear Gorrok Tracking Quest"] = {
103022,
},
["Shokia Rescue Script"] = {
103026,
},
["Flag Shokia Tracking Quest"] = {
103027,
},
["Summon Shokia"] = {
103028,
105981,
},
["Clear Shokia Tracking Quest"] = {
103029,
},
["Forcecast Ride Vehicle"] = {
103031,
107050,
},
["Force Reaction Tushui Monks"] = {
103051,
},
["Generic Quest Invisibility Detection 25"] = {
103059,
},
["Rock Jump A"] = {
103069,
},
["Rock Jump B"] = {
103070,
},
["Forcecast Rock Jump A"] = {
103071,
},
["Forcecast Rock Jump B"] = {
103072,
},
["Instakill Spawn Group"] = {
103073,
},
["Rock Jump C"] = {
103077,
},
["Forcecast Rock Jump C"] = {
103078,
},
["Left Bag Aura"] = {
103080,
},
["Right Bag Aura"] = {
103082,
},
["电流光环"] = {
103105,
},
["Boss Emote - Unstable Solinoid"] = {
103106,
},
["Summon Solinoid Cluster"] = {
103107,
},
["Strip See Invis"] = {
103108,
129615,
147215,
},
["释放锦鱼"] = {
103115,
},
["集中攻击"] = {
103119,
},
["The Great Banquet: Summon Wu's Mug"] = {
103120,
},
["The Great Banquet: Despawn Wu's Mug"] = {
103121,
},
["捉住水灵"] = {
103124,
},
["Flying Colors: Quest Complete"] = {
103138,
},
["See Fires Script"] = {
103143,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 15"] = {
103144,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 16"] = {
103145,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 17"] = {
103146,
},
["Jade Forest - Wreck of the Sky Shark - Invisibility Detection 18"] = {
103147,
},
["Teleport to Playful Spirit Location 1"] = {
103152,
},
["猩红叶残渣"] = {
103153,
},
["Teleport to Playful Spirit Location 2"] = {
103154,
},
["Teleport to Playful Spirit Location 3"] = {
103155,
},
["Teleport to Playful Spirit Location 4"] = {
103156,
},
["A Strong Back: Dragging Aura On"] = {
103157,
},
["A Strong Back: Dragging Aura Off"] = {
103158,
},
["熄灭火焰"] = {
115882,
130795,
130796,
},
["Summon Spirit of Water"] = {
103163,
103538,
104017,
105891,
108983,
},
["醉鬼"] = {
103164,
118101,
},
["Cancel See Eastern Fire"] = {
103165,
},
["Cancel See Western Fire"] = {
103166,
},
["Cancel See Southern Fire"] = {
103167,
},
["Cancel See Northern Fire"] = {
103168,
},
["牵住"] = {
103169,
},
["助手的驯鹿"] = {
103170,
},
["大地的复仇"] = {
103173,
103174,
103176,
103177,
103178,
},
["渗透暗影"] = {
103175,
103182,
205015,
391235,
},
["大地黑血"] = {
103180,
103851,
},
["拯救幼崽"] = {
103181,
},
["风裘猫小伙伴(Summon)"] = {
103206,
},
["近距离传感风险"] = {
103220,
},
["反青玉化"] = {
103224,
},
["激活投石车"] = {
103231,
122204,
},
["Summon Fallen Soldier"] = {
103233,
},
["The Debriefing 02: Summon Sully Vehicle"] = {
103237,
},
["The Debriefing 02: Teleport In"] = {
103239,
},
["联盟舰船"] = {
103240,
},
["绝对服从"] = {
103241,
110096,
},
["Proximity Risk - TEST VERSION"] = {
103242,
},
["Spirit of Water Guardian Aura"] = {
103244,
},
["Water Spirit Guardian Aura"] = {
103245,
105890,
},
["Icy Tomb Summon Effect"] = {
103249,
},
["Icy Tomb Summon Trigger"] = {
103250,
},
["组装浣熊笼子"] = {
103253,
},
["雷霆青玉"] = {
103254,
103323,
},
["接取兽人"] = {
103259,
},
["Update Zone Auras, Phase Shift, and Interactions"] = {
177502,
232929,
334265,
},
["苏利的报告"] = {
103274,
},
["The Debriefing 02: Assemble Raccoon Cage Effect"] = {
103290,
},
["Shadowcloak Threat Clear"] = {
103319,
},
["气球车部件"] = {
103320,
},
["暮光审判"] = {
106370,
},
["Generic Quest Invisibility Detection 20"] = {
103339,
},
["光晕之束01"] = {
103367,
},
["Summon Bungie Bunny 01"] = {
103368,
},
["光晕之束"] = {
103397,
},
["Center AOI"] = {
103399,
},
["Reverse Cast Bungie Beam"] = {
103401,
},
["替换暗月冒险者指南"] = {
103413,
},
["Shadow Ambusher Stealth Buff"] = {
103420,
},
["英雄防卫者"] = {
103421,
},
["利尔的报告"] = {
103422,
},
["The Debriefing 01: Summon Rell Vehicle"] = {
103425,
},
["The Debriefing 01: Teleport In"] = {
103428,
},
["风裘猫小伙伴光环"] = {
103429,
},
["The Debriefing 01: Summon Sully"] = {
103430,
},
["The Debriefing 01: Summon Little Yu"] = {
103431,
},
["The Debriefing 01: Despawn Summons"] = {
103432,
},
["Reverse Cast Beam"] = {
103433,
},
["光晕之束02"] = {
103436,
},
["The Debriefing 01: Summon Master"] = {
103437,
},
["Summon Bungie BEAM Bunny 01"] = {
103439,
},
["Cancel Beam"] = {
103442,
151134,
},
["光晕之束03"] = {
103443,
},
["The Debriefing 01: Amber's Anim Aura"] = {
103444,
},
["The Debriefing 01: Summon Foe"] = {
103445,
},
["Summon Intact Supply Crate"] = {
103446,
},
["Player Summon Supply Crate"] = {
103447,
},
["Generic Quest Invisibility Detection 21"] = {
103458,
},
["青玉化"] = {
103475,
104147,
104563,
134216,
},
["Examine Jade Statue"] = {
103487,
},
["共鸣水晶"] = {
103494,
103640,
174634,
},
["末日黑洞"] = {
103571,
103627,
103946,
105336,
109187,
110780,
},
["虚空散射"] = {
245584,
254616,
},
["目标选择"] = {
103528,
},
["Shadowcloak Aggro Check, Stealth"] = {
103530,
},
["The Debriefing 02: Southeastern Credit"] = {
103531,
},
["The Debriefing 02: Southwestern Credit"] = {
103532,
},
["The Debriefing 02: Northern Credit"] = {
103533,
},
["危险"] = {
103534,
250391,
257332,
262032,
280756,
305439,
327342,
327449,
359761,
},
["Trigger Water Spirit Completion"] = {
103535,
},
["The Debriefing 02: Summon Amber"] = {
103537,
},
["The Debriefing 02: Summon Little Yu"] = {
103539,
},
["The Debriefing 02: Summon Rell"] = {
103540,
},
["安全"] = {
103541,
317106,
327341,
327448,
336268,
},
["The Debriefing 02: Summon Master"] = {
103542,
},
["The Debriefing 02: Despawn Summons"] = {
103543,
},
["清理灵魂触发"] = {
103551,
},
["召唤海军上将泰勒"] = {
103552,
},
["清理灵魂目标"] = {
103553,
},
["干扰青玉鞭笞"] = {
103560,
},
["次级利刃屏障"] = {
103562,
},
["The Debriefing 03: Teleport In"] = {
103563,
},
["The Debriefing 03: Summon Yu Vehicle"] = {
103564,
},
["The Debriefing 03: Summon Sully"] = {
103566,
},
["The Debriefing 03: Summon Amber"] = {
103567,
},
["The Debriefing 03: Summon Rell"] = {
103568,
},
["The Debriefing 03: Summon Master"] = {
103569,
},
["余的报告"] = {
103570,
},
["Test - Fire Nova Aura"] = {
103574,
},
["The Debriefing 03: Sign Credit"] = {
103575,
},
["Torso Kill Credit"] = {
103576,
},
["净化光芒生长"] = {
103579,
},
["The Debriefing 03: Despawn Summons"] = {
103580,
},
["Arconiss Credit"] = {
103581,
},
["Purifying Light Summon 1"] = {
103584,
},
["Purifying Light Summon 2"] = {
103585,
},
["Purifying Light Summon 3"] = {
103586,
},
["Frozen Servitor Spawn Missle 2"] = {
103589,
},
["Frozen Servitor Spawn Missle 3"] = {
103590,
},
["召唤勇敢的卡拉什"] = {
103592,
105882,
105899,
113087,
},
["Shoulder Kill Credit"] = {
103593,
},
["Frozen Servitor Spawn Visual"] = {
103595,
},
["Head Kill Credit"] = {
103596,
},
["Purifying Light Targeting"] = {
103600,
},
["关闭！"] = {
103602,
},
["迷惑泰勒"] = {
103605,
},
["The Debriefing 04: Teleport In"] = {
103608,
},
["The Debriefing 04: Summon Amber Vehicle"] = {
103609,
},
["Summon Scroll Completion Controller"] = {
103610,
},
["The Debriefing 04: Summon Master"] = {
103611,
},
["The Debriefing 04: Despawn Summons"] = {
103615,
},
["安玻的报告"] = {
103616,
103823,
103824,
},
["Blood Spurts Periodic"] = {
103617,
},
["Blood Spurt Eyes Visual"] = {
103618,
},
["The Debriefing 04: Summon Sniper Rifle"] = {
103619,
},
["The Debriefing 04: Sniper Rifle Teleport"] = {
103620,
},
["The Debriefing 04: Summon Sully"] = {
103623,
},
["深度腐蚀"] = {
107975,
107976,
107977,
217942,
},
["The Debriefing 04: Summon Hozu Guard, Idle"] = {
103629,
},
["Summon Trained Riding Rhino"] = {
103633,
},
["炽热蒸汽"] = {
103635,
103968,
108233,
108235,
},
["召唤共鸣水晶"] = {
103639,
},
["粘液抽打"] = {
103644,
152423,
152693,
152694,
250684,
},
["净化冲击波"] = {
323072,
334053,
},
["梦境烟雾"] = {
103652,
},
["Summon Lotus Completion Controller"] = {
103659,
},
["[DND] Release Spirit"] = {
103672,
},
["Knockback Self 50 Vertical"] = {
103673,
},
["善德之潮"] = {
103676,
103677,
103678,
103680,
103681,
},
["Wave of Virtue Grow"] = {
103683,
},
["The Debriefing 01: Force Summon Foe"] = {
103685,
},
["Vision Spirit"] = {
103691,
},
["[DND] Wailing Ancestor Transform"] = {
103694,
},
["双刃突击"] = {
103696,
271455,
},
["青玉巫婆召唤"] = {
103701,
},
["The Debriefing 01: Summon Leader"] = {
103702,
},
["The Debriefing 01: Force Summon Leader"] = {
103703,
},
["苟拉斯之血"] = {
103704,
103932,
109365,
},
["[DND] Soul Visual TEMP"] = {
103708,
},
["Asira Drake Force Asira to Dismount"] = {
103719,
},
["阿斯拉离开坐骑"] = {
103720,
},
["Pandaren Cub Tree Climb"] = {
103721,
},
["The Debriefing 02: Rell Credit"] = {
103722,
},
["Cosmetic - Hydra Sleep"] = {
103723,
},
["踢碎无魂毁灭者"] = {
103745,
},
["Cosmetic - Freeze at Stand 0.0 sec Anim Kit (Death Cancels)"] = {
103749,
},
["The Debriefing 03: Little Statue Aura"] = {
103752,
},
["The Debriefing 03: Big Statue Aura"] = {
103753,
},
["错位"] = {
1266107,
},
["腐蚀暮光"] = {
103767,
103769,
},
["Corrupting Twilight Targeting"] = {
103768,
},
["Corrupting Twilight Summon 1"] = {
103770,
},
["Corrupting Twilight Summon 2"] = {
103771,
},
["Corrupting Twilight Summon 3"] = {
103772,
},
["腐蚀暮光生长"] = {
103773,
},
["暮光"] = {
103774,
},
["暮光之潮"] = {
103778,
103780,
103782,
103783,
103784,
},
["Generic Quest Invisibility Detection 29"] = {
103786,
},
["Control GUID Script Cast Dest (Use Override Points)"] = {
103789,
},
["Shadowcloak Aggro Check, Base"] = {
103793,
},
["The Debriefing 04: Hozu Guard Check"] = {
103794,
},
["The Debriefing 04: Spacer Aura 01"] = {
103811,
},
["The Debriefing 04: Spacer Aura 02"] = {
103812,
},
["The Debriefing 04: Spacer Aura 03"] = {
103814,
},
["The Debriefing 04: Spacer Aura 04"] = {
103815,
},
["The Debriefing 04: Spacer Aura 05"] = {
103816,
},
["The Debriefing 04: Force Switch to Seat 1"] = {
103820,
},
["大地涡流"] = {
103821,
104512,
109615,
163743,
},
["The Debriefing 04: Force Switch to Seat 2"] = {
103825,
},
["再度冲锋"] = {
103827,
},
["战神"] = {
103828,
213427,
237744,
356353,
356356,
},
["The Debriefing 04: Summon Hozu Guard, Charge Stage 5"] = {
103839,
},
["射击苏利"] = {
103841,
},
["The Debriefing 04: Sully's Unit Frame"] = {
103843,
},
["The Jade Witch update"] = {
103845,
},
["强效神秘精华"] = {
103847,
},
["次级神秘精华"] = {
103848,
},
["The Debriefing 04: Summon 30 Second Timer"] = {
103849,
},
["The Debriefing 04: Force Hozu Guard Check"] = {
103852,
},
["The Debriefing 04: Summon Hozu Guard, Wander"] = {
103854,
},
["青玉投掷"] = {
103855,
},
["The Debriefing 04: Summon Hozu Guard, Patrol"] = {
103856,
},
["The Debriefing 04: Hozu Guard Check Backup"] = {
103858,
},
["青玉新星"] = {
103859,
},
["The Debriefing 04: Spacer Aura 06"] = {
103865,
},
["The Debriefing 04: Summon Barrel"] = {
103867,
},
["The Debriefing 04: Summon 35 Second Timer"] = {
103871,
},
["Summon Zin'Jun"] = {
103883,
},
["裴智的充能之杖"] = {
103884,
},
["裴智之杖"] = {
103885,
},
["安息"] = {
103897,
},
["The Debriefing 04: Copy Damage Aura"] = {
103898,
},
["The Debriefing 04: Body Aura"] = {
103899,
},
["Ping Zin'Jun 01"] = {
103900,
},
["Ping Zin'Jun 02"] = {
103901,
},
["Ping Zin'Jun 03"] = {
103902,
},
["Ping Zin'Jun 04"] = {
103903,
},
["The Debriefing 04: Summon Hellscream's Vanguard"] = {
103906,
},
["The Debriefing 04: Summon Hozu Guard, Charge Stage 6"] = {
103907,
},
["召唤青玉巫婆的猫"] = {
103910,
},
["Ping Zin'Jun 05"] = {
103912,
},
["恐惧打击"] = {
128022,
252027,
276876,
1257920,
},
["Fight Me!"] = {
103920,
},
["Kill Icy Tomb"] = {
103921,
},
["Fight Duration"] = {
103925,
},
["Celebration Duration"] = {
103929,
},
["庆祝畅饮！"] = {
103930,
},
["庆祝！"] = {
103931,
158487,
221257,
311926,
444674,
444676,
},
["疗伤之水"] = {
103956,
},
["休止"] = {
103959,
},
["邪能之刃"] = {
183016,
183019,
183210,
183370,
183641,
183643,
187015,
203557,
204497,
213241,
232893,
233710,
236167,
290286,
290287,
472802,
1225127,
},
["赐予之血"] = {
103969,
},
["打断仪式完成"] = {
103975,
},
["灶头"] = {
103997,
},
["[DND] Spirit Catcher Visual"] = {
103979,
},
["猛虎式"] = {
103985,
},
["Ox Cart Guardian Aura"] = {
103986,
},
["Ride Drake Vehicle"] = {
103989,
},
["The Debriefing 02: Summon Tiger"] = {
103994,
},
["The Debriefing 02: Force Summon Tiger"] = {
103995,
},
["Summon Ox"] = {
103999,
},
["Summon Ox Cart"] = {
104000,
},
["Ox Follow Trigger"] = {
104003,
},
["Ox Despawn Trigger"] = {
104004,
},
["指引目标"] = {
104005,
},
["推搡"] = {
104008,
474389,
},
["Break Gong Credit"] = {
104012,
},
["Emote Stun"] = {
104015,
},
["有效目标"] = {
104016,
198294,
},
["The Debriefing 02: Summon Raccoon"] = {
104021,
},
["Water Splash Credit"] = {
104023,
},
["Interrupt the Ritual - Summon Pei-Zhi"] = {
104030,
},
["Interrupt the Ritual - Summon Shan Jitong"] = {
104032,
},
["Portal Beam: Green, Connector"] = {
104034,
},
["Portal Beam: Green, Self"] = {
104038,
},
["Target Picker"] = {
104052,
},
["The Debriefing 02: Summon Ambushing Hozu"] = {
104053,
},
["The Debriefing 02: Force Summon Hozu"] = {
104054,
},
["Generic Dummy"] = {
104080,
},
["See Quest Invis 6 (Targeted)"] = {
104087,
},
["Unleashed Staff of Pei-Zhi"] = {
104105,
},
["The Debriefing 03: Summon Socks"] = {
104114,
},
["释放火焰之灵"] = {
104115,
},
["Forcecast - Unleashed Staff of Pei-Zhi"] = {
104116,
},
["The Debriefing 03: Summon Widow"] = {
104119,
},
["灵猴之智文本"] = {
104126,
},
["灵猴之智"] = {
104127,
},
["See Quest Invis 2 (Targeted)"] = {
104132,
},
["[DND] Shan Jitong's Ritual Magic"] = {
104149,
},
["The Mission: Forcecast Summon Cannon Bunny"] = {
104157,
},
["[DND] Trigger Ritual Bolt"] = {
104183,
},
["迷醉之咬"] = {
104195,
},
["REMOVE Quest Invis 3 (Targeted)"] = {
104196,
},
["恶魔冲锋"] = {
104205,
200352,
253036,
253037,
253040,
},
["Unit Frame Test"] = {
104212,
},
["提供一个毒素样本"] = {
104215,
},
["琪麟的猢狲毒药"] = {
104236,
},
["金鲤清汤"] = {
104237,
},
["[DND] Shan Escape"] = {
104241,
},
["鱼饼"] = {
104297,
},
["春卷"] = {
1217209,
},
["召唤恐惧猎犬"] = {
474397,
474398,
474399,
},
["野生小鬼"] = {
215817,
215818,
215819,
1250204,
},
["Eject All Your Passengers"] = {
104321,
104325,
104327,
104328,
104329,
104331,
},
["灵魂汲取"] = {
104323,
207412,
234864,
234987,
241674,
},
["所有属性 +9"] = {
104335,
},
["里克的报告"] = {
104342,
104344,
},
["琪麟的报告"] = {
104343,
},
["夏琪亚的报告"] = {
104345,
104474,
104475,
},
["Scouting Report 01: Summon Gorrok Vehicle"] = {
104348,
},
["Scouting Report 01: Summon Riko"] = {
104350,
},
["Scouting Report 01: Summon Shokia"] = {
104351,
},
["Scouting Report 01: Summon Kiryn"] = {
104353,
},
["Scouting Report 01: Summon Master"] = {
104355,
},
["Scouting Report 01: Despawn Summons"] = {
104357,
},
["Cosmetic - Loot Sparkles LARGE (Mod Aura Vision 1)"] = {
104361,
},
["Acid Rain Initialize"] = {
104362,
},
["Summon Vehicle"] = {
104364,
154609,
283563,
},
["Scouting Report 02: Summon Kiryn Vehicle"] = {
104365,
},
["召唤小白马"] = {
104366,
},
["Scouting Report 02: Summon Riko"] = {
104367,
},
["Scouting Report 02: Summon Shokia"] = {
104368,
},
["Scouting Report 02: Teleport In"] = {
104369,
},
["Scouting Report 02: Summon Master"] = {
104370,
},
["Scouting Report 02: Despawn Summons"] = {
104371,
},
["禅师级烹饪"] = {
104382,
125322,
},
["上升拉拽"] = {
104396,
109064,
},
["Scouting Report 03: Summon Riko Vehicle"] = {
104399,
},
["暗影之墙"] = {
104400,
},
["Scouting Report 03: Summon Shokia"] = {
104410,
},
["Acid Rain Ejection Spell"] = {
104411,
},
["Scouting Report 03: Summon Kiryn"] = {
104412,
},
["Scouting Report 03: Teleport In"] = {
104413,
},
["Scouting Report 03: Summon Master"] = {
104415,
},
["Scouting Report 03: Despawn Summons"] = {
104418,
},
["醒脑泼溅"] = {
104422,
},
["风歌"] = {
125373,
126014,
},
["Elemental Force (DND)"] = {
104428,
},
["元素之力"] = {
154457,
},
["Acid Rain INVOLUNTARY Ejection Spell"] = {
104431,
},
["Flowing Water (DND)"] = {
104441,
},
["Scouting Report 03: Summon Jinyu"] = {
104443,
},
["Scouting Report 03: Summon Scout"] = {
104444,
},
["Scouting Report 03: Force Summon Jinyu"] = {
104446,
},
["Scouting Report 03: Force Summon Scout"] = {
104447,
},
["召唤季·火掌"] = {
104450,
105306,
117973,
},
["Scouting Report 04: Summon Shokia Vehicle"] = {
104462,
},
["投掷飞镖"] = {
104463,
115319,
115320,
118914,
121300,
125512,
},
["Throwing Star Impact"] = {
104464,
},
["魔能入口"] = {
104468,
},
["Scouting Report 04: Despawn Summons"] = {
104469,
},
["被炸开的鱼"] = {
104470,
},
["Scouting Report 04: Sniper Rifle Teleport"] = {
104471,
},
["Scouting Report 04: Summon Kiryn"] = {
104472,
},
["停止故事"] = {
104473,
},
["Scouting Report 04: Force Switch to Seat 1"] = {
104476,
},
["Scouting Report 04: Force Switch to Seat 2"] = {
104477,
},
["充能解码环"] = {
104480,
},
["Scouting Report 04: Teleport In"] = {
104481,
},
["Scouting Report 04: Summon Jinyu Guard, Idle"] = {
104484,
},
["Scouting Report 04: Summon Jinyu Guard, Patrol"] = {
104485,
},
["Scouting Report 04: Summon Jinyu Guard, Wander"] = {
104486,
},
["Trigger Ji Air Plateau Departure"] = {
104489,
},
["Forcecast Trigger Ji Air Plateau Departure"] = {
104490,
},
["Jeremy's Dummy Aura"] = {
104494,
},
["迷醉之水"] = {
104495,
},
["Scouting Report 04: Summon Riko"] = {
104505,
},
["检测完成"] = {
104507,
},
["复苏之水"] = {
104513,
195043,
267602,
267606,
367177,
},
["暗月小马"] = {
104515,
},
["圣光隐现"] = {
104516,
},
["卡兹莫丹山羊"] = {
104517,
},
["Reverse Cast Rope Beam"] = {
104526,
},
["死亡绽放"] = {
104527,
},
["死亡绽放 01"] = {
104529,
},
["死亡绽放 02"] = {
104530,
},
["死亡绽放 03"] = {
104531,
},
["死亡绽放 04"] = {
104532,
},
["死亡绽放 05"] = {
104533,
},
["死亡绽放 06"] = {
104535,
},
["死亡绽放 07"] = {
104536,
},
["死亡绽放 08"] = {
104538,
},
["死亡绽放 09"] = {
104539,
},
["熔岩喷薄"] = {
104540,
104545,
},
["死亡绽放冲击"] = {
104541,
},
["转交迷醉的雄鹿"] = {
104542,
},
["集中怒火"] = {
104543,
},
["初始化"] = {
104555,
143694,
196755,
217137,
218127,
1216161,
},
["Ping Bird"] = {
104560,
},
["Windsong (DND)"] = {
104561,
104562,
},
["Give Player Singed Cipher"] = {
104569,
},
["Cosmetic - Skipping Aura"] = {
104570,
},
["召唤艾莎"] = {
104571,
106636,
114728,
115332,
115334,
115493,
117497,
118499,
120344,
126059,
},
["Play Movie - Deathwing 3"] = {
104574,
},
["Boss Emote - Jes-Tereth 01"] = {
104575,
},
["Boss Emote - Jes-Tereth 02"] = {
104576,
},
["Boss Emote - Varian 01"] = {
104577,
},
["Boss Emote - Varian 02"] = {
104578,
},
["Boss Emote - Varian 03"] = {
104579,
},
["Boss Emote - Varian 04"] = {
104580,
},
["解码"] = {
123542,
123545,
123602,
283065,
},
["Boss Emote - Varian 05"] = {
104582,
},
["Boss Emote - Jes-Tereth 03"] = {
104583,
},
["Boss Emote - Taylor 01"] = {
104584,
},
["Boss Emote - Taylor 02"] = {
104585,
},
["Boss Emote - Taylor 03"] = {
104587,
},
["Boss Emote - Taylor 04"] = {
104588,
},
["Boss Emote - Taylor 05"] = {
104592,
},
["Forcecast Summon Aysa, Wind Chamber"] = {
104593,
},
["Sentinel Eloria Credit"] = {
104609,
},
["Lumian Starwhisper Credit"] = {
104610,
},
["Nayeth Frostmoon Credit"] = {
104611,
},
["Trigger Aysa Wind Chamber Middle"] = {
104612,
},
["Finelar Mistwalker Credit"] = {
104613,
},
["Forcecast Trigger Aysa Wind Chamber Middle"] = {
104614,
},
["Trigger Aysa Wind Chamber Rear"] = {
104615,
},
["Forcecast Trigger Aysa Wind Chamber Rear"] = {
104616,
},
["快乐的小动物"] = {
104619,
354102,
},
["Roll Control"] = {
104621,
105036,
105740,
105773,
105777,
},
["制造商人的请愿"] = {
104629,
},
["收集商人的请愿"] = {
104644,
},
["Widow Greenpaw Death Sequence"] = {
104656,
},
["[DND] Absorb Wayward Ancestor Trigger"] = {
104659,
},
["Summon Nightwind"] = {
104670,
},
["Dreadlord Debilitator Cosmetic"] = {
104672,
},
["Scouting Report 02: Summon Harmless Raccoon"] = {
104676,
},
["Scouting Report 02: Force Summon Alliance Soldier"] = {
104679,
},
["Scouting Report 02: Force Summon Raccoon"] = {
104680,
},
["再来一杯"] = {
104685,
},
["[DND] Wayward Ancestor Transform/Visual"] = {
104689,
},
["Scouting Report 03: Kiryn Transform"] = {
104696,
},
["漩涡碎裂"] = {
104698,
},
["Shin Kill Credit"] = {
104701,
},
["[DND] Back to Nature"] = {
104702,
},
["锦鱼之网"] = {
104716,
107355,
},
["Scouting Report 03: Summon Soldier"] = {
104719,
},
["士兵的头盔"] = {
104720,
},
["Scouting Report 04: Summon Soldier"] = {
104721,
},
["Scouting Report 04: Summon Master"] = {
104722,
},
["风裘猫小伙伴(Initial Summon)"] = {
104723,
},
["Hawk Wing Fire Effect"] = {
104724,
107476,
107477,
117638,
},
["刺客的装备"] = {
104726,
106283,
136033,
},
["Scouting Report 04: Summon Barrel"] = {
104728,
},
["Summon Peaceful Spirit Beast"] = {
104732,
},
["Aysa Wind Chamber Guardian Aura"] = {
104734,
},
["芳草灌注"] = {
104735,
},
["Summon Raging Beast Spirit"] = {
104736,
},
["Spirit Bottle Summon"] = {
104740,
},
["Scouting Report 04: Summon Jinyu Guard, Charge Stage 3"] = {
104741,
},
["Scouting Report 04: Summon Jinyu Guard, Charge Stage 4"] = {
104744,
},
["恶魔视界"] = {
104746,
186631,
},
["掩埋挖掘机"] = {
104747,
},
["Forcecast to Master for Aysa See Invis"] = {
104748,
},
["Captain Rufus Hardwick Credit"] = {
104755,
},
["灵魂碎片"] = {
245402,
246985,
295443,
310681,
357275,
},
["传送至翡翠巨龙圣地"] = {
247889,
},
["Phase Shift: Dragon Fight + Normal"] = {
104762,
},
["The Debriefing 04: Arrow"] = {
104766,
},
["Arcurion Spawn Visual"] = {
104767,
},
["Scouting Report 04: Knock Out Soldier"] = {
104769,
},
["召唤浅浅同伴"] = {
104770,
},
["Collar State"] = {
104771,
},
["Self Invis Creature"] = {
104775,
},
["Summon Shadow Bunny"] = {
104782,
104866,
104867,
},
["瓦罗森的魔法剑刃"] = {
104815,
104816,
104817,
104818,
104819,
},
["被插入的魔刃"] = {
104820,
104823,
},
["清心焰"] = {
104838,
105499,
},
["发射焰火"] = {
104856,
107781,
107782,
107790,
111312,
130734,
280277,
280278,
469308,
},
["[DND] Polymorph Impact Only Visual"] = {
104857,
},
["Boss Emote - Alison Devay 01"] = {
104881,
},
["舒玛的漆黑血"] = {
104894,
110746,
},
["舒玛的暗影血"] = {
104896,
110748,
},
["舒玛的赤红血"] = {
104897,
110750,
},
["舒玛的酸液血"] = {
104898,
110743,
},
["Captain Ardan Blastbarrel Credit"] = {
104899,
},
["舒玛的冰蓝血"] = {
104900,
105027,
110747,
},
["舒玛的微光血"] = {
104901,
108221,
110753,
},
["Blastbarrel Crew Primer"] = {
104910,
},
["愤怒的巨怪"] = {
104917,
104918,
},
["熊猫人大餐"] = {
104924,
},
["刺穿"] = {
104936,
115330,
115376,
195512,
195513,
242092,
242093,
249919,
272420,
295766,
299889,
314130,
378757,
384473,
417751,
},
["First Mate Williams Credit"] = {
104941,
},
["Meditate - Stun and Invis"] = {
104947,
104974,
114269,
},
["Timer"] = {
104949,
104981,
105130,
105279,
105596,
114428,
116423,
128422,
128423,
153405,
154131,
468673,
},
["睡着了 Zzz…"] = {
104951,
104984,
},
["龙魂空降兵装备"] = {
104953,
105008,
},
["被套索捉住的红色小熊猫"] = {
104971,
105512,
},
["Use Standing"] = {
104975,
114246,
123475,
},
["Drunk Red Panda Credit"] = {
104976,
},
["Summon Candle"] = {
104979,
114248,
},
["坐下"] = {
104980,
139814,
149278,
149279,
229152,
432644,
457550,
457551,
1214251,
1215874,
1282505,
1286438,
},
["Summon Ka Pao"] = {
104985,
105094,
105667,
105838,
114561,
},
["Summon Mogu Attacker Force Cast"] = {
104987,
},
["脸上的水"] = {
104988,
105142,
105604,
105719,
},
["萨格拉斯之赐"] = {
233458,
233459,
233460,
233461,
233462,
233463,
233464,
233465,
233466,
233467,
233468,
233469,
},
["召唤软泥怪"] = {
104999,
105537,
313024,
336359,
373063,
383069,
},
["召唤元素"] = {
105000,
140634,
140635,
140636,
141872,
168070,
231053,
231670,
267496,
287517,
346132,
346134,
347796,
347797,
354554,
354555,
364507,
370332,
403268,
455814,
},
["召唤热气球"] = {
105002,
},
["孵化控制器"] = {
105003,
},
["砸碎邪能水晶"] = {
105004,
},
["Speak to Shen-zin Su Credit"] = {
105010,
},
["[DND] Cancel Shapeshift and Mounts"] = {
105011,
},
["50% Increased Scale"] = {
105014,
},
["To Bridge Earth and Sky"] = {
105015,
},
["Summon Pei-Zhi Actor (To Bridge Earth and Sky)"] = {
105016,
},
["召唤学徒季·酒怒同伴"] = {
105017,
},
["邪能水晶之弧"] = {
105018,
},
["Force Cast - To Bridge Earth and Sky Intro"] = {
105019,
},
["See Quest Invis 2 (demon creator)"] = {
105029,
},
["阶段转换（拳）"] = {
105032,
},
["法力虚空"] = {
105034,
105505,
105530,
105534,
105536,
108222,
108223,
108224,
},
["[ph] Undead"] = {
105037,
},
["虚空撕裂"] = {
105041,
140138,
140258,
157649,
157650,
186953,
},
["邪能水晶切换闪亮"] = {
105046,
},
["Wisdom of the Ages ACCEPT"] = {
105049,
},
["Ping Ka Pao"] = {
105051,
},
["召唤烟灰野兔"] = {
105052,
105650,
194044,
},
["召唤地狱犬"] = {
105053,
105054,
},
["周期性邪能水晶之弧"] = {
105055,
},
["Ka Pao Smoke Cloud"] = {
105060,
},
["The Mission: Summon Stealth Bomber 1"] = {
105063,
},
["Detect Quest Invis 4 Target"] = {
105064,
},
["沸腾之怨"] = {
105065,
},
["Tan-Chao State"] = {
105071,
},
["艾露恩之手"] = {
105072,
},
["邪能水晶之弧溶解"] = {
105074,
},
["See Quest Invis 7 (Targeted)"] = {
105076,
},
["摧毁邪能水晶追猎者"] = {
105079,
},
["Generic Ride Aura Seat 1"] = {
105080,
368971,
},
["Wisdom of the Ages Event Script"] = {
105087,
105660,
},
["Stun Phase Summon"] = {
105089,
105262,
105664,
114258,
},
["Trigger Spirit of Fire at Temple"] = {
105090,
},
["Summon Personal Tan-Chao Bunny"] = {
105092,
},
["邪火新星"] = {
189957,
192440,
},
["Player See Incense"] = {
105097,
},
["The Mission: Summon Stealth Seat"] = {
105099,
},
["The Mission: Summon Stealth Bomber 2"] = {
105100,
},
["The Mission: Summon Stealth Bomber 3"] = {
105101,
},
["The Mission: Summon Stealth Bomber 4"] = {
105102,
},
["Clear Auras"] = {
105105,
105288,
105670,
114267,
270706,
271954,
283941,
},
["Meditation Script SEAT 02"] = {
105111,
105271,
114264,
},
["冥想迷雾"] = {
105112,
105272,
105716,
114266,
},
["冥想：能量条"] = {
105113,
105274,
},
["Overseer Moxx Credit"] = {
105116,
},
["打开接天桥"] = {
105117,
},
["已摧毁邪能水晶追猎者"] = {
105119,
},
["Tan-Chao Energize"] = {
105120,
},
["时空穿梭"] = {
105123,
105124,
105425,
105426,
},
["Meditation Bar Movement"] = {
105125,
105276,
114424,
},
["Periodic Meditation Check"] = {
105127,
105275,
105672,
114423,
},
["Meditation FAIL"] = {
105128,
105277,
114425,
},
["地狱火！"] = {
105141,
335532,
335544,
},
["翡翠迷雾"] = {
209251,
},
["Ka Pao Strike"] = {
105153,
},
["Player Summon Critters"] = {
105164,
},
["To Bridge Earth and Sky: General Trigger to Tan-Chao"] = {
105165,
},
["赢取任务"] = {
105167,
105317,
105669,
},
["Tan-Chao Flash"] = {
105168,
},
["Force Cast Summon Spy"] = {
105170,
},
["[DND] Spooky Vehicle Root"] = {
105172,
},
["Summon Butterfly 01"] = {
105175,
},
["Summon Butterfly 02"] = {
105176,
},
["Summon Butterfly 03"] = {
105178,
},
["打碎木头"] = {
105179,
},
["真视之镜 - 无辜"] = {
105180,
},
["真视之镜 - 有罪"] = {
105181,
},
["Tan-Chao State Final"] = {
105182,
},
["Summon Squirrel 01"] = {
105183,
},
["Summon Squirrel 02"] = {
105184,
},
["Summon Rabbit 01"] = {
105186,
},
["Summon Rabbit 02"] = {
105187,
},
["Tan-Chao Flash Final"] = {
105188,
},
["邪能水晶联接器装饰品"] = {
105192,
},
["Connector Dead"] = {
105201,
},
["Summon Butterfly 04"] = {
105203,
},
["滴水"] = {
105204,
191087,
241573,
241574,
},
["禅师级炼金术"] = {
105208,
},
["Ultraxion Cosmetic"] = {
105211,
109414,
},
["时间放缓"] = {
105214,
},
["深渊掷火者"] = {
105218,
},
["Summon Night Elf Spy"] = {
105220,
},
["残渣"] = {
105223,
122055,
145786,
248821,
295517,
},
["Night Elf Landing Boat Fire"] = {
105227,
},
["头痛欲裂"] = {
105234,
140434,
},
["头疼迫近"] = {
105235,
},
["To Bridge Earth and Sky: Clear My Mogu Summons"] = {
105236,
},
["To Bridge Earth and Sky: Force Cast Clear Summons"] = {
105237,
},
["恶魔传送门爆裂"] = {
105239,
},
["One Hand Clapping Initialize"] = {
105242,
},
["召唤火墙"] = {
105243,
},
["抱起远航图腾"] = {
105245,
105246,
},
["Summon Fel Firewall Cosmetic PH"] = {
105247,
},
["Summon Fel Firewall Cosmetic Pulse PH"] = {
105250,
},
["To Bridge Earth and Sky: Summon Shan Jitong Actor Outro"] = {
105251,
},
["To Bridge Earth and Sky: Summon Pei-Zhi Actor Outro"] = {
105252,
},
["The Mission: Horde Cannon"] = {
105253,
105257,
105258,
},
["寒冰暴雨"] = {
1297738,
1297739,
1297740,
1312759,
1312760,
},
["Shadow Hunter Urko'jin Credit"] = {
105264,
},
["寒冰之潮"] = {
105265,
111854,
},
["冰枪"] = {
105269,
105297,
105298,
},
["[DND] Shan Jitong Transform"] = {
105283,
},
["瞄准"] = {
105285,
142948,
144759,
159016,
274165,
295281,
464460,
464469,
1216299,
1250044,
},
["Summon Hozu Chieftain"] = {
105290,
},
["酋长之击"] = {
105291,
},
["Captain Cartheron Credit"] = {
105292,
},
["发射芜菁"] = {
105296,
105511,
105513,
},
["发射西瓜"] = {
105301,
105519,
},
["Ji Yuan Guardian Aura"] = {
105305,
},
["猢狲爆炸"] = {
105310,
},
["水晶链"] = {
105311,
105482,
},
["水晶过载"] = {
105312,
158255,
158262,
},
["The Mission: Summon Crash Seat"] = {
105319,
},
["梦境之怒"] = {
428055,
},
["[DND] Cancel Action Bars on Quest Complete"] = {
105326,
},
["Master Shang Xi Guardian Aura"] = {
105329,
},
["Summon Questgiver Bunny"] = {
105330,
},
["挖掘"] = {
105332,
118164,
130732,
133168,
133356,
150861,
150864,
167553,
168044,
168045,
168046,
168057,
168058,
168060,
168061,
168062,
168066,
169127,
171372,
171373,
176047,
215331,
246726,
246857,
246863,
248962,
254080,
259724,
266072,
274327,
274523,
277606,
294479,
296434,
307349,
332986,
363325,
369997,
369998,
370383,
370385,
370386,
370387,
370464,
374632,
376778,
381827,
382705,
382710,
386163,
390753,
400143,
415469,
432262,
433043,
434489,
441635,
450155,
455805,
457514,
457517,
457518,
457695,
457705,
457709,
457716,
457738,
457739,
457744,
457745,
457746,
457747,
457748,
457749,
457750,
457751,
457752,
457753,
457802,
459344,
464613,
464631,
465469,
467704,
471001,
1216541,
1240554,
1244389,
1247037,
1273297,
1277032,
1277034,
},
["Summon Master Shang Xi"] = {
105333,
106623,
126040,
},
["Portal Pull"] = {
105334,
105339,
105386,
105531,
},
["暗影"] = {
111705,
151152,
162670,
173497,
199703,
220066,
222875,
226634,
244816,
305026,
464040,
},
["Lightning Rod"] = {
105343,
109180,
168391,
},
["狩猎频道"] = {
105353,
},
["Stag Count"] = {
105356,
},
["穿甲"] = {
105363,
105385,
198944,
},
["To Bridge Earth and Sky: Summon Shan Jitong Gate Bunny Outro"] = {
105364,
},
["Gate State"] = {
105365,
},
["Plate Fly Off Left"] = {
105366,
},
["雷电导管"] = {
105367,
105371,
105377,
275389,
275391,
318065,
},
["幽兰弹幕"] = {
105368,
},
["筋斗击"] = {
105374,
},
["Hunting Lock on Stalker"] = {
105375,
},
["黑暗骸魔状态"] = {
105378,
},
["Hunting Cosmetic Pulse"] = {
105379,
},
["收集鳟鱼"] = {
105382,
},
["Plate Fly Off Right"] = {
105384,
},
["巨龙顺劈"] = {
105387,
},
["Cosmetic - Polution Aura"] = {
105389,
},
["黑暗恐魔状态"] = {
105390,
},
["Summon Crash Seat"] = {
105393,
},
["Looping Ground Suck Animkit"] = {
105395,
},
["巨龙突袭"] = {
105398,
},
["Hunting Lock on Fixate"] = {
105399,
},
["巨龙吞噬"] = {
105400,
},
["弧状闪电"] = {
107220,
107222,
107264,
107265,
111205,
111259,
},
["最近受到震击(DND)"] = {
105412,
},
["鳄鱼呕吐物"] = {
105414,
},
["The Mission: Summon Rell Nightwind"] = {
105415,
},
["颜色组合"] = {
105420,
105435,
105436,
105437,
105439,
105440,
105441,
},
["Mannoroth Finale Animkit"] = {
105422,
},
["智者审判"] = {
105424,
105427,
},
["Strip Aura: Staff of Pei-Zhi (Target)"] = {
105428,
},
["巨龙斜掠"] = {
105429,
},
["恶魔昏迷"] = {
105430,
},
["幼崽！"] = {
105434,
},
["衰竭"] = {
105442,
321107,
330290,
1315300,
},
["炽热"] = {
417039,
420968,
},
["放置陷阱"] = {
197489,
229498,
302587,
319980,
},
["填满土拨鼠洞"] = {
105450,
},
["Hyjal Wisp: Boss Emote 1"] = {
105452,
},
["Hyjal Wisp: Boss Emote 2"] = {
105453,
},
["Hyjal Wisp: Boss Emote 3"] = {
105454,
},
["Hyjal Wisp: Boss Emote 4"] = {
105455,
},
["愤怒土拨鼠"] = {
105457,
},
["土拨鼠光环"] = {
105459,
},
["Hunting Summon Circle Cosmetic"] = {
105460,
},
["Hunting Summon Circle Spawn"] = {
105462,
},
["Hunting Summon Circle Trigger"] = {
105463,
},
["Lightning Storm Cosmetic"] = {
105466,
},
["Fel Fireball Aggro"] = {
105469,
105491,
},
["发射特辣豆腐"] = {
105471,
105503,
105504,
},
["光环 - 蓝"] = {
105473,
},
["光环 - 红"] = {
105474,
},
["光环 - 绿"] = {
105475,
126267,
135611,
},
["光环 - 黄"] = {
105476,
132482,
135603,
135997,
},
["光环 - 紫"] = {
105477,
},
["光环 - 黑"] = {
105478,
},
["灼热血浆"] = {
105479,
109379,
},
["Cancel Fel Fireball Aggro"] = {
105492,
},
["无能的猎物"] = {
105493,
},
["Tracked Lock on Player"] = {
105496,
},
["Summon Windfur Cyclone"] = {
105498,
},
["禅悟状态"] = {
1241136,
},
["Summon Miss Fanny"] = {
105508,
115583,
},
["打我呀，佩罗萨恩"] = {
105509,
},
["贪婪触须"] = {
105510,
161559,
315175,
330897,
1282887,
},
["援救受伤的船员"] = {
105520,
129340,
},
["无尽狂怒"] = {
105521,
},
["发射新朋友"] = {
105522,
},
["魔能加速"] = {
105526,
},
["蓝色"] = {
105527,
108268,
243761,
261138,
},
["Cosmetic - Polution Aura 2"] = {
105529,
},
["Cosmetic Roar"] = {
105533,
},
["魔能火球爆炸"] = {
105538,
},
["伪装结束"] = {
105541,
},
["魔能吸收"] = {
105543,
},
["魔能之瘾"] = {
105545,
},
["重生"] = {
105547,
138776,
143322,
143356,
196331,
245419,
261961,
325501,
339029,
339049,
418154,
},
["精疲力竭"] = {
105548,
147861,
148424,
157858,
158112,
160437,
317693,
361986,
395263,
414353,
422388,
429069,
430131,
441609,
1216104,
1232432,
1244215,
1245045,
1252939,
1307662,
1310320,
},
["Spawn Blistering Tentacle"] = {
105549,
},
["Blistering Tentacle Ride Vehicle"] = {
105550,
},
["Spawn Blistering Tentacles"] = {
105551,
},
["Item - Death Knight T13 Blood 2P Bonus"] = {
105552,
},
["英勇意志"] = {
105554,
106108,
106175,
},
["Back to the Pen: Create Jian"] = {
105557,
},
["Back to the Pen: Create Ling"] = {
105558,
},
["Back to the Pen: Create Smelly"] = {
105559,
},
["禅师的炼金石"] = {
136197,
},
["Mannoroth Achievement Spell"] = {
105576,
},
["令人垂涎的佳酿"] = {
105583,
},
["Summon Inconspicuous Mist"] = {
105584,
},
["Item - Death Knight T13 Blood 4P Bonus"] = {
105587,
},
["吸血鬼族裔"] = {
105588,
},
["Mouthwatering Brew - Stun and Invis"] = {
105589,
},
["喝酒"] = {
105590,
118359,
350947,
},
["Lightning Cosmetic"] = {
105592,
109405,
109406,
},
["喝醉"] = {
105594,
},
["Begin Dream Sequence"] = {
105597,
},
["召唤游学者周卓"] = {
105598,
120476,
124222,
124377,
},
["源质流星"] = {
105599,
106242,
},
["孵化池"] = {
105600,
105601,
105603,
424522,
424523,
1258343,
1258384,
1258393,
1258396,
},
["Item - Death Knight T13 DPS 2P Bonus"] = {
105609,
},
["Holy Dissolve Out"] = {
105616,
241547,
245626,
},
["炼金师的合剂"] = {
114786,
},
["魔卒萨满"] = {
105666,
},
["Reverse Death (Black Vertex)"] = {
105634,
},
["回归暗影"] = {
105635,
},
["堕落爪牙"] = {
105636,
105637,
},
["Item - Death Knight T13 DPS 4P Bonus"] = {
105646,
},
["符文掌握"] = {
105647,
229684,
374574,
374585,
},
["源质流星召唤"] = {
105658,
},
["螳螂妖药剂"] = {
114755,
},
["疯狂猢狲药剂"] = {
114754,
},
["神兵药剂"] = {
114756,
},
["激流药剂"] = {
114759,
},
["安宁药剂"] = {
114764,
},
["完美药剂"] = {
114762,
},
["镜面药剂"] = {
114763,
},
["武僧药剂"] = {
114758,
},
["春华合剂"] = {
114769,
116539,
},
["暖阳合剂"] = {
114771,
},
["秋叶合剂"] = {
114772,
},
["大地合剂"] = {
114770,
},
["冬噬合剂"] = {
114773,
},
["兔妖之啮"] = {
114765,
},
["群山药水"] = {
114753,
},
["强效幸运药水"] = {
105699,
},
["专注药水"] = {
114782,
},
["青龙药水"] = {
114757,
},
["炼金师的回春水"] = {
114751,
},
["魔古之力药水"] = {
114760,
},
["暗水药水"] = {
114774,
},
["受到鼓舞"] = {
105710,
235727,
256539,
301972,
343503,
},
["迅捷的战士"] = {
105711,
},
["迅捷的治疗者"] = {
105712,
},
["Item - Druid T13 Restoration 2P Bonus (Healing Touch and Rejuv)"] = {
105715,
},
["Item - Druid T13 Balance 4P Bonus (Starsurge)"] = {
105717,
},
["Marching Demon React"] = {
105721,
},
["Item - Druid T13 Balance 2P Bonus (Insect Swarm)"] = {
105722,
},
["源质爆炸"] = {
110628,
},
["Item - Druid T13 Feral 2P Bonus (Savage Defense and Blood In The Water)"] = {
105725,
},
["Mini Mana Bomb Visual"] = {
105729,
},
["Item - Hunter T13 2P Bonus (Steady Shot and Cobra Shot)"] = {
105732,
},
["Item - Druid T13 Feral 4P Bonus (Might of Ursoc and Stampede)"] = {
105735,
},
["乌索克之力"] = {
105737,
},
["群体回复"] = {
105739,
},
["Item - Paladin T13 Holy 2P Bonus (Avenging Wrath)"] = {
105743,
},
["Item - Paladin T13 Protection 4P Bonus (Divine Guardian)"] = {
105744,
},
["玛瑙蟠螭的阴影"] = {
105745,
},
["Easy Prey Cosmetic"] = {
105760,
},
["Easy Prey Summon"] = {
105761,
},
["Item - Shaman T13 Restoration 2P Bonus (Mana Tide)"] = {
105764,
},
["Item - Paladin T13 Retribution 2P Bonus (Judgment)"] = {
105765,
},
["Item - Druid T13 Restoration 4P Bonus (Rejuvenation)"] = {
105770,
},
["Summon Enthralled Forest Prowler"] = {
105772,
107012,
},
["Despawn Wracking Pain Area"] = {
105778,
},
["Item - Shaman T13 Elemental 2P Bonus (Elemental Mastery)"] = {
105780,
},
["迷雾聚集"] = {
105781,
105782,
105783,
106234,
},
["窃取时间"] = {
105785,
105791,
247004,
248050,
248051,
248466,
},
["Item - Warlock T13 4P Bonus (Soulburn)"] = {
105787,
},
["Item - Mage T13 2P Bonus (Haste)"] = {
105788,
},
["Summon Mist Horror"] = {
105789,
},
["Item - Mage T13 4P Bonus (Arcane Power, Combustion, and Icy Veins)"] = {
105790,
},
["时光领域"] = {
105793,
105799,
105802,
105831,
106761,
106919,
107055,
107057,
},
["投掷卷轴"] = {
105794,
},
["Ultraxion Gauntlet Initialize"] = {
105795,
},
["Item - Warrior T13 Arms and Fury 2P Bonus (Inner Rage)"] = {
105797,
},
["Item - Paladin T13 Holy 4P Bonus (Holy Radiance)"] = {
105798,
},
["Item - Paladin T13 Protection 2P Bonus (Judgment)"] = {
105800,
},
["抓起绵羊"] = {
105804,
},
["神圣复仇者"] = {
105809,
},
["Summon Shang 01"] = {
105810,
},
["Summon Shang 02"] = {
105811,
},
["Item - Shaman T13 Elemental 4P Bonus (Elemental Overload)"] = {
105816,
},
["Item - Paladin T13 Retribution 4P Bonus (Zealotry)"] = {
105820,
},
["See Quest Invisibility 10"] = {
105822,
},
["诺兹多姆的气息"] = {
105823,
106027,
},
["Item - Priest T13 Healer 2P Bonus (Power Word: Barrier and Divine Hymn)"] = {
105827,
},
["Summon Mostrasz Vehicle"] = {
105829,
},
["Item - Priest T13 Healer 4P Bonus (Holy Word and Power Word: Shield)"] = {
105832,
},
["Chen and Li Li: Summon Chen"] = {
105835,
},
["Chen and Li Li: Summon Li Li"] = {
105836,
},
["Chen and Li Li: Abandon"] = {
105837,
},
["突变撕咬"] = {
105842,
},
["Item - Priest T13 Shadow 2P Bonus (Shadow Word: Death)"] = {
105843,
},
["物品——牧师T13暗影4件套奖励（暗言术：痛）"] = {
105844,
},
["装甲板自我修复"] = {
105847,
105848,
},
["Item - Rogue T13 2P Bonus (Tricks of the Trade)"] = {
105849,
},
["紫色"] = {
105850,
},
["召唤洄梦仙酒"] = {
105852,
},
["剑刃漩涡"] = {
105855,
105857,
168981,
168982,
168983,
168984,
461817,
461819,
1275176,
},
["Item - Rogue T13 4P Bonus (Shadow Dance, Adrenaline Rush, and Vendetta)"] = {
105865,
},
["Item - Shaman T13 Enhancement 2P Bonus (Maelstrom Weapon)"] = {
105866,
},
["See Mostrasz in the Vermillion Redoubt"] = {
105867,
},
["投掷青玉"] = {
105868,
},
["携带青玉"] = {
105871,
},
["Item - Shaman T13 Enhancement 4P Bonus (Feral Spirits)"] = {
105872,
},
["Item - Shaman T13 Enhancement 4P Effect (Feral Spirits)"] = {
105873,
},
["Item - Shaman T13 Restoration 4P Bonus (Spiritwalker's Grace)"] = {
105876,
},
["Trigger Spirit of Water at Farm"] = {
105881,
},
["Summon Little Lu"] = {
105883,
},
["Summon Sully"] = {
105884,
106179,
107543,
113094,
},
["Summon Rell"] = {
105885,
},
["Item - Warlock T13 2P Bonus (Haste)"] = {
105888,
},
["地灵守护光环"] = {
105889,
},
["Summon Spirit of Earth"] = {
105892,
108982,
},
["Trigger Spirit of Earth at Temple"] = {
105893,
},
["Hot Air Balloon Credit"] = {
105895,
},
["梦境精华"] = {
214616,
214623,
412884,
412885,
424666,
},
["Summon Jinyu Captive Tiger match"] = {
105901,
},
["Summon Ki Ki"] = {
105902,
},
["完全熔化"] = {
105904,
},
["锦鱼囚犯的绳索"] = {
105906,
},
["Item - Warrior T13 Arms and Fury 4P Bonus (Colossus Smash)"] = {
105907,
},
["Item - Warrior T13 Protection 2P Bonus (Revenge)"] = {
105908,
},
["Item - Warrior T13 Protection 4P Bonus (Shield Wall)"] = {
105911,
},
["放下青玉"] = {
105912,
},
["盾之壁垒"] = {
105914,
},
["Summon Jade Chunk"] = {
105917,
},
["Drop Jade Cover Cast"] = {
105918,
},
["时空猎人"] = {
105919,
108687,
},
["Item - Hunter T13 4P Bonus (Arcane Shot)"] = {
105921,
},
["Forcecast Shadowcloak Stalker Cosmetic"] = {
105922,
},
["Shadowcloak Illidan Helper"] = {
105923,
},
["Shadowcloak Illidan Stalker Cosmetic"] = {
105924,
},
["黯淡之光"] = {
129378,
405768,
},
["再生之血"] = {
105932,
105934,
105937,
105969,
277564,
},
["Summon Elder Lusshan-Om"] = {
105938,
},
["Summon Jinyu Warrior"] = {
105940,
},
["Summon Spirit"] = {
105941,
105943,
113658,
},
["栖息"] = {
105944,
190279,
258247,
466036,
},
["影踪派跳跃"] = {
105946,
105947,
105948,
105949,
105950,
105951,
105952,
105953,
105954,
105955,
105956,
105957,
105958,
105959,
105965,
105966,
106165,
106166,
106167,
106168,
106169,
106170,
},
["水语者法杖"] = {
105961,
105970,
},
["Initial Timer"] = {
105964,
},
["Summon Staff"] = {
105975,
105976,
},
["Summon Flare"] = {
105982,
},
["与水对话"] = {
105991,
106001,
},
["信号弹"] = {
105993,
109666,
171791,
171794,
171857,
171880,
183686,
195059,
214264,
247897,
247921,
254739,
259583,
261694,
263703,
265011,
278318,
278328,
280218,
280219,
285964,
434666,
434717,
434727,
436128,
436129,
455634,
462416,
1215878,
1216066,
1216067,
1216068,
1216069,
1216070,
},
["潮湿裂口"] = {
105994,
105997,
106000,
},
["看见猢狲"] = {
105998,
},
["Cosmetic - Splash"] = {
106003,
107021,
},
["衰退"] = {
107550,
279609,
},
["Forcecast Player to Summon Self"] = {
106006,
},
["Summon Flag"] = {
106007,
},
["莫奥斯塔兹的视野"] = {
106015,
},
["Mann's Man: Rescue Hao"] = {
106017,
},
["投掷卷轴冲击"] = {
106018,
},
["割下玉首蜥蜴肉"] = {
106020,
},
["Blackout into Ship Cinematic"] = {
106037,
},
["影踪派鞠躬"] = {
106045,
106171,
106274,
119320,
},
["炸药光环"] = {
106052,
},
["腐化之水"] = {
106055,
179538,
259320,
259751,
276166,
298760,
299271,
464633,
},
["Summon Fish"] = {
106057,
130498,
},
["Ping Splash"] = {
106059,
},
["Player Summon Fish"] = {
106060,
},
["潜入拉文霍德"] = {
106067,
136227,
},
["召唤安度因"] = {
106176,
113714,
242028,
242160,
431921,
439072,
},
["艾泽拉斯最后的守护者"] = {
106080,
106182,
106218,
106224,
106226,
106227,
110327,
129873,
},
["安抚灵魂"] = {
106084,
341726,
350067,
},
["Play Movie - Deathwing 2"] = {
106085,
},
["Ping Splash 02"] = {
106086,
},
["Play Movie - Deathwing 1"] = {
106087,
},
["召唤先祖"] = {
106088,
292404,
},
["Play Movie - Deathwing 4"] = {
106090,
},
["营救矿工"] = {
106095,
155270,
},
["Despawn Fish"] = {
106099,
},
["净化鳕鱼"] = {
106102,
},
["Summon Ling"] = {
106107,
},
["Ling Completion Phase"] = {
106152,
106154,
135646,
},
["Forcecast Rescue Injured Sailor"] = {
106155,
},
["Blackout into Ship Cinematic Timer Aura"] = {
106157,
},
["Jade Mine Shale Spider Ping Miners"] = {
106158,
},
["Jade Mine Shale Spider Periodic"] = {
106159,
},
["Clear Phase Aura"] = {
106164,
},
["Launch A Prince's Decision"] = {
106172,
},
["Summon Ren Whitepaw"] = {
106177,
},
["Summon Lina Whitepaw"] = {
106178,
},
["召唤琥珀"] = {
106180,
452843,
452844,
},
["空闲"] = {
106187,
283153,
},
["纳兹戈林就在附近"] = {
106188,
},
["Shokia Kill Credit"] = {
106189,
},
["Gorrok Kill Credit"] = {
106190,
},
["Kiryn Kill Credit"] = {
106191,
},
["Panda Archer Missle"] = {
106197,
106202,
},
["戒备森严"] = {
106198,
182672,
201875,
213980,
216786,
246233,
254769,
386603,
},
["血之腐蚀：死亡"] = {
106199,
},
["血之腐蚀：大地"] = {
106200,
},
["Nazgrim's Axe Swing"] = {
106203,
},
["Kah Kah Kill Credit"] = {
106204,
},
["Summon Cart Driver"] = {
106205,
},
["Forcecast Summon Cart Driver"] = {
106206,
},
["Nazgrim's Axe Chop"] = {
106209,
},
["Cancel Cart Driver See Invis"] = {
106210,
},
["A Close Call"] = {
106212,
109168,
109380,
},
["奈萨里奥的血液"] = {
106213,
},
["Shado-pan Gauntlet Cleanup"] = {
106214,
},
["制造琥珀蝇翅膀"] = {
106219,
},
["Teleport Back Timing Aura"] = {
106220,
109170,
109383,
},
["Skat Shooting Intro"] = {
106221,
},
["放弃纳兹戈林"] = {
106223,
},
["Spawn Ambusher"] = {
106229,
},
["Spawn Ambusher Aura"] = {
106230,
},
["召唤腐蚀血滴"] = {
106233,
106762,
121517,
123983,
},
["侵蚀之雨"] = {
106236,
},
["Summon Ravenholdt Stalker"] = {
106237,
},
["召唤尾巴"] = {
106239,
106240,
},
["Alliance Camp Burning Credit"] = {
106245,
},
["Cosmetic - Burning Tent"] = {
106246,
},
["给予纳兹戈林的烈酒"] = {
106256,
},
["Jade Cart Visual"] = {
106257,
},
["扔刷成橙色的芜菁"] = {
106266,
},
["Turnip Transform"] = {
106271,
},
["Max Far Clip Plane"] = {
106272,
},
["爪印"] = {
106273,
},
["Trigger Master Li Fei, Fight Completion"] = {
106275,
},
["丽丽的休假日：召唤丽丽"] = {
132102,
},
["Remove Quest Invis Detection 3"] = {
106279,
},
["Summon Fire Central Temple Turn-in Controller"] = {
106282,
},
["收集泥水"] = {
106284,
106294,
106309,
},
["Summon Outhouse Hozu"] = {
106285,
},
["RC Ride Outhouse 01"] = {
106288,
},
["Ping Hozu 01"] = {
106289,
},
["自疑"] = {
106290,
},
["Ping Hozu 02"] = {
106291,
},
["泥水溢出"] = {
106292,
},
["Ping Hozu 03"] = {
106295,
},
["Ping Hozu 04"] = {
106296,
},
["Tried to Fly"] = {
106297,
},
["Teleport Back Timing Aura - Fly"] = {
106298,
109171,
109384,
},
["死亡之翼谈话"] = {
106300,
},
["Cosmetic - Applaud"] = {
106301,
},
["死亡之翼咆哮"] = {
106302,
},
["Ping Hozu KILL"] = {
106303,
},
["Ping Hozu 05"] = {
106305,
},
["扔粪便"] = {
106306,
},
["Jade Mines Arrival Event: Summon Controller / Trigger Cooldown"] = {
106308,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 1"] = {
106311,
},
["Summon Earth Central Temple Turn-in Controller"] = {
106313,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 2"] = {
106316,
},
["Jade Mines Arrival Event: Summon Fleeing Miner 3"] = {
106317,
},
["Jade Mines Arrival Event: Summon Dust Bunny"] = {
106320,
},
["Summon Player Vehicle"] = {
106321,
188041,
},
["Player Enter Vehicle"] = {
106322,
},
["投掷沼气弹"] = {
106323,
},
["Great Minds Drink Alike: Summon Chen"] = {
106324,
},
["Great Minds Drink Alike: Summon Li Li"] = {
106325,
},
["狂风掼"] = {
106330,
106332,
106345,
106352,
},
["Great Minds Drink Alike: Summon Mudmug"] = {
106336,
},
["Jade Mines Arrival Event: Cooldown"] = {
106341,
},
["Jade Mines Arrival Event: Camera Shake"] = {
106346,
},
["Force Cast - Jade Mines Arrival Event"] = {
106347,
},
["Clawblade Visual Aura"] = {
106353,
},
["Aiyu Visual Aura"] = {
106354,
},
["地栗的战甲"] = {
106356,
},
["不稳定的畸变体"] = {
106381,
106390,
},
["新生变异"] = {
106373,
},
["暮光变异"] = {
106374,
109176,
},
["重碾"] = {
106382,
106384,
106385,
122082,
122774,
123848,
124068,
128555,
150660,
151446,
151447,
151963,
152417,
152486,
152489,
165783,
165956,
165957,
166839,
175012,
187819,
188081,
},
["Summon Hozu with Fish 1"] = {
106386,
},
["钓鱼事件"] = {
106387,
111541,
116562,
124755,
344098,
},
["Summon Hozu with Fish (forcecast)"] = {
106392,
},
["致命变异"] = {
106395,
},
["暮光杀戮"] = {
107586,
107588,
107927,
},
["Summon Hozu with Fish 2"] = {
106405,
},
["Summon Hozu with Fish 3"] = {
106406,
},
["Summon Hozu with Fish 2 (forcecast)"] = {
106407,
},
["Summon Hozu with Fish 3 (forcecast)"] = {
106408,
},
["与安度因交谈"] = {
106410,
},
["Summon Rivett EVENT"] = {
106411,
},
["Trigger Conversing with Anduin"] = {
106412,
},
["火之球"] = {
106532,
106533,
106534,
106535,
106721,
113760,
164764,
164766,
},
["Methane Bomb Triggered Effect"] = {
106416,
},
["缚灵术"] = {
106418,
214914,
},
["劈挂掌"] = {
106422,
},
["震荡施放"] = {
106423,
},
["Ready Methane Bomb 03"] = {
106424,
},
["Ready Methane Bomb 01"] = {
106426,
},
["百裂拳"] = {
106428,
270190,
270191,
},
["飓风腿"] = {
106433,
106434,
182675,
182677,
196082,
196085,
196086,
196087,
261683,
},
["飞天脚"] = {
106439,
110279,
110283,
110646,
110647,
114487,
118411,
124002,
196052,
197372,
},
["迅捷的施法者"] = {
106442,
},
["迅捷的潜行者"] = {
106443,
},
["Ready Methane Bomb 02"] = {
106445,
},
["招架姿态"] = {
106447,
106454,
},
["Parry Effect"] = {
106455,
},
["Spirit Grasp Summon"] = {
106458,
},
["Spirit Grasp Mimic"] = {
106459,
},
["Spirit Grasp Mimic Effect"] = {
106460,
},
["召唤腐化之水"] = {
106462,
106526,
},
["进入梦境"] = {
206813,
1252560,
1252570,
1252572,
1252580,
1252584,
1252585,
1252588,
1252608,
1252679,
1270967,
},
["Trigger Cental Statue Fire Change"] = {
106465,
},
["风裘猫prompt"] = {
106468,
},
["Summon Jinyu Tactician"] = {
106478,
106529,
106541,
106542,
106543,
},
["Summon Jinyu Aura 01"] = {
106479,
},
["Spirit Grasp Tractor Beam"] = {
106480,
},
["Skat Shoot FAIL"] = {
106481,
},
["Skat Shot"] = {
106483,
},
["Legacy: Summon Chen"] = {
106484,
},
["Legacy: Summon Li Li"] = {
106485,
},
["Legacy: Summon Mudmug"] = {
106486,
},
["Legacy: Summon Clone"] = {
106487,
},
["擒拿高手"] = {
106488,
106499,
},
["擒拿手"] = {
106489,
106500,
123439,
123440,
},
["Legacy: Summon Controller"] = {
106491,
},
["Cosmetic - Throw Knife"] = {
106492,
},
["Summon Jinyu Aura 02"] = {
106495,
},
["Summon Jinyu Aura 03"] = {
106496,
},
["Trigger Cental Brazier Fire Change"] = {
106497,
},
["黑暗幽影"] = {
1253325,
},
["Cosmetic - Combat Attack 1H (Blocked)"] = {
106501,
},
["Cosmetic - Combat Attack Offhand (Blocked)"] = {
106502,
},
["Cosmetic - Combat Special (w Impact)"] = {
106504,
},
["Cosmetic - Combat Attack Offhand (w Impact)"] = {
106505,
},
["Cosmetic - Sit Zzz Breakable"] = {
106507,
},
["朝左"] = {
106509,
},
["朝中间偏左"] = {
106510,
},
["朝中间偏右"] = {
106511,
},
["朝右"] = {
106512,
},
["朝向触发"] = {
106513,
},
["灵魂之握"] = {
106514,
106539,
159201,
1290609,
1293213,
1295091,
},
["Summon Jinyu Aura 00a"] = {
106515,
},
["Summon Jinyu Aura 00b"] = {
106516,
},
["Summon Jinyu Aura 00c"] = {
106517,
},
["腐化的泉水"] = {
106518,
},
["腐蚀之泉"] = {
106519,
299463,
},
["Summon Shokia EVENT"] = {
106520,
},
["Counter Attack"] = {
106522,
},
["大灾变"] = {
157745,
},
["Player Summon Jinyu - SHOKIA TARGET"] = {
106528,
},
["重回肉体"] = {
106530,
},
["Ping Current Target"] = {
106531,
209670,
221755,
243891,
},
["Ping Shokia"] = {
106536,
},
["Shokia Initial Targets"] = {
106540,
},
["鼓胀"] = {
106546,
106549,
},
["Broken Dreams: Teleport In"] = {
106552,
},
["Broken Dreams: Summon Master"] = {
106553,
},
["Broken Dreams: Summon Chen Vehicle"] = {
106554,
},
["陈家轶事"] = {
106555,
},
["Failure Timer Aura"] = {
106558,
},
["酒气冲天"] = {
114379,
114380,
114381,
},
["绳钩"] = {
162169,
162173,
162330,
238603,
},
["Bigger Fish to Fry: Guardian Aura"] = {
106565,
},
["召唤绳钩"] = {
106566,
},
["I am a Grappling Hook"] = {
106567,
},
["An Windfur Finale (Summon)"] = {
106570,
},
["Forcecast Summon An Windfur"] = {
106572,
},
["Bigger Fish to Fry: Summon Warrior"] = {
106573,
},
["Bigger Fish to Fry: Summon Healer"] = {
106574,
},
["Bigger Fish to Fry: Summon Caster"] = {
106575,
},
["Bigger Fish to Fry: Summon Melee"] = {
106576,
},
["Update Area Triggers"] = {
106584,
133355,
},
["Wall Off PH"] = {
106586,
},
["暴露弱点"] = {
152982,
341196,
},
["捕猎时间"] = {
106590,
106592,
106601,
106933,
106934,
},
["Li Li's Day Off: Summon Chen"] = {
106599,
},
["Spirit Grasp Valid Target Aura"] = {
106602,
},
["Summon Balloon Arrival Controller"] = {
106603,
},
["Forcecast Summon Balloon Arrival Controller"] = {
106604,
},
["Broken Dreams: Summon Gao"] = {
106605,
},
["Brew Barrel Ride"] = {
106614,
},
["魂体合一"] = {
106615,
},
["Beer Color (Cosmetic, Test)"] = {
106616,
},
["Broken Dreams: Summon Beer Elemental"] = {
106618,
},
["Beer Beam (Cosmetic, Test)"] = {
106619,
},
["玉杖之护"] = {
106620,
},
["Planting Stave Credit"] = {
106625,
},
["Broken Dreams: Force Summon Beer Elemental"] = {
106627,
},
["Broken Dreams: Summon Wuk-Wuk"] = {
106628,
},
["Broken Dreams: Force Summon Wuk-Wuk"] = {
106629,
},
["Broken Dreams: Summon Beer-Crazed Verming"] = {
106630,
},
["Broken Dreams: Force Summon Beer-Crazed Verming"] = {
106631,
},
["灵魂碾压"] = {
1302028,
},
["流水塑形"] = {
106640,
},
["钢铁漩涡"] = {
106645,
106646,
106706,
162516,
174017,
174024,
174606,
174611,
320091,
320094,
320095,
324082,
450991,
451214,
},
["Rolling Barrel Cosmetic"] = {
106647,
233517,
},
["酒桶爆炸"] = {
106648,
106769,
106784,
107016,
107351,
114953,
115875,
120843,
122191,
123935,
123937,
233415,
233416,
},
["猢狲烟火"] = {
106650,
},
["发疯"] = {
106651,
115978,
125361,
125362,
125363,
},
["煞能残渣"] = {
395838,
},
["Hozu Party Hat 1"] = {
106655,
},
["传送之风"] = {
106663,
106666,
106668,
106669,
106670,
106671,
106672,
106673,
106674,
106675,
106676,
106677,
113025,
113167,
113168,
113169,
113170,
113171,
},
["Forcecast Fire Turn-in Statue/Brazier Change"] = {
106665,
},
["Trigger Cental Statue Earth Change"] = {
106667,
},
["Corrupt Water Cosmetic"] = {
106679,
},
["释放法杖"] = {
106680,
},
["法杖归还"] = {
106682,
239935,
},
["Trigger Spirit of Water BEFORE Temple"] = {
106683,
},
["Forcecast Water Spirit Turn-in Trigger"] = {
106684,
},
["Forcecast Earth Turn-in Statue Change"] = {
106686,
},
["Trigger Spirit of Water at Temple"] = {
106688,
},
["不屈之拳的行事之道"] = {
106695,
},
["不屈之拳"] = {
106696,
},
["打击效果"] = {
106697,
106983,
},
["坠落"] = {
106708,
110062,
110122,
150875,
287135,
287136,
324199,
346953,
350544,
357080,
400153,
400455,
412452,
1284473,
},
["未知"] = {
106727,
},
["影踪派传送"] = {
106738,
106743,
106749,
106750,
},
["波浪拍打"] = {
106739,
},
["影踪派镜像"] = {
106742,
106747,
106748,
},
["召唤愤怒灵魂之桶"] = {
106751,
},
["召唤愤怒的灵魂"] = {
106752,
},
["Pandriarch Alerage Defeated"] = {
106753,
},
["Taxi: Dawnblossom to Emperor's Omen"] = {
106758,
},
["General Trigger to Shen-zin Su"] = {
106759,
},
["投掷棘杖"] = {
106763,
},
["莲花篮"] = {
106764,
130956,
},
["召唤源质恐魔"] = {
106765,
},
["源质恐魔"] = {
106766,
},
["Brew Barrel Periodic Trigger"] = {
106768,
115868,
115907,
233418,
},
["摆脱煞魔"] = {
106770,
},
["净化水流"] = {
106771,
117250,
117268,
303125,
},
["Brew Barrel Cosmetic"] = {
106772,
},
["荣誉之战"] = {
106773,
106774,
},
["召唤刺击触须"] = {
106775,
},
["刺击触须"] = {
106776,
106777,
},
["Carpe Diem: Summon Warrior"] = {
106779,
},
["Carpe Diem: Summon Healer"] = {
106780,
},
["Carpe Diem: Summon Caster"] = {
106781,
},
["Carpe Diem: Summon Melee"] = {
106782,
},
["Carpe Diem: Guardian Aura"] = {
106783,
},
["Fair Far Clip"] = {
106786,
},
["微光宝藏"] = {
106788,
393065,
},
["碎屑"] = {
106789,
106791,
106794,
106818,
},
["Hoptallus Intro Sound"] = {
106790,
},
["Unyielding Fists 01: Summon Vehicle"] = {
106796,
},
["青玉精华"] = {
106797,
},
["Quest Invis 2"] = {
106809,
},
["徒弟玉菲"] = {
106810,
},
["[DND] Dragonfly Visual"] = {
106813,
},
["Syra Alerage"] = {
106816,
},
["墨水大师魏"] = {
106817,
},
["Bubble Shield Aura Canceller"] = {
106819,
128709,
},
["驱雾"] = {
106824,
106837,
106838,
},
["烟雾之刃"] = {
106826,
106827,
},
["青龙猛袭"] = {
398282,
},
["激活结界"] = {
106842,
106849,
106850,
},
["投掷酒桶"] = {
106847,
106848,
131851,
140391,
140392,
146213,
146214,
203574,
279954,
333354,
333356,
},
["幻灭酒雾"] = {
114930,
},
["幻灭迷醉"] = {
106857,
173039,
},
["活力发酵"] = {
114451,
},
["Serpent Dance Trigger"] = {
106878,
},
["Dragon Setup, Shrink"] = {
106881,
110969,
},
["Jade Serpent Dance Trigger"] = {
106882,
},
["Dragon Setup, Stun"] = {
106884,
},
["收集鸥蛋"] = {
106890,
},
["收集仙鹤蛋"] = {
106892,
},
["感知敌人"] = {
106894,
},
["召唤青龙"] = {
106895,
142685,
},
["Jade Soul"] = {
106909,
},
["Unyielding Fists: Summon Bamboo Stack"] = {
106911,
},
["Unyielding Fists: Summon Wood Stack"] = {
106912,
},
["Unyielding Fists: Summon Stone Stack"] = {
106913,
},
["剧毒毒液"] = {
106918,
223062,
},
["Jade Serpent Health"] = {
106924,
},
["震击光环"] = {
106926,
},
["灭杀"] = {
196412,
196414,
},
["怀疑臆象"] = {
106935,
117731,
},
["Serpent Wave Visual"] = {
106939,
},
["刚硬河心石"] = {
106947,
},
["风暴河心石"] = {
106948,
},
["火花河心石"] = {
106949,
},
["致密河心石"] = {
106950,
},
["迷雾荒玉"] = {
106953,
},
["穿刺荒玉"] = {
106954,
},
["闪电荒玉"] = {
106955,
},
["导师的荒玉"] = {
106956,
},
["光辉之荒玉"] = {
106957,
},
["禅悟之荒玉"] = {
106958,
},
["Serpent Wave Periodic"] = {
106959,
},
["平衡荒玉"] = {
106960,
},
["鲜亮荒玉"] = {
106961,
},
["混沌荒玉"] = {
106962,
},
["Update Phase, Only in Central Chamber"] = {
106963,
},
["Trigger Denalan, Moss-Twined Heart Turn-in"] = {
106967,
},
["Trigger Denalan, Glowing Fruit Turn-in"] = {
106968,
},
["Trigger Denalan, Shimmering Frond Turn-in"] = {
106969,
},
["Trigger Denalan, Denalans Earth Turn-in"] = {
106970,
},
["Unyielding Fists: Break Bamboo Stack"] = {
106971,
},
["Unyielding Fists: Break Wood Stack"] = {
106977,
},
["Unyielding Fists: Break Stone Stack"] = {
106978,
},
["Unyielding Fists 02: Summon Vehicle"] = {
106980,
},
["Unyielding Fists 03: Summon Vehicle"] = {
106981,
},
["Serpent Wave Summon Controller"] = {
106982,
},
["Unyielding Fists 01: Summon Master"] = {
106985,
},
["Unyielding Fists 02: Summon Master"] = {
106986,
},
["Unyielding Fists 03: Summon Master"] = {
106987,
},
["Quest Launch: This is Zit"] = {
106990,
},
["变身源质流星"] = {
106991,
110663,
},
["Jade Serpent Wave Search"] = {
106994,
},
["Jade Serpent Wave Summon Controller"] = {
106995,
},
["Fort Grookin War Prep"] = {
106997,
},
["Summon Chest"] = {
106999,
},
["Jade Serpent Wave Visual"] = {
107002,
},
["See Red Bang: This is Zit"] = {
107005,
},
["Red Bang: This is Zit"] = {
107006,
},
["Kill Credit: The Scryer's Dilemma"] = {
107007,
},
["Cancel Aura - See Red Bang: This is Zit"] = {
107008,
},
["门卫"] = {
107019,
114809,
114810,
},
["Cosmetic - Throw Goblin Fisher"] = {
107020,
},
["Cosmetic - Exploded Fish"] = {
107023,
},
["Cosmetic - Dynamite Aura"] = {
107025,
},
["穿刺守护巨龙"] = {
107026,
107029,
},
["泼洒"] = {
107030,
160802,
},
["阿西约的视界：Summon Ashyo Actor (Escort)"] = {
107031,
},
["煞能腐蚀"] = {
107034,
107052,
110253,
111237,
111785,
115086,
116318,
117052,
120000,
123947,
124055,
124337,
124429,
125270,
126348,
126618,
127731,
128220,
128240,
128906,
131530,
142872,
142885,
142889,
142891,
142892,
142893,
143708,
143869,
143870,
144941,
144942,
146042,
146049,
397887,
},
["青玉冲击"] = {
126822,
},
["Combat Critical"] = {
107043,
},
["玉火"] = {
107045,
},
["Jade Serpent Wave Periodic"] = {
107054,
},
["教会召唤鞭尾幼龙"] = {
107066,
},
["攀墙"] = {
107068,
107069,
107070,
109910,
},
["美食家"] = {
107072,
444970,
},
["食神"] = {
107073,
},
["平常心"] = {
107074,
118526,
128814,
195243,
197073,
338577,
338579,
397768,
},
["弹力轻功"] = {
107076,
},
["恶毒流质"] = {
107077,
107078,
107088,
107091,
107092,
107122,
},
["震山掌"] = {
107079,
},
["任务清除"] = {
107081,
},
["憎恨"] = {
107084,
107085,
134554,
134555,
314488,
382419,
},
["教会召唤猎豹幼崽"] = {
107086,
},
["憎恨之雾"] = {
107087,
},
["教会召唤联盟气球"] = {
107089,
},
["教会召唤部落气球"] = {
107090,
},
["Jade Fire Missile"] = {
107098,
},
["Jade Fire Periodic"] = {
107108,
},
["密封甲壳"] = {
107118,
},
["杀掉所有螳螂妖飞行者！"] = {
107124,
},
["Faction Override"] = {
107132,
115621,
128361,
160505,
211021,
223228,
337140,
387019,
},
["Sha Amalgamation First Transformation"] = {
107134,
},
["Light Wall Active"] = {
107141,
107145,
},
["Send Event to Lorna"] = {
107142,
},
["Lorna Ping for Players"] = {
107143,
},
["螳螂妖爆炸物"] = {
107144,
},
["破碎的甲壳"] = {
107146,
111742,
},
["Lorna Assassin"] = {
107147,
},
["螳螂军火爆炸"] = {
107153,
107197,
113654,
113655,
},
["磁力帷幕过载"] = {
107174,
},
["Sha Fountain Visual"] = {
107184,
},
["螳螂军火"] = {
107188,
},
["Invisible Stacking Move Speed Increase"] = {
107199,
},
["Move Speed Increase"] = {
107201,
},
["Sha Fountain Shrink Cloud"] = {
107206,
},
["螳螂军火冲击"] = {
107216,
120551,
},
["憎恨阴霾"] = {
107217,
},
["Broken Rope Cosmetic (for bug)"] = {
107219,
},
["Rope Cosmetic"] = {
107221,
129157,
132777,
141148,
},
["召唤喷火螳螂妖"] = {
107266,
107267,
},
["Sha Fountain Summon Add Missile"] = {
107269,
},
["Sha Fountain Cleansed"] = {
107271,
},
["吞噬之风"] = {
107272,
107273,
107274,
},
["Engulfing Winds Periodic Trigger"] = {
107278,
},
["扫射"] = {
107284,
107290,
107342,
107343,
116298,
},
["清除静电充能"] = {
107292,
},
["香蕉栅栏"] = {
107297,
},
["巢穴心智"] = {
107314,
107324,
},
["召唤巢穴捍卫者"] = {
107345,
107346,
},
["Banana Bar Remove"] = {
107347,
},
["太阳"] = {
107349,
137075,
},
["立轴"] = {
107350,
},
["Sha Fountain Summon Add"] = {
107353,
},
["尖啸虫群"] = {
107354,
111611,
111643,
},
["渐燃之恨"] = {
127471,
},
["Jinyu Bomb Practice"] = {
107358,
},
["青玉能量"] = {
111452,
},
["Shoe on Head"] = {
107393,
},
["猢狲降落伞"] = {
107394,
},
["滚地翻"] = {
107427,
109131,
109132,
110652,
113512,
127725,
131656,
131956,
131957,
131961,
132015,
132815,
173400,
173485,
194427,
286427,
286428,
290029,
290035,
301122,
301142,
327007,
361458,
361459,
458584,
458585,
},
["旭日东升踢"] = {
107428,
125150,
127734,
130784,
138713,
164390,
165145,
172783,
178341,
185099,
190823,
203858,
242006,
262840,
282285,
282286,
283771,
288152,
458593,
458594,
},
["大地守护者"] = {
107455,
},
["Sha Amalgamation Second Transformation"] = {
107485,
},
["Sha Amalgamation Third Transformation"] = {
107486,
},
["时间传送"] = {
107493,
471454,
},
["Sha Amalgamation North Missile"] = {
107494,
},
["Cancel See Quest Invis 1"] = {
107498,
},
["Evacuation Orders: Summon Wei Blacksoil"] = {
107515,
},
["Evacuation Orders: Summon Yoon"] = {
107524,
132044,
},
["Evacuation Orders: Summon Ying"] = {
107525,
},
["Evacuation Orders: Summon Huizhong"] = {
107527,
},
["惩罚之焰"] = {
107532,
},
["莫卓克攻城飞弹"] = {
107541,
110307,
},
["Summon Nodd"] = {
107542,
},
["Evacuation Orders: Summon Zhang"] = {
107546,
},
["Mishka Credit"] = {
107548,
},
["Abandon: Against All Odds"] = {
107549,
},
["守卫龙眠神殿"] = {
107576,
110763,
},
["攻击龙眠神殿"] = {
107577,
110768,
},
["利刃冲锋"] = {
107594,
107595,
124277,
124278,
124283,
124288,
124290,
124291,
124307,
124312,
124317,
124327,
124330,
128239,
149561,
},
["平衡紫翠玉"] = {
107598,
},
["光辉之紫翠玉"] = {
107599,
},
["活跃紫翠玉"] = {
107600,
},
["坚强紫翠玉"] = {
107601,
},
["裂纹紫翠玉"] = {
107602,
},
["闪电紫翠玉"] = {
107604,
},
["迷雾紫翠玉"] = {
107605,
},
["轻盈紫翠玉"] = {
107606,
},
["穿刺紫翠玉"] = {
107607,
},
["强攻紫翠玉"] = {
107608,
},
["辐光紫翠玉"] = {
107609,
},
["华丽紫翠玉"] = {
107610,
},
["导师的紫翠玉"] = {
107611,
},
["破碎紫翠玉"] = {
107612,
},
["稳固紫翠玉"] = {
107613,
},
["混沌紫翠玉"] = {
107614,
},
["鲜亮紫翠玉"] = {
107615,
},
["禅悟之紫翠玉"] = {
107616,
},
["刚硬青金石"] = {
107617,
},
["Alex Good Dragon Soul Beam"] = {
107618,
},
["致密青金石"] = {
107619,
},
["火花青金石"] = {
107620,
},
["风暴青金石"] = {
107621,
},
["朴素潘达利亚榴石"] = {
107622,
},
["闪耀潘达利亚榴石"] = {
107623,
},
["精致潘达利亚榴石"] = {
107624,
},
["闪光潘达利亚榴石"] = {
107625,
},
["精准潘达利亚榴石"] = {
107626,
},
["精确劣生石"] = {
107627,
},
["防御者的劣生石"] = {
107628,
},
["蚀刻劣生石"] = {
107630,
},
["反光劣生石"] = {
107631,
},
["守护者的劣生石"] = {
107632,
},
["神秘劣生石"] = {
107633,
},
["纯净劣生石"] = {
107634,
},
["复仇劣生石"] = {
107635,
},
["狡诈劣生石"] = {
107636,
},
["统御劣生石"] = {
107637,
},
["永恒劣生石"] = {
107638,
},
["隐秘劣生石"] = {
107639,
},
["断裂日长石"] = {
107640,
},
["秘法日长石"] = {
107641,
},
["迅捷日长石"] = {
107642,
},
["圆润日长石"] = {
107643,
},
["诡秘日长石"] = {
107644,
},
["精锐虎纹石"] = {
107645,
},
["机敏虎纹石"] = {
107646,
},
["勇士的虎纹石"] = {
107647,
},
["诡诈虎纹石"] = {
107648,
},
["致命虎纹石"] = {
107649,
},
["轻巧虎纹石"] = {
107650,
},
["凶猛虎纹石"] = {
107651,
},
["优质虎纹石"] = {
107652,
},
["铭文虎纹石"] = {
107653,
},
["狂热虎纹石"] = {
107654,
},
["透明虎纹石"] = {
107655,
},
["抛光虎纹石"] = {
107656,
},
["高能虎纹石"] = {
107657,
},
["鲁莽虎纹石"] = {
107658,
},
["坚毅虎纹石"] = {
107659,
},
["灿烂虎纹石"] = {
107660,
},
["娴熟之虎纹石"] = {
107661,
},
["华彩虎纹石"] = {
107662,
},
["坚韧虎纹石"] = {
107663,
},
["Hozu Hanging Bunny: Ride Vehicle"] = {
107664,
},
["纤巧虎纹石"] = {
107665,
},
["邪恶虎纹石"] = {
107666,
},
["肆意虎纹石"] = {
107667,
},
["邪恶巨龙之魂射线"] = {
107668,
},
["阿西约的视界：Summon Yue Actor"] = {
107669,
},
["锁定狩猎玩家目标"] = {
107670,
},
["Hidden Master: Summon Lin"] = {
107673,
},
["睡眠表情"] = {
107674,
112925,
},
["Evil Dragon Soul Beam Explosion"] = {
107680,
},
["精确皇紫晶"] = {
107693,
},
["防御者的皇紫晶"] = {
107694,
},
["蚀刻皇紫晶"] = {
107695,
},
["反光皇紫晶"] = {
107696,
},
["守护者的皇紫晶"] = {
107697,
},
["神秘皇紫晶"] = {
107698,
},
["纯净皇紫晶"] = {
107699,
},
["复仇皇紫晶"] = {
107700,
},
["狡诈皇紫晶"] = {
107701,
},
["统御皇紫晶"] = {
107702,
},
["永恒皇紫晶"] = {
107703,
},
["隐秘皇紫晶"] = {
107704,
},
["朴素源红石"] = {
107705,
},
["闪耀源红石"] = {
107706,
},
["精致源红石"] = {
107707,
},
["闪光源红石"] = {
107708,
},
["精准源红石"] = {
107709,
},
["断裂日曜石"] = {
107710,
},
["秘法日曜石"] = {
107711,
},
["迅捷日曜石"] = {
107712,
},
["圆润日曜石"] = {
107713,
},
["诡秘日曜石"] = {
107714,
},
["精锐朱砂玛瑙"] = {
107715,
},
["机敏朱砂玛瑙"] = {
107716,
},
["勇士的朱砂玛瑙"] = {
107717,
},
["诡诈朱砂玛瑙"] = {
107718,
},
["致命朱砂玛瑙"] = {
107719,
},
["轻巧朱砂玛瑙"] = {
107720,
},
["凶猛朱砂玛瑙"] = {
107721,
},
["优质朱砂玛瑙"] = {
107722,
},
["铭文朱砂玛瑙"] = {
107723,
},
["狂热朱砂玛瑙"] = {
107724,
},
["透明朱砂玛瑙"] = {
107725,
},
["抛光朱砂玛瑙"] = {
107726,
},
["高能朱砂玛瑙"] = {
107727,
},
["鲁莽朱砂玛瑙"] = {
107728,
},
["坚毅朱砂玛瑙"] = {
107729,
},
["灿烂朱砂玛瑙"] = {
107730,
},
["娴熟之朱砂玛瑙"] = {
107731,
},
["华彩朱砂玛瑙"] = {
107732,
},
["坚韧朱砂玛瑙"] = {
107733,
},
["纤巧朱砂玛瑙"] = {
107734,
},
["邪恶朱砂玛瑙"] = {
107735,
},
["肆意朱砂玛瑙"] = {
107736,
},
["活跃荒玉"] = {
107737,
},
["坚强荒玉"] = {
107738,
},
["裂纹荒玉"] = {
107739,
},
["轻盈荒玉"] = {
107740,
},
["强攻荒玉"] = {
107742,
},
["辐光荒玉"] = {
107743,
},
["华丽荒玉"] = {
107744,
},
["破碎荒玉"] = {
107745,
},
["稳固荒玉"] = {
107746,
},
["偷来的酒"] = {
107747,
},
["纯净之水"] = {
107751,
107770,
107780,
118714,
217245,
},
["阿西约的视界：Summon Ashyo Actor (Vision)"] = {
107771,
},
["Earthen Ring Instakill"] = {
107773,
},
["Summon Ox, Cursed Pools -> Farmlands"] = {
107783,
111798,
},
["Summon Ox Cart, Cursed Pools -> Farmlands"] = {
107784,
},
["山洪"] = {
107796,
},
["引擎之火"] = {
107799,
},
["浸透"] = {
257854,
},
["放缓流沙"] = {
107804,
109842,
109844,
},
["召唤顽皮的青色小翔龙"] = {
107811,
},
["召唤上古之神的触须"] = {
107818,
109838,
109840,
},
["禁止通行！"] = {
107825,
},
["阿西约的视界：强制施放-召唤Yue Actor"] = {
107826,
},
["See Quest Invis 3 (Demon Creator)"] = {
107834,
},
["阿西约下跪"] = {
107838,
},
["See Ashyo Sitting"] = {
107839,
},
["Chat Emote Aura"] = {
107843,
},
["大地士兵能量吸取"] = {
107849,
},
["坏老头"] = {
107863,
},
["奥能毁灭"] = {
107867,
242386,
242394,
245265,
272927,
272929,
277280,
},
["守戒施法者"] = {
107877,
},
["无尽法力"] = {
107880,
245264,
},
["飘飘然"] = {
107881,
108159,
},
["焕然一新"] = {
107882,
176097,
335693,
358430,
457924,
},
["活力充沛"] = {
107883,
},
["Face Highest Threat Target"] = {
107897,
},
["恶魔守护"] = {
107900,
245268,
},
["暗影雕文"] = {
107906,
107907,
},
["召唤书虫"] = {
107909,
},
["碾碎"] = {
107913,
165964,
165965,
166172,
192373,
216348,
220626,
226287,
285671,
289858,
294645,
294928,
300895,
313132,
342396,
361941,
429021,
445879,
446131,
446136,
450100,
450101,
450104,
455975,
465374,
1213850,
1213852,
1213853,
1213854,
1215267,
1231671,
1241844,
1244367,
1249707,
1258260,
1258264,
1258474,
1266814,
1266957,
1266964,
1266985,
1267026,
1320888,
1320889,
},
["Launch Starting Quest, Monk"] = {
107915,
},
["Launch Starting Quest, Mage"] = {
107916,
},
["Launch Starting Quest, Hunter"] = {
107917,
},
["Launch Starting Quest, Priest"] = {
107919,
},
["Launch Starting Quest, Rogue"] = {
107920,
},
["Launch Starting Quest, Shaman"] = {
107921,
},
["Launch Starting Quest, Warrior"] = {
107922,
},
["谷物投掷"] = {
107931,
107933,
},
["后旋踢"] = {
107936,
188165,
331747,
331748,
331749,
},
["后旋踢击退"] = {
107937,
},
["甩尾"] = {
107938,
265908,
265909,
265910,
415062,
415066,
469090,
469093,
469167,
469168,
469173,
469174,
},
["胡萝卜吐息"] = {
112944,
112945,
},
["至高能量"] = {
113309,
},
["Li Li Conversation"] = {
107950,
},
["灵动"] = {
115997,
373810,
373814,
},
["Chen's Resolution: Summon Chen"] = {
107954,
},
["Chen's Resolution: Summon Li Li A"] = {
107955,
},
["The Golden Dream: Initialize"] = {
107957,
},
["The Golden Dream: Play Scene"] = {
107958,
},
["召唤破城者"] = {
107959,
},
["心灵延展"] = {
107962,
109811,
109813,
},
["The Golden Dream: Outro Transition"] = {
107964,
},
["超能闪避"] = {
107968,
109780,
109782,
},
["战斗意念"] = {
107970,
109793,
109795,
},
["巨龙之魂爆炸"] = {
107973,
},
["幽暗迷蒙"] = {
107974,
},
["提速"] = {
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
["发芽的岩洞大麦"] = {
107990,
130787,
},
["Limb Emerge Visual"] = {
107991,
},
["Summon Siege Breaker Visual"] = {
107996,
},
["气旋之喉"] = {
107997,
109752,
109754,
},
["不屈之盾"] = {
315090,
335774,
335775,
335776,
335777,
335778,
346693,
},
["Summon Siege Breaker Periodic"] = {
108009,
},
["重炮轰击"] = {
108010,
},
["Summon Cosmetic Siege Breaker Periodic"] = {
108012,
110160,
},
["Summon Cosmetic Siege Breaker"] = {
108013,
110161,
},
["East Temple Arrival: Teleport Player"] = {
108018,
},
["Cosmetic Detonate"] = {
108024,
108054,
108062,
},
["巨龙壁垒"] = {
108035,
238077,
},
["鱼叉炮"] = {
108038,
125243,
474540,
474548,
474550,
1213161,
1213286,
1213287,
1213311,
1213348,
},
["火炮弹幕"] = {
108040,
108041,
121577,
121605,
121607,
121608,
121609,
121610,
121611,
121613,
127529,
127530,
142058,
148159,
156128,
156129,
168129,
168511,
168515,
168537,
168552,
168820,
168822,
168927,
168929,
169079,
172593,
172594,
173470,
173477,
175118,
175119,
175144,
175145,
176126,
176127,
176128,
176129,
176131,
256369,
256371,
256372,
258850,
259301,
260283,
260341,
274421,
274488,
274490,
280676,
280677,
280678,
281926,
282363,
282377,
282378,
284820,
433047,
1312590,
1312593,
1312594,
},
["干扰怒吼"] = {
108044,
160838,
160845,
160847,
160848,
160850,
},
["缓落术B"] = {
108052,
},
["移除武器"] = {
108055,
108056,
108057,
108058,
108059,
108060,
108061,
},
["Chen's Resolution: Summon Li Li B"] = {
108070,
},
["Chen's Resolution: Summon Mudmug"] = {
108071,
},
["Boss Emote - Jade Serpent 01"] = {
108083,
},
["Boss Emote - Jade Serpent 02"] = {
108084,
},
["Boss Emote - Jade Serpent 03"] = {
108085,
},
["Boss Emote - Jade Serpent 04"] = {
108086,
},
["Boss Emote - Jade Serpent 05"] = {
108087,
},
["Boss Emote - Jade Serpent 06"] = {
108088,
},
["暮光传送门光线"] = {
108096,
},
["Summon Rope Climber"] = {
108097,
},
["Summon Rope Rappel"] = {
108098,
},
["Boss Emote - Jade Serpent 07"] = {
108100,
},
["Force Cast Rope Channel"] = {
108104,
},
["给鲜绿菠菜浇水"] = {
108106,
},
["Summon Jade Serpent"] = {
108107,
115974,
},
["为巨大的胡萝卜浇水"] = {
108108,
},
["为卷心菜浇水"] = {
108109,
},
["为甜菜浇水"] = {
108110,
},
["为巨大的甜瓜浇水"] = {
108111,
},
["为象鼻蒜浇水"] = {
108112,
},
["为红叶莴苣浇水"] = {
108114,
},
["洒水壶"] = {
108123,
159431,
282420,
282423,
291403,
291405,
347910,
1303847,
},
["巨人打击"] = {
108126,
153985,
164491,
167105,
169587,
191100,
208086,
220145,
316411,
331288,
356088,
357146,
357639,
358011,
392366,
412081,
412083,
412317,
412328,
},
["中立熊猫人语"] = {
108127,
},
["邪能喷涌"] = {
184740,
184835,
241339,
},
["联盟熊猫人语"] = {
108130,
},
["部落熊猫人语"] = {
108131,
},
["Fire Crash Cover"] = {
108149,
},
["Fire Crash Invis"] = {
108150,
},
["Fire Crash Kick"] = {
108152,
},
["Cancel Fire Crash Phase Shift"] = {
108153,
},
["Cosmetic - Stand, 40%"] = {
108155,
362578,
},
["肮脏拍击"] = {
108156,
},
["拔除杂草"] = {
108157,
415201,
1277321,
},
["Weed War: Summon Nasty Weed 1"] = {
108158,
},
["时光庇护"] = {
108160,
170962,
376691,
376693,
},
["大地庇护"] = {
108161,
},
["魔法庇护"] = {
108162,
},
["生命庇护"] = {
108163,
},
["梦境庇护"] = {
108164,
},
["暮光扫射"] = {
236442,
},
["自然治愈"] = {
189749,
260386,
260387,
270581,
},
["Cheer Up, Yi-Mo: Push"] = {
108175,
},
["Weed War: Summon Nasty Weed 2"] = {
108176,
},
["Weed War: Summon Nasty Weed 3"] = {
108177,
},
["Cheer Up, Yi-Mo: Roll Trigger"] = {
108178,
},
["Weed War: Summon Nasty Weed 4"] = {
108179,
},
["Weed War: Summon Ugly Weed 1"] = {
108184,
},
["Weed War: Summon Ugly Weed 2"] = {
108185,
},
["Weed War: Summon Ugly Weed 3"] = {
108186,
},
["Weed War: Summon Ugly Weed 4"] = {
108187,
},
["Weed War: Summon Tiny Weed 1"] = {
108188,
108205,
},
["Weed War: Summon Tiny Weed 2"] = {
108189,
},
["Weed War: Summon Tiny Weed 3"] = {
108191,
},
["Weed War: Summon Tiny Weed 4"] = {
108192,
},
["踏上杂草"] = {
108197,
},
["血魔之握"] = {
114869,
146599,
},
["邪恶之地"] = {
201066,
201076,
},
["Teleport Visual - Active"] = {
108203,
},
["缠舌之握"] = {
108206,
},
["Anim Replacement - Walk to Whirlwind"] = {
108207,
},
["诡诈"] = {
108208,
115192,
309003,
},
["暗影集中"] = {
108209,
112942,
187665,
},
["神经打击"] = {
108210,
112947,
},
["吸血药膏"] = {
108211,
280716,
283647,
},
["邪恶计谋"] = {
108216,
},
["除草大战"] = {
108219,
114494,
},
["Teleport Visual - Disabled"] = {
108227,
},
["除草毒气弹"] = {
108229,
108237,
},
["Summon Facing Check"] = {
108231,
},
["煞能天空"] = {
108232,
124350,
124355,
135689,
},
["和悲伤的熊猫说话"] = {
108234,
},
["Ride Demon Creator - Seat 2"] = {
108236,
},
["甘霖"] = {
408762,
},
["巨龙之魂充能"] = {
108242,
108243,
108471,
108472,
108473,
108833,
108836,
108837,
108838,
},
["Weed War: Summon Gas Bomb"] = {
108244,
},
["挖洞"] = {
108246,
144031,
144033,
},
["拆客户端是一件令人高兴的事儿"] = {
108267,
},
["Summon Sha Haunt"] = {
108277,
},
["治疗之潮图腾"] = {
127945,
143474,
145558,
146722,
146753,
270497,
},
["元素回响"] = {
108283,
333919,
462864,
},
["图腾传承"] = {
108284,
},
["收回图腾"] = {
383256,
},
["杀手本能"] = {
108299,
272369,
273887,
372555,
372556,
454625,
1310253,
},
["Phase Normal + Dungeon Encounter 2"] = {
108338,
},
["灵魂榨取"] = {
108370,
228974,
1311653,
},
["Mina Mudclaw Guardian Aura"] = {
108399,
},
["Seeing Orange: Summon Mina"] = {
108404,
},
["熔岩爆裂触发"] = {
108437,
},
["投掷胡萝卜"] = {
108444,
286684,
409408,
},
["生丝"] = {
108448,
},
["Throw Carrot Hard"] = {
108458,
},
["Crushing Leap Visual"] = {
108481,
},
["Wyrmrest Aggro"] = {
108488,
},
["正在充能"] = {
108490,
108491,
108492,
108493,
108494,
361570,
},
["Bronze Yell 1"] = {
108496,
},
["侍从魔典"] = {
108501,
216187,
},
["粘丝喷射"] = {
108504,
},
["Bronze Yell 2"] = {
108513,
},
["Bronze Yell 3"] = {
108514,
},
["Bronze Yell 4"] = {
108515,
},
["Jump to Dest"] = {
108516,
},
["Jump to Dest Forcecast"] = {
108517,
},
["充能的巨龙之魂"] = {
108530,
108531,
},
["Wyrmrest Defense Nuke"] = {
108536,
},
["喂食蚕宝宝"] = {
108554,
},
["Mudmug Head"] = {
108564,
},
["失窃的焰火大炮"] = {
108565,
127932,
},
["Sad Panda Town Weather - Light"] = {
108577,
},
["骑乘幼龙"] = {
108582,
149852,
149885,
210463,
},
["Force Summoner to Ride Vehicle"] = {
108583,
183066,
183432,
184069,
213505,
240481,
258827,
302158,
},
["Cross Rocks to Pool of Reflection Credit"] = {
108590,
},
["腐蚀寄生虫"] = {
108597,
},
["Cosmetic - Fly"] = {
108599,
114243,
},
["Sad Panda Roll Effect"] = {
108607,
},
["Cosmetic - Shadowstep Visual"] = {
108611,
108614,
197976,
},
["Ysera Good Dragon Soul Beam"] = {
108615,
},
["Sori Good Dragon Soul Beam"] = {
108616,
},
["Ox Cart Rope Left"] = {
108627,
108877,
111809,
115269,
120795,
},
["载体收缩"] = {
108628,
108641,
},
["Cosmetic - Purple Moonbeam"] = {
108642,
},
["Ox Cart Rope Right"] = {
108691,
108878,
111810,
115270,
120801,
},
["牛车干草包"] = {
108692,
},
["Balance Pole Visual, Short"] = {
108696,
},
["Balance Pole Exit Me Aura"] = {
108697,
},
["Balance Pole Ejection"] = {
108698,
},
["制作荧光莲花"] = {
108700,
},
["邪恶巨龙之魂射线（死亡之翼）"] = {
108759,
},
["低空开伞"] = {
108764,
108774,
},
["Time-Twisted Cosmetic Effect"] = {
108780,
},
["Summon Stack of Reeds"] = {
108786,
},
["抛掷木桶"] = {
108793,
108810,
109567,
},
["Jojo Headbash, Stack of Reeds Impact"] = {
108798,
},
["砸破木桶"] = {
108800,
108803,
108816,
108817,
284268,
},
["粘丝护盾"] = {
108801,
},
["Dummy Nuke Unit String ID"] = {
108802,
},
["Summon Jojo Ironbrow"] = {
108808,
108830,
108845,
108857,
},
["邪恶巨龙之魂射线（古神）"] = {
108809,
},
["Summon Vile Silkspawn"] = {
108815,
},
["潘达利亚之泪"] = {
108818,
},
["被木桶困住"] = {
108825,
},
["邪恶巨龙之魂射线爆炸（古神）"] = {
108826,
},
["Summon Stack of Planks"] = {
108827,
},
["Jojo Headbash, Stack of Planks Impact"] = {
108831,
},
["Tyrygosa Image Effect"] = {
108841,
},
["Jojo Headbash, Stack of Blocks Impact"] = {
108846,
},
["Summon Stack of Blocks"] = {
108847,
},
["沉睡 （猢狲）"] = {
108848,
},
["Taxi - Stair of Destiny to Thrallmar"] = {
108849,
},
["死亡之翼猛击"] = {
108850,
},
["Summon Tiger Stand"] = {
108858,
},
["Summon Mantra"] = {
108865,
},
["Tyrygosa Intro"] = {
108867,
},
["卓尔不群"] = {
108868,
},
["雾之池"] = {
108870,
},
["召唤陈·风暴烈酒"] = {
108871,
109483,
109507,
122969,
122974,
123010,
123066,
203737,
},
["Summon Li Li"] = {
108872,
109484,
109508,
110414,
},
["Summon Mudmug"] = {
108873,
109485,
109509,
110431,
111635,
111707,
111708,
111710,
111711,
115466,
},
["Ox Cart Invisibility"] = {
108887,
},
["Cancel Ox Cart Invisibility"] = {
108888,
},
["召唤聪明的阿西约"] = {
108889,
},
["Summon Kang Bramblestaff"] = {
108890,
110110,
110111,
111678,
111681,
},
["Summon Ken-Ken"] = {
108891,
},
["Summon Lin Tenderpaw"] = {
108892,
},
["Pandaren Faction Choice"] = {
108897,
},
["Heal Shen-zin Su Credit"] = {
108898,
},
["尚喜师父的法杖"] = {
108900,
126160,
126161,
},
["最后的丧钟"] = {
108905,
108913,
},
["Generic Guardian Aura"] = {
108907,
132021,
},
["耳聋"] = {
108918,
},
["进入死斗大赛"] = {
108919,
113212,
113213,
113216,
113219,
113224,
113227,
113228,
},
["退出死斗大赛"] = {
108923,
113246,
213414,
},
["Summon Image of Tyrygosa"] = {
108924,
},
["Teleporter Trigger"] = {
108925,
},
["Blackout into Healed Phase"] = {
108926,
},
["Blackout into Healed Phase Timer Aura"] = {
108927,
},
["Teleport Arcurion Dead"] = {
108928,
},
["Teleport Asira Dead"] = {
108929,
},
["传送至本尼迪塔斯"] = {
108930,
},
["Summon Ox, Skyfire Crash > Temple"] = {
108932,
},
["Summon Ox Cart, Skyfire Crash > Temple"] = {
108933,
},
["触电反噬"] = {
108934,
},
["鹰击长空"] = {
108935,
108955,
108971,
137466,
137537,
263818,
},
["飞影脚"] = {
108936,
108943,
108944,
},
["小象洗澡"] = {
108937,
108938,
},
["Darkmoon Deathmatch"] = {
108941,
},
["幻隐"] = {
108942,
335984,
},
["天使壁垒"] = {
108945,
},
["暴怒踢"] = {
108957,
},
["无影脚"] = {
108958,
},
["目眩"] = {
108959,
123540,
123930,
125350,
},
["贯日击"] = {
108967,
109079,
119007,
120799,
127727,
128630,
130257,
145746,
148196,
},
["破门而入"] = {
108969,
},
["Summon Cosmetic Tentacle"] = {
108970,
},
["装备等级修改 （仅限PTR）"] = {
108972,
},
["操控时间"] = {
347402,
348490,
},
["Summon Spirit of Air"] = {
108985,
},
["Summon Fahrad"] = {
108987,
},
["Summon Mostrasz"] = {
108988,
},
["Summon Controller Bunny"] = {
108989,
208954,
261576,
},
["Summon Wrathion"] = {
108990,
109914,
},
["Summon Cutscene Vehicle"] = {
108991,
109916,
110990,
},
["Summon Player Stunt Double"] = {
108993,
109915,
110988,
},
["See Fahrad on Balcony"] = {
109004,
},
["重置无面者"] = {
109016,
},
["召唤克卓莫"] = {
109017,
},
["See Fahrad in Map Room"] = {
109018,
},
["粘丝弹幕"] = {
109019,
},
["See Wrathion in Map Room"] = {
109020,
},
["桑葚之雨"] = {
109058,
},
["Pandaren \"I am a girl\" Bow"] = {
109060,
},
["Summon Lightning"] = {
109062,
},
["Temporarily Hide Wrathion"] = {
109065,
},
["熊猫人幼龙"] = {
131411,
},
["凝固之血"] = {
109082,
109087,
109089,
109091,
109102,
463730,
},
["醉拳"] = {
109084,
115069,
124255,
322522,
},
["爆裂领主的毁灭瞄准镜"] = {
109085,
127115,
},
["刃钩"] = {
109088,
117457,
464817,
},
["Fan the Flames: Throw Wood"] = {
109090,
},
["镜面瞄准镜"] = {
109092,
127116,
},
["锁匠的火药桶"] = {
127124,
},
["Fan the Flames: Blow Air"] = {
109095,
},
["Guardian Killed - Phase Shift/Aura Update/Master Ping"] = {
109096,
},
["滑水推进器"] = {
109099,
131459,
},
["燃放所有烟花！"] = {
109104,
},
["Fan the Flames: Blow Air Big"] = {
109105,
},
["Fan the Flames: Credit"] = {
109107,
},
["Fan the Flames: Blow Air Bigger"] = {
109109,
},
["Zero Mana + Zero Regen + 90 Max"] = {
109121,
},
["Time-Twisted Huntress Anim Replacement Set"] = {
109127,
},
["G91地雷"] = {
127127,
},
["猢狲在背！"] = {
109134,
109136,
119451,
},
["携带炸药桶"] = {
109137,
},
["Drunk Keg Carry"] = {
109138,
109139,
},
["Huo Anim Replacement"] = {
109140,
},
["命运多舛"] = {
109142,
123254,
265258,
265259,
390972,
390978,
},
["Trigger Master Shang Xi Final Escort Say"] = {
109143,
},
["Force Trigger Master Shang Xi Final Escort Say"] = {
109144,
},
["提高警觉"] = {
109155,
},
["扎佐之眼"] = {
109156,
109374,
},
["潜入吉尔尼斯城"] = {
109157,
136229,
},
["See Zazzo in Gilneas"] = {
109158,
},
["试图起飞"] = {
109169,
109381,
},
["暗影抽取"] = {
109177,
},
["Despawn Fire Spirit"] = {
109178,
},
["Summon Blackhowl Stalker"] = {
109179,
},
["The Bell of a Thousand Whispers"] = {
109181,
},
["Ultraxion Achievement Aura"] = {
109188,
},
["Cancel Zazzo's Auras"] = {
109189,
109386,
},
["苟拉斯之眼"] = {
109190,
},
["苟拉斯之爪"] = {
109191,
},
["Ultraxion HP Nerf"] = {
109192,
},
["苟拉斯之鞭"] = {
109193,
},
["Ultraxion Achievement Failed"] = {
109194,
},
["Clear Blood"] = {
109195,
},
["触须投掷"] = {
109197,
109214,
109233,
109237,
109238,
109240,
109241,
109243,
109258,
},
["狂野抽击"] = {
109199,
162133,
221298,
226935,
271401,
271492,
317499,
},
["迅疾如风"] = {
109215,
118922,
126659,
441301,
},
["Teleport Back Timing Aura - Victory"] = {
109235,
109385,
},
["回到大炮！"] = {
109244,
},
["巨龙之魂的气息"] = {
109247,
},
["束缚射击"] = {
117405,
292451,
},
["守护巨龙之力"] = {
109251,
109252,
109253,
109254,
109255,
109256,
109257,
},
["铁鹰守护"] = {
210759,
},
["记录"] = {
109265,
109266,
109270,
109271,
109273,
109274,
109277,
109278,
109279,
109283,
109284,
109285,
109287,
109288,
109289,
109291,
109292,
109293,
433948,
465001,
468209,
474054,
1221221,
1262502,
},
["Cheer Up, Yi-Mo: Summon Yi-Mo Vehicle"] = {
109267,
},
["Summon Completion Event Bunny"] = {
109275,
109309,
109658,
109676,
},
["Cheer Up, Yi-Mo: Guardian Aura"] = {
109280,
},
["Ultraxion Aura Canceller"] = {
109281,
},
["冰冻之握"] = {
109295,
109305,
109307,
109317,
109318,
336445,
336469,
},
["变形：艾鲁尔米"] = {
109297,
},
["险境求生"] = {
109298,
115928,
128405,
190062,
190067,
190073,
205551,
205552,
205553,
228722,
229076,
298922,
},
["Sad Panda Roll Impact"] = {
109300,
},
["意气风发"] = {
109304,
128594,
282225,
282227,
284341,
284342,
},
["See Zazzo in Karazhan"] = {
109320,
},
["水流大炮"] = {
109322,
467568,
467570,
1217725,
1217727,
},
["暮光审判：开端"] = {
109323,
},
["Despawn Earth and Water"] = {
109324,
},
["成就追踪器"] = {
109326,
219163,
},
["煞之炎"] = {
109328,
130773,
},
["Absorb Blood Bar"] = {
109329,
},
["Cheer Up, Yi-Mo: Completion Ping"] = {
109330,
},
["Cheer Up, Yi-Mo: Completion Effect"] = {
109332,
},
["Summon Walking Stick"] = {
109335,
},
["Trigger Walking Stick Blossom"] = {
109336,
},
["Cheer Up, Yi-Mo: Completion Aura"] = {
109338,
},
["奥术之眼"] = {
109366,
372192,
},
["Summon Arcane Construct"] = {
109367,
220981,
223651,
},
["Summon Mage Backup"] = {
109370,
},
["Cheer Up, Yi-Mo: Intro Transition"] = {
109375,
},
["潜入卡拉赞废墟"] = {
109376,
136230,
},
["巨龙之魂移除"] = {
109377,
},
["随机物品装备"] = {
109388,
},
["Ultraxion Intro Cosmetic"] = {
109395,
},
["软泥喷吐"] = {
161317,
161319,
161321,
161322,
1291993,
},
["Ultraxion Intro Cosmetic Lightning"] = {
109397,
109399,
109402,
109403,
109404,
109407,
109408,
109412,
},
["传送门"] = {
109400,
109401,
183009,
183010,
185996,
190592,
190593,
190594,
190846,
190847,
190848,
190849,
191220,
191221,
191223,
191224,
195835,
200886,
213358,
216299,
220365,
227391,
229063,
229136,
232642,
232909,
233343,
233475,
244687,
244692,
244706,
245485,
245486,
245804,
246192,
246194,
250590,
253771,
253772,
253774,
255746,
257872,
303468,
306515,
312178,
323343,
326775,
326776,
326777,
326778,
329244,
329246,
329248,
333060,
334109,
334415,
334427,
335564,
341125,
342643,
362779,
369903,
389545,
416102,
416761,
1224043,
1227635,
1231036,
1233921,
1233934,
1233971,
1233975,
1235242,
1237150,
1239596,
1241418,
1245598,
1247033,
1259858,
1259884,
1266015,
1266194,
1266198,
1266202,
1268894,
1268909,
1268911,
1268927,
1284540,
1284545,
1290753,
1311052,
1311728,
1311749,
1311753,
1311770,
1311779,
1311789,
1319653,
1320019,
1320547,
1320621,
1321347,
1324000,
1324047,
1324129,
1324275,
},
["Out of Bounds"] = {
109432,
},
["Out of Bounds!"] = {
109433,
225001,
},
["Events Unfold"] = {
109438,
109439,
109451,
109452,
109453,
109498,
109499,
109500,
109501,
109502,
109503,
109660,
109661,
109662,
109663,
110946,
110952,
},
["甲板起火"] = {
109445,
109470,
},
["召唤战斗神龙"] = {
109469,
},
["哈格拉朝向"] = {
109474,
},
["满载的运酒车"] = {
109481,
109493,
109494,
},
["Summon Beer Cart"] = {
109486,
109510,
},
["抛掷酒桶"] = {
109488,
109489,
109490,
},
["骑乘运酒车"] = {
109495,
},
["雷霆掌"] = {
109497,
},
["疑之裂隙"] = {
109504,
},
["Summon Controller"] = {
109506,
111185,
111254,
122988,
123272,
135246,
154454,
162109,
163925,
164040,
},
["Summon Ook-Ook"] = {
109511,
},
["Knocking B: Phase Aura"] = {
109514,
},
["打开永恒之眼传送门"] = {
109527,
},
["风裘之佑"] = {
109536,
},
["金酿之佑"] = {
109537,
},
["棘杖之佑"] = {
109538,
},
["Loose Mana"] = {
109540,
},
["风暴之柱"] = {
109541,
109557,
},
["镶饰之刃"] = {
109542,
},
["Despawn Mammoth Orphan"] = {
109555,
},
["青玉之怒"] = {
109643,
},
["Jadefication - ReadyBow"] = {
109651,
},
["Lifebinder Res"] = {
109655,
},
["Despawn Master Shang Xi and Update Auras"] = {
109656,
},
["Return to the Temple[PH ICON]"] = {
109668,
},
["哈格拉的闪电之斧"] = {
109670,
},
["哈格拉的冰霜之斧"] = {
109671,
},
["蜘蛛突刺"] = {
109677,
},
["暮光肇生"] = {
109684,
109906,
},
["黑嚎之怒"] = {
109706,
},
["Cleaning House: Defeated Mudmug, Blackout"] = {
109757,
},
["Cleaning House: Defeated Li Li, Blackout"] = {
109758,
},
["Cleaning House: Defeated Chen, Blackout"] = {
109759,
},
["Cleaning House: Enter Dungeon, Blackout"] = {
109760,
},
["Cheer Up, Yi-Mo: Summon Attacker"] = {
109768,
},
["Trigger Bronze Taxi Event"] = {
109845,
},
["Zon'ozz Whisper: Aggro"] = {
109874,
},
["Zon'ozz Whisper: Intro"] = {
109875,
},
["Zon'ozz Whisper: Death"] = {
109876,
},
["Zon'ozz Whisper: Slay"] = {
109877,
},
["Zon'ozz Whisper: Phase"] = {
109878,
},
["Zon'ozz Whisper: Shadows"] = {
109879,
},
["Zon'ozz Whisper: Void"] = {
109880,
},
["强化拆卸"] = {
109882,
109883,
},
["奥能灌注武器"] = {
109887,
},
["奥能灌注护甲"] = {
109892,
109893,
},
["Yor'sahj Whisper: Intro"] = {
109894,
},
["Yor'sahj Whisper: Aggro"] = {
109895,
},
["Yor'sahj Whisper: Death"] = {
109896,
},
["Yor'sahj Whisper: Slay"] = {
109897,
},
["Yor'sahj Whisper: Minions"] = {
109898,
},
["Yor'sahj Whisper: Corruption"] = {
109899,
},
["Mostrasz Speaks While Flying"] = {
109902,
},
["暮光逃逸"] = {
109904,
},
["Reduced Threat Generation"] = {
109905,
},
["召唤法拉德"] = {
109913,
},
["拉希奥之怒"] = {
109920,
},
["传奇之翼"] = {
109921,
},
["法拉德真实形态"] = {
109922,
},
["法拉德之死"] = {
109923,
},
["拉希奥的真实形态"] = {
109924,
},
["Clean up Cutscene and Drop Phase"] = {
109925,
},
["Force Player to Clean Up Cutscene"] = {
109926,
},
["影步杀手"] = {
109932,
109938,
},
["刺客视野"] = {
109934,
109935,
},
["Item - Dragon Soul Legendary Daggers"] = {
109939,
109956,
109960,
},
["摧毁支柱"] = {
109940,
},
["灭世者之影"] = {
109941,
},
["Immune NPC"] = {
109942,
},
["血肉之味"] = {
109943,
},
["水晶晶簇"] = {
151112,
},
["灭世者之怒"] = {
109949,
109950,
},
["炽烈暗影"] = {
109969,
109970,
109980,
109988,
},
["火焰巨龙之魂"] = {
109971,
110065,
},
["呆在外面！"] = {
109972,
109976,
109977,
110966,
134810,
},
["Winter's Little Helper Unsummon"] = {
109978,
},
["Father Winter's Helper Unsummon"] = {
109979,
},
["Anti-Exploit LOS Check"] = {
109983,
109984,
},
["易爆的军火"] = {
109985,
109986,
},
["稳定的军火"] = {
109987,
},
["在岗位上打瞌睡"] = {
109989,
},
["Launch Quest - The Calculator"] = {
109991,
},
["Veil"] = {
109992,
178888,
178892,
},
["格斗大师"] = {
109993,
120411,
},
["格斗士"] = {
109994,
173455,
},
["Placeholder"] = {
109997,
109998,
453350,
},
["遮蔽"] = {
110002,
130705,
130706,
207702,
267050,
312017,
353846,
382799,
412223,
},
["偶就素那奥能存储单元"] = {
110005,
},
["哈萨尔的防御"] = {
110006,
},
["高阶萨满的佯攻"] = {
110007,
},
["堕落暗夜精灵之眼"] = {
110048,
},
["传送自己"] = {
110057,
},
["Gilneas Fail Teleport Cover"] = {
110059,
},
["水力喷射"] = {
110061,
},
["静态误导恶魔"] = {
110082,
},
["甲板起火周期伤害"] = {
110092,
},
["纪念之火"] = {
110093,
},
["暗影爪击"] = {
110549,
},
["疑之影"] = {
443436,
448560,
},
["误导恶魔 2"] = {
110100,
},
["Trigger Out of Bounds!"] = {
110104,
},
["握绳"] = {
110108,
},
["Spawn Sha Manifestation"] = {
110109,
},
["棘杖的陪伴"] = {
110113,
},
["Mirror Image Aura (With Weapons)"] = {
110115,
},
["解散"] = {
110116,
188362,
223766,
223815,
223868,
235317,
1244485,
1244486,
1244491,
1244492,
},
["煞能新星"] = {
129886,
},
["Distract Demon Missile"] = {
110121,
},
["Mostrasz Falls Down Stairs"] = {
110124,
},
["粉碎决心"] = {
1228438,
1228439,
},
["青春之水"] = {
110126,
},
["See Wrathion in Combat Ring"] = {
110128,
},
["时间旅行"] = {
110134,
110135,
110136,
123979,
176111,
254169,
255152,
262016,
264606,
276824,
276827,
276950,
276954,
277427,
277430,
290245,
290246,
316193,
317785,
317928,
317931,
372329,
387377,
415082,
1213445,
1279798,
1279800,
},
["舷侧攻击"] = {
110153,
219015,
278441,
278443,
279577,
279585,
286409,
286437,
287937,
288067,
288070,
288077,
288078,
288209,
288214,
288223,
290242,
1239445,
},
["Jump Charge Dest"] = {
110159,
194000,
268593,
281430,
281431,
285890,
351891,
355946,
355952,
1245709,
},
["(地下城) 坦克目标追踪器 (敌方坦克)"] = {
110162,
},
["煞迷心窍"] = {
110164,
},
["召唤红色雏龙"] = {
110172,
},
["召唤绿色雏鸟"] = {
110174,
110354,
110459,
110572,
127148,
},
["召唤蓝色雏鸟"] = {
110175,
110353,
110458,
110571,
127149,
},
["滑溜溜"] = {
110182,
169593,
},
["头罩木桶"] = {
110183,
},
["移除木桶"] = {
110184,
},
["Pop Tiny Bubble"] = {
110186,
},
["小水泡"] = {
110187,
110188,
401322,
},
["Lesser Sha Spawn Visual"] = {
110204,
},
["Orphan Demon Cleanup"] = {
110205,
},
["See Monument in Combat Ring"] = {
110224,
},
["Legendary Replay Phase Aura"] = {
110225,
},
["Ping Roanlark"] = {
110229,
},
["打豺狼人!"] = {
110230,
},
["代替红色龙蛋"] = {
110237,
},
["代替绿色龙蛋"] = {
110238,
},
["代替蓝色龙蛋"] = {
110239,
},
["香蕉弹幕"] = {
110240,
114143,
114144,
114145,
427661,
427662,
427663,
427664,
427665,
},
["代替龙蛋"] = {
110242,
},
["Demon Marching Sound, Loop"] = {
110249,
},
["腐蚀心智"] = {
110259,
114799,
},
["Attack Me [Do Not Translate]"] = {
110289,
},
["饱嗝"] = {
110296,
},
["Noggenfogger Elixir [PH]"] = {
110298,
},
["抑制"] = {
110310,
234094,
240111,
397766,
},
["活力虹吸"] = {
1256883,
1256887,
},
["活力虹吸(DND)"] = {
110315,
},
["Cheer Up, Yi-Mo: Outro Transition Trigger"] = {
110318,
},
["影踪派匿踪"] = {
110324,
110443,
110451,
110454,
},
["影踪派烟雾弹"] = {
110331,
110347,
110348,
110444,
},
["Cheer Up, Yi-Mo: Outro Transition Effect"] = {
110333,
},
["Summon Instructor Skythorn"] = {
110338,
111047,
},
["生长草药"] = {
110349,
},
["Summon Blue Egg"] = {
110350,
},
["Summon Green Egg"] = {
110351,
},
["召唤黄色龙蛋"] = {
110352,
},
["召唤黄色雏龙"] = {
110355,
110460,
127147,
},
["抛掷肉块"] = {
110356,
},
["Mysterious Seed (DND)"] = {
110369,
110370,
110371,
110372,
110373,
},
["Create Green Tea Leaf (DND)"] = {
110374,
},
["Create Rain Poppy (DND)"] = {
110375,
110376,
},
["Explode Ball"] = {
110377,
},
["禅师级考古学"] = {
110394,
},
["Summon Manifestation of Despair"] = {
110397,
},
["禅师级锻造"] = {
110398,
},
["禅师级附魔"] = {
110401,
},
["禅师级工程学"] = {
110404,
},
["禅师级急救"] = {
110408,
},
["禅师级钓鱼"] = {
110412,
},
["禅师级草药学"] = {
110415,
},
["禅师级铭文"] = {
110418,
},
["禅师级珠宝加工"] = {
110421,
},
["禅师级制皮"] = {
110424,
},
["禅师级裁缝"] = {
110427,
},
["Barreling Along: Holding 3 Barrels"] = {
110429,
},
["Pass My GUID as Dot Variable"] = {
110432,
},
["Apply Directly to the Forehead: Mask Kill Credit"] = {
110437,
},
["Apply Directly to the Forehead: Citizen Cured Script Cast"] = {
110438,
},
["Sha Corruption Shrink Cloud"] = {
110441,
},
["Cosmetic - Loot Sparkles Med-Large (Mod Aura Vision 1)"] = {
110448,
},
["混元气法"] = {
110449,
},
["General Trigger (Override Points) Demon Creator"] = {
110452,
},
["Apply Directly to the Forehead: Sha Repossess Citizen"] = {
110453,
},
["Summon Hatchling"] = {
110457,
110569,
127146,
},
["Apply Directly to the Forehead: Mask Visual"] = {
110461,
},
["Nalice Transform [INTERNAL ONLY]"] = {
110464,
},
["Summon Chufa Cannon Target"] = {
110465,
},
["Reduce Parry and Block Chance 100%"] = {
110470,
},
["Zhu's Despair: Summon Epitome of Despair"] = {
110472,
},
["Zhu's Despair: Outro Transition 1"] = {
110473,
},
["Zhu's Despair: Outro Transition 2"] = {
110476,
},
["召唤蜜蜂"] = {
110480,
278895,
},
["屋顶跳跃"] = {
110487,
},
["Dragon Soul Cosmetic (Charged)"] = {
110489,
},
["Summon Hatchling Vehicle"] = {
110511,
},
["蛰"] = {
110514,
},
["Dust Visual"] = {
110518,
},
["回归肉身"] = {
110536,
110537,
110544,
},
["Zhu's Despair: Summon Ken-Ken"] = {
110552,
},
["Summon Groundbreaker Brojai"] = {
110553,
},
["[DNT] Force Cast Tried to Fly"] = {
110556,
},
["扔球"] = {
110558,
110559,
110576,
110577,
110579,
},
["Ball Toss Shadow"] = {
110560,
},
["Summon Survive Krasarang Ambush"] = {
110561,
},
["杂耍"] = {
110562,
114743,
114744,
366308,
366313,
366338,
366679,
366683,
465264,
},
["Materia Medica Outro"] = {
110563,
},
["Why So Serious?: Outro"] = {
110564,
},
["Summon Target"] = {
110568,
175957,
},
["Summon Red Hatchling"] = {
110573,
},
["没抓住球！"] = {
110584,
465302,
},
["暗影区域"] = {
110603,
110622,
},
["Summon Null Target"] = {
110605,
},
["Summon Manifestation of Despair Actor (Why So Serious?)"] = {
110606,
},
["阴郁的雨云"] = {
110613,
381714,
},
["Why So Serious?: Ken's Freakout"] = {
110616,
},
["Why So Serious?: See Ken's Cower"] = {
110620,
},
["表情"] = {
110644,
131797,
227374,
465298,
},
["Deathwing Buffeted Animkit"] = {
110649,
},
["风暴烈酒独门武学"] = {
110653,
},
["Zhu's Despair: Summon Yi-Mo"] = {
110654,
},
["Zhu's Despair: Intro Transition"] = {
110657,
},
["Sad Panda Town Weather - Medium"] = {
110666,
},
["Sad Panda Town Weather - Heavy"] = {
110667,
},
["翱翔之风"] = {
110668,
},
["Cloud Ring"] = {
110669,
110678,
110679,
},
["Zhu's Despair: GT to Ken"] = {
110670,
},
["Cloud Ring Visual"] = {
110671,
110672,
110673,
129282,
},
["Cosmetic - Freeze Anim"] = {
110674,
},
["Zhu's Despair: Abandon Cleanup"] = {
110676,
},
["Ping Cloud"] = {
110677,
},
["Summon Serpent Vehicle"] = {
110680,
110732,
110847,
110856,
},
["召唤绿色神龙"] = {
110682,
110734,
110858,
110949,
110978,
111045,
},
["召唤翔龙"] = {
110688,
},
["骑乘神龙"] = {
110699,
},
["Zhu's Despair: GT to Yi-Mo"] = {
110703,
},
["风筝"] = {
110723,
},
["Zhu's Despair: Yi-Mo Cured Credit"] = {
110729,
},
["召唤蓝色翔龙"] = {
110733,
110857,
110948,
110977,
111044,
},
["Summon Red Serpent"] = {
110735,
110979,
111043,
},
["Summon Instructor Windblade"] = {
110736,
110875,
110976,
111042,
},
["Summon Rel'ara"] = {
110737,
},
["不祥的气息"] = {
110740,
},
["引导绳索"] = {
110749,
110757,
110759,
},
["Summon Hemet Nesingwary Jr."] = {
110751,
},
["Summon Hemet Nesingwary"] = {
110752,
},
["Forcecast Summon Hemet"] = {
110754,
},
["Reset Parental Mastery"] = {
110756,
},
["Enchant Weapon - Pandamonium (DNT)"] = {
110764,
},
["扔西瓜"] = {
110769,
110973,
},
["西瓜砸脸！"] = {
110770,
},
["西葫芦砸脸！"] = {
110771,
},
["扔西葫芦"] = {
110772,
},
["南瓜砸脸！"] = {
110773,
},
["扔南瓜"] = {
110774,
},
["致命的蔬菜"] = {
110775,
111268,
},
["Zhu's Despair: Force Cast Summon Epitome of Despair"] = {
110776,
},
["Zhu's Despair: Force Cast GT to Yi-Mo"] = {
110777,
},
["失败"] = {
110779,
185094,
217410,
219296,
219420,
251312,
259471,
261123,
261125,
261380,
271695,
382142,
397752,
397754,
407893,
412478,
417173,
419581,
419590,
1245929,
1323780,
},
["暗中射击"] = {
110781,
},
["Nozdormu Teleport Spell 1"] = {
110793,
},
["Nozdormu Teleport Spell 2"] = {
110794,
},
["Nozdormu Teleport Spell 3"] = {
110795,
},
["See Quest Invis 8 (Ken-Ken)"] = {
110796,
},
["Zhu's Despair: Force Cast See Ken-Ken Questgiver"] = {
110800,
},
["Got Flag 1"] = {
110815,
},
["Got Flag 2"] = {
110816,
},
["Got Flag 3"] = {
110817,
},
["Got Flag 4"] = {
110818,
},
["Got Flag 5"] = {
110819,
},
["Got Flag 6"] = {
110820,
},
["Got Flag 7"] = {
110821,
},
["Got Flag 8"] = {
110822,
},
["Got Flag 9"] = {
110823,
},
["Got Flag 10"] = {
110824,
},
["Floating Combat Text Bug"] = {
110834,
},
["它就在附近"] = {
110845,
},
["Looping Sit Anim Kit (Special, Non-Meditating)"] = {
110846,
},
["灵魂过载"] = {
110852,
},
["召唤黄色翔龙"] = {
110859,
110950,
},
["Summon Rider 1"] = {
110860,
},
["Summon Rider 1 Mount"] = {
110861,
},
["Summon Rider 2 Mount"] = {
110862,
},
["Summon Rider 3 Mount"] = {
110863,
},
["Summon Rider 4 Mount"] = {
110864,
},
["Summon Rider 5 Mount"] = {
110865,
},
["Summon Rider 5"] = {
110866,
},
["Summon Rider 4"] = {
110867,
},
["Summon Rider 3"] = {
110868,
},
["Summon Rider 2"] = {
110869,
},
["放置"] = {
110876,
178402,
184593,
184604,
184605,
219448,
223976,
226504,
226505,
230153,
235042,
241513,
242610,
251932,
254340,
260288,
261402,
262067,
265309,
276438,
277807,
285498,
285683,
285711,
290293,
291267,
291322,
291323,
291325,
291326,
295289,
295854,
300953,
303511,
311144,
311288,
311305,
311370,
313340,
313348,
315459,
315526,
316479,
317360,
321207,
323329,
323364,
327962,
331617,
331619,
334082,
334681,
334890,
336787,
337100,
338347,
343606,
344665,
346001,
350465,
354678,
354680,
354684,
354696,
354697,
354732,
359627,
360360,
361830,
363406,
368498,
369950,
372016,
374799,
374806,
374809,
375636,
388731,
388744,
397573,
398435,
398655,
398656,
398657,
398658,
399325,
400500,
400502,
403918,
406583,
406586,
410546,
423519,
427038,
430890,
430896,
434709,
436098,
437202,
443692,
443693,
446763,
448390,
448391,
449865,
450354,
450366,
452729,
454543,
455469,
458907,
463307,
464829,
467130,
468204,
471346,
473912,
1215536,
1221270,
1223535,
1223556,
1225326,
1226916,
1227658,
1227719,
1233238,
1237328,
1239460,
1239461,
1239635,
1240291,
1241855,
1246550,
1246670,
1246671,
1246672,
1246675,
1251292,
1251324,
1251325,
1254925,
1259723,
1266336,
1266517,
1272674,
1273069,
1273876,
1283705,
1289680,
1292864,
1303118,
1310793,
1310984,
},
["表情 - “出发”"] = {
110879,
},
["冠军"] = {
110880,
},
["亚军"] = {
110881,
},
["季军"] = {
110882,
},
["第四名"] = {
110883,
},
["第五名"] = {
110884,
},
["第六名"] = {
110885,
},
["离开载具"] = {
110911,
112953,
168001,
168107,
198413,
198420,
213544,
219926,
219951,
219952,
252132,
301149,
325934,
332640,
338564,
344248,
364612,
369953,
370399,
372199,
394722,
1283279,
1304679,
},
["Eastern Fire Aura"] = {
110939,
},
["Summon Eastern Fire Bunny"] = {
110940,
},
["Fiery Aura Small"] = {
110941,
},
["充能灵魂"] = {
110945,
},
["Track Master Auras"] = {
110951,
},
["狂热打击"] = {
110956,
179939,
256138,
},
["Summon Northern Fire Bunny"] = {
110957,
},
["Northern Fire Aura"] = {
110958,
},
["强化隐形术"] = {
113862,
122293,
},
["Player Farm - Plots 1-4"] = {
110961,
},
["Player Farm - Summon Tilled Soil"] = {
110962,
},
["Player Farm - Summon Untilled Soil"] = {
110964,
},
["Player Farm - Summon Parched Green Cabbage"] = {
110965,
},
["Player Farm - Summon Growing Green Cabbage"] = {
110967,
},
["Player Farm - Summon Ripe Green Cabbage"] = {
110970,
},
["Southern Fire Aura"] = {
110971,
},
["Summon Southern Fire Bunny"] = {
110972,
},
["召唤多萨"] = {
110974,
},
["召唤德兹科"] = {
110984,
},
["Summon Nala"] = {
110985,
},
["Summon Leza"] = {
110986,
},
["Summon Kang"] = {
110987,
},
["Summon Warpath"] = {
110999,
},
["Forcecast Summon Warpath"] = {
111000,
111001,
},
["开垦土壤"] = {
111003,
115344,
},
["灰烬罗网"] = {
111009,
},
["Player Farm - Crop Where Am I?"] = {
111011,
},
["Player Farm - Plot You Are Here"] = {
111016,
},
["弧状闪电绝缘"] = {
111018,
},
["Player Farm - Summon Plot 1"] = {
111019,
},
["Summon Leza's Voice"] = {
111020,
},
["Player Farm - Summon Plot 2"] = {
111021,
},
["Player Farm - Plot 1 Bit A Flag"] = {
111022,
},
["Player Farm - Plot 1 Bit B Flag"] = {
111023,
},
["Player Farm - Plot 1 Mod Bit A Flag"] = {
111025,
},
["Player Farm - Plot 1 Mod Bit B Flag"] = {
111026,
},
["Player Farm - Plot 1 Bit A Clear"] = {
111027,
},
["Player Farm - Plot 1 Bit B Clear"] = {
111028,
},
["Player Farm - Plot 1 Mod Bit A Clear"] = {
111029,
},
["Player Farm - Plot 1 Mod Bit B Clear"] = {
111030,
},
["Player Farm - Tilled"] = {
111034,
},
["Player Farm - Creator Check Heartbeat"] = {
111035,
},
["召唤安离长老"] = {
111048,
},
["Summon Jenova"] = {
111049,
},
["樱花雨"] = {
111083,
},
["Player Farm - Plot 2 Bit A Flag"] = {
111084,
},
["Player Farm - Plot 2 Bit A Clear"] = {
111085,
},
["Player Farm - Plot 2 Bit B Clear"] = {
111086,
},
["Player Farm - Plot 2 Bit B Flag"] = {
111087,
},
["Player Farm - Plot 2 Mod Bit A Flag"] = {
111088,
},
["Player Farm - Plot 2 Mod Bit A Clear"] = {
111089,
},
["Player Farm - Plot 2 Mod Bit B Clear"] = {
111090,
},
["Player Farm - Plot 2 Mod Bit B Flag"] = {
111091,
},
["Summon Flowers"] = {
111092,
},
["Player Farm - Green Cabbage Planted"] = {
111105,
},
["消逝审判"] = {
111107,
},
["生锈的洒水壶"] = {
274501,
},
["已照料"] = {
111109,
},
["Player Farm - Plot 1 Daily Bit Flag"] = {
111114,
},
["Player Farm - Plot 1 Daily Bit Clear"] = {
111115,
},
["Player Farm - Plot 2 Daily Bit Flag"] = {
111116,
},
["Player Farm - Plot 2 Daily Bit Clear"] = {
111117,
},
["收割绿色卷心菜"] = {
111123,
},
["Player Farm - Harvested"] = {
111126,
},
["Baby Front"] = {
111135,
},
["Muffin Cosmetic"] = {
111148,
},
["召唤玩家1"] = {
111175,
111244,
},
["召唤玩家2"] = {
111176,
111245,
},
["召唤玩家3"] = {
111177,
111246,
},
["召唤玩家4"] = {
111178,
111247,
},
["召唤玩家5"] = {
111179,
111248,
},
["Summon Master 1"] = {
111180,
111249,
},
["Summon Master 2"] = {
111181,
111250,
},
["Summon Master 3"] = {
111182,
111251,
},
["Summon Master 4"] = {
111183,
111252,
},
["Summon Master 5"] = {
111184,
111253,
},
["Summon Camera Vehicle"] = {
111186,
111255,
},
["释放俘虏"] = {
111206,
170007,
170019,
170021,
170022,
170023,
172710,
172711,
172712,
172713,
301534,
301538,
301539,
301540,
301541,
312101,
1259069,
1264901,
},
["霜寒之握"] = {
111209,
111239,
111856,
279684,
279685,
},
["安度因海蛇皮肤"] = {
111214,
},
["光明之刃"] = {
111215,
111216,
111394,
},
["巨龙斩"] = {
111217,
},
["Summon Watermelon 1"] = {
111225,
},
["Summon Watermelon 2"] = {
111226,
},
["Summon Watermelon 3"] = {
111227,
},
["冰墙"] = {
111231,
122443,
122449,
122450,
122451,
122482,
134587,
205161,
265041,
},
["精灵神龛"] = {
111235,
},
["侧袭"] = {
111240,
121153,
328085,
347225,
351225,
},
["Foo Dog State"] = {
111241,
},
["护命匣填满"] = {
111256,
},
["召唤炸药"] = {
111261,
},
["扔鸡蛋"] = {
111262,
111273,
},
["吃掉小型蛋"] = {
111265,
},
["吃掉中型蛋"] = {
111267,
},
["击打大型蛋"] = {
111269,
},
["致命的西葫芦"] = {
111270,
},
["致命的南瓜"] = {
111272,
},
["Punch Trigger"] = {
111274,
},
["眼罩"] = {
111276,
142221,
195219,
284907,
},
["致命的西瓜"] = {
111278,
},
["Summon Egg"] = {
111279,
161003,
},
["召唤鸟儿"] = {
111280,
121899,
},
["攻击师父"] = {
111302,
},
["携带小型蛋"] = {
111313,
},
["纪念之火冲击"] = {
111314,
},
["携带中型蛋"] = {
111317,
},
["重型护甲"] = {
111323,
113959,
235614,
},
["盾牌屏障"] = {
111324,
},
["Dog Charge PH"] = {
111335,
},
["Leashed"] = {
111353,
111354,
261806,
},
["吸引煞魔"] = {
111393,
111431,
},
["Roll Race Buff"] = {
111396,
},
["爆燃冲刺"] = {
137205,
175370,
176092,
176117,
201276,
202541,
202542,
},
["镇定"] = {
111406,
},
["坚毅决心"] = {
111418,
329570,
},
["装填护命匣"] = {
111441,
},
["Speed Buff"] = {
111445,
277757,
},
["敲碎"] = {
111453,
},
["Summon Yoon"] = {
111466,
111536,
114602,
},
["寒冰之阶"] = {
111524,
},
["Summon Western Fire Bunny"] = {
111525,
},
["Western Fire Aura"] = {
111526,
},
["Smoke From Fire Wide"] = {
111534,
},
["Summon Mung-Mung"] = {
111537,
114605,
},
["Summon Fung"] = {
111538,
114604,
},
["Summon Mudclaw"] = {
111539,
114603,
},
["丰收林地闪烁"] = {
111543,
},
["Cancel Intro Aura"] = {
111545,
},
["烈焰秘典"] = {
111574,
},
["饥饿的狗"] = {
111578,
111581,
111582,
111589,
111598,
},
["煞能爆炸"] = {
111579,
111812,
114340,
129696,
135902,
},
["煞能燃烧"] = {
111588,
},
["粉碎灵魂"] = {
209980,
209981,
210038,
219811,
219814,
219818,
219819,
219820,
219821,
321126,
328046,
328955,
395043,
1252672,
1252675,
1252676,
1252683,
1252729,
1254347,
},
["摆脱地牢"] = {
111595,
},
["寒冰之怒"] = {
111610,
},
["Loot Pomfruit Ping"] = {
111625,
},
["Force Pomfruit"] = {
111626,
},
["墨水"] = {
111627,
185163,
314789,
},
["灵魂损毁"] = {
111637,
114658,
280358,
},
["恶狗"] = {
111638,
},
["锁住"] = {
111641,
},
["炽热之魂"] = {
411008,
422067,
423530,
},
["梦幻墨水"] = {
111645,
},
["星耀墨水"] = {
111646,
},
["愤怒的小狗"] = {
111647,
111648,
111650,
},
["Swirling Pool Aura"] = {
111651,
},
["The Great Water Hunt: Credit"] = {
111654,
},
["Mudmug Gathering Aura"] = {
111655,
},
["召唤损毁的坦克"] = {
111657,
},
["Dog Fixate, Apply"] = {
111658,
},
["Dog Fixate, Clear Last"] = {
111659,
},
["Dog Fixate, Clear All"] = {
111660,
},
["粉碎！"] = {
111662,
111666,
433708,
},
["坦克脉冲"] = {
111663,
111664,
},
["Dog Fixate, Clear End"] = {
111665,
},
["重击头槌"] = {
111668,
111671,
118685,
121468,
130772,
},
["召唤书籍"] = {
111669,
141345,
141346,
205136,
},
["复活要求"] = {
111672,
},
["Summon Toothrow Skulker"] = {
111675,
},
["The Great Water Hunt: Attack Player"] = {
111676,
},
["虹吸通灵之水"] = {
111677,
},
["Summon Waterbite Creeper"] = {
111679,
},
["Summon Glade Pincher"] = {
111680,
},
["Vulnerability Visual"] = {
111682,
},
["阳炎旋风"] = {
111683,
},
["净化仪式"] = {
126848,
207215,
407402,
408171,
},
["The Great Water Hunt: Holding 2 Barrels"] = {
111692,
},
["The Great Water Hunt: Holding 3 Barrels"] = {
111693,
},
["The Great Water Hunt: Holding 1 Barrel"] = {
111694,
},
["Bowmen Dummy"] = {
111697,
111699,
},
["召唤虫群使者"] = {
111702,
},
["Stake Checker"] = {
111703,
111704,
},
["Spirit-Touched Water Effect"] = {
111709,
},
["Summon Adds"] = {
111714,
111740,
131260,
131261,
144489,
154467,
156694,
160959,
181156,
181301,
182262,
230262,
287161,
287440,
},
["受缚奴仆"] = {
111715,
231394,
231398,
},
["Bowmen Engulfing Mantid"] = {
111716,
111718,
},
["黑暗之力"] = {
111719,
180054,
180238,
185105,
185106,
187484,
330890,
},
["Ping Haohan"] = {
111741,
},
["织歌者之魅"] = {
111760,
},
["Bowmen Engage"] = {
111763,
111767,
},
["精粹煞能"] = {
111764,
111806,
},
["Launch Quest - The Arcanic Oubliette"] = {
111765,
},
["Periodic Trigger P2"] = {
111769,
},
["Cosmetic - Trapped Portal to Darnassus"] = {
111770,
},
["恶魔传送门"] = {
113895,
113896,
113899,
113900,
113904,
113942,
120729,
159326,
159720,
160035,
160036,
181286,
183008,
207940,
211596,
211751,
231288,
233153,
233154,
233249,
233299,
233301,
234140,
234298,
236671,
236762,
361652,
1214675,
1214730,
1214740,
1216137,
1216138,
1218104,
1218334,
1219353,
1264230,
1264231,
1264264,
1264266,
},
["暗影剃刀"] = {
111773,
111776,
},
["肉体爆裂"] = {
111778,
111779,
111780,
130618,
130620,
130621,
130622,
151953,
151954,
151957,
},
["转交礼物"] = {
111784,
},
["Summon Ox Cart, Two Statues -> Village, Uneventful"] = {
111788,
},
["给予礼物"] = {
111791,
111797,
111802,
111816,
111818,
111822,
111824,
111903,
111905,
},
["给予食物"] = {
111795,
111799,
111815,
111817,
111819,
111821,
111823,
111825,
111904,
111906,
},
["自由骑乘"] = {
111803,
},
["Forcecast Summon Ash"] = {
111811,
},
["Summon Lyalia"] = {
111814,
111833,
},
["群情激昂的"] = {
111820,
},
["Delivery Cart Start Trigger"] = {
111827,
},
["Spirit-Touched Water Effect Trial  01"] = {
111829,
},
["暗月迷雾卡片"] = {
111830,
},
["Summon Incursion Sentinel"] = {
111831,
111832,
},
["Forcecast Summon Incursion Sentinel"] = {
111834,
111835,
},
["集群本能"] = {
111837,
111839,
},
["集群成员"] = {
111838,
},
["身强体健"] = {
111840,
},
["提神饮料"] = {
111841,
1265140,
},
["Summon Vaeldrin"] = {
111843,
112872,
},
["瓦尔德林的心灵视界"] = {
111844,
},
["Impale Disarm Self"] = {
111846,
},
["夺剑"] = {
111847,
},
["Cancel Impale"] = {
111848,
},
["转化生命"] = {
111849,
112853,
},
["闪电囚笼"] = {
244044,
},
["Loot Sparkles (Mod Aura Vision 2)"] = {
111851,
},
["生锈刀锋"] = {
222471,
},
["制作暗月卡片"] = {
111857,
},
["Dead Sleep (Mushan)"] = {
111858,
},
["Pandaren Spirit Kill Credit"] = {
111893,
},
["狗食"] = {
111894,
113098,
113099,
},
["黑暗愈合"] = {
441742,
},
["美味"] = {
111900,
122913,
},
["有力的嘲讽"] = {
111901,
},
["铭文扇"] = {
111908,
},
["铭文翠扇"] = {
111909,
},
["铭文绯扇"] = {
111910,
},
["阿丽娜的报告"] = {
111914,
},
["雨粟杖"] = {
111917,
},
["铭文朱鹤杖"] = {
111918,
},
["铭文青龙杖"] = {
111919,
},
["幽冥铁杖"] = {
111920,
},
["铭文白虎杖"] = {
111921,
},
["Blanche's Boomer Brew Power Bar"] = {
112038,
},
["影踪派焰火"] = {
112039,
112875,
},
["酿造"] = {
112040,
439170,
1246767,
1249576,
},
["胁迫气场"] = {
112042,
134477,
328435,
},
["Summon Mogu Reaver"] = {
112050,
},
["Forcecast Summon Mogu Reaver"] = {
112051,
},
["小光环"] = {
112052,
},
["Medium Aura"] = {
112053,
},
["Large Aura"] = {
112054,
},
["Orb of Power"] = {
112055,
},
["奥法地牢受难者"] = {
112056,
},
["Cosmetic Soul Rip (Lilian Voss)"] = {
112057,
112058,
},
["Enchant Chest - Mighty Resilience - Test Only"] = {
112059,
},
["Shadowpan Scout Found Credit"] = {
112061,
},
["Camo-vertex (pink-purple)"] = {
112062,
},
["召唤莉莉安·沃斯的灵魂"] = {
112063,
},
["Small Zone Rectangle"] = {
112072,
},
["Medium Zone Rectangle"] = {
112073,
},
["Large Zone Rectangle"] = {
112074,
},
["饥饿狂犬"] = {
112075,
112076,
112077,
112090,
112093,
},
["Cosmetic Soul Rip Beam (Spirit)"] = {
112081,
},
["Shadowpan Scout Speak Ping"] = {
112083,
},
["Unsafe Passage: Kill Credit"] = {
112094,
},
["Small Zone Sphere"] = {
112097,
},
["Medium Zone Sphere"] = {
112098,
},
["Large Zone Sphere"] = {
112099,
},
["雕文技能"] = {
112104,
},
["设置雕文"] = {
112105,
124403,
},
["雄鹰盛宴雕文"] = {
112429,
115943,
},
["怒火冲天雕文"] = {
112430,
115946,
},
["伏虎闪雷雕文"] = {
112462,
125931,
},
["武道精神雕文"] = {
112464,
125732,
},
["猛虎出山雕文"] = {
112466,
125151,
},
["战斗姿态雕文"] = {
112469,
125872,
},
["雄鹰盛宴"] = {
115944,
},
["怒火冲天"] = {
115993,
},
["幽灵伪装"] = {
112833,
},
["Survival Ring Flame Area"] = {
112834,
},
["Survival Ring Flame Power Bar"] = {
112836,
},
["Summon Valley of Power Orb"] = {
112839,
},
["瓦尔德林的能量灌注"] = {
112852,
},
["丧志之煞"] = {
112855,
129572,
},
["召唤愤怒卫士"] = {
159005,
184351,
},
["Shadowpan Firework Player Trigger"] = {
112876,
},
["Survival Ring Flame Success Credit"] = {
112877,
},
["原始营养"] = {
112879,
140741,
},
["Unsafe Passage: Begin"] = {
112881,
},
["Unsafe Passage: Ambush 1"] = {
112886,
},
["猢狲陷阱烟雾弹"] = {
112895,
},
["放血"] = {
112896,
124341,
138693,
165699,
179778,
179779,
179780,
255299,
274977,
292348,
323020,
323043,
341440,
344941,
372474,
383154,
1301217,
1301224,
1301232,
1301662,
1301663,
1307526,
1307529,
1307530,
},
["战斗之环"] = {
112897,
292248,
292293,
297014,
442633,
1227534,
1227590,
},
["Battle Ring Attacker Ping"] = {
112898,
292301,
297015,
312205,
420519,
},
["战斗之环区域"] = {
112899,
},
["Unsafe Passage: Summon Ambusher A"] = {
112900,
},
["Unsafe Passage: Summon Ambusher B"] = {
112901,
},
["Unsafe Passage: Riverblade Volley"] = {
112903,
},
["Defeated Knockback"] = {
112905,
292499,
292506,
},
["Forcecast Defeated Knockback"] = {
112906,
292370,
292498,
292505,
},
["持球击杀proc"] = {
112907,
},
["战斗之环庇护所"] = {
112909,
292465,
420518,
},
["胜利点数 +10！"] = {
112910,
},
["胜利点数 +3！"] = {
112912,
},
["胜利点数 +4！"] = {
112913,
},
["胜利点数 +5！"] = {
112914,
},
["Cancel Battle Ring"] = {
112915,
},
["Unsafe Passage: Arrow Visual"] = {
112916,
},
["暗影之池"] = {
181079,
},
["解除护甲"] = {
112920,
116535,
153464,
},
["Unsafe Passage: Summon Ambusher C"] = {
112923,
},
["Unsafe Passage: Summon Ambusher D"] = {
112924,
},
["召唤恐惧卫士"] = {
112926,
},
["斩首打击"] = {
112930,
},
["陈酿喷吐"] = {
112954,
},
["Carrot Breath Summon"] = {
112956,
},
["Unsafe Passage: Summon Refugees"] = {
112959,
},
["Open Keg Cosmetic"] = {
112960,
},
["Force Cast"] = {
153281,
153289,
153685,
153765,
154069,
154684,
154984,
155011,
155013,
155391,
155543,
155549,
155563,
155619,
155889,
156549,
156788,
157918,
159184,
161705,
161742,
161750,
161779,
162064,
164660,
164663,
164682,
164972,
164994,
165175,
165307,
165315,
165321,
165323,
165326,
165327,
167560,
169325,
181020,
181031,
181042,
182608,
182611,
202369,
202371,
216169,
216175,
262030,
},
["席卷之风"] = {
112992,
112993,
},
["军团之眼"] = {
172120,
172133,
230152,
},
["智慧卷轴"] = {
112996,
},
["Unsafe Passage: Arrow Visual Until Canceled"] = {
113008,
},
["娜拉的报告"] = {
113010,
},
["递交狗食桶"] = {
113019,
},
["Unsafe Passage: Summon Refugee A"] = {
113026,
},
["Binan Village Intro Event: Summon Kun-Lai Refugee 000"] = {
113027,
},
["Trigger Nearby Pandaren Spirit"] = {
113031,
},
["Unsafe Passage: Summon Refugee B"] = {
113032,
},
["Unsafe Passage: Summon Refugee C"] = {
113033,
},
["Unsafe Passage: Summon Refugee D"] = {
113034,
},
["Binan Village Intro Event: Summon Yaungol Invader 000"] = {
113035,
},
["Binan Village Intro Event: Kill Refugee 000"] = {
113036,
},
["Binan Village Intro Event: Kill Yaungol Invader 000"] = {
113038,
},
["Binan Village Intro Event: Summon Binan Warrior 000"] = {
113040,
},
["Unsafe Passage: Force Cast Ambush 1"] = {
113042,
},
["秘法龙珠铭文"] = {
127022,
},
["秘法鹤翼铭文"] = {
127023,
},
["秘法虎爪铭文"] = {
127021,
},
["秘法虎牙铭文"] = {
127020,
},
["秘法牛角铭文"] = {
127024,
},
["Unsafe Passage: Koro's Roll"] = {
113053,
},
["随雾而行"] = {
113066,
},
["Binan Village Intro Event: Summon Kun-Lai Refugee 001"] = {
113070,
},
["Binan Village Intro Event: Summon Yaungol Invader 001"] = {
113071,
},
["Binan Village Intro Event: Summon Binan Warrior 001"] = {
113077,
},
["Binan Village Intro Event: Kill Refugee 001"] = {
113079,
},
["Binan Village Intro Event: Kill Yaungol Invader 001"] = {
113080,
},
["Summon Rell Nightwind"] = {
113088,
},
["Force Demon Creator to Script Cast Points 0"] = {
113093,
},
["Unsafe Passage: Cancel Ambusher A Aura"] = {
113096,
},
["Unsafe Passage: Cancel Ambusher B Aura"] = {
113097,
},
["Dogs to Location"] = {
113106,
},
["熟睡的狗"] = {
113114,
},
["D'uuurps Cosmetic"] = {
113118,
},
["酿制酒"] = {
113126,
},
["Unsafe Passage: Help Koro Up"] = {
113142,
},
["Generic Red Cat's Mark"] = {
113145,
},
["Unsafe Passage: GT to Koro"] = {
113146,
},
["小型茧"] = {
113149,
113151,
113152,
113823,
113824,
},
["Unsafe Passage: Ambush 2"] = {
113153,
},
["Unsafe Passage: Force Cast Ambush 2"] = {
113154,
},
["Unsafe Passage: Summon Ambusher E"] = {
113155,
},
["Unsafe Passage: Summon Ambusher F"] = {
113156,
},
["Unsafe Passage: Waylayer Slide Effect"] = {
113157,
},
["Unsafe Passage: Waylayer Slide Trigger"] = {
113158,
},
["杀死野牛人"] = {
113161,
},
["Call Out Their Leader: Summon Yaungol War Leader"] = {
113165,
},
["Cancel Generic Quest Invisibility Detection 2"] = {
113166,
},
["Unsafe Passage: Cancel Ambusher E Aura"] = {
113172,
},
["Unsafe Passage: Cancel Ambusher F Aura"] = {
113173,
},
["行走的目标"] = {
113174,
},
["Unsafe Passage: Koro's Beatdown"] = {
113189,
},
["Unsafe Passage: Summon Scout Actor"] = {
113191,
},
["Cosmetic - Bloodlust (State Only)"] = {
113192,
},
["Call Out Their Leader: Area Aura"] = {
113243,
},
["Faction Choice Trigger Spell: Alliance"] = {
113244,
},
["Faction Choice Trigger Spell: Horde"] = {
113245,
},
["Cosmetic - Fire"] = {
113258,
130483,
130492,
150436,
},
["Cosmetic - Smoke"] = {
113259,
185867,
329330,
},
["Generic Dummy Aura"] = {
113262,
114350,
119895,
130282,
131054,
135782,
136526,
143824,
288171,
},
["NPC Indicator"] = {
113270,
},
["Hit Medicine: Injured Binan Warrior Healing Tracker"] = {
113311,
},
["强烈"] = {
113315,
113316,
},
["搜索珠鳍村民"] = {
113343,
},
["醉倒"] = {
113351,
},
["Into the Wilds: Credit and Item"] = {
113352,
},
["Launch Quest - Regroup"] = {
113358,
},
["焚烧书籍"] = {
113366,
},
["Yak Statuette Cosmetic"] = {
113365,
},
["Permanent Feign Death (Stun) (No Visual)"] = {
113368,
},
["Into the Wilds: I'm A Spear"] = {
113371,
},
["Portal Effect: Dawnblossom"] = {
113391,
},
["严酷教训"] = {
113395,
113420,
113473,
124003,
},
["Archery Target Dummy Vehicle Record"] = {
113399,
114877,
},
["Kill Credit - Peiji Alerage"] = {
113431,
},
["Kill Credit - Toya Flamelager"] = {
113432,
},
["复制名字"] = {
113435,
},
["英勇防御"] = {
113436,
125574,
125575,
125576,
257916,
},
["Cosmetic - Monk Blackout Kick (State Only)"] = {
113443,
},
["怒不可遏"] = {
113468,
128414,
128416,
152393,
152400,
152413,
152415,
152416,
161092,
405407,
438041,
449125,
449204,
1296898,
},
["蘑菇生长"] = {
113499,
},
["Summon Hozu Warrior"] = {
113502,
},
["碎玉打击"] = {
126949,
},
["Boss Emote - Emperor 1"] = {
113527,
},
["Boss Emote - Emperor 2"] = {
113528,
},
["Boss Emote - Emperor 3"] = {
113529,
},
["Boss Emote - Emperor 4"] = {
113530,
},
["Keg on Back"] = {
113532,
},
["Forcecast Player to Summon Flag"] = {
113538,
},
["Golden Lotus Banner, On The Ground"] = {
113540,
},
["Summon Lo Flamelager"] = {
113541,
113834,
},
["Golden Lotus Banner, Erect"] = {
113543,
},
["Golden Lotus Banner Interact Ping"] = {
113556,
},
["Refugee Camp Act II: Begin"] = {
113615,
},
["燃烧的书籍"] = {
113616,
373919,
382248,
390521,
},
["Force Cast - Refugee Camp Act II: Begin"] = {
113617,
},
["Refugee Camp Act II: Ping to Begin"] = {
113619,
},
["Cosmetic - Loot Sparkles (2.00)"] = {
113628,
113994,
115909,
450113,
1304234,
},
["收集灰尘"] = {
113635,
113640,
},
["震荡之击"] = {
113642,
124829,
},
["白骨编织"] = {
113647,
},
["Canopy Skitterer"] = {
113649,
},
["Hunter Commander Controller"] = {
113670,
113688,
},
["谷物袋"] = {
113671,
130197,
},
["放下谷物袋"] = {
113681,
},
["呛火灼烧"] = {
113684,
},
["护命匣被毁"] = {
113685,
},
["召唤织法白骨卫士"] = {
113686,
113803,
113820,
113821,
},
["Force Cast Free Mothfighter"] = {
113692,
},
["Boss Emote - Meditation Instruction"] = {
113693,
},
["凝视跳跃"] = {
113708,
124112,
},
["困于粘丝"] = {
113715,
},
["召唤猢狲"] = {
113716,
113717,
113718,
},
["恢复精灵"] = {
113720,
114887,
},
["Staggering Shot Dummy"] = {
113725,
},
["幻影旋风"] = {
113730,
113774,
113808,
114048,
115130,
231622,
},
["污鳞汗水"] = {
113732,
117682,
},
["Spirit Shift"] = {
113735,
},
["白爪之拳"] = {
113736,
},
["白爪昏迷"] = {
113738,
},
["Force Cast Summon"] = {
113743,
},
["Summon Ren"] = {
113744,
},
["Force Cast Summon Ren"] = {
113745,
},
["放弃光环"] = {
113748,
},
["木精引导"] = {
113749,
},
["流水漩涡"] = {
113762,
123807,
},
["火焰风暴踢"] = {
113764,
},
["烧掉绳子"] = {
113771,
},
["强化召唤"] = {
113782,
303679,
303681,
},
["扔暴乱盾牌"] = {
113783,
},
["鳄鱼碎片"] = {
113790,
},
["扔箭靶"] = {
113791,
},
["鳄鱼变形"] = {
113793,
},
["水之祝福"] = {
113797,
},
["水灵引导"] = {
113798,
124134,
},
["自然复苏"] = {
113804,
123836,
},
["使大自然复苏"] = {
113805,
},
["愤怒风暴"] = {
115831,
115832,
119915,
159033,
159034,
356987,
},
["Anti-Exploit Teleport"] = {
113817,
},
["猎鹰冲击"] = {
113826,
401292,
401293,
},
["Summon Syra Alerage"] = {
113835,
},
["Summon Actors"] = {
113837,
},
["Force Cast Summon Actors"] = {
113839,
},
["Force Cast Summon Syra Alerage"] = {
113840,
},
["Cosmetic - Ready Thrown (Upper Body) Anim Kit"] = {
113841,
},
["最后一搏"] = {
113846,
209258,
1250126,
},
["欺凌弱者"] = {
113847,
},
["携带宝藏"] = {
113863,
113874,
113875,
113876,
363697,
387070,
387082,
},
["Kunzen Ritual Ember"] = {
113864,
},
["强化白骨之盾"] = {
113865,
374715,
},
["闪光爆炸"] = {
195636,
},
["Kunzen Ritual Beam"] = {
113870,
},
["旋转之魂"] = {
113871,
113872,
},
["移除天赋"] = {
113873,
127649,
127650,
},
["Sha Wall Crawler Despawn Aura"] = {
113887,
},
["Unsafe Passage: Arrow Visual Until Canceled (NE)"] = {
113888,
},
["Unsafe Passage: Arrow Visual Until Canceled (TA)"] = {
113889,
},
["踢琥珀"] = {
113891,
},
["Taxi: Glassfin Village to Dawnblossom"] = {
113893,
},
["0 Green Charge"] = {
113930,
},
["0 Purple Charge"] = {
113931,
},
["火炮就绪"] = {
113933,
},
["Carrying Treasure Cancel"] = {
113940,
},
["制作炖肉"] = {
113950,
},
["丢下黄金"] = {
113951,
113954,
113956,
},
["打瞌睡"] = {
113955,
134690,
134702,
134747,
318073,
318074,
318075,
},
["鼓舞鹤翼防御者"] = {
113958,
},
["Crane Temple - Transform to Haunt of Despair"] = {
113960,
},
["Wail of Despair Effect"] = {
113961,
},
["熊猫人茶具"] = {
113968,
},
["熊猫人棋盘"] = {
113971,
},
["酒中仙郭乾斗的鸳鸯杯"] = {
113972,
},
["酒中仙云壬的拐杖"] = {
113973,
},
["酒中仙尹心卧的空酒桶"] = {
113974,
},
["雕花铜镜"] = {
113975,
},
["鎏金陪葬瓷俑"] = {
113976,
},
["药罐子"] = {
113977,
},
["玉珑骊珠"] = {
113978,
},
["砮皂之旗"] = {
113979,
},
["赤精之伞"] = {
113980,
},
["雪怒之矛"] = {
113981,
},
["叛军的镣铐"] = {
113982,
},
["碎裂的魔古符文石"] = {
113983,
},
["陶俑手臂"] = {
113984,
},
["石化的骨鞭"] = {
113985,
},
["雷电之王勋章"] = {
113986,
},
["雷电之王的法典"] = {
113987,
},
["铁制护符"] = {
113988,
},
["军阀的烙铁"] = {
113989,
},
["魔古钱币"] = {
113990,
},
["破损的石碑底座"] = {
113991,
},
["魁麟雕像"] = {
113992,
},
["解剖用假人"] = {
113993,
},
["CLICK ME!"] = {
113995,
},
["绝望尖啸"] = {
401127,
},
["骨针"] = {
113999,
},
["震颤"] = {
153717,
153786,
153793,
153808,
369660,
369662,
369663,
369664,
369665,
369725,
455622,
1218266,
1218487,
},
["穿刺投掷"] = {
114004,
114017,
114020,
114021,
114086,
114087,
156107,
156110,
156111,
156141,
168269,
168273,
168274,
175013,
},
["削弱护甲"] = {
114011,
227985,
},
["飞镖投掷"] = {
114014,
},
["预感"] = {
114015,
},
["公牛冲锋"] = {
114016,
114019,
114031,
147385,
147386,
174460,
178948,
309655,
309659,
314371,
356457,
356458,
},
["潜伏帷幕"] = {
114018,
115834,
115851,
115855,
262176,
264521,
264599,
264888,
275302,
297000,
297001,
297095,
360316,
471143,
},
["投掷雕像"] = {
114022,
},
["恶毒之伤"] = {
114026,
115774,
140274,
334960,
368651,
},
["Houndmaster Controller Aura"] = {
114027,
},
["地牢疲劳"] = {
114034,
},
["Houndmaster Controller, Dog Pause"] = {
114036,
},
["戴着驱邪面具"] = {
114037,
},
["Exorcising Manifestation of Anger"] = {
114040,
},
["Houndmaster Controller, Transition Pause"] = {
114041,
},
["Houndmaster Controller, Death Pause"] = {
114042,
},
["升腾"] = {
114049,
136602,
147059,
163296,
173160,
191475,
191478,
205299,
205321,
287998,
295319,
296484,
},
["清理虚空"] = {
114055,
},
["血肉模糊"] = {
114056,
114084,
160247,
272554,
},
["Soulflame Visual"] = {
114057,
},
["Flag Tracking Quest"] = {
114063,
118463,
267190,
278028,
286719,
423387,
423883,
425628,
425629,
425630,
425631,
428497,
428498,
428499,
428501,
428502,
428503,
428504,
428505,
428506,
428507,
431951,
432951,
447279,
1215022,
1246760,
},
["Clear Tracking Quest"] = {
114064,
129834,
},
["骑乘牦牛"] = {
305789,
305819,
305927,
305928,
306306,
},
["清洗牦牛"] = {
114067,
},
["Force Cast Wash Yak"] = {
114068,
},
["特快专递"] = {
114071,
261616,
287049,
390599,
1217874,
1230335,
1285160,
},
["清新的松香"] = {
114072,
},
["Bone Cosmetic"] = {
114076,
114077,
},
["巨大，锋利的牙齿！"] = {
114078,
114080,
114109,
},
["白骨旋风"] = {
114079,
325854,
},
["血流……"] = {
114085,
},
["副手狂风鞭笞"] = {
114093,
},
["Summon Yak"] = {
114096,
306530,
306559,
},
["丛林之魂"] = {
114107,
158476,
158477,
158478,
},
["挑战咆哮"] = {
114111,
},
["Summon Hijacked Yak"] = {
114115,
},
["Cosmetic - Rope (Breath -> LeftHand, Demon Creator)"] = {
114116,
},
["猴急掷泥"] = {
114117,
114140,
122411,
},
["Quest - Jade Forest (Gauging Our Progress: Shokia Credit)"] = {
114127,
},
["Quest - Jade Forest (Gauging Our Progress: Kiryn Credit)"] = {
114136,
},
["牦牛攻击"] = {
114137,
},
["Quest - Jade Forest (Gauging Our Progress: Rivett Credit)"] = {
114138,
},
["沸腾嗜血"] = {
114141,
114148,
114155,
},
["愤怒之池涌现"] = {
114146,
},
["猛力冲锋"] = {
114147,
},
["拍打"] = {
114149,
},
["放弃任务法术"] = {
114151,
},
["不败之魂"] = {
114154,
1256763,
1256765,
},
["Summon Jombo Exposition"] = {
114156,
},
["圣光之锤"] = {
122773,
135517,
158402,
158411,
158412,
215382,
215383,
427441,
1246643,
},
["Quest - Jade Forest (Gauging Our Progress: Riko Credit)"] = {
114161,
},
["So Much Fury: Pool of Fury 01"] = {
114167,
},
["Summon Anointed Yak Herd"] = {
114169,
114501,
},
["牦牛放牧人"] = {
114171,
114534,
},
["愤怒之池"] = {
114172,
},
["Despawn Anointed Yak Herd"] = {
114173,
},
["凝血"] = {
114176,
192460,
391477,
391481,
1302517,
},
["生肉移植体死亡"] = {
114177,
},
["生肉移植体"] = {
114178,
},
["血肉恐兽自爆"] = {
114179,
},
["So Much Fury: Pool of Anger 04"] = {
114180,
},
["强攻"] = {
114184,
123470,
123471,
132254,
315720,
324425,
324429,
396718,
397474,
},
["血色保护"] = {
114219,
},
["Seat 2 Despawn"] = {
114188,
},
["Lilian Voss Intro Beam Left"] = {
114194,
},
["So Much Fury: Cosmetic Beam to Jinyu Consumables"] = {
114195,
},
["携带玉"] = {
114196,
},
["Lilian Voss Intro Beam Right"] = {
114199,
},
["Lilian Voss Intro Beam Center"] = {
114200,
},
["Intro Gandling Channel"] = {
114201,
},
["So Much Fury: Cosmetic Shadowbolt to Fury Leviathan"] = {
114204,
},
["颅骨战旗"] = {
114206,
385348,
385377,
},
["Taxi: Serpent's Spine to Statue Top"] = {
114210,
},
["Taxi: Statue Top to Serpent's Spine"] = {
114211,
},
["蛮劲"] = {
114215,
},
["Binan Village: Area Trigger A Talk Controller Aura"] = {
114217,
},
["Taxi Spline - Fort Grookin to Ka Pao Rise"] = {
114218,
},
["Binan Village: Area Trigger E Talk Controller Aura"] = {
114220,
},
["Dummy Summon"] = {
114221,
},
["Binan Village: Area Trigger Mayor Talk Controller Aura"] = {
114224,
},
["Intro Ending"] = {
114225,
},
["Lilian Cosmetic"] = {
114231,
},
["运送青玉"] = {
114233,
},
["Binan Village: Area Trigger G Talk Controller Aura"] = {
114240,
},
["Binan Village: Area Trigger Apothecary Talk Controller Aura"] = {
114244,
},
["Cosmetic Channel"] = {
114252,
151839,
225782,
231433,
1225822,
1252439,
1252446,
1255201,
1271695,
1271696,
1271697,
},
["Pre-Battle Meditation Initialize"] = {
114253,
},
["下课"] = {
114254,
},
["Kun-Lai Pass: Area Trigger Commander Talk Controller Aura"] = {
114256,
},
["召唤猎犬"] = {
114259,
114260,
114390,
235079,
256912,
},
["Jinyu Mere: Area Trigger Questgivers Talk Controller Aura"] = {
114261,
},
["复活尸体"] = {
114262,
323838,
324000,
324009,
324016,
324023,
324025,
324066,
325009,
328974,
},
["Boss Hungry Dog"] = {
114265,
},
["Summon Essence of Sha"] = {
114273,
},
["Essence of Sha Spawn Effect"] = {
114275,
},
["煞能精华变形"] = {
114276,
},
["So Much Fury: Fury Leviathan Dies"] = {
114277,
},
["树人形态"] = {
176295,
201171,
},
["Hopper Anim Replacement Set"] = {
114284,
},
["恶语相加"] = {
114285,
},
["Blinking Explosion Cosmetic"] = {
114287,
114289,
},
["放置弹药"] = {
114288,
},
["Blinking Explosion Fuse"] = {
114290,
},
["召唤作战山羊"] = {
114292,
114294,
},
["Gravity Well Pet Trigger"] = {
114293,
},
["Tesla Arcs"] = {
114298,
114303,
114304,
},
["星界形态"] = {
114302,
},
["Cosmetic - Stunned Sleep (Sleep Anim with Stun Head)"] = {
114305,
},
["Sha Haunt Missile Impact"] = {
114306,
},
["Sha Missile"] = {
114307,
},
["Player Summon Paos"] = {
114315,
},
["Cosmetic - Heal (Kneeling)"] = {
114325,
},
["Spirit Camo"] = {
114326,
},
["神谕石板"] = {
114332,
114348,
},
["Emperor's Omen: Reveal Panel 1"] = {
114334,
},
["Emperor's Omen: Reveal Panel 2"] = {
114335,
},
["Detect Quest Invis 5"] = {
114336,
},
["Detect Quest Invis 6"] = {
114337,
},
["覆灭！"] = {
114342,
114345,
},
["Jade Mines Arrival Event: Dust Explosion Effect"] = {
114343,
},
["Jade Mines Arrival Event: Dust Explosion Trigger"] = {
114344,
},
["Monkey Idol: Explode Idol 001"] = {
114346,
},
["别再把我缩小了"] = {
114347,
},
["Hopling Summoner 1"] = {
114351,
114352,
},
["Hopling Summoner 2"] = {
114353,
114354,
},
["Hopling Summoner 3"] = {
114356,
114357,
},
["Hopling Summoner 4"] = {
114358,
114359,
},
["Hopling Summoner 5"] = {
114360,
114361,
},
["So Much Fury: Pool of Anger 05"] = {
114362,
},
["Hopper Summoner (Explosive)"] = {
114363,
114364,
},
["Hoptallus Keg Scene"] = {
114366,
},
["Hoptallus Screech Sound"] = {
114367,
},
["Summon Pao 01"] = {
114375,
},
["Pa Pao Transform 01"] = {
114383,
},
["烈焰之子"] = {
114384,
114447,
457341,
},
["碳酸饱和"] = {
116162,
116164,
},
["Summon Pao 02"] = {
114387,
},
["Summon Pao 03"] = {
114388,
},
["Sha Ping Paos"] = {
114389,
},
["Pao Kills Sha"] = {
114392,
},
["Scouting Report 02: Anduin Credit"] = {
114396,
},
["炽焰烛台"] = {
114399,
},
["黑烛"] = {
114400,
114412,
114473,
},
["Binan Village: Area Trigger Admiral Taylor Talk Controller Aura"] = {
114402,
},
["虚空触须"] = {
131037,
131038,
245049,
251285,
277652,
277654,
312720,
369063,
453395,
473288,
},
["Binan Village: Area Trigger General Nazgrim Talk Controller Aura"] = {
114405,
},
["升燃之火"] = {
114410,
},
["小型蜘蛛"] = {
114418,
},
["冥想光束"] = {
114420,
},
["Pei-Back: GT to Huanying"] = {
114421,
},
["除草剂"] = {
114427,
},
["让农田更肥沃"] = {
114431,
114483,
114624,
},
["Pei-Back: Cancel Spiritbound"] = {
114433,
},
["Rising Flame"] = {
114435,
},
["Clear Auras (Subset)"] = {
114436,
},
["Killl Credit"] = {
114437,
},
["Boss Emote - Cinematic"] = {
114438,
},
["投掷蜡烛"] = {
114439,
407201,
407202,
},
["Pei-Back: GT to Pei-Zhi"] = {
114440,
},
["Cosmetic - Smoking Corpse (Chest)"] = {
114444,
},
["Rising Flame Visual 2"] = {
114445,
114446,
},
["腹痛难耐"] = {
114448,
},
["Cosmetic - On Fire"] = {
114452,
},
["Summon Ox Cart, Farmlands -> Temple"] = {
114453,
},
["Summon Ox, Farmlands -> Temple"] = {
114454,
},
["利刃弹幕"] = {
114456,
217221,
217222,
217226,
221866,
221867,
221876,
222670,
257870,
257871,
280293,
280295,
},
["Suspicious Footprints Identified"] = {
114457,
},
["气泡升腾"] = {
114458,
114459,
},
["炙灼之土"] = {
114461,
146221,
},
["泡沫之墙"] = {
114467,
},
["萨德希"] = {
114470,
},
["螃蟹"] = {
114471,
271666,
},
["利刃堡垒"] = {
114472,
114476,
},
["迷人微笑"] = {
114480,
},
["Idle Anim Dummy"] = {
114485,
},
["劳动"] = {
114486,
},
["Flying Kick Targeting"] = {
114495,
},
["抓起马车"] = {
114496,
},
["Glassfin Village War Prep"] = {
114497,
},
["Tiger Bomb Interact Summon"] = {
114499,
},
["Weed War II: Training Complete"] = {
114503,
},
["跳上土拨鼠"] = {
114505,
},
["Pest Problems: Summon Marmot N"] = {
114507,
},
["Pest Problems: Summon Marmot S"] = {
114508,
},
["Pest Problems: Summon Insects N"] = {
114509,
},
["Pest Problems: Summon Insects S"] = {
114510,
},
["Pest Problems: Get Sprayed"] = {
114511,
},
["虫群蜂拥"] = {
114512,
},
["[DNT] Quest Complete: A Fizzy Fusion TRACKER"] = {
114513,
},
["Summon Lost Dog"] = {
114514,
},
["粗麻熏香祝福"] = {
114516,
},
["害虫问题"] = {
114517,
114573,
},
["Pest Problems: Summon Marmot Close"] = {
114523,
},
["Pest Problems: Get Sprayed Visual"] = {
114525,
},
["Hammer Cosmetic"] = {
114530,
114531,
114532,
114533,
},
["旅者熏香"] = {
114535,
},
["土地精的精华"] = {
114536,
},
["[DNT] Quest Complete: Fun for the Little Ones TRACKER"] = {
114539,
},
["Burlap Trail Ambush pull"] = {
114544,
},
["Hopper Summoner (Hammer)"] = {
114553,
114554,
},
["召唤警卫犬"] = {
114555,
},
["炼狱"] = {
114556,
123982,
235308,
},
["图腾风暴"] = {
114562,
},
["Tank Target Summon Trigger"] = {
114563,
},
["坦克目标召唤"] = {
114564,
},
["战争机器的视线"] = {
114570,
},
["Pest Problems: Training Complete"] = {
114575,
},
["扔甜瓜"] = {
114576,
114593,
294510,
},
["Summon Melon"] = {
114577,
},
["燃烧卷轴"] = {
114580,
127403,
254184,
254726,
267321,
279534,
},
["Teleport to Scenario Start"] = {
114583,
},
["污点"] = {
114584,
},
["老愚的毒药"] = {
114586,
},
["老方的风筝"] = {
114587,
},
["Lightning Channel [BACKUP]"] = {
114588,
},
["使用甜瓜"] = {
114590,
},
["Gauntlet Spell"] = {
114595,
},
["Clear Gauntlet Spell"] = {
114596,
},
["尚喜师父的赠礼"] = {
114600,
},
["Final Event Aura"] = {
114606,
},
["Cancel Final Event Aura"] = {
114607,
},
["移动到第一个石碑"] = {
114609,
},
["制作师父的焰火"] = {
114611,
},
["The Master's Flame, Cosmetic"] = {
114613,
},
["银鼠草熏香"] = {
114618,
},
["Glassfin Village Training Ping"] = {
114622,
},
["制造香料大师金椒的付款"] = {
114623,
},
["制作商人迦姆比兹的欠款"] = {
114625,
},
["制造旅店老板雷岚的付款"] = {
114627,
},
["制造廖洛洛的付款"] = {
114628,
},
["Money Matters: Threatening Stance"] = {
114630,
},
["Farmhand Freedom: Summon Yaungol Overseer"] = {
114631,
},
["疗伤熏香"] = {
114632,
167281,
410250,
},
["激怒熏香"] = {
114633,
},
["Sha Can Awe: Summon Anduin Guardian"] = {
114640,
132342,
},
["希望光环"] = {
114644,
},
["纠缠凝视"] = {
133792,
134626,
138467,
194942,
194946,
196460,
196502,
196503,
196504,
201395,
201396,
392193,
},
["获得林地解药"] = {
114649,
},
["希望迸发"] = {
114651,
},
["丢失的母鸡"] = {
114652,
},
["Round 'Em Up: Interaction Spell"] = {
114653,
},
["被捉住的牦牛"] = {
114661,
},
["布兰琪的恢复药剂"] = {
121951,
122076,
},
["Round 'Em Up: Area Trigger Dummy"] = {
114665,
},
["转交丢失的母鸡"] = {
114667,
},
["拾取小鸡"] = {
114668,
},
["浸泡发情的公鸡"] = {
114669,
},
["发情的公鸡"] = {
114670,
},
["踢农场小鸡"] = {
114671,
},
["野生农场小鸡"] = {
114672,
},
["小鸡跳"] = {
114673,
},
["揭露伪装的土拨鼠"] = {
114676,
},
["伪装的土拨鼠"] = {
114677,
},
["Chicken Chasing: Create Chicken"] = {
114678,
},
["Taxi Spline - Glassfin Village to Ka Pao Rise"] = {
114679,
},
["喷焰暗影"] = {
114688,
},
["酸液炸弹"] = {
114697,
115110,
115455,
115457,
},
["Summon Amberleaf Troublemaker"] = {
114698,
},
["Cosmetic - Chef's Hat visual for Yaungol"] = {
114707,
},
["Forcecast Summon Amberleaf Troublemaker"] = {
114710,
},
["耐力增益"] = {
114713,
},
["烤平原鹰腿"] = {
114714,
},
["苹果梅酒"] = {
114715,
},
["爆击增益"] = {
114721,
},
["精通加成"] = {
114722,
1245513,
},
["Vehicle: Hide Self and Passengers (Invis 1)(Broke)"] = {
114723,
},
["护甲值降低12 %的负面魔法效果"] = {
114727,
},
["Damage Taken % Debuff"] = {
114729,
},
["降低伤害的负面效果"] = {
114730,
},
["Disable Gift Dailies"] = {
114741,
},
["回酿"] = {
114742,
},
["Snatch Master's Flame"] = {
114746,
},
["Wascally Werming: Grab Root Vegetable"] = {
114747,
},
["Chi-Ji Despair Beam Effect"] = {
114748,
},
["Wascally Werming: Eat Root Vegetable"] = {
114749,
},
["Chi-Ji Despair Beams Trigger"] = {
114750,
},
["神效治疗药水"] = {
114752,
},
["亵渎油膏"] = {
114761,
127562,
},
["转化：河心石"] = {
114766,
},
["转化：荒玉"] = {
114767,
},
["神效法力药水"] = {
114775,
},
["转化：朱砂玛瑙"] = {
114776,
},
["转化：皇紫晶"] = {
114777,
},
["转化：日曜石"] = {
114778,
},
["幸运药水"] = {
114779,
135855,
},
["转化：活化钢"] = {
114780,
},
["转化：源钻"] = {
114781,
},
["转化：延极锭"] = {
114783,
},
["转化：源红石"] = {
114784,
},
["召唤图弗"] = {
114788,
},
["弱者的泪水"] = {
114791,
},
["熊猫人斜掠"] = {
114796,
},
["蚁酸药剂"] = {
114800,
124293,
124294,
124295,
124934,
},
["舞空脚"] = {
114805,
},
["炙炎拳"] = {
114807,
},
["Shen-zin Su's Turtle Head Emerged"] = {
114825,
},
["Cancel Uniform"] = {
114839,
},
["Round 'Em Up: Flavor Yak Rope Channel"] = {
114840,
255536,
},
["绝望召唤效果"] = {
114850,
},
["Exploding Shot Ground Impact"] = {
114853,
},
["Call of Despair Target Picker [DNT]"] = {
114856,
},
["Exploding Shot Ground"] = {
114861,
},
["爆破弹药"] = {
250771,
250772,
},
["蛮力药水"] = {
114874,
},
["燃料桶"] = {
114875,
},
["Archery Target Dummy Ride Vehicle"] = {
114878,
},
["鹰爪之击"] = {
114881,
},
["Quest Turn-In"] = {
114883,
},
["See Shen-zin Su's Turtle Head Emerged"] = {
114885,
},
["See Shen-zin Su's Turtle Head Emerge"] = {
114888,
},
["See Shen-zin Su's Turtle Head Look Left"] = {
114892,
},
["石壁"] = {
164597,
166584,
169732,
395871,
},
["Launch Quest - Yakity Yak"] = {
114895,
117769,
},
["General Trigger to Shen-zin Su + Talk Anim 0"] = {
114898,
},
["结束荣誉之战"] = {
114901,
},
["Flame Thrower Cosmetic"] = {
114902,
},
["奔跑"] = {
114907,
1254165,
1254166,
1254167,
},
["猛虎之速"] = {
114909,
},
["Chow Farmstead: Area Trigger Farmer Chow Talk Controller Aura"] = {
114912,
},
["Breakin' Stuff"] = {
114914,
},
["虚空风暴"] = {
187250,
187254,
188537,
188551,
188558,
188561,
189893,
239969,
258515,
258583,
260325,
260326,
426819,
427353,
427354,
},
["Serpent's Spine Post Apacolypse"] = {
114926,
},
["Cosmetic Earthquake (10s)"] = {
114928,
},
["鼓胀酒雾"] = {
114929,
},
["气泡酒雾"] = {
114931,
},
["发酵酒雾"] = {
114932,
},
["泡沫酒雾"] = {
114933,
119418,
},
["碳酸酒雾"] = {
114934,
},
["粗麻熏香意志"] = {
114935,
},
["Player Farm - Plot 1 Guardian Aura"] = {
114937,
},
["Player Farm - Plot 2 Guardian Aura"] = {
114938,
},
["治疗之潮"] = {
127942,
143477,
143478,
145556,
145557,
146726,
146755,
270495,
270496,
},
["Freeze Anim (Ready 2H)"] = {
114946,
},
["Freeze Anim (Ready 2HL)"] = {
114947,
},
["尸体堆"] = {
114951,
},
["点燃熏香"] = {
114957,
442244,
1270474,
1271538,
1271548,
1300835,
},
["Freeze Anim (Combat Wound)"] = {
114958,
},
["Freeze Anim (Stun)"] = {
114959,
},
["气泡爆炸"] = {
114965,
},
["Player Farm - Tutorial Quest - Getting the Seeds"] = {
114968,
},
["A Zandalari Troll?: Soulraiser's Channel"] = {
114970,
},
["Tiger Bomb Target Picker"] = {
114981,
},
["点火"] = {
252241,
256927,
256931,
256932,
256963,
256973,
256978,
257076,
396954,
},
["召唤蚀心之怨"] = {
115002,
},
["猢狲之怒"] = {
115006,
},
["真气突"] = {
115008,
118600,
118601,
119085,
119539,
},
["专注能量"] = {
115009,
115433,
116829,
295246,
295248,
295251,
295252,
299335,
299337,
},
["憎恨之握"] = {
115010,
},
["拾取运货人的货物"] = {
115011,
},
["Packer Interact"] = {
115012,
},
["沼泽蛮击"] = {
115013,
},
["致命孢子"] = {
115016,
},
["沼地毒气"] = {
116560,
},
["充能之触"] = {
115020,
1236132,
1236161,
1236277,
1241242,
},
["灌油"] = {
117812,
117814,
},
["坐骑形态"] = {
115034,
},
["Golden Verming Caught"] = {
115038,
},
["撼地一击"] = {
115039,
},
["猢狲打击"] = {
115041,
},
["Mogujia: Area Trigger Bao Jian Talk Controller Aura"] = {
115042,
},
["Player Farm - Tutorial Quest - Harvest"] = {
115047,
},
["Player Farm - Tutorial Quest - General Trigger to Yoon"] = {
115049,
},
["Great Wall Boss 3 Add Spawn Periodic Effect"] = {
115051,
},
["Great Wall Boss 3 Add Spawn Periodic Trigger"] = {
115052,
},
["Player Farm - Tutorial Despawn Growing Cabbages"] = {
115053,
},
["狼吞虎咽"] = {
115054,
115056,
126924,
126925,
159175,
175112,
312329,
388248,
1306226,
1306227,
1306307,
1306330,
},
["易爆"] = {
153714,
180456,
180603,
181362,
217705,
220156,
237720,
246892,
378125,
412653,
469987,
1273104,
1273124,
1273302,
1273303,
1303019,
1303027,
1303031,
},
["闪电陈酿冲击"] = {
115058,
},
["Player Farm - Tutorial Summon Ripe Cabbage"] = {
115061,
},
["收割易种型绿色卷心菜"] = {
115063,
},
["Player Farm - Tutorial Crop Loot - Tutorial Cabbage"] = {
115067,
},
["瞬间爆炸"] = {
115068,
},
["A Zandalari Troll?: Ribbon of Souls Fountain"] = {
115071,
},
["移花接木"] = {
135306,
135307,
135441,
322102,
322104,
},
["闪电陈酿打击"] = {
115075,
},
["分筋错骨"] = {
115078,
173342,
357768,
},
["轮回之触"] = {
115080,
124490,
131766,
229980,
290521,
320863,
322109,
322111,
325095,
325215,
341356,
341458,
344360,
344361,
1221031,
},
["凶猛爪击"] = {
115083,
},
["Mount Speed Mod: 40% Ground Speed"] = {
115084,
},
["Player Farm - Criteria Debug - 00 All Untilled Soil"] = {
115089,
},
["在恐惧中抽打"] = {
115093,
},
["Summon Manifestation of Fear"] = {
115094,
},
["虹吸水流"] = {
115097,
124667,
},
["真气波"] = {
450380,
450391,
},
["Blanche's Boomer Brew Power Button"] = {
115101,
},
["Summon Shazboodle Exposition 001"] = {
115102,
},
["Summon Experienced Guide"] = {
115115,
},
["复活堕落的十字军"] = {
115139,
},
["Creature Spawner - Flying Mantids"] = {
115141,
115142,
},
["Panda Archer Instakill Flying Mantid"] = {
115146,
128514,
},
["召唤灌魔幽灵"] = {
115147,
},
["Summon Spirits Visual Periodic"] = {
115149,
},
["召唤鬼魂效果"] = {
115150,
},
["灌魔幽灵"] = {
115157,
},
["回旋切"] = {
115160,
115161,
},
["Permanent Feign Death (Drowned Anim Kit + Stun)"] = {
115162,
},
["腐蚀之水"] = {
115165,
117217,
117227,
239503,
},
["See Momo at Serpent's Spine"] = {
115171,
},
["动如脱兔"] = {
115173,
},
["抚慰之雾"] = {
260170,
344239,
},
["禅悟冥想"] = {
328682,
},
["Taxi Spline - Serpent's Spine to VotFW"] = {
115177,
},
["轮回转世"] = {
124546,
157202,
217702,
},
["墨墨出现"] = {
115179,
},
["迷醉酒雾"] = {
115180,
116330,
118022,
},
["爪击连攻"] = {
115183,
},
["恐惧之球"] = {
115188,
115211,
},
["Force Cast See Momo"] = {
115200,
},
["Monkey Idol Ritual Beam"] = {
115201,
115572,
115699,
},
["壮胆酒"] = {
115203,
120954,
122498,
201318,
243435,
292300,
325208,
388917,
458604,
},
["牺牲猢狲萨满"] = {
115206,
115256,
115257,
},
["Force Cast See Jade Serpent Ride"] = {
115207,
},
["Monkey Idol: Summon Hozen 001"] = {
115208,
},
["挑筋"] = {
115217,
},
["Hydrolance Precast"] = {
115220,
},
["Summon Refugee"] = {
115221,
115223,
115230,
115267,
115285,
},
["不知所踪"] = {
115226,
},
["水流长枪预制置顶"] = {
115227,
},
["Sha Trash Visual"] = {
115228,
},
["水流长枪预制置底"] = {
115229,
},
["Monkey Idol Impact"] = {
115235,
},
["灌魔僵尸"] = {
115239,
115249,
115250,
},
["Void Shield Charge 1"] = {
115241,
},
["Void Shield Charge 2"] = {
115242,
},
["Void Shield Charge 3"] = {
115243,
},
["Player Farm - Despawn Crop"] = {
115244,
},
["Shadow Shield Charge 1"] = {
115245,
},
["Shadow Shield Charge 2"] = {
115246,
},
["Shadow Shield Charge 3"] = {
115247,
},
["腐蚀恐虫"] = {
115248,
},
["Monkey Idol: Explode Idol 002"] = {
115251,
},
["Monkey Idol: Explode Idol 003"] = {
115252,
},
["Spawn Visual"] = {
115253,
180976,
254267,
254273,
349138,
388314,
},
["Empower Zombie Transform"] = {
115258,
},
["Monkey Idol: Summon Hozen 002"] = {
115260,
},
["Monkey Idol: Summon Hozen 003"] = {
115261,
},
["吞噬幼体"] = {
115263,
115280,
420035,
420060,
},
["Spear Fish - Miss"] = {
115264,
},
["Caravan Cart Start Trigger"] = {
115265,
},
["迷魅"] = {
281875,
},
["失落灵魂容器"] = {
115272,
},
["牛车木桶"] = {
115283,
},
["豪能酒"] = {
115288,
173377,
422031,
},
["Emerge From Snow - Kun Lai"] = {
115293,
},
["法力茶"] = {
115294,
115867,
115869,
173330,
197908,
459636,
},
["金钟罩"] = {
115295,
128849,
171452,
173343,
263060,
263063,
272880,
},
["放逐灵魂"] = {
115299,
115304,
},
["Creature - Fire Lotus Incense"] = {
115300,
},
["The Show Must Go On!: Surge Visual"] = {
115301,
},
["Quilen Freeze Standing Anim Kit"] = {
115302,
116412,
118468,
},
["Challenge Accepted: See Invis 15 Aura"] = {
115303,
},
["铁骨酒"] = {
115308,
322119,
},
["被放逐的灵魂"] = {
115309,
},
["还魂术"] = {
356722,
},
["召唤青龙雕像"] = {
395487,
},
["召唤玄牛雕像"] = {
115315,
163178,
},
["Despawn All Passengers"] = {
115318,
},
["Player Farm - Tutorial Area Aura"] = {
115322,
},
["甩尾拍击"] = {
115326,
131626,
},
["Player Farm - Tutorial Summon Untilled Soil"] = {
115327,
},
["Player Farm - Tutorial Summon Parched Cabbage"] = {
115329,
},
["Player Farm - Tutorial Summon Tilled Soil"] = {
115331,
},
["Player Farm - Tutorial Summon Growing Cabbage"] = {
115333,
},
["Summon Ji"] = {
115335,
115336,
115494,
117597,
},
["Summon Jojo"] = {
115337,
115338,
115495,
},
["Ping Jaluu"] = {
115342,
},
["Summon Mandori Gate NPCs"] = {
115343,
},
["Trigger Mandori Gate NPCs"] = {
115345,
},
["Trigger Pei-Wu Gate NPCs"] = {
115346,
},
["移动速度降低"] = {
115348,
115349,
},
["Summon Pei-Wu Gate NPCs"] = {
115351,
},
["艾莎守护光环"] = {
115352,
},
["Ji Guardian Aura"] = {
115353,
},
["Jojo Guardian Aura"] = {
115354,
},
["野性爪击"] = {
115355,
385824,
},
["风切"] = {
115356,
115357,
1223950,
},
["Summon Mogu Assassin"] = {
115359,
115384,
},
["副手风切"] = {
115360,
},
["In Tents Channeling: Shield Generator"] = {
115367,
},
["叉鱼"] = {
430036,
430037,
430039,
},
["安静自杀"] = {
115372,
149421,
177623,
186875,
204576,
241441,
241442,
245885,
257510,
257511,
257520,
257521,
257523,
257524,
258045,
258046,
265245,
265246,
283087,
283089,
290407,
291103,
291104,
291259,
291260,
298149,
325159,
328036,
328041,
331371,
339099,
344817,
346363,
349877,
349878,
349897,
352307,
352313,
352314,
361529,
361530,
361637,
362335,
362340,
362923,
363745,
363747,
366579,
373122,
373125,
456524,
1245160,
1245162,
1249819,
1250955,
1256755,
1256758,
1289091,
},
["Player Farm - Criteria Debug - All Tutorial Untilled"] = {
115383,
},
["Tutorial Tended"] = {
115387,
},
["啄击"] = {
115388,
119594,
121908,
134537,
162921,
171186,
222179,
229126,
255975,
256498,
258823,
265347,
316974,
331044,
331046,
340798,
355664,
377344,
392322,
394628,
429803,
1243939,
1244958,
1250996,
1264402,
},
["刺鲤鱼死亡"] = {
115389,
},
["Player Farm - Criteria Debug - All Tutorial Parched"] = {
115390,
},
["Player Farm - Criteria Debug - All Tutorial Growing"] = {
115391,
},
["Summon Mogu Marauder"] = {
115395,
},
["真气升腾"] = {
115396,
},
["玄牛酒"] = {
115399,
},
["Summon Mogu Deathcaller"] = {
115400,
},
["季禄的马车补给品"] = {
115402,
},
["Cancel Necrotic Pact"] = {
115406,
},
["暗影帘幕"] = {
115407,
},
["Shadow Curtain Stalker Cosmetic"] = {
115409,
},
["狂风之力"] = {
261825,
263776,
263777,
263778,
263779,
273484,
273535,
376467,
376475,
376755,
376760,
376767,
451580,
1276798,
1289059,
1292460,
1315239,
1327777,
},
["Trigger Hermit Hut NPCs"] = {
115420,
},
["山泽灵魂幻影"] = {
115423,
115434,
115439,
},
["Summon He Softfoot"] = {
115424,
},
["Summon Mandori Door"] = {
115426,
},
["Krastinovian Achievement Spell"] = {
115427,
},
["Focus Energy Aura Canceller"] = {
115429,
},
["Cosmetic - Red Arrow"] = {
115431,
},
["Summon Pei-Wu Door"] = {
115435,
},
["狂野顺劈斩"] = {
115436,
265019,
},
["洞穴入口"] = {
115441,
},
["Mandori Gate Entrance Credit"] = {
115442,
},
["Pei-Wu Gate Entrance Credit"] = {
115443,
},
["Lilian Voss Achievement Spell"] = {
115444,
},
["季禄的马车"] = {
115445,
},
["释放老波波"] = {
115452,
116424,
},
["It Does You No Good In The Keg: Holding 8 Kegs"] = {
115454,
},
["It Does You No Good In The Keg: Holding 6 Kegs"] = {
115461,
},
["It Does You No Good In The Keg: Holding 4 Kegs"] = {
115462,
},
["Summon Mogu Executioner"] = {
115818,
115819,
115820,
115822,
},
["It Does You No Good In The Keg: Holding 2 Kegs"] = {
115463,
},
["疗伤珠"] = {
128822,
128825,
128826,
128828,
224863,
386057,
},
["召唤季禄的马车"] = {
115468,
},
["乘上不眠车队的篷车"] = {
115475,
},
["恶毒引导"] = {
115482,
},
["被感染！"] = {
115483,
},
["Player Farm - Summon Infested Green Cabbage"] = {
115484,
},
["摆动"] = {
115489,
203324,
203325,
},
["Player Farm - Summon Wiggling Green Cabbage"] = {
115490,
},
["Summon Hermit Hut NPCs"] = {
115491,
},
["In Tents Channeling: Jilvici Fire Beam"] = {
115499,
},
["采摘不安分的农作物"] = {
115503,
203311,
},
["烈焰投掷者"] = {
115506,
},
["闪雷拳"] = {
455250,
},
["山泽灵魂陷阱"] = {
117741,
},
["释放土地精"] = {
115512,
},
["Player Farm - Wiggling Demon Ping"] = {
115513,
},
["召唤季禄的牦牛"] = {
115514,
},
["多刺的河豚死亡"] = {
115516,
},
["夺魂跳跃"] = {
115517,
115521,
},
["Player Farm - Summon Voracious Virmen"] = {
115518,
},
["摆动效果"] = {
115520,
},
["狂乱鬼灵"] = {
115523,
115524,
115542,
115570,
},
["Wiggling Trigger Aura"] = {
115525,
},
["Summon Ji-Lu's Yak 2"] = {
115526,
},
["多刺的河豚逃跑"] = {
115527,
},
["钉网"] = {
115534,
138142,
},
["Cosmetic - Ball & Chain"] = {
115533,
},
["召唤魔古伏击者"] = {
115538,
},
["Pandaren Prisoners: Interaction Spell"] = {
115540,
},
["牦牛出发"] = {
115541,
},
["嚎镇八方"] = {
115546,
116189,
118635,
173338,
196727,
202517,
204181,
},
["炸药桶"] = {
146981,
149330,
149338,
156283,
246893,
1223744,
1232846,
},
["魁麟之怒"] = {
115561,
},
["踢猴子"] = {
115562,
},
["Player Farm - Wiggling Crop Complete Script Cast"] = {
115563,
},
["Despawn Visual"] = {
115564,
187968,
201956,
},
["Player Farm - Wiggling Crop Complete"] = {
115566,
},
["Monkey Idol: Explode Idol 004"] = {
115567,
},
["Explode Statue Demon Creator Forcecast"] = {
115568,
},
["Player Farm - Crop Appears Poof"] = {
115571,
},
["Summon Shado-Pan Scout"] = {
115577,
},
["钢铁闪耀"] = {
115579,
115581,
115582,
115614,
115615,
115616,
115617,
115627,
115629,
268352,
268355,
268356,
268357,
268359,
268373,
268408,
},
["Creature - Snow Visual on Cart"] = {
115584,
},
["Trigger Snow Visual"] = {
115585,
},
["发射朋友"] = {
115587,
},
["Player Farm - Summon Alluring Cabbage"] = {
115589,
},
["Summon Mantid Colossus"] = {
115590,
},
["守护迷人的农作物"] = {
115591,
},
["跳蚤之内"] = {
115592,
},
["Player Farm - Summon Swooping Plainshawk"] = {
115594,
},
["Player Farm - Alluring Demon Ping"] = {
115595,
},
["Player Farm - Alluring Crop Complete Script Cast"] = {
115596,
},
["Player Farm - Alluring Crop Complete"] = {
115597,
},
["狠狠打击魔古"] = {
115600,
},
["召唤猢狲斗士"] = {
115601,
},
["The Savior of Stoneplow: Bug Death"] = {
115603,
},
["The Savior of Stoneplow: Eye Injury"] = {
115608,
},
["Summon the Other Shazboodle"] = {
115609,
},
["潮雾飞扑"] = {
115619,
115620,
},
["处理水流"] = {
115622,
},
["错筋"] = {
115623,
},
["Jin'yu Corpse Cosmetic"] = {
115624,
},
["防御削弱"] = {
115630,
137683,
159709,
167179,
},
["精通：组合拳"] = {
115636,
},
["Unstable Energy Cosmetic"] = {
115637,
},
["垂涎三尺"] = {
115639,
441517,
441519,
},
["杀戮盛宴"] = {
115642,
115643,
},
["CSA Area Trigger Dummy Timer Aura, Self"] = {
115644,
118501,
},
["Launch Quest - Silverback Payback"] = {
115653,
},
["刀锋之牙"] = {
115656,
115657,
126922,
170373,
},
["波浪"] = {
115658,
213360,
},
["Barrels of Fun: Explosion Check"] = {
115659,
},
["香料喷洒"] = {
115660,
},
["绿石碎片"] = {
115661,
115662,
115663,
117761,
117762,
},
["Barrels of Fun: Eastern Oil Rig Kill Credit"] = {
115669,
},
["Monkey Idol: Abandon"] = {
115671,
},
["动物柱形武器"] = {
115672,
},
["无边定罪"] = {
115675,
},
["冲刺打击"] = {
115676,
115704,
115735,
115736,
115739,
115769,
120789,
120794,
120800,
120807,
120813,
122329,
122519,
122520,
220470,
220471,
261528,
261529,
351567,
433821,
},
["龙吟击"] = {
115680,
},
["Barrels of Fun: Oil Gusher"] = {
115683,
},
["Barrels of Fun: Eastern Oil Rig Cosmetic Aura"] = {
115684,
},
["Barrels of Fun: Cosmetic Phasing Area Check"] = {
115685,
},
["Monkey Idol: Abandon 2"] = {
115686,
},
["Barrels of Fun: Southern Oil Rig Cosmetic Aura"] = {
115688,
},
["Barrels of Fun: Western Oil Rig Cosmetic Aura"] = {
115690,
},
["打包运货人的包裹"] = {
115711,
},
["漂流"] = {
115716,
115841,
116032,
},
["Rafting Visual, Basic"] = {
115720,
},
["魔古的眼泪"] = {
115724,
},
["Player Farm - Summon Plump Green Cabbage"] = {
115726,
},
["反射：闪电之拳"] = {
115730,
118302,
},
["昏晕拳"] = {
115734,
},
["Summon Packless Packer"] = {
115737,
},
["矛之魂"] = {
115740,
},
["盾之魂"] = {
115741,
},
["杖之魂"] = {
115742,
},
["拳之魂"] = {
115743,
},
["醉酒争吵"] = {
115744,
},
["坚固的石头"] = {
115745,
},
["蹒跚"] = {
115747,
215655,
320480,
327029,
409599,
410699,
},
["Packless Packer Check"] = {
115749,
},
["旋风腿"] = {
115753,
115754,
},
["补给品弹幕"] = {
115759,
115805,
115806,
116066,
},
["猢狲海盗帽"] = {
115762,
},
["暗影伏击"] = {
115763,
115765,
192428,
192431,
192432,
192439,
325245,
333353,
333442,
333443,
333444,
361189,
361191,
1272283,
},
["魔能鞭笞"] = {
119913,
188011,
188125,
213447,
},
["真实形态"] = {
115771,
115791,
115792,
115827,
115828,
115829,
151334,
419661,
},
["锯齿之刃"] = {
115773,
},
["没有包裹的土地精"] = {
115777,
},
["Rafting Visual, Raccoon"] = {
115779,
},
["眼棱爆炸"] = {
119911,
174492,
174493,
174494,
},
["Packless Packer pack ping"] = {
115783,
},
["Packless Packer pack ping aura"] = {
115784,
},
["制作生锈的洒水壶"] = {
115785,
},
["Barrels of Fun: Lit Fuse"] = {
115786,
},
["Sherp it Up Credit"] = {
115787,
},
["诡计"] = {
115788,
115809,
115812,
115813,
115814,
115816,
115825,
115826,
126750,
126751,
126752,
1285692,
},
["制造优质杀虫剂"] = {
115794,
},
["Barrels of Fun: Southern Oil Rig Kill Credit"] = {
115795,
},
["Barrels of Fun: Western Oil Rig Kill Credit"] = {
115796,
},
["致死之伤"] = {
115804,
201075,
201091,
213667,
246249,
378782,
410497,
1261062,
},
["补给品弹幕冲击"] = {
115807,
115880,
115883,
},
["Sherpen Packages Ping"] = {
115810,
},
["废灵壁垒"] = {
156803,
163612,
183126,
183131,
264422,
462846,
462847,
462856,
},
["Cart Cap"] = {
115815,
115904,
116488,
116490,
116491,
116492,
},
["捅刺"] = {
115821,
},
["干枯"] = {
115824,
143566,
251787,
338137,
},
["拯救永宝"] = {
115835,
},
["雌猩猩发飙"] = {
115838,
},
["Summon Yombo Companion"] = {
115839,
},
["Yombo Rescue Credit"] = {
115845,
},
["Easterly Rest: Area Trigger Shademaster Kiryn Talk Controller Aura"] = {
115847,
},
["Forcecast Yombo Rescue Credit"] = {
115849,
},
["银角之速"] = {
115850,
},
["蓝晶石化"] = {
115852,
115861,
115864,
131268,
},
["Yombo Yak: General Trigger to Yombo 01"] = {
115854,
},
["拔草！"] = {
115857,
},
["Player Farm - Summon Stubborn Weed"] = {
115858,
},
["Stubborn Periodic Trigger"] = {
115863,
},
["Cosmetic - Sit Chair High (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
115865,
},
["Summon Kamu"] = {
115872,
},
["盛怒决心"] = {
115876,
},
["完全石化"] = {
115877,
125091,
210138,
},
["贪婪的小蜘蛛"] = {
115878,
115881,
115884,
},
["杂草难除"] = {
115894,
282831,
},
["焚火之引"] = {
115895,
115896,
},
["Yak Herd Quest Credit"] = {
115897,
},
["Forcecast Yak Herder Credit"] = {
115898,
},
["矿车控制"] = {
115900,
},
["Summon White Tiger"] = {
115901,
},
["白虎之怒"] = {
115903,
},
["Despawn Area Triggers"] = {
115905,
124044,
138175,
144200,
165609,
170844,
171034,
172595,
276861,
},
["清理土壤"] = {
115906,
},
["神龛庇护"] = {
115908,
117750,
117751,
},
["反射罩"] = {
115911,
115972,
},
["四风的智慧"] = {
115916,
},
["Travel Incense: Summon Incense"] = {
115919,
},
["Sha-Infested Yaungol: Sha-Infested"] = {
115920,
},
["Snatch Master's Flame Say Trigger"] = {
115930,
},
["Chomp Chomp Chain"] = {
115938,
},
["野兽顺劈"] = {
115939,
118455,
118459,
268877,
433984,
433998,
},
["恶毒咆哮"] = {
115949,
},
["捕杀"] = {
115957,
},
["踩踏被占据的土壤"] = {
115961,
},
["Player Farm - Summon Squatting Virmen"] = {
115963,
},
["强力魔精"] = {
115964,
},
["保护幼崽"] = {
115965,
115968,
240369,
240370,
},
["Player Farm - Occupied Demon Ping"] = {
115966,
},
["Player Farm - Occupied Soil Complete Script Cast"] = {
115967,
},
["Player Farm - Summon Occupied Soil"] = {
115969,
},
["Player Farm - Occupied Soil Complete"] = {
115970,
},
["受到保护"] = {
115971,
210600,
221484,
},
["猫爪攻击"] = {
115973,
},
["Player Farm - Summon Smothered Cabbage"] = {
115975,
},
["青龙之怒"] = {
115976,
},
["杂草丛生"] = {
115977,
},
["荆棘迸射"] = {
115981,
115983,
115984,
117773,
},
["Player Farm - Summon Encroaching Weed"] = {
115985,
},
["碎玉闪电"] = {
117959,
123333,
131576,
209181,
},
["Player Farm - Reverse Cast Summon Encroaching Weed"] = {
115987,
},
["粉碎咆哮"] = {
146897,
147204,
175209,
176604,
},
["Player Farm - Smothered Crop Complete"] = {
115991,
},
["拔除无用的杂草"] = {
115992,
},
["胡萝卜大门"] = {
116005,
},
["青玉石化"] = {
116006,
116008,
116009,
125410,
131269,
},
["雷拳之怒"] = {
116013,
242387,
392985,
393565,
},
["震中"] = {
116018,
142552,
},
["Damage Self 30k"] = {
116020,
},
["Damage Self 100k"] = {
116021,
},
["Damage Self 10k"] = {
116022,
},
["Grummle Threat Nuke"] = {
116028,
},
["Grummle Threat Nuke Aura"] = {
116029,
},
["Grummle Ambusher Threat Nuke"] = {
116030,
},
["Grummle Ambusher Threat Nuke Aura"] = {
116031,
},
["Rafting Visual, Bombs & Fishing Barrel"] = {
116035,
},
["红玉石化"] = {
116036,
116038,
116044,
131270,
},
["Player Farm - Summon Wild Green Cabbage"] = {
116037,
},
["紫晶石化"] = {
116057,
116060,
116063,
131255,
},
["啮咬"] = {
116069,
},
["Big Monkey Idol Impact"] = {
116072,
},
["显摆"] = {
116073,
306638,
306668,
},
["怒吼"] = {
116075,
},
["Summon Rokko"] = {
116083,
},
["藤蔓猛击"] = {
116084,
},
["Control Visual (Horde)"] = {
116085,
430220,
},
["Control Visual (Alliance)"] = {
116086,
430221,
},
["牦牛熏香"] = {
116088,
},
["召唤玄牛"] = {
116090,
142712,
},
["玄牛之力"] = {
116091,
443110,
443112,
},
["转生"] = {
116092,
117032,
},
["Yak Incense (lit)"] = {
116093,
},
["金刚震"] = {
116095,
116706,
},
["The Hozen King: Summon Tassle"] = {
116101,
},
["The Hozen King: Summon Yakshoe 02"] = {
116102,
},
["The Hozen King: Summon Rabbitsfoot 01"] = {
116103,
},
["The Hozen King: Summon Exposition Controller"] = {
116104,
},
["The Hozen King: Summon Actors"] = {
116106,
},
["Player Farm - Wild Crop Dominated"] = {
116109,
},
["Player Farm - Wild Crop Complete"] = {
116110,
},
["The Hozen King: Summon Chomp Chomp"] = {
116112,
},
["地精渔业炸弹冲击"] = {
116113,
},
["The Hozen King: Chomp Chomp Credit"] = {
116115,
},
["Player Farm - Summon Runty Green Cabbage"] = {
116116,
},
["矮小"] = {
116117,
},
["Runty Crop Jump Proc Trigger"] = {
116118,
},
["抓矮小的农作物"] = {
116119,
},
["Runty Crop Complete"] = {
116120,
},
["Runty Crop Cleanup Aura"] = {
116137,
},
["Holed Up: Cosmetic Phasing Area Check"] = {
116138,
},
["血性之怒"] = {
116140,
127953,
127955,
127956,
148295,
},
["Runty Crop Complete Script Cast"] = {
116141,
},
["Holed Up: Summon Jin Warmkeg"] = {
116145,
},
["Holed Up: Jin Warmkeg Aura"] = {
116146,
},
["Holed Up: Summon Mayor Firebough"] = {
116147,
},
["Holed Up: Summon Old Lady Fung"] = {
116149,
},
["Houndmaster Base Vehicle Record"] = {
116152,
},
["仙灵之力"] = {
116153,
},
["闪电之拳"] = {
116200,
116225,
116283,
116292,
118533,
118570,
},
["Runty Crop Boss Whisper"] = {
116159,
},
["灵魂越界"] = {
242866,
245249,
253032,
255441,
255442,
373025,
373026,
373033,
413771,
413772,
},
["Runty Visual: Cabbage"] = {
116165,
},
["Small Dust Puff"] = {
116169,
},
["Dog Reposition 1"] = {
116171,
},
["泡沫"] = {
116178,
116179,
},
["Summon Child 1"] = {
116190,
116196,
163602,
},
["Summon Child 2"] = {
116191,
116197,
163603,
},
["剧毒之雾"] = {
116193,
116194,
117778,
},
["Summon Child 3"] = {
116201,
163604,
},
["Player Farm - Summon Tangled Green Cabbage"] = {
116215,
},
["窒息之雾"] = {
278823,
},
["CSA Area Trigger Dummy Timer Aura A"] = {
116219,
127973,
131599,
131654,
137519,
194571,
},
["CSA Area Trigger Dummy Timer Aura B"] = {
116220,
127974,
131600,
138041,
},
["CSA Area Trigger Dummy Timer Aura C"] = {
116221,
127975,
138053,
},
["猎犬顺劈"] = {
116222,
},
["青玉碎片"] = {
134416,
},
["撕咬之牙"] = {
116224,
357938,
},
["投掷战利品"] = {
116226,
117995,
},
["Dog Reposition 2"] = {
116229,
},
["藤蔓光束"] = {
116236,
203320,
},
["Despawn Summons"] = {
116237,
118263,
207301,
208217,
230899,
230978,
239634,
256020,
259334,
267582,
304458,
305417,
358286,
},
["拽开藤蔓"] = {
116242,
203318,
},
["Reverse Cast Tanglevine Beam"] = {
116243,
},
["Tangled Crop Complete"] = {
116248,
},
["希望之翼"] = {
116252,
116253,
116254,
},
["憎恨之刺"] = {
116255,
116256,
},
["Yeast Spawn Cosmetic"] = {
116259,
},
["BLACKSMITHING TEMPLATE"] = {
116266,
},
["Golden Verming Achievement Spell"] = {
116270,
},
["Clinger Achievement Spell"] = {
116271,
},
["灵魂剥离"] = {
116274,
180435,
337667,
337668,
337670,
337671,
337672,
337673,
337674,
337675,
337676,
},
["Smash! Achievement Spell"] = {
116286,
},
["Finale Completion Phase"] = {
116289,
116290,
135820,
},
["苦痛"] = {
356383,
357230,
362194,
},
["Flag Control Visual"] = {
116296,
},
["Hopling Despawner"] = {
116299,
},
["Summon Leven Dawnblade"] = {
116306,
},
["Player Farm - Plots 5-8"] = {
116309,
},
["Player Farm - Summon Plot 3"] = {
116310,
},
["Player Farm - Summon Plot 4"] = {
116311,
},
["Player Farm - Summon Plot 5"] = {
116314,
},
["Player Farm - Summon Plot 6"] = {
116315,
},
["Player Farm - Summon Plot 7"] = {
116316,
},
["Horde Hub Swap Scene"] = {
116317,
},
["Golden Verming Cosmetic"] = {
116320,
},
["Monkey Idol: Statue 1 Destroyed"] = {
116326,
},
["Monkey Idol: Idol Status Check"] = {
116327,
},
["Player Farm - Plot 3 Guardian Aura"] = {
116331,
},
["Player Farm - Plot 4 Guardian Aura"] = {
116332,
},
["Player Farm - Plot 5 Guardian Aura"] = {
116333,
},
["Player Farm - Plot 6 Guardian Aura"] = {
116334,
},
["Player Farm - Plot 7 Guardian Aura"] = {
116336,
},
["Nahassa Injured Anim"] = {
116342,
},
["热疫撕咬"] = {
116343,
},
["雷声滚滚"] = {
116345,
},
["Player Farm - Plots 9-12"] = {
116347,
},
["垂死"] = {
116348,
208394,
208396,
384640,
436197,
},
["收集长矛"] = {
116350,
116353,
},
["Master Plow Effect - Untilled Soil"] = {
116358,
},
["Plow Charge Trigger"] = {
116359,
},
["Monkey Idol: Statue 2 Destroyed"] = {
116360,
},
["Monkey Idol: Statue 3 Destroyed"] = {
116361,
},
["极速奥能"] = {
116364,
},
["Boss Emote - PH"] = {
116368,
},
["召唤瘦弱的鲤鱼"] = {
116369,
},
["Monkey Idol: Statue 5 Destroyed"] = {
116370,
},
["猢狲垂钓"] = {
116371,
},
["Carrying a Fish"] = {
116375,
129722,
},
["Packless Packer Cleanup"] = {
116400,
},
["Trigger Snow Visual (Off)"] = {
116402,
},
["The Show Must Go On!: Fire Rockets"] = {
116407,
},
["扔鱼"] = {
116408,
},
["Forcecast Attack Me"] = {
116419,
},
["Physical Proc Trinket"] = {
116420,
},
["Meditation Timer Bar"] = {
116421,
},
["Trinket Buff 1"] = {
116422,
},
["Hozen Scavenging Idle"] = {
116425,
},
["施法者饰品"] = {
116426,
},
["Healer Proc Trinket"] = {
116427,
},
["Spell DPS Proc Trinket"] = {
116428,
},
["吟蛩徽章"] = {
116431,
117642,
},
["Singing Cricket Medallion"] = {
116432,
},
["Grove Viper Medallion"] = {
116435,
},
["林地毒蛇徽章"] = {
116436,
117643,
},
["Coral Adder Medallion"] = {
116437,
},
["珊瑚蝮蛇徽章"] = {
116438,
117644,
},
["The Show Must Go On!: Cannon A Aura"] = {
116440,
},
["The Show Must Go On!: Cannon A Kill Credit"] = {
116442,
},
["The Show Must Go On!: Reset Cannon Animation"] = {
116443,
},
["The Show Must Go On!: Cannon B Aura"] = {
116444,
},
["The Show Must Go On!: Cannon B Kill Credit"] = {
116445,
},
["The Show Must Go On!: Cannon C Aura"] = {
116446,
},
["The Show Must Go On!: Cannon C Kill Credit"] = {
116447,
},
["火酒徽章"] = {
116448,
117645,
},
["Flamelager Medallion"] = {
116449,
},
["琥珀蝇雕像"] = {
116450,
117646,
},
["Amberfly Idol"] = {
116451,
},
["珠丝护符"] = {
116452,
117647,
},
["Silkbead Emblem"] = {
116453,
},
["明镜水黾纹章"] = {
116454,
117648,
},
["Mirror Strider Emblem"] = {
116455,
},
["绿掌纹章"] = {
116456,
},
["Greenpaw Emblem"] = {
116457,
},
["生命之芽"] = {
116460,
117650,
},
["Shoots of Life"] = {
116461,
},
["烟玉雕像"] = {
116462,
116463,
117651,
},
["扔鱼Visual"] = {
116465,
129726,
},
["Holed Up: Goo Flow State Wheat Beer"] = {
116466,
},
["Shado-Pan Retreat: Area Trigger Master Chong Talk Controller Aura"] = {
116469,
},
["怒猴图腾"] = {
116470,
},
["Summon Grummle Yak Herd"] = {
116473,
},
["河刃尖刺陷阱"] = {
116474,
},
["试炼完成"] = {
116477,
},
["召唤推车"] = {
116478,
116479,
},
["制造载具"] = {
116480,
160363,
},
["飞扑"] = {
116481,
117700,
125218,
125219,
161222,
161229,
162234,
193592,
193596,
237688,
248829,
248830,
256244,
264208,
264607,
275346,
276108,
277800,
277801,
317370,
317378,
318990,
327458,
327711,
328937,
350019,
350020,
361932,
369422,
369423,
369424,
373636,
374029,
377557,
377579,
393105,
393107,
393116,
393248,
423468,
423470,
444668,
445841,
445850,
446776,
467595,
472695,
1270407,
1314121,
1314122,
1314126,
1314128,
1327662,
},
["篮子爆炸"] = {
116482,
},
["金香蕉FX"] = {
116483,
},
["金色的香蕉"] = {
116485,
},
["骑乘玩家"] = {
116489,
},
["神秘精华"] = {
116497,
},
["飘渺碎片"] = {
116498,
118238,
},
["邪煞水晶"] = {
116499,
},
["放弃试炼"] = {
116502,
},
["投下炸弹"] = {
116503,
},
["为生存而战"] = {
116504,
116506,
},
["充能之瓦"] = {
116505,
116507,
116509,
116542,
116561,
116579,
},
["砍翻土地精"] = {
116511,
},
["Summon Zhi"] = {
116517,
},
["Zhi the Harmonious Aura"] = {
116519,
},
["Summon Golden Lotus Warrior"] = {
116520,
116521,
},
["抛掷木筏"] = {
116528,
},
["稞神牦牛酒"] = {
116532,
},
["猛刺鲨鱼"] = {
116533,
},
["半身覆甲"] = {
116537,
},
["全身覆甲"] = {
116540,
},
["Visual: Punch Shark"] = {
116544,
},
["能量导管"] = {
116598,
116604,
116663,
132265,
154294,
154315,
166168,
177587,
337724,
},
["Clear the Battlements: Spearthrower Spear Cosmetic"] = {
116547,
},
["骨墙"] = {
116549,
},
["充能粉碎"] = {
116550,
116556,
},
["移动滑竿"] = {
116552,
},
["发射高射炮"] = {
116553,
116554,
116555,
},
["关闭能量导管"] = {
116558,
},
["召唤巨魔炸弹"] = {
116564,
},
["闪电长矛"] = {
116570,
116614,
116625,
},
["水黾之佑"] = {
116571,
},
["闪电武器"] = {
116580,
},
["野性火花"] = {
116583,
116586,
116587,
116717,
116784,
116924,
116925,
},
["Old Poot Poot Aura"] = {
116585,
},
["Cosmetic - Hiding Grummle Hat"] = {
116588,
},
["骑乘老波波"] = {
116589,
},
["游学者迷雾"] = {
116590,
},
["Old Poot Poot Aura Ping"] = {
116597,
},
["反应神速"] = {
116600,
},
["Timer Aura to Teleport"] = {
116601,
117755,
},
["Timer Aura to Update"] = {
116603,
},
["巨魔冲锋"] = {
116608,
120942,
},
["爬山"] = {
116609,
},
["电流接地"] = {
116610,
},
["See Lorewalker Mist"] = {
116611,
},
["Swirling Mists Visual"] = {
116613,
},
["Croc Tale: Summon Actor A"] = {
116618,
},
["Croc Tale: Summon Actor B"] = {
116619,
},
["Great Wall Boss 3 Big Add Spawn Periodic Effect"] = {
116620,
},
["Great Wall Boss 3 Big Add Spawn Periodic Trigger"] = {
116621,
},
["Croc Tale: Summon Actor C"] = {
116622,
},
["Croc Tale: Transform to Crocolisk"] = {
116623,
},
["青玉之环"] = {
116624,
116632,
},
["Croc Tale: Transform to Fish"] = {
116626,
},
["Croc Tale: Transform to Shark"] = {
116627,
},
["Croc Tale: Transform to Hozen"] = {
116628,
},
["Croc Tale: Transform to Pandaren"] = {
116629,
},
["Croc Tale: Summon Controller"] = {
116630,
},
["禅院教诲"] = {
116645,
202090,
},
["Shark Ride Grip Aura"] = {
116668,
},
["活血术"] = {
242694,
},
["抓紧"] = {
116671,
269442,
337837,
356151,
},
["鲨鱼扭动"] = {
116672,
},
["造物之能"] = {
116673,
177478,
},
["Energy Cascade Targeting"] = {
116674,
},
["Shark Ride Periodic Energize Trigger"] = {
116679,
},
["Shark Grip Periodic Controller Aura"] = {
116682,
},
["栽种雏菊"] = {
116683,
},
["Keg Bob-Omb!: Treelauncher Spear Cosmetic"] = {
116687,
},
["Water Spout Burst"] = {
116696,
},
["Trigger Random Water Spout"] = {
116697,
},
["赤精的气息"] = {
116701,
},
["Presence of Chi-Ji Aura"] = {
116702,
},
["Cosmetic - Loot Sparkles LARGE (Mod Aura Vision 2)"] = {
116703,
},
["神鹤的蔚蓝之赐"] = {
116704,
},
["切喉手"] = {
116705,
131772,
173320,
209150,
282315,
283774,
},
["神鹤的古铜之赐"] = {
116707,
},
["神鹤的赤红之赐"] = {
116708,
},
["轻盈"] = {
116710,
371741,
371820,
371821,
383088,
394854,
1223722,
},
["引导火焰"] = {
116711,
120784,
406138,
},
["Trinket Buff 2"] = {
116718,
},
["Trinket Buff 3"] = {
116719,
},
["食腐者奖章"] = {
116720,
},
["食腐者符记"] = {
116721,
},
["食腐者勋章"] = {
116722,
},
["拾荒者徽记"] = {
116723,
},
["食腐者徽章"] = {
116724,
},
["闪电崩裂"] = {
123795,
138271,
229471,
242284,
330757,
},
["断牙之怒"] = {
116738,
},
["牺牲土地精"] = {
116758,
},
["幻灭踢！"] = {
116768,
},
["专注防御"] = {
116778,
1259226,
1259254,
1259256,
1259279,
1259288,
},
["USEME"] = {
116780,
},
["Regaining Honor: Zhen's Banner - Player"] = {
116785,
},
["阿克蒙德之火"] = {
116787,
},
["Regaining Honor: Summon Zhen's Banner"] = {
116788,
},
["猢狲伏击"] = {
116792,
},
["猢狲伏击召唤"] = {
116794,
116795,
116796,
},
["赞达拉坐骑"] = {
116797,
116806,
116807,
116884,
},
["骑乘柯山"] = {
116798,
},
["Mark Kafa'goot Deposit"] = {
116799,
},
["AICast: Get Kafa'goot Beans"] = {
116801,
},
["碧玉化身"] = {
116802,
},
["投机打击"] = {
116808,
116809,
274254,
316322,
1217999,
},
["Summon Water Spout"] = {
116810,
},
["磁化护甲"] = {
116815,
117193,
},
["野火灌注"] = {
116817,
116821,
116927,
116929,
271014,
271615,
1252943,
1252947,
1252976,
},
["磁力吸附"] = {
116818,
117195,
},
["被伏击状态"] = {
116820,
},
["Regaining Honor: Zhen's Banner - Humongous"] = {
116828,
},
["古鲁金冲锋"] = {
116830,
116831,
116832,
},
["毁灭之弧"] = {
116835,
117003,
117005,
117006,
124946,
126032,
},
["征服"] = {
126261,
325442,
1224791,
1232503,
1233491,
1299509,
},
["迅如猛虎"] = {
116841,
124009,
},
["香蕉回旋击"] = {
116845,
125311,
125317,
125321,
},
["Rolling Downhill: Quest Accept"] = {
116846,
},
["碧玉疾风"] = {
148187,
163316,
163317,
451505,
},
["运送酒桶炸弹"] = {
116848,
},
["Negative Shark Grip Boss Emote"] = {
116861,
},
["咔啡冲刺"] = {
116863,
1254941,
1277385,
1277388,
},
["咔啡疲惫"] = {
116864,
116952,
},
["咔啡疯狂效果"] = {
116865,
},
["咔啡疯狂"] = {
116866,
116953,
},
["Teach Visual (DNT)"] = {
116882,
},
["更换座位1"] = {
116891,
},
["更换座位2"] = {
116894,
},
["更换座位3"] = {
116895,
},
["更换座位4"] = {
116896,
},
["更换座位5"] = {
116897,
},
["更换座位6"] = {
116898,
},
["更换座位7"] = {
116899,
},
["更换座位8"] = {
116900,
},
["Quest - Kun-Lai Summit - Summon Keg Bomb"] = {
116913,
},
["酒桶炸弹"] = {
116914,
121010,
121011,
122425,
125279,
},
["Rolling Downhill: Keg Bomb Run -> Walk"] = {
116919,
},
["反射：野性火花"] = {
116922,
118307,
},
["猛虎之雷"] = {
116923,
117037,
117060,
},
["Keg Bob-Omb!: Keg Bomb Exit Spell"] = {
116928,
},
["Keg Bob-Omb!: Keg Bomb Exit Master"] = {
116930,
},
["Keg Bob-Omb!: Proximity Master"] = {
116933,
},
["Keg Bob-Omb!: Proximity Master Effect"] = {
116934,
},
["全副武装的机械伙伴"] = {
116935,
},
["反射：震中"] = {
116936,
118300,
},
["反射：极速奥能"] = {
116938,
118305,
},
["Summon Red Crane"] = {
116941,
},
["Tiger Master Weapon Aura (Left)"] = {
116944,
},
["Tiger Master Weapon Aura (Right)"] = {
116945,
},
["Keg Bob-Omb!: Shoot Me Master"] = {
116950,
},
["Keg Bob-Omb!: Shoot Me Master Effect"] = {
116951,
},
["能量脉冲（正）"] = {
116954,
},
["能量脉冲（负）"] = {
116955,
},
["熊猫人联盟传送"] = {
116957,
},
["咔啡刺激"] = {
116958,
},
["Keg Bob-Omb!: Cosmetic Shoot - Always Miss"] = {
116959,
},
["虎吼断风斩"] = {
116960,
116961,
},
["熊猫人部落传送"] = {
116962,
346952,
},
["赞达拉大巨魔"] = {
116966,
},
["安全之翼"] = {
116967,
},
["Arc Left"] = {
116968,
},
["破体之噬"] = {
116970,
309801,
},
["Arc Right"] = {
116971,
},
["Arc Center"] = {
116972,
},
["能量凋零"] = {
116973,
116975,
116976,
116978,
116991,
117318,
122198,
122199,
},
["斜掠爪击"] = {
116974,
309760,
},
["Gate of Winter's Blossom: Area Trigger Wu Kao Blake Talk Controller Aura"] = {
116979,
},
["固石光环"] = {
116980,
},
["猛虎之雷返回"] = {
116981,
},
["狂乱之护"] = {
116982,
161182,
175586,
},
["Gate of Winter's Blossom: Area Trigger Tiger Adept Leesa Li Talk Controller Aura"] = {
116983,
},
["Cradle of Chi-Ji: Summon Thelonius"] = {
116984,
},
["Cradle of Chi-Ji: Summon Kuo-Na"] = {
116986,
},
["Cradle of Chi-Ji: Summon Yan"] = {
116987,
},
["Gate of Winter's Blossom: Area Trigger Wu Kao Maikee Talk Controller Aura"] = {
116988,
},
["Trigger Ji Guardian Exit"] = {
116992,
},
["绝望化身"] = {
117007,
},
["Stand Anim Replacement"] = {
117008,
1217447,
},
["元素尊者"] = {
117013,
},
["Fat Long-Fat"] = {
117015,
},
["Summon Aysa, Cave of Scrolls Intro COVER"] = {
117016,
},
["Challenge Accepted: See Invis 16 Aura"] = {
117017,
},
["Easterly Rest: Area Trigger Rivett Clutchpop Talk Controller Aura"] = {
117029,
},
["Trigger Jump to Front Right"] = {
117033,
},
["Trigger Jump to Front Left"] = {
117034,
},
["Trigger Jump to Back Right"] = {
117035,
},
["Trigger Jump to Back Left"] = {
117036,
},
["Trigger Continuous Water Spouts"] = {
117038,
},
["Easterly Rest: Area Trigger General Nazgrim Talk Controller Aura"] = {
117049,
},
["Water Spout Quest Credit"] = {
117054,
},
["Water Spout Geyser Aura"] = {
117057,
118031,
},
["Cradle of Chi-Ji: Friendly Aura"] = {
117074,
},
["风从虎"] = {
117078,
117079,
117089,
},
["Westerly Rest: Area Trigger Sully Talk Controller Aura"] = {
117082,
},
["噩梦愚人菇熏香"] = {
117100,
},
["Westerly Rest: Area Trigger Mishka Talk Controller Aura"] = {
117107,
},
["Westerly Rest: Area Trigger Admiral Taylor Talk Controller Aura"] = {
117117,
},
["虹吸之盾"] = {
117203,
117209,
117240,
117736,
117740,
117744,
117754,
117763,
117781,
118384,
118523,
121296,
},
["扫堂腿"] = {
119381,
128787,
134823,
164392,
174417,
189467,
197251,
214989,
285270,
292306,
397899,
458605,
},
["虚空反射"] = {
117225,
},
["被净化"] = {
117235,
122840,
},
["温和之怒"] = {
117275,
},
["净化之水"] = {
117283,
117309,
},
["怒海碎击"] = {
117287,
},
["风从虎返回"] = {
117298,
},
["阶段转换（盾）"] = {
117303,
},
["战斗翻滚"] = {
117312,
117314,
117326,
},
["嗜血治疗"] = {
117313,
1283442,
},
["Energy Cascade Summon"] = {
117338,
117339,
122200,
},
["无可抗拒的腐蚀"] = {
117351,
291233,
},
["逃命！"] = {
117380,
},
["耽于绝望"] = {
117385,
},
["Tiger Wind Target Picker"] = {
117391,
},
["能量矩阵（负）"] = {
117393,
},
["能量矩阵（正）"] = {
117394,
},
["公平的交易：召唤寇塔空"] = {
117397,
},
["Summon Deep Sea Aggressor"] = {
117400,
},
["Forcecast Summon Deep Sea Aggressor"] = {
117403,
},
["公平的交易：召唤八宝利"] = {
117404,
},
["奋勇跳跃"] = {
117407,
},
["公平的交易：接取八宝利"] = {
117410,
},
["煮药锅"] = {
117426,
},
["旋转火炬"] = {
117428,
},
["绿色气泡"] = {
117429,
},
["看见损坏的火炬"] = {
117432,
},
["亵渎溅射"] = {
117440,
},
["怒海破"] = {
117456,
117467,
},
["召唤邪污泥沼"] = {
117458,
},
["Summon Torch"] = {
117461,
174517,
174518,
},
["拾取火炬"] = {
117469,
},
["它冲我们过来了！"] = {
117474,
117475,
},
["流体之怒"] = {
117476,
456933,
1304364,
},
["火炬触发"] = {
117477,
},
["阻碍猛刺"] = {
117485,
},
["攫取武器"] = {
117489,
},
["掷矛者"] = {
117490,
},
["Deep Sea Nightmare Completion, See Invis 10"] = {
117491,
},
["See Invis: Deep Sea Nightmare Completion"] = {
117492,
},
["Aysa Crashed Ship Guardian Aura"] = {
117496,
},
["公平的交易：事件完成"] = {
117498,
},
["Forcecast Summon Aysa, Cinematic Intro"] = {
117499,
},
["Mistlurker Spawn"] = {
117502,
},
["不灭之影"] = {
117504,
117506,
117514,
},
["Xiao Li Healing Tracker Proc"] = {
117505,
},
["Xiao Heal Tracker Dummy"] = {
117508,
},
["煞能之触"] = {
117510,
},
["Phase Shift: Destroyed Fishing Village Intro State"] = {
117527,
},
["Quest - Kun-Lai Summit - Emergency Care:Award Heal Credit"] = {
117534,
},
["Ancient Evil Quest Abandon"] = {
117535,
},
["凝聚暗影"] = {
117539,
},
["Xiao Follower Summon"] = {
117542,
},
["Shrink Stacker"] = {
117550,
117554,
},
["Deep Sea Boss Death Invis/Phase"] = {
117555,
},
["Ride Me"] = {
117559,
117560,
117893,
117894,
},
["聚集之疑"] = {
117570,
117571,
},
["Ping Beast"] = {
117578,
134928,
},
["凶猛头槌"] = {
117586,
259872,
288819,
},
["Golgoss Summon FX"] = {
117593,
},
["Ji Crashed Ship Guardian Aura"] = {
117598,
},
["Forcecast Summon Ji, Cinematic Intro"] = {
117600,
},
["煞之怒"] = {
117609,
},
["Forcecast Cinematic Blackout"] = {
117610,
},
["Binding Shot Visual"] = {
117614,
118306,
},
["Cinematic End Credit/Teleport"] = {
117615,
},
["The Burlap Grind: Begin Ride"] = {
117621,
},
["粉碎跳跃"] = {
117623,
117632,
},
["Suicide, No Blood, No Logging"] = {
117624,
290671,
},
["Quest - Kun-Lai Summit - Emergency Care:Escort Despawn Force"] = {
117641,
},
["绿掌雕像"] = {
117649,
},
["Quest - Kun-Lai Summit - Emergency Care: Despawn Summons"] = {
117662,
119882,
120085,
},
["召唤幼苗"] = {
117664,
131110,
265304,
},
["Summon Shado-Pan 1"] = {
117670,
},
["压制猢狲"] = {
117671,
117673,
},
["猢狲点心"] = {
117672,
},
["Ride Vehicle Seat 2 (Death Cancels)"] = {
117674,
},
["大力掌击"] = {
117675,
117676,
},
["头槌"] = {
117677,
123931,
131172,
144610,
147354,
147382,
147384,
149183,
158546,
161040,
169716,
176065,
185421,
194585,
194589,
194890,
201283,
201288,
259298,
261711,
264587,
264596,
},
["Poison Visual Effect"] = {
117678,
},
["充能暗影"] = {
117684,
},
["Trigger Ambush Event"] = {
117686,
},
["召唤魔古战士"] = {
117689,
117742,
},
["Sha Mask - Anger"] = {
117691,
},
["战旗"] = {
117692,
146735,
146736,
147176,
147328,
159964,
236320,
236321,
236435,
236437,
236438,
236439,
270477,
421899,
},
["槌击"] = {
117698,
},
["召唤邵麟"] = {
117703,
},
["烟雾弹！"] = {
117704,
},
["吃"] = {
117705,
},
["Crush Trigger"] = {
117709,
},
["充能漩涡"] = {
117727,
118965,
118983,
},
["兽群领袖"] = {
117738,
202626,
317110,
},
["Alliance Hub Swap Scene"] = {
117745,
},
["召唤泰坦火花"] = {
117746,
},
["族群首领"] = {
117760,
},
["Nazgrim Chat Timer Aura"] = {
117764,
},
["Taxi Spline - Neverrest Peak -> Valley of Emperors"] = {
117768,
},
["Light Wall Ready"] = {
117770,
117775,
},
["大力掌击（被动）"] = {
117771,
},
["吸能护盾"] = {
117776,
},
["尝尝牛角的厉害！"] = {
117779,
},
["怒嚎"] = {
117780,
},
["治疗神真子"] = {
117783,
},
["治疗神真子之伤"] = {
117784,
117932,
},
["Taylor Chat Timer Aura"] = {
117785,
},
["屠杀动物"] = {
117787,
},
["稳定的能量"] = {
117789,
},
["Start Turtle Healed Scene"] = {
117790,
},
["扔火炬A"] = {
117792,
},
["扔火炬B"] = {
117794,
},
["扔火炬C"] = {
117796,
},
["扔火炬D"] = {
117798,
},
["扔火炬E"] = {
117800,
},
["扔火炬F"] = {
117802,
},
["Wearing Torches"] = {
117806,
},
["能量壁垒"] = {
117809,
},
["肆意亵渎"] = {
117811,
},
["迦赫什击退"] = {
117813,
},
["雾行鬼的意志效果"] = {
117815,
},
["雾行鬼的意志"] = {
117817,
},
["迦赫什光束之盾"] = {
117820,
},
["焚香"] = {
117821,
},
["石头形态"] = {
117838,
130227,
319724,
329762,
335888,
},
["猛虎爪击"] = {
117840,
},
["野蛮撕咬"] = {
117844,
126062,
149856,
168902,
168923,
211877,
270591,
271782,
368514,
},
["Remove Wreckage Ping"] = {
117848,
},
["我被击中了！"] = {
117853,
},
["机不可失"] = {
117854,
132422,
},
["散落的残骸"] = {
117855,
},
["Summon Possessed Loose Wreckage"] = {
117857,
},
["Ox Target Summon"] = {
117859,
},
["Ox Target Summon Trigger"] = {
117860,
},
["圣光之墙"] = {
117865,
},
["闪背攻击"] = {
117867,
117872,
},
["玄牛突袭"] = {
117868,
117869,
},
["泰坦之触"] = {
117870,
117874,
117875,
117876,
130287,
},
["Unbalanced Strike Periodic Check Forcecast"] = {
117871,
},
["飞行器残骸"] = {
117873,
},
["奥比斯之矛"] = {
117879,
},
["Brew Bubble Visual"] = {
117890,
},
["吞食狂热"] = {
117891,
117892,
151934,
151935,
162418,
166627,
196501,
196524,
220733,
220735,
279607,
315194,
1264670,
1264678,
1264755,
},
["鱼食"] = {
117897,
117898,
222682,
},
["Blowing Off Steam"] = {
117900,
},
["收集雾气"] = {
117901,
},
["收集雾气光环"] = {
117902,
},
["Ghostly Visual"] = {
117904,
},
["大型堕落精华"] = {
117905,
118190,
},
["精通：醉拳大师"] = {
117906,
},
["精通：迷雾之风"] = {
117907,
},
["侧援指令"] = {
117910,
},
["静态熔焰"] = {
117911,
},
["横扫千军"] = {
203294,
204052,
216274,
263583,
},
["电弧能量"] = {
117919,
},
["群体攻击"] = {
117920,
117921,
},
["美女"] = {
117922,
},
["拔出长矛"] = {
117924,
330307,
},
["Summon Taran"] = {
117927,
},
["召唤陶失"] = {
117929,
119745,
121549,
121675,
121773,
122467,
124158,
125248,
129220,
129221,
},
["Mists' Opportunity: Summon Orbiss"] = {
117937,
},
["Mists' Opportunity: Summon Golgoss"] = {
117938,
},
["Mists' Opportunity: Summon Arconiss"] = {
117939,
},
["Cosmetic - Caster Death"] = {
117940,
},
["Mists' Opportunity: Complete"] = {
117941,
},
["驱逐腐蚀"] = {
117943,
117975,
144479,
144548,
145064,
258190,
370023,
370024,
},
["Cosmetic - Grummlecrate"] = {
117947,
},
["封闭回路"] = {
117951,
},
["Fighting Healer Rescued Aura"] = {
117950,
},
["保护者显形"] = {
117954,
117958,
},
["解除陷阱"] = {
117956,
},
["密封之盾"] = {
117961,
},
["Quest - Start Funeral Event"] = {
117963,
},
["Quest - Kun-Lai Summit - Spawn Gravestone 2"] = {
117965,
},
["Quest - Kun-Lai Summit - Spawn Gravestone 3"] = {
117966,
},
["Quest - Kun-Lai Summit - Spawn Incense"] = {
117968,
},
["Shen-zin Su Pain Shake"] = {
117969,
},
["Quest - Kun-Lai Summit - Spawn Li Po"] = {
117970,
},
["Summon Suna"] = {
117974,
},
["Quest - Kun-Lai Summit - Funeral:Escort Despawn Force"] = {
117978,
},
["Quest - Kun-Lai Summit - Funeral: Despawn Summons"] = {
117981,
},
["御风之道"] = {
117983,
},
["大地污染"] = {
117986,
117989,
118091,
},
["Cancel Injured Sailor Rescue Aura"] = {
117987,
},
["巨龙怒吼"] = {
118000,
163011,
167242,
177477,
189302,
290764,
},
["Control Visual (Neutral)"] = {
118001,
185401,
430178,
},
["面对突袭"] = {
118002,
},
["香蕉投掷"] = {
118006,
127412,
127413,
130803,
},
["召唤核心"] = {
118010,
118011,
118012,
118013,
118014,
118015,
118016,
},
["放弃江达克"] = {
118017,
},
["Spectre Kill Credit"] = {
118020,
},
["释能"] = {
118023,
260262,
261714,
283005,
291540,
344334,
369101,
},
["Core Checker"] = {
118024,
},
["SpecialUnarmed w/ Gong Song"] = {
118026,
},
["涓流的水柱喷涌"] = {
118027,
},
["喷涌爆发"] = {
118030,
},
["Water Spout Laugh Trigger"] = {
118033,
128576,
},
["Water Spirit Laugh"] = {
118035,
},
["召唤上古地灵"] = {
118036,
},
["Despawn Water and Earth"] = {
118037,
},
["剑在人在"] = {
118038,
236385,
315948,
},
["Terracotta Stone Cosmetic"] = {
118039,
138401,
},
["Terracotta Spawn Visual Spawned"] = {
118042,
},
["掠夺"] = {
118045,
118047,
118049,
131190,
151171,
155380,
166787,
167874,
167875,
167876,
175673,
254389,
295637,
316606,
316611,
325798,
362928,
427300,
},
["被掠夺"] = {
118048,
118050,
118856,
},
["Core Controller"] = {
118052,
},
["Chomp Chomp Credit - Event"] = {
118056,
},
["Terracotta Spawn Visual Skybeam Medium"] = {
118060,
},
["Permanent Feign Death (Sit High Anim Kit + Stun)"] = {
118062,
},
["Terracotta Spawn Visual Skybeam Small"] = {
118063,
},
["Terracotta Spawn Visual Skybeam Large"] = {
118065,
},
["愤怒的猴子！"] = {
118072,
},
["医者自救"] = {
118076,
},
["Modified Gear Level (5.0 Testing Only)"] = {
118078,
},
["Shadowy Minion Cosmetic Spell"] = {
118086,
138719,
},
["召唤暗影爪牙之球"] = {
118087,
},
["连射"] = {
118088,
118092,
118094,
118100,
118105,
118106,
119547,
119548,
119552,
119553,
119554,
},
["眼中尘"] = {
118090,
},
["追赶下层议会"] = {
118095,
},
["发酒疯"] = {
118099,
},
["Force Reaction Sparring Trainees BACKUP"] = {
118107,
},
["Force Reaction Jaomin Ro BACKUP"] = {
118108,
},
["Force Reaction Tushui Monks BACKUP"] = {
118109,
},
["恐惧杂兵控制者"] = {
118110,
},
["召唤肖图"] = {
118115,
118119,
},
["超能冲锋"] = {
118118,
},
["Core Charge"] = {
118120,
},
["Core Tracking"] = {
118124,
118129,
},
["雪百合熏香"] = {
118131,
},
["恐惧杂兵召唤"] = {
118134,
},
["重箭钉体"] = {
118135,
118136,
118145,
},
["Rain of Arrows Instakill"] = {
118137,
},
["发怒的母亲"] = {
118139,
229904,
},
["猛钳！"] = {
118140,
},
["定身箭矢"] = {
118141,
},
["厚壳"] = {
118142,
142667,
245638,
265133,
},
["召唤山谷幽魂"] = {
118143,
},
["召唤感激的灵魂"] = {
118148,
},
["召唤不安的灵魂"] = {
118149,
},
["Tomb Spirit Summon"] = {
118150,
},
["盗匪诡计"] = {
118162,
},
["巧取豪夺"] = {
118163,
},
["Terracotta Spawn Visual Spawn-In"] = {
118165,
},
["变形：隐形追踪者"] = {
118169,
143563,
228474,
},
["Cosmetic - Combat Attack Unarmed"] = {
118179,
153797,
},
["Cosmetic - Combat Attack Unarmed Special"] = {
118180,
},
["Cosmetic - Combat Attack Monk Off. Unarmed"] = {
118182,
},
["Cosmetic - Combat Attack Monk Off. Unarmed Off"] = {
118183,
},
["Cosmetic - Combat Attack Monk Off. Unarmed Special"] = {
118184,
},
["训练目标冲击"] = {
118185,
},
["Cosmetic - Combat Special Attack 2H"] = {
118187,
},
["Trigger Phase A1"] = {
118188,
},
["Trigger Phase A"] = {
118189,
},
["堕落精华"] = {
118191,
},
["Cosmetic - Combat Attack 2HL"] = {
118192,
},
["反射：奥术回响"] = {
118304,
},
["反射：烈焰之矛"] = {
118308,
},
["恐惧精华"] = {
151137,
272829,
},
["Find Mei Kill Credit"] = {
118199,
},
["Find Wu Peng Kill Credit"] = {
118200,
},
["Cosmetic - Combat Attack Offhand (Thrust)"] = {
118201,
},
["Turtle Healed Cinematic Timer Aura"] = {
118202,
},
["Pipe Burst Visual"] = {
118203,
},
["Inactive Visual"] = {
118205,
118861,
118862,
119310,
},
["Activation"] = {
118212,
},
["Cancel Activation"] = {
118219,
},
["邪煞面具"] = {
118221,
},
["祥和圣光"] = {
118226,
405799,
},
["Start Turtle Healed Stun/Phase Update"] = {
118232,
},
["Turtle Healed Phase Timer Aura"] = {
118233,
},
["神秘扩散"] = {
118237,
},
["煞能碎片"] = {
118239,
},
["召唤雅丽亚"] = {
118246,
},
["Troll Scene - Reclaiming Thunder God"] = {
118249,
},
["蒸汽打击"] = {
125899,
},
["The Mantidote: Mask Visual"] = {
118252,
},
["See Totems"] = {
118254,
},
["Spawn Milkpool"] = {
118255,
},
["邪煞附体"] = {
118258,
},
["盲目仇恨"] = {
118259,
},
["Bitter Brew Aura"] = {
118262,
},
["放弃"] = {
118266,
119069,
121971,
229898,
229921,
244753,
247473,
256159,
261941,
263068,
270440,
301903,
305283,
320849,
328931,
344491,
363512,
363513,
363862,
363863,
365525,
365526,
366630,
366637,
367566,
471000,
1241919,
1260278,
1281871,
1293954,
1295829,
},
["注意力丧失"] = {
118269,
},
["浓缩咖啡粉末"] = {
118270,
},
["浓缩咖啡的香味"] = {
118272,
118278,
},
["酒桶抛掷"] = {
118273,
},
["Seeker's Folly Weather - Heavy Snow"] = {
118277,
},
["原始火元素"] = {
383421,
},
["召唤战斗宠物"] = {
118301,
},
["辐射能量"] = {
118310,
118992,
},
["魔古之盾"] = {
118314,
},
["Quest - North Fissure Kill Credit"] = {
118315,
},
["Quest - East Fissure Kill Credit"] = {
118317,
},
["Quest - South Fissure Kill Credit"] = {
118318,
},
["Inactive Visual Freeze"] = {
118319,
},
["原始土元素"] = {
118323,
},
["Hatred"] = {
118328,
118524,
},
["祥和"] = {
118329,
118332,
},
["眷顾之风"] = {
118331,
},
["Dancing Steel (DND)"] = {
118333,
},
["钢铁之舞"] = {
408975,
408976,
},
["风之轻语"] = {
118336,
},
["风裘旋风"] = {
118339,
},
["Quest - The Fall of Shai Xu - Summon Lawspeaker"] = {
118341,
},
["Quest - Kun-Lai Summit - The Fall of Shai Xu: Despawn Summons"] = {
118344,
},
["风之道"] = {
118346,
},
["酒仙备用桶"] = {
118348,
},
["祥和灌注"] = {
118351,
},
["Snow Boulder to Bounce"] = {
118352,
},
["迅捷伏击"] = {
118353,
},
["Whisperwind Periodic"] = {
118354,
},
["迅猛伏击"] = {
118355,
},
["Snow Boulder Generator Visual"] = {
118356,
},
["Quest - Unsettled Spirit - Kill Credit"] = {
118362,
},
["Snow Boulder to End"] = {
118363,
},
["Quest - Father and Son Reunion - Summon Wu-Peng"] = {
118364,
},
["Energize 1/s"] = {
118365,
},
["Quest - Fall of Shai Hu - Unit Frame"] = {
118366,
},
["百裂爪"] = {
118367,
118368,
136753,
259597,
265529,
278397,
465829,
},
["裂喉"] = {
118370,
},
["快速攻击"] = {
118385,
128238,
},
["反射：虹吸之盾"] = {
118386,
118464,
118471,
},
["铁胆"] = {
118387,
279511,
279512,
},
["护腰格挡"] = {
118388,
},
["Summon Sha Precast"] = {
118392,
118508,
118971,
119005,
},
["召唤煞"] = {
118393,
118422,
118970,
134439,
},
["召唤游荡的羔羊"] = {
118394,
},
["界外领域 -> 翡翠林(联盟)"] = {
118396,
},
["界外领域 -> 翡翠林(部落)"] = {
118398,
},
["投掷布姆布姆的炸药"] = {
118402,
140891,
},
["刻骨仇恨"] = {
118406,
127470,
128813,
},
["海狸宝宝"] = {
118413,
},
["小浣熊"] = {
118417,
},
["小水黾"] = {
118418,
},
["水獭幼崽"] = {
118419,
},
["寻找坦克"] = {
118423,
},
["Core Beam"] = {
118430,
},
["激怒增强"] = {
118431,
},
["猢狲背包式火枪"] = {
118432,
140895,
},
["争先打击"] = {
118434,
330681,
330783,
},
["炸弹箱"] = {
118436,
140930,
},
["Cosmetic - Shadow Nova"] = {
118437,
159167,
186854,
},
["极寒之风"] = {
118438,
176207,
176215,
},
["沸腾之怨守护光环"] = {
118439,
},
["身手矫健"] = {
118442,
158689,
158690,
253065,
263975,
276265,
},
["Urn Breaking Dust Cloud"] = {
118445,
},
["召唤拉博"] = {
118447,
},
["Quest - Kun-Lai Summit - Shai Hu Kill Credit"] = {
118453,
},
["重启能量"] = {
118476,
},
["充能魔杖"] = {
118484,
118487,
118492,
118684,
118761,
118904,
},
["阶段转换（矛）"] = {
118485,
},
["阶段转换（杖）"] = {
118486,
},
["激活魔棒"] = {
118488,
},
["许了一个愿望"] = {
118496,
},
["硬币闪光"] = {
118498,
},
["召唤季"] = {
118500,
120749,
},
["棘杖旋风"] = {
118502,
},
["死从天降"] = {
118505,
126743,
126744,
142232,
142263,
142264,
142265,
144126,
144208,
144210,
147010,
160156,
164061,
175245,
175246,
175247,
283019,
311767,
311774,
1216709,
1244098,
},
["煞能灵感"] = {
118507,
},
["杖舞"] = {
118512,
},
["石化打击"] = {
118514,
},
["Mogu Ghost Cosmetic"] = {
118516,
134090,
},
["吐丝"] = {
130665,
},
["缠丝束缚"] = {
439208,
},
["Kill Credit - Kang Bramblestaff"] = {
118520,
},
["满腔怒火"] = {
118521,
118775,
118987,
121154,
},
["石块"] = {
118529,
138155,
151219,
177626,
196161,
204899,
204905,
313762,
313763,
313765,
},
["感染猛砍"] = {
118532,
},
["Celestial Boss Status Checker"] = {
118534,
118536,
},
["煞能爆发"] = {
118535,
118537,
118626,
130061,
130062,
130065,
133566,
133570,
135300,
397503,
},
["震慑和敬畏"] = {
118538,
118539,
129434,
},
["被缴械"] = {
118542,
1217979,
1245347,
},
["召唤恨之煞"] = {
118543,
},
["错愕打击"] = {
118544,
},
["墨鳃的祝福"] = {
118545,
119701,
},
["作战酒桶"] = {
118550,
131732,
},
["Serpent Wave Summon"] = {
118551,
},
["石化血肉"] = {
118552,
129782,
203685,
300722,
309055,
319602,
},
["尾鞭"] = {
118555,
130781,
196287,
232297,
275341,
383722,
1299461,
},
["胡萝卜投掷"] = {
118560,
460618,
},
["二连射"] = {
118561,
126556,
126568,
126572,
325232,
336963,
},
["被石化"] = {
118562,
},
["生命涌动"] = {
118564,
118566,
418166,
},
["General Trigger to Shen-zin Su + Talk Anim 1"] = {
118571,
},
["General Trigger to Shen-zin Su + Turn Head"] = {
118572,
},
["猛咬"] = {
118573,
118576,
135251,
147568,
147569,
147589,
194469,
201152,
202293,
250208,
266288,
271295,
389562,
392733,
455487,
1328843,
},
["弹跳攻击"] = {
118578,
118579,
},
["灵魂传送门"] = {
118581,
118661,
187480,
241646,
},
["Kill Credit - Brewmaster Chani"] = {
118588,
},
["Quest - The Fall of Shai Xu - Summon Shai Hu"] = {
118589,
},
["Water Cosmetic"] = {
118595,
},
["提安的守护"] = {
118596,
},
["戳!"] = {
118597,
},
["投掷庄稼"] = {
118602,
},
["Kill Credit - The Streetfighter"] = {
118603,
},
["迷雾化身徽章"] = {
118606,
},
["蓝鳍徽章"] = {
118607,
},
["獾熊徽章"] = {
118608,
},
["拳师徽章"] = {
118609,
},
["林地歌者徽章"] = {
118610,
},
["魔丝蛾刻像"] = {
118611,
},
["档案员徽章"] = {
118612,
},
["鲤鱼猎手之羽"] = {
118613,
},
["树林钳爪之羽"] = {
118614,
},
["丛林女猎手雕像"] = {
118615,
},
["复活皇家守卫"] = {
118628,
},
["希利斯之油"] = {
118630,
118631,
},
["怒意覆体"] = {
118633,
},
["Clever Ashyo's Healing Sphere"] = {
118639,
},
["阿西约的疗伤珠"] = {
118640,
},
["Kill Credit - Ken-Ken"] = {
118641,
},
["拉瑟斯光环"] = {
118642,
},
["肯肯的愤怒"] = {
118644,
118645,
},
["擒拿对手"] = {
118647,
},
["角落！"] = {
118648,
},
["抓住了！"] = {
118649,
352160,
1266402,
1266409,
1266466,
1266506,
1266519,
1266525,
1277195,
1284127,
},
["猛摔"] = {
118650,
},
["Forcecast Body Slam"] = {
118653,
},
["地上！"] = {
118654,
},
["丢西瓜"] = {
118657,
129088,
},
["Throw Pearl Explosion"] = {
118659,
},
["扭动跳跃"] = {
118663,
},
["旋风尾"] = {
118665,
},
["投掷芜菁"] = {
118667,
286682,
},
["重置魔棒"] = {
118668,
},
["投掷储备"] = {
118671,
118673,
},
["Phase 1"] = {
118677,
268250,
},
["伤害天禅院弟子"] = {
118678,
},
["祭拜神龛"] = {
118680,
},
["外物！"] = {
118681,
},
["地动山摇！"] = {
118682,
},
["弹尾"] = {
118686,
1231061,
},
["提神的桶"] = {
118687,
},
["抓扯！"] = {
118693,
},
["狂暴猛攻"] = {
118715,
118736,
212166,
212179,
},
["Phase 3"] = {
118716,
269803,
},
["熊猫人风筝"] = {
247124,
283673,
},
["狂乱跳跃"] = {
118748,
118749,
},
["黯淡林木徽章"] = {
118750,
},
["黯淡林木纹章"] = {
118751,
},
["黯淡林木勋章"] = {
118752,
},
["黯淡林木徽记"] = {
118753,
},
["黯淡林木奖章"] = {
118754,
},
["暗影爆炸"] = {
118756,
184234,
208257,
273086,
},
["乘坐大篷车"] = {
118767,
},
["投掷煎锅"] = {
118781,
},
["Troll Scene - Resurrecting Thunder God"] = {
118786,
},
["Eject Passengers 1-4"] = {
118792,
},
["Delayed Activating Rod"] = {
118794,
119497,
},
["树脂残渣"] = {
120070,
},
["完成成就"] = {
118797,
240382,
355284,
},
["魔法制造的物品"] = {
118812,
},
["神龟旋转"] = {
118823,
118851,
},
["Activate Focus Cosmetic"] = {
118853,
118896,
118898,
},
["幸运弹尾兔脚"] = {
118866,
},
["玉蜀黍之叶"] = {
118867,
},
["暗影狐尾"] = {
118868,
},
["穆山兽角"] = {
118869,
},
["长牙利齿"] = {
118870,
},
["魔丝蛾翅膀"] = {
118871,
},
["平原鹰之羽"] = {
118872,
},
["幸运“兔子”脚"] = {
118873,
},
["钳爪甲壳"] = {
118874,
},
["棕皮鹿角"] = {
118875,
},
["Caravan Visual"] = {
118891,
},
["窃取精华"] = {
167844,
167845,
},
["车队守望者光环"] = {
118900,
},
["召唤穆山兽"] = {
118901,
},
["Rope Left"] = {
118902,
},
["电能图腾"] = {
125720,
135622,
},
["Summon Caravan 2"] = {
118908,
},
["Delay Timer"] = {
118909,
},
["Summon Mushan 2"] = {
118910,
},
["Kill Credit - Clever Ashyo"] = {
118911,
},
["Kill Credit - Master Boom Boom"] = {
118913,
},
["Immolate (Blue) (Only visible to Caster)"] = {
118915,
},
["猢狲帽"] = {
118916,
},
["黑暗之箭"] = {
443605,
443617,
448569,
448571,
},
["尊严"] = {
118918,
},
["Smoke From Fire Slow, Small"] = {
118923,
},
["Kill Credit - The Wrestler"] = {
118928,
},
["Passive Scaling"] = {
118939,
},
["Loremaster Happy Cloud"] = {
118943,
},
["Tablet Kill Credit"] = {
118949,
},
["惊恐而亡"] = {
118950,
118951,
},
["安息吧"] = {
118952,
121297,
},
["The Tongue of Ba-Shon: Summon Lorewalker Cho"] = {
118953,
},
["The Tongue of Ba-Shon: Objective Complete"] = {
118957,
},
["钢铁保护者"] = {
118958,
},
["钢铁防御"] = {
118960,
},
["追逐"] = {
434532,
434533,
},
["Glintrok Anim Replacement Set"] = {
118967,
},
["头皮猛击"] = {
118972,
},
["Kill Credit - Master Windfur"] = {
118978,
},
["偷取面具"] = {
118984,
},
["Add Steal Mask Spell"] = {
118985,
},
["强者为王"] = {
118986,
},
["鲁莽鼓舞"] = {
118988,
129262,
},
["颌咬"] = {
118990,
},
["Quest - Kun-Lai Summit - Malevolent Fury Killed"] = {
118991,
},
["Quest - Kun-Lai Summit - Malevolent Fury Leash"] = {
118993,
},
["蜥蜴人成就光环"] = {
118994,
},
["ClearAllStringIDs"] = {
118995,
},
["The Tongue of Ba-Shon: Begin"] = {
118996,
},
["Portal Effect: Hellscream's Hope"] = {
118998,
},
["The Tongue of Ba-Shon: Cho's Meditation"] = {
118999,
},
["Portal Effect: Wayward Landing"] = {
119000,
},
["Activate Sorcerer"] = {
119003,
},
["暴烈贯日击"] = {
119004,
},
["暴烈踢"] = {
119006,
},
["ALCHEMY TEMPLATE"] = {
119009,
},
["恶毒猛踢"] = {
119010,
},
["Lei Shen's Tomb - Remains Intact"] = {
119011,
},
["Awesome Potion"] = {
119013,
},
["Seeker's Point: See Quest Invis 5"] = {
119016,
},
["The Tongue of Ba-Shon: Cancel See Cho Aura"] = {
119017,
},
["Trigger Phase B1"] = {
119020,
},
["Cosmetic - Gunpowder Cask Smoke"] = {
119035,
},
["爆炸武器"] = {
119037,
},
["飞行螳螂妖武器"] = {
119038,
119039,
},
["爆裂虫卵"] = {
119043,
},
["Copy Threat List To Target"] = {
119044,
},
["Flag on Corpse"] = {
119045,
},
["飞行螳螂妖虫卵"] = {
119046,
},
["Fake Stealth Despawn"] = {
119047,
},
["Transcendence Clone Target"] = {
119051,
},
["Transcendence Clone Target Trigger"] = {
119052,
},
["Transcendence Clone Visual"] = {
119053,
},
["获得巴匈之舌"] = {
119056,
},
["肥龙在天"] = {
119057,
},
["Gauntlet Setup"] = {
119058,
},
["Taxi Spline - Valley -> Whispercloud Rise"] = {
119059,
},
["召唤泰侯"] = {
119061,
122092,
},
["Taxi Spline - Whispercloud Rise to Zouchin Village"] = {
119066,
},
["嘲讽煞魔"] = {
119067,
},
["Permanent Feign Death (Stun, Untrackable)"] = {
119073,
133407,
154633,
},
["百掌击"] = {
119074,
119075,
},
["Glintrok Scout Warning Visual"] = {
119076,
},
["似水无形"] = {
119077,
},
["静水流深"] = {
1252841,
},
["黑暗壁垒"] = {
451288,
451310,
459186,
},
["烈性绿石佳酿"] = {
119091,
},
["Standard Protocol Explosion Aura"] = {
119295,
},
["熊猫人酒杯"] = {
119296,
},
["地狱冲锋"] = {
119405,
},
["狂龙出海"] = {
119301,
},
["邪能流星"] = {
119302,
199044,
218962,
218966,
},
["Cancel Challenger's Torch"] = {
119304,
},
["利刃之流"] = {
119311,
119314,
119315,
119337,
119338,
123126,
123127,
123128,
124320,
124321,
},
["Glintrok Treasure - Goblet"] = {
119341,
},
["Glintrok Treasure - Chest"] = {
119343,
},
["Shado-Pan Spike Trap Open"] = {
119344,
},
["围攻"] = {
119345,
119346,
119347,
1227330,
1227470,
1237120,
1247194,
},
["Shado-Pan Spike Trap Armed"] = {
119348,
},
["装备影踪派尖刺陷阱"] = {
119349,
},
["Glintrok Treasure - Sack"] = {
119350,
},
["Activate Warlord"] = {
119375,
},
["攻城炸药"] = {
119376,
119377,
119380,
119386,
119388,
119393,
},
["Activate Bandit"] = {
119378,
},
["Activate Mad"] = {
119379,
},
["碎玉击"] = {
119382,
131209,
},
["Slaver Slap"] = {
119389,
},
["影踪派尖刺陷阱"] = {
119391,
},
["蛮牛冲"] = {
119392,
121948,
123687,
125084,
},
["恐蛛碎片"] = {
119394,
119401,
119402,
},
["零点能量+定制再生"] = {
119417,
120284,
133958,
},
["Shado-Pan Spike Trap Explosion Forcecast"] = {
119421,
},
["Shado-Pan Spike Trap Object Summon"] = {
119422,
},
["潜行螳螂妖变形"] = {
119423,
},
["Shado-Pan Spike Trap Summon Forcecast"] = {
119429,
},
["魔古奴隶锁链"] = {
119435,
},
["熔岩翻腾（喷溅）"] = {
119436,
},
["金祖恩的眼罩"] = {
119437,
119617,
},
["Kill Credit - Hackiss"] = {
119439,
},
["Kill Credit - Tankiss"] = {
119440,
},
["Zin'Jun's Blindfold APPLY"] = {
119441,
},
["Kill Credit - Healiss"] = {
119442,
},
["无尽怒气"] = {
119586,
119587,
119592,
202296,
280283,
456105,
456106,
456107,
},
["Heel"] = {
119452,
119453,
},
["局势升级"] = {
119461,
},
["战斗宠物训练"] = {
119467,
125610,
},
["找到宝藏"] = {
119473,
},
["壁垒"] = {
119476,
158198,
160523,
160533,
204652,
265010,
265013,
270839,
279410,
373905,
373914,
381649,
395093,
},
["召唤格雷森"] = {
119484,
},
["召唤利尔"] = {
119485,
130889,
},
["释放愤怒"] = {
354223,
356004,
},
["Energize -1/s"] = {
119490,
},
["打扁你"] = {
119504,
},
["踢你"] = {
119506,
},
["Jade Serpent Wave"] = {
119508,
},
["打烂你"] = {
119510,
119511,
},
["瓦解之击"] = {
119513,
119514,
},
["独轮旋转击"] = {
119517,
119520,
},
["独轮老拳"] = {
119526,
},
["CPR: Breathe"] = {
119527,
},
["日炙踢"] = {
119535,
},
["制造混乱"] = {
119537,
},
["独轮车轮转"] = {
119540,
},
["火焰之环"] = {
119544,
119549,
},
["Quest - Kun-Lai Summit - Sha Pool Effect"] = {
119542,
},
["Energize 2/s"] = {
119545,
472515,
},
["Energize -4/s"] = {
119546,
},
["Wounded Crewman Healing Tracker Proc"] = {
119550,
},
["Wounded Crewman Heal Tracker Dummy"] = {
119551,
},
["Ping Zin'Jun's Left Hand"] = {
119562,
},
["Quest - Kun-Lai Summit - Loremaster Staff Bunny Visual"] = {
119563,
},
["Despawn Persistent/Area Triggers"] = {
119581,
},
["活血酒"] = {
119582,
},
["Quest - Kun-Lai Summit - Summon Staff Pers. Invis"] = {
119585,
},
["Quest - Kun-Lai Summit - Gorai Event Force Player Summon Staff"] = {
119588,
},
["Quest - Kun-Lai Summit - Jinyu Mere Staff Event Dummy"] = {
119591,
},
["艰涩思维"] = {
119601,
119610,
456639,
},
["Shadow on Ground Visual"] = {
119606,
122106,
},
["煞能萃取"] = {
119613,
120030,
},
["Quest - Kun-Lai Summit - Gorai Event Summon Sha"] = {
119614,
},
["Quest - Kun-Lai Summit - Gorai Event Force Player Summon Sha"] = {
119615,
},
["召唤斥候魏庆"] = {
119616,
},
["Quest - Kun-Lai Summit - Start Gorai Event"] = {
119621,
},
["渐燃之怒"] = {
119622,
119637,
136010,
137502,
456112,
456113,
},
["召唤斥候贾肯"] = {
119623,
},
["召唤斥候盈盈"] = {
119624,
},
["召唤斥候龙凡"] = {
119625,
},
["大地符文"] = {
119627,
172684,
172812,
172815,
172821,
375418,
},
["Quest - Kun-Lai Summit - Cancel Mei Stun"] = {
119631,
},
["胆怯"] = {
119634,
},
["Helping Shu Quest Credit"] = {
119644,
},
["Helping Doshu Quest Credit"] = {
119646,
},
["召唤朔弥"] = {
119648,
129570,
},
["能量使用"] = {
119650,
},
["Mana Usage"] = {
119651,
},
["布姆雷管激活"] = {
119663,
},
["拿走宝物！"] = {
119664,
},
["Cosmetic - Rope (Base -> Base)"] = {
119666,
},
["火焰陷阱"] = {
155623,
434048,
},
["投掷珍宝"] = {
119668,
},
["布姆雷管失效"] = {
119672,
},
["Boom Defuse Area"] = {
119680,
},
["教训你们！"] = {
119681,
},
["毁掉这村庄！"] = {
119683,
},
["Forcecast Boom Defuse"] = {
119687,
},
["能量之箭"] = {
119695,
119699,
},
["携带炸药"] = {
119698,
346686,
},
["炸弹就绪"] = {
119702,
282760,
},
["召唤螳螂妖士兵"] = {
119706,
119781,
},
["Quest - Kun-Lai Summit - Cleansing the Mere: Trigger Waterspeaker"] = {
119718,
},
["Niuzao's Knockback Aura"] = {
119726,
},
["Niuzao's Knockback"] = {
119727,
},
["Throw Jade On Ground"] = {
119728,
},
["Quest - Kun-Lai Summit - Gorai Staff Quest Dummy"] = {
119729,
},
["Abandon \"Make A Fighter Out of Me\" Clean Up"] = {
119730,
},
["Hozen Fishing"] = {
119734,
},
["Cancel Make Vehicle"] = {
119735,
},
["Cancel Fight For Your Life"] = {
119736,
},
["Quest - Kun-Lai Summit - Cleansing Wounds Summon Sha"] = {
119737,
},
["Quest - Kun-Lai Summit - Cleansing Wounds Force Player Summon Sha"] = {
119738,
},
["Quest - Kun-Lai Summit - Gorai Staff Quest Kill Pool"] = {
119739,
},
["陶失守护光环"] = {
119744,
129110,
},
["举起松动的砖块"] = {
119746,
},
["闪电陷阱"] = {
138172,
138179,
214889,
245507,
},
["Quest - Kun-Lai Summit - Accept Waterspeaker's Staff"] = {
119753,
},
["Quest - Kun-Lai Summit - Rescue Dissenter"] = {
119777,
},
["AICast Summon Taoshi"] = {
119779,
},
["召唤疗伤珠"] = {
119796,
},
["Wounded NPC Healing Tracker Proc"] = {
119800,
},
["Wounded NPC Heal Tracker Dummy Aura"] = {
119802,
},
["CSA Area Trigger Dummy Timer Aura D"] = {
119844,
127976,
138066,
},
["CSA Area Trigger Dummy Timer Aura E"] = {
119846,
127977,
},
["Anim Replacement - Walk to Sprint"] = {
119851,
},
["Slow Bomb Visual"] = {
119863,
},
["Rolling"] = {
119865,
136823,
},
["Trigger Taoshi Final Exit"] = {
119868,
},
["Sha of Anger Clear-Out Spell Effect"] = {
119870,
},
["Sha of Anger Clear-Out Spell Main"] = {
119871,
},
["Trapped: Dusty SleepUp"] = {
119876,
},
["Quest - Kun-Lai Summit - Finish Gorai Event"] = {
119877,
},
["Quest - Kun-Lai Summit - Summon Mei for Event"] = {
119878,
},
["煞光信标"] = {
119879,
},
["幽铁钥匙"] = {
119880,
},
["Trigger Mantid Bombs"] = {
119883,
},
["召唤最终的雪怒"] = {
119889,
},
["Quest - The Fall of Shai Xu - Summon Lawspeaker (Area Version)"] = {
119891,
},
["熔岩翻腾（无喷溅）"] = {
119896,
},
["着火的穴居人"] = {
119897,
},
["恶魔掌控"] = {
119898,
},
["灼疗主人"] = {
137179,
159017,
},
["召唤宠物鱼"] = {
119900,
119926,
},
["陶失原力潜行"] = {
119908,
},
["轻抚"] = {
119912,
151106,
},
["轻推"] = {
119917,
},
["小心靠近"] = {
119918,
},
["Interact With Ruthers"] = {
119919,
},
["生命之池"] = {
127957,
128011,
128016,
337209,
},
["Mann's Man: Summon Hao Rubble"] = {
119923,
},
["解除疑虑"] = {
119934,
},
["Quest - Kun-Lai Summit - Shai-Hu Death Ping"] = {
119935,
},
["Jinyu Fishing"] = {
119936,
},
["腐蚀毒液"] = {
119939,
120591,
123112,
307367,
308873,
1296048,
},
["墨墨出现云雾"] = {
119947,
},
["拉瑟斯击退"] = {
119950,
},
["拉瑟斯之咬"] = {
119951,
},
["召唤拉瑟斯"] = {
119953,
},
["召唤蓝马鞍"] = {
119954,
},
["召唤石头包"] = {
119955,
},
["恐惧喷射"] = {
119956,
119958,
120047,
},
["珠鳍的祝福"] = {
119966,
},
["Jade Mines Cave-In"] = {
119967,
},
["Summon Experienced Guide (Gossip)"] = {
119968,
},
["Quest - Father and Son Reunion - Wu-Peng Rescued"] = {
119969,
},
["Quilen Pounce Recovery"] = {
119970,
},
["Jade Mines Cave-In Dustfall"] = {
119972,
},
["Quest - Father and Son Reunion - Award Kill Credit"] = {
119977,
},
["Fire Lotus Incense (Visual)"] = {
119978,
},
["回旋风暴"] = {
121251,
121252,
135696,
153905,
153907,
261476,
261478,
261480,
261508,
261510,
261511,
},
["锦鱼人竹筏"] = {
119987,
},
["钓鱼竿"] = {
119989,
150189,
225317,
253105,
253128,
377829,
454446,
454447,
457186,
457311,
457312,
457313,
457314,
457315,
457316,
1214875,
1237759,
},
["Summon Sappling"] = {
119990,
119991,
120071,
},
["Summon Mogu Fleshrender Event"] = {
120012,
},
["风暴前的平静"] = {
120014,
},
["鲜血牺牲"] = {
120022,
},
["冲破牢笼"] = {
120025,
},
["Quest - Father and Son Reunion - Summon Completion Wu-Peng"] = {
120028,
},
["玉魂（被动）"] = {
120033,
},
["Quest - Kun-Lai Summit - Gorai to Staff Beam Dummy"] = {
120039,
},
["Fresco Scene"] = {
120049,
120134,
132208,
},
["笨拙冲锋"] = {
120051,
120052,
134526,
134527,
136335,
142587,
142588,
145077,
145079,
145081,
183801,
183802,
183805,
274951,
274952,
274954,
274955,
1232597,
1232600,
1232601,
1232603,
},
["Quest - Kun-Lai Summit - The Ritual - Cleansing Corpse Kill Credit + Phase"] = {
120058,
},
["Eat Trog"] = {
120064,
},
["毒雾"] = {
120067,
120068,
168933,
265682,
300670,
325836,
},
["捕捉仙灵猫"] = {
120072,
},
["Quest - Kun-Lai Summit - Corpse Cleansing Dummy"] = {
120073,
},
["恶毒撕扯"] = {
120076,
},
["牦牛撞击"] = {
120077,
},
["首领表情"] = {
120078,
121254,
122133,
122182,
313353,
314393,
401691,
},
["召唤利斧"] = {
120083,
},
["煽动狂乱"] = {
120093,
206725,
},
["召唤利刃"] = {
120094,
},
["Mantid Execution"] = {
120104,
},
["Quest - Kun-Lai Summit - Player Summon Quest Staff"] = {
120105,
},
["Adjules Chow Time"] = {
120113,
},
["Horde Intro Scene"] = {
120114,
},
["Quest - Kun-Lai Summit - Force Player Cleanup Sha"] = {
120116,
},
["Quest - Kun-Lai Summit - Cleanup Sha Pools"] = {
120121,
},
["武器架"] = {
120122,
201315,
},
["野蛮之力药水"] = {
120125,
},
["全归你了：完成"] = {
120128,
},
["蓝色螳螂妖标记"] = {
120130,
},
["红色螳螂妖标记"] = {
120133,
},
["绿色螳螂妖标记"] = {
120135,
},
["十字弩"] = {
120137,
191757,
334920,
},
["Quest - Kun-Lai Summit - Cleanup Sha Pool Visual"] = {
120138,
},
["召唤手弩"] = {
120139,
},
["Portal Effect: Dalaran, Ancient"] = {
120144,
},
["Wounded Defender Despawn Aura"] = {
120150,
},
["Wounded Defender Healing Tracker Proc"] = {
120152,
},
["全归你了：骚扰工头"] = {
120153,
},
["召唤莫苦"] = {
120154,
122096,
127968,
},
["Wounded Defender Heal Tracker Dummy Aura"] = {
120156,
},
["全归你了：孟之爱"] = {
120158,
},
["变成石头"] = {
120162,
319611,
1235273,
},
["被逐的林精"] = {
120164,
},
["祝福硬币"] = {
120171,
},
["福气硬币"] = {
120172,
},
["幸运硬币"] = {
120173,
1248970,
},
["好运硬币"] = {
120174,
},
["幸运星硬币"] = {
120175,
},
["游学者印记"] = {
120176,
},
["游学者徽章"] = {
120177,
},
["游学者符记"] = {
120178,
},
["游学者奖章"] = {
120179,
},
["游学者徽记"] = {
120180,
},
["Heroic Transition"] = {
120193,
},
["巨龙火炮"] = {
120205,
120706,
125644,
},
["Pure Light Visual"] = {
120216,
},
["Track Switch Visual (Opened)"] = {
120228,
},
["Track Switch Visual (Closed)"] = {
120229,
},
["Spawn Fodder 01"] = {
120230,
120231,
},
["Spawn Fodder 02"] = {
120233,
120234,
},
["Spawn Fodder 03"] = {
120239,
120240,
},
["Spawn Fodder 04"] = {
120241,
120242,
},
["General Trigger - 30 - Self"] = {
120253,
},
["攀山者印记"] = {
120254,
},
["攀山者勋章"] = {
120255,
},
["攀山者徽记"] = {
120256,
},
["攀山者徽标"] = {
120257,
},
["攀山者徽章"] = {
120258,
},
["Fire Channeling"] = {
120264,
167656,
170528,
},
["征服者之焰"] = {
120266,
},
["腐蚀焦油"] = {
120778,
},
["Dragon Cannon AICast"] = {
120276,
},
["Jeweled Macaw Aura"] = {
120279,
},
["Jeweled Macaw Aggro"] = {
120280,
},
["Ping Jeweled Macaw"] = {
120281,
},
["召唤希克提克肢节"] = {
120282,
},
["Infested"] = {
120283,
},
["Cosmetic Fighting"] = {
120286,
120287,
},
["恐惧之境"] = {
120289,
},
["Pearlfin Completion"] = {
120290,
},
["Flag Fireworks"] = {
120291,
120294,
120295,
},
["攻击波"] = {
120293,
},
["Spawn Fodder Master"] = {
120297,
120307,
},
["缚魂"] = {
122024,
122025,
124822,
211967,
228394,
228395,
228470,
255589,
375751,
1263634,
},
["惊惧咆哮"] = {
120304,
120310,
},
["Quest - Kun-Lai Summit - Defense of Shado-Pan Completion Ping (NLC)"] = {
120311,
},
["Test Amber State"] = {
120313,
},
["皇帝的烙印"] = {
120325,
120329,
120330,
120331,
},
["Quest - Arrow Visual"] = {
120326,
},
["Save Cliffhanger 1"] = {
120327,
},
["Save Cliffhanger 2"] = {
120328,
},
["召唤乔乔"] = {
120345,
},
["Stormwind Pandaren Intro: Despawn Summons/Refresh Phase"] = {
120346,
},
["触发火焰陷阱"] = {
120349,
},
["召唤瓦里安"] = {
120352,
},
["Alliance Ship Periodic"] = {
120356,
},
["弹幕射击"] = {
120360,
120361,
188822,
216149,
216150,
216151,
218947,
218959,
264953,
264984,
285053,
285054,
312467,
312468,
312473,
358306,
358308,
358312,
358318,
363350,
363351,
364374,
459796,
1258489,
1258495,
1258499,
1260701,
1299830,
},
["Quest - Kun-Lai Summit - Light Incense Kill Credit"] = {
120362,
},
["纯净之光"] = {
120363,
120366,
454653,
},
["击退陷阱"] = {
120365,
},
["让我来！"] = {
120368,
},
["Trigger Zuni Whisper"] = {
120370,
},
["横扫万顷"] = {
120372,
},
["Trigger Guards to Jump"] = {
120376,
},
["精神攻击"] = {
246884,
246889,
},
["巨柱打击"] = {
120383,
},
["熔喉下潜"] = {
120384,
},
["Set Spawn Location"] = {
120385,
},
["Reverse General Trigger 1"] = {
120386,
253614,
258014,
},
["Trigger Guards to Jump 1"] = {
120387,
},
["追寻光芒"] = {
120388,
120392,
120441,
129122,
},
["Trigger Guard 3"] = {
120393,
},
["无尽黑暗"] = {
120406,
139964,
252909,
353040,
353491,
359932,
1241188,
1286258,
1286263,
1286264,
},
["Trigger Guard 4"] = {
120396,
},
["占据之煞"] = {
120398,
},
["酒桶持有者"] = {
120399,
},
["Sprite Holding Volatile Orb, Both Hands Holding"] = {
120401,
},
["搬运腐蚀焦油"] = {
120402,
123032,
},
["Barrel Ride Vehicle, Ready"] = {
120403,
},
["抓木桶"] = {
120405,
},
["满能量"] = {
120409,
},
["Sprite Holding Volatile Orb"] = {
120412,
},
["Ready Barrel"] = {
120413,
},
["扔掷易爆之球"] = {
120495,
},
["Reverse General Trigger 3"] = {
120417,
},
["Varian's Phase/Invis Aura"] = {
120418,
},
["影踪派飞剑"] = {
120431,
120432,
},
["暗影鞭笞"] = {
183751,
212028,
238044,
430717,
457502,
1300708,
1311941,
},
["清理毁灭"] = {
120439,
},
["魔古跳跃"] = {
120443,
120444,
},
["空桶"] = {
120447,
120462,
120474,
},
["Looney Toons Smoke Combat"] = {
120452,
},
["Challenge Mode Start - Channel"] = {
120454,
},
["零点能量"] = {
120470,
},
["Drain Barrel (Base)"] = {
120473,
},
["Shado-Pan Sword Flavor Aura"] = {
120486,
},
["利剑漩涡"] = {
120487,
120489,
},
["怒意猛踢"] = {
120488,
},
["Sword Whirl Allowed Aura"] = {
120490,
},
["Taxi: Serpent's Spine to East Temple"] = {
120491,
},
["举行超度仪式"] = {
120492,
1225869,
},
["Quest - Kun-Lai Summit - Shado-Pan Spirit Visuals"] = {
120493,
},
["Quest - Kun-Lai Summit - Shado-Pan Spirit Visuals pt. 2"] = {
120494,
},
["Quest - Kun-Lai Summit - Liu of the Thousand Blows Kill Credit"] = {
120496,
},
["Quest - Kun-Lai Summit - Summon Liu Spirit"] = {
120497,
},
["Quest - Kun-Lai Summit - Force Player to Summon Liu Spirit"] = {
120498,
},
["召唤穆山劫掠者"] = {
120500,
},
["丢下影踪派长剑"] = {
120503,
120504,
},
["踢木桶"] = {
120505,
},
["Quest - Kun-Lai Summit - To The Wall! Flight Path"] = {
120506,
},
["Forcecast Drain Barrel"] = {
120511,
120513,
},
["Large Blue Aura"] = {
120518,
},
["Quest - Kun-Lai Summit - Shado-Master Zhiyao Kill Credit"] = {
120535,
},
["Quest - Kun-Lai Summit - Summon Zhiyao Spirit"] = {
120536,
},
["Quest - Kun-Lai Summit - Force Player to Summon Zhiyao Spirit"] = {
120537,
},
["炸弹按钮"] = {
120538,
},
["把他们轰下去！"] = {
120546,
},
["冬花关防御者"] = {
120547,
},
["Valley of Power Scenario: Skybox Effect"] = {
120549,
},
["Rising Serpent Fist Effect"] = {
120550,
},
["谦卑的土地精"] = {
120557,
},
["轰击保护"] = {
120561,
},
["变形为土地精效果"] = {
120565,
},
["变形为土地精"] = {
120566,
},
["Varian Gets Punched Scene"] = {
120568,
},
["Lorewalker Story Actor"] = {
120576,
},
["Storytime: The Humble Grummle"] = {
120580,
},
["天堂雕文"] = {
120581,
124466,
},
["Forcecast The Humble Grummle"] = {
120582,
},
["树脂喷洒"] = {
120586,
},
["故事时间"] = {
120589,
1298009,
1301003,
},
["Pose"] = {
120613,
120650,
120651,
},
["Quest - Kun-Lai Summit - Shiya Boldblade Kill Credit"] = {
120622,
},
["Quest - Kun-Lai Summit - Summon Shiya Spirit"] = {
120623,
},
["Quest - Kun-Lai Summit - Force Player to Summon Shiya Spirit"] = {
120625,
},
["召唤恐惧织网蛛爬墙者"] = {
120627,
},
["Waterspout and Huddle Timing"] = {
120638,
},
["青铜"] = {
120661,
415564,
443452,
443453,
443520,
1229352,
1229353,
1229354,
},
["石头"] = {
120663,
141067,
141070,
168975,
173540,
173584,
279976,
338290,
338292,
338299,
338314,
338316,
340062,
344974,
381720,
381843,
386121,
386122,
},
["赤裸惊恐"] = {
120669,
131852,
131853,
},
["Horde Intro Cannonfire"] = {
120673,
},
["召唤灵魂撕裂者之球"] = {
120674,
},
["Soul Severer Cosmetic Spell"] = {
120677,
131692,
},
["朝我开火"] = {
120678,
121098,
},
["凶暴野兽"] = {
120694,
191184,
459884,
1306960,
},
["幽灵精华"] = {
120681,
120764,
120805,
120808,
120943,
121109,
121131,
121132,
},
["Horde Intro Cannonfire HITS"] = {
120682,
},
["鳄鱼休眠"] = {
120683,
},
["Shoot Me Aura"] = {
120685,
},
["Shadow Explosion, Cosmetic"] = {
120686,
},
["Shadow Explosion, Cosmetic (CREATURE)"] = {
120689,
},
["Zouchin Village - Zandalari Attack"] = {
120690,
},
["愤怒之火"] = {
120698,
},
["Knockback, Area 150"] = {
120702,
},
["Transformation Smoke Visual"] = {
120704,
},
["Horde Intro Alliance Cannonfire"] = {
120705,
},
["复苏之魂"] = {
120717,
},
["Reverse Cast Ride (Allow Aura While Dead)"] = {
120718,
},
["Cosmetic - Eat Raw Meat"] = {
120719,
129363,
},
["Lorewalker Stage Effect - Light Beam: Feralas Blue"] = {
120720,
},
["Dreadspinner Ping"] = {
120737,
},
["Summon Yak - Neverrest Cart - 1"] = {
120739,
},
["Summon Yak - Neverrest Cart - 2"] = {
120740,
},
["Summon Ji-Lu's Cart -> Vehicle"] = {
120741,
},
["怒之云"] = {
120743,
120824,
142432,
},
["Hate Periodic (DNT)"] = {
120744,
},
["螳螂妖大军"] = {
120745,
123463,
},
["Orgrimmar Pandaren Intro: Despawn Summons/Refresh Phase"] = {
120750,
},
["狂乱战士"] = {
120757,
},
["速度飞升"] = {
120758,
},
["Quest - Kun-Lai Summit - Taxi Path Off Wall"] = {
120762,
},
["Quest - Kun-Lai Summit - Summon Lao-Chen for Transition off Wall"] = {
120763,
},
["琥珀咒语"] = {
120766,
120814,
},
["针刺"] = {
131589,
152265,
267545,
316360,
},
["Launch Quest - The Lorewalkers"] = {
120771,
},
["Caustic Tar Clear Boss Buff"] = {
120772,
},
["古灵精怪"] = {
120776,
120777,
},
["瀑流"] = {
120840,
127631,
},
["Nope: Dragon Gun Area Flames"] = {
120796,
},
["Quest - Kun-Lai Summit - Keg Bomb Movement Tracker"] = {
120812,
},
["冷酷追杀"] = {
120817,
196029,
240956,
315918,
315945,
389819,
394828,
394829,
444776,
446040,
446044,
1262514,
1262516,
1262517,
},
["免疫锁定"] = {
120832,
318060,
},
["召唤好运的蓝麻绳"] = {
120833,
},
["彻底炸飞"] = {
120841,
},
["点燃酒桶"] = {
120842,
},
["苦艾咒语"] = {
120848,
120849,
},
["音之咒语"] = {
120850,
120851,
120883,
120884,
},
["风之咒语"] = {
120852,
120853,
},
["Pandaren Arrows 01 Stack"] = {
120856,
},
["Quest - Kun-Lai - Move Player Back to Start Point"] = {
120857,
},
["冻血的击退"] = {
120859,
},
["Frozengore's Knockback Aura"] = {
120860,
},
["Replace Stand with Dance"] = {
120861,
},
["Replace Stand with Cheer"] = {
120862,
},
["Replace Stand with Rude"] = {
120863,
},
["Replace Stand with Shout"] = {
120864,
},
["Replace Stand with Laugh"] = {
120866,
},
["Replace Stand with Applaud"] = {
120867,
},
["Nope: Pop Sound"] = {
120874,
},
["Nope: Dragon Gun Area Flames Hatchling"] = {
120889,
},
["Spawn Invisibility, 5 sec"] = {
120918,
},
["Spawn Invisibility, 8 sec"] = {
120919,
},
["Spawn Invisibility, 10 sec"] = {
120920,
},
["Spawn Invisibility, 2 sec"] = {
120921,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Lao-Chen (Start)"] = {
120922,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Ban"] = {
120923,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Suna"] = {
120924,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Lin"] = {
120925,
},
["Saurok MountSelf Anim"] = {
120927,
},
["砍你！"] = {
120928,
},
["Quest - Generic Quest Ping"] = {
120931,
},
["Quest - Kun-Lai Summit - Summon Barrel Bunny"] = {
120933,
},
["Quest - Kun-Lai Summit - Force Creator to Summon Barrel Bunny"] = {
120934,
},
["眩晕！"] = {
120936,
},
["Quest - Kun-Lai Summit - Launch Yaungol Oil Barrel"] = {
120937,
},
["地砖"] = {
120941,
},
["煞"] = {
120944,
},
["奇奥奇奥往前冲！"] = {
120947,
},
["滑脚陷阱"] = {
120950,
},
["阻行陷阱"] = {
120951,
},
["Quest - Generic Quest Ping 2"] = {
120952,
},
["Falling Down: Lann's Web"] = {
120953,
},
["Quest - Kun-Lai Summit - To the Last Man Event Cleanup"] = {
120956,
},
["Quest - Kun-Lai Summit - Force Demon Creator Cleanup"] = {
120957,
},
["Makeshift Pandaren Grenade"] = {
120963,
},
["东部寺院烟雾弹"] = {
120967,
},
["Quest - Kun-Lai Summit - To the Last Man Event Cleanup 2"] = {
120973,
},
["侦测玩家"] = {
120979,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Camera"] = {
120988,
},
["Quest - Kun-Lai Summit - Board Camera"] = {
120991,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Camera Vehicle"] = {
120992,
},
["Quest - Kun-Lai Summit - Camera Channel Beam"] = {
120999,
},
["Remove 85% Flag on Mantid"] = {
121001,
},
["Periodic Aura, Remove 85% Flag on Mantid"] = {
121002,
},
["召唤发狂的雪人"] = {
121003,
},
["Trigger Rampaging Yeti"] = {
121005,
},
["踢酒桶炸弹"] = {
121009,
},
["法力协调"] = {
121039,
},
["清理幽灵精华"] = {
121088,
},
["Quest - Generic Quest Ping 3"] = {
121096,
},
["斩首横扫"] = {
121100,
},
["Quest - Kun-Lai Summit - Launch Finish This!"] = {
121108,
},
["Challenge Mode - 3 Second Warning"] = {
121110,
},
["被树脂包裹"] = {
121116,
121448,
},
["Hellscream's Gift: Teleport Out Blackout"] = {
121123,
},
["轮回之触通知"] = {
121125,
1221044,
},
["轮回之触通知驱动"] = {
121128,
},
["设置焦点"] = {
121136,
},
["射击焦点"] = {
121137,
},
["Force Summon Garrosh"] = {
121139,
},
["Quest - Kun-Lai Summit - Summon Suna for Transition"] = {
121140,
},
["Quest - Kun-Lai Summit - Summon Ban for Ride"] = {
121142,
},
["Quest - Kun-Lai Summit - Board Balloon"] = {
121143,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Baloon"] = {
121144,
},
["Quest - Kun-Lai Summit - Summon Baloon for Ride"] = {
121145,
},
["Quest - Kun-Lai Summit - Board Balloon Seat 3"] = {
121149,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Baloon Seat 3"] = {
121150,
},
["Quest - Kun-Lai Summit - End Baloon Ride"] = {
121151,
},
["Challenge Mode - 2 Second Warning"] = {
121155,
},
["Challenge Mode - 1 Second Warning"] = {
121156,
},
["Challenge Mode - 0 Second GO"] = {
121157,
},
["Challenge Mode - Completed Emote"] = {
121158,
},
["挑战模式——难度光环"] = {
121159,
},
["召唤古焦"] = {
121178,
121179,
},
["静思"] = {
342175,
},
["Quest - Kun-Lai Summit - Summon Ban Guardian"] = {
121187,
},
["Summon Spawn of Gu'jaw"] = {
121191,
},
["强效虎牙铭文"] = {
126997,
},
["强效虎爪铭文"] = {
126996,
},
["强效牛角铭文"] = {
126994,
},
["强效鹤翼铭文"] = {
126995,
},
["英杰5"] = {
121198,
},
["Quest - Kun-Lai Summit - Ban Summons Cleanup"] = {
121199,
},
["携带干草包"] = {
121202,
121204,
121206,
121207,
121208,
121209,
},
["刺颚登场"] = {
121203,
},
["Quest - Kun-Lai Summit - Summon Ban for Monastery"] = {
121205,
},
["携带午餐篮"] = {
121210,
121211,
121212,
121213,
121214,
121215,
},
["携带谷物篮"] = {
121216,
121218,
121222,
121225,
121226,
121227,
},
["Yellow Ball Aura"] = {
121217,
},
["Purple Ball Aura"] = {
121219,
},
["Green Ball Aura"] = {
121220,
},
["Orange Ball Aura"] = {
121221,
},
["Hawkmaster with Hawk Aura"] = {
121240,
},
["Into the Mists Scene"] = {
121243,
},
["怒气渐长"] = {
121246,
342728,
},
["Into the Mists MASTER"] = {
121248,
},
["捅你！"] = {
121249,
},
["醉酿投"] = {
121253,
121255,
123063,
128847,
165148,
172780,
209152,
242686,
317495,
330911,
432228,
432229,
},
["Quest - Kun-Lai Summit - Yaungol Oil Effect"] = {
121258,
},
["投掷干草包"] = {
121264,
},
["投掷午餐篮"] = {
121266,
},
["投掷谷物篮"] = {
121269,
},
["召唤砮皂勇夫"] = {
121270,
},
["Spawn Mantid Fliers Aura"] = {
121276,
},
["Quest - Kun-Lai Summit - Ban Quest Ping"] = {
121277,
},
["力贯千钧"] = {
121283,
},
["土地精长笛"] = {
121294,
140960,
},
["砮荣轰炮"] = {
121298,
121299,
},
["Mogu Spectre Visual"] = {
121303,
},
["Summon Personal Nurong's Gun Vehicle"] = {
121307,
},
["Nurong's Gun Vehicle Visual Aura"] = {
121321,
},
["Zouchin Village (Cloudy/Light Rain)"] = {
121323,
},
["狂暴打击"] = {
121445,
148805,
1251830,
1251893,
1251950,
},
["快干树脂"] = {
122063,
},
["卡拉克西音叉"] = {
121490,
122796,
126377,
},
["共鸣脉冲"] = {
121491,
121492,
121503,
121515,
121516,
121530,
121531,
121539,
121540,
128460,
128461,
},
["共鸣脉冲消失"] = {
121493,
},
["ScaryCam"] = {
121529,
},
["黑暗恐惧"] = {
121532,
296800,
},
["琥珀呕吐"] = {
121533,
123472,
},
["Ping Random Unburrow Bunny"] = {
121534,
},
["黑铁狙击枪"] = {
121535,
},
["See Quest Invis 05 (Paragon 1)"] = {
121537,
},
["Self Submerge Trigger"] = {
121538,
},
["召唤非离"] = {
121542,
},
["Into the Mists TELEPORT TIMER"] = {
121543,
},
["Into the Mists MASTER 02"] = {
121544,
},
["Into the Mists Scene - JF"] = {
121545,
},
["Jade Forest - Unlearned Flight to Cliffside 01"] = {
121553,
},
["Jade Forest - Unlearned Flight to Cliffside 02"] = {
121554,
},
["Jade Forest - Unlearned Flight to Cliffside 03"] = {
121555,
},
["Jade Forest - Unlearned Flight to Cliffside 04"] = {
121556,
},
["Replace Stand with No"] = {
121568,
},
["Replace Stand with Cry"] = {
121569,
},
["Replace Stand with Ready 1H"] = {
121571,
},
["Portal Effect: Wreck of the Sky Shark"] = {
121574,
121606,
},
["怨毒"] = {
121580,
154439,
154440,
342377,
430014,
474724,
},
["制作箭靶"] = {
121618,
},
["Galleon Anim Replacement Set"] = {
121619,
},
["Between a Saurok and a Hard Place"] = {
121626,
},
["Forcecast Between a Saurok and a Hard Place"] = {
121627,
},
["扔掉暴乱盾牌"] = {
121628,
121629,
},
["抽取精华"] = {
121631,
121644,
121880,
152325,
152328,
},
["The Klaxxi Council: Begin Taxi"] = {
121637,
},
["Storytime: Between a Saurok and a Hard Place"] = {
121643,
},
["Forcecast Riot Shield Throw Away"] = {
121649,
},
["Drop All Remaining Archery Targets"] = {
121654,
},
["Grunt Reaction - Ranged"] = {
121724,
},
["召唤祝踏岚"] = {
121676,
122468,
125252,
129611,
130890,
130891,
130963,
131735,
131758,
141571,
208411,
},
["Cosmetic - Small Dust (Thunder King Tablet)"] = {
121684,
},
["Mount/Morph World Impact Only"] = {
121720,
},
["投掷砖块"] = {
121762,
465426,
},
["To Bridge Earth and Sky: Cancel Aura"] = {
121766,
},
["库尔提克的命运"] = {
121774,
121782,
121784,
},
["Ring Worm Intro Teleport"] = {
121776,
},
["Start Ring Worm Intro Camera"] = {
121780,
},
["Ring Worm Intro Camrea Teleport Timer"] = {
121781,
},
["Ring Worm Intro Guardian Ping and Phase Update"] = {
121785,
},
["Ring Worm Quest Start Guardian Ping"] = {
121786,
},
["影踪派绳索"] = {
121798,
130559,
},
["瑟拉提克的命运"] = {
121802,
121803,
121804,
},
["RAF Mount III"] = {
121805,
},
["扎尔提克的命运"] = {
121807,
121809,
121812,
},
["战斗贤才"] = {
121817,
129914,
453327,
453328,
453334,
},
["群兽奔腾"] = {
130201,
178875,
193924,
201430,
201591,
201594,
201610,
234053,
234060,
234490,
234491,
234496,
263587,
362410,
362411,
},
["影踪派绳索光环"] = {
121831,
},
["捡酒桶"] = {
121863,
},
["捡酒杯"] = {
121864,
},
["你死定了！"] = {
121865,
127657,
127659,
},
["召唤火药桶"] = {
121868,
},
["Spawn Unga Totem Corpse"] = {
121869,
},
["投掷火药桶"] = {
121870,
206200,
348499,
348500,
348501,
348502,
348705,
},
["投掷切肉刀"] = {
121871,
121872,
121888,
},
["炸药桶目标状态"] = {
121873,
},
["琥珀监牢"] = {
121874,
121876,
121881,
121885,
129078,
417736,
417786,
},
["你完蛋了！"] = {
121875,
},
["挂钩着陆效果"] = {
121877,
},
["收集的盎迦丛林酒"] = {
121878,
130268,
},
["打翻在地"] = {
121883,
},
["混沌之心"] = {
121884,
},
["将盎迦丛林酒丢入锅中"] = {
121886,
},
["Eye Trigger Ping"] = {
121887,
},
["炸药桶目标定位"] = {
121889,
},
["火眼金睛"] = {
121890,
},
["投掷碎酒瓶"] = {
121891,
},
["坏血病！"] = {
121893,
},
["召唤鹦鹉"] = {
121894,
132944,
},
["召唤腐坏的橘子"] = {
121895,
},
["回旋之刃"] = {
121896,
121897,
121898,
122083,
124850,
124851,
127941,
127946,
155705,
155711,
189200,
189216,
},
["Summon Scurvy Orange (Player)"] = {
121901,
},
["Cancel Throw Cleaver"] = {
121904,
},
["抓橘子"] = {
121905,
},
["收集的酒桶"] = {
121907,
131760,
},
["吃橘子"] = {
121909,
},
["坏血病"] = {
141962,
},
["维生素C"] = {
121913,
},
["踢颅"] = {
121915,
},
["恶鬼变形"] = {
121916,
127534,
},
["Unga Jungle Brew Keg Scaling Aura"] = {
121917,
},
["召唤绳索"] = {
121919,
121944,
121952,
121956,
186906,
187364,
},
["寒冬号角雕文"] = {
121920,
},
["吃香蕉"] = {
121921,
121925,
393938,
1216998,
1217000,
},
["Break Amber: Initiate"] = {
121922,
132572,
},
["响应扔橘子"] = {
121923,
},
["响应捡橘子"] = {
121924,
},
["Unga Brew Keg Scaling Aura Cover"] = {
121926,
},
["Force Player to Ping Throw"] = {
121927,
},
["Force Player to Ping Pickup"] = {
121928,
},
["击晕乌克头领"] = {
121929,
},
["Fixate on Orange Carrier"] = {
121930,
},
["Cannon State"] = {
121932,
},
["Babam Keg Aura"] = {
121933,
},
["盎迦丛林酒"] = {
121934,
},
["猴岛图腾"] = {
121936,
},
["丢下美酒"] = {
121938,
122131,
123538,
130262,
217067,
1236302,
},
["召唤美酒"] = {
121939,
130263,
},
["偷橘子"] = {
121940,
},
["Boss Keg Collected"] = {
121942,
},
["Unga Brew Progress Bar"] = {
121943,
},
["Send Event Cauldron Event Completion"] = {
121945,
},
["Babam Powder Kegs Aura"] = {
121946,
},
["一天一个苹果……"] = {
121947,
},
["寄生增长"] = {
168885,
},
["受挫"] = {
121950,
1280821,
},
["珀酒仙之治疗"] = {
121953,
},
["巴巴姆火箭"] = {
121954,
},
["Brewmaster Bo's Healing Aura"] = {
121955,
},
["Chihozen Binono - Costume"] = {
121959,
},
["拳劈斩"] = {
121960,
},
["火箭弹幕旋风斩"] = {
121962,
},
["将沸腾的盎迦陈酿丢入锅中"] = {
121963,
},
["Spawn Pool of Bad Brew"] = {
121964,
},
["召唤溅出的酒水"] = {
121969,
123204,
},
["Throw Keg Explosion"] = {
121972,
},
["治愈败血症"] = {
121973,
},
["泼酒"] = {
121974,
},
["酒桶裂"] = {
121975,
131124,
},
["Chihozen Binono Keg Aura"] = {
121976,
},
["Despawn Orange"] = {
121977,
},
["坏血病晚期！"] = {
121978,
},
["热带水果风暴"] = {
121979,
121983,
121985,
},
["移除抓取光环"] = {
121980,
},
["不稳定的冲击"] = {
121984,
128303,
128322,
128324,
128325,
128326,
},
["搬运炸药"] = {
121986,
},
["附魔武器 - 魔法武器"] = {
121988,
},
["Magic Weapon (DND)"] = {
121992,
},
["琥珀雕刻刀"] = {
121994,
},
["熔火琥珀"] = {
122004,
},
["Enchantment Passive Test"] = {
122008,
},
["投掷火焰杯"] = {
122022,
},
["Mantid Wave Controller"] = {
122019,
},
["The Klaxxi Council: Taxi Broadcasts"] = {
122020,
},
["追踪宠物"] = {
122026,
1244920,
1244922,
},
["Set Alternate Power to 0"] = {
122040,
},
["猢狲海盗船航行"] = {
122060,
},
["腐蚀树脂"] = {
122123,
128425,
128427,
129005,
},
["Bro Grab"] = {
122068,
},
["酿酒"] = {
122069,
126681,
154331,
208439,
},
["The Klaxxi Council: Kill Credit"] = {
122070,
},
["死亡之惧"] = {
122078,
296810,
},
["炸弹携带者"] = {
122079,
},
["The Klaxxi Council: Trigger Set 01"] = {
122084,
},
["The Klaxxi Council: Trigger Kil'ruk 01"] = {
122085,
},
["Escort In Progress"] = {
122088,
122089,
},
["Fiery Aura LARGE"] = {
122091,
},
["逗你玩"] = {
307819,
},
["召唤巴图"] = {
122104,
},
["艾露恩之眷"] = {
122114,
},
["非常坏的牦牛"] = {
122124,
},
["Throw Keg Visual"] = {
122129,
},
["自由的翔龙"] = {
122132,
},
["Summon Ghosts from Urns - Summons"] = {
122137,
},
["召唤盎迦伏击者"] = {
122148,
},
["克尔鲁克误导"] = {
122156,
},
["死亡天使"] = {
122158,
123075,
131767,
141859,
148652,
},
["掠风"] = {
122161,
},
["Motherseed Visual Aura"] = {
122162,
},
["骑木桶"] = {
122163,
122169,
},
["漂浮的母种"] = {
122165,
},
["Reverse Cast Reave"] = {
122166,
},
["Cosmetic - Loot Sparkles - GREEN"] = {
122170,
},
["里基屯赞歌"] = {
122171,
122957,
128415,
},
["召唤上古游魂"] = {
122172,
},
["Forcecast Summon Ancient Haunt"] = {
122173,
},
["处理遗体"] = {
122177,
122187,
122188,
},
["召唤大鸟"] = {
122178,
},
["暗影宝珠"] = {
122183,
429876,
},
["召唤觅桶者"] = {
122184,
125918,
},
["生命追踪"] = {
122185,
},
["传送门：盎迦猴岛"] = {
122186,
},
["珀的回春酒雾"] = {
122194,
123888,
123889,
123908,
},
["Kill Credit WEST"] = {
122195,
},
["Kill Credit SOUTHEAST"] = {
122196,
},
["Kill Credit NORTHEAST"] = {
122197,
},
["音波目标"] = {
122201,
},
["Quest - Townlong Steppes - Destroy Yak"] = {
122202,
},
["Barrel Targeting"] = {
122205,
122537,
},
["铁腹烈酒"] = {
122206,
},
["青玉烈焰"] = {
122208,
122210,
},
["召唤掠风者"] = {
122209,
},
["巨型仇灰"] = {
122213,
},
["Set Anchor Point"] = {
122219,
},
["Reverse Cast Ride S3 (Seat 1 target)"] = {
122227,
},
["Reverse Cast Ride S4 (Seat 2 Target)"] = {
122228,
},
["晶化沥青"] = {
122246,
},
["Light's Hammer Cosmetic"] = {
122257,
122258,
158407,
158408,
338929,
},
["被诅咒的酒"] = {
122260,
},
["PRK Test II"] = {
122261,
},
["Horde Intro Alliance Cannonfire Trails"] = {
122262,
},
["Complete \"Make A Fighter Out of Me\" Clean Up"] = {
122264,
},
["Cancel Aura: Angel of Death Preview"] = {
122265,
},
["废土遗物"] = {
122266,
},
["废土印记"] = {
122267,
},
["废土徽章"] = {
122268,
},
["废土纹章"] = {
122269,
},
["废土徽记"] = {
122270,
},
["Shomi Kill Credit"] = {
122271,
124304,
124306,
},
["Shomi Quest Giver Record On"] = {
122272,
},
["躯不坏"] = {
122278,
123715,
175395,
},
["金创药"] = {
122280,
427296,
467281,
},
["Hold Barrel"] = {
122297,
155438,
},
["非离守护光环"] = {
122298,
},
["Cancel Impaling Spear"] = {
122299,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts"] = {
122308,
},
["古陵印记"] = {
122309,
},
["古陵符记"] = {
122310,
},
["古陵徽章"] = {
122311,
},
["古陵奖章"] = {
122312,
},
["古陵徽记"] = {
122313,
},
["怜悯印记"] = {
122314,
},
["忠诚印记"] = {
122315,
},
["优雅印记"] = {
122316,
},
["耐心印记"] = {
122317,
},
["奉献印记"] = {
122318,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 4"] = {
122330,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 3"] = {
122331,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 2"] = {
122332,
},
["Cosmetic - Soul Trap"] = {
122335,
},
["超声波之环"] = {
122336,
},
["Thousand Fists"] = {
122337,
},
["选择非离"] = {
122338,
},
["选择雪华"] = {
122339,
},
["选择雅丽亚·圣言者"] = {
122340,
},
["Scene Timer 01"] = {
122341,
},
["Locate Paragon 4 Quest Credit"] = {
122342,
},
["Cut to Black"] = {
122343,
},
["有木桶"] = {
122345,
},
["指定酒桶"] = {
122346,
122347,
},
["酒桶"] = {
122353,
140335,
},
["召唤雪华"] = {
122356,
},
["召唤雅丽亚·圣言者"] = {
122357,
},
["猢狲海盗船返航"] = {
122361,
},
["运送干净的桶"] = {
122363,
},
["死亡飞机"] = {
122364,
},
["生命重塑"] = {
122370,
122784,
124136,
},
["猢狲杀手"] = {
122373,
124001,
124013,
},
["Forcecast Hozenbane"] = {
122374,
},
["丢掉酒桶"] = {
122376,
212582,
},
["Zhu's Despair: Quintessence Repo Yi-Mo"] = {
122384,
},
["Forcecast Barrel Drop"] = {
122385,
},
["射弩"] = {
122391,
165426,
182106,
276657,
377722,
},
["无法动弹"] = {
353997,
},
["琥珀爆炸"] = {
133603,
312246,
312261,
},
["懦夫！"] = {
122399,
},
["狂暴之鱼"] = {
122404,
},
["刃雨"] = {
122406,
122407,
239082,
393270,
393278,
393282,
393289,
},
["库尔提克打击"] = {
122409,
123962,
123963,
},
["投掷主手"] = {
122410,
},
["猛掷"] = {
122413,
122418,
122420,
185902,
185903,
185966,
185979,
},
["吐酒"] = {
122414,
},
["Spewing Brew (Catch)"] = {
122417,
},
["踢酒桶"] = {
122419,
},
["拔瓶塞"] = {
122436,
},
["Sha Active"] = {
122438,
},
["Quest - Townlong Steppes - Summon Protector Yi"] = {
122441,
},
["召唤老陈"] = {
122442,
122459,
122463,
125250,
},
["Energy Drain & 50% HP"] = {
122452,
},
["活性金"] = {
122453,
124176,
},
["龟踏"] = {
122462,
122469,
},
["大象无形"] = {
122464,
122465,
353361,
353362,
357819,
},
["业报之触"] = {
122470,
125174,
},
["Ping - Player is <= 50% Health"] = {
122471,
},
["Ping - Player is <= 25% Health"] = {
122472,
},
["Generic - Register with Demon Creator as Health Listener"] = {
122476,
},
["乌克的酒桶光环"] = {
122478,
},
["Snatch Master's Flame Backup Aura Timer"] = {
122483,
},
["Forced Open Edict of Temperance"] = {
122484,
},
["Forced Open Edict of Temperance Aura"] = {
122486,
},
["雄鹰守护"] = {
122487,
186289,
},
["猎豹守护"] = {
122489,
186257,
186258,
186283,
203233,
263829,
356781,
391082,
391337,
},
["豹群守护"] = {
122490,
},
["Cosmetic Shadow Channel"] = {
122499,
177757,
},
["催长剂"] = {
122500,
},
["胡萝卜之力"] = {
122501,
},
["加速米饭"] = {
122502,
},
["燃烧的琥珀"] = {
122503,
},
["Generic - Unregister with Demon Creator as Health Listener"] = {
122505,
},
["Trigger Lao-Chin Holdout Finished Line"] = {
122508,
},
["销蚀琥珀"] = {
122516,
123156,
},
["Clear Has Barrel"] = {
122518,
},
["Trigger Lao-Chin Holdout Turn-in Despawn"] = {
122521,
},
["Drain Barrel (Top)"] = {
122522,
},
["Summon Mantid Shooting Gallery Boss Aura"] = {
122525,
},
["Summon Mantid Shooting Gallery Boss"] = {
122526,
},
["小精龙"] = {
122529,
122564,
123309,
123311,
},
["Rude Wakening: Boss Whisper 1"] = {
122530,
},
["Flying Boss Kill Credit"] = {
122533,
},
["Rude Wakening: Sonic Pulse"] = {
122536,
},
["Rude Wakening: Malik Rises"] = {
122544,
},
["See Quest Invis 06 (Paragon 2)"] = {
122545,
},
["任务 - 酒桶爆炸可视"] = {
122546,
},
["Boss Proximity Aura"] = {
122548,
},
["Brewmoon Festival Teleport"] = {
122549,
},
["Rude Wakening: Trigger Malik 01"] = {
122550,
},
["清理书架"] = {
122553,
},
["The Challenger's Ring: Summon Snow Blossom Actor"] = {
122554,
},
["The Challenger's Ring: Summon Snow Blossom Fighter"] = {
122557,
},
["Generic - Timer Aura"] = {
122558,
},
["See Corpse Aura"] = {
122559,
},
["Invisible Corpse Aura"] = {
122560,
},
["Force Nearby Players to Phase Update"] = {
122561,
},
["召唤砮荣"] = {
122563,
124159,
125249,
129162,
},
["训练朔弥"] = {
122565,
},
["Start Spyglass Camera"] = {
122566,
},
["身心一体"] = {
122567,
},
["魂卫头盔"] = {
122568,
},
["魂卫护肩"] = {
122569,
},
["魂卫胸甲"] = {
122570,
},
["魂卫护手"] = {
122571,
},
["魂卫护腿"] = {
122572,
},
["魂卫护腕"] = {
122573,
},
["魂卫长靴"] = {
122574,
},
["魂卫腰带"] = {
122575,
},
["幽冥锻铁头盔"] = {
122576,
},
["幽冥锻铁护肩"] = {
122577,
},
["幽冥锻铁胸甲"] = {
122578,
},
["幽冥锻铁护手"] = {
122579,
},
["幽冥锻铁护腿"] = {
122580,
},
["幽冥锻铁护腕"] = {
122581,
},
["幽冥锻铁长靴"] = {
122582,
},
["幽冥锻铁腰带"] = {
122583,
},
["轻钢头盔"] = {
122584,
},
["轻钢护肩"] = {
122585,
},
["轻钢胸甲"] = {
122586,
},
["轻钢护手"] = {
122587,
},
["轻钢护腿"] = {
122588,
},
["轻钢护腕"] = {
122589,
},
["轻钢长靴"] = {
122590,
},
["轻钢腰带"] = {
122591,
},
["精工轻钢头盔"] = {
122608,
},
["精工轻钢护肩"] = {
122609,
},
["精工轻钢胸甲"] = {
122610,
},
["精工轻钢护手"] = {
122611,
},
["精工轻钢护腿"] = {
122612,
},
["精工轻钢护腕"] = {
122613,
},
["精工轻钢长靴"] = {
122614,
},
["精工轻钢腰带"] = {
122615,
},
["幽冥万能钥匙"] = {
122633,
},
["轻钢护盾"] = {
122635,
},
["魂卫护盾"] = {
122636,
},
["锻索之斧"] = {
122637,
},
["幽冥锻铁之刃"] = {
122638,
},
["幻影之锤"] = {
122639,
},
["灵刃斩杀者"] = {
122640,
},
["幽冥碎片"] = {
122641,
},
["Villagers Greet You"] = {
122657,
122658,
},
["Cosmetic - Drink In Chair"] = {
122659,
},
["JEWELCRAFTING TEMPLATE"] = {
122660,
},
["雕饰指环"] = {
122661,
},
["影火项链"] = {
122662,
},
["占卜劣生石"] = {
122663,
},
["大地之心"] = {
122664,
},
["劣生石影戒"] = {
122665,
},
["领主玺戒"] = {
122666,
},
["亡狮之戒"] = {
122667,
},
["血之指环"] = {
122668,
},
["深海映像"] = {
122669,
},
["魔像毁灭者护符"] = {
122670,
},
["遗孀项链"] = {
122671,
},
["青空法师之环"] = {
122672,
},
["虎纹石垂饰"] = {
122673,
},
["精致蛟眼石"] = {
122674,
},
["朴素蛟眼石"] = {
122675,
},
["闪耀蛟眼石"] = {
122676,
},
["火花蛟眼石"] = {
122677,
},
["致密蛟眼石"] = {
122678,
},
["诡秘蛟眼石"] = {
122679,
},
["圆润蛟眼石"] = {
122680,
},
["刚硬蛟眼石"] = {
122681,
},
["迅捷蛟眼石"] = {
122682,
},
["精准蛟眼石"] = {
122683,
},
["断裂蛟眼石"] = {
122684,
},
["闪光蛟眼石"] = {
122685,
},
["恐惧怪虫圣物"] = {
122686,
},
["十歌符记"] = {
122687,
},
["十歌绶带"] = {
122688,
},
["十歌绳结"] = {
122689,
},
["恐惧怪虫徽记"] = {
122690,
},
["凯帕圣树·扎尔圣物"] = {
122691,
},
["凯帕圣树·扎尔印记"] = {
122692,
},
["凯帕圣树·扎尔徽章"] = {
122693,
},
["凯帕圣树·扎尔符记"] = {
122694,
},
["凯帕圣树·扎尔徽记"] = {
122695,
},
["雄壮远足牦牛"] = {
122729,
},
["力与魄"] = {
122718,
314385,
314431,
},
["Portal Effect: Shado-Pan Garrison"] = {
122716,
},
["收集阴影"] = {
122720,
122721,
122722,
122723,
122724,
},
["放射阴影"] = {
122725,
},
["Portal Effect: Shan'ze Dao"] = {
122727,
},
["A Cry in the Dark: Trigger Set 01"] = {
122728,
},
["乘坐牦牛"] = {
122730,
},
["青玉浣熊消失"] = {
122733,
},
["锥体碎裂"] = {
122737,
},
["The Challenger's Ring: Despawn Summons"] = {
122742,
},
["The Challenger's Ring: Summon Yalia Sagewhisper Fighter"] = {
122746,
},
["狂热幽灵的召唤"] = {
122747,
},
["请秘法师鸟羽帽离开"] = {
122750,
},
["请表弟慢热手离开"] = {
122751,
},
["致命弱点"] = {
122757,
123235,
123423,
123424,
123425,
123426,
123427,
123428,
238068,
},
["吐气"] = {
122760,
418269,
418308,
},
["Abandon Challenger's Ring"] = {
122762,
},
["雪华守护光环"] = {
122765,
},
["雅丽亚守护光环"] = {
122766,
},
["恐惧之影"] = {
122767,
339379,
},
["Forcecast Ping Fighter"] = {
122772,
},
["Ping Fighter"] = {
122776,
},
["散魔功"] = {
1243287,
},
["琥珀射线"] = {
122785,
},
["The Challenger's Ring: Summon Yalia Actor"] = {
122787,
},
["Update Phases and Summon Rocks"] = {
122788,
},
["起泡琥珀"] = {
122790,
122977,
128912,
},
["易守护光环"] = {
122793,
},
["琥珀击退"] = {
122798,
},
["Bound With Wood: Create Wood"] = {
122817,
},
["飞掠之尘"] = {
122823,
122825,
122826,
122833,
},
["Test Vehicle"] = {
147984,
},
["超风守护光环"] = {
122830,
},
["Slap Flitterling"] = {
122834,
},
["Blasterboot Jump 02"] = {
122836,
},
["Summon Kaz'tik Visual"] = {
122837,
},
["暴风斩"] = {
122838,
122839,
122842,
122850,
122854,
125689,
125690,
125692,
472662,
},
["Sha Active Sky"] = {
122841,
},
["Blasterboot Jump 01"] = {
122846,
},
["Blasterboot Visual"] = {
122848,
},
["狗吠"] = {
122849,
},
["Raid Warning: I'm Standing In Cleansing Waters"] = {
122851,
},
["吸气"] = {
153713,
153721,
153804,
153913,
153961,
153962,
153999,
154868,
274979,
418258,
418263,
},
["Dogs Hate Me"] = {
122856,
},
["Cancel Fixate Aura on Players"] = {
122859,
},
["金莲旗帜"] = {
122863,
},
["猎犬嘲讽"] = {
122875,
},
["QA Test Disarm"] = {
122876,
},
["QA Test Incapacitate (Mez DR)"] = {
122879,
122880,
},
["无常箭"] = {
122907,
122938,
},
["QA Test 50% snare"] = {
122885,
},
["QA Test 70% Snare"] = {
122886,
},
["QA Test Interrupt"] = {
122887,
},
["QA Test 25% Heal Reduction"] = {
122889,
},
["QA Test Sprint"] = {
122891,
},
["粘丝圣物"] = {
122896,
},
["粘丝印记"] = {
122897,
},
["粘丝徽章"] = {
122898,
},
["粘丝符记"] = {
122899,
},
["粘丝徽记"] = {
122900,
},
["QA Test -100% Energy Regen"] = {
122906,
},
["Houndmaster Dog Chow"] = {
122911,
},
["Shinyseed Visual Aura"] = {
122915,
},
["Houndmaster Braun Eaten"] = {
122916,
},
["金色梦境圣物"] = {
122917,
},
["金色梦境印记"] = {
122918,
},
["金色梦境徽章"] = {
122919,
},
["金色梦境符记"] = {
122920,
},
["金色梦境徽记"] = {
122921,
},
["Dog Leap Boss"] = {
122927,
122932,
},
["犬跃首领"] = {
122929,
},
["摘花"] = {
122934,
},
["Keg Delivery Credit"] = {
122935,
},
["Rescue Captive Spirit Ping"] = {
122937,
},
["漂浮的石块"] = {
122940,
},
["Summon Kaz'tik Precast"] = {
122943,
},
["伊约库克的琥珀形态"] = {
122945,
},
["召唤不稳定的煞魔"] = {
122946,
122952,
122953,
122954,
},
["Statue Freeze Standing Anim Kit"] = {
122947,
},
["无影击"] = {
122949,
122982,
122994,
123017,
125242,
},
["风暴烈酒大妈的琥珀形态"] = {
122951,
},
["煽动咆哮"] = {
122959,
309675,
},
["Elder Shu Bandage Visual"] = {
122961,
},
["Quest - Townlong Steppes - Summon Chao the Voice"] = {
122971,
},
["捍卫"] = {
122972,
122973,
223657,
223658,
259121,
335196,
335198,
401467,
424654,
424655,
},
["召唤恐惧实体"] = {
122995,
122996,
},
["天神腐蚀"] = {
122997,
},
["奥术语言"] = {
122998,
122999,
1235476,
1257704,
1302361,
},
["天降风暴"] = {
123013,
},
["韩的琥珀形态"] = {
123015,
},
["星空专注"] = {
123016,
},
["音速俯冲炸弹"] = {
123021,
123029,
123057,
123065,
128112,
},
["召唤微小恐惧"] = {
123026,
123027,
123038,
123508,
},
["山泽之怒"] = {
123031,
},
["黑暗光球"] = {
123034,
123366,
},
["Mantid Barrel Interact"] = {
123035,
},
["Player Throw Barrel"] = {
123039,
},
["摧心魔"] = {
292573,
1280137,
},
["制作昏迷的琼花鲤鱼物品"] = {
123041,
},
["查看战斗"] = {
123042,
123650,
},
["Quest - Townlong Steppes - Summon Lao-Chin"] = {
123046,
},
["老陈守护光环"] = {
123047,
},
["召唤韩·风暴烈酒"] = {
123048,
},
["Kaz'tik Emerges Ground Effect"] = {
123053,
},
["召唤昏迷的琼花鲤鱼"] = {
123056,
},
["动摇意志"] = {
123059,
},
["冲破束缚"] = {
146708,
},
["Rens' Fishing"] = {
123061,
},
["绿石秘方"] = {
123064,
},
["暴雨天降"] = {
123067,
125075,
},
["Eat Gazelle: Meat"] = {
123068,
},
["Eat Gazelle: Bone"] = {
123069,
},
["吃瞪羚"] = {
123070,
},
["Item - Death Knight T14 DPS 2P Bonus"] = {
123077,
},
["Item - Death Knight T14 DPS 4P Bonus"] = {
123078,
},
["Item - Death Knight T14 Blood 2P Bonus"] = {
123079,
},
["Item - Death Knight T14 Blood 4P Bonus"] = {
123080,
},
["Item - Druid T14 Balance 2P Bonus"] = {
123082,
},
["Item - Druid T14 Balance 4P Bonus"] = {
123083,
},
["Item - Druid T14 Feral 2P Bonus"] = {
123084,
},
["Item - Druid T14 Feral 4P Bonus"] = {
123085,
},
["Item - Druid T14 Guardian 2P Bonus"] = {
123086,
},
["Item - Druid T14 Guardian 4P Bonus"] = {
123087,
},
["Item - Druid T14 Restoration 2P Bonus"] = {
123088,
},
["Item - Druid T14 Restoration 4P Bonus"] = {
123089,
},
["Item - Hunter T14 2P Bonus"] = {
123090,
},
["Item - Hunter T14 4P Bonus"] = {
123091,
},
["Sonic Divebomb Visual"] = {
123094,
},
["Taran Zhu Kill - Achievement"] = {
123095,
},
["Master Snowdrift Kill - Achievement"] = {
123096,
},
["Item - Mage T14 2P Bonus"] = {
123097,
},
["Item - Mage T14 4P Bonus"] = {
123101,
},
["Item - Paladin T14 Holy 2P Bonus"] = {
123102,
},
["Item - Paladin T14 Holy 4P Bonus"] = {
123103,
},
["Item - Paladin T14 Protection 2P Bonus"] = {
123104,
},
["Item - Paladin T14 Protection 4P Bonus"] = {
123107,
},
["Item - Paladin T14 Retribution 2P Bonus"] = {
123108,
},
["Item - Paladin T14 Retribution 4P Bonus"] = {
123110,
},
["Item - Priest T14 Healer 2P Bonus"] = {
123111,
},
["Item - Priest T14 Healer 4P Bonus"] = {
123113,
},
["Item - Priest T14 Shadow 2P Bonus"] = {
123114,
},
["Item - Priest T14 Shadow 4P Bonus"] = {
123115,
},
["Item - Rogue T14 2P Bonus"] = {
123116,
},
["Sha Corruption Cosmetic"] = {
123117,
},
["Item - Rogue T14 4P Bonus"] = {
123122,
},
["Item - Shaman T14 Elemental 2P Bonus"] = {
123123,
},
["Item - Shaman T14 Elemental 4P Bonus"] = {
123124,
},
["Cosmetic Sha Corruption"] = {
123125,
},
["Item - Shaman T14 Enhancement 2P Bonus"] = {
123132,
},
["Item - Shaman T14 Enhancement 4P Bonus"] = {
123133,
},
["Item - Shaman T14 Restoration 2P Bonus"] = {
123134,
},
["Item - Shaman T14 Restoration 4P Bonus"] = {
123135,
},
["Item - Warlock T14 2P Bonus"] = {
123136,
},
["偷酒"] = {
123137,
},
["Item - Warlock T14 4P Bonus"] = {
123141,
},
["Item - Warrior T14 DPS 2P Bonus"] = {
123142,
},
["召唤失窃的酒桶"] = {
123143,
},
["Item - Warrior T14 DPS 4P Bonus"] = {
123144,
},
["Item - Warrior T14 Protection 2P Bonus"] = {
123146,
},
["Item - Warrior T14 Protection 4P Bonus"] = {
123147,
},
["制作恐惧老酒"] = {
123148,
},
["Item - Monk T14 Windwalker 2P Bonus"] = {
123149,
},
["Item - Monk T14 Windwalker 4P Bonus"] = {
123150,
},
["灌注恐惧老酒"] = {
123151,
},
["Item - Monk T14 Mistweaver 2P Bonus"] = {
123152,
},
["Item - Monk T14 Mistweaver 4P Bonus"] = {
123153,
},
["Fists of Fury Visual Target"] = {
123154,
},
["Item - Monk T14 Brewmaster 2P Bonus"] = {
123157,
},
["Item - Monk T14 Brewmaster 4P Bonus"] = {
123159,
},
["Cosmetic - Sit Chair Med (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
123161,
},
["Kill Credit - Widow Greenpaw"] = {
123163,
},
["撒灵魂尘"] = {
123164,
},
["召唤丽亚"] = {
123172,
123186,
},
["疾风步"] = {
123173,
123175,
123180,
123459,
123460,
123462,
157411,
166646,
166812,
166841,
166842,
175362,
175367,
175368,
183480,
364944,
365080,
377860,
460478,
},
["Kill Credit - Pandriarch Windfur"] = {
123174,
},
["Kill Credit - Pandriarch Bramblestaff"] = {
123176,
},
["Kill Credit - Pandriarch Goldendraft"] = {
123178,
},
["惊慌"] = {
123181,
123263,
276948,
389099,
441224,
469903,
1235802,
},
["Dashing Strike Protection"] = {
123183,
},
["不谐力场"] = {
123184,
123255,
123596,
123627,
124856,
124945,
128353,
},
["召唤吴龙"] = {
123187,
},
["召唤吴暮"] = {
123188,
},
["躲藏"] = {
123233,
132362,
132363,
163912,
171125,
176388,
180592,
260526,
265661,
274147,
305606,
362717,
362781,
378819,
378820,
399745,
409388,
453373,
461865,
466199,
471882,
1229684,
1268971,
1268972,
1268976,
1268977,
},
["Kill Credit 01"] = {
123190,
},
["Kill Credit 02"] = {
123191,
},
["Brewmaster 03 Stage 1 Complete"] = {
123195,
},
["护送珀酒仙"] = {
123196,
123201,
},
["Preserved in Amber: Summon Bunny"] = {
123200,
},
["变形：掠风者克尔鲁克"] = {
123202,
},
["韶天支配"] = {
123205,
125156,
},
["滩蟹"] = {
123212,
},
["吉尔尼斯渡鸦"] = {
123214,
},
["Mantid Barrel Active"] = {
123215,
},
["决战颂歌"] = {
123216,
123219,
},
["Mantid Barrel Inactive"] = {
123218,
},
["Iyyokuk's Mind Control Beam"] = {
123220,
},
["战歌"] = {
123223,
143503,
166932,
},
["Mantid Stasis Beam"] = {
123228,
},
["Sha Can Awe: Anduin Guardian Controller"] = {
123230,
},
["土地精货摊A"] = {
123236,
},
["土地精货摊B"] = {
123240,
},
["Cho's Teapot MASTER"] = {
123246,
},
["狂吠"] = {
325204,
},
["召唤里基屯大爷"] = {
123256,
},
["Forked Blade Visual"] = {
123261,
},
["召唤分叉之刃"] = {
123264,
},
["Snow Mound State Visual"] = {
123269,
},
["里基屯的魔咒"] = {
123270,
},
["Mogu Ritual Beam"] = {
123271,
},
["金色魔古雕像开启光环"] = {
123276,
},
["冲撞金色的雕像"] = {
123277,
123283,
123284,
123285,
},
["金色魔古雕像关闭光环"] = {
123281,
},
["Summon Chao for Ring Transition"] = {
123282,
},
["Summon Chao for Fight"] = {
123286,
},
["金色魔古雕像毁灭光环"] = {
123291,
},
["Cancel Chao Fight Aura"] = {
123294,
},
["召唤蜥蜴人攻击者"] = {
123295,
},
["Summon Mogu Caster Attacker"] = {
123296,
},
["Summon Mogu Melee Attacker"] = {
123297,
},
["Forcecast Summon Saurok Attacker"] = {
123298,
},
["Forcecast Summon Mogu Melee Attacker"] = {
123299,
},
["Forcecast Summon Mogu Caster Attacker"] = {
123300,
},
["修剪"] = {
123303,
160328,
374519,
},
["修剪中"] = {
123304,
},
["Tree Being Trimmed"] = {
123305,
},
["召唤载具"] = {
123306,
207456,
207506,
207574,
207575,
209635,
267258,
267453,
332712,
339160,
345064,
1250260,
1250261,
1253883,
1286171,
1286186,
1286421,
1286426,
1290930,
1290932,
},
["Tree Finished"] = {
123307,
},
["See Shapeless Tree"] = {
123308,
},
["See Shaped Tree"] = {
123310,
},
["Stay A While Scene"] = {
123312,
},
["Player Farm - Criteria Debug - All Parched Green Cabbage"] = {
123313,
},
["Force Player to Summon Scene"] = {
123314,
},
["召唤女猎手"] = {
123315,
},
["Player Farm Quest Invisibility 27"] = {
123316,
},
["Ping Cho: Start"] = {
123319,
},
["Ping Cho: Tree Start"] = {
123320,
},
["Ping Cho: Tree Finish"] = {
123321,
},
["Ping Cho: Paint Start"] = {
123322,
},
["Ping Cho: Paint Finish Anduin"] = {
123323,
},
["Ping Cho: Paint Finish Sexy"] = {
123324,
},
["Ping Cho: Paint Finish Abstract"] = {
123325,
},
["Ping Cho: Paint Finish Heroic"] = {
123326,
},
["Ping Cho: Bird Start"] = {
123327,
},
["Ping Cho: Bird Finish"] = {
123328,
},
["Ping Cho: UNUSED"] = {
123329,
},
["Summon Personal Cho"] = {
123331,
132354,
},
["Player Farm - Summon Parched Juicycrunch Carrot"] = {
123335,
},
["Player Farm - Summon Infested Juicycrunch Carrot"] = {
123336,
},
["Player Farm - Summon Wiggling Juicycrunch Carrot"] = {
123338,
},
["Player Farm - Summon Alluring Juicycrunch Carrot"] = {
123339,
},
["Player Farm - Summon Smothered Juicycrunch Carrot"] = {
123340,
},
["Player Farm - Summon Wild Juicycrunch Carrot"] = {
123341,
},
["Summon Lao-Chin for Ring Transition"] = {
123342,
},
["Painting"] = {
123343,
},
["Runty Visual: Carrot"] = {
123345,
},
["绘画"] = {
123346,
123925,
123926,
123927,
},
["Player Farm - Summon Runty Juicycrunch Carrot"] = {
123347,
},
["Picture Being Painted 01"] = {
123348,
},
["Player Farm - Summon Tangled Juicycrunch Carrot"] = {
123349,
},
["Player Farm - Summon Growing Juicycrunch Carrot"] = {
123350,
},
["Summon Lao-Chin for Fight"] = {
123351,
},
["Picture Being Painted 02"] = {
123352,
},
["收割爽脆胡萝卜"] = {
123353,
},
["Player Farm - Summon Ripe Juicycrunch Carrot"] = {
123354,
},
["收割胀鼓鼓的绿色卷心菜"] = {
123355,
},
["收割胀鼓鼓的爽脆胡萝卜"] = {
123356,
},
["Player Farm - Summon Plump Juicycrunch Carrot"] = {
123357,
},
["Player Farm - Summon Bursting Green Cabbage"] = {
123358,
},
["Cancel Aura"] = {
123359,
150192,
150205,
155019,
155020,
155945,
156696,
156872,
156898,
157407,
157434,
157531,
161264,
161286,
161717,
161747,
161757,
166004,
166252,
166390,
180742,
181034,
181108,
188015,
198610,
200453,
200785,
201987,
202002,
203992,
205705,
210806,
213384,
250971,
255520,
255964,
265627,
266503,
269923,
272579,
273311,
275474,
277759,
280397,
280399,
280558,
280603,
281453,
293061,
296353,
299798,
300040,
305013,
307942,
309487,
309489,
311923,
314097,
318283,
319907,
320043,
327680,
329901,
330337,
330993,
332844,
334055,
337950,
338188,
340487,
344212,
344364,
344365,
344515,
344623,
345051,
345587,
345746,
348942,
352333,
352910,
353042,
354110,
355163,
355800,
373841,
373844,
382213,
382300,
},
["Player Farm - Summon Bursting Juicycrunch Carrot"] = {
123360,
},
["激活邵麟将军光环"] = {
123363,
},
["Remove General's Aura"] = {
123365,
},
["Runty Visual: Scallions"] = {
123370,
},
["Painting Finished"] = {
123371,
123922,
123923,
123924,
},
["Player Farm - Summon Alluring Scallions"] = {
123372,
},
["See Painting - Anduin"] = {
123373,
},
["See Cho's Art"] = {
123374,
},
["收割小葱"] = {
123375,
},
["Player Farm - Summon Bursting Scallions"] = {
123376,
},
["Player Farm - Summon Growing Scallions"] = {
123377,
},
["Player Farm - Summon Infested Scallions"] = {
123378,
},
["Player Farm - Summon Parched Scallions"] = {
123379,
},
["收割胀鼓鼓的小葱"] = {
123380,
},
["Player Farm - Summon Plump Scallions"] = {
123381,
},
["Player Farm - Summon Ripe Scallions"] = {
123382,
},
["Player Farm - Summon Runty Scallions"] = {
123383,
},
["Player Farm - Summon Smothered Scallions"] = {
123384,
},
["Player Farm - Summon Tangled Scallions"] = {
123385,
},
["Player Farm - Summon Wiggling Scallions"] = {
123386,
},
["Player Farm - Summon Wild Scallions"] = {
123387,
},
["Quest - Townlong Steppes - Bravo Summon Lao-Chin"] = {
123396,
},
["Quest - Townlong Steppes - Bravo Summon Chao the Voice"] = {
123397,
},
["Quest - Townlong Steppes - Bravo Summon Protector Yi"] = {
123398,
},
["破除护甲"] = {
123417,
},
["Launch Capper Quest"] = {
123418,
128958,
},
["卸除护甲"] = {
123419,
},
["动脉流血"] = {
123422,
},
["凿喉"] = {
123434,
},
["滚开！"] = {
123441,
123461,
287772,
352159,
},
["Runty Visual: Mogu Pumpkin"] = {
123442,
},
["Re-Animate Visual"] = {
123443,
},
["Player Farm - Summon Alluring Mogu Pumpkin"] = {
123444,
},
["收割魔古南瓜"] = {
123445,
},
["Player Farm - Summon Bursting Mogu Pumpkin"] = {
123446,
},
["Re-Animate Channel Visual 1"] = {
123447,
},
["Player Farm - Summon Growing Mogu Pumpkin"] = {
123448,
},
["Player Farm - Summon Infested Mogu Pumpkin"] = {
123449,
},
["Player Farm - Summon Parched Mogu Pumpkin"] = {
123450,
},
["收割胀鼓鼓的魔古南瓜"] = {
123451,
},
["Player Farm - Summon Plump Mogu Pumpkin"] = {
123452,
},
["Player Farm - Summon Ripe Mogu Pumpkin"] = {
123453,
},
["Player Farm - Summon Runty Mogu Pumpkin"] = {
123454,
},
["Player Farm - Summon Smothered Mogu Pumpkin"] = {
123455,
},
["Test"] = {
134816,
142210,
149025,
155568,
161360,
185404,
187976,
194066,
199479,
199480,
199482,
220836,
222594,
226756,
235830,
236758,
241920,
249913,
250927,
255919,
264927,
269299,
275510,
276648,
293513,
295015,
295219,
300587,
303927,
307209,
307415,
309861,
311287,
324310,
361906,
361907,
361908,
400000,
416075,
416106,
427825,
434267,
469729,
1225971,
1226643,
1233431,
1241798,
1256372,
1305954,
},
["Player Farm - Summon Wiggling Mogu Pumpkin"] = {
123457,
},
["Player Farm - Summon Wild Mogu Pumpkin"] = {
123458,
},
["召唤周卓"] = {
123464,
123630,
123932,
460936,
465799,
466137,
469064,
473781,
474134,
1215620,
},
["打破琥珀"] = {
123469,
123786,
124106,
127900,
},
["压制突袭"] = {
123474,
},
["Player Farm - Summon Tangled Mogu Pumpkin"] = {
123478,
},
["召唤至尊者柯尔凡"] = {
123479,
123677,
},
["召唤螳螂妖尖刀兵"] = {
123482,
},
["Mantid Blades Visual"] = {
123484,
},
["压制猛击"] = {
123490,
270002,
270003,
358348,
},
["治愈腿部"] = {
123495,
123796,
},
["呼啸飓风"] = {
368463,
389600,
389617,
389633,
389962,
389967,
390176,
390182,
390187,
390202,
394066,
395187,
},
["活力琥珀"] = {
123501,
},
["琥珀残渣"] = {
123503,
123674,
},
["音速倾泻"] = {
123504,
123506,
123591,
123592,
123593,
123594,
},
["Gu Cloudstrike Teleport Cosmetic"] = {
123507,
},
["Runty Visual: Red Blossom Leek"] = {
123512,
},
["Player Farm - Summon Alluring Red Blossom Leek"] = {
123513,
},
["Trigger Controlled Pandaren Freedom"] = {
123515,
},
["收割冬蕊花树"] = {
123516,
},
["Player Farm - Summon Bursting Red Blossom Leek"] = {
123517,
},
["Player Farm - Summon Growing Red Blossom Leek"] = {
123518,
},
["Controlled Pandaren Freedom Credit"] = {
123519,
},
["Player Farm - Summon Infested Red Blossom Leek"] = {
123520,
},
["Player Farm - Summon Parched Red Blossom Leek"] = {
123521,
},
["收割胀鼓鼓的红韭花"] = {
123522,
},
["Player Farm - Summon Plump Red Blossom Leek"] = {
123523,
},
["收割红韭花"] = {
123524,
},
["Player Farm - Summon Ripe Red Blossom Leek"] = {
123525,
},
["Player Farm - Summon Runty Red Blossom Leek"] = {
123526,
},
["Player Farm - Summon Smothered Red Blossom Leek"] = {
123527,
},
["Player Farm - Summon Tangled Red Blossom Leek"] = {
123528,
},
["Player Farm - Summon Wiggling Red Blossom Leek"] = {
123529,
},
["与凯帕圣树·沃斯同调"] = {
123531,
},
["Player Farm - Summon Wild Red Blossom Leek"] = {
123532,
},
["喂食野兽"] = {
123539,
128185,
338565,
338568,
338647,
338669,
342218,
342274,
},
["Runty Visual: Pink Turnip"] = {
123541,
},
["QA Test -100% Focus Regen"] = {
123543,
},
["Monolith 02 Master"] = {
123544,
},
["Monolith 02 Kill Credit"] = {
123546,
},
["Spirit Spiral Visual"] = {
123547,
},
["收割粉色芜菁"] = {
123548,
},
["收割胀鼓鼓的粉色芜菁"] = {
123549,
},
["Player Farm - Summon Alluring Pink Turnip"] = {
123550,
},
["Player Farm - Summon Bursting Pink Turnip"] = {
123551,
},
["Player Farm - Summon Growing Pink Turnip"] = {
123552,
},
["Player Farm - Summon Infested Pink Turnip"] = {
123553,
},
["Player Farm - Summon Parched Pink Turnip"] = {
123554,
},
["Player Farm - Summon Plump Pink Turnip"] = {
123555,
},
["Player Farm - Summon Ripe Pink Turnip"] = {
123556,
},
["Player Farm - Summon Runty Pink Turnip"] = {
123557,
},
["Player Farm - Summon Smothered Pink Turnip"] = {
123558,
},
["Player Farm - Summon Tangled Pink Turnip"] = {
123560,
},
["Player Farm - Summon Wiggling Pink Turnip"] = {
123561,
},
["Player Farm - Summon Wild Pink Turnip"] = {
123562,
},
["Floating Vortex Effect"] = {
123563,
},
["琥珀变异"] = {
123564,
128035,
128043,
},
["Runty Visual: White Turnip"] = {
123569,
},
["收割白色芜菁"] = {
123570,
},
["收割胀鼓鼓的白色芜菁"] = {
123571,
},
["Player Farm - Summon Alluring White Turnip"] = {
123572,
},
["Player Farm - Summon Bursting White Turnip"] = {
123573,
},
["Player Farm - Summon Growing White Turnip"] = {
123574,
},
["Player Farm - Summon Infested White Turnip"] = {
123575,
},
["Player Farm - Summon Parched White Turnip"] = {
123576,
},
["Player Farm - Summon Plump White Turnip"] = {
123577,
},
["Player Farm - Summon Ripe White Turnip"] = {
123578,
},
["Player Farm - Summon Runty White Turnip"] = {
123579,
},
["Player Farm - Summon Smothered White Turnip"] = {
123580,
},
["Player Farm - Summon Tangled White Turnip"] = {
123581,
},
["Player Farm - Summon Wiggling White Turnip"] = {
123582,
},
["Player Farm - Summon Wild White Turnip"] = {
123583,
},
["召唤蓝色谜符"] = {
123587,
},
["Monolith 01 Master"] = {
123589,
},
["Monolith 03 Master"] = {
123590,
},
["召唤红色谜符"] = {
123595,
},
["风暴释放"] = {
123597,
123598,
123600,
123616,
123639,
123640,
123643,
123644,
123645,
123805,
123814,
123815,
123820,
124023,
124024,
124025,
124033,
124324,
124785,
130908,
1262713,
1262761,
1262830,
},
["召唤老方的风筝（红）"] = {
123601,
},
["蜥蜴人跳跃"] = {
123603,
136448,
136453,
136454,
136455,
136456,
136457,
136458,
136459,
136460,
},
["Monolith 02 Stun"] = {
123606,
},
["返回半山"] = {
123608,
147511,
},
["重组"] = {
123609,
328324,
362730,
362732,
1252125,
},
["召唤老方的风筝（蓝）"] = {
123611,
},
["Cancel Blue Rune Stack"] = {
123612,
},
["符文解锁"] = {
123613,
},
["召唤老方的风筝（黄）"] = {
123614,
},
["Cosmetic - Earth Channel Unburrying (Omni w/World effects)"] = {
123615,
287100,
},
["召唤老方的风筝（绿）"] = {
123617,
},
["最后时刻"] = {
368410,
},
["蔽目倒影"] = {
123620,
},
["狂热冲锋"] = {
123622,
123626,
179938,
299914,
299915,
299917,
},
["Ping Cho - Monolith 02"] = {
123623,
},
["Clouded Impact"] = {
123625,
},
["Purifying Brew Cosmetic"] = {
123631,
},
["Super Purifying Brew Cosmetic"] = {
123634,
},
["超级眩晕踢"] = {
123635,
},
["Shuffle Cosmetic"] = {
123636,
},
["Super Guard Cosmetic"] = {
123637,
},
["Despawn Korven"] = {
123641,
},
["Elusive Brew Cosmetic"] = {
123642,
},
["Dampen Harm Cosmetic"] = {
123653,
},
["外伤打击"] = {
123655,
},
["Dizzying Haze Cosmetic"] = {
123656,
},
["Breath of Fire Cosmetic"] = {
123657,
},
["Ox Statue Shield Cosmetic"] = {
123658,
},
["Keg Smash Cosmetic"] = {
123662,
},
["Summon Thunder Cleft Conversation Bunny 1"] = {
123666,
},
["Summon Thunder Cleft Conversation Bunny 2"] = {
123672,
},
["Invisibility Detection 11"] = {
123675,
},
["Invisibility Detection 29"] = {
123678,
},
["制作古代魔古神器物品"] = {
123681,
},
["Open Anim, Freeze on Final Frame"] = {
123683,
},
["Demon Creator Update Auras and Phases"] = {
123684,
},
["家族之杖"] = {
123691,
},
["吸血瘟疫"] = {
123693,
123694,
},
["烈焰战车"] = {
123700,
},
["清除腐蚀焦油"] = {
123701,
},
["声波脉冲"] = {
123703,
123704,
124673,
220150,
220152,
220154,
220155,
220157,
300628,
},
["恐怖迷雾"] = {
123712,
123797,
},
["稀释"] = {
123708,
124663,
125650,
129290,
129291,
129292,
164429,
326120,
},
["玛祖的气息"] = {
123709,
123710,
},
["灼日圣光"] = {
123717,
123816,
131988,
},
["召唤达格·自走炸弹"] = {
123724,
},
["Script Cast Family Tree Spell"] = {
123732,
},
["Summon Whispercloud's Balloon -> Vehicle"] = {
123734,
},
["恐啸音波"] = {
123743,
},
["敲响白虎寺大锣"] = {
123744,
},
["See Orcs"] = {
123749,
},
["See Undead"] = {
123751,
},
["See Tauren"] = {
123752,
},
["See Troll"] = {
123753,
},
["See Blood Elf"] = {
123754,
},
["See Goblin"] = {
123755,
},
["See Pandaren"] = {
123756,
},
["Summon Whispercloud's Balloon -> Vehicle (Short Ride Down)"] = {
123758,
},
["Script See Invis - Race Specific"] = {
123759,
},
["+1 法力茶"] = {
123760,
},
["Summon Whispercloud's Balloon -> Vehicle (Short Ride Up)"] = {
123769,
},
["种植金色种子"] = {
123771,
},
["种植祥和之种"] = {
123772,
},
["种植黄豆种子"] = {
123776,
},
["烈焰开道雕文"] = {
123779,
123781,
},
["Kegs on a Boat"] = {
123783,
},
["Break Amber: Summon Amber"] = {
123785,
124105,
},
["进入竞技场"] = {
123789,
165271,
326132,
},
["女皇赞歌"] = {
123790,
123791,
123793,
127551,
130133,
132236,
218263,
314304,
314305,
},
["Trigger Lightning Trap"] = {
123800,
},
["溪流漂流船"] = {
123806,
125019,
},
["煞能量"] = {
123819,
125296,
},
["Statue Frozen Kneel"] = {
123821,
},
["Statue Frozen Ready2H"] = {
123822,
},
["Statue Frozen Ready2HL"] = {
123823,
},
["Statue Frozen ReadyBow"] = {
123824,
},
["Statue Frozen Sheath"] = {
123825,
},
["Statue Frozen Special 2H, Ver 1"] = {
123826,
},
["Statue Frozen Special 2H, Ver 2"] = {
123827,
},
["FX Test - Missile - Target"] = {
123828,
},
["受损的威胁拷贝"] = {
123834,
},
["Damaged Threat Copy"] = {
123835,
},
["Vizier Death Line State"] = {
123837,
},
["Hatchling Infuser"] = {
123838,
},
["恐惧之心"] = {
123840,
125639,
130680,
},
["Vizier Death Line 1"] = {
123841,
},
["Warp Hatchling"] = {
123842,
},
["Vizier Death Line 2"] = {
123843,
},
["Vizier Death Line 3"] = {
123844,
},
["流血冲锋"] = {
123849,
123985,
123988,
},
["召唤盐鳞食肉者"] = {
123850,
},
["破军冲锋"] = {
123851,
},
["血污"] = {
123852,
124015,
136445,
136761,
255004,
255113,
},
["Cosmetic - On Fire - Silent"] = {
123855,
},
["Cosmetic - Flame Patch - Small"] = {
123859,
},
["Smoke From Fire Fast - Small"] = {
123860,
},
["磨爪子"] = {
123864,
},
["Hatchling Hop"] = {
123872,
},
["燃烧灰网蜘蛛卵囊"] = {
123878,
},
["Farm Magic Dust Poof"] = {
123880,
},
["Goat Twitch Trigger"] = {
123887,
},
["播种春芳花种子"] = {
123893,
},
["播种凯帕琥珀种子"] = {
123895,
},
["Summon Shomi (Balloon Ride)"] = {
123896,
},
["Trigger Shomi Ruins Response"] = {
123899,
},
["Sprite Sit"] = {
123906,
},
["Statue Frozen SitGround"] = {
123907,
},
["成就更新"] = {
123910,
123912,
},
["树人之怒"] = {
123914,
},
["疑虑之种"] = {
322892,
335907,
},
["See Painting - Sexy"] = {
123919,
},
["See Painting - Abstract"] = {
123920,
},
["See Painting - Hero"] = {
123921,
},
["石龟旋"] = {
123928,
123929,
},
["脾气暴躁"] = {
123933,
},
["归还香蕉"] = {
123942,
},
["Blasting Barrel (Kick Me Visual)"] = {
123943,
},
["Birds Finished"] = {
123946,
},
["稀释100%"] = {
123948,
},
["投掷鸟食"] = {
123949,
},
["收缩的水球"] = {
123950,
},
["生成水球"] = {
123953,
},
["火焰之墙"] = {
123960,
},
["Cosmetic - Kneel and Use"] = {
123964,
230497,
281448,
},
["开拓"] = {
123969,
123971,
123975,
123977,
},
["永劫不复"] = {
123981,
199158,
1248726,
},
["Hozen Faction Set"] = {
123984,
124141,
},
["真气爆裂"] = {
207533,
460485,
460490,
},
["AI Cast Hozen Faction"] = {
123989,
},
["Garalon Cosmetic Intro"] = {
123991,
},
["狂野顺劈"] = {
123997,
123998,
346823,
369563,
395753,
},
["脚跟稳立"] = {
124005,
},
["Test - Holy Avenger Cosmetic"] = {
124006,
},
["虎跃"] = {
163162,
},
["Ping Mogu Statue Mount Bunny"] = {
124008,
},
["Mogu Statue Falling Dust Explosion"] = {
124016,
136700,
},
["发射投石车"] = {
124017,
243874,
},
["血之怒"] = {
124019,
134959,
134963,
134974,
135548,
142879,
142890,
175743,
253254,
257797,
259275,
259284,
371727,
},
["Mogu Statue Falling Start"] = {
124020,
136699,
},
["Mogu Statue Dummy Ping"] = {
124021,
},
["Storm Unleashed Ride Me"] = {
124026,
124027,
124258,
},
["Rafting Visual, Fishing Barrel"] = {
124035,
},
["Quest - Kun-Lai - Move Player Back to Start Point (halfway)"] = {
124037,
},
["Create Fire Trap Area Trigger"] = {
124042,
},
["Create Lightning Trap Area Trigger"] = {
124043,
},
["Create Cloud Trap Area Trigger"] = {
124045,
},
["Create Arrow Trap Area Trigger"] = {
124046,
},
["人参茶"] = {
124052,
},
["青玉巫婆的老酒"] = {
124053,
},
["疯酒师的早餐"] = {
124054,
},
["Pheromone Cant Be Hit Aura"] = {
124056,
},
["Quest - Start Post-Barrel Yaungol Boss Scene"] = {
124057,
},
["Quest - Start Scene Event on Objective Completion"] = {
124059,
},
["Quest - End Post-Barrel Boss Cutscene"] = {
124063,
},
["Cosmetic - Reading Pandaren Book"] = {
124064,
},
["Catapult Channel"] = {
124067,
},
["坚定防御者"] = {
124071,
209220,
270531,
270532,
395182,
},
["Update Zone Auras and Phase Shift on Tap List"] = {
124074,
},
["DEBUG - Evaluate Condition"] = {
124076,
125338,
},
["Cosmetic - Camera State Visual"] = {
124078,
},
["Dawn's Blossom Conversation Starter 1"] = {
124079,
},
["禅意波"] = {
405441,
446326,
446334,
},
["Dawn's Blossom Conversation Starter 2"] = {
124082,
},
["Catapult Precast"] = {
124083,
},
["召唤西风"] = {
124085,
},
["西风"] = {
124087,
},
["Summon Curious Cub 1"] = {
124088,
},
["邪煞护甲片"] = {
124628,
},
["粘稠树脂"] = {
124310,
124706,
124748,
127875,
129150,
130136,
},
["Cosmetic - Pandaren Drink PA Gourd"] = {
124093,
},
["好奇的孩童"] = {
124094,
},
["Quest - Summon Ban's Balloon"] = {
124096,
},
["Test Project"] = {
124102,
},
["Zandalari Behemoth Kill Credit"] = {
124103,
},
["Ping Nazgrim"] = {
124109,
131591,
132358,
132405,
132619,
},
["Ping Nazgrim 02"] = {
124110,
},
["Quest - Kun-Lai Summit - Cancel Baloon Ride"] = {
124111,
},
["See Quest Invisibility 16"] = {
124113,
},
["Lorewalker Cho Tracking Quest Flagged"] = {
124114,
},
["韧化腿甲片"] = {
124125,
},
["Sha Can Awe: Despawn Anduin Guardian"] = {
124117,
},
["染煞腿甲片"] = {
124124,
},
["显示铁匠武器"] = {
124120,
},
["宝珠虚弱"] = {
124121,
},
["Quest - Kun-Lai Summit - Despawn Balloon"] = {
124122,
},
["Quest - Teleport Player to Vehicle Dest"] = {
124123,
},
["残暴腿甲片"] = {
124126,
},
["Summon Curious Cub 2"] = {
124130,
},
["Summon Curious Cub 3"] = {
124131,
},
["Summon Curious Cub 4"] = {
124132,
},
["Summon Curious Cub 5"] = {
124133,
},
["背包状态"] = {
124143,
},
["Test Summon Current Area"] = {
124144,
},
["Emote Shout (No Sheathe)"] = {
124145,
},
["Cosmetic - Snowshoe on Foot"] = {
124148,
},
["烹饪食谱"] = {
124149,
},
["迎面猛击"] = {
124156,
},
["召唤腾武"] = {
124157,
},
["潜行者的遮罩"] = {
124165,
},
["刺客的庇佑"] = {
124166,
},
["悟道者伪装"] = {
124167,
},
["Exhausted Villagers Action Trigger"] = {
124168,
},
["选择腾武"] = {
124169,
},
["选择陶失"] = {
124170,
},
["选择砮荣"] = {
124171,
},
["女皇的意志"] = {
124173,
},
["Spearthrower Cosmetic"] = {
124177,
},
["Trigger Shomi Ruins Response 01"] = {
124179,
},
["狂怒连击"] = {
124182,
124183,
124186,
124187,
124192,
368406,
368408,
},
["Summon Golden Lotus Captive, 2HL"] = {
124189,
},
["召唤补给品"] = {
124191,
},
["Summon Golden Lotus Captive, Sword/Shield"] = {
124193,
},
["Summon Golden Lotus Captive, Healer"] = {
124194,
},
["Summon Golden Lotus Captive, Archer"] = {
124195,
},
["Despawn Spawned Captive"] = {
124203,
},
["猴僧帽"] = {
124204,
},
["去卡拉克西维斯"] = {
124206,
128697,
128698,
},
["Cosmetic - Rope (Base -> LeftHand, Demon Creator)"] = {
124209,
},
["打糕"] = {
124223,
},
["牦牛炼乳"] = {
124224,
},
["烤鱼片"] = {
124225,
},
["桃脯"] = {
124226,
},
["金针菇干"] = {
124227,
},
["水煮蚕蛹"] = {
124228,
},
["豆沙包"] = {
124229,
},
["香浓酸奶"] = {
124230,
},
["绿咖喱烧鱼"] = {
124231,
},
["蜜桃派"] = {
124232,
},
["白灼金针菇"] = {
124233,
},
["花生烤鸡串"] = {
124234,
},
["昆莱救星"] = {
124251,
},
["召唤毒心者夏克里尔"] = {
124256,
124435,
},
["引火"] = {
124260,
124270,
124286,
215625,
393827,
425153,
},
["瑟拉维斯烟雾"] = {
124272,
},
["重度醉拳"] = {
124273,
},
["中度醉拳"] = {
124274,
},
["轻度醉拳"] = {
124275,
},
["召唤托亚"] = {
124276,
},
["Sra'vess Smoke, Small"] = {
124279,
},
["喝下药水"] = {
315780,
315782,
315783,
315784,
315785,
},
["牛蹄践踏"] = {
124289,
},
["恶毒打击"] = {
124292,
124296,
165638,
165640,
165642,
169172,
173126,
215319,
273913,
337178,
339260,
339263,
339266,
},
["吼叫之怒"] = {
124297,
128106,
},
["仇灰锤击"] = {
124303,
},
["狂暴咆哮"] = {
124309,
394563,
},
["克尔格西氏族首领"] = {
124311,
},
["Referee Spawn Spell"] = {
124313,
},
["He's Poison Trap Credit"] = {
124314,
},
["毒气弹烟雾"] = {
124316,
},
["腾跃"] = {
124319,
124322,
124666,
143693,
197622,
384529,
384531,
384558,
454527,
},
["传送至魔古山宫殿"] = {
124325,
124328,
},
["制造湿地潜伏者之眼"] = {
124329,
},
["熊猫人捕鱼陷阱"] = {
124332,
},
["放置影踪派炸药"] = {
124340,
124369,
124370,
124371,
124391,
124392,
124393,
124394,
},
["Explode Statue A"] = {
124343,
},
["召唤琥珀罐"] = {
124344,
124364,
},
["飞行石块"] = {
124345,
124346,
124358,
124361,
},
["琥珀之泉"] = {
124348,
},
["采矿、剥皮、草药学 +3"] = {
124351,
},
["树脂提取器"] = {
124354,
},
["幽灵采矿"] = {
124357,
124360,
},
["飞行琥珀块"] = {
124362,
},
["Explode Statue B"] = {
124372,
},
["Explode Statue C"] = {
124373,
},
["Explode Statue D"] = {
124375,
},
["旋风击"] = {
124378,
124380,
},
["召唤侯长老"] = {
124383,
},
["召唤齐长老"] = {
124384,
},
["Anglers Wharf - Saurok Camp - Panda Help AOE"] = {
124385,
},
["召唤猢虎"] = {
124386,
},
["Explode Tank A"] = {
124395,
},
["Explode Tank B"] = {
124396,
},
["Explode Tank C"] = {
124397,
},
["Explode Tank D"] = {
124398,
},
["Flying Tank Front"] = {
124399,
124404,
},
["Flying Tank Middle"] = {
124400,
124405,
},
["Flying Tank Rear"] = {
124401,
124406,
},
["Flying Tank Wheel"] = {
124402,
124407,
},
["Enemies At Our Door - Abandon Clean Up"] = {
124410,
},
["蓝色信号焰火"] = {
124411,
},
["Enemies At Our Door - Abandon Clean Up (Summon)"] = {
124413,
},
["Ignore Combat Until Hit by Player or Pet"] = {
124418,
},
["Trigger Shom Whisper"] = {
124419,
},
["Combat Attack Unarmed"] = {
124421,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 1"] = {
124422,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 2"] = {
124423,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 3"] = {
124424,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 4"] = {
124426,
},
["厚味菇之尘"] = {
124427,
},
["Periodic Grookin Ping"] = {
124437,
},
["Ping Grookin"] = {
124438,
},
["禅意聚神"] = {
124487,
124488,
209583,
},
["誓死方休"] = {
124489,
125127,
},
["夺取中"] = {
124491,
124492,
223600,
244197,
253820,
253821,
253823,
253824,
254316,
255257,
255988,
256486,
256505,
258306,
317255,
318148,
319460,
334690,
334940,
336122,
336187,
},
["踩踏女皇之眼"] = {
124493,
},
["Eye of Empress Stealth"] = {
124496,
},
["Ping Target"] = {
124498,
193866,
241831,
327211,
330955,
333014,
344492,
359527,
},
["Eye of Empress Pheromone Trail"] = {
124499,
},
["Ping Paratrooper"] = {
124500,
},
["玄牛之赐"] = {
124502,
124503,
124506,
213458,
213460,
214418,
214420,
219556,
},
["Hawk SitGround"] = {
124504,
},
["Apply Periodic"] = {
124509,
},
["火盆之火"] = {
124510,
124512,
124513,
},
["踏灭火盆火焰"] = {
124511,
},
["火炬！"] = {
124514,
},
["铁嘴连击"] = {
124515,
},
["铁嘴重击"] = {
124516,
},
["铁针鱼雷"] = {
124517,
124522,
},
["召唤火盆之火"] = {
124518,
},
["信息素追踪"] = {
124519,
124688,
},
["Pheromone Tracking Proc Aura"] = {
124520,
},
["酒桶！"] = {
124523,
},
["发光的宝石"] = {
124524,
},
["召唤失窃的雾临酒桶"] = {
124525,
},
["秘密防御机制"] = {
124527,
},
["铁皮螳螂妖"] = {
124529,
},
["Captain Jack Summon Hozen"] = {
124530,
},
["Turn Off Blades"] = {
124531,
124534,
124540,
},
["利刃翻滚"] = {
124532,
},
["消灭猢狲"] = {
124533,
},
["Red Bang: Captain Jack"] = {
124535,
},
["Generic Mod Aura Vision Detection - Quest Zone-Specific 01"] = {
124536,
},
["激活机制"] = {
124537,
},
["Trigger Shield Throw Away"] = {
124545,
},
["斯基尔印记"] = {
124555,
},
["醉卧"] = {
124557,
},
["源生腿甲强化片"] = {
124559,
124564,
124567,
},
["龙裔腿甲强化片"] = {
124561,
124566,
124569,
},
["重型腿甲强化片"] = {
124563,
124565,
124568,
},
["组织防御"] = {
124570,
},
["雾皮头盔"] = {
124571,
},
["雾皮护肩"] = {
124572,
},
["雾皮护胸"] = {
124573,
},
["雾皮手套"] = {
124574,
},
["雾皮护腿"] = {
124575,
},
["雾皮护腕"] = {
124576,
},
["雾皮靴子"] = {
124577,
},
["雾皮腰带"] = {
124578,
},
["风鳞头盔"] = {
124579,
},
["风鳞护肩"] = {
124580,
},
["风鳞护胸"] = {
124581,
},
["风鳞手套"] = {
124582,
},
["风鳞护腿"] = {
124583,
},
["风鳞护腕"] = {
124584,
},
["风鳞靴子"] = {
124585,
},
["风鳞腰带"] = {
124586,
},
["雾皮斗篷"] = {
124635,
},
["风鳞披风"] = {
124636,
},
["迅击斗篷"] = {
124637,
},
["Quest - General Trigger 1 to Farmhand QG"] = {
124646,
},
["魔古禁锢符文"] = {
124665,
129579,
},
["Rope Beam State"] = {
124676,
},
["长城篝火虚拟火焰"] = {
124677,
},
["贯甲猛击"] = {
124678,
276887,
},
["氤氲之雾"] = {
247891,
344240,
},
["被感染"] = {
124689,
124696,
166628,
202167,
266008,
388461,
434500,
452250,
1245672,
1245742,
1271961,
1292236,
1296341,
1296345,
1296346,
},
["烧烤之道"] = {
124693,
124694,
145279,
},
["放置卡桑琅荒原啤"] = {
124697,
124703,
},
["召唤琥珀虫"] = {
124699,
},
["琥珀熔岩跳跃"] = {
124705,
},
["Nyan-Ti's Rainbow"] = {
124709,
},
["致残之刃"] = {
124710,
},
["Cancel Pheromone Tracking"] = {
124712,
},
["Activating the Beacon"] = {
124718,
},
["Nyan-Ti's State"] = {
124719,
},
["Quest - Krasarang Wilds - Anglers Fishing - Summon Shark"] = {
124720,
},
["音波发射"] = {
143765,
143768,
143778,
},
["偷些蜂蜜！"] = {
124735,
},
["Quest - Kun-Lai Summit - Round 'em Up Dummy Aura"] = {
124740,
},
["Burrow Cosmetic"] = {
124752,
},
["螳螂妖地雷"] = {
124774,
124776,
124780,
124788,
126739,
},
["卡桑琅荒原啤"] = {
124791,
},
["Double Phase Update! What does it mean?!"] = {
124784,
},
["影爆"] = {
232512,
232513,
},
["断肢"] = {
124800,
151290,
153386,
},
["咬牙切齿"] = {
124809,
},
["群体反射"] = {
124817,
172497,
},
["再生树脂"] = {
124820,
},
["毁灭意志"] = {
124824,
},
["陈酿冲击"] = {
124825,
124828,
124830,
125263,
},
["Kaz'tik Force Cast on Player"] = {
124826,
},
["脚踝撕咬"] = {
124832,
130306,
326874,
326875,
326878,
326879,
326922,
1217344,
1235245,
},
["钳击"] = {
124839,
},
["激怒幼雏"] = {
124840,
},
["召唤寒噬幼雏"] = {
124846,
124920,
124921,
124922,
124923,
124924,
},
["恐惧吞噬"] = {
124847,
125459,
},
["By The Sea Abandon Clean Up Master"] = {
124852,
},
["一桶烟花"] = {
443461,
443475,
443478,
447369,
},
["腐蚀钉刺"] = {
384474,
},
["祈雨舞"] = {
290250,
},
["放置一桶烟花"] = {
124870,
124871,
124900,
},
["NEW The Mission: Summon Stealth Bomber 1"] = {
124898,
},
["烟火爆炸"] = {
1215603,
},
["惧之煞"] = {
124905,
},
["韶天火把"] = {
124906,
},
["熄灭屋顶的火"] = {
309357,
},
["屋顶大火"] = {
124908,
126857,
},
["绿色火花"] = {
124909,
125143,
148188,
},
["超强真气冲击"] = {
124910,
124914,
124970,
},
["超级真气冲击"] = {
125267,
},
["Cosmetic - Drink On Ground"] = {
124918,
},
["Lorewalker Stage Effect - Gold Light"] = {
124919,
},
["Mortar Team Active Visual"] = {
124925,
},
["制造美酒"] = {
124926,
},
["Sword Mount Special"] = {
124928,
},
["Grain Added Visual"] = {
124936,
},
["Water Added Visual"] = {
124937,
},
["故事时间：蜥蜴人与困境"] = {
124938,
},
["Snot Added Visual"] = {
124941,
},
["Mortar Team Asleep Visual"] = {
124942,
},
["迫击炮小队"] = {
124943,
125280,
},
["邪恶飞沫"] = {
124951,
},
["唾沫毒液"] = {
124952,
124953,
},
["Fire Mortar Periodic Trigger"] = {
124957,
},
["火焰迫击炮"] = {
124958,
124961,
},
["Crab Trap Visual"] = {
124959,
},
["召唤唾沫毒液"] = {
124962,
},
["迫击炮冲击"] = {
144315,
145407,
146027,
148869,
148871,
148872,
},
["递交古代熊猫人鱼竿"] = {
124964,
124973,
},
["Quest - Shadow Detonation Targetting"] = {
124965,
},
["自然的守护"] = {
199297,
},
["Steam Visual"] = {
124978,
145209,
},
["召唤魁麟"] = {
124980,
},
["Jade Forest Skybox"] = {
124985,
},
["放置冲击波发射器"] = {
124992,
125025,
125026,
},
["Rescue Cornerered Villager Ping"] = {
124996,
},
["召唤被奴役的收割者"] = {
125002,
125003,
125006,
125007,
125008,
125009,
},
["钳爪点心"] = {
125016,
},
["Dog Food: Kill Credit"] = {
125022,
},
["冲击波发射器"] = {
125029,
125284,
},
["Quest - Deep Breath Targetting"] = {
125031,
},
["执盾手"] = {
125037,
125285,
157945,
},
["防御位置"] = {
125041,
350156,
350194,
},
["拾回"] = {
159192,
159193,
159194,
},
["Test - Exorcism Cosmetic"] = {
125057,
},
["Into the Mists CANCEL"] = {
125060,
},
["匿踪"] = {
125061,
},
["翔龙扫"] = {
125063,
},
["召唤操纵者卡兹提克"] = {
125064,
},
["醒来的科沃克"] = {
125066,
125636,
},
["精心烹制的速食面"] = {
125067,
},
["大麦茶"] = {
125078,
},
["珍珠奶茶"] = {
125080,
},
["渔网发射器"] = {
125082,
125086,
},
["周期性捕网发射器"] = {
125083,
},
["网"] = {
125087,
164502,
167172,
274801,
275424,
291879,
304496,
387796,
1298535,
},
["入侵你的思想"] = {
125088,
},
["撤退"] = {
125098,
125100,
125119,
191441,
363583,
363585,
413366,
},
["Cancel Celestial Rain"] = {
125101,
},
["Taxi: East Temple to Grookin' Hill"] = {
125111,
},
["Mistweaver Event"] = {
125112,
},
["蜜桃片"] = {
125117,
},
["织雾"] = {
125118,
125272,
137319,
167732,
198920,
214921,
223241,
226727,
},
["人参野雉汤"] = {
125121,
},
["八宝饭"] = {
125122,
},
["魁麟乱舞"] = {
125124,
},
["Quest - Shado-Pan Finale - Award Join Battle Credit"] = {
125131,
132765,
},
["Taxi: East Temple to Glassfin Village"] = {
125132,
},
["递交古代熊猫人伐木斧"] = {
125134,
125135,
},
["召唤泥鳞猎手"] = {
125136,
},
["Set Power to 100%"] = {
125137,
},
["召唤泥鳞萨满"] = {
125138,
},
["召唤泥鳞撕裂者"] = {
125139,
},
["召唤泥鳞杀手"] = {
125140,
},
["烧烤大餐"] = {
126532,
},
["Stone Guard Bonus"] = {
125144,
},
["Stone Guard Loot"] = {
125145,
},
["腾武的决心"] = {
125146,
125295,
},
["猛虎出山"] = {
162227,
},
["熊猫人宝石开采"] = {
125153,
},
["携带石斑鱼"] = {
125157,
},
["Quest - Shado-Pan Finale - Update Zone Auras and Phase Shift to Tap List"] = {
125158,
},
["Dominated Pandaren Freedom Credit"] = {
125159,
},
["Quest - Shado-Pan Finale - Summon Induction Scene Bunny"] = {
125162,
},
["古代熊猫人鱼饵"] = {
125164,
},
["卓金射手箭袋"] = {
125165,
},
["英杰的琥珀形态"] = {
125175,
},
["神龙的祝福"] = {
125178,
125261,
},
["生命活力"] = {
125179,
},
["召唤村民1"] = {
125181,
},
["大力劈斩"] = {
125182,
146605,
},
["召唤风滚草"] = {
125183,
},
["召唤村民2"] = {
125184,
},
["Bonus Roll Test"] = {
125186,
},
["召唤暗生凶蛮兵"] = {
125187,
},
["Forcecast Summon Megabrute"] = {
125190,
},
["Play Jade Forest Battle Movie"] = {
125191,
},
["极品佳酿"] = {
125194,
125287,
},
["Brewmaster Bo Escort Started"] = {
125205,
},
["Zouchin Village Intro Tracking Quest Flagged"] = {
125208,
},
["Shomi Ruins Tracking"] = {
125210,
},
["I'm a Weak Point"] = {
125211,
},
["Trigger Shomi Beach Response 01"] = {
125213,
},
["Shomi Beach Tracking"] = {
125214,
},
["Trigger Shomi Strand Response 01"] = {
125216,
},
["Shomi Strand Tracking"] = {
125217,
},
["In Cave"] = {
125235,
},
["受惊吓的土地精"] = {
125239,
},
["裂穿现实"] = {
125240,
},
["鱼叉"] = {
125245,
147613,
147625,
468630,
468631,
468632,
468635,
1243587,
1243599,
1243603,
1243638,
1243644,
1243646,
1243711,
1263682,
1266476,
1266483,
1271760,
1271765,
1271775,
},
["Leviathan Weak Point Hit Confirm Face"] = {
125246,
},
["执卷者的卷轴"] = {
125247,
},
["召唤班·熊心"] = {
125251,
},
["递交咔啡压滤壶"] = {
125264,
125266,
},
["拿了战利品就跑！"] = {
125265,
125772,
},
["双刃突刺"] = {
125286,
125288,
},
["Sha Bombing Run Initialize"] = {
125294,
},
["前进"] = {
125304,
125306,
125307,
237849,
238432,
271600,
272080,
299077,
382295,
382296,
426302,
},
["Leviathan Weak Point Hit Confirm Left"] = {
125308,
},
["Leviathan Weak Point Hit Confirm Right"] = {
125309,
},
["Mogu'shan Palace - Spotlight"] = {
125313,
},
["The Mariner's Revenge: Summon Mist-Hopper Jr."] = {
125319,
},
["疾翼伏击"] = {
125323,
125326,
276903,
276904,
},
["Leviathan Weak Point Hit Confirm Rear"] = {
125328,
},
["Mantid Stealth Stance"] = {
125336,
},
["Test - Crusader Strike Cosmetic"] = {
125339,
},
["紧急爆炸桶"] = {
125341,
125342,
},
["滚下船去！"] = {
125348,
},
["熊猫人烹饪学徒"] = {
125354,
},
["熊猫人烹饪学徒2"] = {
125356,
},
["粘稠唾液"] = {
125357,
},
["口沫横飞"] = {
125358,
},
["野牛人之路"] = {
125364,
125366,
},
["昆莱劲酒"] = {
125369,
125371,
},
["召唤米师"] = {
125374,
125747,
125796,
125812,
125821,
125944,
125952,
125966,
129254,
129260,
130259,
130549,
},
["Mishi Voluntary Exit - Blackout"] = {
125378,
},
["飞行并隐身"] = {
125380,
},
["Mishi Voluntary Exit - Master"] = {
125381,
},
["火焰裂隙"] = {
125391,
125392,
125399,
133606,
133607,
133609,
390715,
394832,
},
["虬碧的利斧"] = {
125395,
125401,
125412,
125414,
125416,
},
["QUAD Wield Fishing"] = {
125396,
},
["煞能效果"] = {
125397,
},
["邪煞传送门效果"] = {
125406,
},
["钻地冲击"] = {
125408,
326463,
326530,
433677,
433683,
433688,
433689,
433731,
434284,
435095,
439506,
448537,
1237195,
1237199,
},
["Summon Personal Crane 1"] = {
125411,
},
["掷油"] = {
125413,
125415,
},
["勇气卫队"] = {
125417,
125419,
125422,
125892,
128973,
},
["浮油"] = {
125418,
125421,
196749,
196750,
196751,
266975,
266976,
266979,
266985,
278087,
278089,
278100,
293723,
459685,
},
["Summon Personal Crane 2"] = {
125420,
},
["Can Trim Tree"] = {
125423,
},
["递交镶玉之刃"] = {
125424,
125425,
},
["琥珀流溢"] = {
125426,
},
["切筋断骨"] = {
125431,
125436,
},
["Can Paint Picture"] = {
125434,
},
["Can Feed Birds"] = {
125435,
},
["周卓的手铳"] = {
125437,
},
["复活战斗宠物"] = {
125439,
},
["Trigger Elder Chi"] = {
125442,
},
["Trigger Elder Hou"] = {
125443,
},
["Trigger Prisoner"] = {
125445,
},
["Interrogation Tracking"] = {
125447,
},
["投掷螳螂妖炸药"] = {
125448,
},
["终极腐蚀"] = {
125451,
1253493,
},
["发射大炮"] = {
125452,
},
["Catapult Explosive"] = {
125453,
},
["精魂碎片"] = {
125454,
184222,
221878,
},
["Reeltime Strategy: Summon Jiao Spawn"] = {
125455,
},
["火炮打击"] = {
125456,
270013,
436216,
},
["Reverse Cast Copy Damage with Summons"] = {
125457,
},
["拽绳"] = {
125460,
131712,
131715,
131718,
},
["Reeltime Strategy: AICast Tug Line 1"] = {
125461,
},
["炸毁的传送门"] = {
125463,
},
["Reeltime Strategy: General Trigger to Ju Lien"] = {
125465,
},
["Reeltime Strategy"] = {
125466,
},
["Root Self (Permanent)"] = {
125467,
},
["Reeltime Strategy: Objective Complete"] = {
125468,
},
["Lorewalker Cho Aura"] = {
125469,
},
["Eject Teleport  Boss Emote"] = {
125472,
},
["Delay Aura"] = {
125473,
254968,
},
["易燃油桶"] = {
125475,
},
["影踪派火把"] = {
125476,
128944,
128996,
},
["采摘泽地莲"] = {
125479,
},
["煎锅打击"] = {
125494,
},
["琥珀宝珠"] = {
125498,
125501,
},
["群星旋绕"] = {
125504,
},
["忍者之速"] = {
125509,
125510,
},
["清理暴乱盾牌"] = {
125514,
},
["Summon Personal Gong"] = {
125515,
},
["Force Player to Summon Gong"] = {
125516,
},
["TAILORING TEMPLATE"] = {
125519,
},
["风绒兜帽"] = {
125523,
},
["风绒护肩"] = {
125524,
},
["风绒外套"] = {
125525,
},
["风绒手套"] = {
125526,
},
["风绒长裤"] = {
125527,
},
["风绒护腕"] = {
125528,
},
["风绒长靴"] = {
125529,
},
["风绒腰带"] = {
125530,
},
["风绒布卷"] = {
125551,
},
["珠光魔线"] = {
125552,
},
["蔚蓝魔线"] = {
125553,
},
["帝王丝绸"] = {
125557,
},
["蜥蜴人瀑布"] = {
125563,
},
["Cosmetic - Sleep Zzz - Small Zs"] = {
125567,
189742,
},
["收集琥珀"] = {
125569,
125573,
},
["狂野凝视"] = {
125570,
},
["Clear Riot Shield Anims"] = {
125577,
},
["旋风踢"] = {
125579,
125580,
},
["灵气"] = {
125581,
131685,
},
["召唤碎玉闪电打击"] = {
125582,
},
["圆环"] = {
125583,
1286217,
1287263,
1288208,
},
["烹炒之道"] = {
125584,
125585,
145283,
},
["炖煮之道"] = {
125586,
125590,
145281,
},
["蒸烧之道"] = {
125587,
125591,
145282,
},
["烘焙之道"] = {
125588,
125592,
145280,
},
["酿造之道"] = {
125589,
125593,
145278,
},
["烹炒大餐"] = {
126541,
},
["炖煮大餐"] = {
126542,
},
["蒸烧大餐"] = {
126543,
},
["烘焙大餐"] = {
126544,
},
["酿造大餐"] = {
126545,
},
["小雨"] = {
125604,
246794,
},
["大雨"] = {
125605,
246795,
},
["Kill Credit - Heal Battle Pets Quest"] = {
125614,
},
["Cart Control Capture Point Unit East"] = {
125620,
},
["Cosmetic Jade Lightning"] = {
125628,
},
["Sha Corruption Fountain"] = {
125630,
125631,
125651,
125666,
},
["烟熏之刃"] = {
125633,
125657,
},
["Barrel of Fish on Back"] = {
125635,
},
["Waking Kovok Trigger"] = {
125637,
},
["召唤鱼"] = {
125640,
},
["召唤科沃克"] = {
125641,
125922,
},
["Kovok Force Cast Summon"] = {
125642,
},
["The Mariner's Revenge: Phase Aura"] = {
125653,
},
["浓雾绕体"] = {
125668,
125693,
},
["Emissive Bug Test"] = {
125682,
},
["雾海飞跃者二世"] = {
125685,
},
["Cart Control Capture Point Unit North"] = {
125695,
},
["Cart Control Capture Point Unit South"] = {
125696,
},
["Player Vehicle Aura"] = {
125697,
},
["枪林弹雨"] = {
125699,
456630,
456634,
456689,
},
["小树脂合并"] = {
125701,
125703,
},
["大块树脂化合物"] = {
125704,
125705,
},
["腐蚀引导"] = {
125706,
125713,
130022,
130023,
279189,
},
["The Mariner's Revenge: Summon Soggy"] = {
125709,
},
["Resin Trap Trigger"] = {
125711,
},
["召唤超大树脂"] = {
125712,
},
["强风鞭笞"] = {
125714,
126419,
126426,
131594,
131596,
304167,
385711,
},
["Ping Victim"] = {
125715,
125925,
},
["堕落之力"] = {
125718,
},
["琥珀泡沫"] = {
125719,
183234,
183235,
183238,
},
["Hot Oil Cauldron Torch (and Stun)"] = {
125721,
},
["虚弱突袭"] = {
125728,
},
["Delay Update"] = {
125729,
},
["Cancel Amber"] = {
125730,
},
["迅风步"] = {
125734,
419959,
420084,
420086,
420100,
420113,
},
["暗夜恐兵"] = {
125736,
125745,
},
["Nazgrim Kill Credit Strip See Invis"] = {
125737,
},
["沼泽河狸突袭"] = {
125738,
125749,
},
["迷踪步"] = {
125741,
125742,
138916,
},
["Kovok Tracking"] = {
125743,
},
["The Mariner's Revenge: Boat Exit Spell"] = {
125744,
},
["Force Cast Summon (Vehicle Seat)"] = {
125746,
},
["The Mariner's Revenge: Reverse Cast Ride and Controller Aura"] = {
125751,
},
["召唤库科"] = {
125752,
},
["Player Summon Nazgrim and Mishi"] = {
125757,
},
["极度恐惧"] = {
1308669,
},
["test"] = {
125761,
162941,
163001,
},
["The Mariner's Revenge: Bow Destroyed"] = {
125776,
},
["The Mariner's Revenge: Port Side Destroyed"] = {
125777,
},
["The Mariner's Revenge: Starboard Side Destroyed"] = {
125778,
},
["The Mariner's Revenge: Stern Destroyed"] = {
125779,
},
["The Mariner's Revenge: Objectives Complete"] = {
125780,
},
["Test - Highlighting Test - Highlighting On"] = {
125788,
},
["Test - Highlighting Test - Highlighting Off"] = {
125789,
},
["Player Summon Kiryn and Mishi"] = {
125793,
},
["召唤琪麟"] = {
125794,
131004,
},
["Test World FX Aura"] = {
125795,
},
["治疗战斗宠物"] = {
125801,
},
["琥珀陷阱"] = {
125803,
125826,
127880,
129161,
129191,
},
["Kyrin Kill Credit Strip See Invis"] = {
125804,
},
["震荡之声"] = {
125805,
276882,
},
["Player Summon Shokia and Mishi"] = {
125807,
},
["召唤夏琪亚"] = {
125808,
131005,
},
["无痕击"] = {
125809,
125810,
125811,
},
["Shokia Kill Credit Strip See Invis"] = {
125814,
},
["Player Summon Rivett and Mishi"] = {
125815,
},
["Rivett Kill Credit Strip See Invis"] = {
125818,
},
["Experienced Guide Despawn Aura"] = {
125819,
},
["召唤利维特"] = {
125820,
131002,
},
["召唤琥珀陷阱"] = {
125823,
},
["腐蚀喷液"] = {
125825,
},
["玛祖半身像"] = {
125828,
},
["烈焰人"] = {
125844,
125852,
125861,
},
["腐蚀喷射"] = {
276890,
},
["兢兢业业"] = {
125864,
},
["飘飘欲仙"] = {
125868,
},
["温暖而舒适"] = {
125880,
},
["禅意飞行"] = {
195197,
223445,
},
["Summon Nurong for Ring Transition"] = {
125884,
},
["炸翻天"] = {
125885,
1231792,
},
["音速之刃"] = {
125886,
125888,
},
["初级烹饪教材"] = {
125890,
},
["Summon Nurong for Fight"] = {
125897,
},
["中级烹饪教材"] = {
125898,
},
["毁灭尖啸"] = {
125907,
},
["剧毒巢弹"] = {
125908,
},
["召唤苦酒桶"] = {
125911,
},
["骑乘苦酒桶"] = {
125912,
125913,
},
["苦酒爆炸"] = {
125916,
},
["Ka Pao Gong"] = {
125917,
},
["Bitter Brew Barrel Targeting"] = {
125919,
},
["一脸衰相！"] = {
125921,
125926,
},
["召唤卡兹提克"] = {
125924,
},
["Player Summon Taylor and Mishi"] = {
125928,
},
["警觉之眼"] = {
125933,
125935,
125936,
225346,
225347,
225348,
225349,
308658,
308660,
1226600,
1256692,
1256705,
1256779,
1257092,
1257356,
1259636,
1271580,
1271608,
1271609,
1271611,
1271612,
1282243,
1286027,
},
["Summon Transition Cho"] = {
125934,
},
["Summon Tenwu for Ring Transition"] = {
125938,
},
["Summon Tenwu for Fight"] = {
125939,
},
["Abandon \"Kovok Training\" Clean Up"] = {
125940,
},
["大汗涔涔"] = {
125943,
},
["召唤汗水"] = {
125945,
},
["脚底打滑"] = {
152553,
},
["Taylor Kill Credit Strip See Invis"] = {
125947,
},
["Player Summon Mishka and Mishi"] = {
125948,
},
["召唤米希卡"] = {
125949,
},
["综合干涉"] = {
125951,
},
["全速冲撞"] = {
125954,
},
["Mishka Kill Credit Strip See Invis"] = {
125956,
},
["坦齐斯警戒"] = {
125957,
},
["真气拳"] = {
125959,
},
["Overpacked Firework Launcher Ping"] = {
125961,
},
["Player Summon Sully and Mishi"] = {
125963,
},
["Firework Launcher Inactive"] = {
125964,
},
["召唤苏利"] = {
125965,
},
["Sully Kill Credit Strip See Invis"] = {
125968,
},
["Overpacked Firework Launcher Successful Ping"] = {
125969,
},
["AICast Overpacked Firework"] = {
125970,
},
["长笛演奏"] = {
125975,
125976,
125977,
141559,
141563,
141564,
141565,
},
["科沃克的悲鸣"] = {
125979,
},
["回旋烈焰"] = {
125985,
126004,
1279180,
1279181,
},
["翔龙扫尾"] = {
125990,
},
["被烟火击晕"] = {
125992,
},
["Somewhere Inside: Interaction Spell"] = {
125993,
},
["Feeding Kovok Credit"] = {
125994,
},
["爆裂桶"] = {
126010,
126521,
},
["空袭"] = {
126011,
126013,
126017,
332231,
332233,
332237,
332238,
332249,
332279,
},
["粘液覆体"] = {
126026,
265569,
},
["Gorejowl Sword Cosmetic"] = {
126028,
},
["Achievement Verification Aura"] = {
126029,
},
["防护之壳"] = {
126030,
130728,
133615,
},
["献祭火焰"] = {
126031,
},
["碎裂甲壳"] = {
126035,
},
["乱斗"] = {
126037,
383725,
383867,
1217794,
1217801,
},
["Mogu Runes (Horizontal)"] = {
126038,
},
["锈刀"] = {
126042,
127513,
147645,
147694,
},
["召唤大风"] = {
126043,
},
["Sound Effect: Travel Form"] = {
126044,
},
["刺颚跳跃"] = {
126047,
},
["操纵者之怒"] = {
126049,
},
["火把"] = {
126055,
155349,
174512,
174514,
189217,
189219,
202721,
208486,
264889,
272361,
272366,
272370,
277869,
281200,
281205,
},
["Sound Effect: Stag Form"] = {
126056,
},
["滑翔者的灵敏"] = {
126066,
},
["Test - Scale Stack Removal"] = {
126067,
},
["魔古符文结界"] = {
126068,
},
["AICast: Socket Klaxxi Resonating Crystal"] = {
126071,
},
["痛打"] = {
126072,
267637,
},
["Enable Stalker Search"] = {
126073,
},
["铁雾"] = {
126076,
126078,
},
["铜头铁额"] = {
126077,
},
["Summon Chat Bunny"] = {
126081,
146345,
146719,
147627,
197566,
},
["魔古能量符文"] = {
126082,
145460,
145461,
255475,
},
["魔古蓝色符文"] = {
126092,
},
["魔古红色符文"] = {
126093,
},
["瓦格里雕文"] = {
126094,
126696,
},
["Chomp Checker"] = {
126100,
126101,
},
["唤醒魁麟"] = {
126102,
},
["凶残利爪"] = {
126105,
126106,
},
["粉碎扑击"] = {
126107,
126108,
},
["Flag Wodin's Mantid Shanker"] = {
126110,
},
["发光的琥珀效果"] = {
126116,
},
["烂鸡蛋"] = {
126117,
286675,
},
["腐蚀不谐力场"] = {
126121,
126122,
126125,
130715,
},
["悔罪"] = {
197708,
},
["喂我"] = {
126124,
312325,
},
["疑之焰"] = {
126128,
},
["Bird Perch"] = {
126129,
},
["束缚闪电"] = {
126136,
},
["煞能箭"] = {
128790,
143290,
143293,
},
["滋长之疑"] = {
126147,
},
["Bird Eating"] = {
126146,
},
["鳄鱼吞食"] = {
126148,
126157,
126158,
126178,
},
["Talking Skull: Skull State Visual"] = {
126155,
},
["Summon Faction Choice Lead-in Controller"] = {
126162,
},
["Firework Cosmetic 1"] = {
126169,
267315,
},
["Keg Aura"] = {
126176,
},
["专制打击"] = {
169117,
169119,
},
["泰山压顶"] = {
126181,
140199,
140202,
154785,
155747,
155962,
155984,
159646,
176738,
245852,
245855,
303687,
303689,
435341,
445123,
445290,
},
["Mogu Runes (Vertical)"] = {
126183,
},
["创裂"] = {
126184,
126815,
320007,
320019,
320465,
1250379,
},
["Bird Scratching"] = {
126186,
},
["钳颚"] = {
126187,
127620,
},
["雨云笼罩"] = {
126188,
},
["肮脏之口"] = {
126195,
},
["Skill Step Minimum"] = {
126197,
},
["Skill Step"] = {
126198,
},
["愈魂"] = {
126199,
126224,
126231,
},
["分裂的灵魂"] = {
126200,
},
["手拿灰鼠"] = {
126217,
},
["召唤灰鼠"] = {
126219,
},
["扔掉灰鼠"] = {
126221,
},
["惊声嚎叫"] = {
126223,
287174,
},
["Cooking Cheat"] = {
126225,
},
["足灌千斤"] = {
126226,
},
["Emote - Attack Unarmed State"] = {
126234,
},
["碾压重击"] = {
126235,
127480,
131377,
152689,
152697,
152698,
152700,
152701,
152702,
152703,
152708,
163182,
178493,
217325,
224512,
260177,
262004,
272710,
272711,
272712,
278222,
286763,
288421,
288496,
317231,
329908,
355950,
1312084,
},
["闪转腾挪"] = {
126236,
},
["Celestial Experience MASTER"] = {
126238,
},
["强效韶天支配"] = {
126245,
},
["Clear Tracking Quests - A Celestial Experience ABANDON"] = {
126248,
},
["故事时间结束"] = {
126250,
},
["Combat Sound Loop"] = {
126252,
},
["撕扯血肉"] = {
126253,
131108,
223967,
299923,
314531,
386640,
1253739,
},
["Quest - Townlong Steppes - Give Stealth Daily Items"] = {
126258,
},
["刺穿血肉"] = {
126269,
},
["Aura Tall - Blue"] = {
126271,
135610,
},
["Aura Tall - Purple"] = {
126272,
135609,
151531,
},
["Summon Event Bunny 00"] = {
126273,
},
["Aura Tall - Red"] = {
126276,
135608,
},
["强力踢击"] = {
126277,
},
["Summon Freezing Water Area Trigger"] = {
126280,
},
["元素毁灭"] = {
167652,
167653,
167654,
168038,
},
["地精龙枪II型"] = {
127128,
},
["Test - Townlong Steppes - Give Stealth Daily Items"] = {
126302,
},
["螳螂妖之翼"] = {
126303,
126315,
126320,
129605,
132272,
132273,
132274,
132441,
142480,
},
["Flagquest Xuen Chat"] = {
126306,
},
["Quest - Townlong Steppes - Shado-Pan Stealth Daily Started"] = {
126314,
},
["绿色螳螂妖之翼"] = {
126316,
},
["毁灭投掷"] = {
126322,
126876,
},
["碎击腾跃"] = {
126323,
126329,
126334,
},
["美味神秘的调和物"] = {
126324,
},
["Sha Fight 01 MASTER"] = {
126327,
},
["巫毒酒酿"] = {
126331,
127638,
127639,
},
["Teleport to Combat Spot"] = {
126333,
},
["Sha Birth 01"] = {
126335,
},
["金莲击"] = {
126338,
},
["揭示弱点"] = {
126340,
},
["缚魂魔袋：加丁之死"] = {
126343,
},
["妖术师之触"] = {
126344,
},
["召唤暴虐之灵"] = {
126349,
},
["持剑"] = {
126351,
164911,
164912,
},
["掷剑"] = {
126352,
199574,
199577,
199578,
},
["禁都卫咆哮"] = {
126353,
},
["致命攻击"] = {
126356,
127492,
157442,
157443,
157444,
157445,
157447,
221351,
},
["蛆虫泥浆"] = {
126357,
126361,
126363,
},
["一瞬千击"] = {
126366,
126367,
},
["Flagquest Violence Kill"] = {
126368,
},
["易燃油脂"] = {
126369,
},
["洪水"] = {
136881,
137087,
200076,
378413,
},
["影击"] = {
126374,
126376,
},
["黑鸦风暴"] = {
126399,
},
["分离结晶"] = {
126380,
},
["夏柯希尔的祝福"] = {
126381,
},
["雾锁猢狲"] = {
126382,
},
["鱼尾传"] = {
126383,
},
["红色花岗岩"] = {
126384,
},
["魔古的黑心"] = {
126385,
},
["何以为战"] = {
126386,
},
["野牛人之歌"] = {
126387,
},
["螳螂群之心"] = {
126388,
},
["地精滑翔器"] = {
126392,
292427,
},
["TAR Pedestal - Trainer, Monk"] = {
126391,
},
["少昊的七罪责"] = {
126395,
},
["刘浪之歌"] = {
126396,
},
["跃击"] = {
126397,
},
["绿色花岗岩"] = {
126401,
},
["蓝色花岗岩"] = {
126405,
},
["Hesik Emerges Ground Effect"] = {
126407,
},
["Sha Fight 02 MASTER"] = {
126409,
},
["狂莽"] = {
126410,
},
["Sha Birth 02"] = {
126411,
},
["别掉下去"] = {
126412,
278975,
},
["召唤愤怒之灵"] = {
126413,
},
["烈焰之爪"] = {
126414,
},
["Flagquest Anger Kill"] = {
126425,
},
["Flag Tracking for Hisek"] = {
126428,
},
["腐蚀气体"] = {
126437,
126441,
},
["Flag Tracking for Zarik"] = {
126438,
},
["召唤科尔里克"] = {
126439,
},
["Dread Wastes - Despawn All Summons & Update Auras"] = {
126446,
},
["Hesik Tracking Cleared"] = {
126447,
},
["黑龙王子之息"] = {
126716,
131808,
131809,
136204,
136205,
136206,
},
["镇压起义"] = {
126455,
},
["布林顿4000"] = {
127129,
},
["熊猫人起义"] = {
126460,
},
["热流铁砧"] = {
127131,
},
["Summon Hisek (Version 2)"] = {
126464,
},
["灵魂牢笼"] = {
126485,
126486,
126510,
194414,
194426,
196833,
200063,
304276,
304279,
307845,
307846,
324457,
324458,
327651,
},
["法力潮涌"] = {
126467,
},
["倚强凌弱"] = {
126471,
126479,
},
["掠食"] = {
459932,
},
["洞察真相"] = {
126481,
},
["闪刃"] = {
1276630,
},
["显眼的粗绳"] = {
126493,
191279,
191283,
},
["Curruption of War Clean-up"] = {
126505,
},
["Corruption Within Clean Up (Despawn Zarik)"] = {
126506,
},
["衰变凯帕铀火箭"] = {
127138,
},
["对地同步世界旋转器"] = {
127139,
},
["恐虫冲锋"] = {
126512,
126515,
126517,
126518,
126560,
},
["毒性水滴"] = {
126523,
126529,
126574,
259146,
},
["Sha Fight 03 MASTER"] = {
126530,
},
["百折不挠"] = {
126533,
202095,
316643,
431863,
},
["冷炙大餐"] = {
126546,
},
["Sha Birth 03"] = {
126548,
},
["召唤怨恨之灵"] = {
126549,
126550,
},
["Ride Rope"] = {
126553,
},
["野牛人冲锋"] = {
126558,
},
["掠夺之爪"] = {
126561,
127601,
},
["Garrosh Transform"] = {
126562,
},
["Varian Transform"] = {
126564,
},
["野牛人风铃取消"] = {
126565,
},
["召唤奥术魔宠"] = {
126566,
296255,
},
["召唤火焰魔宠"] = {
126569,
},
["召唤冰寒魔宠"] = {
126570,
},
["燃烧！"] = {
287895,
},
["召唤火焰之池"] = {
126575,
},
["烈焰之锅"] = {
126576,
},
["升华"] = {
126577,
},
["召唤魔宠"] = {
159268,
159269,
159270,
159271,
159272,
159273,
159274,
159275,
263773,
},
["瘫痪打击"] = {
126580,
166766,
338637,
338973,
395449,
395458,
395460,
},
["鼎力"] = {
126582,
},
["奥秘"] = {
126588,
},
["Item - Heals Proc Int"] = {
146321,
},
["Flagquest Hatred Kill"] = {
126592,
},
["精准顺劈"] = {
126596,
},
["叛徒标记"] = {
126598,
},
["执剑冲锋"] = {
126601,
},
["盛放"] = {
428398,
},
["Quest - Townlong Steppes - Summon N Shado-Pan Trainee"] = {
126607,
},
["Quest - Townlong Steppes - Summon C Shado-Pan Trainee"] = {
126609,
},
["Jump Away"] = {
126617,
},
["旋风暴爪"] = {
126619,
126620,
},
["英勇战斗"] = {
126623,
},
["Quest - Townlong Steppes - Summon S Shado-Pan Trainee"] = {
126624,
},
["怒意旋风"] = {
126632,
126633,
},
["Summon Event Bunny 01"] = {
126635,
},
["Summon Event Bunny 02"] = {
126637,
},
["Summon Event Bunny 03"] = {
126638,
},
["容光焕发"] = {
126640,
},
["Cosmetic Flame"] = {
126645,
},
["战车扫射"] = {
126643,
},
["难以捉摸"] = {
126646,
235684,
235707,
235708,
419844,
},
["Trigger Hisek Farewell"] = {
126651,
},
["召唤虫群"] = {
126652,
220978,
266476,
266477,
1296473,
1310083,
},
["Cosmetic Visual"] = {
126653,
138274,
138275,
154273,
266070,
311345,
435564,
435572,
435583,
1225828,
},
["力量火炬"] = {
126656,
},
["敏锐"] = {
126657,
193538,
193539,
201347,
223587,
226394,
374267,
},
["Warrior Charge Drop Fire Periodic"] = {
126661,
},
["制作共鸣水晶"] = {
126662,
},
["Summon Wrathion - A"] = {
126670,
135794,
135805,
},
["Summon Wrathion - H"] = {
126671,
135795,
135806,
},
["Summon Correct Scene"] = {
126672,
173154,
},
["召唤佟"] = {
126673,
135793,
135803,
},
["Summon Main FX Bunny"] = {
126674,
126715,
},
["Summon Rock FX Bunny"] = {
126676,
},
["Summon Flag - A"] = {
126677,
},
["Summon Flag - H"] = {
126678,
},
["Tong Holding a Tray"] = {
126680,
},
["Tong Holding Wrathion's Cup"] = {
126682,
},
["Wrathion Holds His Drink"] = {
126685,
},
["Globe FX Pre-Explosion"] = {
126686,
},
["Globe FX Spell 02"] = {
126688,
},
["Globe FX Spell Explosion"] = {
126689,
},
["Globe FX Rock Spell 01"] = {
126691,
},
["Globe FX Rock Spell 02"] = {
126692,
},
["Misc Event Spell 01"] = {
126693,
126711,
},
["Teeny Tiny Fel Meteors Visual"] = {
126694,
},
["瓦格里"] = {
278107,
},
["Kill Credit and Cleanup"] = {
126698,
135792,
135802,
167842,
169319,
169472,
169746,
170199,
170590,
170610,
180336,
186593,
186787,
},
["强化翔龙"] = {
126709,
},
["Kill Chat Bunny"] = {
126710,
},
["Quest Complete Trigger"] = {
126712,
135808,
},
["Finale Spell Effects Scene"] = {
126713,
},
["召唤拉希奥"] = {
126714,
140019,
141646,
141745,
141809,
141860,
142122,
142276,
142288,
142652,
147214,
307524,
376347,
376351,
},
["拉希奥光束"] = {
126717,
},
["Power Spell FX"] = {
126718,
186630,
},
["Wisdom Spell FX"] = {
126719,
},
["恐惧之箭"] = {
126720,
},
["Spell FX State 01"] = {
126721,
},
["Spell FX State 02"] = {
126722,
},
["Wrathion's Spellcast"] = {
126723,
},
["与拉希奥对话"] = {
126724,
},
["拉希奥火焰吐息"] = {
126725,
},
["Cleanup and Kill Credit"] = {
126726,
},
["拉希奥变形"] = {
126729,
190882,
372334,
373043,
373342,
373397,
373399,
373400,
},
["林地迅捷"] = {
126730,
},
["蜥蜴人旗帜"] = {
126732,
},
["虚空形态"] = {
185916,
250611,
253253,
255954,
256112,
256482,
259404,
266301,
268305,
275135,
277605,
296549,
318538,
427168,
1235796,
},
["神经元弹簧"] = {
126734,
},
["煽动"] = {
126735,
294312,
},
["巩固"] = {
126736,
},
["引爆所有炸弹"] = {
126737,
},
["守护气息"] = {
126740,
},
["毒性冲击"] = {
126742,
131979,
},
["暗影盟友雕文"] = {
126800,
},
["卡拉克西印记"] = {
126749,
},
["火焰之池"] = {
126754,
181080,
},
["Teleport (DNT)"] = {
126756,
126757,
126758,
126759,
126760,
126761,
126762,
126763,
126764,
126765,
126766,
126767,
126768,
126769,
126770,
126771,
126772,
126773,
126774,
126775,
126776,
126777,
126778,
126779,
126780,
126781,
126782,
126783,
126784,
126785,
169523,
169524,
169525,
169526,
169527,
169528,
169529,
169530,
169531,
169532,
169533,
169534,
169535,
169536,
169537,
169538,
169539,
169540,
169541,
169542,
169543,
169544,
169545,
169546,
169547,
169548,
169549,
169550,
169551,
169552,
169553,
169554,
169555,
169556,
169557,
169558,
169559,
169560,
169561,
169562,
284418,
288148,
288167,
289663,
289673,
289675,
301138,
305891,
312548,
319030,
322082,
342656,
346954,
346956,
351058,
351409,
352737,
354526,
357227,
359330,
359956,
363274,
371237,
404214,
404265,
405938,
467714,
467715,
467721,
467723,
467725,
467731,
468499,
468862,
468928,
472421,
474359,
474484,
474524,
474525,
474633,
474729,
1213243,
1213244,
1213340,
1213341,
1213653,
1213655,
1213789,
1213945,
1213948,
1213987,
1215651,
1215652,
1215654,
1215655,
1215657,
1215658,
1215661,
1215663,
1215664,
1215666,
1215667,
1215669,
1215670,
1215671,
1219303,
1240328,
1240583,
1240899,
1247771,
1255969,
1260875,
1261031,
1261651,
1261809,
1261810,
1285465,
1285984,
1286164,
1286189,
1286192,
1288209,
},
["金莲斩"] = {
126786,
},
["Unto Dust Thou Shalt Return: Summon High Inquisitor Whitemane's Corpse Spell Focus"] = {
126789,
},
["煞能喷吐"] = {
126790,
},
["Unto Dust Thou Shalt Return: Summon High Inquisitor Whitemane's Soul Target"] = {
126791,
},
["石爪"] = {
126793,
259739,
343159,
},
["瑟拉提克偏斜"] = {
126794,
},
["Unto Dust Thou Shalt Return: Soul Missile"] = {
126795,
},
["烈焰光华"] = {
126796,
},
["切割打击"] = {
126799,
176628,
176631,
222494,
222499,
},
["Unto Dust Thou Shalt Return: Summon Unquenchable"] = {
126802,
},
["打开恐虫笼子"] = {
126803,
},
["歌唱"] = {
126804,
245524,
282952,
332343,
1246327,
},
["Cosmetic - Arcane Blast (No Log - Impact Only)"] = {
126807,
},
["破碎意志"] = {
126808,
211020,
224507,
235891,
235946,
337107,
351907,
352492,
352891,
},
["意志消沉"] = {
126809,
},
["Instakill Other"] = {
126810,
147153,
223636,
},
["Gate Scene"] = {
126811,
},
["Speed Limit Minimum 75%"] = {
126812,
},
["抑制力场"] = {
126816,
},
["Statue Frozen Slam Prep"] = {
126817,
139778,
288983,
},
["刺耳嗥叫"] = {
126818,
214431,
},
["请求空袭支援"] = {
126823,
},
["Unto Dust Thou Shalt Return: Summon Hand of Providence"] = {
126832,
},
["Create Statue Smash Area Trigger"] = {
126836,
140171,
},
["全力出击！"] = {
126838,
},
["卡拉克西共鸣"] = {
126841,
},
["琥珀附体"] = {
126842,
276888,
},
["金莲舞"] = {
126844,
126847,
},
["召唤禾·软足"] = {
126846,
127673,
},
["焦土"] = {
126856,
},
["烧灼大地"] = {
126858,
126859,
126862,
129243,
},
["巴塔里火炬"] = {
126860,
126897,
126898,
126899,
},
["召唤任·火舌"] = {
126861,
},
["橘子成就"] = {
126863,
},
["停止烧灼大地"] = {
126868,
},
["叠打的幽冥铁"] = {
126869,
},
["全速前进！"] = {
126870,
249491,
},
["Create Speed Boost Area Trigger"] = {
126871,
},
["信息素地雷"] = {
126873,
},
["英勇拆弹"] = {
126874,
126878,
},
["Sparkles, etc."] = {
126879,
130213,
},
["坚毅之力"] = {
126880,
1250820,
},
["Drone Taunt"] = {
126882,
},
["Drone Cleanup"] = {
126884,
},
["机械熊猫人幼龙"] = {
127135,
},
["折翼"] = {
126889,
203748,
215094,
350748,
},
["禅宗朝圣"] = {
200617,
},
["Zen Pilgrimage/Death Gate/Moonglade Storage Aura I"] = {
126893,
},
["禅宗朝圣：返回"] = {
126896,
},
["I Can Have An Icon"] = {
126900,
},
["致命撕扯"] = {
126901,
},
["虫群卫士的庇护"] = {
126926,
},
["鸣雀之赐"] = {
126927,
},
["甲壳"] = {
126928,
231301,
},
["仙鹤之歌"] = {
126929,
126931,
},
["琥珀箭雨"] = {
126937,
126938,
126941,
},
["Taran Zhu Challenge Mode Credit"] = {
126942,
},
["Strife+Peril Challenge Mode Credit"] = {
126948,
},
["Trial of the King Challenge Mode Credit"] = {
126952,
},
["游学者的磁石"] = {
126993,
},
["游学者的地图"] = {
126992,
},
["纳拉克煞之触"] = {
126958,
},
["网绳"] = {
126964,
1225339,
},
["能量之赐"] = {
126967,
126972,
126974,
134530,
212718,
},
["Lamplighter Aura"] = {
126968,
126986,
},
["典狱官的愤怒"] = {
126970,
},
["玉髓"] = {
126975,
},
["强化重建"] = {
126978,
},
["未完成的重塑"] = {
126979,
},
["重塑"] = {
126985,
294297,
428269,
},
["纸折仙鹤"] = {
126988,
126990,
},
["纸折青蛙"] = {
126989,
126991,
},
["携带节日灯笼"] = {
126998,
126999,
131104,
},
["发射一只节日灯笼"] = {
127000,
},
["Vortex Visibility"] = {
127005,
},
["玉珑风筝"] = {
127007,
},
["赤精风筝"] = {
127009,
},
["牛角铭文"] = {
127019,
},
["鹤翼铭文"] = {
127018,
},
["虎爪铭文"] = {
127017,
},
["虎牙铭文"] = {
127016,
},
["打包食材"] = {
127025,
127026,
127027,
127028,
127029,
127030,
127041,
127047,
127049,
127050,
127061,
127063,
127064,
127065,
127066,
127067,
140087,
},
["材料袋"] = {
127068,
},
["打开装有熊猫人蜜桃的袋子"] = {
127070,
},
["打开装有黑胡椒的袋子"] = {
127071,
},
["打开装有米粉的袋子"] = {
127072,
},
["打开装有肉馅的袋子"] = {
127073,
},
["打开装有生虎排的袋子"] = {
127074,
},
["打开装有穆山肉排的袋子"] = {
127075,
},
["打开装有生乌龟肉的袋子"] = {
127076,
},
["打开装有生蟹肉的袋子"] = {
127077,
},
["打开装有野雉胸肉的袋子"] = {
127078,
},
["打开装有绿色卷心菜的袋子"] = {
127079,
},
["打开装有爽脆胡萝卜的袋子"] = {
127080,
},
["打开装有魔古南瓜的袋子"] = {
127081,
},
["打开装有葱的袋子"] = {
127082,
},
["打开装有红韭花的袋子"] = {
127083,
},
["打开装有人参的袋子"] = {
127084,
},
["打开装有女巫浆果的袋子"] = {
127085,
},
["打开装有碧玉瓜的袋子"] = {
127086,
},
["打开装有菜瓜的袋子"] = {
127087,
},
["打开装有粉色芜菁的袋子"] = {
127088,
},
["打开装有白色芜菁的袋子"] = {
127089,
},
["打开装有大米的袋子"] = {
127090,
},
["打开装有牦牛奶的袋子"] = {
127091,
},
["打开装有百年陈酱的袋子"] = {
127092,
},
["打开装有速食面的袋子"] = {
127093,
},
["打开装有翠绿肺鱼的袋子"] = {
127094,
},
["打开装有巨型螳螂虾的袋子"] = {
127095,
},
["打开装有帝王鲑鱼的袋子"] = {
127096,
},
["打开装有红腹鳜鱼的袋子"] = {
127097,
},
["打开装有虎皮丝足鱼的袋子"] = {
127098,
},
["打开装有珍宝斑马鱼的袋子"] = {
127099,
},
["打开装有八爪鱼的袋子"] = {
127100,
},
["打开装有卡桑琅白鲟的袋子"] = {
127101,
},
["打开装有金色鲤鱼的袋子"] = {
127102,
},
["打开装有鲜嫩胸肉的袋子"] = {
127103,
},
["打开装有西冷牛排的袋子"] = {
127104,
},
["打开装有刺皮鱼的袋子"] = {
127105,
},
["打开装有钳爪蟹肉的袋子"] = {
127106,
},
["打开装有金针菇的袋子"] = {
127107,
},
["打开装有蚕蛹的袋子"] = {
127108,
},
["打开装有红豆的袋子"] = {
127109,
},
["打开装有农场鸡蛋的袋子"] = {
127110,
},
["幽冥铁螺栓"] = {
127113,
},
["高爆火药"] = {
127114,
},
["轻便视网膜屏保护器"] = {
127117,
},
["敏捷视网膜屏保护器"] = {
127118,
},
["迷彩视网膜屏保护器"] = {
127119,
},
["致命视网膜屏保护器"] = {
127120,
},
["充能视网膜屏保护器"] = {
127121,
},
["特制视网膜屏保护器"] = {
127122,
},
["强化视网膜屏保护器"] = {
127123,
},
["破雾护目镜"] = {
127130,
},
["虫洞发生器：潘达利亚"] = {
127132,
},
["幽冥铁幼龙"] = {
127134,
},
["王牌猎枪"] = {
127136,
},
["远程延极狙击枪"] = {
127137,
},
["荣誉酒仙酒桶"] = {
136280,
136281,
136285,
136288,
136290,
136291,
305690,
},
["接球游戏！练习"] = {
127152,
},
["传送出池"] = {
127160,
},
["Ancient Guo-Lai Cache Reputation"] = {
127172,
},
["我有炸弹！"] = {
127175,
127226,
127231,
127232,
127235,
127242,
},
["碎裂打击"] = {
127189,
134788,
147674,
158664,
244882,
254317,
319380,
335308,
355063,
391470,
},
["重拳先生的回忆"] = {
127196,
127205,
127206,
129571,
},
["Fatal Blow Trigger"] = {
127234,
},
["[PH] Mogu Pain Barrier"] = {
127237,
},
["Kidnapped Puppy Cosmetic"] = {
127238,
127239,
127240,
127241,
},
["远古知识"] = {
127250,
189772,
221646,
221648,
},
["Lightning Vortex"] = {
127251,
},
["雷鸣之吼"] = {
384318,
397364,
},
["能量消失"] = {
127260,
127321,
263780,
311403,
1288117,
},
["上古仪祭"] = {
127263,
334280,
341387,
},
["处刑"] = {
127275,
},
["风暴狂乱"] = {
127283,
},
["共同生长"] = {
127284,
},
["水视界"] = {
196963,
},
["游学者的意志"] = {
127294,
},
["Spawn Flash 1"] = {
127296,
},
["Spawn Flash 2"] = {
127297,
},
["Spawn Flash 3"] = {
127298,
},
["RP Event Spell 04"] = {
127300,
},
["RP Event Spell 05"] = {
127301,
},
["Focus State Cosmetic - Initial Inactive State"] = {
127303,
},
["Focus State Cosmetic - Damaged State"] = {
127304,
},
["Focus State Cosmetic - Activate State"] = {
127305,
},
["Focus State Cosmetic"] = {
127306,
127307,
},
["剽窃饰品"] = {
127309,
127312,
127317,
},
["召唤萨尔因作战斥候"] = {
127311,
},
["萨尔因战吼"] = {
127313,
129867,
129868,
},
["天镜镜像"] = {
127315,
},
["自然迅捷"] = {
132158,
448898,
},
["清风拂面"] = {
129659,
185227,
},
["峡谷之灵"] = {
127319,
1241067,
1241075,
},
["魔力香蕉"] = {
129618,
129620,
},
["海滩畅游"] = {
130157,
130158,
},
["处决宣判"] = {
127324,
280483,
280484,
280492,
356759,
1249066,
1249067,
1249122,
1249123,
1249127,
1250839,
},
["召唤热心呆瓜"] = {
130195,
},
["Trigger Scenario Achievement 01"] = {
127327,
},
["悟道者帷幕"] = {
127330,
},
["痛苦之潮"] = {
127332,
},
["召唤痛苦之潮"] = {
127334,
},
["煞能爆破"] = {
128200,
131584,
},
["煞能漩涡"] = {
146024,
146029,
146034,
149142,
149220,
149221,
},
["唤醒憎恨余孽"] = {
127338,
},
["胆液之池"] = {
156351,
156352,
157537,
},
["安全网"] = {
127345,
127346,
127347,
127348,
174945,
203801,
203805,
203806,
246002,
246003,
246004,
246321,
255772,
256532,
320568,
321206,
329584,
334613,
343472,
},
["邪毒迷雾"] = {
127349,
146996,
},
["傀儡主宰"] = {
127351,
127811,
127822,
142701,
},
["方阵防御"] = {
127352,
274834,
},
["爆破卷轴"] = {
127353,
127371,
127381,
},
["搜寻与摧毁"] = {
127356,
},
["搜寻并摧毁"] = {
127357,
127358,
127359,
127859,
127860,
127861,
262377,
262391,
279825,
311530,
311531,
311534,
311535,
463733,
463734,
463738,
471434,
471437,
1215356,
1217689,
1219526,
1219538,
},
["恐惧之力"] = {
127360,
131174,
},
["聚能触须"] = {
127364,
127366,
127367,
127369,
129724,
},
["恐惧智慧"] = {
127365,
},
["恐惧迅捷"] = {
127368,
},
["血雨"] = {
127370,
294584,
454024,
454030,
},
["不稳定的血清"] = {
127372,
127373,
170308,
170320,
},
["斜坡跳跃"] = {
127374,
},
["速度之王"] = {
127375,
127376,
},
["委托的画作"] = {
127378,
128924,
},
["墓穴之子"] = {
127379,
127794,
127795,
131324,
},
["静醒"] = {
127382,
},
["强能卷轴"] = {
127384,
},
["Survival Ring Blades Area"] = {
127385,
},
["Survival Ring Blades Power Bar"] = {
127386,
},
["Survival Ring Blades Success Credit"] = {
127387,
},
["Survival Ring Thunder Area"] = {
127388,
},
["Survival Ring Thunder Power Bar"] = {
127389,
},
["Survival Ring Thunder Success Credit"] = {
127390,
},
["铭文玉碟"] = {
127391,
128925,
},
["许可卷轴"] = {
127392,
},
["旋转飞刀"] = {
127393,
127693,
127694,
},
["弹力球"] = {
127394,
127696,
},
["碎裂的螳螂妖囚笼"] = {
127402,
},
["黄金战矛"] = {
127404,
},
["酒桶飞人成就"] = {
127406,
},
["滴酒不漏成就"] = {
127407,
},
["Makeshift Explosives"] = {
127408,
},
["别碰酒桶成就"] = {
127410,
},
["六壮士成就"] = {
127411,
},
["箭矢陷阱"] = {
127426,
127473,
127478,
220147,
298295,
298297,
},
["碎胫踢"] = {
127434,
332394,
},
["鬼鬼祟祟"] = {
127438,
128434,
133936,
},
["蛇蜥踪迹"] = {
127439,
127440,
},
["Water Strider Tracks"] = {
127441,
127442,
},
["沼泽阔步者踪迹"] = {
127443,
127444,
},
["仙鹤踪迹"] = {
127445,
127446,
},
["箭猪追踪"] = {
127448,
127449,
},
["魁麟追踪"] = {
127451,
127452,
},
["山羊追踪"] = {
127454,
127455,
},
["龙龟踪迹"] = {
127458,
127459,
},
["西伯利亚猛虎踪迹"] = {
127460,
127461,
},
["血红墨水"] = {
128926,
},
["酋长的剑刃旋风"] = {
127476,
127477,
},
["正面装甲"] = {
127479,
131421,
},
["铭文纪念石"] = {
127481,
128928,
},
["指挥若定"] = {
127489,
127490,
127491,
328839,
330545,
330546,
355228,
355231,
},
["佐尔洛克的回响"] = {
127541,
127542,
127543,
127544,
130297,
130298,
136208,
},
["螳螂妖翅膀"] = {
279559,
279630,
279633,
279967,
281330,
},
["凯帕琥珀护板"] = {
127500,
},
["Quest - Kun-Lai Summit - Despawn Farmhands"] = {
127501,
132964,
},
["Air Totem Transform"] = {
127503,
},
["猢狲刀阵"] = {
127509,
127510,
},
["大军变形"] = {
127517,
},
["香蕉船"] = {
127520,
127523,
},
["尖刺食尸鬼变形"] = {
127525,
},
["超级僵尸变形"] = {
127526,
},
["骷髅变形"] = {
127527,
147157,
},
["Northrend Skeleton Transform"] = {
127528,
},
["Yak Passenger Seat B"] = {
127532,
},
["血肉兽变形"] = {
127533,
},
["Lightning Trap Barker (TEST)"] = {
127537,
},
["Yak Passenger Seat A"] = {
127539,
},
["命运相连"] = {
127557,
187859,
387471,
387477,
449704,
1226830,
},
["滑倒！"] = {
127558,
245008,
},
["香蕉耐受"] = {
127559,
},
["狂乱打击"] = {
127560,
127561,
140148,
150380,
150382,
456278,
1217377,
},
["Mogu Runes (Pitch Forward 120) DNT"] = {
127566,
},
["Mogu Runes (Pitch Forward 180) DNT"] = {
127567,
},
["闪光"] = {
209826,
1266503,
},
["业报"] = {
127572,
},
["烟雾散去"] = {
127576,
},
["宠物仙鹤"] = {
127579,
},
["宠物箭猪"] = {
127580,
},
["宠物水黾"] = {
127581,
},
["宠物魁麟"] = {
127582,
},
["宠物山羊"] = {
127583,
},
["宠物蜥蜴"] = {
127584,
},
["煞能自杀"] = {
127585,
},
["坚守阵地"] = {
127586,
127587,
173534,
254339,
298193,
298204,
298351,
298352,
299274,
299277,
325374,
1240533,
},
["干扰恐怖孢子鳞茎"] = {
127588,
},
["Sha of Anger Skybox"] = {
127589,
127592,
},
["Dreadspore Bulb Open"] = {
127593,
},
["Rope Right"] = {
127594,
},
["冻结战盔"] = {
127602,
},
["恐怖孢子鳞茎"] = {
127606,
},
["韶天结界"] = {
127607,
},
["装备图标"] = {
127610,
},
["Alive Aura - Refresh (DNT)"] = {
127615,
},
["Dead Aura - Refresh (DNT)"] = {
127616,
},
["Dreadspore Bulb: Summon Sha"] = {
127617,
},
["Red Mogu Rune Statue Activation Marker"] = {
127624,
},
["Forcecast See Totems"] = {
127633,
},
["灵魂奴役"] = {
127640,
303217,
303219,
},
["Shattered Amber Base"] = {
127641,
128831,
},
["Soul Fuse Missile"] = {
127642,
},
["Reversecast Soul Fuse Missile"] = {
127644,
},
["琥珀之疾"] = {
127646,
},
["Timer Delay"] = {
127651,
127656,
},
["邪煞出现"] = {
127653,
},
["Hatred Delay"] = {
127660,
127661,
},
["刺客的凝视"] = {
127662,
},
["悟道者红色烟雾弹"] = {
127664,
},
["悟道者闪避烟雾弹"] = {
127669,
},
["Forcecast Timer Delay"] = {
127670,
127671,
},
["Cage Capture Blackout Aura"] = {
127675,
128310,
},
["Forcecast Blackout"] = {
127677,
},
["Create Statue Aggro Area Trigger"] = {
127686,
},
["Summon Sha Precast Camera Shake"] = {
127689,
},
["Create Twirling Blade Area Trigger"] = {
127695,
},
["Tanking Proc Trinket"] = {
127697,
},
["Hatred Delayed"] = {
127698,
},
["冰霜外形"] = {
127700,
215533,
},
["Terracotta Army Force Into Arena Spell"] = {
127708,
127712,
},
["毒液喷溅"] = {
1225921,
1225955,
1226120,
1247395,
1247396,
1288115,
},
["利刃回旋"] = {
127716,
},
["西瓜炸弹"] = {
128519,
},
["Cosmetic Lightning Spell"] = {
127732,
},
["Generic - 3 Sec. Dummy Aura (Self)"] = {
127736,
},
["妖术珠"] = {
127737,
},
["Cosmetic Breakdown Spell"] = {
127743,
},
["召唤主母幼蝎"] = {
127746,
},
["损坏的控制台"] = {
127760,
},
["Jump to Boss Fight Position [DNT]"] = {
127761,
},
["Achievement Spell"] = {
127762,
},
["被网住"] = {
139496,
191989,
200738,
262122,
297857,
303603,
319262,
328314,
397022,
433809,
434003,
435420,
438349,
445742,
445744,
445765,
445766,
1252477,
},
["无限能量生成"] = {
127764,
},
["无限能量召唤"] = {
127765,
},
["适应"] = {
195901,
336139,
},
["迷雾可视"] = {
127774,
},
["Character Procedural Effect Bug"] = {
127775,
},
["Force Cast Target to General Trigger on Summoned Wu-Peng"] = {
127779,
},
["Spawn Flash 3 Periodic"] = {
127781,
},
["Spawn Flash 2 Periodic"] = {
127783,
},
["Spawn Flash 1 Periodic"] = {
127785,
},
["火酒的夏日美酒"] = {
127788,
127791,
127844,
128444,
},
["无限能量转换"] = {
127790,
},
["刷成橙色的芜菁"] = {
127792,
},
["铁意跳跃"] = {
127798,
},
["Jeremy's Animkit Bug"] = {
127799,
},
["施肥"] = {
127801,
222433,
223104,
},
["Elegon Spawn Cosmetic"] = {
127808,
},
["Summon Roll Club Vehicle, Great Wall"] = {
127817,
},
["装备可踢的土拨鼠"] = {
127826,
},
["踢土拨鼠"] = {
127831,
127832,
127849,
131259,
133300,
},
["标本剥制术"] = {
127833,
},
["音波钩锁"] = {
127840,
127867,
127869,
},
["Revive Pets - Pet Heal Visual"] = {
127841,
},
["可怕的螳螂妖：召唤兰"] = {
127845,
},
["恐惧增益增幅"] = {
127846,
},
["火酒之光"] = {
127848,
},
["Hozu Party Hat 2"] = {
127852,
},
["Hozu Party Hat 3"] = {
127853,
},
["Hozu Party Hat 4"] = {
127854,
},
["可踢的酒桶"] = {
127863,
},
["Flying Kick Dummy"] = {
127866,
},
["烈性酒桶"] = {
127868,
288240,
},
["苏什的痰盂"] = {
127871,
},
["Borrowed Time (DND)"] = {
127873,
},
["惴惴不安"] = {
127881,
},
["召唤作战翔龙"] = {
127885,
},
["漂亮的土拨鼠"] = {
127888,
},
["保存于琥珀中：提克死亡"] = {
127892,
},
["保存于琥珀中：阶段转换"] = {
127893,
},
["极品美酒"] = {
127894,
},
["音波光环"] = {
127898,
},
["保存于琥珀中：克尔鲁克唤醒01"] = {
127899,
},
["头领的灼热凝视"] = {
127902,
127978,
127979,
127980,
127981,
127982,
127983,
127984,
127985,
127986,
127988,
127989,
127990,
127991,
127993,
128024,
128054,
},
["专注凝视"] = {
127903,
127912,
127916,
127921,
127994,
127995,
127996,
127997,
127998,
127999,
128000,
128001,
128002,
128004,
128005,
128007,
128008,
128009,
139340,
139344,
139345,
139347,
139532,
198006,
204996,
321384,
},
["Shattered Amber State"] = {
127904,
},
["巨兽之颌"] = {
127905,
},
["保存于琥珀中：目标效果"] = {
127906,
},
["女皇之音"] = {
127908,
},
["碾压之刃"] = {
127909,
},
["Kil'ruk Visual State"] = {
127911,
},
["Critter Explosion: Bone"] = {
127917,
},
["Seeking Father: Summon Ku-Yao"] = {
127918,
},
["Critter Explosion: Meat"] = {
127919,
},
["Critter Explision: Bloody Meat"] = {
127920,
},
["Hunter Fireworks Red Streak (DND)"] = {
127936,
},
["Hunter Fireworks Roman Candle (DND)"] = {
127937,
},
["Hunter Fireworks Yellow Rose (DND)"] = {
127951,
},
["致盲粉尘"] = {
353202,
},
["Gekkan Challenge Mode Credit"] = {
127958,
},
["返回残阳关"] = {
127960,
},
["Hunter Fireworks Blue Dots (DND)"] = {
127961,
},
["Summon Guide Cast"] = {
127964,
},
["Summon Guide Force Cast"] = {
127965,
},
["熟能生巧"] = {
127966,
382944,
383295,
389308,
},
["召唤姚枯"] = {
127969,
},
["螳螂妖低温琥珀形态"] = {
127970,
},
["Roll Course Start Blackout Aura"] = {
127971,
},
["流血撕咬"] = {
127987,
128013,
},
["嗜血狂乱"] = {
127992,
128006,
147300,
149336,
},
["Teleport to Questgiver"] = {
128003,
},
["捉到一只！"] = {
128010,
},
["Gap Jump"] = {
128019,
},
["Roll Course End Blackout Aura"] = {
128020,
},
["亵渎之水"] = {
128027,
},
["Summon Dream Brew Bunny"] = {
128029,
},
["帝皇打击"] = {
128031,
},
["Alliance Hub Swap Cancel"] = {
128037,
},
["Alliance Hub Swap Complete"] = {
128040,
},
["疾速打击"] = {
128046,
128047,
163035,
},
["Create Gap Jump Area Trigger"] = {
128048,
},
["穿刺凝视"] = {
297003,
297057,
300768,
300784,
336497,
340512,
340528,
},
["Forcecast Mouthwatering Brew"] = {
128060,
},
["恶沼泥潭"] = {
128061,
},
["Create Tar Pool Area Trigger"] = {
128062,
},
["钉刺之毒"] = {
257892,
},
["油沼！"] = {
128065,
},
["碎地者"] = {
128067,
222603,
250453,
389133,
},
["保存于琥珀中：克尔鲁克唤醒02"] = {
128068,
},
["The Klaxxi Council: Kil'ruk Taxi Ride Aura"] = {
128069,
},
["恐惧胆汁"] = {
128075,
},
["炼金近程炸弹"] = {
128086,
},
["Immune AoE"] = {
128095,
},
["沼气"] = {
135495,
154612,
154613,
},
["升腾大地"] = {
128107,
128116,
128117,
128121,
128125,
},
["泽地鞭笞者"] = {
128108,
},
["琥珀之光"] = {
128110,
},
["头槌横扫"] = {
128114,
},
["穆山冲锋"] = {
128118,
128119,
},
["音波调谐"] = {
128120,
},
["外科易形"] = {
128122,
129027,
},
["泥潭"] = {
1254064,
},
["升腾大地瞄准"] = {
128126,
128127,
},
["身陷泥沼"] = {
128129,
},
["声波低语"] = {
128133,
},
["烈风破"] = {
153517,
153518,
},
["Kaz'tik Exit Trigger"] = {
128138,
},
["Kaz'tik Exit Force Cast"] = {
128139,
},
["Clear Gate Tracking Quest"] = {
128140,
},
["Lightning Pool Primer Aura"] = {
128147,
},
["暗影力场"] = {
128148,
},
["古克罗克的甲壳"] = {
128151,
128152,
},
["卡拉克西议员状态"] = {
128155,
},
["Klaxxi Mind Vision"] = {
128160,
},
["Trigger Shou Gossip"] = {
128161,
},
["激活扎尼提克共鸣水晶"] = {
128162,
},
["携带桶"] = {
128164,
},
["恐虫陷阱"] = {
128167,
128172,
},
["雪球投掷"] = {
128173,
385143,
},
["恨之煞光环"] = {
128175,
},
["一桶多肉狗食"] = {
128176,
128179,
},
["山泽灵魂宝石"] = {
128178,
},
["Quest - Knockdown"] = {
128183,
},
["一诺千金：开端"] = {
128186,
},
["Circle Target"] = {
128187,
},
["Nibbler Cosmetic"] = {
128188,
},
["召唤小海马"] = {
128189,
},
["Nurong's Gun Player Visual Aura"] = {
128190,
},
["我是怎么到这儿来的？"] = {
128197,
},
["Brewery Re-Entry Jumpcharge"] = {
128198,
},
["召唤小煞魔"] = {
128204,
},
["Nephew Bentnail Dialog 1"] = {
128208,
},
["Force Cast 1"] = {
128209,
},
["胜利冲锋"] = {
128211,
139803,
334879,
},
["Sha'd Out"] = {
128212,
},
["Trigger Instruction"] = {
128214,
},
["See Invis: Sha of Hatred Completion"] = {
128221,
},
["Sha of Hatred Invis/Phase"] = {
128223,
},
["Staying Connected Clean-Up"] = {
128226,
},
["神龙之心烟火"] = {
146641,
},
["盛典烟火"] = {
146642,
},
["高空烟火"] = {
146640,
},
["Quest - Dread Wastes - Dreadspore Bulb Script Effect"] = {
128230,
},
["Unstable Energy Idle Cosmetic"] = {
128234,
128235,
},
["[DNT] Periodically Drop Bombs"] = {
128241,
},
["Cosmetic Wheat Brew Spawn"] = {
128242,
},
["Cosmetic Medium Brew Spawn"] = {
128243,
},
["Cosmetic Dark Brew Spawn"] = {
128244,
},
["Brew Finale Wheat Main"] = {
128253,
},
["Brew Finale Wheat Effect"] = {
128254,
},
["Brew Finale Medium Main"] = {
128255,
},
["Brew Finale Medium Effect"] = {
128256,
},
["Brew Finale Dark Main"] = {
128257,
},
["Brew Finale Dark Effect"] = {
128258,
},
["Cosmetic - Channel Omni, Orange"] = {
128263,
},
["Cosmetic - Channel Omni, Blue"] = {
128264,
},
["Cosmetic - Channel Omni, Red"] = {
128265,
},
["Sik'vess Door Opening Aura"] = {
128266,
},
["Dance Party Animkit"] = {
128271,
},
["猛虎下山"] = {
128272,
128273,
},
["火化"] = {
257200,
268811,
},
["幼虎扑"] = {
128277,
},
["[DNT] Explosion"] = {
128280,
411297,
413199,
413439,
414291,
},
["恐惧复苏"] = {
128282,
128803,
},
["吞噬林精"] = {
128283,
},
["Ice Skating Effect"] = {
128285,
128976,
},
["恐惧蔓延"] = {
204731,
},
["Achievement Stone Guard Kill"] = {
128288,
},
["熊猫人野餐"] = {
128289,
},
["煞蚀螳螂妖"] = {
128293,
},
["Egg Clutch"] = {
128296,
},
["金·热桶的美酒"] = {
128298,
128301,
},
["恐惧侵袭"] = {
317345,
317347,
},
["平心静气"] = {
388664,
424526,
424530,
1234549,
},
["[DNT] Roundhouse Picker"] = {
128306,
},
["气泡酒"] = {
128312,
415967,
415968,
1220448,
1220492,
1220502,
1220503,
},
["Firework Cosmetic 2"] = {
128313,
267318,
},
["Firework Cosmetic 3"] = {
128314,
267322,
},
["Firework Cosmetic 4"] = {
128315,
},
["Firework Cosmetic 5"] = {
128316,
},
["Firework Cosmetic 6"] = {
128317,
},
["Firework Cosmetic 7"] = {
128318,
},
["Firework Cosmetic 8"] = {
128319,
},
["Feeder 0 Gathered Aura"] = {
128323,
},
["R. P. Walker Interact Credit"] = {
128330,
},
["Feeder 1 Gathered Aura"] = {
128331,
},
["Feeder 2 Gathered Aura"] = {
128332,
},
["Feeder 3 Gathered Aura"] = {
128333,
},
["Feeder 4 Gathered Aura"] = {
128334,
},
["Feeder 5 Gathered Aura"] = {
128335,
},
["穿越虚空"] = {
182895,
182896,
},
["Yuan Alchemy Explosion"] = {
128345,
},
["磨利的海象人鱼叉"] = {
128357,
},
["战争咆哮"] = {
128360,
201597,
276873,
277203,
314217,
412479,
},
["[DNT] Summon Mini Storm"] = {
128362,
},
["Kor'thik Havoc Anims"] = {
128369,
},
["In Her Clutch: Trigger Vor 01"] = {
128370,
},
["In Her Clutch: Trigger Vor 02"] = {
128372,
},
["In Her Clutch: Trigger Vor 03"] = {
128373,
},
["Pagoda Blackout Aura"] = {
128374,
},
["In Her Clutch: Completion Event"] = {
128375,
},
["声波场"] = {
128381,
128384,
128385,
129097,
151431,
151432,
151465,
152748,
},
["Cosmetic - Shadow Summon"] = {
128382,
},
["维加特隆4000"] = {
128389,
128390,
},
["暖阳"] = {
128393,
128394,
158642,
},
["女皇之怒"] = {
128395,
145812,
145813,
},
["Theramore Scene Complete"] = {
128397,
},
["琥珀结界"] = {
128398,
},
["斗者的防御"] = {
128410,
128411,
},
["Trash Advance"] = {
128412,
},
["暗影喷泉"] = {
128417,
},
["反手猛击"] = {
128424,
152679,
257412,
257426,
},
["角力"] = {
128429,
},
["In Tents Channeling: Jilvici Fire Channel"] = {
128430,
},
["Dry"] = {
128437,
},
["Quest - Hammer in Hand - Cosmetic"] = {
128439,
},
["迷你季风"] = {
128441,
},
["Theramore Explosion Scene"] = {
128446,
},
["Deathknell - Monk Intro Trigger"] = {
128447,
},
["格尔桑看门狗"] = {
128449,
},
["Gurthan's Watch Ping"] = {
128452,
},
["海狸抽打"] = {
128459,
},
["蜜糖冲锋"] = {
128465,
234243,
306795,
306797,
},
["喷吐种子"] = {
128466,
128467,
128484,
},
["二连刺"] = {
128510,
},
["骨刺"] = {
128511,
321654,
321756,
321757,
329365,
331240,
339642,
339647,
339650,
339652,
1305703,
1305705,
1305706,
1305767,
1305768,
1305770,
},
["涂色芜菁"] = {
128521,
},
["魔丝勒斯的丝囊"] = {
128524,
},
["北风"] = {
128527,
128528,
128532,
131742,
},
["Flamelager Keg Despawn"] = {
128530,
},
["袜子吸收"] = {
128534,
},
["袜子跳跃冲击"] = {
128535,
128536,
},
["Cosmetic - Drink Undead Plague Brew"] = {
128537,
},
["Jade Raccoon Despawn Self"] = {
128539,
},
["成就计数"] = {
128545,
163440,
176251,
176331,
186386,
208120,
219241,
220169,
220171,
232699,
232700,
314181,
392319,
1223307,
},
["Summon Kor'ik and Players"] = {
128546,
},
["Garalon Cosmetic Intro Done"] = {
128547,
},
["Instakill Panda Defender 1"] = {
128548,
},
["Garalon Cosmetic Intro Done 2"] = {
128549,
},
["蛮力投"] = {
128550,
},
["召唤副官"] = {
128552,
},
["Ambush Event Trigger"] = {
128553,
},
["螳螂妖控制术"] = {
128554,
},
["Extending Our Coverage - Abandon"] = {
128556,
},
["Summon Wingblade 1"] = {
128557,
},
["Summon Wingblade 2"] = {
128558,
},
["Trigger Shek'zeer Wingblades"] = {
128559,
},
["Ambush Clean-Up Despawn"] = {
128561,
},
["Cosmetic - Loot Sparkles (5.00)"] = {
128571,
},
["Gurthan's Watch Aggro"] = {
128572,
},
["十尺长棍"] = {
128575,
},
["Fight Aura"] = {
128577,
},
["Remove Fight Aura Stack"] = {
128578,
},
["恐惧的种子"] = {
128579,
},
["白虎突击！"] = {
128580,
},
["Trigger Kor'ik Despawn"] = {
128581,
},
["召唤白虎寺武僧"] = {
128585,
},
["Aysa Congrats Trigger Aura"] = {
128588,
},
["Aysa Congrats Timer"] = {
128589,
},
["装备十尺长棍"] = {
128590,
},
["召唤挑战者"] = {
128592,
},
["Gurthan's Watch Emote"] = {
128593,
},
["进退自如"] = {
128595,
},
["Weak Points Cosmetic"] = {
128596,
128599,
128600,
128601,
},
["Aysa Cave of Scrolls Comp Timer Aura"] = {
128598,
},
["兔妖跳"] = {
128602,
128604,
128605,
},
["Quest - Kun-Lai Summit - The Fall of Shai Xu: Cancel Unit Frame"] = {
128618,
},
["The Savior of Stoneplow: Head Break"] = {
128619,
},
["暴力反击"] = {
246724,
},
["兔妖咆哮"] = {
128621,
},
["采集琥珀"] = {
128623,
},
["金乌符文"] = {
128624,
},
["后土符文"] = {
128625,
},
["The Savior of Stoneplow: Eat Player"] = {
128626,
},
["The Savior of Stoneplow: Eye Injury State"] = {
128627,
},
["The Savior of Stoneplow: Head Break State"] = {
128628,
},
["土遁"] = {
128629,
128633,
},
["召唤幼蛛"] = {
128636,
128637,
},
["Sealed Plate Transform"] = {
128638,
},
["我有芜菁"] = {
128639,
},
["太阳贡品"] = {
128642,
},
["大地贡品"] = {
128645,
},
["Defending Cart Aura"] = {
128646,
},
["腐化雏龙"] = {
128647,
},
["Summon Mantid Swarm: Linear"] = {
128649,
},
["Three for Three Complete"] = {
128650,
},
["Taxi to Briny Muck"] = {
128655,
},
["Spider's Web[DNT]"] = {
128659,
},
["本体着火"] = {
128667,
},
["Taxi to Lake of Stars"] = {
128671,
},
["Sha Beam"] = {
128676,
},
["[DNT] Mantid Spear"] = {
128677,
},
["Weapon Equip Timed Instruction Aura"] = {
128680,
},
["拾取补给品"] = {
128699,
372166,
},
["Summon Mantid Swarm: Small"] = {
128707,
},
["放弃毒心者"] = {
128710,
},
["放弃黑暗天空"] = {
128711,
},
["Amber Despawn"] = {
128713,
},
["疾风气旋"] = {
393823,
},
["Captor Nuke"] = {
128724,
},
["Throw Panda From Tower"] = {
128726,
128728,
},
["Quest - Kun-Lai Summit - Summon Doshu"] = {
128729,
},
["Quest - Kun-Lai Summit - Summon Li Hai"] = {
128730,
},
["Quest - Kun-Lai Summit - Summon Elder Chi"] = {
128731,
},
["Quest - Kun-Lai Summit - Summon Shu"] = {
128732,
},
["Quest - Kun-Lai Summit - Summon Elder Hou"] = {
128733,
},
["Quest - Kun-Lai Summit - Summon Koa"] = {
128734,
},
["Quest - Kun-Lai Summit - Summon Liu Ze"] = {
128735,
},
["Quest - Kun-Lai Summit - Summon Lorewalker Cho"] = {
128736,
},
["Hisek Quest Giver Record - ON"] = {
128737,
},
["Balance Pole Landing Impact"] = {
128738,
},
["准备就绪"] = {
128741,
203551,
203650,
267930,
283144,
296590,
1262603,
},
["更换业火薰莲香"] = {
128743,
},
["指挥官准备就绪"] = {
128744,
},
["Wrath of the Empress Periodic Impact"] = {
128745,
},
["Sha of Doubt Scene"] = {
128746,
},
["把它涂成红色！"] = {
128751,
128753,
},
["The Klaxxi Council: Completion Event"] = {
128752,
},
["The Klaxxi Council: Trigger Set 02"] = {
128754,
},
["The Klaxxi Council: Trigger Set 03"] = {
128755,
},
["The Klaxxi Council: Trigger Kil'ruk 02"] = {
128756,
},
["The Klaxxi Council: Trigger Kil'ruk 03"] = {
128757,
},
["The Klaxxi Council: Trigger Vor 01"] = {
128758,
},
["The Klaxxi Council: Trigger Vor 02"] = {
128759,
},
["The Klaxxi Council: Trigger Vor 03"] = {
128760,
},
["Generic Ping"] = {
128761,
209849,
},
["Stoneplow Finale Scene"] = {
128763,
},
["Stoneplow Finale Scene: Leave Cinematic"] = {
128764,
},
["In Her Clutch: Malik Visual State"] = {
128765,
},
["In Her Clutch: Summon Malik"] = {
128767,
},
["递交操纵者的护符"] = {
128769,
128770,
},
["In Her Clutch: Despawn Malik"] = {
128771,
},
["In Her Clutch: Abandon Cleanup"] = {
128772,
},
["Tiger Temple Crowd"] = {
128773,
},
["Status Checker"] = {
128775,
128776,
},
["Spawn Generator A (1)"] = {
128777,
},
["愤怒的产物"] = {
128778,
},
["Sha Channel"] = {
128779,
},
["Teleport to Bonfire"] = {
128780,
},
["Spawn Generator A (0)"] = {
128781,
},
["Sha Imapct  State"] = {
128782,
},
["In Her Clutch: AICast Waken Malik"] = {
128786,
},
["Intro Visual"] = {
128788,
},
["Mogu Caster Thrown Anim Replacement Set"] = {
128789,
},
["界外领域 -> 四风谷(部落)"] = {
128792,
},
["飞天狐"] = {
128793,
},
["界外领域 -> 四风谷(联盟)"] = {
128794,
},
["Trigger Aysa Wind Chamber Rear, Summon"] = {
128801,
},
["升级至86级"] = {
128802,
},
["In Her Clutch: Dread Quickening Visual"] = {
128804,
},
["Rat Selection Aura"] = {
128805,
},
["Mogu Patrol Cosmetic"] = {
128807,
},
["Forcecast Summon Master Shang Xi, Dragon Fight Completion"] = {
128808,
},
["受损自尊"] = {
128809,
},
["The Most Interesting Questgiver In The World"] = {
128811,
},
["煞能裂隙光柱"] = {
128812,
},
["AICast Summon Hot Air Balloon"] = {
128815,
},
["携带恐惧琥珀"] = {
128817,
},
["传送至青龙寺"] = {
128832,
128833,
304304,
},
["Strafing Run Visual 2"] = {
128840,
},
["Strafing Run Visual Periodic 1"] = {
128841,
},
["对冲"] = {
128843,
128844,
128845,
128846,
143027,
143028,
143030,
324312,
324382,
324383,
324384,
324385,
328975,
330909,
355919,
361143,
},
["Forcecast Summon Walking Stick, Blossoming"] = {
128850,
},
["Master Shang Spirit Transform"] = {
128851,
},
["召唤餐桌装饰"] = {
128856,
},
["奇塔尔恶心黏液"] = {
128858,
},
["Pool of Life Progress Bar"] = {
128864,
},
["死亡召唤"] = {
128865,
},
["奇塔尔煞能腐蚀"] = {
128866,
},
["点燃油桶"] = {
128873,
},
["A Cry From Darkness: Trigger Qi'tar"] = {
128875,
},
["远古觉醒"] = {
128884,
128891,
128900,
128901,
315195,
315202,
},
["Quilen Freeze Sit Anim Kit"] = {
128886,
136704,
},
["Trigger Kovok Summon Visual"] = {
128892,
},
["晕眩"] = {
128893,
},
["战败煞魔"] = {
128894,
},
["Kovok Summon Visual - Force Cast"] = {
128895,
},
["Aura Multi-Canceller"] = {
128898,
},
["烤羊肉"] = {
128899,
},
["绵羊计数器"] = {
128902,
},
["Sha Hands Cosmetic"] = {
128909,
},
["煞蚀螳螂妖聚生虫"] = {
128915,
},
["召唤焦躁的冷恒"] = {
128920,
},
["Pool of Life Credit"] = {
128921,
},
["郭雅夫人的肖像"] = {
128922,
128927,
},
["Activate Quilen Urn Guards"] = {
128923,
},
["Lightning Trap (Create Area Trigger)"] = {
128929,
},
["铁骨酒使用次数"] = {
128939,
},
["珀酒仙晕眩"] = {
128941,
},
["飓风启迪"] = {
128943,
131526,
},
["Test Area Fill Spell (For Terrie)"] = {
128945,
},
["召唤蛋蛋"] = {
128946,
},
["Celestial Lights"] = {
128948,
165320,
},
["火焰携带者"] = {
128949,
},
["East Temple Arrival Scene"] = {
128950,
},
["折磨者的鞭笞"] = {
128954,
},
["Bloody Explosion Base"] = {
128956,
},
["望尘莫及"] = {
128959,
},
["苦难符文"] = {
128964,
},
["震地重击"] = {
128963,
128965,
128966,
136901,
},
["点燃火盆"] = {
128968,
339327,
1302887,
},
["影踪派猛虎"] = {
128971,
},
["[DNT] Green Mist"] = {
128974,
},
["Boss Whisper to Tap List"] = {
128975,
},
["East Temple Arrival: Teleport Delay"] = {
128977,
},
["煞魔精魂"] = {
128980,
},
["[DNT] Fireflies"] = {
128981,
},
["卡拉克西维斯虫群"] = {
128983,
},
["天神祝福"] = {
128984,
128985,
128986,
128987,
},
["螳螂妖爆炸：头部"] = {
128992,
},
["螳螂妖爆炸：腿部"] = {
128993,
},
["螳螂妖爆炸：前鳌"] = {
128994,
},
["螳螂妖爆炸"] = {
128995,
},
["Reave: Cosmetic Attacks"] = {
129004,
},
["Angel of Death: Heartbeat Ping"] = {
129006,
},
["Sonic Tower Fire"] = {
129008,
},
["Hopping Ghost"] = {
129010,
},
["兔妖帽子"] = {
129015,
},
["胜利跳跃"] = {
129017,
},
["Jade Serpent Scene"] = {
129021,
},
["远古打击符文"] = {
129031,
129942,
},
["携带西瓜"] = {
129026,
},
["虎踞"] = {
129030,
167062,
},
["爬犁乱舞"] = {
129034,
129036,
},
["Summon Tasty Keg"] = {
129047,
},
["甘冽美酒"] = {
129048,
},
["解救翔龙"] = {
129049,
},
["Free Webbed Creature ON QUEST"] = {
129063,
},
["Free Webbed Creature NOT ON QUEST"] = {
129065,
},
["Cosmetic Sha Bolt"] = {
129067,
},
["Sha Cosmetic Casting"] = {
129072,
},
["飞刀灭绝"] = {
129074,
},
["奥术钻头"] = {
129079,
412462,
412465,
},
["猛啄"] = {
129081,
129083,
},
["皇帝之盾"] = {
129085,
},
["琥珀导引"] = {
129086,
},
["选择一名影踪派同伴"] = {
129087,
},
["Taoshi Boss Summon Backup"] = {
129093,
},
["飞蝗之跃"] = {
129099,
129107,
129108,
},
["邪煞水晶飞弹"] = {
129102,
},
["当头痛击"] = {
129111,
},
["[DNT] Blackout Kick Selector"] = {
129114,
},
["吃羊"] = {
129117,
},
["坠落绵羊"] = {
129118,
129123,
},
["Vertex Color Dark Red"] = {
129128,
},
["绵羊围栏"] = {
129129,
},
["Trigger Lao-Chin Holdout Starting Line"] = {
129133,
},
["羽扇"] = {
129135,
129137,
},
["Trigger Lao-Chin Holdout Finished Line Timer"] = {
129136,
},
["Sha Visual"] = {
129142,
},
["哇！"] = {
129145,
129146,
},
["Collateral Damage Aura"] = {
129151,
},
["Collateral Damage Credit"] = {
129152,
},
["调遣"] = {
129154,
},
["Flying Boss Health Check"] = {
129158,
},
["黑衣卫守护"] = {
129159,
},
["白羽的祝福"] = {
129163,
},
["昏黯之池"] = {
129165,
},
["Sha Energy Low Visual PH"] = {
129185,
},
["卡拉克西融心声波弹"] = {
129217,
},
["卡拉克西融心声波弹 02"] = {
129228,
},
["卡拉克西融心声波弹 03"] = {
129230,
},
["Sweet as Honey: Force Reaction"] = {
129237,
},
["Scorched Earth Random Forcecast"] = {
129245,
},
["Scorched Earth Periodic Aura"] = {
129246,
129248,
},
["Scorched Earth Exclusion Aura"] = {
129247,
},
["一桶不稳定的啤酒"] = {
129255,
129256,
},
["浸毒利刃"] = {
129258,
},
["Cosmetic - Amber Bug Zap"] = {
129263,
130192,
},
["State Visual: Mogu Statue 01 Broken Base"] = {
129271,
},
["Jojo Headbash, Reeds Cast"] = {
129272,
},
["Mogu Statue Break: Head Missile"] = {
129273,
},
["Dest Dust Explosion"] = {
129274,
},
["Mogu Statue Break: Shoulder Missile"] = {
129275,
},
["Mogu Statue Break: Arm Missile"] = {
129276,
},
["AICast: Kick Vacant Destroyer"] = {
129278,
},
["宠物跳跃冲锋"] = {
129279,
},
["跳过铁环"] = {
129280,
129313,
},
["宠物冲锋"] = {
129281,
},
["交好影踪派"] = {
129288,
},
["See Wrathion in Tavern"] = {
129289,
},
["Jojo Headbash, Planks Cast"] = {
129293,
},
["Jojo Headbash, Blocks Cast"] = {
129294,
},
["Mogu Statue Break: Weapon Missile"] = {
129295,
},
["Jojo Headbash, Pillar Cast"] = {
129297,
},
["Kill Credit: Blackguard Stalwart"] = {
129299,
},
["Kill Credit: Omnia Mage"] = {
129300,
},
["Kill Credit: Omnia Mage (frost)"] = {
129301,
},
["Kill Credit: Wu Kao Hawkmaster"] = {
129302,
},
["Kill Credit: Blackguard Battlemaster"] = {
129303,
},
["Jojo Knocked Out State"] = {
129304,
},
["Kill Credit: Omnia Priest"] = {
129305,
},
["Kill Credit: Wu Kao Rogue"] = {
129306,
},
["千针噬心"] = {
129307,
},
["Kill Credit: Blackguard Brewmaster"] = {
129308,
},
["Kill Credit: Wu Kao Assassin"] = {
129309,
},
["召唤云之环"] = {
129314,
},
["Orc Carrying Bamboo"] = {
129315,
},
["黄金之心"] = {
129324,
},
["Soul Jar Conjure"] = {
129327,
},
["缚灵飞弹"] = {
129328,
},
["Lightning Visual"] = {
129329,
152476,
},
["凯帕圣树共鸣"] = {
129331,
},
["Delora Yell Exclusion 1"] = {
129332,
},
["Delora Yell Exclusion 2"] = {
129333,
},
["Delora Yell Exclusion 3"] = {
129334,
},
["Delora Yell Exclusion 4"] = {
129335,
},
["AICast Rescue Injured Sailor Based on Gender"] = {
129341,
},
["On a Cloud"] = {
129342,
129600,
},
["Yak Attack Credit"] = {
129344,
},
["蜂蜜"] = {
129349,
},
["[DNT] Kick Players into Play"] = {
129353,
},
["野牛人小心了，我扔炸弹了！"] = {
129358,
},
["Fire in the Yaung-Hole! Aura"] = {
129360,
},
["Yaungol Boss Scene"] = {
129361,
},
["Summon Seething Sha Trigger"] = {
129364,
},
["召唤沸腾煞魔"] = {
129365,
129366,
},
["雷施的希望"] = {
129368,
},
["Fuse Sound"] = {
129370,
},
["燃烧火炮"] = {
129380,
},
["风筝凤舞"] = {
129387,
},
["Klaxxi Head Explode Event"] = {
129388,
},
["丢蜥蜴人"] = {
129389,
},
["An Urgent Plea: Pick Up Staff"] = {
129390,
},
["漩涡清除"] = {
129391,
},
["Stormcaller Channel"] = {
129393,
},
["Kai Conversation"] = {
129395,
},
["Stormcaller Skybox"] = {
129397,
},
["Klaxxi Head Explode Event Setup"] = {
129398,
},
["Forcecast Klaxxi'va Ik Head Explode"] = {
129400,
},
["Stormcaller Small Lightning Effect"] = {
129401,
},
["Stormcaller Destroyed Aura"] = {
129402,
},
["Stormcaller 1 Credit"] = {
129403,
},
["Stormcaller 2 Credit"] = {
129404,
},
["Stormcaller 3 Credit"] = {
129405,
},
["Stormcaller 4 Credit"] = {
129406,
},
["Stormcaller Destroyed Burst Visual"] = {
129407,
},
["To Bridge Earth and Sky: Abandon Cleanup"] = {
129416,
},
["恐惧共鸣"] = {
129419,
},
["恐惧融心声波弹"] = {
129422,
},
["年长者之怒"] = {
129427,
},
["Seeker's Body Shrine Trigger"] = {
129446,
},
["Pei-Back: Trigger PZ Warn"] = {
129447,
},
["Seeker's Breath Shrine Trigger"] = {
129448,
},
["闪电刑罚"] = {
129450,
129451,
280601,
},
["Seeker's Heart Shrine Trigger"] = {
129452,
},
["Reset Faction Change"] = {
129454,
130099,
},
["魔古跳跃云团"] = {
129458,
},
["蜥蜴人渔网"] = {
129459,
},
["捕蟹"] = {
129461,
},
["神鹤踢"] = {
129463,
},
["森林之歌"] = {
129464,
},
["Celestial Gate Scene"] = {
129465,
},
["划动筏子"] = {
129466,
},
["恐虫碾压"] = {
129477,
129478,
},
["Rafting Wake (Small)"] = {
129479,
},
["See Tong in Tavern"] = {
129483,
},
["Trigger Cho Instructions"] = {
129484,
},
["Trigger Cho Instructions/Phase Update"] = {
129489,
},
["Tomb of Conquerors - Discovery Credit"] = {
129490,
},
["Cosmetic - Drink Pandaren Mug"] = {
129491,
},
["掠食突袭"] = {
129496,
},
["恐怖怒嚎"] = {
129502,
176603,
377421,
},
["地底潜伏"] = {
129504,
129510,
},
["卓金入侵"] = {
129506,
},
["Trigger Cho Despawn"] = {
129511,
},
["Player Farm - Plot 8 Guardian Aura"] = {
129514,
},
["Player Farm - Plot 9 Guardian Aura"] = {
129516,
},
["Player Farm - Plot 10 Guardian Aura"] = {
129517,
},
["Player Farm - Plot 11 Guardian Aura"] = {
129518,
},
["Player Farm - Plot 12 Guardian Aura"] = {
129519,
},
["Player Farm - Plot 13 Guardian Aura"] = {
129520,
},
["Player Farm - Plot 14 Guardian Aura"] = {
129521,
},
["Player Farm - Plot 15 Guardian Aura"] = {
129522,
},
["Player Farm - Plot 16 Guardian Aura"] = {
129523,
},
["VO Idle"] = {
129535,
},
["噬咬！"] = {
129537,
},
["Gyrocopter Landing FX"] = {
129538,
},
["VO Idle ALLIANCE"] = {
129540,
},
["Player Farm - Summon Plot 8"] = {
129543,
},
["Player Farm - Summon Plot 9"] = {
129544,
},
["Player Farm - Summon Plot 10"] = {
129545,
},
["Player Farm - Summon Plot 11"] = {
129546,
},
["Player Farm - Summon Plot 12"] = {
129547,
},
["Player Farm - Summon Plot 13"] = {
129548,
},
["Player Farm - Summon Plot 14"] = {
129549,
},
["Player Farm - Summon Plot 15"] = {
129550,
},
["Player Farm - Summon Plot 16"] = {
129551,
},
["昆莱山传送门"] = {
129557,
},
["煞能之手"] = {
129558,
},
["Player Farm - Plots 13-16"] = {
129559,
},
["Taxi Spline - Zouchin -> Isle of Reckoning"] = {
129561,
},
["Cosmetic - Earth Channel (World Effect Only)"] = {
129563,
},
["Taxi Spline - Isle of Reckoning -> Zouchin"] = {
129565,
},
["携带脑袋"] = {
129573,
},
["召唤金莲防御者"] = {
129574,
139730,
},
["召唤劳·软足"] = {
129576,
},
["煞能导引"] = {
129580,
129581,
},
["Ox Cart Cargo 1"] = {
129582,
},
["Ox Cart Lotuses 2"] = {
129583,
},
["升级！"] = {
129584,
},
["Cart Cargo Vehicle Record"] = {
129585,
},
["[DNT] Jump to Center"] = {
129588,
},
["Force Target to Summon Taran Zhu"] = {
129599,
},
["Bound with Wood: Withered Husk Interaction Spell"] = {
129604,
},
["威吓打击"] = {
129606,
},
["Dreadspore Bulb Trigger Effect"] = {
129607,
},
["Zasha's Stew - Calm"] = {
129610,
},
["韶天轰击"] = {
129613,
},
["鱼干"] = {
129617,
},
["Zasha's Stew - Splash"] = {
129625,
},
["竞赛旗帜 1"] = {
129627,
},
["携带水桶"] = {
129629,
130837,
136008,
239387,
239397,
272333,
1239523,
},
["迷你魔法炸弹"] = {
129739,
},
["强力挥砍"] = {
129636,
129859,
130466,
229608,
251897,
330417,
346346,
},
["苍穹打击"] = {
129638,
129639,
129869,
},
["竞赛旗帜 2"] = {
129640,
},
["竞赛旗帜 3"] = {
129641,
},
["竞赛旗帜 4"] = {
129642,
},
["竞赛旗帜 5"] = {
129644,
},
["竞赛旗帜 6"] = {
129645,
},
["竞赛旗帜 7"] = {
129646,
},
["竞赛旗帜 8"] = {
129647,
},
["竞赛旗帜 9"] = {
129648,
},
["竞赛旗帜 10"] = {
129649,
},
["携带木材"] = {
129651,
349048,
1232536,
},
["Player Farm - Summon Alluring Enigma Seed"] = {
129660,
},
["携带鱼"] = {
129661,
204006,
274513,
385849,
438942,
},
["Player Farm - Summon Growing Enigma Seed"] = {
129662,
},
["Player Farm - Summon Infested Enigma Seed"] = {
129663,
},
["Player Farm - Summon Parched Enigma Seed"] = {
129664,
},
["Player Farm - Summon Runty Enigma Seed"] = {
129665,
},
["Player Farm - Summon Smothered Enigma Seed"] = {
129666,
},
["Player Farm - Summon Tangled Enigma Seed"] = {
129667,
},
["Player Farm - Summon Wiggling Enigma Seed"] = {
129668,
},
["飞羽打击"] = {
129669,
},
["Player Farm - Summon Wild Enigma Seed"] = {
129670,
},
["游学者成就奖励"] = {
129671,
},
["收割黄金莲"] = {
129673,
},
["收割愚人菇"] = {
129674,
},
["收割雪百合"] = {
129675,
},
["收割柔丝草"] = {
129676,
},
["Pandaren Firework Cosmetic 1 Main"] = {
129677,
},
["魔法精华"] = {
129678,
129688,
},
["Pandaren Firework Cosmetic 1"] = {
129679,
},
["Pandaren Firework Cosmetic 2"] = {
129680,
},
["Pandaren Firework Cosmetic 3"] = {
129681,
},
["Pandaren Firework Cosmetic 4"] = {
129682,
},
["Pandaren Firework Cosmetic 5"] = {
129683,
},
["Pandaren Firework Cosmetic 6"] = {
129684,
},
["Pandaren Firework Cosmetic 7"] = {
129685,
},
["Pandaren Firework Cosmetic 8"] = {
129686,
},
["收割绿茶叶"] = {
129687,
},
["Player Farm - Summon Golden Lotus"] = {
129689,
},
["Player Farm - Summon Fool's Cap"] = {
129690,
},
["Player Farm - Summon Green Tea Leaf"] = {
129691,
},
["Player Farm - Summon Silkweed"] = {
129692,
},
["Player Farm - Summon Snow Lily"] = {
129693,
},
["召唤烟花发射器"] = {
131984,
},
["Pandaren Firework Cosmetic 2 Main"] = {
129702,
},
["Pandaren Firework Cosmetic 3 Main"] = {
129703,
},
["Pandaren Firework Cosmetic Main"] = {
129704,
131982,
},
["收割雨粟花"] = {
129705,
},
["Player Farm - Summon Rain Poppy"] = {
129706,
},
["Pandaren Firework Cosmetic 4 Main"] = {
129707,
},
["Pandaren Firework Cosmetic 5 Main"] = {
129708,
},
["Pandaren Firework Cosmetic 6 Main"] = {
129709,
},
["Pandaren Firework Cosmetic 7 Main"] = {
129710,
},
["风筝光柱"] = {
129725,
},
["Corrupted Tower Visual"] = {
129728,
},
["Golden Fleece Effect"] = {
129743,
},
["Golden Fleece Effect 2"] = {
129750,
},
["Golden Fleece Effect 3"] = {
129751,
},
["Golden Fleece Effect 4"] = {
129752,
},
["变形：男性铁腕列兵"] = {
129753,
},
["利刃守护"] = {
129754,
},
["石缚术"] = {
129755,
236514,
},
["Ryan's Test Spell"] = {
217827,
},
["收割毒蛇茎"] = {
129757,
},
["Ryan's Test Spell 2"] = {
129759,
},
["Player Farm - Summon Alluring Snakeroot"] = {
129760,
},
["Player Farm - Summon Growing Snakeroot"] = {
129761,
},
["Player Farm - Summon Infested Snakeroot"] = {
129762,
},
["Player Farm - Summon Parched Snakeroot"] = {
129763,
},
["Player Farm - Summon Snakeroot"] = {
129764,
},
["Player Farm - Summon Runty Snakeroot"] = {
129765,
},
["Player Farm - Summon Smothered Snakeroot"] = {
129766,
},
["Player Farm - Summon Tangled Snakeroot"] = {
129767,
},
["Player Farm - Summon Wiggling Snakeroot"] = {
129768,
},
["Player Farm - Summon Wild Snakeroot"] = {
129769,
},
["Pandaren Kid Carrying Sack"] = {
129770,
},
["争分夺秒"] = {
129772,
140000,
197762,
197763,
273714,
390691,
390692,
435987,
},
["Troll Scene - Resurrecting Thunder God - Clean-up"] = {
129774,
},
["一滩蜂蜜"] = {
129775,
130134,
130135,
},
["Honey Pool"] = {
129776,
},
["Yaungol Boss Scene Cleanup"] = {
129778,
},
["Yaungol Boss Scene Fade Back"] = {
129779,
},
["鼓舞朱鹤寺防御者"] = {
129783,
129786,
129791,
},
["Statue Ritual Channel, Front Right"] = {
129784,
},
["Statue Ritual Channel, Back Right"] = {
129788,
},
["Statue Ritual Channel, Back Left"] = {
129789,
},
["Statue Ritual Channel, Front Left"] = {
129790,
},
["Statue Ritual Charging Aura"] = {
129792,
},
["倦怠"] = {
287825,
},
["收割魔法鳞茎"] = {
129796,
},
["Player Farm - Summon Alluring Magebulb"] = {
129797,
},
["Player Farm - Summon Growing Magebulb"] = {
129798,
},
["Player Farm - Summon Infested Magebulb"] = {
129799,
},
["Player Farm - Summon Parched Magebulb"] = {
129800,
},
["Player Farm - Summon Runty Magebulb"] = {
129801,
},
["Player Farm - Summon Smothered Magebulb"] = {
129802,
},
["Player Farm - Summon Magebulb"] = {
129804,
},
["Player Farm - Summon Tangled Magebulb"] = {
129805,
},
["Player Farm - Summon Wiggling Magebulb"] = {
129806,
},
["Player Farm - Summon Wild Magebulb"] = {
129807,
},
["Giant Statue Suicide"] = {
129808,
},
["Alpha Visual for Players in Spirit Realm"] = {
129810,
},
["幽魂虚空"] = {
129811,
},
["Captive Pandaren Spirit Visual State"] = {
129813,
},
["收割风剪仙人掌"] = {
129814,
},
["Player Farm - Summon Alluring Windshear Cactus"] = {
129818,
},
["Player Farm - Summon Growing Windshear Cactus"] = {
129819,
},
["Player Farm - Summon Infested Windshear Cactus"] = {
129820,
},
["Player Farm - Summon Parched Windshear Cactus"] = {
129821,
},
["Player Farm - Summon Runty Windshear Cactus"] = {
129822,
},
["Player Farm - Summon Smothered Windshear Cactus"] = {
129823,
},
["Player Farm - Summon Windshear Cactus"] = {
129824,
},
["Player Farm - Summon Tangled Windshear Cactus"] = {
129825,
},
["Player Farm - Summon Wiggling Windshear Cactus"] = {
129826,
},
["Player Farm - Summon Wild Windshear Cactus"] = {
129827,
},
["Stun and Invis Player"] = {
129829,
},
["Scene Complete"] = {
129838,
154695,
},
["拉近"] = {
129839,
129840,
129841,
},
["收割食肉草"] = {
129843,
},
["Player Farm - Summon Alluring Raptorleaf"] = {
129845,
},
["Player Farm - Summon Growing Raptorleaf"] = {
129846,
},
["Player Farm - Summon Infested Raptorleaf"] = {
129848,
},
["Player Farm - Summon Parched Raptorleaf"] = {
129849,
},
["Player Farm - Summon Runty Raptorleaf"] = {
129850,
},
["Player Farm - Summon Smothered Raptorleaf"] = {
129852,
},
["Player Farm - Summon Raptorleaf"] = {
129853,
},
["Player Farm - Summon Tangled Raptorleaf"] = {
129854,
},
["Player Farm - Summon Wiggling Raptorleaf"] = {
129855,
},
["Player Farm - Summon Wild Raptorleaf"] = {
129856,
},
["力量爆发"] = {
129858,
},
["打碎木板"] = {
129865,
129912,
},
["Broken"] = {
129866,
129913,
},
["Test Beam"] = {
129870,
134893,
},
["打碎石板"] = {
129871,
129872,
},
["酒疯"] = {
129874,
},
["召唤大宝"] = {
129875,
},
["召唤宁纳"] = {
129876,
},
["召唤奎陆"] = {
129878,
},
["召唤苏琪"] = {
129879,
},
["召唤王牌飞行员"] = {
129880,
},
["Summon Kovok -> Vehicle"] = {
129882,
},
["乌拿必胜"] = {
129884,
},
["收割欢歌铃"] = {
129887,
},
["Captive Spirit Rescued Light Beam (CSA)"] = {
129890,
},
["Player Farm - Summon Alluring Songbell"] = {
129900,
},
["Player Farm - Summon Growing Songbell"] = {
129902,
},
["Player Farm - Summon Infested Songbell"] = {
129903,
},
["Player Farm - Summon Songbell"] = {
129904,
},
["Player Farm - Summon Parched Songbell"] = {
129905,
},
["Player Farm - Summon Runty Songbell"] = {
129906,
},
["Player Farm - Summon Smothered Songbell"] = {
129907,
},
["Player Farm - Summon Tangled Songbell"] = {
129908,
},
["Player Farm - Summon Wiggling Songbell"] = {
129910,
},
["Player Farm - Summon Wild Songbell"] = {
129911,
},
["Create Mogu Rune Red Area Trigger"] = {
129920,
},
["绝望激流"] = {
129921,
},
["Sha Transform FX Base"] = {
129925,
130458,
133945,
135634,
},
["Starting Camera"] = {
129931,
},
["Sha Transform FX Right Arm"] = {
129933,
130459,
135490,
},
["Sha Transform FX Left Arm"] = {
129941,
130460,
},
["煞魔变形"] = {
129943,
},
["符文陷阱"] = {
129945,
287412,
},
["Quid Kill Credit"] = {
129949,
},
["Aetha Kill Credit"] = {
129950,
},
["坚持到底"] = {
129953,
141156,
},
["否定爆破"] = {
129957,
129965,
},
["召唤老鼠"] = {
129961,
270146,
308368,
308371,
308376,
412374,
412375,
412376,
},
["Sha Transform FX Bubbles"] = {
129967,
130462,
133977,
},
["表情 - “3”"] = {
129968,
},
["表情 - “2”"] = {
129969,
},
["表情 - “1”"] = {
129970,
},
["Thunder King Resurrection 2"] = {
129971,
},
["海洋传送"] = {
129972,
130005,
130006,
130007,
130009,
},
["钢铁王朝"] = {
129980,
},
["收割女巫浆果"] = {
129983,
},
["收割饱满的女巫浆果"] = {
129984,
},
["Ocean Blackout Aura"] = {
129986,
},
["利刃之风"] = {
129987,
139125,
139136,
},
["Threat of Thassarian Cooldown"] = {
129989,
132709,
},
["Might of the Frozen Wastes Cooldown"] = {
129990,
},
["Player Farm - Summon Wild Witchberries"] = {
129991,
},
["Player Farm - Summon Wiggling Witchberries"] = {
129992,
},
["Player Farm - Summon Alluring Witchberries"] = {
129993,
},
["Player Farm - Summon Bursting Witchberries"] = {
129994,
},
["Player Farm - Summon Growing Witchberries"] = {
129995,
},
["Player Farm - Summon Infested Witchberries"] = {
129996,
},
["Player Farm - Summon Parched Witchberries"] = {
129997,
},
["Ocean Teleport NPC Phase"] = {
129998,
},
["Player Farm - Summon Plump Witchberries"] = {
129999,
},
["Player Farm - Summon Ripe Witchberries"] = {
130000,
},
["Player Farm - Summon Runty Witchberries"] = {
130001,
},
["Ocean Teleport NPC Ping"] = {
130002,
},
["Player Farm - Summon Smothered Witchberries"] = {
130003,
},
["Player Farm - Summon Tangled Witchberries"] = {
130004,
},
["Every Day I'm Pand-A-Ren Tracking Aura"] = {
130010,
},
["伤害光球"] = {
130014,
130015,
130016,
130017,
130018,
130019,
130020,
130021,
},
["喷射之力"] = {
130024,
},
["收割碧玉瓜"] = {
130025,
},
["收割饱满的碧玉瓜"] = {
130026,
},
["连环拳"] = {
130027,
},
["Player Farm - Summon Alluring Jade Squash"] = {
130028,
},
["Player Farm - Summon Bursting Jade Squash"] = {
130029,
},
["Player Farm - Summon Growing Jade Squash"] = {
130030,
},
["Player Farm - Summon Infested Jade Squash"] = {
130031,
},
["Player Farm - Summon Parched Jade Squash"] = {
130032,
},
["Player Farm - Summon Plump Jade Squash"] = {
130033,
},
["Player Farm - Summon Ripe Jade Squash"] = {
130034,
},
["Player Farm - Summon Runty Jade Squash"] = {
130035,
},
["Player Farm - Summon Smothered Jade Squash"] = {
130036,
},
["Player Farm - Summon Tangled Jade Squash"] = {
130037,
},
["Player Farm - Summon Wiggling Jade Squash"] = {
130038,
},
["Player Farm - Summon Wild Jade Squash"] = {
130039,
},
["连环腿"] = {
130040,
},
["洗牛站"] = {
130041,
},
["收割菜瓜"] = {
130042,
},
["收割饱满的菜瓜"] = {
130043,
},
["Player Farm - Summon Alluring Striped Melon"] = {
130045,
},
["Player Farm - Summon Bursting Striped Melon"] = {
130046,
},
["Player Farm - Summon Growing Striped Melon"] = {
130047,
},
["Player Farm - Summon Infested Striped Melon"] = {
130048,
},
["Player Farm - Summon Parched Striped Melon"] = {
130049,
},
["Player Farm - Summon Plump Striped Melon"] = {
130050,
},
["Player Farm - Summon Ripe Striped Melon"] = {
130051,
},
["Player Farm - Summon Runty Striped Melon"] = {
130052,
},
["Player Farm - Summon Smothered Striped Melon"] = {
130053,
},
["Player Farm - Summon Tangled Striped Melon"] = {
130054,
},
["Player Farm - Summon Wiggling Striped Melon"] = {
130055,
},
["Player Farm - Summon Wild Striped Melon"] = {
130056,
},
["Terracotta Warrior Despawn"] = {
130068,
},
["Whirlwind of Blades Despawn"] = {
130071,
},
["站上梅花桩"] = {
130074,
130076,
131163,
},
["Thunder King Resurrection 1"] = {
130075,
},
["失窃的紧急潜水头盔"] = {
130082,
},
["召唤影像"] = {
135179,
135180,
135181,
135182,
135183,
135184,
135185,
135186,
135187,
135188,
135189,
135190,
135191,
389844,
389848,
420099,
420101,
420103,
},
["累加计数器"] = {
273990,
},
["不祥幼苗状态"] = {
130093,
},
["Player Farm - Summon Ominous Seedling"] = {
130095,
},
["清除武僧贯日击覆盖雕文"] = {
130097,
},
["Image of Visual State"] = {
130101,
},
["召唤安济·秋光"] = {
130102,
131176,
},
["Flag Quest to See Doors"] = {
130103,
},
["召唤奎·秋光"] = {
130104,
131175,
},
["召唤孙·柔心"] = {
130105,
},
["Tracking Quest Timer Aura"] = {
130106,
},
["Martar Despawn"] = {
130107,
},
["收割吓人芜菁"] = {
130109,
},
["Player Farm - Summon Terrible Turnip"] = {
130110,
},
["Feverbite Despawn"] = {
130113,
},
["恐惧之握"] = {
140344,
219719,
219720,
255189,
413046,
},
["铁铲重击"] = {
130116,
},
["Kidnapped Puppies Despawn"] = {
130118,
},
["Launch Wasps"] = {
130139,
},
["收割秋英花树"] = {
130140,
},
["Player Farm - Summon Autumn Blossom Tree"] = {
130143,
},
["潘达利亚烹饪+10"] = {
130704,
},
["Player Farm - Summon Autumn Blossom Sapling"] = {
130148,
},
["召唤缴械大师"] = {
130152,
},
["Tranquil Sprout Despawn"] = {
130155,
},
["吉星高照"] = {
130165,
130169,
130182,
},
["发射黄蜂"] = {
130161,
},
["碎击炮"] = {
130162,
130629,
133704,
282537,
282538,
1253131,
1253132,
},
["全自动火炮"] = {
130163,
130630,
133705,
},
["Autumn Blossom Sapling Visual"] = {
130164,
},
["Spring Blossom Sapling Visual"] = {
130167,
},
["收割春芳花树"] = {
130168,
},
["Player Farm - Summon Spring Blossom Sapling"] = {
130171,
},
["Player Farm - Summon Spring Blossom Tree"] = {
130172,
},
["幸运娃娃"] = {
130173,
},
["Winter Blossom Sapling Visual"] = {
130174,
},
["Player Farm - Summon Winter Blossom Sapling"] = {
130175,
},
["Player Farm - Summon Winter Blossom Tree"] = {
130176,
},
["火箭整修"] = {
130177,
},
["发射黄蜂殉难者"] = {
130179,
},
["怪客锯刃"] = {
130185,
},
["热心呆瓜"] = {
130186,
130194,
},
["锯刃挥砍"] = {
130187,
},
["The Final Power: Area Trigger Jaluu Warning Controller Aura"] = {
130190,
},
["The Final Power: Area Trigger Jaluu Has Wings Talk Controller Aura"] = {
130193,
},
["Helpful Wikky Kill Counter"] = {
130200,
},
["Player Farm - Tool - Cast Sprinkler 1"] = {
130204,
},
["Player Farm - Tool - Cast Sprinkler 2"] = {
130206,
},
["投掷谷物"] = {
130207,
130208,
130209,
130212,
},
["死亡哀嚎"] = {
130214,
},
["Quest Invis Detection"] = {
130215,
},
["Player Farm - Summon Tools"] = {
130217,
},
["胡言乱语"] = {
130218,
},
["碎膝"] = {
130219,
130220,
},
["野兽守护"] = {
130221,
191384,
},
["Player Farm - Tool - Summon Sprinkler 1"] = {
130222,
},
["Player Farm - Tool - Despawn Sprinkler 1"] = {
130223,
},
["Force Summon Master Disarm"] = {
130224,
},
["Player Farm - Tool - Summon Sprinkler 2"] = {
130225,
},
["Player Farm - Tool - Despawn Sprinkler 2"] = {
130226,
},
["召唤邓·雷酒"] = {
130229,
},
["邓·雷酒守护光环"] = {
130230,
},
["Test - Summon Goober Personal Vis"] = {
130232,
},
["Cannon Explosion Reversecast"] = {
130233,
},
["冲击波发射器 1"] = {
130235,
},
["Snow Pile Aggro Trigger"] = {
130236,
},
["火炮爆炸"] = {
274338,
276291,
},
["冲击波发射器 2"] = {
130240,
},
["Destroy + Destroyed Loop"] = {
130242,
},
["里基屯游行"] = {
130243,
},
["Player Farm - Criteria Debug - 02 All Infested"] = {
130244,
},
["Player Farm - Criteria Debug - 01 All Parched"] = {
130245,
},
["Barrel Explosion Reversecast"] = {
130246,
},
["Leaking Beer"] = {
130251,
130255,
},
["Player Farm - Tool - Despawn Pulse Wave Emitter 1"] = {
130252,
},
["Player Farm - Tool - Summon Pulse Wave Emitter 1"] = {
130253,
},
["Player Farm - Tool - Summon Pulse Wave Emitter 2"] = {
130254,
},
["Player Farm - Tool - Despawn Pulse Wave Emitter 2"] = {
130256,
},
["Reverse Cast Ride Vehicle (Seat 2 Alliance, Seat 3 Horde)"] = {
130258,
},
["怀疑"] = {
130267,
401492,
1278214,
},
["召唤逃亡大师"] = {
130270,
},
["Monk Quest Invis"] = {
130271,
},
["召唤点穴大师"] = {
130272,
},
["召唤打断大师"] = {
130273,
},
["召唤昏迷大师"] = {
130274,
},
["召唤牵引大师"] = {
130275,
},
["召唤翻滚大师"] = {
130276,
},
["召唤梅花桩"] = {
130278,
},
["Summon Balance Pole Add"] = {
130279,
131471,
},
["Elegon Achievement Pulse"] = {
130284,
},
["净化所有负面状态"] = {
130286,
},
["绝望涌动"] = {
130292,
},
["Barrel Assignment"] = {
130294,
},
["[DNT] Create Noise Cancelling Zone on Zor'lok"] = {
130296,
},
["原木重击"] = {
130299,
},
["砰然重击"] = {
130302,
},
["Despawn All Summons (anglers shark quest)"] = {
130304,
},
["MoP: Horde Intro Movie Start Aura"] = {
130305,
},
["Despawn Taylor & Lusshan"] = {
130307,
},
["肮脏之爪"] = {
130308,
},
["石球"] = {
130310,
},
["肮脏大口"] = {
130311,
},
["注能火焰"] = {
130388,
},
["The Mission: Teleport Player"] = {
130321,
},
["Crane Keg"] = {
130322,
},
["召唤天火号旋翼机"] = {
130323,
},
["和谐之歌"] = {
130325,
},
["钢铁之谜"] = {
130326,
},
["召唤空袭"] = {
275356,
},
["涂抹目标"] = {
130374,
130375,
130376,
130377,
},
["火箭鱼雷"] = {
130396,
131284,
131458,
133728,
133941,
157603,
},
["Void Aura"] = {
130397,
163535,
174857,
},
["弹跳"] = {
130398,
369524,
},
["锄击"] = {
130406,
},
["迷雾之谜"] = {
130407,
},
["MoP: Horde Intro Movie PLAY"] = {
130409,
},
["召唤克胡达葛布"] = {
130410,
131868,
},
["Art of War Movie Aura"] = {
130412,
},
["Cosmetic - HoldRifle and Kneel"] = {
130416,
},
["挥砍突刺"] = {
130417,
},
["英勇突刺"] = {
130418,
135818,
273767,
},
["Pandaren Balloon Exit Movie"] = {
130420,
132212,
},
["Pandaren Balloon Exit Movie Timer Aura"] = {
130422,
132211,
},
["Push Peak of Serenity Quest"] = {
130425,
130426,
130427,
130428,
130429,
130430,
130431,
131473,
},
["酒样"] = {
130435,
},
["掌掴！"] = {
130439,
365871,
},
["自我献祭"] = {
130443,
},
["Sully's Flaregun Effect"] = {
130444,
130545,
},
["War Wagon Explode"] = {
130445,
},
["召唤旋翼机炮台"] = {
130446,
},
["Gyrocopter Anti-Bob Aura"] = {
130455,
},
["克胡达葛布的符文"] = {
130456,
},
["野生小鬼符文"] = {
130457,
},
["Sha Transform"] = {
130461,
135633,
135635,
135636,
135637,
135639,
},
["怒气爆棚"] = {
130464,
130465,
},
["Ivory Starling Cosmetic"] = {
130467,
},
["任性撕咬"] = {
130478,
},
["投射猛击"] = {
130479,
},
["Trigger Explosions Dummy"] = {
130482,
},
["Quilen Statuette Despawn"] = {
130485,
},
["盾牌推进"] = {
130488,
},
["加图尔凝视"] = {
130489,
},
["Cosmetic - Combat Attack Unarmed Variant"] = {
130490,
},
["Cosmetic - Kneel (Force Tier)"] = {
130491,
},
["炮火"] = {
285669,
442710,
},
["召唤罗杰斯的旋翼机"] = {
130499,
},
["Achievement Passive [DNT]"] = {
130501,
},
["Ship Explosion 1"] = {
130502,
},
["War Wagon Cargo"] = {
130504,
},
["被彩色冻结定身"] = {
130508,
},
["Don't Cast On Me"] = {
130509,
},
["War Wagon Barrel Missile"] = {
130511,
},
["War Wagon Drunken Rockets"] = {
130512,
},
["船只爆炸"] = {
130513,
139560,
205995,
281155,
281156,
281163,
},
["Explosives Firework 3"] = {
130520,
},
["劈砍"] = {
130521,
263313,
279003,
306389,
319906,
326694,
328799,
450830,
},
["补给品爆炸效果"] = {
130523,
},
["Random Player Target"] = {
130526,
},
["跃入战场"] = {
130530,
},
["Settin' Stuff On Fire"] = {
130529,
135453,
},
["Sha Pillar Channel"] = {
130531,
},
["Ship Explosion 2"] = {
130532,
},
["Ship Explosion 3"] = {
130533,
},
["幽魂迅捷"] = {
130534,
139794,
},
["Create Mogu Rune Green Area Trigger"] = {
130535,
},
["Ship Explosion - Ship 10"] = {
130536,
},
["Ship Explosion - Final"] = {
130537,
},
["Facing Channel Beam"] = {
130538,
},
["Ship Explosion - Ship 11"] = {
130540,
},
["Ship Explosion - Ship 8"] = {
130541,
},
["Ship Explosion - Ship 9"] = {
130542,
},
["炸毁的路障"] = {
130547,
130867,
},
["木材爆炸"] = {
130548,
130556,
238464,
284489,
},
["Summon Barricade Missile Bunny 1"] = {
130553,
130862,
141299,
},
["Summon Barricade Missile Bunny 2"] = {
130554,
130876,
141300,
},
["Tents on Fire"] = {
130555,
},
["凯帕圣树柱引导"] = {
130557,
},
["Summon Barricade Explode Bunny 1"] = {
130558,
130864,
141302,
},
["路障爆炸"] = {
130561,
},
["快速弹幕爆破"] = {
130562,
},
["搬运弹药"] = {
130563,
256496,
285497,
348494,
},
["鲨鱼呕吐"] = {
130564,
},
["Summoner Distance Despawn"] = {
130569,
},
["召唤滑不留手的盗渔者"] = {
130571,
},
["General Trigger 10 to Spies Leave Actors"] = {
130573,
},
["Force General Trigger 10 to Spies Leave Actors"] = {
130574,
},
["Mantid Summon Visual"] = {
130575,
},
["Mantid Scent Visual"] = {
130576,
},
["难耐恶臭"] = {
130577,
},
["Summon Barricade Missile Bunny 3"] = {
130579,
130879,
141304,
},
["Summon Barricade Missile Bunny 4"] = {
130580,
130880,
141305,
},
["Summon Barricade Explode Bunny 2"] = {
130581,
130882,
141307,
},
["召唤滑不留手的盗酒者"] = {
130591,
},
["Trigger Barricade Missile Bunnies 1-2"] = {
130605,
130863,
141301,
},
["Trigger Barricade Missile Bunnies 3-4"] = {
130606,
130881,
141306,
},
["[DNT] Injured"] = {
130607,
},
["远古勇气"] = {
130609,
},
["武僧"] = {
130610,
137022,
462088,
},
["爆破"] = {
130615,
150227,
189907,
209813,
209814,
214974,
288860,
288864,
},
["Brewmaster Vendor Visual Aura"] = {
130619,
},
["Ga'trul Confronted"] = {
130623,
},
["大型恶魔法阵：传送"] = {
130624,
},
["Ga'trul Teleport"] = {
130625,
},
["The Right Tool For The Job: Summon Ga'trul"] = {
130626,
},
["The Right Tool For The Job: Summon Rell"] = {
130627,
},
["突袭加尔鲁什尔前哨站"] = {
130628,
130729,
130797,
},
["航海刀"] = {
130632,
},
["Zipline Leaves"] = {
130633,
},
["Threaten Brewmaster Bo"] = {
130635,
},
["阻滞"] = {
130636,
206057,
453267,
453285,
453289,
453302,
453303,
},
["Encumbered Warning"] = {
130638,
},
["来个大的"] = {
130639,
130640,
},
["Horde Intro Alliance Cannonfire HITS"] = {
130641,
},
["Horde Intro Alliance Cannonfire HITS (VISUAL)"] = {
130642,
},
["Ook Hook"] = {
130643,
},
["Dread Spray Marker (Cheng Kang)"] = {
130644,
},
["Dread Spray Marker (Yang Guoshi)"] = {
130645,
},
["Dread Spray Marker (Jinlun Kun)"] = {
130646,
},
["幸运之莲"] = {
130653,
},
["紧致劣生石"] = {
130655,
},
["刺客的劣生石"] = {
130656,
},
["刺客的皇紫晶"] = {
130657,
},
["紧致皇紫晶"] = {
130658,
},
["Jinyu: Holding 3 Barrels"] = {
130659,
},
["Jinyu: Holding 2 Barrels"] = {
130660,
},
["Jinyu: Holding 1 Barrel"] = {
130661,
},
["Shredder Anti-Air Fire"] = {
130663,
},
["Cleaning House: Jooga Barrel Aura Anim Kit"] = {
130681,
},
["坠毁的旋翼机"] = {
130682,
130894,
},
["坠毁的旋翼机 2"] = {
130683,
},
["General Trigger 7 to Hisek"] = {
130684,
},
["General Trigger 29 to Hisek"] = {
130685,
},
["Force General Trigger 7 to Kor'ik"] = {
130689,
},
["Force General Trigger 29 to Kor'ik"] = {
130694,
},
["General Trigger 11 to Hisek"] = {
130697,
},
["Portal Effect: Honydew Village"] = {
130698,
},
["Force General Trigger 11 to Hisek"] = {
130699,
},
["暴虐光环"] = {
130700,
},
["毁灭浩劫"] = {
145075,
},
["Portal Effect: Paw'don Village"] = {
130703,
},
["[DND] Tentacle Pet Movement"] = {
130707,
130708,
130709,
},
["Horde Intro Alliance Cannonfire Trails SPECIAL"] = {
130717,
},
["Summon Skyfire Gyrocopter Master, Town South"] = {
130720,
},
["血淋淋的穆山兽尸体"] = {
130722,
},
["Into the Mists Scene End"] = {
130723,
},
["Saurok Poacher Chop"] = {
130724,
},
["Summon Skyfire Gyrocopter Master, Shredder 1"] = {
130725,
},
["Spyro-Rockets"] = {
130731,
},
["腐蚀聚生虫"] = {
130744,
},
["Pedestal of Hope: Chi-Ji's Teleport for Ghosts"] = {
130751,
},
["Dome Balrissa: Chi-Ji's Teleport for Ghosts"] = {
130752,
},
["Angkhal Pavilion: Chi-Ji's Teleport for Ghosts"] = {
130753,
},
["Cosmetic Gunship Fires"] = {
130755,
},
["Kunzen Ritual Cosmetic"] = {
130765,
},
["山羊冲撞"] = {
130769,
371244,
443114,
443185,
},
["The Mariner's Revenge: Jiao Wounded All"] = {
130771,
},
["Mother Moth Visual"] = {
130776,
},
["我的眼睛！"] = {
130785,
},
["把裤子给我！"] = {
130788,
},
["Ping Sully"] = {
130789,
},
["HMC Dummy Effect Periodic Aura A"] = {
130792,
},
["Summon Skyfire Gyrocopter Master, Town Global"] = {
130794,
},
["野生兔仔"] = {
130800,
},
["召唤香蕉陷阱"] = {
130802,
},
["The King's Command Movie Aura"] = {
130804,
},
["MoP: Alliance Intro Movie PLAY"] = {
130805,
},
["Summon Ghosts from Urns - Master"] = {
130806,
},
["Cosmetic - HoldRifle and Kneel and Shoot"] = {
130808,
130809,
168048,
},
["传送准备"] = {
130810,
130832,
},
["取消眩晕"] = {
130812,
},
["Exploding Barrels - Flying"] = {
130813,
},
["Envoy of the Alliance: Summon Mishka"] = {
130814,
},
["The Cost of War: Summon Rell"] = {
130815,
},
["Exploding Boxes - Flying"] = {
130816,
},
["Exploding Bags - Flying"] = {
130817,
},
["你不要接！"] = {
130818,
},
["斯蒂林的帽子"] = {
130819,
130820,
130822,
},
["Explosive Flaregun Effect"] = {
130826,
130873,
},
["Summon Skyfire Gyrocopter Master, Ship 1"] = {
130829,
},
["真恶心！"] = {
130830,
},
["腐烂芜菁爆裂"] = {
130831,
},
["恶魔传送"] = {
130833,
130842,
211705,
211706,
221758,
},
["Throw Bucket of Water - Peons"] = {
130835,
},
["酒醉"] = {
130838,
},
["Quest - Shado-Pan Finale - Ping - Player is <= 25% Health"] = {
130839,
},
["Quest - Shado-Pan Finale - Ping - Player is <= 50% Health"] = {
130841,
},
["触须宠物"] = {
130843,
},
["搬运木材"] = {
130846,
131791,
160888,
167958,
172044,
244453,
258648,
262422,
268469,
317350,
329640,
},
["Summon Skyfire Gyrocopter Master, Ship 2"] = {
130847,
},
["Cosmetic - Warm Hands"] = {
130853,
369922,
},
["极重伤"] = {
130854,
},
["爆破标识物"] = {
130856,
},
["Envoy of the Alliance: Ping Teng 01"] = {
130858,
},
["Envoy of the Alliance: Ping Sunke Khang"] = {
130859,
},
["天火号防御巡逻"] = {
130860,
},
["Permanent Feign Death (Stun, Anim Only)"] = {
130865,
316839,
},
["Envoy of the Alliance: Completion Event"] = {
130866,
},
["Envoy of the Alliance: Summon Daniel"] = {
130868,
},
["Envoy of the Alliance: Summon Stanton"] = {
130869,
},
["Envoy of the Alliance: Carrying Marine 01"] = {
130870,
},
["Envoy of the Alliance: Carrying Marine 02"] = {
130872,
},
["Envoy of the Alliance: Carrying Marine 03"] = {
130874,
},
["Set Rogue Rep"] = {
130877,
},
["召唤天火号降落伞"] = {
130883,
},
["Summon Barricade Missile Bunny 5"] = {
130884,
},
["Summon Barricade Missile Bunny 6"] = {
130885,
},
["Trigger Barricade Missile Bunnies 5-6"] = {
130886,
},
["Summon Barricade Explode Bunny 3"] = {
130887,
},
["邪能冲击"] = {
181131,
181871,
206433,
217523,
217524,
238490,
241689,
241690,
248624,
248626,
},
["Envoy of the Alliance: Ping Stanton"] = {
130901,
},
["镇痛冰块"] = {
130902,
130968,
},
["Envoy of the Alliance: Ping Daniel"] = {
130903,
},
["Envoy of the Alliance: Ping Mishka 01"] = {
130904,
},
["Envoy of the Alliance: Ping Mishka 02"] = {
130905,
},
["疑虑缠身"] = {
259868,
},
["Envoy of the Alliance: Ping Teng 02"] = {
130907,
},
["Envoy of the Alliance: Ping Sunke Khang 02"] = {
130909,
},
["Dispel"] = {
130920,
},
["抗拒"] = {
1270528,
1270529,
},
["Envoy of the Alliance: Clean Up"] = {
130927,
},
["飞蛾振翅"] = {
130928,
130930,
130931,
130934,
},
["南瓜下潜"] = {
130929,
130932,
},
["拆毁攻城车"] = {
130933,
133089,
},
["直升机坠毁动画"] = {
130937,
},
["荆条攫取"] = {
130939,
},
["Wrathion's Spellcast 02"] = {
130942,
},
["Deselect Self"] = {
130949,
},
["Wrathion's Spellcast 03"] = {
130950,
},
["召唤联盟炮艇"] = {
130951,
},
["天火号降落伞"] = {
130952,
185004,
186356,
},
["Ga'trul Phase Shift"] = {
130954,
},
["General Nazgrim Trigger 1"] = {
130959,
},
["垂降绳索"] = {
130960,
261721,
},
["Summon Alliance Gunship - Exit"] = {
130961,
},
["Dispel 2"] = {
130967,
},
["垂降绳索光环"] = {
130970,
131992,
261744,
},
["轰击炮"] = {
260372,
465939,
},
["Sha Ground Effect 1"] = {
130974,
},
["沉睡的兔妖"] = {
130979,
130983,
},
["快乐的猪"] = {
130984,
},
["小猪进食"] = {
130986,
},
["瞌睡的猪"] = {
130990,
},
["Doren Kill Credit"] = {
130992,
},
["Ping Doren"] = {
130993,
},
["Summon Gunship Turret, Left"] = {
130996,
},
["Summon Gunship Turret, Middle"] = {
130997,
},
["Summon Gunship Turret, Right"] = {
130998,
},
["Summon Nazgrim (MASTER)"] = {
131001,
},
["召唤格罗克"] = {
131003,
},
["召唤金"] = {
131006,
},
["Konk Phase Shift"] = {
131008,
},
["Spider Egg Cosmetic"] = {
131009,
},
["煞魔触须"] = {
131011,
},
["Cut Scene - Naval Finale"] = {
131014,
},
["Gyrocopter Anim Set, MountFlightRun"] = {
131017,
},
["Gyrocopter Anim Set, MountFlightBackwards"] = {
131018,
},
["Gyrocopter Anim Set, CustomSpell01"] = {
131019,
},
["Gyrocopter Anim Set, Takeoff + MountFlightRun"] = {
131020,
},
["夭折"] = {
131021,
},
["召唤响网小蜘蛛"] = {
131023,
},
["Gyrocopter Anim Set, Ground"] = {
131025,
},
["煞能钩刺"] = {
131031,
},
["烬牙"] = {
131036,
},
["永久假死（血水和苍蝇）"] = {
131041,
407677,
},
["挑战之锣"] = {
131042,
},
["煞能冲锋"] = {
131044,
},
["Player Farm - Harvest Rep"] = {
131047,
},
["Monk Ring"] = {
131048,
},
["贡达"] = {
131049,
131050,
},
["点燃结实的火盆"] = {
131051,
},
["柯尔凡印记"] = {
131052,
},
["The Mission Scene - JF"] = {
131057,
},
["The Mission Scene End"] = {
131059,
},
["制作优质犁"] = {
131060,
},
["Carry Pandaren Cannon State"] = {
131062,
},
["使用洒水壶"] = {
163424,
},
["铁腕重击"] = {
131066,
313795,
339926,
352322,
},
["护盾冲锋"] = {
131070,
135519,
135521,
204133,
204141,
},
["Feral Spirit Mastery Effect"] = {
131073,
},
["旋翼机之击"] = {
131074,
131075,
},
["Holding Umbrella"] = {
131076,
},
["Spirit Detection"] = {
131082,
},
["The Ook Hook"] = {
131083,
},
["铁面震"] = {
131090,
},
["Scorched Ground"] = {
131096,
},
["粉碎之疑"] = {
131097,
327474,
336581,
},
["召唤玄牛大师"] = {
131102,
},
["暗行之惑"] = {
131106,
},
["鲨鱼撕咬"] = {
142293,
},
["美酒汽泡"] = {
131127,
131157,
221686,
},
["Cosmetic - Parachute Back-Pack"] = {
131129,
},
["爪裂"] = {
131130,
400050,
},
["宠物恢复"] = {
131132,
},
["老陈有桶"] = {
131144,
},
["血腥掠食"] = {
131145,
},
["Brew Bubble Summon Trigger"] = {
131148,
},
["Brew Bubble Summon Effect"] = {
131149,
},
["血沸"] = {
131150,
},
["猎豹雕文"] = {
131152,
},
["刺棍"] = {
131154,
},
["Brew Bubble Instakill"] = {
131161,
},
["恐惧召唤"] = {
131164,
131167,
257032,
279650,
387392,
},
["Knock on Wood: Force Reaction"] = {
131165,
},
["熊猫稻草人 - 乌鸦"] = {
131178,
},
["Announce Akkokoz Spawn"] = {
131179,
},
["Announce Shoxtik Spawn"] = {
131180,
},
["Announce Terror Spawn"] = {
131181,
},
["琥珀碎片"] = {
131182,
131183,
131184,
131185,
131186,
},
["Ship Explosion 4"] = {
131189,
},
["Airship Crash 1"] = {
131192,
},
["Summon Doren's Gyrocopter"] = {
131194,
},
["制作耗损的铁铲"] = {
131195,
},
["召唤玛里克"] = {
131196,
131427,
},
["召唤佐尔洛克"] = {
131197,
},
["战吼"] = {
131198,
247546,
257383,
265081,
276699,
369788,
392334,
1295161,
1299744,
},
["巢母之嚎"] = {
131199,
},
["玉蕊烟火"] = {
146649,
},
["佐尔洛克的咆哮"] = {
131201,
},
["Douse Flames"] = {
131202,
135567,
},
["影踪派之路"] = {
210924,
},
["Cosmetic Fire"] = {
131207,
},
["悲恸"] = {
131208,
356671,
356674,
356675,
},
["秋英烟火"] = {
146651,
},
["闪光修补匠齿轮"] = {
131211,
},
["断裂修补匠齿轮"] = {
131212,
},
["精准修补匠齿轮"] = {
131213,
},
["迅捷修补匠齿轮"] = {
131214,
},
["刚硬修补匠齿轮"] = {
131215,
},
["圆润修补匠齿轮"] = {
131216,
},
["火花修补匠齿轮"] = {
131217,
},
["诡秘修补匠齿轮"] = {
131218,
},
["Runty Visual: Witchberries"] = {
131224,
},
["Runty Visual: Striped Melon"] = {
131227,
},
["召唤克尔鲁克"] = {
131236,
},
["Runty Visual: Jade Squash"] = {
131237,
},
["Runty Visual: Enigma Seed"] = {
131238,
},
["Runty Visual: Magebulb"] = {
131239,
},
["Runty Visual: Raptorleaf"] = {
131240,
},
["Runty Visual: Snakeroot"] = {
131242,
},
["Runty Visual: Songbell"] = {
131243,
},
["Runty Visual: Windshear Cactus"] = {
131244,
},
["Jade Blossom Channel"] = {
131254,
},
["召唤工人"] = {
131257,
},
["被传送"] = {
1243416,
},
["跃出暗影"] = {
131266,
131271,
131276,
},
["召唤吉娜·泥爪"] = {
131280,
},
["Vote 1 Complete"] = {
131281,
},
["追猎大师"] = {
131283,
},
["音速爆发"] = {
131287,
131290,
131292,
},
["Gyrocopter Bombing Run Doppleganger"] = {
131291,
},
["Player Farm - Criteria Debug - 03 All Wiggling"] = {
131293,
},
["Player Farm - Criteria Debug - 04 All Alluring"] = {
131294,
},
["Player Farm - Criteria Debug - 05 All Smothered"] = {
131295,
},
["Player Farm - Criteria Debug - 06 All Wild"] = {
131296,
},
["Player Farm - Criteria Debug - 07 All Runty"] = {
131297,
},
["Player Farm - Criteria Debug - 08 All Tangled"] = {
131298,
},
["Player Farm - Criteria Debug - 09 All Bursting"] = {
131299,
},
["Player Farm - Criteria Debug - 10 All Growing"] = {
131300,
},
["Player Farm - Criteria Debug - 11 All Ripe"] = {
131301,
},
["Player Farm - Criteria Debug - 12 All Plump"] = {
131302,
},
["Monk Quest Invis (TEST)"] = {
131304,
},
["Player Farm - Criteria Debug - 00 All Tilled Soil"] = {
131305,
},
["Summon Debug Mob"] = {
131306,
},
["充满疑虑"] = {
131308,
131812,
},
["Brew Splash"] = {
131309,
},
["召唤蒙蒙"] = {
131310,
},
["泼洒啤酒"] = {
131316,
},
["利刃灌能"] = {
131320,
},
["召唤老方"] = {
131321,
},
["Vote 3 Complete"] = {
131323,
},
["挖掘尸体"] = {
131325,
285327,
},
["抓住一只兔妖"] = {
131327,
},
["抓住一只平原鹰"] = {
131328,
},
["抓住一只角羊"] = {
131330,
},
["召唤娜娜·泥爪"] = {
131332,
},
["Vote 4 Complete"] = {
131334,
},
["夏克里尔的火焰药水"] = {
131337,
},
["破布残片"] = {
131339,
},
["Priorities - Update Phases/Flag Tracking"] = {
131341,
},
["Priorities - Update Phases/Un-Flag Tracking"] = {
131342,
},
["夏克里尔的治疗药水"] = {
131343,
},
["Meet the Mayor Credit"] = {
131345,
},
["操纵者之手"] = {
131346,
},
["滑翔"] = {
131347,
196353,
197130,
197154,
220444,
230255,
233286,
233287,
257023,
320521,
358731,
358733,
358734,
358735,
358736,
369733,
384739,
387566,
401643,
465733,
471217,
1258009,
1266494,
1267209,
},
["Vote 5 Complete"] = {
131349,
},
["Vote 6 Complete"] = {
131351,
},
["潘达利亚烟火"] = {
131353,
},
["Airship Crash 2"] = {
131354,
},
["Tanglevine Dust"] = {
131355,
},
["召唤林凯"] = {
131357,
},
["Airship Crash 3"] = {
131358,
},
["General Trigger 7 to Gi-Oh"] = {
131362,
},
["Force General Trigger 7 to Gi-Oh"] = {
131363,
},
["召唤旅行向导"] = {
131365,
},
["召唤吉娜"] = {
131373,
},
["召唤娜娜"] = {
131374,
},
["Story Time"] = {
131378,
},
["纳兹戈林煞能效果"] = {
131382,
},
["余震"] = {
131388,
131389,
131393,
157853,
164933,
176237,
176240,
178441,
193167,
193171,
194431,
273221,
362025,
369650,
369651,
373500,
395667,
395668,
395669,
1273067,
1273077,
1273107,
1273108,
1273110,
1275549,
1275550,
1275551,
1276581,
1276583,
1276584,
1276588,
1276811,
1276812,
1276813,
1276817,
1276824,
1276828,
1276829,
1276830,
1276832,
1276833,
1276834,
1276835,
1283255,
1283920,
1310500,
1310501,
1313690,
},
["涌动虫群"] = {
131394,
251730,
},
["召唤季鸥"] = {
131396,
131426,
},
["在艾丽附近召唤季鸥"] = {
131397,
},
["World Generic Dismount/Cancel Shapeshift (Self)"] = {
131403,
},
["Stubborn Weed Dust"] = {
131405,
},
["Toss Barrel"] = {
131406,
},
["Force Cast - Toss Barrel"] = {
131413,
},
["Encroaching Weed Buddy Aura"] = {
131416,
},
["Priorities - Gi-Oh Holding 1 Keg"] = {
131417,
},
["Priorities - Gi-Oh Holding 3 Kegs"] = {
131418,
},
["Priorities - Gi-Oh Holding 5 Kegs"] = {
131419,
},
["Priorities - Quest Credit"] = {
131423,
},
["粉碎挥砍"] = {
131424,
},
["CKS Area Trigger Dummy Timer Aura, Self"] = {
131425,
131778,
},
["沃尔斯萨里克之恨"] = {
131428,
},
["Priorities - Gi-Oh Holding 2 Kegs"] = {
131433,
},
["Priorities - Gi-Oh Holding 4 Kegs"] = {
131434,
},
["Priorities - Gi-Oh Holding 6 Kegs"] = {
131435,
},
["Ship 1 Explosive Check Stacker"] = {
131439,
},
["Ship 2 Explosive Check Stacker"] = {
131443,
},
["邪能风暴"] = {
181862,
181863,
183879,
184006,
184279,
184280,
200949,
211917,
211933,
217421,
217424,
217729,
217730,
385111,
1264106,
},
["Abandon \"Priorities\" Clean Up"] = {
131449,
},
["花蜜取样"] = {
131450,
},
["The Final Blow: General Trigger to Actors"] = {
131454,
},
["The Final Blow: General Trigger Convo Bunny"] = {
131456,
},
["Priorities - Gi-Oh - Idle Chatter"] = {
131457,
},
["召唤泽地百合"] = {
131461,
},
["箭靶"] = {
131462,
},
["Priorities - Completion Trigger"] = {
131463,
},
["幽冥铁盾刺"] = {
131465,
},
["Ping Honeydew Village Actors"] = {
131466,
},
["Ping Taran Zhu Completion Event"] = {
131470,
},
["Capper Boss Jump"] = {
131472,
},
["蛊惑"] = {
190074,
197905,
264840,
},
["Player Farm - Initial Critiera Setup"] = {
131494,
},
["Pink Bow Cosmetic"] = {
131495,
},
["Delora Lionheart Healing Phase Ping Area Trigger"] = {
131501,
},
["Korga Strongmane Healing Phase Ping Area Trigger"] = {
131502,
},
["水语"] = {
131503,
143860,
},
["无畏启动器"] = {
131504,
},
["Turtle Rumble"] = {
131505,
},
["Shavasplosion"] = {
131506,
},
["蜂芒毕露"] = {
131511,
},
["Debug Mine Cart Speed"] = {
131518,
},
["金色梦境状态"] = {
131519,
},
["Ashyo's Vision: Summon Golden Dream Visual Bunny"] = {
131525,
},
["Alliance Insignia Visual"] = {
131527,
},
["Horde Insignia Visual"] = {
131528,
},
["Sha Shooter Spawn [DNT]"] = {
131531,
},
["Window Burst"] = {
131533,
},
["Airship Crash 1b"] = {
131535,
},
["Item - Druid PvP Set Balance 4P Bonus"] = {
131536,
},
["Item - Druid PvP Set Feral 4P Bonus"] = {
131537,
},
["The Golden Dream: Ping Yan 01"] = {
131539,
},
["The Golden Dream: Ping Yan 02"] = {
131540,
},
["The Golden Dream: Ping Yan 03"] = {
131541,
},
["残酷之握"] = {
131542,
131547,
136410,
},
["冰雪宝珠"] = {
131543,
},
["强化雷霆风暴"] = {
131549,
},
["召唤冰雪宝珠"] = {
131550,
131551,
131552,
},
["霜焰武器"] = {
131554,
},
["灵魂行者的神盾"] = {
131557,
131558,
378077,
378078,
},
["寒冰风暴"] = {
391272,
391376,
},
["千刀万剐"] = {
131560,
131568,
131569,
131571,
175151,
183390,
441346,
},
["Mana Tea Dispel"] = {
131561,
},
["Fist of Fury Range Bonus"] = {
131562,
},
["修补匠的工具箱"] = {
131563,
},
["奥能绽放"] = {
131564,
166752,
166753,
166754,
166755,
166756,
166757,
166758,
166759,
166760,
166761,
166802,
},
["Item - Priest PvP Set Discipline/Holy 4P Bonus"] = {
131566,
},
["召唤昆森农场强盗"] = {
131573,
},
["纳兹戈林的斧子"] = {
131579,
},
["Become Tapped by Target (1 dmg) - Current Target"] = {
131586,
},
["深渊灵动"] = {
131587,
},
["Sha Twist[DNT]"] = {
131588,
},
["河心石"] = {
131593,
},
["[DNT] Sha Transform FX Both Weapons (Until Cancelled)"] = {
131598,
},
["煞之狂怒"] = {
131601,
},
["琥珀喷发"] = {
131620,
276930,
},
["Item - Mage PvP Set 2P Bonus"] = {
131618,
},
["Item - Mage PvP Set 4P Bonus"] = {
131619,
},
["Generic Dummy Aura 2"] = {
131621,
134577,
143823,
},
["Summon Doren"] = {
131625,
},
["音波风暴"] = {
131630,
},
["Item - Warlock PvP Set 2P Bonus"] = {
131632,
},
["Item - Paladin PvP Set Retribution 2P Bonus"] = {
131633,
},
["Theramore Scene Prevention Aura"] = {
131636,
},
["夺命黑鸦"] = {
131637,
131894,
131900,
131951,
131952,
213835,
289738,
289739,
459759,
459760,
1232993,
},
["Force General Trigger to Paratroopers"] = {
131645,
},
["Summon Rogers for Rally Speech"] = {
131647,
},
["Doren Phase Shift"] = {
131648,
},
["Nazgrim's Axe - Sheathed"] = {
131651,
},
["碎击拳"] = {
131652,
136146,
136147,
},
["顽劣"] = {
131658,
},
["恶意穿刺"] = {
131661,
131662,
},
["Switch Flags"] = {
131663,
},
["Item - Paladin PvP Set Holy 4P Bonus"] = {
131665,
},
["Item - Warrior PvP Set 4P Bonus"] = {
131668,
133277,
},
["放狗出笼"] = {
131681,
},
["源红石"] = {
131686,
},
["Red"] = {
291520,
},
["荒玉"] = {
131688,
},
["朱砂玛瑙"] = {
131690,
},
["皇紫晶"] = {
131691,
},
["日曜石"] = {
131695,
},
["暗影符文"] = {
163143,
227438,
453744,
},
["召唤被吞没的长矛手"] = {
131709,
},
["Reeltime Strategy: AICast Tug Line 2"] = {
131713,
},
["Reeltime Strategy: AICast Tug Line 3"] = {
131716,
},
["Reeltime Strategy: AICast Tug Line 4"] = {
131719,
},
["Reeltime Strategy: Summon Jiao Tentacle"] = {
131722,
},
["Reeltime Strategy: Summon Master Angler Ju Lien"] = {
131723,
},
["蛙之制裁"] = {
131725,
},
["腐蚀猛击"] = {
135728,
},
["Reeltime Strategy: Ju Lien's Catch"] = {
131728,
},
["Reeltime Strategy: Serpent Rod Missile"] = {
131730,
},
["盲扫连枷"] = {
131733,
131734,
},
["铁木树皮冷却时间缩短"] = {
131739,
},
["Reeltime Strategy: Ride Jiao Tentacle"] = {
131741,
},
["剧毒打击"] = {
166428,
175465,
282069,
328380,
328394,
443397,
1287102,
1287116,
1287118,
1287121,
},
["Reeltime Strategy: Summon Jiao Spawn 02"] = {
131746,
},
["Reeltime Strategy: Summon Jiao Spawn 03"] = {
131747,
},
["Reeltime Strategy: Summon Jiao Spawn 04"] = {
131748,
},
["Ten Foot Pole Vehicle Visual"] = {
131750,
},
["Psycho Mantid: Summon Tik vs Kree'zot Bunny"] = {
131751,
},
["Psycho Mantid: Ping Kree'zot 01"] = {
131752,
},
["Psycho Mantid: Ping Kree'zot 02"] = {
131753,
},
["Psycho Mantid: Ping Tik 01"] = {
131754,
},
["The Right Tool for the Right Job: General Trigger to Actors"] = {
131756,
},
["秘石"] = {
131759,
},
["双龙出海"] = {
131762,
324779,
324781,
},
["猛龙过江"] = {
131763,
},
["Bloody Water Cosmetic"] = {
131770,
},
["一棵香蕉树而已……"] = {
131775,
},
["狂暴的蜥蜴人"] = {
131777,
},
["传送玩家至卡拉克西维斯"] = {
131779,
},
["召唤毁灭者科沃克"] = {
131780,
},
["Abandon Test Drive"] = {
131782,
},
["美酒头盔"] = {
278290,
},
["The Mariner's Revenge: Ping Soggy 01"] = {
131789,
},
["The Mariner's Revenge: Ping Soggy 02"] = {
131793,
},
["The Mariner's Revenge: Ping Soggy 03"] = {
131794,
},
["The Mariner's Revenge: Ping Soggy 04"] = {
131795,
},
["The Mariner's Revenge: Ping Soggy 05"] = {
131796,
},
["水柱喷射瞄准"] = {
131799,
131802,
},
["The Mariner's Revenge: Summon Jiao Actor"] = {
131805,
},
["取消科沃克"] = {
131807,
},
["Harpoon Fever"] = {
131810,
},
["The Mariner's Revenge: Ping Soggy 06 (Completion)"] = {
131811,
},
["风爆弹"] = {
131813,
131814,
131835,
131836,
},
["The Mariner's Revenge: Jiao Lightning"] = {
131815,
},
["The Mariner's Revenge: Summon Lightning Bunny"] = {
131816,
},
["The Mariner's Revenge: Summon Lightning Bunny 2"] = {
131817,
},
["The Mariner's Revenge: Abandon Boat"] = {
131818,
},
["醉猴佳酿"] = {
131819,
148999,
},
["背着酒桶"] = {
131820,
},
["醉猴佳酿酒桶"] = {
131821,
},
["Mazu's Bounty: Summon Ju Lien"] = {
131822,
},
["Mazu's Bounty: Summon Ka'roz"] = {
131823,
},
["Mazu's Bounty: Completion"] = {
131824,
},
["Mazu's Bounty: Summon Ka'roz Amber"] = {
131825,
},
["Ka'roz Visual State"] = {
131826,
},
["Mazu's Bounty: Get off me, insolent crabs!"] = {
131827,
},
["Paragon Chat Reverse Cast"] = {
131839,
},
["Paragon Chat Ping - Kil'ruk and Ka'roz"] = {
131840,
},
["Paragon Chat - Kil'ruk and Ka'roz"] = {
131841,
},
["被矛刺穿"] = {
131843,
},
["被剑刺穿"] = {
131846,
301093,
},
["战争机器"] = {
131847,
262231,
262232,
280125,
},
["划艇尾迹"] = {
131850,
},
["Teng Holding 1 Keg"] = {
131855,
},
["Teng Holding 2 Keg"] = {
131856,
},
["Teng Holding 3 Keg"] = {
131857,
},
["Teng Holding 4 Keg"] = {
131858,
},
["Teng Holding 5 Keg"] = {
131859,
},
["Teng Holding 6 Keg"] = {
131860,
},
["Defense Nuke"] = {
131864,
},
["华丽毛皮"] = {
131865,
},
["召唤利尔的旋翼机"] = {
131866,
},
["Orc Carrying Cannonball"] = {
131870,
},
["Paragon Chat: Kil'ruk 01"] = {
131872,
},
["Paragon Chat: Kil'ruk 02"] = {
131873,
},
["Paragon Chat: Ka'roz 01"] = {
131874,
},
["Paragon Chat: GT to Kaz'tik"] = {
131875,
},
["Paragon Chat: GT to Rik'kal"] = {
131876,
},
["Paragon Chat: GT to Skeer"] = {
131877,
},
["Paragon Chat: GT to Xaril"] = {
131878,
},
["Paragon Chat: GT to Hisek"] = {
131879,
},
["Paragon Chat: GT to Korven"] = {
131880,
},
["Paragon Chat: GT to Iyyokuk"] = {
131881,
},
["越过间隙"] = {
131882,
},
["Paragon Chat Ping - Rik'kal and Skeer"] = {
131884,
},
["Paragon Chat - Rik'kal and Skeer"] = {
131885,
},
["Paragon Chat Ping - Xaril and Hisek"] = {
131886,
},
["Paragon Chat Ping - Kaz'tik and Korven"] = {
131887,
},
["Paragon Chat Ping - Rik'kal and Kaz'tik"] = {
131888,
},
["Paragon Chat Ping - Skeer and Iyyokuk"] = {
131889,
},
["Ping Saurok"] = {
131892,
},
["Paragon Chat - Xaril and Hisek"] = {
131893,
},
["迅猛打击"] = {
131895,
131896,
},
["劣质"] = {
131899,
},
["狂怒附体"] = {
131901,
},
["Paragon Chat - Kaz'tik and Korven"] = {
131902,
},
["Kearnen's Sniper Rifle"] = {
131904,
},
["Paragon Chat - Rik'kal and Kaz'tik"] = {
131906,
},
["发臭"] = {
131909,
328053,
1218064,
},
["倔强"] = {
131911,
},
["劣质且暴躁"] = {
131913,
},
["倔强且发臭"] = {
131914,
},
["暴躁且倔强"] = {
131917,
},
["劣质且发臭"] = {
131918,
},
["劣质、发臭、暴躁且倔强"] = {
131920,
},
["Paragon Chat - Skeer and Iyyokuk"] = {
131921,
},
["斥责"] = {
131924,
},
["[DNT] Shado-pan Jump"] = {
131927,
131937,
131938,
131939,
},
["鬼魅"] = {
131930,
},
["勇气点数+20"] = {
131933,
},
["勇气点数+10"] = {
131935,
},
["勇气点数+5"] = {
131936,
},
["Waterspeaker Staff Visual"] = {
131943,
},
["Alliance Intro Cannonfire"] = {
131945,
},
["Force Cast - Dummy to Rocks"] = {
131953,
},
["The Dissector Wakens: Summon Rik'kal"] = {
131958,
},
["The Dissector Wakens: Boss Whisper 1"] = {
131959,
},
["Trigger Force Cast - Summon Kaz'tik"] = {
131964,
},
["Force Cast - Summon Kaz'tik"] = {
131965,
},
["Kaz'tik Summon Kovok Trigger"] = {
131967,
},
["Force Cast - Summon Kovok - Feed or Be Eaten"] = {
131969,
},
["风之优雅"] = {
131970,
131971,
382821,
414619,
414627,
},
["Teleport Player to Ji"] = {
131974,
},
["Teleport Trigger"] = {
131975,
},
["Ally/Horde Argument Trigger Aura"] = {
131983,
},
["Summon Feast Visual"] = {
131989,
},
["Clear Buffs"] = {
131997,
338327,
},
["恐惧痛击"] = {
132000,
132007,
262274,
262277,
},
["Generic Area Trigger Aura"] = {
132001,
},
["Fiery Explosion w/ Projectile"] = {
132002,
133844,
},
["收定"] = {
132014,
},
["风卷残云"] = {
288329,
401071,
401072,
},
["Become Tapped by Target's Passed GUID (1 dmg) - Current Target"] = {
132033,
},
["General Trigger 3 to Raccoon"] = {
132038,
},
["Force General Trigger 3 to Raccoon"] = {
132039,
},
["Cancel Lordaeron Cutscene"] = {
132043,
},
["成长的科沃克 - 5%"] = {
132049,
},
["成长的科沃克 - 10%"] = {
132050,
},
["成长的科沃克 - 15%"] = {
132051,
},
["成长的科沃克 - 20%"] = {
132052,
},
["成长的科沃克 - 25%"] = {
132053,
},
["成长的科沃克 - 30%"] = {
132054,
},
["Jump to Combat Spot 02"] = {
132055,
},
["Player Farm - Horde Phase Cast"] = {
132056,
},
["Qobi's Axe Aura DNT"] = {
132057,
},
["Player Farm - Horde Phase 0"] = {
132058,
},
["Player Farm - Horde Phase 1"] = {
132059,
},
["Player Farm - Horde Phase 2"] = {
132060,
},
["科沃克跳跃冲锋"] = {
132062,
},
["Player Farm - Horde Phase 3"] = {
132063,
},
["Player Farm - Horde Phase 4"] = {
132064,
},
["Player Farm - Horde Phase 5"] = {
132065,
},
["Player Farm - Horde Phase 6"] = {
132066,
},
["Player Farm - Horde Phase 7"] = {
132067,
},
["Player Farm - Horde Phase 8"] = {
132068,
},
["Player Farm - Horde Phase 9"] = {
132069,
},
["Player Farm - Horde Phase 10"] = {
132070,
},
["Player Farm - Horde Phase 11"] = {
132071,
},
["Player Farm - Horde Phase 12"] = {
132072,
},
["Player Farm - Horde Phase 13"] = {
132073,
},
["Player Farm - Horde Phase 14"] = {
132074,
},
["Player Farm - Horde Phase 15"] = {
132075,
},
["Player Farm - Alliance Phase 0"] = {
132076,
},
["Player Farm - Alliance Phase 1"] = {
132077,
},
["Player Farm - Alliance Phase 2"] = {
132078,
},
["Player Farm - Alliance Phase 3"] = {
132079,
},
["Player Farm - Alliance Phase 4"] = {
132080,
},
["Player Farm - Alliance Phase 5"] = {
132081,
},
["Player Farm - Alliance Phase 6"] = {
132082,
},
["Player Farm - Alliance Phase 7"] = {
132083,
},
["Player Farm - Alliance Phase 8"] = {
132084,
},
["Player Farm - Alliance Phase 9"] = {
132085,
},
["Player Farm - Alliance Phase 10"] = {
132086,
},
["Player Farm - Alliance Phase 11"] = {
132087,
},
["Player Farm - Alliance Phase 12"] = {
132088,
},
["Player Farm - Alliance Phase 13"] = {
132089,
},
["Player Farm - Alliance Phase 14"] = {
132090,
},
["Player Farm - Alliance Phase 15"] = {
132091,
},
["Player Farm - Alliance Phase Cast"] = {
132092,
},
["Silent Assassin - Tracking Aura"] = {
132097,
},
["应急之道"] = {
132098,
},
["Silent Assassin - Forcecast Tracking Aura"] = {
132100,
},
["Silent Assassin Credit"] = {
132101,
},
["铜墙铁壁"] = {
134650,
135339,
179144,
203261,
433412,
435443,
435584,
1250061,
1312578,
},
["Zone Restriction - Redridge"] = {
132108,
},
["Silent Assassin - Tracking Aura - Credit Ready"] = {
132110,
},
["恢复之书"] = {
132111,
},
["[DNT] Clear .EchoLocation on my creator"] = {
132112,
},
["Adjunct Sha Spawn Visual"] = {
132114,
},
["寂静杀手"] = {
132115,
},
["Jump to Combat Spot 01"] = {
132121,
},
["Jump to Combat Spot 03"] = {
132122,
},
["The Rumpus: Count Combatants"] = {
132126,
},
["The Debriefing 01: Credit"] = {
132159,
},
["Generic - Despawn Guardian when Aura Removed from Demon Creator"] = {
132160,
},
["Summon Zin'Jun - Area Aura"] = {
132161,
},
["Abandon - Clean Up All Spawns"] = {
132166,
},
["Airship Crash 1c"] = {
132170,
},
["Feng the Accursed Loot"] = {
132171,
},
["Gara'jal the Spiritbinder Loot"] = {
132172,
},
["Spirit Kings Loot"] = {
132173,
},
["Elegon Loot"] = {
132174,
},
["Will of the Emperor Loot"] = {
132175,
},
["Imperial Vizier Zor'lok Loot"] = {
132176,
},
["Blade Lord Tayak Loot"] = {
132177,
},
["Garalon Loot"] = {
132178,
},
["Wind Lord Mel'jarak Loot"] = {
132179,
},
["Amber-Shaper Un'sok Loot"] = {
132180,
},
["Grand Empress Shek'zeer Loot"] = {
132181,
},
["Protectors of the Endless Loot"] = {
132182,
},
["Tsulong Loot"] = {
132183,
},
["Lei Shi Loot"] = {
132184,
},
["Sha of Fear Loot"] = {
132185,
},
["Protectors of the Endless (Elite) Loot"] = {
132186,
},
["Sha of Anger Loot"] = {
132187,
132336,
},
["Galleon Loot"] = {
132188,
132335,
},
["Feng the Accursed Bonus"] = {
132189,
},
["Gara'jal the Spiritbinder Bonus"] = {
132190,
},
["Spirit Kings Bonus"] = {
132191,
},
["Elegon Bonus"] = {
132192,
},
["Will of the Emperor Bonus"] = {
132193,
},
["Imperial Vizier Zor'lok Bonus"] = {
132194,
},
["Blade Lord Tay'ak Bonus"] = {
132195,
},
["Garalon Bonus"] = {
132196,
},
["Wind Lord Mel'jarak Bonus"] = {
132197,
},
["Amber-Shaper Un'sok Bonus"] = {
132198,
},
["Grand Empress Shek'zeer Bonus"] = {
132199,
},
["Protectors of the Endless Bonus"] = {
132200,
},
["Tsulong Bonus"] = {
132201,
},
["Lei Shi Bonus"] = {
132202,
},
["Sha of Fear Bonus"] = {
132203,
},
["Protectors of the Endless (Elite) Bonus"] = {
132204,
},
["Sha of Anger Bonus"] = {
132205,
},
["Galleon Bonus"] = {
132206,
},
["Airship Crash 1e (aura)"] = {
132207,
},
["Visual Effect: Tree of Life"] = {
132213,
},
["Lorewalker Cho riding Cloud Despawn Ping"] = {
132216,
},
["Ping Zouchin Village Actors"] = {
132217,
},
["FX_Uni_Zeppelin_Propeller_Blades_Loop"] = {
132221,
},
["动荡能量"] = {
132226,
263902,
334688,
334695,
369631,
369632,
1215325,
1245292,
},
["FX_AllianceGunship_Idle_Main_Loop"] = {
132223,
},
["FX_Hordegunship_Idle_Loop"] = {
132224,
},
["闷死"] = {
132230,
},
["凯帕圣树·扎尔声波塔"] = {
132231,
},
["以太焦镜光束"] = {
132234,
},
["制造黏稠的叶绿素"] = {
132251,
},
["链接焦镜"] = {
132257,
132258,
},
["Cancel Scene"] = {
132261,
191991,
},
["Paragon 09-  Force Cast Summon"] = {
132262,
},
["传送联盟"] = {
132290,
},
["反射：暗影灼烧"] = {
132296,
},
["反射：闪电鞭笞"] = {
132297,
},
["反射：奥术震击"] = {
132298,
},
["Dummy Nothing"] = {
132395,
132396,
132398,
},
["Old Age and Treachery: Ping Soggy 01"] = {
132309,
},
["Old Age and Treachery: Ping Soggy 02"] = {
132310,
},
["Old Age and Treachery: Ping Soggy 03"] = {
132311,
},
["Old Age and Treachery: Ping Soggy 04"] = {
132312,
},
["Old Age and Treachery: Ping Soggy 05"] = {
132313,
},
["Old Age and Treachery: Ping Soggy 06"] = {
132314,
},
["Old Age and Treachery: Ping Soggy 07"] = {
132315,
},
["Old Age and Treachery: Ping Soggy 08"] = {
132316,
},
["Old Age And Treachery: Completion Event"] = {
132317,
},
["Old Age and Treachery: Ping Soggy 09"] = {
132318,
},
["Old Age and Treachery: Ping Soggy 10"] = {
132320,
},
["Old Age and Treachery: Soggy Reading"] = {
132325,
},
["Cheer Up Yi-Mo Abandon"] = {
132326,
},
["Cancel Ashyo Invis Aura + Trigger Summon"] = {
132330,
},
["Shadow Hopper"] = {
132332,
},
["Cancel Ashyo Invis Aura + Trigger Summon (Vision)"] = {
132333,
},
["Sha Can Awe - Abandon Clean Up"] = {
132337,
},
["Player Farm - Alluring Crop Reset"] = {
132340,
},
["Player Farm - Alluring Crop Reset Script Cast"] = {
132341,
},
["Player Farm - Wiggling Crop Reset"] = {
132343,
},
["Player Farm - Wiggling Crop Reset Script Cast"] = {
132344,
},
["智力提高500点"] = {
132346,
},
["力量提高500点"] = {
132348,
},
["敏捷提高500点"] = {
132349,
},
["FX_JF_SquadronBunny_Flavor"] = {
132350,
},
["Create Scrutiny Replacement"] = {
132351,
},
["Player Farm - Occupied Soil Reset"] = {
132352,
},
["Player Farm - Occupied Soil Reset Script Cast"] = {
132353,
},
["GO_TU_River_Blood_Loop"] = {
132373,
},
["GO_PA_TurtleShrine_01_Spell2_FireLoop"] = {
132376,
},
["GO_PA_TurtleShrine_01_Spell6_EarthLoop"] = {
132377,
},
["GO_PA_TurtleShrine_01_Spell8_AirLoop"] = {
132378,
},
["Cosmetic - Emote Death (Only Seen By Target)"] = {
132381,
},
["Gates of Grim Batol Quest Flagging, Alliance"] = {
132385,
},
["Clear Visit with Lorewalker Cho Quest [INTERNAL ONLY]"] = {
132386,
},
["Cleansing Breath [Do Not Translate]"] = {
132387,
},
["Dream Brew Scene"] = {
132401,
},
["打破"] = {
132414,
132415,
132416,
132417,
132418,
132419,
132420,
132421,
220045,
220046,
220047,
284290,
311972,
312001,
312003,
317649,
366402,
417201,
433144,
1266675,
1266676,
},
["Force Player to Enter Dream Cutscene [INTERNAL ONLY]"] = {
132426,
},
["What's Mined Is Yours: Summon Foreman Mann Actor"] = {
132427,
},
["Kill Credit to Demon Creator"] = {
132447,
132448,
132449,
132450,
155480,
},
["Reverse Cast Ride Seat 3 (DEMON CREATOR)[INTERNAL ONLY]"] = {
132470,
},
["回传橄榄球"] = {
132483,
},
["Summon Transition Cho - Clean Up"] = {
132562,
},
["回传足球"] = {
132564,
},
["玄牛下凡"] = {
196729,
},
["蚕茧"] = {
132579,
},
["召唤彩虹目标"] = {
132601,
},
["The Dissector Wakens: Rik'kal Guardian Aura"] = {
132611,
},
["Paragon 04 -  Force Cast Summon"] = {
132617,
},
["传送门效果：锦绣谷"] = {
132623,
132625,
},
["传送进入"] = {
132629,
193869,
300738,
346256,
360358,
385074,
1230316,
1278086,
},
["Swarmling Anim Override"] = {
132631,
},
["传送离开"] = {
132632,
198022,
245039,
247349,
248640,
257338,
300621,
389272,
1232027,
1248115,
},
["在竞技场中（战斗）"] = {
132633,
},
["排队等待决斗"] = {
132639,
},
["Announcer Control Aura"] = {
132640,
134727,
},
["Reset Forest Hozen to Hated"] = {
132645,
},
["Player Farm - 3am Update"] = {
132654,
},
["岛际护盾"] = {
132675,
},
["撞击旋翼机"] = {
132678,
},
["护盾光柱"] = {
132685,
132692,
241023,
265153,
},
["未达成成就"] = {
132688,
139052,
},
["烂水果"] = {
132689,
},
["运送箱子"] = {
132693,
145619,
163078,
163941,
163958,
169187,
178039,
178182,
184665,
185340,
193394,
229996,
237691,
244105,
249661,
261745,
262247,
262249,
263903,
263908,
264938,
268463,
268843,
268850,
268945,
287319,
299076,
306707,
308208,
312431,
317395,
319519,
319990,
333495,
453999,
460124,
472744,
1227920,
1237805,
1247899,
1257167,
1303820,
},
["油团"] = {
132701,
269401,
},
["油面打滑"] = {
132702,
},
["召唤凝聚雾气"] = {
132703,
},
["敖骨打之怒"] = {
132710,
},
["HaT Bot Combo Point Generator"] = {
132713,
},
["HaT Bot Trigger Buff Spell"] = {
132716,
},
["生长中"] = {
132726,
153937,
295437,
295645,
307265,
341755,
352546,
},
["Reverse Cast Growing Aura"] = {
132727,
},
["召唤油团"] = {
132733,
},
["洒油"] = {
132734,
331422,
},
["修复"] = {
132741,
155179,
290637,
407304,
445540,
446784,
473148,
},
["治疗宝珠"] = {
132742,
139249,
354341,
354343,
354344,
1241959,
1241969,
},
["远古仪式"] = {
132753,
},
["暗月小陆行鸟"] = {
132783,
132784,
},
["锻造铁砧"] = {
132772,
132774,
},
["尖锐利刃"] = {
132775,
272913,
272916,
383341,
},
["召唤荡绳"] = {
132776,
132822,
132823,
132949,
132968,
132969,
141133,
142852,
142853,
142854,
142886,
142887,
142888,
},
["跳上甲板"] = {
132786,
157137,
157198,
},
["召唤爬网者"] = {
132787,
},
["特殊混剂"] = {
132790,
},
["财宝猎人"] = {
132791,
},
["火炮装填"] = {
132811,
132814,
141812,
142450,
142451,
142452,
142464,
},
["召唤迅猛狼"] = {
132813,
},
["运送补给品"] = {
132816,
387871,
},
["打断乘客1"] = {
132819,
},
["荡绳飞跃"] = {
132824,
},
["荡绳跳跃"] = {
132825,
},
["召唤划艇"] = {
132828,
217902,
284776,
},
["地精空降舱"] = {
132933,
},
["地精空降舱着陆"] = {
132934,
},
["Three Quarter Circle Area Trigger"] = {
132937,
},
["疾风骤雨"] = {
132941,
132942,
141438,
156437,
},
["Goblin Drill Boss Aura"] = {
132945,
},
["唇枪舌剑"] = {
132948,
},
["矿镐的颤动"] = {
132954,
},
["空的"] = {
294152,
325967,
},
["精准下降"] = {
132978,
132979,
},
["轰！"] = {
284182,
342729,
342764,
366684,
391261,
431263,
448608,
},
["召唤毒气炸弹"] = {
132992,
},
["统御岗哨火炮"] = {
132994,
},
["部署部队"] = {
132997,
},
["黏性炸弹"] = {
191241,
391650,
391671,
404439,
404442,
1262384,
},
["地精空降"] = {
133000,
},
["召唤治疗结界"] = {
133006,
133007,
134595,
134662,
},
["炸药包"] = {
133013,
283884,
287530,
},
["制造不稳定的地雷"] = {
133015,
},
["不稳定的地雷"] = {
133016,
133019,
},
["受不稳定的地雷保护"] = {
133018,
},
["低障碍物"] = {
133020,
},
["Launch Quest: Ancient's Fall (H)"] = {
133025,
},
["Launch Quest: End of an Elder (H)"] = {
133026,
},
["Launch Quest: Colossal Victory (H)"] = {
133027,
},
["Launch Quest: Ancient's Fall (A)"] = {
133028,
},
["Launch Quest: End of an Elder (A)"] = {
133029,
},
["Launch Quest: Colossal Victory (A)"] = {
133030,
},
["Player Farm - Summon Unstable Portal Shard"] = {
133039,
},
["Portal Shard Visual"] = {
133041,
},
["稳定的传送门碎片"] = {
133043,
},
["Player Farm - Unstable Portal Shard Reset"] = {
133044,
},
["蜥蜴人幼嗣"] = {
133046,
133394,
},
["召唤静止陷阱"] = {
133047,
},
["静止陷阱"] = {
133051,
},
["巨型甲壳"] = {
133058,
133060,
},
["爆发连射"] = {
1268661,
},
["拯救部落补给"] = {
133061,
},
["破甲裂壳"] = {
133064,
1318607,
1318613,
1318618,
},
["Engineer/Sapper Kit"] = {
133067,
},
["三发连射"] = {
133083,
},
["双发连射"] = {
133084,
},
["涂装歼灭者"] = {
133086,
},
["滩头歼灭者“测试版”"] = {
133090,
},
["Player Farm - Summon Portal Shard"] = {
133094,
},
["五发连射"] = {
133095,
},
["收割传送门碎片"] = {
133106,
},
["创造石块"] = {
133107,
},
["抛射石块引发爆炸"] = {
133108,
},
["自动火炮"] = {
133111,
133113,
133114,
133116,
133117,
133148,
133149,
133153,
},
["激水喷涌"] = {
221706,
},
["生命连接装置"] = {
133124,
133125,
},
["Send Explosion Trigger to Nearby Rocks"] = {
133127,
133894,
},
["Distract-o-matic 9000 - Bone Visual"] = {
133128,
},
["幻术师"] = {
133129,
},
["召唤卡桑利老年虎"] = {
133132,
},
["Player Farm - Summon Stable Portal Shard"] = {
133134,
},
["弹雨如注"] = {
133135,
435465,
435468,
435469,
435557,
},
["待机模式"] = {
133136,
},
["Player Farm - Reverse Cast Summon Rift Stalker"] = {
133138,
},
["Player Farm - Summon Rift Stalker"] = {
133140,
},
["治疗装置自毁"] = {
133141,
},
["召唤远古血冠鹤"] = {
133143,
},
["自动干扰器9000型"] = {
133144,
},
["Distract-O-Matic 9000 Clean Up"] = {
133145,
},
["法力全满"] = {
133146,
},
["再生力场"] = {
133147,
},
["召唤巨型钳爪蟹"] = {
133152,
},
["击败侏儒"] = {
133155,
},
["紧急传送"] = {
133161,
133162,
133264,
304941,
},
["渗透进统御岗哨"] = {
133163,
},
["挖掘至统御岗哨"] = {
133164,
},
["激活设备"] = {
133166,
391240,
},
["终极掘地者Mk V型"] = {
133170,
},
["奋勇疾行"] = {
133171,
},
["Wounded Alliance Healing Tracker Proc"] = {
133175,
},
["Trap Crab Event (H)"] = {
133177,
},
["Trap Crab Event (A)"] = {
133180,
},
["召唤自动攻城器4000型"] = {
133185,
},
["自动攻城器4000型"] = {
133186,
},
["守护之眼"] = {
133192,
369745,
370622,
},
["守护之眼变形"] = {
133193,
},
["旋光冲击"] = {
133195,
133198,
211776,
211778,
253640,
},
["召唤史诗逆天鲨"] = {
133200,
},
["Cancel Shroud of Eyes Visual"] = {
133201,
},
["纯正摇滚"] = {
133202,
133203,
133204,
133205,
},
["邪恶凝视"] = {
133206,
133207,
133208,
133210,
},
["地精火箭弹幕"] = {
133212,
133225,
133226,
133228,
133229,
},
["能量光束"] = {
133214,
179508,
1213871,
1216342,
1259985,
1259986,
1259987,
1300375,
},
["Spawn Boss Emote"] = {
133217,
},
["Shroud Down Boss Emote"] = {
133218,
},
["地精布雷"] = {
133219,
133220,
133221,
133235,
},
["镭射毁灭者"] = {
133222,
133232,
133233,
133250,
234780,
1259725,
1259780,
},
["地精装置"] = {
133227,
},
["Player Farm - Unstable Portal Shard Complete"] = {
133239,
},
["Player Farm - Unstable Portal Shard Complete Script Cast"] = {
133241,
},
["Player Farm - Unstable Portal Shard Reset Script Cast"] = {
133242,
},
["Player Farm - Unstable Demon Ping"] = {
133243,
},
["上传攻城数据"] = {
133244,
},
["设置攻城"] = {
133245,
133257,
133337,
},
["召来"] = {
133246,
133258,
238012,
238422,
238526,
},
["奥格瑞玛传送门碎片"] = {
133247,
},
["无懈可击"] = {
133249,
135360,
298013,
336150,
368860,
406304,
1285847,
},
["Stand Variation 1 Loop"] = {
133252,
},
["碰撞"] = {
133254,
133255,
234501,
1228292,
1247198,
},
["回避"] = {
133256,
},
["致命蓝光"] = {
133262,
},
["暴风城传送门碎片"] = {
133266,
},
["迫击炮小队开火"] = {
133267,
133358,
133857,
},
["召唤史诗逆天鲨全息影像"] = {
133269,
},
["召唤冲锋目标"] = {
133270,
},
["雷霆崖传送门碎片"] = {
133271,
},
["幽暗城传送门碎片"] = {
133272,
},
["银月城传送门碎片"] = {
133273,
},
["铁炉堡传送门碎片"] = {
133274,
},
["达纳苏斯传送门碎片"] = {
133275,
},
["埃索达传送门碎片"] = {
133276,
},
["Configure Siege - Clean Up"] = {
133280,
},
["Burrow Prep"] = {
133281,
},
["梅卡托克广播"] = {
133283,
},
["Burrow Complete"] = {
133284,
},
["Ping Jinyu"] = {
133285,
},
["堕落荣耀之火"] = {
133292,
},
["堕落荣耀之息"] = {
133290,
133310,
133334,
},
["无常烈焰"] = {
133294,
133430,
133531,
134740,
},
["Clear Smoke From Queue"] = {
133295,
},
["狂暴的里东"] = {
133296,
},
["聊天泡泡"] = {
133297,
140812,
206770,
211565,
383101,
384528,
394090,
394125,
394142,
},
["Configure Siege"] = {
133301,
},
["缩小射线失灵"] = {
133306,
},
["士兵甲胄"] = {
133307,
},
["Jinyu Construction Progress"] = {
133311,
},
["瞄准光束"] = {
133316,
},
["Periodic Construction Check"] = {
133317,
133850,
134087,
134568,
135262,
},
["Construction Bar Movement"] = {
133318,
133852,
134088,
134569,
135270,
},
["击退效果"] = {
133331,
},
["Summon Ba-bomb"] = {
133340,
133367,
},
["暗影毁灭"] = {
277275,
317545,
},
["惊天动地"] = {
133342,
},
["邪恶震击"] = {
133345,
},
["陶俑守望者死亡"] = {
133353,
},
["堆叠式雄鹿"] = {
133370,
136136,
},
["Cancel Tenwu Fight Aura"] = {
133374,
},
["Cancel Nurong Fight Aura"] = {
133375,
},
["Cancel Lao-Chin Fight Aura"] = {
133376,
},
["势不可挡"] = {
133379,
155320,
155321,
155823,
173538,
174461,
174462,
174465,
174466,
197432,
200853,
221655,
221656,
237139,
282914,
314826,
329605,
329607,
335522,
342359,
351086,
351108,
352471,
371791,
371890,
387279,
422594,
1225802,
},
["Training Bell Pole Exit Exclusion Aura"] = {
133381,
},
["供应充足"] = {
133383,
134474,
134802,
134888,
},
["Peasant w/ Wood Flee"] = {
133389,
},
["Fleeing Peasant Wood Summon"] = {
133390,
},
["Woodpile Transform"] = {
133391,
},
["Well Supplied Bunny Report"] = {
133392,
134108,
134625,
},
["召唤能量水晶"] = {
133398,
133399,
133639,
133648,
},
["能量冲击"] = {
226931,
293062,
1224809,
},
["Clear Player Auras"] = {
133401,
},
["摧毁部落补给"] = {
133402,
},
["烧毁补给"] = {
133403,
263846,
},
["部落补给"] = {
133404,
},
["机械火花"] = {
133405,
},
["召唤幽灵仙鹤"] = {
133409,
},
["幽灵仙鹤"] = {
133410,
},
["召唤幽灵巨蟹"] = {
133411,
},
["幽灵巨蟹"] = {
133412,
},
["召唤幽灵猛虎"] = {
133413,
},
["幽灵猛虎"] = {
133414,
},
["不稳定的传送门"] = {
133415,
133417,
133514,
133515,
133516,
133517,
207139,
226797,
255802,
255804,
},
["刷新可购奖励"] = {
133416,
},
["步兵科克格逃亡"] = {
133419,
},
["传送至雄狮港"] = {
133420,
},
["传送至地精营地"] = {
133421,
},
["传送至天火号"] = {
133422,
},
["传送至统御岗哨"] = {
133423,
},
["焦油喷射"] = {
133424,
},
["守护之光"] = {
133426,
},
["被发现了"] = {
133427,
331134,
},
["Enchant Test Finding Instant Procs"] = {
133429,
},
["Well Fed Bunny Report - JINYU"] = {
133431,
},
["歼灭者射击"] = {
133432,
},
["Backpack Visual"] = {
133445,
141258,
189107,
219748,
243686,
344606,
},
["Cave Discovery Trigger"] = {
133453,
},
["Water Walking Area Trigger"] = {
133454,
},
["部落主宰"] = {
133455,
},
["联盟主宰"] = {
133456,
},
["艾泽拉斯的英雄"] = {
133460,
},
["英勇激励"] = {
133461,
133928,
134116,
134454,
134885,
135077,
135414,
135435,
192943,
224693,
},
["Crate Smash"] = {
133462,
},
["召唤幽魂"] = {
133465,
177813,
229050,
},
["Aura Prevention"] = {
133466,
},
["贸易大王的全息放映机"] = {
133469,
},
["魔古符文充能"] = {
133471,
},
["烈焰之矛机枪"] = {
133473,
},
["烈焰之矛冲击"] = {
133474,
},
["改写程序的挖掘机器人"] = {
134130,
134135,
134140,
},
["生成被腐蚀的幼嗣"] = {
133478,
133490,
133621,
},
["变形伞兵首领"] = {
133487,
},
["大餐"] = {
133493,
},
["重新装填"] = {
133496,
141391,
149313,
158343,
160680,
185039,
259604,
287766,
386921,
387420,
397419,
461796,
464587,
},
["Jinyu Trap Attack - Boss Emote"] = {
133497,
},
["黑暗守护"] = {
133499,
133500,
263654,
270421,
},
["变形伞兵"] = {
133503,
},
["爆破双足飞龙火绒"] = {
133504,
},
["填充邪能槽"] = {
133509,
},
["取消邪能屏障"] = {
133510,
},
["Docks Sentry Point Tracker Aura"] = {
133512,
},
["Test Area Trigger"] = {
133518,
},
["雇佣兵"] = {
133519,
133520,
133521,
133522,
133523,
133524,
133525,
133718,
133719,
133720,
133721,
133722,
133723,
133724,
},
["Inspired Bunny Report"] = {
133526,
133930,
134117,
135420,
},
["Barracks Floor 2 Sentry Point Tracker Aura"] = {
133528,
},
["Precious Resource: Oil Leak"] = {
133529,
},
["Precious Resource Trigger"] = {
133534,
},
["放置真视之眼"] = {
133536,
133543,
133544,
},
["Force Cast Attacker Summon"] = {
133537,
},
["迅刃之黠"] = {
133541,
},
["元素之誓"] = {
133545,
},
["无畏界限号 - 燃烧"] = {
133546,
},
["挑战号 - 燃烧"] = {
133547,
},
["Remove Mod Aura Vision"] = {
133549,
135487,
136974,
},
["Radius Marker"] = {
133550,
},
["破坏弹药库"] = {
133552,
},
["Boat Targeting Dummy"] = {
133553,
},
["Periodic Boat Targetting Dummy Trigger"] = {
133554,
},
["引爆舰船"] = {
133555,
},
["传送至双月殿"] = {
133560,
},
["煞能爆发瞄准"] = {
133561,
133562,
},
["传送至七星殿"] = {
133563,
},
["点燃火炬"] = {
280588,
280590,
280591,
},
["传送至奥格瑞玛"] = {
133565,
135383,
148032,
148034,
},
["传送至暴风城"] = {
133568,
135384,
},
["Torch Visual"] = {
133569,
},
["海滩爆炸"] = {
133571,
},
["Fill Anger: Forcecast"] = {
133578,
},
["战船尾迹"] = {
133583,
},
["邪能虹吸"] = {
133588,
212673,
217104,
219151,
220144,
240952,
1289901,
},
["Cast Water Walking on Self"] = {
133589,
},
["统御岗哨大餐"] = {
133591,
},
["Gathering Iron"] = {
133599,
},
["险恶之刺"] = {
133600,
133831,
},
["Durumu Debuff 2B"] = {
133602,
},
["六连发"] = {
133604,
},
["Gathering Iron - Force Cast"] = {
133605,
},
["Cosmetic - Large Puff Of Smoke"] = {
133616,
},
["Trigger Nearby Eggs"] = {
133622,
},
["防空狙击"] = {
133623,
},
["狙击警告"] = {
133624,
},
["如果想飞，小心狙击"] = {
133625,
},
["Runnin' On Empty Trigger Gossip"] = {
133626,
},
["支配光环"] = {
174126,
243957,
},
["Trigger JINYU Trap: Master"] = {
133637,
},
["锦鱼人陷阱"] = {
133640,
133641,
133642,
133643,
133644,
133645,
},
["飞弹追踪者"] = {
133646,
},
["毁灭降临！"] = {
133649,
133650,
},
["Crate Visual"] = {
133652,
},
["Trigger Driver to Throw Bomb"] = {
133657,
},
["Summon Bubble-Trap Vehicle"] = {
133659,
},
["Blood Pool Transform"] = {
133660,
},
["蚕虫踪迹"] = {
133673,
133674,
},
["空中扫射"] = {
133676,
133703,
},
["自毁！"] = {
133679,
},
["Trap Prevention Aura"] = {
133680,
},
["雇佣守卫"] = {
133690,
133691,
133692,
133693,
133745,
133746,
133747,
133748,
134400,
134401,
134402,
134403,
203894,
},
["Summon Ambusher - Precious Resource"] = {
133699,
},
["Summon Ambusher - Runnin' On Empty"] = {
133701,
},
["召唤魔古符文"] = {
133706,
},
["Vol'jin Boat Trigger"] = {
133709,
133761,
},
["高射炮冲击"] = {
133710,
},
["高射炮"] = {
133711,
148524,
},
["点燃信号火焰"] = {
133712,
},
["击败伏击者"] = {
133715,
},
["雄狮港大餐"] = {
133727,
},
["强光"] = {
133737,
133740,
134124,
136121,
139129,
260475,
},
["调查"] = {
133749,
133750,
138055,
138074,
154390,
220521,
242005,
242370,
242852,
243391,
254961,
254964,
254965,
254969,
261760,
272150,
272251,
272253,
272254,
305145,
324122,
324123,
324515,
324604,
324762,
330057,
330059,
330774,
331913,
339962,
339985,
344039,
344050,
360275,
367384,
371888,
372637,
373505,
373506,
373507,
373508,
389418,
407514,
410145,
414269,
414276,
425209,
434291,
440479,
443244,
465561,
471327,
472790,
1213851,
1226498,
1226691,
1229291,
1229748,
1235090,
1235093,
1235095,
1240410,
1245378,
1264570,
1264617,
1268821,
1269199,
1280536,
1286960,
1293906,
1298252,
},
["冷酷凝视"] = {
133765,
},
["动脉出血"] = {
133768,
440995,
},
["Marker Dummy Aura"] = {
133773,
},
["衰变光束"] = {
133775,
133776,
133778,
134169,
136316,
136317,
136318,
1215517,
},
["Summon Visages"] = {
133797,
},
["Ping Gnomes"] = {
133799,
},
["重金属摇滚"] = {
133800,
},
["裂地猛击"] = {
133803,
137074,
162675,
228164,
235927,
235956,
238627,
261677,
263114,
270411,
270414,
319292,
354904,
396695,
396696,
396697,
443499,
456254,
468626,
},
["死亡新星"] = {
318900,
},
["焚毁旗帜"] = {
133805,
247156,
255736,
},
["水银泻地"] = {
133810,
136897,
160286,
},
["感应爆炸"] = {
133811,
},
["召唤伞兵"] = {
133812,
136188,
},
["召唤毒蛇陷阱"] = {
133814,
},
["召唤古布助手"] = {
133815,
133862,
},
["急速水银"] = {
133816,
197479,
197481,
},
["投掷木材"] = {
133818,
258362,
},
["Stack 'Em High! - Quest Credit"] = {
133821,
},
["Stack 'Em High - Goob Carrying Lumber - 1"] = {
133824,
},
["锥形"] = {
133827,
133828,
133829,
1213927,
},
["Visage Tracker"] = {
133835,
},
["[DND] Wolf Elite Visual"] = {
133836,
},
["Stack 'Em High - Goob Carrying Lumber - 2"] = {
133842,
},
["Stack 'Em High - Goob Carrying Lumber - 3"] = {
133846,
},
["Stack 'Em High - Goob Carrying Lumber - 4"] = {
133848,
},
["GNOME Construction Progress"] = {
133849,
},
["Stack 'Em High - Goob Carrying Lumber - 5"] = {
133851,
},
["Stack 'Em High - Goob Carrying Lumber - 6"] = {
133853,
},
["Stack 'Em High - Goob Carrying Lumber - 7"] = {
133854,
},
["Stack 'Em High - Goob Carrying Lumber - 8"] = {
133855,
},
["Stack 'Em High - Goob Carrying Lumber - 9"] = {
133856,
},
["Harden Skin Check"] = {
133861,
},
["Abandon \"Stack 'Em High\" Clean Up"] = {
133863,
},
["\"Stack 'Em High\" - Completion Trigger"] = {
133864,
},
["Harden Skin Cancel"] = {
133865,
},
["Well Fed Bunny Report - GNOME"] = {
133866,
},
["Stack 'Em High - Completion Trigger"] = {
133867,
},
["Force Cast - Stack 'Em High - Completion Trigger"] = {
133868,
},
["Stack 'Em High - Completion Trigger to Trixel"] = {
133871,
},
["Force Cast - Stack 'Em High - Completion Trigger to Quickchop"] = {
133872,
},
["Lumber Collection Tracking Complete"] = {
133873,
},
["Well Lubricated Bunny Report"] = {
133877,
},
["收集蛇油"] = {
133878,
},
["肮脏老鼠衣服"] = {
133881,
},
["侏儒机械炸弹"] = {
133882,
133885,
133886,
133934,
133935,
},
["燃烧的舰船"] = {
133884,
222247,
},
["防护力场"] = {
303048,
331315,
331322,
331344,
},
["怒火疾驰"] = {
133893,
},
["Work Dust"] = {
133906,
},
["Gadget Transform"] = {
133907,
},
["毒气炸弹启动器"] = {
133914,
},
["召唤联盟空投补给"] = {
133921,
},
["狂轰滥炸！"] = {
277459,
},
["Gnome Trap Attack - Boss Emote"] = {
133924,
},
["携带木材的地精"] = {
133927,
},
["部署炸弹机器人"] = {
133932,
},
["“全新改良版”红外感温眼镜"] = {
133938,
},
["Remove Goggles Aura"] = {
133940,
},
["Trigger GNOME Trap: Master"] = {
133947,
},
["侏儒陷阱"] = {
133948,
133949,
133950,
133951,
133952,
133953,
},
["失心果"] = {
133956,
},
["兽人爆炸"] = {
133959,
},
["短路！"] = {
133961,
},
["Force Cast - Explode the Machine"] = {
133962,
},
["交换武器"] = {
133966,
},
["Inherit Vehicle's Threat List"] = {
133967,
},
["轰炸机"] = {
133968,
277255,
},
["龟缩"] = {
133971,
140054,
},
["Goremaw Spawned - Boss Emote"] = {
133972,
},
["Morian Spawned - Boss Emote"] = {
133973,
},
["旋转龟壳"] = {
133974,
134011,
140443,
},
["碎玉斩"] = {
133976,
},
["Soldier Area Trigger"] = {
133978,
},
["雷管"] = {
133979,
},
["雷管爆炸"] = {
133980,
},
["净化之触"] = {
133985,
},
["炸药爆炸"] = {
133986,
257863,
279186,
311818,
},
["Undo Sha Transform FX Right Arm"] = {
133987,
},
["威胁所有玩家"] = {
133988,
391639,
},
["Undo Sha Transform FX Left Arm"] = {
133995,
},
["你看上去不太好……"] = {
133996,
},
["点燃货车"] = {
133999,
},
["Varian Interact Spell"] = {
134009,
},
["召唤黑暗子嗣"] = {
134014,
},
["Jinyu Trap COMPLETION SPELL"] = {
134015,
},
["Gnome Trap COMPLETION SPELL"] = {
134016,
},
["Pandaren Trap COMPLETION SPELL"] = {
134017,
},
["Night Elf Trap COMPLETION SPELL"] = {
134018,
},
["Dwarf Trap COMPLETION SPELL"] = {
134019,
},
["Human Trap COMPLETION SPELL"] = {
134020,
},
["空中轰炸"] = {
134021,
338695,
338696,
},
["Mortar Controller Aura"] = {
134022,
},
["召唤蝙蝠"] = {
134027,
136685,
136686,
252163,
330857,
},
["踢龟壳"] = {
134031,
134073,
},
["The Might of the Warchief: Gro'tash Kill Credit"] = {
134041,
},
["The Might of the Warchief: Trigger Garrosh - Gro'tash Found"] = {
134042,
},
["The Might of the Warchief: Trigger Garrosh - Grizzle Found"] = {
134043,
},
["烈酒狂暴"] = {
134045,
},
["召唤助力旋风"] = {
134047,
},
["乘风破浪"] = {
386382,
},
["The Might of the Warchief: Grizzle Kill Credit"] = {
134049,
},
["烈酒疾驰"] = {
134050,
},
["Forcecast Ride the Tempest"] = {
134051,
},
["烈酒防御"] = {
134052,
},
["达纳苏斯入侵者"] = {
134053,
},
["The Horde is Family - Abandon"] = {
134054,
134669,
},
["夺日者的传送门 - 护符"] = {
134055,
},
["飓风之唤"] = {
134060,
},
["Ping Dwarves"] = {
134063,
},
["The Might of the Warchief: Summon Garrosh Guardian"] = {
134064,
},
["Hydra Boss Status Checker"] = {
134065,
},
["The Might of the Warchief: Trigger Gro'tash Salute"] = {
134067,
},
["The Might of the Warchief: Trigger Grizzle 01"] = {
134068,
},
["The Might of the Warchief: Trigger Grizzle 02"] = {
134069,
},
["Head Dead"] = {
134072,
134095,
},
["Stealing the Bells Phase"] = {
134074,
},
["快速传送"] = {
134075,
},
["Darnassus Invasion: Credit"] = {
134076,
},
["针灸"] = {
134077,
},
["The Might of the Warchief: Summon Garrosh Guardian Nearby"] = {
134078,
},
["Horde Safety Bubble Phase"] = {
134079,
},
["See Acupuncture"] = {
134081,
},
["Domination Point: Horde Landing Cinematic [UNUSED]"] = {
134082,
},
["Domination Point: Teleport and Phase Update"] = {
134083,
},
["魂之羁绊"] = {
134084,
263141,
},
["Cosmetic - Crystalsong Sparkles (1.25)"] = {
134085,
},
["Dwarf Construction Progress"] = {
134086,
},
["Meet the Scout: Garrosh Lands"] = {
134089,
136170,
},
["龟壳震荡"] = {
134091,
134092,
136431,
},
["补给食物"] = {
134093,
},
["解决问题"] = {
134096,
},
["Well Fed Bunny Report - DWARF"] = {
134097,
},
["摧毁肥厚腰肉"] = {
134098,
},
["摧毁作战给养"] = {
134100,
},
["补给木材"] = {
134103,
},
["摧毁脆弱的根茎"] = {
134105,
},
["侦测到脉冲"] = {
134109,
},
["搜索入侵者"] = {
134110,
},
["Bubble Trap Death Aura"] = {
134114,
},
["Dwarf Trap Attack - Boss Emote"] = {
134115,
},
["Shield Channel Point State"] = {
134121,
},
["雄狮港委任状"] = {
134125,
},
["统御岗哨委任状"] = {
134126,
},
["部落战士"] = {
134127,
},
["联盟战士"] = {
134128,
},
["土拨鼠笼子"] = {
134132,
134137,
},
["欺诈之碑"] = {
134133,
134138,
},
["灵视祭坛"] = {
134134,
134139,
},
["飞艇传送"] = {
134152,
},
["补给弹药"] = {
134153,
267561,
},
["跃跃欲试"] = {
134160,
134479,
},
["摧毁哑火炮弹"] = {
134161,
},
["Loaded for Bear Bunny Report"] = {
134162,
},
["船只传送"] = {
134163,
361030,
387780,
},
["集簇射击"] = {
134164,
154556,
155264,
162711,
246140,
246148,
246151,
248730,
268081,
268082,
},
["Volley Effect"] = {
134170,
},
["召唤主火焰之头"] = {
134176,
},
["召唤主冰霜之头"] = {
134177,
},
["召唤主毒素之头"] = {
134178,
},
["召唤主奥术之头"] = {
134179,
},
["瞧！金铁酒！"] = {
134180,
},
["Create Sunreaver Mana Mine Area Trigger"] = {
134182,
},
["Sunreaver Mana Mine Poke Trigger"] = {
134183,
},
["飞猴在天"] = {
134187,
},
["Head Location Reserved"] = {
134189,
},
["Trigger DWARF Trap: Master"] = {
134190,
},
["矮人陷阱"] = {
134191,
134192,
134193,
134194,
134195,
134196,
},
["Head Move"] = {
134197,
},
["Ping Cannon 01"] = {
134198,
},
["Ping Cannon 02"] = {
134199,
},
["Ping Cannon 03"] = {
134200,
},
["Ping Cannon 00"] = {
134201,
},
["获得灰舌信任"] = {
134206,
},
["灵魂裂隙"] = {
188288,
239001,
239004,
336807,
344856,
344864,
},
["遗骨之穴的回忆"] = {
134210,
},
["Spawn the Reliquary"] = {
134211,
},
["Deaggro > 60yds"] = {
134218,
153565,
326652,
326653,
},
["Head Front"] = {
134221,
},
["Summon Anduin 1"] = {
134222,
},
["Hopping Gost Summon Visuals"] = {
134226,
},
["Summon Hopping Ghost"] = {
134227,
},
["Kill Credit: Anduin Escort"] = {
134228,
},
["Despawn Spirit Summon Bunnies"] = {
134231,
},
["Blue Beam Precast"] = {
134236,
},
["Death Beam Visual"] = {
134238,
136217,
},
["孟都之怒"] = {
134240,
},
["庚离之疯"] = {
134241,
},
["勇士的妒忌"] = {
134242,
},
["疯狂传送"] = {
134243,
},
["雷霆扫击"] = {
134249,
},
["跳跃至目标"] = {
134253,
140575,
},
["召唤金铁酒仙"] = {
134254,
},
["黏呼呼的"] = {
134255,
1315378,
153413,
228650,
336415,
411117,
445811,
},
["Summon Feed Pool"] = {
134259,
139020,
139285,
139286,
140578,
},
["如沐春风"] = {
134261,
134262,
},
["友谊之酒"] = {
134263,
},
["Test Current Location"] = {
134264,
},
["猢狲荡绳"] = {
134275,
},
["Kill Credit: The Monkey King"] = {
134276,
},
["Destroy All Punder"] = {
134278,
},
["鉴定"] = {
134280,
418456,
},
["芬芳的香水"] = {
134281,
},
["廉价古龙水"] = {
134282,
},
["昂贵红宝石"] = {
134283,
},
["闪耀蓝宝石"] = {
134284,
},
["玉猫"] = {
134285,
},
["红宝石项链"] = {
134286,
},
["法术石项链"] = {
134287,
},
["钻石戒指"] = {
134288,
137372,
},
["红宝石戒指"] = {
134289,
},
["金戒指"] = {
134290,
},
["一小堆金币"] = {
134291,
},
["一大堆金币"] = {
134292,
},
["黄金高脚杯"] = {
134293,
},
["高等精灵塑像"] = {
134294,
},
["黄金药水"] = {
134295,
},
["金盘"] = {
134296,
},
["线团"] = {
134297,
},
["家传珠宝"] = {
134298,
},
["果盘"] = {
134299,
},
["装饰画"] = {
134300,
},
["绳缚"] = {
134301,
},
["远古兽人盾牌"] = {
134302,
},
["符文剑"] = {
134303,
337680,
338469,
},
["霜冻射线"] = {
134315,
134318,
134319,
134984,
},
["Ping My Summoner"] = {
134317,
},
["吞食"] = {
134321,
161715,
},
["劫掠！"] = {
134323,
},
["被孵化"] = {
134335,
134347,
},
["Drop Feathers"] = {
134338,
140016,
},
["灵巧之翼"] = {
134339,
140014,
},
["被打断"] = {
134340,
236707,
},
["冰封地面"] = {
139875,
139877,
336973,
385169,
388175,
394783,
395317,
},
["阿卡玛的信任"] = {
134342,
},
["酸水"] = {
134344,
},
["Spawn - Ride Demon Creator Vehicle"] = {
134348,
},
["岩崩"] = {
442092,
442102,
442103,
442116,
442166,
1219236,
},
["爪掠"] = {
134366,
163716,
203800,
251176,
259374,
264681,
270331,
271145,
311109,
317077,
330815,
331045,
331072,
340016,
384366,
1232354,
1264398,
},
["孵蛋"] = {
134367,
},
["下冲气流"] = {
134370,
199345,
199348,
199351,
214342,
},
["Dwarf Trap Complete - Boss Emote"] = {
134371,
},
["至尊"] = {
134374,
},
["鸣叫"] = {
134375,
138923,
138926,
275569,
311130,
311131,
311132,
1257858,
},
["飞羽满天"] = {
134380,
134381,
138052,
138620,
138638,
138639,
138650,
140801,
140934,
311110,
311112,
311117,
330699,
330702,
},
["石油大亨"] = {
134382,
},
["魔古的命令"] = {
134383,
134934,
},
["斯尼克爆弹"] = {
134384,
},
["Snickleblaster - Summon"] = {
134386,
},
["Horde Exit Plane Teleport"] = {
134388,
},
["燃烬"] = {
134390,
139834,
},
["软泥痕迹"] = {
134397,
142466,
196238,
363080,
363084,
364004,
399692,
412424,
441855,
441856,
446252,
1246981,
},
["Cinder Trigger"] = {
134406,
134629,
},
["Ray of Frost Trigger"] = {
134407,
134630,
},
["Acid Rain Trigger"] = {
134408,
134631,
},
["Nether Bomb Trigger"] = {
134409,
134632,
},
["Permanent Feign Death (Death Var 1 Anim Kit + Stun)"] = {
134413,
},
["吞食天地"] = {
134414,
},
["释放美猴王"] = {
134417,
134418,
},
["绿色猎人标记"] = {
134419,
},
["挑战青玉战神"] = {
134420,
},
["Summon Genn Greymane"] = {
134435,
},
["Summon Farseer Nobundo"] = {
134436,
},
["Summon Tyrande Whisperwind"] = {
134437,
},
["Summon Jaina Proudmoore"] = {
134438,
},
["Force Cast Summon Farseer Nobundo"] = {
134441,
},
["Force Cast Summon Genn Greymane"] = {
134442,
},
["Force Cast Summon Jaina Proudmoore"] = {
134443,
},
["Force Cast Summon Tyrande Whisperwind"] = {
134444,
},
["Force Cast Summon Sha"] = {
134445,
},
["孵化幼雏"] = {
134446,
},
["转换末日"] = {
134452,
},
["Summon King Varian"] = {
134468,
},
["Force Cast Summon King Varian"] = {
134469,
},
["荧光素酶"] = {
134470,
},
["Ping Pandaren"] = {
134471,
},
["Abandon Heart Of The Alliance"] = {
134480,
},
["Corpse Spider Spawn"] = {
134481,
},
["Corpse Spider Web Spawn"] = {
134483,
},
["Complete Heart Of The Alliance"] = {
134493,
},
["Head Recently Cast"] = {
134500,
},
["Head Trigger Cast"] = {
134507,
},
["完美水栖战斗石"] = {
134508,
},
["Sha Stasis"] = {
134511,
},
["完美野兽战斗石"] = {
134512,
},
["Sha Spawner"] = {
134513,
},
["完美小动物战斗石"] = {
134514,
},
["完美龙类战斗石"] = {
134515,
},
["完美元素战斗石"] = {
134516,
},
["完美飞行战斗石"] = {
134517,
},
["完美人型战斗石"] = {
134518,
},
["完美魔法战斗石"] = {
134519,
},
["完美机械战斗石"] = {
134520,
},
["完美亡灵战斗石"] = {
134521,
},
["玉树临风"] = {
134522,
222256,
},
["Ambient Corpse Spider Spawn"] = {
134523,
},
["Ambient Corpse Anchor Spawn"] = {
134529,
218079,
},
["Web Thread"] = {
134531,
192703,
218072,
218203,
},
["纯粹情感"] = {
134533,
},
["狂暴之魂"] = {
134534,
},
["滑腻"] = {
134536,
142753,
},
["Bomb Marker"] = {
134541,
},
["地狱咆哮的战吼"] = {
134542,
},
["Ruins Portal Click"] = {
134550,
},
["Spawn Conversation Stalker"] = {
134553,
134575,
135777,
},
["Party Trigger"] = {
134557,
},
["布林顿音乐"] = {
134558,
134559,
},
["Summon Lor'themar Speech"] = {
134560,
},
["Cancel Lor'themar Speech"] = {
134561,
},
["Sparkrocket Portal Click"] = {
134562,
},
["密闭射线"] = {
134564,
},
["拳手钱袋"] = {
134565,
},
["鼓起的拳手钱袋"] = {
134566,
},
["Pandaren Construction Progress"] = {
134567,
},
["神殿之巅的回忆"] = {
134574,
},
["Icewall Spawn Spell"] = {
134576,
137361,
},
["Lion's Landing Defense Skybox"] = {
134578,
},
["Distance Tracker"] = {
134579,
},
["5.1 Intro Quest - Horde"] = {
134582,
},
["5.1 Intro Quest - Alliance"] = {
134583,
},
["情绪屏障"] = {
134584,
},
["贝西的手套"] = {
134585,
},
["End Ice Wall"] = {
134586,
},
["潜水兵装备"] = {
134590,
},
["Summon Conversation Stalker"] = {
134606,
135907,
146318,
147225,
148024,
149898,
151368,
151960,
151961,
154880,
155765,
163818,
165054,
165063,
169046,
},
["Abandon \"The Path Less Traveled\" Clean Up"] = {
134607,
},
["进入黑暗神殿"] = {
134608,
},
["脱缰烈焰"] = {
134621,
137991,
139111,
139112,
139140,
190785,
190786,
},
["Fran/Riddoh Slain"] = {
134612,
},
["寒意"] = {
134614,
},
["温暖"] = {
134615,
149880,
},
["达拉然的命运"] = {
134617,
},
["The Fate of Dalaran - Credit"] = {
134618,
},
["Vehicle Setup"] = {
134620,
},
["Well Fed Bunny Report - PANDAREN"] = {
134622,
},
["坏运气"] = {
134624,
},
["Portal Effect: Lion's Landing"] = {
134627,
},
["战斗宠物经验 +10%"] = {
134635,
},
["Summon Arcane Anomaly"] = {
134638,
},
["解醉酒"] = {
134642,
134701,
},
["摧毁错位的酒桶"] = {
134643,
},
["完美战斗石"] = {
134645,
},
["炽燃余烬"] = {
134756,
134758,
136330,
162476,
162477,
},
["Anomaly Visual"] = {
134649,
},
["Lion's Landing: Teleport and Phase Update"] = {
134652,
},
["Lion's Landing: Cinematic Aura"] = {
134653,
},
["Detected (Sound)"] = {
134654,
},
["摧毁卡桑利生铁"] = {
134655,
},
["Hair of the Dog Bunny Report"] = {
134657,
},
["发现敌人"] = {
134659,
},
["放下燃烧剂"] = {
134661,
},
["收集燃烧剂"] = {
134663,
},
["痛咬"] = {
134668,
},
["Cauldron Deposit Check"] = {
134670,
134922,
},
["建造岗哨"] = {
134671,
},
["Summon Sha - Random - Master"] = {
134672,
},
["Summon Large Sha"] = {
134675,
},
["摧毁燃烧剂"] = {
134676,
},
["Summon Sentry"] = {
134677,
292402,
339631,
339641,
},
["Summon Small Sha"] = {
134679,
},
["补给金属"] = {
134680,
},
["沉淀丛林啤酒花"] = {
134681,
},
["摧毁丛林啤酒花"] = {
134682,
},
["Summon Soulbreaker"] = {
134683,
},
["Forcecast Summon Soulbreaker"] = {
134685,
},
["沉淀灵吻之水"] = {
134686,
},
["摧毁灵吻之水"] = {
134687,
},
["毁灭之击"] = {
134688,
},
["Ray of Frost Area Trigger"] = {
134692,
},
["唤醒熊猫人"] = {
134695,
134696,
},
["挤奶"] = {
134697,
},
["制作新鲜的牦牛奶"] = {
134698,
},
["Brewing Visual"] = {
134703,
},
["Pandaren Trap ASLEEP - Boss Emote"] = {
134704,
},
["Update Phase Shift"] = {
134715,
1216840,
},
["财力支持：英雄"] = {
134719,
},
["财力支持：怪物"] = {
134720,
},
["唯利是图"] = {
134723,
},
["投资家的报酬"] = {
134724,
134725,
},
["Chained"] = {
134728,
},
["战斗疲劳"] = {
134732,
206868,
207650,
},
["库卡隆装束"] = {
134733,
134736,
141892,
141893,
},
["PvP Rules Enabled (HARDCODED)"] = {
134735,
},
["Pick Charge Target Summon Dest"] = {
134737,
},
["地灵花种"] = {
134743,
134745,
},
["Earthliving Flourish"] = {
134748,
},
["Zandalari Spell Focus Cosmetic"] = {
134749,
},
["Near Cone Slice"] = {
134751,
196308,
},
["Near Mid Cone Slice"] = {
134752,
196309,
},
["Mid Cone Slice"] = {
134753,
196310,
},
["Far Mid Cone Slice"] = {
134754,
196311,
},
["炙眼灼光"] = {
203064,
203065,
203066,
203067,
203068,
203069,
203070,
203071,
203072,
203073,
203074,
203075,
203076,
203077,
203079,
229954,
247332,
247358,
247360,
253703,
},
["眼魔哨兵图样"] = {
134757,
196303,
},
["Proc Test"] = {
134760,
381462,
},
["Begin Day E Questing"] = {
134764,
},
["Soulbreaker Clean-Up"] = {
134765,
},
["Weapons Available"] = {
134766,
},
["致死投掷"] = {
134771,
},
["Begin Day E Questing pt. 2"] = {
134773,
},
["毁灭劲刺"] = {
134777,
},
["Begin Day E Questing pt. 3"] = {
134783,
},
["伊祖的黑鸦"] = {
134784,
134785,
},
["痛失伙伴"] = {
134789,
},
["冲冠一怒"] = {
134790,
},
["Orestes Guardian Aura"] = {
134792,
},
["Aenea Guardian Aura"] = {
134793,
},
["迷惘尖啸"] = {
134795,
},
["瓦里安·乌瑞恩国王的集结呐喊"] = {
134796,
},
["瓦里安·乌瑞恩国王的旗帜"] = {
134797,
},
["A King Among Men: Summon Varian Guardian"] = {
134798,
135933,
},
["A King Among Men: Summon Varian Guardian Nearby"] = {
134799,
},
["电能导管"] = {
134800,
134803,
},
["Begin Day E Questing pt. 4"] = {
134801,
},
["杀戮意志"] = {
134805,
},
["Tower Test"] = {
134807,
},
["Radius Marker (and Bomb)"] = {
134809,
},
["Far Cone Slice"] = {
134814,
196312,
},
["A King Among Men: Trigger Varian - Troteman Found"] = {
134817,
136025,
},
["A King Among Men: Trigger Varian - Hilda Found"] = {
134818,
},
["电能释放"] = {
134820,
134824,
134825,
134827,
137166,
137172,
},
["AK Test"] = {
134830,
},
["铁甲钢拳"] = {
134833,
134859,
},
["Iron Fisted Bunny Report"] = {
134834,
},
["Swarm Mentality Hidden Periodic Trigger Buff"] = {
134835,
},
["Swarm Mentality Creature Counter Hidden Spell"] = {
134836,
},
["A King Among Men: Troteman Kill Credit"] = {
134837,
},
["A King Among Men: Trigger Troteman 01"] = {
134838,
},
["A King Among Men: Trigger Troteman 02"] = {
134839,
},
["A King Among Men: Hilda Kill Credit"] = {
134840,
},
["Sha Channeling"] = {
134841,
},
["A King Among Men: Trigger Hilda 01"] = {
134842,
},
["A King Among Men: Trigger Hilda 02"] = {
134844,
},
["A King Among Men: Trigger Hilda 03"] = {
134845,
},
["A King Among Men: Trigger Hilda 04"] = {
134846,
},
["派对动物"] = {
134847,
},
["奇怪的能量"] = {
134850,
146427,
165313,
},
["筋斗云坐骑"] = {
134854,
},
["Wake Pandaren Effect"] = {
134855,
},
["赞达拉战吼"] = {
134856,
},
["Kill Credit: Rommath"] = {
134861,
},
["Kill Credit: Aethas"] = {
134862,
},
["闹肚子"] = {
134864,
134872,
},
["Memory Wine Scene"] = {
134866,
},
["情绪失控"] = {
134867,
},
["Memory Wine Scene: Dummy Aura"] = {
134869,
},
["Pacivity"] = {
134875,
},
["开始监视"] = {
134877,
},
["Surveillance"] = {
134879,
},
["Reverse Sha Channeling"] = {
134880,
135844,
},
["Boss Emote - Use Disguise"] = {
134881,
},
["爆烈酒"] = {
134884,
},
["龙口火炮开火"] = {
134890,
},
["Trigger PANDAREN Trap: Master"] = {
134899,
},
["熊猫人陷阱"] = {
134901,
134902,
134903,
134904,
134905,
134906,
},
["离开马戏团！"] = {
134908,
},
["Guard Area Trigger"] = {
134909,
},
["疯狂的肉弹！"] = {
134911,
},
["Summon Belly Mage"] = {
134914,
},
["酒泉"] = {
134918,
},
["摧毁蛇油"] = {
134924,
},
["铁穹的长矛"] = {
134927,
},
["暗月陆行鸟"] = {
134931,
},
["Don't Trigger Again"] = {
134939,
},
["Mr. Bigglesworth Frost Aura"] = {
134940,
},
["Ping Garrosh"] = {
134942,
168783,
},
["尖啸之风"] = {
143929,
143937,
288099,
289861,
289866,
341355,
341459,
341509,
},
["煞能之握"] = {
134948,
},
["Shan Kien vs. Player Reverse Sha Channeling"] = {
134949,
},
["Summon Garrosh Hellscream"] = {
134951,
},
["补给重金属"] = {
134952,
},
["重金属"] = {
134955,
135078,
},
["Heavy Metal Bunny Report"] = {
134957,
},
["Ping Garrosh - Reaction"] = {
134960,
},
["Garrosh Smells You Area Trigger"] = {
134961,
},
["加尔鲁什跳跃"] = {
134968,
},
["奥术援助"] = {
134969,
},
["Cosmetic - Heroic Leap Effect"] = {
134971,
},
["自信满满"] = {
134976,
135080,
},
["Voice of the Gods Scene: Init"] = {
134978,
},
["Voice of the Gods Scene: Dummy Aura"] = {
134979,
},
["Voice of the Gods Scene"] = {
134980,
},
["Meet the Scout: Varian Lands"] = {
134985,
},
["A King Among Men: Trigger Lynna Salute"] = {
134988,
},
["Meet the Scout: Summon Hilda Actor"] = {
134996,
},
["闻味识间谍"] = {
134997,
},
["四分之三的馅饼"] = {
134999,
},
["Ray of Frost Cleanup"] = {
135010,
},
["Ping Nero"] = {
135012,
},
["击败青玉战神"] = {
135013,
},
["加尔鲁什猛踢"] = {
135020,
},
["Agent Townsley Credit"] = {
135021,
},
["Summon Lor'themar"] = {
135024,
135204,
},
["Clear Shan Kien Aura"] = {
135028,
},
["Summon Dog"] = {
135037,
},
["佩戴一支玫瑰"] = {
135038,
},
["俊美的花朵"] = {
135040,
},
["佩戴一副眼镜"] = {
135041,
},
["戴一顶怪帽子"] = {
135042,
},
["Summon Party Machine"] = {
135043,
},
["Ping \"To Catch A Spy\" Actors - 1"] = {
135044,
},
["Ping \"To Catch A Spy\" Actors - 2"] = {
135045,
},
["Ping \"To Catch A Spy\" Actors - 3"] = {
135046,
},
["Ping \"To Catch A Spy\" Actors - 4"] = {
135047,
},
["Ping \"To Catch A Spy\" Actors - 5"] = {
135048,
},
["Ping \"To Catch A Spy\" Actors - 6"] = {
135049,
},
["会见美猴王"] = {
135050,
},
["囚犯锁链"] = {
135051,
},
["王座"] = {
135054,
},
["钟杵杵柄"] = {
135055,
},
["时空跳跃"] = {
135056,
},
["组装钟杵"] = {
135057,
},
["踢！"] = {
135062,
},
["Take Drink - Mogu Melon twist"] = {
135063,
},
["Take Drink - Rusty Dagger"] = {
135064,
},
["Take Drink - Pink Marmot"] = {
135065,
},
["Create Drink - Pink Marmot"] = {
135066,
},
["Create Drink - Rusty Dagger"] = {
135067,
},
["Create Drink - Mogu Melon Twist"] = {
135068,
},
["Find Connelly - Kill Credit"] = {
135069,
},
["Summon Connelly"] = {
135070,
},
["Alliance Exit Plane Teleport"] = {
135071,
},
["贵宾休息室邀请函"] = {
135072,
},
["祥和钟杵"] = {
135087,
},
["The Harmonic Mallet - Clean-up"] = {
135089,
},
["雷霆打击"] = {
135091,
135098,
199042,
199045,
213913,
215553,
217383,
217384,
255817,
257516,
284149,
374185,
374214,
374215,
374216,
374219,
374220,
376668,
376669,
377078,
377080,
397923,
430038,
437717,
437719,
437743,
455094,
1235657,
1242210,
1242356,
1242419,
},
["古代熊猫人的祝福"] = {
135094,
},
["Darnassus Dome Edge FX"] = {
135099,
},
["吸血弱者"] = {
135101,
135102,
135103,
},
["缴械自己"] = {
135104,
140569,
},
["烈焰炸弹"] = {
217113,
},
["拿起长矛"] = {
135111,
},
["Summon Sha from Energized Iron pt. 1"] = {
135113,
},
["Summon Sha from Rock pt. 2"] = {
135117,
},
["Summon Ore from Energized Iron pt. 3"] = {
135122,
},
["Summon Ore from Energized Iron pt. 2"] = {
135123,
},
["Ruby Shards Visual"] = {
135125,
},
["Summon Rommath"] = {
135127,
135128,
135130,
135131,
135192,
135195,
135202,
},
["法师之手"] = {
135129,
135173,
135174,
135177,
},
["自甘堕落"] = {
135137,
},
["崩解闪电"] = {
135143,
135151,
436707,
},
["攻击盲区"] = {
137230,
},
["作弊"] = {
135152,
468801,
},
["炮弹旋风"] = {
135154,
135160,
},
["骑乘史加西迪"] = {
135155,
},
["隐形力场"] = {
135157,
},
["Anim Replacement - Swim to Fall"] = {
135159,
},
["Divine Bell Completion Phase"] = {
135165,
135167,
135231,
135232,
},
["拉响警报"] = {
135166,
179822,
195349,
210261,
262483,
441287,
441288,
444298,
1248717,
},
["The Divine Bell - Alliance Scene"] = {
135169,
},
["Jaina's Teleport"] = {
135170,
},
["投掷书籍"] = {
135171,
},
["Jaina's Teleport Aura"] = {
135172,
},
["投掷刀剑"] = {
135178,
},
["银光闪电"] = {
135193,
},
["传送至下水道"] = {
135194,
},
["Summon Aethas"] = {
135196,
135203,
135278,
},
["龙鹰"] = {
135197,
1266372,
},
["Summon Halduron"] = {
135205,
136045,
},
["Ping Night Elves"] = {
135210,
},
["Aryna Teleport"] = {
135211,
135221,
},
["Summon Orestes Area Aura"] = {
135215,
},
["Summon Aenea Area Aura"] = {
135216,
},
["掠夺者炸弹"] = {
135222,
},
["Summon Shale Shards"] = {
135226,
},
["不良反应"] = {
135227,
},
["Summon Controller Delay"] = {
135247,
},
["酋长盎迦盎迦"] = {
135248,
},
["聚气凝神"] = {
135250,
},
["Night Elf Construction Progress"] = {
135260,
},
["发动齐射"] = {
135269,
161447,
},
["齐射"] = {
135272,
135274,
150904,
161448,
161449,
165520,
165521,
257257,
360646,
360648,
384791,
388909,
400456,
},
["Summon Jaina"] = {
135277,
135295,
135893,
},
["Summon Elemental"] = {
135279,
158365,
222149,
},
["Summon Sunreaver A"] = {
135280,
},
["Summon Sunreaver B"] = {
135281,
},
["Summon Sunreaver C"] = {
135282,
},
["Summon Sunreaver D"] = {
135283,
},
["Summon Sunreaver E"] = {
135284,
},
["尖牙与利爪"] = {
135286,
135288,
135601,
150479,
162245,
162246,
391602,
},
["Dynamite Visual"] = {
135290,
},
["Well Fed Bunny Report - NIGHT ELF"] = {
135291,
},
["Explosives Plunger"] = {
135292,
},
["Summon Varian"] = {
135297,
},
["Summon Anduin"] = {
135298,
238700,
},
["焦油陷阱"] = {
187698,
187699,
187700,
256678,
256679,
256682,
454591,
454592,
454593,
},
["疏散夺日者平民"] = {
135301,
},
["恐吓夺日者平民"] = {
135303,
},
["骚扰夺日者平民"] = {
135304,
},
["搜索阵亡士兵"] = {
135305,
},
["Grafted In Bunny Report"] = {
135308,
},
["Burning Stalker"] = {
135311,
},
["骑乘飞龙"] = {
135316,
274103,
},
["注满水桶"] = {
135317,
},
["Fill Bucket Effect"] = {
135319,
},
["水到渠成"] = {
135320,
135437,
},
["Water Bucket Bunny Report"] = {
135321,
},
["Dirt Mound Deposit Check"] = {
135322,
},
["掌掴夺日者平民"] = {
135324,
},
["土地肥沃"] = {
135325,
135439,
},
["Fertile Ground Bunny Report - NIGHT ELF"] = {
135326,
},
["HMC Dummy Effect Current Target 5"] = {
135332,
},
["HMC Dummy Effect Current Target 6"] = {
135333,
},
["HMC Dummy Effect Current Target 7"] = {
135334,
},
["HMC Dummy Effect Current Target 8"] = {
135335,
},
["Summon Tak-Tak's Kite B"] = {
135336,
},
["疯狂噬咬"] = {
135342,
204726,
359668,
1285499,
1286034,
},
["血腥之刃"] = {
135343,
},
["千刀万剐！"] = {
135344,
},
["内出血"] = {
135345,
270343,
381627,
381628,
},
["同心协力"] = {
135351,
366919,
366920,
366921,
},
["方阵编队"] = {
135356,
},
["Phalanx Formation - Phalanx Wall Area Trigger"] = {
135363,
},
["Summon Tak-Tak's Kite C"] = {
135364,
},
["Summon Tak-Tak's Kite D"] = {
135365,
},
["Summon Tak-Tak's Kite E"] = {
135366,
},
["Summon Tak-Tak's Kite F"] = {
135367,
},
["Summon Tak-Tak's Kite H"] = {
135368,
},
["Summon Tak-Tak's Kite I"] = {
135369,
},
["Summon Tak-Tak's Kite L"] = {
135370,
},
["恼怒的输家"] = {
135372,
135379,
},
["回旋矿锄"] = {
135374,
135375,
135402,
},
["扔瓶子"] = {
280585,
280586,
},
["Summon Fennie's Kite C"] = {
135380,
},
["起哄"] = {
135387,
135408,
},
["Summon Fennie's Kite E"] = {
135390,
},
["Summon Fennie's Kite F"] = {
135391,
},
["Summon Fennie's Kite G"] = {
135392,
},
["Summon Fennie's Kite H"] = {
135393,
},
["Summon Fennie's Kite J"] = {
135394,
},
["Summon Fennie's Kite L"] = {
135395,
},
["嗜血攻击"] = {
135396,
},
["Hozen Brawler Ping"] = {
135398,
},
["Hozen Braler - Engaged"] = {
135399,
},
["超级土拨鼠"] = {
135401,
},
["Ping Loose Soil"] = {
135409,
},
["Night Elf Trap Attack - Boss Emote"] = {
135411,
},
["Arcane Submission Bunny State"] = {
135412,
},
["奥能屈从"] = {
135413,
135482,
135485,
},
["链枪"] = {
135417,
135465,
135466,
135467,
135468,
135470,
},
["Lorewalker Stage Effect - Light Beam: Feralas Green"] = {
135419,
},
["野蛮冲锋"] = {
135421,
135427,
198493,
198497,
198803,
221140,
221141,
221143,
273429,
453950,
453951,
453954,
453955,
453958,
1214751,
1214752,
},
["Ping the Jade Warlord"] = {
135423,
},
["营救龙鹰"] = {
135424,
},
["致残射击"] = {
135426,
185605,
215755,
215756,
},
["Hozen-Fu Effect"] = {
135430,
},
["猢狲招式"] = {
135432,
},
["荣誉守卫"] = {
135433,
},
["当头一脚"] = {
135434,
135865,
},
["呛死他们！"] = {
135443,
},
["呛死他们"] = {
135444,
},
["扔烂苹果"] = {
454496,
454709,
454710,
},
["你好臭！"] = {
135451,
},
["放弃美猴王"] = {
135452,
},
["为主坦克充能"] = {
135454,
},
["Ringing"] = {
135456,
135822,
260289,
},
["Update Phases"] = {
135460,
143944,
155164,
190978,
284644,
291217,
295441,
295442,
296611,
301081,
305888,
305889,
306183,
308985,
308987,
370256,
},
["Radius Marker (with arrow)"] = {
135464,
135913,
},
["Trigger NIGHT ELF Trap: Master"] = {
135471,
},
["暗夜精灵陷阱"] = {
135474,
135475,
135476,
135477,
135478,
135479,
},
["Necessary Breaks Trigger"] = {
135480,
},
["Summon Anduin 2"] = {
135481,
},
["Necessary Breaks: Oil Leak"] = {
135483,
},
["Kill Me Awesome"] = {
135488,
},
["Entangliing Root Visual"] = {
135489,
},
["发射天剑"] = {
135491,
},
["天剑冲击"] = {
135492,
},
["Twinbraid Kill Credit"] = {
135493,
},
["口臭"] = {
135499,
200781,
200786,
},
["Periodic Abort Trigger"] = {
135501,
136793,
180212,
},
["Trigger Connelly Farewell"] = {
135505,
},
["Trigger Connelly Greeting"] = {
135506,
},
["上古根须"] = {
135508,
},
["Exploding Crates - Flying"] = {
135512,
},
["油喷"] = {
135514,
271735,
},
["火力压制！"] = {
135522,
},
["战斗渴望"] = {
135524,
1244547,
1244550,
1244553,
},
["采石者弹射座椅着陆"] = {
135530,
},
["Hot Oil Cauldron Ride Vehicle Aura"] = {
135539,
},
["Ishi Transformation"] = {
135541,
135543,
},
["破盾"] = {
135542,
1294563,
},
["力场屏障"] = {
135545,
210716,
227173,
1213815,
},
["制导飞弹"] = {
135546,
135547,
},
["天剑猛袭"] = {
135552,
135554,
135555,
135577,
135578,
135579,
},
["消防水带"] = {
135553,
},
["Reforged Marker"] = {
135556,
},
["天剑投掷"] = {
135559,
135582,
136062,
},
["天剑"] = {
135563,
135564,
135580,
135581,
},
["猎手的优雅"] = {
135568,
},
["灵敏之手"] = {
135569,
},
["旋转狂风"] = {
136592,
136596,
137656,
137711,
},
["Summon Wild Treants"] = {
135571,
},
["便携式虫洞"] = {
135572,
},
["空中协助"] = {
135585,
135588,
135589,
135591,
},
["Transform - Cosmetic Visual"] = {
135586,
},
["弹片"] = {
135593,
248238,
342690,
407313,
472712,
472727,
472728,
472751,
},
["闪电炸弹"] = {
257663,
257664,
257666,
257667,
265488,
265489,
272301,
273978,
},
["Stage 2 - Boss Emote"] = {
135598,
},
["永恒之秘"] = {
135607,
},
["皮埃尔"] = {
135615,
},
["火炮射击"] = {
143796,
143802,
151045,
153124,
154178,
164207,
171044,
171418,
178615,
180844,
249596,
255435,
255438,
261591,
261592,
262365,
265561,
267789,
268388,
271743,
271744,
276255,
277239,
279718,
282364,
283219,
283272,
283276,
283280,
285915,
285916,
285917,
285918,
285919,
285928,
286508,
286521,
286531,
403005,
457570,
458846,
},
["动力冲锋"] = {
135617,
},
["胜利之击"] = {
135619,
},
["Periodic Garrosh Yell"] = {
135627,
},
["Sha Ripple"] = {
135628,
135629,
135630,
},
["杠杆式火枪"] = {
135631,
135632,
},
["Ishi Transforms"] = {
135638,
},
["永恒复仇"] = {
135643,
},
["5.1 Finale Scene - Horde"] = {
135648,
},
["狙击枪弹"] = {
135651,
},
["狙击标记"] = {
135652,
},
["放置火箭"] = {
135654,
},
["放置火枪"] = {
135656,
},
["召唤掠夺者炸弹"] = {
135657,
},
["召唤火枪"] = {
135658,
},
["召唤火箭"] = {
135659,
},
["Time Expired Keep Working - Boss Emote"] = {
135660,
},
["Manual Labor Boss Emote"] = {
135661,
},
["Progress Rate Boss Emote"] = {
135662,
},
["A King Among Men: Varian Guardian Controller"] = {
135668,
},
["Thrall Guardian Aura"] = {
135669,
},
["牦牛猛击"] = {
135675,
},
["Quest - Generic Quest Ping Self"] = {
135677,
},
["牦牛冲撞"] = {
135679,
135686,
},
["静电冲击"] = {
135680,
135695,
151681,
151683,
161204,
161205,
204656,
204657,
255830,
255831,
300492,
},
["散射闪电链"] = {
135681,
135990,
135992,
135993,
135994,
},
["弹跳闪电"] = {
135683,
136361,
136372,
136373,
136391,
136395,
136397,
138706,
},
["Summon Sunny"] = {
135687,
},
["雅各布森中尉的优雅长棍"] = {
135688,
},
["优雅长棍"] = {
135690,
},
["Plus Five Boss Emote"] = {
135697,
},
["怒火迸发"] = {
135698,
},
["Portal Effect: Domination Point"] = {
135702,
},
["Prevention Aura - Laborer's Tool"] = {
135706,
},
["Summon Fetching Stick"] = {
135709,
},
["Ride Vehicle - Lt Ethan Jacobson"] = {
135718,
},
["Ride Vehicle - Sunny"] = {
135720,
},
["Prevention Aura - Battle Rations"] = {
135722,
},
["A King Among Men: Complete"] = {
135723,
},
["Prevention Aura - Brittle Roots"] = {
135725,
},
["Cosmetic - Lightning State"] = {
135727,
},
["Prevention Aura - Jungle Hops"] = {
135730,
},
["Forcecast Summon Conversation Stalker"] = {
135735,
},
["Prevention Aura - Krasari Iron"] = {
135737,
},
["煞能烈焰"] = {
135738,
135750,
135766,
135767,
},
["剑圣的冲锋"] = {
135739,
135749,
},
["Prevention Aura - Liquid Fire"] = {
135741,
},
["撕裂风暴"] = {
135742,
135743,
},
["Prevention Aura - Meaty Haunch"] = {
135745,
},
["Prevention Aura - Misplaced Keg"] = {
135748,
},
["Prevention Aura - Snake Oil"] = {
135752,
},
["Sha Blaze Effect Radius"] = {
135754,
},
["庇护之罩"] = {
135755,
135759,
135760,
135763,
},
["Prevention Aura - Spirit-Kissed Water"] = {
135757,
},
["Summon Conversation Stalker 2"] = {
135758,
},
["Prevention Aura - Unexploded Cannonball"] = {
135762,
},
["煞能毁灭"] = {
135769,
},
["Aura Tall - Yellow [BASE]"] = {
135770,
},
["煞之领域"] = {
135771,
},
["觐见萨尔"] = {
135772,
},
["俄瑞斯忒斯的标记"] = {
135774,
},
["吞噬绝望"] = {
135775,
},
["无尽的悲伤"] = {
135779,
135811,
},
["无尽的噩梦"] = {
135780,
},
["Summon Garrosh"] = {
135783,
135857,
},
["Bloodhilt Kill Credit"] = {
135785,
},
["击败金铁酒仙"] = {
135786,
},
["Battleground Kill Credit - Mine"] = {
135787,
},
["Battleground Kill Credit - Kotmogu"] = {
135788,
},
["Anduin - Guardian Aura"] = {
135789,
},
["Generic Effects Spell 01"] = {
135790,
135800,
},
["Generic Effects Spell 02"] = {
135791,
135801,
},
["See Tong's Food in Tavern"] = {
135796,
},
["Tong Holding Food"] = {
135797,
},
["Monkey King Statue Spell"] = {
135798,
},
["Alliance Epilogue Scene"] = {
135799,
},
["See Jewel Chest in Tavern"] = {
135804,
136145,
},
["Quest Completion Check"] = {
135812,
136398,
142214,
},
["Lion's Landing: Varian Scene - Summon Varian"] = {
135814,
},
["Launch Quest: The Sacred Mallet (tracking)"] = {
135819,
},
["Kill Credit: The Harmonic Ointment"] = {
135823,
},
["构建防御"] = {
135824,
},
["Kill Credit: The Head"] = {
135825,
},
["Kill Credit: The Handle"] = {
135826,
},
["Rebuilding the Mallet - Clean-up"] = {
135827,
},
["重塑钟杵"] = {
135828,
},
["Lion's Landing: Varian Scene - Summon Anduin"] = {
135829,
},
["Lion's Landing: Varian Scene - Summon Hilda"] = {
135830,
},
["贝莎的迫击炮弹幕"] = {
135832,
135834,
135835,
135836,
135837,
},
["彻底绝望"] = {
135839,
135842,
136067,
},
["Quest - VoEB 5.1 - Sha Pool Effect"] = {
135840,
},
["黑暗降临"] = {
135843,
425825,
},
["开启贝莎"] = {
135845,
},
["Advice Prevention Aura"] = {
135846,
},
["无尽之潮"] = {
135848,
},
["白天"] = {
135850,
},
["预兆"] = {
135853,
},
["Pub Discovery Credit"] = {
135854,
},
["5.1 Finale Scene - Alliance"] = {
135858,
},
["Blade Frenzy Effect"] = {
135863,
},
["剑刃狂舞"] = {
135864,
},
["剑刃扫尾"] = {
135867,
},
["地下破坏神"] = {
135873,
135875,
135876,
},
["和风气息"] = {
135874,
},
["和风熏香"] = {
135877,
},
["啸风气息"] = {
135879,
},
["啸风熏香"] = {
135880,
},
["点燃和风熏香"] = {
135881,
},
["点燃啸风熏香"] = {
135882,
},
["傲然诋毁"] = {
135883,
},
["Bizmo's Boom Room Teleport Trap Call"] = {
135884,
},
["有所必为"] = {
135894,
},
["What Had To Be Done - Scene, Clean-up"] = {
135895,
},
["Abandon The Divine Bell"] = {
135896,
},
["Bizmo's Boom Room Teleport Trap"] = {
135898,
},
["Sparkly"] = {
135903,
},
["Domination Point: Garrosh Scene - Summon Garrosh"] = {
135915,
},
["Domination Point: Garrosh Scene - Summon Rak'gor"] = {
135916,
},
["Domination Point: Garrosh Scene - Summon Vol'jin"] = {
135917,
},
["Domination Point: Garrosh Scene - Summon Kor'kron Bodyguard"] = {
135919,
},
["One Last Grasp - Scene"] = {
135923,
},
["One Last Grasp - Scene Clean Up"] = {
135924,
},
["Scenario Breadcrumb - Horde"] = {
135926,
},
["Scenario Breadcrumb - Alliance"] = {
135927,
},
["赎罪"] = {
135928,
135929,
390832,
},
["情绪爆发"] = {
135932,
311537,
},
["The Might of the Warchief: Summon Horde Flag"] = {
135934,
},
["Alliance Fire Warning Area Trigger"] = {
135942,
},
["Horde Fire Warning Area Trigger"] = {
135943,
},
["Haters Gonna Hate Trigger"] = {
135947,
},
["Lion's Landing: Cinematic"] = {
135953,
},
["Domination Point: Horde Landing Cinematic"] = {
135954,
135955,
},
["JLR Hotfix 000"] = {
135956,
},
["Ping Bouncers Reject"] = {
135963,
},
["Ping Bouncers Admission"] = {
135964,
},
["[DND] A.C.E. Kit"] = {
135965,
},
["[DND] A.C.E. Jets"] = {
135966,
},
["迷惑纳兹戈林"] = {
135969,
},
["General Trigger 11 to Valve Bunny"] = {
135988,
},
["General Trigger 12 to Valve Bunny"] = {
135989,
},
["智力提高550点"] = {
136002,
},
["敏捷提高550点"] = {
136003,
},
["力量提高550点"] = {
136004,
},
["Trap Randomizer"] = {
136005,
},
["Cosmetic - Putting Out Fires"] = {
136006,
},
["Cosmetic - Putting Out Fires Backpack"] = {
136007,
},
["Intro Scene"] = {
136027,
137570,
236522,
},
["Meter Visual Level 2"] = {
136034,
},
["Meter Visual Level 3"] = {
136035,
},
["原生打击"] = {
136037,
},
["Cancel Intro Scene"] = {
136039,
},
["制造蟾蜍涎"] = {
136040,
},
["Sargerei Disguise: Cancel"] = {
136041,
},
["Play Scene: Arcane Trail Path"] = {
136043,
},
["变异之池"] = {
136049,
},
["凝结之血"] = {
273198,
340559,
},
["The Might of the Warchief: Garrosh Guardian Controller"] = {
136065,
},
["The Might of the Warchief: Complete"] = {
136066,
},
["Hit By Missile"] = {
136076,
},
["Tag Bell Credit"] = {
136077,
},
["奥术视野"] = {
180443,
305022,
},
["骑士之勇"] = {
199524,
213613,
},
["检视"] = {
136105,
350238,
350271,
350523,
},
["煞能涟漪"] = {
136112,
136114,
136115,
},
["Red Fog Beast Invisibility"] = {
136116,
},
["Yellow Fog Beast Invisibility"] = {
136117,
},
["Blue Fog Beast Invisibility"] = {
136118,
},
["Alliance Banner Visual"] = {
136126,
},
["Horde Banner Visual"] = {
136127,
},
["Summon Fog Beast - Red"] = {
136128,
},
["Summon Fog Beast - Yellow"] = {
136129,
},
["Summon Fog Beast - Blue"] = {
136130,
},
["自动开火"] = {
136139,
136140,
},
["Meet the Scout: Varian Exit Spell"] = {
136142,
},
["Invite to Brawl'gar Arena [DNT]"] = {
136143,
236113,
},
["Invite to Bizmo's Brawlpub [DNT]"] = {
136144,
236112,
},
["腐蚀尖刺"] = {
136154,
},
["Happiness Cosmetic"] = {
136169,
},
["琥珀护体"] = {
136174,
},
["视力敏锐"] = {
136180,
378004,
},
["视力损伤"] = {
136181,
},
["强化神经键"] = {
136182,
},
["迟钝神经键"] = {
136183,
},
["厚重之骨"] = {
136184,
},
["脆弱之骨"] = {
136185,
},
["清醒心智"] = {
136186,
307873,
319507,
337707,
373445,
},
["困惑心智"] = {
136187,
307784,
},
["沙尘箭"] = {
261920,
},
["Trigger Creature Despawn Actions [NO NOT LOCALIZE]"] = {
136191,
},
["弧形闪电"] = {
136198,
136199,
136224,
136226,
138434,
138435,
138473,
139106,
303127,
},
["Cancel Aura - Memory of Shadowmoon"] = {
136200,
},
["Cancel Aura - Memory of Blade's Edge"] = {
136201,
},
["Cancel Aura - Memory of Netherstorm"] = {
136202,
},
["变异普利莫修斯"] = {
136203,
137060,
},
["腹部毒囊"] = {
136210,
},
["Wrathion - OCL - Add Prismatic Socket Dummy"] = {
136212,
},
["Landing"] = {
136214,
},
["毒气鱼鳔"] = {
136215,
},
["酸性脊刺"] = {
136218,
},
["Jade Guardian Reset Check"] = {
136223,
},
["病源腺体"] = {
136225,
},
["易变病菌"] = {
136228,
},
["Whole Room Slice 1"] = {
136232,
},
["Whole Room Slice 2"] = {
136233,
},
["Whole Room Slice 3"] = {
136234,
},
["Whole Room Slice 4"] = {
136235,
},
["Whole Room Slice 5"] = {
136236,
},
["Whole Room Slice 6"] = {
136237,
},
["Whole Room Slice 7"] = {
136238,
},
["Whole Room Slice 8"] = {
136239,
},
["Whole Room Slice 9"] = {
136240,
},
["Whole Room Slice 10"] = {
136241,
},
["Whole Room Slice 11"] = {
136242,
138534,
},
["Whole Room Slice 12"] = {
136243,
138535,
},
["Whole Room Slice 13"] = {
136244,
138536,
},
["代谢增速"] = {
136245,
458915,
},
["迸裂脓疮"] = {
136246,
},
["杜鲁姆平台迷宫"] = {
136251,
136315,
},
["Legendary Events Cleanup Spell [INTERNAL ONLY]"] = {
136262,
},
["荣誉点数+250"] = {
136267,
},
["灿烂蛟眼石"] = {
136269,
},
["透明蛟眼石"] = {
136270,
},
["肆意蛟眼石"] = {
136272,
},
["紧致蛟眼石"] = {
136273,
},
["刺客的蛟眼石"] = {
136274,
},
["神秘蛟眼石"] = {
136275,
},
["托多斯的召唤"] = {
136294,
},
["Jaina Guardian Aura"] = {
136299,
},
["Jinyu Trap Kill Credit for Achievement"] = {
136300,
},
["Dwarf Trap Kill Credit for Achievement"] = {
136301,
},
["Pandaren Trap Kill Credit for Achievement"] = {
136302,
},
["Gnome Trap Kill Credit for Achievement"] = {
136303,
},
["Night Elf Trap Kill Credit for Achievement"] = {
136304,
},
["熄灭力量火炬"] = {
136312,
},
["重新点燃力量火炬"] = {
136313,
},
["静电护盾"] = {
136341,
136342,
},
["Unlock Gate"] = {
136344,
},
["Confirmed"] = {
136348,
},
["制导导弹"] = {
136352,
},
["Flaming Head Visuals"] = {
136354,
},
["Flaming Head Periodic"] = {
136369,
},
["Scared Pterodactyl Aura"] = {
136371,
},
["丛林猢狲声望"] = {
136375,
},
["Nalak Bonus"] = {
136381,
},
["Nalak Loot"] = {
136382,
139693,
},
["召唤烈焰南瓜头"] = {
136387,
},
["面朝随机玩家"] = {
136393,
140764,
140772,
141064,
1304503,
},
["塔拉多尔米的第二次机会"] = {
136399,
},
["魔古控心术"] = {
136401,
},
["Summon Flaming Heads SetFacing"] = {
136402,
},
["Taradormi - Go Back in Time Flag"] = {
136404,
},
["Taradormi - Back to the Future Flag"] = {
136406,
},
["Taradormi - Go Back in Time Teleport"] = {
136407,
},
["Taradormi - Back to the Future Teleport"] = {
136408,
},
["Reverse Cast Attack Me"] = {
136412,
},
["戈拉亚之魂"] = {
136423,
},
["Kirin Tor Perimeter Ward Area Trigger Aura"] = {
136427,
},
["Kirin Tor Perimeter Ward Player Ping"] = {
136430,
},
["肯瑞托之眼"] = {
136432,
241910,
},
["为肯瑞托监视结界充能"] = {
136436,
},
["Kirin Tor Perimeter Ward Despawn Ping"] = {
136440,
},
["召唤恐角"] = {
136443,
296977,
300562,
},
["恐角冲锋"] = {
136444,
136649,
295093,
295094,
},
["冻结之血"] = {
136449,
136450,
136451,
136520,
295795,
},
["蜥蜴人之皮"] = {
136461,
},
["回击"] = {
136473,
142699,
405931,
},
["烈火斩"] = {
163662,
163664,
163665,
163669,
163670,
447395,
},
["Twisted Spirit Summon"] = {
136481,
},
["野兽之唤"] = {
136776,
137428,
},
["Twisted Spirit Charge at Summoner"] = {
136485,
},
["闪电新星图腾"] = {
136487,
160854,
160864,
},
["Reverse Cast Twisted Spirit Summon"] = {
136488,
},
["拴住魔暴龙"] = {
136496,
136497,
136499,
136529,
260709,
290895,
},
["魔暴龙挽具"] = {
136503,
},
["灵魂扭曲"] = {
258689,
259075,
259228,
},
["自由！"] = {
136510,
264137,
},
["混乱妖术"] = {
136512,
136513,
},
["Jump to Nest Edge"] = {
136518,
},
["Force Demon Creator to Ride Me"] = {
136522,
149079,
152139,
154279,
155737,
164022,
164023,
167605,
167606,
230341,
248281,
265716,
287276,
288310,
430386,
},
["Safety Net Trigger"] = {
136524,
},
["召唤蜥蜴人奴隶"] = {
136527,
},
["药水"] = {
136533,
396981,
},
["踩踏伊瓜鲁克蟑螂"] = {
136535,
},
["Ihgaluk Roach Aura"] = {
136536,
},
["Attack Dummy!"] = {
136537,
},
["携带龙蛋"] = {
136540,
217743,
298895,
},
["身先士卒"] = {
136542,
450985,
472743,
},
["Altar Destroyed Burst Visual"] = {
136545,
},
["Fetid Meat Pile Visual"] = {
136547,
},
["神像之缚"] = {
136549,
},
["Zandalari Altar Destruction Effect"] = {
136550,
},
["绑定神像"] = {
136551,
},
["召唤血虫"] = {
136552,
278899,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 1x"] = {
136553,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 2x"] = {
136554,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 3x"] = {
136555,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 4x"] = {
136556,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 5x"] = {
136557,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 6x"] = {
136558,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 7x"] = {
136559,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 8x"] = {
136560,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 9x"] = {
136561,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 10x"] = {
136562,
},
["污泥怪"] = {
136563,
136565,
136571,
},
["冰冻宝珠"] = {
136564,
},
["Zandalari Altar 3 Credit"] = {
136567,
},
["放射污泥怪"] = {
136568,
136595,
},
["心灵尖塔"] = {
136578,
},
["灵魂射线"] = {
136580,
136924,
192474,
231203,
232216,
232239,
232645,
250751,
},
["无所畏惧"] = {
136584,
1271925,
},
["Kill Credit: Direhorn vs Devilsaur"] = {
136588,
},
["召唤利皮"] = {
136597,
},
["颤栗污泥怪精英"] = {
136598,
},
["丢弃旗帜"] = {
136601,
},
["厉眼凝视"] = {
136603,
136618,
136619,
},
["制伏翼手龙"] = {
136605,
136631,
},
["夺日者结界"] = {
136608,
},
["Sunreaver Perimeter Ward Player Ping"] = {
136609,
},
["Sunreaver Perimeter Ward Despawn Ping"] = {
136610,
},
["为夺日者监视结界充能"] = {
136611,
},
["Sunreaver Perimeter Ward Area Trigger Aura"] = {
136612,
},
["争斗恐龙"] = {
136613,
},
["夺日者披风"] = {
136626,
136627,
136628,
136629,
136635,
137123,
},
["Darken"] = {
136630,
},
["Give Pterodactyl Participant Quest Credit"] = {
136633,
},
["凶暴之神"] = {
136638,
},
["构造之神"] = {
136642,
},
["Ihgaluk Alpha"] = {
136643,
},
["活化毒素"] = {
136645,
},
["Venomous Effusion Cosmetic Aura"] = {
136647,
},
["释放神力"] = {
136648,
},
["Channel to Prisoner"] = {
136650,
},
["电容器充能"] = {
136652,
},
["撕裂冲锋"] = {
136653,
136654,
164641,
164643,
168186,
168187,
},
["眼魔哨兵捕捉"] = {
136655,
},
["Soul Rides Vehicle"] = {
136660,
},
["灵魂震击：反向"] = {
136661,
},
["Spirit Claws Area Aura"] = {
136672,
},
["电容器耗尽"] = {
136674,
},
["灵魂之爪"] = {
136675,
136676,
},
["当头一棒"] = {
136679,
},
["奋力一击"] = {
136680,
},
["开膛破肚"] = {
136681,
439037,
},
["靠墙站"] = {
136684,
},
["月光莲"] = {
136690,
136714,
136721,
137191,
137192,
452921,
},
["充能过载"] = {
414197,
},
["Cancel Mogu Manipulation on Death"] = {
136703,
},
["召唤陵寝碎石"] = {
136705,
},
["心智失控"] = {
136709,
},
["召唤复生的先祖"] = {
136715,
},
["惊骇咆哮"] = {
346347,
346360,
},
["催眠孢子"] = {
1292223,
},
["流沙陷阱"] = {
257092,
257093,
309348,
466279,
},
["惊吓啸天龙"] = {
136726,
},
["兽灵奔踏"] = {
136727,
136736,
},
["Cosmetic - Freeze Legs (no anim)"] = {
136732,
140658,
},
["幽灵恐龙奔踏"] = {
136734,
136745,
},
["砸碎赞达拉供品"] = {
136735,
},
["双重扫击"] = {
136739,
136740,
136741,
136770,
138772,
138773,
138774,
143940,
162138,
162139,
162140,
260604,
260605,
260606,
307289,
307291,
307292,
},
["Lightning Shackles - Left Arm"] = {
136746,
},
["蜥蜴人肉排"] = {
136747,
138398,
},
["神力冲击"] = {
136749,
136931,
},
["Shackles - Right Arm"] = {
136750,
},
["星辰弹幕"] = {
136768,
137164,
137749,
1263614,
},
["Direhorn Charge Impact"] = {
136759,
},
["民兵"] = {
136760,
},
["势不可挡的恐角"] = {
136762,
},
["三重穿刺"] = {
136767,
138768,
260610,
},
["赞达拉药水"] = {
136772,
},
["豹之凶猛"] = {
136775,
},
["豹之追踪"] = {
136778,
},
["星辰"] = {
136783,
352840,
},
["JZ TEST - Path Area Trigger"] = {
136785,
},
["雷霆召唤"] = {
136789,
334564,
334566,
378241,
421740,
},
["奥能释放"] = {
136792,
136804,
},
["龙形治愈"] = {
136797,
},
["Sewer Shark Spawn Spell"] = {
136802,
},
["警惕的战争兽"] = {
136803,
136805,
},
["战争兽冲锋"] = {
136809,
},
["召唤蜥蜴"] = {
136811,
217612,
},
["肉香四溢"] = {
136816,
136818,
},
["兽性咆哮"] = {
136817,
},
["细颚龙群！"] = {
136820,
},
["SPLASH!"] = {
136831,
},
["Pushing"] = {
136833,
},
["Spear Mouth Visual"] = {
136834,
},
["Jump to Gronn Jump Point"] = {
136835,
},
["恶毒"] = {
136840,
339254,
341189,
341194,
350961,
350962,
},
["巨力碾压"] = {
136844,
},
["闪电之鞭"] = {
136845,
136846,
},
["Quicksilver Area Trigger"] = {
136849,
},
["死亡凝视"] = {
237236,
338512,
338515,
},
["神力践踏"] = {
136855,
},
["Summon Saurok Add"] = {
136858,
},
["强韧"] = {
136864,
188632,
201259,
293709,
1271523,
},
["反射装甲涂层"] = {
136865,
},
["双刃痛击"] = {
136866,
137328,
137330,
139973,
139976,
},
["暴乱狂风"] = {
136867,
136869,
136876,
136877,
136879,
},
["Lightning Rod Summon Cosmetic"] = {
136873,
},
["避雷针变形"] = {
136874,
},
["召唤避雷针"] = {
136875,
},
["潘达利亚战利品"] = {
136882,
142482,
142560,
142941,
142943,
144838,
145121,
145125,
145997,
146584,
148761,
149038,
149039,
149040,
149041,
149044,
149045,
149050,
149051,
},
["Damage Self 50%"] = {
136890,
},
["召唤寒冰坟墓"] = {
136893,
136929,
},
["沙尘暴"] = {
136895,
252264,
257157,
257564,
257570,
257571,
257572,
270759,
273853,
273858,
273866,
301065,
301528,
301535,
301542,
301543,
301544,
306507,
306508,
381973,
381974,
385925,
1237671,
1248321,
},
["Create Shockwave - Center"] = {
136900,
},
["回旋击"] = {
136906,
},
["Create Shockwave - Left"] = {
136907,
},
["Create Shockwave - Right"] = {
136908,
},
["水银之嗣"] = {
136912,
},
["拾取一个剧毒爬行者"] = {
136915,
},
["Pick Target For Ground and Pound"] = {
136916,
},
["Create Shockwave - Leftmost"] = {
136920,
},
["Create Shockwave - Rightmost"] = {
136921,
},
["霜寒刺骨"] = {
137575,
},
["炽热冲击"] = {
164760,
164762,
},
["扫墓"] = {
136927,
},
["灵魂转换"] = {
136930,
},
["Training"] = {
136941,
140667,
140700,
140702,
},
["HMC Dummy Effect Demon Creator 2"] = {
136949,
},
["心能之环"] = {
136954,
136955,
136956,
136957,
136958,
136959,
136960,
138671,
138672,
138673,
138674,
138675,
138676,
138978,
},
["驭兽师投掷"] = {
136963,
},
["满溢的大锅爆炸"] = {
136965,
},
["沸腾的大锅"] = {
136966,
},
["Loot Pterodactyl Hatchling Ping"] = {
136968,
},
["魂影绰绰"] = {
136972,
},
["See Spirits Within (Mod Aura Vision 1)"] = {
136973,
},
["太阳消失"] = {
136975,
},
["自由咆哮"] = {
136976,
},
["驱血术"] = {
136978,
136979,
136981,
137689,
137690,
137691,
137692,
137696,
},
["鲜血灌注"] = {
136980,
143294,
169500,
202017,
202018,
202020,
255577,
256958,
260666,
1265574,
1265577,
1280386,
1293969,
1298484,
},
["噬血箭"] = {
136985,
288962,
1301762,
1301764,
},
["灌注神力"] = {
136988,
},
["Summon Disabled Construct"] = {
136994,
137688,
},
["Summon Buried Construct"] = {
136996,
137672,
},
["Summon Malfunctioning Construct"] = {
136997,
137701,
},
["Summon Distressed Construct"] = {
136998,
137695,
},
["Burning Eye Found"] = {
137002,
},
["月光消褪"] = {
137003,
},
["死亡骑士"] = {
137005,
205352,
462062,
},
["冰霜死亡骑士"] = {
137006,
462063,
1256915,
},
["邪恶死亡骑士"] = {
137007,
462064,
1256918,
},
["鲜血死亡骑士"] = {
137008,
462061,
1256916,
},
["德鲁伊"] = {
137009,
226997,
302329,
462069,
},
["守护德鲁伊"] = {
137010,
462071,
1256993,
},
["野性德鲁伊"] = {
137011,
462070,
1256992,
},
["恢复德鲁伊"] = {
137012,
462073,
1256995,
},
["平衡德鲁伊"] = {
137013,
462068,
1256996,
},
["猎人"] = {
137014,
226996,
295682,
462080,
},
["野兽控制猎人"] = {
137015,
462079,
1256939,
},
["射击猎人"] = {
137016,
462081,
1256940,
},
["生存猎人"] = {
137017,
462082,
1256941,
},
["法师"] = {
137018,
226995,
462084,
},
["火焰法师"] = {
137019,
169830,
462085,
1256911,
},
["冰霜法师"] = {
137020,
169831,
462086,
1256913,
1285457,
},
["奥术法师"] = {
137021,
169832,
462083,
1256909,
},
["酒仙武僧"] = {
137023,
462087,
1256978,
1258153,
},
["织雾武僧"] = {
137024,
428200,
462090,
1258138,
},
["踏风武僧"] = {
137025,
462091,
1222923,
1258122,
},
["圣骑士"] = {
137026,
205358,
226994,
462092,
},
["惩戒圣骑士"] = {
137027,
412314,
462096,
1258011,
},
["防护圣骑士"] = {
137028,
462095,
1256936,
1305063,
},
["神圣圣骑士"] = {
137029,
428076,
462093,
1258016,
},
["牧师"] = {
137030,
226993,
462097,
},
["神圣牧师"] = {
137031,
462099,
1238052,
},
["戒律牧师"] = {
137032,
462098,
1256903,
},
["暗影牧师"] = {
137033,
462101,
1256905,
},
["潜行者"] = {
137034,
226989,
462103,
472910,
},
["敏锐潜行者"] = {
137035,
316590,
462105,
1256946,
},
["狂徒潜行者"] = {
137036,
462104,
1256947,
},
["奇袭潜行者"] = {
137037,
462102,
1256950,
},
["萨满祭司"] = {
137038,
462106,
},
["恢复萨满祭司"] = {
137039,
462110,
1256945,
},
["元素萨满祭司"] = {
137040,
462107,
1231772,
},
["增强萨满祭司"] = {
137041,
462108,
1214207,
},
["术士"] = {
137042,
157902,
157903,
226977,
462112,
462481,
},
["痛苦术士"] = {
137043,
462111,
1256906,
},
["恶魔学识术士"] = {
137044,
462113,
1256907,
},
["导管超能"] = {
137073,
137146,
137150,
138032,
139872,
},
["毁灭术士"] = {
137046,
462114,
1256908,
},
["战士"] = {
137047,
205410,
226978,
299981,
452193,
458015,
458018,
462116,
},
["防护战士"] = {
137048,
462119,
1256935,
1258163,
},
["武器战士"] = {
137049,
299985,
462115,
1256919,
},
["狂怒战士"] = {
137050,
462117,
1257520,
},
["Primordius Proximity Check"] = {
137051,
137052,
},
["Blind Eye Found"] = {
137053,
},
["Cold Eye Found"] = {
137054,
},
["摧毁灵魂缶"] = {
137063,
245409,
},
["Primordius Intro Cosmetic"] = {
137064,
},
["灵魂缶"] = {
137065,
},
["灌注生命"] = {
137068,
},
["拿回长矛"] = {
137070,
137072,
},
["旋风矛"] = {
137077,
137079,
},
["Arcane Orb - Visual"] = {
137078,
},
["Test Spell 2"] = {
137080,
193646,
},
["身体发热"] = {
137084,
},
["透骨之寒"] = {
137085,
},
["Pale Eye Found"] = {
137089,
},
["Summon Fog Beast - White [DNT]"] = {
137090,
},
["White Fog Beast Invisibility"] = {
137092,
},
["躁动之魂"] = {
467006,
467224,
468414,
1215055,
},
["穿刺帷幕"] = {
341275,
1245483,
},
["Revealed"] = {
137097,
},
["模型比例10%"] = {
137098,
295563,
},
["束缚流水"] = {
137099,
137100,
},
["Shipyard Progression Scenario - Night Skybox"] = {
137101,
},
["刺眼强光"] = {
137103,
137152,
},
["IoTK - Mines/Forge - Itoka Encounter - Ball Lightning - Create Area Trigger (NLC)"] = {
137109,
},
["Lightning Surge Periodic"] = {
137113,
},
["引雷器"] = {
137114,
},
["召唤躁动之魂"] = {
137116,
},
["盛开的月光莲"] = {
137118,
},
["进入附近的石棺"] = {
137119,
},
["发射星星"] = {
137120,
},
["Cosmetic Black Cloud"] = {
137126,
},
["召唤枯竭之魂"] = {
137127,
},
["坠落之星"] = {
137130,
139561,
139565,
468978,
},
["召唤雷霆翼龙"] = {
137136,
140559,
},
["星辰状态"] = {
137138,
138039,
138140,
},
["缀星天际"] = {
137141,
137193,
},
["雷霆之环"] = {
137142,
},
["导电之水"] = {
137145,
137168,
137276,
137277,
137340,
137676,
137694,
137978,
138470,
138568,
138647,
},
["导管短路"] = {
137153,
137169,
137170,
137171,
},
["Phase 1 - Rendezvous"] = {
137156,
},
["Phase 2 Credit"] = {
137157,
},
["Phase 3 Credit"] = {
137158,
},
["Scenario Completion Credit"] = {
137159,
139547,
140173,
},
["雷霆投掷"] = {
137161,
137173,
137175,
137180,
137370,
140580,
140595,
140612,
},
["强光迸发"] = {
137165,
197716,
251580,
427603,
1227876,
1246583,
},
["Blessed Transformation"] = {
137181,
137198,
137199,
},
["Generic - Despawn Persistent Area Auras (100 yards)"] = {
137182,
},
["晴空万里"] = {
137183,
},
["召唤严厉之眼"] = {
137185,
},
["专注闪电"] = {
137194,
137389,
137399,
137422,
137425,
137429,
137437,
139203,
139206,
139209,
139233,
215631,
215632,
338322,
},
["隐藏月光莲"] = {
137195,
},
["月光莲重新出现"] = {
137196,
},
["召唤夺日者血鹰"] = {
137197,
},
["受祝福的神灵"] = {
137200,
137201,
137202,
137287,
},
["Blessed Time Out Visual"] = {
137204,
},
["硫磺烈火"] = {
137209,
196408,
351810,
351824,
351833,
},
["组装雕像"] = {
137217,
},
["骑乘飞行翼手龙"] = {
137218,
},
["Floor Teleport Dummy"] = {
137222,
137234,
},
["Summon Paired Teleport Orb"] = {
137223,
},
["Lightning Ball Transform"] = {
137224,
},
["携带头颅"] = {
137225,
},
["Summon Downward Transport Stalker"] = {
137235,
},
["恐龙形态"] = {
137237,
138771,
277777,
},
["昏睡飞镖"] = {
137238,
},
["Summon Upward Transport Stalker"] = {
137239,
},
["龟裂"] = {
137240,
},
["充能之墙"] = {
137241,
137242,
137243,
137244,
},
["Create Zandalari Pursuer"] = {
137245,
},
["Clearcasting Trigger"] = {
137248,
},
["灵魂面罩"] = {
137251,
138860,
},
["岗哨"] = {
137254,
139808,
157609,
232176,
232185,
232398,
271783,
298200,
},
["Force Passengers Back to Thunderwing"] = {
137258,
},
["掉落充能绿柱石"] = {
137259,
},
["绿柱石精华"] = {
137262,
},
["Give Player Jump on Me Button"] = {
137264,
},
["Periodic Button Tech Applicator"] = {
137265,
},
["跳上船"] = {
137266,
},
["受庇护的神灵"] = {
137271,
137284,
137351,
137352,
137353,
137395,
137520,
},
["Create Zandalari Pursuers Wave 2"] = {
137272,
},
["Create Zandalari Pursuers Wave 3"] = {
137273,
},
["雷电之王的藏宝库"] = {
137275,
},
["Sarcophagus Effect Dummy"] = {
137278,
},
["General Trigger 5 to Current Target"] = {
137279,
},
["Spell Selector"] = {
137281,
},
["陶矢印记"] = {
137282,
139338,
},
["翔龙的祝福"] = {
137290,
},
["恐角的祝福"] = {
137291,
},
["九头蛇的祝福"] = {
137292,
},
["苍鹰的祝福"] = {
137293,
},
["头痛"] = {
137294,
1251620,
1251623,
},
["Trigger Guardian Tak'u Event"] = {
137295,
},
["Master Buff"] = {
137296,
},
["部署战术魔法炸弹"] = {
137297,
137487,
137489,
},
["See Tactical Mana Bomb Placement - Boat Locations"] = {
137298,
137515,
},
["最终献祭"] = {
137299,
299890,
304729,
306800,
318234,
322352,
},
["祝福之赐"] = {
137303,
},
["Golem Event - Fire Beam"] = {
137304,
},
["Golem Event - Earth Beam"] = {
137305,
},
["Golem Event - Water Beam"] = {
137306,
},
["Golem Event - Wind Beam"] = {
137307,
},
["取消白天"] = {
137308,
},
["潜入风暴之海码头"] = {
137309,
140639,
140683,
},
["Create Zandalari Pursuer Boss"] = {
137310,
},
["Ambush Override Aura"] = {
137312,
},
["落马射击"] = {
137314,
137315,
137342,
137354,
},
["Ping Boss For Dismount"] = {
137316,
},
["Arcane Force Shield Yellow"] = {
137317,
},
["灵魂壁垒"] = {
137329,
273040,
},
["梦魇兽"] = {
137332,
137375,
},
["召唤魔古战士之魂"] = {
137333,
},
["克洛斯之怒"] = {
137334,
},
["战术魔法炸弹爆炸"] = {
137337,
137486,
137488,
},
["神灵之怒"] = {
1289870,
1289874,
},
["燃烧的联盟舰船"] = {
137346,
},
["Remove Tak'u's Aura"] = {
137348,
},
["Remove Tak'u's Wind Buff"] = {
137349,
},
["Remove Tak'u's Fire Buff"] = {
137355,
},
["Remove Tak'u's Earth Buff"] = {
137356,
},
["Remove Tak'u's Water Buff"] = {
137357,
},
["拾取物品"] = {
137373,
},
["Lightning Field Trigger"] = {
137377,
},
["Face Breath Point"] = {
137379,
},
["Lurker State"] = {
137380,
},
["踏风连击"] = {
137384,
262107,
},
["Summon Mogu Warrior Spirit (Beam)"] = {
137386,
},
["生成潜伏者"] = {
137387,
},
["唤醒潜伏者"] = {
137394,
},
["隐藏潜伏者"] = {
137396,
},
["灵魂之怒"] = {
358691,
358693,
1308479,
},
["Shadowed Time Out Visual"] = {
137398,
},
["炽热日光"] = {
137401,
137493,
138803,
138822,
},
["显示潜伏者"] = {
137406,
140128,
},
["燃情烈焰"] = {
137412,
137415,
},
["霜寒彗星"] = {
137739,
140855,
217920,
},
["Melted Ice"] = {
137421,
},
["箭如雨下"] = {
137424,
137509,
},
["Shadowy Suicide - Visual Only"] = {
137426,
},
["守护者塔克乌能量0%"] = {
137430,
},
["Guardian Tak'u - Regen Energy"] = {
137431,
},
["控制赫利东"] = {
137433,
137442,
137443,
137444,
},
["Face Suen"] = {
137436,
},
["寒冷阴影"] = {
137439,
137725,
},
["炸药送达"] = {
137441,
},
["召唤控制宝珠"] = {
137445,
137447,
137448,
137449,
},
["Follow Slowing Aura"] = {
137450,
},
["Reverse Cast Follow Slowing Aura"] = {
137451,
},
["Golem Re-Animate Dust Explosion"] = {
137453,
},
["Advance to Step 3"] = {
137454,
},
["穿刺咆哮"] = {
137457,
138766,
140408,
144039,
241293,
241790,
260344,
393832,
458092,
1281531,
},
["火蛇吐息"] = {
137578,
},
["恐角龙之怒"] = {
137464,
},
["九头蛇治疗波"] = {
137465,
},
["See Tactical Mana Bomb Placement - Crate Locations"] = {
137467,
137513,
},
["See Tactical Mana Bomb Placement - Construct Locations"] = {
137468,
137514,
},
["Wall Explosion Scene Phase"] = {
137469,
},
["Event Dummy Controller"] = {
137470,
},
["旋转木马喝彩"] = {
137471,
},
["点燃导火索"] = {
137472,
137481,
465559,
1218010,
},
["雷霆刺激"] = {
137476,
137477,
},
["Stand Variation 0 Loop"] = {
137478,
},
["闪电裂隙"] = {
137479,
137480,
137484,
139464,
140031,
},
["Wall Explosion Scene"] = {
137490,
},
["箭如雨下瞄准"] = {
137496,
},
["饥饿哭喊"] = {
137500,
},
["建造构造体"] = {
137503,
},
["摧毁墙壁"] = {
137517,
},
["锁链断裂"] = {
137522,
},
["燃烧的部落舰船"] = {
137523,
},
["墙壁爆炸"] = {
137525,
},
["喂养幼雏"] = {
137528,
},
["潮汐之力"] = {
137531,
137715,
137717,
137718,
138689,
220628,
246729,
},
["黄昏"] = {
137532,
137535,
236556,
259349,
},
["Summon Spark of Power"] = {
137538,
},
["Tornado Start-Up"] = {
137540,
},
["充能箭"] = {
162257,
162261,
220569,
220581,
288128,
1236108,
1236109,
1236110,
1241244,
},
["Charged Bolt Periodic"] = {
137543,
},
["召唤充能金属"] = {
137544,
},
["投掷充能金属"] = {
137545,
},
["投掷充能金属瞄准"] = {
137547,
},
["Wall Exploded: Scenario Credit"] = {
137548,
},
["晶化甲壳"] = {
137552,
137633,
137648,
271537,
271538,
271539,
},
["Oondasta Bonus"] = {
137554,
},
["Overwhelming Power Visual Effect"] = {
137557,
},
["为水晶球充能"] = {
137564,
231646,
},
["Intro Scene Completion"] = {
137571,
},
["导管等级"] = {
137581,
137606,
137607,
137611,
139271,
139272,
139273,
},
["DEBUG - Evaluate Modifier Tree"] = {
137583,
},
["货物搬运工"] = {
137589,
},
["Haste Trigger"] = {
137592,
},
["刚毅"] = {
137593,
146512,
},
["Fortitude Trigger"] = {
137594,
},
["Lightning Strike Charges Trigger"] = {
137595,
},
["雷电之王的庇护"] = {
137598,
},
["Thunder Forge Channel"] = {
137599,
},
["Combat Dummy Count Down"] = {
137600,
},
["Controller Aura"] = {
137601,
},
["电刑"] = {
137604,
},
["浸电之水"] = {
137605,
137608,
137609,
137610,
141086,
141087,
141088,
141089,
141090,
141091,
141092,
141093,
292964,
303471,
1215137,
},
["暗流涌动"] = {
137614,
137629,
},
["Legion Invasion POI 1"] = {
137615,
208133,
},
["祭师变形"] = {
137618,
137898,
137899,
137900,
137902,
137903,
137904,
137906,
137944,
137945,
137946,
137947,
137948,
137949,
137951,
137952,
137953,
137954,
137955,
137956,
137957,
137958,
137959,
137960,
},
["Trigger Guardian Tak'u Event - Instruction"] = {
137624,
},
["Lightning Empowerment Cast"] = {
137625,
},
["Trigger Guardian Tak'u Event - Instruction - Stop"] = {
137628,
},
["Trigger Guardian Tak'u Event - Reset Scout"] = {
137630,
},
["Lightning Empowerment Impact"] = {
137631,
},
["超载！"] = {
137632,
140973,
140974,
293935,
474419,
474430,
474432,
},
["Sewer Entrance/Exit Visual"] = {
137634,
},
["Travel to TK Citadel"] = {
137635,
},
["Travel to Sewer Entrance"] = {
137636,
},
["风火雷电"] = {
138080,
138081,
138083,
138104,
138121,
138123,
138130,
178452,
178453,
196860,
229852,
229853,
229855,
229856,
229860,
229861,
229862,
236177,
236178,
236179,
411102,
},
["暗影之魂"] = {
211026,
243329,
243330,
243331,
},
["Return Spear"] = {
137651,
},
["战意之怒"] = {
137653,
186480,
251350,
261175,
277038,
357870,
455869,
456513,
1234585,
1264036,
},
["深嵌之矛"] = {
137658,
},
["木屑爆炸"] = {
137662,
144381,
144382,
},
["碎木片"] = {
137665,
137667,
},
["杜鲁姆之眼生成"] = {
137674,
139077,
},
["[TEST] Burst of Speed"] = {
137681,
137682,
},
["发射长矛瞄准"] = {
137684,
243552,
},
["烈焰爆炸"] = {
281925,
298902,
298903,
299281,
377365,
377366,
377934,
},
["碎颅踢"] = {
137707,
},
["回旋之矛"] = {
137712,
137713,
137714,
},
["技能控制器"] = {
137719,
},
["Trigger Lu'lin"] = {
137720,
},
["Trigger Suen"] = {
137721,
},
["面对夙娥"] = {
137724,
},
["取消下潜"] = {
137726,
},
["Kill Credit: Scout Captain Elsia"] = {
137728,
},
["战斧打击"] = {
137732,
},
["Light of Day Controller"] = {
137738,
},
["Kill Credit: Scout Captain Daelin"] = {
137741,
},
["魂钢护胫"] = {
137766,
},
["魂钢面甲"] = {
137767,
},
["魂钢护足"] = {
137768,
},
["魂钢重盔"] = {
137769,
},
["魂钢战靴"] = {
137770,
},
["魂钢头盔"] = {
137771,
},
["精制恐怖角斗士的板鳞甲护手"] = {
137772,
},
["精制恐怖角斗士的板鳞甲头盔"] = {
137773,
},
["精制恐怖角斗士的板鳞甲护腿"] = {
137774,
},
["精制恐怖角斗士的板鳞甲护肩"] = {
137775,
},
["精制恐怖角斗士的残酷束带"] = {
137776,
},
["精制恐怖角斗士的冥想束带"] = {
137777,
},
["精制恐怖角斗士的活跃胫甲"] = {
137778,
},
["精制恐怖角斗士的冥想胫甲"] = {
137779,
},
["精制恐怖角斗士的英勇护腕"] = {
137780,
},
["精制恐怖角斗士的冥想护腕"] = {
137781,
},
["精制恐怖角斗士的雕饰板甲护胸"] = {
137782,
},
["精制恐怖角斗士的雕饰板甲手套"] = {
137783,
},
["精制恐怖角斗士的雕饰板甲头盔"] = {
137784,
},
["精制恐怖角斗士的雕饰板甲护腿"] = {
137785,
},
["精制恐怖角斗士的雕饰板甲护肩"] = {
137786,
},
["精制恐怖角斗士的精确束腰"] = {
137787,
},
["精制恐怖角斗士的英勇束腰"] = {
137788,
},
["精制恐怖角斗士的残酷战靴"] = {
137789,
},
["精制恐怖角斗士的活跃战靴"] = {
137790,
},
["精制恐怖角斗士的精准护腕"] = {
137791,
},
["精制恐怖角斗士的活跃护腕"] = {
137792,
137855,
},
["精制恐怖角斗士的板甲护胸"] = {
137793,
},
["精制恐怖角斗士的板甲手套"] = {
137794,
},
["精制恐怖角斗士的板甲头盔"] = {
137795,
},
["精制恐怖角斗士的板甲护腿"] = {
137796,
},
["精制恐怖角斗士的板甲护肩"] = {
137797,
},
["精制恐怖角斗士的龙皮手套"] = {
137809,
},
["精制恐怖角斗士的龙皮头盔"] = {
137810,
},
["精制恐怖角斗士的龙皮护腿"] = {
137811,
},
["精制恐怖角斗士的龙皮长袍"] = {
137812,
},
["精制恐怖角斗士的龙皮护肩"] = {
137813,
},
["精制恐怖角斗士的冥想腰带"] = {
137814,
},
["精制恐怖角斗士的冥想皮靴"] = {
137815,
},
["精制恐怖角斗士的冥想裹臂"] = {
137816,
},
["精制恐怖角斗士的科多皮手套"] = {
137817,
},
["精制恐怖角斗士的科多皮头盔"] = {
137818,
},
["精制恐怖角斗士的科多皮护腿"] = {
137819,
},
["精制恐怖角斗士的科多皮长袍"] = {
137820,
},
["精制恐怖角斗士的科多皮护肩"] = {
137821,
},
["精制恐怖角斗士的残酷腰带"] = {
137822,
},
["精制恐怖角斗士的活跃皮靴"] = {
137823,
},
["精制恐怖角斗士的英勇裹臂"] = {
137824,
},
["精制恐怖角斗士的蟒皮手套"] = {
137825,
},
["精制恐怖角斗士的蟒皮头盔"] = {
137826,
},
["精制恐怖角斗士的蟒皮护腿"] = {
137827,
},
["精制恐怖角斗士的蟒皮长袍"] = {
137828,
},
["精制恐怖角斗士的蟒皮护肩"] = {
137829,
},
["精制恐怖角斗士的残酷围腰"] = {
137830,
},
["精制恐怖角斗士的活跃之靴"] = {
137831,
},
["精制恐怖角斗士的精确裹臂"] = {
137832,
},
["精制恐怖角斗士的铁皮手套"] = {
137833,
},
["精制恐怖角斗士的铁皮头盔"] = {
137834,
},
["精制恐怖角斗士的铁皮护腿"] = {
137835,
},
["精制恐怖角斗士的铁皮护肩"] = {
137836,
},
["精制恐怖角斗士的铁皮外套"] = {
137837,
},
["精制恐怖角斗士的铜皮手套"] = {
137838,
},
["精制恐怖角斗士的铜皮头盔"] = {
137839,
},
["精制恐怖角斗士的铜皮护腿"] = {
137840,
},
["精制恐怖角斗士的铜皮护肩"] = {
137841,
},
["精制恐怖角斗士的铜皮外套"] = {
137842,
},
["精制恐怖角斗士的精确围腰"] = {
137843,
},
["精制恐怖角斗士的残酷之靴"] = {
137844,
},
["精制恐怖角斗士的活跃裹臂"] = {
137845,
},
["精制恐怖角斗士的皮甲外套"] = {
137846,
},
["精制恐怖角斗士的皮甲手套"] = {
137847,
},
["精制恐怖角斗士的皮甲头盔"] = {
137848,
},
["精制恐怖角斗士的皮甲护腿"] = {
137849,
},
["精制恐怖角斗士的皮甲护肩"] = {
137850,
},
["精制恐怖角斗士的残酷腰链"] = {
137851,
},
["精制恐怖角斗士的精确腰链"] = {
137852,
},
["精制恐怖角斗士的残酷马靴"] = {
137853,
},
["精制恐怖角斗士的活跃马靴"] = {
137854,
},
["精制恐怖角斗士的精确护腕"] = {
137856,
},
["精制恐怖角斗士的链甲护胸"] = {
137857,
},
["精制恐怖角斗士的链甲手套"] = {
137858,
},
["精制恐怖角斗士的链甲头盔"] = {
137859,
},
["精制恐怖角斗士的链甲护腿"] = {
137860,
},
["精制恐怖角斗士的链甲护肩"] = {
137861,
},
["精制恐怖角斗士的冥想护腰"] = {
137862,
},
["精制恐怖角斗士的活跃锁甲护足"] = {
137863,
},
["精制恐怖角斗士的冥想锁甲之靴"] = {
137864,
},
["精制恐怖角斗士的英勇腕甲"] = {
137865,
},
["精制恐怖角斗士的冥想腕甲"] = {
137866,
},
["精制恐怖角斗士的环甲护胸"] = {
137867,
},
["精制恐怖角斗士的环甲手套"] = {
137868,
},
["精制恐怖角斗士的环甲头盔"] = {
137869,
},
["精制恐怖角斗士的环甲护腿"] = {
137870,
},
["精制恐怖角斗士的环甲护肩"] = {
137871,
},
["精制恐怖角斗士的鳞甲护胸"] = {
137872,
},
["精制恐怖角斗士的鳞甲手套"] = {
137873,
},
["精制恐怖角斗士的鳞甲头盔"] = {
137874,
},
["精制恐怖角斗士的鳞甲护腿"] = {
137875,
},
["精制恐怖角斗士的鳞甲护肩"] = {
137876,
},
["精制恐怖角斗士的残酷护腰"] = {
137877,
},
["精制恐怖角斗士的锁甲护胸"] = {
137878,
},
["精制恐怖角斗士的锁甲手套"] = {
137879,
},
["精制恐怖角斗士的锁甲头盔"] = {
137880,
},
["精制恐怖角斗士的锁甲护腿"] = {
137881,
},
["精制恐怖角斗士的锁甲护肩"] = {
137882,
},
["召唤暴风精华"] = {
137883,
},
["召唤闪电元素"] = {
137885,
145000,
391410,
},
["Blood Beam Cosmetic"] = {
137886,
},
["完成任务"] = {
137887,
165885,
165887,
165888,
167134,
198751,
213132,
274764,
274765,
274766,
274767,
274768,
290060,
290061,
290062,
290063,
302885,
323455,
323456,
323457,
453167,
1301639,
1301640,
},
["Jeremy's Test Missile"] = {
137888,
},
["Force Cast Threat"] = {
137890,
},
["扭曲命运"] = {
137891,
137893,
137943,
137950,
137962,
137963,
137964,
137965,
137967,
137975,
137986,
354281,
440743,
},
["精制恐怖角斗士的残酷披风"] = {
137907,
},
["精制恐怖角斗士的英勇披风"] = {
137908,
},
["精制恐怖角斗士的残酷裹腰"] = {
137909,
},
["精制恐怖角斗士的精确裹腰"] = {
137910,
},
["精制恐怖角斗士的冥想裹腰"] = {
137911,
},
["精制恐怖角斗士的残酷便鞋"] = {
137912,
},
["精制恐怖角斗士的活跃便鞋"] = {
137913,
},
["精制恐怖角斗士的冥想便鞋"] = {
137914,
},
["精制恐怖角斗士的精确裹腕"] = {
137915,
},
["精制恐怖角斗士的英勇裹腕"] = {
137916,
},
["精制恐怖角斗士的冥想裹腕"] = {
137917,
},
["Star 3"] = {
138218,
138219,
},
["精制恐怖角斗士的残酷大氅"] = {
137918,
},
["精制恐怖角斗士的英勇大氅"] = {
137919,
},
["精制恐怖角斗士的冥想大氅"] = {
137920,
},
["精制恐怖角斗士的丝质护手"] = {
137921,
},
["精制恐怖角斗士的丝质罩帽"] = {
137922,
},
["精制恐怖角斗士的丝质长裤"] = {
137923,
},
["精制恐怖角斗士的丝质长袍"] = {
137924,
},
["精制恐怖角斗士的丝质护肩"] = {
137925,
},
["精制恐怖角斗士的月布手套"] = {
137926,
},
["精制恐怖角斗士的月布软帽"] = {
137927,
},
["精制恐怖角斗士的月布护腿"] = {
137928,
},
["精制恐怖角斗士的月布长袍"] = {
137929,
},
["精制恐怖角斗士的月布衬肩"] = {
137930,
},
["精制恐怖角斗士的绸缎手套"] = {
137931,
},
["精制恐怖角斗士的绸缎兜帽"] = {
137932,
},
["精制恐怖角斗士的绸缎护腿"] = {
137933,
},
["精制恐怖角斗士的绸缎长袍"] = {
137934,
},
["精制恐怖角斗士的绸缎衬肩"] = {
137935,
},
["精制恐怖角斗士的活跃斗篷"] = {
137936,
},
["精制恐怖角斗士的英勇斗篷"] = {
137937,
},
["精制恐怖角斗士的邪纹护手"] = {
137938,
},
["精制恐怖角斗士的邪纹罩帽"] = {
137939,
},
["精制恐怖角斗士的邪纹长裤"] = {
137940,
},
["精制恐怖角斗士的邪纹外衣"] = {
137941,
},
["精制恐怖角斗士的邪纹护肩"] = {
137942,
},
["血腥爆裂（超大型）"] = {
137968,
},
["隐藏之雾"] = {
137973,
288812,
336556,
},
["剧毒之血"] = {
137980,
169218,
169267,
170759,
},
["虚空之血"] = {
137981,
},
["Electrically Charged Creature Counter Hidden Spell"] = {
137982,
},
["Electrically Charged Hidden Periodic Trigger Buff"] = {
137983,
},
["唤雷术"] = {
263600,
263603,
},
["静电电能"] = {
137985,
},
["Trigger Ritual Lightning"] = {
137992,
137993,
},
["聚焦冲击"] = {
137996,
138000,
181912,
181927,
188043,
237353,
},
["流体"] = {
138002,
},
["抵消魔法"] = {
1256009,
1256026,
1269637,
1277795,
1277796,
1294516,
1294519,
1294630,
1294631,
},
["闪电灌能"] = {
138016,
222041,
},
["魔像重置"] = {
138020,
},
["传送门效果：雷神岛"] = {
138022,
138024,
},
["开始首领战"] = {
138031,
},
["水晶防御矩阵"] = {
138034,
},
["圣甲虫群"] = {
138036,
138061,
366302,
},
["恐惧面容"] = {
216884,
408817,
410294,
},
["甲虫胸针"] = {
138046,
},
["部落面具"] = {
138047,
},
["星图"] = {
138048,
169468,
220936,
},
["灵魂魅惑"] = {
138049,
},
["雷霆符印"] = {
138050,
},
["Zandalari Rare Aura Multicaster"] = {
138051,
},
["举行仪式"] = {
138054,
1289911,
1289912,
},
["蓝影"] = {
138059,
},
["红影"] = {
138065,
},
["场景战役任务：突袭赞布图拉"] = {
138068,
},
["黄影"] = {
138069,
},
["绿影"] = {
138071,
},
["雷电之王的斗篷"] = {
138073,
},
["Crystal Siphon - Award Item"] = {
138075,
},
["召唤洛瑟玛"] = {
138088,
138097,
139721,
282535,
282536,
298486,
301779,
301780,
},
["符文计数器"] = {
138093,
},
["符文计数减流器"] = {
138094,
},
["长矛齐射"] = {
138095,
138096,
138098,
154567,
154584,
154648,
},
["攻城弩炮"] = {
138100,
321564,
321565,
325477,
325529,
325558,
325574,
326224,
326230,
327790,
345237,
345238,
345239,
345242,
345243,
345244,
},
["召唤艾萨斯"] = {
138102,
139723,
195454,
},
["召唤魔像"] = {
138103,
288175,
439584,
},
["Ballista Fire - Scene"] = {
138105,
139305,
139393,
139394,
},
["八臂神枪"] = {
138108,
},
["Moonbeam State World"] = {
138114,
},
["Blood Orb Visual"] = {
138116,
},
["围攻屏障"] = {
138117,
},
["灌输"] = {
138118,
138378,
138399,
138908,
138909,
},
["Cosmetic - Blood Beam"] = {
138119,
},
["General Trigger 7 to Aethas"] = {
138124,
},
["Force General Trigger 7 to Aethas"] = {
138125,
},
["Item - Warrior T15 DPS 4P Bonus"] = {
138126,
},
["Abandon \"Life Blood\" Clean-Up"] = {
138128,
},
["Item - Warlock T15 DPS 2P Bonus"] = {
138129,
},
["Item - Warlock T15 DPS 4P Bonus"] = {
138134,
},
["Item - Shaman T15 Enhancement 2P Bonus"] = {
138136,
},
["晦暗苍穹"] = {
138137,
},
["凶残猛击"] = {
138138,
176947,
176968,
176989,
176995,
177033,
},
["Item - Shaman T15 Enhancement 4P Bonus"] = {
138141,
},
["意志之佑"] = {
138143,
138147,
},
["Item - Shaman T15 Elemental 4P Bonus"] = {
138144,
},
["Item - Shaman T15 Elemental 2P Bonus"] = {
138145,
},
["Item - Rogue T15 2P Bonus"] = {
138148,
},
["召唤魔古之魂"] = {
138149,
},
["Item - Rogue T15 4P Bonus"] = {
138150,
},
["Item - Priest T15 Shadow 2P Bonus"] = {
138156,
},
["Item - Priest T15 Shadow 4P Bonus"] = {
138158,
},
["Item - Paladin T15 Retribution 2P Bonus"] = {
138159,
},
["赞达拉船只装饰品"] = {
138160,
},
["Item - Paladin T15 Retribution 4P Bonus"] = {
138164,
},
["黏液池"] = {
138173,
},
["Item - Monk T15 Windwalker 2P Bonus"] = {
138177,
},
["朱鹤星座"] = {
138180,
},
["选择兽神"] = {
138182,
},
["Spirit Channeling Cosmetic"] = {
138183,
},
["不可交互"] = {
138185,
138942,
140561,
181033,
249823,
253280,
253281,
336705,
},
["召唤朱鹤之灵"] = {
138186,
138189,
138207,
},
["Jump Up To Jump To Nest"] = {
138188,
},
["雷霆旋风"] = {
138198,
},
["Lightning Storm Visual"] = {
138192,
138193,
138194,
},
["Item - Death Knight T15 Blood 2P Bonus"] = {
138195,
},
["Item - Death Knight T15 Blood 4P Bonus"] = {
138197,
},
["Star 1"] = {
138199,
138200,
},
["Star 2"] = {
138202,
138203,
},
["Star 7"] = {
138204,
138205,
},
["星尘光束"] = {
138206,
},
["幸存者的钱袋"] = {
138208,
138213,
138243,
},
["丢下饲料池"] = {
138209,
},
["Item - Druid T15 Guardian 2P Bonus"] = {
138216,
},
["强化回复"] = {
138217,
},
["Star 4"] = {
138220,
138221,
},
["Item - Druid T15 Guardian 4P Bonus"] = {
138222,
},
["Star 5"] = {
138223,
138224,
},
["Star 6"] = {
138226,
138227,
},
["Cancel Phase"] = {
138230,
254354,
},
["Item - Monk T15 Brewmaster 2P Bonus"] = {
138231,
},
["醉八仙"] = {
138233,
},
["Item - Monk T15 Brewmaster 4P Bonus"] = {
138236,
},
["活血化瘀"] = {
138237,
300963,
303838,
},
["Item - Paladin T15 Protection 2P Bonus"] = {
138238,
},
["荣耀之盾"] = {
138242,
},
["Item - Paladin T15 Protection 4P Bonus"] = {
138244,
},
["Despawn Chi-Ji"] = {
138245,
},
["Lightning Charge - Award Item"] = {
138247,
},
["Despawn Niuzao"] = {
138251,
},
["Despawn Xuen"] = {
138252,
},
["Despawn Yu'lon"] = {
138253,
},
["召唤玄牛之灵"] = {
138254,
138256,
138259,
},
["Dummy Aura - Restrict Event"] = {
138255,
},
["Trigger Thunder King Dias"] = {
138258,
},
["玄牛星座"] = {
138260,
},
["白虎星座"] = {
138261,
},
["青龙星座"] = {
138262,
},
["召唤白虎之灵"] = {
138263,
138264,
138265,
138656,
138657,
},
["召唤青龙之灵"] = {
138266,
138267,
138268,
},
["夺日者的建材箱"] = {
138278,
},
["Item - Warrior T15 Protection 2P Bonus"] = {
138280,
},
["Item - Warrior T15 Protection 4P Bonus"] = {
138281,
},
["Cancel Beams"] = {
138283,
},
["Item - Druid T15 Restoration 2P Bonus"] = {
138284,
},
["Item - Druid T15 Restoration 4P Bonus"] = {
138286,
},
["不稳定的心能"] = {
338739,
},
["Item - Monk T15 Mistweaver 4P Bonus"] = {
138289,
},
["Item - Monk T15 Mistweaver 2P Bonus"] = {
138290,
},
["Item - Paladin T15 Holy 2P Bonus"] = {
138291,
},
["Item - Paladin T15 Holy 4P Bonus"] = {
138292,
},
["Item - Priest T15 Healer 2P Bonus"] = {
138293,
},
["不稳定的生命"] = {
306202,
},
["Item - Priest T15 Healer 4P Bonus"] = {
138301,
},
["Item - Shaman T15 Restoration 2P Bonus"] = {
138303,
},
["Item - Shaman T15 Restoration 4P Bonus"] = {
138305,
},
["能量球"] = {
138310,
140674,
327565,
1213841,
1270479,
1270481,
1270483,
},
["神鹤奔袭"] = {
138314,
138318,
144470,
144495,
},
["Item - Monk T15 Windwalker 4P Bonus"] = {
138315,
},
["Item - Mage T15 2P Bonus"] = {
138316,
},
["造物材料"] = {
138321,
},
["Anima Visual"] = {
138322,
},
["召唤心能精华"] = {
138323,
},
["召唤生命精华"] = {
138324,
},
["吸收心能"] = {
138325,
341147,
},
["吸取心能"] = {
138327,
306892,
319572,
319573,
319574,
319728,
324167,
325424,
325433,
327658,
335856,
335859,
340701,
344840,
353988,
354230,
},
["释放的心能"] = {
328398,
328399,
},
["残酷打击"] = {
316981,
},
["沸腾的心能"] = {
138335,
},
["召唤血色恐魔"] = {
138338,
},
["召唤龟裂追踪者"] = {
138339,
306865,
},
["连环爆裂"] = {
192637,
199807,
199808,
355579,
428610,
428611,
1235052,
1235058,
},
["复生的赞达拉"] = {
138342,
},
["Item - Death Knight T15 DPS 2P Bonus"] = {
138343,
},
["赞达拉预言书"] = {
138344,
},
["雷电轰鸣"] = {
138345,
358638,
},
["神祇与妖魔"] = {
138346,
},
["Item - Death Knight T15 DPS 4P Bonus"] = {
138347,
},
["Item - Druid T15 Balance 2P Bonus"] = {
138348,
},
["Item - Druid T15 Balance 4P Bonus"] = {
138350,
},
["自然的优雅"] = {
450347,
},
["Item - Druid T15 Feral 2P Bonus"] = {
138352,
},
["Saurok Dead Aura"] = {
138353,
},
["No Skipping"] = {
138356,
},
["Item - Druid T15 Feral 4P Bonus"] = {
138357,
},
["Jump to Boss Platform"] = {
138359,
},
["Jump to Boss Platform Area Trigger"] = {
138360,
},
["召唤雷鹰"] = {
138363,
},
["Saurok Dead Aura Effect (2)"] = {
138364,
},
["Item - Hunter T15 2P Bonus"] = {
138365,
},
["Item - Hunter T15 4P Bonus"] = {
138367,
},
["插入魔古武器"] = {
138368,
},
["Item - Mage T15 4P Bonus"] = {
138376,
},
["Attack Unarmed"] = {
138377,
},
["Saurok Dead Aura Mark"] = {
138383,
},
["心能容量：4"] = {
138384,
},
["心能容量：8"] = {
138385,
},
["心能容量：36"] = {
138386,
},
["心能容量：100"] = {
138387,
},
["防护水晶"] = {
138388,
170920,
170923,
181073,
245842,
245844,
},
["坦克威胁倍增"] = {
138390,
},
["盛气凌人"] = {
138391,
371016,
},
["红色螳螂妖之翼"] = {
138392,
},
["蓝色螳螂妖之翼"] = {
138393,
},
["先祖伪装"] = {
138395,
},
["严重损毁"] = {
138400,
138409,
},
["Durumu Platform Maze -aktest"] = {
138402,
},
["Whole Room Slice Whole Slice -aktest"] = {
138403,
},
["召唤陶矢"] = {
138405,
138944,
302853,
},
["Force Player to Jump to Boss Platform"] = {
138406,
},
["Summon Taoshi Aura"] = {
138407,
},
["潜行生成技能"] = {
138416,
},
["克洛斯的信心"] = {
138422,
},
["Whole Room Slice Whole Slice -aktest B"] = {
138428,
},
["Whole Room Slice Whole Slice -aktest C"] = {
138429,
},
["Alliance Exalted Event - Lightning Beam"] = {
138431,
},
["无情猛击"] = {
138433,
340224,
340226,
340228,
340236,
340240,
},
["穿配箭袋"] = {
138441,
},
["Hotfix 138442"] = {
138442,
},
["群魔乱舞"] = {
138444,
138445,
},
["Podling Carry Meat"] = {
138446,
},
["急速链接"] = {
138451,
138452,
138453,
},
["跷跷板"] = {
138455,
139997,
142096,
144323,
144390,
},
["Forge Fire Summon Controller"] = {
138456,
},
["Forge Fire Wave Summon"] = {
138457,
},
["Forge Fire Wave Visual"] = {
138462,
},
["Forge Fire Wave Periodic"] = {
138463,
},
["熔炉火焰"] = {
138468,
325694,
325702,
325719,
},
["坚强意志"] = {
138472,
},
["Periodic Stealth Trigger"] = {
138474,
},
["乱牙之咬"] = {
138479,
138481,
},
["猩红追击"] = {
138480,
138541,
},
["猩红追击（慢速）"] = {
138482,
},
["黑暗灵魂"] = {
138483,
206227,
},
["猩红追击（中速）"] = {
138484,
},
["引导流沙"] = {
138488,
},
["沙地"] = {
138495,
},
["蜥蜴人皮肤"] = {
138496,
},
["电压裂隙"] = {
138507,
138508,
},
["Internal Maze Test Slice 11 [DNT]"] = {
138520,
},
["风暴之息"] = {
138573,
139613,
},
["Rare Chest Tracking Quest"] = {
138542,
},
["Rare Boss Tracking Quest"] = {
138543,
},
["猩红追击（快速）"] = {
138544,
},
["跳跃侦测"] = {
138546,
138552,
138567,
},
["Start P3"] = {
138547,
177489,
},
["身缠镣铐"] = {
138549,
},
["Ball and Chain Visual"] = {
138551,
},
["爆燃灰烬"] = {
377469,
377473,
377477,
377519,
377531,
1243634,
},
["Summon Ball and Chain"] = {
138570,
},
["Splash Aura High"] = {
138581,
},
["Splash Aura Low"] = {
138582,
},
["魁麟皮靴"] = {
138589,
},
["魁麟皮盔"] = {
138590,
},
["恐惧行者战靴"] = {
138591,
},
["恐惧行者头盔"] = {
138592,
},
["护灵者护足"] = {
138593,
},
["护灵者头盔"] = {
138594,
},
["云龙战靴"] = {
138595,
},
["云龙头盔"] = {
138596,
},
["落花软鞋"] = {
138597,
},
["落花风帽"] = {
138598,
},
["落花便鞋"] = {
138599,
},
["落花兜帽"] = {
138600,
},
["传送到猎天号"] = {
138623,
237605,
},
["天界咆哮"] = {
138624,
},
["传送到搏击竞技场"] = {
138625,
},
["Rare Boss War Effort Progress"] = {
138626,
138635,
},
["骚扰"] = {
240584,
259126,
373493,
},
["星界防御"] = {
138630,
},
["夺日者勇士"] = {
138631,
},
["致命猛踢"] = {
138632,
},
["Rare Boss War Effort Forcecast"] = {
138633,
},
["天界风暴"] = {
138634,
198053,
},
["心能虹吸"] = {
138644,
315394,
316787,
317926,
317944,
319620,
319625,
320419,
321114,
321116,
327617,
328195,
329391,
334256,
334848,
334870,
334924,
334925,
334930,
348285,
348290,
350074,
351938,
352908,
354279,
},
["雪怒之赐：敏捷"] = {
138645,
138855,
},
["复活纳拉克"] = {
138648,
},
["Launch Riding Quest"] = {
138654,
},
["Charge Impact"] = {
138661,
138847,
},
["陶矢跳上船"] = {
138663,
},
["Rare Boss Kill Tracker Aura"] = {
138665,
},
["Rare Chest Opened Tracker Aura"] = {
138666,
},
["神圣回复之环"] = {
138667,
},
["黑暗割裂"] = {
138677,
},
["取消霜寒彗星"] = {
138679,
},
["土之冲击"] = {
148105,
},
["超光速"] = {
138699,
},
["强度激增"] = {
138702,
472304,
},
["疾如风"] = {
138703,
},
["Gara'jal Spawn"] = {
138705,
},
["引导施法"] = {
138709,
},
["奥术超载"] = {
138715,
388284,
388291,
409022,
1220511,
},
["旋风拳"] = {
138717,
},
["Summon Sentry Laser Bunny"] = {
138722,
139807,
157611,
232175,
298202,
401086,
405427,
},
["召唤星群"] = {
138723,
138940,
},
["生命之血"] = {
274418,
274419,
274420,
386646,
386647,
1264296,
},
["Shadowy Minion Controller Spawn"] = {
138726,
},
["全力之击"] = {
138729,
138734,
339318,
339319,
},
["召唤暗影爪牙"] = {
138730,
},
["刀刃"] = {
138737,
},
["召唤末日领主"] = {
181281,
},
["雷纳塔基之刃"] = {
138756,
},
["狂怒之羽"] = {
138759,
},
["Custom - Permanent Feign Death"] = {
138767,
192921,
},
["三角冲锋"] = {
138769,
138777,
255002,
255005,
260611,
260612,
},
["强化魔像"] = {
138780,
286256,
},
["乌苏雷之闪电"] = {
138786,
},
["掌炉者之斧"] = {
138791,
},
["Generic Test Spell (DLA)"] = {
138800,
},
["召唤复仇天使"] = {
138808,
},
["Despawn Sentry Laser Bunny"] = {
138809,
139811,
157612,
298244,
},
["岗哨光束"] = {
138812,
139810,
157549,
157618,
232160,
232180,
232415,
232421,
286703,
298245,
310986,
401089,
1277013,
},
["邪能烈焰之息"] = {
138813,
1216514,
},
["传送门效果：影踪卫戍营"] = {
138816,
138819,
},
["防空冲击"] = {
138828,
237352,
},
["恶魔虹吸"] = {
138829,
},
["肯瑞托防空结界"] = {
138830,
237350,
},
["黏性迷雾"] = {
138833,
},
["Feed Pool Spawn Spell"] = {
138854,
139284,
},
["被发现了！"] = {
138857,
138954,
139809,
201935,
225488,
241829,
264786,
264798,
271247,
273372,
335900,
335970,
441129,
461539,
1258376,
},
["杀死多哈曼"] = {
138859,
},
["能量血脉"] = {
138864,
},
["恶魔之血药剂"] = {
138866,
},
["重生的黑色位面战斧"] = {
138878,
},
["重生的月牙屠斧"] = {
138879,
},
["重生的邪恶位面战斧"] = {
138880,
},
["重生的血月"] = {
138881,
},
["重生的惊雷"] = {
138884,
},
["重生的巨龙之喉"] = {
138885,
},
["重生的巨龙之击"] = {
138886,
},
["重生的风暴使者"] = {
138887,
},
["重生的光芒卫士"] = {
138890,
},
["重生的狮心圣剑"] = {
138891,
},
["重生的光芒之怒"] = {
138892,
},
["重生的狮心斩杀者"] = {
138893,
},
["多思之息"] = {
138898,
},
["神圣壁垒"] = {
138901,
138902,
394101,
},
["Feed Jumps Down to Hatchling"] = {
138904,
},
["Jump to Target Above Hatchling, Drop"] = {
138907,
},
["Beam to Jump Target (Non-Hatchling)"] = {
138914,
},
["Beam to Jump Target (Hatchling)"] = {
138915,
},
["Thunder Pterodactyl State"] = {
138917,
},
["Feed Appearance Spell (Alternate Color)"] = {
138918,
},
["燃烧精华"] = {
160211,
},
["成功！"] = {
138930,
287004,
},
["失败！"] = {
138933,
287005,
1227455,
},
["星辰猛击"] = {
138935,
372283,
},
["召唤安东尼达斯之杖"] = {
138936,
},
["致命巫毒侏儒"] = {
138941,
},
["Alliance Exalted Event - Lightning Beam - 02"] = {
138943,
},
["Summon Taoshi Maintain Aura"] = {
138945,
},
["Summon Taoshi Area Trigger Aura"] = {
138946,
},
["偃旗息鼓"] = {
138949,
},
["被攻击的玩家"] = {
138952,
},
["黑暗之噬"] = {
138956,
357124,
440266,
},
["赞达拉之火"] = {
138958,
},
["赞达拉战士"] = {
138960,
},
["制作野生雷霆飞翼雏龙物品"] = {
138961,
},
["祖达萨的祝福"] = {
138967,
},
["升腾之风"] = {
138973,
},
["Meter Visual Level 2 (45s)"] = {
138974,
},
["Meter Visual Level 3 (45s)"] = {
138975,
},
["灵魂壁障"] = {
187603,
333856,
1265924,
},
["场景战役任务：山怖之死"] = {
138980,
139371,
},
["Lightning Charged - State"] = {
138981,
},
["掌炉者之锤"] = {
138982,
},
["掌炉者之杖"] = {
138983,
},
["Securing A Future - Abandon - Clean-Up"] = {
138984,
},
["旋转气流"] = {
138986,
198371,
198409,
},
["Crane Rush Temp"] = {
138987,
},
["Lightning - State"] = {
138988,
},
["雷霆熔炼"] = {
138992,
},
["复制光束"] = {
139001,
},
["北区象限"] = {
139006,
},
["东区象限"] = {
139007,
},
["南区象限"] = {
139008,
},
["西区象限"] = {
139009,
},
["蹲伏"] = {
139014,
},
["升空"] = {
374763,
383363,
384752,
404191,
1227919,
},
["召唤吉安娜"] = {
139026,
139027,
139720,
298088,
302560,
302561,
302909,
302911,
356714,
},
["安东尼达斯的风暴之杖"] = {
139030,
},
["饱餐一顿"] = {
214573,
214574,
230102,
230103,
230104,
230105,
},
["召唤精华"] = {
139040,
},
["星界位面"] = {
139041,
139050,
},
["召唤星界位面"] = {
139043,
},
["变脸"] = {
139044,
},
["PvE Choice Tracking Quest"] = {
139045,
139047,
},
["PvP Choice Tracking Quest"] = {
139046,
139048,
},
["Launch PvE/PvP Choice"] = {
139049,
139861,
140461,
140462,
140463,
140464,
140465,
140466,
},
["面对玩家"] = {
139053,
139359,
},
["失败：炽燃余烬"] = {
139054,
},
["失败：冻结之血"] = {
139055,
},
["失败：风暴雷云"] = {
139056,
},
["失败：冻结！"] = {
139057,
},
["失败：旋转狂风"] = {
139058,
},
["检测：风暴雷云"] = {
139061,
},
["检测：冻结！"] = {
139062,
},
["检测：旋转狂风"] = {
139063,
},
["检测：冻结之血"] = {
139064,
},
["检测：炽燃余烬"] = {
139065,
},
["清除败绩"] = {
139066,
},
["坚定不移"] = {
139068,
1227626,
},
["腐化心能"] = {
139071,
348743,
},
["腐化生命"] = {
139072,
},
["Durumu Has Eye Passenger 1"] = {
139079,
},
["Durumu Has Eye Passenger 2"] = {
139080,
},
["Durumu Has Eye Passenger 3"] = {
139081,
},
["Durumu Has Eye Passenger 4"] = {
139082,
},
["Durumu Has Eye Passenger 5"] = {
139083,
},
["Durumu Has Eye Passenger 6"] = {
139084,
},
["Durumu Has Eye Passenger 7"] = {
139085,
},
["Durumu Has Eye Passenger 8"] = {
139086,
},
["杜鲁姆刷新法术"] = {
139089,
},
["Save IDs"] = {
139101,
},
["刺心之匕"] = {
139108,
},
["血腥撕咬"] = {
139113,
},
["雷霆之赐"] = {
139118,
139119,
},
["猛虎扑食"] = {
139122,
139135,
},
["召唤飞翼龙"] = {
139123,
140389,
},
["星界耐力"] = {
139127,
},
["Loot Room Key Tracking Quest"] = {
139131,
},
["Wall Scene Completion"] = {
139132,
},
["神机妙算"] = {
391151,
},
["Electrical Storm Pre-Target"] = {
139137,
},
["Orange Fog Beast Invisibility"] = {
139143,
},
["Thunderwing Captured Tracking Quest"] = {
139145,
},
["喷水口"] = {
139149,
139158,
139159,
139165,
140809,
},
["Purple Fog Beast Invisibility"] = {
139150,
},
["Green Fog Beast Invisibility"] = {
139151,
},
["发现"] = {
139152,
187531,
256799,
256800,
285810,
317965,
317966,
317967,
317968,
317969,
317970,
317973,
317974,
317975,
318013,
318014,
318039,
318040,
},
["召唤橙色雾行兽"] = {
139154,
},
["召唤紫色雾行兽"] = {
139155,
},
["召唤绿色雾行兽"] = {
139156,
},
["立正"] = {
139164,
241457,
474053,
},
["温和，但坚定"] = {
139168,
289547,
},
["残暴之眼"] = {
139170,
},
["安度因的断腿"] = {
139175,
},
["大钟摇荡"] = {
139179,
},
["传递"] = {
139183,
289552,
},
["晶化护盾"] = {
300620,
},
["电极"] = {
139187,
},
["永恒放逐"] = {
215976,
},
["空中跳跃"] = {
139191,
139194,
231167,
231168,
231173,
231179,
},
["接球"] = {
139193,
},
["5.2 Treasure Room Access"] = {
139199,
},
["蓝光追踪"] = {
139202,
},
["红光追踪"] = {
139204,
},
["神灵之印"] = {
139212,
295973,
},
["血池"] = {
139219,
146012,
251781,
251782,
252019,
252024,
291535,
398919,
},
["血滴"] = {
139221,
139222,
146011,
151039,
151040,
195601,
277982,
278059,
},
["抛球得分"] = {
139224,
},
["Clear Quest (Dominance Offensive I)"] = {
139225,
},
["神灵之光"] = {
286235,
},
["巨魔幻象"] = {
139229,
},
["不破之盾"] = {
139230,
},
["Zandalari Eyeball Cosmetic"] = {
139232,
},
["上楼见拉希奥"] = {
139244,
},
["周期性嘲讽目标"] = {
139245,
},
["See Guards Upstairs"] = {
139246,
},
["来抓我呀"] = {
139247,
},
["触地"] = {
139252,
194899,
},
["Clear Quest (Operation Shieldwall I)"] = {
139253,
},
["飞蛋"] = {
139254,
},
["飞蛋B"] = {
139255,
},
["Clear Quest (Golden Lotus I)"] = {
139256,
},
["Clear Quest (Shado-Pan I)"] = {
139257,
},
["Clear Quest (August Celestials I)"] = {
139258,
},
["Clear Quest (The Klaxxi I)"] = {
139259,
},
["碎脊"] = {
139260,
302288,
},
["Ritualist Death VO"] = {
139263,
},
["防止坠落伤害"] = {
139265,
355024,
},
["熔炉"] = {
139266,
294996,
},
["Prevent Fall Damage Area Trigger"] = {
139268,
},
["守门人的宝珠"] = {
140690,
},
["暴风之锤"] = {
139275,
222897,
259870,
},
["Kneeling Cosmetic"] = {
139276,
},
["力场"] = {
139277,
},
["Trigger Sunreaver Captive"] = {
139287,
},
["肯瑞托的禁锢"] = {
139288,
},
["夺日者的禁锢"] = {
139289,
},
["Trigger Kirin Tor Captive"] = {
139290,
},
["Summon Fishing Target Bunny"] = {
139291,
},
["月光尘"] = {
139292,
},
["Summon Ice Wall Collision"] = {
139293,
},
["打砸抢奖励！"] = {
139294,
},
["吞噬污泥"] = {
139297,
},
["Set Horde/Alliance Flag"] = {
139299,
},
["召唤拉希奥雏龙"] = {
139300,
},
["Tenwu Exit Triggered Credit"] = {
139303,
},
["召唤银色盟约角鹰兽"] = {
139308,
},
["狂乱吞噬"] = {
139311,
139313,
},
["珍贵的赞达拉花瓶"] = {
139329,
},
["Training Dummy Cosmetic Mask"] = {
139339,
},
["坠落花瓶爆炸"] = {
139346,
},
["Thunder Smash Dummy"] = {
139357,
},
["幽魂灯笼"] = {
139364,
},
["净化克萨雷斯"] = {
139366,
},
["玉珑的虹吸精华"] = {
139369,
},
["雪怒的虹吸精华"] = {
139372,
},
["砮皂的虹吸精华"] = {
139373,
},
["赤精的虹吸精华"] = {
139374,
},
["Summon Wrathion Intro"] = {
139384,
},
["兽性怒吼"] = {
139385,
225393,
225395,
396991,
},
["Event Cleanup"] = {
139386,
140001,
140098,
140132,
140266,
142542,
146711,
},
["闪光翠绿肺鱼鱼苗"] = {
139387,
},
["Player Kill Handler"] = {
139389,
},
["Player Kill Credit"] = {
139390,
283324,
283326,
316669,
},
["捕鱼木筏"] = {
139391,
},
["渔业炸弹"] = {
139392,
206417,
206419,
206421,
206422,
206423,
206425,
},
["Thunder Forge Buff"] = {
139401,
139431,
},
["狂怒之潮"] = {
139402,
139404,
139424,
139427,
},
["Thunder Forge Buff Periodic"] = {
139422,
},
["狂热火焰全面引导"] = {
139426,
},
["传送门效果：紫罗兰高地"] = {
139428,
},
["狂热火焰之球"] = {
139433,
},
["Wild Fire Balls Impact"] = {
139435,
},
["传送门效果：寻晨者海角"] = {
139436,
},
["狂热冰霜全面引导"] = {
139439,
},
["狂热冰霜之球"] = {
139440,
},
["Wild Frost Balls Impact"] = {
139441,
},
["流星风暴"] = {
139443,
139447,
248333,
248334,
248335,
1240262,
},
["召唤悟道者伏兵"] = {
139446,
},
["GT to Taran Zhu"] = {
139449,
},
["GT to Taoshi"] = {
139450,
},
["GT to Lor'themar"] = {
139451,
},
["狂热毒素全面引导"] = {
139452,
},
["狂热奥术全面引导"] = {
139453,
},
["狂热火焰定向引导"] = {
139454,
},
["狂热火焰准备定向引导"] = {
139455,
},
["Horde Shipyard Scenario Breadcrumb"] = {
139457,
},
["骑乘恐龙"] = {
139460,
},
["Launch Alliance Panda Riding Quest"] = {
139471,
},
["Launch Blood Elf Riding Quest"] = {
139472,
},
["Launch Draenei Riding Quest"] = {
139473,
139486,
},
["Launch Dwarf Riding Quest"] = {
139474,
},
["Launch Gnome Riding Quest"] = {
139475,
},
["Launch Goblin Riding Quest"] = {
139476,
},
["Launch Horde Pandaren Riding Quest"] = {
139478,
},
["Launch Human Riding Quest"] = {
139479,
},
["Launch Night Elf Riding Quest"] = {
139480,
},
["Launch Orc Riding Quest"] = {
139481,
},
["Launch Tauren Riding Quest"] = {
139482,
},
["Launch Troll Riding Quest"] = {
139483,
},
["Launch Undead Riding Quest"] = {
139484,
},
["黑暗风暴"] = {
139485,
154929,
154930,
211033,
211038,
211049,
211124,
252861,
},
["催眠粉尘"] = {
204952,
204953,
204955,
204958,
},
["冰霜符文陷阱"] = {
140485,
},
["狂热冰霜定向引导"] = {
139500,
},
["狂热冰霜准备定向引导"] = {
139501,
},
["狂热毒素之球"] = {
139504,
},
["被裹住"] = {
139506,
260791,
287444,
287446,
287455,
287457,
452075,
453474,
453475,
455508,
455509,
455518,
455519,
1304384,
},
["Wild Poison Balls Impact"] = {
139507,
},
["狂热毒素定向引导"] = {
139509,
},
["狂热毒素准备定向引导"] = {
139510,
},
["腥风血雨"] = {
139512,
139514,
274802,
274804,
304584,
},
["狂热奥术之球"] = {
139513,
},
["Wild Arcane Balls Impact"] = {
139515,
},
["狂热奥术定向引导"] = {
139517,
},
["狂热奥术准备定向引导"] = {
139518,
},
["失窃的竹筏"] = {
139520,
},
["Flavor Event Tracking Aura"] = {
139521,
},
["Play Event if Eligible"] = {
139523,
},
["Play Event after turning in Reputation Quest"] = {
139524,
},
["悟道者印记"] = {
139533,
},
["Spellblade Area Trigger"] = {
139534,
},
["激活序列"] = {
139537,
},
["守门人虎申沉睡"] = {
139538,
},
["Launch Horde Flying Quest"] = {
139539,
410195,
},
["Launch Alliance Flying Quest"] = {
139540,
410196,
},
["Launch Flying Quest"] = {
139541,
410194,
},
["绳降引导"] = {
139542,
},
["悟道者绳降"] = {
139543,
},
["痛苦之源"] = {
304937,
},
["阿尔图克拉的闪电球"] = {
139562,
},
["面朝载具"] = {
139563,
},
["Alliance Shipyard Scenario Breadcrumb"] = {
139566,
},
["GT to Jaina"] = {
139567,
},
["连击点数延时"] = {
139569,
},
["Shipyard Scenario Credit"] = {
139572,
},
["To the Skies Credit"] = {
139573,
},
["Warlord Teng Credit"] = {
139575,
},
["Electromancer Ju'le Credit"] = {
139576,
},
["Incomplete Drakkari Colossus Credit"] = {
139577,
},
["场景战役任务：突袭绍尔马拉"] = {
139581,
},
["墨格瑞拉的元素之血"] = {
139586,
139587,
139588,
139589,
},
["Ping Al'Chukla"] = {
139591,
},
["夺日者先锋军之怒"] = {
139592,
},
["肯瑞托远征军之怒"] = {
139593,
},
["Set Health to Demon Creator Health"] = {
139615,
},
["锁链扫击"] = {
139629,
139630,
139632,
139634,
},
["锁链拖拽"] = {
139635,
139636,
139637,
154186,
158414,
163007,
167241,
167283,
174034,
175022,
177379,
178081,
180880,
182119,
182122,
190344,
252070,
},
["5.2 Intro Quest - Horde"] = {
139638,
},
["5.2 Intro Quest - Alliance"] = {
139640,
},
["锁链捆缚"] = {
139642,
139643,
139886,
},
["阿尔图克拉的闪电拳"] = {
139644,
},
["热能坍缩"] = {
139645,
139911,
139970,
},
["Horridon Loot"] = {
139659,
},
["Zandalari Troll Council Loot"] = {
139661,
},
["Tortos Loot"] = {
139662,
},
["Magaera Loot"] = {
139663,
},
["Ji'kun, the Ancient Mother Loot"] = {
139664,
},
["Durumu the Forgotten Loot"] = {
139665,
},
["Primordious Loot"] = {
139666,
},
["Dark Animus Loot"] = {
139667,
},
["Ra-den Loot"] = {
139668,
},
["Iron Qon Loot"] = {
139669,
},
["The Empyreal Queens Loot"] = {
139670,
},
["Lei Shen, The Thunder King Loot"] = {
139671,
},
["Jin'rokh the Breaker Loot"] = {
139673,
},
["Jin'rokh the Breaker Bonus"] = {
139674,
},
["Horridon Bonus"] = {
139677,
},
["Zandalari Troll Council Bonus"] = {
139679,
},
["Tortos Bonus"] = {
139680,
},
["Magaera Bonus"] = {
139682,
},
["风暴吸引"] = {
139925,
},
["Ji'kun, the Ancient Mother  Bonus"] = {
139684,
},
["先祖降临"] = {
139685,
},
["Durumu the Forgotten Bonus"] = {
139686,
},
["Primordious Bonus"] = {
139687,
},
["Dark Animus Bonus"] = {
139688,
},
["Iron Qon Bonus"] = {
139689,
},
["The Empyreal Queens Bonus"] = {
139690,
},
["Lei Shen, The Thunder King Bonus"] = {
139691,
},
["Ra-den Bonus"] = {
139692,
},
["Oondasta Loot"] = {
139694,
140807,
},
["初级奥术飞弹"] = {
139695,
},
["投掷长枪"] = {
139696,
139697,
139698,
238675,
316779,
1231875,
},
["Jin'rokh the Breaker - LFR Rep Gain"] = {
139699,
},
["Horridon - LFR Rep Gain"] = {
139700,
},
["Zandalari Troll Council - LFR Rep Gain"] = {
139701,
},
["Tortos - LFR Rep Gain"] = {
139702,
},
["Magaera - LFR Rep Gain"] = {
139703,
},
["Ji'kun, the Ancient Mother - LFR Rep Gain"] = {
139704,
},
["Durumu the Forgotten - LFR Rep Gain"] = {
139705,
},
["Primordious - LFR Rep Gain"] = {
139706,
},
["Dark Animus - LFR Rep Gain"] = {
139708,
},
["Iron Qon - LFR Rep Gain"] = {
139709,
},
["The Empyreal Queens - LFR Rep Gain"] = {
139710,
},
["Lei Shen, The Thunder King - LFR Rep Gain"] = {
139711,
},
["变体站立"] = {
139716,
139717,
139719,
},
["召唤温蕾萨"] = {
139722,
139725,
},
["召唤艾尔希娅"] = {
139726,
139727,
},
["召唤兽人步兵"] = {
139728,
269197,
},
["召唤人类农夫"] = {
139729,
},
["召唤赤精的弟子"] = {
139731,
},
["努力挣脱"] = {
139732,
},
["召唤影踪派"] = {
139733,
},
["召唤卡拉克西"] = {
139734,
},
["召唤装满的箱子"] = {
139735,
},
["携带箱子"] = {
139737,
139738,
139739,
139740,
139741,
144392,
144394,
153899,
167539,
168204,
227358,
261780,
263771,
279671,
280147,
282973,
290580,
299356,
313797,
372485,
373664,
377278,
377279,
382644,
390430,
390904,
399082,
407149,
407964,
427283,
454194,
457128,
457394,
470659,
470660,
1229166,
},
["场景战役任务：直冲云霄！"] = {
139742,
139743,
},
["练习图纸：幽冥铁插针"] = {
139745,
},
["练习图纸：简易餐具"] = {
139746,
},
["练习图纸：幽冥铁炒锅"] = {
139747,
},
["练习图纸：幽冥铁勺子"] = {
139748,
},
["练习图纸：幽冥铁烧火棍"] = {
139749,
},
["练习图纸：幽冥铁钩子"] = {
139750,
},
["练习图纸：幽冥铁刮刀"] = {
139751,
},
["练习图纸：装饰汤匙"] = {
139753,
},
["练习图纸：幽冥铁铲子"] = {
139754,
},
["练习图纸：幽冥铁缝针"] = {
139755,
},
["练习图纸：幽冥铁大桶"] = {
139756,
},
["练习图纸：幽冥铁锯子"] = {
139757,
},
["练习图纸：幽冥铁铁丝"] = {
139759,
},
["练习图纸：幽冥铁坩埚"] = {
139760,
},
["练习图纸：幽冥铁杯子"] = {
139761,
},
["练习图纸：幽冥铁大碗"] = {
139762,
},
["练习图纸：幽冥铁铃铛"] = {
139763,
},
["练习图纸：幽冥铁箱子"] = {
139764,
},
["投掷鱼腥药水"] = {
139768,
},
["星辰打击"] = {
139772,
139774,
139788,
139789,
139790,
},
["螳螂妖帝国旗帜"] = {
139773,
139776,
},
["古代树脂采集器"] = {
139779,
},
["螳螂塑像"] = {
139780,
},
["失效的声波信标"] = {
139781,
},
["英杰残骸"] = {
139782,
},
["螳螂妖灯笼"] = {
139783,
},
["花粉采集器"] = {
139784,
},
["凯帕树脂容器"] = {
139785,
},
["螳螂妖掠天弯刀"] = {
139786,
},
["音波发生器"] = {
139787,
},
["夺宝！"] = {
139792,
303778,
},
["Statue Chest Summon"] = {
139793,
},
["狂野重击"] = {
139795,
139796,
139797,
},
["火焰地砖"] = {
250450,
},
["云雾地砖"] = {
139800,
250459,
330751,
},
["闪电地砖"] = {
250456,
},
["箭矢地砖"] = {
139802,
298296,
},
["拿上战利品赶紧跑！"] = {
139812,
},
["Saurok Treasure Summon"] = {
139813,
},
["胜利怒吼"] = {
139815,
140920,
140921,
203712,
354405,
},
["酝酿中的腐化"] = {
139825,
},
["苦痛与心能"] = {
139826,
},
["邪恶的曹卓"] = {
139827,
},
["石落人亡"] = {
139828,
},
["雷电之王的眼线"] = {
139829,
},
["力压暴风雨"] = {
139830,
},
["皇后的安魂曲"] = {
139831,
},
["粘液"] = {
139833,
},
["冰霜之拳"] = {
139837,
},
["寒冰洪流"] = {
139857,
139866,
139870,
139890,
140213,
},
["呼风唤雨"] = {
139871,
},
["Player Farm - Summon Squatting Virmen (Stunned)"] = {
139879,
},
["Mod Scale -10% [DNT]"] = {
139880,
},
["好疼！"] = {
139882,
},
["降低爆击伤害"] = {
139883,
},
["Increased PVP Power (2H PVP Weapon Budget) Tyrannical Elite"] = {
139891,
},
["Master Plow Effect - Occupied Soil"] = {
139892,
},
["Player Farm - Criteria Debug - 00 All Occupied Soil"] = {
139893,
},
["热能打击"] = {
139894,
},
["Player Farm - Reverse Cast Summon Squatting Virmen (Stunned)"] = {
139896,
},
["Virmen Dust Puff"] = {
139897,
},
["Player Farm - Summoned Demon Aura Removed"] = {
139905,
},
["Player Farm - Occupied Soil Ping (Stunned)"] = {
139906,
},
["Weekly 5-Man Boss Tracking Quest"] = {
139912,
},
["热动力学"] = {
139913,
},
["[DND] Pierre"] = {
139915,
},
["召唤农夫老愚"] = {
139916,
},
["热能膨胀"] = {
139917,
},
["[DND] Pierre 1"] = {
139918,
},
["[DND] Pierre 2"] = {
139920,
},
["[DND] Summon Basic Campfire - Pierre"] = {
139929,
},
["[DND] Despawn Basic Campfire - Pierre"] = {
139930,
},
["Intro Scene Prevention Aura"] = {
139935,
},
["九头蛇狂乱"] = {
139942,
},
["Summon Stern Eye Wrapper [DNT]"] = {
139946,
},
["Anim Replacement: Swim/Fly -> Walk"] = {
139950,
},
["左边击退"] = {
139953,
},
["右边击退"] = {
139954,
},
["Timed Run Started Spell"] = {
139955,
},
["Thunder Forged Spear Cosmetic Sparkles"] = {
139956,
},
["强化闪电长枪"] = {
139959,
},
["Hozen Faction Set, Hated"] = {
139962,
},
["Dest Facing Targeting Primer"] = {
139985,
},
["在石匠之愚见到安度因的手杖"] = {
139988,
},
["去石匠之愚见安度因"] = {
139989,
},
["召唤汲能煞魔"] = {
139990,
},
["Mason's Folly Finale Event"] = {
139999,
},
["握住闪电长枪"] = {
140004,
},
["Scenario Completion Blackout Aura"] = {
140005,
},
["召唤盗宝蜥蜴人"] = {
140008,
},
["突然，一个盗宝蜥蜴人！"] = {
140009,
},
["永恒沉睡"] = {
140011,
339372,
},
["闪电长枪打击"] = {
140012,
},
["Al'chukla Credit"] = {
140015,
},
["闪电长枪入鞘"] = {
140017,
},
["充能光束（右手）"] = {
140020,
},
["沉重锁链"] = {
140030,
140032,
218597,
299059,
340100,
},
["Pet Saver Aura"] = {
140033,
145318,
},
["Ji-Kun Pet Saver Area Triggers [DNT]"] = {
140035,
140037,
},
["Clear Phase"] = {
140038,
},
["错乱的奥术增幅器"] = {
140042,
},
["闪电之树打击"] = {
140043,
},
["燃烬储备"] = {
140053,
},
["召唤玩家坐骑"] = {
140056,
140093,
140119,
140126,
},
["传送到雷神岛"] = {
140059,
140125,
},
["族群领袖"] = {
140070,
197080,
},
["传送到墓地"] = {
140072,
},
["Crown of Heaven Creation"] = {
140073,
},
["放弃任务链"] = {
140078,
},
["灼热飞弹"] = {
140083,
},
["左端击退"] = {
140085,
},
["右端击退"] = {
140086,
},
["任务链保护"] = {
140089,
140792,
},
["Summon Boardgame Event Bunny"] = {
140091,
},
["感染之爪"] = {
140094,
150373,
158498,
432550,
1241792,
},
["Stairway Action Trigger Delay"] = {
140096,
},
["Summon Intro Scene"] = {
140097,
140130,
142541,
146710,
},
["Thunder Forged Spear Cosmetic (Lightning Strikes)"] = {
140100,
},
["上楼见安度因"] = {
140104,
},
["赞达拉之怒"] = {
140108,
},
["双管齐下"] = {
140112,
},
["邪能"] = {
140116,
140135,
140136,
140137,
140141,
140159,
140160,
140161,
140163,
140164,
234424,
237291,
237760,
},
["屏障姿态"] = {
140117,
},
["自曝"] = {
140131,
140133,
},
["虚空浮龙生成"] = {
140151,
},
["召唤赞达拉骑手"] = {
140153,
},
["Force Cast - Summon Zandalari Rider"] = {
140155,
},
["射击 - 赞达拉坐骑"] = {
140157,
},
["射击 - 赞达拉巨魔"] = {
140158,
},
["练习图纸：幽冥铁凿子"] = {
140165,
},
["练习图纸：幽冥铁相框"] = {
140166,
},
["练习图纸：幽冥铁平底锅"] = {
140167,
},
["练习图纸：幽冥铁雕像"] = {
140168,
},
["Create Tile Trap Area Trigger"] = {
140170,
140786,
298298,
},
["Loot Room Completion Area"] = {
140172,
},
["Bonus Burial Trove Key"] = {
140174,
},
["制造山泽仪式石"] = {
140175,
},
["制造山泽仪式石计时器"] = {
140176,
},
["虚空之刺"] = {
211478,
246090,
},
["华丽毛皮背包"] = {
140185,
},
["Wrathion's Wings"] = {
140197,
140520,
},
["羁石诅咒"] = {
182131,
369365,
},
["风蚀"] = {
236494,
},
["Wrathion Comment"] = {
140214,
},
["轰鸣打击"] = {
140220,
140221,
140224,
140225,
},
["土崩瓦解"] = {
140222,
373935,
414552,
},
["闪电迸裂"] = {
140236,
140239,
140240,
140241,
140261,
},
["Zul'chaka Cosmetic"] = {
140237,
},
["Ra-den - LFR Rep Gain"] = {
140242,
},
["不朽之魂"] = {
140247,
},
["力量之潮"] = {
140254,
140256,
140259,
},
["Purple Fire Cosmetic"] = {
140255,
},
["窃取工坊报告"] = {
140260,
},
["AICast Stealing Workshop Orders"] = {
140262,
},
["Force Cast - Summon Elemental"] = {
140264,
},
["Summon Thunder King Finale"] = {
140265,
},
["直线射击"] = {
140267,
},
["Straight Shot Precast"] = {
140273,
},
["鲜血散射"] = {
140279,
},
["Player Targeted Fire Balls"] = {
140280,
},
["Player Targeted Frost Balls"] = {
140285,
},
["Player Targeted Poison Balls"] = {
140286,
},
["Player Targeted Arcane Balls"] = {
140287,
},
["肯瑞托信标"] = {
140292,
140294,
},
["骸骨翻滚"] = {
140293,
},
["夺日者信标"] = {
140297,
140298,
},
["Add to Participating Percentage"] = {
140302,
140303,
},
["Quest Turn-In Check"] = {
140304,
140305,
},
["被锁定"] = {
140306,
152838,
300212,
314731,
344767,
344768,
403749,
403778,
412447,
1299209,
1299211,
},
["阳炎猛击"] = {
140311,
},
["战术撤退"] = {
140312,
323757,
323758,
339651,
339654,
366866,
366869,
389688,
389890,
},
["旋转风暴"] = {
140313,
140314,
145286,
},
["圣光之潮"] = {
140330,
283587,
283590,
283598,
284530,
},
["Thunder Forge Charging"] = {
140334,
140487,
},
["Holding the Heart"] = {
140338,
},
["召唤陶矢的炸弹"] = {
140345,
},
["执盾强行"] = {
140347,
},
["无畏旋转"] = {
140349,
},
["冷静"] = {
140352,
},
["龟壳旋风"] = {
140356,
},
["Dead Leviathan Cosmetic"] = {
140359,
},
["奥术牵引"] = {
140360,
385351,
385353,
},
["Jump to Target"] = {
140361,
},
["Quest Bang for PvE vs. PvP Choice"] = {
140379,
},
["蛇沫之盾"] = {
140380,
},
["Thunder Forge Charge"] = {
140382,
140489,
},
["摧毁安东尼达斯之杖"] = {
140386,
},
["Trigger Iris Cinematic"] = {
140388,
},
["强力扫击"] = {
140390,
},
["传送到蜥蜴人孵化坑"] = {
140395,
},
["腐臭地震"] = {
140397,
140405,
140406,
140407,
},
["Straight Shot Missile"] = {
140399,
},
["魔暴龙的践踏"] = {
140409,
},
["魔暴龙的怒吼"] = {
140411,
},
["重力猛击"] = {
140412,
140413,
140420,
170607,
357096,
1297116,
1297117,
1310754,
1310755,
},
["神灵之力"] = {
140415,
140422,
},
["暴掠龙神灵"] = {
140417,
},
["反刍酸液"] = {
140427,
},
["唤醒醉鬼"] = {
140426,
},
["Update Auras"] = {
140428,
},
["昏阙"] = {
140430,
174794,
},
["宿醉"] = {
140432,
220404,
},
["复原"] = {
140435,
177928,
314597,
1231411,
1231418,
1248165,
},
["暗影之击"] = {
140437,
140438,
312845,
},
["消除非坦克类威胁"] = {
140440,
},
["被伏击"] = {
140447,
},
["摆脱"] = {
140448,
219109,
219111,
297284,
},
["邪恶喷吐"] = {
1286778,
1286869,
1286974,
},
["Summon Channel Target"] = {
140473,
},
["Pull Nearby Targets"] = {
140479,
},
["Cosmetic - Submerge Emerge"] = {
140483,
179813,
281455,
390806,
},
["Create Frozen Rune Trap Area Trigger"] = {
140484,
},
["关闭力场"] = {
140500,
},
["萎靡"] = {
140501,
},
["突变之池"] = {
140506,
},
["突变"] = {
143336,
},
["突变普利莫修斯"] = {
140509,
},
["血流之河"] = {
140526,
140550,
140556,
},
["绝杀"] = {
140531,
},
["钩锁"] = {
140542,
},
["灌能之斧"] = {
140543,
},
["变异畸体"] = {
140544,
},
["完全变异"] = {
140546,
},
["保存/解散宠物"] = {
140557,
290841,
},
["恢复宠物"] = {
140558,
161132,
},
["Break Player Targetting"] = {
140562,
},
["Thundering Throw"] = {
140567,
140594,
140597,
140605,
140606,
},
["克苏拉之触"] = {
140568,
},
["伊卡罗斯的教训"] = {
140571,
},
["Eternal Guardian Spawn"] = {
140577,
},
["Bell Channel"] = {
140579,
},
["Chat Bubble"] = {
140584,
140722,
156354,
382694,
382695,
},
["Sound Effect Aura 1"] = {
140585,
},
["Sound Effect Aura 2"] = {
140587,
},
["Sound Effect Aura 3"] = {
140588,
},
["Sound Effect Aura 4"] = {
140589,
},
["Sound Effect Aura 5"] = {
140590,
},
["Sound Effect Aura 6"] = {
140591,
},
["Dropped [DNT]"] = {
140593,
},
["真菌爆炸"] = {
140596,
1292177,
1305772,
1310992,
},
["茉艾拉的威仪"] = {
140602,
435177,
},
["Internal Maze Test CCW [DNT]"] = {
140603,
},
["Internal Maze Test CW [DNT]"] = {
140604,
},
["Reliquary Pick (Creature Visual)"] = {
140607,
},
["Generic Area Trigger (On Interact)"] = {
140610,
},
["Reliquary Pick (Create Area Trigger)"] = {
140611,
},
["页岩小蜘蛛"] = {
140616,
},
["水晶钩刺"] = {
140619,
},
["真菌孢子"] = {
140620,
174704,
174706,
443808,
},
["Activate Bell"] = {
140627,
},
["棕色螳螂妖之翼"] = {
140633,
},
["Zero Critical Strike Chance"] = {
140664,
},
["Cancel Scene Aura"] = {
140670,
},
["投掷钟乳石"] = {
140677,
},
["Flagquest The Mission"] = {
140698,
},
["晶化甲壳：临界值！"] = {
140701,
},
["Defending the Rift Kill Credit - backup"] = {
140705,
},
["全完变异"] = {
140706,
},
["引导风暴"] = {
140708,
167196,
289437,
470205,
},
["地精小队新兵"] = {
140713,
140714,
142021,
142022,
142783,
142784,
},
["查看托亚的聊天泡泡"] = {
140723,
},
["[DNT] Tell Feather to Loop Hold"] = {
140732,
},
["正确的饮用方式"] = {
140738,
},
["错误的饮用方式"] = {
140739,
},
["Mingus Actor Slain"] = {
140745,
},
["Face Player"] = {
140749,
279804,
},
["球目标"] = {
140770,
140771,
465285,
},
["Ping Quilen Statue Mount Bunny"] = {
140773,
},
["摧毁节杖"] = {
140783,
},
["Cancel Taoshi Aura on Demon Creator"] = {
140785,
},
["Feed Appearance Spell (Alternate Color) [DNT]"] = {
140788,
},
["Cancel Thunderous Innervation on Players"] = {
140791,
},
["Start Seek the Singal"] = {
140793,
},
["Dippy/Doopy Actor Slain"] = {
140796,
},
["Blessed Transformation Light"] = {
140799,
},
["Start Infiltrate the Temple"] = {
140802,
},
["Hexagon Area 01"] = {
140822,
},
["Hexagon Area 02"] = {
140823,
},
["Hexagon Area 03"] = {
140824,
},
["Hexagon Area 04"] = {
140825,
},
["Hexagon Area 05"] = {
140826,
},
["Hexagon Area 06"] = {
140827,
},
["Hexagon Master"] = {
140828,
},
["自动剧毒"] = {
140829,
},
["召唤剧毒"] = {
140830,
},
["恐怖剧毒"] = {
140831,
140999,
141000,
141002,
141007,
141012,
},
["死亡位面"] = {
140834,
140835,
140836,
140837,
140838,
157359,
415821,
},
["Internal Brawl Test"] = {
140840,
},
["精制恐怖角斗士的板鳞甲护胸"] = {
140841,
},
["精制恐怖角斗士的恐怖板甲护肩"] = {
140842,
},
["精制恐怖角斗士的恐怖板甲护腿"] = {
140843,
},
["精制恐怖角斗士的恐怖板甲头盔"] = {
140844,
},
["精制恐怖角斗士的恐怖板甲护手"] = {
140845,
},
["精制恐怖角斗士的恐怖板甲护胸"] = {
140846,
},
["静滞目光"] = {
140849,
143006,
},
["海克索斯骑乘"] = {
140850,
},
["[DNT] Durumu Entrance Stalker"] = {
140853,
},
["Teleport to Durumu [DNT]"] = {
140854,
},
["互殴"] = {
140858,
},
["左躲闪"] = {
140859,
},
["右躲闪"] = {
140860,
},
["后躲闪"] = {
140861,
},
["右钩拳"] = {
140862,
141100,
330264,
},
["我是噬人蛇"] = {
140864,
},
["噬人蛇增益"] = {
140865,
},
["Life Drain Warning[DNT]"] = {
140866,
},
["Extreme Hozen-Fu Effect"] = {
140872,
},
["回躲闪"] = {
140873,
},
["召唤泰塔尔载具"] = {
140875,
},
["联盟矿车"] = {
140876,
},
["空军上将罗杰斯脚本效果"] = {
140885,
},
["Ty'thar Death Prevention Aura"] = {
140887,
},
["嘿吼！"] = {
140889,
},
["引线"] = {
140896,
1264332,
1264335,
},
["MAZE STARTS HERE  - 1 [DNT]"] = {
140898,
},
["MAZE STARTS HERE  - 2 [DNT]"] = {
140899,
},
["MAZE STARTS HERE  - 3 [DNT]"] = {
140900,
},
["MAZE STARTS HERE  - 4 [DNT]"] = {
140901,
},
["MAZE STARTS HERE  - 5 [DNT]"] = {
140902,
},
["MAZE STARTS HERE  - 6 [DNT]"] = {
140903,
},
["MAZE STARTS HERE  - 7 [DNT]"] = {
140904,
},
["MAZE STARTS HERE  - 8 [DNT]"] = {
140905,
},
["MAZE STARTS HERE  - 9 [DNT]"] = {
140906,
},
["MAZE STARTS HERE  - 10 [DNT]"] = {
140907,
},
["MAZE STARTS HERE  - 11 [DNT]"] = {
140908,
},
["MAZE STARTS HERE  - 12 [DNT]"] = {
140909,
},
["MAZE STARTS HERE  - 13 [DNT]"] = {
140910,
},
["MAZE STARTS HERE  - Collected [DNT]"] = {
140911,
},
["部署炸弹箱"] = {
140912,
},
["击倒！"] = {
140913,
},
["站起"] = {
140915,
},
["点燃引线"] = {
140918,
142072,
268412,
280513,
428464,
441545,
},
["紧闭的大门"] = {
140923,
},
["Relog Catcher"] = {
140925,
},
["Test Cone Spell"] = {
140927,
},
["Seal Door Channel"] = {
140929,
},
["倒下"] = {
140936,
},
["召唤恐角之魂"] = {
140945,
140947,
},
["恐怖凝视"] = {
140946,
},
["脆弱链接"] = {
140948,
140949,
},
["幸运符"] = {
140971,
},
["佩戴"] = {
140957,
},
["投掷幸运符"] = {
140962,
},
["召唤幸运符"] = {
140964,
},
["投掷厄运符"] = {
140967,
},
["召唤厄运符"] = {
140968,
},
["投掷幸运(厄运)符"] = {
140969,
},
["厄运符"] = {
140975,
},
["Corrupt Goblin"] = {
140980,
143386,
},
["扫把星咏叹调"] = {
140986,
},
["Npc Join Player Party Test Spell (Internal Only)"] = {
140989,
},
["Smallest Bomb Slain"] = {
140992,
},
["Durumu Eye Trail - Orange [DNT]"] = {
141006,
},
["Durumu Eye Trail - Red [DNT]"] = {
141008,
},
["Durumu Eye Trail - Blue [DNT]"] = {
141009,
},
["Durumu Eye Trail - Yellow [DNT]"] = {
141010,
},
["喷吐池水"] = {
141013,
},
["Exit Chamber [DNT]"] = {
141014,
},
["Cosmetic - Parachute (Chest)"] = {
141016,
},
["鸣唱"] = {
141017,
141018,
},
["召唤扫把星"] = {
141019,
141020,
},
["扫把星"] = {
141027,
},
["拿上我的土地精包裹"] = {
141029,
},
["羽毛爆炸"] = {
141039,
},
["弹力推射"] = {
141040,
},
["疾风之拳"] = {
141046,
},
["Gnomish Tesla Coil Visual"] = {
141047,
},
["Stealth and Invisibility Detection [DNT]"] = {
141048,
141753,
141956,
413451,
},
["Effects Test"] = {
141049,
},
["Effects Test - Clean-Up"] = {
141050,
},
["诡异跳跃"] = {
141053,
},
["剪刀、石头、布！"] = {
141060,
141206,
},
["Cast Filter[DNT]"] = {
141062,
289554,
},
["女士帽"] = {
141063,
},
["电磁圈超载"] = {
141065,
},
["振翅"] = {
141066,
213327,
213357,
266934,
332710,
382688,
457306,
1214430,
1214472,
1248368,
1252575,
},
["布"] = {
141071,
141072,
},
["剪刀"] = {
141073,
141074,
},
["冰冷之息"] = {
141076,
141078,
348271,
},
["Activate After Fight Feathers[DNT]"] = {
141079,
},
["Experimental: Glowing Wolf Eyes"] = {
141080,
},
["装甲"] = {
141084,
},
["召唤引线"] = {
141101,
},
["重拳"] = {
141102,
335297,
335298,
},
["Jeremy's Time Spell"] = {
141118,
},
["远视图腾"] = {
141130,
},
["爆击弹射！"] = {
141142,
},
["细剑招架"] = {
141152,
},
["失败的实验"] = {
141155,
},
["Vase Artifact (Creature Visual)"] = {
141160,
},
["Vase Artifact (Create Area Trigger)"] = {
141161,
},
["Book Artifact (Creature Visual)"] = {
141164,
},
["Book Artifact (Create Area Trigger)"] = {
141165,
},
["Scroll Artifact (Create Area Trigger)"] = {
141171,
},
["Scroll Artifact (Creature Visual)"] = {
141172,
},
["仇恨"] = {
190830,
190833,
240786,
310471,
333432,
1277595,
},
["实验通道"] = {
141185,
},
["灰烬之核"] = {
141186,
},
["竖劈"] = {
141187,
142894,
},
["盲眼打击"] = {
141189,
141290,
246120,
246377,
442913,
},
["游荡"] = {
141191,
141292,
246122,
412464,
442915,
1315471,
},
["盲眼顺劈"] = {
141192,
442919,
},
["Crate of Artifacts (Create Area Trigger)"] = {
141195,
},
["Crate of Artifacts (Creature Visual)"] = {
141196,
},
["Cleave Trigger"] = {
141197,
442916,
},
["石击"] = {
141200,
141201,
397705,
},
["乌萨吉之盾"] = {
141203,
141387,
},
["部落军旗持有阵营反应"] = {
141204,
},
["联盟军旗持有阵营反应"] = {
141205,
},
["射击！反向施放"] = {
141207,
},
["RPS Winner Check"] = {
141209,
},
["部落矿车"] = {
141210,
},
["呼叫射击"] = {
141222,
141223,
},
["选择石头"] = {
141224,
141226,
1266205,
},
["召唤里尔宾奇"] = {
141228,
},
["故障中"] = {
141229,
268734,
268735,
268736,
},
["准备释能……"] = {
141230,
},
["上推力"] = {
141235,
},
["召唤狂风"] = {
141236,
},
["出布"] = {
141237,
321095,
},
["Coolup Slap"] = {
141238,
},
["召唤虚弱的石头"] = {
141239,
141240,
},
["Artifact Collection"] = {
141241,
},
["虚弱的石头"] = {
141242,
141247,
},
["Spellcast Omni Freeze"] = {
141245,
},
["召唤石头"] = {
141246,
141248,
273876,
},
["平局(石头)"] = {
141250,
},
["耐力训练"] = {
141252,
264662,
382940,
},
["维纳斯捕蝇草基座"] = {
141253,
},
["Goren Visual"] = {
141254,
154451,
},
["召唤砂砾爪牙"] = {
141257,
},
["玩家传送"] = {
141259,
},
["塔特传送"] = {
141260,
},
["召唤维纳斯捕蝇草"] = {
141261,
},
["维纳斯捕蝇草"] = {
141265,
},
["选择布"] = {
141267,
141338,
},
["出剪刀"] = {
141268,
},
["召唤损坏的剪刀"] = {
141269,
141270,
},
["公主帽"] = {
141273,
},
["召唤贾纳尔"] = {
141279,
143664,
149075,
},
["Run To Cache Dummy"] = {
141281,
},
["剑疤脸"] = {
141283,
},
["Gunpowder Drop Channel Cosmetic"] = {
141284,
},
["Gunpowder Trail Channel Cosmetic"] = {
141285,
},
["Summon Vehicle to Ride to Exiles"] = {
141287,
},
["Summon Vehicle to Ride to Canyon"] = {
141291,
},
["狂野鞭笞"] = {
141293,
155290,
238246,
238250,
240635,
256882,
256884,
259165,
357508,
357509,
409128,
1264355,
1264359,
},
["KneelLoop Anim Kit Flavor"] = {
141296,
},
["Give Wolf Credit 3 + Apply Aura"] = {
141298,
},
["贝壳"] = {
141303,
},
["Kill Credit: Frostwolf Exile"] = {
141312,
},
["Play Scene"] = {
141313,
151119,
154933,
155901,
156867,
157598,
157747,
158199,
158286,
158380,
158597,
158614,
159081,
159323,
159341,
159342,
159343,
159352,
159376,
161174,
161175,
161758,
161759,
161760,
161762,
162060,
163413,
165258,
166523,
166524,
167257,
169788,
170312,
172784,
176779,
178459,
187864,
207842,
213175,
216309,
218317,
219979,
226372,
229649,
229969,
239255,
239285,
241681,
279645,
283670,
289340,
289341,
289342,
289343,
289345,
289346,
291067,
291237,
308543,
357162,
357292,
},
["镭射加农炮"] = {
141314,
},
["赞达拉暴怒"] = {
141315,
},
["释放斥候石须"] = {
141316,
},
["正在追踪血迹"] = {
141320,
141322,
143307,
},
["Tracking a Blood Trail - Clean Up"] = {
141321,
},
["吸血兽"] = {
141324,
},
["不稳定的爆炸"] = {
195712,
},
["不稳定的混合物"] = {
350901,
442043,
442134,
442135,
442138,
442139,
442140,
442141,
452532,
},
["Elemental Death (General Trigger 1 on Boss)"] = {
141328,
},
["赞达拉暴怒旗帜"] = {
141329,
},
["Chain Lightning Visual"] = {
141335,
415274,
},
["Hose Cosmetic Spell"] = {
141336,
},
["国王与议会"] = {
141337,
},
["酋长与黑暗"] = {
141339,
},
["出石头"] = {
141341,
},
["召唤破碎的书籍"] = {
141343,
141344,
},
["The Warchief and the Darkness - Complete"] = {
141347,
},
["选择剪刀"] = {
141348,
141349,
},
["平局(布)"] = {
141350,
},
["平局(剪刀)"] = {
141351,
},
["召唤剪刀"] = {
141352,
141353,
},
["Scissors Visual"] = {
141358,
},
["半制导火箭"] = {
141359,
},
["场景战役：黑暗中的匕首"] = {
141364,
},
["场景战役：王者的耐心"] = {
141366,
},
["场景战役：公海激战"] = {
141367,
},
["场景战役：雪山血战"] = {
141368,
},
["场景战役：怒焰之谜"] = {
141372,
},
["场景战役：潘达利亚的黑暗之心"] = {
141375,
},
["交还补给"] = {
141378,
369838,
387875,
},
["霰弹射击"] = {
141381,
149309,
149317,
153931,
},
["Path of the Last Emperor: Summon Seer Hao Pham Roo"] = {
141384,
},
["弹药耗尽"] = {
158340,
},
["射击拥护者"] = {
141392,
},
["突击模式"] = {
141395,
},
["强化突击"] = {
141396,
},
["火炮模式"] = {
141400,
246301,
},
["召唤H2-0"] = {
141402,
},
["投掷火焰"] = {
141403,
141405,
},
["召唤火团"] = {
141408,
},
["破碎的书籍"] = {
141412,
},
["齐心协力"] = {
141414,
203860,
},
["细小的布片"] = {
141429,
},
["布团"] = {
141431,
},
["Scene End"] = {
141432,
},
["妖术真带劲"] = {
141444,
},
["恶魔小鬼"] = {
417884,
},
["50%威胁值降低"] = {
141453,
},
["Path of the Last Emperor: Summon Climbing Rope Bunny"] = {
141460,
},
["皇帝的智慧"] = {
141464,
},
["死裔之血"] = {
141466,
141500,
},
["布片"] = {
141467,
},
["破坏爆炸"] = {
141468,
},
["剪刀切割"] = {
141470,
141471,
},
["奈萨里奥之泪"] = {
141483,
141505,
143303,
143304,
143305,
143306,
},
["迫击火箭"] = {
141486,
},
["暗杀级致盲粉"] = {
141495,
141498,
141515,
},
["水在桶里"] = {
141496,
},
["Test Event Trigger"] = {
141497,
},
["空投洒水"] = {
141499,
},
["玉珑的挑战"] = {
141501,
141518,
141519,
141520,
141521,
141522,
141523,
141524,
141525,
141526,
141527,
},
["携带金子"] = {
141503,
167588,
},
["Phase Placement Script YU'LON"] = {
141506,
},
["暗杀级闪光粉"] = {
141508,
141509,
141516,
},
["统御烈焰"] = {
141510,
141511,
141513,
142017,
142348,
},
["Phase Prevention Aura - Jade Temple"] = {
141529,
},
["Path of the Last Emperor: Rope Anchor Visual"] = {
141530,
},
["Phase 01 Detector"] = {
141535,
141676,
141761,
141822,
},
["投掷铁锤"] = {
141536,
141537,
155268,
169709,
331402,
339008,
},
["末代皇帝之路"] = {
141543,
},
["Phase 02 Detector"] = {
141549,
141678,
141765,
141824,
},
["召唤采矿车"] = {
141550,
141554,
},
["Alliance Visual"] = {
141551,
162651,
178737,
178738,
},
["Horde Visual"] = {
141555,
162660,
178736,
178739,
},
["机械装甲初级"] = {
141558,
},
["Razorbite Facing"] = {
141560,
},
["强迫玩家召唤H2-0"] = {
141568,
},
["Phase 03 Detector"] = {
141569,
141684,
141768,
141826,
},
["召唤烈日行者德兹科"] = {
141570,
},
["Phase 04 Detector"] = {
141572,
141687,
141773,
141828,
},
["Phase 05 Detector"] = {
141573,
141692,
141779,
141830,
},
["Phase 06 Detector"] = {
141574,
141697,
141781,
141833,
},
["Phase 07 Detector"] = {
141575,
141699,
141783,
141835,
},
["Phase 08 Detector"] = {
141576,
141701,
141786,
141837,
},
["召唤拉希奥的影像"] = {
141591,
141593,
141595,
141596,
141603,
141605,
141670,
},
["Phase 09 Detector"] = {
141592,
141704,
141788,
141839,
},
["Phase 10 Detector"] = {
141594,
141707,
141792,
141841,
},
["雷施胜利"] = {
141597,
},
["Alpha Fade Out"] = {
141608,
168015,
},
["电离之水"] = {
141613,
},
["武器"] = {
141617,
141638,
198008,
223045,
223048,
223049,
226692,
226693,
247917,
247922,
247928,
419889,
419890,
419891,
419892,
420072,
420073,
420074,
420075,
},
["收集炸药"] = {
179701,
278791,
},
["调查德拉诺什尔封锁线"] = {
141642,
},
["召唤炸药桶"] = {
141644,
159741,
159742,
159743,
159744,
159746,
},
["好险！"] = {
141647,
},
["被跟踪"] = {
141648,
251840,
303524,
303526,
1293477,
1305863,
1306257,
1306274,
},
["\"A Little Field Work\" - Completion Credit"] = {
141652,
},
["崩裂之弧"] = {
141653,
},
["Remove Scouting Dranosh'ar and Clean-Up"] = {
141654,
},
["拉希奥跳跃"] = {
141655,
},
["黑暗之血"] = {
142150,
},
["雪怒的挑战"] = {
141666,
141671,
141677,
141680,
141685,
141690,
141695,
141698,
141700,
141703,
141706,
},
["Cosmetic - Kneel+Work Breakable"] = {
141667,
},
["Cosmetic - Kneel + Skinning Breakable"] = {
141668,
},
["Phase Placement Script XUEN"] = {
141669,
},
["影像"] = {
231619,
1264692,
},
["Phase Prevention Aura - Tiger Temple"] = {
141675,
},
["Orb of Power (Create Area Trigger)"] = {
141682,
},
["Orb of Power (Creature Visual)"] = {
141683,
},
["Orb of Healing (Creature Visual)"] = {
141689,
},
["Orb of Healing (Create Area Trigger)"] = {
141691,
},
["龙裔现身"] = {
141705,
},
["Summon Healing Orb A (DNT)"] = {
141702,
},
["炽热硫磺"] = {
141709,
141716,
141717,
184404,
},
["召唤车队掠夺者"] = {
141714,
},
["Summon Healing Orb B (DNT)"] = {
141718,
},
["Summon Healing Orb C (DNT)"] = {
141719,
},
["Summon Healing Orb D (DNT)"] = {
141720,
},
["Summon Destruction Orb A (DNT)"] = {
141721,
},
["Summon Destruction Orb B (DNT)"] = {
141723,
},
["Summon Destruction Orb C (DNT)"] = {
141724,
},
["Summon Destruction Orb D (DNT)"] = {
141725,
},
["祖鲁摇滚"] = {
141728,
141734,
},
["Launch Task: Scorpar Husks"] = {
141729,
},
["Launch Task: Wooly Clefthoof Pelts"] = {
141730,
},
["Launch Task: Thunderlord Insignias"] = {
141731,
},
["Launch Task: Warm Frostpear Bulbs"] = {
141732,
},
["Launch Task: Kill Gron"] = {
141733,
},
["Add Summon Visual"] = {
141735,
},
["游学者周卓召唤"] = {
141738,
},
["接受挑战"] = {
141743,
},
["Add Summon Visual Wrapper"] = {
141747,
},
["剧毒之云"] = {
156491,
156508,
156510,
325811,
},
["祖鲁"] = {
141752,
},
["召唤沃金"] = {
141755,
284180,
284480,
285299,
},
["砮皂的挑战"] = {
141756,
141758,
141764,
141766,
141772,
141777,
141780,
141782,
141784,
141787,
141791,
},
["Phase Placement Script NIUZAO"] = {
141757,
},
["Phase Prevention Aura - Ox Temple"] = {
141759,
},
["系紧爬绳"] = {
141760,
141790,
141814,
141907,
141908,
},
["Path of the Last Emperor: Cancel Lead Climber"] = {
141762,
},
["背包"] = {
141763,
472705,
1234223,
},
["邪舌火炬"] = {
141767,
},
["Scene: Battle of Razor Hill Prelude"] = {
141774,
},
["Scene: Battle of Razor Hill Prelude - Clean Up"] = {
141776,
},
["邪舌打击"] = {
141794,
},
["召唤英杰：斯基尔"] = {
141795,
},
["召唤英杰：希赛克"] = {
141796,
},
["召唤英杰：卡诺兹"] = {
141797,
},
["召唤英杰：柯尔凡"] = {
141798,
},
["召唤英杰：卡兹提克"] = {
141799,
},
["召唤英杰：夏克里尔"] = {
141800,
},
["召唤英杰：里卡尔"] = {
141801,
},
["召唤英杰：伊约库克"] = {
141802,
},
["召唤英杰：克尔鲁克"] = {
141803,
},
["召唤英杰"] = {
141804,
},
["携带炸弹"] = {
141806,
179724,
179727,
464637,
466496,
},
["Phase Prevention Aura - Crane Temple"] = {
141808,
},
["赤精的挑战"] = {
141813,
141821,
141823,
141825,
141827,
141829,
141831,
141834,
141836,
141838,
141840,
},
["Phase Placement Script CHI-JI"] = {
141815,
},
["Caravan Credit Cover"] = {
141816,
},
["投枪"] = {
141818,
261710,
},
["暗矛投掷"] = {
141819,
},
["携带某物"] = {
141842,
},
["待着别动，货车！"] = {
141848,
},
["召唤细剑"] = {
141849,
},
["复眼视界"] = {
141852,
148651,
},
["脚力劲健"] = {
141853,
143963,
143964,
148608,
148650,
},
["琥珀主宰"] = {
141854,
142616,
148649,
},
["科学狂人"] = {
141857,
143277,
144829,
148654,
},
["足智多谋"] = {
141858,
148653,
},
["Clean Up Phase"] = {
141869,
142020,
},
["Test OG Visual Effect"] = {
141871,
},
["Target in Combat (DNT)"] = {
141875,
},
["Attach Cannon Ball 1"] = {
141879,
},
["Attach Cannon Ball 2"] = {
141880,
},
["Attach Cannon Ball 3"] = {
141881,
},
["邪舌冲锋"] = {
141882,
141883,
141884,
},
["Attach Battery 1"] = {
141887,
},
["Attach Battery 2"] = {
141888,
},
["Attach Pool Pony"] = {
141889,
},
["逐师出门"] = {
141890,
},
["附着蛋黄"] = {
141891,
},
["池塘小马"] = {
141898,
271676,
},
["电池"] = {
141904,
153016,
153026,
1217260,
1234440,
},
["渗出蛋黄"] = {
141912,
},
["粉碎大地"] = {
149945,
149956,
150296,
150322,
150323,
150324,
378454,
455255,
},
["蛋黄"] = {
141914,
},
["Path of the Last Emperor: Climbing Rope"] = {
141915,
},
["Trigger to Nazgrim"] = {
141924,
},
["Trigger to Riko"] = {
141925,
},
["Trigger to Dark Shaman"] = {
141926,
},
["基础伤害：青铜"] = {
141927,
},
["成长的烦恼"] = {
141928,
},
["炫彩"] = {
142458,
142459,
142460,
142461,
142462,
142463,
},
["真·拉西奥"] = {
141935,
},
["Summon Transition Drill"] = {
141936,
},
["投掷炮弹"] = {
141937,
261821,
},
["添加：斯基尔"] = {
141938,
},
["添加：希赛克"] = {
141939,
},
["添加：卡诺兹"] = {
141940,
},
["添加：柯尔凡"] = {
141941,
},
["添加：卡兹提克"] = {
141942,
},
["添加：夏克里尔"] = {
141943,
},
["添加：里卡尔"] = {
141944,
},
["添加：伊约库克"] = {
141945,
},
["添加：克尔鲁克"] = {
141946,
},
["谍报装置：幽影助步机"] = {
141948,
141953,
},
["投掷电池"] = {
141949,
292524,
1277802,
1278135,
1295003,
},
["投掷池塘小马"] = {
141951,
385282,
465173,
},
["投掷龙蛋"] = {
141952,
},
["保存/解散目标宠物"] = {
141955,
},
["Path of the Last Emperor: Cancel Helping Seer Hao"] = {
141957,
},
["Trigger Player Defeat"] = {
141958,
143035,
},
["被诅咒的海盗骰子"] = {
141961,
},
["Clean up Adds"] = {
141963,
},
["引火烧身"] = {
141964,
},
["两点"] = {
141967,
},
["不省人事"] = {
141985,
197827,
217749,
217750,
218231,
218298,
268615,
281146,
292268,
322694,
332501,
393433,
395118,
413959,
1269489,
1270354,
},
["Caravan Credit 01"] = {
142001,
},
["车队护送"] = {
142003,
},
["Caravan Credit 02"] = {
142006,
},
["Caravan Credit 03"] = {
142007,
},
["Caravan Credit 04"] = {
142008,
},
["Caravan Credit 05"] = {
142009,
},
["Caravan Credit 06"] = {
142010,
},
["Caravan Credit 07"] = {
142011,
},
["Caravan Credit 08"] = {
142012,
},
["Caravan Credit 09"] = {
142013,
},
["Caravan Credit 10"] = {
142014,
},
["Trigger Player Victory"] = {
142019,
},
["黑暗标记"] = {
142037,
257004,
257005,
},
["燃烧弹幕"] = {
142041,
142042,
142044,
196956,
196967,
},
["召唤沃金和贝恩"] = {
142045,
142051,
},
["呼叫工兵小队"] = {
142056,
142076,
},
["公海的诅咒"] = {
142059,
},
["模型比例 -10%"] = {
142062,
295567,
},
["基础伤害：白银"] = {
142063,
},
["基础伤害：黄金"] = {
142064,
},
["基础伤害：无限"] = {
142065,
},
["Trigger Advice 01"] = {
142066,
},
["Trigger Advice 02"] = {
142067,
},
["Trigger Advice 03"] = {
142068,
},
["Trigger Advice 04"] = {
142069,
},
["Trigger Advice 05"] = {
142070,
},
["Trigger Advice 06"] = {
142071,
},
["Trigger Start VO"] = {
142075,
},
["Trigger Wrathion Speech"] = {
142079,
142080,
142082,
142334,
143496,
143520,
143521,
143522,
},
["残存的余烬"] = {
142091,
142093,
142094,
},
["Old God/Sha Empowered"] = {
142098,
},
["呼叫姆格"] = {
142099,
},
["锋齿跳跃"] = {
142100,
},
["Dream Brew Highlight"] = {
142101,
},
["泰坦雷鸣"] = {
142108,
},
["被诅咒的守卫"] = {
142109,
},
["瓦解咆哮"] = {
142111,
},
["试炼失败"] = {
142112,
147497,
},
["Cursed Pirate Visuals"] = {
142114,
},
["自我增强"] = {
142115,
},
["旋风斧"] = {
142123,
142125,
142127,
162155,
162156,
162157,
180882,
180883,
1251801,
1251805,
},
["Award - Kor'kron Command Posts"] = {
142126,
},
["Path of the Last Emperor: Create Seer Hao Checkpoint"] = {
142128,
},
["Award - Operation: Darkspear Destruction"] = {
142131,
},
["Award - Kor'kron Supply Lines"] = {
142133,
},
["联盟大使"] = {
142134,
},
["刀光剑影"] = {
142135,
142136,
142137,
},
["落石雨"] = {
142139,
167295,
167300,
},
["伊拉格罗抵达"] = {
142141,
},
["火箭漫天"] = {
142142,
142144,
142147,
},
["Path of the Last Emperor: GT 2 to Rope Bunny"] = {
142145,
},
["亚煞极之心"] = {
142154,
},
["Heart Corruption Visual"] = {
142155,
},
["Teleporter Spawn"] = {
142156,
},
["出口"] = {
142162,
142164,
},
["Kill Credit - Anchor A"] = {
142165,
},
["Kill Credit - Anchor B"] = {
142166,
},
["Kill Credit - Anchor C"] = {
142167,
},
["Kill Credit - Anchor D"] = {
142168,
},
["Kill Credit - Anchor E"] = {
142169,
},
["嗜血暗影步"] = {
142171,
},
["正面防御"] = {
142174,
},
["Battle of Sen'jin - Prep"] = {
142182,
},
["Spawn Orbs (Force Cast)"] = {
142184,
},
["维护拉西奥"] = {
142186,
142188,
},
["守卫之链"] = {
142192,
142883,
},
["Teleport Out"] = {
142193,
},
["Path of the Last Emperor: Phase Aura"] = {
142197,
},
["引导攀爬"] = {
142198,
},
["黑暗帷幕"] = {
285624,
350335,
352239,
352470,
353273,
354143,
354168,
354366,
354580,
382507,
},
["恶毒之力"] = {
142203,
},
["Summon Uncle Bob Intro Controller"] = {
142206,
},
["Despawn Wrathion"] = {
142207,
},
["血染大海"] = {
216263,
270547,
276431,
276433,
279893,
279895,
297927,
297942,
358443,
358459,
358460,
358461,
},
["Challenge Kill Credit"] = {
142213,
},
["Wrathion Become Questgiver"] = {
142215,
},
["三重射击"] = {
142222,
336727,
},
["\"Gathering Intelligence\" - Riko Tracking Flagged"] = {
142223,
},
["\"Gathering Intelligence\" - Zaela Tracking Flagged"] = {
142224,
},
["\"Gathering Intelligence\" - Nazgrim Tracking Flagged"] = {
142226,
},
["飞掠"] = {
142228,
142269,
142270,
142272,
148676,
148677,
148681,
265780,
},
["Path of the Last Emperor: Maintain Summon and Vehicle Aura"] = {
142231,
},
["隐身小鸡"] = {
142233,
},
["搏击冠军"] = {
142234,
142239,
142240,
142241,
142242,
142243,
142244,
142245,
142246,
142247,
142248,
142249,
},
["Disable Spec Swap"] = {
142236,
},
["Test Reputation Set"] = {
142250,
},
["幼年瓦格里"] = {
142256,
},
["Unborn Val'kyr Focus"] = {
142258,
},
["召唤加德林大师"] = {
142259,
},
["荒野坚韧"] = {
142271,
},
["喷吐金钱蜜酒"] = {
142274,
142275,
},
["维护拉希奥"] = {
142277,
142289,
},
["Moneybrau"] = {
142279,
},
["荒野迅捷"] = {
142280,
},
["致命蝎毒"] = {
142286,
},
["Debuff Self"] = {
142291,
},
["被击败"] = {
142292,
1289817,
},
["恶棍姆格"] = {
142297,
},
["燃烧的余烬"] = {
250691,
},
["关门"] = {
142300,
},
["瘟疫之血"] = {
142302,
},
["取消瘟疫之血"] = {
142304,
},
["Player Summon Wrathion (Xuen Completion)"] = {
142305,
},
["毁弃之土"] = {
142306,
142307,
142308,
142309,
142310,
142316,
},
["Summon Wrathion (Xuen Completion)"] = {
142312,
},
["隐身小鸡隐形"] = {
142313,
},
["炼金大师"] = {
142314,
192318,
},
["往日梦魇"] = {
142319,
},
["飞斧"] = {
142324,
},
["湿透"] = {
1292875,
},
["爆裂狂怒"] = {
1269215,
},
["召唤死亡之翼影像"] = {
142330,
142332,
142441,
142443,
},
["维护死亡之翼影像"] = {
142331,
142442,
},
["Trigger Deathwing Speech"] = {
142333,
},
["Ping Wrathion"] = {
142335,
376354,
},
["开门"] = {
142337,
218846,
218863,
218864,
218865,
218867,
218868,
222329,
230980,
286415,
340866,
},
["毒液箭图腾"] = {
142341,
},
["不稳定的熔岩图腾"] = {
142340,
142342,
142344,
},
["混沌屏障"] = {
142343,
},
["Tortos Geyser Win Spell"] = {
142350,
},
["召唤熔岩元素"] = {
142352,
142353,
142354,
142355,
142495,
142496,
142497,
142498,
},
["地精幻象"] = {
142364,
},
["传送到棘齿城"] = {
142365,
},
["拉希奥小队成员"] = {
142369,
},
["一"] = {
142373,
},
["二"] = {
142374,
},
["三"] = {
142375,
},
["四"] = {
142376,
},
["五"] = {
142377,
},
["六"] = {
142378,
},
["七"] = {
142379,
},
["八"] = {
142380,
},
["黑暗扭曲者"] = {
142383,
142384,
142385,
220246,
220247,
220259,
220268,
},
["测算"] = {
142386,
142514,
142517,
},
["Tiny Hitbox"] = {
142394,
},
["Self Stun"] = {
142395,
142433,
},
["Tornado Stalker Area Trigger"] = {
142399,
},
["Player Summon Wrathion (Yu'lon Completion)"] = {
142402,
},
["Summon Wrathion (Yu'lon Completion)"] = {
142404,
},
["余烬冲击"] = {
142406,
142407,
},
["Buff Self"] = {
142408,
142409,
143679,
143680,
},
["暗矛之网"] = {
142410,
},
["Kor'kron Thrall Fodder"] = {
142411,
},
["疯狂测算：炎界"] = {
142416,
},
["疯狂测算："] = {
142417,
},
["Custom - Cosmetic Net Self"] = {
142418,
},
["Zen'tabra Defense"] = {
142419,
},
["Zen'tabra Comment"] = {
142420,
},
["穿云踢"] = {
142422,
},
["Trigger Wrathion's Attack"] = {
142425,
},
["防护罩"] = {
142427,
},
["Zen'tabra Intro Aura"] = {
142428,
},
["咀嚼"] = {
142445,
142446,
372502,
392007,
1227061,
1270771,
},
["New Test Spell"] = {
142454,
},
["Fire Channelling w/ Portal"] = {
142455,
},
["Transform - Druid Cat Form - Troll"] = {
142456,
},
["Remove Scouting Dranosh'ar - Final"] = {
142457,
},
["黏滑"] = {
142465,
1302083,
1302100,
1302280,
},
["逆流图腾"] = {
142472,
142473,
},
["Door Explosion (Sound Only)"] = {
142474,
},
["Fixate Beam Cosmetic"] = {
142477,
180876,
180877,
180878,
},
["血腥冲锋"] = {
142484,
162594,
323575,
328032,
},
["Player Summon Wrathion (Niuzao Completion)"] = {
142485,
},
["Summon Wrathion (Niuzao Completion)"] = {
142486,
},
["暴露了！"] = {
142489,
271250,
271316,
},
["浓缩信息素"] = {
142492,
142524,
142559,
145285,
},
["致命锁链"] = {
142499,
142505,
142506,
164579,
},
["Melee Teleport"] = {
142502,
142503,
},
["疯狂测算：不谐灾祸"] = {
142504,
},
["魔古暗影祭师"] = {
142508,
142510,
144893,
145245,
149285,
149290,
149303,
},
["测算者"] = {
142513,
},
["计数器"] = {
142518,
},
["老爹土笛子挑战卡牌"] = {
142519,
142520,
234134,
},
["主体强化"] = {
142523,
},
["石像"] = {
142526,
250488,
250489,
250494,
},
["毒素注射"] = {
142528,
378014,
393949,
},
["诊断序列"] = {
142529,
},
["Bloody Dancing Steel (DND)"] = {
142531,
},
["毒素：蓝色"] = {
142532,
},
["毒素：红色"] = {
142533,
},
["毒素：黄色"] = {
142534,
},
["征服之魂（被动）"] = {
142536,
},
["Whelp Spawn"] = {
142538,
},
["螳螂妖虫群"] = {
142539,
145806,
},
["Force Cast - Scouting Dranosh'ar"] = {
142543,
},
["萨尔的飓风"] = {
142545,
},
["药剂师：学识"] = {
142546,
},
["毒素：橙色"] = {
142547,
},
["毒素：紫色"] = {
142548,
},
["毒素：绿色"] = {
142549,
},
["药剂师净化：蓝"] = {
142553,
},
["药剂师净化：红"] = {
142554,
},
["药剂师净化：黄"] = {
142555,
},
["毒药：蓝色"] = {
142556,
},
["毒药：红色"] = {
142557,
},
["毒药：黄色"] = {
142558,
},
["琥珀庇佑"] = {
142564,
142566,
142618,
142619,
},
["琥珀再生"] = {
142576,
144119,
297558,
297569,
307338,
307339,
},
["神圣之环"] = {
142581,
142583,
142586,
142593,
142602,
142603,
142605,
142606,
142607,
142609,
142610,
142611,
142612,
142614,
},
["Forgemaster Spawn Cosmetic"] = {
142594,
},
["药剂师：不稳定的药膏"] = {
142598,
},
["Despawn Clone"] = {
142601,
245827,
255624,
279915,
342877,
},
["Spider Spawn"] = {
142604,
},
["Player Summon Wrathion (Chi-ji Completion)"] = {
142615,
},
["Summon Wrathion (Chi-ji Completion)"] = {
142620,
},
["十字军重击"] = {
142624,
},
["被诅咒的汽泡美酒"] = {
142626,
},
["香蕉风暴"] = {
142627,
142628,
142639,
},
["屠夫斩"] = {
142634,
},
["亚煞极之赐"] = {
142635,
},
["Phoenix Hawk Hatchling Passive"] = {
142642,
},
["飞沙走石"] = {
142647,
142648,
155339,
},
["蜕变"] = {
142651,
146889,
260416,
268257,
268301,
268353,
320103,
320104,
321259,
321260,
321315,
321316,
321671,
321672,
333390,
333391,
335878,
343774,
343775,
343776,
343777,
343783,
343784,
},
["Teleport Target to Self"] = {
142653,
267414,
267415,
319517,
},
["Tainted Waveling Passive"] = {
142656,
},
["Netherspace Abyssal Passive"] = {
142658,
},
["Filthling Passive"] = {
142660,
},
["脏兮兮"] = {
142661,
245092,
324190,
},
["赞达拉旗帜"] = {
142669,
},
["召唤任性的幽魂"] = {
142674,
},
["Lesser Voidcaller Passive"] = {
142675,
},
["装备图标（玩家姓名）"] = {
142677,
},
["Coilfang Stalker Passive"] = {
142680,
},
["玩家召唤白虎"] = {
142682,
},
["召唤白虎"] = {
142683,
},
["玩家召唤青龙"] = {
142684,
},
["Launch Quest: War is Coming"] = {
142688,
},
["打开酒桶"] = {
142690,
272884,
272900,
},
["变形为基尔里克"] = {
142697,
},
["后坠"] = {
142700,
197111,
251242,
},
["Menagerie Custodian Passive"] = {
142703,
142704,
},
["绿色迷彩"] = {
142709,
},
["Tito Cosmetic Aura"] = {
142710,
},
["玩家召唤玄牛"] = {
142711,
},
["玩家召唤朱鹤"] = {
142713,
},
["Shimmerweed (Create Area Trigger)"] = {
142715,
},
["召唤朱鹤"] = {
142716,
},
["Shimmerweed (Creature Visual)"] = {
142718,
},
["不稳定的防御系统"] = {
142722,
144256,
144273,
144281,
144921,
145687,
145838,
146529,
147672,
147673,
148505,
149117,
},
["蓝色迷彩"] = {
142724,
},
["催化剂：蓝色"] = {
142725,
},
["催化剂：红色"] = {
142726,
},
["催化剂：黄色"] = {
142727,
},
["催化剂：橙色"] = {
142728,
},
["催化剂：紫色"] = {
142729,
},
["催化剂：绿色"] = {
142730,
},
["催化剂：白色"] = {
142731,
},
["黄色迷彩"] = {
142732,
},
["红色迷彩"] = {
142733,
},
["反应：橙色"] = {
142738,
},
["反应：紫色"] = {
142739,
},
["反应：绿色"] = {
142740,
},
["反应：白色"] = {
142741,
},
["Tornado Visual"] = {
142742,
},
["Wrathion Cloak Creation State"] = {
142743,
},
["发动托托"] = {
142744,
},
["Ping Xuen"] = {
142746,
},
["Ping Yu'lon"] = {
142747,
},
["Ping Niuzao"] = {
142748,
},
["熊猫人铁砧之锤"] = {
142749,
},
["Ping Chi-ji"] = {
142750,
},
["Test Spell - For Russell"] = {
142751,
},
["恼人的犬吠"] = {
142754,
142761,
},
["天界冲击"] = {
142755,
},
["机械装甲：二级"] = {
142756,
},
["周期性收缩"] = {
142758,
},
["脉冲"] = {
142765,
182920,
194849,
194853,
196462,
202202,
213286,
1325811,
},
["恐怖狂暴"] = {
142760,
},
["Tito Annoying Yipping Passive"] = {
142762,
},
["拉希奥天界宝珠"] = {
142763,
},
["丢盔卸甲"] = {
142764,
},
["碎裂之土"] = {
142766,
142768,
164934,
164936,
164938,
218407,
218409,
218412,
},
["Cloak Complete"] = {
142767,
},
["静滞射线"] = {
142769,
142776,
},
["粉碎冲锋"] = {
142773,
142774,
152329,
152334,
159518,
159519,
159520,
159551,
265566,
285277,
285301,
368032,
368034,
368048,
368060,
1234888,
1234889,
1234890,
1234917,
1234924,
},
["新星"] = {
1232136,
1232145,
},
["机械装甲：三级"] = {
142777,
},
["机械装甲：四级"] = {
142778,
},
["机械装甲：五级"] = {
142779,
},
["机械装甲：终极"] = {
142780,
},
["更快、更高、更强"] = {
142795,
},
["Path of the Last Emperor: Ask Seer Hao for Rope"] = {
142796,
},
["爆炸之环"] = {
142798,
142799,
142800,
142801,
142802,
144191,
144192,
144193,
144194,
144195,
},
["大喙啄击"] = {
142804,
},
["Path of the Last Emperor: Rope Anchor Boss Emote"] = {
142805,
},
["Caravan Aura"] = {
142806,
},
["泰坦之佑"] = {
142807,
},
["诡异之雾"] = {
142813,
148095,
148110,
272539,
277105,
},
["亚煞极之息"] = {
142842,
},
["Ghost Cow State"] = {
142827,
},
["幻影杀戮者"] = {
142828,
},
["幻影秘法师"] = {
142833,
},
["幻影恶棍"] = {
142834,
},
["幻影织珀者"] = {
142835,
},
["幻影守卫"] = {
142836,
},
["幻影煞魔"] = {
142837,
},
["幻影女妖"] = {
142838,
},
["幻影掷蕉兵"] = {
142839,
},
["Objective Fail Dummy"] = {
142841,
},
["Scenario: Dark Heart of Pandaria (Heroic)"] = {
142843,
},
["Path of the Last Emperor: Zephyr Boss Emote"] = {
142860,
},
["上古毒瘴"] = {
143018,
143042,
143047,
143983,
149440,
149443,
},
["上古屏障"] = {
142862,
142864,
455293,
},
["虚弱的上古屏障"] = {
142863,
},
["强大的上古屏障"] = {
142865,
},
["Cosmetic - EmoteWork"] = {
142868,
},
["争夺领地"] = {
142869,
},
["Give Malkorok Energy"] = {
142871,
},
["Brawler's Guild Unit Frame"] = {
142875,
},
["Cosmetic - Flies (All Over the Place)"] = {
142876,
},
["不稳定的药膏"] = {
142877,
},
["Fire Trap (Create Area Trigger)"] = {
142881,
},
["Blossoming Ancient Visual Chooser"] = {
142899,
},
["Blossoming Ancient Passive"] = {
142903,
},
["Blossoming Ancient Passive Effect"] = {
142904,
},
["使用钢铁马桩"] = {
142908,
},
["召唤钢铁战马"] = {
142909,
},
["Throw Gold (Visual)"] = {
142911,
},
["Cosmetic - Sleep Zzz Breakable 3x"] = {
142914,
},
["暗矛战旗"] = {
142916,
},
["锋利刀刃"] = {
142918,
142922,
142930,
278734,
312415,
318001,
},
["泰塔尔注视"] = {
142921,
},
["掠风者克尔鲁克"] = {
142926,
},
["脆弱打击"] = {
142927,
142929,
},
["血脉暴露"] = {
142931,
},
["毒心者夏克里尔"] = {
142932,
},
["惰性催化：蓝色"] = {
142935,
},
["惰性催化：红色"] = {
142936,
},
["惰性催化：黄色"] = {
142937,
},
["惰性催化：橙色"] = {
142938,
},
["惰性催化：紫色"] = {
142939,
},
["惰性催化：绿色"] = {
142940,
},
["返回岩石形态"] = {
142944,
144872,
144873,
145483,
145489,
145499,
145537,
148508,
148509,
148511,
333145,
},
["猩红重构"] = {
142947,
145270,
145271,
},
["白云护腿"] = {
142951,
},
["薄荷油护腿"] = {
142952,
},
["卡桑利徘徊者马裤"] = {
142953,
},
["祝福延极护胫"] = {
142954,
},
["夜空护腿"] = {
142955,
},
["雪百合马裤"] = {
142956,
},
["峡谷追猎者护腿"] = {
142957,
},
["防御者的延极护腿"] = {
142958,
},
["复仇者的延极腿甲"] = {
142959,
},
["白云腰带"] = {
142960,
},
["薄荷油腰带"] = {
142961,
},
["卡桑利徘徊者腰带"] = {
142962,
},
["祝福延极腰带"] = {
142963,
},
["夜空腰带"] = {
142964,
},
["雪百合腰带"] = {
142965,
},
["峡谷追猎者腰带"] = {
142966,
},
["防御者的延极护腰"] = {
142967,
},
["复仇者的延极围腰"] = {
142968,
},
["强化华丽毛皮"] = {
142976,
},
["聚爆能量"] = {
142980,
142988,
144069,
},
["Custom Error"] = {
142981,
},
["Wolf Pack Guardian Clean-Up"] = {
142982,
},
["Muckbreath"] = {
142993,
},
["Toothy"] = {
142995,
},
["设置炸弹"] = {
142997,
146365,
148054,
148055,
148056,
208365,
208366,
1264533,
1264627,
},
["Overcharged Crawler Mine Spawn Jump"] = {
143001,
},
["引爆！"] = {
281510,
},
["跳过接受挑战"] = {
143003,
},
["蚀骨回旋踢"] = {
143007,
143009,
},
["Trigger Wrathion Speech Skip"] = {
143008,
143012,
},
["神纹布"] = {
143011,
},
["蚀骨酒"] = {
143019,
143021,
145608,
145609,
145610,
145611,
145612,
145615,
145617,
},
["珍贵的童年回忆"] = {
143034,
144355,
},
["挑战进行中（雪怒）"] = {
143036,
},
["挑战进行中（玉珑）"] = {
143037,
},
["挑战进行中（赤精）"] = {
143038,
},
["挑战进行中（砮皂）"] = {
143039,
},
["可跳过（雪怒）"] = {
143043,
},
["可跳过（玉珑）"] = {
143044,
},
["可跳过（赤精）"] = {
143045,
},
["可跳过（砮皂）"] = {
143046,
},
["Strip Auras"] = {
143049,
},
["精制恶毒角斗士的残酷披风"] = {
143053,
},
["精制恶毒角斗士的英勇披风"] = {
143054,
},
["精制恶毒角斗士的残酷裹腰"] = {
143055,
},
["精制恶毒角斗士的精确裹腰"] = {
143056,
},
["精制恶毒角斗士的冥想裹腰"] = {
143057,
},
["精制恶毒角斗士的残酷便鞋"] = {
143058,
},
["精制恶毒角斗士的活跃便鞋"] = {
143059,
},
["精制恶毒角斗士的冥想便鞋"] = {
143060,
},
["精制恶毒角斗士的精确裹腕"] = {
143061,
},
["精制恶毒角斗士的英勇裹腕"] = {
143062,
},
["精制恶毒角斗士的冥想裹腕"] = {
143063,
},
["精制恶毒角斗士的残酷大氅"] = {
143064,
},
["精制恶毒角斗士的英勇大氅"] = {
143065,
},
["精制恶毒角斗士的冥想大氅"] = {
143066,
},
["精制恶毒角斗士的丝质护手"] = {
143067,
},
["精制恶毒角斗士的丝质罩帽"] = {
143068,
},
["精制恶毒角斗士的丝质长裤"] = {
143069,
},
["精制恶毒角斗士的丝质长袍"] = {
143070,
},
["精制恶毒角斗士的丝质护肩"] = {
143071,
},
["精制恶毒角斗士的月布手套"] = {
143072,
},
["精制恶毒角斗士的月布软帽"] = {
143073,
},
["精制恶毒角斗士的月布护腿"] = {
143074,
},
["精制恶毒角斗士的月布长袍"] = {
143075,
},
["精制恶毒角斗士的月布衬肩"] = {
143076,
},
["精制恶毒角斗士的绸缎手套"] = {
143077,
},
["精制恶毒角斗士的绸缎兜帽"] = {
143078,
},
["精制恶毒角斗士的绸缎护腿"] = {
143079,
},
["精制恶毒角斗士的绸缎长袍"] = {
143080,
},
["精制恶毒角斗士的绸缎衬肩"] = {
143081,
},
["精制恶毒角斗士的活跃斗篷"] = {
143082,
},
["精制恶毒角斗士的英勇斗篷"] = {
143083,
},
["精制恶毒角斗士的邪纹护手"] = {
143084,
},
["精制恶毒角斗士的邪纹罩帽"] = {
143085,
},
["精制恶毒角斗士的邪纹长裤"] = {
143086,
},
["精制恶毒角斗士的邪纹外衣"] = {
143087,
},
["精制恶毒角斗士的邪纹护肩"] = {
143088,
},
["精制恶毒角斗士的龙皮手套"] = {
143089,
},
["精制恶毒角斗士的龙皮头盔"] = {
143090,
},
["精制恶毒角斗士的龙皮护腿"] = {
143091,
},
["精制恶毒角斗士的龙皮长袍"] = {
143092,
},
["精制恶毒角斗士的龙皮护肩"] = {
143093,
},
["精制恶毒角斗士的冥想腰带"] = {
143094,
},
["精制恶毒角斗士的冥想之靴"] = {
143095,
143144,
},
["精制恶毒角斗士的冥想裹臂"] = {
143096,
},
["精制恶毒角斗士的科多皮手套"] = {
143097,
},
["精制恶毒角斗士的科多皮头盔"] = {
143098,
},
["精制恶毒角斗士的科多皮护腿"] = {
143099,
},
["精制恶毒角斗士的科多皮长袍"] = {
143100,
},
["精制恶毒角斗士的科多皮护肩"] = {
143101,
},
["精制恶毒角斗士的残酷腰带"] = {
143102,
},
["精制恶毒角斗士的活跃护足"] = {
143103,
143143,
},
["精制恶毒角斗士的英勇裹臂"] = {
143104,
},
["精制恶毒角斗士的蟒皮手套"] = {
143105,
},
["精制恶毒角斗士的蟒皮头盔"] = {
143106,
},
["精制恶毒角斗士的蟒皮护腿"] = {
143107,
},
["精制恶毒角斗士的蟒皮长袍"] = {
143108,
},
["精制恶毒角斗士的蟒皮护肩"] = {
143109,
},
["精制恶毒角斗士的残酷围腰"] = {
143110,
},
["精制恶毒角斗士的活跃之靴"] = {
143111,
},
["精制恶毒角斗士的精确裹臂"] = {
143112,
},
["精制恶毒角斗士的铁皮手套"] = {
143113,
},
["精制恶毒角斗士的铁皮头盔"] = {
143114,
},
["精制恶毒角斗士的铁皮护腿"] = {
143115,
},
["精制恶毒角斗士的铁皮护肩"] = {
143116,
},
["精制恶毒角斗士的铁皮外套"] = {
143117,
},
["精制恶毒角斗士的铜皮手套"] = {
143118,
},
["精制恶毒角斗士的铜皮头盔"] = {
143119,
},
["精制恶毒角斗士的铜皮护腿"] = {
143120,
},
["精制恶毒角斗士的铜皮护肩"] = {
143121,
},
["精制恶毒角斗士的铜皮外套"] = {
143122,
},
["精制恶毒角斗士的精确围腰"] = {
143123,
},
["精制恶毒角斗士的残酷之靴"] = {
143124,
},
["精制恶毒角斗士的活跃裹臂"] = {
143125,
},
["精制恶毒角斗士的皮甲外套"] = {
143126,
},
["精制恶毒角斗士的皮甲手套"] = {
143127,
},
["精制恶毒角斗士的皮甲头盔"] = {
143128,
},
["精制恶毒角斗士的皮甲护腿"] = {
143129,
},
["精制恶毒角斗士的皮甲护肩"] = {
143130,
},
["精制恶毒角斗士的残酷腰链"] = {
143131,
},
["精制恶毒角斗士的精确腰链"] = {
143132,
},
["精制恶毒角斗士的残酷马靴"] = {
143133,
},
["精制恶毒角斗士的活跃马靴"] = {
143134,
},
["精制恶毒角斗士的活跃护腕"] = {
143135,
},
["精制恶毒角斗士的精确护腕"] = {
143136,
},
["精制恶毒角斗士的链甲护胸"] = {
143137,
},
["精制恶毒角斗士的链甲手套"] = {
143138,
},
["精制恶毒角斗士的链甲头盔"] = {
143139,
},
["精制恶毒角斗士的链甲护腿"] = {
143140,
},
["精制恶毒角斗士的链甲护肩"] = {
143141,
},
["精制恶毒角斗士的冥想护腰"] = {
143142,
},
["精制恶毒角斗士的英勇腕甲"] = {
143145,
},
["精制恶毒角斗士的冥想腕甲"] = {
143146,
},
["精制恶毒角斗士的环甲护胸"] = {
143147,
},
["精制恶毒角斗士的环甲手套"] = {
143148,
},
["精制恶毒角斗士的环甲头盔"] = {
143149,
},
["精制恶毒角斗士的环甲护腿"] = {
143150,
},
["精制恶毒角斗士的环甲护肩"] = {
143151,
},
["精制恶毒角斗士的鳞甲护胸"] = {
143152,
},
["精制恶毒角斗士的鳞甲手套"] = {
143153,
},
["精制恶毒角斗士的鳞甲头盔"] = {
143154,
},
["精制恶毒角斗士的鳞甲护腿"] = {
143155,
},
["精制恶毒角斗士的鳞甲护肩"] = {
143156,
},
["精制恶毒角斗士的残酷护腰"] = {
143157,
},
["精制恶毒角斗士的锁甲护胸"] = {
143158,
},
["精制恶毒角斗士的锁甲手套"] = {
143159,
},
["精制恶毒角斗士的锁甲头盔"] = {
143160,
},
["精制恶毒角斗士的锁甲护腿"] = {
143161,
},
["精制恶毒角斗士的锁甲护肩"] = {
143162,
},
["精制恶毒角斗士的恐怖板甲护胸"] = {
143163,
},
["精制恶毒角斗士的恐怖板甲护手"] = {
143164,
},
["精制恶毒角斗士的恐怖板甲头盔"] = {
143165,
},
["精制恶毒角斗士的恐怖板甲护腿"] = {
143166,
},
["精制恶毒角斗士的恐怖板甲护肩"] = {
143167,
},
["精制恶毒角斗士的板鳞甲护胸"] = {
143168,
},
["精制恶毒角斗士的板鳞甲护手"] = {
143169,
},
["精制恶毒角斗士的板鳞甲头盔"] = {
143170,
},
["精制恶毒角斗士的板鳞甲护腿"] = {
143171,
},
["精制恶毒角斗士的板鳞甲护肩"] = {
143172,
},
["精制恶毒角斗士的残酷束带"] = {
143173,
},
["精制恶毒角斗士的冥想束带"] = {
143174,
},
["精制恶毒角斗士的活跃胫甲"] = {
143175,
},
["精制恶毒角斗士的冥想胫甲"] = {
143176,
},
["精制恶毒角斗士的英勇护腕"] = {
143177,
},
["精制恶毒角斗士的冥想护腕"] = {
143178,
},
["精制恶毒角斗士的雕饰板甲护胸"] = {
143179,
},
["精制恶毒角斗士的雕饰板甲手套"] = {
143180,
},
["精制恶毒角斗士的雕饰板甲头盔"] = {
143181,
},
["精制恶毒角斗士的雕饰板甲护腿"] = {
143182,
},
["精制恶毒角斗士的雕饰板甲护肩"] = {
143183,
},
["精制恶毒角斗士的精确束腰"] = {
143184,
},
["精制恶毒角斗士的英勇束腰"] = {
143185,
},
["精制恶毒角斗士的残酷战靴"] = {
143186,
},
["精制恶毒角斗士的活跃战靴"] = {
143187,
},
["精制恶毒角斗士的精准腕甲"] = {
143188,
},
["精制恶毒角斗士的活跃腕甲"] = {
143189,
},
["精制恶毒角斗士的板甲护胸"] = {
143190,
},
["精制恶毒角斗士的板甲手套"] = {
143191,
},
["精制恶毒角斗士的板甲头盔"] = {
143192,
},
["精制恶毒角斗士的板甲护腿"] = {
143193,
},
["精制恶毒角斗士的板甲护肩"] = {
143194,
},
["精制恶毒角斗士的屏障"] = {
143195,
},
["精制恶毒角斗士的壁垒"] = {
143196,
},
["精制恶毒角斗士的墙盾"] = {
143197,
},
["驱逐毒瘴"] = {
143199,
},
["复活召唤"] = {
143211,
143212,
},
["召唤梅洛迪"] = {
143223,
},
["音波脉冲"] = {
143226,
143227,
143228,
143229,
143230,
143231,
143232,
143233,
143234,
143236,
143237,
143238,
143240,
},
["镜像名称"] = {
143241,
143242,
283706,
378145,
389246,
},
["Terrie's Awesome 8 Yard Debug Spell"] = {
143244,
},
["紫色螳螂妖之翼"] = {
143246,
},
["黄色螳螂妖之翼"] = {
143247,
},
["召唤头狼守卫"] = {
143248,
143249,
143250,
},
["两仪延极锭"] = {
143255,
},
["钢铁缰绳"] = {
143256,
},
["钢铁战马坐骑变形"] = {
143257,
},
["Battle Ring Trainee Defeated Credit"] = {
143259,
},
["繁盛矿洞"] = {
143260,
},
["无情突袭"] = {
143261,
195336,
195338,
409983,
},
["Summon Deactivated Laser Turret"] = {
143263,
},
["装填锯刃"] = {
143264,
171968,
},
["发射锯刃"] = {
143265,
143266,
143291,
143329,
144028,
164071,
164583,
171970,
},
["Cracked Earth Visual"] = {
143271,
},
["Boss Visual - Size"] = {
143272,
},
["克敌之刃"] = {
143273,
},
["基因变异"] = {
143278,
143279,
},
["渗透煞能"] = {
143281,
},
["Ping Wrathion CLOAK ACCEPT"] = {
143299,
},
["Ping Wrathions SCRIPT EFFECT"] = {
143302,
},
["隐形追踪者变形"] = {
143315,
},
["Achievement - Fight Anger with Anger"] = {
143316,
},
["通灵"] = {
143324,
247139,
268094,
424689,
424696,
424748,
424749,
424884,
424885,
427386,
427396,
430931,
},
["Abyssal Hellfire Color Override"] = {
143325,
},
["Water Strider Water Walking"] = {
143333,
213710,
},
["Direhorn Passive"] = {
143334,
},
["Direhorn Passive Effect"] = {
143335,
},
["注射"] = {
143340,
143383,
},
["转基因"] = {
143355,
},
["Ping Kadrak"] = {
143361,
},
["Player Summon Manticore"] = {
143363,
},
["Summon Manticore"] = {
143364,
},
["金莲教"] = {
143366,
143705,
},
["基因融合"] = {
143372,
143373,
},
["枯萎之握"] = {
360568,
360570,
360576,
},
["破冰裂片"] = {
143380,
},
["大难临头"] = {
273522,
334319,
363466,
364452,
364453,
},
["反应装甲"] = {
143387,
},
["Y'Shaarj Heart Damage Area Trigger"] = {
143388,
},
["Defensive Matrix (Cosmetic Visual)"] = {
143389,
},
["Event Cleanup on Quest Abandon"] = {
143393,
},
["Item - Warlock PvP Set 4P Bonus"] = {
143395,
},
["Wrathion Ping for Ra-Den"] = {
143397,
},
["Abandon Plunder Quest"] = {
143398,
},
["Plunder Quest Tracker"] = {
143399,
},
["死亡震击"] = {
143401,
},
["Accelerated Archaeology Credit"] = {
143408,
},
["增速"] = {
143411,
214128,
},
["放置霜狼军旗"] = {
152318,
},
["Dummy Spacer Aura - 0.5 Second, Always Allow"] = {
143416,
},
["幽灵般的霜狼军旗"] = {
143419,
},
["钢铁风暴"] = {
143420,
143421,
145565,
145566,
182712,
182722,
260924,
273454,
273455,
382953,
},
["Clump Check"] = {
143430,
147130,
},
["动荡闪现"] = {
143433,
143471,
385081,
},
["暗言术：蛊"] = {
143438,
143443,
143879,
},
["Laser"] = {
143444,
},
["准备骑乘"] = {
143449,
193707,
293893,
},
["血腥伤口"] = {
143451,
252750,
},
["鲜血淋漓"] = {
143452,
320167,
335740,
},
["Blind Strike Precast"] = {
143455,
},
["Energize (-1)"] = {
143457,
},
["邪煞软泥怪"] = {
143458,
},
["邪煞池"] = {
143462,
},
["重塑形体"] = {
143469,
361282,
361442,
448718,
462126,
},
["英杰的决意"] = {
143482,
143483,
},
["冷静期"] = {
143484,
387379,
},
["Open Pipe Handler"] = {
143485,
},
["电磁振荡"] = {
143487,
144466,
147369,
147370,
},
["Activated Fire Handler"] = {
143489,
},
["Activated Leave Handler"] = {
143490,
},
["碎甲重击"] = {
143494,
259406,
274633,
1250394,
1270274,
1270351,
},
["熊猫人之灵"] = {
143495,
145574,
146041,
146045,
146052,
146056,
146076,
146077,
146089,
146094,
146095,
146096,
146097,
146100,
146101,
146102,
146103,
146105,
146138,
146139,
146140,
146143,
146144,
146145,
146146,
146147,
146148,
},
["金莲的羁绊"] = {
143497,
},
["英勇冲击"] = {
143500,
143713,
143715,
143716,
},
["库卡隆军旗"] = {
143501,
143535,
143536,
143591,
},
["近程射击"] = {
143505,
298017,
},
["Ga'nar Intro"] = {
143518,
},
["Ga'nar Intro - Teleport"] = {
143519,
},
["已净化"] = {
143523,
},
["Summon Deactivated Rocket Turret"] = {
143526,
},
["Summon Deactivated Turret Vehicle"] = {
143528,
},
["Set Health (10%)"] = {
143530,
},
["Siege Engineer Controller Periodic"] = {
143531,
},
["Ancient Clefthoof Bones - Inspect"] = {
143541,
},
["准备战斗"] = {
143542,
},
["跳至中心"] = {
143545,
143969,
},
["黑暗冥想"] = {
143546,
143649,
143728,
143730,
143745,
143843,
},
["Cosmetic for Fight Starter"] = {
143548,
},
["Cyclone Stalker Area Trigger"] = {
143549,
151166,
},
["Summon Fight Starter"] = {
143552,
},
["Deactivated Turret Death Report"] = {
143558,
},
["Summon Activated Turret Vehicle"] = {
143560,
},
["Summon Activated Rocket Turret"] = {
143561,
146380,
},
["干枯之沙"] = {
143562,
143567,
143736,
},
["Summon Activated Turret Placeholder"] = {
143565,
},
["沙柱"] = {
143569,
},
["热罐燃料"] = {
143570,
143572,
143575,
},
["膨胀腐蚀"] = {
143574,
143578,
143581,
},
["Launch Vignette: Scorpar Ritual"] = {
143577,
},
["携带霜狼军旗"] = {
143584,
},
["Test Banner"] = {
143585,
205651,
},
["Reverse Death"] = {
143588,
157099,
236532,
},
["激励纳兹戈林"] = {
143590,
143876,
143877,
},
["产生怒气"] = {
143597,
144278,
},
["毒性顺劈"] = {
143598,
},
["红色长剑"] = {
143605,
},
["紫色长剑"] = {
143606,
},
["蓝色长剑"] = {
143607,
},
["绿色长剑"] = {
143608,
},
["黄色长剑"] = {
143609,
},
["红色战鼓"] = {
143610,
},
["紫色战鼓"] = {
143611,
},
["蓝色战鼓"] = {
143612,
},
["绿色战鼓"] = {
143613,
},
["黄色战鼓"] = {
143614,
},
["红色炸弹"] = {
143615,
},
["紫色炸弹"] = {
143616,
},
["蓝色炸弹"] = {
143617,
},
["绿色炸弹"] = {
143618,
},
["黄色炸弹"] = {
143619,
},
["红色螳螂妖"] = {
143620,
},
["紫色螳螂妖"] = {
143621,
},
["蓝色螳螂妖"] = {
143622,
},
["绿色螳螂妖"] = {
143623,
},
["黄色螳螂妖"] = {
143624,
},
["红色法杖"] = {
143627,
},
["紫色法杖"] = {
143628,
},
["蓝色法杖"] = {
143629,
},
["绿色法杖"] = {
143630,
},
["黄色法杖"] = {
143631,
},
["碎骨重锤"] = {
143638,
145568,
},
["震波飞弹"] = {
143639,
143640,
143641,
143642,
146149,
146152,
146153,
146154,
},
["Feed Frostwolf Mount Visual"] = {
143643,
},
["Kill Credit: Vragor"] = {
143648,
},
["卡住了！"] = {
143650,
},
["Activated Turret Vehicle Fire Notification"] = {
143651,
},
["Deathtoll Quest Credit"] = {
143656,
},
["召唤杜隆坦"] = {
143663,
149297,
149298,
150150,
154239,
154240,
172923,
},
["Summon Event Bunny"] = {
143665,
155957,
},
["Vragor Exposition"] = {
143669,
},
["Skel'tik the Baleful Quest Credit"] = {
143670,
},
["Kul Bloodseeker Quest Credit"] = {
143676,
},
["携带贾纳尔的长矛"] = {
143677,
},
["虫血"] = {
143678,
},
["药剂师：净化"] = {
143686,
},
["Terrie's Awesome 5 Yard Debug Spell"] = {
143690,
},
["Terrie's Awesome 40 Yard/60 Degree Cone Debug Spell"] = {
143692,
},
["制造琥珀炸弹"] = {
143696,
144245,
},
["召唤猛冲目标"] = {
143697,
},
["猛冲"] = {
143698,
143699,
143722,
},
["闪击"] = {
143700,
143704,
148594,
199809,
199810,
199811,
199864,
},
["晕头转向"] = {
143701,
143702,
415499,
453018,
1263583,
},
["储存动能"] = {
143709,
154546,
154550,
},
["选择冲锋目标"] = {
143710,
},
["Summon Activated Laser Turret"] = {
143711,
},
["建筑工确认"] = {
143718,
},
["灵魂羁绊"] = {
143723,
143724,
144038,
306026,
314102,
319770,
},
["投掷琥珀"] = {
143733,
143759,
143761,
143966,
},
["腐蚀琥珀"] = {
143740,
},
["管道输送"] = {
143738,
143758,
143797,
143798,
143799,
144476,
145223,
145224,
145237,
145238,
148926,
},
["绝望具象"] = {
143746,
144504,
},
["Malkorok Deal 1 Damage"] = {
143747,
},
["召唤科斯卡瑞基"] = {
143748,
},
["攻势"] = {
143754,
143771,
},
["Summon Kor'scrage Stalker"] = {
143756,
},
["侵袭打击"] = {
143762,
},
["飓风仪式"] = {
143769,
},
["Summon Boulders"] = {
143772,
},
["调整攻势"] = {
143774,
},
["清除冻结"] = {
143779,
},
["炽燃之血"] = {
143781,
353236,
390213,
},
["扫描友军"] = {
143787,
},
["拖运火炮"] = {
143790,
},
["腐蚀之血"] = {
143795,
144072,
145855,
},
["冰冻之血"] = {
143801,
},
["苦痛印记"] = {
143808,
143812,
143822,
212931,
212932,
212934,
},
["Fortification Achievement"] = {
143809,
},
["Cho'gall Spawn Visual"] = {
143810,
},
["Darkness Cosmetic"] = {
143811,
},
["火葬柴堆"] = {
143818,
},
["扭曲腐蚀"] = {
143826,
},
["Laser Ground Effect Periodic"] = {
143829,
145734,
145741,
},
["Laser Ground Effect"] = {
143830,
145736,
145742,
},
["召唤霜狼斥候"] = {
143832,
},
["激光炮台瞄准"] = {
143833,
143838,
145639,
145906,
},
["Rifleman Gossip"] = {
143839,
},
["Laser Turret Bunny Scriptcast Fixate"] = {
143844,
},
["Soul Harvest"] = {
143845,
},
["亚煞极的精华"] = {
143846,
143848,
143850,
143902,
143908,
143913,
},
["召唤弗拉格尔"] = {
143859,
143890,
},
["Launch Task: Kill Thunderlords"] = {
143861,
},
["Launch Task: Stomp Scorpions"] = {
143862,
},
["Launch Task: Warm Frostpear Bulbs (Delay Cover)"] = {
143863,
},
["Laser Visual Forcecast"] = {
143866,
},
["衰变激光"] = {
143867,
146680,
},
["毁灭者"] = {
143872,
143873,
143874,
246793,
246798,
246833,
255617,
},
["Confirmation Prompt Trigger"] = {
143878,
},
["召唤利眼"] = {
143883,
},
["Summon Unit Trigger"] = {
143885,
},
["Launch Task: Two Task Test"] = {
143886,
},
["霜梨汁液"] = {
143889,
},
["Summon Ga'nar"] = {
143891,
149567,
149760,
149774,
150151,
151700,
},
["New Experimental Stats Driver"] = {
143893,
},
["Magic Gossip"] = {
143894,
},
["Splash Gossip"] = {
143895,
},
["Snare Gossip"] = {
143896,
},
["Breach"] = {
143901,
},
["丢下货物"] = {
143903,
},
["蠕虫胆汁"] = {
143920,
221368,
221372,
221378,
449765,
},
["Multistrike"] = {
143911,
143912,
},
["Readiness"] = {
143914,
},
["Scorpar Young Aura"] = {
143915,
},
["湮没"] = {
143916,
207256,
278959,
281238,
281327,
},
["Speed"] = {
143922,
},
["Lifesteal"] = {
143923,
},
["Force Cast - Toss Torch"] = {
143925,
},
["Avoidance"] = {
143927,
},
["Sturdiness"] = {
143928,
},
["Cleave"] = {
143931,
},
["Tracking a Blood Trail - Error Test"] = {
143932,
},
["Across the Dunes: Intro - Summon Vragor"] = {
143933,
},
["Across the Dunes: Intro - Summon Ga'nar"] = {
143934,
},
["General Trigger 1 (Target Self and Summons)"] = {
143935,
177405,
},
["Summon Deactivated Magnet Turret"] = {
143936,
},
["Summon Activated Magnet Turret"] = {
143938,
},
["Ambush Tracking"] = {
143943,
},
["祸不单行"] = {
143946,
143948,
143949,
143955,
},
["Glider Test"] = {
143951,
},
["腐蚀震击"] = {
144020,
},
["亵渎大地"] = {
143960,
143961,
237710,
237715,
1298457,
1298460,
1298462,
1298466,
1298684,
1307210,
1307211,
1307212,
1307213,
1314196,
},
["炼狱打击"] = {
162322,
174510,
183938,
192709,
},
["霜冻脓疮"] = {
143968,
},
["烈焰脓疮"] = {
143970,
},
["酸性脓疮"] = {
143971,
},
["坠落余烬"] = {
143973,
163292,
163295,
},
["Kill Credit: Funeral Pyre"] = {
143976,
},
["恶意突袭"] = {
143977,
143979,
143980,
143981,
143982,
143984,
143985,
},
["野生蜥蜴人"] = {
143978,
},
["Falling Ash Cosmetic"] = {
143986,
},
["丢失物品"] = {
143988,
143989,
},
["污水喷涌"] = {
143990,
143992,
},
["Crawler Mine Controller Periodic"] = {
143995,
},
["战斗宠物挑战"] = {
143999,
},
["Across the Dunes: Summon Exile Outrider A"] = {
144000,
},
["Across the Dunes: Summon Exile Outrider B"] = {
144001,
},
["Across the Dunes: Summon Exile Outrider C"] = {
144002,
},
["Across the Dunes: Summon Exile Outrider D"] = {
144003,
},
["Across the Dunes: Summon Exile Outrider E"] = {
144004,
},
["剧毒风暴"] = {
144005,
144006,
},
["Crawler Mine Jump"] = {
144008,
149161,
149837,
},
["Crawler Mine Fixate Targetting"] = {
144009,
149148,
},
["Crawler Mine Fixate"] = {
144010,
149147,
},
["Summon Activated Crawler Mine Controller"] = {
144011,
},
["Summon Disassembled Crawler Mine Vehicle"] = {
144012,
},
["Scenario: _Crafty"] = {
144015,
},
["剧毒旋风"] = {
144029,
1316351,
1316352,
1316353,
1316811,
},
["Across the Dunes: Taxi - Summon Ga'nar"] = {
144034,
},
["Across the Dunes: Taxi - Summon Vragor"] = {
144035,
},
["Ping Boss"] = {
144037,
149874,
156500,
168873,
214352,
231732,
281704,
},
["水晶破坏者"] = {
144052,
},
["灵魂窒息"] = {
144057,
144059,
},
["秽物"] = {
144064,
},
["余烬之墙"] = {
144070,
144071,
},
["碎玉雷霆"] = {
144076,
},
["Lines in the Sand: Ga'nar's Wolf Anim Kit"] = {
144083,
},
["幻影撕裂者"] = {
144084,
145408,
},
["幻影抢劫者"] = {
144085,
},
["幻影伏击者"] = {
144086,
},
["幻影风卫士"] = {
144087,
},
["幻影征服者"] = {
144088,
145409,
},
["幻影召焰者"] = {
144091,
145401,
},
["雷神军旗"] = {
144092,
},
["音波共鸣"] = {
144094,
159114,
},
["已测算"] = {
144095,
},
["Gronn Meat-Slam"] = {
144099,
},
["火焰大锅"] = {
144100,
},
["使用大锅"] = {
144101,
},
["跳上来！"] = {
144102,
153920,
},
["寒冰大锅"] = {
144104,
},
["剧毒大锅"] = {
144105,
},
["飞翼冲击"] = {
144106,
335853,
396350,
},
["中毒反应"] = {
144107,
},
["雷神飞跃"] = {
144109,
153921,
},
["孤立打击"] = {
144114,
},
["滋养之水"] = {
144117,
150022,
405101,
},
["琥珀屏障"] = {
144120,
},
["清除脆弱打击"] = {
144122,
},
["清除基因变异"] = {
144123,
},
["清除挥砍"] = {
144124,
},
["Cauldron Ice Check"] = {
144125,
},
["Summon Ice Boss"] = {
144128,
},
["Cauldron Fire Check"] = {
144135,
},
["Summon Fire Boss"] = {
144136,
237277,
},
["Summon Poison Boss"] = {
144137,
},
["Cauldron Poison Check"] = {
144139,
},
["Vertex Color Lime Green"] = {
144140,
},
["魂灵之界"] = {
144145,
},
["页岩喷发"] = {
144146,
144147,
395188,
395195,
395202,
},
["Fade To Black"] = {
144149,
},
["攻城炮火"] = {
144153,
144198,
144199,
146854,
148840,
148841,
148860,
148861,
271244,
271245,
286364,
},
["着陆姿态"] = {
144157,
},
["Feed Wolves Aura"] = {
144169,
},
["Feed Wolves - Clean Up"] = {
144170,
},
["灌魔之灵"] = {
144172,
144175,
288117,
},
["格洛坦假死"] = {
144173,
},
["专注苦痛"] = {
144174,
1293236,
},
["Dust Puff When Moving"] = {
144177,
},
["Dust Puff While Moving Effect"] = {
144179,
},
["烈焰尾击"] = {
144181,
},
["Permanent Feign Death (No Anim, Stun, Untrackable)"] = {
144184,
374552,
1215236,
1217923,
},
["冰母奶酪"] = {
144185,
},
["Oasis Waterking Quest Credit"] = {
144186,
},
["库拉克阿坎死了"] = {
144189,
},
["Summon Vragor (Companion Aura)"] = {
144196,
},
["气泡上浮"] = {
144197,
},
["地火突刺"] = {
144209,
144220,
144221,
144296,
148823,
},
["Gorgrond Bugs"] = {
144211,
},
["自动修复射线"] = {
144212,
144213,
145701,
},
["Stalker Clean-up Aura"] = {
144217,
},
["Ash Elemental Spawn"] = {
144222,
},
["气泡下沉"] = {
144223,
},
["超载激光"] = {
144228,
458209,
458217,
458695,
},
["破开"] = {
144229,
362200,
},
["召唤酒灵"] = {
144235,
},
["图像识别"] = {
144236,
},
["Close Pipe Handler"] = {
144242,
},
["传动死亡射线"] = {
144282,
144284,
149016,
},
["捕掠"] = {
144285,
144286,
178503,
},
["On Conveyor"] = {
144287,
},
["毒雾图腾"] = {
144288,
},
["污流图腾"] = {
144289,
},
["灰火图腾"] = {
144290,
},
["锈铁图腾"] = {
144291,
},
["Turret Death Ping"] = {
144292,
},
["Firefly Light Test"] = {
144295,
},
["召唤厄托克"] = {
144298,
},
["损坏的潜水头盔"] = {
144299,
144301,
216417,
245498,
293934,
293936,
293937,
},
["Generic Dummy Aura 3"] = {
144313,
},
["Waterlord Flies"] = {
144314,
},
["触手可及"] = {
144325,
144326,
144332,
},
["回旋锯刃"] = {
144327,
144356,
144375,
258906,
},
["钢铁之坟"] = {
144328,
144329,
144334,
},
["钢铁囚笼"] = {
144330,
144331,
},
["傲气值"] = {
144343,
},
["召唤夺日者先锋军代表"] = {
144345,
},
["Clear Quest (Sunreaver Onslaught I)"] = {
144346,
},
["召唤肯瑞托远征军代表"] = {
144347,
},
["Clear Quest (Kirin tor Offensive I)"] = {
144348,
},
["召唤潜水头盔"] = {
144349,
147196,
},
["Across the Dunes: Summon Intro"] = {
144350,
},
["傲慢标记"] = {
1234382,
1234383,
1234384,
1234385,
1234386,
},
["泰坦之赐"] = {
144359,
144363,
146594,
307528,
313698,
443264,
472270,
},
["酒灵消亡"] = {
144361,
144368,
147371,
},
["遗言"] = {
144370,
199683,
199816,
215776,
263716,
},
["Quest - Default Interact Objective Placement Visual State"] = {
404406,
},
["血肉爆炸"] = {
144378,
},
["自我膨胀"] = {
144380,
376583,
376584,
},
["神鹤展翅"] = {
144385,
},
["Crane Wings Starting Knockback"] = {
144387,
},
["敲碎石头"] = {
144388,
},
["众望所归！！！"] = {
144389,
},
["碎石之锤"] = {
144393,
177407,
304934,
},
["Create Crane Feather Area Trigger"] = {
144395,
},
["蕉扇"] = {
144398,
},
["强力猛击"] = {
144401,
259551,
290462,
1297797,
1297861,
1307116,
1310033,
1318176,
},
["Test Damage"] = {
144402,
},
["基础坦克：白银"] = {
144412,
},
["基础坦克：黄金"] = {
144413,
},
["基础坦克：无限"] = {
144414,
},
["基础坦克：青铜"] = {
144415,
},
["泰罗克的遗产"] = {
144425,
},
["场景战役：天神比武大会"] = {
144432,
},
["混沌裂隙"] = {
354642,
354849,
354867,
354887,
},
["Item - Warrior T16 DPS 2P Bonus"] = {
144436,
},
["勃然大怒"] = {
144438,
},
["Item - Warrior T16 DPS 4P Bonus"] = {
144441,
},
["死亡裁决"] = {
144442,
198500,
341098,
360150,
360151,
360174,
360175,
363772,
363774,
368439,
368591,
368592,
368593,
368612,
368707,
},
["爆裂气泡"] = {
273309,
273335,
411163,
},
["Combo Strike Override 1"] = {
144446,
},
["Combo Strike Override 2"] = {
144447,
},
["清除"] = {
144448,
144449,
144450,
144626,
147657,
150799,
150852,
281604,
1236150,
1246506,
1288868,
},
["Talon Storm"] = {
144453,
144454,
},
["灵风拂面"] = {
144455,
190842,
190843,
190845,
190850,
191822,
191844,
210880,
251070,
251071,
251113,
251114,
255533,
279705,
279706,
},
["阿兰卡航线"] = {
144457,
},
["激光散射"] = {
144460,
},
["[DND] Shadowy Ghost Visual"] = {
144465,
180343,
203036,
},
["燃烧护甲"] = {
334417,
},
["烈焰之歌"] = {
144471,
1228226,
},
["希望信标"] = {
144473,
144474,
144475,
1271402,
},
["Spawn Victory Orb"] = {
144478,
144490,
144491,
145241,
145242,
145243,
146716,
},
["显示类型"] = {
144486,
},
["爆裂焦油"] = {
144492,
331287,
},
["炽焰新星"] = {
144493,
},
["鲁莽防御"] = {
144499,
144500,
},
["[DND] Wolf Boss Visual"] = {
144501,
},
["Item - Warrior T16 Protection 4P Bonus"] = {
144502,
},
["Item - Warrior T16 Protection 2P Bonus"] = {
144503,
},
["Instakill Vehicle"] = {
144508,
},
["炮台爆炸"] = {
144510,
},
["Monkey Guru - Costume"] = {
144511,
},
["背袭"] = {
144512,
},
["纠缠腐蚀"] = {
311261,
},
["Teleport To East  Door"] = {
144518,
},
["减速撕咬"] = {
144519,
257478,
259880,
384575,
384577,
384579,
},
["守护"] = {
144520,
163725,
199650,
234885,
234886,
234889,
234892,
234897,
234898,
248638,
395111,
},
["伤害输出者"] = {
144521,
},
["玉火之箭"] = {
144532,
144541,
144545,
},
["玉火之墙"] = {
144533,
},
["玉火烈焰"] = {
144537,
},
["暗影湾"] = {
144549,
},
["腐化囚笼"] = {
144550,
144552,
144559,
},
["盾之守护"] = {
144551,
},
["迫击弹幕"] = {
144553,
144555,
},
["Appearance - Horde Tank"] = {
144560,
},
["Appearance - Horde Melee"] = {
144561,
},
["Appearance - Horde Caster"] = {
144562,
},
["野火占星师"] = {
144565,
},
["Item - Paladin T16 Protection 4P Bonus"] = {
144566,
},
["Teleport To North Door"] = {
144577,
},
["Teleport To West Door"] = {
144578,
},
["月牙之泪"] = {
144702,
},
["Item - Paladin T16 Protection 2P Bonus"] = {
144580,
},
["先祖狂怒"] = {
269976,
},
["Item - Paladin T16 Retribution 2P Bonus"] = {
144586,
},
["御风"] = {
144591,
},
["Superman Wisp State"] = {
144592,
},
["Item - Paladin T16 Retribution 4P Bonus"] = {
144593,
},
["巨人之足"] = {
144597,
},
["漂移"] = {
144599,
1233916,
},
["test spell"] = {
144600,
},
["test spell 2"] = {
144601,
},
["召唤狼群"] = {
144602,
144604,
256488,
},
["Drift Aura"] = {
144605,
},
["神牛之韧"] = {
144606,
144607,
},
["强震"] = {
144611,
144612,
168940,
195801,
195827,
195828,
279736,
},
["Item - Paladin T16 Holy 4P Bonus"] = {
144613,
},
["HMC Dummy Effect Periodic Aura B"] = {
144617,
},
["HMC Dummy Effect Periodic Aura C"] = {
144618,
},
["帝王福音"] = {
144622,
},
["水下猢狲宝藏"] = {
144623,
},
["Item - Paladin T16 Holy 2P Bonus"] = {
144625,
},
["泰坦猛击"] = {
144628,
223130,
395301,
},
["裂变闪电"] = {
284112,
288205,
},
["Item - Hunter T16 2P Bonus"] = {
144637,
},
["幽灵猛击"] = {
144638,
144652,
444333,
445016,
},
["虎扑"] = {
144640,
186084,
192545,
192546,
192551,
192552,
192553,
194459,
199147,
199165,
200062,
202208,
202516,
214240,
214241,
214245,
214248,
214251,
214253,
214294,
215137,
215231,
218580,
},
["Item - Hunter T16 4P Bonus"] = {
144641,
},
["真气弹幕"] = {
144642,
144643,
},
["钢铁之星冲击"] = {
144645,
144653,
148299,
149468,
},
["Shockwave Missile Visual"] = {
144647,
146155,
},
["爆破专家"] = {
144648,
378937,
},
["无限波次"] = {
144651,
144763,
145086,
},
["钢铁之星穿刺"] = {
144655,
},
["穿透腐蚀"] = {
144657,
},
["Battle Pet - Chaos"] = {
144665,
144902,
},
["龟壳震击"] = {
274355,
274356,
274357,
},
["野蛮天性"] = {
144670,
145737,
},
["Item - Hunter T16 BM 4P Player Driver"] = {
144671,
},
["蛛形地雷"] = {
144673,
144705,
470542,
470543,
},
["黑曜石墙"] = {
144675,
},
["翻滚烈焰"] = {
144677,
144680,
144681,
},
["Ordos Cosmetic State"] = {
144682,
},
["烈焰之池"] = {
144692,
144693,
254802,
},
["无尽苦难"] = {
208598,
390268,
},
["内省"] = {
144717,
144724,
144725,
144726,
144727,
146826,
146827,
146828,
146829,
146830,
146831,
146832,
146833,
146834,
146835,
146836,
146837,
343729,
},
["爆炸倒数"] = {
144732,
144753,
144754,
144755,
157867,
},
["腐蚀精华"] = {
144733,
148452,
},
["无限得分"] = {
144735,
},
["腐蚀具象"] = {
144739,
},
["腐蚀裂隙"] = {
144741,
144742,
144982,
144984,
147186,
147199,
147205,
147210,
147211,
287417,
},
["饥肠辘辘"] = {
144747,
146498,
152647,
159631,
159632,
159700,
181878,
258876,
280037,
280754,
280824,
299492,
310204,
312327,
312328,
327823,
332787,
359958,
360408,
361741,
372441,
427602,
438490,
439069,
439070,
439333,
439599,
1238799,
1265629,
1269561,
1269568,
1269593,
1269625,
},
["Item - Druid T16 Balance 4P Bonus"] = {
144756,
},
["Increased All Resist 05"] = {
144757,
},
["亵渎武器"] = {
144760,
145880,
},
["蛛形地雷冲击"] = {
144766,
},
["Item - Druid T16 Balance 2P Bonus"] = {
144767,
},
["[DND] Moon Moon Jump"] = {
144769,
144830,
},
["Dummy to Fin Longpaw"] = {
144775,
},
["Manifestation Spawn"] = {
144778,
},
["鬼魅符文"] = {
144783,
},
["本我具象"] = {
144784,
144800,
},
["强力爆炸"] = {
144791,
},
["雷霆之矛"] = {
144805,
144807,
144811,
169232,
},
["召唤邪瓣"] = {
144810,
},
["强化亵渎武器"] = {
144818,
},
["释放"] = {
144832,
146173,
146174,
160606,
181547,
182682,
190979,
202595,
212117,
234025,
236723,
254972,
255889,
256174,
258544,
262085,
263850,
264017,
265373,
272117,
272857,
289188,
297416,
302375,
302489,
315595,
327913,
327914,
330821,
332317,
334079,
342826,
344391,
347724,
352607,
362196,
362310,
368956,
369914,
370488,
372301,
374581,
386290,
408028,
440460,
470913,
1257538,
1287193,
},
["被点击"] = {
144834,
},
["Item - Druid T16 Feral 4P Bonus"] = {
144841,
},
["Phase Two Transform"] = {
144842,
},
["巨型腐化物"] = {
144848,
},
["冷静的试炼"] = {
144849,
},
["信赖的试炼"] = {
144850,
146712,
},
["自信的试炼"] = {
144851,
},
["Transition Visual"] = {
144852,
145222,
146756,
146845,
},
["临终之赐"] = {
144854,
},
["Item - Druid T16 Feral 2P Bonus"] = {
144864,
},
["进入亚煞极之境"] = {
144866,
144867,
144868,
144870,
144878,
147266,
},
["Item - Druid T16 Restoration 2P Bonus"] = {
144869,
},
["修缮贤哲"] = {
144871,
},
["Item - Druid T16 Restoration 4P Bonus"] = {
144875,
},
["Item - Druid T16 Guardian 2P Bonus"] = {
144879,
},
["Item - Druid T16 Guardian 4P Bonus"] = {
144887,
},
["乌索克之威"] = {
144888,
},
["魁麟守护者"] = {
144889,
},
["Bug 365757 Fired!"] = {
144890,
},
["Bug 365757 Jump"] = {
144891,
},
["Teleport To South Door"] = {
144895,
},
["Item - Death Knight T16 DPS 2P Bonus"] = {
144899,
},
["Fury Prison"] = {
144900,
},
["死亡笼罩"] = {
144901,
},
["Item - Death Knight T16 DPS 4P Bonus"] = {
144907,
},
["Item - Death Knight T16 DPS 4P Bonus (Hidden)"] = {
144909,
},
["傲气迸发"] = {
144910,
},
["焦油爆炸"] = {
271624,
},
["亚煞极之佑"] = {
144920,
},
["硬化血肉"] = {
144922,
145218,
},
["套索"] = {
144932,
144935,
145040,
151038,
158722,
167097,
167098,
215286,
215287,
248722,
253493,
253494,
420910,
420912,
420914,
1218555,
},
["Item - Death Knight T16 Blood 2P Bonus"] = {
144934,
},
["吸收能量"] = {
144946,
207448,
207459,
211692,
224159,
224360,
1236811,
},
["白骨之墙"] = {
144948,
145719,
324833,
},
["Item - Death Knight T16 Blood 4P Bonus"] = {
144950,
},
["投影"] = {
144952,
145066,
145526,
146822,
337300,
367248,
},
["死亡使者"] = {
144953,
238080,
297549,
408376,
},
["亚煞极之境"] = {
144954,
144958,
145647,
},
["Ambient FX"] = {
144955,
},
["汤面"] = {
144957,
145883,
146440,
147143,
147144,
149020,
},
["熊猫人八宝汤面"] = {
146442,
},
["Item - Shaman T16 Enhancement 2P Bonus"] = {
144962,
},
["元素涌动"] = {
144964,
},
["Item - Shaman T16 Enhancement 4P Bonus"] = {
144966,
},
["Lava Lash Highlight (DND)"] = {
144967,
},
["近战斗士"] = {
144975,
},
["施法者"] = {
144977,
225958,
},
["中型腐化物"] = {
144979,
},
["大型腐化物"] = {
144980,
},
["腐蚀漩涡"] = {
145036,
},
["Glyph Boss Credit"] = {
144990,
144991,
144992,
},
["Whirling Corruption Additional Missile"] = {
144994,
},
["Item - Shaman T16 Elemental 2P Bonus"] = {
144998,
},
["元素释放"] = {
144999,
},
["Item - Shaman T16 Elemental 4P Bonus"] = {
145003,
},
["Item - Monk T16 Windwalker 2P Bonus"] = {
145004,
},
["释放腐化物"] = {
145005,
145006,
145007,
145768,
145769,
},
["踏风连击奖励"] = {
145008,
},
["命运闪回"] = {
145009,
145010,
145014,
145015,
},
["食人魔战利品"] = {
145011,
145013,
},
["食人魔灵感"] = {
145012,
145018,
},
["Item - Monk T16 Windwalker 4P Bonus"] = {
145022,
},
["强化腐蚀漩涡"] = {
145023,
},
["雪怒之精"] = {
145024,
},
["半跪的狙击手"] = {
145028,
},
["Rewind Fate Visual"] = {
145031,
},
["Feign Death, Sha Victim, Untrackable"] = {
145034,
146331,
146348,
},
["汤面餐车"] = {
145063,
146931,
146933,
146936,
149108,
},
["驾驭奇美拉"] = {
145041,
145042,
},
["Item - Monk T16 Brewmaster 2P Bonus"] = {
145049,
},
["砮皂之佑"] = {
145051,
442747,
442749,
},
["Item - Monk T16 Brewmaster 4P Bonus"] = {
145055,
},
["净化治疗"] = {
145056,
},
["什锦汤面餐车"] = {
145083,
146934,
146937,
149110,
},
["熊猫人八宝汤面餐车"] = {
145084,
146935,
146938,
149113,
},
["亚煞极之触"] = {
145163,
},
["传送门守护者哈萨贝尔"] = {
145069,
},
["Item - Warlock T16 2P Bonus"] = {
145072,
},
["腐化物残渣"] = {
145074,
},
["强能之握"] = {
145082,
},
["炽燃之怒"] = {
145085,
146043,
183854,
},
["基础治疗：白银"] = {
145087,
},
["基础治疗：黄金"] = {
145088,
},
["基础治疗：无限"] = {
145089,
},
["基础治疗：青铜"] = {
145090,
},
["Item - Warlock T16 4P Bonus"] = {
145091,
},
["活性毒素"] = {
452278,
454044,
},
["闪电之舞"] = {
145102,
145104,
},
["混合物"] = {
145118,
},
["呼叫援军！"] = {
145119,
},
["奥术灌魔"] = {
145120,
147882,
147883,
147884,
},
["爆裂腐蚀"] = {
145126,
145128,
145194,
},
["Kill Credit: Goren Wave"] = {
145130,
},
["萃取腐化物"] = {
145139,
145140,
145143,
145144,
145145,
145149,
155226,
},
["侦察"] = {
145148,
450772,
450839,
450841,
},
["Draka Exposition 1"] = {
145150,
},
["血腥爪击"] = {
145152,
319439,
},
["塞纳留斯的梦境"] = {
145162,
158497,
158501,
158504,
372119,
372152,
372523,
},
["电磁屏障"] = {
145154,
146663,
},
["Hunter's Mark Chest Test"] = {
145160,
},
["灰烬精通"] = {
145164,
},
["Ember Master Hidden Cooldown"] = {
145165,
},
["Lavalisk State"] = {
145168,
},
["食人魔打击"] = {
145173,
145181,
},
["Item - Priest T16 Shadow 2P Bonus"] = {
145174,
},
["Item - Priest T16 Shadow 4P Bonus"] = {
145179,
},
["凶暴之矛"] = {
145184,
145186,
145187,
145189,
},
["绝望之握"] = {
145207,
},
["Item - Rogue T16 2P Bonus"] = {
145185,
},
["无声利刃"] = {
145193,
},
["幻影虫巢咏者"] = {
145198,
},
["音波冲击"] = {
145200,
175781,
464487,
464488,
},
["幻影侍水僧"] = {
145204,
},
["Item - Rogue T16 4P Bonus"] = {
145210,
},
["手法娴熟"] = {
145211,
341543,
381839,
391983,
397132,
413407,
},
["怒意宣泄"] = {
145212,
145214,
145216,
},
["Forger Aura"] = {
145220,
},
["盲目憎恨"] = {
145571,
},
["Jump To Ground"] = {
145231,
161346,
},
["龙喉掌旗官"] = {
145232,
},
["Throw Axe At Heart"] = {
145235,
},
["库卡隆掌旗官"] = {
145239,
},
["Phase Three Transform"] = {
145246,
145598,
},
["毒药宗师"] = {
145249,
},
["Item - Mage T16 2P Bonus"] = {
145251,
},
["法力高超"] = {
145252,
},
["Item - Mage T16 4P Bonus"] = {
145257,
},
["幻影隧道工"] = {
145258,
},
["御火能手"] = {
145261,
},
["Ceature XForm"] = {
145265,
},
["Scene - Giantland Corpses"] = {
145268,
},
["磨合阶段"] = {
145269,
},
["Create Conveyor Trigger"] = {
145272,
},
["熔岩之锤"] = {
145277,
},
["斗转乾坤"] = {
145288,
145369,
},
["光球"] = {
145299,
145705,
321296,
},
["Item - Priest T16 Healer 2P Bonus"] = {
145306,
},
["Shatter Frostfire Prison"] = {
145313,
},
["Wall of Ice"] = {
145314,
},
["召唤克鲁纳里斯"] = {
145316,
},
["Razor Hill - 5.4 - Shaman Heal Trigger"] = {
145326,
},
["德拉卡的图腾"] = {
145322,
},
["救死扶伤"] = {
196537,
196539,
196547,
},
["舀酒"] = {
145881,
},
["Item - Priest T16 Healer 4P Bonus"] = {
145334,
},
["Shoot Magic Ritual Stuff"] = {
145338,
145339,
},
["艾索洛托斯之赐"] = {
145342,
146091,
},
["Speak with Rota Surehide"] = {
145343,
},
["Headcount: Summon Frostwolf Grunt Conversation Bunny"] = {
145348,
},
["电磁套索"] = {
145351,
145358,
},
["携带雪球"] = {
145359,
},
["Permanent Feign Death (Stun, Untrackable, Uninteractible, Immune)"] = {
145362,
},
["Permanent Feign Death (Stun, Untrackable, Immune)"] = {
145363,
165097,
169093,
300332,
381913,
},
["护物心切"] = {
145365,
},
["Draka Exposition 2"] = {
145368,
},
["狂怒牢笼"] = {
145376,
161613,
161624,
161627,
161647,
},
["Item - Shaman T16 Restoration 2P Bonus"] = {
145378,
},
["Item - Shaman T16 Restoration 4P Bonus"] = {
145380,
},
["Item - Shaman T16 Restoration 4P Cosmetic"] = {
145384,
},
["灵魂行者勇士"] = {
145385,
},
["Pale Capture Quest Credit"] = {
145387,
},
["时空错乱"] = {
145389,
},
["Item - Shaman T16 Restoration 4P Summon Dummy Cast"] = {
145390,
},
["Item - Shaman T16 Restoration 4P Heal Trigger"] = {
145394,
},
["Iron March Light Visual"] = {
145395,
},
["Item - Shaman T16 Restoration 4P Heal Target Dummy"] = {
145399,
},
["召唤飞毛腿"] = {
145412,
},
["Item - Monk T16 Mistweaver 2P Bonus"] = {
145439,
},
["Item - Monk T16 Mistweaver 4P Bonus"] = {
145449,
},
["迷雾波"] = {
145450,
},
["Automated Shredder Death Notify"] = {
145453,
},
["召唤阿胡拉"] = {
145454,
145463,
145473,
},
["召唤马鲁夫"] = {
145455,
145464,
},
["召唤霍戈"] = {
145456,
145465,
145474,
145476,
145478,
},
["召唤阿卡玛"] = {
145466,
145475,
145477,
148873,
164798,
165089,
222822,
},
["On Platform"] = {
145480,
},
["元素牢笼"] = {
145482,
},
["德拉卡和德雷克塔尔在旁"] = {
145491,
},
["The Ascent - Clean up"] = {
145492,
},
["Kill Credit: Draka"] = {
145498,
},
["强效治疗"] = {
145500,
150907,
},
["Into the Boneslag: Summon Lokra"] = {
145501,
},
["Kill Credit: Exurotus"] = {
145502,
},
["Into the Boneslag: Summon Asha"] = {
145503,
},
["德雷克塔尔的仪式"] = {
145504,
},
["Fury of Frostfire - Clean up"] = {
145505,
172696,
},
["Carrying Drek'thar's Totem"] = {
145506,
},
["Fury of Frostfire - Anvillix Clean-Up"] = {
145507,
},
["库卡隆窒息"] = {
145509,
145510,
145511,
},
["衰退腐化物"] = {
145516,
},
["巨岩碾压"] = {
145519,
},
["远古巨岩"] = {
145521,
},
["活化打击"] = {
145523,
250490,
},
["小传送门"] = {
145524,
145531,
149564,
},
["贿赂"] = {
294389,
294393,
},
["Cosmetic - Burning Hanging Warlock"] = {
145567,
},
["被锁住"] = {
145572,
149249,
149250,
151543,
192195,
192196,
192198,
192200,
192214,
192485,
192486,
201792,
201793,
207879,
207892,
226146,
226172,
226182,
226197,
226199,
229367,
235205,
235207,
235208,
235210,
247913,
253251,
270388,
271027,
299155,
300162,
300163,
300165,
301788,
321309,
324708,
324709,
333788,
333904,
335360,
336590,
340337,
343528,
343546,
343654,
344216,
344945,
346165,
349956,
350701,
351319,
351954,
352180,
357940,
358155,
359100,
359894,
432223,
432231,
432232,
1224585,
},
["Cindermaw Quest Credit"] = {
145577,
},
["蓄势待发！"] = {
145580,
},
["火尘灌注"] = {
145582,
},
["Flaming Goren Death"] = {
145586,
145587,
},
["邪煞之云"] = {
145590,
145591,
227623,
},
["Flaming Goren Death - Kill Credit"] = {
145596,
},
["Goblin Cosmetic"] = {
145597,
},
["Goblin Cosmetic (Dead)"] = {
145600,
},
["5.4 - Cosmetic - Healing Tide Totem Aura"] = {
145601,
},
["Outland Prophecy"] = {
145607,
},
["熔岩四溅"] = {
145618,
},
["Dominance"] = {
145620,
},
["熔岩池"] = {
145621,
403383,
1214075,
},
["释放地精"] = {
145623,
},
["进入检疫空间"] = {
145633,
},
["炽热熔岩"] = {
145673,
353247,
},
["控制强力恶魔"] = {
145646,
},
["眼镜蛇射击"] = {
193455,
213829,
284223,
291363,
300646,
300647,
425649,
427406,
},
["苦痛相连"] = {
145655,
},
["Gamon Cosmetic State"] = {
145662,
},
["Gamon Chain 1"] = {
145669,
},
["Gamon Chain 2"] = {
145670,
},
["解开锁链"] = {
145671,
},
["Draka's Earth Elemental Totem"] = {
145678,
},
["10% health"] = {
145683,
285069,
},
["Draka Exposition 3"] = {
145703,
},
["疾风炸弹"] = {
145712,
145714,
},
["超载激光发射"] = {
145721,
},
["天使之翼雕文"] = {
145722,
145724,
},
["Meet Us at Starfall Outpost: Quest Accept Client-Side Scene"] = {
145723,
},
["抗性图腾"] = {
145729,
145732,
},
["Item - Hunter T16 BM 4P Pet Driver"] = {
145738,
},
["钉刺地雷"] = {
145740,
146682,
154267,
},
["奴隶锁链"] = {
145744,
148616,
},
["Launch Task: Thunderlord Armbands"] = {
145745,
},
["Into the Boneslag: Summon Gana"] = {
145749,
},
["Into the Boneslag: Summon Makar"] = {
145750,
},
["Permanent Feign Death (No Anim)"] = {
145751,
},
["召唤训练有素的秃鹰"] = {
145753,
},
["烈焰清道夫"] = {
145755,
},
["Land of Giants - Clean up"] = {
145756,
},
["先锋之链"] = {
145761,
},
["先锋之击"] = {
145764,
},
["检疫安全措施"] = {
145773,
145776,
145779,
},
["土之壁垒"] = {
145778,
},
["Chain Trip"] = {
145788,
145837,
},
["德拉卡就在附近"] = {
145792,
325522,
326106,
},
["Soul Shards of Summoning: Event to Cordana Aura Spacer"] = {
145795,
},
["Companion Clean Up"] = {
145797,
},
["召唤奥格洛克"] = {
145798,
},
["加尔鲁什能量"] = {
145801,
},
["煞能"] = {
145809,
145810,
437544,
},
["Iron March Client Scene"] = {
145811,
},
["滋长的傲气"] = {
145818,
},
["Cancel Client Scene"] = {
145819,
204665,
},
["琥珀之壳"] = {
145828,
},
["匠灵击倒"] = {
145854,
},
["Void Rift State"] = {
145856,
245439,
},
["科达娜·邪歌"] = {
145859,
},
["丢肉块"] = {
145860,
213137,
},
["GB-11010“末日决战”级防御系统"] = {
145864,
},
["Stake Visual"] = {
145878,
},
["面条"] = {
145884,
},
["碗"] = {
145885,
145886,
},
["沸汤"] = {
145887,
},
["自负"] = {
145894,
145895,
145897,
},
["利齿狂暴"] = {
145907,
145908,
},
["Immerseus Bonus"] = {
145909,
},
["Fallen Protectors Bonus"] = {
145910,
},
["Norushen Bonus"] = {
145911,
},
["Sha of Pride Bonus"] = {
145912,
},
["Galakras Bonus"] = {
145913,
},
["Iron Juggernaut Bonus"] = {
145914,
},
["Dark Shaman Bonus"] = {
145915,
},
["General Nazgrim Bonus"] = {
145916,
},
["Malkorok Bonus"] = {
145917,
},
["Siegecrafter Blackfuse Bonus"] = {
145918,
},
["Spoils of Pandaria Bonus"] = {
145919,
},
["Thok the Bloodthirsty Bonus"] = {
145920,
},
["Klaxxi Paragons Bonus"] = {
145921,
},
["Garrosh Hellscream Bonus"] = {
145922,
},
["Immerseus Bonus Loot"] = {
145923,
163435,
},
["Fallen Protectors Bonus Loot"] = {
145924,
163533,
},
["Norushen Bonus Loot"] = {
145925,
165021,
},
["Sha of Pride Bonus Loot"] = {
145926,
165037,
},
["Galakras Bonus Loot"] = {
145927,
165038,
},
["Iron Juggernaut Bonus Loot"] = {
145928,
165041,
},
["Dark Shaman Bonus Loot"] = {
145929,
165043,
},
["General Nazgrim Bonus Loot"] = {
145930,
165044,
},
["Malkorok Bonus Loot"] = {
145931,
165045,
},
["Siegecrafter Blackfuse Bonus Loot"] = {
145932,
165048,
},
["Spoils of Pandaria Bonus Loot"] = {
145933,
165046,
},
["Thok the Bloodthirsty Bonus Loot"] = {
145934,
165047,
},
["Klaxxi Paragons Bonus Loot"] = {
145935,
165049,
},
["Garrosh Hellscream Bonus Loot"] = {
145936,
165050,
},
["碎颅者之怒"] = {
145937,
},
["原斧打击"] = {
145938,
},
["目空一切"] = {
145940,
},
["傲慢"] = {
145941,
234115,
234317,
340186,
340384,
340880,
342333,
},
["虚荣"] = {
145942,
},
["战场羁绊"] = {
145943,
},
["煞能重击"] = {
145944,
},
["Shadowy Ghost Cosmetic Spawn Spell"] = {
145945,
176005,
176006,
},
["Giantstalker - Clean up"] = {
145947,
},
["火化霜狼尸体"] = {
145949,
},
["Garrosh Hellscream Push Loot 2"] = {
145952,
},
["Garrosh Hellscream Push Loot 2.1"] = {
145954,
},
["迅疾"] = {
389865,
},
["Garrosh Hellscream Push Loot 2.2"] = {
145956,
},
["Jump Charge 5 Yards in Front of Target"] = {
145970,
},
["Jump Charge 5 Yards in Front of/Away from Target"] = {
145972,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 1 - 10p Spawn"] = {
145973,
},
["大门通道"] = {
145979,
},
["Jump Charge 5 Yards Away from Target"] = {
145980,
},
["Spawn Dead"] = {
146007,
},
["Cosmetic - Chains (Above Base -> Left Hand, Thinner, Straight)"] = {
146013,
},
["Cosmetic - Chains (Above Base -> Right Hand, Thinner, Straight)"] = {
146014,
},
["挣脱锁链"] = {
146026,
147145,
149340,
192495,
222017,
360047,
363186,
},
["炽热弹头"] = {
146028,
147073,
147160,
},
["Forger Crafting"] = {
146030,
},
["Catching His Eye: Summon Cordana Felsong at Starfall Outpost"] = {
146048,
},
["血吼"] = {
146058,
},
["召唤狂妄混合物"] = {
146062,
146084,
146086,
146087,
146088,
},
["百步之刃"] = {
146068,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 2 - 10p Spawn"] = {
146079,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 3 - 10p Spawn"] = {
146080,
},
["Hemet's Happy Hunting Grounds: Hemet's Chair & Base Anim Kit"] = {
146082,
},
["Poof"] = {
146083,
159046,
188947,
},
["Kill Credit - Shadowmoon Valley - Kill Wolfkill - JP3"] = {
146085,
},
["Launch Quest Prune the Podlings"] = {
146090,
},
["Overcharged Visual"] = {
146092,
},
["Fragment - Cosmetic Toss Spell"] = {
146093,
},
["鸣水之杖"] = {
146098,
146099,
},
["重力踩踏"] = {
146107,
},
["原初之斧"] = {
146108,
},
["Catching His Eye: Cordana Felsong at Crossroads Area Trigger Client-Side Scene"] = {
146109,
},
["召唤艾索洛托斯的精华"] = {
146112,
},
["After Them!: Summon Lokra"] = {
146114,
},
["Summon Essence of Exurotus - Missile"] = {
146115,
},
["Magnetic Crush Visual"] = {
146123,
},
["Catching His Eye: Cordana Felsong at Cave Entrance Area Trigger Client-Side Scene"] = {
146129,
},
["Cosmetic - Fel Fire Channeling Omni"] = {
146130,
},
["燃怒之爪"] = {
146141,
},
["Hemet's Happy Hunting Grounds: Hemet Fires Grenade Launcher"] = {
146151,
},
["蕨人水晶"] = {
146156,
146212,
},
["邪能诅咒"] = {
146161,
146164,
147629,
183887,
},
["Catching His Eye: Event to Khadgar Aura Spacer"] = {
146165,
},
["释怒"] = {
146168,
},
["崩裂"] = {
146179,
156933,
156934,
},
["神鹤疾风腿"] = {
146180,
146182,
146185,
},
["Launch Task: Lighting the Way"] = {
146181,
},
["暗矛之怒"] = {
146184,
},
["狂野之傲"] = {
146187,
},
["龙威显赫"] = {
146189,
216255,
353584,
},
["Ominous Portents: Vial of Moonwater Blocking Aura"] = {
146192,
},
["砮皂之韧"] = {
147281,
148010,
148958,
264022,
264023,
440832,
},
["雪怒之捷"] = {
146194,
147891,
148957,
149276,
452117,
452130,
452137,
},
["Shrouding Stones: Shrouding Stone Knockback on Open"] = {
146196,
},
["玉珑之精"] = {
148954,
440835,
},
["赤精之魂"] = {
146200,
148956,
},
["战兽击杀"] = {
146203,
},
["妒忌"] = {
146324,
},
["Launch Quest Collect Karabor Axes"] = {
146224,
},
["Launch Quest Collect Karabor Weapons - JP3"] = {
146229,
},
["Launch Quest Deadly Bunnies"] = {
146231,
},
["Catching His Eye: Captured All-Seeing Eye's Chains"] = {
146234,
},
["制造腰带"] = {
454413,
1270702,
},
["制造靴子"] = {
454310,
1270713,
},
["制造胸甲"] = {
289093,
289094,
289095,
289145,
289146,
289147,
424326,
454408,
469461,
1270715,
},
["制造手套"] = {
1270712,
},
["制造头盔"] = {
289097,
289098,
289099,
289148,
289150,
289151,
454410,
1270711,
},
["制造护腿"] = {
1270708,
},
["制造护肩"] = {
230395,
230447,
289027,
289090,
289092,
289142,
289143,
289144,
454412,
1270705,
},
["制造护腕"] = {
240433,
454414,
1270716,
},
["制造戒指"] = {
243301,
1270706,
},
["震怒"] = {
146245,
253385,
261777,
},
["制造斗篷"] = {
1270714,
},
["过载的导弹被摧毁"] = {
146248,
},
["繁花铺道"] = {
146253,
146255,
},
["Moving Target: Summon Lokra"] = {
146258,
},
["制造长袍"] = {
230490,
},
["毒性花粉"] = {
170901,
},
["残酷"] = {
146285,
335070,
392931,
},
["Moving Target: Summon Makar"] = {
146287,
},
["Moving Target: Summon Asha"] = {
146288,
},
["严重瘫痪"] = {
146289,
},
["蚀骨花粉"] = {
146290,
146291,
},
["天神迅捷"] = {
146296,
},
["Shrouding Stones: Shrouding Stone Destroyed - Northern"] = {
146297,
},
["Shrouding Stones: Shrouding Stone Destroyed - Central"] = {
146301,
},
["Cosmetic - Moonbeam Blue State"] = {
146302,
},
["Fel Captive: Cancel Evl'ii Maintain Summon Aura"] = {
146303,
},
["Ominous Portents: Summon Vehicle"] = {
146304,
},
["Cosmetic - Moonbeam Blue State (scale x0.5)"] = {
146305,
},
["先锋锁链"] = {
146306,
},
["机敏"] = {
146308,
},
["不羁之捷"] = {
146310,
},
["泰坦恢复"] = {
146314,
},
["不羁之魂"] = {
146317,
},
["正义之战"] = {
146319,
},
["切割激光瞄准"] = {
146325,
},
["Void Creature Summon Periodic Visual Effect"] = {
146334,
146336,
146337,
},
["过热的蛛形地雷"] = {
146342,
},
["生命窃取"] = {
146346,
},
["虚空武器"] = {
146351,
},
["运送谷物"] = {
146357,
},
["Shadowmoon Valley - Karabor Temple - Orc Looter - JP3"] = {
146363,
},
["Deathdealer Turret Visual"] = {
146371,
},
["激光瞄准"] = {
146372,
179328,
},
["死亡执行者"] = {
146373,
146375,
146376,
146377,
200846,
},
["Deathdealer Turret Control Periodic"] = {
146378,
},
["召唤失效的死亡执行者炮台"] = {
146381,
},
["恶魔审讯"] = {
146382,
188048,
189730,
},
["5.4 - Cooking - Noodle Cart - Lin Chao-Wei - Spawn Spell"] = {
146383,
},
["永恒精魄"] = {
146385,
146426,
146492,
146493,
},
["Emote State - Bow"] = {
146388,
},
["战术专家"] = {
184783,
199854,
},
["接待食客"] = {
146396,
147457,
},
["传奇终章"] = {
146397,
146816,
},
["选择座位"] = {
146398,
},
["座位可用"] = {
146399,
},
["开设游戏"] = {
146403,
},
["生成座位"] = {
146405,
},
["衰变"] = {
285060,
323488,
},
["召唤血牙野猪"] = {
146407,
160822,
},
["雷象踩踏"] = {
146410,
},
["Thunderfall: Summon Lokra Guardian"] = {
146412,
},
["Thunderfall: Lokra Guardian"] = {
146413,
},
["灵斧打击"] = {
146416,
},
["召唤活动的死亡执行者炮台"] = {
146418,
},
["一瓶月亮圣水"] = {
146419,
},
["艾露恩的经文"] = {
146420,
},
["制作汤面"] = {
146421,
442972,
442973,
},
["制作龙须汤面"] = {
146422,
442974,
442975,
},
["制作熊猫人八宝汤面"] = {
146423,
442976,
442977,
},
["面档"] = {
146424,
},
["开业"] = {
146425,
147574,
},
["Battle Pet - Spectral"] = {
146429,
},
["排队"] = {
146434,
},
["Ominous Portents: Moon Water Stacks"] = {
146435,
},
["Ominous Portents: Scripture Activator"] = {
146439,
},
["龙须汤面"] = {
146441,
},
["Drill-hand Visual"] = {
146447,
173111,
},
["等待食物"] = {
146448,
147408,
},
["递送汤面"] = {
146449,
},
["共鸣琥珀"] = {
146452,
146454,
146455,
146499,
146502,
},
["铁钻冲锋"] = {
146456,
146459,
146460,
146461,
},
["清除队列"] = {
146467,
},
["Ominous Portents: Master Aura"] = {
146468,
},
["铁钻风暴"] = {
146469,
146470,
146476,
146479,
},
["享用汤面"] = {
146472,
},
["享用龙须汤面"] = {
146473,
},
["享用熊猫人八宝汤面"] = {
146474,
},
["黑暗统御"] = {
146480,
146543,
},
["Ominous Portents: Scripture 1"] = {
146482,
},
["Ominous Portents: Scripture 2"] = {
146483,
},
["Ominous Portents: Scripture 3-4"] = {
146484,
},
["Ominous Portents: Summon the All-Seeing Eye"] = {
146485,
},
["Launch Quest Kill the Icewind Ogres (JP3)"] = {
146486,
},
["攻门"] = {
146487,
},
["防空炮"] = {
146488,
147514,
276150,
276151,
276248,
451006,
451781,
},
["阴燃孢子"] = {
146494,
},
["鬼灵结界"] = {
146495,
146496,
},
["焦躁不安"] = {
146497,
422415,
422417,
422430,
422432,
},
["琥珀增生"] = {
146501,
},
["排队等候"] = {
146506,
147401,
},
["逃离黑暗"] = {
146510,
244676,
424100,
},
["琥珀冲击"] = {
146511,
},
["为我打分"] = {
146514,
},
["统计得分"] = {
146515,
},
["净化霜狼尸体"] = {
146516,
},
["取消选中客人"] = {
146519,
},
["清除食物"] = {
146521,
},
["Karabor Preparation Client Scene"] = {
146524,
},
["Ominous Portents: Scripture 5"] = {
146525,
},
["消化不良"] = {
200958,
315215,
},
["汤面时间"] = {
146528,
},
["活体解剖"] = {
146534,
},
["湮灭打击"] = {
146537,
},
["Thrall Chain 01"] = {
146544,
},
["Thrall Chain 02"] = {
146545,
},
["Moon Phase"] = {
146548,
146549,
},
["Thrall Chain 03"] = {
146551,
},
["Thrall Chain 04"] = {
146552,
},
["Thrall Chain 05"] = {
146553,
},
["Thrall Chain 06"] = {
146554,
},
["冰冷思维"] = {
146557,
},
["Cloak Transformation Spell 01"] = {
146560,
},
["Rocket Pack Visual"] = {
146561,
},
["Cloak Transformation Spell 02"] = {
146562,
},
["Cloak Transformation Spell 03"] = {
146563,
},
["Cloak Transformation Spell 04"] = {
146564,
},
["Cloak Transformation Spell 05"] = {
146565,
},
["Cloak Transformation Spell 06"] = {
146566,
},
["蕨人之刃"] = {
146567,
},
["Reverse Cast 1 Damage"] = {
146568,
146569,
158906,
},
["招揽"] = {
146570,
146575,
146664,
148944,
},
["烟火"] = {
146574,
146577,
146578,
249874,
268127,
309969,
347905,
347906,
347907,
347908,
347909,
469313,
470907,
1252111,
1279934,
1284966,
1305730,
},
["Kor'kron Cosmetic (Dead)"] = {
146587,
},
["万能钥匙"] = {
148153,
296601,
1223075,
},
["虚空阔剑"] = {
146593,
},
["暗影横扫"] = {
1235497,
1235584,
1235585,
1235586,
1265352,
},
["虚空利刃"] = {
146601,
},
["虚空猛切"] = {
165674,
},
["麦酒渗漏"] = {
146604,
},
["弧形冲击"] = {
146607,
146609,
146612,
146637,
390597,
},
["Catching His Eye: Quest Abandon"] = {
146608,
},
["虚空匕首"] = {
146610,
},
["Essence of Wrathion (Aura)"] = {
146624,
},
["强化虚空幽魂"] = {
146632,
},
["精疲力尽"] = {
146639,
147603,
1269141,
1271205,
},
["Shadowmoonwell: Moonwell State Visual"] = {
146647,
},
["骷髅雕文"] = {
146652,
},
["Cosmetic - Chains to Draenor Wolf (Above Base -> Below Chest Blood Front)"] = {
146658,
},
["汽化雕文"] = {
146662,
},
["虚空图腾"] = {
146667,
146668,
146669,
147000,
170651,
170653,
170654,
170655,
170656,
170659,
},
["虚空猛击"] = {
1269079,
},
["Kron'mar: Karg Torturer Dies"] = {
146678,
},
["投掷钉刺地雷"] = {
146681,
},
["激光炮瞄准"] = {
146683,
146684,
},
["Restart Scenario"] = {
146685,
},
["低空飞行"] = {
146687,
146693,
146694,
146698,
146699,
146700,
146702,
},
["低空突袭"] = {
146689,
},
["不稳定的火花"] = {
146696,
146803,
146824,
},
["无底深渊"] = {
146701,
146705,
146793,
197467,
},
["Lokra's Axe Throw"] = {
146723,
154411,
},
["Cosmetic - Arcane Force Shield (Yellow 5x)"] = {
146724,
},
["Kron'mar: Force-Cast Karg Torturer Dies"] = {
146730,
},
["Monument Visual"] = {
146731,
},
["Void Wolf Aura"] = {
146737,
},
["狙杀！"] = {
146743,
},
["向我射击！"] = {
146745,
376167,
},
["Monument Clean Up"] = {
146746,
},
["Thunderfall: Summon Karg Rescued Actor"] = {
146749,
},
["Thunderfall: Summon Karg Guardian"] = {
146766,
},
["碎骨者的召唤"] = {
146769,
146775,
146778,
146780,
},
["Thunderfall: Karg Guardian"] = {
146777,
},
["碎颅者"] = {
146797,
146848,
153470,
160690,
211810,
300296,
316609,
369790,
369791,
369792,
398749,
462686,
1280158,
},
["Thunderfall: Torash Objective Complete"] = {
146800,
},
["Permanent Feign Death -Wolf Carry- JP3"] = {
146811,
},
["A Curse Upon the Woods: Cosmetic Tentacles for Cursed Wolf"] = {
146813,
},
["傲气光环"] = {
146817,
},
["电光火闪"] = {
146821,
470092,
},
["Cursed Wolf: On Death or Combat Return"] = {
146838,
},
["Ogre holding Wolf ( JP3)"] = {
146841,
},
["粉碎顺劈"] = {
146849,
},
["Kron'mar: Dead w/ Throwing Axe"] = {
146851,
},
["Kron'mar: See Karg Torturer Dead"] = {
146858,
},
["血腥杀戮"] = {
146863,
147262,
147263,
147264,
147265,
184382,
},
["Cosmetic - Shrink 99% - Until Cancelled - Always Allow - DND"] = {
146870,
},
["Thunderfall: Summon Nerok Guardian"] = {
146871,
},
["Thunderfall: Nerok Guardian"] = {
146873,
},
["野性之怒"] = {
146874,
273623,
286357,
286358,
1249661,
},
["Kick Flour"] = {
146886,
},
["未成年的"] = {
146887,
},
["召唤未成年的恐虫"] = {
146890,
},
["召唤饥饿的恐虫"] = {
146891,
},
["Soul Shards of Summoning: Light Beam"] = {
146894,
},
["Adam's Ribbon Bug"] = {
146900,
},
["Void Wolf Death Aura"] = {
146907,
},
["蓄力猛击"] = {
146908,
},
["Cosmetic - Chains v2 (Base --> Special 1)"] = {
146914,
},
["See Celestials at Tree"] = {
146917,
},
["香辣来袭"] = {
147152,
},
["Spawn"] = {
146920,
157767,
158131,
158342,
167191,
167195,
181018,
181046,
181048,
182569,
189057,
193737,
207969,
208247,
209366,
209377,
209396,
210756,
211008,
216178,
216686,
216713,
227298,
236170,
236172,
236193,
236215,
237834,
240045,
241342,
245325,
245625,
246183,
246951,
246959,
246960,
247934,
250086,
255685,
259020,
259468,
259469,
259470,
259472,
263911,
264597,
265272,
265338,
265769,
266020,
266315,
266971,
267047,
267584,
267790,
268641,
268737,
272000,
272048,
272943,
273011,
274184,
276853,
281864,
281865,
319739,
336565,
336589,
343544,
343545,
344586,
345664,
350613,
350662,
350663,
350664,
350666,
350668,
350669,
350670,
351347,
351610,
351616,
369511,
462125,
1232899,
},
["速成两仪延极锭"] = {
146921,
},
["速成强化华丽毛皮"] = {
146923,
},
["速成神纹布"] = {
146925,
},
["亚煞极的回响"] = {
146926,
},
["一叠书籍"] = {
146928,
},
["不朽智慧药水"] = {
146929,
},
["发臭的池子"] = {
146940,
},
["Frostfire Ridge - Grimfrost Garrison - Wounded Ogre - JP3"] = {
146942,
},
["Ooze Spawn"] = {
146944,
146949,
147141,
147166,
302536,
},
["圣光决断"] = {
146956,
},
["圣光之柱雕文"] = {
146959,
148064,
},
["Phase Three De-Transform"] = {
146966,
146967,
147608,
147893,
148806,
},
["Phase 3 De-Transform Missile"] = {
146972,
},
["武器大师雕文"] = {
146974,
},
["不羁元素雕文"] = {
146976,
},
["Echo of Y'Shaarj: Clean Up"] = {
146980,
},
["卡拉克西英杰"] = {
146983,
},
["进入加尔鲁什之境"] = {
146984,
146985,
},
["Phase Four Transform"] = {
146987,
},
["Instakill Ooze"] = {
146990,
},
["迦拉克隆之焰"] = {
146991,
},
["锯齿顺劈"] = {
146995,
236975,
445492,
},
["Frostfire Ridge - Grimfrost Garrison- JP3 Summon Dead Orc - JP3"] = {
146997,
},
["Cosmetic - Chains v2 (Base --> Breath)"] = {
146998,
},
["Gul'var Chain Victim: Fel Chain to Right Foot"] = {
147001,
},
["Cave-in: Summon Treasure"] = {
147005,
},
["Forging the Soul Trap: Forging Gul'dan's Soul Trap 02"] = {
147006,
},
["Cave-in: Summon Spelurk"] = {
147008,
},
["暴怒具象"] = {
147013,
147035,
},
["Cave-in: Summon Canh Silentsky"] = {
147016,
},
["漩涡激流"] = {
147023,
147185,
219914,
},
["火箭风暴"] = {
147026,
147027,
147030,
},
["Leafy Explosion"] = {
147037,
},
["狂热烈焰"] = {
147588,
},
["辐射烈焰"] = {
213840,
},
["召唤墓地"] = {
147044,
},
["黑暗交融"] = {
147045,
211722,
213971,
},
["发射不稳定的钢铁之星"] = {
147047,
},
["钢铁之星弹坑"] = {
147048,
},
["发射钢铁之星"] = {
147053,
172349,
},
["圣歌之灵雕文"] = {
147065,
147072,
},
["涌动之泉"] = {
147074,
},
["Ooze Killing Trigger"] = {
147077,
},
["General Trigger 2"] = {
147081,
258228,
259315,
262846,
275070,
298283,
316926,
},
["巨型兵器"] = {
147085,
147086,
},
["活血箭"] = {
149170,
},
["Start Siege Engineer Wing Intro"] = {
147094,
148571,
},
["Centrifuge NYI"] = {
147098,
},
["裂地鞭笞"] = {
147103,
},
["砂石箭"] = {
147104,
149368,
149369,
151018,
151019,
219091,
412285,
416258,
},
["敕令"] = {
147106,
297842,
297848,
298672,
299213,
299918,
299919,
300466,
301755,
301756,
302034,
302283,
302297,
303166,
},
["石盾"] = {
147107,
},
["黑暗崛起"] = {
147108,
},
["Break Bottle"] = {
147111,
},
["石盾破裂"] = {
147112,
},
["Bottle Break"] = {
147114,
},
["争斗"] = {
147117,
401573,
},
["原始嗜血"] = {
147118,
173526,
},
["面部"] = {
147119,
},
["呼叫轰炸"] = {
147120,
},
["Ping Bottle"] = {
147121,
},
["召唤赛勒尼"] = {
147128,
},
["Dread Ship Cosmetic"] = {
147137,
},
["Launch Quest Free the Frostwolves (JP3)"] = {
147142,
},
["不稳定的钢铁之星"] = {
147148,
},
["Wrathion Scream"] = {
147149,
},
["Shadowmoon Glider Blaster Test"] = {
147150,
147151,
},
["如狼似虎"] = {
147159,
},
["生命观察者"] = {
147163,
},
["Why Do We Fight?"] = {
147165,
},
["See Wrathion Tantrum"] = {
147168,
},
["Playful Water Toss"] = {
147171,
},
["The Tree of New Seasons"] = {
147172,
},
["Tainted Wolf in Gul'var: Chains"] = {
147174,
},
["Teleport Player to Tree"] = {
147175,
},
["Swirl Zone N"] = {
147178,
},
["5.4 Cooking - Noodle Cart - Noodle Time - Stand Spawn"] = {
147180,
},
["Swirl Zone NE"] = {
147181,
},
["Swirl Zone NW"] = {
147182,
},
["不稳定的腐蚀"] = {
147183,
147389,
147391,
},
["Swirl Zone"] = {
147184,
},
["呼叫炮舰"] = {
147187,
},
["Swirl Zone SE"] = {
147189,
},
["Swirl Zone SW"] = {
147191,
},
["汤面时间介绍"] = {
147197,
},
["Cosmetic - Shadow Fissure (3x)"] = {
147212,
},
["Safe Passage: Summon Archmage Khadgar Outside Throm'var"] = {
147219,
},
["What Must Be Done: Play Burial Scene"] = {
147222,
},
["Wisdom of the Ages"] = {
147227,
},
["上古智慧"] = {
147228,
},
["Enable Unit Frame"] = {
147233,
},
["穿云家传头盔"] = {
147278,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
