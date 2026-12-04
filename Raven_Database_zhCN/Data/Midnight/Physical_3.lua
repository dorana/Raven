local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["灵魂结界"] = {
147279,
263535,
364591,
1250096,
},
["亘古智慧"] = {
147280,
},
["玉珑之智"] = {
147282,
},
["赤精之愿"] = {
147283,
},
["雪怒之力"] = {
147284,
195267,
},
["发起挑战"] = {
166508,
},
["不稳定的琥珀球"] = {
147287,
147292,
},
["巨型毒牙"] = {
147288,
147289,
147290,
147291,
167429,
},
["Summon Fading Breath"] = {
147295,
147296,
},
["Wastes Rockworm: Submerge Aura"] = {
147298,
},
["Comsetic - Attack Unarmed w/Breath Blood Impact"] = {
147299,
},
["Garrosh Finale - Horde"] = {
147301,
147314,
147329,
149978,
},
["Garrosh Finale - Alliance"] = {
147302,
147331,
147332,
149979,
},
["风羽之疾"] = {
147306,
},
["熔岩迸发"] = {
147311,
},
["Strip See Invis - TONG"] = {
147315,
},
["荣耀烈焰爆炸"] = {
147316,
149332,
},
["In a Tower"] = {
147317,
},
["Ping Tong"] = {
147318,
},
["毁灭之惧"] = {
147319,
147325,
147327,
},
["召唤童福"] = {
147322,
},
["Selection Box"] = {
147330,
},
["Cosmetic - Green Cat Mark State"] = {
147334,
},
["携带谷物"] = {
147336,
147337,
147338,
147339,
},
["臭酒之雨"] = {
147346,
},
["永恒敏捷"] = {
147355,
},
["Ping Tong 02"] = {
147356,
},
["永恒智力"] = {
147357,
},
["水元素雕文变形"] = {
147358,
},
["永恒力量"] = {
147359,
},
["Tray Flip"] = {
147360,
},
["永恒耐力"] = {
147361,
},
["反制射击"] = {
147362,
173892,
426240,
},
["Reverse Mirror Image Aura"] = {
147366,
},
["武器大师"] = {
147367,
},
["铁皮"] = {
147368,
},
["坚如磐石"] = {
147374,
},
["Cosmetic - Tiger Cloak"] = {
147375,
},
["Cosmetic - Crane Cloak"] = {
147376,
},
["Cosmetic - Dragon Cloak"] = {
147377,
},
["Cosmetic - Ox Cloak"] = {
147378,
},
["坍缩裂隙"] = {
235885,
235889,
},
["The Sleeper Has Awakened: Ground Rumble Controller"] = {
147397,
},
["The Sleeper Has Awakened: Ground Rumble Effect"] = {
147399,
},
["咬啄"] = {
147400,
},
["游魂药剂"] = {
147402,
147403,
147405,
147406,
147407,
147409,
147410,
147411,
},
["纳鲁的荣耀"] = {
147491,
149805,
},
["Eye Need That: Ogzor's Soul Ribbons"] = {
147436,
},
["亚煞极之血"] = {
147437,
},
["天灾人祸"] = {
261823,
},
["灵焰打击"] = {
147448,
},
["The Crumble Bundle"] = {
147453,
},
["The Crumble Bundle - Clean-Up"] = {
147455,
},
["玉焰打击"] = {
147456,
},
["Stop the Flow: Summoning Circle Explosion"] = {
147460,
},
["Desecration of the Dead: Summon Fel Wolf Visual"] = {
147461,
},
["Stop the Flow: Summoning Circle Soul Ribbons Effect"] = {
147462,
},
["Aggro Radius Marker"] = {
147466,
},
["Shrouding Stones: Shrouding Stone Destroyed - Southern"] = {
147474,
},
["凶暴顺劈"] = {
147477,
1217524,
},
["Gul'var Chain Victim: Fel Chain to Left Hand"] = {
147480,
},
["鬼魅虚空"] = {
147495,
},
["试炼成功"] = {
147499,
207918,
},
["Cosmetic - Burrow Earth Brown Missile V2 State"] = {
147505,
},
["霜狼军旗"] = {
147507,
148884,
},
["The Sleeper Has Awakened: Cho'gall Area Trigger 2 Dummy to Cho'gall"] = {
147508,
},
["翻滚"] = {
147518,
170686,
266939,
266940,
266941,
266951,
267494,
271823,
388329,
401677,
408506,
1305749,
1305752,
1310760,
1310761,
},
["熔岩洪流"] = {
147524,
147774,
150478,
395200,
395214,
395216,
},
["猛袭"] = {
147525,
147526,
147527,
185588,
},
["深水炸弹"] = {
147529,
147594,
182707,
182708,
207002,
207003,
207040,
309021,
},
["尖牙打击"] = {
147533,
1301405,
},
["传送尸体"] = {
147534,
147536,
340847,
345378,
396893,
},
["召唤守备官伊瑞尔"] = {
147548,
},
["土之束缚"] = {
147549,
},
["盛怒"] = {
332724,
332734,
332746,
332749,
},
["召唤亚煞极之血"] = {
147566,
},
["Ping Self 02"] = {
147593,
},
["风暴乌鸦"] = {
223184,
223185,
},
["Shadowmoon Intro: Rope Visual"] = {
147596,
},
["保镖"] = {
147602,
211945,
212145,
216090,
217849,
218154,
218603,
219995,
220125,
220212,
220814,
221496,
221625,
221713,
222070,
222080,
229258,
231701,
243596,
244202,
1218468,
1219499,
1254486,
},
["摧枯拉朽"] = {
147606,
147607,
147609,
147662,
147906,
147952,
148143,
148144,
148145,
180867,
215569,
215570,
410138,
411639,
411703,
432457,
1213845,
1213848,
},
["狂热烈焰爆炸"] = {
147611,
},
["简易鱼叉炮"] = {
147612,
},
["不爱跑步"] = {
147614,
147615,
},
["Mod Speed -80%"] = {
147616,
},
["Mod Damage Done 100%"] = {
147617,
},
["冰霜之力"] = {
192055,
287459,
321992,
},
["Timer Visual - 30"] = {
147621,
},
["Timer Visual - 25"] = {
147622,
},
["Timer Visual - 20"] = {
147623,
},
["Timer Visual - 16"] = {
147624,
},
["压力板"] = {
147626,
147639,
193274,
197157,
},
["嗷嗷！"] = {
147628,
},
["巨人屠夫的战利品"] = {
147630,
147750,
147751,
},
["被诅咒的潜水头盔"] = {
147636,
},
["食人魔烧酒"] = {
147637,
147663,
},
["用力踩石板"] = {
147638,
147641,
},
["收割旋风"] = {
171537,
},
["撕裂猛击"] = {
147646,
157592,
158453,
160092,
161049,
161236,
161239,
161243,
161298,
161309,
161437,
162910,
166185,
168184,
173812,
173813,
173825,
186409,
213824,
244835,
251794,
272106,
303501,
340619,
369408,
373947,
375937,
388377,
390194,
396641,
442442,
1233587,
1290138,
},
["亚煞极之握"] = {
147648,
},
["紧急回避"] = {
147650,
152511,
218953,
268752,
312622,
},
["蛮力横扫"] = {
147652,
147653,
174776,
175462,
},
["剧毒外皮"] = {
147654,
},
["巨口蛙毒"] = {
147656,
},
["Arkonite Crystal On"] = {
147660,
},
["Gul'var Chain Victim: Fel Chain to Left Foot"] = {
147664,
},
["Cosmetic - Chains (Base to Right Foot)"] = {
147667,
},
["Vignette - Ancient Ancestor Master"] = {
147668,
},
["Vignette - Ancient Ancestor - Send Event"] = {
147670,
},
["Cosmetic - Chains (Base to Wrist)"] = {
147671,
},
["Gul'var Chain Victim: Fel Chain to Right Hand"] = {
147675,
},
["不朽之拥"] = {
147676,
147677,
147678,
147686,
147687,
},
["All is Revealed: Play Scene"] = {
147679,
},
["分离杆锁定"] = {
147680,
},
["守护之誓"] = {
147682,
},
["防御盾"] = {
147689,
201319,
},
["分离杆解锁"] = {
147692,
},
["Cosmetic - Chains v2 Heavy Snow (Base --> Left Hand)"] = {
147693,
},
["Cosmetic - Chains v2 Heavy Snow (Base --> Right Hand)"] = {
147695,
},
["Area Trigger Teleport"] = {
147700,
248409,
248410,
254052,
},
["炽烈冲锋"] = {
157347,
157402,
},
["毒性云雾"] = {
147706,
170515,
342110,
},
["天降蟾蜍"] = {
147745,
},
["Cloak Reveal - Xuen"] = {
147710,
},
["毒液诅咒"] = {
147711,
},
["黑火之怒"] = {
147717,
},
["Legendary Music 1"] = {
147718,
},
["Legendary Music 2"] = {
147719,
},
["Legendary Music 3"] = {
147721,
},
["仰卧起坐"] = {
147727,
},
["Test Beam 2"] = {
147729,
},
["Ball"] = {
147730,
},
["All is Revealed: Client-Side Scene Complete 01"] = {
147734,
},
["记忆之石"] = {
147737,
147738,
147742,
147743,
166944,
166950,
166958,
166960,
},
["被束缚的亚煞极之力"] = {
147754,
},
["Cosmetic - Legendary Cloak Effect"] = {
147761,
},
["Cloak Reveal - Nuizhao"] = {
147764,
},
["Cloak Reveal - Chiji"] = {
147766,
},
["Cloak Reveal - Yulon"] = {
147768,
},
["Cloak Reveal"] = {
147771,
},
["Break the Circle: Task Launcher"] = {
147773,
},
["邪煞雕文"] = {
147776,
},
["永恒湍流"] = {
147782,
147809,
147920,
},
["幽灵迅猛龙雕文"] = {
147783,
},
["徘徊先祖雕文"] = {
147784,
},
["See Wrathion's Flunkies in Tavern"] = {
147793,
},
["See Wrathion's Looted Hoard in Tavern"] = {
147795,
},
["Dummy Trap Spell"] = {
147796,
},
["寒冰三尺"] = {
147801,
},
["时空裂隙"] = {
147812,
147840,
},
["时空枷锁"] = {
147841,
},
["弹幕压制"] = {
147823,
147824,
147825,
147830,
},
["风暴绽放"] = {
147827,
147828,
},
["攻击萨尔"] = {
147831,
},
["Burn Frostwolf Bodies (Self)"] = {
147835,
},
["吞海巨喉"] = {
147843,
},
["The Master of Disguise: Hat 1"] = {
147860,
},
["Karabor Scene - Draenei Attack Tank 01"] = {
147862,
},
["激素炸弹"] = {
147868,
147871,
147876,
147877,
},
["The Master of Disguise: Hat 2"] = {
147869,
},
["The Master of Disguise: Hat 3"] = {
147870,
149364,
},
["The Master of Disguise: Hat 4"] = {
147872,
},
["The Master of Disguise: Hat 5"] = {
147873,
},
["白热"] = {
147885,
},
["End Area Aura"] = {
147890,
},
["攻击加尔鲁什"] = {
147892,
},
["有史以来最复杂的炸弹"] = {
147897,
147916,
},
["移形易容雕文"] = {
147898,
},
["保卫萨尔"] = {
147899,
},
["迅猛龙变形"] = {
147908,
224845,
},
["Ancestor Visual"] = {
147943,
},
["Wrecking Ball Visual"] = {
147946,
},
["身携炸弹"] = {
147966,
},
["圣光之柱"] = {
1232616,
},
["吸血狂乱"] = {
147977,
147978,
147980,
147981,
},
["Despawn Spirit Cat"] = {
147982,
},
["统御符文"] = {
147983,
356873,
365147,
365150,
},
["拉控制杆"] = {
147986,
195273,
353090,
},
["Riot"] = {
147989,
},
["步枪射击"] = {
147990,
148309,
153974,
159085,
170121,
174412,
},
["榴弹射击"] = {
147991,
},
["Room is Upset"] = {
147992,
},
["Room is Less Upset"] = {
147993,
},
["Kill Jailers"] = {
147994,
},
["Interrupt Channeling"] = {
147995,
},
["召唤炎核魔像"] = {
148001,
},
["召唤永恒炭炉"] = {
148004,
},
["炉火"] = {
148005,
},
["龙劈斩"] = {
148025,
},
["信天翁冲锋"] = {
148027,
},
["Albatross Ride Trigger"] = {
148028,
},
["尖叫之嚎"] = {
148029,
236594,
260409,
265534,
},
["撞翻"] = {
148030,
},
["抓缚"] = {
148031,
148033,
148038,
148090,
149262,
249274,
249721,
249812,
249813,
253677,
253678,
253686,
253687,
255323,
255324,
255325,
255326,
278401,
321037,
},
["Sacred Shield Overridde (Holy)"] = {
148040,
},
["戏谑"] = {
148041,
148042,
188368,
},
["抱着一只老鼠"] = {
148057,
},
["不祥焰灵"] = {
148551,
},
["天灵蛾"] = {
148065,
},
["灰翼蛾"] = {
148068,
},
["焰光蛾"] = {
148069,
},
["面黄肌瘦"] = {
148072,
},
["被诅咒的墓穴"] = {
148078,
},
["治疗喷雾"] = {
148085,
},
["亡骨海盗"] = {
148086,
},
["狼崽索套"] = {
148089,
},
["Summon Genest Visual"] = {
148093,
},
["Cosmetic - Flies (Base, Forward/Up 0.5 yds)"] = {
148094,
},
["元素仆从"] = {
148098,
148101,
},
["食人魔携带木料"] = {
148102,
},
["塔楼强度"] = {
148119,
148120,
148207,
},
["Cosmetic - Chains (Base to Right Hand)"] = {
148123,
},
["Cosmetic - Chains (Base to Left Hand)"] = {
148124,
},
["Finding Your Center: Quest Abandon"] = {
148125,
},
["The Golden Dream: Summon Outro Bunny"] = {
148126,
},
["被砍"] = {
148127,
148436,
149676,
149677,
},
["A Timeless Question Kill Credit"] = {
148129,
},
["毁灭扫击"] = {
148133,
158141,
158146,
175438,
357920,
},
["撕裂之咬"] = {
148136,
196064,
277075,
322965,
396613,
},
["Skybox"] = {
148137,
239453,
239944,
243347,
244538,
297309,
310302,
337389,
},
["Ashwing Moth Visual (DNT)"] = {
148142,
},
["Player Farm - Reverse Cast Summon Squatting Virmen"] = {
148151,
},
["岩浆迸发"] = {
148160,
150761,
150766,
150767,
150824,
150825,
150828,
151194,
151195,
207298,
},
["赤精的护翼"] = {
148162,
},
["Marcio's Test Live Update [DNL]"] = {
148163,
},
["颅骨之眼"] = {
148167,
},
["幽灵海盗"] = {
148170,
},
["Cosmetic - HoldRifle and Shoot"] = {
148179,
},
["Trial End Kill Credit"] = {
148180,
},
["Phase Three De-Transform 4"] = {
148185,
},
["Stormsea Landing - Pet Caller"] = {
148189,
},
["Cancel Taxi"] = {
148194,
},
["Karabor Scene - Elekk Stampede 01"] = {
148195,
},
["Lava Surge"] = {
148204,
},
["Lava Explosion"] = {
148205,
},
["Ordon Cosmetic Aura"] = {
148209,
},
["Orc Carrying Crate"] = {
148210,
},
["Karabor Scene - Draenei Attack Tank 02"] = {
148216,
},
["Karabor Scene - Draenei Attack Tank 03"] = {
148217,
},
["Karabor Scene - Elekk Stampede 02"] = {
148218,
},
["Karabor Scene - Elekk Stampede 03"] = {
148219,
},
["Karabor Scene - Simple Plume Explosion 01"] = {
148220,
},
["Karabor Scene - Simple Plume Explosion 02"] = {
148221,
},
["Karabor Scene - Simple Plume Explosion 03"] = {
148222,
},
["Karabor Scene - Simple Plume Explosion 04"] = {
148223,
},
["Karabor Scene - Simple Plume Explosion 05"] = {
148224,
},
["Karabor Scene - Simple Plume Explosion 06"] = {
148226,
},
["Karabor Scene - Simple Plume Explosion 07"] = {
148227,
},
["Karabor Scene - Simple Plume Explosion 08"] = {
148228,
},
["Karabor Scene - Simple Plume Explosion 09"] = {
148229,
},
["Karabor Scene - Simple Plume Explosion 10"] = {
148230,
},
["投掷箱子"] = {
148236,
148237,
148358,
152169,
163691,
163697,
171193,
171570,
175435,
183459,
183460,
183464,
221293,
240088,
261779,
280146,
280213,
286786,
296745,
324786,
430535,
430537,
430542,
430543,
1259129,
},
["效率团队"] = {
148248,
148249,
},
["Frostfire Ridge - Grimfrost Hill - Ogre Wolf Spawn (JP3)"] = {
148297,
},
["Event - AO - Big Jump Aura"] = {
148306,
},
["Ordos Bonus Loot"] = {
148314,
151559,
},
["Ordos Bonus"] = {
148316,
},
["Celestials Bonus"] = {
148317,
},
["Celestials Push Loot"] = {
148318,
},
["Lokra's Chains Base"] = {
148319,
},
["Celestials Bonus Loot"] = {
148320,
},
["Big Jump UNUSED"] = {
148335,
},
["Mega Snail vs. Giant Dinosaur"] = {
148348,
148353,
148355,
},
["惩罚奴隶"] = {
148349,
},
["龙火"] = {
148351,
148352,
},
["血腥"] = {
148354,
150103,
167741,
167746,
},
["鲜血四溅"] = {
148356,
225379,
225380,
225381,
225382,
225383,
225384,
225385,
},
["Orc Carrying Rock"] = {
148357,
},
["Cosmetic - Druid Morph w/ Cast"] = {
148360,
},
["Cosmetic Missile"] = {
148364,
160886,
},
["天界防御者"] = {
148369,
149229,
},
["掠风术"] = {
148370,
148371,
},
["Battle Pet - Bonkers"] = {
148374,
},
["血流不止"] = {
148375,
282592,
296777,
326298,
},
["不灭苦痛香炉"] = {
148398,
},
["Throw Wolf Dummy Spell (Jp3)"] = {
148389,
},
["杀戮预谋"] = {
148391,
148397,
148423,
148426,
},
["The Master of Disguise: Chest 1"] = {
148401,
},
["The Master of Disguise: Chest 2"] = {
148402,
},
["The Master of Disguise: Chest 3"] = {
148403,
},
["Camp Pack"] = {
148404,
},
["The Master of Disguise: Chest 4"] = {
148405,
},
["The Master of Disguise: Chest 5"] = {
148406,
},
["The Master of Disguise: Legs 1"] = {
148407,
},
["The Master of Disguise: Legs 2"] = {
148408,
},
["The Master of Disguise: Legs 3"] = {
148409,
},
["The Master of Disguise: Legs 4"] = {
148410,
},
["The Master of Disguise: Legs 5"] = {
148411,
},
["Summon Master of Disguise Vehicle: Head"] = {
148412,
},
["Frostfire Ridge - Grimfrost - Summon wolf"] = {
148413,
},
["离开队伍"] = {
148416,
},
["下一顶帽子"] = {
148419,
},
["Cosmetic - Chain Breaking"] = {
148420,
152335,
},
["下一件衣服"] = {
148421,
},
["下一条裤子"] = {
148422,
},
["Launch Defense of Karabor"] = {
148425,
160532,
},
["Portal Effect: Garrosh Raid Exit"] = {
148431,
},
["Start Siege Engineer Wing Intro Teleport"] = {
148432,
},
["Cosmetic - Seamus Goldenkicks Portal Cast"] = {
148433,
},
["The Master of Disguise: Exit Vehicle"] = {
148434,
},
["游戏结束"] = {
148441,
230907,
231959,
231960,
231961,
231962,
},
["召唤虚空嚎叫者"] = {
148442,
154001,
},
["活血武器"] = {
148443,
148444,
},
["Carry Rock"] = {
148445,
149867,
},
["时之风"] = {
148447,
},
["炼金精通"] = {
148448,
},
["The Master of Disguise: Credit"] = {
148454,
},
["钢铁战蝎死亡"] = {
148459,
},
["召唤熔渣元素"] = {
148464,
},
["Slag Elemental Spawn"] = {
148465,
},
["Generic - Scale NPC by 133%"] = {
148486,
},
["Saurfang RP Event"] = {
148492,
},
["Saurfang RP Axe"] = {
148498,
},
["粉碎护甲"] = {
148510,
169581,
346986,
374642,
},
["碎地"] = {
163209,
170894,
172774,
193505,
258199,
336127,
343125,
343131,
343132,
343134,
343137,
399065,
465828,
},
["青玉迷雾"] = {
240761,
},
["粘性丝网"] = {
1227036,
1231692,
},
["Land Trigger"] = {
148531,
148532,
},
["斡耳朵死亡之钟"] = {
148536,
},
["日落黄昏"] = {
148541,
148546,
},
["灰尘暴"] = {
148542,
148545,
422142,
},
["Golden Moss Effect 3"] = {
148555,
},
["Golden Moss Effect 2"] = {
148556,
},
["Golden Moss Effect"] = {
148557,
},
["Golden Moss Effect 4"] = {
148559,
},
["幽灵烈酒"] = {
148563,
148564,
},
["Remove Saurfang RP Axe"] = {
148566,
},
["粉碎冲击"] = {
148575,
359856,
359869,
364138,
},
["Heartbeat Sound"] = {
148574,
148591,
},
["动力加速"] = {
148579,
},
["_JKL Blink Trail Missile Test"] = {
148580,
},
["发臭的泡沫"] = {
148584,
148585,
},
["变异缺陷"] = {
148587,
},
["收回腐烂的小助手"] = {
148588,
},
["Kovok Swarm [REPLACE]"] = {
148592,
},
["Going Undercover: Force Reaction"] = {
150454,
},
["打开板条箱"] = {
148595,
},
["Kovok Swarm"] = {
148598,
},
["Barnacle Crew Despawn"] = {
148599,
},
["影月兽人伪装"] = {
148600,
148601,
150455,
150456,
},
["召唤虚空狼"] = {
148602,
159125,
159138,
178707,
},
["Hammer Aura"] = {
148603,
},
["We Ride For Vengeance"] = {
148604,
},
["主锤"] = {
148606,
148802,
},
["Mount Shredder"] = {
148607,
149284,
},
["副锤"] = {
148609,
148800,
},
["虚空之锤"] = {
148613,
148759,
290485,
290486,
290488,
290489,
1271409,
},
["传达索尔格的报告"] = {
148614,
},
["Start Corrupted Vale Intro"] = {
148615,
},
["Melee Controller"] = {
148617,
},
["Corrupted Vale Cutscene Phase"] = {
148621,
},
["Corrupted Vale Return to Normal Phase"] = {
148622,
},
["警告标志"] = {
148628,
148629,
148630,
148631,
148632,
148633,
148634,
148635,
148636,
148637,
148638,
148639,
148640,
148641,
148642,
148643,
148644,
148645,
148646,
148647,
176430,
176431,
176432,
176433,
176434,
176435,
176436,
176437,
426555,
},
["Karabor Scene - Karabor Prep"] = {
148657,
},
["\"Let the Hunt Begin\" - Pre-quest Flavor Spawns"] = {
148658,
},
["影月信使"] = {
148659,
},
["抓起铁锤"] = {
148661,
},
["Hammer Hold Aura"] = {
148662,
148666,
148667,
148668,
148669,
148670,
148671,
148672,
148673,
},
["Summon Leifling Guardian (Jp3)"] = {
148665,
},
["Hammer Hold Right"] = {
148674,
148675,
},
["扔出铁锤"] = {
148679,
148680,
148682,
148689,
148690,
148691,
148711,
148712,
148713,
},
["We Ride For Vengeance: Begin Intro - Timer"] = {
148686,
},
["We Ride For Vengeance: Begin Intro - Event"] = {
148687,
},
["召唤库鲁纳"] = {
148692,
148716,
},
["Flamering Moth Visual (DNT)"] = {
148693,
},
["Skywisp Moth Visual (DNT)"] = {
148694,
},
["Iron Horde Event: Summon Vorka"] = {
148695,
},
["Iron Horde Event: Summon Iron Horde 1"] = {
148696,
},
["Iron Horde Event: Summon Iron Horde 2"] = {
148697,
},
["Iron Horde Event: Summon Iron Horde 3"] = {
148698,
},
["Iron Horde Event: Summon Iron Horde 4"] = {
148699,
},
["Iron Horde Event: Forcecast Summon Vorka"] = {
148706,
},
["Kill Blackrock Iron Horde Forces: Task Launcher"] = {
148709,
},
["Destroy Iron Horde Banners: Task Launcher"] = {
148710,
},
["Catching His Eye: Cordana Felsong's Warden Chain"] = {
148719,
},
["All is Revealed: Client-Side Scene Complete 02"] = {
148735,
},
["Have a Heart: Chain to Fernus - Left Hand"] = {
148737,
},
["Have a Heart: Chain to Fernus - Right Hand"] = {
148738,
},
["人多势众"] = {
148741,
148750,
148795,
369606,
369608,
369609,
424626,
424627,
424628,
1242955,
1242960,
},
["制造饰品"] = {
1270703,
},
["Ominous Portents: Play Scene"] = {
148754,
},
["信息素云团"] = {
148762,
455385,
},
["Complete \"Taking Back What's Ours\" Clean Up"] = {
148766,
},
["Abandon  \"Taking Back What's Ours\" Clean Up"] = {
148769,
},
["帮助库鲁纳"] = {
148771,
},
["Relay Close Pipe Handler"] = {
148779,
},
["巨石轰击"] = {
148780,
149411,
149420,
},
["Ping Kuruna - Journal 1"] = {
148782,
},
["Ping Kuruna - Journal 2"] = {
148783,
},
["Ping Kuruna - Journal 3"] = {
148784,
},
["毁灭风暴"] = {
148785,
149312,
192246,
236308,
424597,
460075,
462394,
462450,
462463,
462464,
463051,
472449,
472450,
472452,
},
["Thresher Turret Base"] = {
148788,
},
["Area RAF"] = {
148790,
},
["连续烹煮"] = {
148791,
},
["Kill Credit: Enter Foreling Forest Kill Credit"] = {
148792,
},
["连续落座"] = {
148793,
},
["连续上菜"] = {
148794,
},
["Dummy to Foreman/Kill Credit for \"A Light In the Dark\""] = {
148796,
},
["战争号角"] = {
148797,
157965,
170909,
178385,
},
["邪恶镣铐"] = {
148799,
326618,
},
["Orc Aggro Trigger"] = {
148801,
},
["总计"] = {
148807,
},
["33% Health"] = {
148808,
},
["总计（连续奖励）"] = {
148809,
},
["Timer Visual - 40"] = {
148811,
},
["Timer Visual - 12"] = {
148812,
},
["Timer Visual - 37.5"] = {
148813,
},
["Timer Visual - 50"] = {
148814,
},
["暗影束缚"] = {
148816,
172181,
1246300,
1264991,
1268772,
},
["Item Dispaly Bug"] = {
148822,
},
["惩罚（食物变质）"] = {
148830,
},
["Big Leap (Front)"] = {
148832,
},
["Shadowmoon Valley - Foreling Forest - Evil Phlox Switch dummy - Jp3"] = {
148833,
},
["Summon Evil  Leifling Guardian (Jp3)"] = {
148834,
},
["惩罚"] = {
148835,
193134,
259973,
275334,
275335,
277208,
309776,
339447,
340042,
383136,
392263,
403530,
},
["New Spears"] = {
148836,
},
["月亮石"] = {
148843,
},
["陈的节日佳酿"] = {
148846,
},
["Shadowmoon - Foreling Forest - Summon Captured Critter (Jp3)"] = {
148850,
},
["The Fel Crystals: Magical Barrier Visual"] = {
148851,
},
["Ner'zhul Event 1"] = {
148853,
},
["Skull Banner TEST"] = {
148854,
},
["暗影幻灵"] = {
341491,
},
["Cosmetic - Chains (Base to Spell Right Hand)"] = {
148865,
},
["Cosmetic - Chains (Base to Spell Left Hand)"] = {
148867,
},
["Thresher Turret Destroyed"] = {
148881,
},
["苹果桶"] = {
148885,
148886,
302192,
},
["强酸风暴"] = {
148888,
148889,
148890,
},
["使用"] = {
148892,
271500,
319666,
319697,
319698,
319699,
332130,
366784,
407754,
445523,
457472,
1261058,
1266227,
},
["Sparkles"] = {
148893,
},
["Telescope Scene"] = {
148894,
},
["凶猛"] = {
148896,
219197,
},
["巨石箭"] = {
148900,
148902,
148929,
149061,
},
["Boulderbolt Ride"] = {
148905,
},
["抚慰能量"] = {
148911,
},
["The Fel Crystals: Southern Fel Crystal"] = {
148913,
},
["Delayed Pipe Rejection Jump"] = {
148920,
},
["Thresher Control"] = {
148921,
},
["Launch Task: Free Karabor Citizens"] = {
148924,
},
["The Fel Crystals: Central Fel Crystal"] = {
148925,
},
["3包"] = {
148927,
},
["Boulderbolt Visual"] = {
148928,
},
["Shanna Death Visual"] = {
148930,
},
["Flag Finale Tracking Quest"] = {
148931,
},
["Thresher Shrapnel"] = {
148941,
},
["冷冻射线"] = {
148942,
},
["Shadowmoon Valley - Foreling Forest - Use Standing JP3"] = {
148946,
},
["5.4 Tradeskills - Cooking - Noodle Cart - Vendor Chef Apparel"] = {
148947,
},
["Clone Me! - No Weapons"] = {
148948,
149716,
},
["邪能保护"] = {
148951,
208775,
210762,
229336,
},
["Remove Leifling Guardian (Jp3)"] = {
148953,
},
["饮用熊猫人美酒"] = {
148961,
305428,
},
["Tractor to Dest"] = {
148973,
},
["邪恶链接"] = {
148974,
149189,
},
["绊网免疫"] = {
148975,
},
["呼喊"] = {
148978,
264034,
264035,
388633,
388997,
454697,
454698,
454701,
},
["充能的防御矩阵"] = {
148990,
},
["信念"] = {
148991,
148992,
},
["Summon Distraction Dummy NE"] = {
148993,
},
["饮用苦酒"] = {
148995,
},
["饮用风暴特酿"] = {
148996,
},
["饮用盎迦陈酿"] = {
148997,
},
["饮用醉猴佳酿"] = {
149000,
},
["希望"] = {
149002,
149003,
183604,
183608,
1259994,
},
["Safe Passage: Summon Cordana Felsong in the Frostwind Dunes"] = {
149005,
},
["饮用闪电陈酿"] = {
149006,
},
["解救小动物"] = {
149007,
},
["饮用绿石佳酿"] = {
149009,
},
["Launch Quest Captured Critters (JP3)"] = {
149010,
},
["被吞噬的勇气"] = {
149011,
},
["饮用琥珀酒"] = {
149012,
},
["Medium Leap (Front)"] = {
149015,
},
["绝命冲刺"] = {
149496,
},
["召唤动物小伙伴"] = {
149019,
},
["熊猫人美酒"] = {
149021,
},
["饮用烧酒"] = {
149024,
},
["虚无腐蚀"] = {
149027,
1289867,
},
["The Fel Crystals: Northern Fel Crystal"] = {
149029,
},
["Danger Detector Jump (in water)"] = {
149030,
},
["被吞噬的希望"] = {
149032,
},
["被吞噬的信念"] = {
149033,
},
["召唤菲努斯之心"] = {
149036,
},
["泡泡茶"] = {
149037,
},
["The Fel Crystals: Magical Barrier Explodes"] = {
149046,
},
["Launch Quest Collect Moonstones (JP3)"] = {
149048,
},
["General - Camera Shake: Large Explosion - Only Seen By Caster"] = {
149052,
},
["Marker 1"] = {
149057,
},
["巨石箭回火"] = {
149058,
},
["Quest Launch: Kill Orcs"] = {
149063,
},
["取消比赛"] = {
149066,
},
["Shockwave Destruction Visual"] = {
149069,
},
["影踪派攻势"] = {
149070,
},
["Marker 2"] = {
149072,
},
["Siegecrafter Blackfuse Holiday Decoration"] = {
149077,
},
["Launch Quest: To The Last"] = {
149078,
},
["To Catch a Shadow: Gul'dan's Repulsor Field"] = {
149085,
},
["Sawblade Holiday Visual"] = {
149086,
},
["食人魔踩踏"] = {
149090,
149095,
},
["Crawler Mine Holiday Visual"] = {
149091,
},
["正在调查"] = {
149096,
181532,
243657,
244078,
253366,
256564,
283285,
286512,
293042,
293057,
314470,
314471,
314472,
315056,
315062,
315063,
330099,
330472,
411050,
456209,
459727,
469021,
473022,
1224502,
1226973,
1231283,
1231285,
1231286,
1241194,
1241196,
1241199,
1241200,
1241813,
1244868,
1245467,
1271450,
1271526,
1271808,
1286593,
1286594,
1286595,
1286597,
1286598,
1286600,
1286973,
1288807,
1291907,
1294529,
1297364,
1303236,
},
["和利戈拉交谈"] = {
149103,
},
["Flag Tom Bone Apart Tracking"] = {
149109,
},
["Shadowmoon Valley - Foreling Forest - Friend talks about Squirrel- (JP3)"] = {
149111,
},
["Summon Catapault Dragon"] = {
149115,
149129,
149247,
149248,
149259,
149260,
149263,
149264,
149269,
149270,
},
["先知之眼"] = {
160941,
},
["To Catch a Shadow: Gul'dan's Repulsor Foot Drag"] = {
149120,
},
["Flag Intro Tracking - Tom Bone Apart"] = {
149122,
},
["时光冲击"] = {
149123,
149206,
149224,
149257,
149258,
149261,
149265,
149266,
149267,
149271,
149272,
149273,
149380,
149381,
149382,
149431,
149432,
149923,
149924,
149936,
150463,
436345,
},
["To Catch a Shadow: Quest Complete - Play Scene"] = {
149124,
},
["To Catch a Shadow: Razuun Growth Effect"] = {
149126,
},
["Stopping Kil'jaeden: Bone Missile"] = {
149128,
},
["Cosmetic - Demonic Circle"] = {
149133,
},
["伊瑞尔守护者"] = {
149134,
163757,
177725,
},
["To Catch a Shadow: Razuun Growth Controller"] = {
149135,
},
["Shadow Rise Chain Victim: Fel Chain to Neck"] = {
149136,
},
["Remove Kuruna Area Aura"] = {
149137,
},
["Force Cast - Remove Kuruna Area Aura"] = {
149138,
},
["Hit Marker ( In Multiplayer, Charge it)"] = {
149139,
},
["End Trial"] = {
149141,
},
["Cosmetic - Demonic Circle (scale x2)"] = {
149145,
},
["天神光束"] = {
149149,
},
["Powerup Bunny onSpawn - Dash"] = {
149151,
},
["Leave Nothing Behind!"] = {
149152,
},
["Remove Powerup Bunny"] = {
149153,
},
["Spawn Crawler Mine"] = {
149154,
},
["Shadowmoon Join the Iron Horde: Play Scene"] = {
149155,
},
["Marker 3"] = {
149158,
},
["Marker 4"] = {
149159,
},
["In Celestial Arena"] = {
149162,
},
["Evil  Leifling Guardian Adds (Jp3)"] = {
149165,
},
["Auto Launch - \"A Little Action On the Side\""] = {
149166,
},
["Ping Kuruna - \"A Little Action On the Side\" - Quest Accept"] = {
149167,
},
["Ping Kuruna - \"A Little Action On the Side\" - Objective 1"] = {
149168,
},
["Ping Kuruna - \"A Little Action On the Side\" - Objective 2"] = {
149169,
},
["爆炸与燃烧"] = {
149171,
},
["拾取头骨"] = {
149173,
},
["Summon Drake"] = {
149175,
149176,
212233,
212235,
262402,
},
["Summon Spell"] = {
149177,
},
["震荡"] = {
149179,
157246,
157247,
157248,
157250,
157257,
157410,
157567,
165554,
170372,
1214893,
1250766,
1250767,
1250959,
1310321,
},
["重脚"] = {
149181,
},
["Ignored By Smart Heals"] = {
149182,
},
["挫伤"] = {
149185,
},
["碎骨打击"] = {
149186,
200261,
395810,
395811,
1220869,
},
["Powerup Bunny onSpawn - Jump"] = {
149193,
},
["坚韧之盾"] = {
149197,
149198,
149201,
149225,
},
["Catapault Feign Death"] = {
149200,
},
["Trigger to Explosion Bunnies"] = {
149205,
},
["Start Multiplayer Quest"] = {
149208,
},
["[UNUSED]Talk with Cordana"] = {
149211,
},
["凶猛盾击"] = {
149212,
171539,
},
["Kill Credit - Destroy Cannon"] = {
149214,
},
["Garrosh Raid - Paragons - Amber Bomb - Spawn"] = {
149215,
},
["Force Cast - Trigger to Explosion Bunnies"] = {
149216,
},
["爆炸 - 火炮"] = {
149217,
},
["Cosmetic - Wearable Warsong Banner"] = {
149226,
},
["Cosmetic - Wearable Blackrock Banner"] = {
149227,
},
["Not In Line"] = {
149234,
},
["黑暗突袭"] = {
149240,
160476,
160481,
160498,
252773,
},
["召唤贾纳尔的狼"] = {
149244,
},
["变形术：松鼠"] = {
149246,
},
["GJC Dummy Effect 1"] = {
149251,
},
["Track Humanoids"] = {
149256,
},
["地堡炸弹"] = {
149268,
},
["Pet Roar (Zao)"] = {
149282,
},
["Summon Korga"] = {
149286,
150153,
151716,
},
["Flaming Operative"] = {
149287,
},
["Grab Axe"] = {
149288,
},
["Summon Frostwolf Lieutenant"] = {
149289,
150587,
},
["急速冲击"] = {
149292,
213426,
360076,
360161,
360165,
360206,
360209,
367747,
},
["Powerup - Area Trigger - Generic - OnSpawn"] = {
149293,
},
["Powerup - Generic Effect"] = {
149294,
},
["Tank Smash"] = {
149295,
},
["Mount Hijack Shredder"] = {
149299,
},
["摧毁机械蜘蛛"] = {
149300,
},
["Celestials Push Loot Nth time"] = {
149304,
},
["Celestial Spawn"] = {
149307,
},
["霰弹攻击"] = {
149308,
370291,
370292,
},
["碎冰踢"] = {
149318,
},
["Summon Durotan"] = {
149320,
149764,
149773,
151687,
154346,
154347,
154500,
154502,
154518,
},
["神佑之风"] = {
149322,
},
["Kairoz Quest Complete Spell"] = {
149323,
},
["Dummy Aggro"] = {
149329,
161026,
},
["Trigger Nearby Barrels"] = {
149331,
},
["焰心斗篷"] = {
149333,
},
["烈焰之心"] = {
180182,
},
["Launch Task: Test Blackrock Creatures"] = {
149342,
},
["Kill Credit: Ogre King"] = {
149343,
},
["Launch Task: Under the Shadowmoon"] = {
149344,
},
["河语者三叉戟"] = {
149345,
},
["雪流虎爪"] = {
149350,
},
["近战"] = {
149356,
154121,
171438,
248229,
248230,
260421,
262046,
281388,
281389,
296348,
296477,
301622,
312600,
313008,
313009,
313011,
319903,
320580,
320591,
350163,
356309,
358214,
361294,
363720,
364678,
369543,
418991,
418992,
418993,
427989,
471485,
1226507,
1226508,
1226509,
1253873,
1253875,
1253877,
1258511,
1258512,
1259109,
1260755,
1261315,
1265509,
1278944,
1278950,
1282477,
1282478,
1311556,
1311572,
1317558,
},
["召唤吉尼"] = {
149357,
},
["雷神伪装"] = {
149358,
},
["Ping Ginni: Correct"] = {
149359,
},
["复仇怒吼"] = {
149360,
149362,
},
["纳鲁之眼"] = {
149361,
},
["Shadowmoon Valley - Foreling Forest - Chief Attack (Jp3)"] = {
149376,
},
["Kron'mar: Despawn Karg Rescued Actor"] = {
149377,
},
["Siege Engineer Cosmetic Death Explosion [DO NOT TRANSLATE]"] = {
149388,
},
["Trial Step Visual (Blue)"] = {
149390,
},
["Siege Engineer On Fire [DO NOT TRANSLATE]"] = {
149391,
},
["帮助"] = {
149392,
260693,
337326,
342888,
413570,
426758,
430626,
449764,
1263600,
},
["Siege Engineer Burnt [DO NOT TRANSLATE]"] = {
149393,
},
["Foreling Flower"] = {
149399,
149400,
149405,
151035,
},
["传送至亚煞极地窟"] = {
149407,
},
["Powerup Visual - Dash"] = {
149414,
},
["Powerup Visual - Jump"] = {
149415,
},
["Trial Step Visual (Red)"] = {
149423,
},
["被缚戈隆"] = {
149424,
149497,
},
["Trial Step Visual (Green)"] = {
149429,
},
["Trial Step Visual (Purple)"] = {
149430,
},
["Trial Step Visual (Blue) - Summon Bunny"] = {
149433,
},
["Trial Step Visual (Green) - Summon Bunny"] = {
149437,
},
["释放戈隆"] = {
149446,
152706,
},
["Trial Step Visual (Red) - Summon Bunny"] = {
149447,
},
["Trial Step Visual (Purple) - Summon Bunny"] = {
149448,
},
["Trial Step Visual (Camp)"] = {
149450,
},
["Trial Step Visual (Camp) - Summon Bunny"] = {
149452,
},
["黑暗苍穹"] = {
149455,
149456,
150274,
150280,
153578,
160741,
160742,
160783,
160786,
160928,
},
["Summon Brazen"] = {
149461,
},
["Launch Task: Propaganda Tactics"] = {
149462,
},
["吞食生物"] = {
149471,
},
["弓箭手"] = {
218643,
218644,
218645,
272677,
},
["Purge of Grommar Scene - Orc Cluster Explosions"] = {
149478,
},
["Summon Distraction Dummy NW"] = {
149480,
},
["Launch Speak to Thrall"] = {
149484,
},
["Kill Credit: Speak to Thrall"] = {
149486,
},
["Jump Forward (Flying)"] = {
149487,
},
["Apply Chat Bubble"] = {
149488,
},
["Taunt Nearby"] = {
149493,
},
["大杀四方"] = {
149499,
149500,
},
["Send Event: Boss Battle Intro"] = {
149504,
},
["Send Event: Thrall Speak"] = {
149510,
},
["被标记"] = {
149512,
189502,
245410,
251136,
276244,
299813,
400275,
},
["Out of Sight: Summon Vehicle"] = {
149514,
},
["Cancel Telescope"] = {
149515,
},
["破坏火炮"] = {
263783,
},
["Summon Distraction Dummy N"] = {
149522,
},
["AE - General Trigger 101"] = {
149527,
},
["Launch Purge of Grommar (3 Player)"] = {
149529,
},
["Kill Credit:Thunderlord Supplies"] = {
149530,
},
["Faction Override -> Foreling"] = {
149534,
},
["援护之手"] = {
149539,
},
["戈隆岩窟"] = {
149540,
},
["Launch General Problems Quests"] = {
149542,
},
["Heal"] = {
149548,
},
["Powerup Visual - Heal"] = {
149549,
},
["Launch Task: Kill Ogres"] = {
149550,
},
["Powerup Visual - Bubble"] = {
149551,
},
["Shield"] = {
149552,
},
["Powerup Visual - Shield"] = {
149554,
},
["Big Leap (Front, Large)"] = {
149559,
},
["Start Trial"] = {
149562,
},
["传送到码头"] = {
149563,
},
["Cancel Powerup Visual"] = {
149566,
},
["Hall of the Hunter - Initialize Aura"] = {
149568,
},
["前往要塞"] = {
149573,
150624,
},
["Dummy - Ping Ga'nar"] = {
149574,
},
["蓝色计时器"] = {
149576,
},
["Start Trial, Marker 1 (blue)"] = {
149578,
},
["红色计时器"] = {
149579,
},
["绿色计时器"] = {
149580,
},
["紫色计时器"] = {
149581,
},
["终点计时器"] = {
149585,
},
["Total Time"] = {
149587,
},
["Find Total Ticks"] = {
149588,
},
["Start Trial, Marker 3 (red)"] = {
149589,
},
["Kill Credit: Enter Foreling Cave Kill Credit"] = {
149598,
},
["Trigger Toss Frostwolf"] = {
149607,
149608,
},
["抓住霜狼"] = {
149609,
149613,
},
["Throw Frostwolf"] = {
149610,
},
["Force Cast Jump Charge"] = {
149611,
149612,
},
["Shadowmoon Stalker - Defensive Leap"] = {
149614,
},
["Event - ao - Nagle area draw test - cube"] = {
149619,
},
["Event - ao - Nagle area draw test - sphere - CRASH"] = {
149622,
},
["Summon Ligra"] = {
149623,
150152,
},
["Iron March Bombing Run Scene"] = {
149625,
},
["Mod Threat 40"] = {
149626,
150237,
},
["Mod Threat 60"] = {
149627,
},
["狼群之怒"] = {
149628,
222495,
},
["Start Trial, Marker 1 (blue), Long"] = {
149630,
},
["惊恐咆哮"] = {
149631,
},
["Kill Credit: Korga"] = {
149632,
},
["Root Self"] = {
149633,
194215,
265650,
281509,
},
["Trial Check Pass or Fail"] = {
149635,
},
["Time Limit: 15"] = {
149637,
},
["Trial Passed"] = {
149638,
},
["Fail All Trials"] = {
149639,
},
["Time Limit: 12"] = {
149641,
},
["铁腕"] = {
149643,
149651,
},
["解救阿卡兰娜"] = {
149644,
},
["滚石碾压"] = {
149645,
149649,
},
["Dodg'em Area Trigger"] = {
149646,
},
["Strongarm Summon"] = {
149647,
149652,
},
["Sound Bell"] = {
149648,
},
["Time Limit: 9"] = {
149650,
},
["Jump Forward - Land"] = {
149653,
},
["雷象冲锋"] = {
149656,
149657,
151108,
151109,
152365,
152366,
},
["Trial Check Fail"] = {
149658,
},
["鬣蜥人尸体"] = {
149659,
},
["Trial Failed"] = {
149660,
},
["Powerup - Area Trigger - Start Arch"] = {
149665,
},
["Marker - Start Race"] = {
149666,
},
["2包"] = {
149667,
},
["竞速"] = {
149669,
369968,
377560,
381455,
381533,
381539,
381540,
382177,
382488,
386383,
387551,
387797,
395101,
395124,
395126,
395127,
395128,
395698,
395701,
395702,
398031,
400188,
400197,
403199,
405111,
405223,
406264,
406490,
407007,
407012,
407016,
409880,
413676,
414424,
414534,
414881,
414882,
415042,
415043,
415232,
417342,
417349,
418283,
420350,
420353,
426043,
426044,
439335,
466411,
471634,
471914,
473873,
1285129,
1285569,
1285727,
},
["1包"] = {
149675,
},
["纳鲁之疾"] = {
149678,
},
["Naaru's Urgency UNUSED"] = {
149679,
},
["纳鲁之力"] = {
149680,
149681,
149683,
149686,
149687,
149688,
149689,
149691,
149692,
149693,
},
["See Start Arch Arrow"] = {
149685,
},
["雷象奔袭"] = {
149690,
},
["释放兽人俘虏"] = {
149697,
},
["Cosmetic - Chains (Breath to Chest)"] = {
149698,
},
["卡拉之仁"] = {
149699,
},
["纳鲁之仁"] = {
149703,
149705,
149707,
},
["Jump Forward - Pre-Land"] = {
149704,
},
["Big Leap (Front, Large) test"] = {
149710,
},
["Big Leap (Front) test"] = {
149711,
},
["Frostwolf Movement Ping"] = {
149712,
149715,
},
["Kill Credit: Goren Wave 2"] = {
149718,
},
["黑石痛击"] = {
149719,
149721,
},
["Powerup - Area Trigger - Marker"] = {
149720,
},
["Hit Marker Area Effect"] = {
149724,
},
["黑石震波"] = {
149726,
149728,
149730,
149731,
},
["Communing with the Spirits - Complete"] = {
149733,
},
["Sit and Eat"] = {
149734,
},
["Kill Credit: Meet at Stairs"] = {
149735,
},
["Summon Phlox 001"] = {
149737,
},
["交谈"] = {
149738,
205580,
205581,
205582,
205584,
205585,
274798,
325998,
461362,
1216447,
1216448,
},
["Charges Remaining: Abandon Quest"] = {
149739,
},
["Summon Ghostfur"] = {
149740,
150162,
151535,
},
["骑乘鬼鬃"] = {
149741,
150176,
},
["Charges Remaining: Client-Side Fire Controller at Train A"] = {
149742,
},
["黑石猛击"] = {
149744,
149745,
149749,
149752,
},
["Powerup - Area Trigger - Camp"] = {
149746,
},
["Summon Phlox 002"] = {
149747,
},
["Charges Remaining: Summon Scene - Train A Fires"] = {
149748,
},
["Summon Phlox 003"] = {
149751,
},
["Aura Very Tall - Yellow - State"] = {
149754,
151532,
245672,
},
["Summon Shelly Hamby 001"] = {
149756,
},
["霜冻之辉"] = {
149757,
},
["Charges Remaining: Summon Satchel Charge B"] = {
149758,
},
["Charges Remaining: Client Scene Train B"] = {
149759,
},
["Charges Remaining: Summon Scene - Train B Fires"] = {
149761,
},
["Force Cast General Trigger 1"] = {
149765,
},
["General Trigger 2 (Target Self and Summons)"] = {
149771,
172701,
177406,
},
["Force Cast Demon Creator General Trigger 2"] = {
149772,
},
["Void Bar"] = {
149780,
},
["盈满虚空"] = {
149782,
149808,
},
["Time Limit: 8"] = {
149783,
},
["Time Limit: 7"] = {
149784,
},
["Filling the Void: Kill Credit"] = {
149785,
},
["Avatar of Fire"] = {
149786,
},
["Charges Remaining: Client-Side Fire Controller at Train B"] = {
149788,
},
["Charges Remaining: Summon Scene - Train C Fires"] = {
149789,
},
["Charges Remaining: Client Scene Train C"] = {
149790,
},
["奇异的蘑菇"] = {
150654,
150656,
150657,
459684,
},
["Our Gun's Bigger: North Tower Flared"] = {
149794,
},
["Our Gun's Bigger: South Tower Flared"] = {
149795,
},
["Metalworker's Strike: Quest Accept Spacer to Maraad 01"] = {
149796,
},
["召唤卡拉"] = {
149798,
},
["传送至卡拉波"] = {
149800,
165484,
},
["Blackfathom Deeps - Entrance - Wounded (Cosmetic)"] = {
149802,
},
["黑石震地"] = {
149803,
150075,
150079,
150080,
},
["召唤德拉卡"] = {
149804,
149822,
154657,
154658,
172925,
325519,
326105,
350608,
357248,
},
["Gianstalker - Done"] = {
149806,
},
["Cancel Void Bar"] = {
149807,
},
["吸引暗影"] = {
149811,
},
["击晕"] = {
246555,
},
["警示"] = {
149814,
},
["熔火巨鳄死亡"] = {
149815,
149816,
},
["Charges Remaining: Client Scene Train A"] = {
149817,
},
["Earth Channeling"] = {
149820,
},
["召唤德雷克塔尔"] = {
149823,
154652,
165179,
172904,
},
["Send General Trigger 10"] = {
149824,
152878,
},
["Trilo-Glider"] = {
149825,
},
["Far From Invulnerable: Garloc's Axe 02"] = {
149826,
},
["Time Limit: 10"] = {
149829,
},
["马卡的治疗"] = {
149833,
},
["重砸"] = {
149834,
149835,
},
["Crawler Mine Immunity"] = {
149836,
},
["Ambush Trigger"] = {
149840,
},
["隐匿"] = {
338030,
355461,
},
["胃疼"] = {
151547,
},
["Event - AO - Northshire Sprint Official"] = {
149853,
},
["Winded"] = {
149854,
},
["Water Wings (Under Water)"] = {
149857,
},
["黑石炸药"] = {
149858,
},
["Dropped"] = {
149860,
208774,
},
["壳击震荡"] = {
149861,
149865,
149866,
149868,
149869,
149875,
151718,
},
["Big Leap (Front, Large) Water Wings"] = {
149863,
},
["Draka and Drek'Thar are near - Clean Up"] = {
149872,
},
["Forger Knockdown"] = {
149873,
},
["Water Wings Jump Buildup UNUSED"] = {
149876,
},
["腐溃风暴"] = {
149887,
152799,
231750,
231752,
},
["Event - AO - Elwynn Official"] = {
149889,
},
["死亡之喉"] = {
149893,
152456,
},
["防护壁垒"] = {
152973,
152975,
309054,
309300,
},
["Bloodsplat no bones"] = {
149899,
},
["召唤提克"] = {
149900,
},
["穿越时光传送门"] = {
149901,
},
["Jump Forward - Land - Stun"] = {
149902,
},
["Launch Quest Clip King Pinguicula"] = {
149904,
},
["Start Trial, Marker 1 (red), Long"] = {
149905,
},
["Charges Remaining: PC Satchel Charge Controller"] = {
149906,
},
["Far From Invulnerable: Kroga's Blade 02"] = {
149907,
},
["当日收获"] = {
149908,
149909,
149910,
149911,
232227,
302951,
302955,
302956,
},
["Send Event Spooky path sit down (Jp3)"] = {
149912,
},
["切割血肉"] = {
149913,
},
["粉碎战吼"] = {
149916,
194534,
263785,
},
["Time Limit: 20"] = {
149917,
},
["Time Limit: 25"] = {
149918,
},
["Time Limit: 30"] = {
149919,
},
["Yrel Has A Plan: Quest Accept Spacer to Maraad 01"] = {
149928,
},
["Goc's Revenge: See Goc's Gifts Aura"] = {
149930,
},
["伤害已吸收 - 速度提升"] = {
149940,
},
["石之心"] = {
149942,
199227,
199230,
199233,
225947,
},
["制裁之击"] = {
152550,
},
["Ritual Summoning"] = {
149946,
},
["浸毒武器"] = {
149947,
},
["Shatter Earth NE"] = {
149959,
},
["召唤德莱尼幸存者"] = {
149966,
},
["Shatter Earth NW"] = {
149968,
},
["Shatter Earth SE"] = {
149969,
},
["Shatter Earth SW"] = {
149970,
},
["Dummy 5.0 Talent B"] = {
149971,
},
["Dummy 5.0 Talent C"] = {
149972,
},
["Powerup - Area Trigger - Start Arch - DMF Multiplayer"] = {
149973,
},
["Marker - Start Race - DMF Multiplayer"] = {
149974,
},
["嘲讽骷髅"] = {
149981,
1297413,
},
["Far From Invulnerable: Rakish's Hammer 02"] = {
149985,
},
["重获新生"] = {
341280,
1241035,
},
["奴隶起义"] = {
149991,
},
["Start Trial, Marker 1 (blue), Multiplayer"] = {
149993,
},
["Kill Credit: Speak to Durotan"] = {
149995,
},
["Save Wolf Home: Draenor Chimaera Chains Left Hand to Left Head"] = {
149999,
},
["Goc's Revenge: Goc's Agreement"] = {
150000,
},
["熔岩蔽天"] = {
150474,
150475,
},
["Cancel Timer Ticks"] = {
150008,
},
["Thrall Vision"] = {
150012,
150109,
},
["财宝地精死亡"] = {
150013,
153317,
},
["召唤烈焰侍从"] = {
150015,
150016,
150067,
},
["Pet Drain Targeting Dummy"] = {
150018,
},
["Powerup Visual - Super Jump"] = {
150021,
},
["炉渣猛击"] = {
150023,
},
["滋养之水召唤"] = {
150024,
},
["水流激涌"] = {
150027,
},
["幌动宽袍"] = {
150026,
},
["时空扭曲"] = {
250240,
252456,
395980,
},
["释放被捕的狼"] = {
150029,
},
["搜索口袋"] = {
150031,
150731,
},
["凋零烈焰"] = {
472006,
472009,
1233381,
},
["晃动腰布"] = {
150033,
},
["吸收治疗"] = {
150035,
},
["幻影"] = {
150036,
150054,
150077,
158823,
158824,
247371,
247393,
261140,
261204,
1298244,
1301143,
1301152,
},
["Melee Attack"] = {
150039,
150042,
},
["Free Our Brothers and Sisters: Cosmetic Chain to Wolf"] = {
150043,
},
["熔火之怒"] = {
150049,
457803,
},
["Volcanic Tantrum NE"] = {
150050,
},
["Volcanic Tantrum NW"] = {
150051,
},
["Volcanic Tantrum SE"] = {
150052,
},
["Volcanic Tantrum SW"] = {
150053,
},
["Bolas State"] = {
150064,
},
["Caught Cheating"] = {
150068,
},
["Got Away with it"] = {
150069,
},
["Goc's Revenge: Summon Yrel at Quest Accept"] = {
150073,
},
["老兵的青睐"] = {
150083,
},
["驾驭怒火"] = {
150086,
1253035,
},
["Beam Bunny, Mineral Node"] = {
150087,
},
["Make Powerup Near Mineral Nodes, High Jump"] = {
150088,
},
["Permanent Feign Death (Drowned Anim Kit + Stun) (No Movement)"] = {
150090,
},
["Permanent Feign Death (Sleep Anim Kit + Stun) (No Movement)"] = {
150092,
257852,
359877,
},
["Flag Tracking Quest - Barrier Destroyed"] = {
150095,
},
["Safe Fall"] = {
150098,
},
["Cosmetic - Stun (Permanent)  No swirl above head"] = {
150099,
},
["Powerup Visual - Rocket"] = {
150104,
},
["Launch Task: Kill Goren"] = {
150107,
},
["Goc's Revenge: Quest Abandon"] = {
150112,
},
["Goc's Revenge: Maintain Summon Yrel at Quest Accept"] = {
150113,
},
["Cosmetic Pustule Scale"] = {
150115,
},
["Cosmetic Pustule"] = {
150116,
},
["脓包爆裂"] = {
1221787,
1281443,
},
["战嚎"] = {
150130,
},
["Summon Phlox 002A"] = {
150131,
},
["Emote Work Axe"] = {
150135,
},
["织网小蜘蛛之网"] = {
150138,
150139,
},
["Summoning of Arkeddon"] = {
150149,
150190,
},
["Cosmetic Web Creator"] = {
150154,
},
["Goc's Revenge: Goc Mounted"] = {
150155,
},
["Generic - Dummy to Self and Summons"] = {
150156,
},
["Forge Binding"] = {
150157,
},
["Summon Gor'thogg"] = {
150158,
},
["盾击：近战"] = {
150159,
},
["Summon Icefang"] = {
150161,
},
["Summon Frostwolf Rider"] = {
150163,
150164,
150165,
},
["Goren Emerge"] = {
150166,
175911,
},
["Ping Morkra 01"] = {
150167,
},
["Charges Remaining: Client-Side Fire Controller at Train C"] = {
150168,
},
["Summon Snowfury"] = {
150170,
},
["骑乘雪狂"] = {
150173,
},
["骑乘座狼"] = {
150175,
},
["骑乘冰牙"] = {
150177,
},
["德雷克塔尔，治疗我！"] = {
150179,
},
["德拉卡之怒"] = {
150182,
339014,
339017,
339022,
},
["Beam to Target, green lightning"] = {
150186,
},
["Smokebelcher Depot: Area Trigger Flavor - D'kaan to Maraad Spacer"] = {
150188,
},
["晶焰图腾"] = {
150194,
150221,
153526,
},
["喷涌打击"] = {
150200,
275174,
318835,
318841,
318857,
},
["Shadowmoon Valley 6.0 - Gloomshade Grove - Summon phlox 001 aura (JP3)"] = {
150201,
},
["Reset Storming the Citadel"] = {
150206,
},
["原始嚎叫"] = {
150207,
167583,
},
["Hammer"] = {
150208,
},
["无尽之力"] = {
150210,
},
["随机威胁"] = {
150211,
150212,
},
["Karabor Scene - Chronalis Crash"] = {
150213,
},
["爆炸死亡"] = {
150218,
},
["诡异之力"] = {
150220,
},
["Summon Borisari 001"] = {
150224,
},
["藏匿武器"] = {
150225,
},
["霜火之怒的子嗣"] = {
150226,
150305,
},
["晶焰释放"] = {
150231,
150235,
150246,
153553,
153554,
153555,
},
["Smoking"] = {
150232,
},
["Cosmetic Shadowform"] = {
150248,
},
["Despawn Vomit"] = {
150249,
},
["Launch Quest Gloomshade Game Hunter"] = {
150251,
},
["Shadowcaster Cosmetics"] = {
150252,
},
["投石车视野"] = {
150253,
150254,
150255,
},
["Air Defense Crystal Scene"] = {
150257,
},
["Save Wolf Home: Thunderlord Banner - Male Orc"] = {
150260,
},
["Smokebelcher Depot: Area Trigger Flavor - Maraad to Hansel Spacer"] = {
150266,
},
["潜入浮冰"] = {
150268,
},
["正在放置共鸣水晶"] = {
150269,
},
["Air Defense Crystal Scene (Broken)"] = {
150270,
},
["Kill Credit: Speak to Ga'nar"] = {
150271,
},
["Ping Morkra 02"] = {
150272,
},
["火力支援：黑暗苍穹"] = {
150273,
160743,
160929,
},
["Wind Turbine"] = {
150275,
},
["炽燃射击"] = {
150278,
150279,
},
["Save Wolf Home: Thunderlord Banner - Female Orc"] = {
150282,
},
["Tractor Beam Pull"] = {
150285,
},
["Tractor Beam Root"] = {
150287,
},
["Tractor Beam Pull Delay"] = {
150303,
},
["Gronn Theft Autocannon: Summon Draka on Goc"] = {
150308,
},
["Goc's Revenge: Summon Yrel on Goc"] = {
150310,
},
["Goc's Revenge: Maintain Yrel Summons on Goc"] = {
150311,
},
["Goc's Revenge: Player Seat Spell"] = {
150312,
},
["Cosmetic - Anthricyst-Style Fire (with Sound)"] = {
150321,
},
["烈日图腾"] = {
150329,
153530,
272779,
272784,
},
["干扰冲刺"] = {
150330,
150331,
150332,
},
["Find Total Speed"] = {
150336,
},
["Total Speed, Land Internal"] = {
150337,
},
["Back To Bladespire Fortress: Unlearned Taxi from Wor'gol"] = {
150340,
},
["Follow The Tracks: Ogre Corpses Investigated"] = {
150342,
},
["召唤法利什"] = {
150346,
},
["总体地面移动速度"] = {
150347,
153705,
},
["Spawn Warlord"] = {
150348,
},
["Erryl Run Back A"] = {
150349,
},
["Erryl Run Back B"] = {
150350,
},
["烈日光束"] = {
150351,
150352,
150353,
150354,
153547,
153548,
153549,
},
["Yoraal Run Back A"] = {
150358,
},
["Yoraal Run Back B"] = {
150360,
},
["Taalo Run Back"] = {
150363,
},
["Giral Run Back"] = {
150364,
},
["好快！"] = {
150369,
},
["Transform"] = {
150375,
164513,
347329,
},
["劲射"] = {
150378,
150379,
150381,
150384,
},
["聚合暗影"] = {
150383,
150385,
150386,
},
["Ogre Barricade Death Event: Dust Explosion Effect"] = {
150395,
},
["Ogre Barricade Death Event: Dust Explosion Trigger"] = {
150396,
},
["被玷污"] = {
150397,
},
["Cosmetic Summon Splinterbone Skeleton"] = {
150398,
150412,
150413,
150802,
150803,
150804,
150805,
156375,
},
["Blackrock Flamethrower Periodic"] = {
150402,
},
["Flamethrower Facing"] = {
150403,
},
["自由集结"] = {
150406,
},
["Shadowmoon Valley 6.0 - Iron Horde - Taxi - (JP3)"] = {
150409,
},
["Cosmetic - Combat Attack Unarmed (ignore target requirements, impact)"] = {
150411,
},
["Save Wolf Home: Throw Torch"] = {
150416,
},
["Blackrock Flamethrower Visual"] = {
150417,
},
["Time Limit: 11"] = {
150420,
},
["Spineling Knockback 15 (Self)"] = {
150422,
},
["时限：99"] = {
150423,
},
["着火的补给"] = {
150426,
},
["Cosmetic - Combat Attack Slam (ignore target requirements, impact)"] = {
150427,
},
["Powerup Visual - Blink"] = {
150430,
},
["Booster"] = {
150432,
},
["Cosmetic - Combat Attack Slam (ignore target requirements, blood spurt impact)"] = {
150434,
},
["Cosmetic - Large Fire"] = {
150437,
},
["旋转利刃"] = {
150438,
150442,
},
["混乱箭雨"] = {
150439,
150440,
150441,
150443,
170639,
183599,
183602,
183609,
185810,
},
["Flamethrower Fixate"] = {
150444,
},
["[DND] Shadowy Ghost Visual (Light)"] = {
150445,
},
["Damage Self 100%"] = {
150446,
},
["幻影冲锋"] = {
150448,
150458,
},
["Summon Lokra"] = {
150449,
150450,
},
["Frenzied Strikes Cooldown Trigger"] = {
150460,
150461,
},
["放开直升机"] = {
150467,
},
["Powerup Hover"] = {
150468,
},
["Scouting Clues: Area Trigger Dummy to D'kaan"] = {
150477,
},
["爬行者跳跃"] = {
150480,
150482,
150484,
},
["Marker Charge Up"] = {
150481,
},
["裹体之网"] = {
150487,
157281,
157282,
223089,
223093,
223094,
223098,
239047,
239048,
239297,
239298,
310085,
336296,
336301,
336306,
336349,
423798,
423801,
448048,
448049,
458577,
},
["Marker Charge Up, Dash Internal"] = {
150491,
},
["Marker Charge Up, Dash"] = {
150492,
},
["Fade To Black (2 sec, Client Side)"] = {
150497,
153398,
154130,
},
["Enrage"] = {
150498,
150500,
},
["On a Trial, Multiplayer"] = {
150501,
},
["Summon Thaelin's Bomb 001"] = {
150503,
},
["Transition"] = {
150505,
153399,
252569,
},
["湍流潮汐"] = {
150507,
152500,
302157,
},
["[DND] Maxima Jets"] = {
150512,
},
["Fel Rocket Drop"] = {
150515,
},
["Fel Rocket Takeoff"] = {
150516,
},
["召唤爆炸直升机"] = {
150518,
},
["Beam to Target, green lightning, 2 seconds High impact"] = {
150519,
},
["Summon Green Lightning Bunny"] = {
150520,
},
["缠斗"] = {
150525,
150530,
274514,
274515,
},
["Summon Thaelin's Bomb 002"] = {
150526,
},
["Summon Exploding Copter 002"] = {
150527,
},
["Tailthrasher Basin: Maintain Summon Rangari D'kaan"] = {
150532,
},
["[DND] Maxima Armor"] = {
150535,
},
["Tailthrasher Basin: Summoned Rangari D'kaan's Guardian Aura"] = {
150538,
},
["Investigating Ogre Corpses"] = {
150539,
},
["随机召唤偏好的坐骑"] = {
150544,
},
["Random Powerup"] = {
150545,
},
["Powerup Visual - Random"] = {
150547,
},
["致命牵引"] = {
150548,
},
["Summon Powerup -  Dash"] = {
150552,
},
["Power Lobber Missile - Dash"] = {
150555,
},
["Taylor Text Trigger"] = {
150557,
},
["极限爆破"] = {
150558,
},
["霜狼绳索"] = {
150560,
},
["Frostwolf Rope Aura"] = {
150561,
},
["Trap - Jump Back"] = {
150563,
},
["Powerup - Area Trigger - Generic TRAP"] = {
150564,
},
["Trap - Wander Cloud"] = {
150566,
},
["Charge Straight Forward"] = {
150567,
},
["Powerup Visual - Wander Cloud"] = {
150571,
},
["跳跃冲锋"] = {
150574,
153625,
154188,
190743,
202928,
213059,
227617,
230245,
271309,
308667,
308668,
317386,
346786,
459464,
1213925,
1213926,
1227547,
1254111,
1255192,
},
["Summon Powerup -  Wander Cloud - West"] = {
150576,
},
["Create Power Lobber: Wander Cloud"] = {
150577,
},
["Powerup Visual - Loot"] = {
150578,
},
["Random Loot"] = {
150579,
},
["Create Power Lobber: Jump Back"] = {
150580,
},
["Pool of Visions: Play Scene"] = {
150581,
},
["Root Powerup"] = {
150583,
},
["Akama Run To Staging Area"] = {
150586,
},
["Crushing Singularity Cosmetic Beam"] = {
150602,
},
["火车"] = {
150605,
156632,
156635,
156650,
156651,
162455,
163868,
163870,
164263,
164265,
164266,
164319,
164320,
164342,
164343,
164550,
164551,
164553,
164620,
164689,
164690,
165231,
165232,
165233,
165234,
167632,
167633,
167634,
174643,
174806,
174807,
174809,
174810,
174812,
176080,
176081,
176082,
176083,
176865,
177416,
177417,
177420,
177421,
177424,
},
["弓箭飞袭"] = {
150607,
},
["Cast Spell After Delay: Trap"] = {
150617,
},
["巨龙形态"] = {
150621,
150622,
152718,
177428,
306556,
419117,
1240864,
},
["Powerup Visual - Back Jump"] = {
150623,
},
["Summon Burning Bunny Cannon"] = {
150632,
},
["Summon Rider"] = {
150633,
},
["海怪之握"] = {
150634,
150638,
},
["Cosmetic Souls"] = {
150635,
150636,
},
["召唤亚门纳尔"] = {
150637,
150882,
},
["Attached Flora"] = {
150640,
},
["藤蔓网"] = {
150711,
},
["Fel Firestorm"] = {
150643,
150644,
},
["塔隆戈尔联盟报告"] = {
150647,
},
["腿骨撕裂"] = {
150648,
},
["塔隆戈尔部落报告"] = {
150649,
},
["Create Selfie Cam Mk I"] = {
150653,
},
["召唤黑暗神灵"] = {
150662,
},
["救赎之地"] = {
150663,
150666,
150853,
150865,
},
["Gargantuan Flora Test"] = {
150667,
},
["Pick Gargantuan Seat"] = {
150668,
},
["Get Gargantuan Flora Buff"] = {
150669,
},
["Siege Break Scene"] = {
150671,
},
["检查脚趾间"] = {
150675,
},
["时间漫游"] = {
150683,
},
["Luck"] = {
150689,
},
["时空紊乱节点"] = {
150690,
150691,
},
["乱序岩浆"] = {
150699,
},
["礌石"] = {
150701,
150758,
150760,
},
["霜冻彗星"] = {
150703,
150704,
},
["补给品"] = {
150708,
287421,
},
["Force Conclusion Scene"] = {
150713,
},
["Summon Gnome on Claw Copter"] = {
150718,
},
["时光之翼"] = {
150720,
},
["Velen Text Trigger"] = {
150721,
},
["Summon Draenei on Copter"] = {
150723,
},
["Summon Gnome Bomb Copter"] = {
150724,
},
["Summon Gnome Iron Horde Cannon"] = {
150726,
},
["Summon Thaelin's Bomb 003"] = {
150727,
},
["Summon Gnome Bomb Copter 001"] = {
150728,
},
["Summon Thaelin's Copter 001"] = {
150729,
},
["Summon Gnome Bomb Copter 003"] = {
150730,
},
["虹吸烈焰"] = {
150732,
},
["剧毒倾泻水晶"] = {
150735,
},
["Ping - Player is <= 10% Health"] = {
150742,
},
["潮汐风暴水晶"] = {
150744,
},
["Blue Coloration"] = {
150747,
},
["沼泽藤蔓"] = {
150748,
151510,
151783,
154047,
},
["虚空碎片"] = {
151059,
151136,
151140,
151141,
151142,
151143,
250187,
251117,
251118,
1266647,
},
["狂野猛击"] = {
150753,
269491,
},
["Flung Powerup - Find Multiplayer Target"] = {
150754,
},
["召唤不稳定的炉渣"] = {
150755,
},
["被奴役的熔渣"] = {
150756,
},
["Flung Powerup Periodic"] = {
150772,
},
["Flung Powerup, Ping"] = {
150773,
},
["呼叫矿工"] = {
150801,
},
["Void Portal 2"] = {
150782,
},
["Adam's - Test Channel"] = {
150788,
},
["炎怒之灵"] = {
150789,
},
["绳索陷阱"] = {
150792,
150809,
151818,
254942,
254949,
254950,
254951,
254954,
254955,
},
["黑石剑圣"] = {
150800,
},
["挫伤打击"] = {
150807,
151092,
325183,
},
["Shrink Effect"] = {
150810,
},
["虚弱意志"] = {
150811,
},
["Shrink - Counter"] = {
150812,
},
["Powerup Visual - Shrink"] = {
150815,
},
["Summon War Hound"] = {
150817,
},
["Dodg'em Boulder Vehicle Base"] = {
150819,
150821,
},
["虚空监牢"] = {
150888,
161835,
162093,
417212,
1247564,
},
["Despawn"] = {
150822,
183702,
272919,
284807,
286159,
},
["Summon Draenei on Copter 02"] = {
150831,
},
["Summon Thaelin on Claw Copter 02"] = {
150832,
},
["Dodg'em Boulder 01"] = {
150836,
},
["Summon Powerup -  Wander Cloud - East"] = {
150837,
},
["Summon Powerup -  Wander Cloud"] = {
150838,
},
["Dodg'em Boulder 02"] = {
150840,
},
["Dodg'em Boulder 03"] = {
150841,
},
["Dodg'em Boulder 04"] = {
150842,
},
["Summon Zipfizzle Taxi Home (Jp3)"] = {
150844,
},
["Half Power Regen"] = {
150845,
},
["符文武器锁定"] = {
150846,
},
["阴冷打击"] = {
150848,
},
["爬绳梯"] = {
150851,
234602,
},
["Summon Powerup - Jump Back"] = {
150856,
},
["Summon Powerup - Jump Back - East"] = {
150857,
},
["Summon Powerup - Jump Back - West"] = {
150858,
},
["Remove Powerup Visual"] = {
150860,
},
["Dodg'em Boulder Player Trigger"] = {
150862,
},
["Trap - Wander Cloud - Dest Area"] = {
150863,
},
["Coiled Rope Usable"] = {
150866,
},
["食用蘑菇"] = {
150867,
},
["Summon Scene"] = {
150870,
160226,
187468,
189997,
},
["Air Space"] = {
150871,
},
["Airspace"] = {
150872,
},
["Hold"] = {
150877,
304945,
304947,
},
["Amnennar Phylactery Cosmetics"] = {
150878,
},
["箭幕"] = {
150881,
150884,
},
["Trigger Devour Ogre"] = {
150890,
},
["Devour Ogre"] = {
150891,
},
["Devoured Effect"] = {
150892,
151330,
},
["扛起肃霜劳工"] = {
150895,
},
["联盟地图桌"] = {
150900,
},
["排队等待海岛探险（普通难度）"] = {
150901,
268366,
},
["Kill Cultists"] = {
150902,
231822,
},
["加尔鲁什"] = {
150903,
},
["虚空光束"] = {
150905,
153259,
169905,
245175,
250591,
287229,
302633,
311363,
431633,
443925,
1220961,
1220970,
1220984,
1224352,
1233108,
1233156,
1233157,
1233158,
1233173,
1233174,
1233204,
1233207,
1237252,
1266026,
1277826,
1299686,
},
["Marker Passed Counter"] = {
150906,
},
["分崩离析"] = {
150911,
150920,
150923,
150924,
474215,
474216,
1239414,
},
["黑暗献祭"] = {
150913,
195069,
},
["狂暴野猪喷雾"] = {
150953,
},
["Dark Sacrifice Hover"] = {
150919,
150922,
},
["Powerup - Area Trigger - Generic TRAP - Tripwire"] = {
150925,
},
["水晶之脊"] = {
150927,
},
["次元水晶柱"] = {
150960,
150976,
150977,
150978,
150979,
151053,
151054,
151537,
151725,
},
["野猪角刺"] = {
150967,
150968,
},
["Cancel Carrying Aura"] = {
150980,
},
["Devour Player"] = {
150984,
},
["Random Loot - Wheel of Fortune USE WHEN THERE'S MORE LOOT"] = {
150987,
},
["Random Powerup - Picked up Visual - Dash"] = {
150988,
},
["消化"] = {
150989,
},
["野猪人战吼"] = {
150990,
},
["Random Powerup - Picked up Visual - Blink"] = {
150991,
},
["Random Powerup - Picked up Visual - Jump"] = {
150992,
},
["Random Powerup - Picked up Visual - Heal"] = {
150993,
},
["Random Powerup - Picked up Visual - Shield"] = {
150994,
},
["Random Powerup - Picked up Visual - Shrink"] = {
150995,
},
["神勇飞跃"] = {
150996,
151002,
151067,
167069,
167070,
},
["虚空扰乱"] = {
151004,
151005,
},
["投喂区"] = {
151007,
151190,
},
["Random Powerup - Picked up Visual - Wander Cloud"] = {
151009,
},
["Random Powerup - Picked up Visual - Back Jump"] = {
151011,
},
["野蛮猛击"] = {
151012,
151015,
168083,
183791,
253523,
289384,
388535,
388552,
404472,
407011,
407733,
412117,
449298,
449321,
449451,
1237889,
1298922,
1298924,
1298933,
},
["Powerup Rotating Effect - DashJumpShield"] = {
151017,
},
["Slain Hero Cosmetic (Dead)"] = {
151020,
},
["Powerup - Area Trigger - Generic - Load Data"] = {
151025,
},
["Powerup Rotating Effect - BlinkRocketJump"] = {
151031,
},
["钢铁戈隆"] = {
151032,
154136,
},
["Powerup - Area Trigger - Generic TRAP - Tripwire Zap Visual"] = {
151034,
},
["Adam's - Test Chain Cast"] = {
151036,
},
["Loot Bag"] = {
151037,
272789,
},
["Summon Powerup - Tripwire Stake - E"] = {
151042,
},
["Summon Powerup - Tripwire Stake - W"] = {
151043,
},
["Adam's - Test Chain Cast - Dummy Spell"] = {
151046,
},
["Goo Splash"] = {
151052,
151079,
},
["Random Loot - Base Visual"] = {
151055,
},
["Kill Credit: Portal Destroyed"] = {
151057,
151544,
151727,
},
["Flame Orb"] = {
151058,
},
["Lava Burst (Left Hand)"] = {
151060,
},
["火焰喷溅"] = {
151066,
},
["拉库什来了"] = {
151069,
},
["Save Auchenai: Interaction Spell"] = {
151074,
},
["Invert Gravity"] = {
151076,
},
["虚空吞噬"] = {
243212,
250790,
1227351,
1236610,
},
["禁断之爱项链"] = {
151084,
},
["召唤魔池"] = {
151089,
151095,
151096,
151177,
151178,
151179,
},
["召唤晶化畸变怪"] = {
151090,
},
["召唤晶化碎块"] = {
151091,
},
["压迫之握"] = {
151094,
151097,
151133,
151146,
152226,
152227,
152243,
},
["Fearguard Aura"] = {
151099,
},
["攀爬锁链"] = {
151102,
},
["受惊"] = {
151104,
361179,
},
["雷象践踏"] = {
151110,
},
["驾驭雷象"] = {
151111,
},
["邪能光束"] = {
157019,
182413,
182415,
182679,
187554,
189952,
212228,
213901,
221090,
221105,
221106,
244472,
418477,
1215871,
1215872,
1215961,
1218187,
1218195,
1218996,
},
["召唤雷象"] = {
151115,
},
["魔血灌注"] = {
151116,
151118,
164669,
164670,
164671,
164672,
164673,
164674,
},
["创建"] = {
151120,
273381,
273382,
445276,
},
["Cancel Timers - turn in lasso"] = {
151123,
},
["摧毁路障"] = {
151126,
151147,
151148,
336053,
336634,
},
["Update Nearby Powerup Area Triggers"] = {
151129,
},
["电梯冲坠"] = {
151130,
},
["烈焰引导"] = {
151131,
1293448,
1296446,
},
["Counter Aura Removed - ping powerup"] = {
151138,
},
["取消火焰"] = {
151145,
},
["Drive Powerup"] = {
151150,
},
["破墙一击"] = {
151155,
151244,
151256,
},
["过度生长"] = {
151156,
167237,
172881,
172882,
173006,
173008,
203652,
227370,
328708,
337564,
337565,
338578,
344885,
344886,
344892,
359747,
419975,
422416,
429009,
441412,
441414,
441417,
441420,
441469,
},
["黑暗之召"] = {
151157,
151161,
151172,
253917,
253921,
1282005,
1282009,
1282010,
},
["Drive Powerup - Dismount"] = {
151158,
},
["飓风气旋"] = {
151162,
},
["Cyclone Stalker Area Trigger 2"] = {
151167,
},
["召唤沃匹尔大师的影像"] = {
151168,
},
["Cyclone Stalker Area Trigger 1"] = {
151169,
},
["喷吐肠结石"] = {
151180,
},
["Crafty Spell"] = {
151186,
},
["魔化树脂"] = {
151188,
},
["圣光之壁"] = {
151189,
},
["放置飓风图腾"] = {
151192,
},
["食人魔奔踏"] = {
151201,
},
["Cosmetic - Green Cat Mark State (5.00)"] = {
151205,
},
["熔岩逆流"] = {
151207,
151208,
},
["Shadowmoon Scene - Orc Cluster Explosions"] = {
151212,
},
["胃液"] = {
151215,
316923,
316925,
},
["灵魂穿透"] = {
338609,
350475,
},
["战利品"] = {
151222,
173847,
178479,
190347,
205910,
213302,
255610,
256162,
256164,
331994,
},
["野猪之灵"] = {
151223,
151225,
151233,
},
["Crystal Assignments Scene"] = {
151234,
},
["Summon Exploding Copter 003"] = {
151235,
},
["Roltal Summon Visual"] = {
151236,
164535,
},
["召唤罗姆尔"] = {
151237,
155833,
},
["召唤链爆"] = {
151238,
},
["Gorr'thogh Death"] = {
151243,
},
["陨落虚空"] = {
151248,
151252,
151282,
},
["搭载肃霜劳工"] = {
151262,
},
["剧毒胆汁"] = {
151267,
1298880,
1298882,
1298884,
1311673,
},
["收集面具"] = {
151271,
152249,
},
["Wheel of Pain Knockback"] = {
151272,
},
["See Dead Laughing Skull Sparkles"] = {
151276,
},
["Satchel Charges: Summon Thaelin Darkanvil"] = {
151277,
},
["Trigger Spells"] = {
151279,
},
["摧毁补给"] = {
151287,
},
["Summon Lorgosh (Now Durotan)"] = {
151291,
151292,
},
["收集炸药包"] = {
151295,
},
["Summon Image of Grandmaster Vorpil"] = {
151296,
},
["Satchel Charges: Throw Satchel to Thaelin"] = {
151297,
},
["Disengage Hook"] = {
151298,
},
["Chain Vehicle Exit Teleport"] = {
151299,
},
["熔火之液"] = {
151301,
},
["Satchel Charges: Thaelin Satchel Controller"] = {
151302,
},
["撕裂虚空"] = {
151304,
151305,
151306,
},
["可怕的信息"] = {
151308,
},
["霜狼之勇"] = {
151310,
},
["恐惧之喉"] = {
151314,
151315,
},
["Satchel Charges: 1 Satchel"] = {
151316,
},
["Satchel Charges: 2 Satchels"] = {
151317,
},
["Satchel Charges: 3 Satchels"] = {
151318,
},
["Satchel Charges: 4 Satchels"] = {
151319,
},
["Satchel Charges: 5 Satchels"] = {
151320,
},
["Satchel Charges: 6 Satchels"] = {
151321,
},
["Limbflayer Credit"] = {
151324,
151909,
},
["黑暗思维"] = {
151326,
223802,
223994,
1240388,
},
["取消黑暗思维"] = {
151328,
},
["Gorgrond - Rock Forest - Spineling - Area Trigger Knockback (JP3)"] = {
151331,
},
["断肢变得更…疯狂了"] = {
151333,
},
["Nuke Laughing Skull Scene"] = {
151338,
},
["Smoke Bomb test area trigger"] = {
151339,
},
["Smoke Bomb Test"] = {
151340,
},
["熔炉冲击"] = {
151342,
151344,
151373,
151395,
151492,
151495,
151497,
151498,
},
["检查脉搏"] = {
151343,
196421,
244630,
287942,
},
["Kill Credit: Laughing Skull Survivors"] = {
151345,
},
["Powerup Visual - Fork"] = {
151348,
},
["Powerup Visual - Fork - Beams"] = {
151351,
},
["Void Fragment"] = {
151352,
},
["Summon Lorgosh"] = {
151354,
151714,
},
["Summon Gol'kosh"] = {
151355,
151356,
151374,
151556,
151557,
151715,
},
["Vortex: Lord Magmathar On Death"] = {
151360,
},
["Powerup Visual - Fork - Beams Periodic Launch"] = {
151365,
},
["Jump to Powerup (Get Target) - Fork, Long"] = {
151366,
},
["Totem Camo"] = {
151379,
},
["Conversation Trigger to Liadrin"] = {
151382,
151383,
},
["血怒"] = {
151388,
377965,
},
["Jump to Powerup (Get Target) - Fork, Long, Widest"] = {
151394,
},
["The Big Cannon: Big Cannon Button Pushed 02"] = {
151402,
},
["扑面"] = {
151417,
151418,
151458,
151474,
151476,
},
["召唤源生浓烟"] = {
151420,
},
["驾驭"] = {
151421,
},
["召唤源生油元素"] = {
151422,
},
["召唤源生黑石"] = {
151423,
},
["Cancel Vehicle"] = {
151426,
},
["Jump Forward (Flying) - Powerup"] = {
151428,
},
["塞林·暗砧"] = {
151430,
},
["Kill Credit - Camp 001"] = {
151433,
},
["The Big Cannon: Cosmetic Cannon Fire"] = {
151453,
},
["Powerup Rotating Effect -JumpForkWander"] = {
151460,
},
["火"] = {
151467,
155860,
},
["摄魂蛛网"] = {
151471,
},
["Tanks: Cosmetic Cannon Fire"] = {
151477,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 002 (JP3)"] = {
151479,
},
["蝙蝠旋转"] = {
151485,
151500,
},
["Conclusion Scene"] = {
151486,
},
["召唤堕落的逝网飞掠蛛"] = {
151488,
},
["维伦的反应"] = {
151494,
151496,
},
["Summon Jagahari (Jp3)"] = {
151504,
},
["Scouting Clues: Quest Accept Dummy to D'kaan"] = {
151508,
},
["召唤暴掠信徒"] = {
151515,
},
["空蛋壳"] = {
151516,
},
["召唤逝网飞掠蛛"] = {
151518,
},
["野火火团"] = {
151523,
152187,
152349,
},
["音波墙"] = {
151525,
},
["Controlled Burn"] = {
151530,
},
["The Big Cannon: Big Cannon Button Pushed 01"] = {
151533,
},
["水晶之令"] = {
151534,
152090,
},
["Altar of Blood (Cosmetic)"] = {
151538,
},
["熔岩恶火水晶"] = {
151539,
},
["Cosmetic Scale"] = {
151540,
},
["跳跃挥砍"] = {
151541,
151542,
},
["Barrier Repulse"] = {
151546,
},
["水晶图腾"] = {
151549,
151554,
151555,
},
["召唤罗克"] = {
151550,
},
["支配奴隶"] = {
151553,
},
["潮汐风暴"] = {
151560,
151562,
},
["Small Fire"] = {
151561,
},
["剧毒倾泻"] = {
151565,
151569,
151573,
1280871,
1289523,
1289543,
1289553,
1291440,
},
["Cast Spell After Delay: Fork"] = {
151567,
},
["Before We Can Leave: War Machine Fire 01"] = {
151568,
},
["Destroy Barrier"] = {
151572,
},
["元素束缚"] = {
151580,
286963,
406159,
},
["压制力场"] = {
224825,
224829,
332452,
347254,
353448,
363740,
366171,
366173,
366179,
373780,
373781,
373783,
373968,
1232539,
1257747,
},
["召唤泰尔莫难民"] = {
151585,
},
["Conversation Trigger to Maladaar"] = {
151586,
151587,
},
["What the Draenei Found: Effects"] = {
151589,
},
["Turn Creature into Monster/Hostile"] = {
151590,
},
["Before We Can Leave: Explosive Timer"] = {
151592,
},
["软弱"] = {
151593,
},
["Conversation Trigger to Stormreaver Captive"] = {
151594,
151631,
151633,
151662,
},
["Conversation Trigger to Player"] = {
151595,
151596,
151632,
151634,
151635,
151663,
151664,
},
["No NPC Damage Below 45-90%"] = {
151597,
},
["Before We Can Leave: Satchel Charge Explosion"] = {
151599,
},
["Before We Can Leave: Iron War Machine Explosion"] = {
151600,
},
["Ping Creator"] = {
151603,
},
["Cosmetic Death"] = {
151607,
351625,
355194,
356795,
},
["Wants to Drive"] = {
151612,
},
["钢铁冲击"] = {
151621,
151628,
151692,
},
["多汁内脏"] = {
151629,
151636,
151689,
151690,
},
["Remove Quest Invis 11"] = {
151642,
},
["Frostfire Ridge Intro Graveyard Aura"] = {
151645,
},
["召唤暴掠强夺者"] = {
151653,
},
["Frostfire Intro - Client-Side Flavor"] = {
151654,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 003 (JP3)"] = {
151655,
},
["火力支援：幽冥苍穹"] = {
151659,
},
["幽冥苍穹"] = {
151661,
},
["双手交叉"] = {
151665,
},
["Kill Credit - Gorgrond - Spineling Spires - Jagahari the Protector Quest - Kill Credit (JP3)"] = {
151671,
},
["3份炸药包"] = {
151674,
},
["熔岩恶火"] = {
151675,
151680,
151701,
},
["2份炸药包"] = {
151677,
},
["1份炸药包"] = {
151678,
},
["护甲削弱"] = {
151685,
},
["Ram"] = {
151686,
},
["Summon Frostwolves"] = {
151688,
},
["Scouting Clues: Quest Accept"] = {
151695,
},
["Follow The Tracks: Quest Accept"] = {
151696,
},
["Shield Beam"] = {
151699,
},
["护盾"] = {
151702,
154055,
158641,
168264,
169075,
217727,
221863,
246246,
250775,
304952,
354801,
365639,
366548,
371128,
397574,
412133,
412134,
412146,
412147,
412148,
412149,
1224055,
1224306,
},
["Summon Igrimar"] = {
151713,
},
["Kill Credit - Gorgrond - Spineling Spires - Muddy Waters Quest - Kill Credit (JP3)"] = {
151717,
},
["战争机器发射"] = {
151721,
},
["Conversation Area Trigger"] = {
151723,
174817,
},
["Summon Frostwolf Lieutenants"] = {
151728,
},
["劫掠之火"] = {
151730,
},
["战争践踏！"] = {
151733,
},
["瓦斯爆炸"] = {
151735,
},
["收集瓦斯"] = {
151738,
},
["召唤法术核心"] = {
151739,
},
["Chain Range"] = {
151740,
},
["Summon Frost Wolf Taxi"] = {
151741,
151743,
154276,
154277,
162072,
},
["扼紧锁链"] = {
151749,
},
["Gears"] = {
151753,
155375,
},
["Telmor: Summon Nitrin Guardian"] = {
151754,
},
["Telmor: Maintain Summon - Nitrin Guardian"] = {
151759,
},
["Smouldering Blackrock"] = {
151760,
151762,
151773,
},
["焦灼之土"] = {
151767,
294563,
294709,
295664,
296375,
},
["食人魔投石"] = {
151768,
},
["Charged Blackrock"] = {
151769,
},
["Summon Charged Blackrock"] = {
151771,
},
["Mortar Rocket TEST"] = {
151772,
},
["Send General Trigger 30"] = {
151776,
},
["Force Cast Threat List"] = {
151777,
151779,
151781,
},
["Send General Trigger 31"] = {
151778,
151780,
},
["净化守卫"] = {
151782,
151784,
151785,
},
["星云锁链"] = {
151786,
151799,
},
["Send General Trigger 99"] = {
151787,
152398,
155117,
},
["阿库麦尔之赐"] = {
151792,
},
["怪兽"] = {
151801,
152273,
},
["Telmor: Summon Blood Golem Guardian"] = {
151802,
},
["Telmor: Maintain Summon - Blood Golem Guardian"] = {
151803,
},
["Launch Task: Kill Stormreavers"] = {
151805,
},
["拖拽锁链"] = {
316057,
316059,
325882,
},
["跳砸"] = {
151809,
151811,
175450,
175451,
},
["冰冻炸弹"] = {
152190,
},
["Medium Leap (Front, Short)"] = {
151812,
},
["刺骨之雨"] = {
151813,
151814,
152884,
424969,
424972,
425001,
},
["跳拽"] = {
151817,
},
["Post Jump-to Slowfall"] = {
151819,
},
["Remove Aura"] = {
151821,
154357,
156202,
},
["烈焰之锤"] = {
151827,
151830,
151832,
151833,
151834,
151846,
151850,
151882,
},
["束缚灵魂"] = {
209236,
1295909,
1295910,
1295911,
},
["Boss Emote: Total Time"] = {
151841,
},
["Adam's Hunter's Mark Aura"] = {
151845,
},
["Danger Detector Claxon"] = {
151855,
},
["拖拽打击"] = {
151856,
},
["Catapults 'n' Clefthoof"] = {
151857,
},
["火焰链接"] = {
151867,
154961,
162308,
},
["渔线"] = {
151865,
166855,
175303,
247830,
437883,
},
["火线 - 我是新手"] = {
151866,
},
["Geomancer Visual"] = {
151868,
},
["Stalker"] = {
151869,
},
["Go go go"] = {
151874,
},
["Extend Trigger"] = {
151876,
},
["Nuke Laughing Skull Credit"] = {
151883,
},
["Clone"] = {
151884,
381916,
},
["Morph Powerup: Generic"] = {
151885,
},
["耀武扬威"] = {
151896,
220580,
448463,
448470,
},
["取消召唤爪牙"] = {
151901,
},
["查看流放者聊天泡泡"] = {
151902,
},
["烈焰之径"] = {
151911,
151981,
151982,
151983,
320416,
},
["Drive Powerup - Autotarget"] = {
151912,
},
["Detonate"] = {
151913,
},
["Detonate Visual"] = {
151919,
},
["骑乘霜狼"] = {
151920,
},
["Durotan Cosmetic Prevention Aura"] = {
151921,
},
["Detonate Aftermath"] = {
151926,
},
["灼热炉渣"] = {
151927,
151956,
152913,
163726,
163744,
},
["Search for Kaz Clean-Up"] = {
151930,
},
["准备食物"] = {
151931,
},
["Focus on Player"] = {
151932,
151938,
191157,
191158,
},
["Limbflayer Escort Control"] = {
151933,
151939,
},
["正拿着肉"] = {
151936,
},
["Go go go Charged Visual 2"] = {
151940,
},
["Go go go Charged Visual"] = {
151941,
},
["Shadowmoon Gronn Warning Sound"] = {
151948,
},
["Shadowmoon Gronn Warning Aura"] = {
151950,
},
["Shadowmoon Gronn Threat"] = {
151951,
},
["Shadowmoon Gronn Threat Aura"] = {
151952,
},
["水晶占卜"] = {
151955,
151958,
},
["Ogre Drag"] = {
151959,
},
["奴隶之怒"] = {
151965,
},
["What the Draenei Found: Summon Outro"] = {
151967,
},
["Arrive at Outcast Camp"] = {
151969,
},
["莫德雷斯之眼"] = {
151970,
},
["Shadowmoon Scene - Looming Army"] = {
151972,
},
["熔渣之刺"] = {
151992,
},
["Charges Remaining: Summon Satchel Charge C"] = {
152002,
},
["黑曜石之刺"] = {
152015,
152037,
152065,
152066,
},
["Mud Effect"] = {
152017,
},
["血槌补给品"] = {
152022,
},
["奥特兰克甜热白兰地"] = {
152028,
},
["霜寒噬咬"] = {
152038,
},
["Forbidden Knowledge: Complete"] = {
152053,
},
["Kura's Vengeance: Complete"] = {
152054,
},
["The Purge of Veil Shadar: Complete"] = {
152055,
},
["Carry Orcs"] = {
152056,
159541,
},
["Powerup Visual - Loot - Wander Cloud"] = {
152059,
},
["Shadow Orbs (Spawn Spell)"] = {
152064,
170643,
},
["What the Draenei Found: Complete"] = {
152068,
},
["Ping Iskar 1"] = {
152070,
},
["震荡索套"] = {
152073,
},
["Ping Iskar 0"] = {
152074,
},
["Powerup Visual - Loot - Jump Back"] = {
152075,
},
["Barum and Melani Escape: Summon Barum"] = {
152076,
},
["Flung Trap Root"] = {
152093,
},
["冷冻凝视"] = {
152094,
152095,
},
["召唤冰巢幼蜥"] = {
152097,
152098,
152099,
152102,
},
["I just threw Wander Clouds"] = {
152100,
},
["酸性唾液"] = {
152101,
},
["Summon Aku'mai Venom"] = {
152103,
152104,
152105,
152106,
},
["统御魔典"] = {
152107,
},
["火焰轰击"] = {
152113,
},
["Sparkle Marker"] = {
152125,
},
["尖叫"] = {
152132,
185702,
},
["Throne Room Secondary Condition Aura"] = {
152134,
},
["Throne Room Backup Ogre Aura"] = {
152135,
},
["Optional Boss Killed Cosmetic"] = {
152137,
},
["Play Cyclone Scene"] = {
152138,
},
["Fire of Aku'mai Visual"] = {
152140,
},
["Fire of Aku'mai Smoke Visual"] = {
152141,
},
["Vision of Aku'mai Cosmetic"] = {
152142,
},
["Lava Caster Visual"] = {
152148,
},
["What the Draenei Found: Summon Darktalon A"] = {
152149,
},
["天降杀机"] = {
152150,
156327,
156527,
163786,
178070,
178153,
178236,
215212,
269512,
269513,
1227426,
1227430,
1250732,
1253310,
1277696,
},
["药膏专家"] = {
152152,
256522,
298545,
},
["浮空之匕"] = {
152153,
},
["Powerup Visual - Drive"] = {
152155,
},
["Summon and Drive Powerup -  Jump Back"] = {
152156,
},
["Wants to Drive - Auto Overharge"] = {
152157,
},
["Shadow Ritual"] = {
152158,
},
["What the Draenei Found: Summon Darktalon B"] = {
152159,
},
["Drive Powerup, me, auto-charge"] = {
152162,
},
["Cosmetic - Orc Male Carrying Iron Horde Crate 01"] = {
152167,
180808,
180809,
},
["浮尸"] = {
152171,
160467,
178094,
},
["强化水晶"] = {
152172,
},
["升龙霸"] = {
152175,
158221,
196742,
451767,
},
["Kiln Kick"] = {
152177,
},
["Kiln Fire"] = {
152178,
},
["Gorgrond Clefthoof: Chain to Left Tusk"] = {
152181,
},
["Gorgrond Clefthoof: Chain to Right Tusk"] = {
152182,
},
["Spawn Dead and On Fire"] = {
152186,
167968,
},
["Gazebosplosion Aura"] = {
152199,
160468,
},
["Karabor Aftermath Aura"] = {
152205,
},
["Kill Credit - Gorgrond - Stray Animal -  Rooter the Ravenous Quest - Kill Credit (JP3)"] = {
152207,
},
["蟒藤"] = {
152224,
152231,
152232,
152233,
152287,
},
["护卫"] = {
152212,
152213,
188738,
213871,
222365,
222820,
222827,
222842,
222964,
1251390,
1251393,
1285978,
},
["鱼人泥浆"] = {
152214,
152215,
152303,
},
["Summon Rooter (Jp3)"] = {
152219,
},
["能量的平衡"] = {
152220,
},
["沉醉"] = {
152222,
338838,
},
["Wrought Iron Havoc: Iron Horde Crate - Open"] = {
152228,
},
["水晶收割"] = {
152230,
152345,
152346,
},
["适者生存"] = {
152244,
190514,
195756,
195845,
195885,
195895,
214027,
234756,
235757,
336136,
336145,
336146,
},
["霰弹爆破"] = {
152247,
152248,
158696,
247923,
247927,
247929,
247932,
247939,
247944,
247949,
251223,
251224,
268222,
268223,
273778,
465089,
},
["钉刺射击"] = {
166906,
260749,
},
["Clean Up Throne Room Auras"] = {
152260,
},
["强化圣印"] = {
152263,
172319,
},
["Climb the Chain Cancel"] = {
152264,
},
["穿刺之击"] = {
152266,
},
["Setup"] = {
152271,
361996,
},
["Trial Step Road Sign (Green)"] = {
152272,
},
["Trial Step Road Sign State"] = {
152274,
},
["Cancel Secondary Phase Aura"] = {
152275,
},
["愤怒掌控"] = {
152278,
},
["冰龙吐息"] = {
175546,
303753,
1234304,
},
["藤蔓突击"] = {
152282,
},
["Summon Darktalon A"] = {
152285,
},
["Summon Darktalon B"] = {
152286,
},
["So Fast!"] = {
152297,
},
["Murloc Squished"] = {
152300,
},
["献祭仪式"] = {
152308,
156708,
162584,
1306962,
1306965,
},
["Area Trigger - Baby Centipede"] = {
152321,
},
["破坏战争机器"] = {
155930,
},
["Get the Ogre: Summon Cosmetic Slavemaster Ok'mok"] = {
152326,
},
["Get the Ogre: Chain to Demon Master"] = {
152330,
},
["Get the Ogre: Captured"] = {
152332,
},
["Get the Ogre: Vehicle Chain Bunny Force Cast"] = {
152337,
},
["Gorgrond - Giant Cauldron - Pick Up Centipede (JP3)"] = {
152340,
},
["Get the Ogre: Wrist Manacles"] = {
152342,
},
["界外领域(6.0暴雪嘉年华部落限制)"] = {
152344,
},
["Medium Fire"] = {
152352,
},
["锯骨"] = {
152354,
},
["破片手榴弹"] = {
152358,
},
["长矛乱舞"] = {
152362,
152363,
331718,
331721,
393432,
463193,
},
["Summon Y'kish (Jp3)"] = {
152367,
},
["湮灭者弹幕"] = {
152368,
152371,
152372,
152409,
},
["湮灭者冲锋"] = {
152373,
},
["Kill Credit - Gorgrond - Giant Cauldronl -  Live Centipede Quest - Kill Credit (JP3)"] = {
152377,
},
["界外领域(6.0暴雪嘉年华联盟限制)"] = {
152381,
},
["湮灭者护甲"] = {
152387,
},
["Shadowy Ghost Visual (Purple)"] = {
152388,
250609,
278810,
284675,
295711,
},
["Sharptusk Lake: Maintain Summon - Illona Guardian"] = {
152399,
},
["Talador Farm: Summon Illona Guardian"] = {
152401,
},
["Summon Swiftshadow Attack (Jp3)"] = {
152403,
},
["Send General Trigger 40"] = {
152408,
},
["Aura, Large Blue"] = {
152410,
},
["Aura, Large Green"] = {
152411,
},
["Aura, Large Red"] = {
152412,
},
["巨兽"] = {
152419,
152420,
},
["Rafting Visual (Ice)"] = {
152422,
},
["Send General Trigger 41"] = {
152424,
},
["进度条"] = {
152433,
180725,
185663,
188629,
},
["填满进度条"] = {
152435,
152465,
},
["召唤钢铁部落"] = {
152436,
152450,
152454,
152459,
154642,
156695,
164467,
164472,
},
["Forcecast Summon Iron Horde Wave 1"] = {
152437,
},
["取消进度条"] = {
152438,
},
["Bastion Rise: Nuke Client-Side Scene"] = {
152444,
},
["Bastion Rise: Client-Side Fire Scene Controller"] = {
152445,
},
["落锤之击"] = {
152446,
152449,
152458,
152472,
},
["视线受阻"] = {
152447,
152448,
152452,
173640,
268283,
},
["Forcecast Summon Iron Horde Wave 2"] = {
152451,
},
["治愈之光"] = {
231542,
276724,
430981,
},
["Forcecast Summon Iron Horde Wave 3"] = {
152455,
},
["Forcecast Summon Iron Horde Boss Wave"] = {
152460,
},
["Crushto Dies Last"] = {
152463,
},
["Send General Trigger 42"] = {
152464,
},
["Tuning Machine"] = {
152466,
},
["Bastion Rise: Fires Scene"] = {
152467,
},
["Summon Visual Bunny"] = {
152473,
},
["Forcecast Summon Visual Bunny"] = {
152474,
},
["炎怒试炼"] = {
152475,
152664,
178626,
178627,
},
["Visual Bunny"] = {
152477,
152482,
},
["清除附近的障碍"] = {
152479,
},
["Big Lightning Visual"] = {
152483,
},
["Lightning Finale"] = {
152485,
},
["Clear Elekk Lake Visual Bunny"] = {
152487,
},
["Forcecast Clear Elekk Lake Visual Bunny"] = {
152488,
},
["吐油"] = {
152490,
},
["炸弹包"] = {
152496,
152497,
},
["Powerup - Area Trigger - Checkpoint - OnSpawn"] = {
152504,
},
["Powerup Visual - Checkpoint"] = {
152506,
},
["Powerup - Generic Effect - no zap"] = {
152509,
},
["戈隆追猎者的战利品"] = {
152510,
152513,
152514,
},
["黑火药"] = {
152520,
216230,
319175,
319178,
},
["Cosmetic - Autoattack Override - 1H Melee Attack"] = {
152522,
},
["Cosmetic - 1H Melee Attack Mainhand"] = {
152523,
},
["Cosmetic - 1H Melee Attack Offhand"] = {
152524,
},
["烧毁的补给品"] = {
152525,
},
["烧毁的营地"] = {
152527,
},
["Withdraw Eligible Ping"] = {
152529,
},
["甩头"] = {
152530,
},
["划火柴"] = {
152537,
152596,
},
["油罐"] = {
152541,
152546,
1216731,
1216738,
1216739,
},
["Check Point Invis, Blue"] = {
152543,
},
["Check Point Invis, Green"] = {
152544,
},
["Check Point Invis, Red"] = {
152545,
},
["Check Point Invis, Purple"] = {
152547,
},
["Check Point Invis, End"] = {
152549,
},
["Summon Skreek on Red (Y'kish Owl)"] = {
152551,
},
["Shadow Ritual 2"] = {
152557,
},
["能量黑洞"] = {
152558,
152588,
},
["Barricade Fire"] = {
152559,
},
["难民的忧虑"] = {
152567,
152595,
},
["Marcio's Test Aura [DNL]"] = {
152570,
},
["搜寻卡拉波防御者"] = {
152572,
},
["Kill Command: Gore"] = {
152575,
},
["Movement Update"] = {
152576,
},
["Magmolatus Dies Last"] = {
152582,
},
["踩踏"] = {
152584,
209487,
},
["剩余时间"] = {
152585,
230872,
230885,
230886,
230887,
231668,
232557,
293510,
452815,
},
["踩踏燃灰幼蛛"] = {
152586,
},
["风驰电掣"] = {
152597,
152720,
296817,
298626,
298651,
299057,
299060,
299164,
299261,
},
["岩浆爆裂"] = {
191572,
390974,
},
["Kill Command: Trample"] = {
152602,
},
["熔火之息"] = {
152613,
152614,
},
["Show Race History"] = {
152616,
},
["Get the Ogre: Chain to Rangari D'kaan"] = {
152638,
},
["Kill Command: Swoop"] = {
152640,
},
["农夫的警告"] = {
152641,
},
["植物袭击者"] = {
152646,
},
["Cosmetic - Kick"] = {
152648,
},
["笼装小动物"] = {
152651,
152653,
},
["Self Destruction: Play Scene"] = {
152652,
},
["Self Destruction: Thaelin's Cower - QZ-S 1 Aura Vision Rq'd"] = {
152655,
},
["枪盾"] = {
152656,
},
["Dorogg Encounter Secondary Condition Aura"] = {
152659,
},
["召唤裂蹄牛"] = {
152667,
},
["獠牙突刺"] = {
152668,
152669,
152670,
},
["Cancel Dorogg Encounter Secondary Condition Aura"] = {
152671,
},
["Self Destruction: Client-Side Fire Scene Controller"] = {
152673,
},
["See Invis 10"] = {
152674,
},
["Start Lap"] = {
152676,
},
["摧毁围栏柱"] = {
152678,
},
["锁住戈隆"] = {
152680,
},
["Shadow Rune 1"] = {
152684,
170037,
},
["Shadow Rune 2"] = {
152691,
170036,
},
["Jump to Safety"] = {
152692,
},
["Shadow Rune 3"] = {
152695,
170038,
},
["Self Destruction: Prototype Fires Scene"] = {
152699,
},
["Purple Dark Banish State"] = {
152704,
},
["Wooden Explosion (Smaller)"] = {
152705,
161458,
269565,
},
["遭受攻击"] = {
152714,
268428,
},
["破坏戈隆装置"] = {
152715,
},
["Summon Red Saberon Servent Snip Scene (Jp3)"] = {
152719,
},
["Summon Saberon Holding Red 000 (Jp3)"] = {
152721,
},
["Summon Saberon Holding Red 001 (Jp3)"] = {
152722,
},
["Summon Saberon Holding Red 002 (Jp3)"] = {
152723,
},
["撕裂打击"] = {
152724,
268007,
330457,
1253074,
1253161,
1253166,
1256931,
1288485,
1288486,
},
["跳向增能"] = {
152725,
},
["召唤钢铁加油器"] = {
152729,
},
["Forcecast Summon Iron Oiler"] = {
152730,
},
["Ride Vehicle (Pacify)"] = {
152731,
},
["磁力虚空"] = {
152732,
152737,
152743,
152752,
},
["Kill Cultists Transform"] = {
152733,
152738,
},
["Sacrifice: Completion Spell"] = {
152739,
},
["Free Yrel: Unarmored 01"] = {
152740,
},
["钢铁冲锋"] = {
152747,
152754,
152766,
152798,
152912,
153011,
254162,
254163,
254164,
},
["生命羁绊"] = {
152751,
},
["Powerup Visual - Pitstop - Powermonger Basic"] = {
152756,
},
["武装劳工"] = {
152758,
},
["死亡挣扎"] = {
152759,
180224,
180820,
182381,
207655,
207656,
229026,
229029,
229030,
249148,
},
["Powerup - Area Trigger - Pitstop - OnSpawn"] = {
152760,
},
["[UNUSED]Fog of War Machines: Quest Complete/Abandon"] = {
152761,
},
["Powerup Visual - Pitstop - Rocketeer Basic"] = {
152763,
},
["Powerup Visual - Pitstop - Wanderluster Standard"] = {
152764,
},
["萨哈斯幽灵形态"] = {
152767,
},
["附身"] = {
152773,
152776,
152785,
152787,
152812,
152836,
152937,
254001,
257881,
259634,
259635,
259712,
259716,
273813,
280406,
281391,
338015,
345455,
1284129,
},
["喂食时间"] = {
152774,
179382,
181936,
181938,
181939,
181940,
181941,
181942,
185199,
185200,
212364,
212373,
212375,
213143,
214275,
214305,
214311,
327085,
327086,
327089,
360905,
360908,
372803,
1228451,
1228468,
1228470,
1228471,
},
["Ogre Ogre Burning Bright"] = {
152775,
},
["戈隆榴弹"] = {
152777,
152778,
},
["你好"] = {
152779,
152780,
152892,
307890,
},
["守护者之赐"] = {
152782,
},
["召唤塔布羊"] = {
152783,
},
["Scale Gronn"] = {
152784,
},
["召唤戈隆骑兵"] = {
152788,
},
["劫走戈隆"] = {
152793,
},
["Overwhelming"] = {
152794,
},
["Send Event"] = {
152795,
152802,
152810,
152924,
152926,
152928,
153619,
153633,
153682,
153729,
154141,
154156,
154364,
154366,
154388,
154404,
154704,
154707,
154710,
154770,
155537,
155541,
155547,
155804,
155887,
156024,
156616,
156794,
156808,
156809,
156812,
156813,
156873,
156929,
157046,
157499,
157500,
157565,
158129,
158551,
158552,
158561,
158572,
158582,
158583,
158650,
158651,
158793,
158865,
158868,
159476,
159498,
159764,
159767,
159976,
160023,
160831,
161046,
161047,
161051,
161054,
161055,
161058,
161463,
161490,
161491,
161492,
161743,
161754,
162556,
162564,
162635,
162790,
163380,
163548,
163549,
164382,
164386,
164475,
164633,
164658,
164661,
164679,
164680,
164970,
164992,
165157,
165172,
165270,
165852,
165856,
165992,
166410,
166411,
166412,
166776,
166777,
167658,
167662,
167743,
168053,
168055,
168152,
168220,
168221,
168268,
168497,
168818,
168917,
169296,
169314,
169323,
169347,
169618,
169619,
169915,
169947,
170948,
173198,
173970,
174012,
175081,
179305,
209975,
210200,
215574,
215577,
215579,
221386,
223328,
223452,
224020,
224021,
224058,
224160,
224262,
224361,
228349,
228580,
229715,
229719,
232764,
232824,
232914,
233148,
233425,
234407,
234590,
234593,
234595,
243678,
244082,
244083,
244119,
244563,
246788,
247265,
247295,
247297,
247299,
247903,
247907,
247979,
248109,
248388,
248391,
248393,
248613,
248708,
248710,
248717,
250371,
250860,
251001,
251168,
251169,
251991,
251996,
251997,
252657,
254004,
254096,
254371,
254938,
255347,
255348,
255353,
255355,
255356,
255357,
255358,
255359,
256412,
256426,
256431,
256448,
257009,
257796,
258392,
259924,
260236,
260238,
260239,
260298,
260299,
260346,
260424,
260499,
260500,
260501,
260502,
260743,
260744,
260745,
260746,
260747,
260748,
261650,
262352,
262353,
262354,
262355,
262356,
262452,
262453,
263354,
263726,
263968,
264414,
264852,
264853,
264854,
264856,
264978,
264979,
264980,
264981,
269196,
269385,
270300,
270301,
272141,
272328,
272335,
274620,
274652,
274653,
274654,
274655,
274656,
274657,
274658,
274659,
274660,
274661,
274662,
274663,
276670,
277727,
280804,
281552,
281618,
281619,
281623,
281624,
281671,
281717,
282693,
282696,
283639,
283788,
283841,
284982,
286307,
286677,
287529,
297926,
301732,
301733,
302541,
305568,
306450,
314781,
317028,
317036,
319270,
319561,
320292,
326117,
326119,
326687,
326688,
328598,
331739,
332286,
335405,
340610,
341376,
344062,
381345,
},
["Trigger"] = {
152796,
152803,
152811,
152925,
152927,
152929,
154138,
154602,
154603,
154604,
187509,
262078,
263870,
281335,
},
["Forcecast"] = {
152797,
152804,
152826,
153406,
154338,
154342,
154387,
155805,
156811,
156815,
156874,
},
["Free Yrel: Unarmed"] = {
152805,
},
["不稳定的熔岩"] = {
164771,
164773,
251772,
251916,
252649,
},
["奴隶主奥克默克"] = {
152807,
153168,
155875,
},
["Rescue Talbuk: Interaction Spell"] = {
152820,
},
["Invisible Man Transform"] = {
152821,
187027,
284366,
290274,
291066,
},
["召唤腐化治疗图腾"] = {
152830,
},
["腐化治疗图腾治疗"] = {
152834,
},
["CC Check"] = {
152844,
},
["Free Yrel: Setting It Up - Summon Cosmetic Slavemaster Ok'mok"] = {
152846,
},
["Break CC"] = {
152851,
},
["Spineling Crevice: Chain to Rangari D'kaan"] = {
152857,
},
["Talador Scene - Beach Explosions"] = {
152861,
},
["Danger Detector"] = {
152874,
},
["危险区域"] = {
152875,
275039,
},
["Jump Forward to Humanoid2 (Get Target)"] = {
152877,
},
["塔布羊围捕"] = {
152879,
},
["Auto-Detecting Parachute (Grounded)"] = {
152882,
},
["Auto-Detecting Parachute (Check)"] = {
152886,
},
["自裹型滑翔机"] = {
152887,
},
["Auto-Detecting Parachute (Parent)"] = {
152889,
},
["刃牙虎人潜行"] = {
152891,
},
["光合治愈"] = {
152893,
},
["Throw Y'kish Potion (JP3)"] = {
152895,
},
["Free Yrel: Force Reaction Controller"] = {
152898,
},
["奴隶伪装"] = {
152899,
},
["Self-wrapping Glider Initial"] = {
152901,
},
["召唤报废的钢铁切割者"] = {
152903,
152904,
161488,
161489,
},
["制造空气法器"] = {
152906,
},
["Post Turn Update"] = {
152907,
},
["Auto-Detecting Parachute - Can Use"] = {
152909,
},
["群体驱散所有"] = {
152910,
},
["Auto-Detecting Parachute - Can Use Cooldown"] = {
152915,
},
["召唤贝尔多斯"] = {
152920,
153403,
153404,
153446,
},
["Free Yrel: Unarmored 02"] = {
152922,
},
["Free Yrel: Unarmored 03"] = {
152923,
},
["Summon Greatscar Opening Snip Scene"] = {
152931,
},
["Reinvoke Powerup"] = {
152942,
},
["套住增能"] = {
152943,
315643,
},
["圣化打击"] = {
163583,
169705,
},
["巨疤渡鸦打击"] = {
152956,
},
["You Can Summon Gazlowe's Solution"] = {
152959,
},
["坠落残片"] = {
152963,
152965,
152966,
152967,
162579,
162580,
162583,
162585,
162590,
},
["Explosive Gaseous Nova"] = {
152968,
},
["Explosion Wind Impact"] = {
152969,
},
["狂乱之刺"] = {
152971,
},
["You Can't Summon Gazlowe's Solution"] = {
152980,
152981,
},
["破坏者"] = {
152983,
153709,
156287,
177466,
227876,
228920,
334769,
334934,
},
["自动火炮准备就绪"] = {
152984,
},
["转储"] = {
152985,
},
["Explosion Wind Impact + Vertical Plume"] = {
152986,
154943,
},
["安魂仪式"] = {
152992,
175550,
210226,
210321,
210322,
245610,
1259482,
1259483,
1264234,
},
["Holy Fill Precast"] = {
152993,
},
["Summon Defender (Male)"] = {
152994,
152996,
},
["Summon Defender (Female)"] = {
152995,
152997,
},
["丢出棍子"] = {
153003,
},
["Spellbar Cast Visual"] = {
153004,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit (JP3)"] = {
153017,
},
["落尘"] = {
153019,
288603,
456177,
},
["德莱尼灵魂"] = {
153020,
153021,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 02 (JP3)"] = {
153022,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 03 (JP3)"] = {
153023,
},
["储备增能"] = {
153025,
},
["奥金顿防御构装体"] = {
153030,
156885,
156887,
156890,
156893,
},
["Thurible State"] = {
153031,
},
["Falling Dust w/ Rocks"] = {
153036,
},
["锁定：最大火力"] = {
153050,
153078,
153081,
153083,
},
["UNUSED RJH"] = {
153054,
153056,
},
["击碎墙壁"] = {
153059,
},
["你还未准备好"] = {
153060,
153063,
},
["击碎岩石"] = {
153062,
},
["Powerup Visual - Jump, Grabbed"] = {
153065,
},
["虚空灭绝"] = {
153068,
},
["Powerup Visual - Dash, Grabbed"] = {
153069,
},
["Powerup Visual - Heal, Grabbed"] = {
153071,
},
["Summon Functional Iron Shredder"] = {
153073,
153074,
},
["Powerup Visual - Shield, Grabbed"] = {
153075,
},
["Enter Thurible"] = {
153076,
},
["沙沙响的草丛"] = {
153077,
153102,
153103,
},
["Powerup Visual - Fork, Grabbed"] = {
153080,
},
["Powerup Visual - Super Jump, Grabbed"] = {
153082,
},
["Powerup Visual - Rocket, Grabbed"] = {
153085,
},
["Powerup Visual - Blink, Grabbed"] = {
153086,
},
["Powerup Visual - Random, Grabbed"] = {
153087,
},
["Through the Looking Glass"] = {
153088,
},
["Powerup Visual - Drive, Grabbed"] = {
153090,
},
["Trigger Elekk Attacks"] = {
153091,
},
["黑暗之星的低语"] = {
153094,
},
["Fog of War Machines: Summon Smoke"] = {
153095,
},
["Powerup Visual - Back Jump, Grabbed"] = {
153096,
},
["Powerup Visual - Shrink, Grabbed"] = {
153097,
},
["Powerup Visual - Wander Cloud, Grabbed"] = {
153098,
},
["Powerup Visual - Loot, Grabbed"] = {
153099,
},
["Powerup Visual - Loot - Wander Cloud, Grabbed"] = {
153100,
},
["Powerup Visual - Loot - Jump Back, Grabbed"] = {
153101,
},
["飞轮外形"] = {
153105,
},
["回旋利刃"] = {
153114,
153123,
153125,
153130,
153131,
153132,
153535,
153536,
153537,
153538,
153544,
153582,
153583,
153584,
153585,
153586,
153587,
153588,
153589,
158190,
175627,
175629,
175638,
175643,
175644,
227463,
227469,
227472,
227473,
319689,
324041,
324049,
333861,
},
["Morph Last"] = {
153122,
},
["Gronn Theft Autocannon - Clean-uP"] = {
153126,
},
["四风呼啸"] = {
156634,
156636,
166623,
166664,
},
["Barum and Melani Escape: Begin"] = {
153140,
},
["Cosmetic - Orc Male Carrying Frostwind Rock A01"] = {
153144,
},
["Barum and Melani Escape: Summon Melani"] = {
153145,
},
["油膜"] = {
153146,
},
["Summon Clickable Quest Box"] = {
153149,
153150,
153151,
248548,
248549,
},
["Train Depot/Pipeworks Choice"] = {
153152,
153156,
},
["后撤！"] = {
153157,
},
["Free Yrel: Proving Your Worth - Quest Accept"] = {
153158,
},
["What the Draenei Found: Accept"] = {
153159,
},
["撕裂利爪"] = {
153161,
153163,
155065,
1257780,
1257781,
1257782,
1265819,
1270822,
},
["羁绊水晶"] = {
153162,
},
["Cosmetic - Chains (Base -> Left Hand) - Breaks On Combat"] = {
153166,
},
["Cosmetic - Chains (Base -> Right Hand) - Breaks On Combat"] = {
153167,
},
["Free Yrel: Tracking Her Down - Summon Cosmetic Slavemaster Ok'mok"] = {
153169,
},
["Kill Credit - Gorgrond - Giant Cauldron - Y'kish the Wingless Quest - Kill Credit (JP3)"] = {
153172,
},
["Summon Swiftshadow Taxi (Jp3)"] = {
153174,
},
["燃烧碎片"] = {
153175,
153176,
153180,
153181,
153208,
153211,
170804,
},
["撕裂羽翼"] = {
153177,
153178,
171432,
},
["Launch Wander Cloud Variable Dest"] = {
153179,
},
["Cosmetic - Dwarf Male Carrying Frostwind Rock A01"] = {
153182,
},
["Summon Ancestors"] = {
153183,
153184,
},
["Cosmetic - Dwarf Female Carrying Frostwind Rock A01"] = {
153185,
},
["Cosmetic - Worgen Male Carrying Frostwind Rock A01"] = {
153186,
},
["Cosmetic - Worgen Female Carrying Frostwind Rock A01"] = {
153187,
},
["Cosmetic - Orc Female Carrying Frostwind Rock A01"] = {
153188,
},
["召唤鸦人贱民"] = {
153190,
170798,
},
["Aura"] = {
164341,
164488,
172749,
},
["Unshackled: Slave Carrying Rock Master"] = {
153193,
},
["Unshackled: Cancel Slave Carrying Rock"] = {
153194,
},
["监督者"] = {
153195,
154368,
},
["矿点"] = {
153196,
153198,
155079,
},
["监督"] = {
153197,
171420,
},
["天降之匕"] = {
153200,
153216,
153225,
153236,
153240,
153335,
153369,
153370,
},
["垂直线"] = {
153205,
},
["水平线"] = {
153206,
},
["Demolisher Missile"] = {
153215,
153230,
153242,
153246,
153768,
},
["Abandon Your Vehicle"] = {
153217,
},
["Summon Stealth Dust"] = {
153218,
},
["深度撕咬"] = {
153226,
},
["邪能鞭笞"] = {
153234,
419241,
},
["Defiiled Burial Site"] = {
153238,
},
["Free Yrel: Tracking Her Down - PC Area Trigger"] = {
153241,
},
["Centipede Invisible Transfrom (JP3)"] = {
153250,
},
["Search and Rescue: Interaction Spell"] = {
153252,
},
["Free Yrel: Tracking Her Down - Quest Accept 01"] = {
153254,
},
["Free Yrel: Tracking Her Down - Quest Accept 02"] = {
153255,
},
["贝尔多斯的勇武"] = {
153258,
},
["磨砂水晶"] = {
153260,
},
["谬拉的祝福"] = {
153261,
},
["抛光水晶"] = {
153262,
},
["Send General Trigger"] = {
153263,
153264,
153287,
153288,
154983,
157295,
175016,
175073,
175079,
175080,
175211,
175213,
175214,
175249,
},
["谐振水晶"] = {
153265,
},
["爆破中心"] = {
153267,
153273,
},
["惊扰亡魂"] = {
153275,
},
["粘糊糊的"] = {
1251020,
},
["摧毁物体"] = {
153274,
175001,
383138,
},
["Exhume the Crypts"] = {
153276,
},
["Slain Boss Cosmetic (Dead)"] = {
153277,
},
["Path of Light"] = {
153278,
},
["开采黑铁岩石"] = {
153279,
},
["Free Yrel: Tracking Her Down - Crate Delivered to Killstripe Completed 01"] = {
153283,
},
["艾萝娜的狡诈"] = {
153284,
},
["开启蒸汽动力"] = {
153290,
},
["虚空补给"] = {
153295,
},
["Free Yrel: Tracking Her Down - Speak with Hagrin Completed 01"] = {
153298,
},
["Free Yrel: Tracking Her Down - Speak with Hagrin Completed 02"] = {
153299,
},
["Free Yrel: Tracking Her Down - Crate Delivered to Killstripe Completed 02"] = {
153300,
},
["Free Yrel: Tracking Her Down - Imperion ogre slain Completed 01"] = {
153301,
},
["Free Yrel: Tracking Her Down - Imperion ogre slain Completed 02"] = {
153302,
},
["Chain From Post"] = {
153303,
},
["Summon My Chain"] = {
153304,
},
["Free Yrel: Tracking Her Down - Speak with Shard Completed 01"] = {
153305,
},
["Free Yrel: Tracking Her Down - Speak with Shard Completed 02"] = {
153306,
},
["Free Yrel: Tracking Her Down - Blackiron Rock mined Completed 01"] = {
153307,
},
["Free Yrel: Tracking Her Down - Blackiron Rock mined Completed 02"] = {
153308,
},
["晕眩之击"] = {
153310,
},
["风墙"] = {
153311,
153314,
153315,
153593,
153594,
191032,
261468,
261470,
261471,
261472,
261473,
261934,
261936,
288701,
288702,
288703,
288704,
288705,
},
["Chain Post"] = {
153313,
},
["献祭之池"] = {
153353,
153382,
153384,
},
["掉落金币"] = {
153319,
178986,
231012,
274572,
},
["散落金币"] = {
153322,
},
["Aggro Trigger"] = {
153325,
167892,
},
["猛敲"] = {
153331,
},
["受虚空保护"] = {
153332,
},
["死亡轮转"] = {
153336,
153340,
},
["Goo Flow State Purple"] = {
153338,
},
["钢铁战锤"] = {
153341,
},
["铁制步枪"] = {
153342,
},
["Free Yrel: PC Chain to Ok'mok"] = {
153345,
},
["取消降落伞"] = {
153347,
339157,
},
["谐振能量"] = {
153348,
153349,
},
["Free Yrel: Tracking Her Down - Quest Abandon"] = {
153350,
},
["召唤扫帚"] = {
153355,
342988,
},
["Ping Broom"] = {
153359,
},
["Free Yrel: Tracking Her Down - Mining Blackiron Rock - Cover"] = {
153361,
},
["Launch Wander Cloud - Find Target"] = {
153367,
},
["Launch Wander Cloud Fixed Dest"] = {
153374,
},
["Tailthrasher Basin: Summon Cosmetic Rangari D'kaan"] = {
153375,
},
["伊瑞尔"] = {
153377,
154197,
},
["召唤攻击蜈蚣"] = {
153378,
},
["召唤伊瑞尔"] = {
153381,
154196,
155895,
155956,
158594,
158617,
158761,
160216,
161108,
162562,
168823,
169241,
169477,
172897,
},
["诡异的腥红能量"] = {
153383,
153388,
},
["竞速材料"] = {
153385,
153387,
},
["Summon Ostrich Attack (Jp3)"] = {
153390,
},
["火幕"] = {
153396,
153400,
213449,
213450,
},
["身体碾压"] = {
154175,
},
["跳向绊网"] = {
153397,
},
["Debug - Garrison - Create Townie, Female"] = {
153402,
},
["Free Yrel: Tracking Her Down - Cancel PC Chain to Ok'mok"] = {
153408,
},
["炸弹计时器"] = {
153409,
1299973,
},
["暗影结界"] = {
153415,
177763,
301676,
},
["清除蒸汽动力"] = {
153417,
},
["Free Yrel: Escape! - Summon Cosmetic Yrel"] = {
153424,
},
["Live Centipede Item Push"] = {
153427,
},
["Can See Sparkles"] = {
153428,
},
["Guardian Eggs Sparkles"] = {
153429,
},
["Free Yrel: Escape! - Quest Accept 01"] = {
153435,
},
["Free Yrel: Escape! - Quest Accept 02"] = {
153436,
},
["Free Yrel: Escape! - Yrel's Armor"] = {
153438,
},
["Greatscar Sleep Visual"] = {
153447,
},
["Cosmetic Channel 01"] = {
153448,
},
["Free Yrel: Escape! - Yrel Returned - Event to Maraad 01"] = {
153449,
},
["Free Yrel: Escape! - Yrel Returned - Event to Maraad 02"] = {
153450,
},
["Cosmetic Channel 02"] = {
153451,
},
["Summon Swiftshadow Attack Bird(Jp3)"] = {
153455,
},
["Free Yrel: Escape! - Quest Abandon"] = {
153462,
},
["Launch Gorgrond Finale Scenario (H)"] = {
153468,
},
["Debug - Garrison - Remove Townie"] = {
153469,
},
["Debug - Garrison - Remove Townie, 5"] = {
153471,
},
["Debug - Garrison - Spellbar - NPCs"] = {
153472,
},
["Debug - Garrison - Create Townie, Spread, Female"] = {
153473,
},
["Debug - Garrison - Create Townie, Multi"] = {
153474,
},
["Cosmetic Shadow Channel (Left Hand)"] = {
153476,
},
["Cosmetic Shadow Channel (Right Hand)"] = {
153479,
},
["Cosmetic Soul Missiles 01"] = {
153482,
},
["完成地下城"] = {
153483,
},
["Cosmetic Soul Missiles 02"] = {
153484,
},
["恶臭喷吐"] = {
1308862,
},
["重拾灵魂"] = {
153486,
153487,
154921,
154925,
},
["岩浆喷射背包"] = {
153490,
},
["奴隶主的万能钥匙"] = {
153491,
},
["我要复仇"] = {
153492,
},
["Mirror Image"] = {
153493,
177699,
185339,
},
["恶意碾压"] = {
153499,
},
["邪能池"] = {
153500,
},
["Remove Reagents"] = {
153502,
},
["召唤嘲讽机器人"] = {
153503,
153801,
},
["Summon Distraction Dummy, powermonger,  N"] = {
153504,
},
["Summon Distraction Dummy, powermonger, NE"] = {
153505,
},
["Summon Distraction Dummy, powermonger, NW"] = {
153506,
},
["Powerup Visual - Blank"] = {
153520,
},
["制造炎阳法器"] = {
153521,
},
["制造旋风法器"] = {
153522,
},
["Free Yrel: Escape! - Maraad's Ready State - QZ-S 1 Aura Vision Rq'd"] = {
153532,
},
["Free Yrel: Escape! - Cancel See Maraad's Ready State"] = {
153533,
},
["Free Yrel - Slaves in Line Chains"] = {
153534,
},
["部族之石"] = {
153539,
153540,
153541,
153542,
153543,
},
["Powerup Visual - Pitstop - Tallstrider Basic"] = {
153552,
},
["Tallstrider, Basic Aura"] = {
153566,
},
["Free Yrel: Escape! - D'kaan Summon Controller"] = {
153567,
},
["Free Yrel: Escape! - Summon Cosmetic D'kaan"] = {
153569,
},
["Spellbar - Wanderluster, Tallstrider"] = {
153570,
},
["Free Yrel: Escape! - D'kaan's Kill Shot 01"] = {
153571,
},
["Free Yrel: Escape! - D'kaan's Kill Shot 02"] = {
153572,
},
["Powerup Visual - Pitstop - Wanderluster, Tallstrider Basic"] = {
153573,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Basic"] = {
153575,
},
["Powerup Visual - Pitstop - Powermonger, Tallstrider Basic"] = {
153576,
},
["召唤雪狂"] = {
153577,
},
["箭矢"] = {
153579,
153580,
286081,
286082,
286089,
},
["Naaru's Might"] = {
153591,
},
["闪光步伐"] = {
153592,
},
["彗星风暴"] = {
216337,
287330,
320774,
321951,
326670,
329877,
329879,
},
["雷霆猛击"] = {
153599,
},
["被达坎看到了"] = {
153601,
},
["召唤钢铁骑兵"] = {
153603,
},
["Wind Ramp A"] = {
153622,
},
["钢箭"] = {
153642,
166996,
169414,
},
["治疗冬蜂剧毒"] = {
153669,
154882,
154884,
154887,
},
["巨石风暴"] = {
153670,
153671,
153672,
153708,
153720,
},
["撼地之击"] = {
153673,
265709,
},
["火箭奇兵"] = {
153675,
179252,
},
["Spellbar - Powermonger, Tallstrider"] = {
153676,
},
["安静自杀（奥术）"] = {
153678,
},
["地面碾压"] = {
153679,
153732,
153735,
167246,
167514,
},
["Send Trigger"] = {
153683,
},
["Soul Missile Visual"] = {
153684,
},
["死疽沥青"] = {
153690,
},
["Thunderfall Gronn Chains (Left Hand)"] = {
153695,
},
["Thunderfall Gronn Chains (Right Hand)"] = {
153696,
},
["行云流水"] = {
153699,
260367,
342076,
},
["落雷谷戈隆挣扎"] = {
153700,
},
["被叉住"] = {
153701,
259821,
259823,
295171,
},
["召唤霜狼"] = {
153703,
153830,
},
["Boulder Cosmetic"] = {
153704,
},
["Shadowmoon - MRN Test"] = {
153711,
},
["落雷谷戈隆自由了"] = {
153712,
},
["真爱之光"] = {
153715,
},
["静谧"] = {
153716,
},
["竞速陆行鸟"] = {
153722,
179283,
179750,
},
["邪能火花"] = {
153725,
195745,
},
["邪能火花周期生成"] = {
153727,
},
["Gronn Theft Autocannon: Maintain Draka Summons"] = {
153728,
},
["痛苦绞杀"] = {
153730,
},
["Cosmetic Throw"] = {
153734,
},
["长矛突袭"] = {
153737,
},
["农民哭泣"] = {
153738,
154520,
},
["撤离的难民"] = {
153740,
153744,
154525,
},
["脉冲电源"] = {
153741,
153751,
},
["Create Area Trigger"] = {
153745,
180949,
180951,
244385,
266929,
292439,
302808,
446897,
},
["震荡鞭笞"] = {
153748,
},
["Racer, Basic"] = {
153756,
},
["攻击警告"] = {
153758,
},
["船坞"] = {
153760,
},
["阿古斯之爪"] = {
153762,
153764,
},
["召唤卡尔曼"] = {
153763,
},
["强力噬咬"] = {
153769,
153770,
167945,
},
["黑石坩埚"] = {
153771,
},
["冲锋打击"] = {
153774,
188269,
},
["魔化干扰"] = {
153775,
153777,
164127,
164128,
},
["莫克里克炸弹"] = {
153776,
},
["集结旗帜"] = {
153792,
153799,
153803,
174419,
174420,
174421,
303502,
303503,
303506,
},
["召唤太阳耀斑"] = {
153810,
},
["黏性手雷"] = {
153833,
153886,
153889,
153891,
},
["制造阿尔萨斯之泪"] = {
153840,
},
["Debug - Garrison - Create Townie, Male"] = {
153893,
},
["Debug - Garrison - Create Townie, Spread, Male"] = {
153894,
},
["撕裂挥砍"] = {
153897,
167815,
272273,
341827,
341833,
412505,
},
["召唤苏珊娜"] = {
153900,
153951,
},
["研磨苏生兰"] = {
153901,
},
["苏生兰"] = {
153902,
},
["Debug - Garrison - Spellbar - Objects - Loiter"] = {
153910,
},
["Ping Frostwolves"] = {
153912,
153919,
},
["Debug - Garrison - Create Object, Seat"] = {
153916,
},
["Debug - Garrison - Create Object, Campfire"] = {
153917,
},
["Teleport to 7"] = {
153922,
},
["兴奋"] = {
153923,
157259,
},
["发放德莱尼武器"] = {
153925,
},
["Debug - Garrison - Create Object, Signpost"] = {
153927,
},
["添加淡水兽之心"] = {
153928,
},
["添加心脏"] = {
153930,
},
["添加孢子蝠毒液"] = {
153932,
},
["添加毒液"] = {
153933,
},
["添加毒藤复叶"] = {
153934,
},
["添加复叶"] = {
153935,
},
["刃片风暴"] = {
153936,
153941,
153942,
166999,
167000,
167001,
169415,
169416,
169417,
},
["Adam's Hunter's Mark Invisible"] = {
153938,
},
["Growing Aura"] = {
153939,
153940,
},
["Cosmetic - Blue Fog"] = {
153943,
},
["困顿的灵魂"] = {
191896,
194119,
},
["Play Rulkan Event"] = {
153947,
},
["Shadow Skeleton Aura"] = {
153948,
182400,
},
["Shadow Skeleton Death Aura"] = {
153949,
},
["Free Our Brothers and Sisters: Cosmetic Slap"] = {
153952,
},
["扔下"] = {
153954,
153955,
156789,
165845,
1253998,
},
["发放武器装备"] = {
153956,
},
["选择复叶"] = {
153957,
},
["选择毒液"] = {
153959,
},
["选择草药"] = {
153960,
},
["Save Wolf Home: Cosmetic Combat Attack Slam"] = {
153966,
},
["选择心脏"] = {
153969,
},
["添加荧月草"] = {
153970,
},
["Teleport to 5"] = {
153972,
},
["添加草药"] = {
153973,
},
["Debug - Garrison - Create Townie, Blacksmith"] = {
153976,
},
["万魂法杖"] = {
153978,
154038,
155848,
},
["Debug - Garrison - Create Object, Blacksmith, Anvil"] = {
153979,
},
["机械陆行鸟"] = {
197021,
},
["分裂的残魂"] = {
153992,
154000,
},
["Debug - Garrison - Create Object, Outhouse"] = {
153995,
},
["General Trigger"] = {
153997,
154004,
154005,
154006,
154360,
154601,
154618,
161701,
161708,
161745,
161812,
161853,
161858,
161913,
161949,
162063,
162107,
162464,
162468,
162469,
162492,
162511,
162655,
162721,
162722,
162723,
162724,
162773,
163013,
163014,
163015,
163459,
163461,
164272,
164701,
165252,
175044,
175045,
175046,
175048,
175049,
175050,
175083,
175084,
175201,
175203,
175204,
175205,
175206,
175239,
175242,
175243,
175244,
175251,
175252,
175253,
175254,
175255,
175257,
180738,
180948,
190891,
195316,
197904,
204950,
206527,
208624,
208872,
208948,
208949,
208950,
216522,
224248,
224334,
224345,
224351,
226545,
232588,
262221,
263335,
324873,
345012,
345016,
345017,
345018,
345101,
415411,
},
["碎骨碾压"] = {
153998,
167107,
259532,
394869,
394886,
},
["Debug - Garrison - Activate Object - Custom 1"] = {
154003,
},
["Give Item - Iron Horde Weapons"] = {
154007,
},
["被淹没"] = {
154010,
262262,
},
["黑石狂犬病"] = {
154017,
},
["无路可逃"] = {
154021,
154022,
154024,
167492,
167497,
167498,
167499,
311326,
311327,
315930,
315931,
316437,
318458,
451204,
470337,
1293941,
},
["血腥屠宰"] = {
154023,
},
["痛苦挣扎"] = {
154026,
},
["防御者"] = {
154027,
154051,
402500,
402678,
},
["仲裁者"] = {
154028,
154050,
},
["眩光"] = {
154029,
154031,
154032,
154034,
156091,
156097,
156099,
165782,
},
["Kill Credit - Shadowmoon Valley 6.0 - Iron Horde -  Quest: Enslaved Draenei - Kill Credit (JP3)"] = {
154030,
},
["反抗精神"] = {
154033,
},
["Dive Bomb Explosion"] = {
154035,
},
["Smart Heal Change"] = {
154036,
},
["Teleport to 12"] = {
154037,
},
["狂乱重击"] = {
154039,
154041,
},
["呼叫塞林·暗砧"] = {
154040,
},
["Teleport to 3"] = {
154046,
},
["Teleport to 9"] = {
154048,
},
["呼叫援助"] = {
154049,
156791,
},
["魔导师"] = {
154053,
154056,
},
["Shadow Skeleton Giant Aura"] = {
154054,
},
["Teleport Logic"] = {
154057,
},
["Debug - Garrison - Create Object, Blacksmith, Forge"] = {
154061,
},
["Debug - Garrison - Create Object, Blacksmith, Trough"] = {
154062,
},
["学者"] = {
154065,
154082,
},
["射线"] = {
154072,
154074,
182908,
183062,
193372,
193373,
194180,
194262,
194272,
194523,
196366,
200077,
201042,
201043,
213218,
218431,
218433,
267807,
306314,
306904,
306905,
306907,
306908,
306909,
306912,
306913,
306914,
328370,
328412,
328720,
331216,
331503,
336218,
336482,
336547,
336554,
376763,
401173,
406466,
462399,
1252127,
},
["Shadow Skeleton Giant Death Aura"] = {
154076,
},
["Hologram-ify"] = {
154084,
154806,
155059,
167131,
179375,
},
["Cosmetic - Heavy Snow Chains v2 (Left Hand --> Special 1)"] = {
154085,
},
["Cosmetic - Heavy Snow Chains v2 (Left Hand --> Special 2)"] = {
154086,
},
["Save Wolf Home: Draenor Chimaera Chains Left Hand to Right Head"] = {
154087,
},
["The Eldest - Reset"] = {
154089,
},
["火枪轰击"] = {
154090,
285204,
},
["Save Wolf Home: Go To Wor'gol Step Complete 01"] = {
154092,
},
["Save Wolf Home: Go To Wor'gol Step Complete 02"] = {
154093,
},
["Save Wolf Home: Zhakta Slain Step Complete 01"] = {
154095,
},
["Save Wolf Home: Zhakta Slain Step Complete 02"] = {
154096,
},
["Summon Trap"] = {
154097,
},
["Save Wolf Home: Trokar Slain Step Complete 01"] = {
154098,
},
["Save Wolf Home: Trokar Slain Step Complete 02"] = {
154099,
},
["黑石坩埚及其使用指南"] = {
154100,
},
["Save Wolf Home: Korhol Slain Step Complete 01"] = {
154101,
},
["Save Wolf Home: Korhol Slain Step Complete 02"] = {
154102,
},
["Save Wolf Home: Thunderlord Raider's Slain Step Complete 01"] = {
154103,
},
["Save Wolf Home: Thunderlord Raider's Slain Step Complete 02"] = {
154104,
},
["Forcecast Summon Blackrock Elemental"] = {
154105,
},
["召唤黑石元素"] = {
154106,
},
["The Farseer: Warleader Gargrak Slain Step Complete 01"] = {
154107,
},
["The Farseer: Warleader Gargrak Slain Step Complete 02"] = {
154108,
},
["灼热重击"] = {
154110,
154113,
154115,
},
["Summon Pale"] = {
154112,
154116,
154117,
154146,
},
["Purge of Grommar Scene - Garrosh and Ner'zhul"] = {
154122,
},
["Debug - Garrison - Create Townie, Infirmary"] = {
154123,
},
["Test - Safe Fall"] = {
154124,
},
["Debug - Garrison - Create Object, Infirmary, Cot"] = {
154126,
},
["Debug - Garrison - Spellbar - Objects - Blacksmith"] = {
154127,
},
["Debug - Garrison - Spellbar - Objects - Infirmary"] = {
154128,
},
["Debug - Garrison - Create Object, Infirmary, Operating Table"] = {
154133,
},
["Corpses - Daggermaw Ravine"] = {
154143,
},
["Corpses - Gronn Grotto"] = {
154144,
},
["熔铁弹幕"] = {
154145,
154154,
},
["逃脱按钮"] = {
154148,
},
["光线"] = {
218349,
218358,
234294,
234783,
234929,
237246,
243893,
279610,
299685,
},
["Summon Rok'nar"] = {
154151,
},
["Periodic Trigger"] = {
154157,
154365,
154367,
154405,
154600,
154625,
154682,
154703,
154705,
154706,
154708,
154709,
154711,
154712,
154771,
155538,
155542,
155548,
155888,
156122,
156810,
156814,
158447,
161464,
161702,
161709,
161744,
161746,
161755,
161756,
164387,
164388,
164487,
164659,
164662,
164681,
164971,
164993,
165173,
166804,
169324,
182736,
209259,
209271,
215877,
216536,
217479,
217510,
217675,
217872,
223407,
223455,
224455,
225255,
228441,
228499,
228530,
228574,
232765,
251300,
262011,
262079,
324719,
},
["Debug - Garrison - Job - Infirmary - Operating Table, Heal"] = {
154158,
},
["Play Karabor Shield Event"] = {
154166,
},
["Summon Crucible Spell Focus"] = {
154167,
},
["6.0 Archaeology - Dig site discovery"] = {
154169,
},
["士气"] = {
154172,
157953,
175802,
178197,
},
["成年卡利鸟"] = {
154180,
},
["强化战争神鸦"] = {
154181,
154182,
156042,
156043,
156045,
167849,
167850,
167851,
167852,
167853,
},
["TEST"] = {
154184,
165726,
328566,
329994,
1221437,
1271428,
},
["Debug - Garrison - Job - Infirmary - cot, Heal"] = {
154189,
},
["战斗的召唤警报哨兵"] = {
154190,
},
["Spotlight Visual"] = {
154198,
},
["Remove Banner Summons"] = {
154199,
},
["潮汐汹涌"] = {
154202,
154207,
154208,
154210,
154212,
259376,
},
["召唤雷蹄"] = {
154204,
},
["Summon Roka"] = {
154205,
},
["警戒者死亡"] = {
154209,
},
["Pale Cave: Maintain Summon - Roka Guardian"] = {
154211,
},
["哨兵关闭"] = {
154213,
},
["战斗的召唤警报"] = {
154215,
},
["光愈新星"] = {
154216,
},
["找回洛卡"] = {
154220,
},
["邪能爆破"] = {
179622,
179662,
179664,
179743,
180432,
182290,
189075,
226491,
229330,
233542,
237742,
239580,
240120,
241295,
250899,
1289665,
},
["脱离监督"] = {
154225,
},
["符文之光"] = {
154226,
},
["Debug - Garrison - Create Townie, Infirm Follower"] = {
154229,
},
["Debug - Garrison - Hover"] = {
154230,
},
["Debug - Garrison - Create Object, Blacksmith, Worktable"] = {
154236,
},
["Cosmetic - Drink On Ground State"] = {
154242,
},
["Durotan Area Trigger"] = {
154245,
},
["Debug - Garrison - Create Object, Blacksmith, Ingot"] = {
154246,
},
["萨满之石：霜狼护佑"] = {
154253,
154274,
},
["霜狼护佑"] = {
154255,
154256,
},
["Debug - Garrison - Dowse At Trough"] = {
154258,
},
["萨满之石：霜狼之灵"] = {
154259,
154275,
155347,
},
["光辉之怒"] = {
155525,
},
["看守者之链"] = {
154263,
154639,
154683,
154831,
},
["失控能量"] = {
154265,
388951,
},
["Summon Spirits Effect"] = {
154272,
},
["骑乘根须"] = {
154278,
},
["耐奥祖的仪式"] = {
154966,
155023,
163882,
},
["Debug - Garrison - Create Townie, Infirm Follower, Operation table"] = {
154282,
},
["Cosmetic - Chains (Hand Right to Breath)"] = {
154283,
},
["Cosmetic - Chains (Hand Left to Breath)"] = {
154284,
},
["Force Demon Creator to Generate Orc Circle Cheer Event"] = {
154285,
154286,
},
["Mordresh Leash Aura"] = {
154287,
},
["Debug - Garrison - Create Object, Infirmary, Crate"] = {
154289,
},
["吃得很饱"] = {
154295,
},
["封印导管"] = {
154296,
154302,
154900,
154901,
},
["Ner'zhul Finale Skybox"] = {
154297,
},
["完全通用锁链"] = {
154298,
},
["自杀，永久"] = {
154299,
},
["Debug - Garrison - Create Object, Infirmary, Cloth Bolt"] = {
154300,
},
["Play 'The Beginning of the End' Event"] = {
154304,
154308,
},
["Debug - Garrison - Create Townie, Spread, Infirmary"] = {
154305,
},
["Debug - Garrison - Create Townie, Spread, Blacksmith"] = {
154306,
},
["Debug - Garrison - Create Object, Infirmary, Books"] = {
154307,
},
["Debug - Garrison - Infirmary - IV Visual"] = {
154309,
},
["Bound Revenant"] = {
154310,
},
["污浊吐息"] = {
154379,
},
["吐息之喉"] = {
154312,
},
["粉碎之颅"] = {
154313,
},
["Heaving Craw"] = {
154314,
},
["Debug - Garrison - Create Object, Infirmary, IV"] = {
154316,
},
["Kill Credit: 'The Beginning of the End'"] = {
154318,
},
["Chest Bump NPC"] = {
154319,
},
["Debug - Garrison - Infirmary - IV tube"] = {
154320,
},
["Play Ner'zhul Ritual On State"] = {
154321,
},
["Summon Drek'thar"] = {
154322,
154323,
154562,
154563,
154651,
},
["Summon Tess Greymane"] = {
154330,
154344,
},
["召唤卡杜斯"] = {
154337,
154406,
},
["Last Steps: Cancel Scene"] = {
154339,
},
["Debug - Garrison - Create Object, Infirmary, IV with Docking Station"] = {
154340,
},
["General Trigger 20 (Target Self and Summons)"] = {
154341,
199421,
},
["Debug - Garrison - Push Advert - Dehydrate (NOT WORKING. NEEDS UNIQUE SCRIPT)"] = {
154348,
},
["Venomshade Copy Damage Aura"] = {
154349,
},
["死亡之兆"] = {
154350,
154351,
154352,
177691,
},
["心灵骇像"] = {
154354,
},
["为乘客恢复满生命值"] = {
154358,
},
["派发药水"] = {
154361,
272656,
},
["Moving Target: Summon Iron Wolf"] = {
154378,
},
["Summon Hemma"] = {
154380,
},
["骑乘岩蹄"] = {
154385,
},
["虚空弹幕"] = {
278101,
304791,
443636,
443637,
443639,
451255,
451257,
1214744,
1216699,
1216702,
1216705,
1238047,
1238050,
1242836,
},
["Summon Hemma and Kadus"] = {
154401,
154402,
},
["Give Item - Ritual Remains"] = {
154407,
},
["潮热"] = {
154409,
},
["铁狼长矛投掷"] = {
154412,
},
["被穿刺"] = {
154413,
384260,
436348,
},
["钢刃"] = {
154417,
},
["Light Beams"] = {
154420,
158556,
158557,
},
["Debug - Garrison - Advert - Converse with passerby"] = {
154422,
},
["先祖之力"] = {
154424,
154425,
},
["Debug - Garrison - Advert - Converse with passerby (target self)"] = {
154427,
},
["磁石尖刺"] = {
154435,
},
["PvP Test Buff 6.0"] = {
154429,
},
["纳鲁的惩罚"] = {
154430,
},
["Debug - Garrison - Create Object, Bench"] = {
154432,
},
["召唤疤翼"] = {
154437,
},
["Shadowy Ghost Cosmetic Spawn Spell Purple"] = {
154441,
},
["Thunderfall: Torash and Karg 01"] = {
154443,
},
["Play Ga'nar Scene"] = {
154446,
},
["刃片新星"] = {
154448,
},
["Child of Fury - Credit"] = {
154456,
},
["腺体过载"] = {
154473,
},
["先祖治疗波"] = {
154461,
},
["仪式枯骨"] = {
154671,
},
["Debug - Garrison - Create Townie, cat"] = {
154463,
},
["Debug - Garrison - Spellbar - NPCs 2"] = {
154464,
},
["彘母之逐"] = {
154466,
},
["Permanent Feign Death (Flies)"] = {
154470,
235678,
},
["水晶之光"] = {
154492,
},
["发放武器"] = {
154475,
154485,
267503,
267577,
329920,
},
["Summon Zanky Rottenfist"] = {
154476,
},
["Spawn Broodling"] = {
154479,
},
["Summon Cocoon Spiderling Attack"] = {
154484,
},
["Summon Cocoon Dead Skeleton"] = {
154486,
},
["Launch Frostfire Finale Scenario"] = {
154487,
},
["穿刺尖角"] = {
154489,
},
["Spawn Ghosts Visual"] = {
154494,
},
["暖巢"] = {
154511,
154513,
},
["Soul Well Summon"] = {
154512,
},
["蘑菇"] = {
154515,
154517,
154595,
1327493,
1327496,
1327497,
},
["吸血毒菇"] = {
154519,
},
["死亡之息"] = {
331084,
346244,
},
["Debug - Garrison - Create Townie, Guard"] = {
154539,
},
["干活，干活"] = {
154542,
},
["Debug - Garrison - Create Object, Guardpost - Brazier"] = {
154544,
},
["Debug - Garrison - Spellbar - Objects - Guards"] = {
154545,
},
["Debug - Garrison - Face Your Direction, unit Target"] = {
154551,
},
["Debug - Garrison - Face Your Direction, object Target"] = {
154553,
},
["Summon Client-Side Scene: Orc Boat to Wor'gol"] = {
154558,
},
["毒菇生长"] = {
154560,
154561,
174532,
174533,
174534,
178951,
},
["Weezer Ability Timer"] = {
154564,
},
["守卫杀手"] = {
154568,
154585,
154589,
154596,
154597,
154598,
},
["爆炸毒菇"] = {
163777,
163796,
163813,
163815,
},
["Soul Reaper Visual"] = {
154572,
},
["Summon Thrall, Drek'thar, and Wise-ear"] = {
154573,
},
["Debug - Garrison - Create Townie, Vendor"] = {
154574,
},
["Debug - Garrison - Create Bunny, Vendor"] = {
154578,
},
["Debug - Garrison - Remove Bunny"] = {
154579,
},
["Debug - Garrison - Remove Bunny, 5"] = {
154580,
},
["Launch Quest The Spider's Venom"] = {
154581,
},
["Debug - Garrison - Create Bunny, Gather Cats"] = {
154582,
},
["Debug - Garrison - Spellbar - Bunnies"] = {
154583,
},
["Debug - Garrison - Push Advert - Catnip"] = {
154586,
},
["取消召唤萨尔、德雷克塔尔、慧耳"] = {
154587,
},
["Debug - Garrison - Spellbar - Adverts"] = {
154590,
},
["基尔罗格传送门"] = {
154591,
},
["Piece of Cake Abandon Aura"] = {
154593,
},
["Energize Periodic"] = {
154607,
},
["Summon Illona Vehicle"] = {
154610,
},
["生化孢子"] = {
154611,
},
["毒菇的秘密"] = {
154614,
},
["Drek'Thar Summon Stopper Aura"] = {
154619,
},
["General Trigger 21 (Target Self and Summons)"] = {
154620,
},
["孢囊"] = {
154621,
},
["Ping Leafreader"] = {
154622,
},
["虚空治愈"] = {
228304,
},
["投掷机械零件"] = {
154624,
},
["丢火把"] = {
155422,
155532,
158720,
},
["Debug - Garrison - Align Facing with Closest Garrison Bunny"] = {
154627,
},
["吞食孢子"] = {
154629,
},
["孢子充盈"] = {
154630,
},
["巨力猛劈"] = {
154632,
},
["Play Scene: Ga'nar Arrives at Beach"] = {
154634,
},
["召唤慧耳"] = {
154637,
154638,
156207,
},
["SmeltCraft Scene"] = {
154640,
},
["Summon Iron Reinforcements"] = {
154643,
154644,
154645,
},
["Debug - Garrison - Populate, Increase"] = {
154649,
},
["Summon Drek'Thar, Thrall"] = {
154650,
},
["Debug - Garrison - Population, Remove People"] = {
154653,
},
["SmeltCraft - Ping"] = {
154654,
},
["激活炮台"] = {
154659,
165401,
},
["黑暗预兆"] = {
154660,
154687,
154689,
154690,
154691,
154692,
154716,
},
["唧唧"] = {
154662,
},
["旋扭"] = {
154663,
},
["放置地雷"] = {
154664,
156416,
160068,
},
["Summon Caravan"] = {
154666,
},
["Summon Durotan and Thrall"] = {
154673,
},
["召唤幽冥铁矿脉"] = {
154675,
},
["召唤延极矿脉"] = {
154676,
},
["召唤活化钢矿脉"] = {
154677,
},
["Dust Cosmetic"] = {
154678,
},
["裂碎"] = {
154679,
173872,
215699,
220139,
220934,
},
["威茨"] = {
154685,
},
["黑石塔场景战役"] = {
154686,
},
["Debug - Garrison - Noodle Cart"] = {
154688,
},
["Debug - Garrison - Create Bunny, Noodle Cart"] = {
154693,
},
["Debug - Garrison - Create Bunny, Noodle Cart Vendor Station"] = {
154714,
},
["Debug - Garrison - Noodle Cart, Loiter Bunny"] = {
154717,
},
["Arm Tuurem Refugees: Interaction Spell"] = {
154721,
},
["武装"] = {
154722,
155652,
165943,
165946,
179670,
192444,
196769,
265491,
267489,
278786,
348276,
350079,
472815,
1294731,
1294841,
},
["Debug - Garrison - Push Advert to Self - Vendor"] = {
154726,
},
["看守者之锤"] = {
154729,
154730,
154738,
154740,
154741,
},
["Debug - Garrison - Cooking Noodle Cart - Tier 3 - 10p Spawn"] = {
154732,
},
["毁灭仪式"] = {
154733,
154734,
154735,
154805,
154823,
154974,
171717,
364349,
387156,
387157,
},
["奥术敏锐"] = {
154742,
},
["健硕"] = {
154743,
},
["捶地"] = {
154749,
154757,
154764,
},
["Debug - Garrison - Visual - Eating Noodles"] = {
154750,
},
["Soul Geyser Visual"] = {
154751,
154752,
154753,
},
["Kill Credit - Gorgrond - Forgotten Caves - Invite Helga - Kill Credit (JP3)"] = {
154754,
},
["Emote"] = {
154756,
},
["Debug - Garrison - Cloud of Indigestion"] = {
154759,
},
["霜狼之魂"] = {
154760,
},
["削弱免疫系统"] = {
154761,
},
["召唤远古之灵"] = {
154763,
},
["召唤古代灵魂"] = {
154766,
154768,
},
["Bringing Down the Canyon"] = {
154776,
154777,
154778,
154783,
},
["Debug - Garrison - Suppress Advert - Converse"] = {
154779,
},
["Debug - Garrison - Suppress Advert on Self - Converse"] = {
154780,
},
["贾格哈里的护盾"] = {
154782,
},
["Debug - Garrison - Smelting"] = {
154786,
},
["Take the Plunge"] = {
154787,
},
["Fail Safe Immunity"] = {
154788,
},
["缚灵者"] = {
154789,
},
["灵魂波次"] = {
154794,
},
["贾格哈里的护身符"] = {
154791,
154792,
},
["Stealth Animation"] = {
154795,
},
["艾露恩之触 - 日间"] = {
154796,
},
["艾露恩之触 - 夜间"] = {
154797,
},
["Kill Credit - Gorgrond - Forgotten Caves - Invite Greblin - Kill Credit (JP3)"] = {
154804,
},
["骑乘藤蔓"] = {
154812,
},
["Summon Frost Lotus"] = {
154816,
},
["孢子炸弹"] = {
154824,
154825,
154826,
231456,
231463,
231465,
231466,
},
["治愈藤蔓"] = {
154829,
154830,
},
["Gol'kosh Cosmetic Sustain Aura"] = {
154832,
},
["扔护身符"] = {
154833,
},
["精神波动"] = {
1305638,
},
["鼠群"] = {
230240,
270208,
},
["虚空静滞"] = {
251353,
251354,
},
["Capture Point - Defending"] = {
154847,
},
["Debug - Garrison - Visual - Fishing"] = {
154848,
},
["Debug - Garrison - Create Object, Fishing Bucket"] = {
154861,
},
["Summon Corpses"] = {
154862,
155461,
},
["Debug - Garrison - Target Says - Guard 01b"] = {
154869,
},
["Award - Frightened Volen"] = {
154871,
},
["Send Durotan Cheer Event"] = {
154872,
},
["Check Vault"] = {
154874,
154877,
154878,
154879,
},
["Play 'Crystal Assignments' Event"] = {
154875,
},
["Play Client-Side Scene: Orcs Wor'gol to Bladespire"] = {
154881,
},
["重新校准机制"] = {
154886,
},
["Debug - Garrison - Create Object, Tombstone"] = {
154893,
},
["安全协议"] = {
366278,
},
["Summon Velen"] = {
154895,
155892,
155906,
155915,
},
["彘母库拉特"] = {
154897,
},
["Debug - Garrison - Create Object, Look at Me Object"] = {
154902,
},
["阿古斯的全息影像"] = {
154903,
},
["Fury of Frostfire: Summon Conversation Stalker"] = {
154905,
},
["Summon Kil'jaeden Expert"] = {
154908,
},
["Summon Velen Expert"] = {
154909,
},
["Summon Naaru Expert"] = {
154910,
},
["Summon Crash Expert"] = {
154911,
},
["Summon Argus Expert"] = {
154912,
},
["贾纳尔之怒"] = {
154913,
},
["岩浆猛击"] = {
154914,
154915,
},
["打造防御棱柱"] = {
154917,
154918,
},
["灵魂光环"] = {
154920,
351471,
},
["生命契约"] = {
154923,
154924,
159308,
159309,
159353,
},
["召唤生命契约魔仆"] = {
154926,
},
["生命契约：献祭"] = {
154927,
159310,
},
["熔岩激流"] = {
155852,
155890,
},
["Debug - Garrison - Populate, Plateau - Infirmary"] = {
154939,
},
["Debug - Garrison - Populate, Plateau - Blacksmith"] = {
154940,
},
["Play 'Moonbeam' Event"] = {
154941,
},
["Run In"] = {
154944,
},
["Apply Area Trigger"] = {
154945,
208879,
},
["无魂者"] = {
154947,
},
["长矛钉刺"] = {
154951,
154956,
154960,
155365,
155376,
210394,
210395,
210396,
210399,
210400,
210416,
210426,
210444,
210700,
210704,
},
["动身"] = {
154955,
},
["Debug - Garrison - Create Object, Event - Danger - Hide"] = {
154957,
},
["索尔纳多"] = {
154967,
154973,
},
["Soul Recovery"] = {
154972,
},
["Debug - Garrison - Event - Danger - Headless Horseman"] = {
154977,
},
["Ner'zhul's Ritual"] = {
154985,
154995,
},
["炼狱吐息"] = {
154988,
},
["暗影收割"] = {
155734,
259848,
},
["噬体火焰"] = {
154996,
155025,
155029,
},
["Summon Ormus"] = {
155001,
},
["Summon Redemption"] = {
155002,
},
["暗影洪流"] = {
291420,
291422,
291423,
291438,
409613,
1294023,
},
["Skull Eater Cosmetic"] = {
155021,
},
["奴役锁链"] = {
155024,
},
["巨兽利爪"] = {
155032,
},
["巨兽扫击"] = {
155033,
283091,
},
["Frostfire Finale Scenario - Attack Boss"] = {
155034,
},
["召唤奥拉克"] = {
155035,
},
["强固能量"] = {
155040,
158012,
},
["竞技场大师的作战号角"] = {
155043,
},
["Debug - Garrison - Push Advert to Self - Infirmary Cot"] = {
155044,
},
["Summon Frostwolf Pup"] = {
155045,
},
["Interact Spell"] = {
155046,
155071,
},
["Cosmetic - Arakkoa Scout Carrying Frostwind Rock A01"] = {
155048,
},
["角斗冲锋"] = {
155054,
},
["狂乱撕扯"] = {
155060,
155061,
155066,
155385,
155515,
155567,
162279,
162283,
162284,
162285,
204053,
265151,
270979,
1290981,
1290982,
},
["Bloody Explosion Front"] = {
155063,
},
["Garrison Owner"] = {
155075,
},
["邪能地裂"] = {
155076,
228656,
228657,
},
["压迫打击"] = {
155077,
155078,
},
["召唤寒冰蛛"] = {
155082,
},
["Cosmetic - Sit (Anim Kit)"] = {
155085,
},
["Draenei Camp Explosion (Flag Quest)"] = {
155086,
},
["Play Client-Side Scene: Draenei Camp Explosion (Beach)"] = {
155087,
},
["巨型德拉诺蛤蜊"] = {
155089,
},
["Summon Shivertail's Mother"] = {
155090,
},
["Summon Found Pup 001"] = {
155091,
},
["新兵之刃"] = {
155092,
},
["Summon Found Pup 002"] = {
155093,
},
["Summon Found Pup 000"] = {
155094,
},
["Yellow Exclamation"] = {
155096,
155098,
196230,
196231,
},
["戈隆之怒"] = {
155097,
155099,
},
["解救"] = {
155103,
159378,
178389,
188455,
188462,
189457,
194321,
207930,
222387,
222693,
253096,
254991,
258632,
260624,
273161,
276750,
276760,
279573,
285868,
291308,
296317,
312914,
316066,
317764,
319761,
338710,
342127,
345965,
348919,
354178,
360445,
369194,
369389,
369390,
369440,
370089,
371064,
374888,
374951,
375292,
376242,
385177,
386807,
400409,
430638,
430809,
433001,
433596,
445796,
449497,
457538,
461070,
461278,
468614,
473832,
474643,
474646,
1222952,
1234215,
1235167,
1254397,
1259357,
1272843,
1280243,
},
["召唤洛克纳尔"] = {
155104,
},
["虚空护盾"] = {
155110,
155113,
156729,
1292224,
},
["镰刀猛击"] = {
155115,
},
["Debug - Garrison - Fullfill  Need Value: Converse"] = {
155116,
},
["Debug - Garrison - Face Me if Not Sitting"] = {
155120,
},
["Debug - Garrison - Get Sit State"] = {
155121,
},
["营救鼠精"] = {
155122,
},
["Frightened Volen Rescued or Killed"] = {
155124,
},
["Climbing Rope Aura"] = {
155125,
},
["登山绳索"] = {
155126,
},
["囚禁锁链"] = {
155136,
},
["Play Client-Side Scene: Telescope Orgrim"] = {
155137,
155477,
156010,
156142,
},
["蜘蛛"] = {
155139,
225002,
225007,
225008,
225009,
225010,
225011,
225012,
225013,
225014,
225251,
},
["<Pool Pony>"] = {
155142,
},
["Debug - Garrison - Target Stays in Place, 5 seconds"] = {
155143,
},
["Rafting Visual (Pool Pony)"] = {
155144,
},
["超强能量"] = {
155147,
428064,
},
["薪火"] = {
155148,
1254194,
},
["热能真空"] = {
155149,
1247729,
},
["Debug - Garrison - Face You if Not Sitting"] = {
155151,
},
["Flowerpicker's Mark"] = {
155154,
},
["打开幼兽牢笼"] = {
155155,
},
["Summon Named Frostwolf 001"] = {
155156,
},
["Update Phases/Remove Spirit World Debuff"] = {
155162,
},
["大地反馈护盾"] = {
155171,
155173,
156966,
},
["减伤护盾"] = {
155176,
249900,
},
["装填中"] = {
155180,
155181,
365925,
},
["Cosmetic (Dead)"] = {
155184,
},
["野蛮怒吼"] = {
155198,
155208,
188004,
188012,
},
["压制装置"] = {
155203,
},
["释放始祖龙"] = {
155205,
},
["破胆猛击"] = {
155206,
},
["Remove Invisibility"] = {
155210,
},
["水冷"] = {
155211,
},
["召唤黑暗融合怪"] = {
155212,
155227,
},
["Suicide (No Log, Wood Burst)"] = {
155214,
},
["不谐之种"] = {
155219,
},
["独来独往"] = {
155228,
164273,
295390,
},
["崩雪掌"] = {
155230,
},
["Corruption Removed"] = {
155231,
155232,
},
["Play Client-Side Scene: Flowerpicker Homage"] = {
155237,
},
["向左开炮"] = {
155243,
},
["Flowerpicker Homage - Talador"] = {
155244,
},
["Flowerpicker Homage - Frostfire Ridge"] = {
155249,
},
["Flowerpicker Homage - Gorgrond"] = {
155250,
},
["Flowerpicker Homage - Nagrand"] = {
155251,
},
["Flowerpicker Homage - Shadowmoon Valley"] = {
155252,
},
["Flowerpicker Homage - Spires of Arak"] = {
155253,
},
["Flowerpicker Homage - Tanaan Jungle"] = {
155254,
},
["向右开炮"] = {
155255,
},
["召唤莱克拉"] = {
155257,
256630,
},
["Attacking While Invisible"] = {
155262,
},
["召唤科尔加"] = {
155269,
},
["复仇利斧"] = {
155279,
155292,
},
["熔炉之心"] = {
155288,
},
["Burning Body"] = {
155298,
},
["Kaz Visuals"] = {
155302,
},
["烧焦的尸体"] = {
155304,
194072,
248949,
251596,
288492,
},
["Award Loot - PvP - Battleground - Winner - Gold"] = {
155306,
},
["Award Loot - PvP - Battleground - Loser - Bronze"] = {
155307,
},
["Summon Kaz"] = {
155309,
},
["萨满之石：烈焰之触"] = {
155313,
155315,
},
["NLC Aura Test"] = {
155316,
},
["喷吐烈焰"] = {
155319,
155328,
},
["石化猛击"] = {
155798,
},
["Rubble Open Visual"] = {
155324,
},
["萨满之石：寒冰之触"] = {
155333,
155334,
},
["食人魔之韧"] = {
155337,
},
["萨满之石：飞沙走石"] = {
155343,
155344,
},
["萨满之石：食人魔之韧"] = {
155345,
155346,
},
["发现霜狼护佑"] = {
155348,
},
["发现霜狼之灵"] = {
155351,
},
["发现飞沙走石"] = {
155352,
},
["发现食人魔之韧"] = {
155353,
},
["发现烈焰之触"] = {
155354,
},
["发现寒冰之触"] = {
155355,
},
["Draenei Mine Cave-In Dustfall"] = {
155359,
},
["丢肥料"] = {
155372,
},
["风箱"] = {
155373,
},
["Talador 6.x: JLR - Side Quest - Jorune Mine - Intro Sequence Flag Quest"] = {
155374,
},
["达坎的猎人标记"] = {
155386,
},
["德拉诺敏捷合剂"] = {
155396,
},
["倒砸"] = {
155417,
},
["Follow The Tracks: Area Trigger Dummy to D'kaan"] = {
155420,
},
["朝向随机非坦克单位"] = {
155423,
155603,
},
["General Trigger 77"] = {
155425,
155431,
155434,
275118,
},
["Survey The Battlefield: Play Scene"] = {
155428,
},
["Throw Barrel"] = {
155437,
156282,
},
["钢铁战船"] = {
155439,
},
["Incoming Capsule"] = {
155440,
160773,
179581,
},
["叶之影"] = {
155446,
164676,
},
["群山之怒"] = {
155454,
155456,
155457,
155656,
},
["狼之狡黠"] = {
155458,
155565,
},
["双头飞龙之魂"] = {
155459,
},
["雷象之怒"] = {
155460,
163247,
},
["裂蹄之心"] = {
155462,
},
["Into the Boneslag: Abandon"] = {
155464,
},
["After Them!: Abandon"] = {
155465,
},
["Soul Ignition"] = {
155470,
155472,
},
["Generic - Summons Transfer Threat to Demon Creator"] = {
155473,
},
["死亡锯刃"] = {
155478,
155479,
155483,
155490,
155491,
},
["Ride Dethroller - Teleport"] = {
155481,
},
["骑乘死亡轮车"] = {
155482,
},
["Orgrim Exposition"] = {
155495,
},
["Give 99 Mana"] = {
155496,
},
["高热弹片"] = {
155497,
},
["恢复药水"] = {
188938,
},
["碎骨震击"] = {
155510,
},
["裂骨打击"] = {
155513,
},
["Generic - 2H Melee Instakill"] = {
155516,
},
["断背者"] = {
155518,
155519,
156113,
156130,
156144,
156163,
},
["Fight Orgrim"] = {
155533,
},
["怒气恢复"] = {
155534,
173204,
},
["The Iron Front: Flavor Area Trigger Summon Iron Front Survivor"] = {
155535,
},
["Generic - Timer Aura - 2 Seconds"] = {
155536,
},
["毁灭之怒"] = {
155539,
240928,
240948,
240951,
},
["Vindicator Maraad: Dummy Attack w/Knockback"] = {
155544,
},
["暗影余孽"] = {
155545,
},
["Iron Horde Raider: Maraad's Attackers Attack"] = {
155546,
},
["凯特娅的强化护甲"] = {
155551,
},
["Spam Prevention"] = {
155552,
},
["Disable Iron Shredder"] = {
155553,
},
["Clickable Box"] = {
155554,
},
["Orgrim Fight Phase"] = {
155559,
},
["Orgrim's Chains"] = {
155560,
},
["Failure Aura"] = {
155562,
167451,
217247,
},
["Bastion Rise: Client-Side Incoming Event to Maraad"] = {
155566,
},
["召唤烬狼"] = {
155570,
155776,
},
["跳出岩浆"] = {
155571,
},
["伊瑞尔攻击"] = {
155573,
},
["Yrel Aura"] = {
155574,
},
["艾露恩的卫士"] = {
155578,
213680,
},
["月之灵"] = {
155580,
155627,
},
["虚空奴役"] = {
155591,
},
["The Ascent - Clean up (self)"] = {
155602,
},
["烈焰灌注"] = {
155604,
155650,
341399,
341401,
1293971,
1298489,
},
["Flame Vault - Effects"] = {
155608,
},
["Cosmetic Lava"] = {
155609,
},
["灼热余烬"] = {
351296,
1254645,
},
["扼杀"] = {
155614,
155615,
155618,
187749,
},
["Cosmetic - Camouflage State"] = {
155632,
},
["Flame On"] = {
155634,
155635,
},
["粉碎壁垒"] = {
155637,
335242,
},
["Cosmetic Explosion"] = {
155638,
},
["Abandon Quest"] = {
155639,
155642,
155660,
156518,
159117,
159154,
159370,
161170,
162396,
163161,
163396,
163406,
163449,
164291,
164293,
164486,
165527,
165528,
165539,
165541,
166525,
168936,
169602,
171175,
172137,
172669,
176618,
176621,
176733,
176737,
178400,
206142,
240390,
241284,
243577,
250461,
250462,
250587,
251331,
251534,
251535,
358285,
},
["Durotan Enters Stonemaul"] = {
155640,
},
["雷象苍蝇"] = {
155645,
},
["NPC Reaction"] = {
155647,
},
["撞胸"] = {
155649,
155695,
155842,
155844,
155845,
},
["怒气积累"] = {
155654,
},
["Red CTF Flag Visual"] = {
155655,
},
["戴面具"] = {
155658,
155678,
},
["释放奴隶"] = {
155666,
},
["Debug - Garrison - Create Object, Wanted Poster"] = {
155667,
},
["Generic Mount-Pet Love Trigger"] = {
155676,
190368,
230419,
230420,
230421,
230422,
241120,
241135,
241137,
241138,
241143,
},
["Replace Death with Drown"] = {
155677,
},
["崩岩咆哮"] = {
155681,
155691,
155703,
155727,
155735,
155742,
157960,
157967,
157968,
157969,
157970,
158855,
158856,
158857,
158860,
158862,
158864,
158923,
158924,
170173,
},
["Iron Star Area Trigger"] = {
155693,
},
["Launch Talador Iron Horde Finale Scenario"] = {
155696,
},
["Chain Orgrim"] = {
155698,
},
["Seeding the Land"] = {
155699,
},
["We Need Three Things: Black Powder Trail - Scene Aura"] = {
155717,
},
["跳下火车"] = {
155719,
156164,
163827,
},
["黑铁旋风"] = {
155720,
155721,
155728,
166149,
},
["熔核"] = {
155723,
},
["Capture Orgrim"] = {
155724,
},
["Tuurem Explosion (Flag Quest)"] = {
155725,
},
["Play Client-Side Scene: Tuurem Explosion"] = {
155726,
},
["熔核跳跃"] = {
155732,
},
["熔渣池"] = {
155738,
163532,
},
["充能的埃匹希斯水晶"] = {
155744,
},
["General Trigger 45 (Target Self and Summons)"] = {
155749,
},
["Cancel Summon Functional Iron Shredder"] = {
155750,
},
["Chain"] = {
155751,
155753,
159528,
159531,
},
["原始熔岩"] = {
155754,
},
["埃匹希斯充能"] = {
155755,
},
["Khadgar and Durotan Conversation"] = {
155761,
},
["Closing"] = {
155764,
},
["Impact"] = {
155767,
},
["Give 49 Mana"] = {
155770,
},
["制造压制装置"] = {
155771,
},
["Debug - Garrison - NPC Takes Break - Current Target"] = {
155775,
},
["黑暗之喉"] = {
155779,
},
["Debug - Garrison - NPC Takes Break - Self Target"] = {
155780,
},
["精通：自然守护者"] = {
155783,
159195,
},
["Self Destruction: Trigger Scene Advance"] = {
155787,
},
["岩浆喷泉"] = {
155789,
155792,
216373,
216385,
},
["利刃冲刺"] = {
155794,
155830,
155840,
155841,
155843,
160796,
173878,
},
["召唤熔渣碎片"] = {
155799,
155800,
},
["Debug - Garrison - Push Need - 1-Shot, Despawn"] = {
155801,
},
["Debug - Garrison - Push Need - 1-Shot, Comfort"] = {
155806,
},
["Summon Kaduz"] = {
155808,
},
["开始数据分析"] = {
155811,
},
["Transition: Kaz leaving Stonemaul"] = {
155812,
},
["See Torture"] = {
155813,
},
["Iron Recruiting"] = {
155817,
},
["灼热燃烧"] = {
161823,
},
["如饥似渴"] = {
155819,
165127,
},
["Dummy Consume Blackrock Spell"] = {
155822,
},
["虚空视界"] = {
1220978,
1221016,
1231432,
1233380,
},
["鬃毛倒竖"] = {
362723,
362725,
},
["Fire Victims"] = {
155839,
},
["放逐萨玛拉"] = {
155846,
},
["Summon Kyresh"] = {
155851,
},
["Heat Level Increases"] = {
155855,
},
["制造黑石矿石"] = {
155856,
155857,
155859,
},
["复仇旋风"] = {
155865,
206851,
},
["闪电战"] = {
155866,
},
["Velen's Staff - PH MODEL"] = {
155867,
},
["召唤维伦之杖"] = {
155871,
155896,
155914,
241612,
},
["Meeting Request: Summon Cosmetic Slavemaster Ok'mok"] = {
155874,
},
["Loot Sparkles"] = {
155876,
},
["幽影百合"] = {
155877,
},
["Summon Image of Velen"] = {
155880,
},
["RKS Dummy Effect Periodic Aura A"] = {
155882,
},
["RKS Dummy Effect Periodic Aura B"] = {
155883,
},
["RKS Dummy Effect Periodic Aura C"] = {
155884,
},
["Sabotage War Machine 02 - Dummy"] = {
155886,
},
["维伦之杖充能"] = {
155891,
},
["No NPC Damage Below Override Points%"] = {
155893,
352930,
},
["召唤玛尔拉德"] = {
155894,
155941,
161665,
164797,
165800,
172898,
178326,
},
["翻滚之怒"] = {
155898,
155900,
174183,
},
["Summon Velen's Staff"] = {
155904,
},
["筛除不稳定的炉渣"] = {
155907,
155908,
155916,
},
["不稳定的炉渣爆炸"] = {
155910,
},
["Allow Molten Torrent Cast"] = {
155912,
},
["Slashing Chains"] = {
155928,
},
["Wind Ramp B"] = {
155929,
},
["Launch Quest - The Iron March"] = {
155931,
},
["The Prototype: Summon Hansel Actor"] = {
155933,
},
["Finale Cinematic"] = {
155940,
176892,
177097,
177100,
177106,
177107,
},
["Limbflayer Stabbing Scenes"] = {
155944,
},
["Darkness Falls Completion"] = {
155953,
},
["Darkness Falls Completion Event"] = {
155954,
},
["召唤维伦"] = {
155955,
158760,
241568,
244641,
245499,
},
["Velen Holy State"] = {
155958,
},
["Wind Ramp C"] = {
155964,
},
["Wind Ramp D"] = {
155965,
},
["Wind Ramp E"] = {
155966,
},
["Wind Ramp L"] = {
155968,
},
["Wind Ramp M"] = {
155969,
},
["Wind Ramp R"] = {
155970,
},
["Wind Ramp T"] = {
155971,
},
["Debug - Garrison - Population, Remove People and Props"] = {
155975,
},
["Summon Thaelin Suit Transition"] = {
155979,
},
["To the Garrison - Clean Up"] = {
155980,
},
["Summon Suit Transition"] = {
155981,
},
["Summon Suit Guardian"] = {
155982,
},
["Spear Arm Visual"] = {
155983,
},
["Crate Open"] = {
155986,
},
["Maintain Summon: The Suit Guardian"] = {
155988,
},
["粉碎猛击"] = {
155992,
158053,
159142,
165944,
301135,
301145,
301146,
301148,
301150,
301156,
302964,
343911,
387996,
408972,
451822,
1218457,
},
["黑暗之星结界"] = {
155993,
},
["螺旋打桩"] = {
155995,
158139,
160143,
160346,
160578,
160718,
174826,
178334,
},
["制造粉尘样本"] = {
155999,
},
["矛杆锁链"] = {
156005,
},
["Give Boss Kill Credit"] = {
156014,
},
["爆裂凝视"] = {
156015,
},
["Ruptering Gaze Cosmetic"] = {
156019,
158242,
},
["Create Garrison: Shadowmoon Valley Alliance"] = {
156020,
},
["阿塔鲁尔之光"] = {
156021,
},
["三重扫击"] = {
156022,
156023,
156027,
},
["投掷炉渣炸弹"] = {
156030,
156031,
156033,
156034,
156991,
156996,
156997,
156998,
156999,
157000,
159179,
},
["炉渣炸弹"] = {
156032,
156035,
156036,
156037,
156053,
156057,
},
["丢下战锤"] = {
156038,
},
["抡锤猛击"] = {
156039,
156040,
},
["暗影召唤"] = {
245020,
},
["炉渣冲击"] = {
156420,
156548,
},
["Give Item - Barbed Thunderlord Spear"] = {
156049,
},
["奥格索普的飞弹分离器"] = {
156055,
},
["Cosmetic - Dark Portal"] = {
156051,
},
["Oglethorpe's Missile Splitter (DND)"] = {
156052,
},
["Cosmetic - Shadow Beam - Duskfall Island"] = {
156054,
},
["炉渣洞"] = {
156056,
156065,
157021,
},
["残忍踢踏"] = {
156058,
176194,
176688,
319167,
},
["Megawatt Filament (DND)"] = {
156059,
},
["兆瓦纤维"] = {
156060,
},
["Arcane Channel"] = {
156068,
174998,
},
["德拉诺护甲合剂"] = {
162289,
},
["You Can Summon Thaelin's Quick Fix"] = {
156076,
},
["UNUSED"] = {
156583,
160961,
160967,
160976,
160980,
160985,
160988,
163345,
163521,
255613,
281918,
296929,
311807,
316282,
316284,
316289,
316290,
316293,
316294,
316430,
336831,
1239280,
1239686,
},
["安葛洛什仪式"] = {
156087,
},
["召唤束缚魔典"] = {
156092,
},
["焦油炸弹爆炸"] = {
157004,
},
["召唤安葛洛什法术书"] = {
156102,
},
["毒气孢子荚"] = {
156108,
},
["震颤暗影"] = {
156112,
},
["Cosmetic - Red Beam"] = {
156117,
},
["Leash Aura"] = {
156118,
},
["召唤幽灵食人魔"] = {
156121,
},
["Cosmetic - Blue Beam"] = {
156124,
},
["肉钩"] = {
156125,
156127,
212470,
212528,
212540,
221231,
221232,
221462,
221463,
248148,
248151,
257340,
257342,
257348,
257354,
257367,
257394,
257405,
257431,
257434,
275107,
279370,
282065,
301820,
320208,
320314,
320317,
321102,
322548,
322560,
322681,
322795,
327028,
327041,
327088,
327463,
327952,
334606,
454544,
},
["势大力沉"] = {
156135,
156138,
179003,
179004,
182773,
187030,
211083,
},
["切肉刀"] = {
156143,
156147,
},
["Submerged + 30% Grow"] = {
156145,
},
["野生藤蔓"] = {
156149,
},
["捶肉槌"] = {
156151,
},
["安葛洛什之力"] = {
156154,
},
["[DND] Shadowy Ghost Visual - Custom Talador"] = {
156155,
},
["旋转跳劈"] = {
156160,
156171,
156197,
156257,
},
["Force Reaction"] = {
156161,
177138,
268484,
273393,
},
["抛投"] = {
156162,
},
["Khadgar and Maraad Conversation"] = {
156166,
},
["Scenario Queue/Kill Credit: Speak to Khadgar"] = {
156169,
},
["呕吐黑石"] = {
156177,
156179,
156186,
},
["Debug - Garrison - Create Object, Lumberjack, wood"] = {
156183,
},
["Summon Remnants Controller"] = {
156188,
},
["Cosmetic - Large Fire 6FX"] = {
156191,
},
["驾驭野兽"] = {
156192,
},
["召唤残魂"] = {
156193,
},
["Cosmetic - Large Fire 6FX 2.00"] = {
156196,
},
["Debug - Garrison - Port to Target"] = {
156200,
},
["Shadowy Ghost Cosmetic Spawn Spell Blue"] = {
156204,
},
["召唤白牙"] = {
156205,
},
["召唤逐夜"] = {
156206,
},
["纠缠暗影"] = {
156210,
200778,
382524,
385960,
},
["激活符文"] = {
156219,
199840,
200471,
259788,
259800,
259801,
259802,
375375,
426323,
426330,
},
["Debug - Garrison - Create Townie, Lumberjack"] = {
156221,
},
["Damaged Tanked Cosmetic"] = {
156224,
},
["烙印"] = {
1252138,
1252793,
},
["Damaged Tank"] = {
156226,
156227,
156229,
156230,
156231,
156232,
},
["奥术愤怒"] = {
160369,
160370,
163968,
178419,
},
["Prefight Cosmetic Boss Aura"] = {
156237,
},
["酸液洪流"] = {
156240,
156297,
156309,
160465,
},
["Prefight Cosmetics - Stalker Periodic Aura - MRN"] = {
156255,
},
["Tank Boom"] = {
156260,
},
["Screen Effect"] = {
156262,
210528,
},
["Update Phases and Zone Auras"] = {
156263,
399009,
},
["一桶炸药"] = {
156267,
156271,
156272,
156273,
156275,
156276,
},
["Ore Visual"] = {
156268,
347296,
347297,
347583,
347586,
347587,
347590,
347592,
},
["矿石碰撞"] = {
156269,
347298,
347352,
347582,
347585,
347588,
347589,
347591,
},
["火枪射击"] = {
156270,
1228037,
1233855,
},
["怒斥"] = {
156274,
164684,
},
["呵斥"] = {
156281,
166385,
},
["Launch Champion"] = {
156284,
},
["Cleanup"] = {
156286,
168871,
172096,
172136,
179540,
179544,
179702,
179788,
179973,
180099,
258715,
279923,
280638,
},
["Chest-Bump NPC"] = {
156298,
},
["榴弹爆破"] = {
160943,
166675,
168910,
221357,
221358,
221432,
221433,
221438,
},
["钢铁狂暴"] = {
156307,
156308,
},
["熔岩震击"] = {
273449,
273453,
},
["Chest-Bump VFX Stalker"] = {
156313,
156315,
156316,
},
["Force Player to Cast Rope"] = {
156317,
},
["Spear Throw - Rope"] = {
156318,
},
["灼疗之箭"] = {
160177,
},
["恶魔之翼"] = {
156326,
},
["Skall Trigger"] = {
156331,
},
["妈咪？"] = {
156339,
156342,
},
["Dummy to Confused Peachick"] = {
156343,
},
["格罗玛尔潜水头盔"] = {
156344,
},
["格罗玛尔潜水服"] = {
156347,
156353,
},
["火山炸弹"] = {
156348,
156413,
},
["黑石榴弹"] = {
156357,
160996,
},
["恐轨车站"] = {
156363,
161181,
161287,
164736,
164739,
166293,
166324,
166328,
166329,
166583,
167027,
167030,
167042,
167044,
167045,
167046,
167591,
171568,
171756,
171774,
171941,
174940,
174941,
178417,
178494,
178745,
178746,
178747,
178799,
178800,
179033,
387282,
387287,
387366,
},
["Cosmetic"] = {
156365,
159522,
179296,
179300,
191722,
276983,
279498,
279592,
279594,
279601,
279602,
280326,
280597,
280925,
280998,
281040,
281348,
281401,
281421,
281434,
313317,
313328,
396723,
397075,
397492,
398071,
398072,
398073,
398236,
398251,
429361,
472404,
472405,
472411,
472412,
472413,
472414,
472415,
472418,
472419,
472420,
1215152,
1215638,
1215788,
1215851,
1216115,
1216128,
1216888,
1216889,
1223181,
1223185,
},
["鲜血旋风"] = {
156366,
},
["血腥风暴"] = {
156367,
164881,
164883,
},
["Thunderlord Outer Barrier Credit"] = {
156372,
},
["爆裂残片"] = {
156388,
156390,
160453,
},
["Cosmetic - Chains (Base -> Breath) - Breaks On Combat"] = {
156376,
},
["Exercise: Force Cast"] = {
156378,
},
["精华转移"] = {
156381,
366744,
366749,
},
["精元震荡"] = {
156387,
},
["Play Yuuri Scene"] = {
156394,
},
["Test Cup Visual"] = {
156397,
},
["钢铁回击"] = {
156398,
},
["补给室爆炸"] = {
156399,
},
["熔火炉渣"] = {
156400,
229394,
403040,
403043,
},
["布雷发射器"] = {
156407,
},
["横冲直撞"] = {
156427,
228431,
404677,
404679,
404685,
},
["Debug - Garrison - Create Townie, Alchemist"] = {
156431,
},
["Debug - Garrison - Create Object, Alchemist - Chair"] = {
156433,
},
["Debug - Garrison - Create Object, Alchemist - Use Standing"] = {
156434,
},
["Summon Darksting Venom Stalker"] = {
156435,
156911,
},
["Demolition Random"] = {
156440,
},
["Demolition Player"] = {
156441,
},
["Demolition Falloff"] = {
156442,
},
["Summon Darksting Venom"] = {
156443,
},
["暗刺毒蛛之网"] = {
156447,
},
["Bonechewer Ropes"] = {
156456,
156459,
156462,
156463,
},
["毁天灭地"] = {
156479,
},
["狂热视界"] = {
156461,
},
["毁灭共鸣"] = {
156467,
156469,
156639,
156734,
156799,
156800,
156923,
156941,
160342,
164074,
178410,
178413,
},
["Gorefiend Prison"] = {
156468,
},
["地狱火能量"] = {
156470,
},
["召唤奥术畸兽"] = {
164318,
},
["屠戮"] = {
156472,
156619,
175315,
175321,
202922,
212436,
244399,
245338,
245768,
245790,
246686,
246691,
252793,
252798,
306746,
309860,
329875,
329906,
356924,
356925,
365423,
387176,
387180,
454873,
456985,
458752,
459269,
459283,
1252539,
},
["Shockstart"] = {
156473,
156474,
},
["电磁触须"] = {
156482,
156483,
},
["延时攻城炸弹"] = {
156489,
159480,
159481,
159482,
162286,
174816,
},
["召唤噬骨长矛"] = {
156490,
},
["Create Reset Area Triggers"] = {
156492,
},
["噬骨长矛"] = {
156495,
},
["引力虚空"] = {
156499,
156502,
},
["Cosmetic Spear"] = {
156504,
},
["恐惧视像"] = {
156512,
},
["Despawn Illusions"] = {
156514,
},
["恶魔精华"] = {
156519,
159803,
221431,
221434,
229293,
236493,
},
["Animate Obliterator"] = {
156525,
},
["Send General Trigger 7"] = {
156526,
},
["Animate Obliterator 2"] = {
156528,
},
["Blaze Control"] = {
156532,
},
["Blaze Growth"] = {
156533,
},
["Boss Emote To Player"] = {
156536,
156557,
156558,
},
["Disabled"] = {
156538,
},
["黑暗之星"] = {
184540,
1225405,
1225473,
1226659,
1226660,
1248134,
1248137,
},
["Eject from Pale Gargantuan"] = {
156541,
},
["断脊背摔"] = {
156542,
156543,
156546,
156547,
156609,
156611,
156612,
156613,
156938,
156971,
},
["疾驰列车"] = {
156553,
176312,
176823,
},
["炼金师的大锅"] = {
156586,
167622,
},
["炼金催化剂"] = {
168042,
},
["Book Burned"] = {
156594,
},
["焚书"] = {
156595,
160016,
},
["Debug - Garrison - Create Townie, Laborer"] = {
156597,
},
["血红打击"] = {
156601,
},
["德拉诺炼金师"] = {
156608,
},
["Summon Hostile"] = {
156615,
},
["Squish Spiderling"] = {
156622,
},
["Deathweb Spiderling Aura"] = {
156623,
},
["链球"] = {
156638,
167049,
254966,
327863,
331014,
331165,
331170,
},
["烈焰炮"] = {
156642,
229352,
},
["攻城槌"] = {
156643,
156646,
},
["Rapid Fire Target Visual"] = {
156649,
},
["Darksting Venom Bite"] = {
156658,
},
["迸裂激流"] = {
156663,
156674,
156680,
156682,
158068,
158072,
158073,
158074,
421383,
},
["抗毒血清"] = {
156664,
},
["钢铁射击"] = {
156666,
156669,
167239,
167365,
168994,
172327,
174177,
174209,
176285,
},
["黑铁铠甲"] = {
156667,
},
["召唤希尔加"] = {
156668,
},
["召唤古鲁尔克"] = {
156670,
156697,
156700,
156703,
156865,
},
["6675"] = {
156675,
},
["元素箭"] = {
156677,
},
["Head Shot Bloody Explosion"] = {
156679,
},
["爆燃装置"] = {
156681,
156683,
156685,
156688,
},
["无熄之焰"] = {
298907,
},
["Helga Cosmetic"] = {
156690,
},
["Helga Leaves Cosmetic"] = {
156691,
},
["Force Player to Summon Helga"] = {
156693,
},
["Bombardment Tracking Quest Complete"] = {
156699,
},
["Alex Force Skybox Debug"] = {
156707,
},
["Thunderlord Middle Barrier Credit"] = {
156711,
},
["Thunderlord Inner Barrier Credit"] = {
156712,
},
["Give Item - Baby Rylak"] = {
156714,
},
["幼年双头飞龙"] = {
156715,
},
["炽焰之球锁定"] = {
156716,
156721,
},
["骨疽爆裂"] = {
313261,
323038,
},
["召唤附魔武器"] = {
156725,
161409,
163644,
174217,
},
["Ping Spear Stalker"] = {
156732,
},
["Chain - Baby Rylak"] = {
156735,
},
["\"Mole Machine, Go Home!\""] = {
156736,
},
["界外领域 -> 霜火岭(部落)"] = {
156737,
},
["界外领域 -> 影月谷(联盟)"] = {
156740,
},
["灼热飞羽"] = {
156742,
159382,
1253362,
1253527,
1253528,
},
["Character Upgrade Spell Tier"] = {
156747,
},
["Debug - Garrison - Push Need - 1-Shot, LumberJack - Store Log"] = {
156748,
},
["Debug - Garrison - Push Need - 1-Shot, LumberJack - Store Log - Self"] = {
156749,
},
["实验室爆炸"] = {
156760,
},
["召唤钢铁部落新兵"] = {
156761,
},
["防御射线"] = {
156771,
156786,
176565,
296139,
},
["传送到霜火岭"] = {
156773,
},
["传送到诅咒之地的黑暗之门"] = {
156774,
347354,
},
["收集灵魂碎片"] = {
156781,
},
["Debug - Garrison - Remove Need, LumberJack - Store Log - Self"] = {
156782,
},
["Podling Vignette Boss"] = {
156783,
},
["Garrison - Human Male - Carrying Lumber"] = {
156784,
},
["Obscured"] = {
156785,
160131,
},
["High Soulpriest Durem Visual"] = {
156787,
},
["Drain Soul Cosmetic"] = {
156792,
156862,
175502,
},
["战轮旋风"] = {
156793,
1252843,
1281396,
1281411,
1281786,
},
["召唤钢铁部落坦克"] = {
156795,
},
["Uncorrupted Spirit Visual"] = {
156797,
156798,
},
["范围内"] = {
156805,
197985,
205698,
235174,
243750,
},
["Cancel Summon Thrall, Drek'thar, Durotan"] = {
156820,
},
["炉渣坑"] = {
156826,
156827,
},
["Debug - Garrison - Create Townie, Jewelcrafter"] = {
156828,
},
["在水中"] = {
156830,
},
["Draenor Scaling Aura"] = {
156832,
},
["黑石尖刺"] = {
156834,
},
["腐化光束"] = {
156835,
159437,
229665,
362507,
},
["Disenchant Visual - Indefinite"] = {
156837,
},
["岩石吐息"] = {
163077,
330453,
346866,
374192,
408622,
413993,
413996,
414001,
414007,
414009,
},
["Debug - Garrison - Push Need - 1-Shot, Laborer - Store Stone - Self"] = {
156847,
},
["Debug - Garrison - Remove Need, Laborer - Store Stone - Self"] = {
156848,
},
["Sonic Channel"] = {
156849,
},
["Garrison - Human Male - Carrying Stone"] = {
156850,
},
["Demonic Circle Visual"] = {
156860,
},
["召唤尖叫的泰尔莫平民"] = {
156869,
},
["Apply Aura"] = {
156870,
156871,
156976,
205613,
205657,
205663,
205664,
205665,
205666,
205728,
},
["召唤瑞斯塔兰和护卫"] = {
156875,
},
["Script Effect"] = {
156876,
363876,
},
["黑石弹幕"] = {
156877,
156878,
156879,
159289,
173459,
173461,
},
["召唤考尔奇"] = {
156884,
},
["Tank Squish"] = {
156889,
},
["Aural Conjuration"] = {
156894,
},
["召唤瑞斯塔兰"] = {
156900,
},
["压力过载"] = {
156902,
},
["摩摩尔的闪光"] = {
156904,
},
["Ride Out: Summon Suit Actor Outro"] = {
156905,
},
["Create Murmur Pet"] = {
156906,
},
["Summon Guard 1"] = {
156907,
},
["Summon Guard 2"] = {
156908,
},
["信仰道标"] = {
1279303,
},
["Ride Out: Summon Thaelin Actor Outro"] = {
156912,
},
["Garrison - Human Male - Carrying Ingots"] = {
156915,
},
["Debug - Garrison - Push Need - 1-Shot, Mining - Store ingots - Self"] = {
156916,
},
["压力调节器"] = {
156918,
},
["灵魂屏障"] = {
235113,
235620,
235732,
235734,
},
["炉渣喷发"] = {
157029,
},
["Helga Entrance Tmer"] = {
156942,
},
["Create Shipment Test"] = {
156944,
},
["大型炉渣喷发"] = {
157032,
},
["Helga Mounts Gargatuan"] = {
156949,
156950,
},
["Garrison - LumberJack - Drop Lumber"] = {
156951,
},
["Helga Instant Kill Gargantuan"] = {
156952,
},
["Garrison - Create LumberPile"] = {
156953,
},
["复制地雷"] = {
156957,
},
["强固地雷"] = {
156958,
},
["偏移地雷"] = {
156959,
},
["普通地雷"] = {
156961,
},
["混乱之触"] = {
156967,
156968,
169028,
174754,
},
["Replication Visual"] = {
156977,
},
["Send General Trigger 333"] = {
156978,
156979,
},
["破碎大地符文"] = {
156980,
161807,
},
["Fortification Visual"] = {
156982,
},
["Displacement Visual"] = {
156983,
},
["图拉扬的裁决"] = {
156987,
},
["乌瑟尔之心"] = {
156988,
},
["莉亚德琳的公正"] = {
156989,
},
["玛尔拉德的真理"] = {
156990,
},
["破解封印"] = {
156992,
},
["召唤裂肠"] = {
156993,
},
["混乱波浪"] = {
157001,
157002,
177288,
177289,
217954,
248650,
},
["邪能洞穴"] = {
157003,
},
["Thunderlord Barricade Destroyed - Inner"] = {
157009,
},
["刺骨射击"] = {
157013,
},
["阳炎之怒"] = {
204842,
1236972,
},
["神圣光束"] = {
157030,
},
["Ride Out: The Suit's Rockets"] = {
157033,
},
["纳鲁之韧"] = {
157035,
},
["纳鲁之速"] = {
157038,
},
["恶魔飞跃"] = {
157039,
157040,
157041,
179936,
185512,
185515,
190011,
190012,
190042,
},
["圣光救赎"] = {
157047,
157128,
200421,
200423,
211426,
461578,
},
["最终审判"] = {
315822,
315825,
315828,
},
["雷霆轰击"] = {
157054,
157055,
162355,
435222,
435607,
435615,
436793,
},
["纠缠之地符文"] = {
157056,
157061,
157212,
},
["纠缠之地"] = {
157062,
157063,
157064,
157065,
160957,
161163,
},
["Wormhole 01"] = {
157074,
},
["Wind Ramp F"] = {
157075,
},
["Wormhole 02"] = {
157079,
},
["Wormhole 03"] = {
157080,
},
["Wind Ramp G"] = {
157082,
},
["Wind Ramp H"] = {
157083,
},
["Wind Ramp I"] = {
157084,
},
["Wind Ramp J"] = {
157085,
},
["Wind Ramp K"] = {
157086,
},
["Wind Ramp N"] = {
157087,
},
["Wind Ramp O"] = {
157088,
},
["Wind Ramp P"] = {
157089,
},
["Wind Ramp Q"] = {
157090,
},
["Wind Ramp S"] = {
157091,
},
["Wind Ramp U"] = {
157092,
},
["Wind Ramp V"] = {
157093,
},
["Wormhole 04"] = {
157104,
},
["Wormhole 05"] = {
157105,
},
["Wormhole 06"] = {
157106,
},
["Wormhole 07"] = {
157107,
},
["Wormhole 08"] = {
157108,
},
["Wormhole 09"] = {
157109,
},
["Wormhole 10"] = {
157110,
},
["Wormhole 11"] = {
157111,
},
["Wormhole 12"] = {
157112,
},
["Wormhole 13"] = {
157113,
},
["Wormhole 14"] = {
157115,
},
["Wormhole 15"] = {
157116,
},
["Wormhole 16"] = {
157117,
},
["Phase Transition Teleport"] = {
157119,
157123,
},
["Savage Vengeance Accepted"] = {
157130,
},
["最近刚刚获得圣光的救赎"] = {
157131,
},
["折脊碎椎"] = {
157139,
},
["Launch Fall of Shan Bu Finale Scenario"] = {
157140,
},
["Debug - Garrison - Create Townie, dog"] = {
157155,
},
["Wormhole Teleport"] = {
157157,
157186,
157187,
157189,
157190,
157192,
},
["Drill Engine A Death"] = {
157162,
},
["Drill Engine B Death"] = {
157164,
},
["Class Specific Res"] = {
157175,
},
["虚空之握"] = {
310246,
310247,
313280,
313291,
1233794,
1233797,
1234560,
1242623,
1250054,
},
["Garrison - Farm - Fear Varmints"] = {
157185,
},
["Burn Them Down Accepted"] = {
157195,
},
["缅怀一位逝去的传奇人物"] = {
157201,
},
["Debug - Garrison - Suppress Advert - Dogs Chase Me"] = {
157205,
},
["召唤秃鹰"] = {
157213,
160824,
},
["好勇斗狠"] = {
157224,
157658,
},
["枭兽狂怒"] = {
157228,
},
["虚空壳壁"] = {
430748,
445262,
1264148,
1271770,
},
["召唤游侠阿瑞菲奥"] = {
157236,
},
["Thunderlord Barricade Destroyed - Middle"] = {
157237,
},
["Thunderlord Barricade Destroyed - Outer"] = {
157238,
},
["复制因子"] = {
157249,
},
["遗忘之怒"] = {
157251,
},
["铁砧之歌"] = {
173709,
176458,
},
["Aura Purple Short"] = {
157262,
},
["位面控制者"] = {
157263,
},
["不稳定的畸体"] = {
157265,
158503,
158512,
159158,
159159,
161376,
161377,
161378,
161380,
161381,
161382,
},
["Vigilant Submerge State"] = {
157266,
},
["吞噬猎物"] = {
157285,
162636,
},
["Cosmetic - Evil Teleport Visual Only (Spawn)"] = {
157315,
},
["Force Nova"] = {
157320,
},
["拉里妮的祝福"] = {
157321,
},
["奥能新星：强固"] = {
157323,
164253,
},
["召唤拉里妮"] = {
157324,
157456,
},
["奥能新星"] = {
157325,
164227,
},
["腐化仪式"] = {
157326,
157419,
159439,
},
["Break the Seals - Abandon"] = {
157329,
},
["亵渎之魂"] = {
157330,
},
["奥能新星：复制"] = {
164254,
},
["恐惧冲击"] = {
157360,
223506,
},
["滚翻控制"] = {
157361,
},
["炽烈尾迹"] = {
157364,
},
["虚空之怒"] = {
245647,
1226976,
1227018,
1227730,
1231581,
1232154,
1232435,
1232436,
1232885,
1236802,
1244976,
1266992,
},
["风暴怒火"] = {
1239375,
},
["库拉特"] = {
157385,
},
["斥候的信号"] = {
157386,
158374,
},
["猎手的信号"] = {
157387,
158375,
},
["屠夫的信号"] = {
157388,
158377,
},
["督军的信号"] = {
157390,
158378,
},
["Launch NPC Pet Battle"] = {
157417,
},
["毒影之颅"] = {
157418,
},
["Ping Back"] = {
157423,
219103,
},
["Magma Crawler Squish"] = {
157429,
},
["踩踏熔火爬行者"] = {
157430,
},
["Cosmetic Phase 3132"] = {
157463,
},
["血槌暗影界"] = {
157509,
157511,
},
["Holy Cast"] = {
157518,
},
["Garrison Test Creature Spell 2"] = {
157519,
},
["Garrison Test Creature Spell 3"] = {
157520,
},
["Garrison Test Creature Spell 4"] = {
157521,
},
["Garrison Test Creature Spell 5"] = {
157522,
},
["Garrison Test Creature Spell 6"] = {
157523,
},
["Kill Credit / Aura"] = {
157524,
164814,
},
["虚空之盾图腾"] = {
157526,
},
["Tracking Quest: Blook"] = {
157539,
},
["Cancel Aura - Demon Creator"] = {
157540,
},
["Cosmetic Phase - Blook"] = {
157541,
},
["Debug - Garrison - Push Advert - Conga"] = {
157544,
},
["扫描光束"] = {
157545,
232159,
286700,
310985,
311299,
},
["Summon Sentry Bunny"] = {
157546,
232157,
232166,
232167,
232168,
232172,
232191,
232409,
232416,
232423,
232446,
232447,
232465,
286697,
286707,
291921,
310983,
311297,
},
["Summon Gazlowe Actor"] = {
157550,
},
["归于尘土"] = {
157554,
157555,
358948,
},
["屏气凝神"] = {
157558,
285272,
},
["召唤钟摆的旋翼机"] = {
157566,
},
["Test multistrike Buff"] = {
157574,
},
["Test crit Buff"] = {
157575,
},
["Test haste Buff"] = {
157577,
},
["Test mastery Buff"] = {
157579,
},
["Test Versatility Buff"] = {
157580,
167104,
},
["Test armor Buff"] = {
157587,
},
["NLC Script Test"] = {
157591,
},
["Bug 383622 - No Apply Aura Root"] = {
157596,
},
["Bug 383622 - Bug? What bug?"] = {
157597,
},
["Drill Clutch A Open"] = {
157600,
},
["Drill Clutch B Close"] = {
157602,
},
["被发现！"] = {
157623,
232158,
245310,
310992,
311300,
321738,
1243857,
},
["召唤图拉妮和麦拉"] = {
157626,
},
["虚空射线"] = {
157628,
157638,
468720,
1249003,
},
["Ping Void Claw"] = {
157635,
},
["烟火之术"] = {
157642,
157644,
1215776,
},
["The Search for...: Slaves - On Gossip"] = {
157690,
},
["奴隶信息"] = {
157691,
157692,
157693,
157694,
157706,
},
["General Trigger 99"] = {
157710,
255576,
275120,
},
["Debug - Garrison - Impose Need, Conga"] = {
157720,
},
["At Arms"] = {
157739,
173331,
},
["召唤图拉妮和纳姆恩"] = {
157746,
},
["Debug - Garrison - Restore Needs"] = {
157806,
},
["Replication Power Up Visual"] = {
157820,
},
["召唤斯耐普"] = {
157827,
},
["飞虎龟"] = {
157829,
},
["通缉：毁灭者戈特玛什"] = {
157833,
157835,
},
["悬赏：戈隆多的赏金"] = {
157834,
157836,
},
["Shoulder Charge Visual"] = {
157844,
157845,
},
["Debug - Garrison - Report ClockHour worldstate test"] = {
157850,
},
["炮击模式：阿尔法"] = {
157854,
},
["虚空绽放"] = {
157855,
171901,
},
["召唤虚空裂片"] = {
157866,
466074,
},
["Owynn Stand"] = {
157869,
},
["Burned Cancel"] = {
157871,
},
["Debug - Garrison - Create Object, Seat - Inn"] = {
157873,
},
["Fly - !INTERNAL!"] = {
157875,
},
["Mod Aura Vision - Quest Zone-Specific 1"] = {
157881,
163469,
172458,
209198,
250328,
250332,
},
["Adam Test Missile"] = {
157883,
},
["从钢铁部落酒杯中喝酒"] = {
157885,
},
["炮击模式：欧米茄"] = {
157886,
},
["Fel Chain to Neck"] = {
157887,
},
["召唤老鼠攻击"] = {
157888,
},
["Snowy Submerged Mode"] = {
157889,
},
["Fel Chain to Right Hand"] = {
157890,
},
["Fel Chain to Left Hand"] = {
157891,
},
["Fel Chain to Right Foot"] = {
157892,
},
["Fel Chain to Left Foot"] = {
157893,
},
["雷克萨的鸟"] = {
157911,
},
["追随者：暗影猎手莱拉"] = {
157914,
},
["驱魔"] = {
157915,
1288189,
},
["蜂拥"] = {
157920,
157936,
214450,
214456,
225202,
318452,
446272,
1266549,
1266553,
},
["跳跺"] = {
157922,
157923,
157925,
157926,
161906,
},
["Summon Owynn Graddock (Seeking The Truth)"] = {
157930,
},
["腐化能量束"] = {
232162,
},
["欧文"] = {
157935,
},
["Cosmetic - Smoke / Spark"] = {
157937,
},
["回旋飞斧"] = {
157949,
219166,
219193,
266191,
266192,
429411,
429413,
},
["浸血觅心者"] = {
157950,
158008,
158009,
158010,
},
["攻击倾向"] = {
157951,
},
["独眼魔克星"] = {
157954,
},
["召唤希萨莉"] = {
157955,
170311,
238701,
239120,
239203,
},
["召唤爱伦"] = {
157956,
171509,
},
["Maker's Mark: Credit Check"] = {
157958,
},
["Kill Credit 001"] = {
157963,
},
["复制能量"] = {
157964,
166389,
},
["Cosmetic - Druid Morph Impact"] = {
157966,
},
["动荡魔法"] = {
1234412,
},
["站起来吞噬肉"] = {
157989,
},
["站起来啃骨头"] = {
157990,
},
["Goren Dig"] = {
157991,
},
["Goren Eat Rock"] = {
157992,
},
["Earthquake Impact With Sound (Players Only)"] = {
157994,
},
["Debug - Garrison - Push Advert - NPC Banter (Self)"] = {
157996,
},
["磨魂者"] = {
157999,
163157,
176585,
176601,
},
["Soulgrinder Death Beam"] = {
158000,
},
["损坏的坦克"] = {
158002,
},
["召唤小双头飞龙"] = {
158003,
},
["Centipede Snow Burrow"] = {
158004,
159282,
},
["放置黑铁地雷"] = {
158005,
},
["偏移能量"] = {
158013,
},
["狂暴倾向"] = {
158016,
},
["野蛮倾向"] = {
158017,
},
["Marked for Death Clear"] = {
158021,
},
["强击"] = {
158024,
310330,
},
["致衰咆哮"] = {
158026,
158057,
357233,
},
["光环"] = {
158030,
1231439,
},
["安全着陆"] = {
158032,
232856,
338335,
},
["Stone Cosmetic"] = {
158041,
167302,
167537,
168337,
},
["收集高格里克之心"] = {
158042,
},
["Orcs Pulled into the Ground"] = {
158043,
},
["蔽目扬尘"] = {
158045,
158046,
308966,
330405,
},
["驱散所有"] = {
158047,
160208,
},
["Garrison - Banter with Target"] = {
158048,
},
["塔布羊之赐"] = {
158050,
158056,
158058,
158059,
},
["Auchindoun Teleporter"] = {
158055,
},
["狂热牺牲"] = {
158060,
209906,
1250957,
},
["Summon Rylak Taxi/Scene"] = {
158062,
},
["召唤加兹鲁维守护者"] = {
158064,
},
["Maintain Summon: Gazlowe Guardian"] = {
158065,
},
["Carrying an Egg"] = {
158066,
},
["Summon Rylak Taxi"] = {
158077,
},
["晶化鲜血"] = {
158080,
},
["_JKL GlobalScriptFunctionsTest"] = {
158081,
},
["坚韧不拔"] = {
158082,
306272,
},
["穿刺突击"] = {
158085,
165328,
165731,
165732,
165733,
166982,
323752,
336029,
387965,
421400,
},
["旋转飞轮"] = {
158086,
158088,
},
["Corpse Phase"] = {
158092,
},
["震荡怒吼"] = {
158093,
158102,
162232,
162256,
162259,
183455,
302398,
304646,
321240,
1315273,
},
["Summon Owynn Graddock (The Shadow Gate)"] = {
158096,
},
["闪电飞轮"] = {
158099,
158100,
158105,
158107,
},
["回旋斩"] = {
158101,
},
["闪电云雾"] = {
158115,
158116,
},
["Felbreaker Chains"] = {
158109,
158121,
158122,
158123,
159000,
},
["火箭弹射"] = {
158113,
283038,
1217190,
},
["电锁飞轮"] = {
158114,
158117,
158118,
},
["撕裂漩涡"] = {
158128,
},
["石泉符文"] = {
158130,
158135,
158137,
158138,
158169,
158170,
158173,
161886,
161892,
161909,
162382,
170469,
},
["飞轮"] = {
158142,
158143,
166998,
259391,
259396,
259398,
260420,
267605,
267617,
267666,
375891,
375892,
375893,
375894,
474289,
474291,
474301,
474302,
},
["Chain - Infant Rylak"] = {
158145,
},
["钢铁部落引擎控制阀"] = {
158147,
},
["飞轮狂舞"] = {
158149,
},
["角刺猛击"] = {
158150,
162672,
329563,
},
["Kill Credit - Shadowmoon Valley 6.0 - Darktide Roost - Free Rylak (JP3)"] = {
158152,
},
["震慑"] = {
158158,
158189,
161595,
198557,
},
["万花筒"] = {
158160,
158161,
158163,
158167,
},
["Gazlowe Throws Fuel to Thaelin"] = {
158164,
},
["耳膜穿刺"] = {
158166,
},
["Debug - Garrison - Suppress Advert - Banter (self)"] = {
158174,
},
["Kaleidescope"] = {
158178,
158179,
158180,
158181,
158182,
160038,
},
["投掷补给"] = {
387873,
},
["Glow"] = {
158192,
},
["残暴猛击"] = {
158193,
174478,
200424,
200425,
1298900,
1298901,
},
["Carry Supply Crate"] = {
158196,
},
["完成仪式"] = {
173002,
213417,
235035,
298723,
332827,
},
["复仇倾向"] = {
158203,
},
["Blaze"] = {
158206,
162482,
162901,
},
["霜狼补给"] = {
158211,
},
["山谷之唤"] = {
158215,
158217,
},
["Of Wolves and Warriors"] = {
158228,
},
["Of Wolves and Warriors - Clean Up"] = {
158229,
},
["集束炸弹"] = {
158240,
158243,
158266,
158271,
158272,
166080,
177546,
213974,
244439,
244464,
},
["投掷集束炸弹"] = {
158244,
158265,
166077,
166078,
172572,
},
["沸腾血液"] = {
158247,
213049,
227683,
227684,
227685,
227686,
227687,
239304,
239305,
299992,
},
["Garrison - Guard - Hold Ready Pose"] = {
158248,
},
["Scene: Rocket Chicken Carries Cog"] = {
158249,
},
["Debug - Garrison - Face Your Opposite Direction, object Target"] = {
158250,
},
["Gear Check"] = {
158251,
},
["装备护甲"] = {
158258,
},
["Geared Up"] = {
158264,
},
["Ride Spell"] = {
158269,
348125,
},
["吞噬元素"] = {
158276,
158288,
160694,
177951,
259999,
},
["RP Theater - Prop - House"] = {
158281,
},
["Scene: Rocket Chicken Carries Carbonfrost Flamecore"] = {
158283,
},
["RP Theater - Prop - Tree"] = {
158284,
},
["Scene: Rocket Chicken Carries Condensed Geyser Gas"] = {
158289,
},
["碎甲猛击"] = {
158301,
176727,
176728,
186974,
217238,
232209,
232210,
277273,
306377,
335097,
335098,
335100,
342395,
347221,
396752,
423431,
423432,
430113,
1215563,
1270646,
1299117,
1299144,
},
["惊骇冲击"] = {
158302,
},
["Reverse Cast Ride Beastbreaker"] = {
158303,
},
["护犊心切"] = {
158304,
214464,
},
["RP Theater - Chimney Smoke"] = {
158306,
},
["Ping Nearby Elekk"] = {
158308,
},
["RP Theater - Prop - Bush"] = {
158310,
},
["Suicidal Fixation"] = {
158311,
158422,
158427,
158451,
},
["RP Theater - Prop - Balcony"] = {
158312,
},
["rp theater - Make Prop Driver Emote - Talk"] = {
158313,
},
["rp theater - Make Prop Driver Emote - Exclaim"] = {
158314,
},
["暗影猎杀"] = {
158315,
201595,
},
["Scene: Mole Machine Ride"] = {
158317,
},
["暗影猎杀：处决"] = {
158321,
},
["Frosty Reckoning"] = {
158324,
},
["召唤欧文·加多克"] = {
158325,
158925,
},
["Spawn Attackers"] = {
158326,
158327,
158672,
158673,
180521,
180522,
},
["召唤奥兰娜·浓眉"] = {
158328,
158926,
},
["Lumber Collected"] = {
158329,
},
["迷神手雷"] = {
158330,
158470,
158471,
},
["跳电"] = {
298671,
},
["霰弹"] = {
158339,
},
["疯狂之魂"] = {
158344,
},
["护盾消失"] = {
158345,
},
["Summon Wave Event 001"] = {
158346,
},
["Lumberjack Test Phase Terrain Aura"] = {
158347,
},
["Wave Event Interaction Aura"] = {
158348,
},
["滑溜溜的苔藓"] = {
158351,
159169,
163347,
164637,
165495,
173229,
173272,
173274,
},
["钢铁爆弹"] = {
158353,
163496,
163497,
170514,
},
["Summon Wave Event - Rylak Rider Boss"] = {
158354,
},
["Equip Lava Thrower"] = {
158363,
},
["Summon Wraith"] = {
158368,
},
["毒气之云"] = {
158369,
238445,
241804,
},
["雷神狩猎号角"] = {
158370,
},
["Temporal Distortion"] = {
158372,
158382,
},
["Temporal Dispell"] = {
158379,
},
["暴捶"] = {
158381,
258195,
262369,
262371,
264921,
264923,
280031,
316906,
338357,
340070,
340130,
355541,
388933,
434705,
463206,
1307099,
},
["Pulsing Battery Despawn"] = {
158383,
158384,
},
["钢铁之缚"] = {
158388,
158393,
},
["钢铁之缚召唤"] = {
158389,
158391,
},
["钢铁之缚瞬杀"] = {
158390,
},
["Iron Binding Visual"] = {
158394,
158399,
158400,
},
["Shadow Gate Teleport"] = {
158396,
},
["Garrison - Guard - Hold Ready Pose - Bow"] = {
158401,
},
["Shadow Gate Closed"] = {
158403,
},
["Darkspears"] = {
158404,
},
["Client Scene Teleport"] = {
158406,
178093,
},
["Summon Rylak Wave 001"] = {
158426,
},
["Despawn Gas Cloud"] = {
158428,
},
["Risen Spirit Despawn"] = {
158430,
},
["眩目闪光"] = {
158431,
167954,
239232,
},
["Temporal Distortion 2"] = {
158432,
},
["阳光普照"] = {
158433,
},
["日光区域"] = {
158438,
158439,
158440,
160281,
160935,
163330,
},
["水晶冲击"] = {
158443,
243690,
},
["Attack Unit"] = {
158446,
},
["极度绝望"] = {
158458,
158460,
},
["Void Horror Cosmetic"] = {
158462,
},
["Summon Thunderlord Rylak"] = {
158463,
},
["Summon Rylak Wave 002"] = {
158466,
},
["Summon Rylak Wave 003"] = {
158469,
},
["短暂失明"] = {
158472,
},
["Actor Dialogue"] = {
158473,
162803,
169873,
},
["Tracking Aura"] = {
158475,
159130,
161421,
331513,
353283,
},
["Tracking Aura Remove"] = {
158479,
161424,
},
["局部风暴"] = {
158480,
158492,
174770,
},
["Orlana Event Complete"] = {
158482,
181993,
},
["地精热土豆"] = {
158494,
},
["空气漩涡"] = {
158485,
},
["地精热土豆扔偏"] = {
158489,
158510,
},
["地精健美师"] = {
158491,
},
["腾跃重碾"] = {
158493,
158499,
158813,
},
["跳跃碾压"] = {
158502,
158811,
158812,
278703,
278705,
1257840,
1257841,
},
["蜻蜓伏击者"] = {
158511,
},
["Play Client-Side Scene: Flight to Wor'gol"] = {
158513,
},
["Spirit Fade"] = {
158514,
},
["革制沙滩球"] = {
158555,
158562,
},
["暗影仪式"] = {
158516,
158517,
158518,
158524,
164683,
269067,
269076,
269078,
269079,
269081,
425172,
435471,
1238244,
},
["双重猛击"] = {
158521,
164218,
167198,
},
["Vertical Tree Chop"] = {
158523,
},
["北极熊惊喜"] = {
158525,
158527,
158529,
158604,
},
["剧毒之击"] = {
158528,
158532,
},
["伏击蜻蜓"] = {
158545,
},
["The Totems that Bind - Gossip"] = {
158536,
},
["The Totems that Bind - Accept"] = {
158538,
},
["Mind Controller (Visual)"] = {
158539,
},
["飞羽"] = {
158540,
158542,
158564,
158567,
},
["极地饕餮"] = {
158541,
},
["Garrison - Attack - Leadership (Reinforcements) Bar - Horde"] = {
158543,
},
["Ping Dranei"] = {
158544,
},
["毁灭震波"] = {
158547,
},
["暗影庇护"] = {
158550,
},
["Scene: Rocket Chicken Ride Out"] = {
158554,
},
["踢脸"] = {
158563,
306399,
433539,
1270770,
},
["Holy Beam"] = {
158565,
313569,
},
["飞锤"] = {
158566,
460298,
460303,
460304,
},
["Garrison Lumberjack Test - Carrying Lumber"] = {
158568,
},
["Cosmetic: Arcane Siphon"] = {
158569,
},
["Garrison - Attack - Enemies Killed - Remove Power Bar"] = {
158577,
},
["圣光"] = {
158578,
158579,
158580,
160826,
419658,
},
["束缚熔岩元素"] = {
158586,
},
["光芒四射"] = {
158589,
167167,
168967,
168968,
185003,
185013,
453864,
1246136,
1263762,
1267097,
1267110,
},
["奥术闪电箭"] = {
158592,
},
["Dominator Blast Timing Aura"] = {
158598,
},
["安装炮台"] = {
158599,
159585,
},
["主炮轰击"] = {
158602,
},
["混沌标记"] = {
164161,
},
["Electric Zap"] = {
158606,
171176,
},
["Test - Larry's Prod"] = {
158613,
},
["纠缠锁链"] = {
158615,
158616,
158618,
},
["拘禁"] = {
374638,
374655,
388523,
389080,
},
["End Intermission"] = {
158622,
},
["Void Horror Cosmetic Summon"] = {
158627,
},
["Test Garrison - Strike (Pierce Anim)"] = {
158629,
},
["Timber! [DNT]"] = {
158630,
},
["All is Revealed: Replay Scene"] = {
158633,
},
["混沌之球"] = {
158639,
160447,
178415,
223036,
},
["Dominator Turret Death Visual"] = {
158640,
},
["Scene: Mole Machine Ride Out"] = {
158645,
},
["驾驶拖链"] = {
158646,
},
["被束缚的元素"] = {
158654,
},
["酸性脓包"] = {
158655,
},
["未准备就绪"] = {
158656,
},
["Debug - Garrison - Test Push Advert"] = {
158663,
},
["督军之矛"] = {
158667,
},
["Void Slave Cosmetic"] = {
158668,
},
["Summon Rat Guardian"] = {
158670,
},
["寄生海星"] = {
158671,
},
["Summon Rat Guardian 02"] = {
158674,
},
["Multiple Spells - Rat Guardians"] = {
158675,
},
["Prelude"] = {
158676,
},
["Garrison - Attack - Stage 2 - Enemies Killed (Send Event)"] = {
158677,
},
["Add Enemy Killed"] = {
158678,
},
["Reset"] = {
158679,
235742,
261064,
},
["Summon Wolf Guardian"] = {
158687,
},
["Multiple Spells - Wolf Guardians"] = {
158688,
},
["暗影地带"] = {
158704,
158848,
158852,
183162,
190818,
},
["Summon Spirit 001"] = {
158715,
},
["德拉诺附魔"] = {
158717,
264469,
264470,
},
["召唤暗影雕像"] = {
158719,
158728,
158853,
158854,
},
["End Ship Phase"] = {
158724,
},
["在船上"] = {
158726,
246946,
246948,
247247,
270719,
276918,
},
["无畏毁灭"] = {
158730,
178845,
178853,
},
["堕落之血光环"] = {
158731,
},
["时空扰动就在附近"] = {
158736,
},
["德拉诺锻造"] = {
158738,
263009,
264444,
264445,
},
["德拉诺工程学"] = {
158740,
264487,
264488,
},
["德拉诺急救"] = {
158742,
},
["德拉诺钓鱼"] = {
158744,
271664,
271665,
},
["德拉诺草药学"] = {
158746,
265830,
},
["德拉诺铭文"] = {
158749,
264504,
264505,
},
["德拉诺珠宝加工"] = {
158751,
264544,
264545,
},
["德拉诺制皮"] = {
158753,
264588,
264589,
},
["德拉诺采矿"] = {
158755,
265848,
},
["德拉诺剥皮"] = {
158757,
265866,
},
["德拉诺裁缝"] = {
158759,
264626,
264627,
},
["德拉诺考古学"] = {
158763,
},
["德拉诺烹饪"] = {
158766,
264642,
264643,
},
["Frozen Treasure Initiate"] = {
158767,
},
["Velen Cancels Grip of Death"] = {
158787,
},
["追随者：大法师瓦格斯的影像"] = {
158791,
},
["古尔丹之赐"] = {
158799,
},
["Soul Reaped"] = {
158800,
158974,
},
["Wolf Shled: Rope to Left Side"] = {
158814,
},
["Wolf Shled: Rope to Right Side"] = {
158815,
},
["Summon Spirit 000"] = {
158817,
},
["召唤奇娅娜"] = {
158818,
},
["Ice Fury Death Visual"] = {
158820,
},
["Ice Block Shatters Visual"] = {
158822,
},
["发光的炉石"] = {
158825,
171258,
171259,
171324,
171325,
171326,
},
["Ice Block Start Visual"] = {
158826,
},
["Ping Ner'zhul"] = {
158829,
},
["黑暗之心"] = {
158830,
158844,
158845,
158846,
},
["Wizard Ping Velen"] = {
158832,
},
["Wizard Ping Ner'zhul"] = {
158833,
},
["Summon Wizards Duel Target"] = {
158835,
},
["Warm Up Frostfire Finale Scenario"] = {
158837,
},
["Holy Shackles"] = {
158838,
},
["Rainstorm"] = {
158839,
},
["Ner'zhul beam"] = {
158840,
},
["Velen beam"] = {
158841,
},
["Shamanstone Visual Effect"] = {
158842,
},
["Garrison Event"] = {
158843,
},
["Mod Aura Vision - Quest Zone-Specific 2"] = {
158847,
159198,
364316,
},
["Owynn Visual/Pause Aura"] = {
158858,
},
["速效止毒"] = {
158869,
158870,
},
["Utility Belt Visual Male"] = {
158875,
},
["摧毁烤炉"] = {
158888,
},
["召唤尼莎"] = {
158921,
258266,
309503,
},
["Force Demon Creator to Ride Haratha"] = {
158922,
},
["召唤曼杜尔"] = {
158930,
},
["召唤埃兰德拉"] = {
158932,
},
["召唤水晶"] = {
158933,
165618,
195344,
},
["时空对接"] = {
158935,
176849,
},
["召唤凯尔娜拉"] = {
158937,
},
["Orlana Casting Visual"] = {
158941,
},
["Borgal's Totem Active Visual"] = {
158944,
},
["奖励成就"] = {
158945,
},
["没你的增益！"] = {
158946,
},
["熵能冲击"] = {
158947,
165103,
296902,
296904,
296905,
314345,
},
["压酒人的压榨挑战"] = {
158948,
},
["Garrison - Event - Attack - Torch - Building Burning"] = {
158949,
},
["深渊裂隙"] = {
158952,
158978,
},
["排队等待绿石村场景战役"] = {
158957,
},
["排队等待盎迦猴岛场景战役"] = {
158958,
},
["排队等待遗忘之王古墓场景战役"] = {
158959,
},
["排队等待破军比武场场景战役"] = {
158960,
},
["排队等待酝酿风暴场景战役"] = {
158961,
},
["排队等待突袭扎尼维斯场景战役"] = {
158962,
442479,
442480,
},
["排队等待酿月祭场景战役"] = {
158963,
},
["排队等待塞拉摩的沦陷场景战役"] = {
158964,
442469,
442471,
},
["排队等待黑暗中的匕首场景战役"] = {
158965,
442470,
442472,
},
["排队等待公海激战场景战役"] = {
158966,
442475,
442476,
},
["排队等待雄狮港场景战役"] = {
158967,
},
["排队等待统御岗哨场景战役"] = {
158968,
},
["排队等待王者的耐心场景战役"] = {
158969,
},
["排队等待雪山血战场景战役"] = {
158970,
},
["排队等待潘达利亚的黑暗之心场景战役"] = {
158971,
},
["排队等待怒焰之谜场景战役"] = {
158972,
},
["Summon Unmanned Iron Shredder 001"] = {
158975,
},
["Hover Ogre Mage w. Staff"] = {
158976,
},
["暗影邪能爆发"] = {
158977,
},
["Box Art Pose"] = {
158979,
},
["召唤波加尔·毁灭之拳"] = {
158980,
},
["To Capture Gul'dan: Portal to Throm'var"] = {
158981,
},
["腐甲之噬"] = {
205113,
432549,
},
["Dark Portal: Run In"] = {
158983,
},
["Dark Portal: Run Through"] = {
158984,
},
["Dark Portal: Run Away"] = {
158985,
},
["[DND] Warlord Zaela Dread Eye Visual"] = {
158990,
},
["To Capture Gul'dan: Quest Complete - Play Scene"] = {
158991,
},
["Blue Beam"] = {
250475,
},
["Fire Pillar Knockback"] = {
158994,
},
["Gul'dan's Dome Visual"] = {
158995,
164512,
},
["Summon Unmanned Iron Shredder 002"] = {
158996,
},
["翻滚冲锋"] = {
158997,
158998,
167508,
167510,
328859,
328860,
},
["Kill Credit 002"] = {
159003,
},
["Kaleidescope B"] = {
159010,
159011,
159012,
159013,
159014,
},
["毁灭冲锋"] = {
159015,
159025,
159027,
160244,
160245,
160246,
163236,
175920,
175924,
262493,
262500,
262506,
299212,
302221,
302223,
302232,
302236,
447128,
447130,
447148,
447172,
447177,
465006,
465011,
},
["Debug - Garrison - Push Need - 1-Shot, Gather Water"] = {
159020,
},
["魔典：恶魔奴役"] = {
159021,
},
["魔典：恶魔牺牲"] = {
159024,
},
["庇护之盾"] = {
159026,
},
["怒劈斩"] = {
159035,
},
["Cast Multiple Spells"] = {
159038,
159039,
},
["布加站立"] = {
159042,
},
["排队等待公海激战场景战役（英雄难度）"] = {
159047,
442477,
442478,
},
["排队等待潘达利亚的黑暗之心场景战役（英雄难度）"] = {
159048,
},
["排队等待怒焰之谜场景战役（英雄难度）"] = {
159049,
},
["排队等待雪山血战场景战役（英雄难度）"] = {
159050,
},
["排队等待酝酿风暴场景战役（英雄难度）"] = {
159051,
},
["排队等待遗忘之王古墓场景战役（英雄难度）"] = {
159052,
},
["Utility Belt"] = {
159057,
},
["Utility Belt Visual Female"] = {
159058,
},
["Garrison - Event - Roll Random Event, Stage 2"] = {
159059,
},
["布加"] = {
159060,
},
["纠缠藤蔓"] = {
207908,
},
["Summon Shadow Hunter Bwu'ja (Seeking The Truth)"] = {
159067,
},
["Kargath Trigger"] = {
159070,
159073,
},
["Garrison - Event - Clear Random Event Worldstates"] = {
159071,
},
["Cosmetic Corrutped Growth"] = {
159072,
},
["Spider Field"] = {
159076,
159181,
},
["Garrison - Event - Attack - Place Bomb"] = {
159077,
},
["Shoot Picker"] = {
159084,
},
["Loading Chain Visual"] = {
159086,
},
["爆炎弹"] = {
159090,
},
["迫击炮弹"] = {
159092,
},
["Cosmetic Aura"] = {
159095,
165942,
167079,
180047,
257568,
303973,
425743,
427101,
468738,
},
["Oglom the Arm: Steam from Forge"] = {
159099,
},
["共鸣碎片"] = {
159106,
159108,
163696,
163699,
},
["酸脊"] = {
159118,
},
["酸脊毒浆"] = {
159119,
159121,
},
["Projected  Texture Test Bug - EP"] = {
159120,
},
["Summon Bwu'ja (The Shadow Gate)"] = {
159122,
},
["啼哭"] = {
159124,
},
["Eastern Cage Scene"] = {
159126,
},
["Southern Cage Scene"] = {
159127,
},
["召唤布加"] = {
159132,
159143,
243356,
243615,
251185,
},
["斧击"] = {
159137,
},
["Rocketpack"] = {
159147,
},
["Garrison - Event - Roll Random Event, Stage 1"] = {
159149,
},
["Garrison - Event - Roll Random Event, Stage 3"] = {
159150,
},
["雷克萨斧击"] = {
159152,
},
["Bloody Explosion (No Vertex Color)"] = {
159155,
},
["奥术旋风"] = {
159157,
159162,
161335,
162343,
167003,
167005,
329874,
},
["Phase Transition Safe Fall"] = {
159160,
161359,
},
["流血的双头飞龙"] = {
159161,
},
["Mastery: Primal Tenacity"] = {
159164,
},
["掉落"] = {
159165,
159166,
205515,
210728,
210729,
267343,
289548,
346202,
372454,
},
["拆除炸药"] = {
159168,
159174,
},
["大餐！"] = {
159170,
},
["Blood Bowl Scene"] = {
159176,
},
["Rooftop Hatchet Scene"] = {
159177,
},
["召唤受伤的双头飞龙"] = {
159185,
},
["喂食雏鸦"] = {
159186,
},
["Cosmetic - Quench Blade"] = {
159187,
},
["Garrison - Event - Attack - Under Attack Icon"] = {
159189,
},
["帕奇维克"] = {
159190,
},
["Summon Rexxar Summon 001"] = {
159191,
},
["Khadgar Transform"] = {
159196,
},
["Mod Aura Vision - Quest Zone-Specific 02"] = {
159197,
160008,
},
["Ghost Image Cosmetic"] = {
159209,
170301,
216360,
},
["Garrison - Event - Attack - Bomb Exploded"] = {
159210,
},
["困兽犹斗"] = {
159213,
160135,
174838,
177815,
},
["阳炎风暴"] = {
159215,
159216,
159218,
159221,
},
["死疽吐息"] = {
342152,
342163,
382720,
383107,
},
["Throw Slag Bombs Emote"] = {
159223,
},
["Remove Shield of Negation"] = {
159229,
},
["巨熊之力"] = {
159233,
},
["雷神之印"] = {
159243,
},
["碎手之印"] = {
159239,
},
["Shadow Twist Portal"] = {
159237,
},
["破碎之血"] = {
159238,
},
["Test: Upgrade Player Garrison"] = {
159244,
},
["Mirror Image Spawn"] = {
159246,
159247,
160386,
260826,
307170,
},
["回春蘑菇"] = {
159253,
177820,
},
["贾纳玛的倒钩"] = {
159254,
166322,
},
["破魔者符文"] = {
159255,
159279,
161901,
},
["凯诺兹多姆的号角"] = {
159256,
159281,
},
["Dark Portal: Gul'dan's Freedom"] = {
159260,
},
["Ping Kargath"] = {
159261,
170228,
},
["冰刃风暴"] = {
159262,
},
["Cosmetic Water Toss"] = {
159264,
159267,
},
["极寒猛击"] = {
159266,
},
["深寒腐蚀"] = {
159276,
},
["Summon Rexxar Summon 002"] = {
159277,
},
["Speak with Ariok Credit"] = {
159278,
},
["活性蘑菇"] = {
159280,
160022,
164245,
},
["解冻"] = {
159284,
159285,
159346,
159347,
159348,
159349,
},
["活性孢子"] = {
159291,
324824,
},
["回春孢子"] = {
159292,
},
["Mushroom Meter"] = {
159299,
},
["Fill Mushroom Meter"] = {
159300,
},
["Summon Great Rylak Finale"] = {
159312,
},
["Qiana/Olin Credit"] = {
159324,
},
["Incendiary Cancel"] = {
159331,
},
["钢铁意志"] = {
159336,
159337,
175429,
214105,
315532,
315933,
},
["Unstable Ammunition Callout"] = {
159355,
},
["熔炉烈焰"] = {
359033,
},
["Dialog Trigger"] = {
159369,
},
["Urukag's Death"] = {
159371,
},
["基础作战技巧"] = {
159380,
},
["Rexxar Finale - Stop Rexxar Summon Aura"] = {
159383,
},
["钢铁炸弹"] = {
168404,
168406,
},
["高级作战技巧"] = {
159388,
},
["控制技巧"] = {
159389,
166313,
},
["冷却技巧"] = {
159390,
166314,
},
["破碎虚空"] = {
159398,
159399,
},
["断脊背摔冲锋"] = {
159402,
159406,
},
["召唤阿里乌克"] = {
159403,
161618,
},
["Ariok Summon Aura"] = {
159404,
},
["踏风连击：真气破"] = {
159407,
},
["暴虐酒"] = {
159414,
},
["水果篮"] = {
159411,
},
["德莱尼篮子"] = {
159420,
},
["古尔丹之幕"] = {
159435,
164322,
},
["Summon Bleeding Shaman"] = {
159440,
},
["Attacking Altar"] = {
159446,
},
["Bloody Ritualist Check"] = {
159447,
},
["拖拽尸体"] = {
159451,
170638,
},
["Sack of Draenor Herbs (TEMP)"] = {
159466,
},
["Ability Timings"] = {
159472,
159512,
159516,
159524,
159529,
159554,
159576,
159590,
159595,
159601,
159694,
159711,
159716,
159719,
159725,
159726,
159779,
159798,
159801,
159917,
159940,
159945,
159950,
159971,
159977,
159983,
159999,
},
["Permanent Feign Death (NO Stun, Untrackable, Immune)"] = {
159474,
188885,
193048,
193842,
196391,
208348,
245302,
246970,
248748,
294598,
},
["Corrupted Heart Piece"] = {
159477,
159478,
},
["无情劈砍"] = {
159483,
163750,
163751,
163752,
166377,
166378,
166379,
166380,
184822,
239855,
},
["萨满教义"] = {
159488,
},
["蚀脑真菌"] = {
160136,
171862,
},
["Bridge Credit"] = {
159491,
},
["Summon Boss"] = {
159505,
},
["Shattered Hand: Run to Cave"] = {
159506,
},
["Shadowmoon: Run to Quarry"] = {
159507,
},
["Blackrock: Run to Tank"] = {
159508,
},
["Grommash: Run to Boat"] = {
159509,
},
["Rolling Movement"] = {
159511,
},
["炎爆术！"] = {
159517,
},
["Chain - Sedated Rylak"] = {
159530,
},
["异界恐惧"] = {
159532,
},
["玉珑之赐"] = {
159534,
232879,
},
["驭风而行"] = {
159535,
201372,
201376,
201381,
201394,
201435,
201447,
},
["Cosmetic - SitGround and Eat Meat Breakable"] = {
159549,
},
["Cosmetic - Sit and Eat Meat Breakable Effect"] = {
159560,
},
["Summon Goblin Merchant"] = {
159563,
159564,
159565,
159566,
},
["Rexxar's Call"] = {
159574,
},
["Summon Haratha"] = {
159577,
},
["Summon Hungry Wolf 001"] = {
159600,
},
["Nagrand Corral"] = {
159604,
},
["Nagrand Corral - Remove"] = {
159605,
},
["熔火之心"] = {
378172,
378281,
378282,
378301,
378311,
},
["Toad Juice"] = {
159619,
},
["追随者：穆维里克"] = {
159622,
},
["Summon Rexxar Final Snip Scene"] = {
159633,
},
["狼群猎手"] = {
159639,
159641,
},
["Invisible Creature"] = {
159645,
},
["Return to Peace"] = {
159654,
159737,
},
["Brotoculus Food Crate"] = {
159664,
},
["Arm Prisoner Scene"] = {
159668,
161978,
},
["战歌之印"] = {
159682,
},
["霜狼之印"] = {
159683,
},
["影月之印"] = {
159684,
},
["黑石之印"] = {
159679,
159685,
},
["Arm Prisoner Credit"] = {
159699,
},
["Fire Pillar Target Selector"] = {
159705,
159712,
},
["Fire Pillar Summon"] = {
159706,
},
["Fire Pillar Killed"] = {
159717,
},
["狼崽得救了！"] = {
159718,
161651,
},
["石鳞"] = {
159733,
},
["Unsummon Ghost Wolf"] = {
159745,
},
["裂片箭雨"] = {
159769,
159775,
},
["散兵之击"] = {
159770,
},
["Bazwix Phase Aura"] = {
159771,
},
["Void Torrent Aura"] = {
159774,
},
["散兵之速"] = {
159780,
},
["雄狮之盾"] = {
159783,
},
["雄狮之心"] = {
159784,
},
["Summon Anima Rexxars Mount 001"] = {
159785,
},
["风暴之斧"] = {
434603,
434609,
434610,
},
["Spawn - Spirit of Asha"] = {
159806,
},
["钢铁洪流"] = {
159847,
159857,
},
["霜狼援助"] = {
159891,
159994,
},
["霜风"] = {
1311543,
1312761,
},
["铁军打击"] = {
159922,
},
["Ability Timings Targeted"] = {
159933,
},
["Ring of Fire Scene"] = {
159942,
},
["阿莎的指引"] = {
159943,
},
["铁军防御"] = {
159944,
},
["中型火焰"] = {
159946,
},
["锁链投掷"] = {
159947,
159948,
159995,
160061,
160062,
},
["铁军射击"] = {
159949,
168699,
},
["铁军战旗"] = {
159962,
},
["铁军意志"] = {
159963,
},
["铁军炸弹"] = {
159967,
},
["邪火炸弹"] = {
168191,
170837,
217785,
},
["Armory/MageTower Choice"] = {
159975,
160028,
176503,
176587,
},
["军械库岗哨"] = {
159984,
180995,
159985,
160026,
160027,
176505,
176506,
176589,
176590,
180992,
},
["法师塔岗哨"] = {
159986,
159987,
160024,
160025,
176508,
176509,
176591,
176592,
180993,
180994,
},
["Magnaronic Projection"] = {
159989,
},
["Lightning Beam - The Great Rylak"] = {
159991,
},
["Ring of Fire Credit"] = {
159993,
},
["感染孢子"] = {
455073,
},
["Ed Piper's Base Raid heal"] = {
159998,
},
["铁军火炬"] = {
160001,
},
["Summon Anima Final Taxi"] = {
160005,
},
["火印武器"] = {
160009,
},
["矫健身姿"] = {
160011,
358874,
},
["Quest Bang for Talador Outpost Choice"] = {
160015,
},
["恐怖撕咬"] = {
160018,
302475,
},
["召唤回春蘑菇"] = {
160021,
},
["正在复活"] = {
160029,
161642,
},
["复活中"] = {
160030,
160031,
160032,
160033,
391110,
},
["Cosmetic - Tend to Pumpkin"] = {
160037,
},
["原始敏捷"] = {
160044,
},
["石化护甲"] = {
160048,
160049,
},
["Debug - Garrison - Push Need - Attack, Sneaky"] = {
160053,
},
["Debug - Garrison - Push Need - Attack, Approach Building"] = {
160054,
},
["铁军战狼"] = {
160055,
},
["嗅出敌人"] = {
160056,
},
["猩红毒针"] = {
160060,
},
["石化甲壳"] = {
160063,
},
["孢子射击"] = {
160064,
160254,
173241,
178696,
},
["闪光爆弹"] = {
160066,
},
["铁军地雷"] = {
160071,
},
["粉碎之矛"] = {
160079,
323056,
},
["生命检测"] = {
160081,
},
["追随者：戈隆追猎者洛卡什"] = {
160086,
},
["碎片齐射"] = {
160087,
160088,
160228,
},
["Flowers Picked"] = {
160091,
},
["Stealthman Tracker"] = {
160094,
},
["食人魔雕像"] = {
160105,
168311,
},
["作战雷象"] = {
160106,
},
["Test - Debug Desaturation Bug - (LWB)"] = {
160108,
},
["巢母甲壳"] = {
160110,
},
["破碎冲锋"] = {
160113,
160114,
160116,
160125,
},
["Take the Hill Credit"] = {
160115,
},
["Kargath Fight Scene"] = {
160117,
},
["竞技场看台"] = {
160118,
},
["黯叶吐息"] = {
160119,
},
["Shadowmoon Garrison Teleport 001"] = {
160121,
},
["Meatgut Needs Bones: Throw Bones in Cooking Pot"] = {
160122,
},
["Test Grow"] = {
160123,
},
["Stamping Presses Animation Trigger"] = {
160127,
},
["Timber! (JP3)"] = {
160130,
},
["Summon Alliance Lumberjack"] = {
160134,
},
["Cosmetic - Cower - Recast when out of Combat - MRN"] = {
160139,
},
["Ironmarch Pennant"] = {
160145,
},
["Shredder Visual"] = {
160146,
},
["Summon Shredder"] = {
160148,
165933,
165945,
178184,
},
["静电扭曲"] = {
160151,
160152,
},
["疯狂火箭"] = {
160154,
},
["Task ID: 70987 Test Cast"] = {
160155,
},
["Cosmetic - Ball & Chain (Right Foot)"] = {
160158,
},
["Ride Vehicle - Infinite Range"] = {
160159,
},
["Maraad Cosmetic Weapon"] = {
160160,
},
["震地图腾"] = {
204036,
223964,
},
["晶化吐息"] = {
160164,
},
["呼朋唤友"] = {
160172,
160173,
},
["Exploding Door"] = {
160174,
},
["召唤矮人迫击炮小队"] = {
160186,
},
["Missile"] = {
166803,
},
["Secondary Explosion"] = {
160185,
},
["手动覆盖"] = {
160189,
},
["塔拉坦克"] = {
160192,
},
["魔网传送门"] = {
160196,
171600,
171602,
181914,
181915,
181917,
181918,
185334,
185335,
198818,
199798,
223820,
223821,
},
["Mines After"] = {
160202,
160270,
},
["Set Self to All Phases"] = {
160207,
},
["魔网漩涡"] = {
160212,
},
["Keg Pack Cosmetic"] = {
160213,
},
["Cosmetic Net"] = {
160214,
},
["<DEPRECATED> Raining Blood Trigger"] = {
160215,
},
["Summon Rangari Lookout"] = {
160217,
160220,
},
["剧毒劈砍"] = {
160219,
},
["血腥打击触发器"] = {
160223,
},
["神器爆炸"] = {
160224,
},
["沃尔瓦攻城车冷却时间"] = {
160232,
},
["塔拉坦克冷却时间"] = {
160238,
},
["塔拉攻城坦克"] = {
160240,
},
["沃尔瓦攻城车"] = {
160241,
},
["死亡之雨"] = {
160283,
177293,
280117,
},
["Bomb Pack Cosmetic"] = {
160249,
272895,
},
["黑石点火棍"] = {
160253,
168913,
},
["鲜血充能"] = {
160257,
256144,
},
["魔网能量"] = {
179677,
},
["酸腐冲锋"] = {
160271,
160272,
160273,
},
["日照大地"] = {
160274,
},
["Ner'zhul Event 2"] = {
160276,
},
["滑翔机测试"] = {
160277,
},
["日光爆炸"] = {
160288,
160303,
},
["Telaari Tank: Rain of Death - Extra Cosmetic Missiles"] = {
160289,
},
["霜铁涂层"] = {
160291,
},
["Crit Buff"] = {
160292,
},
["强酸之径"] = {
160293,
160294,
174958,
},
["呼叫火炮轰击"] = {
160297,
160300,
162333,
163637,
},
["Cosmetic Shaz'gul Void Portal"] = {
160301,
160302,
},
["Shaz'gul Void Portal Summon - Reaver"] = {
160304,
},
["Shaz'gul Void Portal Summon - Voidaxe"] = {
160307,
},
["Shaz'gul Void Portal Summon - Ritualist"] = {
160308,
},
["Auchindoun Teleporter Visual"] = {
160322,
},
["剧毒之爪"] = {
160323,
169657,
172734,
177141,
255754,
264713,
465882,
},
["复制"] = {
209297,
305156,
305158,
},
["德拉诺钓鱼指南（测试版）"] = {
160327,
},
["德拉诺急救术"] = {
160329,
},
["Beat Prisoner"] = {
160330,
},
["收获"] = {
160333,
213393,
246731,
252180,
298985,
334828,
334855,
334857,
},
["奥术漩涡"] = {
160338,
172638,
172639,
221284,
399719,
1254342,
},
["狂风之跃"] = {
160344,
},
["剧毒冲锋"] = {
252284,
427510,
427511,
428477,
428478,
449545,
449546,
},
["躲过疾驰列车"] = {
160350,
},
["Summon Rune Visual"] = {
160351,
},
["炽热伞菌"] = {
160355,
},
["Tanaan Prisoner: Chain to Left Side"] = {
160356,
},
["Tanaan Prisoner: Chain to Right Side"] = {
160357,
},
["生长蘑菇"] = {
160361,
160362,
223581,
},
["咬脸"] = {
160364,
},
["石化崩裂"] = {
160365,
},
["召唤战争法师"] = {
160366,
},
["Soul Absorption Cosmetic Effect"] = {
160368,
},
["癫狂呓语"] = {
160378,
304774,
305408,
305409,
},
["Invisible Nuke"] = {
160380,
165472,
272522,
330936,
},
["灵巧的蘑菇"] = {
160385,
},
["复仇之盾"] = {
1261562,
},
["Tanaan Prisoner: Chain to Right Side, Dead"] = {
160391,
},
["移形换影"] = {
160392,
},
["Forcecast Summon Metamorphic Ooze"] = {
160393,
},
["Summon Metamorphic Ooze"] = {
160394,
},
["Cosmetic - Ancient On Fire"] = {
160397,
},
["Cosmetic - Ancient Defeated"] = {
160401,
},
["Summon - Alliance Garrison Guard"] = {
160404,
},
["Trigger Multi Spell - Garrison Intro (Portal Summons)"] = {
160405,
},
["元素反噬"] = {
160408,
160409,
160410,
},
["地震冲击波"] = {
160412,
},
["潮汐之唤"] = {
160413,
160425,
163755,
263181,
274713,
297322,
},
["Tuulani Unlock Visual"] = {
160415,
},
["Summon - Alliance Garrison Guard 002"] = {
160416,
},
["Summon - Zipfizzle (Portal Summon)"] = {
160417,
},
["Summon - Packmule (Portal Summon)"] = {
160418,
},
["召唤巴隆斯·阿历克斯顿"] = {
160419,
},
["镇定自若"] = {
160424,
160678,
},
["Summon - Portal Effects Bunny"] = {
160429,
},
["爆燃反射"] = {
160433,
},
["不稳定的猛击"] = {
160439,
160443,
171890,
},
["隐形武器"] = {
160440,
},
["孢子射手"] = {
160446,
163594,
324825,
},
["Play Client Scene: Cordana Gul'dan Accept"] = {
160451,
},
["虚空之风"] = {
176030,
},
["凋零猛击"] = {
1264287,
},
["Client Scene - Cluster Explosions"] = {
160466,
},
["极度惊寒"] = {
160469,
},
["Nagrand Vehicle: Loot Corpses"] = {
160482,
},
["Nagrand Vehicle: Open Objects"] = {
160483,
},
["灼热树脂"] = {
160484,
160485,
},
["Missile Swarm Test"] = {
160486,
},
["Terrorfang Death"] = {
160499,
160504,
},
["阿什兰遗物"] = {
160500,
},
["TEST - Kill Credit Highmaul Ogres"] = {
160501,
},
["TEST - Force Kill Credit Highmaul Ogres"] = {
160502,
},
["被折磨的幽魂"] = {
160508,
166452,
188948,
199425,
216695,
},
["黑暗侵蚀"] = {
160510,
},
["法术"] = {
160511,
209580,
311916,
},
["格劳瑞亚的优质滑翔饼干"] = {
160514,
},
["暗影飞跃"] = {
160517,
},
["Kargath Trigger Cosmetic Aura"] = {
160519,
},
["Play Client Scene: Dagg Freed"] = {
160520,
160588,
},
["邪恶吐息"] = {
160521,
163973,
164754,
289026,
},
["Void Wolf Aura - Vertex Color & Alpha"] = {
160524,
},
["Void Wolf Aura - Eyes and Void Form"] = {
160525,
},
["Void Skeleton Aura"] = {
160530,
160531,
165419,
},
["不稳定的冰霜"] = {
341904,
341905,
341906,
394823,
},
["无畏之怒"] = {
160954,
176786,
},
["Jump Aura"] = {
160556,
160666,
},
["TEST -  Lava Grenade"] = {
160577,
},
["Forcecast Summon Savage Shark"] = {
160579,
},
["Stamper Dodge"] = {
160582,
},
["制造传家宝"] = {
160597,
},
["Shattered Hand: Run to Hill"] = {
160601,
},
["Garrison - Event - Attack - Destroyed Icon"] = {
160602,
},
["释放囚犯"] = {
160604,
160607,
160608,
160609,
160610,
160612,
160613,
160614,
160615,
160616,
160617,
160618,
160619,
160620,
160621,
160622,
160623,
160624,
160625,
160626,
160627,
160628,
160629,
160630,
160631,
160632,
172113,
257814,
265644,
326925,
},
["Talonpriest Channel"] = {
160605,
},
["Garrison - Attack - Enemy - Has Torches (grenades)"] = {
160634,
},
["Talonpriest Shadow-Form"] = {
160636,
},
["不稳定的烈焰"] = {
279900,
389182,
394302,
},
["伪装成牢笼"] = {
160640,
174083,
},
["伪装成树"] = {
160645,
},
["深渊飞弹"] = {
160649,
},
["Void Gate Closed"] = {
160652,
},
["伪装成双头食人魔"] = {
160653,
},
["奥金尼攻城武器"] = {
160655,
},
["Summon Horde Lumberjack"] = {
160657,
},
["Hypnocroak Cosmetics"] = {
160658,
},
["萨纳多斯之焰"] = {
160697,
160700,
160706,
160709,
},
["TEST - Summon Trap - JMC"] = {
160661,
},
["撼墙怒吼"] = {
160662,
164108,
164109,
164111,
164112,
164113,
164114,
164115,
},
["Fight Started Credit"] = {
160663,
},
["Rolling Box"] = {
160665,
},
["TEST - Aura of Stealth - JMC"] = {
160667,
},
["酸液灼烧"] = {
1264442,
},
["TEST - Movement Aura Cast - JMC"] = {
160669,
},
["TEST - Aura of Ghost - JMC"] = {
160670,
},
["虚空亵渎波"] = {
160673,
},
["虚空亵渎"] = {
160675,
},
["Void Channelling"] = {
160677,
167217,
255522,
},
["Crate Glow"] = {
160691,
},
["Garrison - Event - Clear Random Events, Stage 2"] = {
160701,
},
["黑石迫击炮弹"] = {
160702,
160965,
},
["黑石手雷"] = {
160703,
160997,
},
["巡航炮弹"] = {
160705,
167688,
},
["Garrison - Event - Clear Random Events, Stage 1"] = {
160707,
},
["Garrison - Event - Clear Random Events, Stage 3"] = {
160710,
},
["Portals Scene"] = {
160714,
},
["Draenei Shackle Visual"] = {
160716,
},
["腐蚀能量"] = {
160720,
187427,
},
["符文充能"] = {
160721,
174415,
},
["魔法易伤"] = {
160734,
},
["The Might of the Warsong: Client-Side Knockdown"] = {
160751,
},
["Garrison - Event - Roll Random Event, Reset Event Table"] = {
160754,
},
["Create Garrison: Frostfire Ridge Horde"] = {
160767,
},
["The Might of the Warsong: Quest Accept - Play Scene"] = {
160770,
},
["Ankova Credit"] = {
160774,
},
["Gazlowe Kill Credit"] = {
160775,
},
["Black Skies Targeted"] = {
160785,
},
["日志"] = {
160787,
},
["Ashran Currency Handler"] = {
160798,
},
["Summon - Shelly Hamby  (Portal)"] = {
160800,
},
["Summon - Jarrod Hamby (Portal)"] = {
160801,
},
["Garrison - Attack - Enemy - Has Bombs"] = {
160803,
},
["Garrison - Event - Toggle Stage 2"] = {
160804,
},
["开始角斗"] = {
160805,
160806,
160807,
160808,
160809,
},
["对搏"] = {
160810,
195425,
232045,
232245,
},
["Throw Torch (Artillery)"] = {
160812,
},
["Summon Velen 001 (Walk to Garrison)"] = {
160815,
},
["Olin Combat Anim"] = {
160820,
},
["Garrison - Event - Roll Random Event, Stage 2 (Force Artillery)"] = {
160821,
},
["四散爆裂"] = {
160823,
160827,
160833,
},
["Heal Player"] = {
160825,
},
["Summon Karabor Elekk (Walk to Garrison)"] = {
160834,
},
["Force Demon Creator to Ride Elekk"] = {
160837,
},
["Summon Currency Area Trigger"] = {
160842,
},
["Rune Closed Credit"] = {
160849,
},
["Play Client-Side Scene: Iconics Go Up to Top of Hill [Cancel]"] = {
160851,
},
["Summon Maraad 001 (Walk to Garrison)"] = {
160855,
},
["Trigger Multi Spell - Garrison Intro (Walk to Garrison)"] = {
160856,
},
["Summon Yrel 001 (Walk to Garrison)"] = {
160857,
},
["酸性腺体"] = {
160858,
},
["Summon Khadgar 001 (Walk to Garrison)"] = {
160859,
},
["[Deprecated] Summon Khadgar 001 (Walk to Garrison) [Deprecated]"] = {
160861,
},
["Summon Cordana Felsong 001 (Walk to Garrison)"] = {
160862,
},
["Ashran Lane Aura"] = {
160866,
},
["Set Health (Uses Override Points) - Emote State: Dead"] = {
160868,
},
["Scene: Intro Laser"] = {
160882,
},
["Summon Quartermaster Targetting"] = {
160891,
},
["召唤纳兹格雷尔"] = {
160892,
},
["Chain Hurl NPC Knockdown"] = {
160904,
},
["卡拉能量"] = {
160909,
160936,
},
["储备木材"] = {
160910,
160926,
},
["塞林的直升机"] = {
160913,
160975,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Alliance 01"] = {
160919,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Alliance 01"] = {
160920,
},
["A Choice to Make: Choice - Stables/Workshop - Alliance"] = {
160921,
},
["上交阿什兰联盟徽章"] = {
160922,
},
["Operation: Surprise Party: Copter Mini-Explosion"] = {
160923,
},
["Play Scene: End Camera"] = {
160931,
},
["Cancel Weather (Rainstorm, Snowstorm)"] = {
160934,
},
["Despawn All Summons (Garrison Intro Only)"] = {
160938,
},
["Dramatic Player Death"] = {
160939,
},
["Operation: Surprise Party: Thaelin's Copter Crash"] = {
160940,
},
["追随者：达戈"] = {
160946,
},
["追随者：奇娅娜·月影"] = {
160947,
},
["上旋气流"] = {
167203,
328576,
359592,
},
["The Blast Furnace"] = {
160950,
},
["追随者：欧林·棕皮"] = {
160951,
},
["伊瑞尔的护盾"] = {
160955,
},
["Yrel's Glowy Aura"] = {
160956,
},
["Player Health Tracker - MRN"] = {
160970,
167855,
},
["偷蛋贼"] = {
160977,
161770,
},
["奥术哨兵"] = {
160990,
160995,
161025,
161057,
161063,
161064,
193931,
193932,
193934,
193935,
193936,
401088,
},
["挑战！"] = {
160991,
192120,
192121,
},
["竞技场参赛者"] = {
160992,
},
["新月剑齿鱼清汤"] = {
161001,
},
["香烤新月剑齿鱼"] = {
161002,
},
["将蛋丢在地上"] = {
161005,
},
["联盟幻象"] = {
161008,
},
["上炮台"] = {
161012,
165324,
},
["部落幻象"] = {
161013,
},
["Mo'mor Might Know: Rappelling Rope - Down"] = {
161016,
},
["Mo'mor Might Know: Rappelling Rope Beam"] = {
161018,
},
["Garrison - Event - Danger - Gather at Garrison Owner"] = {
161019,
},
["Cosmetic - Slap"] = {
161022,
},
["来玩吧！"] = {
161023,
},
["Play Scene: Ga'nar Arrives at Beach [Flag Quest]"] = {
161024,
},
["珀西的卷轴"] = {
161028,
},
["血脉相连"] = {
161029,
161030,
},
["K'ara's Presence"] = {
161032,
},
["Kill Credit - Shadowmoon Valley 6.0 - Garrison Intro - Establish you Garrison"] = {
161033,
},
["Scale"] = {
161037,
210874,
263817,
263823,
},
["异度空间"] = {
161039,
161044,
161053,
161056,
},
["卡拉的防护"] = {
161045,
},
["瑞沙德的卷轴"] = {
161061,
},
["Summon Cordana"] = {
161065,
163448,
},
["Maladaar/Liadrin Credit"] = {
161066,
},
["The Others: Summon Caregiver Felaani"] = {
161067,
},
["The Others: Summon Isel"] = {
161068,
},
["Exploding Door Stalker"] = {
161070,
},
["Play Scene: End Orcs"] = {
161071,
},
["疯狂的心能魔像"] = {
161072,
193804,
},
["Alliance Summon Aura"] = {
161074,
},
["Maladaar Summon Aura"] = {
161075,
},
["[INTERNAL] - Destroy Supply Crate"] = {
161076,
},
["Cave Escort Credit"] = {
161078,
},
["Swirling Vortex Restriction Aura"] = {
161079,
},
["Operation: Just Arrowhead - Rangari Arrow Summon Controller"] = {
161081,
},
["Operation: Just Arrowhead - Summon Rangari Arrow Bunny"] = {
161082,
},
["Operation: Just Arrowhead - Rangari Arrow Kill Shot 01"] = {
161083,
},
["Operation: Just Arrowhead - Rangari Arrow Kill Shot 02"] = {
161084,
},
["Scene: Eggtender Thanks"] = {
161086,
},
["新方案！"] = {
161091,
163927,
},
["Holding Bucket"] = {
161095,
},
["奥术虹吸"] = {
225300,
225304,
227074,
227075,
227590,
},
["Yrel Escort Credit"] = {
161107,
},
["Yrel Summon Aura"] = {
161109,
},
["卡拉的凯旋"] = {
161114,
},
["K'ara's Triumph Visual"] = {
161115,
161116,
161130,
161138,
161151,
},
["清理竞技场看台"] = {
161118,
},
["Keli'dan FX Scene"] = {
161119,
},
["邪指惊骇"] = {
161122,
161124,
161137,
161139,
161429,
},
["Quest - Ironfist Harbor - Peon Carrying Supply Crate"] = {
161125,
},
["Quest - Ironfist Harbor - Peon Drop Supply Crate"] = {
161126,
},
["The Others: Summon Hansel Heavyhands"] = {
161127,
},
["摧毁神性药剂"] = {
161136,
},
["Maladaar and Yrel Leave"] = {
161140,
},
["Play Scene: Epilogue"] = {
161144,
},
["Stand Variation 1 (Medium Priority Anim Kit)"] = {
161149,
},
["Hanz & Franz Doors, Open and loop Opened"] = {
161155,
},
["小猪头槌"] = {
161158,
},
["黑石军火"] = {
161159,
167709,
167716,
167721,
},
["Charge Finder"] = {
161160,
},
["召唤欧林"] = {
161166,
},
["Summon Liadrin"] = {
161167,
},
["Horde Summon Aura"] = {
161168,
},
["Liadrin Summon Aura"] = {
161169,
},
["Shields Down!: Arkonite Shield - Play Scene"] = {
161171,
},
["Liadrin and Yrel Leave"] = {
161183,
},
["Shields Down!: Quest Accept 01"] = {
161185,
},
["Shields Down!: Quest Accept 02"] = {
161186,
},
["Shields Down!: Quest Accept 03"] = {
161190,
},
["啸风冲刺"] = {
161191,
161193,
161357,
161428,
},
["Summon Timothy Leens (Complete Menace in the Mine)"] = {
161194,
},
["Missile Test"] = {
161195,
},
["进食时间"] = {
161196,
161530,
161531,
161534,
161539,
161540,
161553,
162415,
163166,
163189,
164014,
},
["炮火冲击"] = {
161198,
161500,
277621,
},
["衰弱桎梏"] = {
177660,
},
["Saberon Prisoners - Interaction Spell"] = {
161201,
},
["撕裂之风"] = {
161206,
},
["邪血药水"] = {
161207,
161209,
161210,
161233,
161235,
},
["Chain Beam"] = {
161208,
161271,
164630,
164631,
165259,
165272,
167501,
167502,
167504,
167505,
167595,
167598,
167599,
167600,
167602,
167603,
167604,
167607,
167609,
167725,
167726,
184284,
184286,
184287,
184288,
189860,
},
["要塞附魔训练师"] = {
161211,
},
["Summon Miner 001"] = {
161213,
},
["Summon Miner 002"] = {
161214,
},
["Summon Miner 003"] = {
161215,
},
["Maul Meaty Explosion 01"] = {
161219,
},
["Maul Meaty Explosion 02"] = {
161221,
},
["Maul Meaty Explosion 03"] = {
161227,
},
["召唤欢乐金刚"] = {
161228,
161285,
},
["Debug - Garrison - Create Townie, Male, Orc"] = {
161240,
},
["区域1"] = {
161244,
},
["区域2"] = {
161245,
},
["区域3"] = {
161246,
},
["区域4"] = {
161247,
},
["区域5"] = {
161248,
},
["区域6"] = {
161249,
},
["原始突袭"] = {
161256,
171422,
184105,
184109,
},
["Flame Breath Stalker"] = {
161262,
},
["[PH] Test"] = {
161265,
},
["召唤巴兹维克斯"] = {
161280,
161432,
},
["从恐轨号上跌落"] = {
161289,
178486,
},
["恐翼之狂焰"] = {
161291,
},
["弗特莱之志"] = {
161292,
},
["碎铁之暴怒"] = {
161293,
},
["虐牙之迅捷"] = {
161294,
},
["Glitterwing Cosmetics"] = {
161296,
},
["冲击喷吐"] = {
161299,
161304,
},
["Hitching Post Chain"] = {
161300,
},
["黏液喷吐"] = {
161311,
161314,
},
["Cosmetic Flamethrower"] = {
161320,
},
["爆炸喷吐"] = {
161325,
161327,
},
["Garrison - Orc Male - Carrying Lumber"] = {
161329,
},
["高能喷吐"] = {
161342,
161344,
},
["Jump To Second Floor"] = {
161347,
},
["Jump To Third Floor"] = {
161348,
},
["自然喷射"] = {
161349,
},
["Morketh's Cage Open"] = {
161352,
},
["追随者：兰特瑞索·火刃"] = {
161361,
},
["Garrison - Attack -  Leadership (Reinforcements) Bar - Alliance"] = {
161374,
},
["Garrison - Attack - Reinforcements Bar - Branch"] = {
161375,
},
["咬伤"] = {
161379,
},
["Bonus Armor"] = {
161393,
},
["Bonus Armor %"] = {
161394,
},
["Generic - Spawn Alpha (50%)"] = {
161396,
},
["制造要塞图纸 - 炼金，1级"] = {
161400,
164105,
},
["制造要塞图纸 - 锻造，1级"] = {
161401,
},
["制造要塞图纸 - 珠宝加工，1级"] = {
161402,
},
["制造要塞图纸 - 铭文，1级"] = {
161403,
},
["制造要塞图纸 - 裁缝，1级"] = {
161404,
},
["制造要塞图纸 - 附魔，1级"] = {
161405,
},
["制造要塞图纸 - 制皮，1级"] = {
161407,
},
["制造要塞图纸 - 工坊，1级"] = {
161408,
},
["Arnokk Area Discovery"] = {
161410,
},
["魔能散射：冰霜"] = {
172813,
},
["Garrison - Fishing Shack - Create Fish Shipment"] = {
161412,
},
["开始战斗"] = {
161415,
161426,
317307,
317319,
},
["Teach Taxi Node: Wor'gol"] = {
161419,
},
["召唤莫克斯"] = {
161420,
162188,
162189,
162192,
162331,
},
["In the Pit"] = {
161423,
178129,
},
["星木根块茎"] = {
161427,
},
["No Mirror Image Test"] = {
161434,
},
["Create Pristine Star Lily"] = {
161435,
},
["Poison Spit Periodic Buff"] = {
161436,
},
["Mission: Frostfire Patrol"] = {
161438,
},
["影月幻影"] = {
161440,
},
["Minion Proc Spell"] = {
161441,
163410,
},
["Cancel Minion Proc Spell"] = {
161442,
163411,
},
["弹跳黏液"] = {
161443,
161462,
},
["衰弱唾液"] = {
306946,
306952,
306953,
307350,
307351,
307408,
},
["Test for Jon"] = {
161454,
},
["<Recipe Template>"] = {
161455,
},
["AI Minion Clear Target"] = {
161456,
},
["弹跳污泥"] = {
161468,
161470,
},
["弹跳软泥"] = {
161475,
161476,
161478,
},
["盲目惩罚"] = {
176773,
},
["弹跳爆裂"] = {
161483,
161485,
},
["狂热防御者"] = {
161493,
},
["Garrison Building Skip Construction Time - Large Plot 1"] = {
161494,
},
["弹跳魔种"] = {
161505,
161507,
},
["邪浊吐息"] = {
261716,
290241,
},
["Verticle Hang"] = {
161514,
161516,
},
["机械训练假人"] = {
161522,
},
["Shooting Gallery Client Scene"] = {
161523,
278470,
},
["离开炮台"] = {
161529,
},
["Volatile Spore"] = {
161532,
},
["Alchemist's Cauldron"] = {
161535,
},
["Clear Tiger Pits Teleport"] = {
161536,
161537,
178130,
178131,
},
["Spawn K'ara Visual"] = {
161538,
},
["暗影疫病"] = {
161542,
170694,
170695,
},
["蟾蜍涎"] = {
161544,
},
["Summon Nadur"] = {
161546,
},
["金鱼草精华"] = {
161548,
},
["Garrison - Orc Male - Carrying Stone"] = {
161555,
},
["掉落的羽毛"] = {
161556,
},
["散射能量"] = {
161558,
161589,
},
["Ping Peon"] = {
161566,
251480,
267591,
267650,
267674,
},
["充能吐息"] = {
161569,
162239,
},
["Ping Peasant"] = {
161573,
},
["溢流能量"] = {
161700,
263972,
390218,
394195,
},
["Spore Spawn"] = {
161593,
},
["钢铁践踏"] = {
161602,
161603,
161604,
161615,
161616,
161617,
376683,
376684,
376685,
376687,
376688,
376761,
},
["Blood Bowl"] = {
161606,
},
["鲜花魔法"] = {
161609,
165960,
165966,
165973,
165976,
},
["Pylon Spell Effect"] = {
161614,
161638,
},
["Altar Altercation: Summon Aura"] = {
161625,
},
["Saberon Follower - Interaction Spell"] = {
161628,
},
["熔火炸弹"] = {
161631,
},
["Ping Pylon - Insert Crystal [INTERNAL ONLY]"] = {
161636,
},
["On Altar"] = {
161637,
},
["Fragment Spawn"] = {
161639,
},
["搬运水晶"] = {
161644,
},
["变色龙"] = {
161645,
163702,
163703,
163704,
165400,
165453,
165454,
165457,
},
["召唤晶簇碎片"] = {
161649,
},
["Summon Root Effect Bunny"] = {
161657,
},
["雷霆万钧"] = {
161659,
161662,
},
["The Chase Continues: Summon Aura (H)"] = {
161666,
},
["The Chase Continues: Summon Aura (A)"] = {
161667,
},
["Shields Down!: Arkonite Crystal Explosion"] = {
161669,
},
["召唤哈塔鲁"] = {
161671,
},
["Mo'mor Might Know: Rappelling Rope - Up"] = {
161672,
},
["爆裂之矛"] = {
229052,
229053,
229055,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Horde 01"] = {
161681,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Horde 01"] = {
161682,
},
["A Choice to Make: Choice - Stables/Workshop - Horde"] = {
161683,
},
["Despawn Hataaru"] = {
161685,
},
["Summon Archmage Khadgar"] = {
161686,
161737,
161749,
161752,
161753,
},
["Ping Tiger"] = {
161687,
161688,
},
["孤寂悲鸣"] = {
161689,
},
["要塞技能"] = {
161691,
},
["Garrison Ability Override"] = {
161693,
161694,
162130,
162131,
166498,
166499,
166500,
166502,
168474,
168478,
170098,
170109,
171333,
171334,
},
["Bleeding Hollow: Khadgar Leaves"] = {
161695,
},
["熔石雕像"] = {
161696,
161698,
},
["岩石兄弟"] = {
161697,
},
["召唤肯瑞托卫士"] = {
161704,
161751,
},
["Primary Pylon Powerup Effects"] = {
161706,
},
["Disenchant Helper (DO NOT DISPLAY)"] = {
161710,
},
["零食"] = {
161711,
},
["快逃！"] = {
161714,
169789,
395158,
1235121,
1269164,
},
["猛虎之眼"] = {
161716,
196607,
282716,
284678,
},
["Secondary Pylon Powerup Effects"] = {
161720,
},
["Tertiary Pylon Powerup Effects"] = {
161721,
},
["精华协调"] = {
161724,
375722,
},
["召唤主能量塔"] = {
161725,
},
["召唤次级能量塔"] = {
161726,
},
["召唤三级能量塔"] = {
161728,
},
["可拾取"] = {
161733,
},
["运货野猪"] = {
161734,
},
["召唤铁钩碎天兽坐骑"] = {
161738,
},
["Grant Alchemy Mission"] = {
161739,
},
["Cosmetic - SitChairLow and Eat Meat Breakable"] = {
161740,
},
["Summon Luminrath"] = {
161741,
162384,
},
["Hold Picket Sign"] = {
161764,
},
["铁斧"] = {
161765,
},
["6FX Bonfire"] = {
161766,
252723,
},
["守护宝珠"] = {
161767,
161768,
190921,
190940,
190942,
215900,
215901,
},
["Bleeding Hollow: Kilrogg Reveal"] = {
161771,
},
["致燃之息"] = {
161882,
161883,
161884,
},
["腐溃毒气"] = {
161774,
},
["Summon Conjurer Luminrath"] = {
161776,
161777,
161897,
162326,
162327,
162328,
},
["黑王子的凝视"] = {
161780,
313330,
},
["Felbark Spawn Cosmetics"] = {
161782,
},
["Void Precast Omni"] = {
161783,
},
["Hand Attachment Point"] = {
161785,
},
["Debug - Garrison - Impose Need, Enemy Objective (Run) Self"] = {
161786,
},
["Garrison - Attack - Lightning Strike - Cosmetic"] = {
161790,
},
["召唤星界仆从"] = {
161793,
},
["无畏之心"] = {
161795,
},
["雷霆吐息"] = {
171914,
371276,
},
["召唤白月占星师"] = {
161799,
},
["剧毒喷吐"] = {
161811,
161824,
161827,
204970,
204973,
},
["爆裂闪电"] = {
161817,
161819,
203201,
409834,
},
["Complete Quest"] = {
161822,
161870,
162463,
},
["Summon Goblin Excavator"] = {
161829,
161830,
161831,
161832,
},
["冰线网"] = {
161844,
161852,
},
["滚雷"] = {
161849,
161871,
273076,
280400,
},
["曲扳的库存报告"] = {
161864,
},
["斯卡基特的库存报告"] = {
161866,
},
["召唤讨厌的小鬼"] = {
161872,
},
["分裂闪电"] = {
161875,
161876,
},
["雷霆冲撞"] = {
161879,
161881,
312737,
312744,
313755,
},
["Garrison - Cosmetic - Orc - Accessory"] = {
161885,
},
["Validate"] = {
161888,
161941,
162187,
162193,
162194,
162329,
162782,
162933,
162934,
162936,
},
["瓦解之地"] = {
161889,
161934,
162325,
162779,
},
["Summon Khadgar"] = {
161898,
161916,
},
["Take the Hill: Summon Aura"] = {
161899,
},
["Garrison - Force Banter"] = {
161908,
},
["火焰喷吐"] = {
161914,
161915,
162088,
163421,
163423,
170460,
170463,
},
["Generic - Face Random StringID (100 yds)"] = {
161917,
},
["守备官之怒"] = {
165903,
221657,
},
["Generic - Burning Blade Blademaster Back Banner (Orc Male)"] = {
161926,
},
["Generic - Burning Blade Blademaster Back Banner (Orc Female)"] = {
161927,
},
["Not Without My Honor: Horde - Open Fake Chest Kill Credit"] = {
161928,
},
["刺骨之噬"] = {
161933,
170489,
},
["Summon Abjurist Belmara"] = {
161935,
161936,
161942,
162780,
162781,
162786,
},
["鞭笞撕咬"] = {
161939,
},
["战场纪律"] = {
161945,
},
["The Crone: Summon Reshad Actor Outro"] = {
161951,
},
["Shadow Terror Arrival"] = {
161954,
},
["吞噬撕咬"] = {
161967,
183232,
},
["Summon Goblin Protestor"] = {
161958,
161959,
161960,
161961,
161962,
161964,
},
["召唤黑暗恶灵"] = {
161963,
},
["Summon Foreman Thazwix"] = {
161965,
},
["The Crone: Summon Percy Actor Outro"] = {
161966,
},
["Clear All Shapeshifts, Transforms and Mirror Images"] = {
161969,
},
["穿刺啃咬"] = {
161970,
161971,
1290565,
},
["鞭笞啃咬"] = {
161973,
161975,
270424,
270425,
270427,
},
["Sergeant Create Area Trigger"] = {
161976,
},
["Strike Broken Scene"] = {
161977,
},
["吞噬啃咬"] = {
161979,
161982,
278671,
},
["Weapon Visual"] = {
161983,
161991,
161992,
161994,
161998,
161999,
174112,
174113,
174114,
175311,
175312,
175316,
177850,
383160,
},
["钢铁掠夺者"] = {
161987,
161989,
162000,
162458,
162459,
186246,
},
["Cosmetic Green Fire - MRN"] = {
161988,
179802,
},
["Hataaru Tracking Aura"] = {
161993,
},
["传送带"] = {
162011,
},
["英雄鼓舞"] = {
162026,
184264,
234042,
299825,
},
["Captain Create Area Trigger"] = {
162027,
},
["Lunarblossom Visual"] = {
162029,
},
["Despawn All Pylons"] = {
162053,
},
["Summon - Zukaza"] = {
162054,
},
["蚀骨之矛"] = {
162055,
162057,
162058,
},
["深度撞击"] = {
162102,
},
["Permanent Feign Death (Burned)"] = {
162084,
166794,
301208,
301421,
301422,
302713,
},
["灌魔铁斧"] = {
162085,
162090,
162091,
162092,
},
["Garrison - Attack - Assign Invasion Kill Credit"] = {
162094,
},
["Scene: Gyrocopter Carry Crate"] = {
162103,
},
["裂地打击"] = {
162111,
165907,
165908,
165934,
165935,
166174,
166175,
},
["到洞穴里见我：召唤兰特瑞索·火刃"] = {
162115,
},
["Arrived at Gormaul"] = {
162117,
},
["Cosmetic - Fire FX - Smoldering"] = {
162121,
180075,
},
["智能冲压"] = {
162123,
},
["智能冲压机"] = {
162124,
162223,
162690,
162730,
},
["坍塌的楼层"] = {
162125,
},
["Scene: Recovercopter Carry Crate"] = {
162126,
},
["Warm Up Fate of Karabor Scenario"] = {
162129,
},
["Choice Master"] = {
162134,
171738,
183257,
},
["Despawn Self and Summons"] = {
162159,
},
["Phase 2 - Leap"] = {
162161,
},
["高地"] = {
162162,
},
["Trigger Borka to Charge"] = {
162164,
},
["Grappling Hook and rope aura"] = {
162168,
},
["优势位置"] = {
162171,
162571,
},
["Root Between Position Changes"] = {
162172,
},
["Supply Recovery Tracking"] = {
162176,
162177,
162931,
162932,
},
["Prized Repossessions Tracking"] = {
162178,
162179,
162928,
162929,
},
["Punching Through Tracking"] = {
162180,
162181,
162926,
162927,
},
["终极版侏儒军刀"] = {
169140,
},
["灼烧护甲"] = {
162231,
177704,
177705,
},
["裂片"] = {
162233,
336398,
377628,
377634,
401152,
},
["召唤蟾蜍守卫"] = {
162241,
},
["恶魔之咬"] = {
162243,
190226,
344859,
472554,
},
["灼热之甲"] = {
162249,
},
["卷轴"] = {
162250,
174779,
275480,
275628,
},
["悬槌神器"] = {
162253,
162255,
162266,
},
["Scene: Morketh Runs Off"] = {
162260,
},
["Quest - Mage Portal Explosion Part 1"] = {
162267,
},
["摧毁传送门"] = {
162268,
164131,
218184,
220176,
227788,
245882,
247315,
},
["Scene: Morketh Scale Wall"] = {
162269,
},
["裂地者"] = {
162467,
162472,
162972,
163933,
170573,
277310,
277311,
289585,
289586,
},
["Challenge of the Masters: Blade Pulled Horde Kill Credit"] = {
162272,
},
["大发“慈悲”"] = {
162273,
170792,
},
["活体之山"] = {
162287,
},
["附岩"] = {
162288,
162893,
},
["削骨"] = {
162295,
222789,
},
["活石"] = {
162302,
162303,
162305,
162307,
},
["雪暴"] = {
162309,
211712,
},
["安全路线"] = {
162315,
},
["Destroy Astral Crystal"] = {
162316,
},
["Quest Complete - Tracking Quest - Stealthed Rangari"] = {
162317,
},
["强化怒吼"] = {
162321,
275826,
312428,
},
["Permanent Feign Death (Untrackable, Uninteractible, Immune)"] = {
162323,
},
["木铁炸弹"] = {
162332,
177455,
},
["晶化弹幕"] = {
162346,
162347,
162370,
162371,
452205,
},
["标记投石车"] = {
162352,
162354,
162430,
162515,
162550,
},
["Garrison - Cosmetic - Added Currency"] = {
162368,
},
["Missile Pods"] = {
162372,
},
["返回地面"] = {
162373,
162374,
203379,
},
["Flagquest"] = {
162389,
},
["Whirling"] = {
162393,
},
["消耗星界晶簇"] = {
162401,
},
["X21-01A导弹速射"] = {
162407,
},
["放松"] = {
162410,
327347,
327453,
336502,
1298312,
},
["进入扭曲虚空"] = {
162427,
172082,
172330,
230298,
},
["召唤熔岩软泥怪"] = {
162429,
162453,
162454,
162456,
170117,
},
["Ga'nar Shovel Visual"] = {
162431,
},
["Cosmetic - Shadowy Windwalk State"] = {
162436,
163728,
},
["I Help Ya Kill Dem: Kajassa Summon Controller"] = {
162441,
},
["Cosmetic - Sit and Drink Breakable Effect"] = {
162442,
265885,
280986,
1249255,
},
["Cosmetic - SitGround and Drink Breakable"] = {
162443,
},
["I Help Ya Kill Dem: Summon Shadow Hunter Kajassa"] = {
162444,
},
["Generic - 1H Melee Instakill"] = {
162445,
},
["Shadow Hunter Kajassa: Hex Instakill"] = {
162446,
},
["Shadow Hunter Kajassa: Lightning Instakill"] = {
162447,
},
["召唤星界晶簇"] = {
162449,
},
["Throw (Garrison Ambient)"] = {
162461,
},
["Cosmetic - Spirit Rises from the Corpse (Not on player)"] = {
162462,
},
["不稳定气流"] = {
162465,
162466,
},
["召唤乌拉"] = {
162470,
},
["Garrison - Goblin Explosive Charge"] = {
162473,
},
["Garrison - Goblin Explosive Charge - Detonate"] = {
162474,
},
["地质剧变"] = {
178568,
},
["精钢陷阱"] = {
162480,
162487,
162488,
162496,
287194,
287209,
287218,
432625,
432627,
432783,
432784,
432786,
432787,
432790,
432791,
434642,
434680,
434682,
434683,
449137,
449138,
449181,
449189,
449195,
450579,
1226270,
},
["Garrison - Goblin Explosive Charge, Self"] = {
162481,
},
["装订破城者示意图"] = {
162483,
162484,
162485,
162486,
},
["正在获取目标"] = {
162489,
162491,
162507,
},
["搜寻猎物"] = {
162497,
190811,
338069,
346230,
346853,
353711,
1241102,
1241120,
1241123,
1241124,
1241147,
1241154,
1241311,
1241319,
1247734,
1256780,
1262568,
1271711,
1292592,
1292597,
1292609,
},
["The Blessing of Samedi: Shadow Hunter J'wan - Play Scene"] = {
162503,
},
["The Blessing of Samedi: Shadow Hunter Maloa - Play Scene"] = {
162504,
},
["The Blessing of Samedi: Shadow Hunter Spar'kuhl - Play Scene"] = {
162505,
},
["拾取蛆虫"] = {
162517,
},
["大地之柱"] = {
162518,
162519,
162520,
162522,
166024,
171045,
371187,
372322,
372323,
373055,
396343,
397130,
397134,
},
["孵化伊奇的蛋"] = {
162521,
},
["钢铁壁垒"] = {
162523,
162547,
},
["碧愈疾风"] = {
457397,
},
["特殊弹药"] = {
162534,
},
["沙塔斯场景战役的热身战"] = {
162535,
162733,
},
["烈炎弹"] = {
162536,
173832,
},
["毒液弹"] = {
162537,
173831,
},
["寒冰弹"] = {
162539,
173833,
205785,
},
["Blackrock: Blackhand Reveal"] = {
162540,
},
["Periodic Taunt Impact (Head - Orange - No Sound)"] = {
162542,
162544,
},
["TEMPLATE - Gender Specific Transform"] = {
162549,
},
["变形巨魔"] = {
162551,
},
["无尽之夜"] = {
162552,
},
["变形阿格瑞亚"] = {
162553,
},
["暗影之界"] = {
162563,
},
["Trillium Geode Death Tracker"] = {
162566,
281709,
},
["召唤肯瑞托法师"] = {
162567,
162643,
162646,
180496,
184950,
},
["毁灭者之力"] = {
162569,
},
["飞弹烟幕"] = {
162572,
},
["Deliver Schematics"] = {
162573,
},
["Assist Dwarves"] = {
162575,
},
["Garrison Activate Building Test"] = {
162582,
},
["星辰歼灭"] = {
162586,
162597,
},
["AICast Targetting Template"] = {
162587,
170119,
},
["毒气药膏"] = {
162589,
162600,
},
["吸收孢子"] = {
162592,
},
["Cosmetic - Archimonde Fire (Sha)"] = {
162598,
},
["Prize Visual"] = {
162601,
},
["Ashran Horde QA Test Area Trigger"] = {
162603,
},
["Ashran Alliance QA Test Area Trigger"] = {
162607,
},
["Temp Earth Fury Wall Spawn"] = {
162613,
},
["纯净之月"] = {
162620,
162652,
},
["Depress Plunger"] = {
162626,
},
["召唤加洛克"] = {
162645,
},
["Shields Up!: Telaari Crystal Glow"] = {
162648,
},
["召唤阿格瑞亚"] = {
162650,
},
["Summon Agrea Aura"] = {
162654,
},
["Ashran Currency Reset"] = {
162656,
},
["活体之山碎片"] = {
162658,
},
["液化"] = {
162661,
164459,
321786,
321813,
321814,
321815,
440900,
452395,
1285423,
},
["Debug - Garrison - Push Need - Skaggit Becomes a Townie"] = {
162669,
},
["活体之山微粒"] = {
162674,
},
["渗漏的火药桶"] = {
162676,
},
["狂野的奥能"] = {
162687,
},
["视野"] = {
162680,
187396,
229485,
229594,
229609,
447227,
},
["Cancel Vision"] = {
162681,
162755,
162756,
},
["Blackrock: Dam Staff Scene"] = {
162685,
},
["Stamper Collision"] = {
162691,
162731,
},
["弗特莱"] = {
162694,
},
["血爪绳索"] = {
162695,
162718,
},
["Stat Negation Aura - Agility DPS"] = {
162697,
},
["Stat Negation Aura - Strength DPS"] = {
162698,
},
["Stat Negation Aura - Intellect DPS"] = {
162699,
},
["Stat Negation Aura - Agility Tank"] = {
162700,
},
["Stat Negation Aura - Intellect Healer"] = {
162701,
},
["Stat Negation Aura - Strength Tank"] = {
162702,
},
["携带板条箱"] = {
162706,
171187,
171198,
171205,
172990,
173166,
188220,
189451,
},
["Debug - Garrison - Push Need - Put Peon to Work"] = {
162707,
},
["Garrison - Farm - Fear Peons"] = {
162708,
},
["Shields Up!: Telaari Crystal Glow Flavor"] = {
162709,
},
["Debug - Garrison - Push Need - Put Peon to Work, Self"] = {
162712,
},
["Rope Channel (current target)"] = {
162713,
},
["Debug - Garrison - Impose Need, Put Peon to Work (Skaggit)"] = {
162714,
},
["Sleet Cosmetic"] = {
162715,
},
["Summon Raindash"] = {
162716,
},
["被叉住的恐惧渡鸦"] = {
162717,
},
["Cosmetic Cave Fog"] = {
162719,
},
["释放欧林"] = {
162720,
},
["Challenge of the Masters: Blade Pulled Alliance Kill Credit"] = {
162725,
},
["No'losh Stalker Death Cosmetic"] = {
162727,
},
["Cosmetic - Orc Male Carrying Leather Bags"] = {
162728,
},
["Saberon Slay Dread Raven"] = {
162732,
},
["巫师领主的召唤"] = {
162735,
162736,
162737,
},
["确认中"] = {
162743,
163215,
164610,
166877,
172040,
172043,
172056,
172083,
172104,
172105,
172414,
192963,
312159,
},
["Not Without My Honor: Alliance - Open Fake Chest Kill Credit"] = {
162766,
},
["断筋后翻"] = {
162769,
},
["鸦人禁闭卷轴"] = {
162770,
},
["Play Client-Side Scene: Head Toward Shattrath"] = {
162771,
},
["震天怒吼"] = {
162772,
164582,
332682,
332687,
332692,
332695,
332696,
332698,
346663,
},
["召唤贝尔玛拉"] = {
162791,
},
["test!!!"] = {
162795,
281461,
},
["Summon Dialog Bunny"] = {
162799,
169872,
178332,
},
["恶梦之敌"] = {
162801,
},
["Nightmare Aggro Visual"] = {
162804,
},
["Nightmare Orb Spawn Flavor"] = {
162888,
},
["大地之赐"] = {
162894,
162895,
},
["紧急降落"] = {
162898,
},
["Scene: The Only Way to Travel"] = {
162900,
163628,
},
["作战士气"] = {
162902,
},
["魔法之尘"] = {
162948,
},
["Cosmetic - Sleep Zzz Breakable, Low"] = {
162907,
},
["毒血"] = {
162908,
202314,
},
["未来之眼"] = {
162913,
},
["督军之魂"] = {
162915,
},
["梦魇之火"] = {
162919,
193395,
221067,
},
["惊声尖啸"] = {
162922,
162924,
},
["梦魇迷惑"] = {
162923,
},
["Holding Desk"] = {
162935,
},
["Scene: Miall Runs Off"] = {
162937,
},
["NLC Encounter Grid Test"] = {
162938,
},
["召唤联盟士兵"] = {
162943,
},
["召唤米阿尔"] = {
162944,
162945,
163646,
163655,
},
["裂肉骨刺"] = {
162949,
162951,
165115,
169585,
},
["排队等待魔古山守护者场景战役"] = {
162952,
},
["排队等待神秘宝库场景战役"] = {
162953,
},
["排队等待恐惧临近场景战役"] = {
162954,
},
["排队等待夏柯希尔的梦魇场景战役"] = {
162955,
},
["排队等待永春台场景战役"] = {
162956,
},
["排队等待赞达拉的背水一战场景战役"] = {
162957,
},
["排队等待被遗忘的深渊场景战役"] = {
162958,
},
["排队等待修身殿场景战役"] = {
162959,
},
["排队等待风暴之巅场景战役"] = {
162960,
},
["排队等待锦绣谷之殇场景战役"] = {
162961,
},
["排队等待复仇之门场景战役"] = {
162962,
},
["排队等待地下堡垒场景战役"] = {
162963,
},
["排队等待暴君的黄昏场景战役"] = {
162964,
},
["Cancel Scene Test"] = {
162965,
},
["Garrison - Goblin Explosives - Dustcloud"] = {
162966,
},
["Garrison - Goblin Explosive Charge - Detonate - Damage"] = {
162967,
},
["Ka-caw"] = {
162970,
},
["烈焰攻城车"] = {
162971,
},
["炽燃"] = {
162973,
},
["旋转打击"] = {
162974,
220970,
},
["梦魇兽马桩"] = {
163022,
},
["Area Trigger - Botani Bloom"] = {
162983,
},
["Blackrock: Backup Building Explosion"] = {
162988,
},
["强化攻城车"] = {
162989,
},
["Sleepy Splash"] = {
162991,
},
["Summon Iktis"] = {
162993,
},
["梦魇兽缰绳"] = {
162997,
},
["超充能攻城车"] = {
163002,
},
["爆破攻城车"] = {
163003,
163004,
},
["Cosmetic - SitChairHigh and Eat Meat Breakable"] = {
163005,
},
["Cosmetic - SitChairMed and Eat Meat Breakable"] = {
163006,
1225595,
},
["Cosmetic - Combat Attack Offhand (Thrust) (No Target)"] = {
163012,
},
["战火梦魇兽"] = {
163016,
},
["土之协调"] = {
163018,
},
["风之协调"] = {
163019,
},
["火之协调"] = {
163020,
411650,
},
["水之协调"] = {
163021,
},
["Shattered Hand: Bridge Explosion"] = {
163023,
},
["逃脱的生命精华"] = {
163026,
163027,
},
["破魔者吟唱"] = {
163028,
},
["Escaping Life Essence Area Trigger"] = {
163029,
},
["排队等待围攻龙眠神殿"] = {
163031,
},
["排队等待死亡之翼的陨落"] = {
163032,
},
["Summon Snowfury (Spawned)"] = {
163033,
},
["Shattered Hand: Felbreaker FX"] = {
163034,
},
["跳下"] = {
163036,
190857,
190862,
199132,
200948,
200972,
218382,
320569,
431092,
},
["Bubble Effect (Until Canceled)"] = {
163038,
},
["白鬼硫酸"] = {
163042,
},
["追随者：魔导师克雷拉斯"] = {
163043,
},
["追随者：魔导师赛琳娜"] = {
163044,
},
["白鬼炸弹"] = {
163047,
163051,
},
["召唤塞泰之子"] = {
163049,
},
["附魔武器刷新"] = {
163050,
},
["Garrison - Attack - Complete Kill Credit"] = {
163052,
},
["狂热咆哮"] = {
163054,
169775,
},
["Purple Bonfire"] = {
163055,
163056,
},
["丢水桶"] = {
163060,
217784,
},
["Bringing Down the Canyon (Fire)"] = {
163066,
},
["Garrison - Goblin Explosive Charge - Detonate Precast Advert"] = {
163067,
},
["邪教雕像"] = {
163068,
163072,
170444,
},
["Bringing Down the Canyon (Air)"] = {
163069,
},
["精美雕像"] = {
163070,
},
["Bringing Down the Canyon (Earth)"] = {
163071,
},
["衰弱感染"] = {
163074,
278190,
},
["经验丰富"] = {
163079,
341235,
},
["Permanent Feign Death ( Untrackable) (no Stun)"] = {
163090,
167084,
},
["Permanent Stun (No Visual)"] = {
163091,
},
["Cosmetic - Amber Gas State"] = {
163094,
},
["灌魔"] = {
163095,
171991,
172013,
214336,
},
["Enchanted Armament - Periodic"] = {
163096,
},
["Borrow Weapons"] = {
163104,
163117,
163118,
},
["Ping Trash Shaman"] = {
163105,
},
["Don't Imbue Aura"] = {
163106,
},
["菲奥拉的解药"] = {
163107,
},
["硫磺之怒"] = {
163108,
},
["Force Cast - Wake up the Gnome"] = {
163114,
},
["驱使"] = {
163121,
163125,
},
["白骨吉他"] = {
163123,
},
["Tiger Trigger"] = {
163128,
163129,
},
["Borrow Weapon"] = {
163131,
},
["Summon - Paralyzed Herbalist"] = {
163132,
},
["召唤钢铁部落战争兽载具"] = {
163139,
163158,
},
["召唤蚀脑真菌"] = {
163141,
},
["召唤真菌食肉者"] = {
163142,
},
["高阶鸦语者"] = {
163148,
},
["In Stocks"] = {
163149,
},
["收回爪子"] = {
163150,
},
["附魔武器"] = {
163167,
173467,
173472,
178168,
},
["Tiger Target Selector"] = {
163154,
163156,
},
["Despawn Active Weapons"] = {
163159,
},
["暗色龙鳞"] = {
163216,
},
["研磨灵魂"] = {
163165,
163238,
163239,
},
["深海鳞片"] = {
163218,
},
["棱彩鳞片"] = {
163220,
},
["Ominous Portents: Generic Quest Zone-Specific 23 Invisibility"] = {
163172,
},
["玄牛雕像"] = {
163177,
},
["冰冷的龙鳞"] = {
163222,
},
["死亡探测"] = {
163184,
},
["放置战利品"] = {
163185,
473204,
1226254,
1226257,
1226258,
},
["蛛魔几丁质"] = {
163223,
214493,
214494,
},
["Pause (1 second)"] = {
163187,
},
["冰虫鳞片"] = {
163224,
},
["厚裂蹄牛皮"] = {
163225,
},
["水晶能量皮革"] = {
163226,
},
["魔鳞"] = {
163228,
320904,
},
["垂死烈焰"] = {
1258738,
1258739,
1260083,
1260092,
1260520,
1264704,
1264705,
},
["魔皮"] = {
163229,
194167,
194168,
194169,
},
["布尔特的锤子"] = {
163197,
},
["虚空龙鳞"] = {
163230,
},
["眼镜蛇鳞片"] = {
163231,
},
["风鳞"] = {
163232,
},
["Taking Notes"] = {
163207,
164999,
},
["Throw (Garrison Ambient), Axe Sticks"] = {
163213,
},
["Garrison Ambient, Axe Sticks, bullseye"] = {
163217,
},
["反光棱柱"] = {
163260,
},
["Garrison Ambient, Axe Sticks, Choose loc"] = {
163221,
},
["勇气点数+100"] = {
163227,
},
["召唤磨魂者"] = {
163234,
},
["磨魂"] = {
163235,
163363,
163364,
},
["On Arrival Despawn"] = {
163237,
},
["欧克碾压"] = {
163243,
163244,
},
["Blackrock: Arming Prisoners (H)"] = {
163246,
},
["摘下面具"] = {
163251,
},
["离开洞穴"] = {
163255,
},
["Coldtusk Knockback Aura"] = {
163258,
},
["玩家练习掷斧（要塞）"] = {
163259,
},
["Garrison Ambient, Axe Sticks, Choose loc, For Players"] = {
163261,
},
["Garrison Ambient, Axe Sticks, Near Bull, 10 oclock"] = {
163262,
},
["Blackrock: Khadgar to Dam"] = {
163263,
},
["Garrison Ambient, Axe Sticks, Near Bull, 2 oclock"] = {
163265,
},
["Void Wraith Aura"] = {
163266,
},
["棱光反射"] = {
163267,
},
["鸦语者营地"] = {
163268,
},
["真气珠"] = {
163271,
163272,
179124,
327561,
},
["食人魔陷阱"] = {
163275,
163277,
163278,
163279,
163303,
163304,
163305,
163306,
163307,
163390,
163642,
166568,
177391,
177392,
177395,
177396,
},
["筋腱撕裂"] = {
163276,
163498,
},
["Garrison Ambient, Axe Sticks, Near Bull, 7 oclock"] = {
163280,
},
["Garrison Ambient, Axe Sticks, Near Bull, 6 oclock"] = {
163281,
},
["Garrison Ambient, Axe Sticks, Near Bull, 5 oclock"] = {
163282,
},
["Garrison - Target Axe - Lootable"] = {
163285,
},
["扭曲奥能"] = {
163297,
},
["Attach Spell Template"] = {
163298,
},
["Carry Weapons"] = {
163300,
},
["热血咆哮"] = {
163302,
213697,
213698,
214996,
214998,
336651,
},
["狂乱突袭"] = {
163312,
163318,
163323,
},
["Blackrock: Dam Explosion"] = {
163319,
},
["Work Anvil"] = {
163328,
},
["Frostfire - Garrison - Horde - Bind"] = {
163331,
},
["Garrison - Summon Lightning Strike"] = {
163335,
},
["Dark Portal: Soul Train"] = {
163341,
},
["Deaggro > 100yds"] = {
163343,
163344,
},
["Vorka Spawn"] = {
163348,
},
["游侠岗哨起始"] = {
163350,
163351,
163354,
163355,
},
["瓦解之视"] = {
163352,
163353,
165526,
165537,
176619,
176620,
176731,
176736,
},
["奥术残片"] = {
163915,
166193,
},
["爆破小队"] = {
163362,
470172,
473075,
473077,
473078,
},
["众望所归"] = {
163366,
163368,
163369,
163370,
},
["Ga'nar Full Shovel Visual"] = {
163367,
},
["收获孢子"] = {
163371,
},
["示好"] = {
163375,
},
["Iktis transition out to hub"] = {
163383,
},
["跳跃伏击"] = {
163384,
171917,
},
["Garrison - Nagletest - Create Unit"] = {
163385,
},
["召唤塞林"] = {
163387,
163436,
172899,
279688,
279689,
},
["A Taste of Iron: Summon Aura"] = {
163388,
},
["群体爪牙击杀"] = {
163392,
},
["坚韧奔行者"] = {
163393,
},
["Summon - Paralyzed Troop 001"] = {
163394,
},
["Earthworker Backpack"] = {
163398,
},
["Summon - Paralyzed Troop 002"] = {
163401,
},
["Summon - Paralyzed Troop 003"] = {
163403,
},
["打扫"] = {
163405,
259906,
259907,
267220,
},
["责问"] = {
163408,
471274,
471276,
1245372,
},
["冰霜之地"] = {
215182,
215323,
246264,
261172,
261174,
300715,
303473,
303518,
341920,
341923,
353143,
353144,
},
["Gorgrond Vine Burrow"] = {
163412,
},
["劈斩"] = {
163414,
163581,
164588,
164595,
262308,
337214,
383873,
383877,
},
["CK Test Transform"] = {
163418,
},
["Meet Us at Starfall Outpost: Quest Abandon"] = {
163419,
},
["蕾希事件"] = {
163425,
173420,
},
["身中数箭"] = {
163426,
},
["召唤戈鲁科尔"] = {
163428,
163873,
171565,
173158,
},
["Draenei Mining Operation"] = {
163429,
},
["Garrison Ambient, Axe Sticks, dmg, For Players"] = {
163430,
},
["先祖之风光环"] = {
163438,
},
["召唤游侠达坎"] = {
163442,
},
["召唤游侠卡尔娅"] = {
163443,
},
["Krikka Spawn"] = {
163444,
},
["Ga'nar Escapes Scene"] = {
163452,
},
["收集不稳定的黑石"] = {
163453,
},
["正在携带不稳定的黑石"] = {
163454,
},
["投掷不稳定的矿石"] = {
163455,
},
["Periodically Check Demon Creator for Stealth"] = {
163460,
},
["Ancestral Wind Give"] = {
163462,
},
["Trigger Miall"] = {
163467,
},
["Miall Stand"] = {
163470,
},
["统御之力"] = {
173151,
326267,
345181,
359710,
360697,
},
["古加尔的传送"] = {
163474,
},
["Miall Spawn"] = {
163475,
},
["Kill Credit: Miall"] = {
163476,
},
["Show Pale Spawn Points"] = {
163478,
163479,
166122,
},
["Depot Leash Aura"] = {
163480,
},
["Credit - Dead Fungal Heart"] = {
163481,
},
["Standing Anim"] = {
163482,
},
["Draenei Mining Operation Impact"] = {
163484,
},
["炼金师的大锅 - 塔拉多幽兰"] = {
163486,
167619,
},
["炼金师的大锅 - 拟态莲"] = {
163487,
167618,
},
["炼金师的大锅 - 寒霜草"] = {
163488,
},
["炼金师的大锅 - 炎火草"] = {
163489,
167623,
},
["炼金师的大锅 - 捕蝇草"] = {
163490,
167617,
},
["炼金师的大锅 - 烁星花"] = {
163491,
167621,
},
["炼金师的大锅 - 纳格兰箭叶花"] = {
163493,
167620,
},
["钢铁炸药"] = {
163494,
},
["爆破炸弹"] = {
215759,
337610,
},
["苦痛符文"] = {
163502,
163503,
},
["Firestorm - v2 Aura"] = {
163504,
},
["Open: Anguish"] = {
163513,
},
["Open: Shadows"] = {
163514,
},
["Open: Darkness"] = {
163515,
},
["Scene: Miall Scale Wall"] = {
163519,
},
["取消"] = {
163520,
202695,
345030,
357598,
369041,
369042,
388506,
397202,
406811,
416135,
427372,
439750,
441911,
464987,
464988,
1215862,
1221471,
1232735,
1232932,
1234298,
1244992,
1290468,
1299623,
},
["阴影臭气弹"] = {
163523,
},
["Iron Bastion Progress A"] = {
163524,
},
["Iron Bastion Progress B"] = {
163525,
},
["Iron Bastion Progress C"] = {
163526,
},
["Iron Bastion Progress D"] = {
163527,
},
["Iron Bastion Progress E"] = {
163528,
},
["Iron Bastion Progress F"] = {
163529,
},
["Iron Bastion Progress G"] = {
163530,
},
["Interact Spell (Cure)"] = {
163531,
},
["黑石板甲护手"] = {
163536,
163537,
},
["Summon - Ragari"] = {
163542,
},
["Ore Achievement Completed"] = {
163543,
163556,
},
["奥术光环"] = {
163546,
298615,
1250712,
1264016,
},
["Summon Grulkor to Finale"] = {
163552,
},
["Draenei Carrying a Plank"] = {
163553,
},
["Set Player To Check for Combat"] = {
163555,
},
["副手斩杀"] = {
163558,
},
["Summon - Ragari 002"] = {
163561,
},
["Summon - Ragari 004"] = {
163566,
},
["Summon - Ragari 003"] = {
163567,
},
["Complete the Achievement"] = {
163569,
},
["星空免疫"] = {
163572,
},
["追随者：莫克斯·剑吼"] = {
163574,
},
["奴隶主杀手"] = {
163577,
},
["召唤怪物"] = {
163578,
163595,
163596,
340396,
},
["Alternate Power Bar"] = {
163584,
163585,
},
["Force Player to Summon Monsters"] = {
163588,
},
["蛮力打击"] = {
163589,
},
["Scene: Sethekk Ritual Circle A"] = {
163591,
},
["The Pride of Lok-rath: Summon Uruk Foecleaver"] = {
163593,
},
["投掷飞斧"] = {
163597,
163598,
173112,
173113,
},
["脱离战斗"] = {
163600,
432631,
1247606,
},
["Combat Ping Aura"] = {
163601,
},
["休眠的古树"] = {
163605,
},
["践踏仪式之环"] = {
163609,
},
["Iron Bastion Scene"] = {
163618,
},
["联盟传送"] = {
226284,
},
["追随者：米阿尔"] = {
163629,
},
["Ping Firestorm Stalker"] = {
163631,
},
["Firestorm V2 - Targeting"] = {
163632,
},
["Firestorm V2 - Pick Stalker to Fire"] = {
163634,
},
["Firestorm V2 - Missile"] = {
163636,
},
["Trigger Artillery Strike"] = {
163638,
},
["Draenei Crystalsmithing"] = {
163643,
},
["好好干活"] = {
163645,
},
["召唤克罗曼"] = {
163647,
163652,
},
["Scene: Sethekk Ritual Circle B"] = {
163656,
},
["Scene: Sethekk Ritual Circle C"] = {
163658,
},
["Update Interactions (Area 150 yds)"] = {
163659,
166555,
},
["Cancel Combat Check Aura"] = {
163660,
},
["古加尔之夜"] = {
163661,
},
["脉冲高热"] = {
163666,
},
["Flamethrower \"Regen\""] = {
163667,
},
["Cancel Ore Carry"] = {
163673,
},
["多彩生长"] = {
163679,
},
["Cosmetic - Orange Acid Spew"] = {
163680,
},
["锯木头"] = {
163681,
283079,
},
["铲土"] = {
163682,
},
["脚下生风"] = {
163683,
},
["想活命的话就跟我走"] = {
163684,
},
["棱镜"] = {
243775,
252905,
},
["缚法之焰"] = {
163692,
},
["摧毁战争机器"] = {
163688,
163795,
165724,
},
["血红之球"] = {
166591,
},
["事件经验奖励"] = {
163693,
},
["Debug - Garrison - Push Need - Ground Target"] = {
163695,
},
["Tanaan Prisoner: Chain to Neck"] = {
163701,
},
["野蛮恢复"] = {
163705,
},
["闪耀之尘"] = {
163707,
335012,
},
["缚法篝火"] = {
163708,
},
["Carry Hay"] = {
163709,
218099,
},
["Garrison - Attack - Goren Eating Building, Target Impact"] = {
163717,
},
["Summon - Ragari (Exploring The Bloom)"] = {
163718,
},
["演奏竖琴"] = {
163720,
311139,
386734,
},
["Summon Goren Ambusher"] = {
163729,
163730,
164893,
},
["Lumber Mill/ Sparring Arena Choice"] = {
163731,
164025,
},
["Ping Crystal - Deactivate [INTERNAL ONLY]"] = {
163732,
},
["格斗竞技场岗哨"] = {
163734,
163735,
164027,
164029,
171462,
171463,
171865,
171866,
180988,
180990,
},
["伐木场岗哨"] = {
163736,
163737,
164026,
164028,
171440,
171460,
171868,
171869,
180989,
180991,
},
["污血"] = {
184357,
255559,
255592,
260670,
},
["灰尘拍打"] = {
163745,
},
["Outcast Fire Missile State"] = {
163746,
},
["Malfunctioning Crystal Aura [INTERNAL ONLY]"] = {
163748,
},
["Destroy That Dummy"] = {
163749,
},
["钢铁怒吼"] = {
163753,
163754,
},
["寡妇蛛母"] = {
163758,
},
["Summon Scout Valdez"] = {
163761,
},
["白霜守护者"] = {
163766,
},
["食人魔齿链"] = {
163767,
},
["扔出鱼"] = {
217402,
240780,
240781,
240793,
260533,
269927,
373945,
399941,
399943,
},
["Blackrock: Cave to Ridge"] = {
163770,
},
["Shadowmoon: Ner'zhul Reveal"] = {
163772,
},
["血槌"] = {
163773,
277014,
},
["Cosmetic - Attack Unarmed w/Large Metal Sound (seen only by caster)"] = {
163774,
},
["Cosmetic - Arakkoa Outcast Read Scroll"] = {
163775,
},
["Goren Emerge from Vertical Wall"] = {
163779,
},
["Blackrock Dam: Force Phase"] = {
163783,
},
["爆炸蘑菇"] = {
163784,
},
["Injured Crewman Healing Tracker Dummy"] = {
163787,
},
["Injured Crewman Healing Tracker"] = {
163788,
},
["Goren Climb a Wall"] = {
163789,
},
["包扎"] = {
163792,
192960,
249236,
255316,
258651,
269034,
274450,
280642,
283345,
284984,
285202,
292072,
305584,
308000,
312580,
318032,
343928,
344309,
361386,
373544,
385014,
387050,
387632,
389988,
390292,
390798,
411120,
429896,
429975,
440056,
441147,
472753,
1220960,
1224464,
1225978,
1228234,
1233967,
1237363,
1241221,
1265337,
1288446,
},
["特殊闪避"] = {
163797,
},
["Dark Portal: Looming Army"] = {
163799,
},
["灵魂消散"] = {
163800,
163801,
169694,
},
["The Dark Star Cometh"] = {
163805,
},
["Dark Portal: Khadgar Sets Off Bombs"] = {
163806,
},
["Dark Portal: Gul'dan Reveal"] = {
163807,
},
["能量偏转"] = {
163814,
},
["摧毁图腾"] = {
163819,
184060,
191525,
192481,
192952,
200413,
262225,
},
["I am a Draenei Wheelbarrow"] = {
163821,
},
["蜈蚣掘石"] = {
163824,
},
["神圣灵气"] = {
163825,
163826,
},
["跳跃至跳跃点"] = {
163828,
},
["传送至跳跃点"] = {
163829,
},
["Summon Intro Dread Raven"] = {
163831,
243303,
},
["Quiet Suicide"] = {
163832,
167319,
173279,
},
["虫洞传送"] = {
163833,
163834,
163835,
163836,
163837,
163838,
163839,
163840,
163841,
163842,
207123,
207130,
207131,
207132,
207136,
},
["勇士之耀"] = {
163869,
164012,
164107,
164123,
164139,
164151,
164213,
164221,
164407,
164415,
164420,
},
["啃噬"] = {
163871,
329032,
385145,
398988,
398997,
443336,
443342,
443361,
443511,
450042,
450047,
450048,
450440,
450532,
456138,
456271,
471076,
1227962,
1232610,
1236494,
1244258,
1262579,
1262581,
1262637,
1295920,
1307098,
1307144,
1310257,
},
["Pack Talbuk Aura [INTERNAL ONLY]"] = {
163872,
165141,
},
["Uber Mana Regen"] = {
163874,
},
["打脸的嗜血攻击"] = {
163880,
163883,
164015,
164017,
164018,
164019,
},
["召唤角斗士"] = {
163881,
163899,
},
["Cosmetic - Mushroom Infection"] = {
163889,
163892,
163894,
},
["Launch A Deal With Darkness"] = {
163890,
},
["Labor Beam"] = {
163893,
},
["坦克突入"] = {
163895,
},
["Labor Beam (Wood)"] = {
163896,
},
["We Need An Outpost - Abandon"] = {
163901,
163904,
163905,
},
["碎骨巨石"] = {
163902,
163903,
},
["Cosmetic - Orange Gas State (12.00)"] = {
163907,
},
["Holding Spear [INTERNAL ONLY]"] = {
163908,
},
["幽光射线"] = {
163910,
163911,
168484,
168486,
},
["Glimmer Beam Visual"] = {
163914,
},
["抓住小鬣蜥人"] = {
163917,
},
["AE Ping"] = {
163919,
},
["Intro Narrator"] = {
163922,
198289,
},
["Plant Mana Bomb"] = {
163928,
},
["不要打我！"] = {
163932,
},
["击退包含光环"] = {
163934,
},
["祝我好运"] = {
163935,
},
["击退锁定"] = {
163937,
},
["碎骨巨石击退"] = {
163938,
},
["燃烧之地"] = {
163940,
228910,
},
["Carrier Has Arrived: Summon Thaelin Darkanvil"] = {
163942,
},
["消灭霉菌：烧光真菌"] = {
163944,
},
["Carrier Has Arrived: NPCs Laughing - QZ-S 1 Aura Vision Rq'd"] = {
163945,
},
["Cosmetic - Orange Gas State - Base (8.00)"] = {
163946,
},
["Carrying Outcast Basket"] = {
163951,
},
["碎骨巨石传送"] = {
163956,
},
["Can Use Slam"] = {
163961,
},
["Cancel 163961 on Brute"] = {
163962,
},
["Carrier Has Arrived: Mod Aura Vision - Quest-Specific 1"] = {
163963,
},
["Fire Pillar Steam Timer"] = {
163967,
},
["钢铁之星Mk. III型"] = {
163969,
163972,
163979,
},
["Fire Pillar Steam Cosmetic"] = {
163970,
},
["剧毒冲击"] = {
163975,
163977,
316607,
},
["剧毒之球"] = {
163982,
163983,
},
["浓稠胆汁"] = {
163991,
163993,
},
["爆裂胆汁"] = {
163996,
163998,
},
["奥金顿传送门"] = {
164001,
},
["范围内：偏移"] = {
164007,
},
["范围内：复制"] = {
164008,
},
["Summon Goren Ambusher Prevention"] = {
164011,
},
["Summon Gronn/Rexxar"] = {
164016,
164056,
164085,
},
["Blackrock: Khadgar Water Portal"] = {
164031,
},
["Your Base, Your Choice - Abandon"] = {
164032,
164033,
164034,
},
["Shooting Gallery Teleport"] = {
164041,
},
["Taste of Iron Game Aura"] = {
164042,
},
["Cancel Game Aura"] = {
164043,
},
["Nagrand Warriders Encounter: Earth Dust Cloud, Small Trail"] = {
164045,
},
["商旅的梦魇"] = {
164048,
},
["召唤机械切割者5000"] = {
164050,
},
["Kill Credit - Kickboxer Vaandaam"] = {
164055,
},
["Rumble 2"] = {
164060,
},
["激活钢铁之星"] = {
164062,
},
["范围内：强固"] = {
164069,
},
["Kill Credit - Y'kish"] = {
164070,
},
["电能重击"] = {
164073,
},
["毁灭共鸣：偏移"] = {
164075,
164086,
},
["毁灭共鸣：强固"] = {
164076,
164088,
},
["毁灭共鸣：复制"] = {
164077,
164096,
},
["液压飞踢"] = {
164078,
},
["Kill Credit - Bruto"] = {
164079,
},
["Garrison - Attack - Goren Spawn in"] = {
164082,
},
["Carrying Crucible"] = {
164083,
},
["加满油表"] = {
164089,
},
["Test - Get Adverts"] = {
164097,
},
["Defending the Mine [INTERNAL ONLY]"] = {
164099,
},
["Shredder Ride Vehicle"] = {
164101,
},
["强力一击"] = {
164102,
170099,
199772,
259899,
270478,
287712,
295992,
361399,
368662,
386532,
418566,
1313630,
},
["Holding Spear"] = {
164104,
164121,
},
["战喉之道"] = {
164110,
164116,
164117,
164118,
164119,
164120,
},
["武器销毁"] = {
164122,
},
["Anims: Hover -> Stand"] = {
164126,
},
["鬣蜥人吞食水晶"] = {
164129,
},
["召唤 - 奥金顿之灵"] = {
164130,
164146,
164147,
164148,
164149,
164150,
164152,
164153,
},
["Investigating"] = {
164132,
},
["瓦安达姆的复仇"] = {
164133,
164134,
164135,
164136,
},
["携带武器"] = {
164137,
216352,
259749,
441008,
1258238,
},
["Kill Credit Anima"] = {
164138,
},
["Quest Object Interact"] = {
164141,
},
["伐木机残骸"] = {
164142,
},
["萨莎的迅捷"] = {
164143,
164144,
164145,
},
["卡什德拉克的致命一击"] = {
164154,
164156,
164158,
164159,
},
["Kill Credit Weaponizer Brak"] = {
164155,
},
["Spawn Shredder Debris"] = {
164157,
},
["Garrison - Attack - Stage 2 - Assign Invasion Kill Credit"] = {
164160,
},
["Kill Credit - Heart of Zangar"] = {
164162,
},
["劈砍猛击"] = {
164163,
},
["Accept Quest"] = {
164164,
164165,
164289,
164292,
177308,
178185,
180505,
181058,
181059,
181060,
181061,
185746,
186701,
191185,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage"] = {
164169,
},
["Shredder Debris Missile"] = {
164172,
164184,
164185,
},
["奴隶主布隆相移"] = {
164174,
},
["BFC9000"] = {
164175,
},
["黑石炸弹"] = {
164183,
164187,
164236,
164237,
164238,
168102,
168112,
168370,
168373,
168386,
169013,
169014,
169016,
},
["Enslaved Elemental"] = {
164190,
},
["50,000伏特"] = {
164224,
},
["Garrison - Attack - Assign Invasion Kill Credit, Stage 2"] = {
164195,
},
["G-14 Buster Rocket Tag"] = {
164196,
},
["Play Client-Side Scene: Weaponizer Brak Leaves"] = {
164199,
},
["Kill Credit Mangled Gronn"] = {
164200,
},
["从要塞飞往塔拉多"] = {
164201,
164244,
},
["And Justice for Thrall: Play Cinematic in Scenario w/Teleport"] = {
164204,
177101,
},
["And Justice for Thrall: Play Cinematic on Gorehowl w/o Teleport"] = {
164205,
177082,
},
["And Justice for Thrall: End of Cinematic 02 - Teleport to the Stones of Prophecy"] = {
164208,
},
["找掩护"] = {
164209,
164210,
164211,
},
["阿卡尼的废除"] = {
164214,
164215,
164216,
164217,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage, Sub-boss"] = {
164219,
},
["霜狼战狼"] = {
164222,
},
["伊基什的幻影"] = {
164223,
164229,
164230,
},
["奥能新星：偏移"] = {
164252,
},
["燃烧箭"] = {
164234,
166186,
166805,
177641,
177642,
},
["Achivement Credit"] = {
164239,
164711,
164737,
176322,
176326,
176328,
178379,
187045,
188429,
207766,
215376,
233346,
253603,
316724,
335976,
335978,
336172,
358178,
366295,
391315,
391363,
415430,
418804,
455604,
1216776,
1271933,
},
["伤口出血"] = {
164241,
},
["Rejuvenating Mushroom L1 VISUAL"] = {
164246,
},
["Give Item - Shelly's Report"] = {
164249,
},
["召唤鬣蜥人地下载具"] = {
164250,
164333,
164359,
164360,
164361,
170549,
},
["大脚飞踢"] = {
164251,
276992,
},
["Felled Demon"] = {
164256,
164267,
},
["穿透射击"] = {
164264,
164271,
164279,
199210,
289850,
459783,
},
["Taking the Fight to Nagrand: Flight from Alliance Garrison to Nagrand"] = {
164269,
},
["隧道践踏"] = {
164270,
},
["邪能变幻"] = {
164274,
},
["脆弱表皮"] = {
164275,
},
["Summon Malfunctioning Crystal"] = {
164277,
},
["倒刺箭幕"] = {
164278,
164370,
164371,
164373,
164374,
164648,
166896,
166914,
166923,
},
["任务：杀死腐化的野兽"] = {
164281,
},
["Gul'dan's Prison: Summon Aura A"] = {
164282,
},
["Gul'dan's Prison: Summon Aura B"] = {
164283,
},
["Gul'dan's Prison: Summon Aura C"] = {
164284,
},
["Rivett Transition"] = {
164285,
},
["Summon Felbreaker A"] = {
164286,
},
["Summon Felbreaker B"] = {
164287,
},
["Summon Felbreaker C"] = {
164288,
},
["失控蔓生"] = {
164290,
164296,
164302,
164306,
164375,
164554,
164556,
},
["Felbreaker Soul FX"] = {
164308,
},
["Ashran Lane Mob Scaling Aura"] = {
164310,
},
["Kickback Targetting"] = {
164312,
},
["Taking the Fight to Nagrand: Flight from Horde Garrison to Nagrand"] = {
164317,
},
["塞泰的诅咒"] = {
164329,
},
["鬣蜥人伪装"] = {
164332,
183110,
},
["Curse of Sethe Impact"] = {
164335,
},
["传送至偏移"] = {
164336,
},
["塔隆戈尔之怒"] = {
164338,
},
["地下穿行"] = {
164339,
},
["破魔者免疫"] = {
164344,
},
["Give Item - Perfect Pelts"] = {
164345,
},
["Hatred Undying: Completion Spell"] = {
164346,
},
["召唤布里安·煤屑"] = {
164347,
166725,
},
["萨格雷伪装"] = {
164353,
164354,
176568,
176569,
},
["帝王之令"] = {
164358,
},
["收集狼皮"] = {
164365,
},
["Call of the Void Complete"] = {
164372,
},
["破魔者光束"] = {
164376,
164510,
164511,
},
["Rumble 1"] = {
164377,
},
["Carry Crystal"] = {
164379,
179875,
250309,
},
["Channel Into Crystal"] = {
164381,
},
["_JKL Performance Test"] = {
164383,
},
["Globule Cosmetics"] = {
164391,
},
["取消引导"] = {
164393,
},
["Garrison Cart Luggage"] = {
164395,
},
["Garrison Cart Rope Left"] = {
164400,
},
["召唤 - 守卫之灵"] = {
164401,
164402,
164404,
164405,
},
["战嚎箭雨"] = {
164403,
},
["战嚎引燃"] = {
164406,
},
["断肢的疯狂"] = {
164409,
164412,
164413,
164414,
},
["乔纳的正义"] = {
164416,
164417,
164418,
164419,
},
["Garrison Cart Rope Right"] = {
164422,
},
["Flying Pear"] = {
164423,
},
["断肢的篝火"] = {
164424,
164431,
164432,
},
["无畏挑战"] = {
164426,
},
["Cosmetic Jump Charge From Water"] = {
164434,
},
["Pear Explosion"] = {
164435,
},
["召唤小水滴"] = {
164437,
},
["Channel Shield"] = {
164442,
},
["Garrison - Update Conditional Spawns"] = {
164451,
},
["暗言术：癫"] = {
471800,
},
["移除鬣蜥人伪装"] = {
164453,
165121,
},
["Wor'gol Area Credit"] = {
164454,
},
["Hold Sword"] = {
164455,
214969,
},
["Summon - Qiana Moonshadow - Pale Fight"] = {
164473,
},
["打磨利爪"] = {
164474,
},
["迅捷猎豹形态"] = {
164476,
},
["召唤灵魂飞行至岗哨"] = {
164477,
166580,
},
["Summon Warlock"] = {
164483,
},
["巨槌践踏"] = {
164489,
},
["Summon Globules"] = {
164490,
},
["小憩"] = {
164495,
},
["Instantly Despawn Personal Phase"] = {
164496,
165853,
165854,
165910,
172128,
173046,
177800,
251273,
262676,
269345,
270989,
272384,
274629,
275693,
280048,
280138,
284761,
290777,
},
["Garrison - Attack - Stage 3 - Exit - Clean Up Units"] = {
164503,
},
["威吓"] = {
164504,
275338,
},
["虔诚治疗"] = {
164505,
174609,
255727,
272673,
307389,
},
["召唤沥青软泥怪"] = {
164509,
164528,
164529,
164534,
},
["Summon NPCs - Lieutenant A"] = {
164514,
164516,
},
["Summon NPCs - Lieutenant B"] = {
164515,
164517,
179716,
},
["Summon NPCs - Durotan"] = {
164518,
164519,
},
["Summon NPCs - Orgrim"] = {
164520,
164521,
},
["Summon NPCs - Everyone + Credit"] = {
164522,
},
["Summon NPCs - Boat"] = {
164523,
164524,
},
["Garrison - Goren scoot back"] = {
164526,
},
["Dark Portal: Power Spires N"] = {
164530,
},
["歌唱之刃"] = {
164532,
164533,
},
["开始对话"] = {
164536,
164537,
170763,
170787,
171090,
171122,
175319,
175320,
175322,
175323,
175324,
175325,
175326,
175327,
175775,
175776,
177682,
177683,
177685,
177700,
195073,
195085,
196954,
198417,
201962,
201964,
201966,
201968,
201969,
201970,
201974,
201975,
201978,
201985,
212441,
212442,
212443,
212444,
212445,
222500,
222525,
234102,
234307,
325198,
325199,
325200,
404345,
404346,
404347,
404348,
404349,
404350,
404351,
404352,
404353,
404354,
404985,
404986,
404987,
404988,
410697,
410986,
413603,
413604,
413673,
413674,
415931,
415937,
415959,
416027,
418302,
418304,
418307,
418310,
428686,
429511,
429795,
429813,
448901,
448902,
448905,
448907,
448908,
448911,
448913,
448916,
448982,
448985,
448989,
449780,
449781,
449782,
449783,
449784,
449785,
452907,
452937,
452939,
452998,
453025,
453832,
453833,
453834,
453835,
458261,
1244028,
},
["水之爆发"] = {
240725,
},
["Fel Touch"] = {
164540,
},
["召唤实验型钢铁切割者"] = {
164544,
},
["Kill Credit - Foreman Zipfizzle"] = {
164548,
},
["More Lazy Peons: Summon Motivated Peon"] = {
164552,
},
["Mounted Aura"] = {
164557,
},
["Dismounted Aura"] = {
164558,
},
["[DNT] Cosmetic - Heart & Shy State"] = {
164559,
},
["Kill Credit - Baros Runs to Barracks"] = {
164560,
},
["电磁瓦解"] = {
164563,
},
["Legion POI Currency Gain Spell"] = {
164565,
},
["Hattock Backup Kill Credit"] = {
164566,
},
["_JKL Swap Locations Test"] = {
164580,
},
["Send Personal Phase Begin Event On Periodic"] = {
164584,
},
["召唤安葛洛什碾压者"] = {
164591,
},
["岩石箭"] = {
164592,
169730,
213516,
316836,
},
["召唤汉瑟尔·重拳"] = {
164599,
164654,
},
["锋利兽爪"] = {
164600,
202110,
204056,
204061,
204155,
210637,
268525,
303080,
394465,
472524,
},
["迷茫的小马"] = {
164601,
},
["给予物品"] = {
164602,
262339,
264008,
304676,
304714,
346365,
},
["Draenor Master Alchemist"] = {
164606,
},
["追随者：欢乐机器人8000"] = {
164608,
},
["Bleeding Hollow: Holdout"] = {
164609,
},
["Bleeding Hollow: Trail of Flame"] = {
164611,
},
["追随者：薇薇安"] = {
164614,
},
["爆炸烈焰"] = {
167701,
469604,
},
["Adam's - Test Explosion Spell"] = {
164622,
},
["古尔丹"] = {
164623,
206500,
207728,
208903,
210277,
211101,
227260,
227290,
227398,
227399,
227400,
227401,
227639,
227682,
231228,
232852,
},
["迅猛甩击"] = {
164624,
164627,
164629,
164634,
},
["Range Buff"] = {
164626,
},
["Summon Qiana Moonshadow 001 (Follower Quest)"] = {
164640,
},
["被污染的水"] = {
291545,
295852,
296028,
296029,
296030,
297174,
305401,
},
["Trigger Kimzee"] = {
164647,
},
["Summon Luuka (Follower Quest)"] = {
164649,
},
["艾韵现身"] = {
164651,
},
["Channel Into Siege Munition"] = {
164652,
},
["Iyu - Abandon"] = {
164653,
},
["地狱火撞击"] = {
164655,
189110,
189111,
190433,
190470,
194641,
194642,
194643,
194644,
194646,
194648,
194649,
194650,
195142,
195143,
200956,
226778,
239649,
248664,
320791,
343016,
1220888,
1223602,
1223606,
1223619,
1225483,
1227113,
1227115,
1227380,
1230539,
1233670,
1233672,
1233674,
1246551,
},
["邪能打击"] = {
164656,
219065,
239276,
240151,
240276,
},
["The Honor of a Blademaster: Summon Lantresor of the Blade - Alliance"] = {
164664,
},
["The Honor of a Blademaster: Summon Lantresor of the Blade - Horde"] = {
164666,
},
["Bounty of Bladespire Credit"] = {
164668,
},
["Cloaking Field"] = {
164675,
},
["Thaelin Event"] = {
164677,
},
["Dark Portal: Dwarves Event"] = {
164678,
},
["黑暗之蚀"] = {
164685,
164704,
164974,
},
["末日之击"] = {
164687,
164688,
173846,
},
["Thaelin Event Flag"] = {
164691,
},
["Trigger Thaelin"] = {
164692,
},
["月之符文 1"] = {
164693,
},
["月之符文 2"] = {
164695,
},
["月之符文 3"] = {
164696,
},
["奥金顿之怒"] = {
164703,
},
["莉亚德琳之怒"] = {
164707,
164708,
},
["毒性藤蔓"] = {
164712,
},
["Cosmetic Roots"] = {
164715,
},
["Cancel Brittle Bark"] = {
164718,
},
["Cancel Petrified Bark"] = {
164719,
},
["受伤的船员"] = {
164720,
},
["采矿、剥皮 +3"] = {
164722,
},
["被摧毁的珍贵零件"] = {
164738,
},
["沸腾胆汁"] = {
164740,
164741,
},
["残留胆汁"] = {
164744,
164745,
},
["吞噬腐尸"] = {
164746,
},
["离开扭曲虚空"] = {
164747,
},
["喷吐内脏"] = {
164750,
},
["传送至强固"] = {
164751,
},
["unused"] = {
164752,
},
["剧毒之箭"] = {
164756,
164757,
1289334,
1292018,
},
["火岩弹幕"] = {
164777,
164779,
},
["Summon Dwarf"] = {
164799,
},
["Summon Human"] = {
164800,
},
["Summon Pandaren"] = {
164801,
},
["Summon Workhorse"] = {
164802,
},
["戈尔隆德鞭笞者"] = {
164806,
},
["传送至复制"] = {
164810,
},
["黑石炮台"] = {
164813,
167682,
},
["向目标发射弩箭"] = {
164816,
164825,
168476,
168480,
168542,
168543,
172648,
269119,
325571,
346414,
350952,
361912,
458730,
},
["召唤奇美拉"] = {
164824,
},
["向目标射箭"] = {
164826,
},
["向地面发射弩箭"] = {
164827,
},
["Summon Flavor Orc"] = {
164829,
},
["Taxi: Frostfire Garrison to Anchorite's Rise, Shadowmoon Valley"] = {
164831,
},
["追随者：游侠卡尔娅"] = {
164832,
},
["秋风扫落叶"] = {
165113,
},
["放血嚎叫"] = {
164835,
},
["野蛮重殴"] = {
164837,
447429,
447439,
447443,
},
["强化盲目之光"] = {
164838,
},
["锯齿流星索"] = {
164839,
171134,
},
["正义之镰"] = {
164840,
},
["艾杜恩之盾"] = {
164853,
},
["食人魔飞跃"] = {
164854,
},
["生存专家"] = {
164856,
164857,
194347,
194348,
213362,
391011,
},
["Zamaya Completion Phase"] = {
164859,
164861,
},
["25X联盟货币上交"] = {
164864,
166484,
167122,
167125,
},
["Scene: The Mother Lode"] = {
164865,
},
["食人魔着陆"] = {
164868,
165096,
},
["Bleeding Hollow Altar FX"] = {
164869,
},
["Bleeding Hollow Hulk Channel FX"] = {
164871,
},
["召唤泰罗卡利爪卫士"] = {
164873,
164874,
164876,
},
["Bleeding Hollow: Eye of Kilrogg"] = {
164877,
},
["落叶狂风"] = {
164878,
175194,
175195,
},
["旋转漩涡"] = {
164880,
},
["发射鬣蜥人的蛋"] = {
164884,
},
["治疗之水"] = {
178661,
},
["Holy Channeling Test"] = {
164890,
},
["Summon Melee Attacker"] = {
164891,
},
["Summon Caster Attacker"] = {
164892,
},
["炽热之风图腾召唤"] = {
164896,
},
["召唤暗影猎手乌卡比"] = {
164898,
165056,
},
["炽热之风"] = {
164899,
164903,
},
["召唤贾斯伯·菲尔"] = {
164900,
165060,
},
["岩浆扫击"] = {
164901,
164956,
},
["Holding Polearm"] = {
164902,
},
["Transform: Enslaved Outcast"] = {
164905,
165033,
},
["烈焰冲锋"] = {
164906,
164908,
263244,
419196,
419203,
},
["虚空挥砍"] = {
251034,
408422,
408425,
1263484,
1263492,
},
["动能冲击"] = {
164915,
164917,
164918,
},
["渗穴"] = {
164924,
164926,
164927,
},
["土坑"] = {
164939,
164940,
164942,
},
["Rumble 3 (Impact)"] = {
164954,
},
["窒息藤蔓"] = {
164967,
238685,
238692,
},
["驾驶载具/保持召唤"] = {
164968,
},
["玩家选择"] = {
164977,
165001,
176719,
176720,
191811,
191814,
197124,
197135,
197143,
197999,
198000,
198257,
198430,
198431,
198902,
198922,
199411,
199654,
199699,
199700,
199985,
199992,
201092,
201343,
201344,
203654,
205790,
213702,
219907,
222871,
222877,
223033,
223050,
223051,
223196,
223244,
223261,
223300,
223393,
223569,
223720,
223833,
226031,
226320,
226346,
226384,
226401,
226500,
226503,
226513,
226596,
226601,
226684,
226688,
226729,
226752,
226771,
229720,
311061,
1226829,
1238790,
1242858,
1244230,
1244231,
1244232,
1244233,
1244234,
1285599,
1310084,
1310085,
1310107,
1310109,
1310111,
1310112,
1310113,
1310114,
1310115,
1310632,
},
["旅店"] = {
164980,
164981,
165002,
165003,
176708,
176709,
176712,
176713,
180997,
181000,
},
["货栈"] = {
164982,
164983,
165004,
165006,
176710,
176711,
176715,
176716,
180996,
180998,
},
["Darkscryer's Dome FX Beam"] = {
164986,
},
["Cosmetic Swirl State"] = {
164988,
},
["快速飞跃"] = {
164995,
},
["Garrison - Force Banter - Guard - Danger"] = {
165005,
},
["灌注雕像"] = {
165007,
},
["追随者：炼金师安戈卡"] = {
165012,
},
["制造活性液体"] = {
165014,
165015,
},
["Holding Spider Corpse"] = {
165016,
},
["驾驶载具取消"] = {
165018,
},
["风暴雕文"] = {
165020,
},
["召唤短程火炮"] = {
165022,
},
["Summon Illusion Effigy"] = {
165025,
165107,
},
["放置幻影雕像"] = {
165026,
},
["Item - Warrior T17 Fury 4P Bonus"] = {
165349,
},
["Dummy Aura - See Qiana Moonshadow (Follower Mission Turn In)"] = {
165027,
},
["Cancel Dummy Aura - See Qiana Moonshadow (Follower Mission Turn In)"] = {
165028,
},
["护送玛尔拉德"] = {
165032,
},
["冰冷智慧"] = {
165035,
205423,
},
["Kilrogg Reveal Phase Aura"] = {
165052,
},
["Cancel Phase Aura"] = {
165053,
},
["黑暗虹吸"] = {
165059,
},
["Bleeding Hollow: Sneaky Army"] = {
165061,
},
["Tastes Like Chicken: Quest Complete"] = {
165066,
},
["Kure's Chamber - Summon Bunny Controller"] = {
165067,
},
["Bunny Controller Spell"] = {
165069,
},
["Reverse Cast Summon Camo Outcast"] = {
165070,
},
["Summon Camo Outcast"] = {
165071,
},
["Push Army"] = {
165072,
},
["吸引幼年草地践踏者"] = {
165073,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 01"] = {
165074,
},
["New Babies: Quest Completion - Summon Oli"] = {
165075,
},
["New Babies: Quest Completion - Summon Vera"] = {
165079,
},
["Fruitful Ventures: Mod Aura Vision - Quest-Specific 1"] = {
165080,
},
["悲伤的雷象"] = {
165081,
},
["Close Personal Phase"] = {
165084,
},
["艾韵来了"] = {
165087,
},
["冰封庇护所"] = {
165090,
},
["圣化"] = {
165092,
},
["Decimatus Transform"] = {
165095,
},
["Debug - Garrison - Remove Need, Ground Target"] = {
165104,
},
["戈隆右脚的链条"] = {
165105,
},
["戈隆左脚的链条"] = {
165106,
},
["戈隆左臂的链条"] = {
165108,
},
["Chain to Gronn Right Arm"] = {
165109,
176003,
},
["SMV - Garrison - Alliance - Bind"] = {
165111,
},
["Wandering Spirit Dummy"] = {
165112,
},
["Shadowy Ghost Visual"] = {
165114,
173216,
209381,
211179,
213677,
226366,
231201,
250638,
251383,
259678,
295709,
312531,
312534,
},
["Ping Hataaru - First Crystal"] = {
165118,
},
["Ping Hataaru - Finished"] = {
165119,
},
["毒液喷发"] = {
426350,
1291594,
},
["拉拽卷须"] = {
165124,
165125,
165130,
165198,
},
["Stop Carrying a Crystal"] = {
165126,
},
["考隆的诅咒"] = {
165134,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 02"] = {
165136,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 03"] = {
165137,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 04"] = {
165139,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 05"] = {
165140,
},
["Play Client-Side Scene: Rexxar's Arrival"] = {
165149,
},
["Throw Fish to Dragon"] = {
165153,
},
["[DNT] Cosmetic - Heart State"] = {
165155,
},
["New Babies: Quest Completion Dummy Event to Digrem"] = {
165156,
},
["传送至元素王座"] = {
165158,
},
["Garrison - Has Mug"] = {
165159,
},
["New Babies: Quest Completion Digrem Knocked Down"] = {
165160,
},
["Holding Fish"] = {
165163,
},
["Summon Portal and Force Cast Summon Drek'Thar"] = {
165165,
},
["Overgrown Outpost - Ignore Movement Force"] = {
165167,
},
["幽灵协调"] = {
165170,
},
["鬼灵迷雾"] = {
165171,
165235,
165801,
165869,
},
["联盟胜利军歌"] = {
165174,
165176,
},
["在球茎中"] = {
165177,
},
["虚空之缘"] = {
166128,
},
["被撕碎"] = {
165180,
},
["收集矿石"] = {
165184,
437017,
451027,
},
["原生矿石"] = {
165186,
},
["Hataaru's Crystal Powers Up"] = {
165187,
},
["Debug - Garrison - Push Advert - Attack Enemy (short)"] = {
165188,
},
["Debug - Garrison - Suppress Advert - Attack Enemy"] = {
165189,
},
["考洛克的诅咒"] = {
165192,
},
["Tugging Tendril - Death"] = {
165200,
},
["迷乱尖叫"] = {
165203,
220060,
1252805,
},
["Hataaru's Crystal Missile"] = {
165205,
},
["Fish Chomp"] = {
165207,
},
["疾病之爪"] = {
1256584,
},
["Hataaru's Crystal Impact"] = {
165212,
},
["狂怒蔓生"] = {
169486,
},
["召唤建筑师"] = {
165214,
},
["Force Current Target to Ride Me"] = {
165217,
},
["盲目之视"] = {
165218,
},
["碎石者"] = {
165220,
165224,
405219,
405225,
405286,
},
["爆裂灌注"] = {
165223,
},
["戈隆追猎者之矛"] = {
165228,
},
["追随者：炼金师安戈卡 - 联盟"] = {
165229,
},
["召唤旅店老板"] = {
165240,
},
["Summon - Khadgar (Opens Portal)"] = {
165242,
},
["我们有蘑菇"] = {
165244,
165245,
427328,
},
["Carry Bucket"] = {
165253,
},
["Carry Bucket (Full)"] = {
165254,
},
["Summon Sickly Argian Hydra"] = {
165256,
},
["Escape Arena Credit"] = {
165265,
},
["Summon - Pippers (Portal)"] = {
165273,
},
["Summon - Garrison Laborer 001 (Portal)"] = {
165274,
},
["Summon - Assistant Brightstone 002 (Portal)"] = {
165275,
},
["Summon - Garrison Laborer 003 (Portal)"] = {
165276,
},
["Summon - Garrison Laborer 004 (Portal)"] = {
165277,
},
["Summon - Starfall Sentinel 001 (Portal)"] = {
165278,
},
["召唤埃匹希斯炮台"] = {
165279,
},
["Summon - Delas Moonfang (Portal)"] = {
165280,
},
["Summon - Woodpile"] = {
165281,
165285,
},
["Garrison - Dwarf Male - Carrying Lumber"] = {
165284,
},
["Kill Credit - Portal Opens (Back Up)"] = {
165289,
},
["Cosmetic - Emote Eat"] = {
165290,
},
["Transform - Archmage Khadgar - Raven Form"] = {
165291,
},
["Hemet's Happy Hunting Grounds: Hemet Fires Rifle"] = {
165292,
},
["Hemet's Happy Hunting Grounds: Hemet Throws Dynamite"] = {
165293,
},
["Dummy Aura - See Khadgar (Opening Portal)"] = {
165294,
},
["Cancel Dummy Aura - Dummy Aura - See Khadgar (Opening Portal)"] = {
165295,
},
["召唤狮鹫"] = {
165301,
199492,
199691,
252838,
262018,
262048,
277166,
322432,
332912,
},
["研究：午夜墨水"] = {
165304,
},
["Hemet's Happy Hunting Grounds: Hemet Throws Bottle"] = {
165311,
},
["Cosmetic Void Missile"] = {
165316,
165317,
165877,
171058,
},
["以大地之力攻击"] = {
165318,
165322,
},
["闪光小飞蛾"] = {
165319,
},
["狂乱风暴"] = {
165329,
},
["Item - Warrior T17 Arms 4P Bonus"] = {
165336,
165345,
},
["Item - Warrior T17 Fury 2P Bonus"] = {
165337,
},
["Item - Warrior T17 Protection 2P Bonus"] = {
165338,
},
["龙眠"] = {
165347,
385656,
},
["赫米特的酒桶"] = {
165348,
},
["怒意驱动"] = {
165350,
},
["Item - Warrior T17 Protection 4P Bonus"] = {
165351,
},
["Item - Monk T17 Brewmaster 4P Bonus"] = {
165352,
},
["Item - Monk T17 Brewmaster 2P Bonus"] = {
165353,
},
["穿刺旋风"] = {
165371,
165373,
165384,
165385,
},
["Defense System Trigger Aura"] = {
165382,
},
["虚空狂乱"] = {
165388,
341176,
1245952,
},
["Item - Monk T17 Windwalker4P Bonus"] = {
165402,
},
["Item - Monk T17 Windwalker2P Bonus"] = {
165403,
},
["Item - Monk T17 Mistweaver 2P Bonus"] = {
165404,
},
["发射锯条"] = {
165405,
},
["Item - Druid T17 Guardian 2P Bonus"] = {
165410,
},
["奥术畸体"] = {
165412,
165413,
441959,
452865,
1225561,
1227776,
},
["取回动物"] = {
165417,
},
["SpecialUnarmed With Earth"] = {
165420,
},
["Item - Druid T17 Guardian 4P Bonus"] = {
165423,
},
["暗影克隆体"] = {
165428,
193892,
193893,
193894,
193895,
197701,
209233,
209234,
209235,
219085,
227652,
227653,
227654,
249073,
},
["Summon - Brigheye's Talbuk"] = {
165429,
},
["Item - Druid T17 Feral 2P Bonus"] = {
165431,
},
["Item - Druid T17 Feral 4P Bonus"] = {
165432,
},
["Item - Druid T17 Balance 2P Bonus"] = {
165433,
},
["回去找卡拉"] = {
165434,
},
["阴影重聚"] = {
165435,
165436,
},
["Item - Druid T17 Restoration 2P Bonus"] = {
165437,
},
["Item - Paladin T17 Holy 2P Bonus"] = {
165438,
},
["Item - Paladin T17 Retribution 4P Bonus"] = {
165439,
},
["Item - Paladin T17 Retribution 2P Bonus"] = {
165440,
},
["Item - Paladin T17 Protection 2P Bonus"] = {
165446,
},
["信仰壁垒"] = {
165447,
385724,
385726,
},
["Item - Warlock T17 Affliction 2P Bonus"] = {
165448,
},
["Item - Warlock T17 Affliction 4P Bonus"] = {
165449,
},
["Item - Warlock T17 Demonology 2P Bonus"] = {
165450,
},
["Item - Warlock T17 Demonology 4P Bonus"] = {
165451,
},
["Item - Warlock T17 Destruction 4P Bonus"] = {
165452,
},
["Item - Warlock T17 Destruction 2P Bonus"] = {
165455,
},
["研究：狮王墨水"] = {
165456,
},
["Item - Mage T17 Fire 2P Bonus"] = {
165458,
},
["Item - Mage T17 Fire 4P Bonus"] = {
165459,
},
["研究：碧火墨水"] = {
165460,
},
["研究：星空墨水"] = {
165461,
},
["研究：闪光墨水"] = {
165463,
},
["研究：虚灵墨水"] = {
165464,
},
["研究：海洋墨水"] = {
165465,
},
["研究：秋闲墨水"] = {
165466,
},
["研究：梦幻墨水"] = {
165467,
},
["Item - Mage T17 Frost 4P Bonus"] = {
165469,
},
["Item - Mage T17 Frost 2P Bonus"] = {
165470,
},
["Item - Mage T17 Arcane 2P Bonus"] = {
165475,
},
["Item - Mage T17 Arcane 4P Bonus"] = {
165476,
},
["Item - Rogue T17 Combat 4P Bonus"] = {
165478,
},
["Item - Rogue T17 Combat 2P Bonus"] = {
165480,
},
["Item - Rogue T17 Subtlety 2P Bonus"] = {
165482,
},
["Maximum Drama"] = {
165483,
},
["Sleep Powder Visual"] = {
165489,
},
["Warm Up Defense of Karabor Scenario"] = {
165490,
},
["开足马力"] = {
165491,
177292,
280115,
},
["召唤快刀"] = {
165496,
165709,
165725,
},
["日光球"] = {
165497,
},
["The Might of the Alliance: Launch Nagrand 6.0 Finale Scenario"] = {
165499,
},
["The Might of the Alliance: Spin Up Scenario"] = {
165500,
},
["雷霆饱嗝"] = {
165502,
},
["回春荧光菇"] = {
165504,
},
["狂怒之爪"] = {
165506,
165507,
178703,
268739,
268741,
456255,
},
["快刀手"] = {
165509,
170584,
},
["嘲笑之颅"] = {
165512,
},
["Item - Rogue T17 Subtlety 4P Bonus"] = {
165514,
},
["Item - Rogue T17 Assassination 2P Bonus"] = {
165516,
},
["Item - Hunter T17 Beast Mastery 2P Bonus"] = {
165517,
},
["Item - Hunter T17 Beast Mastery 4P Bonus"] = {
165518,
},
["Item - Hunter T17 Marksmanship 2P Bonus"] = {
165519,
},
["The Might of the Horde: Spin Up Scenario"] = {
165522,
},
["Item - Hunter T17 Marksmanship 4P Bonus"] = {
165525,
},
["The Might of the Horde: Launch Nagrand 6.0 Finale Scenario"] = {
165529,
},
["受伤的防御者"] = {
165538,
},
["Item - Hunter T17 Survival 2P Bonus"] = {
165544,
},
["Item - Hunter T17 Survival 4P Bonus"] = {
165545,
},
["Item - Death Knight T17 Frost 2P Bonus"] = {
165547,
},
["蹄子飞踢"] = {
165548,
374137,
},
["Escape Arena"] = {
165549,
},
["The Might of the Alliance: Speak with Vindicator Yrel Kill Credit"] = {
165550,
},
["The Might of the Horde: Speak with Durotan Kill Credit"] = {
165552,
},
["消毒"] = {
165560,
},
["重新使用坐骑计时器"] = {
165563,
},
["研究：月光墨水"] = {
165564,
},
["Cosmetic Lobstrok Undeath"] = {
165565,
},
["后退"] = {
165566,
334369,
334375,
},
["跳跃飞踢"] = {
165567,
},
["Item - Death Knight T17 Frost 4P Bonus"] = {
165568,
},
["Item - Death Knight T17 Blood 4P Bonus"] = {
165571,
},
["犁爪猪排"] = {
165572,
},
["Item - Death Knight T17 Unholy 4P Bonus"] = {
165574,
},
["Item - Death Knight T17 Unholy 2P Bonus"] = {
165575,
},
["Item - Shaman T17 Restoration 2P Bonus"] = {
165576,
},
["Item - Shaman T17 Elemental 2P Bonus"] = {
165577,
},
["Item - Shaman T17 Elemental 4P Bonus"] = {
165580,
},
["Quest Complete - Ping the Zealot"] = {
165582,
},
["召唤兵营"] = {
165588,
},
["召唤军械库"] = {
165590,
},
["Trigger Biting Flurry"] = {
165592,
},
["噩梦召唤"] = {
165593,
168891,
200687,
},
["噩梦降临"] = {
332930,
332931,
},
["深渊凝视"] = {
292307,
305403,
1227422,
1277434,
},
["Illusion Effigy Mirror Image"] = {
165596,
},
["Illusion Effigy Area Trigger"] = {
165597,
},
["Trigger Iron Charge"] = {
165598,
},
["追踪速度增益"] = {
165599,
},
["解锁第一级天赋"] = {
165600,
},
["Cosmetic - Mayor Nurg's Shredder Fungus"] = {
165602,
},
["Item - Shaman T17 Enhancement 2P Bonus"] = {
165605,
},
["日光灌注"] = {
165606,
171503,
305930,
},
["虚空束缚"] = {
165607,
208026,
244934,
244940,
246922,
247835,
1243863,
1243881,
1255390,
1269545,
},
["Kill Credit - Iron Demolisher"] = {
165608,
},
["Item - Shaman T17 Enhancement 4P Bonus"] = {
165610,
},
["Summon Hataaru"] = {
165611,
},
["Summon Naielle"] = {
165612,
},
["Item - Priest T17 Discipline 2P Bonus"] = {
165614,
},
["Summon Guard 3"] = {
165617,
},
["Summon Fungal Freak"] = {
165619,
},
["Item - Priest T17 Holy 2P Bonus"] = {
165621,
},
["Garrison - Attack - Victory - Horde - High"] = {
165624,
},
["Test Skybox"] = {
165626,
},
["Garrison - Attack - Victory Sound (Music) - Horde"] = {
165627,
},
["Item - Priest T17 Shadow 2P Bonus"] = {
165628,
},
["Item - Priest T17 Shadow 4P Bonus"] = {
165629,
},
["Maladaar and Qiana Enter"] = {
165632,
},
["Liadrin and Olin Enter"] = {
165633,
},
["Item - Warrior WoD PvP Arms 2P Bonus"] = {
165636,
},
["攻击水晶"] = {
165637,
},
["Item - Warrior WoD PvP Fury 2P Bonus"] = {
165639,
},
["Item - Warrior WoD PvP Protection 2P Bonus"] = {
165641,
},
["Kill Porkchop"] = {
165643,
},
["Vignette - Summon Nizzix Missfire"] = {
165653,
},
["Summon - Explosion"] = {
165656,
},
["暗影岛"] = {
165660,
},
["牺牲契约"] = {
175555,
175556,
175900,
320004,
320005,
1292643,
},
["Riding Porkchop"] = {
165665,
},
["飞弹来袭"] = {
165666,
},
["正在联合灵魂"] = {
165668,
},
["Item - Warrior WoD Warrior 4P Bonus"] = {
165670,
},
["连锁光束"] = {
165680,
165681,
165682,
165683,
166827,
166830,
166971,
167113,
167400,
167484,
167485,
167486,
167487,
218596,
219071,
312424,
321769,
321771,
329912,
329914,
329915,
334531,
340119,
346558,
1256390,
},
["不稳定的地面"] = {
344503,
403207,
403212,
},
["虚空畸体图腾"] = {
165689,
},
["Summon Injured Crewman"] = {
165690,
},
["Item - Monk WoD PvP Brewmaster 2P Bonus"] = {
165691,
},
["察觉"] = {
165692,
},
["Force Cast Summon Injured Crewman"] = {
165693,
},
["虚空畸体"] = {
165694,
},
["Void Totem Maintain Summon"] = {
165695,
},
["Item - Monk WoD PvP Mistweaver 4P Bonus"] = {
165697,
},
["Item - Druid WoD PvP Feral 4P Bonus"] = {
165698,
},
["Item - Druid WoD PvP Balance 2P Bonus"] = {
165701,
},
["Debug - Garrison - Remove Need, Hotspot (Run)"] = {
165706,
},
["Item - Druid WoD PvP Restoration 4P Bonus"] = {
165707,
},
["烧焦的树人"] = {
165710,
},
["Garrison - Attack - Goren Spawn in, Pre-"] = {
165716,
},
["Garrison - Attack - Goren Spawn in, Pre-, Attack Guard"] = {
165727,
},
["追随者：尖啸者卡兹"] = {
165729,
},
["熔火风暴"] = {
165756,
165759,
166649,
176171,
176183,
},
["亡者复活"] = {
165765,
},
["无尽饥渴符文"] = {
165794,
},
["Garrison - Attack - Boss Intro Sound - Breakers"] = {
165789,
},
["Garrison - Attack - Boss Intro Sound - minions -  Breakers"] = {
165790,
},
["和虚空交流"] = {
1248050,
1248055,
1262475,
},
["焦木仪式"] = {
165795,
},
["加入战斗"] = {
165796,
232342,
235105,
240256,
1253752,
},
["Give Ritual Participant Quest Credit"] = {
165799,
},
["塔拉塔布羊"] = {
165803,
},
["召唤打脸"] = {
165805,
169222,
172365,
172380,
},
["空灵风暴"] = {
244925,
},
["升级武器"] = {
165808,
171652,
171653,
177361,
177362,
178250,
181407,
181411,
181413,
187500,
187504,
187506,
187523,
187527,
187529,
187535,
187550,
187552,
189236,
189237,
189238,
189239,
},
["邪恶结界"] = {
165814,
},
["Scene: Flame On"] = {
165816,
},
["Ping Maraad - Starting Exarch Quests"] = {
165827,
},
["Jump Charge Demon Creator + Ride Me"] = {
165834,
},
["升级护甲"] = {
165836,
168095,
168120,
168865,
168867,
171223,
171224,
171640,
171649,
173014,
173023,
178247,
181406,
181408,
181409,
181410,
181412,
181414,
187499,
187501,
187502,
187503,
187505,
187507,
187522,
187524,
187525,
187526,
187528,
187530,
187537,
187538,
187539,
187541,
187546,
187551,
188675,
188677,
239245,
239246,
239247,
239248,
},
["物品-攻击触发爆击"] = {
165838,
},
["穿刺藤蔓"] = {
165839,
},
["角斗士的荣耀"] = {
165844,
181201,
344883,
365043,
396081,
1307761,
1317188,
},
["Spell of Wind Binding"] = {
165859,
},
["准备突袭"] = {
165860,
},
["Turog Area Trigger"] = {
165861,
},
["Arena Preview"] = {
165862,
},
["召唤迪奥诺"] = {
165863,
},
["Swept Away"] = {
165865,
165868,
},
["Break Bridge"] = {
165867,
},
["Choose Companion To Summon"] = {
165872,
},
["加载"] = {
165873,
},
["虚空箭雨"] = {
1239451,
},
["Abandon \"Flame On\""] = {
165882,
},
["Summon - Alliance Marine 001"] = {
165883,
},
["Item - Paladin WoD PvP Retribution 2P Bonus"] = {
165886,
},
["正义之心"] = {
165889,
},
["Summon - Alliance Marine 002"] = {
165890,
},
["Summon - Alliance Marine 003"] = {
165891,
},
["荧光蘑菇光环"] = {
165892,
},
["Summon - Alliance Marine 004"] = {
165893,
},
["Summon - Alliance Marine 005"] = {
165894,
},
["Item - Paladin WoD PvP Retribution 4P Bonus"] = {
165895,
},
["悬槌坚韧"] = {
165898,
},
["源生生命"] = {
165899,
},
["艾露恩的庇护"] = {
165900,
},
["Item - Paladin WoD PvP Protection 2P Bonus"] = {
165905,
},
["正携带容器"] = {
165913,
},
["投掷铁条箱"] = {
165915,
},
["Shinri's Aura"] = {
165916,
},
["放大……增强"] = {
165918,
},
["阳光灿烂"] = {
165919,
},
["Remove Powerup Bunny (forward cone)"] = {
165928,
},
["Test Camera Shake Spell 1"] = {
165931,
},
["地精火箭"] = {
165932,
287847,
289280,
},
["地精火箭落地"] = {
165936,
},
["Test Camera Shake Spell"] = {
165937,
165938,
},
["Powerup Visual - Fork - Beams (garrison)"] = {
165940,
},
["Powerup Visual - Fork - Find Valid Fork Targets (garrison), parent"] = {
165941,
},
["Powerup Visual - Fork (garrison)"] = {
165948,
178732,
178733,
},
["启动自爆"] = {
165949,
},
["Deep Roots"] = {
165950,
},
["取消深深扎根"] = {
165953,
},
["发射地精火箭"] = {
165955,
},
["Jump to Powerup (Get Target) - Fork, Long, (garrison)"] = {
165958,
},
["Item - Warlock WoD PvP Demonology 4P Bonus"] = {
165967,
},
["Event - AO - PRIMITIVE - Jump to Powerup  (garrison) cooldown"] = {
165969,
},
["Item - Warlock WoD PvP Destruction 4P Bonus"] = {
165970,
189209,
},
["隔空投掷"] = {
165971,
},
["地精鬼魂毁灭者光束"] = {
165972,
},
["Magical Flying Cat"] = {
165974,
},
["Morgak's Overwatch Portal to Start"] = {
165975,
},
["Item - Mage WoD PvP Fire 2P Bonus"] = {
165977,
},
["隔空重击"] = {
165978,
},
["基姆兹的飞行器"] = {
165982,
166065,
},
["Ride Flying Machine"] = {
165984,
},
["迫使召唤者驾驶载具"] = {
165986,
},
["Powerup - Area Trigger - Generic - OnSpawn (garrison)"] = {
165987,
},
["摧毁孢子"] = {
165989,
},
["Trail of Flame Visual (Large)"] = {
165991,
},
["Cancel Trail of Flame Visual"] = {
165993,
},
["Item - Rogue WoD PvP 2P Bonus"] = {
165995,
},
["食人魔符文之环"] = {
165998,
},
["感应宝珠"] = {
166000,
166069,
},
["Item - Hunter WoD PvP 2P Bonus"] = {
166005,
},
["管中窥山猫"] = {
166007,
},
["Morgak's Overwatch Portal to End"] = {
166011,
},
["Item - Hunter WoD PvP Survival 4P Bonus"] = {
166012,
},
["肥料"] = {
166019,
328965,
434586,
},
["Item - Death Knight WoD PvP 2P Bonus"] = {
166020,
},
["病变打击"] = {
166021,
},
["Flaming Boomspark (Cosmetic)"] = {
166023,
},
["10X部落货币上交"] = {
166025,
},
["Burninator Explodes (Cosmetic)"] = {
166026,
},
["虚空光辉"] = {
166027,
},
["死吧！"] = {
166031,
},
["Shatter Ground Visuals"] = {
166042,
},
["Garrison - Construct - Power Up Control Visual"] = {
166043,
},
["藏宝图：影月谷"] = {
166046,
},
["藏宝图：戈尔隆德"] = {
166047,
},
["藏宝图：塔拉多"] = {
166048,
},
["藏宝图：阿兰卡峰林"] = {
166049,
},
["藏宝图：纳格兰"] = {
166050,
170685,
},
["藏宝图：塔纳安丛林"] = {
166051,
},
["从机上跳下"] = {
166053,
},
["追随者：剥皮者金鬃"] = {
166054,
},
["Moss Filler"] = {
166055,
},
["Item - Death Knight WoD PvP Frost 4P Bonus"] = {
166056,
},
["火箭协助发射"] = {
166058,
},
["Summon Maraad (Blasted Lands Boss Fight)"] = {
166059,
},
["Item - Death Knight WoD PvP Unholy 4P Bonus"] = {
166061,
},
["无间行者"] = {
166062,
},
["Item - Shaman WoD PvP Restoration 4P Bonus"] = {
166063,
},
["毒气爆炸"] = {
166066,
},
["Paintbrush"] = {
166067,
294174,
},
["Kimzee's Flying Machine - Rivett"] = {
166068,
},
["Summon Away Team"] = {
166072,
},
["Summon Away Team (Reverse Cast)"] = {
166073,
},
["正在放置信标"] = {
1259434,
},
["取消召唤可运作的钢铁切割者"] = {
166076,
},
["启动滑翔器"] = {
166083,
166091,
},
["风暴复仇"] = {
166093,
166114,
423839,
460194,
464271,
},
["Teleport Off Throne"] = {
166090,
},
["Garrison - Construct - Powerup - Vehicle - OnSpawn"] = {
166094,
},
["Cosmetic - Electric Explosion"] = {
166095,
166446,
282582,
},
["Item - Shaman WoD PvP Elemental 4P Bonus"] = {
166096,
},
["Powerup Visual - Fork - Find Valid Fork Targets (garrison)"] = {
166097,
},
["General Trigger 3"] = {
166098,
258229,
262886,
275069,
319987,
320792,
1300357,
1300359,
},
["Powerup Visual - Fork - Beams (garrison), Cosmetic, While NOT Moving"] = {
166099,
},
["先祖专注"] = {
166100,
},
["Cromaug Dead - General Trigger 10"] = {
166101,
},
["A- Check if Viziers Dead (Cromaug)"] = {
166102,
166119,
},
["Item - Shaman WoD PvP Enhancement 2P Bonus"] = {
166103,
},
["Zulmork Dead - General Trigger 9"] = {
166104,
},
["A- Check if Viziers Dead (Zulmork)"] = {
166105,
166120,
},
["Vorgorsh Dead - General Trigger 9"] = {
166106,
},
["A- Check if Viziers Dead (Vorgorsh)"] = {
166107,
166121,
},
["Summon - Poison"] = {
166108,
},
["使用望远镜"] = {
166109,
263113,
287602,
287612,
},
["追随者：技师罗姆尔"] = {
166111,
},
["Powerup Visual - Fork - Beams (garrison), While Moving"] = {
166112,
},
["追随者：菲奥拉"] = {
166113,
},
["Powerup Visual - Fork - (garrison), Track State, NOT moving"] = {
166115,
},
["追随者：吉德文·金须"] = {
166116,
},
["追随者：塔伦纳·射日者"] = {
166117,
},
["Cosmetic - Fiery Explosion + Nova"] = {
166124,
},
["强化育苗池"] = {
166125,
},
["追随者：罗娜"] = {
166126,
},
["追随者：雪莉·汉比"] = {
166127,
},
["拿着球"] = {
166129,
},
["追随者：初级技师安德伦"] = {
166130,
},
["Cosmetic - Knockdown"] = {
166134,
166447,
},
["追随者：游侠切尔"] = {
166135,
},
["追随者：守备官欧纳拉"] = {
166136,
},
["上古珠齿象"] = {
166137,
},
["炫目强光"] = {
166140,
309398,
316996,
},
["追随者：鲁尔坎"] = {
166141,
},
["Interact Spell (Freeing)"] = {
166144,
},
["投掷遗物"] = {
166145,
},
["炽燃的焦皮"] = {
166146,
},
["屠夫"] = {
166147,
166148,
},
["Summon Khaano 1"] = {
166151,
},
["Morph Powerup: Jump (garrison)"] = {
166152,
},
["Morph Powerup: Dash (garrison)"] = {
166154,
},
["Morph Powerup: Heal (garrison)"] = {
166155,
},
["1 Second Aura"] = {
166158,
},
["Summon Relic Bunny"] = {
166160,
166251,
},
["Stun + KB Immune"] = {
166164,
},
["追随者：炼金师阿巴萨"] = {
166167,
},
["力量导管残留效果"] = {
166169,
},
["平衡"] = {
166176,
169482,
200576,
204654,
223256,
226745,
226773,
296665,
1294856,
1294860,
1294862,
1294864,
1294889,
},
["圣光复仇"] = {
166184,
},
["Ritual of Binding: Play Scene - Into the Underpale"] = {
166190,
},
["瑞沙德幻影"] = {
166203,
},
["独眼魔巨石"] = {
166206,
166208,
166209,
},
["破碎幻影"] = {
166212,
},
["解救囚犯"] = {
166213,
166214,
167022,
167023,
172630,
197448,
197449,
211429,
236504,
240591,
241438,
1249239,
},
["Bloodmaul Kill Credit"] = {
166215,
166217,
166258,
167102,
177659,
},
["Happy Early Arena Phase Time"] = {
166216,
},
["阻碍血槌"] = {
166220,
166222,
},
["Cave In"] = {
166223,
173191,
173195,
173196,
},
["野猪冲刺"] = {
166224,
166225,
166226,
166288,
239772,
239773,
239774,
239776,
465186,
465188,
},
["疲劳"] = {
166227,
239775,
},
["博塔尼引导"] = {
166228,
},
["博塔尼太阳"] = {
166229,
166231,
},
["Summoned Actor Controller"] = {
166235,
166236,
166237,
},
["Zipline Stalker Visuals"] = {
166239,
},
["暗影界区域状态"] = {
166240,
},
["个人相位"] = {
348194,
},
["携带遗物"] = {
166244,
},
["5X联盟01货币上交"] = {
166246,
},
["100X联盟货币上交"] = {
166247,
166485,
167123,
167126,
177613,
},
["Abandon Roona"] = {
166248,
},
["Carry Relic Bunny"] = {
166249,
},
["磨魂者传送门"] = {
166250,
},
["Spiritbinding"] = {
166253,
},
["Wave Event Killed"] = {
166257,
},
["Send Event - Inn Greeting"] = {
166287,
194624,
},
["狂犬噬咬"] = {
166290,
372557,
383452,
394287,
},
["寒冰之石"] = {
166295,
},
["召唤信徒黑爪"] = {
166297,
},
["Cancel All Targeting Auras"] = {
166299,
},
["微光之风"] = {
166300,
},
["消磨时间"] = {
166302,
},
["光辉之刃"] = {
166303,
166311,
166327,
166332,
166344,
166345,
},
["Ecto Breath Summon"] = {
166307,
},
["果浆喷吐"] = {
166308,
166309,
},
["解锁天赋"] = {
166315,
},
["Morph Powerup: Fork (garrison)"] = {
166316,
},
["Powerup Visual - Fork - (garrison), Track Stage, moving"] = {
166318,
},
["Under Portal Credit"] = {
166319,
},
["磨魂者飞弹"] = {
166320,
166321,
},
["磨魂者状态"] = {
166325,
},
["[INTERNAL] - Destroy Toxin Barrel"] = {
166326,
},
["刷新波数"] = {
166333,
},
["Free Gul'dan Credit"] = {
166334,
},
["Trigger Cho'gall"] = {
166337,
},
["Set Off Mana Bombs Credit"] = {
166343,
},
["放血噬咬"] = {
166347,
166348,
330443,
330445,
},
["Garrison - Attack - Make Sergeant Ignore Combat"] = {
166349,
},
["探路"] = {
166350,
},
["Garrison - Attack - Force Cast Make Sergeant Ignore Combat"] = {
166351,
},
["窃魂者"] = {
214934,
},
["Quest Credit - Start Ritual [INTERNAL ONLY]"] = {
166358,
},
["Quest Credit - Finish Ritual [INTERNAL ONLY]"] = {
166360,
},
["骄纵"] = {
173488,
},
["Goren Burrow Visual"] = {
166362,
},
["在死心召唤卡诺"] = {
166365,
173161,
175849,
},
["强效武器水晶"] = {
166367,
},
["恐轨补给品"] = {
166368,
166370,
},
["召唤卡诺至最终幕"] = {
166383,
171553,
},
["Phase Transition Pet Saver"] = {
166384,
},
["搜刮蜂巢"] = {
166386,
},
["复制成就"] = {
166391,
},
["Free Cho'gall Credit"] = {
166392,
},
["Free Teron'gor Credit"] = {
166393,
},
["埋葬死者"] = {
166394,
},
["Wave Event: Summon Reshad"] = {
166395,
},
["奥术突袭"] = {
1219700,
},
["Dark Portal: Power Spires S"] = {
166402,
},
["灼热光辉"] = {
321155,
1273071,
1273072,
1278092,
},
["创建物品：泰罗克传奇"] = {
166406,
},
["Dark Portal: Cho'gall's Freedom"] = {
166407,
},
["Dark Portal: Teron'gor's Freedom"] = {
166408,
},
["Cho'gall Intro Conversation"] = {
166415,
},
["Khadgar Conversation"] = {
166416,
},
["Grommash Conversation"] = {
166417,
},
["强化加固"] = {
166418,
},
["符文"] = {
166419,
174039,
180172,
224349,
261392,
292418,
350401,
350402,
350403,
350404,
},
["BIC Dummy Effect 1"] = {
166423,
},
["Sound -  Loose File Test zZ-TEST ONLY-Zz"] = {
166424,
},
["强固符文激活"] = {
166429,
},
["Advert (Horde)"] = {
166431,
},
["Debug - Garrison - Push Need , Fras' Need"] = {
166433,
},
["扭曲之矛"] = {
166436,
166440,
},
["低于45-90%时取消无NPC伤害"] = {
166438,
166439,
},
["堕落十字军"] = {
166441,
333117,
},
["压制遗物"] = {
166444,
},
["Summon Taxi Raven Mother - Master"] = {
166450,
},
["Gul'dan's Souls Visual"] = {
166453,
},
["召唤精灵龙飞行至岗哨"] = {
166454,
},
["塞斯的秘密：召唤瑞沙德"] = {
166455,
},
["犹疑风暴"] = {
166456,
166458,
},
["Weapontrail - Warrior - Fury"] = {
166457,
},
["正在配置"] = {
166459,
166470,
},
["怨毒绽放"] = {
166461,
166462,
},
["腐烂喷射"] = {
394654,
},
["返回鸦语者营地"] = {
166471,
},
["召唤活体怨恨"] = {
166472,
},
["思维蛹壳"] = {
166474,
},
["脱缰之怒"] = {
183788,
183804,
},
["乌戈洛克的冰霜之墓"] = {
166480,
178346,
},
["废灵符文已强化"] = {
166482,
},
["5X 联盟02货币上交"] = {
166483,
},
["回音猎手：召唤瑞沙德"] = {
166486,
},
["恐怖降临"] = {
166495,
166496,
313273,
},
["邪能光环"] = {
166497,
},
["Flag Tracking Quest - Enavra Varandi"] = {
166501,
},
["Cosmetic Ogre Sword"] = {
166506,
},
["前往采石场！"] = {
166511,
169259,
},
["前往斗兽场！"] = {
166512,
169258,
},
["递交求和赠礼"] = {
166515,
},
["暗影滋长：召唤瑞沙德"] = {
166521,
},
["撕裂藤蔓"] = {
166522,
170025,
361589,
},
["暗影滋长：召唤珀西"] = {
166527,
},
["破裂大地"] = {
166530,
166533,
166534,
166535,
196553,
},
["松脆烤蟑螂"] = {
166532,
166684,
},
["鼠肉串"] = {
166536,
},
["矿车（联盟）"] = {
166537,
},
["矿车（部落）"] = {
166538,
},
["邪能牢笼"] = {
166539,
184955,
204605,
204607,
204631,
226405,
},
["焦黑的野猪排"] = {
166540,
166687,
},
["Garrison - Push Advert - Narrative - Guard Gather"] = {
166541,
},
["暗影滋长：艾斯卡"] = {
166548,
},
["Abandon Battle of the Spires"] = {
166549,
},
["暗影滋长：拉斯托克"] = {
166552,
},
["暗影滋长：库拉"] = {
166553,
},
["食人之环"] = {
166556,
},
["锁定！"] = {
166559,
166561,
293480,
293599,
},
["Leeroy Jenkins w/ Devout Shoulders"] = {
166563,
},
["Enavra Summon Cosmetics"] = {
166576,
},
["召唤鸦语者助祭"] = {
166577,
168216,
168249,
},
["携带强化矿石"] = {
166579,
},
["驾驶召唤者的载具"] = {
166581,
168344,
},
["致命平静"] = {
166587,
262228,
314522,
},
["锯齿锋叶"] = {
166594,
},
["Advert (Alliance)"] = {
166596,
},
["Cosmetic - Ogre Earth Channel (Omni w/World effects)"] = {
166597,
},
["Force Player to summon Ka'alu"] = {
166602,
},
["荆棘旋风"] = {
166605,
170369,
},
["熔岩引导"] = {
166622,
166816,
},
["业余士兵"] = {
166626,
},
["回音猎手：召唤珀西"] = {
166630,
},
["缓冲护盾"] = {
166634,
},
["Item - Druid T17 Feral 4P Bonus Proc Driver"] = {
166639,
},
["影月的命运"] = {
166644,
},
["Garrison - Attack - Terrified Townie1 - Current Target"] = {
166645,
},
["波浪事件：召唤珀西"] = {
166647,
},
["血槌宝箱"] = {
166648,
},
["恶魔壁垒"] = {
166650,
},
["Garrison - Terrified NPC"] = {
166651,
},
["正在摧毁水晶"] = {
166653,
167628,
},
["Garrison - Terrified NPC, Post"] = {
166654,
},
["飞石"] = {
166656,
166667,
},
["塞斯的秘密：召唤珀西"] = {
166657,
},
["腐朽藤蔓"] = {
166658,
166659,
166662,
},
["Debug - Garrison - Push Need - Terrified Farmer, Following"] = {
166663,
},
["Cosmetic - Daze (Permanent - Head Swirl Only)"] = {
166665,
},
["给予物品-斯塔诺尔的剑"] = {
166666,
},
["预兆之牌"] = {
166669,
},
["The Others: Arbiter Khan Gossip Kill Credit"] = {
166671,
},
["索克雷萨变形"] = {
166672,
},
["1H Melee Swing"] = {
166674,
},
["物品 - 德鲁伊T17平衡专精4件套奖励"] = {
166677,
},
["Error If Not Leader"] = {
166678,
},
["Garrison - Push Advert - Terrified Townie, Follow"] = {
166681,
},
["燃烧之桥"] = {
166683,
166685,
166721,
},
["腌制鼠肉串"] = {
166686,
},
["Allowed Rockets"] = {
166688,
},
["Allowed Bullets"] = {
166689,
},
["Allowed Grenades"] = {
166690,
},
["恶魔裂痕"] = {
166692,
},
["Elevator Sound Trigger"] = {
166694,
},
["被撕烂的日志"] = {
166697,
},
["Debug - Garrison - Terrified Townie2"] = {
166699,
},
["\"Build your Barracks\" - Backup"] = {
166700,
},
["奥萨尔的位面"] = {
166705,
},
["Finale Kill Credit 1 [INTERNAL ONLY]"] = {
166709,
},
["Finale Kill Credit 2 [INTERNAL ONLY]"] = {
166710,
},
["投掷矿石"] = {
166711,
174877,
},
["Debug - Garrison - Terrified Townie1 Random Townie"] = {
166713,
},
["Summon Belly Frog"] = {
166718,
},
["活体寄生"] = {
166719,
},
["冻雨"] = {
166723,
166913,
},
["Garrison - Add Vignette Icon - Terrified Townie"] = {
166724,
},
["Ping Burrian Coalpart"] = {
166741,
166747,
166763,
},
["Cosmetic Ogre Hammer"] = {
166742,
},
["隐藏幼鸟"] = {
166745,
},
["Summon - Horde Marine 001"] = {
166746,
},
["Morph Powerup: Shield (garrison)"] = {
166750,
},
["血腥顺劈"] = {
166767,
273316,
348385,
},
["Debug - Garrison - Terrified Townie3 (Following Player)"] = {
166775,
},
["律法圣言"] = {
166780,
},
["联盟选手"] = {
166784,
236928,
},
["犁爪"] = {
166786,
},
["犁爪召唤"] = {
166790,
},
["隐秘姐妹位面"] = {
166791,
},
["犁爪召唤幼崽"] = {
166792,
166793,
166807,
},
["虚空洪流"] = {
166799,
1214665,
1215010,
1215786,
1270344,
},
["收集活体清风"] = {
166798,
},
["爱幼"] = {
166808,
},
["召唤古代剑圣"] = {
166809,
},
["Bombing Run Doppleganger"] = {
166810,
},
["残留邪能"] = {
166814,
},
["部落选手"] = {
166819,
236920,
},
["被锁起来"] = {
166822,
},
["Arena Teleport: Back"] = {
166823,
},
["Arena Teleport: Forward"] = {
166824,
},
["Finish Line (Alliance)"] = {
166825,
},
["邪能追踪"] = {
166832,
},
["Cancel Fel Tracking"] = {
166834,
},
["Summon Thrall (Blasted Lands Boss Fight)"] = {
166843,
},
["Finish Line (Horde)"] = {
166851,
},
["携带板条箱（男性矮人）"] = {
166852,
},
["正在剥去"] = {
166853,
166857,
166858,
},
["Arena Teleport: In"] = {
166854,
},
["拿起鱼竿"] = {
166856,
167103,
},
["Vul'gor Dies Crowd Sound"] = {
166860,
},
["Kargath Dies Crowd Sound"] = {
166861,
},
["心魔"] = {
242951,
253765,
272176,
272178,
272182,
},
["Summon Nobundo At Throne"] = {
166863,
},
["纵火"] = {
443594,
},
["守备官努波顿正跟着你"] = {
166870,
},
["奥术动荡"] = {
390661,
},
["灵能光束"] = {
166873,
166874,
166887,
166889,
167284,
167285,
178461,
},
["Cancel Follower Auras"] = {
166876,
},
["欺诈大师"] = {
166878,
},
["Permanent Feign Death (Lasered)"] = {
166880,
166883,
166884,
},
["Item - Rogue T17 Assassination 4P Bonus"] = {
166886,
},
["Terokk Ch. I Phase"] = {
166888,
},
["Summon Drek'Thar At Throne"] = {
166890,
},
["裂颅怒火"] = {
166898,
},
["切割飞轮"] = {
166904,
166907,
166908,
176625,
176626,
176627,
176630,
},
["火岩潜伏"] = {
166919,
},
["Summon Ka'alu the Raven Mother - Ravenspeaker 1"] = {
166921,
168571,
},
["Summon Ka'alu the Raven Mother - Ravenspeaker 2"] = {
166922,
168573,
},
["召唤鸦母卡鲁"] = {
166924,
168014,
168470,
177344,
},
["Cosmetic Feign Death"] = {
166925,
246019,
325988,
468172,
},
["肮脏的铁币"] = {
166937,
},
["Summon Ka'alu the Raven Mother - Ravenspeaker 3"] = {
166931,
168575,
},
["鼓舞之风"] = {
166938,
1295649,
},
["Dummy Aura - See Rexxar Quest Giver 002(Darktide Roost)"] = {
166964,
},
["正在寻找……"] = {
166966,
},
["接近晨曦平台"] = {
166967,
},
["Cancel Dummy Aura - Dummy Aura - See Rexxar Quest Giver 002"] = {
166970,
},
["Trigger Multi Spells - Darktide Roost - Accept Quest - Q34450 (Rylak Rescue)"] = {
166974,
},
["迅猛烈风"] = {
1299561,
1299626,
1299628,
1303627,
},
["Summon Anima (Ride to the top of Darktide Roost)"] = {
166983,
},
["Summon The Lunker"] = {
166987,
},
["Nuke Picker"] = {
166989,
},
["阴魂不散"] = {
167010,
},
["镣铐钥匙"] = {
297413,
},
["恐怖战旗"] = {
167024,
167025,
167026,
},
["爆裂风暴"] = {
167028,
167029,
167031,
167032,
198895,
198899,
198900,
198901,
220130,
},
["Cosmetic Void Storm Missile"] = {
167033,
},
["Sorcerer King Spawn"] = {
167047,
},
["Arena Intro Conversation"] = {
167052,
},
["Vul'gor Defeated Conversation"] = {
167059,
},
["低扑"] = {
167063,
167064,
167066,
167067,
},
["双重冲锋"] = {
167065,
},
["古树重击"] = {
167068,
},
["扭曲之息"] = {
167071,
},
["古加尔逃脱爆炸"] = {
167073,
},
["古加尔逃脱谈话"] = {
167074,
},
["Void Cosmetics"] = {
167081,
},
["Cancel Void Stone Aura"] = {
167083,
},
["腐蚀狂风"] = {
167087,
},
["Shadow Hunter Kajassa: 1H Melee Instakill"] = {
167099,
},
["Shadow Hunter Kajassa: 2H Melee Instakill"] = {
167101,
},
["焚烧古树残骸"] = {
167108,
170769,
},
["碎裂重击"] = {
167110,
167111,
},
["Taxi: Shadowmoon Garrison to Darktide Roost, Shadowmoon Valley"] = {
167114,
},
["Summon Trixxy Weldblast"] = {
167116,
167154,
167160,
},
["Summon Dilbert Tinkertoss"] = {
167117,
167173,
167174,
167175,
},
["5X联盟03货币上交"] = {
167121,
},
["5X联盟04货币上交"] = {
167124,
},
["Void Glow Small"] = {
167127,
},
["The Talon King: Begin"] = {
167128,
},
["蜂鸣狂乱"] = {
167130,
},
["保护女皇！"] = {
167136,
167137,
},
["利爪之王"] = {
167138,
},
["The Talon King: Summon Vehicle"] = {
167140,
},
["背后中刀！"] = {
167142,
},
["查看激光球"] = {
167144,
},
["Taxi: Frostfire Garrison to Darktide Roost, Shadowmoon Valley"] = {
167149,
},
["召唤阿祖卡"] = {
167157,
},
["The Talon King: Exit Teleport"] = {
167162,
},
["Summon Client-Side Scene: Crows"] = {
167163,
},
["裂地拦截"] = {
167164,
},
["Summon Conversation Bunny"] = {
167166,
},
["Control Point Credit"] = {
167168,
168792,
},
["传送至日泉"] = {
167169,
},
["Summon Sunspring Brutalizer"] = {
167176,
167177,
},
["Arcane Cosmetic Spawn Spell Blue"] = {
167181,
},
["Ping Bunny - Despawn Early"] = {
167182,
},
["Trigger Khadgar 01"] = {
167183,
},
["Trigger Khadgar 02"] = {
167184,
},
["沃尔瓦：鼓励苦工"] = {
167189,
},
["Item - Death Knight T17 Blood 2P Bonus"] = {
167192,
},
["种植蔓藤"] = {
167197,
},
["冻水冲击"] = {
289472,
289478,
},
["元素专注"] = {
167205,
},
["Med Yellow Arrow"] = {
167209,
},
["Finale: Horde Boat"] = {
167212,
},
["Finale: Alliance Boat"] = {
167213,
},
["追随者：布鲁托"] = {
167218,
},
["Kill Credit - Ogre Jar"] = {
167219,
},
["Teleport Out: Horde"] = {
167220,
},
["Teleport Out: Alliance"] = {
167221,
},
["追随者：角斗士瓦安达姆"] = {
167225,
},
["召唤布鲁托"] = {
167226,
},
["Zaela - General Trigger 4 to Passengers"] = {
167228,
},
["大型怒炎之灵"] = {
167231,
},
["Chain - Base to Neck"] = {
167235,
},
["Tunnel Trigger"] = {
167236,
},
["Dummy Aura - See Shelly Hamby (Complete Quest - Game of Thorns)"] = {
167238,
},
["牵制射击"] = {
167240,
},
["Cancel Dummy Aura - See Shelly Hamby"] = {
167243,
},
["飞弹"] = {
167244,
287852,
324718,
328004,
328721,
328722,
328732,
328733,
328758,
331359,
336101,
1245360,
1325530,
1325541,
},
["召唤角斗士瓦安达姆"] = {
167245,
},
["被诅咒的灵魂"] = {
167247,
351752,
353453,
},
["被长矛穿刺"] = {
167248,
},
["钢铁钩"] = {
167255,
},
["Test Axis State"] = {
167256,
},
["Garrison - Attack - Terrified Townie in Tow"] = {
167258,
},
["Summon Flint Shadowmore"] = {
167263,
},
["Kill Credit: Saw Warlord's Meeting"] = {
167265,
},
["Summon Gorepetal"] = {
167274,
},
["辛利之魂"] = {
167275,
},
["塔布羊守护者"] = {
167276,
},
["Debug Facing"] = {
167278,
},
["鲁莽之击"] = {
167287,
},
["Teleport Back"] = {
167288,
},
["召唤伊基什牢笼"] = {
167289,
},
["Abandon Teleport"] = {
167292,
290257,
},
["Debug - Garrison - Bunny - Safe Location"] = {
167297,
},
["向前发射"] = {
167299,
},
["移除水晶"] = {
167301,
},
["General Trigger 70 to Self and Summons"] = {
167303,
},
["Kill Credit: Colossal Magnaron"] = {
167310,
},
["Soul Well Cosmetics"] = {
167312,
},
["Kill Credit: Blackrock Foundry"] = {
167313,
},
["Kill Your Hundred: Summon Combatant"] = {
167314,
},
["已守住部落基地"] = {
167315,
167425,
},
["Terokk's Fall: Begin"] = {
167316,
},
["The Avatar of Terokk: Begin"] = {
167317,
},
["被碾碎"] = {
167318,
254875,
364000,
364015,
442242,
442296,
},
["Bombing Run - Capture Point Target 1"] = {
167320,
},
["Bombing Run - Capture Point Target 2"] = {
167321,
},
["Bombing Run - Capture Point Target 3"] = {
167322,
},
["Bombing Run - Capture Point Target 4"] = {
167323,
},
["Bombing Run - Capture Point Target 5"] = {
167324,
},
["Bombing Run - Capture Point Target 6"] = {
167325,
},
["从岗哨飞向阴影之叛"] = {
167328,
167360,
},
["风牙噬咬"] = {
167334,
},
["拳手冲锋"] = {
167331,
},
["泰罗克的贬落"] = {
167333,
},
["Terokk's Fall: Summon Vehicle"] = {
167335,
},
["Kill Credit: Tanaan Gates"] = {
167337,
},
["Summon Whitesea"] = {
167338,
},
["Summon Highwayman"] = {
167339,
167340,
},
["衰弱毒气"] = {
167344,
},
["Passive Uber DoT"] = {
167347,
},
["Juan's Aura of Goodness"] = {
167349,
},
["Gorgrond - Mill Treasure Barrier - B1 - Force Cast on Vehicle"] = {
167359,
},
["召唤熔火软泥怪"] = {
167372,
167376,
167377,
167378,
},
["Dummy Strike"] = {
167381,
},
["召唤黑暗游侠维罗娜拉"] = {
167382,
176056,
176074,
},
["召唤赫尔达·影刃"] = {
167383,
176095,
176100,
},
["HOTDP - Iron Horde Banner"] = {
167384,
167640,
167711,
167712,
},
["召唤玛格迈尔的子嗣"] = {
167386,
167387,
167388,
},
["召唤玛格迈尔的后裔"] = {
167391,
167393,
167396,
},
["前踢"] = {
167404,
},
["Terokk's Fall: Transform to Cursed"] = {
167408,
},
["Versatility Buff"] = {
167409,
},
["卡德加的守望"] = {
167410,
167421,
167459,
167461,
},
["锁定时间"] = {
167413,
419132,
},
["Gorgrond - Mill Treasure Barrier - Open Method and Validate"] = {
167416,
},
["大地裂击"] = {
167417,
388211,
418121,
1264503,
},
["Summon Kajassa"] = {
167418,
},
["Summon Master"] = {
167419,
},
["搜索中"] = {
167424,
167430,
167446,
167455,
167456,
167457,
183626,
327844,
},
["震撼怒吼"] = {
167427,
240577,
},
["添加熏香"] = {
167443,
},
["已添加熏香"] = {
167444,
},
["General Trigger 1"] = {
167447,
251024,
258187,
258227,
258269,
259212,
262782,
267341,
270162,
271545,
271974,
275436,
275804,
278868,
281179,
281180,
283306,
284657,
295143,
316761,
334264,
},
["召唤阴暗的人影"] = {
234957,
},
["Fail - Krika Says Random Failure Text"] = {
167450,
},
["Incense Credit"] = {
167452,
},
["泰罗克的贬落：昏迷"] = {
167454,
},
["Cosmetic - Void Explosion Self"] = {
167460,
183185,
},
["Trigger Rokhan"] = {
167464,
},
["毁灭者火炮"] = {
167467,
167468,
},
["被长矛困住"] = {
167473,
},
["阅读神圣卷轴"] = {
167475,
167476,
167745,
},
["已选中神圣卷轴"] = {
167481,
},
["Scroll Credit"] = {
167482,
},
["投掷圣羽"] = {
167488,
167489,
},
["圣羽"] = {
167490,
},
["Feathers Credit"] = {
167491,
},
["添加祝福之水"] = {
167493,
},
["已添加祝福之水"] = {
167494,
},
["Blessed Waters Credit"] = {
167495,
},
["祝福之水"] = {
167496,
},
["Speak with Grimjaw Credit"] = {
167500,
176304,
},
["Play Client-Side Scene: Mangled Gronn"] = {
167506,
},
["Summon Krikka"] = {
167507,
},
["Play Client-Side Scene: Mangled Gronn Quest Credit"] = {
167509,
},
["Force Cast Summon Krikka"] = {
167511,
},
["Play Client-Side Scene: Mangled Gronn Cancel"] = {
167512,
},
["解锁全部技能"] = {
167517,
167518,
168021,
},
["双头飞龙陷阱"] = {
167520,
},
["Summon Shattered Hand"] = {
167521,
},
["利爪之王的命令"] = {
167522,
},
["Blood Orb Impact"] = {
167540,
},
["背着木材"] = {
167542,
186005,
},
["解开钩子"] = {
167545,
},
["Force Cast - Summon Greblin Fastfizzle (Quest Giver)"] = {
167546,
},
["Terokk's Fall: Summon Lithic Actor"] = {
167548,
},
["Altar Teleport"] = {
167550,
},
["Bleeding Hollow Orb Channel"] = {
167551,
},
["Bleeding Hollow Altar FX (Vert)"] = {
167552,
},
["找到骨头"] = {
167557,
},
["凌虐毒素"] = {
167565,
167566,
167728,
168589,
168606,
},
["威严的派克斯"] = {
167568,
},
["受伤的雷象"] = {
167570,
},
["霜风焦镜"] = {
167572,
},
["撬开"] = {
167573,
},
["Terokk's Fall: Summon Talon Guard"] = {
167574,
},
["General Trigger 1 to Rexxar"] = {
167575,
},
["Summon Drek'Thar At Spirit Woods"] = {
167578,
},
["Summon Nobundo At Spirit Woods"] = {
167579,
},
["Summon Ka'alu"] = {
167580,
168579,
},
["Force Cast Summon Ka'alu"] = {
167581,
},
["过载冲击"] = {
167589,
},
["猛推"] = {
167592,
218614,
237328,
249261,
249717,
253675,
253676,
255321,
255322,
258846,
264459,
321085,
323151,
},
["拳刃截肢"] = {
167593,
167613,
},
["撕裂之钉"] = {
167597,
},
["Garrison - Attack - Stage 3 - End Scenario Stage"] = {
167601,
},
["机械切割者自定义驾驶"] = {
167608,
},
["Garrison - Push Need - Lumberjack Exit"] = {
167612,
},
["尖锐鸟嘴"] = {
167614,
278139,
},
["不死不休"] = {
167624,
167751,
167776,
203467,
},
["血羽"] = {
167625,
167626,
167627,
},
["Dummy Aura - See Greblin Fastfizzle (Broken Precipice)"] = {
167635,
},
["Cancel Dummy Aura - See Greblin Fastfizzle (Broken Precipice)"] = {
167636,
},
["离开恐轨号"] = {
167638,
167639,
167644,
167645,
},
["溅血"] = {
167641,
188863,
188864,
188870,
386187,
417596,
},
["尖刺喷射"] = {
167642,
},
["追随者：布洛克"] = {
167643,
},
["火羽漫天"] = {
167647,
167648,
167649,
},
["坐着的时候睡觉"] = {
167659,
279653,
},
["恐轨号"] = {
167663,
167665,
174943,
174944,
387368,
387369,
},
["击破黑潮"] = {
167673,
},
["炽阳吐息"] = {
167679,
},
["巨石爆炸"] = {
167681,
177318,
222388,
472370,
1303963,
},
["Item - Priest T17 Holy 4P Bonus"] = {
167684,
},
["Garrison - Construct - Not Moving"] = {
167685,
},
["Hansel Event"] = {
167689,
},
["Darktide Kill Credit"] = {
167692,
167750,
167964,
170521,
170614,
170870,
171115,
},
["Item - Priest T17 Discipline 4P Bonus"] = {
167694,
},
["明澈思维"] = {
167695,
},
["Item - Paladin T17 Holy 4P Bonus"] = {
167697,
},
["Hansel Event Flag"] = {
167698,
},
["Item - Shaman T17 Restoration 4P Bonus"] = {
167702,
},
["元素和谐"] = {
167703,
},
["Trigger Hansel"] = {
167704,
},
["Garrison - Walla Generator - Tavern"] = {
167705,
178678,
},
["太阳辐射"] = {
167708,
},
["Garrison - Walla Generator - Get NPC Density"] = {
167713,
},
["Item - Druid T17 Restoration 4P Bonus"] = {
167714,
},
["自然的睿智"] = {
167715,
177794,
},
["赤精的指引"] = {
167717,
},
["Item - Monk T17 Mistweaver 4P Bonus"] = {
167718,
},
["钢铁陷阱"] = {
167724,
},
["已激活的陷阱"] = {
167733,
},
["受伤！"] = {
167734,
172200,
1297031,
},
["5X部落04货币上交"] = {
167735,
},
["25X部落04货币上交"] = {
167736,
},
["100X部落04货币上交"] = {
167737,
},
["灼烧光环"] = {
167738,
167739,
},
["Item - Paladin T17 Protection 4P Bonus"] = {
167740,
},
["圣光防御者"] = {
167742,
},
["祝福之水蒸汽"] = {
167744,
},
["A Potential Ally: Scene Flusher"] = {
167747,
},
["联盟获胜"] = {
167748,
177783,
},
["部落获胜"] = {
167749,
177782,
},
["肢解打击"] = {
167753,
},
["驮动巨石"] = {
167754,
},
["嗜血者"] = {
167755,
167759,
167762,
167765,
167767,
},
["Garrison - Standard Bearer - Horde"] = {
167758,
},
["Ping Boss For Throw"] = {
167760,
},
["Cosmetic Gore Howl"] = {
167761,
},
["Ping Gore Seeker Stalker"] = {
167766,
},
["Play Khadgar's Intro"] = {
167768,
173155,
},
["传送至塔纳安"] = {
167771,
},
["Garrison - Standard Bearer - Set New Spot"] = {
167773,
},
["致盲冲击"] = {
167774,
},
["Garrison - Standard Bearer - Set New Spot (interact spell)"] = {
167778,
},
["Garrison - Standard Bearer - Horde (self)"] = {
167779,
},
["食人魔墨镜"] = {
167780,
},
["Painting Visual"] = {
167790,
},
["飓风之刃"] = {
167791,
},
["5X部落03货币上交"] = {
167793,
},
["25X部落03货币上交"] = {
167794,
},
["100X部落03货币上交"] = {
167795,
},
["5X部落02货币上交"] = {
167796,
},
["25X部落02货币上交"] = {
167797,
},
["100X部落02货币上交"] = {
167798,
},
["5X部落01货币上交"] = {
167799,
},
["25X部落01货币上交"] = {
167800,
},
["100X部落01货币上交"] = {
167801,
},
["召唤刀脊野猪"] = {
167802,
},
["Jennica Visual"] = {
167804,
},
["Summon Velonara"] = {
167805,
},
["仁慈杀戮"] = {
167806,
171961,
},
["Ping Boss for Jump Charge"] = {
167813,
},
["大喊"] = {
167814,
167823,
167824,
167826,
167827,
269557,
427586,
427587,
427599,
466521,
},
["阿祖卡·刃怒"] = {
167816,
},
["召唤赫尔达"] = {
167818,
},
["收起食人魔武器"] = {
167820,
},
["到阿什兰的传送门"] = {
167821,
167840,
},
["鬣蜥人食用肉"] = {
167829,
167836,
},
["摧毁灵魂水晶"] = {
167832,
},
["催眠眼镜"] = {
167833,
},
["到戈尔隆德的传送门"] = {
167835,
373516,
},
["可进行托莫克追随者任务"] = {
167837,
},
["追随者：高阶百夫长托莫克"] = {
167843,
},
["飞行点：影月要塞至破碎悬崖，纳格兰"] = {
167848,
},
["单位框架"] = {
167854,
177684,
244310,
252157,
262260,
},
["钢铁弹幕"] = {
167856,
167857,
169311,
169312,
272140,
272168,
272231,
272232,
272236,
272252,
372047,
372794,
},
["Garrison - Standard Bearer Loc Aura"] = {
167858,
},
["到塔拉多的传送门"] = {
167859,
},
["到纳格兰的传送门"] = {
167861,
},
["碎地者托格"] = {
167863,
},
["Garrison - Set Ignmore Combat"] = {
167864,
},
["铁链拖行"] = {
167879,
167880,
167881,
172860,
176287,
},
["Garrison - Attack - Stage 3 - Begin Scenario Timer"] = {
167886,
},
["Blackrock: Arming Prisoners (A)"] = {
167887,
},
["Khadgar Animation Small"] = {
167890,
},
["Khadgar Animation Big"] = {
167891,
},
["寻找要塞木材"] = {
167898,
167924,
},
["Despawn Adds"] = {
167900,
},
["泰罗克的贬落：持久昏迷"] = {
167901,
},
["召唤联盟伐木工"] = {
167902,
167969,
168201,
170207,
170500,
},
["邪能阻燃"] = {
167909,
},
["克瓦迪尔长舟"] = {
230464,
230491,
},
["初级伐木"] = {
167911,
},
["恶魔法典"] = {
167916,
176538,
176543,
176545,
176546,
},
["召唤战斗步兵"] = {
167918,
167939,
},
["Ping Combatant Summoner"] = {
167919,
},
["待发"] = {
167920,
169448,
169449,
171934,
237764,
269295,
291162,
291555,
441766,
},
["消灭召唤来的战斗人员"] = {
167921,
273037,
365893,
},
["Meet Me in the Cavern: Quest Accept"] = {
167925,
},
["猛然闭合"] = {
167929,
167933,
169163,
169164,
169441,
169443,
169444,
182829,
},
["召唤战斗骑兵"] = {
167930,
167938,
},
["A Worthy Vessel: Phase Aura"] = {
167934,
},
["召唤霍莫尔"] = {
167936,
169166,
169168,
},
["召唤托米·乔"] = {
167937,
169167,
169169,
},
["开始货运"] = {
167940,
},
["A Worthy Vessel: Teleport"] = {
167941,
},
["Cosmetic - Ogre LavaPillar Impact Base (scale x3.00)"] = {
167943,
},
["中级伐木"] = {
167946,
},
["高级伐木"] = {
167947,
},
["研究：战争约束者墨水"] = {
167950,
},
["被折磨的幽魂死亡"] = {
167951,
199383,
},
["Peon Axe Visual"] = {
167957,
},
["Kill Your Hundred: Teleport to Center"] = {
167960,
},
["召唤部落伐木苦工"] = {
167961,
168043,
168200,
170206,
170501,
},
["Summon Lumberjack Faction Picker"] = {
167962,
167970,
168202,
170162,
170499,
},
["Early Cave-In Phase Time"] = {
167963,
},
["荆棘之地"] = {
167966,
167967,
177497,
},
["黄金之星"] = {
167971,
289409,
},
["伐木工绳索"] = {
167972,
167974,
},
["伏击区"] = {
167973,
},
["Tippy Top of Tank"] = {
167976,
},
["曲刃刀"] = {
167978,
},
["挫败鸦人"] = {
167990,
},
["Post Wave Event Conversation"] = {
167991,
},
["召唤守备官姆摩尔"] = {
167995,
},
["泰罗克的化身：召唤载具"] = {
167996,
},
["召唤暗影猎手卡加莎"] = {
167997,
},
["零件工厂火焰喷射器"] = {
168000,
},
["已着陆"] = {
168007,
168106,
},
["战歌之威"] = {
168008,
168620,
},
["箭矢补丁"] = {
168012,
},
["Summon Windswept Raven Mother - Master"] = {
168022,
},
["Pinchwhistle Gearworks Flamethrower - Master (ELP)"] = {
168024,
},
["树木终结者背包"] = {
168026,
170069,
},
["树木终结者手锯"] = {
168028,
},
["燃烧挑战"] = {
168029,
168030,
},
["Blazing Arrow Cosmetic"] = {
168031,
168033,
168034,
169188,
169189,
169190,
169191,
169196,
169197,
},
["Battle of the Spires - Spawn Boss"] = {
168047,
306859,
},
["Cosmetic - HoldRifle and Shoot B"] = {
168049,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Low"] = {
168052,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Med"] = {
168054,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic High (Burning)"] = {
168056,
},
["杉苟的暗影祝福"] = {
168063,
},
["Cosmetic - Shoot B"] = {
168064,
},
["召唤英雄"] = {
168065,
},
["Cosmetic - HoldRifle and Shoot A"] = {
168068,
},
["Cosmetic - Shoot A"] = {
168069,
},
["Heal Cosmetic"] = {
168074,
168075,
168076,
},
["Battle of the Spires - Summon Champion"] = {
168077,
},
["撕裂怒吼"] = {
168085,
},
["负重过载"] = {
168088,
239661,
1243947,
},
["奥术壁垒"] = {
192933,
1260783,
1293677,
},
["Spore Burner Area Trigger"] = {
168100,
},
["挫志嚎叫"] = {
168104,
196543,
255899,
369232,
369750,
},
["潮汐涌动"] = {
255104,
255148,
297594,
},
["解锁第二级天赋"] = {
168109,
},
["解锁第三级天赋"] = {
168110,
},
["解锁第四级天赋"] = {
168111,
},
["解锁第五级天赋"] = {
168113,
},
["解锁第六级天赋"] = {
168114,
},
["建立你的要塞"] = {
168116,
},
["Cosmetic - Emote Eat (Bread)"] = {
168117,
},
["OLD - Restore Dionor"] = {
168119,
},
["拿走钥匙"] = {
168122,
233981,
},
["冲锋！"] = {
168125,
169784,
183682,
221348,
221350,
228826,
228827,
289572,
323965,
325271,
325273,
357760,
357763,
357764,
382431,
1264243,
},
["投掷爆燃凝油"] = {
168127,
},
["晶匠法杖"] = {
168130,
},
["泰罗克的化身"] = {
168131,
174708,
},
["Set Phase"] = {
168136,
271239,
271820,
273047,
273063,
},
["The Avatar of Terokk: Despawn Phase AICast"] = {
168140,
178794,
},
["套装等级"] = {
168245,
},
["提高等级"] = {
168156,
168158,
168159,
168160,
168161,
168162,
168237,
168239,
168240,
168241,
168246,
168395,
},
["搬运夏南瓜"] = {
168166,
172879,
},
["戈隆重击"] = {
168167,
168227,
},
["Cosmetic - Dionor Spawning FX"] = {
168170,
},
["蝙蝠"] = {
168171,
168173,
189823,
},
["Arena Credit"] = {
168182,
},
["Trigger Charge"] = {
168185,
},
["携带背包"] = {
168189,
172964,
213834,
248886,
370753,
},
["复活迪奥诺"] = {
168190,
},
["Grave Visual"] = {
168193,
},
["通灵师引导"] = {
168194,
},
["Carrying Squash 2"] = {
168195,
},
["通灵师引导飞弹"] = {
168196,
},
["歼灭弹幕"] = {
455188,
455196,
},
["Taxi: Frostfire Garrison to Broken Precipice, Nagrand"] = {
168209,
},
["召唤跳跃目标"] = {
168211,
},
["钢铁之星冲撞"] = {
168217,
168218,
179530,
179531,
},
["导弹燃料"] = {
168225,
194021,
},
["破碎之翼"] = {
168230,
},
["Give Loot"] = {
168231,
},
["钢铁索具"] = {
168251,
168252,
},
["发射！"] = {
168253,
195510,
313286,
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
441275,
463860,
1271682,
},
["拉动"] = {
168254,
168256,
254149,
254166,
313684,
324361,
324363,
345892,
345964,
462615,
},
["Ogre Raise Visual"] = {
168260,
},
["Ping Thunderblade"] = {
168262,
},
["Periodic Thunderblade Ping"] = {
168263,
},
["Garrison - Attack - Victory - Horde - Medium"] = {
168265,
},
["Garrison - Attack - Victory - Horde - Low"] = {
168266,
},
["激活被遗忘的守卫"] = {
168267,
},
["Cosmetic Channeling"] = {
168271,
},
["被遗忘的构装体"] = {
168272,
168276,
},
["Summoned Dionor Perma FX"] = {
168277,
},
["Kargath Chanting Sound"] = {
168278,
},
["激活被遗忘的增能器"] = {
168281,
},
["Ping Acolyte"] = {
168282,
},
["Hover Charge Unit"] = {
168283,
},
["Trinket Visual"] = {
168285,
},
["泰罗克的化身：卡加斯的杀戮"] = {
168287,
170424,
170439,
},
["考古学通俗法术"] = {
168289,
},
["齿痕霜狼战斧"] = {
168290,
},
["霜狼先祖牙雕"] = {
168291,
},
["狼皮雪鞋"] = {
168292,
},
["战咏者战鼓"] = {
168293,
},
["尖啸吼板"] = {
168294,
},
["战歌仪式长矛"] = {
168295,
},
["熔炼师的锤子"] = {
168296,
},
["元素风箱"] = {
168297,
},
["黑石剃刀"] = {
168298,
},
["加重砍斧"] = {
168299,
},
["倒钩匕首"] = {
168300,
},
["倒刺鱼钩"] = {
168301,
},
["罐装钙化眼球"] = {
168302,
},
["仪式纹身针具"] = {
168303,
},
["开裂牙雕人偶"] = {
168304,
},
["先祖护符"] = {
168305,
},
["火油罐"] = {
168306,
},
["戈隆牙齿项链"] = {
168307,
},
["末日预言"] = {
168308,
},
["石槌继承石"] = {
168309,
},
["石制镣铐"] = {
168310,
},
["象形石刻"] = {
168312,
},
["角斗士的盾牌"] = {
168313,
},
["研钵与研杵"] = {
168314,
},
["瞎子哈根之眼"] = {
168315,
},
["石制假牙"] = {
168316,
},
["双头飞龙挽具"] = {
168317,
},
["皇家律令碑"] = {
168318,
},
["巫王的脚趾环"] = {
168319,
},
["战槌酋长的战槌"] = {
168320,
},
["捕梦网"] = {
168321,
},
["骨灰坛"] = {
168322,
},
["律令卷轴"] = {
168323,
},
["日晷"] = {
168325,
},
["鸦爪祭司面具"] = {
168326,
},
["流亡者捕梦网"] = {
168327,
},
["埃匹希斯水晶"] = {
168328,
},
["埃匹希斯象形文字"] = {
168329,
},
["埃匹希斯卷轴"] = {
168330,
},
["泰罗克的折喙者"] = {
168331,
},
["Aggra Ghost Wolf"] = {
168340,
},
["“空中霸王”级私人运输系统"] = {
168342,
},
["烤蘑菇"] = {
168346,
260079,
1294726,
},
["遗忘伐木"] = {
168353,
},
["丢掉鱼"] = {
168359,
202097,
202099,
202103,
214112,
},
["喷气跳"] = {
168363,
270199,
296383,
404215,
},
["捕鱼"] = {
168364,
168465,
373490,
},
["召唤贝楚斯"] = {
168365,
177446,
},
["炸弹狂乱"] = {
168367,
},
["抵达蛮兽岗哨"] = {
168368,
},
["暗夜之爪"] = {
168369,
168371,
168372,
},
["掠食者之牙"] = {
168392,
},
["局部暴雨"] = {
168393,
},
["泰罗克的化身：变为雕像"] = {
168397,
},
["急速射击瞄准"] = {
168398,
},
["Passive Zone Aura"] = {
168405,
312313,
},
["机械公鸡"] = {
168496,
168508,
},
["Horde Stables: Switch to Workshop 03"] = {
168411,
},
["列兵"] = {
168413,
},
["中士"] = {
168415,
168432,
},
["军士长"] = {
168416,
},
["士官长"] = {
168417,
},
["骑士"] = {
168418,
},
["骑士中尉"] = {
168419,
},
["骑士队长"] = {
168420,
},
["护卫骑士"] = {
168421,
},
["少校"] = {
168422,
},
["指挥官"] = {
168423,
243231,
},
["统帅"] = {
168424,
},
["元帅"] = {
168425,
},
["大元帅"] = {
168426,
},
["护国公"] = {
168427,
168428,
168444,
},
["斥候"] = {
168430,
400562,
},
["步兵"] = {
168431,
},
["高阶军士"] = {
168433,
},
["一等军士长"] = {
168434,
},
["石头守卫"] = {
168435,
},
["血卫士"] = {
168436,
},
["军团士兵"] = {
168437,
},
["百夫长"] = {
168438,
},
["勇士"] = {
168439,
277789,
278584,
283792,
},
["中将"] = {
168440,
},
["将军"] = {
168441,
1221234,
1238125,
1259734,
},
["督军"] = {
168442,
},
["高阶督军"] = {
168443,
},
["Horde Workshop: Switch to Stables 03"] = {
168445,
},
["Alliance Stables: Switch to Workshop 03"] = {
168449,
},
["Alliance Workshop: Switch to Stables 03"] = {
168452,
},
["Summon Iron Horde Capsule Collision"] = {
168461,
168462,
},
["Summon Iron Horde Skirmisher"] = {
168463,
168464,
},
["跌落"] = {
168467,
},
["远古狂怒"] = {
168468,
},
["Garrison - Force Banter - Guard - Danger - Cone - Get Guard"] = {
168483,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 4 Enter]"] = {
168485,
},
["宾至如归"] = {
168487,
168499,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 1 Killed] Breakers"] = {
168488,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Breakers"] = {
168490,
},
["Explosion Trigger"] = {
168494,
194040,
},
["箱子"] = {
168498,
271767,
271773,
},
["Garrison Building Skip Construction Test"] = {
168505,
},
["远古神器"] = {
168506,
176722,
},
["Create Lumber Shipment"] = {
168507,
169082,
},
["替换鱼饵"] = {
168510,
169212,
},
["Finish Taxi"] = {
168512,
},
["奥术震荡"] = {
168513,
168516,
168518,
300359,
},
["炮台射击"] = {
200268,
203192,
},
["Test Sentry Turret"] = {
168519,
},
["塑造者之韧"] = {
168520,
},
["制造木材 +05"] = {
168523,
},
["制造木材 +10"] = {
168524,
},
["制造木材 +20"] = {
168525,
},
["Force Explosion"] = {
168528,
},
["Summon Ka'alu the Raven Mother - Reshad"] = {
168530,
168567,
},
["精通：元素过载"] = {
168534,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 2 Killed] Primals"] = {
168546,
},
["哨卫炮台"] = {
168549,
168550,
173498,
},
["Send Event - On Ebon Wings Complete"] = {
168558,
},
["高沃什的复仇"] = {
168559,
},
["We Will Protect You! Horde"] = {
168560,
},
["Gor'vosh Vengeance Vulnerability"] = {
168561,
},
["灰槌的复仇"] = {
168564,
},
["Ashmaul Vengeance Vulnerability"] = {
168565,
},
["邪能束缚"] = {
194546,
195772,
195773,
206223,
206330,
206354,
206373,
206383,
206392,
206401,
206850,
211961,
211962,
218354,
226203,
226351,
233757,
233795,
235009,
236632,
248659,
252624,
353788,
354088,
1266762,
},
["吞噬食人魔"] = {
168570,
},
["Flagquest 36294"] = {
168572,
},
["Flagquest 36295"] = {
168574,
},
["召唤断肢"] = {
168576,
},
["Summon Raven Rider 1"] = {
168580,
},
["Summon Ravenspeaker Ka'alu - Master"] = {
168581,
},
["Summon Raven Rider 2"] = {
168582,
},
["Summon Raven Rider 3"] = {
168583,
},
["召唤瑞沙德"] = {
168584,
168918,
181338,
},
["战歌之力"] = {
168586,
168587,
},
["恸哭之刃"] = {
168590,
168591,
168592,
},
["刀劈火燎"] = {
168593,
168594,
168599,
168603,
},
["毁灭者的复仇"] = {
168595,
},
["塑造者的复仇"] = {
168596,
},
["Play Client-Side Scene: Spirit Sight"] = {
168597,
},
["+10 Timber"] = {
168600,
},
["Shaper Vengeance Vulnerability"] = {
168601,
},
["Destructor Vengeance Vulnerability"] = {
168602,
},
["喂药"] = {
168609,
168610,
311013,
388502,
388504,
},
["Garrison - Attack -  Building Burning - High (Burning) Force Cast on Ground Target"] = {
168611,
},
["召唤考里格·斯托克顿"] = {
168612,
},
["召唤伦祖尔"] = {
168613,
},
["炮弹相撞"] = {
168618,
168619,
279578,
279580,
},
["战歌掠夺者！"] = {
168626,
170185,
},
["硫磺"] = {
168633,
168637,
168638,
},
["Ring of Trials: Varamhu - Cosmetic Aura"] = {
168631,
},
["激活空气图腾"] = {
168632,
},
["关闭图腾"] = {
168635,
},
["天光，闪电"] = {
168640,
},
["Vertex Color Bright Red (Less Awful)"] = {
168642,
},
["Alpha Ghost Cosmetic Spawn Spell Blue"] = {
168644,
},
["雇佣布玛·迅石"] = {
176946,
},
["制造木材"] = {
168647,
168942,
168954,
258427,
},
["Regroup Horde"] = {
168651,
},
["Logging Work Order Credit"] = {
168652,
},
["Cosmetic - Ghost"] = {
168665,
},
["Kirin Tor Control Aura"] = {
168673,
},
["制造武器"] = {
1261787,
},
["制造项链"] = {
1270707,
},
["制造腿甲"] = {
454411,
},
["蛛网吐结"] = {
168689,
434578,
},
["召唤鲁比"] = {
168698,
168767,
},
["Iron Docks Banter 01"] = {
168765,
},
["Iron Docks Banter 02"] = {
168768,
},
["Iron Docks Banter 03"] = {
168769,
},
["击晕玩家"] = {
168771,
},
["激活大地图腾"] = {
168773,
},
["天光，自然"] = {
168775,
},
["天光，流水"] = {
168777,
},
["Iron Docks Banter 04"] = {
168778,
},
["天光，火焰"] = {
168779,
},
["已激活流水图腾"] = {
168780,
},
["激活火焰图腾"] = {
168781,
},
["Ping Players"] = {
168782,
},
["Iron Docks Banter 05"] = {
168784,
},
["Iron Docks Banter 06"] = {
168785,
},
["首领压轴"] = {
168786,
168788,
},
["Iron Docks Banter 07"] = {
168787,
},
["Trigger Conversation"] = {
168789,
285903,
307424,
307425,
307962,
307967,
307969,
316658,
316660,
326681,
326691,
383957,
441654,
450810,
450812,
463695,
},
["Vines Cosmetic Channel"] = {
168807,
},
["元素护盾"] = {
168812,
469893,
},
["回家鲁比"] = {
168813,
},
["鲁比的饭"] = {
168815,
},
["追随者：基姆兹·宾奇维斯"] = {
168816,
171588,
},
["Summon - Buring Blade Assassin 003"] = {
168817,
},
["饮酒壮胆"] = {
168832,
},
["[DND]Stacked The Deck"] = {
168834,
177839,
178541,
178542,
183895,
},
["妖纹布"] = {
169669,
},
["强效妖纹精华"] = {
168856,
},
["满载而归"] = {
168857,
},
["晨曦平台"] = {
168858,
},
["啸风平台"] = {
168859,
},
["扣除5块碎片"] = {
168860,
},
["Dummy Aura - Garrison Attack 001"] = {
168862,
},
["Cancel Dummy Aura - Dummy Aura - Garrison Attack 001"] = {
168863,
},
["Doppleganger"] = {
168866,
},
["移除复制体"] = {
168869,
},
["Cosmetic Attack Loop"] = {
168872,
},
["Cosmetic - Shoot C"] = {
168875,
},
["Cosmetic - HoldRifle and Shoot C"] = {
168876,
},
["Dummy Aura - Garrison attack fires on"] = {
168882,
},
["Cancel Dummy Aura - Dummy Aura - ON Garrison attack fires"] = {
168884,
},
["激活元素护盾"] = {
168886,
},
["酸性蛛丝"] = {
168893,
},
["Cosmetic - Love is in the Air Heart State"] = {
168896,
233822,
},
["震裂大地"] = {
168897,
398883,
398941,
},
["Krikka Ritual Channel"] = {
168898,
},
["仓廪富实"] = {
168899,
},
["传送门效果：暴风之盾"] = {
168901,
176245,
},
["传送门效果：战争之矛"] = {
168904,
176241,
},
["火焰孢子"] = {
168905,
},
["冰霜孢子"] = {
168906,
},
["Force Cast Summon Reshad"] = {
168919,
},
["召唤珀西"] = {
168920,
},
["Force Cast Summon Percy"] = {
168921,
},
["召唤利爪卫士"] = {
168924,
},
["Force Cast Summon Talon Guards"] = {
168925,
},
["战术脚踢"] = {
168930,
169413,
401065,
401067,
401069,
},
["爆炸套索"] = {
168931,
168932,
168946,
},
["And Justice for Thrall: End of Cinematic 01 - Heal Full"] = {
168934,
},
["Cosmetic Flame Thrower"] = {
168937,
},
["破碎之刃"] = {
169073,
},
["瞄准射击复制"] = {
168941,
},
["领袖鼓舞"] = {
168947,
},
["Violent Crash Visual"] = {
168951,
},
["Into the Portal Cinematic"] = {
168956,
176927,
177075,
177076,
177077,
},
["防空水晶"] = {
169458,
169459,
169496,
170921,
},
["神圣大地图腾"] = {
168960,
168962,
168972,
},
["Cosmetic - Cauldron"] = {
168966,
178564,
},
["召唤平民"] = {
168973,
302479,
},
["Zep Crash"] = {
168974,
},
["瑞沙德"] = {
168978,
},
["奖励战利品"] = {
168990,
},
["Ping Aggra"] = {
168991,
},
["绝不撤退"] = {
168992,
},
["战士克星"] = {
168993,
},
["利刃漩涡"] = {
169000,
169001,
169002,
169004,
169007,
},
["Ping Horde Heroes"] = {
169003,
169337,
},
["钢铁之星"] = {
169005,
169006,
},
["爆破弹射椅"] = {
169032,
},
["弹射椅降落伞"] = {
169034,
},
["黑石大脚"] = {
169041,
},
["钢铁之星爆发"] = {
169045,
},
["毒气弹"] = {
175650,
},
["携带毒气弹"] = {
169049,
},
["携带烟雾弹"] = {
169050,
},
["携带灵能弹"] = {
169051,
},
["Tracking Quest - Garrison Attack - Hide old Baros / Thorn / Brightstone"] = {
169052,
},
["携带闪光炸弹"] = {
169053,
},
["Clear Tracking Quest- Garrison Attack - Hide old Baros / Thorn / Brightstone"] = {
169054,
},
["Complete Quest - Tracking Quest - Garrison Attack - See NEW Brightstone, Wolf Thorn"] = {
169057,
},
["Cancel Marked for Death"] = {
169065,
},
["Cosmetic - Archaeology"] = {
169068,
},
["Run to Group Credit"] = {
169070,
},
["取消弹幕"] = {
169072,
},
["Dummy Test"] = {
169074,
},
["莫尔登的华丽装置"] = {
169077,
},
["弹簧齿轮"] = {
178242,
},
["战争颜料"] = {
169081,
178240,
},
["时光水晶"] = {
178241,
},
["狂风之怒"] = {
169095,
197839,
198213,
400460,
},
["火焰之怒"] = {
169096,
},
["水流之怒"] = {
169098,
},
["Poison Impact Chest"] = {
169099,
},
["活力之血"] = {
169101,
169102,
169214,
176138,
},
["保龄球成就"] = {
169103,
169104,
169105,
},
["蛛丝"] = {
169107,
169114,
169115,
439201,
},
["间接伤害"] = {
169108,
334779,
334783,
},
["源生"] = {
173537,
173539,
175976,
175977,
1302255,
},
["Leaping Legs"] = {
169133,
},
["跳跃吞噬者残肢"] = {
169134,
},
["跳跃吞噬者"] = {
169135,
},
["飞跳腿"] = {
169137,
169138,
},
["学者之跃"] = {
169139,
},
["制造绳梯"] = {
169141,
},
["Rope Ladder Visual"] = {
169142,
},
["Ashran Zone Aura"] = {
169143,
},
["欢迎来到阿什兰"] = {
169144,
169146,
},
["暴风城传送门"] = {
169147,
},
["腐臭俯冲"] = {
169149,
169150,
},
["Jeremy's Test Everywhere Spell"] = {
169160,
},
["受伤躺下"] = {
169161,
},
["Player Damages Blackhand"] = {
169162,
},
["Magaron Smash Scene"] = {
169173,
},
["Force Player to Deal Final Damage to Blackhand"] = {
169176,
},
["巨灵猛击"] = {
169755,
169756,
175964,
175973,
},
["Ogron Exit Scene"] = {
169181,
},
["致命毒气"] = {
169182,
169186,
},
["缠藤"] = {
169192,
169237,
169247,
169251,
170124,
170126,
170127,
180838,
182591,
269678,
269681,
},
["制皮物品1"] = {
169193,
},
["制皮物品2"] = {
169194,
},
["检查尸体"] = {
169195,
195759,
263761,
333473,
333474,
333475,
346768,
},
["Thorn Wolfs Out"] = {
169200,
},
["Dummy Aura - Garrison Attack 002"] = {
169210,
},
["Cancel Dummy Aura - Dummy Aura - Garrison Attack 002"] = {
169211,
},
["剧毒瓦斯"] = {
169224,
169234,
169270,
},
["Achievement - Check Militaristic, Expansionist"] = {
169226,
169227,
},
["Ping Durotan Finale"] = {
169228,
},
["部落的力量"] = {
169230,
},
["Headbutt (Cosmetic)"] = {
169236,
169238,
169239,
},
["Shaman Kill Summoned Combatant"] = {
169242,
169243,
169245,
},
["Summon - Azuka Bladefury"] = {
169244,
},
["Cosmetic: Dummy Aura - See Azuka Bladefury"] = {
169252,
},
["Cancel Dummy Aura - Cosmetic: Dummy Aura - See Azuka Bladefury"] = {
169253,
},
["制造木刃"] = {
169265,
169266,
169306,
169320,
},
["过载的起搏器9000-XL型"] = {
169268,
},
["蛛网爬行"] = {
169271,
169293,
},
["下落"] = {
169272,
169275,
169278,
169322,
172643,
445591,
},
["召唤守护者部落"] = {
169273,
169349,
169351,
169358,
169359,
169360,
169361,
},
["Demolisher Volley Cosmetic"] = {
169282,
},
["烧焦的野兽"] = {
169283,
},
["Generic Tracking Aura [INTERNAL ONLY]"] = {
169289,
169290,
},
["充气外骨骼护甲"] = {
169292,
},
["Garrison - Attack - Primals - Spawn Plant Aura"] = {
169299,
},
["Garrison - Attack - Primals - Spawn Plant Visual Aura GetHit"] = {
169301,
},
["Rope Visual"] = {
169304,
},
["击晕杜隆坦"] = {
169305,
169450,
},
["Garrison - Attack - Primals - Spawn Plant Visual Spawn"] = {
169313,
},
["Forcecast Summon Orc Ancestor"] = {
169315,
},
["Play Khadgar's First Scrying Spell"] = {
169316,
},
["召唤兽人先祖"] = {
169321,
},
["下落 - 光束"] = {
169326,
},
["召唤古代食人魔"] = {
169327,
},
["召唤幽魂鸦人"] = {
169328,
},
["预召唤幽魂鸦人"] = {
169329,
},
["预召唤古代食人魔"] = {
169330,
},
["为萨尔伸张正义：加尔鲁什的假死"] = {
169333,
},
["碎裂大地"] = {
169334,
169343,
316837,
330316,
330317,
330318,
330319,
1240233,
},
["绝命之触"] = {
169340,
},
["胜利重击"] = {
169344,
},
["邪能尖刺"] = {
194208,
194217,
194219,
194297,
199094,
199096,
199099,
199188,
199447,
203330,
203331,
203335,
203338,
204075,
218146,
218322,
218335,
240107,
248697,
248701,
248702,
},
["欢歌花"] = {
169355,
},
["Garrison - Attack - Primals - Vines attacking Structure"] = {
169357,
},
["Kill Credit and Summon Conversation Bunny"] = {
169363,
},
["纳鲁的祝福"] = {
186555,
},
["Garrison - Attack - Primals - Vines on Structure"] = {
169366,
},
["巨石之盾"] = {
169372,
172038,
226236,
452546,
},
["时髦"] = {
169374,
},
["魔荚人撕咬者"] = {
169378,
},
["Boulder Shield Visual"] = {
169379,
169380,
169381,
},
["毒气箭幕"] = {
169382,
169383,
},
["Create Conversation"] = {
169385,
251251,
268084,
275604,
275740,
281319,
281320,
281324,
281326,
290663,
290664,
290674,
290675,
290676,
290677,
290678,
290679,
334179,
},
["解救塑石者"] = {
169386,
},
["Wizard-in-Training Hat"] = {
169394,
},
["Summon Kairoz (Boss)"] = {
169396,
},
["塑石者传送"] = {
169397,
},
["Placing"] = {
169400,
},
["小戈隆碾压"] = {
169401,
169402,
},
["鲜血之石"] = {
169403,
169404,
169405,
169406,
169407,
169408,
169409,
169410,
169411,
169412,
169596,
169604,
},
["三倍攻击"] = {
169418,
169424,
169577,
169579,
176292,
176293,
},
["破城者冲击"] = {
169419,
169420,
169423,
},
["占领"] = {
169421,
169422,
169455,
169457,
179988,
179989,
182310,
187380,
187381,
188391,
269033,
269035,
273672,
274140,
274803,
276746,
276747,
},
["肉类物品1"] = {
169434,
},
["肉类物品2"] = {
169435,
},
["REUSE"] = {
169436,
169439,
169440,
169442,
169446,
179295,
288127,
292109,
360723,
360731,
360732,
360735,
360736,
360739,
360741,
367529,
445743,
445749,
470395,
1285773,
},
["毛皮物品1"] = {
169437,
},
["毛皮物品2"] = {
169438,
},
["暗影之翼"] = {
169451,
200472,
218451,
},
["强化钢铁陷阱"] = {
169454,
},
["致命钢铁陷阱"] = {
169456,
},
["Free Our Brothers and Sisters: Summon Frost Wolf - scale x1.00"] = {
169460,
},
["Free Our Brothers and Sisters: Summon Frost Wolf - scale x1.25"] = {
169461,
},
["Free Our Brothers and Sisters: Summon Wor'gol Villager - Male"] = {
169462,
},
["Free Our Brothers and Sisters: Summon Wor'gol Villager - Female"] = {
169463,
},
["燃烧军团信件"] = {
172969,
172970,
172971,
172972,
172973,
172974,
172975,
172976,
172977,
172978,
172980,
},
["Garrison - Attack - Primals - Spawn Plant Aura, Vine"] = {
169467,
},
["Summon Khadgar - Upgrade Ring"] = {
169473,
},
["摧毁火炮"] = {
169474,
},
["引导暗影"] = {
169475,
440253,
},
["阿祖卡之焰"] = {
169485,
169578,
169625,
},
["哈塔鲁遭遇"] = {
169487,
},
["铁颚"] = {
169488,
},
["地精火箭背包"] = {
169490,
},
["浴血"] = {
169492,
1284613,
},
["活体树叶"] = {
169494,
},
["震耳怒吼"] = {
169498,
191527,
204012,
},
["人群场景"] = {
169501,
},
["和古尔戈索克谈谈"] = {
169505,
179941,
},
["Kill Credit: Damek Bloombeard"] = {
169506,
},
["注血"] = {
169507,
},
["开始信念试炼"] = {
169509,
},
["图拉妮遭遇"] = {
169511,
},
["Garrison - Primals - Spawn Plant - Summon Podling, melee"] = {
169513,
},
["Garrison - Primals - Spawn Plant - Summon Podling, missile"] = {
169514,
},
["召唤托拉格·石怒"] = {
169517,
},
["毒幕"] = {
270508,
449889,
},
["Garrison - Attack - Victory - Alliance - High"] = {
169564,
},
["Garrison - Attack - Victory - Alliance - Medium"] = {
169565,
},
["Garrison - Attack - Victory - Alliance - Low"] = {
169566,
},
["投掷种子"] = {
169567,
},
["冲击波打击"] = {
169569,
},
["坚硬"] = {
169570,
},
["Garrison - Attack - Primals - Leaf Blow"] = {
169573,
},
["附魔碎裂"] = {
169582,
},
["红色箭头"] = {
169583,
},
["锯齿脊针"] = {
169584,
320518,
338960,
},
["毒药桶"] = {
169586,
},
["泰罗克鸦巢至鸦爪岗哨"] = {
169588,
},
["融化成功"] = {
169589,
},
["玛尔拉德抵达"] = {
169591,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 2 Killed] Breakers"] = {
169592,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 1 Killed] Primals"] = {
169594,
},
["滑溜软泥"] = {
169595,
169597,
},
["脚底抹油"] = {
169598,
},
["玛尔拉德遭遇"] = {
169600,
169646,
},
["龙骑兵"] = {
169605,
},
["银元俱乐部"] = {
169606,
},
["斥候大师"] = {
169607,
},
["迅速恢复"] = {
169608,
169647,
},
["幸存者"] = {
169612,
},
["竞争者"] = {
169616,
177374,
178854,
178856,
178858,
},
["Final Gate Horde"] = {
169620,
},
["Garrison - Attack - Primal - Spawn Plant - Trigger Thornbloom"] = {
169624,
},
["Play DP Scene"] = {
169627,
},
["暗影之舞"] = {
169629,
169630,
185313,
185422,
338865,
338871,
394029,
394929,
},
["山丘之王"] = {
169633,
295470,
},
["Garrison - Attack - Victory - No Buildings Damaged - Primals"] = {
169637,
},
["Garrison - Attack - Primal - Spawn Plant - Trigger Thornbloom (Self)"] = {
169645,
},
["骑乘中"] = {
169650,
227584,
261963,
270265,
},
["贝蒂斯·爆篮"] = {
169654,
},
["追随者：长青的菲拉克"] = {
169659,
169661,
169663,
169664,
},
["Garrosh Intro Horde"] = {
169660,
},
["Reverse Cast Ride Yrel"] = {
169662,
},
["Shield of Flames"] = {
169665,
},
["Fel Lava Pillar Cosmetic"] = {
169682,
181298,
195751,
208435,
},
["投掷飞轮"] = {
169687,
169689,
169690,
},
["盾牌精通"] = {
169688,
},
["炽燃能量"] = {
169698,
254457,
},
["Southshore Mob Scaling Aura"] = {
169704,
},
["菲拉克伪装"] = {
169713,
},
["入侵的棘花"] = {
169715,
},
["Cosmetic: Dummy Aura - See Thrall Static 002"] = {
169717,
},
["头槌！"] = {
169720,
169721,
},
["火山之地"] = {
169723,
397505,
},
["Summon - Thrall (Running deeper into Blasted Lands)"] = {
169726,
},
["原兽生成"] = {
169728,
},
["活体之山的空洞碎片"] = {
169729,
},
["蛮力重击"] = {
169733,
258135,
258172,
275358,
309882,
315932,
424621,
},
["Cosmetic: Dummy Aura - See Maraad Static 002"] = {
169735,
},
["Summon - Maraad (Running deeper into Blasted Lands)"] = {
169738,
},
["控制孢子"] = {
169743,
},
["Summon Khadgar - Scrying Game"] = {
169745,
},
["孢子蔓延"] = {
169747,
169828,
169829,
},
["召唤蒂玛"] = {
169748,
},
["Solar Channeling"] = {
169751,
170594,
},
["被标记为灭杀目标"] = {
169759,
},
["正在打开部落补给箱"] = {
178292,
},
["移除传送"] = {
169772,
169773,
169977,
169978,
288948,
369233,
369234,
369235,
},
["达坎伪装"] = {
169774,
},
["Cosmetic - HoldBow and Shoot B"] = {
169777,
},
["Cosmetic - Shoot Arrow"] = {
169778,
169782,
169913,
},
["Cosmetic - HoldBow and Shoot C"] = {
169780,
},
["Cosmetic - HoldBow and Shoot A"] = {
169781,
},
["小队"] = {
169785,
247167,
},
["攻击仇恨最高的目标"] = {
169791,
},
["The Trial of Champions: Abandon"] = {
169794,
},
["赶上传送"] = {
169795,
},
["邪能裂痕"] = {
197574,
197589,
197765,
200586,
215092,
336842,
336843,
344858,
344860,
344861,
344863,
},
["电梯下传送"] = {
169799,
169800,
},
["丧失控制"] = {
169801,
},
["规模300%"] = {
169802,
},
["将图像复制给目标"] = {
169817,
},
["Spore Image Spawn Spell"] = {
169818,
169819,
169820,
169821,
169822,
169884,
},
["施放孢子"] = {
169834,
169835,
169836,
169837,
169838,
208939,
208940,
},
["冰冻噬咬"] = {
169847,
169848,
},
["取回物品"] = {
169853,
},
["孢子感染"] = {
169854,
1231626,
},
["沙塔尔财物"] = {
169855,
175616,
},
["漂浮孢子"] = {
169856,
169877,
},
["召唤哈德利·里卡德博士"] = {
169857,
},
["Summon Podlings - 0"] = {
169864,
},
["异常变形"] = {
169869,
},
["黑暗虚空光环"] = {
169870,
},
["Void Explosion Self"] = {
169871,
},
["召唤腌菜"] = {
169875,
},
["孢子进化"] = {
169885,
169886,
169887,
169888,
169889,
169890,
169891,
},
["全视之眼"] = {
185295,
},
["Demolisher Volley Alliance Cosmetic"] = {
169911,
},
["我们会保护你的！联盟"] = {
169914,
},
["邪能重击"] = {
187994,
194979,
},
["Final Gate Alliance"] = {
169921,
},
["Garrosh Intro Alliance"] = {
169922,
},
["拿着肉"] = {
169927,
},
["Override Interact Radius - 10 Yards"] = {
169928,
},
["伐木重击"] = {
169929,
169930,
277482,
},
["Spawn Tectus Shards"] = {
169931,
},
["重整联盟"] = {
169934,
},
["变异防御者"] = {
169935,
},
["奥鲁凯的法杖"] = {
169936,
169944,
},
["击晕伊瑞尔"] = {
169937,
},
["Ping Alliance Heroes"] = {
169938,
},
["Ping Yrel Finale"] = {
169939,
},
["扫尾阶段"] = {
169940,
},
["Ping Yrel"] = {
169941,
},
["Rocket Boots XTreme"] = {
169942,
},
["菌类巨化"] = {
169945,
},
["Garrison - Attack - Ambient Light - Primals"] = {
169948,
},
["Highmaul Raid - Earth Fury - Spawn Dust Cloud"] = {
169949,
},
["Scene: Exterminator Lemmy Runs Off"] = {
169950,
},
["召唤佩妮"] = {
169953,
172890,
},
["Holding Quill"] = {
169954,
},
["召唤真菌组织"] = {
169955,
},
["Anchorite's Rise Kill Credit"] = {
169956,
169957,
169959,
169960,
169961,
},
["钢铁部落军需品"] = {
169964,
},
["摧毁花粉豆荚"] = {
169965,
},
["Temporal Draw"] = {
169970,
},
["进入钻探机"] = {
169975,
169983,
170105,
170110,
176639,
279750,
280906,
280907,
280908,
280909,
280910,
280911,
280912,
280913,
280914,
280915,
280916,
280917,
280918,
280919,
280920,
280921,
280922,
280923,
280924,
281049,
281586,
281698,
288150,
438396,
438397,
438398,
438399,
438400,
438401,
438402,
438403,
438404,
438405,
438406,
470848,
470850,
1281026,
},
["联盟之力"] = {
169976,
},
["召唤守护者联盟"] = {
169979,
169980,
169982,
169984,
169985,
169986,
169988,
},
["追随者：海军上将泰勒"] = {
169987,
169991,
},
["奥鲁凯的时光畸体"] = {
169996,
},
["Garrison - Attack - Primals - Mutated Defender Start"] = {
169999,
},
["Cosmetic Ice Thrower"] = {
170002,
},
["召唤洛克鲁勃"] = {
170004,
170005,
170006,
},
["Cosmetic Frozen Wolves"] = {
170008,
},
["俘虏"] = {
170010,
252803,
253048,
259703,
316908,
413100,
1225297,
},
["灵魂水晶"] = {
170011,
171966,
},
["吃水果"] = {
170013,
1285000,
},
["戈洛巴布花粉"] = {
170349,
},
["Gorgrond - Vine Obstacle - A - Force Cast on Vehicle"] = {
170026,
},
["召唤杜纳"] = {
170031,
},
["Phylarch Escape"] = {
170034,
},
["赤红仪式宝珠光束"] = {
170044,
},
["Garrison - Attack - Primals - Mutated Defender Dies"] = {
170045,
},
["TEST Logging (NEW VISUAL)"] = {
170048,
},
["阿祖卡"] = {
170050,
170056,
},
["召唤格林"] = {
170051,
172892,
},
["炸药突袭"] = {
170055,
},
["Horde 01 Currency Turn-in Everything"] = {
170057,
},
["打碎箱子"] = {
170058,
},
["Override Interact Radius - 7 Yards"] = {
170060,
},
["Override Interact Radius - 6 Yards"] = {
170064,
},
["Override Interact Radius - 8 Yards"] = {
170065,
},
["Override Interact Radius - 9 Yards"] = {
170066,
},
["符文引导"] = {
170070,
170071,
170072,
170073,
184862,
209164,
216329,
216473,
216475,
216849,
216850,
216851,
216852,
216856,
217911,
217913,
217914,
},
["紫罗兰监狱禁闭符文"] = {
170076,
},
["召唤树桩"] = {
170079,
258413,
},
["Summon Crewman"] = {
170082,
},
["久经考验的智慧"] = {
170086,
},
["Statue Effect"] = {
170087,
},
["杜恩右侧锁链"] = {
170088,
171392,
},
["General Trigger 5"] = {
170089,
258642,
321879,
},
["Force Summoner to Trigger Event"] = {
170090,
},
["杜恩锁链已松开"] = {
170093,
},
["Summon Kimzee"] = {
170096,
},
["走私时间！"] = {
170097,
170108,
},
["Summon Hotrod"] = {
170100,
},
["Kimzee Transition"] = {
170101,
},
["奥鲁凯的节杖"] = {
170103,
170106,
},
["奥鲁凯的冰霜畸体"] = {
170104,
},
["杜恩左侧锁链"] = {
170112,
},
["Screen Effect Test - For Tina"] = {
170113,
},
["Invisible Targetting Aura"] = {
170115,
},
["杜恩碾压兽人"] = {
170130,
},
["Enforce LOD 1"] = {
170133,
},
["Enforce LOD 2"] = {
170134,
},
["珠宝之尘"] = {
170140,
},
["Duna Tracking Aura"] = {
170142,
},
["可观的寒冰屏障"] = {
170144,
},
["Generic - Scale NPC by -50%"] = {
170147,
},
["Boulder Breaking Anim"] = {
170151,
172371,
},
["杜恩定身"] = {
170154,
},
["冰霜引导"] = {
170157,
364613,
},
["喂养虚空狼"] = {
170158,
170168,
},
["舔舐"] = {
170159,
411409,
},
["杜纳回归父亲"] = {
170160,
},
["Spore Colony Cosmetic"] = {
170165,
170172,
},
["Despawn Duna"] = {
170167,
},
["石化古树"] = {
170169,
},
["准备切割"] = {
170174,
},
["破碎引导"] = {
170175,
},
["暗影笼罩"] = {
238104,
417623,
417651,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Primals"] = {
170179,
},
["寒冷气候知识"] = {
170184,
},
["致命瞄准驱动"] = {
170186,
},
["撕裂旋风"] = {
170196,
192177,
192179,
192180,
192181,
192182,
192183,
217235,
251936,
256476,
260025,
273622,
275011,
1223077,
},
["Summon Khadgar - Ring Upgrade"] = {
170197,
170589,
},
["Shrine Proximity"] = {
170198,
},
["贸易协定"] = {
170200,
},
["取消暗影视界"] = {
170210,
},
["伐木瓦解"] = {
170217,
},
["黑暗弥漫"] = {
170220,
},
["Khadgar is Recovering"] = {
170219,
},
["演奏艾泽拉斯传奇"] = {
170229,
1296033,
1296060,
},
["霜冻吐息"] = {
170230,
},
["Garrison - Attack - Gronnling Intro Sound"] = {
170231,
},
["演奏燃烧的远征"] = {
170232,
1296080,
1296081,
},
["演奏巫妖王之怒"] = {
170233,
1296090,
1296091,
},
["演奏毁灭"] = {
170234,
1296096,
1296097,
},
["演奏潘达利亚之心"] = {
170257,
1296100,
1296101,
},
["演奏倾世之战"] = {
170264,
1296103,
1296104,
1296112,
},
["演奏暴风城"] = {
170265,
},
["演奏远洋"] = {
170266,
},
["伊奇"] = {
177399,
},
["观察之眼"] = {
234155,
299066,
},
["俾格米奶牛(G4BC)"] = {
170284,
},
["风暴之翼"] = {
260880,
260908,
260989,
},
["俾格米奶牛(BSG)"] = {
170290,
},
["Garrison - Attack - Gronnling Intro Sound 0"] = {
170294,
},
["双重践踏"] = {
170299,
},
["Fossil the Petrified"] = {
170309,
},
["Yrel Conversation"] = {
170315,
176838,
178710,
},
["看见了加尔鲁什"] = {
170316,
},
["地狱火冲击"] = {
184607,
184608,
},
["加速凋零"] = {
170319,
},
["Infection Cure Dummy"] = {
170321,
},
["+5弹药！"] = {
170323,
172874,
},
["+15弹药！"] = {
170324,
},
["镰刃旋风"] = {
170325,
},
["Horde 02 Currency Turn-in Everything"] = {
170326,
265113,
},
["Horde 03 Currency Turn-in Everything"] = {
170327,
},
["Horde 04 Currency Turn-in Everything"] = {
170328,
},
["Gorgrond - Mill Treasure Barrier - A - Riding Shredder Check"] = {
170329,
},
["Alliance 01 Currency Turn-in Everything"] = {
170330,
},
["Alliance 02 Currency Turn-in Everything"] = {
170331,
},
["Alliance 03 Currency Turn-in Everything"] = {
170332,
},
["Alliance 04 Currency Turn-in Everything"] = {
170333,
},
["Gorgrond - Mill Treasure Barrier - B2 - Summon Quickie Shredder"] = {
170334,
},
["蝙蝠项圈"] = {
170335,
},
["Summon Loruk (Gorgrond)"] = {
170338,
},
["Summon Autuk (Nagrand)"] = {
170339,
},
["Summon Hanuk (Spires)"] = {
170340,
},
["Summon Kuruk (Shadowmoon)"] = {
170341,
},
["Alliance 00 Currency Turn-in Everything"] = {
170342,
},
["Horde 00 Currency Turn-in Everything"] = {
170343,
},
["嘲颅面具"] = {
170345,
},
["拾取小锤"] = {
170346,
},
["召唤矿石保卫者"] = {
170356,
185498,
185776,
},
["恶毒投掷"] = {
170367,
},
["稀有腿骨"] = {
170368,
},
["召唤小车"] = {
170370,
},
["大地狂怒"] = {
170374,
170377,
451837,
},
["挥舞飞轮"] = {
170378,
},
["[DND]Raise Alchemy Skill"] = {
170380,
},
["召唤拉克索斯"] = {
170382,
},
["植物的崛起"] = {
170383,
},
["Forcecast Summon Ore Protector"] = {
170384,
},
["传送器正在充能……"] = {
170385,
},
["Engineering TP Aura - Quest Completed - TP Activated"] = {
170386,
},
["Baby Bird: Completion Event"] = {
170387,
},
["召唤影谷喷箭者"] = {
170388,
},
["召唤影谷喷毒者"] = {
170391,
},
["灵魂通道"] = {
175688,
175690,
254855,
},
["苏卡的猎物"] = {
170395,
},
["Diamonds Are Forever Quest Credit"] = {
170399,
},
["藤蔓牵拉"] = {
170400,
170404,
},
["玛拉卡的血腥召唤"] = {
170405,
},
["炮弹爆炸"] = {
261676,
261690,
},
["污秽图腾"] = {
170414,
170426,
174845,
},
["恶毒猛击"] = {
170418,
},
["Durotan Conversation"] = {
170419,
},
["覆有孢子"] = {
170421,
},
["正在感染"] = {
170427,
},
["食人魔靴子"] = {
170433,
170450,
},
["正在解救"] = {
170436,
1288072,
1313207,
},
["阿肯尼特晶塔"] = {
170441,
},
["烟雾之环"] = {
170445,
172847,
},
["蒸汽翻滚"] = {
170449,
170464,
170475,
172351,
},
["招募萨皮"] = {
170451,
},
["击碎阿肯尼特水晶"] = {
170454,
},
["塔拉多之树幻象"] = {
170455,
},
["笨拙扫击"] = {
170456,
},
["腥红劈砍"] = {
170465,
190133,
},
["And Justice for Thrall: Summon Warsong Hit Arrow"] = {
170467,
},
["幽魂劈砍"] = {
189288,
1255570,
1262577,
},
["And Justice for Thrall: Warsong Hit Arrow 01"] = {
170471,
},
["Elixir of Shadows Screen Effect"] = {
170472,
},
["And Justice for Thrall: Warsong Hit Arrow 02"] = {
170473,
},
["Garrison - Attack - Damage Building"] = {
170476,
},
["And Justice for Thrall: Warsong Miss Arrow"] = {
170492,
},
["征服合剂"] = {
170494,
},
["集束榴弹"] = {
170497,
},
["召唤阿莱克斯·巴罗夫"] = {
170502,
},
["召唤维尔顿·巴罗夫"] = {
170503,
},
["弹跳孢子"] = {
170504,
170507,
342070,
342099,
},
["要塞：宠物小窝"] = {
170506,
},
["And Justice for Thrall: Summon Warsong Miss Arrow"] = {
170513,
},
["Barov Dummy Visual"] = {
170516,
},
["冰霜射线"] = {
170520,
191555,
232279,
},
["野性狼魂风怒"] = {
170523,
},
["X光视野"] = {
170524,
170525,
177609,
},
["标记目标"] = {
186849,
186852,
186858,
186860,
186867,
186868,
333543,
432171,
},
["Kill Credit - Grom'kar Dispatch"] = {
170527,
},
["召唤寒霜草草药保护装置"] = {
170531,
},
["创建对话"] = {
170533,
186024,
187071,
188428,
195372,
195397,
195428,
195430,
195432,
195433,
195434,
195435,
195444,
195445,
198029,
198831,
199582,
199662,
199689,
199690,
200808,
200810,
200836,
200838,
200839,
200840,
200841,
201108,
201214,
201224,
201328,
201582,
201586,
201673,
201677,
202023,
202389,
202417,
202683,
203664,
203665,
203680,
204302,
204864,
204865,
204956,
205335,
206510,
206519,
206637,
206771,
206857,
206873,
206874,
206991,
207037,
207045,
207085,
207091,
207110,
207113,
207122,
207207,
207268,
207423,
207676,
207762,
207870,
207941,
208376,
208383,
208388,
208391,
208459,
208460,
208468,
208469,
208471,
208472,
208473,
208475,
208972,
209468,
209473,
209800,
209801,
209802,
209803,
209804,
209805,
209806,
209807,
209808,
210388,
210492,
210494,
210498,
210639,
210646,
210720,
210789,
210790,
210791,
210825,
210831,
210848,
211016,
211017,
211018,
211019,
211028,
211029,
211032,
211034,
211046,
211097,
211113,
211220,
211256,
211354,
211566,
212118,
212119,
212250,
212251,
212252,
212253,
212254,
214412,
214469,
214522,
214524,
214525,
214526,
214527,
214614,
214632,
214636,
214731,
214732,
214734,
214750,
214832,
214875,
214895,
214896,
214897,
214898,
214899,
214900,
214901,
215098,
215100,
215101,
215102,
215103,
215104,
215105,
215109,
215110,
215268,
215271,
215380,
215399,
215402,
215425,
215780,
215781,
216445,
216446,
216499,
216500,
216694,
216710,
216711,
216712,
216991,
217008,
217032,
217033,
217036,
217478,
217509,
217674,
217860,
217861,
218941,
219078,
219079,
219101,
221221,
223397,
223463,
224342,
224343,
231653,
231656,
231692,
231694,
231744,
231929,
232541,
232542,
232543,
232544,
232545,
232547,
232548,
232551,
232552,
232553,
232554,
232555,
232556,
232601,
232609,
233110,
233135,
256380,
258698,
258855,
262648,
262655,
262713,
262735,
262865,
262880,
262889,
},
["Creature - Fail 95"] = {
170534,
},
["召唤炎火草草药保护装置"] = {
170539,
},
["Forcecast Summon Fireweed Herb Protector"] = {
170540,
},
["召唤烁星花草药保护装置"] = {
170541,
},
["Forcecast Summon Starflower Herb Protector"] = {
170542,
},
["召唤塔拉多幽兰草药保护装置"] = {
170543,
},
["Forcecast Summon Talador Orchid Herb Protector"] = {
170544,
},
["召唤戈尔隆德捕蝇草草药保护装置"] = {
170545,
},
["Forcecast Summon Gorgond Flytrap Herb Protector"] = {
170546,
},
["召唤纳格兰箭叶花草药保护装置"] = {
170547,
},
["Forcecast Summon Nagrand Arrowbloom Herb Protector"] = {
170548,
},
["追随者：阿莱克斯·巴罗夫"] = {
170550,
},
["追随者：维尔顿·巴罗夫"] = {
170551,
},
["制造直升机"] = {
170552,
},
["克里希的奇迹血清"] = {
170553,
},
["飘忽黑影"] = {
170558,
},
["Trigger Creature Special 5 Sec"] = {
170560,
},
["Play Scene - Cosmetic Rylak"] = {
170562,
},
["魔化能量"] = {
170563,
},
["踢蛋"] = {
170568,
170570,
},
["蛋液腐蚀"] = {
203253,
},
["锁链抓钩"] = {
170574,
},
["岩石召唤"] = {
170577,
170603,
170606,
},
["黑暗屏障"] = {
170580,
472504,
472505,
},
["Feign Death (No Fall)"] = {
170581,
},
["Dust Explosion Self"] = {
170582,
},
["Play Penny Scene"] = {
170583,
},
["S.O.S.信号"] = {
170591,
170593,
},
["专家姿态"] = {
170595,
},
["召唤奥塔尔"] = {
170600,
},
["呼叫伐木工"] = {
170601,
},
["Summon Khadgar - Garona Scene"] = {
170609,
},
["召唤阿莱克斯·巴罗夫和农民"] = {
170611,
},
["S.O.S. Flare Visual"] = {
170613,
170649,
},
["吞噬虚空"] = {
177307,
283799,
284890,
1228003,
1231327,
1322634,
},
["灾难之握"] = {
235155,
},
["Reduction in Force Area Trigger"] = {
170623,
},
["Garrison - Attack - Shadowmoon - Summoning Circle 1"] = {
170626,
},
["0Garrison - Attack - Shadowmoon - Building Void Vortex"] = {
170634,
},
["佩妮任务完成"] = {
170641,
},
["格林任务完成"] = {
170642,
},
["猎头者"] = {
170644,
170645,
212359,
},
["Generic - Small Cammera Shake on Cast (Players only - 150 yard radius)"] = {
170662,
},
["洒水"] = {
170668,
183769,
399513,
399682,
399683,
399686,
399698,
399703,
},
["鬣蜥人刷新"] = {
170670,
170671,
172678,
},
["投掷战斧"] = {
170673,
471334,
},
["虚空引导"] = {
170677,
207512,
207866,
207873,
241896,
244806,
245344,
274285,
276941,
287009,
299214,
305531,
310255,
313454,
417495,
447099,
1226122,
},
["铁链齐射"] = {
170679,
171041,
173043,
},
["Gorgrond - Vine Obstacle - A - Riding Shredder Check"] = {
170688,
},
["Cosmetic - Earth Dustcloud State"] = {
170690,
},
["Play Anim Kit Mill Treasure Obstacle"] = {
170692,
},
["制造草药货箱"] = {
170693,
178655,
},
["制造矿石货箱"] = {
170696,
178656,
},
["塔拉迪特水晶"] = {
170700,
170832,
},
["塔拉迪特结晶恢复器"] = {
178351,
178381,
178382,
178383,
},
["强效塔拉迪特水晶增幅器"] = {
170703,
},
["塔拉迪特急速水晶"] = {
170722,
},
["强效塔拉迪特急速水晶"] = {
170728,
},
["激活炸弹机器人"] = {
170736,
170737,
170739,
170745,
},
["黑暗熵能"] = {
170746,
},
["宠物训练师"] = {
170758,
},
["Goren Egg Trigger"] = {
170760,
},
["死蛆虫咬"] = {
172720,
},
["Swarmleaf Visual"] = {
170771,
},
["虚空印记"] = {
401179,
401180,
},
["Shadowbark Visual"] = {
170789,
},
["传送到影月谷"] = {
170790,
},
["治疗受伤的目标"] = {
170791,
},
["精华复制"] = {
170793,
170797,
},
["Item - Monk WoD PvP Mistweaver 2P Bonus"] = {
170799,
},
["Abandon Quest Rylak Rescue (Darktide Roost)"] = {
170805,
},
["赤精之护"] = {
170808,
},
["解救鸦人流亡者"] = {
170810,
},
["瘟疫池"] = {
170811,
170867,
170868,
},
["钢铁部落旗手"] = {
170814,
},
["召唤圆环"] = {
170815,
170817,
203742,
420498,
},
["快刀就在附近"] = {
170816,
},
["风"] = {
170818,
227878,
1300930,
},
["Dummy Aura - Hide Rylak - Quest \"A Good Death\""] = {
170822,
},
["炽热之环"] = {
170823,
},
["Cancel Dummy Aura - Dummy Aura - Hide Rylak - Quest \"A Good Death\""] = {
170829,
},
["水分吸收"] = {
170849,
},
["Push Action Set to Self"] = {
170841,
},
["脱水"] = {
228105,
388300,
},
["干燥"] = {
170843,
},
["Item - Druid WoD PvP Feral 2P Bonus"] = {
170848,
},
["Item - Druid WoD PvP Restoration 2P Bonus"] = {
170853,
},
["Item - Paladin WoD PvP Holy 2P Bonus"] = {
170860,
},
["德斯克斯死亡"] = {
170861,
},
["10环获胜法术"] = {
170862,
},
["25环获胜法术"] = {
170863,
},
["50环获胜法术"] = {
170864,
},
["Adrian Throw Boulder Test Copy"] = {
170865,
},
["赦免之罪"] = {
235440,
235449,
},
["Item - Rogue WoD PvP Subtlety 4P Bonus"] = {
170877,
},
["暗影移形"] = {
170879,
334975,
335269,
},
["冷血"] = {
170882,
182304,
213981,
316449,
456330,
1264297,
},
["Item - Rogue WoD PvP Assassination 4P Bonus"] = {
170883,
},
["Item - Hunter WoD PvP Marksmanship 4P Bonus"] = {
170884,
},
["+4钓鱼技能"] = {
170885,
},
["鞭笞巨口"] = {
170889,
170890,
170891,
},
["巨石强化"] = {
170896,
},
["2H Melee Swing"] = {
170899,
},
["食物和饮水"] = {
170906,
225743,
251232,
272819,
297098,
},
["从岗哨飞向宾奇维斯零件工厂"] = {
170911,
170912,
},
["Death Cosmetic"] = {
170929,
276274,
},
["Death Cosmetic Buff"] = {
170930,
},
["复苏光辉"] = {
170934,
171052,
171053,
171055,
},
["Summon Khadgar (Tank)"] = {
170938,
},
["Summon Chromie (Heals)"] = {
170939,
},
["Fight Master Aura - DPS"] = {
170940,
},
["Clean Up Spawns"] = {
170941,
},
["推翻符文石"] = {
170943,
171449,
},
["变成幻影雕像"] = {
170944,
},
["Summon Raastok Transition"] = {
170945,
},
["时光旅行者的召唤"] = {
170946,
},
["Ping Cutter"] = {
170959,
},
["虚空"] = {
170969,
244624,
286449,
286451,
361241,
361242,
361501,
361832,
361834,
450007,
453620,
1223198,
1232175,
1241892,
1244253,
1244296,
1244319,
1272410,
},
["牧群"] = {
170970,
170976,
},
["野蛮人"] = {
170972,
},
["晨露注射"] = {
170973,
},
["Victory Cleanup"] = {
170977,
},
["Summon Chromie (DPS)"] = {
170987,
},
["Summon Khadgar (DPS)"] = {
170988,
},
["Fight Master Aura - HEALS"] = {
170989,
},
["Fight Master Aura - TANK"] = {
170990,
},
["General Trigger 6"] = {
171007,
179206,
179396,
259270,
},
["Force Summoner to Trigger Event 6"] = {
171008,
},
["恶毒菌株"] = {
171009,
274576,
274582,
274664,
},
["燃烧领域"] = {
171011,
171012,
1297064,
},
["活跃生长"] = {
171013,
},
["Wrecked Hotrod State"] = {
171015,
},
["强力怒吼"] = {
235748,
270628,
377347,
392435,
416868,
416870,
},
["Flee Cleanup"] = {
171035,
},
["钢铁战吼"] = {
171036,
173042,
173238,
},
["阴燃冲锋"] = {
171037,
171038,
},
["清场弹幕"] = {
171039,
},
["穿透猛刺"] = {
171047,
},
["Update Phase Shift and Interactions"] = {
171048,
240879,
240882,
264261,
},
["Pet Battles - Blessed Hammer"] = {
171050,
},
["噬体虚空"] = {
1228179,
1228184,
1267105,
1267111,
},
["升温"] = {
200981,
},
["熵能护盾"] = {
430125,
450628,
},
["蛇形烟火"] = {
171100,
171101,
},
["强化复活战斗宠物"] = {
171081,
},
["融合虚空"] = {
1247018,
},
["Clear"] = {
171097,
174178,
180956,
180971,
180972,
180973,
180974,
},
["黑焰"] = {
171103,
},
["Reverse Cast Copy Threat List to Target"] = {
171108,
233140,
},
["Item - Shaman WoD PvP Elemental 2P Bonus"] = {
171109,
},
["Garrison - Attack - Shadowmoon - Summon Circle Beam"] = {
171113,
174808,
},
["Ogre Traps Sound"] = {
171119,
},
["Add Attack Aura"] = {
171120,
},
["Item - Shaman WoD PvP Enhancement 4P Bonus"] = {
171121,
},
["Item - Priest WoD PvP Discipline 2P Bonus"] = {
171124,
},
["至戈尔隆德的飞行路线"] = {
171127,
},
["Duna & Haephest Conversation"] = {
171128,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Despawn (cosmetic)"] = {
171129,
},
["锯齿长矛"] = {
171132,
},
["元素焊接"] = {
171133,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Spawn In"] = {
171137,
},
["暗影封印"] = {
171140,
},
["Item - Priest WoD PvP Discipline 4P Bonus"] = {
171141,
},
["Item - Priest WoD PvP Holy4P Bonus"] = {
171142,
},
["虚无天幕"] = {
171143,
171145,
},
["Item - Priest WoD PvP Shadow 2P Bonus"] = {
171146,
},
["Garrison - Attack - Shadowmoon - Void attacking Structure"] = {
171147,
},
["Item - Priest WoD PvP Shadow 4P Bonus"] = {
171151,
},
["Item - Priest WoD PvP Holy 2P Bonus"] = {
171158,
},
["召唤维尔顿·巴罗夫和农民"] = {
171160,
},
["拾取中"] = {
171161,
},
["神圣专注"] = {
171162,
},
["Item - Mage WoD PvP Fire 4P Bonus"] = {
171169,
},
["纵火者"] = {
171170,
},
["献祭余烬"] = {
171179,
},
["解毒剂"] = {
171173,
438357,
441887,
},
["溜溜的焰火"] = {
171184,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Controller"] = {
171188,
},
["Garrison - Attack - Shadowmoon - Summon Circle - Despawn Nearby Nodes"] = {
171190,
},
["剧毒泥菌被挤压"] = {
171191,
},
["追随者：缚魂者图拉妮"] = {
171192,
},
["Engineering TP Aura - Flavor - Player Left Elodor"] = {
171195,
},
["恶毒诅咒"] = {
171197,
171486,
},
["追随者：艾达·晨光"] = {
171202,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Spawn Aura"] = {
171203,
},
["装箱"] = {
171209,
},
["追随者：防御者艾萝娜"] = {
171221,
},
["传送门效果：破碎码头，部落"] = {
171229,
},
["Summon Kenos - Mid Point Cosmetics"] = {
171230,
},
["Garrison - Shadowmoon - Spawn Skeleton 1"] = {
171235,
},
["追随者：阿姆"] = {
171244,
},
["隐形卷轴"] = {
255878,
},
["城镇传送卷轴"] = {
270819,
299697,
299699,
302809,
302810,
},
["传送门效果：破碎滩头，联盟"] = {
171248,
},
["Garrison - Attack - Shadowmoon - Summon Building Damaged Tracker"] = {
171251,
},
["Launch Daily Max-Level Choice"] = {
171252,
172141,
},
["Tracking Quest - Frostfire Bloodmaul Compound"] = {
171254,
171312,
},
["Tracking Quest - Shadowmoon Darktide Roost"] = {
171255,
171318,
},
["发射选择：霜火血槌对影月双头飞龙"] = {
171257,
},
["强效上光精华"] = {
171287,
},
["Tracking Quest - Frostfire Iron Siegeworks"] = {
171294,
171313,
},
["Tracking Quest - Frostfire Magnarok"] = {
171295,
171314,
},
["Tracking Quest - Shadowmoon Sanctum of Othaar"] = {
171296,
171319,
},
["Tracking Quest - Gorgrond Primal Forest"] = {
171297,
171315,
},
["Tracking Quest - Nagrand Broken Precipice"] = {
171298,
171316,
},
["Tracking Quest - Nagrand Sunspring Watchpost"] = {
171299,
171317,
},
["Tracking Quest - Spires Mushroom Swamp"] = {
171300,
171320,
},
["Tracking Quest - Spires Shadowmoon Cliffs"] = {
171301,
171321,
},
["Tracking Quest - Spires Upper Skettis"] = {
171302,
171322,
},
["Tracking Quest - (GROUP) Gorgrond Blackrock Foundry"] = {
171303,
171308,
},
["Tracking Quest - (GROUP) Nagrand Ring of Blood"] = {
171304,
171309,
},
["Tracking Quest - (GROUP) Talador Shattrath City, West"] = {
171305,
171310,
},
["Tracking Quest - (PVP) Ashran"] = {
171306,
171311,
},
["Tracking Quest - Talador Shattrath City, East"] = {
171307,
171323,
},
["Kenos Summon - Cosmetic Vortex"] = {
171330,
},
["Cosmetic - Kenos Summon - MRN"] = {
171337,
},
["呼叫苦工"] = {
171338,
},
["多头蛇蛋"] = {
171339,
265554,
},
["摧毁陷阱"] = {
171340,
},
["扭曲现实"] = {
304241,
},
["反噬"] = {
303168,
303644,
1225095,
1225097,
1225105,
1225108,
1225141,
1241316,
1313819,
},
["Instance Bootstrapper"] = {
171344,
},
["Item - Mage WoD PvP Arcane 2P Bonus"] = {
171349,
},
["Item - Mage WoD PvP Arcane 4P Bonus"] = {
171351,
},
["无情铁锤"] = {
171353,
299438,
314611,
},
["Kimzee's Flying Machine - Cured Infected"] = {
171357,
},
["Generic - Anim Replacement Set (Run/Sprint --> Roll)"] = {
171358,
},
["碎裂猛咬"] = {
171359,
171371,
387049,
},
["Kimzee's Flying Machine - Cured Infected 2"] = {
171360,
},
["Garrison - Attack - Shadowmoon - Summon Circle Controller Beam"] = {
171365,
},
["奥术牢笼"] = {
229150,
398947,
1237728,
},
["代替发光的炉石"] = {
171367,
},
["Item - Warlock WoD PvP Affliction 2P Bonus"] = {
171377,
},
["Item - Warlock WoD PvP Affliction 4P Bonus"] = {
171379,
},
["恶魔增效"] = {
171380,
253430,
},
["Item - Shaman WoD PvP Restoration 2P Bonus"] = {
171381,
},
["灵魂活力"] = {
171382,
},
["Item - Warlock WoD PvP Destruction 2P Bonus"] = {
171383,
},
["摧毁绳子"] = {
171387,
},
["踢飞魔荚人"] = {
171389,
174732,
},
["上蜡皮革"] = {
171391,
171713,
},
["Item - Warlock WoD PvP Demonology 2P Bonus"] = {
171393,
174610,
},
["绳索尖刺"] = {
171395,
},
["恶魔坚韧"] = {
171397,
386617,
},
["困住自己"] = {
171399,
181963,
182255,
},
["召唤绳索尖刺"] = {
171403,
},
["Item - Warlock WoD PvP Demonology 2P Bonus (Low HP Buff)"] = {
171404,
},
["撼地猛击"] = {
171410,
180868,
393406,
393419,
393420,
393436,
393437,
393472,
394765,
394770,
413387,
456942,
460102,
},
["Item - Druid WoD PvP Guardian 2P Bonus"] = {
171408,
},
["打断正在引导法术的玩家"] = {
171413,
},
["诡雷"] = {
171415,
171416,
171417,
171423,
171424,
171426,
171428,
},
["Destroy Rope Cosmetic"] = {
171419,
},
["齿轮机油炸鱼排"] = {
171421,
},
["Item - Paladin WoD PvP Protection 4P Bonus"] = {
171427,
},
["Item - WoD PvP Set Bonus Tank PBAOE Target Finder"] = {
171431,
},
["迦罗娜传送离开"] = {
171435,
},
["糖衣炮弹"] = {
171437,
278578,
},
["卡拉迪奥斯之风"] = {
171441,
},
["Item - Monk WoD PvP Brewmaster 4P Bonus"] = {
171445,
},
["Sea Mine Visual"] = {
171447,
},
["高爆手雷"] = {
171448,
172620,
172666,
177123,
177124,
178296,
178297,
178298,
},
["Flying Machine Dismount - Rivett"] = {
171450,
},
["Lumber Mill/ Sparring Arena Choice - Choice Change"] = {
171453,
171870,
},
["Cosmetic - Throw Spear"] = {
171455,
183940,
},
["Item - Death Knight WoD PvP Blood 4P Bonus"] = {
171456,
},
["阿曼苏尔之眼"] = {
206508,
206509,
206978,
209107,
227081,
227302,
227304,
227310,
227323,
227378,
227425,
227426,
227428,
227429,
227430,
227433,
227489,
227494,
227495,
227634,
227694,
227695,
227696,
227698,
227699,
227700,
227701,
227702,
227703,
227704,
227751,
227752,
227753,
227754,
227755,
227756,
227758,
227759,
227760,
232278,
232751,
232818,
232820,
232821,
232822,
232833,
232848,
232850,
232851,
232853,
},
["邪能冲锋"] = {
171459,
171461,
219294,
235920,
},
["召唤地精"] = {
171464,
269584,
},
["裂骨飞幕"] = {
171467,
171468,
171469,
},
["Flying Machine Dismount - Kimzee"] = {
171472,
},
["伐木回炉大师"] = {
171474,
},
["Item - Hunter WoD PvP Beast Mastery 4P Bonus"] = {
171478,
171481,
171482,
171483,
171484,
174519,
174520,
},
["Item - Druid WoD PvP Guardian 4P Bonus"] = {
171489,
},
["阳炎射线"] = {
171490,
},
["[UNUSED] Logging Relearn Trigger"] = {
171492,
},
["Flying Machine Dismount - Rescue 1"] = {
171493,
},
["Item - Druid WoD PvP Guardian 4P Bonus Heal Driver"] = {
171494,
},
["Flying Machine Dismount - Rescue 2"] = {
171495,
},
["Solar Infusion Beam w/ Target State"] = {
171497,
},
["Play Client-Side Scene: Bony Xuk vs. Magnaron"] = {
171501,
},
["爬梯子"] = {
171502,
1263385,
1263386,
},
["Pirate Hat Visual"] = {
171506,
},
["Tracking Quest - Garrison Attack - See the Closed Chest (Complete Quest)"] = {
171508,
},
["Tracking Quest - Garrison Attack - See the Closed Chest (Clear Quest)"] = {
171510,
},
["Complete Quest - Where There Is Smoke..."] = {
171511,
},
["Summon Luma"] = {
171512,
},
["感染巨口"] = {
171526,
},
["酸液池"] = {
171530,
},
["Gate Teleport 01"] = {
171534,
},
["Gate Teleport 02"] = {
171535,
},
["月光淋漓"] = {
171536,
171540,
171542,
171576,
171577,
171578,
171584,
171585,
171586,
172403,
},
["Cancel Summon Dummy Aura"] = {
171538,
},
["团结就是力量"] = {
171543,
171545,
},
["蓟尾草果实"] = {
171548,
},
["已砸碎双头飞龙的蛋"] = {
171550,
},
["弹簧尖刺陷阱"] = {
171572,
},
["投掷巨大的弹药箱"] = {
171580,
},
["Kimzee Spawn"] = {
171587,
},
["召唤精灵龙飞往场景"] = {
171589,
},
["新月之轮"] = {
171591,
401122,
},
["召唤嬉笑掠食者飞往场景"] = {
171593,
},
["移除飞行机器"] = {
171594,
},
["到影月谷的传送门"] = {
171595,
},
["到霜火岭的传送门"] = {
171596,
},
["到阿兰卡峰林的传送门"] = {
171597,
1277390,
},
["Warm Up Gorgrond Scenario"] = {
171598,
},
["虹吸仪式"] = {
171601,
171611,
171679,
171680,
171681,
171682,
171683,
171684,
171685,
383113,
},
["快速拆解标记"] = {
171603,
},
["音效"] = {
171608,
},
["戈尔隆德大决战"] = {
171610,
172526,
172535,
176740,
176741,
176743,
},
["恐怖之魂"] = {
171612,
171666,
171669,
171672,
171673,
171674,
171675,
171676,
171677,
171678,
},
["Cosmetic - Dead Bird"] = {
171639,
},
["50 Aura Win Spell"] = {
171643,
},
["25 Aura Win Spell"] = {
171644,
},
["10 Aura Win Spell"] = {
171645,
},
["钢铁火炮废料"] = {
171650,
},
["选择追随者：游侠切尔"] = {
171655,
},
["选择追随者：初级技师安德伦"] = {
171656,
},
["选择追随者：守备官欧纳拉"] = {
171657,
},
["Choose Follower: Abandon Quest"] = {
171661,
178302,
},
["Choose Follower: Finalize Choice"] = {
171662,
178301,
},
["生成火炮废料"] = {
171663,
171667,
171670,
},
["钢铁火炮废料弹"] = {
171665,
171668,
171671,
},
["PRINT ALL INCOMING SPELLS"] = {
171687,
},
["真钢锭"] = {
171690,
171718,
},
["强效真钢之魂"] = {
171709,
},
["强效钢铸之魂"] = {
171711,
},
["Zone Aura - Test Aura"] = {
171724,
},
["Apexis Turret Exit Spell"] = {
171726,
},
["Ping Primary Pylon"] = {
171729,
},
["Ping Secondary Pylon"] = {
171730,
},
["Ping Tertiary Pylon"] = {
171731,
},
["召唤阿姆"] = {
171734,
},
["垃圾投掷"] = {
171739,
219146,
},
["Cancel Hookshot Bait Aura"] = {
171741,
},
["追随者：纳特帕格"] = {
171742,
},
["Lost Spirit Visual"] = {
171748,
},
["击碎黑暗之石"] = {
171749,
},
["黑暗之石回馈"] = {
171750,
},
["憎恨裂片"] = {
171751,
171762,
171763,
},
["虚空仪式"] = {
171754,
274215,
287788,
309697,
422265,
458180,
1214720,
1227312,
1227313,
},
["[DND] Seal"] = {
171765,
},
["Flying State Check Aura"] = {
171766,
},
["阅读"] = {
427693,
172524,
180437,
228937,
240226,
243876,
243878,
243880,
243930,
243936,
243947,
243954,
245653,
290602,
290603,
310659,
312393,
317901,
352486,
356716,
371883,
376362,
377712,
389743,
395613,
396727,
426210,
1228282,
1254495,
1255692,
1303861,
},
["加入仪式"] = {
171770,
},
["洛尔丹级别查看器"] = {
171778,
},
["预存投影"] = {
171785,
},
["剧毒吐息"] = {
171786,
171790,
171904,
174990,
174992,
},
["Stun Stored Projection"] = {
171789,
},
["Trail Visibility 01"] = {
171797,
},
["Trail Visibility 02"] = {
171798,
},
["Trail Visibility 03"] = {
171800,
},
["Trail Visibility 04"] = {
171801,
},
["Trail Visibility 05"] = {
171802,
},
["落日雕文"] = {
171803,
182158,
},
["集合！"] = {
171853,
171855,
177847,
177848,
299254,
},
["Demonspeaker Visual"] = {
171854,
},
["正在摧毁补给"] = {
171860,
},
["干涉"] = {
171864,
248518,
},
["接力跳"] = {
171874,
171875,
},
["Create Shipment - Blacksmithing - Intro Quest"] = {
171885,
173056,
},
["Force LOD low"] = {
171887,
},
["切割网"] = {
171892,
},
["Big Frostfire Gun Kill Credit"] = {
171895,
},
["召唤尼莎飞往狂怒裂隙"] = {
171896,
171898,
},
["建造要塞"] = {
171903,
171910,
171976,
171977,
316229,
},
["升级要塞"] = {
171905,
171913,
},
["Temporal Anomaly FX"] = {
171925,
},
["碎手陷阱"] = {
171927,
171931,
171932,
171994,
},
["切骨利斧"] = {
171928,
},
["学习图纸"] = {
171939,
171940,
171954,
171955,
333263,
333378,
333380,
333383,
335616,
},
["完成建造"] = {
171944,
172384,
172385,
243007,
243008,
243009,
},
["血肉撕扯"] = {
171946,
177066,
1233453,
},
["Garrison - Attack - Terrified Townie1 - Self"] = {
171947,
},
["制造物品 - 锻造"] = {
171949,
},
["操作钢铁攻城车"] = {
171956,
},
["制造物品 - 锻造 - 物品"] = {
171959,
173066,
},
["召唤列兵特里斯坦"] = {
171960,
},
["魔法羽毛"] = {
171962,
171980,
171981,
313898,
},
["获得物资"] = {
171964,
171965,
219962,
},
["晶化骤死"] = {
171969,
},
["获得追随者"] = {
171971,
171972,
171978,
171979,
192385,
192386,
},
["托瓦斯的水晶之刃"] = {
171973,
},
["Taxi: Shadowmoon Garrison to Ashran Staging Area"] = {
171974,
},
["解爆"] = {
171983,
},
["引导奥能"] = {
171984,
204625,
366750,
},
["吞噬双头飞龙"] = {
171985,
171986,
171988,
},
["拿着药水"] = {
171987,
333186,
1232222,
},
["Rylak Egg Bloody Explosion (Green, target Object)"] = {
171995,
},
["Large Rylak Egg Bloody Explosion (Green, target Object)"] = {
171996,
},
["Enslaver Spawn Cosmetics"] = {
172016,
},
["针尾毒素"] = {
172019,
},
["绽放玫瑰"] = {
172045,
},
["拿着面包篮"] = {
172032,
},
["Have Not completed Quest 34355 Invisiblity 25"] = {
172036,
},
["攀爬绳"] = {
172037,
191253,
291202,
},
["Luchador Costume"] = {
172039,
},
["正在摧毁传送门"] = {
172041,
184693,
200598,
},
["白骨穿刺"] = {
172042,
},
["最终一击"] = {
172046,
328927,
},
["魅紫幻影"] = {
172048,
},
["桑托之阳"] = {
172050,
},
["夜魔"] = {
172051,
},
["白色猫头鹰"] = {
172054,
},
["Have Not completed Quest 34355 See Invisible 25"] = {
172055,
},
["直拳"] = {
172057,
172614,
},
["召唤复生的白骨"] = {
172059,
},
["携带断剑"] = {
172063,
},
["召唤钢铁伏击者"] = {
172064,
172065,
},
["携带滚烫的剑"] = {
172067,
},
["无形寄生蟹"] = {
172709,
173250,
178901,
},
["携带新剑"] = {
172072,
},
["Have completed Quest 34355 Invisiblity 26"] = {
172076,
},
["召唤夜影幽灵"] = {
172079,
},
["Have completed Quest 34355 See Invisible 26"] = {
172080,
},
["窃取的思想"] = {
172084,
},
["储存的思维"] = {
172089,
},
["现实气泡"] = {
172090,
},
["Cancel Aura 172076"] = {
172091,
},
["Play Quest Intro"] = {
172095,
},
["Advance Scenario"] = {
172103,
},
["重构"] = {
172116,
172126,
361300,
361938,
1260918,
},
["甜腻的熏香"] = {
172117,
},
["靠着铲子"] = {
172121,
},
["Laughing Skull Mask Visual"] = {
172123,
295918,
},
["召唤岗哨"] = {
172124,
},
["绳结"] = {
172125,
},
["我受到攻击了！"] = {
172134,
},
["破坏魔"] = {
172143,
172144,
242811,
},
["召唤虚空碎片"] = {
172151,
},
["不稳定的虚空传送门"] = {
172152,
},
["幽灵"] = {
172153,
290506,
},
["展示第一条线索"] = {
172154,
},
["展示第二条线索"] = {
172155,
},
["Friends w/in 10yd Salute"] = {
172156,
},
["Time-Lost Ghost Visual"] = {
172157,
},
["唤醒死者"] = {
172158,
266167,
},
["Temporal Juxtaposition - OnAbandon"] = {
172180,
},
["纳卡达的特殊技巧"] = {
172183,
},
["测试对象"] = {
172184,
192478,
},
["提供帮助……"] = {
172258,
},
["安苏之眼"] = {
172668,
179202,
181492,
181496,
185128,
},
["炽天使"] = {
172320,
172321,
},
["向下传送"] = {
172323,
},
["Botani Nature Cosmetic Channel"] = {
172325,
},
["Set Self to Normal Phase"] = {
172329,
},
["货箱爆炸"] = {
172331,
},
["追随者：肉弹"] = {
172335,
232004,
330698,
},
["狂怒之风"] = {
172336,
228887,
},
["召唤狂怒之风"] = {
172341,
},
["操作钢铁炮台"] = {
172342,
},
["展示第三条线索"] = {
172344,
},
["操作钢铁之星"] = {
172348,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Horde 02"] = {
172353,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Alliance 02"] = {
172354,
},
["重生的远古白骨"] = {
172355,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Alliance 02"] = {
172356,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Horde 02"] = {
172358,
},
["展示第四条线索"] = {
172363,
},
["Gorgrond - Arena Treasure Barrier - Open Method and Validate"] = {
172364,
},
["锯齿劈砍"] = {
172366,
218506,
308891,
450176,
451246,
},
["Call of the Raven Mother - Complete Event"] = {
172367,
},
["放弃“鸦母的召唤”"] = {
172369,
},
["法网恢恢！"] = {
172370,
172372,
},
["断筋猛咬"] = {
172374,
},
["Call of the Raven Mother - Summon"] = {
172375,
},
["窒息蒸汽"] = {
387582,
387584,
},
["召唤SH-33p"] = {
172381,
},
["追随者：阿布加尔"] = {
172392,
},
["携带弹药"] = {
172396,
172469,
172581,
462521,
},
["丢下弹药"] = {
172407,
},
["Void Shadowy State"] = {
172408,
413720,
},
["Ping Rider"] = {
172409,
},
["粉碎水晶"] = {
172411,
},
["崩塌虚空"] = {
244789,
448403,
1263530,
1263531,
1263534,
},
["Intro Effect 1"] = {
172422,
},
["Force Send Event 1.0"] = {
172423,
},
["Well-Rested Tracking Aura"] = {
172424,
},
["精神饱满"] = {
172425,
222116,
230390,
},
["飞行点：霜火要塞到阿什兰集结地"] = {
172428,
},
["Intro Effect 2"] = {
172430,
},
["Force Send Event 2.0"] = {
172431,
},
["飞行点：影月要塞至霜火岭的血槌炉渣矿井"] = {
172432,
},
["Force Send Event 3"] = {
172433,
},
["Intro Effect 3"] = {
172434,
},
["Intro Effect 4"] = {
172439,
},
["Force Send Event 4"] = {
172440,
},
["Intro Effect 5"] = {
172441,
},
["Force Send Event 5"] = {
172442,
},
["Intro Effect 6"] = {
172443,
},
["Force Send Event 6"] = {
172444,
},
["Tent Visual"] = {
172446,
172462,
172463,
172464,
172465,
172467,
172468,
172470,
172471,
172472,
172473,
172476,
172478,
172480,
172484,
172487,
172488,
172489,
172490,
172491,
172492,
172493,
172494,
},
["破魔者冰霜引导"] = {
172448,
},
["鬼魅嚎叫"] = {
172449,
172451,
172453,
174555,
},
["破魔者火焰引导"] = {
172455,
},
["Cosmetic Void Whirl"] = {
172456,
},
["首席萨满头饰"] = {
172459,
},
["上古巢穴守卫"] = {
172460,
},
["Reshad Tracking"] = {
172461,
},
["古代霜狼巨牙"] = {
172466,
},
["传送至图书馆"] = {
172475,
},
["瑞沙德开始黑锋"] = {
172481,
},
["追随者：考尔曼"] = {
172483,
345915,
345962,
},
["点燃训练手册"] = {
172496,
},
["可以看到凯诺兹真正的形态"] = {
172506,
},
["咩羊爆炸"] = {
172525,
},
["General Trigger 55"] = {
172530,
253734,
},
["丢下手册"] = {
172531,
172532,
},
["Force general trigger 55"] = {
172533,
},
["抗菌绷带"] = {
172539,
},
["Nat Pagle Spawn Controller Aura"] = {
172552,
},
["利爪之王的愤怒"] = {
172553,
},
["抱着小猫"] = {
172554,
},
["哈利路亚！"] = {
172566,
},
["Cancel Nat Pagle Spawn Controller Aura"] = {
172569,
},
["幽灵松露"] = {
172571,
},
["束缚旋风"] = {
172576,
172577,
172578,
172579,
},
["鬣蜥人风味地洞"] = {
172580,
},
["烤鸡计时器"] = {
172584,
},
["抱着毛绒雷象"] = {
172587,
},
["召唤列兵重蹄"] = {
172590,
},
["大力横扫"] = {
172602,
172615,
},
["熔火之触"] = {
244072,
244084,
244086,
244095,
249119,
249241,
},
["Spawn Good Guys"] = {
172617,
},
["Luchador Achievement Tracker"] = {
172621,
185307,
},
["油脂瓶"] = {
172625,
172628,
172629,
172649,
},
["赞美圣光"] = {
172626,
173487,
},
["神圣屏障"] = {
172627,
216023,
249365,
262248,
281780,
369031,
400608,
428691,
441897,
},
["被击倒"] = {
172631,
282514,
296829,
378118,
451306,
471265,
471269,
1293353,
},
["Sethekk Hollow: Summon Kurekk Guardian"] = {
172633,
},
["Sethekk Hollow: Kurekk Guardian"] = {
172634,
},
["锯齿荆棘"] = {
172635,
},
["腻滑油脂"] = {
172636,
},
["Attachment Point Axis Check State"] = {
172637,
},
["召唤努波顿"] = {
172647,
},
["穿刺利爪"] = {
172650,
321099,
},
["锯齿之锋"] = {
172657,
192315,
298739,
298756,
313673,
344312,
},
["Start Intro Conversation"] = {
172658,
},
["Garrison - Attack - Ogre Spawn in, Pre-"] = {
172663,
},
["破魔者邪能引导"] = {
172664,
},
["Garrison - Attack - Ogre Spawn in"] = {
172671,
},
["触发神器"] = {
172674,
},
["恶魔强化"] = {
172681,
},
["Start Post-Trash Convo"] = {
172686,
},
["不羁冲锋"] = {
172690,
},
["Kurekk Guardian: Nest Lines Controller"] = {
172699,
},
["纳特的“无鱼可逃”鱼饵"] = {
172700,
},
["战锤飞掷"] = {
172703,
},
["能源储备"] = {
172707,
},
["剧毒喷射"] = {
202411,
1264303,
},
["追随者：佩妮·殴底"] = {
172735,
},
["原始复仇"] = {
172739,
172740,
210318,
},
["肢体撕裂者"] = {
172744,
172754,
},
["\"Let the Hunt Begin\" - Personal Phase Pre-Load"] = {
172745,
},
["佩佩"] = {
172762,
179795,
188244,
188245,
188246,
188247,
192473,
221341,
241731,
275094,
275443,
303586,
316936,
433945,
433973,
433977,
438544,
},
["唤醒蜘蛛"] = {
172776,
},
["饮料"] = {
454702,
454703,
454704,
},
["Primal Channeling"] = {
172789,
},
["填满仪式力量计量表"] = {
172790,
},
["仪式力量计量表"] = {
172791,
},
["Aftermath Aura - Applause Trigger"] = {
172792,
},
["Channeling on Boss"] = {
172793,
},
["Garrison - Attack - Ambient Light - Iron Horde"] = {
172794,
},
["Garrison - Attack - Ambient Light - Shadow Council"] = {
172796,
},
["Garrison - Attack - Ambient Light - Shadowmoon"] = {
172797,
},
["Kurekk Guardian: Quest Accept Trigger"] = {
172798,
},
["Cosmetic Green Fire - JSB"] = {
172804,
},
["旋转雕像"] = {
172805,
179469,
180514,
},
["追随者：格林"] = {
172808,
},
["点燃篝火"] = {
174723,
198513,
},
["冷却光环"] = {
172811,
},
["竞速弯道"] = {
172820,
},
["竞速速度"] = {
172822,
},
["蛛网冲击"] = {
172828,
172832,
172850,
372124,
372129,
385083,
},
["控制钢铁军用发射器"] = {
172831,
},
["Create Shipment - Alchemy - Intro Quest"] = {
172833,
173063,
},
["Create Shipment - Enchanting - Intro Quest"] = {
172834,
173064,
},
["Create Shipment - Engineering - Intro Quest"] = {
172835,
173062,
},
["Create Shipment - Inscription - Intro Quest"] = {
172836,
173060,
},
["Create Shipment - Jewelcrafting - Intro Quest"] = {
172837,
173059,
},
["Create Shipment - Leatherworking - Intro Quest"] = {
172838,
173058,
},
["Create Shipment - Tailoring - Intro Quest"] = {
172839,
173057,
},
["制造物品 - 炼金 - 物品"] = {
172840,
173067,
},
["制造物品 - 附魔 - 物品"] = {
172841,
173065,
},
["制造物品 - 工程学 - 物品"] = {
172842,
173072,
},
["制造物品 - 铭文 - 物品"] = {
172843,
173071,
},
["制造物品 - 珠宝加工 - 物品"] = {
172844,
173070,
},
["制造物品 - 制皮 - 物品"] = {
172845,
173069,
},
["制造物品 - 裁缝 - 物品"] = {
172846,
173068,
},
["蓝色能量"] = {
172848,
},
["\"The Eldest\" - Personal Phase Pre-Load"] = {
172849,
},
["顺劈"] = {
172851,
189534,
191597,
191652,
1250077,
1312445,
1312461,
1312462,
1312482,
1325705,
},
["Create Shipment - Alchemy"] = {
172853,
},
["Create Shipment - Enchanting"] = {
172854,
},
["Create Shipment - Engineering"] = {
172855,
},
["Create Shipment - Inscription"] = {
172856,
},
["Create Shipment - Jewelcrafting"] = {
172857,
},
["Create Shipment - Leatherworking"] = {
172858,
},
["Create Shipment - Tailoring"] = {
172859,
},
["Chest Summon Effect"] = {
172861,
172934,
},
["原兽神器"] = {
172862,
172875,
173905,
},
["弹药车"] = {
172863,
172867,
},
["惬意营火"] = {
172868,
},
["颤抖"] = {
172871,
},
["冲刺猛击"] = {
172885,
172889,
1258449,
1258450,
1258451,
},
["追随者：艾苏克之魂"] = {
172894,
},
["魔能散射：邪能"] = {
172915,
},
["Summon NPCs"] = {
172900,
},
["幼蛛群袭"] = {
172902,
172905,
},
["Grappling Hook Visual"] = {
172909,
181178,
182959,
183002,
215221,
218237,
221043,
324311,
347372,
352420,
404211,
413686,
414439,
441190,
441735,
470171,
1241670,
},
["感染爆炸"] = {
309403,
},
["追随者：游侠艾达妮"] = {
172916,
},
["召唤加兹鲁维"] = {
172926,
296876,
297516,
299856,
},
["召唤NPC"] = {
172927,
204701,
209283,
210441,
210620,
212664,
217285,
316409,
339110,
340044,
},
["Add Incense - First"] = {
172930,
},
["Spirit Channel"] = {
172932,
},
["召唤游侠艾达妮"] = {
172933,
},
["LeCraft Enchant Visual Test"] = {
172938,
},
["灭世咆哮"] = {
172942,
},
["野蛮激励"] = {
172943,
},
["引爆钢铁手雷"] = {
172944,
},
["要看一下书吗？"] = {
172946,
},
["钢铁手雷"] = {
172948,
172949,
172951,
172955,
},
["投掷破门斩斧"] = {
172952,
172953,
172961,
},
["Add Blessed Water - First"] = {
172954,
},
["瓶子追踪"] = {
172956,
},
["夺走他们的一切"] = {
172957,
},
["水果追踪"] = {
172958,
},
["宝石追踪"] = {
172959,
},
["箱子追踪"] = {
172960,
},
["破门斩斧"] = {
172963,
},
["Add Feathers - First"] = {
172985,
},
["Visual Test Spell [Internal Only]"] = {
172988,
},
["Add Scroll - First"] = {
172991,
},
["应急步枪射击"] = {
172992,
},
["火枪冲击"] = {
172995,
189011,
189021,
},
["喝啤酒"] = {
172996,
174780,
174781,
175197,
271692,
271693,
403452,
436802,
1232892,
},
["禁忌魔典"] = {
172997,
},
["绊网"] = {
172999,
173007,
231539,
231540,
231553,
},
["General Trigger 50"] = {
173004,
217356,
},
["召唤奥比"] = {
173012,
173013,
},
["Zealot Ritual Channel"] = {
173019,
},
["Summon Zealot 1"] = {
173030,
},
["Summon Zealot 2"] = {
173031,
},
["Summon Zealot 3"] = {
173036,
},
["Summon Zealot 4"] = {
173038,
},
["地面标记"] = {
173048,
173073,
},
["缠绕藤蔓"] = {
173050,
284458,
284476,
362183,
387038,
},
["吸入熏香"] = {
173053,
},
["闪电之杖和漩涡"] = {
173074,
},
["锁链旋风"] = {
173075,
173105,
173108,
},
["勇冠三军"] = {
173091,
177188,
},
["徘徊的艾格文精华"] = {
173101,
},
["魔法食物"] = {
173110,
},
["召唤虚空头狼"] = {
173119,
},
["冰霜风暴"] = {
239450,
327325,
327326,
327338,
363544,
},
["震天撼地"] = {
173128,
},
["猫头鹰传送"] = {
173136,
},
["发芽"] = {
173138,
173146,
173152,
210861,
210866,
212174,
388796,
388797,
388798,
388799,
419710,
419759,
1256732,
1256759,
},
["Teleport to Ashran - Alliance"] = {
173140,
},
["Sethe: Quest Accept"] = {
173141,
},
["Teleport to Ashran - Horde"] = {
173143,
},
["新生藤蔓"] = {
173159,
},
["传送门效果：塔拉多"] = {
173162,
},
["裂体利爪"] = {
173173,
},
["追随者：本杰明·吉布"] = {
173193,
},
["Red Zangar State"] = {
173194,
},
["召唤本杰明·吉布"] = {
173199,
},
["解救平民"] = {
173200,
},
["燃烧镜像"] = {
173217,
173218,
},
["炽热跳跃"] = {
173221,
},
["实验型武器"] = {
173223,
173224,
},
["Prototype Weapon Visual"] = {
173225,
},
["火刃水晶"] = {
173226,
},
["Taxi: Shadowmoon Garrison to Pinchwhistle Gearworks, Spires"] = {
173227,
},
["野蛮顺劈"] = {
173237,
174491,
},
["痛苦重击"] = {
173240,
221139,
339975,
},
["召唤无形寄生蟹"] = {
173242,
},
["砸！我砸！"] = {
173243,
},
["脓疮爆裂"] = {
173247,
173249,
173252,
},
["Kill Credit to Player Only"] = {
173248,
291630,
298975,
324926,
326565,
328769,
335529,
335983,
337373,
340504,
342715,
342723,
343077,
344507,
344510,
344992,
345047,
345220,
346810,
346814,
346915,
346916,
346919,
346920,
346921,
346922,
346923,
346924,
346925,
346926,
346927,
346928,
346929,
346930,
346931,
348955,
394358,
},
["Taxi: Frostfire Garrison to Pinchwhistle Gearworks, Spires"] = {
173251,
},
["转瞬即逝"] = {
173256,
203468,
354489,
354610,
},
["邪恶命令"] = {
316941,
},
["Ashran Taxi Path"] = {
173259,
},
["失修"] = {
173261,
},
["丛林的命运"] = {
173262,
173263,
173298,
},
["瘆人嚎叫"] = {
207865,
},
["传送至阿什兰"] = {
173268,
176807,
176809,
},
["野蛮切割"] = {
173269,
173270,
173271,
214430,
},
["脊骨碎片"] = {
173275,
173276,
173277,
173278,
},
["召唤不稳定的软泥怪"] = {
173282,
},
["全息影像能量"] = {
173283,
},
["Hemet's Heartseeker (DND)"] = {
173286,
},
["赫米特的觅心者"] = {
173288,
},
["被变形的哨兵"] = {
173305,
},
["倒钩长矛"] = {
173307,
},
["血环之印"] = {
173321,
173322,
},
["锯齿蒺藜"] = {
173324,
173325,
173336,
1272289,
1272299,
1272346,
1289621,
},
["炮击"] = {
173327,
173332,
173334,
182093,
182280,
},
["放置魔法食物"] = {
173333,
},
["静电之地"] = {
173341,
258231,
},
["制造胜利者的礼物"] = {
173348,
},
["奔腾践踏"] = {
173350,
173351,
173352,
173384,
},
["Overhead Smash Ping"] = {
173361,
},
["Garrison - Add Vignette Icon - Enemy Invader"] = {
173364,
},
["准备缴械"] = {
173366,
},
["Pet Toy - Fetch Ball - Has Ball (Rubber Duck)"] = {
173369,
},
["Pet Toy - Fetch Ball (Rubber Duck) - Change Action Trigger"] = {
173371,
},
["野蛮鞭笞"] = {
173374,
173375,
173376,
},
["撕裂噬咬"] = {
173378,
220222,
263900,
265536,
285874,
285875,
365336,
366275,
375475,
},
["Botani Water Cosmetic Channel"] = {
173380,
},
["Sethe: Quest Complete"] = {
173381,
},
["End Flavor Conversation Bunny"] = {
173382,
},
["Pet Toy - Fetch Ball - Has Ball (Football)"] = {
173385,
},
["Pet Toy - Fetch Ball (Football) - Change Action Trigger"] = {
173387,
},
["Start P2"] = {
173389,
},
["饥饿之痛"] = {
173391,
449751,
449754,
449757,
},
["凯诺兹之力"] = {
173392,
},
["Sethe: Quest Complete 02"] = {
173393,
},
["General Trigger 3 (Target Self and Summons)"] = {
173394,
},
["Pet Toy - Fetch Ball (Muloc Plush) - Change Action Trigger"] = {
173396,
},
["Pet Toy - Fetch Ball - Has Ball (Murloc Plush)"] = {
173399,
},
["赞加拉捷径"] = {
173402,
},
["Summon - Khadgar - Alliance - (After Telescope Interact)"] = {
173403,
},
["Test Spell For Bug"] = {
173405,
},
["Pet Toy - Fetch Ball - Has Ball (Bone)"] = {
173407,
},
["Pet Toy - Fetch Ball (Bone) - Change Action Trigger"] = {
173408,
},
["奥能狂欢"] = {
173410,
},
["Scroll Flip [Internal Only]"] = {
173413,
},
["制造破碎骨骼"] = {
173417,
173492,
},
["奥术回复"] = {
173422,
},
["持有神器"] = {
173423,
},
["热身"] = {
173425,
369512,
},
["快快快"] = {
173436,
195355,
213818,
},
["势不可挡飞弹"] = {
173442,
},
["Summon - Khadgar - Horde - (After Telescope Interact)"] = {
173443,
},
["Achievement Credit"] = {
173444,
173445,
173446,
173447,
173451,
261953,
261968,
296413,
298285,
328803,
392729,
1313428,
1313432,
},
["制造物品 - 货栈"] = {
173448,
174292,
174293,
174294,
174295,
174296,
174297,
174298,
174299,
174300,
174301,
175225,
175226,
175227,
175228,
175229,
175230,
175231,
175232,
175233,
175234,
175235,
180787,
180788,
},
["召唤托莫克"] = {
173449,
},
["保留托莫克"] = {
173450,
},
["Tormmok Tracking Quest"] = {
173452,
},
["血腥灌注"] = {
173453,
},
["Garrison - Attack - Shadow Council - Summon Circle Controller Beam"] = {
173456,
},
["Garrison - Attack - Shadow Council - Summoning Circle Controller"] = {
173457,
},
["Garrison - Attack - Shadow Council - Summoning Circle"] = {
173460,
},
["Standing in the Light [INTERNAL ONLY]"] = {
173462,
},
["Give Item - Wayfarer's Bonfire"] = {
173463,
},
["Cancel Light [INTERNAL ONLY]"] = {
173464,
},
["吸取仪式力量计量表"] = {
173465,
},
["Give Captain Brak Quest Credit"] = {
173466,
},
["仪式完成光环"] = {
173469,
},
["卡德加的光柱"] = {
173473,
174131,
174575,
},
["Garrison - Shadow Council - Spawn Demon"] = {
173475,
},
["Garrison - Attack - Shadow Council - Summoning Circle Spawn Aura"] = {
173476,
},
["取消光柱"] = {
173478,
174587,
},
["Fail - Krika Says Timeout Failure Text"] = {
173483,
},
["降低仪式力量计量表"] = {
173486,
},
["食人魔大门激活"] = {
173493,
173504,
173550,
173554,
173806,
173809,
173811,
173815,
173817,
173819,
173821,
190372,
190375,
},
["Permanent Feign Death (Slump Anim Kit)"] = {
173495,
},
["骨科手术"] = {
173496,
},
["Ring Knockdown"] = {
173500,
174144,
},
["激活传送门"] = {
173503,
173553,
173797,
173808,
173816,
173820,
190374,
230119,
318094,
318095,
318096,
318097,
318098,
401144,
472482,
472486,
},
["Garrison - Attack - Shadow Council - Summon Circle Beam"] = {
173508,
},
["Facing Spell (1) - Unit Face A Unit"] = {
173509,
},
["Facing Spell (2) - Unit Face A Unit"] = {
173510,
},
["游荡之魂"] = {
173519,
},
["神圣恳求"] = {
415244,
},
["Target Tracking Aura"] = {
173523,
},
["召唤钢铁之星"] = {
173524,
173525,
283266,
},
["暗影观测"] = {
173528,
},
["Copy Threat List To Vehicle"] = {
173531,
},
["塔楼防护"] = {
173541,
},
["邪能燃烧弹"] = {
173546,
},
["决不后退！"] = {
173549,
},
["势不可挡之力"] = {
173560,
173564,
},
["超凡之盟"] = {
173562,
},
["有坚不摧之力"] = {
173567,
},
["装备头盔"] = {
173568,
272088,
},
["恶臭之球"] = {
173569,
173570,
173573,
},
["裂颅之击"] = {
173577,
269187,
269192,
},
["大规模袭击"] = {
173582,
292903,
320734,
347091,
},
["Travel to Pinchwhistle Gearworks, Spires"] = {
173589,
},
["鸦爪祭司的仪式"] = {
173594,
173610,
},
["邪能符文"] = {
173677,
173807,
177978,
227418,
},
["选择人类宿敌"] = {
173598,
},
["选择矮人宿敌"] = {
173599,
},
["选择侏儒宿敌"] = {
173600,
},
["选择暗夜精灵宿敌"] = {
173601,
},
["选择德莱尼宿敌"] = {
173602,
},
["选择狼人宿敌"] = {
173603,
},
["选择熊猫人宿敌"] = {
173605,
174263,
},
["Summon Master Script"] = {
173606,
},
["闪光射击"] = {
173607,
173608,
173609,
},
["扫清宿敌"] = {
173617,
173747,
174213,
},
["石柱"] = {
173619,
173621,
173622,
173744,
173787,
173792,
173840,
173926,
173929,
173931,
173933,
173946,
173972,
175052,
375968,
375990,
376014,
376015,
},
["宿敌烈焰"] = {
173620,
},
["Vivianne Tracking Quest"] = {
173624,
},
["Aeda Brightdawn Tracking Quest"] = {
173625,
},
["Talonpriest Ishaal Tracking Quest"] = {
173626,
},
["Delvar Ironfist Tracking Quest"] = {
173627,
},
["Defender Illona Tracking Quest"] = {
173628,
},
["召唤薇薇安"] = {
173630,
175951,
},
["召唤艾达·晨光"] = {
173631,
175949,
},
["召唤鸦爪祭司伊沙尔"] = {
173632,
},
["召唤德尔瓦·铁拳"] = {
173633,
175947,
},
["召唤防御者艾萝娜"] = {
173634,
175943,
},
["保留薇薇安"] = {
173635,
175952,
},
["保留艾达·晨光"] = {
173636,
175950,
},
["保留鸦爪祭司伊沙尔"] = {
173637,
},
["保留德尔瓦·铁拳"] = {
173638,
175948,
},
["保留防御者艾萝娜"] = {
173639,
175945,
},
["钻拳"] = {
173643,
},
["召唤猫头鹰同伴"] = {
173644,
},
["Ogre Waygate - Activation"] = {
173646,
},
["托莫克被击败"] = {
173649,
173656,
},
["防御者艾萝娜被击败"] = {
173657,
173662,
},
["德尔瓦·铁拳被击败"] = {
173658,
173664,
},
["鸦爪祭司伊沙尔被击败"] = {
173659,
173665,
},
["艾达·晨光被击败"] = {
173660,
173663,
},
["薇薇安被击败"] = {
173661,
173666,
},
["Kill Credit:Senior Peon II"] = {
173673,
},
["奥能之触"] = {
173679,
},
["Defense of Karabor - End Scene"] = {
173681,
},
["虫蛹"] = {
173684,
173696,
173715,
173733,
},
["瑟卡拉开始拉尔夏莱之死"] = {
173687,
},
["Defense of Karabor - Celebration Scene"] = {
173694,
},
["I Was Framed! Achievement Trigger"] = {
173698,
},
["Confirmation Credit Horde"] = {
173699,
},
["正在成长"] = {
173700,
},
["Lasso Too Far Effect"] = {
173701,
224787,
},
["缰绳断裂"] = {
173702,
224788,
},
["可怕的战旗"] = {
176314,
176316,
},
["Summon Scene - Chapter 09 Aftermath"] = {
173712,
},
["召唤科甘"] = {
173734,
},
["Cleanup Client Scene"] = {
173736,
},
["Mount Response"] = {
173738,
178824,
178825,
178826,
178827,
178829,
178830,
178831,
178832,
178833,
178834,
178835,
},
["Defense of Karabor - Celebration Conversation"] = {
173739,
},
["Talbuk Kill Credit"] = {
173745,
},
["超级武器"] = {
173748,
},
["K'ara's Triumph Visual - Fires"] = {
173752,
},
["引导虚空"] = {
1251403,
},
["Summon Aluneth Credit"] = {
173755,
},
["黑暗裂缝"] = {
249269,
254100,
},
["Summon Summoning Circle - N"] = {
173780,
174801,
},
["Summon Summoning Circle - E"] = {
173781,
174802,
},
["Summon Summoning Circle - S"] = {
173782,
174803,
},
["Summon Summoning Circle - W"] = {
173783,
174804,
},
["Garrison - Attack - Shadow Council - Summon Summoning Circle Parent"] = {
173784,
},
["桑克苏之怒"] = {
173822,
174727,
},
["Nemesis Total Quest Reset"] = {
173800,
},
["解救灵魂"] = {
173803,
182355,
327185,
331627,
341826,
342615,
363049,
363066,
364592,
392042,
412592,
413009,
413032,
},
["炽热劈砍"] = {
173829,
},
["燃烧之刃"] = {
241095,
},
["苹果"] = {
173844,
},
["Learn Garrison Blueprints level 1"] = {
173845,
},
["永恒燃烧"] = {
173855,
173860,
173863,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Low, Demonic"] = {
173858,
},
["Garrison - Event - Attack -  Building Burning - Cosmetic Med, Demonic"] = {
173859,
},
["破土之怒"] = {
173864,
173888,
174066,
174084,
174089,
},
["Katsou Spawn Cosmetics"] = {
173867,
174269,
},
["Intro Conversation (Ally)"] = {
173868,
},
["双牙"] = {
173869,
},
["烈焰箭雨"] = {
173870,
173871,
173873,
},
["符文水晶：邪焰"] = {
173875,
},
["撕碎利爪"] = {
173876,
174820,
184025,
185425,
194639,
258143,
304538,
1284583,
},
["炽燃冲锋"] = {
173884,
173889,
173890,
174259,
174261,
174264,
176359,
176360,
176386,
176387,
176391,
375431,
375436,
375439,
375447,
375455,
375465,
375486,
},
["Intro Conversation (Horde)"] = {
173887,
},
["Bashiok Visual"] = {
173899,
},
["不稳定的血球"] = {
173900,
},
["不稳定的血箭"] = {
173902,
174045,
},
["Summon Correct Conversation"] = {
173909,
},
["能量枯竭"] = {
173912,
425325,
1283554,
},
["Garrison - Attack - Shadow Council - Spawn In"] = {
173913,
},
["撼地符文"] = {
173917,
},
["符文水晶：烈焰"] = {
173925,
},
["反斥冲击"] = {
173927,
},
["迦罗娜的牢笼"] = {
173928,
},
["抛硬币"] = {
177475,
238566,
271784,
271785,
271796,
345055,
1217286,
},
["Garrison - Attack - ALL - Carrion Worm Skirt"] = {
173934,
},
["Khaano Mushroom Visuals"] = {
173936,
},
["Ogre Waygate Reset"] = {
173938,
},
["撼地"] = {
259598,
263845,
},
["笨重打击"] = {
173942,
173943,
173944,
},
["炫光冲击"] = {
173947,
173949,
173954,
174496,
174497,
174498,
},
["符文水晶：奥术"] = {
173960,
},
["制造人类之心"] = {
173961,
},
["物质传输"] = {
173962,
173963,
},
["剧毒瓶"] = {
173964,
},
["召唤鱼人"] = {
173966,
177765,
179587,
202718,
296391,
1292066,
1292068,
},
["范加尔诞生"] = {
173967,
},
["复苏圣光"] = {
173969,
},
["烈焰灌注！"] = {
173974,
173980,
},
["利奥拉被击败"] = {
173976,
173977,
},
["安苏之赐"] = {
173981,
},
["纳格兰野狼守护者"] = {
173983,
},
["找回被偷走的货物"] = {
173986,
},
["Leorajh Tracking Quest"] = {
173988,
},
["符文水晶：灵魂"] = {
174006,
},
["召唤利奥拉"] = {
173993,
},
["中立"] = {
236637,
244531,
},
["保持利奥拉"] = {
173995,
},
["制造暗夜精灵之心"] = {
173996,
},
["制造矮人之心"] = {
173997,
},
["制造侏儒之心"] = {
173998,
},
["制造德莱尼之心"] = {
173999,
},
["制造熊猫人之心"] = {
174000,
},
["制造狼人之心"] = {
174002,
},
["战歌怒吼"] = {
174007,
},
["穿刺匕首"] = {
174013,
},
["虚空裂片"] = {
250639,
254748,
467575,
},
["位移变形"] = {
174020,
174023,
},
["背叛的回响"] = {
174038,
174076,
},
["防御变形"] = {
174022,
},
["Rune of Displacement Base Visual"] = {
174026,
},
["Rune of Displacement Rune Visual"] = {
174033,
},
["召唤缚魂者艾德拉"] = {
174036,
},
["Clear Tormmok Tracking Quest"] = {
174042,
},
["Rune of Fortification Base Visual"] = {
174043,
},
["Rune of Replication Base Visual"] = {
174044,
},
["Clear Aeda Brightdawn Tracking Quest"] = {
174051,
},
["Clear Defender Illona Tracking Quest"] = {
174052,
},
["Clear Delvar Ironfist Tracking Quest"] = {
174053,
},
["Clear Leorajh Tracking Quest"] = {
174054,
},
["Clear Talonpriest Ishaal Tracking Quest"] = {
174055,
},
["Clear Vivianne Tracking Quest"] = {
174056,
},
["8.0 Islands - Questgiver - Royston - Generic Aid"] = {
174065,
},
["烧毁狼穴"] = {
174068,
},
["复制符文激活"] = {
174085,
},
["General Trigger 60"] = {
174086,
},
["Debug - Garrison - Attack - Traitorous Turncoat"] = {
174088,
},
["General Trigger 60 Vehicle"] = {
174090,
},
["General Trigger 70 Vehicle"] = {
174091,
},
["召唤托尔玛克"] = {
174093,
},
["Spawn Everything"] = {
174095,
178642,
},
["Wolf Kill Credit"] = {
174096,
174380,
174381,
174382,
174383,
174384,
174386,
},
["Riverbeast Kill Credit"] = {
174097,
},
["Elekk Kill Credit"] = {
174098,
},
["Boar Kill Credit"] = {
174099,
},
["Clefthoof Kill Credit"] = {
174100,
},
["点燃军营"] = {
174109,
},
["长肢"] = {
174110,
174111,
},
["Cosmetic Small Fireball"] = {
174115,
},
["鲜血射线"] = {
304591,
},
["召唤卡鲁"] = {
174120,
},
["Summon Windswept Ka'alu - Master"] = {
174121,
},
["点燃旅店"] = {
174122,
},
["UseKneeling"] = {
174127,
},
["Wave 1 Dialogue"] = {
174129,
},
["Ka'alu Success"] = {
174132,
},
["破胆耳语"] = {
174135,
},
["Garrison - Attack - Horde Infiltrator"] = {
174136,
178668,
},
["Wave 2 Dialogue"] = {
174138,
},
["Wave 3 Dialogue"] = {
174142,
},
["小火堆"] = {
174148,
},
["大火"] = {
174150,
},
["主宰怒吼"] = {
174162,
},
["Garrison - Attack - Mineral Thief"] = {
174175,
},
["声望检测"] = {
174179,
174180,
174181,
174182,
174187,
174199,
174200,
174201,
174202,
174203,
174224,
174225,
174227,
174228,
174229,
174230,
174231,
174232,
174233,
174234,
174235,
174236,
174237,
174238,
},
["托莫克技能：天神下凡"] = {
174189,
},
["Human Credit"] = {
174190,
},
["Dwarf Credit"] = {
174191,
},
["Night Elf Credit"] = {
174192,
},
["Gnome Credit"] = {
174193,
},
["Draenei Credit"] = {
174194,
},
["Worgen Credit"] = {
174195,
},
["Pandaren Credit"] = {
174196,
174284,
},
["辐射之握"] = {
174205,
174206,
174207,
},
["神圣突击"] = {
174214,
251521,
436054,
436056,
436057,
436060,
449190,
},
["Remove String_ID"] = {
174226,
},
["选择兽人宿敌"] = {
174255,
},
["选择被遗忘者宿敌"] = {
174256,
},
["选择牛头人宿敌"] = {
174257,
},
["选择巨魔宿敌"] = {
174258,
},
["选择血精灵宿敌"] = {
174260,
},
["选择地精宿敌"] = {
174262,
},
["Charge N 25yd"] = {
174270,
},
["Charge NE 25yd"] = {
174271,
},
["Charge NW 25yd"] = {
174272,
},
["闪电冲锋"] = {
174273,
174274,
174275,
174276,
174277,
},
["Orc Credit"] = {
174278,
},
["Forsaken Credit"] = {
174279,
},
["Troll Credit"] = {
174280,
},
["Tauren Credit"] = {
174281,
},
["Blood Elf Credit"] = {
174282,
},
["Goblin Credit"] = {
174283,
},
["制造兽人之心"] = {
174285,
},
["制造巨魔之心"] = {
174286,
},
["制造被遗忘者之心"] = {
174287,
},
["制造牛头人之心"] = {
174288,
},
["制造血精灵之心"] = {
174289,
},
["制造熊猫人心脏"] = {
174290,
},
["制造地精之心"] = {
174291,
},
["食谱：香烤大嘴鳗"] = {
174308,
},
["食谱：潜鱼浓汤"] = {
174309,
},
["食谱：千水鱼宴"] = {
174310,
},
["食谱：红肉盛宴"] = {
174311,
},
["食谱：黑石火腿"] = {
174312,
},
["食谱：黑石烤肉"] = {
174313,
},
["食谱：炖湖鲟"] = {
174314,
},
["食谱：板烧塔布羊"] = {
174315,
},
["食谱：霜冻炖菜"] = {
174316,
},
["食谱：塘鲈蛋糕"] = {
174317,
},
["食谱：炖淡水兽肉"] = {
174318,
},
["食谱：塘鲈大餐"] = {
174319,
},
["食谱：炸鱿鱼"] = {
174320,
},
["食谱：双头飞龙薄饼"] = {
174321,
},
["食谱：鱿鱼薄饼"] = {
174322,
},
["食谱：裂蹄牛肉香肠"] = {
174323,
},
["食谱：戈尔隆德杂烩"] = {
174324,
},
["食谱：清蒸蝎子"] = {
174325,
},
["食谱：大份雷象肉排"] = {
174326,
},
["食谱：塔拉多海陆大餐"] = {
174327,
},
["Great-Tusk Kill Credit"] = {
174335,
174336,
},
["Rakkiri Kill Credit"] = {
174337,
174338,
},
["Riplash Kill Credit"] = {
174339,
174340,
174341,
},
["Gezz'ran Kill Credit"] = {
174342,
174343,
174344,
174345,
},
["Bulbapore Kill Credit"] = {
174346,
174347,
174348,
174349,
},
["Ogre Kill Credit"] = {
174350,
174351,
174352,
174353,
174354,
174355,
},
["Roc Kill Credit"] = {
174356,
174357,
174358,
174359,
174360,
174361,
},
["Orc Kill Credit"] = {
174362,
174363,
174364,
174365,
174366,
174367,
},
["Moth Kill Credit"] = {
174368,
174369,
174370,
174371,
174372,
174373,
},
["Elemental Kill Credit"] = {
174374,
174375,
174376,
174377,
174378,
174379,
},
["已装备双手武器"] = {
174385,
},
["Worm Kill Credit"] = {
174387,
174388,
174389,
174390,
174391,
174392,
},
["吃苔藓"] = {
174393,
},
["吃蘑菇"] = {
174396,
},
["拾取武器"] = {
174397,
1242253,
},
["已装备盾牌"] = {
174398,
},
["激活哨兵"] = {
174400,
},
["盾牌投掷"] = {
174401,
174406,
238152,
238304,
1262504,
},
["邪能新星"] = {
192547,
},
["冰冻核心"] = {
189179,
190509,
196913,
1292228,
1293880,
},
["致命狙击"] = {
174410,
256037,
256038,
256039,
256044,
},
["神射手"] = {
174411,
218646,
218647,
218648,
272936,
272940,
},
["弹雨冰雹"] = {
174414,
184800,
184802,
184804,
},
["致残尖刺"] = {
174423,
},
["钢铁镣铐"] = {
174424,
174425,
292942,
346255,
346444,
346811,
346812,
347163,
},
["Missile FX [INTERNAL ONLY]"] = {
174426,
},
["激怒幼虫"] = {
174427,
},
["扭曲的现实"] = {
174430,
403900,
},
["虚空能量池"] = {
174435,
},
["凶猛重击"] = {
174439,
},
["黑手之印"] = {
174441,
174443,
174444,
},
["打脸"] = {
174467,
},
["切割者X-5023型"] = {
174501,
},
["LEAP协议"] = {
174502,
174504,
},
["真菌根茎"] = {
174523,
174526,
},
["Debug - Garrison - Attack - Cat Mark Red"] = {
174525,
},
["艾萝娜技能：远古列王守卫"] = {
174537,
},
["艾达技能：召唤地狱火"] = {
174550,
},
["德尔瓦技能：冰龙吐息"] = {
174553,
},
["摧毁战歌图腾"] = {
174554,
},
["薇薇安技能：流星"] = {
174557,
},
["伊沙尔技能：安魂仪式"] = {
174560,
},
["利奥拉技能：原始嗜血"] = {
174562,
},
["蘑菇绽放"] = {
174565,
178952,
},
["护甲修复"] = {
174566,
},
["慢着！"] = {
174567,
174568,
174571,
},
["狂切猛砍"] = {
174570,
},
["你死了"] = {
174577,
},
["World Broadcast Text Test"] = {
174582,
},
["Summon Porter"] = {
174583,
174603,
},
["召唤萨满图腾"] = {
174584,
174585,
},
["收割之镰"] = {
275355,
324424,
},
["Summon Beam Bunny"] = {
174588,
},
["尾部激光"] = {
174590,
174591,
},
["吃肋排"] = {
174594,
},
["吃鸡"] = {
174598,
174778,
197742,
243870,
370740,
403448,
},
["收割之刃"] = {
174599,
250951,
250953,
},
["Summon Crate"] = {
174602,
256909,
},
["Phantasmal Weapons Spawn"] = {
174605,
},
["盲眼白鱼"] = {
174613,
},
["A Worthy Vessel: Terokk Transforms"] = {
174616,
},
["追随者：希萨莉·黑鸦"] = {
174618,
},
["追随者：楚伦娜"] = {
174619,
},
["石化！"] = {
174624,
200434,
461897,
},
["悬槌篷车"] = {
174630,
176184,
},
["检查声望"] = {
174636,
174638,
174639,
174640,
174641,
174642,
174644,
174645,
174646,
174647,
174648,
174649,
174651,
174652,
174653,
174654,
174655,
174656,
174657,
174658,
174659,
174660,
174661,
174663,
174666,
174667,
174668,
174669,
174670,
174671,
174672,
174673,
174674,
174675,
174676,
174677,
174678,
174679,
174680,
174681,
174682,
174683,
174684,
174685,
174686,
174687,
174688,
174689,
174692,
174693,
174694,
174695,
174696,
174697,
174698,
174699,
174700,
174701,
174702,
174703,
},
["Invoke Yu'lon Visual"] = {
174691,
},
["Debug - Garrison - Spellbar - Test Walla"] = {
174705,
},
["玉珑的重生"] = {
174710,
},
["旋转利斧"] = {
174717,
174720,
264114,
264141,
266206,
1300768,
1301560,
},
["邪能炸弹"] = {
181753,
229618,
229619,
229620,
},
["丢下点燃的炸弹"] = {
174726,
},
["拿枪"] = {
174728,
},
["一袋点燃的炸弹"] = {
174731,
},
["打脸飞斧！"] = {
174734,
},
["真菌瘤"] = {
174735,
174739,
174741,
174742,
174743,
},
["回旋斧"] = {
174744,
174757,
},
["死亡束缚"] = {
174745,
174746,
174747,
174748,
},
["Azuka Boss Whisper"] = {
174751,
},
["笨重猛踢"] = {
174758,
198549,
},
["波卡尔的斧子"] = {
174759,
},
["传信号角"] = {
329686,
350199,
},
["Rylak Aura"] = {
174762,
174763,
},
["点燃信件"] = {
174765,
},
["萨格雷密信"] = {
174766,
},
["Coliseum Launcher"] = {
174767,
176148,
},
["召唤卷轴"] = {
174771,
174772,
},
["废气"] = {
174774,
468713,
1216987,
},
["腐烂呕吐"] = {
326175,
326177,
338679,
338706,
339347,
},
["Send Local Event 42929 to Headhunter"] = {
174783,
},
["Coliseum Debug"] = {
174789,
},
["Raider Sack Cosmetic"] = {
174799,
},
["Garrison - Attack - Shadowmoon - Summon Summoning Circle Parent"] = {
174800,
},
["战利品爆炸"] = {
174805,
},
["虚空斥力"] = {
1281383,
},
["Garrison - Attack - Shadowmoon- Summoning Circle Spawn Aura"] = {
174813,
},
["Garrison - Attack - Shadowmoon- Summoning Circle"] = {
174814,
},
["Viperlash Vignette Conversation"] = {
174815,
},
["Garrison - Attack - Shadow Council - Summon Circle - Despawn Nearby Nodes"] = {
174818,
},
["卡诺的头盔"] = {
174819,
},
["水下攻击"] = {
174836,
},
["Death Checker"] = {
174846,
},
["Abandon \"Salvaging the Situation\""] = {
174851,
},
["砸蛋"] = {
174866,
174870,
175060,
},
["正携带矿石"] = {
174871,
450692,
},
["Finalize Buildings"] = {
174881,
174882,
},
["托莫克特技：武器大师"] = {
174886,
},
["艾萝娜特技：指引之光"] = {
174887,
},
["艾达特技：召唤仪式"] = {
174889,
},
["你被传送了"] = {
174890,
},
["威布森，攻击！"] = {
174891,
},
["躲在威布森身后"] = {
174895,
},
["威布森之怒"] = {
174899,
},
["不稳定的炉渣地雷"] = {
174900,
174901,
174902,
174903,
174911,
175199,
},
["德尔瓦特技：黑锋之门"] = {
174904,
},
["Coliseum Faction Override"] = {
174906,
},
["加尔鲁什的镣铐"] = {
174907,
},
["薇薇安特技：传送门：要塞"] = {
174909,
},
["召唤酸脊啃噬者"] = {
174912,
174929,
},
["战歌圣物"] = {
174913,
},
["杀戮命令：威布森"] = {
174915,
},
["战歌遗骸"] = {
174918,
},
["Garrison - Attack - Intro Sound - Terrified Townie, Alliance Male"] = {
174919,
},
["失窃的德莱尼书典"] = {
174920,
},
["狼崽遗骸"] = {
174922,
},
["带关节的骨头"] = {
174924,
},
["伊沙尔特技：渡鸦信使"] = {
174927,
},
["Impaling Throw Extra Missile"] = {
174933,
},
["土堆"] = {
174942,
},
["召唤战歌遗骸"] = {
174946,
},
["邪能强化"] = {
180785,
181831,
183783,
183900,
183903,
183906,
193744,
220095,
230217,
235186,
239495,
245642,
251467,
362994,
},
["召唤狼崽遗骸"] = {
174948,
},
["召唤带关节的骨头"] = {
174949,
},
["震地者的咆哮"] = {
174954,
},
["Garrison - Attack - Intro Sound - Shadowmoon Summoner"] = {
174960,
},
["Garrison - Attack - Intro Sound - Horde Opportunist"] = {
174963,
},
["利奥拉特技：风语者"] = {
174965,
},
["Unused"] = {
174966,
302140,
429884,
429886,
},
["胜者通告"] = {
174969,
},
["纳格兰：联盟飞行点"] = {
174970,
},
["纳格兰：部落飞行点"] = {
174972,
},
["追随者：艾克诺·钢铁使者"] = {
174973,
},
["追随者：鸦爪祭司伊沙尔"] = {
174975,
},
["强取豪夺"] = {
174983,
},
["追随者：火车王里诺艾"] = {
174984,
},
["托莫克的剑"] = {
174985,
175019,
},
["蜂群重击"] = {
174989,
},
["追随者：利爪卫士库雷克"] = {
174991,
},
["召唤沼叶钉刺者"] = {
174993,
},
["你失败了"] = {
174995,
},
["Tank Healing"] = {
175000,
},
["失控的蔓生植物"] = {
175002,
175031,
175038,
},
["追随者：德尔瓦·铁拳"] = {
175015,
176224,
},
["追随者：利奥拉"] = {
175017,
},
["夺回"] = {
175024,
412642,
},
["追随者：兹里阿克"] = {
175025,
},
["奥术召唤"] = {
175028,
175029,
390233,
},
["Legendary Test Spell [INTERNAL ONLY]"] = {
175030,
},
["攻城模式"] = {
175032,
271223,
},
["拾取炸药"] = {
175039,
175040,
175041,
},
["战争之矛岗哨至暴风之盾堡垒"] = {
175042,
177801,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Shadowmoon"] = {
175053,
},
["角斗场冠军"] = {
175059,
176747,
},
["精细剁斩"] = {
175064,
175066,
175067,
175068,
},
["狂舞！"] = {
175065,
},
["Tick"] = {
175069,
},
["鬣蜥人啮咬者"] = {
175075,
},
["啮咬者遁地"] = {
175082,
},
["活体炉渣"] = {
175088,
175089,
175091,
},
["Update Resources on Apply"] = {
175090,
},
["指挥官的战旗"] = {
175092,
175095,
},
["奖励"] = {
175093,
175094,
178365,
178366,
351903,
461316,
},
["铜头铁臂"] = {
175097,
},
["亵渎之血"] = {
175098,
175101,
},
["淤血打击"] = {
175105,
},
["珍藏炸弹"] = {
175109,
175137,
182438,
182453,
182699,
},
["拿着麻袋"] = {
175121,
175394,
255711,
},
["骑乘小戈隆"] = {
175125,
},
["角斗场禁区"] = {
175126,
},
["Start P2 (Damaged Floor)"] = {
175127,
},
["蜂群飞弹"] = {
175130,
175131,
175133,
175138,
182439,
182440,
182454,
182456,
},
["爆炸软泥"] = {
175140,
175141,
},
["When All Is Aligned - See Quest Invis 5"] = {
175143,
},
["刀刃碾压者"] = {
175147,
175148,
175149,
175150,
},
["锯齿狂乱"] = {
175153,
},
["狼群盟约"] = {
175154,
},
["Ready 2HL"] = {
175155,
},
["痛苦挤压"] = {
175156,
},
["暴风之盾堡垒至战争之矛岗哨"] = {
175157,
177799,
},
["Outcasts Exalted Quest Launch"] = {
175159,
},
["Outcasts Exalted Quest Pusher"] = {
175160,
},
["岩石冲击"] = {
213110,
252131,
1229341,
1230480,
},
["幻象：拉格纳罗斯的怒焰"] = {
175165,
},
["喂食时间！"] = {
175169,
175170,
175171,
175172,
},
["虚空力场"] = {
1235726,
},
["平台的毁灭"] = {
175178,
178300,
},
["酸性地面"] = {
175179,
},
["玛尔拉德消失"] = {
175180,
},
["Forcecast Summon Ore Protector - Ashran"] = {
175185,
},
["Destruction of the Terraces - cancel scene"] = {
175198,
178295,
},
["Garrison - Standard Bearer - Horde - Summon Shieldman"] = {
175200,
},
["Garrison - Standard Bearer - Horde - Summon Shieldmaiden"] = {
175202,
},
["浸毒匕首"] = {
277989,
},
["Garrison - Standard Bearer - Alliance (self)"] = {
175237,
},
["Garrison - Standard Bearer - Alliance"] = {
175238,
},
["Set Health (Random 65%-85%)"] = {
175248,
244972,
},
["强袭"] = {
175250,
},
["重压之下"] = {
175256,
},
["成年鬣蜥人遁地"] = {
175258,
},
["Forcecast Summon Fireweed Herb Protector - Ashran"] = {
175277,
},
["Forcecast Summon Frostweed Herb Protector - Ashran"] = {
175278,
},
["Forcecast Summon Talador Orchid Herb Protector - Ashran"] = {
175280,
},
["Forcecast Summon Gorgond Flytrap Herb Protector - Ashran"] = {
175281,
},
["Forcecast Summon Starflower Herb Protector - Ashran"] = {
175282,
},
["Forcecast Summon Nagrand Arrowbloom Herb Protector - Ashran"] = {
175284,
},
["携带炉渣箱"] = {
175285,
},
["虚空护甲"] = {
175286,
},
["Sean Whitesea Conversation"] = {
175288,
},
["投掷炉渣箱"] = {
175290,
},
["Darkness Falls: Instantly Despawn Personal Phase"] = {
175298,
},
["Dark Side of the Moon: Instantly Despawn Personal Phase"] = {
175304,
},
["Splash"] = {
175310,
},
["碧蓝风暴"] = {
175318,
},
["克罗莫格之怒"] = {
175330,
175331,
},
["火箭音效"] = {
175333,
},
["血腥重击"] = {
175335,
178820,
},
["\"Seeking the Truth\" - spawn check"] = {
175357,
},
["The Talon King: Bonus Objective Blocker Aura"] = {
175361,
},
["桑克苏"] = {
175364,
},
["尖牙"] = {
175372,
},
["除尸者"] = {
175373,
},
["Bodyguard Visual"] = {
175374,
175375,
175376,
175380,
175382,
175383,
175384,
175385,
},
["Ready 1H"] = {
175387,
},
["海洋塔罗牌"] = {
175389,
},
["蔑笑塔罗牌"] = {
175390,
},
["Tracking Quest - See Rexxar Quest Giver 002 (Complete Quest)"] = {
175391,
},
["狂野塔罗牌"] = {
175392,
},
["Tracking Quest - See Rexxar Quest Giver 002 (Clear Quest)"] = {
175393,
},
["In Balcony B"] = {
175398,
},
["In Balcony A"] = {
175399,
},
["钢铁虐待者"] = {
175400,
175401,
},
["克乌雷的祝福"] = {
175409,
},
["炽光能量"] = {
175410,
175412,
},
["Akatha Cosmetics"] = {
175413,
},
["快挖！"] = {
175415,
},
["聪明的伪装"] = {
175416,
175819,
},
["炽燃之风"] = {
175421,
175423,
175424,
},
["No Resurrect Aura"] = {
175422,
},
["撼地者"] = {
175428,
257747,
},
["卡拉的祝福"] = {
175431,
175432,
},
["Clear No Resurrect Aura"] = {
175440,
},
["粉碎之握"] = {
175443,
175444,
175452,
204643,
204644,
204645,
204646,
204649,
204650,
204651,
258149,
258151,
258152,
},
["德欧里的祝福"] = {
175446,
175448,
175449,
},
["碾骨者"] = {
175453,
175454,
204892,
204903,
},
["致敬"] = {
175455,
191515,
191516,
220291,
220293,
220525,
220526,
223475,
251372,
279852,
279853,
279858,
279859,
279860,
279861,
279862,
279863,
279864,
279865,
279866,
377006,
1293465,
1300043,
1300054,
},
["火力全开！"] = {
175459,
},
["奴隶帮手"] = {
175460,
},
["嗜虐切割"] = {
175461,
},
["嗜虐狂乱"] = {
175463,
},
["抚摸"] = {
175466,
175469,
224326,
255537,
261363,
277560,
293081,
312368,
321337,
327075,
333610,
333902,
337459,
339596,
340628,
346145,
358343,
358349,
358354,
358355,
358646,
359138,
366286,
366763,
366812,
366979,
367319,
373227,
375502,
381914,
382575,
382727,
383177,
383712,
384569,
384984,
386060,
389154,
389957,
390584,
391472,
391971,
392904,
394200,
405390,
406024,
410732,
427686,
428973,
431876,
438995,
456849,
457673,
457698,
467800,
470334,
473259,
473314,
1213580,
1223682,
1236883,
1242794,
1259154,
1260584,
1263138,
1270728,
1276762,
1291365,
1292019,
1313809,
},
["取回圣物"] = {
175470,
},
["邪火箭"] = {
228930,
},
["邪火之雨"] = {
344546,
1294884,
1294896,
},
["战斗指挥"] = {
175482,
175485,
},
["攻击白鬼"] = {
175491,
175505,
},
["附近的白鬼"] = {
175492,
175504,
},
["Magnarok Kill Credit"] = {
175493,
175580,
177658,
},
["Teleport to Coliseum Start"] = {
175494,
},
["扭曲烈焰"] = {
175501,
},
["Cancel Invalid Auras"] = {
175496,
},
["A Worthy Vessel: Abandon"] = {
175508,
},
["指引之光"] = {
175511,
181198,
294216,
294371,
},
["挑选吞噬目标"] = {
175514,
},
["Player On Balcony A"] = {
175515,
},
["Player On Balcony B"] = {
175518,
},
["鱼人冲锋"] = {
175523,
179088,
},
["传送门：要塞"] = {
175522,
175525,
},
["Dummy Interact (Looting)"] = {
175534,
},
["初识要塞"] = {
175536,
},
["趴下！"] = {
175537,
175538,
175889,
175890,
},
["Firaga Kill Credit"] = {
175541,
},
["神圣干涉"] = {
175552,
175553,
175893,
348505,
},
["泰罗克之拥"] = {
175560,
175561,
175921,
},
["矛雨"] = {
175570,
175571,
175572,
175574,
184453,
184455,
184459,
},
["Fame Jets Visual"] = {
175575,
},
["已丢下火焰精华"] = {
175582,
},
["有生烈焰"] = {
175583,
},
["火焰精华丢下"] = {
175584,
},
["虚空召唤"] = {
201864,
248093,
251468,
251469,
261413,
276959,
306169,
306365,
307376,
429553,
1221391,
1221395,
1221396,
1228192,
1228325,
1234124,
1237761,
1237869,
1239412,
1239413,
1239415,
1244497,
1244498,
1244500,
1246134,
1246135,
1251409,
1255465,
1263867,
1263868,
1270923,
},
["Quest Invis 18"] = {
175591,
},
["议会补给：坚韧"] = {
175595,
175669,
},
["议会补给：速度"] = {
175596,
175667,
},
["议会补给：恢复"] = {
175597,
175662,
},
["吞噬飞跃"] = {
175598,
},
["动脉斩击"] = {
175611,
219182,
},
["点燃财物"] = {
175615,
},
["触手打击"] = {
245005,
},
["痛苦重伤"] = {
175624,
},
["激励战旗"] = {
176313,
176315,
},
["瓦解符文"] = {
1236583,
},
["让烈焰……净化一切？"] = {
175655,
},
["炉渣制造者"] = {
175659,
},
["拿着卷轴"] = {
175660,
213399,
263118,
310753,
328845,
341380,
},
["那完全没有必要"] = {
175661,
},
["议会补给"] = {
175663,
},
["打包爆裂矿石"] = {
175670,
},
["空袋子"] = {
175671,
},
["投掷爆裂矿石"] = {
175672,
},
["针尾虫群"] = {
175676,
175677,
},
["自然之令"] = {
175682,
},
["凶猛击退"] = {
175684,
},
["制动"] = {
175686,
},
["灵魂虚空"] = {
175698,
},
["化攻卸力"] = {
175697,
},
["攻城冲击"] = {
175703,
175704,
175705,
175706,
175709,
},
["窃取"] = {
175715,
182747,
},
["失窃"] = {
175716,
175717,
175718,
},
["血之潮"] = {
175721,
},
["霜狼"] = {
175725,
},
["圣骑士守护者"] = {
175733,
},
["刃牙虎人保镖"] = {
175735,
},
["轰鸣之锤"] = {
175737,
},
["嘲颅狂战士"] = {
175739,
},
["沙塔尔魔像"] = {
175741,
},
["Garrison - Standard Bearer - Set New Spot (Set Guards to Ignore Combat)"] = {
175746,
},
["锋利巨爪"] = {
175747,
},
["矿渣之息"] = {
175748,
},
["炽燃水晶"] = {
175750,
},
["双钳先生"] = {
175753,
},
["分配食物"] = {
175758,
175794,
},
["Garrison - Guard (Battle Standard)"] = {
175760,
},
["独眼魔之力"] = {
175766,
176029,
},
["巨石堆"] = {
175772,
176610,
},
["Ultra-refined Nutrient Sphere Cosmetic"] = {
175773,
},
["已显示宝石"] = {
175777,
175778,
},
["已显示宝箱"] = {
175782,
175783,
},
["残暴软泥"] = {
175786,
},
["巨人重击"] = {
175788,
175789,
232044,
450406,
468832,
},
["德拉诺迅捷药水"] = {
175853,
},
["解救鸦人劳工"] = {
175795,
},
["进食极其充分"] = {
175797,
},
["锤子"] = {
175798,
259728,
281796,
363352,
375560,
375562,
},
["残破石像"] = {
175803,
},
["神像"] = {
175805,
},
["项链"] = {
175807,
},
["饥饿践踏"] = {
175810,
},
["Sea Giant Temp FX"] = {
175813,
},
["德拉诺活力行动药水"] = {
175867,
299260,
},
["Feast (AI Cast)"] = {
175818,
},
["召唤锤子"] = {
175822,
},
["召唤残破石像"] = {
175823,
},
["召唤人偶"] = {
175824,
},
["召唤项链"] = {
175825,
},
["饥饿冲锋"] = {
175826,
175846,
215928,
215931,
266935,
304204,
304206,
318370,
318371,
354255,
354259,
465785,
465791,
467105,
467106,
},
["埃匹希斯能量"] = {
175838,
175843,
},
["在死心召唤戈鲁科尔"] = {
175852,
},
["马尔高克传送"] = {
175855,
},
["激荡熔岩"] = {
175883,
175886,
},
["德拉诺隐形药水"] = {
175865,
},
["德拉诺水下呼吸药剂"] = {
175866,
},
["纯粹怒火药水"] = {
175868,
},
["德拉诺水上行走药剂"] = {
175869,
},
["摧毁战利品"] = {
175884,
},
["漂浮衣"] = {
175885,
175908,
},
["跳入深坑"] = {
175888,
},
["Cosmetic - Sit and Cry Breakable"] = {
175902,
},
["炽热屠杀者"] = {
175905,
},
["马尔高克的耐心计"] = {
175907,
},
["Secret Meeting Conversation"] = {
175916,
},
["切割冲锋"] = {
175917,
175918,
175919,
175923,
},
["邪火陨石"] = {
175930,
176044,
176045,
176046,
},
["筋腱拉伤"] = {
175934,
175935,
},
["肌肉拉伤"] = {
175936,
175937,
},
["千钧一击"] = {
326316,
},
["Summon Nat Pagle - Draenor Fishing - Garrison Perk"] = {
175955,
},
["颤栗践踏"] = {
175956,
197816,
208730,
211186,
211190,
217733,
},
["Ping Summoner"] = {
175958,
240669,
249282,
273033,
316352,
},
["Hold Potion"] = {
175959,
},
["Cosmetic Axe Throw"] = {
175961,
175962,
},
["清除任务"] = {
175965,
175966,
175967,
175968,
175970,
175971,
175972,
225108,
225113,
233096,
284187,
311763,
323458,
378000,
409235,
1234949,
1248080,
},
["转化恶魔召唤"] = {
175989,
},
["大个子格鲁布的大杯啤酒"] = {
175990,
},
["死亡之嚎"] = {
175992,
},
["笨拙之力"] = {
175993,
},
["Frostfire Finale Cinematic"] = {
175994,
175995,
175996,
176929,
},
["Void Touched State"] = {
175999,
},
["Chain to Gronn Left Arm"] = {
176002,
},
["Cosmetic Axe Throw Kill"] = {
176007,
},
["岩浆之环"] = {
192571,
192631,
193353,
193354,
213212,
213216,
},
["三连击"] = {
176043,
466446,
466449,
466452,
466456,
},
["释放的疯狂"] = {
188571,
188578,
188605,
188612,
188619,
},
["Give Ketya Shrediron Quest Credit"] = {
176063,
},
["凤翼天翔"] = {
176066,
176086,
282039,
282043,
287163,
},
["回到过去：诅咒之地"] = {
176068,
},
["玩家生命值监视器"] = {
176073,
},
["追随者：黑暗游侠维罗娜拉"] = {
176075,
},
["被高塔法师锁定"] = {
176076,
},
["施放圣光闪现"] = {
176077,
},
["施放圣疗术"] = {
176078,
},
["意志摧毁者"] = {
176079,
},
["不死鸟之焰"] = {
176098,
},
["追随者：赫尔达·影刃"] = {
176101,
},
["锁定玛拉达尔"] = {
176102,
176103,
},
["Instructions"] = {
176104,
},
["变形：妖鬼"] = {
176110,
},
["恐惧之蹄"] = {
176118,
326400,
},
["刀刃乱舞"] = {
176120,
176122,
176135,
},
["冷固的熔渣"] = {
176141,
},
["元素杀戮"] = {
176143,
},
["勇者无敌"] = {
176153,
176154,
},
["Flag Players for Freebie Queue"] = {
176155,
},
["Tanaan Intro Finale Cinematic"] = {
176159,
177078,
177079,
},
["变形：猜疑之火"] = {
176161,
},
["Tower Mage Targeting Aura"] = {
176162,
},
["冰封之地"] = {
176163,
176165,
},
["远古符文"] = {
176164,
176216,
176229,
462413,
462414,
462417,
},
["Voidcaller Despawn"] = {
176167,
},
["猜疑之火"] = {
176175,
},
["Coliseum Kill Credit"] = {
176176,
176299,
},
["加摩尔的英雄气概"] = {
176197,
},
["复制米尔豪斯"] = {
176196,
},
["神奇的啤酒桶"] = {
176199,
176202,
176203,
176205,
176206,
176209,
},
["Quest Complete Fight/Kill/Salute"] = {
176200,
},
["召唤莫克"] = {
176201,
},
["冲刺翻滚"] = {
176210,
},
["Ice Shard Cosmetic Frozen Wind"] = {
176213,
},
["真厉害！"] = {
176214,
},
["踢篮子"] = {
176222,
},
["Send Loser Booby Prize"] = {
176223,
},
["Flag for Booby Prize"] = {
176226,
},
["重新振作"] = {
176234,
},
["Set Gladiator Triggers"] = {
176239,
},
["硬木之拳"] = {
176249,
},
["快速恢复"] = {
176253,
},
["大地爆发"] = {
176259,
178679,
178682,
},
["诺森德之风"] = {
204088,
},
["Shadow Wraith Visual"] = {
176272,
},
["虚空侵蚀"] = {
176277,
178801,
},
["活力之水"] = {
444127,
},
["艾维娜之羽"] = {
176286,
},
["膝盖射击"] = {
176284,
},
["Controller Bunny Area Trigger"] = {
176294,
},
["打开炸弹舱门！"] = {
176298,
},
["间歇泉喷发"] = {
176305,
176307,
176308,
176311,
176317,
},
["野性鞭笞"] = {
176309,
},
["潜入萨格雷"] = {
176319,
},
["Battle for Shattrath Cinematic"] = {
176320,
176321,
176323,
176880,
},
["食人魔笼子钥匙"] = {
176324,
},
["永恒契约"] = {
176325,
},
["目标光束"] = {
176329,
},
["制造小杯浊酒"] = {
176348,
},
["窒息粉尘"] = {
176354,
176355,
176368,
176370,
},
["小杯浊酒"] = {
176375,
},
["Foggy Noggin Brew (Consume Brew)"] = {
176376,
},
["油腻羊肉"] = {
176382,
176383,
176384,
},
["Bonus Objective Credit"] = {
176385,
176423,
176448,
176450,
},
["第二杯"] = {
176390,
},
["精美蓝金帐篷"] = {
176392,
},
["影焰之斧"] = {
176395,
176396,
},
["精美蓝紫帐篷"] = {
176397,
},
["尖刺项圈"] = {
176398,
176428,
},
["精美蓝绿帐篷"] = {
176399,
},
["铁皮帐篷"] = {
176401,
},
["流亡者帐篷"] = {
176402,
},
["钥匙环"] = {
176403,
176406,
},
["附魔师的帐篷"] = {
176404,
},
["蛮皮帐篷"] = {
176405,
},
["大法师的帐篷"] = {
176408,
},
["蛮兵帐篷"] = {
176409,
},
["坚固帐篷"] = {
176411,
},
["十字军帐篷"] = {
176412,
},
["血精灵帐篷"] = {
176413,
},
["高等精灵帐篷"] = {
176414,
},
["织亡者的小屋"] = {
176415,
},
["碎料小屋"] = {
176416,
},
["艾露恩居所"] = {
176417,
},
["奥格瑞玛安全屋"] = {
176418,
},
["简易帐篷"] = {
176420,
},
["恼人的毛绒帐篷"] = {
176421,
},
["华丽联盟帐篷"] = {
176422,
},
["华丽部落帐篷"] = {
176424,
},
["巫医的小屋"] = {
176425,
},
["流浪者的尖刺帐篷"] = {
176426,
},
["World - No Pants, no Belt, no shirt"] = {
176443,
},
["腐臭之爪"] = {
176451,
},
["Clear Mage Bonus Objective Auras"] = {
176452,
},
["Clear Bonus Priest Objective Credit"] = {
176453,
},
["扔苹果"] = {
277339,
1284615,
},
["奥术超新星"] = {
176465,
177569,
},
["奥术操纵"] = {
176466,
},
["Last Steps - Abandon"] = {
176477,
176478,
},
["炙阳牢笼"] = {
176479,
},
["Drafting Table Interact"] = {
176480,
176723,
},
["Facing Demons: Abandon"] = {
176481,
},
["尖刺网"] = {
176502,
},
["德拉诺贸易订单"] = {
176513,
},
["进入暗影"] = {
176522,
354530,
},
["Spawn Spell Flames"] = {
176520,
},
["来自阴影"] = {
193642,
320003,
358767,
},
["碾压突袭"] = {
176526,
176528,
278824,
278826,
},
["阴影之形"] = {
176536,
},
["收集计划"] = {
176531,
},
["萨格雷作战计划"] = {
176532,
},
["打开法典"] = {
176535,
},
["凝视范围指示器"] = {
176539,
},
["召唤钢铁部落伏击者"] = {
176547,
176557,
176558,
},
["Garrison - Invasion - Assign Score Credit - Bronze"] = {
176550,
},
["Garrison - Invasion - Assign Score Credit - Silver"] = {
176551,
},
["倒刺铁链"] = {
176552,
178045,
178046,
},
["Garrison - Invasion - Assign Score Credit - Gold"] = {
176553,
},
["Orc Male Spawn (Emerge)"] = {
176554,
176555,
},
["对你的赏金"] = {
176556,
},
["Summon Iron Horde Ambusher Prevention"] = {
176561,
},
["Spawn Smoke (Spirit Lion)"] = {
176563,
},
["追随者：米尔豪斯"] = {
176571,
},
["Cosmetic - Sit Chair Low (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
176572,
},
["Transition Visuals"] = {
176576,
176578,
176579,
176580,
176581,
176582,
176583,
176584,
},
["锻炉卫士"] = {
176588,
},
["钢铁碎片"] = {
176607,
},
["腐蚀碎片"] = {
176609,
},
["毒气喷孔"] = {
176611,
},
["圣洁新星"] = {
176667,
},
["硫酸池"] = {
176622,
176623,
},
["黑石喷火器"] = {
176632,
176653,
177381,
177627,
},
["无敌蛮力"] = {
176633,
},
["血肉撕裂者"] = {
176634,
176635,
},
["神圣冲锋"] = {
259772,
259773,
343064,
343065,
343079,
361395,
361402,
361407,
361413,
},
["暗袭"] = {
176643,
176645,
176661,
358696,
},
["锻炉的慰藉"] = {
176644,
},
["Push Corpse to Aftermath Phase"] = {
176650,
176651,
},
["调试"] = {
176654,
176656,
176657,
176658,
176771,
176772,
176774,
176775,
318134,
},
["召唤熔岩之怒"] = {
176664,
},
["挠痒图腾"] = {
176668,
},
["泰坦球"] = {
176674,
},
["恶魔之眼"] = {
176678,
},
["吸魂"] = {
176699,
176700,
178485,
},
["Summon Leorajh Actor"] = {
176682,
},
["大力践踏"] = {
176683,
336666,
336667,
336668,
336669,
},
["神圣重击"] = {
176689,
176694,
},
["神圣"] = {
176690,
197128,
199701,
222872,
223840,
226350,
226633,
},
["沙塔斯防御系统"] = {
176693,
176697,
},
["幽影箭"] = {
1237745,
1277360,
},
["Tier 1 Kill Credit"] = {
176698,
},
["右侧锁链"] = {
176703,
},
["左侧锁链"] = {
176705,
},
["高爆钢铁之星"] = {
176717,
177472,
},
["尖叫光环"] = {
176744,
},
["水晶"] = {
176751,
176752,
176754,
176757,
176769,
176770,
176861,
176862,
176863,
195987,
423967,
455225,
455226,
1243781,
1246077,
},
["碰撞！"] = {
176763,
},
["勇士之石"] = {
176764,
},
["不稳定爆炸！"] = {
176765,
},
["警告！"] = {
176781,
338151,
},
["生命能量"] = {
177479,
257673,
},
["救魂者"] = {
176787,
},
["新生能量"] = {
177480,
},
["觅食"] = {
176797,
},
["先祖祝福"] = {
176798,
},
["Quest Complete: 37318"] = {
176801,
},
["传送至阿什兰 - 部落"] = {
176802,
},
["Quest Accept: 37318"] = {
176808,
},
["戳刺"] = {
176821,
310063,
310072,
395021,
417930,
422595,
422668,
422669,
1222210,
},
["先祖的记忆"] = {
176832,
},
["Generic Play Temp Mono"] = {
176834,
},
["Fate of Karabor Music Timer"] = {
176835,
178705,
},
["没有战锤"] = {
176839,
},
["孢子"] = {
176847,
405648,
405649,
1294524,
},
["煞星重击"] = {
176851,
176852,
176854,
176855,
},
["亢奋"] = {
176853,
},
["畸形藤蔓"] = {
176856,
176857,
176858,
176860,
},
["完美防御"] = {
176869,
},
["展示第五条线索"] = {
176872,
},
["Garrison - Attack - Ambient Light - Ogres"] = {
176877,
},
["锁定伊瑞尔"] = {
176886,
},
["召唤尖刺"] = {
235342,
},
["法罗迪斯的日记"] = {
177080,
},
["督军的旗帜"] = {
176901,
},
["Decontamination Credit"] = {
176908,
},
["锯齿匕首"] = {
176916,
},
["冬幕节兽王达玛克"] = {
176919,
},
["冬幕节缚火者卡格拉兹"] = {
176920,
},
["圣诞版屠夫"] = {
176921,
},
["冬幕节指挥官萨贝克"] = {
176922,
},
["冬幕节耐奥祖"] = {
176923,
},
["冬幕节奥舍尔"] = {
176924,
},
["冬幕节戈洛克"] = {
176925,
},
["冬幕节缚魂者尼娅米"] = {
176926,
},
["肉弹"] = {
231702,
388575,
388584,
388971,
389273,
},
["米尔豪斯·法力风暴"] = {
220213,
},
["希萨莉·黑鸦"] = {
235500,
235501,
235502,
235503,
239109,
239110,
292100,
},
["裂骨"] = {
333630,
338846,
420051,
},
["Velen's Memorial [INTERNAL ONLY]"] = {
177037,
},
["凝视之眼"] = {
297314,
297316,
297811,
297843,
},
["Wives and Family [INTERNAL ONLY]"] = {
177058,
},
["Tier 3 Kill Credit"] = {
177069,
},
["倾倒炉渣"] = {
207934,
},
["匕首速投"] = {
177094,
},
["锻造大师的活力"] = {
177096,
},
["Special - Expansion Post-Launch Patch Quest Launch [DND] - JSB"] = {
177111,
},
["召唤野兽"] = {
177129,
177136,
178409,
261913,
261919,
270987,
},
["角斗士之跃"] = {
177148,
177149,
177151,
},
["轰鸣咆哮"] = {
177150,
},
["掠食者之迅捷"] = {
177153,
177156,
177162,
},
["大力猛踢！"] = {
177157,
},
["考洛克的恩惠"] = {
177164,
},
["扭刃"] = {
177165,
177167,
177465,
177473,
177547,
178795,
178796,
178797,
178798,
},
["投掷灭世者"] = {
177183,
177184,
177186,
},
["灭世者"] = {
177187,
370512,
},
["沙塔尔防御者"] = {
177195,
},
["Magma Elemental Spawn Cosmetic"] = {
177196,
178451,
},
["Taunt Flag Alliance"] = {
177200,
},
["Taunt Flag Horde"] = {
177201,
},
["Taunt Flag Warlord"] = {
177202,
},
["召唤蝙蝠伙伴"] = {
177204,
},
["制造过载的攻城车"] = {
177205,
},
["制造过载的攻城坦克"] = {
177208,
},
["虚空之路火焰"] = {
177211,
},
["烈焰之路"] = {
201909,
},
["奈瑟拉之光"] = {
177220,
184978,
},
["烈焰之路火焰"] = {
177245,
},
["Abandon Scenario Quest"] = {
177249,
},
["裂魂"] = {
203782,
203783,
206232,
208830,
220957,
221064,
221065,
223473,
224276,
227070,
227293,
227294,
234395,
241484,
263333,
},
["强化背刺"] = {
319949,
},
["永茂"] = {
392167,
1244286,
1244315,
1244331,
1244470,
},
["断肢刃"] = {
177577,
},
["水文碾压者10000型"] = {
177275,
177276,
177277,
},
["Spell 1"] = {
177294,
},
["Spell 2"] = {
177295,
},
["Spell 3"] = {
177296,
},
["Spell 5"] = {
177298,
},
["Spell 6"] = {
177299,
},
["Spell 7"] = {
177300,
},
["Ancestral Dialog Aura"] = {
177313,
},
["AoE - Dummy - 60"] = {
177316,
},
["Camera Shake - Large"] = {
201795,
201797,
},
["烈焰喷涌"] = {
177320,
},
["瀑布水雾"] = {
177321,
},
["TEST - DND"] = {
177322,
177323,
},
["Quest Complete - Ping Questgiver"] = {
177329,
},
["On Abandon \"On Ebon Wings\""] = {
177343,
},
["Award Loot - PvP - Skirmish - Winner"] = {
177346,
},
["Award Loot - PvP - Skirmish - Loser"] = {
177347,
},
["移除幻象"] = {
177355,
},
["黑石膛线"] = {
177364,
},
["Dessicus Spawn Visual"] = {
177372,
},
["Repair [DNT]"] = {
177373,
},
["Activate [DNT]"] = {
177382,
177383,
177384,
177385,
227105,
},
["Lower Crucible Ready [DNT]"] = {
177386,
177387,
},
["Blast Wave [DNT]"] = {
177388,
},
["Torment [DNT]"] = {
177389,
},
["收集神器"] = {
177393,
246734,
},
["Loading [DNT]"] = {
177397,
},
["[DO NOT LOCALIZE] Irrefutable Challenge Test"] = {
177398,
},
["Blade Fist Amputation"] = {
177400,
},
["[DO NOT LOCALIZE] Irrefutable Challenge Effect"] = {
177401,
},
["No Activation [DNT]"] = {
177408,
},
["Fire Pillar Yell 01"] = {
177411,
},
["Fire Pillar Yell 02"] = {
177412,
},
["Fire Pillar Yell 03"] = {
177413,
},
["Impale Yell"] = {
177414,
},
["Berserker Rush Yell"] = {
177415,
},
["_JKL Invisible test aura23"] = {
177418,
},
["渡鸦形态"] = {
177425,
187983,
229645,
},
["Contained [DNT]"] = {
177434,
178719,
178720,
178721,
178722,
178723,
178724,
178725,
178726,
178727,
178728,
378388,
},
["Garrison - Remove Follower on Patrol"] = {
177435,
},
["Is Sitting"] = {
177436,
},
["Darkscryer's Dome"] = {
177437,
},
["训练中的坐骑哨：塔布羊"] = {
177440,
},
["训练中的坐骑哨：裂蹄牛"] = {
177441,
},
["训练中的坐骑哨：野猪"] = {
177442,
},
["训练中的坐骑哨：淡水兽"] = {
177443,
},
["训练中的坐骑哨：雷象"] = {
177444,
},
["训练中的坐骑哨：狼"] = {
177445,
},
["召唤时间之沙"] = {
177447,
177448,
177463,
},
["Learn Blueprints - Max Level Cheat Only"] = {
177449,
},
["Cancel Birchus"] = {
177450,
},
["Max Level Cheater Realm Aura - ONLY MAX LEVEL BETA (JP3)"] = {
177451,
},
["Award Loot - PvP - Battleground - Loser - Silver"] = {
177453,
},
["在水下花园精灵中达到友善"] = {
177456,
},
["Kill Credit 1"] = {
177457,
},
["Garrison - Attack - Summon Wounded Defender Kill Credit"] = {
177464,
},
["Kill Credit 2"] = {
177468,
},
["Kill Credit 3"] = {
177469,
},
["别弄醒打瞌睡的桅船：打瞌睡的桅船守护者光环 - 成功"] = {
177471,
},
["治疗者"] = {
177474,
230325,
},
["Loading End [DNT]"] = {
177482,
},
["Garrison - Attack - Summon Hungry Goren Kill Credit"] = {
177486,
},
["破碎地板"] = {
177487,
},
["加克的水银酊剂"] = {
177488,
177821,
},
["Avatar of Terokk Visual"] = {
177490,
},
["贾鲁克的姜酒"] = {
177491,
177841,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Complete Quest)"] = {
177492,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Clear Quest)"] = {
177493,
},
["菲斯基的火酒"] = {
177495,
},
["格罗姆卡啜饮果酒"] = {
177496,
177836,
},
["Kill Credit: Use Banner"] = {
177498,
},
["Summon Qiana Moonshadow - Garrison Intro - Complete Delegating Draenor"] = {
177499,
},
["Kargath Bladefist Bonus Loot"] = {
177503,
},
["Butcher Bonus Loot"] = {
177504,
},
["Tectus Bonus Loot"] = {
177505,
},
["Brackenspore Bonus Loot"] = {
177506,
},
["Twin Ogron Bonus Loot"] = {
177507,
},
["Ko'ragh Bonus Loot"] = {
177508,
},
["Imperator Mar'gok Bonus Loot"] = {
177509,
},
["Gruul Bonus Loot"] = {
177510,
},
["Oregorger Bonus Loot"] = {
177511,
},
["Blast Furnace Bonus Loot"] = {
177512,
},
["Hans'gar & Franzok Bonus Loot"] = {
177513,
},
["Flamebender Ka'graz Bonus Loot"] = {
177515,
},
["Kromog Bonus Loot"] = {
177516,
},
["Beastlord Darmac Bonus Loot"] = {
177517,
},
["Operator Thogar Bonus Loot"] = {
177518,
},
["The Iron Maidens Bonus Loot"] = {
177519,
},
["Blackhand Bonus Loot"] = {
177520,
},
["Kargath Bladefist Bonus"] = {
177521,
},
["Butcher Bonus"] = {
177522,
},
["Tectus Bonus"] = {
177523,
},
["Brackenspore Bonus"] = {
177524,
},
["Twin Ogron Bonus"] = {
177525,
},
["Ko'ragh Bonus"] = {
177526,
},
["Imperator Mar'gok Bonus"] = {
177528,
},
["Gruul Bonus"] = {
177529,
},
["Oregorger Bonus"] = {
177530,
},
["Blast Furnace Bonus"] = {
177531,
},
["Hans'gar & Franzok Bonus"] = {
177533,
},
["Flamebender Ka'graz Bonus"] = {
177534,
},
["Kromog Bonus"] = {
177535,
},
["Beastlord Darmac Bonus"] = {
177536,
},
["Operator Thogar Bonus"] = {
177537,
},
["The Iron Maidens Bonus"] = {
177538,
},
["Blackhand Bonus"] = {
177539,
},
["别弄醒打瞌睡的桅船：召唤打瞌睡的桅船 - 成功"] = {
177540,
},
["雷象之威"] = {
177580,
},
["捕获复活的游魂"] = {
177583,
},
["被捕获的复活的游魂"] = {
177585,
},
["畏缩"] = {
177958,
229308,
262090,
265543,
292042,
310175,
330722,
365210,
381959,
442431,
460523,
1223432,
},
["Garrison - Attack - Flame Tank Spawn Sound"] = {
177588,
},
["Magma Channeling [INTERNAL ONLY]"] = {
177589,
},
["召唤寒冰碎片"] = {
177599,
},
["召唤便携式飞行器"] = {
177610,
177611,
},
["100X部落99货币上交"] = {
177612,
},
["取消时间炸弹"] = {
177624,
},
["召唤火焰喷射器"] = {
177628,
},
["开启单位框架"] = {
177629,
177630,
177631,
178310,
178311,
220669,
},
["白热烈焰喷射器"] = {
177636,
},
["Alpha"] = {
177646,
},
["法术8"] = {
177648,
},
["法术9"] = {
177649,
},
["冒泡苔藓"] = {
177653,
},
["Jump Down [DNT]"] = {
177662,
177663,
1241960,
},
["角斗士之力"] = {
177666,
},
["烟熏消毒"] = {
177670,
},
["Burn Tavern"] = {
177671,
},
["岩虫潜地"] = {
177694,
},
["Ga'nar Holds Skulls [INTERNAL ONLY]"] = {
177697,
},
["亲手击杀"] = {
177698,
185838,
194142,
207753,
285193,
},
["Alliance Charge"] = {
177701,
},
["Horde Charge"] = {
177702,
},
["治疗树木"] = {
177703,
},
["Garrison - Cosmetic - Human - Accessory"] = {
177706,
},
["Lord Blastington's Scope of Doom (DND)"] = {
177707,
},
["Mirror Scope (DND)"] = {
177708,
},
["高爆炉渣地雷"] = {
177710,
177712,
177727,
177729,
177817,
},
["Memory A"] = {
177715,
},
["Explosive Slag Mine Kill Credit"] = {
177716,
},
["法罗迪斯的引导"] = {
177720,
},
["没有破碎骨骼"] = {
177721,
},
["魔化之水"] = {
177722,
298347,
299068,
299069,
299272,
},
["Memory A: Triggered Scene"] = {
177723,
},
["Durotan's Discarded Axe [INTERNAL ONLY]"] = {
177724,
},
["Debug - Garrison - Push Advert - Tour Guide"] = {
177726,
},
["Memory B"] = {
177728,
},
["动荡之水"] = {
177732,
177733,
},
["Doug Test - Script"] = {
177747,
},
["耐久度损失减免（荣耀之路）"] = {
177748,
},
["Awbee's Player Ping"] = {
177753,
},
["召唤法罗迪斯"] = {
177755,
178100,
},
["Give Iyu Quest Credit"] = {
177758,
},
["Ga'nar's Discarded Axe [INTERNAL ONLY]"] = {
177770,
},
["Farondis/Idri Guardian Aura"] = {
177771,
},
["Defense [DNT]"] = {
177773,
177774,
},
["竞技场清道夫"] = {
177776,
},
["Cancel Ga'nar Invisibility [INTERNAL ONLY]"] = {
177786,
},
["Open Fur Shipment NPC L1"] = {
177787,
},
["召唤妖花种子"] = {
177788,
},
["Memory C"] = {
177789,
},
["Memory D"] = {
177798,
},
["Arena Sweeper Impact"] = {
177802,
},
["Open Fur Shipment NPC L2"] = {
177808,
},
["Open Leather Shipment NPC L2"] = {
177809,
},
["Open Meat Shipment NPC L2"] = {
177810,
},
["Open Leather Shipment NPC L1"] = {
177811,
},
["Open Meat Shipment NPC L1"] = {
177812,
},
["召法罗迪斯"] = {
177816,
},
["召唤浩克"] = {
177818,
},
["肉类货物1"] = {
177827,
},
["肉类货物2"] = {
177828,
},
["毛皮货物1"] = {
177829,
},
["依然菲斯基的火酒"] = {
177830,
},
["毛皮货物2"] = {
177831,
},
["制皮货物1"] = {
177832,
},
["制皮货物2"] = {
177833,
},
["Activate Esence Font (CustomSpell01: Start)"] = {
177834,
},
["Activate Esence Font (CustomSpell01: Stop)"] = {
177835,
},
["Garrison - Attack - Alliance Infiltrator"] = {
177842,
},
["你可以召唤加兹鲁维的解决方案"] = {
177843,
},
["你可以召唤塞林的应急工具"] = {
177844,
},
["打碎龙蛋"] = {
177853,
},
["风中余烬"] = {
177854,
177858,
177859,
},
["吃蓟尾草果实"] = {
177857,
},
["鲸腹老板掌管大权：召唤鲸腹老板"] = {
177867,
},
["鲸腹老板掌管大权：召唤锈舵"] = {
177868,
},
["Ritual of Siphoning [DNT]"] = {
177870,
177871,
177872,
},
["The Iron Wolf: Despawn Phase AICast"] = {
177875,
},
["震慑吐息"] = {
177887,
},
["面部控制"] = {
177889,
},
["Ritual of Destruction [DNT]"] = {
177893,
177894,
177895,
177899,
},
["打开食人魔牢笼"] = {
177897,
},
["Spawn [DNT]"] = {
177903,
1227896,
1255222,
},
["剧毒包裹"] = {
177905,
},
["Power Growth [DNT]"] = {
177907,
},
["Garrison - Attack - Victory Sound (Music) - Alliance"] = {
177910,
},
["Toxic Gore"] = {
177911,
},
["Power Down [DNT]"] = {
177913,
},
["召唤彼提"] = {
177914,
},
["召唤彼得二世"] = {
177915,
},
["召唤小彼得"] = {
177916,
},
["力量之柱"] = {
177921,
},
["解救奴隶"] = {
177922,
222235,
},
["Chain Binds"] = {
177925,
},
["Summon Slave Post"] = {
177926,
},
["Priest Chakra Yellow Spawn Spell Cosmetic"] = {
177927,
},
["净化的火焰"] = {
177930,
177933,
},
["信件发送器"] = {
177936,
},
["Cancel Slag Mine Aura"] = {
177937,
},
["召唤南瓜士兵飞弹"] = {
177945,
},
["VO Controller"] = {
177947,
},
["Empower [DNT]"] = {
177948,
177953,
177954,
177955,
},
["Empowered [DNT]"] = {
177957,
},
["Garrison - Attack - Ogron Intro Sound (Ogre Boss)"] = {
177961,
},
["致幻打击"] = {
177962,
177964,
},
["Superimage [DNT]"] = {
177963,
177966,
177967,
177971,
},
["Garrison - Attack - Void Intro Sound (Shadowmoon Boss)"] = {
177968,
},
["原始愈合"] = {
177969,
},
["Garrison - Attack - Infernal Intro Sound (Shadow Council Boss)"] = {
177970,
},
["Learn Taxi: Everbloom Overlook"] = {
177973,
},
["Garrison - Attack - Gronn Intro Sound (Breakers Boss)"] = {
177974,
},
["Relic Spell Visual"] = {
177977,
},
["Garrison - Attack - Carrion Worm Intro Sound"] = {
177979,
},
["Ashran Taxi Stop 04"] = {
177980,
},
["旋风斩原型"] = {
177982,
178962,
178979,
178980,
179086,
188933,
},
["秘库大门反弹E"] = {
177984,
},
["Garrison - Attack - Genesaur Intro Sound (Primals Boss)"] = {
177985,
},
["秘库大门通电"] = {
177987,
},
["Garrison - Attack - Wolf Intro Sound (Iron Horde Boss)"] = {
177988,
},
["Force Group To Start Conversation"] = {
177995,
},
["Ashran Taxi Stop 03"] = {
177997,
},
["Ashran Taxi Stop 02"] = {
177998,
},
["Ashran Taxi Stop 01"] = {
177999,
},
["Ashran Taxi Stop 00"] = {
178000,
},
["Ashran Taxi Stop 05"] = {
178001,
},
["Ashran Taxi Stop 06"] = {
178002,
},
["Depot Boss 1 Conversation 01"] = {
178004,
},
["Depot Boss 1 Conversation 02"] = {
178005,
},
["Garrison - Attack - Intro Sound - Terrified Townie, Horde Male"] = {
178014,
},
["Forcecast Summon Razorfang"] = {
178016,
},
["召唤刃齿"] = {
178017,
},
["事件：收集强化矿石"] = {
178019,
},
["事件：复活的游魂"] = {
178020,
},
["事件：食人魔火焰"] = {
178021,
},
["事件：斗兽场角力"] = {
178022,
},
["有眼无珠"] = {
178027,
294092,
},
["Memory D: See Azshara"] = {
178029,
},
["Kill Credit [INTERNAL ONLY]"] = {
178041,
},
["播放对话"] = {
178049,
334052,
349551,
},
["投掷船锚"] = {
178065,
178067,
178068,
},
["Random Infection [DNT]"] = {
178066,
},
["传送至奴隶洞穴"] = {
178078,
},
["召唤阿茜萨"] = {
178079,
},
["Ashran Zone Location 02"] = {
178084,
},
["Ashran Zone Location 00"] = {
178085,
},
["Ashran Zone Location 03"] = {
178086,
},
["Ashran Zone Location 04"] = {
178087,
},
["Ashran Zone Location 05"] = {
178088,
},
["Ashran Zone Location 06"] = {
178089,
},
["开启挑战模式"] = {
178092,
},
["锁链安抚"] = {
178096,
},
["Summon Naga A"] = {
178097,
},
["Summon Naga B"] = {
178098,
},
["Summon Naga C"] = {
178099,
},
["别弄醒打瞌睡的桅船：召唤打瞌睡的桅船 - 失败"] = {
178106,
},
["别弄醒打瞌睡的桅船：打瞌睡的桅船的守护者光环 - 失败"] = {
178108,
},
["Stat Negation Aura - Sub 10 - Strength/Intellect"] = {
178112,
},
["Stat Negation Aura - Sub 10 - Agility/Intellect"] = {
178113,
},
["尾锚的宠物：召唤欧库纳·长牙"] = {
178117,
},
["快速学习"] = {
178119,
},
["营救"] = {
178120,
178124,
178126,
178128,
186268,
187558,
188842,
189686,
190238,
193939,
194116,
200385,
208125,
208126,
210119,
210250,
210328,
220835,
220844,
220845,
230375,
230475,
233663,
239447,
239487,
242632,
243720,
244682,
245423,
245673,
252077,
255799,
258695,
259492,
263220,
264816,
265300,
265906,
266943,
267051,
268296,
270377,
272373,
272477,
272734,
272883,
273129,
273138,
273186,
273619,
273712,
278796,
278828,
278829,
278832,
278839,
278843,
278845,
278846,
278852,
278854,
278855,
278856,
283839,
283939,
284021,
284672,
286382,
286773,
288657,
297706,
308075,
308076,
310141,
310591,
311331,
321938,
327057,
328166,
334646,
337763,
350281,
351499,
354450,
354852,
355169,
355997,
358089,
358094,
359909,
363254,
367294,
367877,
370665,
370667,
371595,
374756,
374777,
383420,
383502,
387512,
389563,
397277,
400634,
410175,
415156,
415161,
418157,
420217,
421148,
425654,
429234,
431277,
431281,
431282,
431538,
435208,
439831,
443523,
448793,
452189,
459352,
464657,
468627,
471537,
473584,
474449,
1214622,
1216691,
1226248,
1227849,
1237051,
1257535,
1257553,
1257944,
1286608,
1288924,
1291579,
1309764,
},
["鲸腹老板掌管大权：召唤急浪海盗"] = {
178127,
},
["鲸腹老板掌管大权：召唤库尔提拉斯海军士兵（男性）"] = {
178133,
},
["正在打开"] = {
190486,
192612,
196033,
198185,
203182,
203509,
203693,
208206,
223253,
223254,
227923,
233629,
239438,
248327,
250287,
252302,
252555,
253019,
253024,
253025,
253027,
254009,
254314,
258264,
258334,
260131,
261848,
262525,
262526,
270094,
274118,
274120,
274123,
275244,
276302,
289894,
296473,
296476,
299096,
307211,
310976,
312491,
316318,
319168,
321356,
325935,
330332,
334474,
339279,
340004,
340010,
340013,
340014,
343885,
344392,
344393,
345352,
355377,
1319488,
1330057,
1330061,
1330064,
1330069,
},
["鲸腹老板掌管大权：召唤库尔提拉斯海军士兵（女性）"] = {
178137,
},
["Wolf Aggro"] = {
178138,
},
["鲸腹老板掌管大权：召唤维库标枪手"] = {
178141,
},
["Dummy Aura - See Closed Heart of Gorgorek (Garrison Attack)"] = {
178142,
},
["Cancel Dummy Aura - See Closed Heart of Gorgorek"] = {
178143,
},
["鲸腹老板掌管大权：召唤赞达拉袭击者"] = {
178145,
},
["鲸腹老板掌管大权：召唤热砂港火箭兵"] = {
178148,
},
["Abandon Quest Cleanup"] = {
178151,
178483,
178572,
179826,
},
["Rally To Party"] = {
178158,
178159,
},
["Botani Mutagen Cosmetic Channel"] = {
178171,
178172,
},
["幻象：蝴蝶"] = {
178174,
},
["经验爆发"] = {
227195,
1217705,
},
["Train"] = {
178189,
178215,
178231,
178232,
178255,
178260,
178261,
178264,
178265,
},
["活体之山的空洞核心"] = {
178191,
},
["爆裂球茎"] = {
178192,
},
["Midsize Tectus Damage Reduction"] = {
178193,
},
["Mote of Tectus Damage Reduction"] = {
178194,
},
["Create Shipment - Armory"] = {
178195,
178196,
},
["Reset Morale [DNT]"] = {
178199,
},
["Ghost-Talon Owl Cosmetics"] = {
178200,
},
["Check Skettis Ruins Still Active [DNT]"] = {
178203,
},
["Smart Alpha Fade Out (3 sec)"] = {
178233,
},
["Smart Alpha Fade Out"] = {
178234,
178235,
},
["进入暗影界"] = {
178244,
238478,
},
["Tectus Mote Death [DO NOT LOCALIZE]"] = {
178246,
},
["强效迷醉塔罗牌"] = {
178249,
},
["惊慌逃窜"] = {
178256,
},
["Ritual Stone Collision"] = {
178257,
178258,
},
["第一回合，开打！开始击杀计分"] = {
178259,
},
["Ball and Chain [DNT]"] = {
178263,
},
["第一回合，开打！尾锚骑乘载具法术"] = {
178267,
},
["第一回合，开打！召唤尾锚"] = {
178268,
},
["绑定大工匠梅卡托克"] = {
178270,
},
["第一回合，开打！尾锚离开座椅法术"] = {
178272,
},
["Mrgrgrgrgrll！"] = {
178273,
},
["Gul'dan SFX"] = {
178274,
},
["Cosmetic - Cloying Incense"] = {
178275,
},
["召唤帕杰什"] = {
178278,
},
["绑定守备官奥达尔"] = {
178280,
},
["自救：召唤法罗迪斯的载具"] = {
178283,
},
["法罗迪斯的解释"] = {
178284,
},
["绑定暗影牧师萨维斯"] = {
178287,
},
["自救：召唤二重身"] = {
178288,
},
["绑定安威玛尔绊"] = {
178289,
},
["伊瑞尔的战锤"] = {
178290,
},
["追随者：盖亚安祖母"] = {
178303,
},
["追随者：可敬的卡尔戈"] = {
178304,
},
["幻象：辉煌暴君"] = {
178308,
},
["幻象：原始胜利"] = {
178309,
},
["Energize Glowy Orbs [DNT]"] = {
178321,
178330,
},
["Energize Glowy Orbs - Trigger [DNT]"] = {
178322,
178331,
},
["Energize Glowy Orbs - Cover [DNT]"] = {
178324,
},
["Cosmetic: Cancel Dummy Aura - See Thrall Static 002"] = {
178325,
},
["护送完成"] = {
178327,
},
["Cosmetic: Cancel Dummy Aura - See Maraad Static 002"] = {
178328,
},
["Play Cho'Gall Scene"] = {
178333,
},
["营救水手"] = {
178335,
},
["Cancel Maraad Escort Phase"] = {
178336,
},
["粉碎巨石"] = {
178337,
222378,
222397,
222417,
1306192,
},
["Summon Taxi"] = {
178339,
265029,
296011,
296024,
349039,
349804,
349884,
349885,
},
["哈拉萨消失"] = {
178340,
},
["要塞战斗闸门"] = {
178343,
},
["Maraad Escort Range Check"] = {
178344,
},
["Save Yourself: Summon Athissa A"] = {
178347,
},
["Save Yourself: Summon Parjesh A"] = {
178348,
},
["Save Yourself: Summon Athissa B"] = {
178349,
},
["Save Yourself: Summon Parjesh B"] = {
178350,
},
["Save Yourself: Summon Parjesh C"] = {
178356,
},
["范加尔"] = {
178358,
},
["克鲁努斯"] = {
178359,
},
["联盟队长"] = {
178360,
},
["部落队长"] = {
178361,
},
["战争之矛角斗士"] = {
178362,
},
["暴风之盾角斗士"] = {
178363,
},
["Intro Event Backup"] = {
178370,
},
["Cannon Launch Cover Spell"] = {
178374,
178375,
178376,
},
["食人魔大王考洛克"] = {
178380,
303877,
},
["心跳"] = {
178384,
271708,
},
["传送到卡德加的法师塔"] = {
178386,
},
["大法师之眼"] = {
178387,
205305,
},
["Grab Cage [DNT]"] = {
178388,
},
["Put Cage Down [DNT]"] = {
178391,
},
["漫长的游步：召唤艾德斯"] = {
178392,
},
["Stoke Fire [DNT]"] = {
178396,
},
["Stoke Fire B [DNT]"] = {
178399,
},
["The Avatar of Terokk: Trigger Despawn Phase"] = {
178401,
},
["The Avatar of Terokk: Bonus Objective Blocker Aura"] = {
178403,
},
["时间漫游羽落术"] = {
178404,
},
["Invasion Cooldown"] = {
178438,
},
["鬣蜥人地洞"] = {
178443,
},
["砸垮鬣蜥人地洞"] = {
178446,
},
["召唤酸脊翻滚者"] = {
178449,
},
["Announcer Commentary 01"] = {
178455,
},
["Announcer Commentary 02"] = {
178457,
},
["Announcer Commentary Roar 01"] = {
178460,
},
["Announcer Commentary Roar 02"] = {
178462,
},
["Announcer Commentary Roar 03"] = {
178463,
},
["Announcer Commentary Roar 04"] = {
178464,
},
["Announcer Commentary Death 01"] = {
178465,
},
["Announcer Commentary Death 02"] = {
178466,
},
["Announcer Commentary Death 03"] = {
178467,
},
["Pale Ritual [DNT]"] = {
178469,
},
["Activate Pale Ritual [DNT]"] = {
178470,
},
["Solo Pale Ritual [DNT]"] = {
178474,
},
["斗士大餐"] = {
178475,
},
["钢铁之星集群"] = {
178477,
},
["饮水桶"] = {
178478,
},
["优胜裁定"] = {
178487,
178488,
},
["青铜级奖励"] = {
178490,
},
["白银级奖励"] = {
178491,
},
["黄金级奖励"] = {
178492,
},
["战争约束者的墨水"] = {
178497,
},
["The Future of the Rockpool: Quest Launch Reverse Cast"] = {
178498,
},
["Socrethar Transform Cosmetic"] = {
178500,
},
["Fight Failed"] = {
178501,
},
["Ping Self on Player Damage"] = {
178502,
},
["Abandon Outside: Instantly Despawn Personal Phase"] = {
178511,
},
["废灵符文"] = {
178529,
},
["符文传送"] = {
178530,
},
["联盟奖励"] = {
178531,
},
["部落奖励"] = {
178533,
},
["术士传送门"] = {
178534,
178535,
},
["狼骑兵"] = {
178536,
},
["骑兵"] = {
178537,
},
["法师传送门"] = {
178538,
178539,
356697,
},
["国王的囚犯"] = {
178546,
178547,
178548,
},
["Participation Award"] = {
178544,
},
["指南：精准射击"] = {
178549,
},
["借用德拉诺研钵"] = {
178550,
},
["活体炸弹"] = {
178551,
},
["超长引线"] = {
178554,
},
["动荡炸弹"] = {
271045,
271047,
271050,
},
["动荡爆炸"] = {
288072,
444024,
444263,
446197,
456799,
},
["Rune of Nullification Base Visual"] = {
178559,
},
["Finale"] = {
178560,
203996,
232894,
},
["Dummy Aura - Garrison Intro - On quest \"For the Alliance\""] = {
178563,
},
["弹射乘客5并驱散"] = {
178566,
},
["枷锁粉碎者"] = {
178567,
},
["Shadows Awaken Music"] = {
178571,
},
["侦测附近玩家"] = {
178573,
},
["积怨贡品钥匙"] = {
178575,
},
["Primal Fury: Abandon"] = {
178587,
},
["Kill Credit \"For the Alliance\""] = {
178588,
},
["Ignore Combat 15s"] = {
178589,
},
["Ping Self on Player Damage (Not Periodic Damage)"] = {
178592,
},
["刺客的目标"] = {
178593,
},
["衰弱光环"] = {
178594,
},
["Downsizing the Darktide - Apply Aura \"Summon Haratha\""] = {
178595,
},
["Grant Achievement"] = {
178605,
},
["Garrison Follower Invis"] = {
178606,
},
["刺杀打击"] = {
178610,
178611,
},
["Throw Chakram [DNT]"] = {
178612,
},
["Twister [DNT]"] = {
178617,
},
["Conjure Sun Orb [DNT]"] = {
178618,
},
["Charged [DNT]"] = {
178619,
},
["Charge [DNT]"] = {
178620,
},
["Beat Low-Born [DNT]"] = {
178635,
},
["Wounded 35%"] = {
178638,
},
["Wounded 20%"] = {
178639,
},
["Garrison - Attack - Shadowmoon Spawn in, Pre-"] = {
178645,
},
["返回现世"] = {
178648,
206872,
},
["重整旗鼓"] = {
178649,
183639,
184058,
184074,
},
["Apexis Pylon [DNT]"] = {
178657,
},
["Quest Abandon Cleanup [INTERNAL ONLY]"] = {
178659,
},
["V.O. Aura Controller"] = {
178662,
186812,
},
["Lava Slashes Reverse Cast"] = {
178674,
},
["Garrison - Walla Generator - Town Hall"] = {
178675,
},
["Speed [DNT]"] = {
178681,
},
["携带板条箱（男性兽人）"] = {
178683,
},
["受伤的追随者"] = {
178684,
},
["夺魂之镰：任务接受 - 召唤食魂者阿莱利"] = {
178711,
},
["激活结界：兔子区域触发"] = {
178712,
},
["Error If Too Many Players"] = {
178715,
},
["Cosmetic - Ball & Chain (Chain Breaking Sound on State Done)"] = {
178744,
},
["Teron'gor Intro"] = {
178749,
178880,
},
["夺魂之镰：召唤稳定的食魂者阿莱利"] = {
178750,
},
["恶魔之魂：灵魂宝石转化"] = {
178752,
},
["恶魔之魂：灵魂飞弹"] = {
178753,
},
["海盐毒素"] = {
178755,
},
["自救：拖动光环"] = {
178757,
},
["Save Yourself: Rope A"] = {
178758,
},
["Save Yourself: Summon Player A"] = {
178759,
},
["自救：绳索 B"] = {
178760,
},
["自救：召唤玩家B"] = {
178761,
},
["灵魂受困"] = {
178763,
},
["Cosmetic - Goblin Carrying O_Egg_05"] = {
178767,
},
["Queen's Reprisal Sailor: Forsaken Food Rides Mak'rana Elder Vehicle"] = {
178774,
},
["Cancel Spell - Trigger Multi Spell - Garrison Intro (Portal Summons)"] = {
178778,
},
["死神帷幕"] = {
178780,
178781,
},
["女王的复仇号水手：被遗忘者的食物肉块"] = {
178785,
},
["Dummy Aura - See Second Velen - backup for quest \"Finding a Foothold\""] = {
178788,
},
["Spawn - Cosmetic"] = {
178809,
},
["All Due Respect: Abandon Cleanup 1"] = {
178817,
},
["阿什兰路线暴徒缩放光环"] = {
178838,
},
["Energize [DNT]"] = {
178844,
202143,
205272,
247143,
347779,
},
["Drov Bonus"] = {
178847,
},
["Drov Bonus Loot"] = {
178848,
},
["Tarlna Bonus"] = {
178849,
},
["Tarlna Bonus Loot"] = {
178850,
},
["Rukhmar Bonus"] = {
178851,
},
["Rukhmar Bonus Loot"] = {
178852,
},
["Maiden Abandon Cannon"] = {
178861,
},
["RBG Win Loot Roll"] = {
178867,
},
["激活结界：结界已激活"] = {
178889,
},
["Cleanse Acog"] = {
178900,
178905,
},
["狱卒的结界"] = {
178902,
},
["时尚头巾"] = {
178906,
},
["欧库纳·长牙：装饰性潜行"] = {
178907,
},
["鼓舞士气：乌卡都克投掷瓶子"] = {
178908,
},
["Amorphic Cognitor Swarm"] = {
178921,
},
["黑暗启示：召唤丝黛拉苟萨坐骑"] = {
178923,
188358,
},
["无处可逃"] = {
178927,
},
["扫荡冲锋"] = {
178928,
},
["Fel Machinations: Summon Illidari Demon Hunter - Blood Elf Female"] = {
178934,
},
["Shrink Vehicle"] = {
178935,
},
["Tunnels"] = {
178936,
},
["Ten Thousand Years Ago: Play Scene - The Council at Val'Sharah"] = {
178938,
},
["夺魂之镰：镰刀光束"] = {
178939,
},
["破碎灵魂"] = {
178940,
204254,
209651,
209687,
209693,
209788,
212827,
219760,
219767,
221461,
226258,
226259,
226263,
226264,
226370,
228533,
228534,
228535,
228536,
228537,
237867,
237868,
237869,
321127,
328950,
328951,
328954,
328956,
1223445,
1223448,
1223450,
1238732,
1238733,
1238734,
1270641,
1285387,
},
["真菌拖拽"] = {
178955,
178996,
179067,
},
["Fungal Pull"] = {
178954,
},
["Has Mushrooms"] = {
178958,
},
["营救丝黛拉苟萨：召唤丝黛拉苟萨"] = {
178960,
},
["召唤艾迪"] = {
178969,
188720,
194936,
194964,
194977,
},
["The Scythe of Souls: Demon Soul 1 Released Dummy"] = {
178973,
},
["恶魔之魂：灵魂宝石的响声"] = {
178974,
},
["时尚头巾追踪器"] = {
178975,
},
["听取闲谈"] = {
178984,
},
["Ride Vehicle [DNT]"] = {
178987,
1256079,
},
["Larry Test Summon"] = {
178989,
},
["Larry Test Maintain"] = {
178990,
},
["Larry Test Abandon"] = {
178991,
},
["出口传送门"] = {
178997,
339945,
406141,
422532,
422533,
1244962,
},
["暴食巨人"] = {
178998,
},
["暗影巨人"] = {
178999,
},
["海潮之枪"] = {
179042,
},
["纳萨拉斯的命运：场景 - 回忆"] = {
179022,
},
["河豚鱼"] = {
179023,
179040,
218504,
299329,
299330,
299342,
301809,
},
["安全泡泡"] = {
179038,
197875,
299344,
},
["心灵融合"] = {
179052,
231114,
232200,
},
["积怨难了：伪装击倒"] = {
179070,
},
["屈从于奥布利昂"] = {
179073,
},
["Clear Four Winds [DNT]"] = {
179081,
},
["水下花园接待者"] = {
179083,
},
["接待者区域触发"] = {
179084,
},
["毒蛇冲锋"] = {
179089,
},
["Garrison - Construct - Summon"] = {
179106,
},
["Item - LFR T17 Cloth DPS 4P Bonus"] = {
179107,
},
["Item - LFR T17 Cloth DPS 2P Bonus"] = {
179108,
},
["Item - LFR T17 Cloth Healer 2P Bonus"] = {
179110,
},
["Item - LFR T17 Cloth Healer 4P Bonus"] = {
179111,
},
["Item - LFR T17 Leather Melee DPS 2P Bonus"] = {
179114,
},
["Item - LFR T17 Leather Melee DPS 4P Bonus"] = {
179115,
},
["Item - LFR T17 Leather Caster DPS 2P Bonus"] = {
179117,
},
["Item - LFR T17 Leather Caster DPS 4P Bonus"] = {
179118,
},
["Item - LFR T17 Leather Healer 2P Bonus"] = {
179121,
},
["Item - LFR T17 Leather Healer 4P Bonus"] = {
179122,
},
["Item - LFR T17 Leather Tank 2P Bonus"] = {
179127,
},
["Item - LFR T17 Leather Tank 4P Bonus"] = {
179128,
},
["身形矫健"] = {
179129,
},
["Item - LFR T17 Mail Agility 2P Bonus"] = {
179130,
},
["Item - LFR T17 Mail Agility 4P Bonus"] = {
179131,
},
["如芒刺背"] = {
179132,
},
["Item - LFR T17 Mail Caster 2P Bonus"] = {
179133,
},
["Item - LFR T17 Mail Caster 4P Bonus"] = {
179134,
},
["Item - LFR T17 Mail Healer 2P Bonus"] = {
179137,
},
["Item - LFR T17 Mail Healer 4P Bonus"] = {
179138,
},
["Item - LFR T17 Plate Melee 2P Bonus"] = {
179139,
},
["Item - LFR T17 Plate Melee 4P Bonus"] = {
179140,
},
["Item - LFR T17 Plate Tank 2P Bonus"] = {
179142,
},
["Item - LFR T17 Plate Tank 4P Bonus"] = {
179143,
},
["Item - LFR T17 Plate Healer 2P Bonus"] = {
179145,
},
["Item - LFR T17 Plate Healer 4P Bonus"] = {
179146,
},
["圣光射线"] = {
179171,
},
["Rune Drawing 101: Rune A"] = {
179151,
},
["Rune Drawing 101: Rune B"] = {
179152,
},
["Rune Drawing 101: Rune C"] = {
179153,
},
["暗影爆发"] = {
251585,
315011,
317782,
457446,
},
["冰霜爆发"] = {
305680,
},
["视觉动物：任务完成 - 召唤魔导师加鲁霍德"] = {
179162,
},
["Jump-Capable: Quest Complete"] = {
179173,
},
["魔杖射击"] = {
179174,
179178,
},
["Award Honor - PvP - Battleground - Winner"] = {
179176,
},
["Award Honor - PvP - Battleground - Loser"] = {
179177,
},
["丢失帽子"] = {
179179,
},
["没有帽子"] = {
179180,
},
["夺魂之镰：取消“在灵魂宝石中”光环"] = {
179182,
},
["在灵魂宝石中"] = {
179183,
},
["The Scythe of Souls: Demon Soul 2 Released Dummy"] = {
179184,
},
["正在拾取"] = {
179185,
181399,
203719,
345071,
408738,
410251,
415678,
415679,
415680,
415681,
415682,
415683,
415684,
415685,
},
["纳萨拉斯学院伪装"] = {
179190,
},
["法罗迪斯座位开关"] = {
179195,
},
["假扮学生：任务完成"] = {
179203,
},
["Pilot 1 Detected"] = {
179208,
},
["Pilot 2 Detected"] = {
179209,
},
["左旋推进器"] = {
179210,
},
["右旋推进器"] = {
179211,
},
["Boss Emote 1"] = {
179212,
},
["代驾型机械路霸"] = {
179214,
},
["Boss Emote 2"] = {
179216,
},
["幻影湮灭"] = {
179218,
},
["幻影邪能炸弹"] = {
181822,
},
["Ominous Portents: All-Seeing Eye's Moonbeam"] = {
179221,
},
["Efflovenn"] = {
179222,
},
["战刃飞旋"] = {
179225,
},
["Spellbar - Powermonger, Pedestrian, Basic"] = {
179231,
},
["Boss Emote 3"] = {
179232,
},
["Boss Emote 4"] = {
179233,
},
["Boss Emote 5"] = {
179234,
},
["Boss Emote 6"] = {
179235,
},
["Boss Emote 7"] = {
179236,
},
["Boss Emote 8"] = {
179237,
},
["Boss Emote 9"] = {
179238,
},
["Boss Emote 10"] = {
179239,
},
["Boss Emote 11"] = {
179240,
},
["Spellbar - Rocketeer, Pedestrian, Basic"] = {
179242,
},
["Spellbar - Wanderluster, Pedestrian, Basic"] = {
179243,
},
["召唤司机"] = {
179247,
},
["Spellbar - Powermonger, Tallstrider, Basic"] = {
179246,
},
["Spellbar - Rocketeer, Mount, Basic"] = {
179248,
},
["Spellbar - Wanderluster, Tallstrider, Basic"] = {
179250,
},
["动力贩子"] = {
179251,
},
["Spellbar - Powermonger, Pedestrian, Advanced"] = {
179253,
},
["Spellbar - Rocketeer, Pedestrian, Advanced"] = {
179254,
},
["Spellbar - Wanderluster, Pedestrian, Advanced"] = {
179255,
},
["漫游专家"] = {
179256,
},
["Powerup Visual - Pitstop - Wanderluster Basic"] = {
179270,
},
["Powerup Visual - Pitstop - Wanderluster Advanced"] = {
179271,
},
["Powerup Visual - Pitstop - Wanderluster, Tallstrider Standard"] = {
179272,
},
["Powerup Visual - Pitstop - Wanderluster, Mount Advanced"] = {
179273,
},
["Powerup Visual - Pitstop - Powermonger Standard"] = {
179274,
},
["Powerup Visual - Pitstop - Powermonger Advanced"] = {
179275,
},
["Powerup Visual - Pitstop - Powermonger, Mount Standard"] = {
179276,
},
["Powerup Visual - Pitstop - Powermonger, Mount Advanced"] = {
179277,
},
["Powerup Visual - Pitstop - Rocketeer Standard"] = {
179278,
},
["Powerup Visual - Pitstop - Rocketeer Advanced"] = {
179279,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Standard"] = {
179280,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Advanced"] = {
179281,
},
["Powerup Visual - Pitstop - Tallstrider Standard"] = {
179284,
},
["Event - AO - Score Timer"] = {
179291,
},
["状态"] = {
179293,
},
["Foundry Raid - Iron Maidens - LFR Bonus Objective Push Quest Test"] = {
179301,
},
["Foundry Raid - Iron Maidens - LFR Bonus Objective Clear Quest Test"] = {
179302,
},
["Event - AO - Invis to Non-Racers"] = {
179303,
},
["Generic - Scale by spell points"] = {
179306,
},
["Event - AO - Player - Personal Aggro Radius"] = {
179307,
},
["On a Trial - Timer Running (i.e. mobs and powerups enabled)"] = {
179308,
},
["Draenic Field Holographic Emitter"] = {
179311,
},
["重置备用电源"] = {
179325,
},
["激活修复系统"] = {
179326,
},
["紧急自动修复"] = {
179327,
},
["激光充能"] = {
179329,
271758,
},
["发射激光"] = {
473957,
473979,
},
["Emergency Auto-Repair Ping"] = {
179332,
},
["三叉戟已装备"] = {
179336,
202204,
267797,
},
["Credit"] = {
227818,
272147,
273379,
273749,
274833,
274854,
276246,
276247,
276661,
276662,
280775,
444453,
452266,
452290,
452920,
1225568,
1225815,
1233576,
1252419,
1252421,
1252423,
1252424,
},
["搜寻中"] = {
179341,
179343,
179787,
215011,
259487,
263249,
285910,
289700,
301946,
309513,
324243,
326881,
327700,
343348,
349924,
383419,
398208,
1268691,
1290260,
1290360,
},
["流水之舞"] = {
179344,
},
["Taxi: H - Garrison to Iron Docks"] = {
179346,
},
["Check Point Invis, Blue-to-End"] = {
179349,
},
["召唤水晶追猎者"] = {
179351,
179352,
179353,
},
["制作水晶"] = {
179355,
},
["Spirit Flames"] = {
179356,
},
["Spirit Smoke"] = {
179357,
},
["Spirit Steam"] = {
179358,
},
["Forge Effect"] = {
179361,
},
["_JKL Test Mount Suppress Transform"] = {
179363,
},
["加热"] = {
179365,
179366,
183103,
357823,
1234200,
},
["锤打"] = {
179367,
179368,
183101,
183211,
210205,
210206,
329839,
329844,
329853,
1275843,
1309608,
},
["晶化牢笼"] = {
179369,
179372,
179373,
},
["吃裂蹄牛"] = {
179374,
},
["交互更新"] = {
179376,
426250,
},
["逆流"] = {
179381,
179476,
179481,
268689,
289487,
289490,
355451,
469721,
469812,
},
["Feeding Time Summon"] = {
179383,
},
["Spectral Saberon"] = {
179405,
},
["魂不附体"] = {
179407,
189163,
},
["新鲜的肉"] = {
179408,
179410,
179412,
179532,
},
["Draenic Field Holographic Emitter - Ground Effect"] = {
179414,
},
["毁灭之潮"] = {
257861,
257866,
261564,
284760,
288696,
},
["See Post Arrows"] = {
179418,
},
["Boss Emote - Return to the Start Banner"] = {
179419,
},
["Event - AO - Achievement - DMF Starter"] = {
179420,
},
["Event - AO - Achievement - DMF 1 = Under 25"] = {
179421,
},
["Event - AO - Achievement - DMF 1 = Under 20"] = {
179422,
},
["Event - AO - Achievement - DMF 1 = Under 18"] = {
179423,
},
["Event - AO - Achievement - DMF 1 = Under 15"] = {
179424,
},
["Event - AO - Achievement - DMF 1 = Under 14"] = {
179425,
},
["Event - AO - Achievement - DMF 1 = Under 11"] = {
179426,
},
["轰鸣的裂隙"] = {
179582,
179648,
179741,
181937,
},
["_JKL Test Visual"] = {
179430,
},
["Completion Cleanup"] = {
179444,
},
["Event - AO - Achievement - DMF 1 = Under 20 Rocketeer"] = {
179451,
},
["Event - AO - Achievement - DMF 1 = Under 18 Rocketeer"] = {
179452,
},
["Event - AO - Achievement - DMF 1 = Under 16 Rocketeer"] = {
179453,
},
["Event - AO - Achievement - DMF 1 = Under 14 Rocketeer"] = {
179454,
},
["Event - AO - Achievement - DMF 1 = Under 12 Rocketeer"] = {
179455,
},
["Event - AO - Achievement - DMF 1 = Under 11 Rocketeer"] = {
179456,
},
["Event - AO - Achievement - DMF 1 = Under 20 Powermonger"] = {
179457,
},
["Event - AO - Achievement - DMF 1 = Under 18 Powermonger"] = {
179458,
},
["Event - AO - Achievement - DMF 1 = Under 16 Powermonger"] = {
179459,
},
["Event - AO - Achievement - DMF 1 = Under 14 Powermonger"] = {
179460,
},
["Event - AO - Achievement - DMF 1 = Under 12 Powermonger"] = {
179461,
},
["Event - AO - Achievement - DMF 1 = Under 11 Powermonger"] = {
179462,
},
["Event - AO - Achievement - DMF 1 = Under 20 Wanderluster"] = {
179463,
},
["Event - AO - Achievement - DMF 1 = Under 18 Wanderluster"] = {
179464,
},
["Event - AO - Achievement - DMF 1 = Under 16 Wanderluster"] = {
179465,
},
["Event - AO - Achievement - DMF 1 = Under 14 Wanderluster"] = {
179466,
},
["Event - AO - Achievement - DMF 1 = Under 12 Wanderluster"] = {
179467,
},
["Event - AO - Achievement - DMF 1 = Under 11 Wanderluster"] = {
179468,
},
["Solar Portal"] = {
179471,
179486,
},
["海龟绳索"] = {
179472,
},
["Portal Summon"] = {
179475,
},
["Portal Summon Impact"] = {
179479,
},
["苦痛之指"] = {
179488,
192497,
192521,
194552,
194554,
},
["法力裂隙"] = {
235903,
235905,
},
["封印裂隙"] = {
179502,
294116,
294118,
294125,
294132,
294595,
},
["Copy Damage from Yaeger 357 to 368"] = {
179506,
180566,
},
["欧米茄继电器"] = {
179509,
},
["充能伺服器"] = {
179510,
},
["欧米茄冲击"] = {
179511,
},
["召唤钢铁码头工人"] = {
179513,
179781,
},
["裂隙传送门：浮石"] = {
179516,
},
["裂隙传送门：魔网废墟"] = {
179517,
},
["投掷灰烬使者"] = {
179518,
179519,
179521,
179522,
},
["攻城战场"] = {
179520,
180069,
180153,
180154,
},
["Launch Voidtalon Scenario"] = {
179523,
},
["Voidtalon Backup"] = {
179526,
},
["超级跳"] = {
179533,
283008,
283009,
283014,
298400,
300378,
300379,
},
["近距离触发器"] = {
179536,
},
["Journal Reward"] = {
179541,
179543,
},
["PRINT ALL OUTGOING SPELLS"] = {
179542,
},
["灰烬使者圣印"] = {
179545,
},
["尘归尘，土归土"] = {
250355,
},
["onDash - Surface Me"] = {
179548,
},
["真铁炸弹"] = {
179562,
},
["ResueMe 179563"] = {
179563,
},
["风沙之舞"] = {
179565,
},
["捆缚！"] = {
179569,
179630,
},
["Taxi: H - Iron Docks to Garrison"] = {
179570,
},
["Dagger - Talk About Iron Siegeworks"] = {
179572,
179765,
},
["Dagger - Talk About Tanaan Gates"] = {
179573,
179764,
},
["Dagger - Talk About Ironfist Harbor"] = {
179574,
179766,
},
["Dagger - Talk About Iron Docks"] = {
179575,
179767,
},
["卷沙网兜"] = {
179576,
},
["积怨毒语者仪式"] = {
179580,
},
["圣殿骑士的鼓舞"] = {
179584,
179588,
179589,
},
["Start Trial, Marker 1 (purple), Long"] = {
179585,
},
["沙暴吐息"] = {
179591,
},
["Event - AO - Achievement - DMF 2 = Under 35"] = {
179593,
},
["Event - AO - Achievement - DMF 2 = Under 32"] = {
179594,
},
["Event - AO - Achievement - DMF 2 = Under 30"] = {
179595,
},
["Event - AO - Achievement - DMF 2 = Under 40"] = {
179596,
},
["Event - AO - Achievement - DMF 2 = Under 28"] = {
179597,
},
["Event - AO - Achievement - DMF 2 = Under 24"] = {
179598,
},
["Event - AO - Achievement - DMF 2 = Under 26"] = {
179599,
},
["Event - AO - Achievement - DMF 2 = Under 35 Wanderluster"] = {
179600,
},
["Event - AO - Achievement - DMF 2 = Under 32 Wanderluster"] = {
179601,
},
["Event - AO - Achievement - DMF 2 = Under 30 Wanderluster"] = {
179602,
},
["Event - AO - Achievement - DMF 2 = Under 40 Wanderluster"] = {
179603,
},
["Event - AO - Achievement - DMF 2 = Under 28 Wanderluster"] = {
179604,
},
["Event - AO - Achievement - DMF 2 = Under 26 Wanderluster"] = {
179605,
},
["Event - AO - Achievement - DMF 2 = Under 35 Rocketeer"] = {
179606,
},
["Event - AO - Achievement - DMF 2 = Under 32 Rocketeer"] = {
179607,
},
["Event - AO - Achievement - DMF 2 = Under 30 Rocketeer"] = {
179608,
},
["Event - AO - Achievement - DMF 2 = Under 40 Rocketeer"] = {
179609,
},
["Event - AO - Achievement - DMF 2 = Under 28 Rocketeer"] = {
179610,
},
["Event - AO - Achievement - DMF 2 = Under 26 Rocketeer"] = {
179611,
},
["Event - AO - Achievement - DMF 2 = Under 35 Powermonger"] = {
179612,
},
["Event - AO - Achievement - DMF 2 = Under 32 Powermonger"] = {
179613,
},
["Event - AO - Achievement - DMF 2 = Under 30 Powermonger"] = {
179614,
},
["Event - AO - Achievement - DMF 2 = Under 40 Powermonger"] = {
179615,
},
["Event - AO - Achievement - DMF 2 = Under 28 Powermonger"] = {
179616,
},
["Event - AO - Achievement - DMF 2 = Under 26 Powermonger"] = {
179617,
},
["邪能水晶"] = {
179619,
179620,
180619,
184036,
186467,
186537,
229428,
230194,
234853,
},
["传家宝升级石"] = {
179621,
},
["强化邪能爆破"] = {
179663,
},
["战舰耐久度"] = {
179628,
},
["船长生命值"] = {
179647,
},
["Beam Trap"] = {
179650,
},
["盲眼冲锋"] = {
179651,
179653,
389412,
389439,
389441,
391066,
1288933,
1288934,
1288941,
1288944,
},
["破魔之击"] = {
179652,
},
["地狱火炮弹"] = {
179656,
180041,
185042,
185067,
},
["禁用所有坐骑"] = {
179665,
407635,
421175,
421177,
1214501,
},
["赤手空拳"] = {
179667,
1263745,
},
["邪能战斧"] = {
179669,
184929,
196894,
196984,
204723,
223538,
223557,
223575,
223618,
223619,
},
["全副武装"] = {
179671,
179672,
275576,
348128,
383257,
384124,
1243463,
},
["Recall Axe"] = {
179673,
179674,
179675,
},
["Barrier Effect"] = {
179676,
},
["奥术汇聚"] = {
179680,
179685,
},
["Tracking Quest - Ironhold Harbor"] = {
179679,
179904,
},
["Egg Hatch Targeting Cover"] = {
179682,
},
["Bomb Effect"] = {
179683,
},
["6.2 Tanaan - Launch Daily Max-Level Choice"] = {
179687,
179903,
},
["Event - AO - Test Explode"] = {
179689,
},
["取代徒手攻击"] = {
179690,
},
["Begin Tanaan Invasion"] = {
179693,
},
["达库尔之眼"] = {
179694,
},
["邪污"] = {
179709,
},
["玷污"] = {
187964,
},
["邪污碎屑"] = {
179714,
179715,
179718,
},
["丢下炸弹"] = {
179725,
179732,
},
["尾随迦罗娜"] = {
179738,
},
["Conversation - Council Start"] = {
179739,
179784,
},
["取消滑翔"] = {
179740,
399677,
399679,
},
["真铁装甲"] = {
179742,
},
["跳向标旗"] = {
179748,
},
["Powerup Visual - Pitstop - Tallstrider Advanced"] = {
179749,
},
["钢铁锁链"] = {
179753,
312080,
},
["迅如疾风"] = {
179768,
355119,
},
["Jump to Powerup (Get Target) - Fork, Long Wider"] = {
179771,
},
["Craig's Test Area Aura"] = {
179772,
},
["接受祝福"] = {
179773,
179774,
179775,
179776,
243757,
243765,
243770,
247534,
247535,
247536,
252857,
252862,
252864,
252867,
252870,
252874,
325584,
370173,
399314,
1280258,
},
["Taxi: A - Garrison to Iron Docks"] = {
179777,
179790,
192029,
192030,
},
["强甲"] = {
179785,
},
["炸弹拖车"] = {
179786,
},
["Miall Transfer"] = {
179791,
},
["Morketh Bladehowl Transfer"] = {
179797,
},
["Burn the Body"] = {
179801,
},
["跳向赛车"] = {
179804,
},
["带电绊网"] = {
179807,
396529,
396530,
396535,
396541,
396548,
},
["提里奥的最初问候"] = {
179808,
},
["怪诞魔"] = {
179812,
},
["追随者：泽洛斯"] = {
179815,
},
["泽洛斯变形"] = {
179817,
},
["通往圣光之愿大殿的传送门"] = {
179819,
},
["法力闪耀光环"] = {
179820,
},
["Look for Murder"] = {
179821,
},
["雕像检查"] = {
179824,
180517,
},
["释放雏龙"] = {
179825,
180466,
212748,
387051,
},
["德拉卡的协助"] = {
179828,
179829,
179855,
},
["海兽幼崽"] = {
180548,
},
["深渊小魔怪"] = {
180549,
},
["暴怒残片"] = {
180639,
},
["苦难残片"] = {
180640,
},
["欲望残片"] = {
180641,
},
["诱惑魔女"] = {
180552,
},
["恶臭腐尸"] = {
180554,
},
["海加尔小精灵"] = {
180556,
},
["微型炎刃防御者"] = {
180559,
},
["混沌幼崽"] = {
180624,
},
["痛苦的仆从"] = {
180519,
},
["库特"] = {
180666,
180667,
180668,
},
["召唤诺曼提斯尸体"] = {
179842,
},
["召唤诺曼提斯幸存者"] = {
179843,
},
["已击杀"] = {
179844,
414651,
},
["献祭之石"] = {
179849,
},
["Khadgar's Got You"] = {
179851,
182266,
182694,
},
["解开枷锁"] = {
179852,
},
["Launch Wander Cloud Variable Dest (Water Surface)"] = {
179854,
},
["Skull Visual"] = {
179857,
},
["召集女伯爵莉亚德琳"] = {
179859,
},
["古怪影像"] = {
179860,
},
["生锈的构装体"] = {
179861,
},
["Sparkle Trail"] = {
179863,
179912,
},
["Khadgar's Got Garona"] = {
179868,
},
["暗月凝视者"] = {
179874,
},
["放置水晶"] = {
179876,
291350,
369755,
369798,
371553,
1216952,
},
["Ride Ravager"] = {
179877,
},
["Event - AO - Error Message - No tokens"] = {
179878,
},
["Powerup - Area Trigger - Start Arch, No Game Tokens"] = {
179879,
},
["投环"] = {
179884,
},
["雏龙退化"] = {
179887,
},
["Event - AO - Spectators - Cheer"] = {
179893,
},
["迫击炮击"] = {
179900,
179901,
275873,
},
["Shadow Base"] = {
179906,
262863,
},
["爆破雷管"] = {
179921,
182629,
},
["投掷水晶"] = {
179913,
179915,
179916,
203041,
335398,
},
["Cosmetic - 2H Melee Attack - With Impact"] = {
179918,
},
["阳炎弹幕"] = {
179919,
179926,
},
["Cosmetic - 1H Melee Attack Unarmed (With Blocked Impact)"] = {
179927,
},
["法力收集器爆炸"] = {
179935,
180254,
},
["指示牌"] = {
179944,
},
["Injured Soldier - Credit Aura"] = {
179943,
},
["疗伤"] = {
179945,
189084,
230266,
326969,
330012,
},
["Injured Soldier - Kill Credit"] = {
179946,
},
["抑制光环"] = {
179947,
179949,
179951,
181683,
181718,
},
["_JKL Area Trigger Charge Test <Effect>"] = {
179955,
},
["_JKL Area Trigger Charge Test"] = {
179956,
},
["Felfire Brazier"] = {
180848,
},
["吸取力量"] = {
179960,
},
["Cannon Exit Jump"] = {
179965,
},
["召集格里安·斯托曼"] = {
179966,
},
["抓取瓶子"] = {
179968,
},
["Blacksmith Hammer Visual"] = {
179970,
},
["Darkmoon Cannon Fire Cosmetic"] = {
179972,
},
["点燃战旗"] = {
179974,
378156,
},
["毁灭之触"] = {
185062,
186872,
},
["蔑视光环"] = {
179986,
179987,
180789,
180790,
180798,
180946,
180952,
},
["怨恨光环"] = {
179991,
179993,
180804,
180806,
180810,
350671,
354439,
354440,
354441,
},
["Markers"] = {
179994,
180103,
},
["法力虹吸"] = {
194050,
194617,
},
["Conversation - Draka Near Bleeding Hollow"] = {
179998,
},
["凋零契印"] = {
179999,
184985,
},
["与莉亚德琳会面，开启飞行"] = {
180001,
},
["迦罗娜来袭"] = {
180002,
},
["Embellish"] = {
180003,
},
["Conversation - Draka Near Cultists"] = {
180005,
},
["Cosmetic Add Death"] = {
180006,
},
["回旋打击"] = {
180008,
182635,
},
["迦罗娜出击"] = {
180009,
},
["Conversation - Tharguk Shouts Near Cannon"] = {
180010,
},
["Khadgar Brings You Home"] = {
180011,
},
["Shadow Rings"] = {
180012,
},
["Summon Victory Movie"] = {
180013,
},
["粉碎黑暗"] = {
348648,
348649,
430282,
1246584,
},
["召唤鲁纳斯"] = {
180019,
180081,
},
["Runas Guardian Aura"] = {
180020,
},
["先驱愈合"] = {
180826,
181989,
},
["集束炸弹包"] = {
180030,
},
["携带地狱火子弹"] = {
180036,
},
["统御者壁垒"] = {
187355,
},
["Ghastly Guise"] = {
180042,
182533,
},
["在达拉然与大法师卡德加见面"] = {
180043,
},
["Conversation - Mutumba Attracts Player"] = {
180044,
},
["装填港口火炮"] = {
180045,
},
["Conversation - Mutumba At Hub"] = {
180049,
},
["Summon Mutumba To Run To Hub"] = {
180051,
},
["达拉然动画"] = {
180053,
},
["奖励目标已解锁"] = {
180056,
},
["追随者：半兽人迦罗娜"] = {
180057,
},
["Fuse Crystal"] = {
180058,
},
["Turn Ring"] = {
180059,
180060,
180061,
},
["Ring Check"] = {
180062,
},
["Despawn Drones"] = {
180064,
},
["地狱火刷新"] = {
180065,
180067,
219418,
219419,
219443,
219452,
239528,
239530,
},
["召唤鲁纳斯守护者"] = {
180066,
},
["可耻的鲁纳斯：塞纳苟斯对话"] = {
180074,
},
["Tracking Quest - Temple of Sha'naar"] = {
180078,
182393,
},
["邪火弹药"] = {
180145,
180147,
180226,
180230,
180236,
},
["携带炮弹"] = {
180084,
},
["丢下炮弹"] = {
180085,
},
["机械侏儒"] = {
180091,
},
["骑乘幼龙对话"] = {
180101,
},
["吸收法力"] = {
180104,
},
["Error Message Test"] = {
180105,
},
["召唤穆戈尔的箱子"] = {
180107,
180108,
},
["召唤迷你型音乐金刚"] = {
180109,
},
["Conversation - Draka Off Bridge"] = {
180110,
},
["Conversation - Draka - Death of Rulkrik"] = {
180111,
},
["Conversation - Draka - Death of Magril"] = {
180112,
},
["摧毁水晶塔"] = {
180113,
},
["召唤邪能晶塔"] = {
180114,
},
["爆炸能量"] = {
180116,
186880,
189198,
},
["邪污能量"] = {
180117,
186881,
189199,
},
["Conversation - Draka at the Gates"] = {
180118,
},
["爆炸震波"] = {
180119,
},
["Globule Trigger"] = {
180121,
},
["血涌"] = {
384361,
384362,
1241226,
1254826,
},
["生命渴望"] = {
180133,
180148,
185034,
185038,
},
["小鬼刷新"] = {
180134,
212787,
},
["强化灵魂"] = {
180142,
180192,
180202,
180203,
180204,
180205,
180422,
180886,
180887,
180890,
},
["Launch Kill Quest"] = {
180144,
},
["Questlog Cleanup"] = {
180151,
180152,
180196,
},
["一视同仁"] = {
180157,
},
["Bouncy Hammer of Justice Target Spell"] = {
180158,
},
["Tune-o-tron Micro Stinger 1"] = {
180162,
},
["Tune-o-tron Micro Stinger 2"] = {
180165,
},
["Tune-o-tron Micro Stinger 3"] = {
180169,
},
["波动"] = {
180173,
200071,
216251,
463865,
},
["军团的阴谋：召唤伊利达雷恶魔猎手 - 女性暗夜精灵"] = {
180174,
},
["军团的阴谋：召唤伊利达雷恶魔猎手 - 男性血精灵"] = {
180175,
},
["军团的阴谋：召唤伊利达雷恶魔猎手 - 男性暗夜精灵"] = {
180176,
},
["军团入侵"] = {
180179,
180433,
184190,
187092,
216240,
216241,
216776,
217514,
218273,
218285,
218336,
218337,
220433,
227520,
227521,
231533,
232186,
233539,
240622,
384604,
384664,
1240253,
},
["Draw Power Trigger"] = {
180186,
},
["闹鬼效果"] = {
180188,
},
["死亡后潜地"] = {
180193,
},
["Taxi: H - From Vol'mar to Iron Front - JMC"] = {
180195,
},
["弹药箱"] = {
180197,
},
["Summon Senegos A"] = {
180208,
},
["Summon Senegos B"] = {
180209,
},
["恐惧魔束缚"] = {
180214,
},
["搭载戈隆火炮"] = {
180222,
184171,
},
["邪能调和"] = {
180227,
},
["演奏工匠镇"] = {
180228,
},
["演奏上层精灵的挽歌"] = {
180229,
},
["演奏夜歌森林的轻语"] = {
180233,
},
["演奏诺莫瑞根"] = {
180235,
},
["演奏埃索达"] = {
180237,
},
["演奏狼人的诅咒"] = {
180239,
},
["演奏武僧之道"] = {
180240,
},
["演奏刘浪之歌"] = {
180241,
},
["演奏天使之歌"] = {
180242,
1296122,
1296123,
},
["邪能破裂"] = {
184556,
184560,
186382,
217459,
217463,
217466,
217494,
217497,
217499,
241664,
241665,
241667,
241668,
241669,
241676,
},
["演奏幽魂的低语"] = {
180245,
1296125,
1296126,
},
["邪能血液"] = {
180248,
},
["演奏丛林"] = {
180249,
},
["演奏魔法"] = {
180250,
},
["演奏黑暗神殿"] = {
180253,
},
["演奏无敌"] = {
180255,
},
["邪恶构装体"] = {
180257,
},
["善良构装体"] = {
180258,
},
["演奏青铜的困境"] = {
180259,
},
["邪能闪电"] = {
183273,
184436,
193740,
229122,
229360,
},
["急速魔典"] = {
180265,
},
["能量提升"] = {
180266,
324397,
324398,
324402,
324403,
324581,
334634,
1234105,
1234106,
1234110,
1234114,
1234120,
1234121,
1234210,
1245552,
1283773,
1283777,
1283788,
},
["Purple Wave"] = {
180271,
180273,
180274,
180275,
180648,
180649,
180650,
180651,
},
["强化治疗石"] = {
180272,
262031,
262080,
},
["Fuse Crystal Impact"] = {
180276,
},
["Collect Crystal"] = {
180277,
},
["召唤魔狼"] = {
180279,
},
["持续召唤：恶魔卫士"] = {
180286,
},
["持续召唤：小鬼"] = {
180287,
},
["持续召唤：魅魔"] = {
180288,
},
["持续召唤：狼"] = {
180289,
},
["营救丝黛拉苟萨：邪能锁链"] = {
180291,
},
["Agapanthus: Conversation"] = {
180292,
},
["将你撕成碎片"] = {
180293,
180294,
},
["塔纳安卡穆之种"] = {
180297,
},
["Summon Gaiju Pearl"] = {
180299,
},
["地火风暴"] = {
180300,
187592,
187593,
187594,
187595,
249855,
249856,
},
["Orange Wave"] = {
180301,
180302,
180303,
180304,
180652,
180653,
180654,
180655,
},
["Green Wave"] = {
180305,
180306,
180307,
180308,
180656,
180657,
180658,
180659,
},
["丢掉安苏之眼"] = {
180310,
},
["恶魔附身"] = {
180975,
180985,
181013,
},
["Teleport to Stomach"] = {
180315,
},
["Teleport to Stomach Exit"] = {
180318,
},
["鼓舞咆哮"] = {
180319,
189535,
},
["Hyldsmeet Proto-Drake No Rider Peridoic"] = {
180320,
},
["牵引光束"] = {
180326,
},
["追随者合约：哈里森·琼斯"] = {
180332,
},
["召唤邪火小鬼"] = {
180333,
180334,
180339,
183286,
183287,
184294,
},
["Summon Khadgar - Free Garona Scene"] = {
180335,
},
["召唤邪恶怪物"] = {
180337,
180338,
180341,
},
["召唤邪能欺诈者"] = {
180340,
},
["大珍珠"] = {
180342,
},
["Hold the Orb"] = {
180344,
},
["Fighting Shadow Garona [INTERNAL ONLY]"] = {
180346,
},
["Summon Shadow Garona"] = {
180347,
},
["Shadow Garona Timing Aura"] = {
180348,
},
["Victory Aura [INTERNAL ONLY]"] = {
180349,
},
["玩家侦测"] = {
180350,
274651,
330005,
335911,
458456,
1216816,
1306371,
1322282,
},
["召唤魔眼"] = {
180352,
},
["演奏铁炉堡"] = {
180357,
},
["演奏默认要塞音乐"] = {
180360,
180694,
},
["剖心飞刀"] = {
180361,
180372,
180387,
180389,
180410,
180413,
188929,
190555,
},
["Remove Fel Corruption Aura on Pull"] = {
180362,
},
["演奏远山"] = {
180363,
},
["邪能灼伤"] = {
252457,
},
["流畅打击"] = {
180368,
180369,
180371,
201024,
204573,
},
["Create Theramore Tabard"] = {
180373,
},
["恐惧之刃"] = {
202040,
202049,
202182,
202183,
224571,
224582,
233404,
343142,
343143,
},
["刀网陷阱！"] = {
180380,
},
["沉重投掷"] = {
180384,
180386,
182183,
182194,
182209,
182389,
182390,
424235,
},
["恶魔卫士被动伤害减免"] = {
180390,
},
["魔焰宝珠"] = {
180391,
},
["演奏卡拉赞歌剧院"] = {
180393,
},
["召唤大法师卡德加"] = {
180394,
182193,
199896,
},
["演奏银色锦标赛"] = {
180397,
},
["演奏精灵龙"] = {
180398,
},
["演奏灰喉图腾"] = {
180400,
},
["演奏雷霆之山"] = {
180401,
},
["演奏暗月旋转木马"] = {
180403,
},
["演奏沙兰蒂斯岛"] = {
180405,
},
["回流"] = {
1271740,
},
["榨取"] = {
180424,
180445,
180446,
},
["Invasion Pre-Event Large"] = {
180428,
},
["Invasion Pre-Event Medium"] = {
180430,
},
["Invasion Pre-Event Small"] = {
180431,
},
["驱散符文"] = {
180434,
231761,
},
["强化灵魂之井"] = {
180438,
},
["Invasion Prototype Visual"] = {
180449,
},
["未使用的刀网陷阱陷阱"] = {
180454,
},
["刀网陷阱"] = {
180455,
180485,
182875,
},
["邪恶复生"] = {
180457,
226096,
321403,
},
["联盟冠军"] = {
180458,
},
["Blood Globule Spawn"] = {
180459,
},
["点燃卷轴"] = {
180462,
},
["召唤代表"] = {
180471,
180475,
180476,
181560,
181561,
181562,
181613,
186075,
},
["live update test"] = {
180479,
},
["灵魂纽带"] = {
336726,
338060,
422994,
},
["六边形"] = {
180492,
181127,
181214,
182025,
183983,
197569,
197861,
260979,
261235,
261236,
261287,
261288,
286206,
286207,
},
["Summon BH Channeler"] = {
180494,
180495,
},
["Tracking Quest - Zeth'Gol"] = {
180499,
180501,
},
["召唤丝黛拉苟萨"] = {
180503,
180542,
180770,
},
["轻轻拿起"] = {
180515,
},
["召唤雄鹰（巨人之眼的持有者）"] = {
180518,
},
["Cosmetic - Emote Eat Crystal - Pet"] = {
180520,
},
["腐蚀序列"] = {
180526,
},
["制造雏龙"] = {
180527,
},
["投掷雏龙"] = {
180529,
180530,
180531,
},
["邪污暗影"] = {
180568,
},
["召唤阿格潘图斯"] = {
180535,
},
["召唤阿格潘图斯追随者A"] = {
180536,
},
["召唤阿格潘图斯追随者B"] = {
180537,
},
["寻觅者之眠"] = {
180538,
},
["变身为龙"] = {
180541,
},
["捉迷藏！"] = {
180543,
180544,
},
["邪能飞弹"] = {
180546,
},
["邪能之力"] = {
219153,
224206,
224218,
224233,
},
["Cosmetic - Infernal - Fall apart/Rebuild - Pet"] = {
180551,
},
["Cosmetic - Entice & Force Love Reaction - Pet"] = {
180553,
},
["臭气弹"] = {
180555,
},
["Cosmetic - Grow a Tiny Tree - Pet"] = {
180557,
},
["阿格拉玛的祝福"] = {
180558,
197103,
},
["Copy Damage from Yaeger 357 to 369"] = {
180562,
180567,
},
["Terrie's Awesome Bloodlust Test Spell"] = {
180574,
},
["天气"] = {
180577,
238513,
238514,
238516,
262869,
346701,
},
["Cosmetic - Blood Spirit"] = {
180579,
},
["保镖微缩装置"] = {
180580,
181639,
181640,
181641,
181644,
181645,
181646,
},
["演奏冷山"] = {
180581,
},
["丢下书籍"] = {
180582,
180583,
180584,
180585,
180586,
180587,
180588,
},
["携带指导书籍"] = {
180589,
},
["Sleeping Sleep - Battle Pet"] = {
180590,
},
["Freeze (no visual) - AWK"] = {
180591,
},
["Adored - Pet"] = {
180594,
279683,
},
["Terrie's Awesome Time Warp Test Spell"] = {
180597,
},
["Terrie's Awesome Heroism Test Spell"] = {
180598,
},
["Push Week 2 Quests"] = {
180599,
232603,
},
["暴君的戾地"] = {
181692,
},
["_JKL Hat on a cat test"] = {
180615,
},
["演奏奥格瑞玛"] = {
180616,
},
["邪能炽燃"] = {
184319,
193664,
239524,
},
["敌方阵线崩溃"] = {
180634,
},
["激怒 - 战斗宠物"] = {
180643,
},
["邪能之拳"] = {
180644,
},
["发报机包裹"] = {
180645,
224454,
},
["黑暗凝聚"] = {
180678,
1255749,
1261253,
},
["召唤雷诺的灵魂"] = {
180673,
},
["守护者的凝视"] = {
423034,
},
["Push Week 3 Quests"] = {
180679,
232604,
},
["演奏战争步伐"] = {
180682,
},
["演奏雷霆崖"] = {
180683,
},
["演奏莫高雷平原"] = {
180685,
},
["演奏幽暗城"] = {
180687,
},
["演奏祖尔格拉布的巫术"] = {
180689,
},
["演奏赞达拉"] = {
180691,
},
["演奏银月城"] = {
180692,
},
["演奏拯救酋长"] = {
180693,
},
["苦痛缠身"] = {
180695,
},
["首领生命"] = {
180696,
},
["雾气"] = {
180699,
261776,
284088,
316246,
336237,
1230358,
},
["点击雏龙"] = {
180700,
},
["Broken Shore Screen Effects"] = {
180701,
},
["Rush Order Visual"] = {
180704,
},
["摧毁军团传送门"] = {
180705,
243550,
},
["军团灾祸"] = {
180782,
},
["进场对话 1"] = {
180708,
},
["隐形达拉然"] = {
180710,
},
["Jukebox Visual"] = {
180711,
},
["终结吐息"] = {
180712,
183991,
183993,
1266500,
},
["Jukebox Player Visual"] = {
180714,
},
["邪能腐蚀"] = {
180771,
182042,
184383,
184430,
184817,
184820,
184827,
185856,
189508,
193979,
227287,
227318,
228658,
230142,
232068,
237393,
239461,
240087,
241424,
241429,
250631,
416206,
422562,
1214370,
},
["纠缠星涌"] = {
180716,
},
["Item - Druid WoD PvP Balance 4P Bonus"] = {
180717,
},
["星空之怒"] = {
180719,
},
["撬动软木"] = {
180720,
},
["Item - Mage WoD PvP Frost 2P Bonus"] = {
180721,
180723,
},
["进度条检查"] = {
180730,
},
["充能进度条"] = {
180732,
181044,
181050,
},
["释放静电力场"] = {
180737,
},
["Item - Mage WoD PvP Frost 4P Bonus"] = {
180741,
},
["Item - Monk WoD PvP Windwalker 2P Bonus"] = {
180743,
},
["背叛"] = {
180763,
},
["Item - Paladin WoD PvP Holy 4P Bonus"] = {
180766,
},
["丝黛拉苟萨"] = {
180768,
},
["召唤酒窖帮工沃达尼"] = {
180773,
},
["火从天降"] = {
338303,
357797,
359031,
1259712,
},
["艾露恩的花园"] = {
180786,
},
["传送到要塞"] = {
180791,
188792,
},
["月光引导"] = {
180792,
280664,
},
["黑暗连结"] = {
180796,
246943,
246944,
246945,
307914,
},
["召唤被遗忘者恐翼蝙蝠"] = {
180797,
185582,
},
["神谕师引导"] = {
180800,
},
["摧毁哨卫"] = {
180801,
},
["救赎之光"] = {
180803,
180807,
180811,
},
["召唤亚历山德罗斯·莫格莱尼"] = {
180812,
337245,
},
["Push Week 1 Quests"] = {
180823,
},
["嗜睡孢子"] = {
180824,
},
["符文尖刺"] = {
180830,
180831,
180832,
},
["You Scratch My Back: Conversation"] = {
180835,
},
["Fire Ascendance"] = {
180841,
},
["Air Ascendance"] = {
180842,
},
["Water Ascendance"] = {
180843,
},
["召唤酸爆鬣蜥人"] = {
180845,
180879,
},
["Death of the Eldest: Accept Conversation"] = {
180847,
},
["取回灰烬使者"] = {
180903,
181257,
182354,
199827,
},
["斥候密报：玛戈纳洛克"] = {
180852,
},
["奇袭地狱火"] = {
180854,
180934,
181096,
182004,
182044,
183843,
185026,
185592,
185593,
185634,
185643,
185644,
185645,
185646,
185664,
185665,
185671,
185672,
185678,
185679,
185680,
185681,
185682,
185683,
185700,
185701,
185758,
185832,
185885,
185888,
185894,
185895,
185896,
185991,
186002,
},
["充能的发报机包裹"] = {
180860,
},
["死亡幻象"] = {
180861,
180866,
181488,
181517,
182030,
182428,
184320,
184329,
185458,
189242,
},
["邪能腐液"] = {
180863,
184067,
184991,
185011,
189106,
244415,
},
["饥渴"] = {
180864,
1237847,
},
["强化召唤仪式"] = {
180873,
},
["前线运输车"] = {
180874,
},
["魔火"] = {
181897,
182828,
185917,
187454,
187769,
187770,
188586,
189129,
190718,
194148,
226492,
239169,
241492,
},
["钢铁飞跃"] = {
180885,
180888,
180889,
},
["邪能弹幕"] = {
192991,
200728,
200740,
200742,
200744,
200746,
235458,
241981,
241982,
242747,
},
["Tide Pool Splash State"] = {
180895,
},
["多头蛇头部刷新"] = {
180897,
180898,
},
["Remove Shadow of Death Aura"] = {
180901,
},
["Summon Demon - Quest Razing Your Rivals"] = {
180907,
},
["复活小精灵"] = {
180910,
},
["Summon Demon - Quest Captured Imp"] = {
180911,
},
["Tanaan Wave Event: Summon Reshad"] = {
180912,
},
["火染天际"] = {
180914,
189062,
193243,
},
["纳斯雷兹姆的意志"] = {
180915,
},
["飞往破碎海滩"] = {
180919,
183677,
183681,
184177,
193478,
193492,
195236,
195237,
197545,
197552,
197554,
197878,
197879,
197881,
197883,
199021,
201568,
202229,
202261,
209441,
209758,
216520,
227213,
227226,
227230,
231695,
232728,
},
["为亚历山德罗斯·莫格莱尼复仇"] = {
180920,
},
["击败四骑士"] = {
180921,
},
["击败亚历山德罗斯·莫格莱尼"] = {
180922,
180978,
},
["召唤圣骑士"] = {
180925,
181905,
181908,
182673,
182674,
184627,
184705,
186152,
186172,
},
["创建物品：艾斯卡的暗影古陵"] = {
180929,
},
["唤醒德鲁伊"] = {
180935,
},
["邪魔之秘圣契"] = {
180938,
180941,
241545,
},
["Dark Ascension - Abandon Cleanup"] = {
180942,
},
["Dark Ascension: Abandon Cleanup 1"] = {
180943,
},
["炮火连天"] = {
247098,
247775,
280587,
},
["Tanaan Wave Event: Summon Scene 2"] = {
180957,
},
["Tanaan Wave Event: Scene"] = {
180958,
},
["提高能量"] = {
314376,
314388,
},
["飞往圣光之愿大殿"] = {
180977,
},
["悄悄话"] = {
180980,
180981,
216716,
216717,
},
["认可"] = {
180982,
},
["指挥台"] = {
180983,
185718,
187275,
192250,
192254,
192377,
193406,
194904,
203050,
280629,
280630,
},
["光明赐福"] = {
180984,
},
["正在操作"] = {
180999,
189245,
},
["召唤血骑士"] = {
181006,
185876,
186057,
186080,
186252,
},
["驱散石化"] = {
181007,
},
["通往达拉然的传送门"] = {
181008,
200186,
209812,
215151,
230156,
396418,
},
["发现魔典"] = {
181384,
},
["追随者：玛克斯韦尔·泰罗索斯"] = {
181009,
},
["召唤爱丝拉西娅"] = {
181010,
},
["创世之柱介绍"] = {
181011,
},
["肩上恶魔 - clean-up"] = {
181015,
239354,
},
["召唤创世之石"] = {
181019,
181021,
181022,
181023,
181024,
181025,
181026,
181027,
},
["召唤沙拉扎恩"] = {
181029,
},
["召唤提里奥·弗丁"] = {
181032,
},
["冲锋原型"] = {
181051,
},
["裂隙束缚"] = {
181054,
},
["魔网转换"] = {
181055,
},
["魔网能量魔法"] = {
181056,
},
["魔网能量裂隙"] = {
181057,
},
["Perception"] = {
181064,
},
["看破暗影袭击者"] = {
181065,
181066,
},
["眠者之巢"] = {
181069,
},
["瑞沙德的挥发合剂"] = {
181070,
},
["召唤科达"] = {
181076,
},
["吸取鲜血之月"] = {
181077,
},
["邪污之池"] = {
181081,
},
["鲜血之月生命值"] = {
181087,
},
["Encounter Event"] = {
181089,
},
["鲜血之月首领生命值"] = {
181097,
},
["Tracking Quest - Ruins of Kra'nak"] = {
181101,
181117,
},
["Encounter Spawn"] = {
181113,
},
["导电冲击脉冲"] = {
186762,
},
["末日之刺"] = {
181116,
},
["Cosmetic Fel Storm Missile"] = {
181123,
},
["6.1 - Garrison - Jukebox - Jukebox Build Completion World State Set"] = {
181124,
183082,
},
["Teluur Spawn In Visual"] = {
181130,
},
["相位闪现"] = {
1218142,
1220674,
1228169,
1235054,
1235101,
1235102,
},
["Gaur Spawn In Visual"] = {
181139,
},
["彩虹力量"] = {
181140,
},
["召唤法尔班克斯"] = {
181142,
},
["Grappling Hook"] = {
181145,
181168,
181174,
467403,
},
["邪污陷阱"] = {
181152,
239663,
},
["寻找潮汐之石：市民交谈"] = {
181164,
},
["Gogg'nathog Spawn In Visual"] = {
181169,
},
["不稳定的沙子"] = {
181177,
},
["Fleshsear Spawn In Visual"] = {
181181,
},
["Fleshsear Spawn in Finished"] = {
181182,
},
["流沙喷溅"] = {
181183,
},
["Fel Streak Targeting Periodic Trigger"] = {
181184,
},
["邪能飞奔目标"] = {
181185,
183420,
},
["Annihilon Spawn In Visual"] = {
181186,
},
["Bear Test"] = {
181187,
},
["邪能喷发"] = {
181188,
181190,
190080,
190081,
190083,
},
["Bear Test 2"] = {
181189,
},
["暗影残渣"] = {
181205,
187100,
191453,
},
["黑暗占星者"] = {
181207,
},
["清理残渣"] = {
181209,
},
["抓钩绳索"] = {
181211,
1227927,
1227934,
},
["Taxi: Lion's Watch to Aktar's Post"] = {
181216,
},
["通往阿苏纳的传送门"] = {
181218,
241132,
296901,
},
["Taxi: Vol'mar to Aktar's Post"] = {
181225,
},
["Trailing the Tidestone: Farondis Arrives Conversation"] = {
181247,
},
["Nar'thalas Has Fallen: Farondis' Torment Conversation"] = {
181248,
},
["邪能小鬼爆炸"] = {
229054,
},
["兽穴小精灵"] = {
181258,
181259,
},
["Spirit Aura"] = {
181260,
203950,
267881,
},
["TARGETING - Has Soul Link Aura"] = {
181262,
},
["制造智慧石"] = {
181271,
},
["Reshad Spawn"] = {
181272,
181279,
},
["Percy Spawn"] = {
181273,
181278,
},
["邪能之怒"] = {
1235034,
1235049,
},
["炸开火车"] = {
181287,
183148,
},
["Summon Ariok 1"] = {
181289,
},
["虚空坩埚"] = {
181290,
},
["The Master's Promontory: Falling Catcher Area Trigger"] = {
181291,
},
["邪能暗流"] = {
181292,
},
["强化邪能暗流"] = {
181293,
},
["强化爆炸符文"] = {
181297,
187658,
},
["攫取之手"] = {
181299,
188078,
188082,
188088,
229022,
229023,
236751,
319558,
319585,
319589,
333712,
333713,
333714,
},
["牵引之手"] = {
181300,
},
["Hearthstone Flavor"] = {
181304,
},
["爆裂冲击"] = {
219852,
220013,
},
["邪污碾压"] = {
181307,
181345,
},
["Portal On Visual"] = {
181308,
},
["Spirit Form - Targeting Aura"] = {
181309,
},
["Push Week 1 Quests Cover"] = {
181310,
},
["Twisting in the Nether: Kayn Shadowfury Backup Teleport for PC"] = {
181318,
},
["Weather Test"] = {
181319,
1219653,
1257561,
},
["Weather Test - Effect"] = {
181320,
},
["邪能之触"] = {
181321,
237582,
},
["正义之力"] = {
181911,
340192,
},
["昨日的世界：伊利丹·怒风的守护者光环"] = {
181329,
},
["昨日的世界：召唤伊利丹·怒风"] = {
181330,
},
["召唤老油子"] = {
181332,
181333,
181334,
},
["Summon Ariok 2"] = {
181336,
},
["召唤腐蚀软泥"] = {
181342,
},
["星界投射"] = {
181343,
},
["Test - Clear Spirit Targeting Aura"] = {
181344,
},
["裂伤横扫"] = {
181346,
288516,
308938,
311748,
},
["饥饿撕咬"] = {
181348,
},
["BH Ambush!"] = {
181350,
},
["凌空飞踢"] = {
181353,
},
["战刃连击"] = {
181354,
},
["长刀猛刺"] = {
181358,
183377,
},
["喷水管"] = {
195528,
195539,
205232,
},
["剧烈反应"] = {
181365,
181370,
181371,
252172,
252174,
403694,
},
["发现纸条"] = {
181373,
},
["发现废墟"] = {
181376,
},
["发现祭坛"] = {
181377,
},
["基尔加丹的隐蔽"] = {
181381,
181754,
},
["启示之光"] = {
181382,
181707,
433919,
},
["掐腿"] = {
181386,
},
["魔网灌注"] = {
181392,
219611,
219836,
},
["撒盐"] = {
181393,
},
["大领主的召唤"] = {
181395,
182514,
},
["潮汐之石的愤怒"] = {
197936,
},
["邪蛇首领：法罗迪斯的最后谈话"] = {
181404,
},
["高能上光精华"] = {
181415,
},
["高能钢铸之魂"] = {
181416,
},
["高能真钢之魂"] = {
181417,
},
["高能妖纹精华"] = {
181418,
},
["高能塔拉迪特水晶增幅器"] = {
181419,
},
["高能武器水晶"] = {
181420,
},
["高能迷醉塔罗牌"] = {
181421,
},
["精密瞄准具校对器"] = {
181422,
},
["奥格索普的八角透镜"] = {
181423,
},
["Has Taken Damage"] = {
181432,
},
["驱逐灵魂"] = {
183022,
183023,
213638,
272238,
288857,
288859,
},
["邪焰风暴"] = {
181434,
181563,
},
["Jump to Ground"] = {
181436,
},
["横扫挥击"] = {
181437,
181548,
181549,
181550,
181554,
181890,
197002,
208582,
334329,
334614,
334615,
334618,
},
["阿里乌克在这里！"] = {
181440,
181441,
},
["月光风暴"] = {
181448,
},
["Darkmoon Tonk Achievement Spell"] = {
181451,
},
["灵魂三叉戟"] = {
181454,
},
["移除三叉戟"] = {
181456,
210231,
},
["Vision of Azshara Despawn"] = {
181460,
},
["裂空斩"] = {
181461,
189009,
189964,
247415,
247416,
247417,
416154,
416157,
},
["邪能横扫"] = {
181462,
238618,
},
["苍白嚎叫"] = {
455012,
},
["Kill Credit: Spoke with BH Ghost Chief"] = {
181472,
},
["暴露的核心"] = {
181477,
219102,
366514,
366556,
366608,
366609,
},
["召唤玛法里奥"] = {
181481,
185825,
189996,
191653,
202555,
},
["Conversation - Reshad Ruin"] = {
181482,
},
["10 Ring Toss Win Spell"] = {
181484,
},
["Conversation - Reshad Note"] = {
181487,
187297,
},
["Trigger Convo - Reshad Shrine"] = {
181489,
},
["带回潮汐之石：谈话"] = {
181490,
},
["Eye Spawn Spell"] = {
181493,
},
["抓钩枪按钮"] = {
181497,
},
["毁灭之种"] = {
1259838,
},
["黑暗滋生"] = {
231817,
247915,
},
["狂暴突袭\013\010"] = {
181516,
},
["追随者：范涛"] = {
181526,
},
["向死而生"] = {
181528,
187034,
241389,
241391,
265384,
1258906,
},
["锯齿刀刃"] = {
181533,
277073,
365877,
},
["Rocketeer, Basic Aura"] = {
181537,
},
["Wanderluster, Basic Aura"] = {
181538,
},
["Powermonger, Basic Aura"] = {
181539,
},
["Khadgar Intro Convo"] = {
181544,
187989,
},
["混乱之盾"] = {
181545,
},
["Stage 3 Port"] = {
181546,
224997,
},
["染煞"] = {
181552,
},
["召唤女皇"] = {
181556,
},
["召唤被孢子逼疯的地精"] = {
181558,
},
["萨格拉斯的凝视"] = {
181559,
233457,
258068,
},
["制造物品 - 法师塔"] = {
181564,
181565,
181677,
},
["铁锚拖曳"] = {
181573,
},
["狂野怒吼"] = {
181582,
},
["烈火大炮"] = {
181593,
181594,
214196,
248785,
267194,
267197,
275816,
286561,
402973,
402977,
},
["Remove Players from Death Phase"] = {
181595,
},
["圣光的活力"] = {
181618,
181619,
181620,
},
["正义治疗"] = {
181621,
181622,
181623,
},
["制裁"] = {
181624,
181710,
181711,
},
["转化：巫术之火到巫术之土"] = {
181625,
},
["转化：巫术之火到巫术之气"] = {
181627,
},
["转化：巫术之火到巫术之水"] = {
181628,
},
["转化：巫术之水到巫术之土"] = {
181629,
},
["转化：巫术之水到巫术之气"] = {
181630,
},
["转化：巫术之土到巫术之气"] = {
181631,
},
["转化：巫术之土到巫术之火"] = {
181632,
},
["转化：巫术之气到巫术之火"] = {
181633,
},
["转化：巫术之水到巫术之火"] = {
181634,
},
["转化：巫术之土到巫术之水"] = {
181635,
},
["转化：巫术之气到巫术之水"] = {
181636,
},
["转化：巫术之气到巫术之土"] = {
181637,
},
["旋风之石"] = {
181647,
},
["大地之石"] = {
181648,
},
["流水之石"] = {
181649,
},
["烈火之石"] = {
181650,
},
["Illusionary Outcast Spawn"] = {
181660,
},
["Pydarter - Costume Scale"] = {
181661,
},
["Conversation - BH Chief Ghost On Enter"] = {
181664,
},
["邪击"] = {
181670,
181674,
181675,
},
["基尔罗格的幻象"] = {
181672,
181673,
181680,
181681,
181682,
184282,
188440,
189037,
},
["Conversation - Visions of Kilrogg"] = {
181676,
},
["Stage 3 Scene Done"] = {
181678,
224996,
},
["Cancel Kilrogg Scene"] = {
181685,
},
["召唤斥候"] = {
181686,
183448,
205485,
205487,
248474,
},
["梯子传送"] = {
181687,
244451,
},
["飑风"] = {
181689,
182552,
374378,
},
["Kill Credit and Cleanup - Ally"] = {
181691,
},
["炽炎残渣"] = {
181694,
191452,
},
["邪污残渣"] = {
181695,
191451,
},
["觉醒仪式"] = {
181703,
181850,
1227477,
1227479,
1227668,
1289683,
1295124,
},
["释放幼兽"] = {
181704,
},
["克瓦迪尔伪装"] = {
181705,
},
["赫利拉的凝视"] = {
181709,
},
["Event - Ariok To Guard Eye Cave"] = {
181713,
},
["解锁要塞点唱机"] = {
181715,
},
["Cancel Ariok Bodyguard"] = {
181716,
},
["Summon Ariok 4"] = {
181727,
},
["冒烟"] = {
181734,
305788,
436634,
},
["邪能引导"] = {
181735,
181736,
188485,
195898,
196368,
213626,
214820,
215282,
228243,
229992,
230001,
230860,
232325,
232501,
233324,
233436,
233446,
234145,
234149,
234798,
234859,
236484,
237587,
237888,
240638,
241024,
242061,
242679,
243513,
244481,
245270,
245915,
247596,
248541,
249157,
249172,
249179,
251154,
253390,
255246,
418037,
468600,
},
["Item - Monk WoD PvP Windwalker 4P Bonus"] = {
181742,
},
["雪怒之韧"] = {
181744,
},
["Gul'dan's Cup"] = {
181745,
181761,
181763,
},
["Event - Ariok Sees Ritual Site"] = {
181755,
},
["解救夜刃豹幼崽"] = {
181756,
},
["Fel Blood Globule Spawn"] = {
181757,
},
["恶魔脚印"] = {
181760,
},
["自拍神器"] = {
286166,
},
["素描效果"] = {
181767,
},
["Iskar Transform FX"] = {
181768,
},
["Senegos Breath FX"] = {
181769,
},
["Conversation - Ariok and Angry Spirits"] = {
181771,
},
["黑白效果"] = {
181773,
},
["\"Ghost\" Track Loot"] = {
181774,
},
["取消自拍"] = {
181775,
257752,
262340,
355384,
},
["愤怒灵魂视觉"] = {
181776,
},
["死亡效果"] = {
181779,
343969,
343970,
343993,
},
["Tanaan Wave Event: Summon Scene 3"] = {
181780,
},
["Tidestone Pool FX"] = {
181782,
},
["Cosmetic - Reshad's Vision"] = {
181784,
},
["Chains of Despair Self Aura A"] = {
181786,
},
["Chains of Despair Self Aura B"] = {
181787,
},
["Threat"] = {
181791,
183965,
366447,
},
["变形 - 优秀的战士"] = {
181794,
},
["阿苏纳的终场动画"] = {
181797,
181798,
},
["暗影之力"] = {
181838,
},
["幻影辐射"] = {
181823,
},
["邪能导管"] = {
181827,
181864,
184452,
187998,
188438,
190426,
190429,
190430,
},
["Adam's Hunter's Mark Aura - Double Debug"] = {
181830,
},
["自拍"] = {
181842,
257754,
262332,
383771,
1231358,
},
["召唤蓝翼幼龙"] = {
181843,
},
["Generic - Aura Blue Tall  (Large)"] = {
181846,
},
["破坏武器"] = {
181858,
181859,
},
["\"Totems of the Grizzlemaw\" Track Loot"] = {
181866,
},
["吞噬能量"] = {
186575,
186577,
273628,
},
["幻象：神圣灌注"] = {
181870,
},
["_JKL Transform Suppression Test"] = {
181872,
},
["暗影逃脱"] = {
181873,
},
["与爱拉瑞尔交谈"] = {
181877,
},
["Reshad Leaves"] = {
181882,
},
["搭载戈隆火炮 - 禁用"] = {
181891,
},
["邪能炸弹弹幕"] = {
181892,
181894,
},
["Never Use This Aura"] = {
181895,
},
["黑暗审问"] = {
181899,
181901,
181902,
181903,
},
["General Trigger 1 to DPS Add"] = {
181916,
},
["General Trigger 1 to Healer Add"] = {
181919,
},
["General Trigger 1 to Tank Add"] = {
181920,
},
["地面阶段"] = {
181923,
},
["Stage 3 Scene"] = {
181926,
224998,
},
["燃料尾痕"] = {
181931,
181932,
185283,
},
["神圣庇护所"] = {
181933,
181944,
},
["Soul Drain Channel"] = {
181946,
},
["强化邪焰风暴"] = {
181951,
},
["守护凝视"] = {
181950,
},
["幻影之风"] = {
181953,
181956,
181957,
182017,
182082,
182691,
185752,
185757,
187037,
187038,
187041,
},
["黑暗复生"] = {
331605,
331607,
},
["密封装置"] = {
181970,
182151,
},
["摧毁腐液"] = {
181971,
181972,
},
["Remove Soul Energy"] = {
181976,
},
["摧毁塔楼 1"] = {
181978,
218618,
224901,
224902,
},
["Finale Ship VFX"] = {
181979,
},
["抽水"] = {
181981,
182021,
182139,
182144,
},
["黑暗余孽"] = {
181982,
},
["In Arena"] = {
181983,
},
["永恒惩戒"] = {
181984,
182034,
182035,
},
["永恒守护"] = {
181986,
},
["GJC"] = {
181995,
},
["开始任务：新商品"] = {
181996,
182175,
},
["测试"] = {
200030,
202362,
227504,
277254,
297248,
297250,
297251,
316514,
324006,
324007,
344828,
388389,
388914,
404579,
413223,
425698,
427286,
436653,
436685,
437545,
438951,
452025,
453789,
453795,
453806,
456678,
462293,
1232551,
1257743,
1272354,
},
["潜伏能量"] = {
182008,
188908,
},
["易爆火焰炸弹"] = {
182010,
182534,
},
["最大生命值提高"] = {
182012,
},
["Jump to Pool"] = {
182013,
},
["Eye of Anzu Hidden Movement force canceling aura"] = {
182016,
},
["幻影之风清除"] = {
182019,
},
["召唤漂泊的贵族"] = {
182023,
},
["Despawn Scout"] = {
182029,
},
["Force Clear Advert"] = {
182036,
},
["召唤塞纳苟斯"] = {
182037,
},
["粉碎防御"] = {
182038,
209574,
209706,
248580,
248625,
266238,
321312,
427360,
},
["炮弹震击"] = {
182039,
},
["强化邪能引导"] = {
182336,
},
["摧毁束缚"] = {
182046,
193480,
193637,
399658,
},
["整装待发"] = {
182055,
234538,
241055,
241056,
260153,
260167,
276149,
},
["Ashbringer - Jailer - Floating Flavor Scene"] = {
182061,
},
["Warm Up Azsuna Finale"] = {
182064,
},
["流星之击"] = {
182348,
},
["强化暗影之力"] = {
182086,
},
["骑乘巨龙"] = {
182097,
182990,
182998,
226786,
383284,
},
["骑乘巨龙施法"] = {
182101,
},
["Task 85743"] = {
182102,
182103,
},
["获取能量"] = {
182114,
193245,
200086,
201444,
223304,
},
["正在唤醒"] = {
182117,
280522,
325783,
334629,
},
["邪能狂乱"] = {
182118,
217975,
254293,
417641,
},
["Crystal Explosion"] = {
182124,
},
["感染的聚焦水晶"] = {
182126,
},
["胆汁喷吐"] = {
182134,
320651,
326746,
},
["泥沼怪"] = {
182142,
},
["污秽之云"] = {
182147,
},
["Conversation - Eredar and Teron on Enter"] = {
182163,
},
["Scene: Teron Defeated"] = {
182164,
},
["Scene: Teron Defeated - Gorefiend Summon"] = {
182165,
},
["Scene: Teron Defeated - Liadrin Summon"] = {
182166,
},
["Scene: Teron Defeated - Yrel Summon"] = {
182167,
},
["玛诺洛斯之血"] = {
182168,
420083,
},
["邪能飞轮"] = {
182173,
182178,
182198,
182200,
182216,
182244,
184941,
},
["World - No Shoes"] = {
182176,
},
["偷走靴子"] = {
182177,
},
["扭曲脚步"] = {
182184,
},
["扭曲顺劈"] = {
182185,
},
["Conversation - Gorefiend Defeated"] = {
182186,
},
["邪能幼崽"] = {
182188,
},
["Cancel Gorefiend Scene"] = {
182190,
},
["请回收！"] = {
182201,
},
["恶魔传送门可见"] = {
182206,
},
["邪能跳跃"] = {
182207,
182208,
233812,
},
["被激光击中"] = {
182211,
},
["鼓舞妨碍光环"] = {
182213,
},
["Teron Out!"] = {
182214,
},
["Test Grid"] = {
182215,
},
["干扰嗥叫"] = {
182219,
},
["通往沃玛尔的传送门"] = {
182220,
},
["Spawn Gul'dan Visual"] = {
182221,
},
["Scene: Fel Cannon Explodes - Fel Cannon"] = {
182222,
},
["Scene: Fel Cannon Explodes"] = {
182223,
},
["Gul'dan Spire Cosmetic Channel Visual"] = {
182224,
},
["通往雄狮岗哨的传送门"] = {
182228,
},
["请回收"] = {
182229,
},
["鼓动之手"] = {
182238,
182239,
182240,
},
["传递圣光"] = {
182241,
182242,
182243,
182479,
200294,
},
["拒斥暗影"] = {
182245,
182246,
182247,
},
["圣剑所及"] = {
182248,
183306,
},
["破咒者"] = {
182249,
},
["天罚使者"] = {
182250,
},
["寻求正义"] = {
182251,
183321,
183403,
},
["启动传送门"] = {
182252,
182253,
182256,
182260,
182261,
253909,
315118,
315119,
},
["Tracking Quest - W1 - Start Demon Attack"] = {
182254,
},
["Zap Mannoroth Visual"] = {
182258,
182259,
186648,
},
["P3 Transform"] = {
182263,
182264,
},
["Rocket Cheat Detection"] = {
182265,
},
["Dismiss Garona"] = {
182267,
},
["宰鱼"] = {
182268,
},
["Quest Abandon Cleanup"] = {
182269,
},
["Scene Cancelled"] = {
182270,
},
["能量色彩"] = {
182274,
325856,
},
["Sleeping Sleep - Leviathan Hatchling"] = {
182277,
},
["Power Released On Contact"] = {
182282,
},
["Kill Credit: Destroyed Mortar"] = {
182283,
},
["邪能粉碎"] = {
182285,
188909,
236642,
},
["携带木板"] = {
182286,
182301,
262418,
459928,
},
["Morgan Test 5"] = {
182288,
},
["深渊猛击"] = {
182289,
185764,
206886,
206887,
238648,
238649,
251969,
251971,
314943,
},
["巨型邪能爆破"] = {
182291,
189069,
},
["剑刃怒火"] = {
182294,
182296,
182505,
182507,
},
["抓钩就绪"] = {
182299,
182300,
182602,
347381,
},
["Item - Rogue WoD PvP Combat 4P Bonus"] = {
182303,
},
["携带瘟疫桶"] = {
182305,
189178,
217948,
},
["Rated PvP Transform Suppression"] = {
182306,
},
["对抗暴风"] = {
182308,
},
["地狱火子弹"] = {
182309,
183919,
183947,
183955,
183957,
229997,
233881,
233952,
},
["解锁"] = {
182313,
272225,
352846,
395826,
397598,
397599,
397600,
397601,
397602,
397603,
397604,
397605,
397608,
397609,
397610,
397611,
397612,
400228,
400233,
400241,
400243,
400249,
400251,
400253,
400256,
400261,
400263,
400265,
400267,
400269,
400272,
400274,
400277,
400726,
400729,
400768,
401079,
403008,
403016,
413243,
430229,
430232,
430878,
430879,
471160,
471162,
471163,
471164,
471165,
471166,
471167,
471168,
471169,
471170,
471190,
471193,
471197,
471198,
471199,
1214618,
1217419,
1219211,
1219533,
1228225,
1237347,
1239225,
1248091,
1251085,
1251086,
1251087,
1251088,
1252532,
1267134,
1270727,
1276438,
1281972,
1281973,
1289057,
1289534,
1289729,
1291564,
1302385,
},
["贪婪扑击"] = {
182314,
182315,
},
["6.2 - Tanaan Invasion - Boat Scene - Teleport Units"] = {
182317,
},
["伊瑞尔的协助"] = {
182318,
182319,
182320,
},
["Conversation - Yrel Off Bridge"] = {
182321,
},
["Conversation - Yrel Near Bleeding Hollow"] = {
182322,
},
["幻影之伤"] = {
182323,
182324,
},
["Chains of Despair Self Aura C"] = {
182326,
},
["Tracking Quest - The Fel Forge"] = {
182339,
182340,
},
["荆棘外壳"] = {
182341,
},
["烈焰短笛"] = {
259875,
259892,
},
["穿刺珊瑚"] = {
182347,
},
["Conversation - Yrel - Death of Rulkrik"] = {
182349,
},
["Conversation - Yrel - Death of Magril"] = {
182350,
},
["Conversation - Yrel Near Cultists"] = {
182351,
},
["Conversation - Yrel at the Gates"] = {
182353,
},
["_JKL Test Anim State Kit"] = {
182361,
},
["施放光环：被禁锢的幽魂"] = {
182364,
},
["邪焰"] = {
215311,
},
["Summon Naielle To Run To Hub"] = {
182368,
},
["Conversation - Naielle Attracts Player"] = {
182371,
},
["Conversation - Naielle At Hub"] = {
182374,
},
["邪能射线"] = {
182375,
},
["Cancel Aura: Trapped Soul"] = {
182376,
},
["召唤奥丁"] = {
182378,
},
["召唤爱拉瑞尔"] = {
182379,
},
["Taxi: A - From Lion's Watch to Iron Front - JMC"] = {
182388,
},
["纳萨诺斯离开岛屿"] = {
182411,
},
["Cosmetic - Shadowy Construct Death"] = {
182414,
},
["Training Gear"] = {
182422,
},
["Attack Me Cosmetic"] = {
182424,
},
["纳萨诺斯来到海滩"] = {
182426,
},
["Training Gear Area Trigger"] = {
182432,
},
["通往传送门的光束"] = {
182435,
206576,
1271107,
},
["阿加诺斯战斗对话"] = {
182441,
},
["Carried By Valk"] = {
182460,
},
["瘟疫之箭"] = {
182465,
182466,
},
["通往要塞的传送门"] = {
182464,
},
["锚点"] = {
182476,
182484,
222312,
275484,
286593,
309392,
324236,
347379,
352430,
404260,
413677,
439625,
441183,
441728,
1239130,
},
["Blood Globule Slow"] = {
182500,
},
["PH Elevator Ride Down"] = {
182502,
},
["PH Elevator Ride Up"] = {
182503,
},
["军团的召唤"] = {
182510,
182511,
1237710,
1242433,
},
["照片炸弹"] = {
182563,
290843,
},
["扭曲折磨"] = {
182513,
},
["鸦熊伪装"] = {
182517,
},
["跃动之火"] = {
427319,
},
["召唤女伯爵莉亚德琳"] = {
182527,
182538,
185877,
186059,
186076,
186141,
186249,
186280,
187343,
222622,
},
["尖刺锁链"] = {
182529,
},
["Digest Warning Aura"] = {
182530,
},
["黑暗幻象"] = {
182535,
},
["召唤布拉德瓦罗"] = {
182539,
185878,
186060,
186077,
186250,
},
["召唤血怒"] = {
182540,
185879,
186062,
186079,
186251,
},
["召唤克雷伦"] = {
182541,
},
["Gul'dan Corruption Beam"] = {
182542,
},
["召唤麦拉"] = {
182543,
},
["被污染的伤口"] = {
182544,
},
["跳至当前目标"] = {
182558,
237347,
},
["悲伤的叫喊"] = {
182561,
},
["Intro Convo"] = {
182564,
223950,
},
["翻腾云雾"] = {
182571,
182579,
},
["Fel Elemental Barrier"] = {
182573,
},
["清晰监禁"] = {
182578,
182581,
},
["邪能焚化"] = {
182582,
182588,
182595,
184630,
184839,
230333,
},
["船长塔特赛尔离开"] = {
182584,
},
["维持召唤：漂泊的贵族"] = {
182587,
},
["聚焦焚化"] = {
182589,
},
["骑乘灰烬尾迹"] = {
182590,
270973,
},
["签署合同"] = {
182592,
182593,
},
["召唤黑暗魔犬"] = {
184417,
},
["召唤烈日行者"] = {
182598,
182613,
182614,
182615,
182616,
182617,
182624,
182683,
182684,
182685,
182686,
182687,
182688,
186159,
186161,
186162,
186163,
186177,
186178,
186179,
186180,
},
["抓钩落点标记"] = {
182605,
182634,
182636,
},
["抓钩标记"] = {
182612,
},
["Grave Golem Periodic"] = {
182625,
182626,
},
["塞纳里奥的协助"] = {
182628,
},
["Kill Credit: Oronok at Hub"] = {
182630,
191457,
},
["Grapple Marker Area Trigger"] = {
182633,
182645,
182646,
182656,
},
["抓钩预备"] = {
182637,
182638,
182655,
215262,
245477,
},
["Game Object Despawn Periodic"] = {
182641,
},
["黑暗命运"] = {
182644,
182659,
182664,
},
["阿加诺斯死亡对话"] = {
182647,
},
["Summon Ships Visual"] = {
182662,
},
["Game Object Despawn Effect"] = {
182669,
402892,
},
["无法阻挡"] = {
182670,
188692,
328935,
328936,
330217,
337783,
1280658,
},
["Conversation - Flightmaster Shouts At Player"] = {
182676,
},
["摧毁水晶"] = {
182678,
},
["奇怪的美酒"] = {
182681,
},
["恶魔之核"] = {
182692,
188989,
},
["Feather Cheat Detection"] = {
182695,
},
["传送门关闭器存在"] = {
182696,
},
["Setup Portal Closer Area Trigger"] = {
182697,
},
["破坏传送门"] = {
182698,
183102,
195570,
195572,
203358,
212839,
},
["臭鱼打击"] = {
182701,
},
["注入死亡"] = {
189736,
},
["坐骑"] = {
182711,
1245622,
},
["Scene: Gul'dan Steals Cipher"] = {
182715,
},
["Scene: Gul'dan Steals Cipher - Gul'dan"] = {
182716,
},
["联结幻影"] = {
182718,
},
["抓钩命中"] = {
182719,
218238,
347374,
470173,
1294161,
1295675,
},
["发射绳钩"] = {
182725,
184306,
187766,
},
["肚腹猛击"] = {
182728,
212878,
222239,
385531,
385691,
},
["Gul'dan Fire Channeling"] = {
182729,
},
["弯曲的绳套"] = {
182730,
226390,
},
["原始冲锋"] = {
182732,
},
["原始昏迷"] = {
182733,
},
["拉紧绳索"] = {
182737,
226396,
},
["Scene: Gul'dan After Cyrukh Killed"] = {
182738,
},
["积恨"] = {
384979,
384980,
384981,
},
["原始横扫"] = {
182741,
},
["Summoning Visual"] = {
182742,
},
["发射绳钩到碉堡"] = {
182745,
},
["我是卷绳"] = {
182746,
},
["绳索降到地面"] = {
182748,
184301,
},
["Gorebeak Area Trigger"] = {
182750,
},
["Gorebeak Arrival Conversation"] = {
182751,
},
["Scene: Oronok Destroys Wall - H"] = {
182752,
},
["Scene: Oronok Destroys Wall - Oronok"] = {
182753,
190936,
190937,
190938,
},
["护送拉克"] = {
182755,
189973,
},
["Tell Roark to Despawn"] = {
182757,
},
["Rampant Mandragora Area Trigger"] = {
182761,
},
["Scene: Gul'dan At Finale"] = {
182766,
},
["Scene: Gul'dan At Finale - Gul'dan"] = {
182767,
},
["Ping Roark: Docks Flavor"] = {
182771,
},
["Ping Roark: Grapple Flavor"] = {
182772,
},
["乌瑞恩先锋军"] = {
182775,
},
["释放蒸汽"] = {
182777,
182779,
},
["Elune's Kiss Area Trigger"] = {
182781,
},
["朗照"] = {
182782,
},
["枯竭的地狱火"] = {
182784,
},
["拉克的绳索"] = {
182785,
},
["Ping Roark: Use the Grapple"] = {
182786,
},
["Gold Award"] = {
182787,
},
["原始咆哮"] = {
182789,
305894,
355417,
355418,
},
["Summon Roark's Victim"] = {
182790,
},
["Judgement Credit"] = {
182792,
182793,
182796,
},
["原始裂伤"] = {
182795,
},
["传送到山上"] = {
182799,
182800,
},
["虚空之门"] = {
182802,
1224394,
1224395,
1224538,
1226313,
1226324,
1283270,
1283275,
1283328,
1283329,
},
["Interrupt Credit"] = {
182803,
182804,
182805,
},
["RESUE_182816"] = {
182816,
},
["橡叶净化光束"] = {
182821,
},
["转化地狱火核心"] = {
182825,
},
["汲取能量"] = {
1256097,
},
["石血俯冲"] = {
182836,
},
["石血喷泉"] = {
182844,
},
["召唤萨特腐蚀者"] = {
182851,
},
["不稳定的地狱火仆从"] = {
182852,
},
["召唤海狸"] = {
182858,
374884,
},
["血之狂暴"] = {
182860,
},
["追随者：欧鲁诺克·裂心"] = {
182864,
},
["狂风冲击"] = {
182869,
286973,
},
["林地的祝福"] = {
182870,
},
["发射奖励目标"] = {
182873,
192414,
220051,
220065,
},
["魔火锁定"] = {
182879,
},
["圣物灌注"] = {
182886,
},
["恶毒鬼魅"] = {
182925,
},
["Launch Docks Bonus Objective - Alliance"] = {
182902,
},
["喷吐梦魇"] = {
182906,
},
["知识圣典"] = {
182910,
},
["白银之手大领主"] = {
182913,
},
["骑乘维瑟尔"] = {
182921,
209076,
215846,
232855,
},
["刷新小鬼"] = {
182922,
},
["幻像刷新"] = {
182923,
182927,
},
["点亮联盟地图"] = {
182924,
},
["Test Glowing Eye"] = {
182936,
},
["Ping Attacker"] = {
182937,
},
["Ping Attacker Bunny"] = {
182940,
},
["Summon Ariok 3"] = {
182942,
},
["邪钢护臂"] = {
235159,
},
["邪钢护腰"] = {
235160,
},
["邪钢肩甲"] = {
235161,
},
["邪钢护胫"] = {
235162,
},
["邪钢头盔"] = {
235163,
},
["邪钢手甲"] = {
235164,
},
["邪钢长靴"] = {
235165,
},
["邪钢胸甲"] = {
235166,
},
["召唤暗影幻象"] = {
183011,
183028,
183029,
183030,
183031,
183032,
183033,
183034,
183035,
183036,
183037,
183038,
183039,
183040,
183041,
183043,
183044,
183045,
183046,
183047,
183048,
183049,
},
["灵魂割裂"] = {
247957,
452436,
},
["_JKL Shadowy Red"] = {
182955,
},
["_JKL Shadowy Blue"] = {
182956,
},
["骑龙预制"] = {
182961,
},
["魔石蹄铁"] = {
233044,
},
["Attacker Grapple Area Trigger"] = {
182995,
},
["猛力重击"] = {
183001,
346813,
472896,
},
["撕裂鞭笞"] = {
183025,
},
["邪能驱逐"] = {
183050,
184241,
},
["感知弱点"] = {
183052,
},
["Scene: Oronok and Allies Inside Refuge"] = {
183053,
},
["Scene: Oronok and Allies Inside Refuge - Oronok"] = {
183055,
},
["Event - Cipher Collected"] = {
183056,
},
["侏儒飞行器"] = {
183057,
},
["Cancel Stuff At Finale"] = {
183063,
},
["骑乘飞行器"] = {
183067,
},
["James Shadowy Test"] = {
183071,
},
["Tempest's Call Bunny Area Trigger"] = {
183073,
},
["Corrupted Priest Spawn Cosmetic"] = {
183085,
},
["脚踢小鬼"] = {
183105,
183106,
},
["魔石的性质：Play Scene - Explosion"] = {
183107,
},
["战鼓"] = {
183113,
183114,
183115,
183138,
183139,
183144,
183159,
183163,
183526,
183527,
183528,
258156,
258159,
263593,
263594,
267023,
267031,
1249529,
1270850,
1297225,
1306022,
1306048,
1306064,
},
["梦魇腐蚀"] = {
183119,
224942,
},
["Launch Docks Bonus Objective - Horde"] = {
183121,
},
["恶魔召唤"] = {
183122,
},
["铭刻你的名字"] = {
183124,
183125,
183133,
183134,
191440,
191539,
191544,
},
["翻转"] = {
183136,
183137,
},
["邪能之池"] = {
183142,
184235,
184242,
184626,
186290,
233294,
234330,
236971,
252170,
},
["泰坦之陨"] = {
183143,
},
["疫病喷吐"] = {
183151,
},
["召唤鹰身人"] = {
183150,
198692,
300026,
300035,
300821,
},
["Kill Credit and Cleanup - Horde"] = {
183152,
},
["召唤辛达尔残骸"] = {
183154,
},
["刷新恶魔卫士"] = {
183157,
},
["_JKL Test Possess"] = {
183171,
},
["开瓶"] = {
183172,
},
["龙血佳酿"] = {
183180,
},
["Drinking Precast"] = {
183181,
210005,
215285,
},
["JKL - ABA - Swift Dodge <Passive>"] = {
183182,
},
["JKL - ABA - Swift Dodge <Effect>"] = {
183183,
},
["移到左边"] = {
183187,
},
["移到中间"] = {
183188,
},
["移到右边"] = {
183189,
},
["点亮部落地图"] = {
183190,
},
["Tracking Quest - Throne of Kil'jaeden"] = {
183200,
183203,
},
["顺势挥砍"] = {
183202,
},
["苦痛契约"] = {
183205,
},
["骑乘酒桶"] = {
183213,
},
["军团刷新"] = {
230280,
},
["维库爆破"] = {
183228,
},
["摧毁邪能导管"] = {
183229,
183230,
183231,
},
["教程视角"] = {
183236,
183237,
},
["抓钩碰撞"] = {
183240,
},
["Inspiring Light"] = {
183242,
183244,
183338,
184769,
},
["释放雏鸟"] = {
183245,
},
["Aggro Party Animals"] = {
183250,
183253,
},
["烈焰滔天"] = {
190048,
},
["Scene: Aerial Diagnostic System"] = {
183258,
183259,
},
["坐腿上"] = {
183260,
183261,
183310,
183311,
183312,
183313,
},
["重型武器"] = {
183264,
},
["求救信号"] = {
183266,
183267,
449817,
449818,
449829,
449831,
470354,
},
["魔石炉渣"] = {
183278,
184181,
184308,
},
["魔石锭"] = {
183279,
},
["高温魔石锭"] = {
183280,
},
["魔石腕甲"] = {
183281,
},
["魔石护指"] = {
183283,
},
["特制的短线炸药"] = {
183289,
282359,
},
["召唤蒂萨·热炉"] = {
183294,
183295,
},
["神王场景"] = {
183296,
183300,
183301,
},
["召唤萨缪尔修士"] = {
183297,
183298,
},
["快速爆破"] = {
252166,
},
["修蹄"] = {
183315,
},
["Super Fel Casting"] = {
183322,
},
["Cannonballs Scene"] = {
183341,
225502,
},
["Nature Cosmetic Channel"] = {
183343,
},
["Blackfang Visual"] = {
183351,
},
["打破枷锁"] = {
183352,
},
["快速跳跃"] = {
183355,
1281788,
},
["动态尸体变形"] = {
183358,
183360,
},
["邪能祭礼"] = {
183361,
183372,
},
["搭乘载具"] = {
183944,
183982,
188403,
188424,
188533,
188718,
188730,
190262,
190316,
192550,
198178,
205064,
211025,
211702,
215636,
215637,
218009,
224773,
224979,
225192,
225451,
234082,
240676,
243683,
245830,
251347,
256857,
256881,
256929,
257799,
257816,
260342,
261371,
261381,
263610,
263670,
263671,
266183,
268757,
275076,
279440,
279949,
280294,
280945,
280946,
280947,
280948,
280949,
280950,
280951,
280952,
280953,
280954,
280955,
280956,
280957,
280958,
280959,
280961,
280962,
281058,
281059,
281314,
281587,
281691,
281700,
288633,
291544,
294743,
295571,
296747,
297724,
304227,
317119,
317591,
319571,
320832,
330992,
332636,
338482,
340663,
342518,
345273,
355241,
355869,
356880,
364984,
381248,
383330,
409511,
409795,
415801,
417472,
419579,
421644,
426813,
427336,
427345,
427350,
427426,
427526,
427528,
430116,
430213,
431395,
432589,
434061,
438449,
438450,
438451,
438452,
438453,
438454,
438455,
438456,
438457,
438458,
438459,
438493,
445780,
1215239,
1225956,
1237719,
1243087,
1252122,
1256030,
1271207,
1282528,
1285748,
1285900,
1325690,
},
["Reverse Cast Ride Dreadwing Dropoff"] = {
183364,
},
["充能中"] = {
218420,
218430,
232309,
253865,
293423,
293462,
293472,
300978,
306969,
306972,
350637,
363154,
401364,
},
["颤雷"] = {
277164,
},
["龟裂破碎"] = {
183379,
},
["泰坦之旅"] = {
183381,
},
["部族知识：会谈"] = {
183392,
},
["强制锻造"] = {
183400,
},
["白日梦魇"] = {
183404,
},
["传送：圣光之愿礼拜堂"] = {
183405,
},
["召唤肯瑞托魔导师"] = {
183406,
},
["仁慈光环"] = {
183415,
295654,
},
["黎明祝福"] = {
183416,
333122,
337747,
385127,
462807,
463422,
1241948,
},
["嘿，穆林！"] = {
183421,
},
["B-2人力转运器"] = {
183422,
},
["静电漩涡"] = {
183424,
183427,
183453,
259997,
260006,
260007,
260013,
260014,
260020,
},
["释放梦魇"] = {
183428,
306654,
},
["大首领之地"] = {
183429,
},
["粘性胆汁"] = {
183430,
183443,
},
["乘坐火箭"] = {
183431,
274332,
274510,
},
["Emerge Test"] = {
183437,
},
["Distress Signal Visual"] = {
183439,
},
["抑魔金"] = {
183440,
183441,
183442,
183484,
193027,
193028,
193029,
193030,
193031,
193032,
193033,
193034,
193035,
193036,
193037,
193038,
193039,
193040,
193041,
193042,
193043,
207520,
},
["耗尽燃料"] = {
183445,
183446,
},
["幻像帷幕"] = {
183447,
},
["教学视角"] = {
183450,
183451,
},
["软脚蟹"] = {
183456,
},
["强力碾压"] = {
183457,
184424,
188147,
},
["接住箱子"] = {
183458,
},
["模块造成伤害-25%"] = {
183467,
},
["结束飞行"] = {
183471,
191803,
191804,
},
["剑"] = {
183472,
246038,
},
["神圣祈祷"] = {
193703,
193715,
193725,
193734,
193741,
193823,
193835,
193836,
193855,
193858,
193881,
193882,
193961,
193962,
193994,
193995,
196600,
},
["洗脑头盔"] = {
183481,
},
["误点"] = {
183485,
},
["死亡边缘"] = {
183486,
191056,
},
["碾压时刻"] = {
183494,
},
["鼓舞农民"] = {
183500,
},
["冒泡的神秘药水"] = {
183501,
183505,
},
["最近目标清除仇恨打击"] = {
183504,
},
["元素灌注"] = {
198735,
},
["充能邪能：粉碎"] = {
183509,
},
["召唤恶魔卫士指挥官"] = {
183511,
},
["邪能护盾"] = {
183514,
184538,
184949,
199103,
206638,
231831,
245218,
248623,
249131,
254364,
1217415,
1217989,
},
["邪能操纵"] = {
183515,
},
["充能邪能：新星"] = {
183516,
},
["护盾水晶死亡"] = {
183518,
},
["魔焰射击"] = {
183529,
},
["锤"] = {
183534,
},
["尖刺之舌"] = {
183538,
183539,
183540,
194846,
194851,
194852,
199176,
199178,
199187,
199335,
204136,
205417,
205418,
216910,
276314,
},
["Teleport to Dest"] = {
183544,
321022,
},
["蛆虫呼唤"] = {
183548,
183554,
183573,
},
["Drain Removed Test"] = {
183552,
},
["欧沃斯巴克的控制器"] = {
183557,
},
["腐臭之池"] = {
183560,
193605,
},
["手工魔石手甲"] = {
183562,
},
["Tanaan 6.2 - Fel Forge - Engineer Carrying Crate"] = {
183563,
},
["Tanaan 6.2 - Fel Forge - Engineer Drop Crate"] = {
183564,
},
["摧毁铁箍板条箱"] = {
183572,
184470,
},
["黑暗意图"] = {
268074,
269507,
},
["邪影爆裂"] = {
183634,
189430,
},
["碎裂猛击"] = {
183605,
183606,
183618,
183619,
183620,
183628,
186369,
199394,
199414,
199462,
199504,
199505,
203777,
203778,
203780,
261646,
359743,
390256,
447204,
447232,
447243,
1233583,
1315446,
},
["腐化烈焰"] = {
422420,
470226,
},
["锯齿圆盘"] = {
183633,
},
["搬运货堆"] = {
183635,
},
["Haunting Soul Notification"] = {
183644,
},
["召唤暗夜游魂"] = {
183664,
},
["邪焰战锤"] = {
183671,
},
["地狱火炮"] = {
183675,
185007,
185596,
200461,
200462,
200463,
200464,
224955,
224956,
224957,
224958,
224959,
224960,
},
["沼泽之力"] = {
183693,
},
["神秘沼泽水果"] = {
183694,
},
["Demon Threat Ping"] = {
183696,
184649,
185446,
187816,
196225,
},
["1000 Threat to Current Target"] = {
183697,
},
["激励战吼"] = {
183698,
},
["跳跃猛击"] = {
203946,
203947,
1245157,
},
["爆破重击"] = {
183707,
218684,
218686,
218687,
316517,
316518,
316520,
1306017,
1306049,
1306056,
},
["召唤提里奥"] = {
183717,
183738,
},
["召唤狮鹫骑士"] = {
183727,
},
["恶魔污染"] = {
183728,
183729,
184431,
189235,
189986,
},
["天选者之光"] = {
183730,
250384,
},
["围猎者传送门"] = {
183733,
183735,
183739,
},
["射击骷髅"] = {
183736,
},
["失落的军团：完成"] = {
183741,
},
["花粉云团"] = {
326703,
367180,
},
["坠星"] = {
202342,
202445,
423017,
},
["摧毁邪能碎片"] = {
183753,
},
["_JKL No Items Test"] = {
183754,
},
["花粉疫苗"] = {
183756,
},
["Buff Cover A"] = {
183761,
},
["毁灭蘑菇"] = {
270153,
327995,
328000,
415560,
415561,
1221975,
1221980,
},
["召唤邪芒小鬼"] = {
183771,
},
["瓦解之怒"] = {
183782,
},
["反物质"] = {
183786,
183799,
364885,
1243700,
1243701,
1243703,
1250051,
},
["丢下炎狱弹药"] = {
183792,
},
["携带炎狱弹药"] = {
183793,
},
["召唤恶魔卫士队长"] = {
183796,
},
["召唤艾瑞达"] = {
183798,
184418,
210085,
},
["惩戒之魂"] = {
183809,
},
["催化咆哮"] = {
183814,
185221,
},
["邪能塑形"] = {
183815,
},
["摧毁恶魔之门"] = {
183816,
226984,
},
["召唤波尼"] = {
183818,
186926,
},
["神圣剑舞"] = {
183823,
183824,
183825,
184959,
},
["1点伤害"] = {
183826,
},
["大领主之手"] = {
183827,
185269,
},
["死亡烙印"] = {
187622,
189003,
},
["地狱火攻城坦克死亡"] = {
183829,
},
["恐惧猎犬传送"] = {
183830,
},
["圣洁打击"] = {
183831,
183832,
183833,
},
["圣殿骑士之道"] = {
183835,
},
["放弃任务"] = {
183836,
188826,
199206,
204329,
204759,
204761,
204796,
204797,
204798,
204799,
204800,
204801,
205539,
206975,
206976,
208995,
209145,
209146,
210008,
210454,
210455,
211274,
211275,
211598,
211599,
214365,
214367,
217388,
218024,
219651,
220474,
221624,
221848,
221849,
221897,
222013,
222055,
222096,
222161,
222184,
222246,
222301,
222315,
223167,
225180,
227957,
229723,
230405,
230896,
231076,
231077,
231078,
231079,
231080,
231081,
231082,
231083,
231084,
231085,
231087,
231088,
231091,
231092,
231095,
231096,
231097,
231098,
231099,
231101,
231102,
231103,
231105,
231106,
231107,
231108,
231109,
231110,
231111,
231113,
231116,
231117,
231118,
231119,
231120,
231121,
231122,
231123,
231125,
231126,
231131,
231132,
231134,
231135,
231138,
231139,
231140,
231141,
231148,
231149,
231560,
232042,
233122,
233231,
240129,
243649,
243650,
247210,
251199,
261584,
261585,
262779,
262780,
262792,
263166,
270990,
272387,
273171,
274630,
275694,
290324,
290326,
290327,
290329,
290330,
290331,
301724,
313456,
316619,
316683,
319969,
321682,
324924,
344683,
344684,
345038,
346563,
346567,
346765,
356887,
456343,
1293188,
1293284,
},
["正在射击"] = {
183838,
},
["传送门消失"] = {
183842,
},
["纳鲁之声"] = {
183844,
184756,
184757,
},
["亚历山德罗斯的复仇"] = {
183845,
},
["邪焰护盾"] = {
183847,
205826,
214717,
217806,
240377,
1270412,
},
["平息的渴望"] = {
183848,
},
["嗜血之刃转化"] = {
183850,
},
["邪火爆炸"] = {
183853,
},
["更改名称"] = {
183855,
466245,
466247,
466249,
},
["恶魔羁绊"] = {
183866,
183884,
183891,
183892,
},
["Laughing Skull Mask On Top of Head"] = {
183867,
},
["犹比的目标"] = {
183869,
},
["朱倍尔的目标"] = {
183877,
},
["Cosmetic - Big Fire Explosion and Nova"] = {
183880,
},
["Cosmetic - Blacksmith Water Steam Impact - In Front of You"] = {
183882,
},
["流血事件"] = {
183893,
},
["折磨之链"] = {
465724,
},
["召唤无名君王"] = {
183911,
},
["撕裂嚎叫"] = {
183917,
186919,
189612,
216843,
},
["裂缝推进"] = {
183925,
},
["大军压境：蛛王沃拉斯死亡02 - TH对话"] = {
183937,
},
["限制燃料"] = {
183945,
250001,
},
["7.0 Artifact Treasure - Interact Effect - Good - Beam"] = {
183954,
},
["召唤邪焰地狱火"] = {
183956,
},
["受伤的德鲁伊"] = {
183958,
},
["轰鸣碾压"] = {
183960,
},
["7.0 Artifact Treasure - Summon Stalker - Good"] = {
183966,
184026,
},
["Shadow Channeler Notification"] = {
183971,
},
["邪能免疫"] = {
183974,
},
["TEMP - DEBUG - Creature Area Trigger Test"] = {
183976,
},
["Demon Invasion Vignette Marker Test"] = {
183980,
},
["Demon Invasion Vignette Marker Test (100 Yds)"] = {
183981,
},
["刷新幼龙"] = {
183986,
},
["主母的盲目怒火"] = {
183987,
},
["Stage 1 Crystal Hint"] = {
183988,
224822,
},
["致命创伤"] = {
183989,
247540,
},
["殉道者之光"] = {
447985,
447988,
447998,
},
["表达敬意"] = {
183999,
184000,
223415,
251373,
285525,
305185,
461042,
1243274,
},
["Despawn Images"] = {
184008,
},
["进入梦魇战斗阶段"] = {
184011,
},
["邪能契约"] = {
387432,
387437,
},
["Leave Combat Check"] = {
184019,
184020,
},
["定时爆炸"] = {
184022,
},
["Stomach Spirit Cosmetics"] = {
184024,
},
["梦魇爆破"] = {
184029,
},
["解除炸弹"] = {
184033,
},
["护子狂怒"] = {
184039,
},
["Activate Stomach Add"] = {
184040,
184041,
184042,
},
["利刃"] = {
184046,
184050,
316422,
1272138,
},
["腐化吐息"] = {
218755,
218756,
218757,
218758,
},
["_JKL GetVehiclePassengersTargetingTest"] = {
184051,
},
["召唤玛克斯韦尔·泰罗索斯"] = {
184052,
204822,
},
["斧"] = {
184055,
281075,
351314,
356904,
410526,
},
["Rumbling Earth"] = {
184064,
308971,
309031,
309318,
},
["腐化之箭"] = {
189599,
},
["Restrict Targeting"] = {
184068,
271242,
313020,
},
["Corruption Bolt"] = {
184072,
},
["燃烧重击"] = {
198597,
},
["Tendril Throw"] = {
184078,
184079,
},
["互动目标唤起"] = {
184080,
},
["取消光环"] = {
184081,
201235,
204353,
208208,
215022,
215839,
217871,
218616,
219421,
220010,
221727,
221861,
226784,
228755,
228757,
229006,
229444,
229730,
230956,
231639,
232206,
232814,
233108,
233345,
233852,
233964,
235057,
237629,
247286,
247404,
248215,
253858,
254217,
254518,
254740,
254957,
255959,
256023,
256169,
259345,
260484,
260558,
275035,
292342,
292470,
300352,
316589,
317287,
322361,
322524,
325150,
325659,
350727,
360348,
367900,
387891,
391253,
396438,
430210,
1259611,
},
["飞往达拉然"] = {
184082,
184083,
184084,
184213,
191715,
191718,
191720,
191723,
195171,
195270,
197572,
199693,
201016,
202105,
208341,
212060,
212065,
212073,
217082,
217083,
217088,
217089,
224109,
},
["召唤提里奥和泰罗索斯"] = {
184085,
184086,
184087,
},
["血腥圆舞"] = {
184090,
},
["嘴里叼着鱼"] = {
184091,
},
["魅惑营救"] = {
184093,
189904,
199813,
199815,
204414,
204421,
},
["无羁增长"] = {
184095,
184372,
184373,
},
["残余能量"] = {
184096,
184101,
186534,
393605,
393606,
},
["原始潜行"] = {
184097,
},
["Tracking Quest - The Iron Front"] = {
184099,
184106,
},
["Rescue Ally Area Trigger"] = {
184104,
},
["电网"] = {
184110,
},
["战地口粮"] = {
184112,
184115,
},
["硝基喷射器"] = {
184114,
},
["自身传送 - 塞纳留斯林地"] = {
184131,
},
["追随者：阿里乌克"] = {
184133,
},
["战争戈隆空袭"] = {
184163,
184192,
},
["召唤格拉茜拉"] = {
184169,
},
["破碎之魂"] = {
184186,
1226493,
},
["灵魂影像"] = {
184173,
303616,
303786,
307373,
307390,
313240,
329309,
},
["原始斜掠"] = {
184175,
},
["原始撕咬"] = {
184180,
},
["硬化魔石锭"] = {
184182,
184309,
},
["高温硬化魔石锭"] = {
184183,
},
["亚光硬化魔石护臂"] = {
184184,
},
["硬化魔石护臂"] = {
184185,
},
["粘稠点心"] = {
184187,
},
["THE IRON FRONT TEST"] = {
184191,
},
["火箭升空！"] = {
184194,
246719,
},
["折磨屏障"] = {
184198,
186786,
189683,
},
["小型高温金属碎片"] = {
184214,
},
["中型高温金属碎片"] = {
184215,
},
["大型高温金属碎片"] = {
184216,
},
["废金护指"] = {
184217,
},
["废金护掌"] = {
184218,
},
["废金护手"] = {
184219,
},
["废金腕甲"] = {
184220,
},
["中立旗帜"] = {
184221,
},
["解救拷问者俘虏"] = {
184224,
},
["Sargerei Dominator Notification"] = {
184230,
},
["混沌之刃"] = {
184236,
337567,
408122,
},
["颤抖！"] = {
184238,
},
["草药师的简易铲子"] = {
184240,
},
["纳沙尔之喉队列"] = {
184245,
228712,
},
["伊瑟拉之怒"] = {
184253,
184254,
185887,
187586,
187587,
187588,
187589,
193185,
193186,
193205,
193206,
193207,
193208,
193487,
193488,
},
["邪能灼烧"] = {
217521,
222051,
239642,
248500,
},
["欢欣"] = {
184258,
},
["保护符文"] = {
184260,
},
["召唤骑士领主布拉德瓦罗"] = {
184261,
},
["召唤麦拉·黎明之刃"] = {
184262,
},
["胜利暴怒"] = {
184267,
},
["Toggle Finale"] = {
184269,
},
["邪炽冲刺"] = {
184277,
184283,
185049,
193658,
222035,
},
["打破束缚"] = {
184285,
208171,
},
["灵魂之匣"] = {
273851,
},
["我是一张地精地图"] = {
184299,
},
["伊瑟拉的援助"] = {
184304,
},
["扣好绳钩！"] = {
184307,
351401,
351402,
352474,
352475,
352496,
352531,
354211,
},
["魔石碎片"] = {
184310,
},
["解救玛维"] = {
184311,
},
["魔石炉渣结块"] = {
184312,
},
["硬化魔石铸块"] = {
184313,
},
["高温硬化魔石铸块"] = {
184314,
},
["硬化魔石钉"] = {
184315,
},
["死眼"] = {
184324,
},
["Vision of Death Summon"] = {
184326,
184594,
},
["谵妄阶梯"] = {
184327,
304726,
304728,
304733,
304735,
304792,
304794,
304797,
304812,
304814,
},
["播下世界之种"] = {
184332,
},
["夺取据点击杀嘉奖"] = {
184333,
},
["红热的魔石锭"] = {
184336,
},
["魔石胫甲"] = {
184337,
},
["魔石护踵"] = {
184338,
},
["魔石护足"] = {
184339,
},
["魔石鞋底"] = {
184340,
},
["魔石面甲"] = {
184341,
},
["魔石圆顶"] = {
184342,
},
["魔石颈圈"] = {
184343,
},
["手工魔石长靴"] = {
184344,
},
["手工魔石头盔"] = {
184345,
},
["啸风战斧"] = {
184350,
184370,
},
["狂怒回复"] = {
184364,
316474,
397410,
397411,
397412,
},
["Spirit Cosmetics"] = {
184375,
184451,
},
["简易矿锄"] = {
184376,
},
["永久假死（25码AOE，昏迷，无法追踪，免疫PC，免疫NPC）"] = {
184390,
},
["血腥穿刺"] = {
184399,
184411,
184415,
},
["奖励目标：骨头"] = {
184400,
},
["雕饰魔石护臂"] = {
184403,
},
["硫磺覆盖护臂"] = {
184405,
},
["硫壳护臂"] = {
184407,
},
["精工魔石护臂"] = {
184408,
},
["威压"] = {
184409,
},
["幻影刷新"] = {
184413,
},
["高射炮轰击"] = {
184420,
184427,
186304,
},
["携带标枪"] = {
184426,
305753,
324308,
},
["Makrura Water Cosmetic Channel"] = {
184432,
},
["Clean Up Cover"] = {
184434,
},
["动荡的灵魂"] = {
186634,
243275,
318894,
1249198,
},
["石头泰坦"] = {
184443,
},
["Demon Hunter: Learn New Ability Spell Visual Test"] = {
184444,
},
["踢纸片"] = {
184446,
},
["Treasure Trap Explosion Spawn"] = {
184462,
},
["恶臭之息"] = {
184464,
208504,
208505,
219583,
},
["囚禁水元素"] = {
184467,
},
["泰坦光束"] = {
184468,
},
["提振精神"] = {
210544,
210549,
},
["虚空阴霾"] = {
184475,
},
["Jump to Ground Cosmetic"] = {
184483,
184768,
},
["地狱硫磺"] = {
191970,
},
["宠物坐下/卧倒/跳舞/使用/特殊效果"] = {
184506,
},
["我是钢铁部落运输船"] = {
184512,
},
["Cooldown: Creature Special 1 (3s)"] = {
184517,
},
["召唤加洛德"] = {
184520,
187210,
},
["运输船爆炸"] = {
184522,
},
["陨落流星"] = {
184524,
},
["魔法爆发冲击（base/offset up）"] = {
184536,
},
["沉没"] = {
184544,
234214,
306149,
},
["帷幕"] = {
184546,
},
["帷幕清除"] = {
184547,
},
["黑水树妖引导"] = {
184548,
},
["恐慌！"] = {
184549,
247279,
269278,
411635,
},
["被亵渎的遗体"] = {
184550,
},
["梦魇之门"] = {
184555,
204617,
208573,
208725,
208738,
312722,
},
["Reverse Cast Ride Skeletal Gryphon Dropoff"] = {
184569,
},
["Launch Docks Intro Quest"] = {
184570,
184577,
197203,
197204,
},
["阿卡塔的幻象"] = {
184572,
184581,
},
["灌注暗影"] = {
184573,
308080,
309785,
},
["扭曲之光披风"] = {
184574,
},
["公正之剑"] = {
283580,
294072,
357784,
363971,
},
["转动符文石"] = {
184579,
},
["召唤符文石"] = {
184582,
184792,
184794,
192155,
192156,
192157,
},
["盯紧目标：召唤地狱火球兔子"] = {
184583,
},
["激活符文石"] = {
184585,
208815,
208816,
216204,
},
["致死之触"] = {
184586,
},
["激活石柱开始"] = {
184588,
},
["消除符文石"] = {
184589,
184796,
184797,
},
["圣光炸弹安放提示"] = {
184598,
},
["清除全部光环"] = {
184609,
189878,
},
["奴役意志"] = {
184615,
},
["Darkmoon Gnoll Achievement Spell"] = {
184616,
},
["堕落君王的祝福"] = {
184624,
},
["召唤阿古斯之手"] = {
184625,
184661,
184663,
184664,
184667,
184668,
184706,
184708,
184711,
184712,
184713,
184715,
186153,
186154,
186156,
186157,
186173,
186174,
186175,
186176,
},
["安抚宠物"] = {
184634,
},
["阿里乌克死亡"] = {
184642,
},
["Val'sharah - Fall of the Awakened Scene - JSB"] = {
184643,
},
["失落的灵魂"] = {
184646,
304043,
415007,
},
["致命射击"] = {
184647,
221113,
221114,
260393,
260395,
269502,
294171,
336048,
355069,
},
["恶魔煽动者"] = {
184648,
},
["邪能绽放"] = {
184653,
184654,
},
["梦魇幻影"] = {
203025,
203909,
204084,
},
["Cosmetic Water Explosion Toss (Large)"] = {
184659,
},
["幻象形态"] = {
184669,
},
["嚎哭恐魔"] = {
184679,
184680,
184683,
184684,
},
["格拉茜拉冻结"] = {
184691,
},
["Copy Name and Look"] = {
184694,
},
["Player Death Ping"] = {
184695,
184702,
},
["火焰光束"] = {
184699,
206710,
246536,
419300,
423258,
423653,
1291473,
},
["Clone Player Appearance"] = {
184701,
266179,
},
["燃烧之手"] = {
184703,
260575,
},
["阿莱利的恶魔审问：镰刀光束"] = {
184710,
},
["黑水守护者引导"] = {
184716,
},
["特殊"] = {
184717,
184718,
184719,
184786,
},
["木桶"] = {
184728,
184741,
184751,
184752,
186818,
186821,
210265,
211063,
271183,
},
["搬运木桶"] = {
184732,
184733,
},
["苍穹石"] = {
184735,
184737,
184738,
184758,
},
["召唤传送门守卫者"] = {
184739,
190402,
190403,
190404,
190405,
},
["召唤传送门小鬼"] = {
184742,
},
["召唤传送门恶犬"] = {
184743,
},
["被困的愤怒卫士入侵者：永久装死 w/ 在冰冻建筑中敬礼"] = {
184744,
},
["邪钢的艺术：Play Scene - Triple Hit"] = {
184749,
},
["装填木桶"] = {
184755,
},
["磨砺刀锋"] = {
184759,
},
["灵魂熊（召唤）"] = {
184765,
},
["复制我！（自身）"] = {
184766,
},
["不朽暴君"] = {
184770,
},
["守备官的活力"] = {
184771,
},
["加入战斗：召唤大法师卡德加"] = {
184775,
},
["Overrun and Overgrown Kill Credit"] = {
184789,
},
["阿里乌克逃跑"] = {
184791,
184795,
},
["搅动"] = {
184793,
255615,
},
["激活石柱取消"] = {
184798,
},
["召唤元素防御者"] = {
184803,
},
["追随者：女伯爵莉亚德琳"] = {
184818,
},
["追随者：奥伯妮·亮鬃"] = {
184819,
},
["鲁莽易伤"] = {
184824,
},
["追随者：守备官波鲁斯"] = {
184825,
},
["火炬火焰图像"] = {
184830,
},
["焚香图像"] = {
184831,
},
["辐照"] = {
184832,
},
["灰烬"] = {
184833,
186015,
316820,
355559,
356198,
393785,
405654,
405655,
},
["闪光之手"] = {
184834,
335359,
},
["悬浮动画替换物"] = {
184840,
},
["_JKL Hotfix Test - New Spell + Visual"] = {
184841,
},
["正义之刃"] = {
184843,
},
["圣洁剑刃"] = {
184848,
184849,
184850,
},
["复仇风暴"] = {
184851,
184855,
},
["辐射源"] = {
184852,
184853,
184854,
},
["辐射疫病"] = {
469076,
},
["坚韧守卫"] = {
334993,
1225672,
},
["阿卡塔对话"] = {
184882,
192524,
192525,
192527,
},
["7.0 Artifact Treasure - Altar - Prayer"] = {
184883,
},
["Legion Structure Spawn Cosmetic"] = {
184892,
},
["邪恶缠绕"] = {
184968,
},
["碎裂冰枪"] = {
185058,
},
["熠辉之光"] = {
185100,
},
["纳鲁的训诫"] = {
185103,
},
["痊愈"] = {
223347,
},
["退潮"] = {
185201,
429045,
1242662,
},
["战术突入"] = {
186604,
},
["狂战士之怒"] = {
185230,
237947,
1236727,
1236728,
1241723,
},
["枷锁酷刑"] = {
184942,
184943,
},
["符文防护"] = {
454788,
},
["死亡感知"] = {
469642,
},
["控制大地仆从"] = {
184935,
},
["视线冲击"] = {
1246923,
},
["召唤暴风城骑士"] = {
184951,
},
["7.0 Artifact Treasure - Altar - Prayer Puddle"] = {
184953,
},
["7.0 Artifact Treasure - Altar - Prayer Lightning"] = {
184962,
},
["收回战斧"] = {
184970,
},
["混乱宝珠"] = {
185028,
195050,
195052,
1263940,
1263943,
1263950,
1263953,
1264232,
},
["魔犬刷新"] = {
184973,
},
["奈瑟拉之光（周期性）"] = {
184977,
},
["愤怒卫士刷新"] = {
184981,
},
["链接右上"] = {
184988,
264563,
},
["链接左上"] = {
184992,
264564,
},
["链接右下"] = {
184993,
264565,
},
["打碎精魂"] = {
184994,
185006,
305366,
305368,
},
["链接左下"] = {
184995,
264566,
},
["治疗检测"] = {
184998,
},
["Scene: Velhari/Gorefiend Talk - Summon Velhari"] = {
185009,
},
["献祭姿势"] = {
185010,
},
["投石器 A"] = {
185012,
},
["聚焦混乱"] = {
328438,
},
["7.0 Artifact Treasure - Detected DK/Paladin"] = {
185018,
},
["作战动员！"] = {
185020,
185021,
185023,
185025,
},
["投石器 B"] = {
185022,
},
["Tyr's Hand Visual"] = {
185029,
185031,
},
["遭遇符文先知"] = {
185032,
},
["冥狱深渊传送"] = {
185033,
185037,
},
["帮沙考尔先生办件事：召唤瑟斯卡·西范"] = {
185045,
},
["开始事件"] = {
185051,
241025,
313103,
323514,
343000,
414211,
},
["帮沙考尔先生办件事：召唤克里夫·雷山"] = {
185054,
},
["帮沙考尔先生办件事：召唤文雅的洛什"] = {
185056,
},
["召唤战士精魂"] = {
185060,
253532,
},
["打破长枪"] = {
185061,
398998,
},
["召唤秘法师精魂"] = {
185063,
},
["召唤龙骑兵精魂"] = {
185064,
},
["净化之灰烬使者"] = {
185068,
198754,
199685,
},
["蓟叶藤蔓"] = {
185069,
},
["召唤灰烬使者"] = {
185070,
185078,
},
["释放月翼精灵龙"] = {
185071,
225082,
234146,
},
["帮沙考尔先生办件事：召唤绿皮格蕾丝"] = {
185073,
},
["召唤被释放的月翼精灵龙"] = {
185076,
},
["无尽决心"] = {
185086,
},
["远古守护者的祝福"] = {
185088,
},
["英姿勃发"] = {
185089,
185090,
192944,
320973,
320980,
335034,
382310,
1234618,
1264923,
},
["吸盘猛击"] = {
185096,
277375,
},
["Ping Legion Invaders"] = {
185111,
},
["骑乘夜鬃"] = {
185112,
},
["投掷荆棘"] = {
185113,
186638,
},
["邪能冲撞"] = {
185117,
192611,
195072,
197514,
197515,
197518,
197922,
197923,
199737,
200879,
202817,
202829,
205066,
208101,
223107,
223109,
239813,
290322,
290323,
290332,
344865,
346123,
389659,
394564,
418000,
427747,
427785,
427857,
427867,
427873,
427891,
427909,
429365,
429370,
429469,
429475,
429505,
1222992,
1222993,
1223034,
1223042,
1223068,
1223069,
1223076,
1223097,
1223109,
1224987,
1225005,
1233860,
1233861,
1233863,
1233923,
1233959,
},
["邪刃挥砍"] = {
212950,
},
["召唤吉尔尼斯皇家卫兵"] = {
185122,
},
["Abhorrent"] = {
185124,
},
["召唤机械侏儒修补匠"] = {
185125,
},
["Item - Monk T18 Mistweaver 2P Bonus"] = {
185126,
},
["携带破布"] = {
185132,
},
["能量电弧"] = {
386135,
386141,
386240,
386242,
},
["符文狂乱"] = {
185151,
},
["召唤梦魇刃豹"] = {
185161,
},
["精通：恶魔形态"] = {
185164,
},
["水兵图像"] = {
185166,
},
["恢复满生命值"] = {
185176,
},
["斧劈"] = {
185177,
},
["钢铁炮台"] = {
185184,
},
["末日领主变形"] = {
185192,
185193,
185194,
185196,
185198,
},
["Gossip Interact"] = {
185195,
209897,
245551,
},
["野兽亲和"] = {
185202,
356962,
},
["魔能瀑布：场景 - 巨龙举起庞大的水晶"] = {
185203,
},
["凶暴野兽激活"] = {
185204,
},
["Phantasmal Resonance Spawn"] = {
185243,
},
["痛苦"] = {
185244,
187724,
199405,
223296,
226494,
278860,
340394,
350766,
457513,
},
["General Trigger 1 to Target"] = {
185246,
},
["醉酒水兵图像"] = {
185247,
},
["召唤幻影共鸣"] = {
185251,
},
["Scene: Oronok Destroys Wall - Yrel"] = {
185253,
},
["Scene: Oronok Destroys Wall - Drek'thar"] = {
185254,
},
["Empower Spire Visual"] = {
185256,
185257,
186633,
},
["Item - Monk T18 Mistweaver 4P Bonus"] = {
185258,
},
["格罗玛什"] = {
185263,
185578,
190734,
},
["为了联盟！"] = {
279533,
289062,
418047,
425720,
460680,
},
["载具光环"] = {
185270,
257384,
},
["阿加诺斯25%对话"] = {
185271,
},
["Earth Channeling Level 2"] = {
185272,
},
["混沌风暴"] = {
185279,
},
["复活艾琳迪亚"] = {
185285,
},
["Scene: Oronok Destroys Wall - A"] = {
185286,
},
["萃取精魂"] = {
185287,
185722,
},
["指引道路标记垂直"] = {
185290,
},
["指引道路标记水平"] = {
185292,
},
["Item - Druid T18 Restoration 2P Bonus"] = {
185294,
},
["地狱火刷新 v2"] = {
185302,
185303,
},
["召唤暗魔萨特"] = {
185305,
},
["地狱火刷新v2"] = {
185309,
185310,
},
["猩红之瓶"] = {
1293149,
},
["侵蚀之影"] = {
185314,
197551,
197578,
212267,
},
["Conversation - Finale Gul'dan Shouts at Player"] = {
185316,
},
["Scene: Gul'dan After Cyrukh Killed - Gul'dan"] = {
185317,
},
["邪能锁链"] = {
185322,
186589,
216819,
230875,
232717,
},
["狡诈打击"] = {
185325,
},
["Scene: Oronok and Allies Inside Refuge - Yrel"] = {
185332,
},
["Scene: Oronok and Allies Inside Refuge - Drek'thar"] = {
185336,
},
["Set Health 50% and State Dead"] = {
185341,
},
["召唤空军统帅石衣"] = {
185342,
},
["暗影逆流"] = {
185343,
185348,
185349,
},
["最近进行过直升"] = {
185344,
},
["Doug Test - Phase Shift Spell"] = {
185346,
},
["Scene: Oronok and Allies Inside Refuge - Shamans"] = {
185351,
},
["Aura - Shards Gathered"] = {
185352,
},
["被迷惑"] = {
185354,
292111,
292115,
292116,
},
["在天火号上"] = {
185359,
},
["Shivering Ashmaw Cub Area Trigger"] = {
185363,
},
["圣殿骑士之力"] = {
185368,
},
["暗月冒险者"] = {
185387,
185391,
},
["血之狂怒"] = {
185388,
},
["破碎践踏"] = {
185389,
185395,
257767,
257768,
},
["影像展示台"] = {
185396,
186956,
},
["Item - Druid T18 Restoration 4P Bonus"] = {
185397,
},
["Item - Monk T18 Brewmaster 2P Bonus"] = {
185398,
},
["Item - Monk T18 Brewmaster 4P Bonus"] = {
185399,
},
["石血毒药隐藏"] = {
185403,
},
["邪暴狂风"] = {
185406,
185407,
},
["重槌"] = {
185409,
270022,
271371,
271484,
275366,
275654,
276164,
445706,
445741,
455022,
471760,
},
["小小的奖励 - 发抖的灰喉熊崽"] = {
185412,
},
["Holy Channeling Level 2"] = {
185414,
190933,
},
["TEST LOL"] = {
185423,
},
["不稳定的喷发"] = {
307583,
307587,
334191,
336408,
336413,
336467,
339257,
453044,
453046,
453057,
455156,
462251,
462253,
462255,
1226111,
},
["Allow Shivering Bear Cub Quest"] = {
185439,
},
["威胁军团入侵者"] = {
185441,
},
["硝基电能起搏"] = {
185572,
185573,
},
["撕成碎片"] = {
185450,
185451,
203666,
215920,
},
["传送至底层"] = {
185453,
187745,
},
["传送至中层"] = {
185454,
187744,
},
["绝望之链"] = {
185456,
},
["术士召唤"] = {
185463,
},
["Custom 01 Loop"] = {
185486,
},
["Custom 02 Loop"] = {
185487,
},
["Custom 03 Loop"] = {
185488,
},
["Mining Trap - Leystone Deposit"] = {
185496,
},
["吞噬梦魇"] = {
214488,
214490,
},
["召唤瑞苏A"] = {
185505,
},
["创建要塞：神器"] = {
185506,
192190,
192191,
309389,
309390,
393759,
462901,
},
["NPC  Aggro Area Trigger Large"] = {
185507,
},
["毁灭攻击"] = {
185509,
204235,
421865,
421867,
},
["暗影之缚"] = {
409585,
},
["小型邪火"] = {
185511,
},
["中型邪火"] = {
185514,
},
["Chains of Despair Targetting Aura A"] = {
185517,
185526,
185527,
185537,
},
["Mining Trap - Leystone Seam"] = {
185528,
},
["采矿陷阱 — 活性魔石"] = {
185529,
},
["召唤瑞苏B"] = {
185530,
},
["召唤瑞苏C"] = {
185531,
},
["Gain Energy"] = {
185538,
},
["迅捷割裂"] = {
185539,
197952,
},
["Item - Monk T18 Windwalker 2P Bonus"] = {
185542,
},
["Item - Monk T18 Windwalker 4P Bonus"] = {
185543,
},
["Item - Paladin T18 Holy 2P Bonus"] = {
185545,
},
["Chains of Despair Targetting Aura B"] = {
185546,
185547,
185548,
185549,
},
["Chains of Despair Targetting Aura C"] = {
185550,
185551,
185552,
185553,
},
["染血狂乱"] = {
185554,
265633,
},
["撕裂之喙"] = {
185557,
},
["猛力横扫"] = {
185559,
326997,
1298789,
},
["永恒的救赎"] = {
185563,
185577,
},
["给予硝基电能起搏器"] = {
185564,
},
["剧毒之刃"] = {
185565,
291355,
314106,
331742,
458504,
},
["Conversation A"] = {
185566,
},
["Conversation B"] = {
185567,
},
["Conversation C"] = {
185568,
},
["Conversation D"] = {
185569,
},
["Conversation E"] = {
185570,
},
["Item - Paladin T18 Holy 4P Bonus"] = {
185571,
},
["Item - Paladin T18 Retribution 2P Bonus"] = {
185581,
},
["UnPause"] = {
185583,
},
["拳拳到肉"] = {
185586,
},
["Gateway Destruction Visual"] = {
185595,
},
["剧烈喷发"] = {
185598,
185599,
185600,
185608,
219913,
},
["传送：天火号残骸"] = {
185613,
},
["纳什之喉联盟Outro"] = {
185614,
},
["传送：被遗忘者舰队残骸"] = {
185615,
},
["纳什之喉部落Outro"] = {
185616,
},
["死后前往英灵殿"] = {
185620,
185622,
},
["部落增益"] = {
185621,
228742,
},
["联盟增益"] = {
185623,
228741,
228836,
},
["伪装战士死亡"] = {
185627,
},
["马尔维克的炸弹"] = {
185628,
186126,
},
["闪电通道"] = {
185633,
199682,
254369,
258205,
262995,
265515,
265673,
269382,
272175,
390777,
},
["蔓延虚空"] = {
314598,
},
["攫取"] = {
185638,
185650,
188079,
188080,
367465,
},
["矛尾"] = {
185641,
},
["牵引"] = {
185642,
185651,
},
["自由之翼"] = {
185647,
239737,
239738,
},
["Item - Paladin T18 Retribution 4P Bonus"] = {
185648,
},
["攻击过载"] = {
185654,
},
["自由圣者之翼"] = {
185655,
},
["近战攻击"] = {
185657,
189012,
},
["Scene: Val'kyr Rescue Player"] = {
185673,
185674,
},
["Item - Paladin T18 Protection 2P Bonus"] = {
185675,
},
["Item - Paladin T18 Protection 4P Bonus"] = {
185677,
},
["扫荡打击"] = {
185684,
},
["狂怒啄击"] = {
185685,
188894,
},
["硬件故障"] = {
185688,
},
["P4 Transform"] = {
185690,
190401,
},
["浸魔之臂"] = {
185691,
},
["血腥挥砍"] = {
185698,
},
["暗月豪华大餐"] = {
185707,
347524,
},
["焦糖鱼宴"] = {
185710,
347184,
},
["邪能充能"] = {
185713,
},
["撕裂之爪"] = {
185715,
186319,
259836,
266505,
273871,
273892,
286313,
289848,
311811,
374865,
396476,
1238247,
1241217,
1257364,
1258136,
1260191,
1264341,
1272265,
1290568,
1294338,
},
["更多的力量！"] = {
185717,
},
["Charge v2"] = {
185720,
},
["巨大的邪能爆炸"] = {
185725,
},
["势如破竹"] = {
185729,
185741,
198099,
198108,
201362,
375541,
1284140,
},
["即兴制作的传送装置"] = {
185730,
185731,
},
["发信号的轰炸机"] = {
185740,
185745,
185756,
},
["Event - Close to Gul'Dan"] = {
185744,
},
["邪能光束锁定"] = {
185747,
},
["召唤斯卡德"] = {
185749,
},
["冲击力"] = {
185751,
187166,
187168,
187169,
},
["Tank Add Exploit Protection"] = {
185753,
185754,
},
["法力冲击"] = {
221166,
},
["手枪射击"] = {
185763,
207820,
214779,
223933,
240073,
267241,
267452,
268229,
274253,
275000,
285167,
294934,
450550,
472566,
473199,
1257324,
},
["Mining Trap - Felslate Deposit"] = {
185768,
},
["Mining Trap - Felslate Seam"] = {
185769,
},
["采矿陷阱 — 活性邪能页岩"] = {
185770,
},
["召唤琳蒂萨"] = {
185772,
},
["召唤莱瑞勒"] = {
185774,
},
["召唤昂德里"] = {
185775,
},
["Create Shipment - Shipyard - Destroyer"] = {
185781,
189246,
},
["邪能符文屏障"] = {
185783,
185784,
241082,
241083,
245939,
245940,
},
["使用常驻光环"] = {
185787,
},
["荒野呼唤"] = {
185789,
185791,
},
["Item - Warrior T18 Protection 2P Bonus"] = {
185796,
},
["Item - Warrior T18 Protection 4P Bonus"] = {
185797,
},
["Item - Warrior T18 Fury 2P Bonus"] = {
185798,
},
["Item - Warrior T18 Fury 4P Bonus"] = {
185799,
},
["Item - Warrior T18 Arms 2P Bonus"] = {
185800,
},
["Item - Warrior T18 Arms 4P Bonus"] = {
185804,
},
["Item - Druid T18 Feral 2P Bonus"] = {
185805,
},
["Stomach Phase"] = {
185807,
},
["Item - Druid T18 Feral 4P Bonus"] = {
185811,
},
["Item - Druid T18 Guardian 2P Bonus"] = {
185813,
},
["Item - Druid T18 Guardian 4P Bonus"] = {
185814,
},
["豪华大餐食客"] = {
185815,
185833,
185834,
185837,
},
["强化长刀猛刺"] = {
185831,
185847,
},
["Create Shipment - Shipyard - Submarine"] = {
185844,
189226,
},
["变形：玛法里奥驯鹿"] = {
185846,
},
["梦魇炸弹"] = {
194450,
},
["爆炸击退"] = {
185859,
381991,
387654,
},
["恶魔营地爆炸"] = {
185860,
188746,
},
["Enter Icecrown Credit"] = {
185861,
},
["嗜魔成瘾"] = {
185862,
},
["邪能火焰"] = {
185866,
200090,
207542,
207543,
207546,
221780,
224469,
},
["传送至王座"] = {
185869,
},
["刺耳咆哮"] = {
185870,
396805,
},
["Item - Shaman T18 Enhancement 2P Bonus"] = {
185871,
},
["Item - Shaman T18 Enhancement 4P Bonus"] = {
185872,
},
["Item - Shaman T18 Restoration 2P Bonus"] = {
185873,
},
["Item - Shaman T18 Restoration 4P Bonus"] = {
185874,
},
["Item - Shaman T18 Elemental 2P Bonus"] = {
185880,
},
["Item - Shaman T18 Elemental 4P Bonus"] = {
185881,
},
["Item - Warlock T18 Affliction 2P Bonus"] = {
185882,
},
["Item - Warlock T18 Affliction 4P Bonus"] = {
185883,
},
["Item - Warlock T18 Demonology 2P Bonus"] = {
185884,
},
["血魔的敕令"] = {
185898,
},
["烧尽的世界状态"] = {
185906,
},
["狂乱 1"] = {
185908,
},
["狂乱 2"] = {
185909,
},
["狂乱 3"] = {
185910,
},
["狂乱 4"] = {
185911,
},
["要塞船坞"] = {
185915,
186007,
},
["丝纹护腕"] = {
185918,
},
["丝纹腰带"] = {
185919,
},
["丝纹肩饰"] = {
185920,
},
["丝纹马裤"] = {
185921,
186020,
},
["丝纹兜帽"] = {
185922,
186023,
},
["丝纹手套"] = {
185923,
186022,
},
["丝纹便鞋"] = {
185924,
186021,
},
["丝纹长袍"] = {
185925,
},
["灌魔丝纹护腕"] = {
185926,
186029,
},
["灌魔丝纹腰带"] = {
186031,
},
["灌魔丝纹肩饰"] = {
186032,
},
["灌魔丝纹马裤"] = {
186033,
186611,
},
["灌魔丝纹兜帽"] = {
186034,
},
["灌魔丝纹手套"] = {
186035,
186603,
},
["灌魔丝纹便鞋"] = {
186036,
},
["灌魔丝纹长袍"] = {
186037,
186623,
},
["灌魔丝纹布"] = {
185962,
},
["Item - Warlock T18 Demonology 4P Bonus"] = {
185964,
},
["Item - Warlock T18 Destruction 2P Bonus"] = {
185965,
},
["Item - Warlock T18 Destruction 4P Bonus"] = {
185967,
},
["光明箭矢"] = {
185968,
185975,
186345,
232605,
},
["Item - Mage T18 Frost 2P Bonus"] = {
185969,
},
["压制锁链"] = {
185970,
307909,
331986,
339274,
339288,
339289,
339305,
339306,
339307,
},
["Item - Mage T18 Frost 4P Bonus"] = {
185971,
},
["泰坦防御宝珠闪电"] = {
185974,
},
["弱点攻击"] = {
185976,
209494,
244892,
329755,
342084,
383162,
},
["梦魇庇护"] = {
185981,
},
["血缚之韧"] = {
449701,
},
["Cosmetic - Citadel Vortex"] = {
185983,
},
["空腔震动"] = {
185985,
185986,
},
["码头对话（部落）"] = {
185994,
},
["祝福之弓"] = {
185998,
},
["Digest Screen Effect"] = {
186004,
},
["码头对话（联盟）"] = {
186011,
},
["混乱突降"] = {
186013,
},
["丝纹入门"] = {
186017,
},
["初级丝纹裁剪"] = {
186018,
},
["中级丝纹裁剪"] = {
186019,
186351,
},
["高级丝纹裁剪"] = {
186025,
},
["灌魔丝纹裁剪入门"] = {
186028,
186587,
},
["阿加诺斯开场喊话"] = {
186030,
},
["高级灌魔丝纹布"] = {
186038,
},
["炽阳飞轮"] = {
186044,
186045,
401140,
},
["瘟疫之箭警示"] = {
186047,
},
["利爪拍击"] = {
186054,
186055,
271482,
271483,
276165,
276771,
445704,
445705,
445745,
445746,
},
["[UNUSED]Summon Representatives"] = {
186056,
},
["Random Circumference Point Meat"] = {
186066,
},
["Random Circumference Point TJ Large Rock C03"] = {
186067,
},
["诺达希尔的分枝"] = {
186087,
},
["瘟疫炸弹图像"] = {
186119,
186121,
},
["命令：杀戮！"] = {
186122,
186125,
274121,
},
["Damage Tracker Aura"] = {
186133,
},
["灵媒"] = {
407430,
},
["命令：冲锋！"] = {
186136,
186137,
186140,
216158,
216245,
216253,
216254,
216276,
},
["Cosmetic Explosion 01"] = {
186145,
186147,
},
["Cosmetic Explosion 02"] = {
186146,
},
["灵魂净化"] = {
186158,
213654,
1266496,
1266617,
},
["Item - Mage T18 Arcane 4P Bonus"] = {
186165,
},
["Item - Mage T18 Arcane 2P Bonus"] = {
186166,
},
["Item - Mage T18 Fire 2P Bonus"] = {
186167,
},
["Item - Mage T18 Fire 4P Bonus"] = {
186168,
},
["Item - Rogue T18 Assassination 2P Bonus"] = {
186182,
},
["恶魔献祭"] = {
186185,
186187,
186188,
186197,
},
["噬骨嘶咬"] = {
186189,
195105,
312542,
},
["干扰尖啸"] = {
186190,
471643,
},
["放血砍杀"] = {
186191,
210013,
},
["Vision Aura"] = {
186196,
186425,
},
["升腾雕文"] = {
186199,
186200,
186201,
},
["堕落王子之剑"] = {
186202,
186389,
190789,
192436,
192437,
197962,
201217,
},
["取得霜之哀伤的双刃"] = {
186203,
186209,
},
["这次会怎样：会谈"] = {
186210,
},
["小鬼持有的宝石"] = {
186213,
},
["Create Shipment - Shipyard - Carrier"] = {
186219,
},
["Create Shipment - Shipyard - Transport"] = {
186220,
},
["Create Shipment - Shipyard - Battleship"] = {
186221,
189228,
},
["暴怒烈焰"] = {
258785,
260873,
},
["事件：埃匹希斯印记"] = {
186255,
},
["鱼叉猛刺"] = {
186260,
190925,
190927,
209035,
212331,
212353,
232977,
232978,
232979,
235913,
271282,
271625,
324485,
324488,
324493,
348486,
361142,
374876,
386460,
},
["灵龟守护"] = {
186265,
210761,
437461,
},
["Fel Drill Beam"] = {
186266,
},
["Dummy AoE"] = {
186275,
192420,
209465,
245606,
258472,
273517,
306007,
306072,
},
["Item - Rogue T18 Assassination 4P Bonus"] = {
186277,
},
["Item - Rogue T18 Subtlety 2P Bonus"] = {
186278,
},
["Item - Rogue T18 Subtlety 4P Bonus"] = {
186279,
},
["Item - Rogue T18 Combat 2P Bonus"] = {
186285,
},
["Summon Cosmetic Botanist Darkgrove"] = {
186287,
},
["Item - Rogue T18 Combat 4P Bonus"] = {
186288,
},
["Item - Priest T18 Holy 2P Bonus"] = {
186298,
},
["Working"] = {
186310,
189193,
263194,
},
["看着蒂凡妮·卡蒂亚工作"] = {
186311,
},
["埃匹希斯救赎印记"] = {
186312,
189899,
},
["Testcast Felfire"] = {
186315,
186317,
},
["林地行者"] = {
186320,
},
["自然之触"] = {
186324,
186329,
186330,
186331,
},
["Botanist Darkgrove Despawn FX"] = {
186328,
},
["尊敬的勇士"] = {
186334,
},
["召唤林达斯"] = {
186335,
186359,
186392,
186405,
},
["Ashran Mine Event Turnin Spell"] = {
186340,
},
["Event - Enter Combat with Gorefiend"] = {
186341,
189903,
},
["锈化弯刀"] = {
186343,
},
["潮汐重击"] = {
286994,
464761,
471181,
},
["铁锚之链"] = {
186346,
346547,
},
["古尔丹之怒"] = {
186362,
186374,
253014,
257926,
},
["混沌魔典视觉效果"] = {
186349,
},
["束缚暗影"] = {
221208,
221217,
249465,
249466,
},
["Create Turnin Area Trigger"] = {
186353,
},
["Ashran Mine Event Turnin NPC Cast"] = {
186354,
},
["天火号爆炸"] = {
186355,
},
["邪能之握"] = {
186357,
},
["Cosmetic Explosion 03"] = {
186361,
},
["扫击之刃"] = {
186365,
},
["变形印记"] = {
186372,
},
["物品 - 牧师 T18 神圣　4　件套套装奖励"] = {
186378,
},
["Summoner Encounter Grid Fill"] = {
186379,
},
["恢复平衡"] = {
186385,
358263,
442719,
},
["爆裂射击"] = {
186387,
205439,
224729,
238559,
256707,
},
["丝纹背包"] = {
186390,
186391,
},
["加尼尔的绽放"] = {
186393,
},
["延绵不断"] = {
186396,
395134,
},
["Cosmetic - SitGround (Breakable)"] = {
186399,
},
["埃匹希斯印记"] = {
186400,
},
["练习印记"] = {
186401,
},
["生命之种"] = {
186402,
426389,
426394,
426399,
},
["使者印记"] = {
186404,
225788,
415451,
},
["动物印记"] = {
186406,
},
["定身嘶咬"] = {
186410,
186647,
},
["维持传送门"] = {
186411,
1234257,
1241593,
},
["Warrior Fake Death Kill Credit"] = {
186412,
},
["Cosmetic - EmoteEat (Breakable)"] = {
186413,
},
["无名君王的召唤"] = {
186417,
186418,
186419,
186420,
186421,
},
["军团命令：杀戮！"] = {
186423,
},
["召唤银色侍从"] = {
186424,
},
["混沌无敌"] = {
186427,
},
["移除护盾叠加"] = {
186428,
},
["Jump Indicator"] = {
186430,
186431,
186432,
186434,
186435,
186436,
},
["Cosmetic - EmoteWork (Breakable)"] = {
186438,
},
["空中阶段"] = {
186443,
},
["Jaina Crystal Hint Conversation"] = {
186447,
},
["Cordana's Glaive Visual"] = {
186451,
},
["Energize Visual"] = {
186465,
},
["天火号大炮右方弹幕未命中"] = {
186473,
},
["钢铁乱舞"] = {
186476,
277039,
455896,
},
["物品 - 牧师 T18 戒律　2　件套套装奖励"] = {
186477,
},
["邪能致盲"] = {
186481,
205097,
},
["永久假死（50码，昏迷，无法追踪，免疫PC，免疫NPC）"] = {
186482,
},
["天火号大炮左方弹幕未命中"] = {
186483,
},
["Cosmetic - Fel Fire"] = {
186484,
209797,
},
["查看任务进度"] = {
186487,
},
["过顶挥砍"] = {
186488,
247181,
277481,
277922,
320866,
320959,
320960,
320966,
1283402,
},
["物品 - 牧师 T18 戒律　４　件套套装奖励"] = {
186492,
},
["天火号大炮左方弹幕"] = {
186502,
},
["天火号大炮右方弹幕"] = {
186503,
},
["引爆炮弹"] = {
186513,
203706,
241984,
},
["肩部冲撞"] = {
186516,
217030,
294337,
294339,
},
["弩炮射击"] = {
186519,
186520,
197012,
1266332,
},
["石化图腾"] = {
186522,
226371,
},
["回报德莱尼"] = {
186525,
},
["Maw of Nashal Alliance Intro"] = {
186528,
},
["盐水汹涌"] = {
186531,
},
["邪能宝珠"] = {
189951,
208275,
245266,
251731,
251732,
},
["石化云雾"] = {
470556,
},
["Area Trigger Scale Test - MRN"] = {
186535,
},
["正在破坏"] = {
186538,
187068,
210028,
210989,
217073,
232182,
234177,
252320,
},
["毁灭之浪"] = {
228853,
302622,
302623,
417365,
},
["蓟叶林精骑乘龙"] = {
186548,
},
["维持召唤希尔瓦娜斯"] = {
186552,
},
["发掘遗物"] = {
186556,
},
["取消希尔瓦娜斯召唤"] = {
186557,
},
["恐惧灌注"] = {
186558,
},
["织布机奖励"] = {
186564,
},
["维库人的灵魂"] = {
186568,
},
["跪拜"] = {
186566,
186804,
194871,
210465,
},
["永久假死（燃烧，邪能）"] = {
186571,
239512,
241337,
},
["昏迷（跪拜中）"] = {
186573,
},
["释放幸存者"] = {
186585,
},
["投掷附魔之沙"] = {
186592,
},
["Cosmetic - Fel Chain to demon"] = {
186595,
},
["闲晃"] = {
186596,
187959,
},
["Jump To Middle"] = {
186597,
},
["Bottom of Cliff Conversation"] = {
186598,
},
["枯萎冲击"] = {
186599,
186600,
186601,
186602,
},
["裂石"] = {
186608,
215350,
},
["Ashran Dominance Weekly"] = {
186626,
186829,
190538,
190539,
},
["打开守卫之石"] = {
186628,
},
["Drain Summoners Visual"] = {
186632,
},
["Grrlmmggr……"] = {
186637,
},
["巨大尖利的可怕牙齿"] = {
186639,
277077,
},
["速爆火焰炸弹"] = {
186652,
},
["Mythic Add Timer"] = {
186659,
},
["凋零感染"] = {
186665,
},
["炽燃火焰炸弹"] = {
186667,
},
["请求支援"] = {
186668,
292217,
325716,
364986,
},
["搬运"] = {
186669,
186677,
186678,
360356,
368497,
369324,
1303023,
1303507,
},
["飞往邪魂堡垒"] = {
186671,
186709,
227214,
227218,
},
["Test Teleport"] = {
186673,
},
["震地碾压"] = {
454889,
454891,
},
["感应火焰炸弹"] = {
186676,
},
["感应跳跃"] = {
186680,
},
["感应毁灭"] = {
186681,
},
["战刃"] = {
186685,
193565,
195304,
214163,
216769,
216773,
224980,
225197,
225944,
226365,
288963,
289465,
289495,
},
["食虫鸟"] = {
186690,
},
["Tanaan Wave Event: Summon Scene 1"] = {
186698,
},
["洁净水晶"] = {
186703,
},
["受到卡拉祝福"] = {
186708,
},
["瘟疫包"] = {
186725,
204400,
},
["伤口外露"] = {
186730,
197381,
},
["强制裁缝"] = {
186732,
},
["轰"] = {
186736,
186737,
186749,
269954,
416722,
},
["手工丝纹长袍"] = {
186738,
},
["灰烬使者的审判"] = {
186742,
186743,
186753,
186759,
},
["烧掉瘟疫箱子"] = {
186746,
186748,
},
["燃烧的瘟疫箱子"] = {
186747,
},
["元素增效"] = {
186756,
},
["Play Client-Side Scene: DH Camp Explosion"] = {
186760,
},
["符纹丝纹长袍"] = {
186763,
},
["符纹丝纹护腕"] = {
186764,
},
["Ashran Dominance Repeatable"] = {
186765,
186830,
190540,
190541,
},
["Holloway Event Tracking Aura"] = {
186769,
},
["DH Camp Explosion (Event)"] = {
186771,
},
["恶魔的影响"] = {
186772,
186774,
186891,
187696,
187783,
192174,
},
["神恩风暴"] = {
186773,
186775,
},
["Gorebound Spirit Cosmetics"] = {
186776,
},
["暗影光束"] = {
186781,
246540,
320014,
331765,
},
["Render the Orc Crowd"] = {
186782,
},
["大领主的回音"] = {
186788,
186800,
186802,
},
["Ashran Kill Quest"] = {
186789,
186806,
190536,
190537,
},
["普通丝纹长袍"] = {
186799,
},
["绣花丝纹长袍"] = {
186801,
},
["手工丝纹包"] = {
186803,
},
["德拉诺的祝福"] = {
186809,
},
["Target Filter Aura"] = {
186817,
},
["灵魂收集"] = {
186819,
186910,
186913,
},
["Cosmetic - Fel Barrier"] = {
186831,
},
["烈焰球"] = {
186841,
187164,
187883,
187884,
187885,
187886,
},
["弹震症"] = {
186850,
186862,
186869,
},
["召唤闪电打击"] = {
186871,
},
["霜之哀伤光环"] = {
186892,
},
["Bradensbrook Arrival Conversation"] = {
186894,
},
["雕像效果"] = {
186895,
187967,
1280251,
},
["漫天飞溅"] = {
186897,
},
["门厅传送"] = {
186903,
},
["巫妖王之音"] = {
186904,
},
["Council Teleport"] = {
186905,
},
["无情急速"] = {
186907,
},
["Corrupted Soul Energy Periodic"] = {
186908,
},
["Nexus Teleport"] = {
186909,
},
["玛诺洛斯传送门"] = {
186911,
},
["Dark Portal Teleport"] = {
186912,
},
["拉索"] = {
186915,
191711,
363650,
377862,
},
["1% Credit"] = {
186916,
},
["Construct Teleport"] = {
186922,
},
["Cosmetic - Void Beam"] = {
186924,
468961,
},
["伸张正义"] = {
186927,
},
["光之优雅"] = {
186930,
216327,
250290,
},
["Test Invisibility"] = {
186933,
},
["拥抱圣光"] = {
186934,
},
["觐见国王"] = {
186935,
200023,
273061,
},
["灰烬使者的自由"] = {
186938,
186939,
186940,
},
["大领主的审判"] = {
186941,
231738,
231790,
383271,
449198,
},
["灰烬之剑的保护者"] = {
186944,
},
["冰霜死亡骑士 - 达拉然光环"] = {
186946,
},
["Docks Built Kill Credit"] = {
186948,
191501,
},
["Check if Docks are Already Built"] = {
186949,
191500,
},
["邪恶打击"] = {
186979,
},
["虚空死亡位面"] = {
186954,
190798,
190799,
190802,
},
["艾希迪尔的恩赐"] = {
186962,
187785,
},
["梦境形态"] = {
186963,
189483,
},
["候选者的活力"] = {
186964,
},
["候选者的智慧"] = {
186965,
},
["P2 Transform"] = {
186966,
},
["候选者的力量"] = {
186972,
},
["Item - Priest T18 Shadow 2P Bonus"] = {
186980,
},
["Item - Priest T18 Shadow 4P Bonus"] = {
186981,
},
["正在沟通"] = {
186982,
199767,
199768,
200655,
253767,
253814,
253817,
261758,
261759,
261763,
290201,
312443,
312448,
319538,
327932,
327934,
327935,
327937,
327946,
327947,
327948,
336322,
336323,
343370,
343374,
343375,
357016,
361760,
407528,
456579,
1258333,
1289336,
},
["邪刃刀扇"] = {
186988,
186990,
186991,
186992,
},
["淬毒之箭死亡"] = {
186989,
},
["蓟叶林精俘获的龙"] = {
186996,
},
["召唤蓟叶俘虏"] = {
186997,
},
["激活邪能传送门"] = {
187012,
},
["面朝目标"] = {
187007,
433280,
},
["维持召唤克罗雷"] = {
187009,
},
["Cancel Crowley Summon"] = {
187010,
},
["虚空传送门激活"] = {
187013,
},
["Despawn Image"] = {
187024,
},
["虚空重力"] = {
187049,
},
["军团标记"] = {
187051,
},
["染色布料"] = {
187055,
187061,
},
["琥珀染料"] = {
187056,
},
["染料兔子外观"] = {
187057,
187063,
},
["丝纹兜帽内衬"] = {
187058,
},
["丝纹兜帽：外层"] = {
187059,
},
["手工丝纹兜帽"] = {
187060,
},
["硫磺浸渍绿色染料"] = {
187062,
},
["丝纹护腕内衬"] = {
187064,
},
["丝纹护腕：外层"] = {
187065,
},
["精工丝纹护腕"] = {
187066,
},
["获得刨花"] = {
187067,
},
["Mythic Add Mana Periodic"] = {
187070,
},
["Item - LFR T18 Cloth DPS 2P Bonus"] = {
187075,
},
["扭曲心灵"] = {
187076,
},
["Item - LFR T18 Cloth DPS 4P Bonus"] = {
187079,
},
["传送：阿苏纳"] = {
187087,
},
["TEST Undying Salvation TEST"] = {
187088,
},
["净化光环"] = {
187089,
},
["摧毁虚空焦镜"] = {
187102,
},
["Clear Assault Base Tracking Quests"] = {
187109,
},
["Infernal Doombringer Spawn"] = {
187111,
},
["召唤梦魇水元素"] = {
187116,
},
["净化坩锅"] = {
187118,
},
["传送至雷霆图腾"] = {
187119,
207954,
207955,
},
["传送至雷霆图腾底部"] = {
187120,
},
["净化枯竭的沼泽"] = {
187125,
},
["直立屏障"] = {
187128,
},
["Item - LFR T18 Cloth Healer 2P Bonus"] = {
187132,
},
["Item - LFR T18 Leather Caster DPS 2P Bonus"] = {
187133,
},
["Item - LFR T18 Leather Healer 2P Bonus"] = {
187134,
},
["Item - LFR T18 Leather Melee DPS 2P Bonus"] = {
187135,
},
["Item - LFR T18 Leather Tank 2P Bonus"] = {
187136,
},
["Item - LFR T18 Mail Agility 2P Bonus"] = {
187137,
},
["Item - LFR T18 Mail Caster 2P Bonus"] = {
187138,
},
["Item - LFR T18 Mail Healer 2P Bonus"] = {
187139,
},
["Item - LFR T18 Plate Healer 2P Bonus"] = {
187140,
},
["Item - LFR T18 Plate Melee 2P Bonus"] = {
187141,
},
["Item - LFR T18 Plate Tank 2P Bonus"] = {
187142,
},
["Item - LFR T18 Plate Tank 4P Bonus"] = {
187143,
},
["邪能壁垒"] = {
187145,
254356,
},
["邪能之风"] = {
187147,
},
["地狱火珠宝"] = {
187174,
},
["Item - LFR T18 Plate Melee 4P Bonus"] = {
187151,
},
["Mayor & Penelope Conversation"] = {
187152,
},
["Item - LFR T18 Plate Healer 4P Bonus"] = {
187155,
},
["Item - LFR T18 Mail Healer 4P Bonus"] = {
187158,
},
["鲜血荣耀"] = {
187175,
187177,
},
["鲜血恶魔"] = {
187179,
},
["阿古斯之光 / 晨光初升"] = {
187184,
},
["阿古斯之光"] = {
187185,
187186,
},
["阿古斯之光：消退"] = {
187187,
},
["枯竭的沼泽迷雾"] = {
187189,
},
["牺牲之手"] = {
187190,
},
["残酷挥砍"] = {
187191,
},
["致残挥砍"] = {
187194,
194584,
212755,
277479,
381519,
455865,
},
["邪能反馈"] = {
187196,
},
["晨光初升"] = {
187198,
187199,
},
["晨光初升：升起"] = {
187200,
},
["虔诚守护"] = {
187202,
187215,
},
["混乱压制"] = {
187204,
187209,
},
["虔诚守护：誓缚"] = {
187214,
},
["召唤纳萨诺斯载具 1"] = {
187217,
},
["鲸鲨啮咬"] = {
187224,
297429,
},
["Purple Mode"] = {
187225,
},
["Summon Invisible Player Vehicle"] = {
187227,
187280,
},
["被长矛击杀"] = {
187234,
300998,
301170,
304956,
},
["Larry Test Swarm"] = {
187245,
},
["TEST Vision of Death"] = {
187246,
},
["大法师的坚韧"] = {
187247,
},
["紫水晶的觉醒"] = {
187251,
},
["冲击之杖"] = {
187258,
},
["艾格文的训诫"] = {
187264,
},
["圣光降临"] = {
187267,
},
["Wicked Strike Test"] = {
187271,
},
["超凡敏锐"] = {
187276,
},
["召唤泰莉西亚"] = {
187279,
},
["艾格文的狂怒"] = {
187287,
},
["三之准则"] = {
187292,
215463,
264354,
264774,
},
["召唤奥金"] = {
187296,
},
["洁尔·河鬃就在附近"] = {
187298,
},
["无所不在"] = {
187301,
},
["奔涌弹幕"] = {
187304,
},
["不稳定的木桶"] = {
187308,
},
["爆裂能量"] = {
187310,
321752,
395006,
1221071,
},
["奥术精纯"] = {
187313,
},
["守护者之力"] = {
187318,
},
["艾格文的愤怒"] = {
187321,
},
["前往高地 - 解决"] = {
187324,
},
["圣光暖流"] = {
187326,
},
["强化战刃连击"] = {
187347,
},
["灰烬使者之力"] = {
187348,
192717,
192719,
192721,
},
["脚踢蓟叶小吃"] = {
187351,
},
["发信号的大炮"] = {
187353,
187354,
},
["魔法影像"] = {
187358,
},
["召唤加农炮"] = {
187357,
187419,
187476,
},
["加农炮开火"] = {
187361,
187415,
187472,
},
["Cosmetic - Fel Barrier Explosion"] = {
187362,
},
["召唤左侧加农炮"] = {
187366,
187416,
187473,
},
["召唤右侧加农炮"] = {
187367,
187417,
187474,
},
["召唤中部加农炮"] = {
187368,
187418,
187475,
},
["Door Opener Test"] = {
187369,
},
["召唤不稳定的裂隙"] = {
187370,
},
["Kill Credit: Chief Lasa Skyhorn"] = {
187371,
},
["Kill Credit: Chief Ragebull Bloodtotem"] = {
187373,
},
["Kill Credit: Chief Molan Rivermane"] = {
187374,
},
["进攻开始：接受任务"] = {
187379,
},
["进攻开始：召唤愤怒战士"] = {
187382,
},
["混沌弹幕"] = {
187385,
187412,
387984,
387986,
},
["召唤血风"] = {
187387,
188296,
},
["发射抓钩"] = {
187388,
187390,
187391,
},
["瓦解建筑"] = {
187389,
},
["邪能收割者刷新传送门"] = {
187392,
},
["加农炮开火效果"] = {
187397,
},
["鲜血仪式宝珠光束"] = {
187398,
},
["灵魂能量"] = {
362404,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Leaving"] = {
187403,
},
["Visual"] = {
187404,
331034,
341569,
341939,
341942,
341964,
345131,
345264,
345678,
347559,
349330,
350437,
353076,
354329,
354640,
354679,
354683,
354728,
354729,
354730,
359929,
361486,
361575,
361623,
369907,
369917,
369962,
369963,
369978,
370269,
370331,
370446,
370569,
370869,
371734,
371933,
372000,
373591,
376874,
377054,
377055,
377059,
382611,
384198,
384378,
384403,
384674,
384675,
384678,
384680,
385038,
385044,
385045,
385133,
385138,
385140,
385144,
385146,
385148,
385155,
385160,
385163,
385164,
385198,
385199,
385200,
385202,
385203,
385204,
385205,
385206,
385208,
385209,
385246,
385247,
385248,
385249,
385250,
385251,
385252,
385254,
385255,
385257,
397366,
403244,
403245,
403246,
403247,
403248,
403249,
403250,
403251,
404995,
405008,
405009,
405010,
405011,
405012,
405013,
405014,
405909,
420620,
425969,
425971,
425972,
425975,
425977,
425978,
425982,
425983,
443004,
448990,
453931,
453935,
454220,
454282,
454288,
1219737,
1238039,
1238041,
1238043,
1238044,
1238083,
1238172,
1238854,
1239096,
1240234,
1286823,
1291361,
1300798,
1302773,
1302827,
1302832,
1302837,
1302864,
1302877,
1302883,
1302886,
1302896,
1302973,
1303045,
1304388,
1305911,
1306016,
1306019,
1306020,
1306021,
1306023,
1306026,
1306047,
1306051,
1306053,
1306054,
1306057,
1306971,
1307028,
1307031,
1307033,
1307200,
1307201,
1307203,
1307206,
1307214,
1307215,
1307216,
1307218,
1307270,
1307512,
1307513,
1307584,
1308354,
1308617,
1308618,
1308619,
1308622,
1308623,
1308626,
1308628,
1308629,
1308942,
1308943,
1308994,
1308996,
1308997,
1308999,
1309004,
1309019,
1309731,
1309732,
1309733,
1309735,
1309751,
1309778,
1309779,
1309780,
1309781,
1309783,
1310207,
1312207,
1312218,
1316858,
1316860,
1316861,
1316862,
1316863,
1316924,
1316925,
1316929,
1316930,
1317182,
},
["召唤达古尔"] = {
187405,
},
["怒牛冲击"] = {
187406,
},
["冰冠的召唤"] = {
187409,
},
["巨灵跳跃"] = {
187411,
187414,
},
["Begin Tanaan Invasion 2"] = {
187413,
},
["机甲冲击"] = {
187420,
187421,
},
["怨灵脉冲器"] = {
187422,
},
["狮鹫融化"] = {
187423,
187424,
},
["赫达沙尔之角"] = {
187429,
},
["Item - LFR T18 Cloth Healer 4P Bonus"] = {
187430,
},
["蓟叶冲动"] = {
187432,
},
["Item - LFR T18 Leather Caster DPS 4P Bonus"] = {
187435,
},
["投掷梦魇炸弹光环"] = {
187437,
},
["重新施放召唤妮雅达"] = {
187438,
},
["艾格文的影像"] = {
187443,
},
["Artifact Power Slotted"] = {
187446,
187447,
},
["艾格文的回声"] = {
187452,
},
["召唤达古暗岩"] = {
187467,
},
["Point"] = {
187469,
},
["处决者传送门"] = {
187478,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene"] = {
187479,
},
["失魂落魄"] = {
187481,
},
["碎颅猛击"] = {
187486,
},
["踢蘑菇"] = {
187487,
},
["信用"] = {
187508,
198889,
228324,
228336,
},
["载具和乘客共享生命值"] = {
187533,
},
["机械松鼠形态"] = {
187542,
},
["下一个"] = {
187549,
187739,
188013,
188014,
},
["挑衅"] = {
187556,
209892,
334287,
343298,
},
["Black Hole Beam Visual"] = {
187557,
},
["正在召唤传送门"] = {
187563,
239357,
},
["梦魇冲击"] = {
211180,
211182,
214711,
},
["恢复稳定"] = {
187566,
187568,
187569,
187570,
187571,
187572,
187573,
187574,
187575,
187576,
187577,
187578,
187579,
187580,
187581,
187582,
187583,
187584,
188595,
188596,
188597,
188598,
188599,
188601,
188602,
188603,
188604,
},
["Item - LFR T18 Leather Healer 4P Bonus"] = {
187604,
},
["玛鲁斯"] = {
187806,
},
["萨克图斯"] = {
187808,
},
["伊瑟拉鲁斯"] = {
187807,
},
["进行图腾游戏"] = {
187627,
},
["图腾影响"] = {
187628,
},
["终极毁灭"] = {
249121,
467900,
},
["完美的塔拉迪特爆击水晶"] = {
187634,
},
["完美的塔拉迪特急速水晶"] = {
187635,
187637,
187756,
},
["完美的塔拉迪特精通水晶"] = {
187636,
},
["完美的塔拉迪特全能水晶"] = {
187639,
},
["完美的塔拉迪特耐力水晶"] = {
187640,
},
["幻影创造"] = {
187643,
187644,
187669,
187670,
187672,
187674,
},
["放血扑杀"] = {
187645,
187647,
},
["邪能治愈"] = {
187649,
},
["Apexis Crystal Credit"] = {
187666,
},
["火焰专注"] = {
187673,
},
["艾格文的飞升"] = {
187680,
210847,
},
["召唤宝石切割机"] = {
187679,
},
["魔焰弹药箱"] = {
187683,
187692,
187721,
},
["希尔瓦娜斯说话01"] = {
187684,
},
["Item - LFR T18 Mail Agility 4P Bonus"] = {
187688,
},
["符文删除"] = {
187693,
},
["削凿"] = {
187708,
205435,
220913,
231006,
270544,
285681,
315910,
315913,
321334,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["鹰身人诅咒"] = {
187713,
},
["DH_Template_Spell"] = {
187723,
},
["召唤瓦尔基拉"] = {
187735,
274601,
},
["希尔瓦娜斯说话02"] = {
187736,
},
["束缚艾尔"] = {
187740,
},
["召唤黑暗瓦格里"] = {
187746,
187747,
},
["觉醒火盆"] = {
187759,
187761,
},
["Trash Event Visual"] = {
187752,
},
["Trash Event Stalker Grow"] = {
187758,
},
["被击退"] = {
187762,
431278,
465855,
465857,
},
["暗影引导2"] = {
187764,
},
["掉落蜡烛"] = {
187765,
},
["梦魇幻觉"] = {
218533,
218534,
},
["召唤维库鬼魂"] = {
187771,
},
["雷神之枪"] = {
187772,
},
["狩猎时间：任务完成"] = {
187774,
},
["折磨飞弹"] = {
187775,
352632,
353045,
},
["再度觉醒"] = {
187777,
274813,
274814,
},
["Item - LFR T18 Mail Caster 4P Bonus"] = {
187778,
},
["_JKL Guardian Death Bug"] = {
187779,
},
["候选者的信念"] = {
187780,
},
["召唤枪械载具"] = {
187781,
},
["Cancel Aura - Area Trigger Cosmetics"] = {
187784,
},
["Neutral to Kurenai"] = {
187786,
},
["监禁光束"] = {
187790,
187796,
1248332,
},
["持有长枪"] = {
187792,
},
["Jump to Prot Scenario"] = {
187803,
191216,
},
["Chosen Visual"] = {
187804,
225330,
},
["暴怒冲锋"] = {
187814,
187815,
},
["蜷曲锁链"] = {
187817,
},
["紧绷的锁链"] = {
187818,
},
["打破月亮井水壶"] = {
187820,
},
["休战"] = {
187825,
},
["艾希迪尔的祝福"] = {
187826,
},
["漩涡值"] = {
187828,
},
["召唤艾希迪尔"] = {
187829,
187830,
187831,
187832,
187858,
192298,
192470,
},
["召唤纳萨诺斯载具 2"] = {
187838,
},
["Shared Fate - Clear Auras"] = {
187861,
},
["Item - LFR T18 Leather Tank 4P Bonus"] = {
187862,
},
["Item - LFR T18 Leather Melee DPS 4P Bonus"] = {
187863,
},
["Item - Death Knight T18 Unholy 2P Bonus"] = {
187865,
},
["Item - Death Knight T18 Unholy 4P Bonus"] = {
187866,
},
["召唤纳萨诺斯载具 3"] = {
187867,
},
["Item - Death Knight T18 Frost 2P Bonus"] = {
187868,
},
["Taxi Path Cosmetics"] = {
187869,
},
["Item - Death Knight T18 Frost 4P Bonus"] = {
187870,
},
["Item - Death Knight T18 Blood 2P Bonus"] = {
187872,
},
["Item - Death Knight T18 Blood 4P Bonus"] = {
187873,
},
["毁灭闪电"] = {
193730,
},
["Item - Druid T18 Balance 2P Bonus"] = {
187875,
},
["Item - Druid T18 Balance 4P Bonus"] = {
187877,
},
["虚空闪耀"] = {
310390,
310393,
310396,
310404,
},
["炫目之箭"] = {
432989,
},
["毁灭坍缩"] = {
337336,
},
["炫目之杖"] = {
188095,
},
["密室阶段前置条件"] = {
187962,
},
["Cosmetic Shoot"] = {
187966,
},
["狂暴魔役"] = {
187970,
187981,
},
["炫目"] = {
187973,
187982,
},
["炫目之杖得分"] = {
187974,
},
["Dazzling Rod Size"] = {
187980,
},
["充能磁石"] = {
280634,
404669,
429555,
},
["破坏者传送门"] = {
187993,
},
["摧毁蜡烛"] = {
188001,
},
["梦魇蜡烛光环"] = {
188005,
},
["奥术弹射"] = {
188006,
1223800,
},
["召唤纳萨诺斯载具 4"] = {
188007,
},
["原始魔力饮剂"] = {
188151,
188152,
188153,
188155,
188178,
188227,
188854,
188856,
},
["雪崩药剂"] = {
188416,
},
["Cosmetic - Demon Cart"] = {
188025,
},
["地狱火炼金石"] = {
237235,
},
["致命优雅药水"] = {
208646,
208653,
},
["上古战神药水"] = {
233150,
},
["Cosmetic Dressing - Havi"] = {
188032,
},
["灵魂药锅"] = {
188115,
},
["召唤塔尔达斯"] = {
188037,
189977,
},
["幽光祝福"] = {
188042,
188051,
},
["浸入月亮井水中"] = {
188044,
},
["抓捕巨龙"] = {
188047,
},
["恶魔审讯：精通光环"] = {
188049,
},
["Summon Spikes Scene"] = {
188050,
},
["毁灭宝珠"] = {
188061,
221107,
},
["灼痛鞭笞"] = {
188059,
188060,
188076,
188100,
189981,
190006,
190007,
190013,
190301,
},
["混沌风暴准备"] = {
188062,
},
["完成试炼"] = {
188064,
},
["浸透了月亮井的水"] = {
188066,
},
["获取武器"] = {
188067,
188068,
188074,
},
["Orb of Destruction Visual"] = {
188069,
},
["邪能毁灭"] = {
320639,
1227117,
},
["离群的小鲨鱼"] = {
188094,
188096,
},
["地火滔天"] = {
188087,
},
["灵龙之赐"] = {
188086,
},
["强化邪能打击"] = {
188092,
},
["执盾飞跃"] = {
188098,
},
["致命伤口"] = {
188099,
287672,
},
["定向爆破"] = {
426344,
},
["Cosmetic - Wyrmtongue Pack Visual"] = {
188107,
},
["邪恶熔炉"] = {
188108,
},
["拉文凯斯墓地"] = {
188110,
},
["Send Demon Boss Spawn Shout Event"] = {
188111,
},
["恶魔审讯：结果 1"] = {
188118,
188120,
},
["恶魔审讯：结果 2"] = {
188119,
},
["End Scene"] = {
188121,
239198,
239200,
239497,
239498,
240181,
},
["恶魔审讯：结果 4"] = {
188122,
},
["建造"] = {
188126,
188127,
188128,
188129,
188130,
188131,
188132,
188133,
188134,
188135,
188136,
188137,
188138,
188139,
188140,
188141,
188142,
188143,
188145,
188146,
189327,
189328,
189329,
189330,
189331,
189332,
189333,
189334,
189335,
189336,
189337,
189338,
189339,
189340,
189341,
189342,
189343,
189344,
189345,
189346,
189347,
189348,
189349,
189350,
189351,
189352,
189353,
189354,
189355,
189356,
189365,
189366,
189367,
189368,
189369,
189370,
189371,
189372,
189373,
189374,
189376,
189377,
189378,
189379,
189380,
189381,
189382,
189383,
189384,
189385,
189388,
189390,
189391,
189392,
189393,
189394,
189395,
189396,
189397,
189398,
189399,
189400,
189401,
189402,
189403,
189404,
189405,
189406,
189407,
189408,
189409,
189410,
189411,
189412,
189413,
189414,
189415,
189416,
189417,
189418,
191942,
191981,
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
["堕落者之焰"] = {
188154,
188161,
},
["灼痛鞭笞格挡"] = {
188157,
},
["骤燃灰烬"] = {
188168,
},
["剃刀碎片"] = {
188207,
197920,
},
["私人订制聚光灯"] = {
188175,
},
["Bleeding Dreadlord Interact"] = {
188174,
},
["风暴能量槽"] = {
188179,
},
["Sylvanas Talk 03"] = {
188184,
},
["风暴控制降低"] = {
188186,
},
["风暴能量降低"] = {
188187,
},
["风暴能量提高"] = {
188188,
},
["Item - Hunter T18 Marksmanship 2P Bonus"] = {
188190,
},
["Item - Hunter T18 Marksmanship 4P Bonus"] = {
188191,
},
["读取"] = {
188192,
188872,
208841,
210401,
},
["Item - Hunter T18 Survival 2P Bonus"] = {
188198,
},
["Item - Hunter T18 Survival 4P Bonus"] = {
188199,
},
["Item - Hunter T18 Beast Mastery 2P Bonus"] = {
188200,
},
["Item - Hunter T18 Beast Mastery 4P Bonus"] = {
188201,
},
["Security Panel Credit"] = {
188203,
},
["被收割的精华"] = {
188209,
},
["风暴震击"] = {
260008,
285321,
1278253,
},
["吉安娜·普罗德摩尔"] = {
283992,
},
["骨髓投掷"] = {
188218,
188219,
},
["投掷炸药箱"] = {
188221,
},
["_JKL Mushroom Test"] = {
188222,
},
["邪能残渣"] = {
221676,
},
["真理之剑"] = {
188233,
188377,
},
["温和的聚光灯"] = {
188234,
},
["碾压者"] = {
445861,
},
["邪能光束引导"] = {
188237,
},
["Diablo Cheer"] = {
188243,
},
["追随者：受难者奥图里斯"] = {
188249,
},
["高能炉"] = {
192039,
194487,
},
["USed for Fel Rangari Anaara so She Doesn't Re-sTealth"] = {
188274,
},
["女祭司治疗"] = {
188285,
1307233,
},
["强化火焰炸弹"] = {
188294,
},
["枯竭的沼泽泉眼"] = {
188295,
},
["腐林光束"] = {
188354,
},
["Fel Cauterize Target"] = {
188359,
},
["Create Shipment - Shipyard - Transport - Both - Tutorial"] = {
188361,
},
["嘘……"] = {
188363,
},
["炉渣陷阱"] = {
188364,
188373,
188376,
},
["暗影之火"] = {
188366,
},
["Durotan Speaks"] = {
188374,
},
["风暴控制提高"] = {
188379,
},
["真理光环"] = {
188381,
},
["Maladaar Speaks"] = {
188382,
},
["真理之池"] = {
188383,
},
["召唤受难者奥图里斯"] = {
188388,
188415,
222927,
},
["球"] = {
188390,
393253,
},
["召唤奈瑟兰达姆斯"] = {
188392,
188420,
188459,
188525,
188707,
188717,
188824,
},
["掷球"] = {
188393,
191266,
191274,
191278,
191317,
191429,
191430,
253418,
266135,
453129,
453130,
473918,
473921,
473923,
473933,
},
["癫狂暴怒"] = {
188394,
188396,
},
["魔焰营火"] = {
188409,
},
["风暴吐息"] = {
311163,
1293154,
1293155,
1293167,
},
["嘲讽女武神"] = {
188407,
},
["骑乘突击狮鹫"] = {
188417,
},
["召唤奥图里斯"] = {
188418,
188419,
188458,
188460,
188472,
188522,
188710,
188825,
222350,
},
["释放巨鹰"] = {
188432,
},
["暗影漩涡孔洞"] = {
188433,
},
["被困的雄鹰"] = {
188434,
},
["副手风暴轰击"] = {
188436,
217855,
218163,
},
["食魂者阿莱利：夺魂之镰光束"] = {
188437,
},
["现世涟漪"] = {
188441,
},
["长枪烈酒"] = {
188442,
},
["巨型钳爪"] = {
188446,
},
["踢鲤鱼"] = {
188447,
},
["Nether Controller"] = {
188451,
},
["Fragment Death"] = {
188457,
},
["释放囚犯3"] = {
188463,
},
["诱虫喷剂"] = {
188465,
190419,
190420,
204484,
},
["血月之力"] = {
188467,
},
["Nether Control Ping"] = {
188468,
},
["荆棘风暴"] = {
188470,
188471,
},
["Play Client-Side Scene: 7.0 Camera Test"] = {
188473,
189230,
},
["邪能感染"] = {
188479,
188483,
235438,
235504,
235517,
},
["召唤敌方蛆虫"] = {
188481,
188487,
190421,
},
["邪能疫病"] = {
188484,
},
["邪爆射击"] = {
188488,
},
["愤怒之歌"] = {
188489,
188491,
389275,
389276,
},
["召唤入侵蝙蝠载具"] = {
188497,
188540,
},
["幽灵视觉"] = {
188501,
199461,
199490,
199612,
199616,
200885,
202688,
215725,
220239,
220243,
233028,
320379,
1251417,
1268900,
},
["召唤阿莱利"] = {
188502,
188518,
188688,
188689,
188708,
188814,
189978,
189979,
189980,
},
["加拉戈之击"] = {
188510,
188511,
188516,
},
["召唤伊利达雷"] = {
188527,
188528,
188529,
188690,
188691,
224838,
},
["Kick Carp Kill Credit"] = {
188532,
296564,
},
["恶魔蛛后：仪式完成"] = {
188539,
},
["NPC Smasher"] = {
188549,
},
["Cosmetic - Fel Fire Channel Omni [Allow While Invisible]"] = {
188553,
},
["艾瑞达召唤者：邪能引导全能"] = {
188560,
},
["灵魂监狱"] = {
188567,
193166,
241207,
},
["翻过来！"] = {
188570,
},
["NPC Threat Passive Effect"] = {
188581,
},
["NPC Threat Passive"] = {
188582,
},
["召唤洁儿·河鬃"] = {
188583,
},
["焦皮"] = {
188587,
},
["镜像体"] = {
188591,
207169,
207173,
244335,
244336,
244337,
244405,
244406,
244407,
282450,
282451,
282454,
282475,
385119,
},
["Zan Mannoroth Spire"] = {
188611,
},
["Target Protection"] = {
188617,
},
["生成梦魇幻象"] = {
188620,
},
["Vengeance Cosmetic"] = {
188621,
},
["腐化荒野"] = {
188622,
},
["Velhari Cosmetic"] = {
188623,
},
["沉重挥砍"] = {
188625,
189869,
257287,
257288,
257289,
257292,
279760,
279761,
279762,
279763,
1213140,
1213141,
},
["维库盾牌训练"] = {
188635,
},
["碎裂骨骼"] = {
188639,
},
["大地守护者的力量"] = {
188647,
},
["暴风图腾火焰之涌"] = {
188650,
},
["轰鸣之声"] = {
188651,
},
["Fixate Periodic"] = {
188654,
},
["找到玛维"] = {
188657,
188684,
},
["追随者：食魂者阿莱利"] = {
188659,
},
["6.2 - Tanaan Invasion - Boat Scene - Taxi"] = {
188661,
},
["无尽饥渴"] = {
216758,
337381,
1268903,
},
["反射涂层"] = {
188672,
203234,
},
["梦魇折磨"] = {
188673,
189958,
189960,
189966,
189967,
189975,
226227,
},
["荒野之水"] = {
188674,
},
["元素蒸馏剂"] = {
188676,
},
["Generic - 1s Fade In"] = {
188678,
},
["盯紧目标：末日守卫根除者的灵魂"] = {
188695,
},
["死亡暗影"] = {
188700,
},
["飘浮的牛头人幼儿"] = {
188702,
},
["召唤塔纳安草药保护装置"] = {
188705,
},
["Forcecast Summon Tanaan Herb Protector"] = {
188706,
},
["暗影引导 2大型"] = {
188711,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Arriving"] = {
188712,
},
["黑索防护"] = {
188713,
188716,
},
["艾迪就在附近"] = {
188723,
194937,
194963,
194978,
},
["鲤鱼"] = {
188729,
188740,
281597,
304618,
},
["机械服"] = {
188739,
},
["Carp Dummy Aura"] = {
188742,
},
["Test Black Out Screen"] = {
188743,
},
["Cosmetic - Structure Explosion"] = {
188744,
216994,
},
["疯狂炸弹"] = {
316197,
},
["Carp Area Check"] = {
188748,
262756,
},
["赞吉尔的蒸馏精华"] = {
188755,
},
["Cosmetic - Structure Explosion Nova"] = {
188760,
},
["意志破坏者"] = {
322823,
323024,
323026,
},
["步履蹒跚"] = {
188767,
},
["Tanaan Bonus"] = {
188772,
},
["深水火箭"] = {
188773,
},
["维库之力"] = {
188778,
188783,
189041,
189046,
},
["艾尔图像效果"] = {
188780,
},
["P4 Skybox"] = {
188781,
},
["召唤石像鬼追击者"] = {
188785,
188786,
},
["拾起"] = {
188791,
214697,
215338,
256492,
259055,
262823,
265610,
272612,
278103,
284559,
284565,
284682,
284683,
284766,
284767,
285494,
285503,
285600,
286685,
286686,
286751,
286752,
286767,
286768,
289021,
303470,
323328,
338755,
338757,
348492,
348493,
349292,
356345,
356349,
356350,
361898,
370480,
377924,
384768,
386739,
386777,
387177,
387435,
387794,
387990,
388711,
405056,
405471,
405911,
405947,
411996,
468174,
1242639,
1243820,
1299250,
},
["Cancel Night Haunter Marks"] = {
188797,
188798,
},
["强制炼金"] = {
188799,
},
["狂野转化"] = {
224505,
224506,
},
["辛德瑞拉的视野"] = {
188817,
},
["召唤猎人宠物"] = {
188819,
189436,
193916,
},
["寻宝"] = {
188830,
188844,
},
["掠食咆哮"] = {
188833,
},
["蘑菇酒副作用"] = {
188840,
192489,
},
["强化物品"] = {
189832,
189833,
301701,
301708,
301772,
},
["忍辱负重"] = {
188848,
},
["Blood Splatter Spawn"] = {
188847,
},
["奈萨里奥的巢穴"] = {
188860,
219727,
},
["通往军团世界的传送门"] = {
188861,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene Leaving"] = {
188862,
},
["鬼魂光环"] = {
188874,
227526,
230196,
236752,
},
["召唤泰莉西亚：AI "] = {
188877,
},
["召唤贪婪的逐魂者"] = {
188890,
188891,
},
["召唤机械鸟皮皮"] = {
188897,
},
["邪能舰炮"] = {
188901,
192942,
192964,
207541,
223951,
225718,
228701,
232425,
233945,
},
["改进"] = {
188903,
},
["Critter Kill Credit"] = {
188906,
},
["召唤看守傀儡"] = {
188910,
188916,
188917,
},
["天角之火"] = {
188911,
188914,
},
["移除辛德瑞拉的视野"] = {
188915,
},
["持枪"] = {
188921,
188943,
253724,
},
["传送至邪魂堡垒"] = {
188922,
},
["坩埚催化剂"] = {
188932,
188990,
188991,
189007,
},
["Cosmetic - Falling Green Motes"] = {
188940,
},
["6.2 Raid Bonus Roll Loot - Boss 01"] = {
188958,
},
["6.2 Raid Bonus Roll Loot - Boss 02"] = {
188959,
},
["6.2 Raid Bonus Roll Loot - Boss 03"] = {
188960,
},
["6.2 Raid Bonus Roll Loot - Boss 04"] = {
188961,
},
["6.2 Raid Bonus Roll Loot - Boss 05"] = {
188962,
},
["6.2 Raid Bonus Roll Loot - Boss 06"] = {
188963,
},
["6.2 Raid Bonus Roll Loot - Boss 07"] = {
188964,
},
["6.2 Raid Bonus Roll Loot - Boss 08"] = {
188965,
},
["6.2 Raid Bonus Roll Loot - Boss 09"] = {
188966,
},
["6.2 Raid Bonus Roll Loot - Boss 10"] = {
188967,
},
["6.2 Raid Bonus Roll Loot - Boss 11"] = {
188968,
},
["6.2 Raid Bonus Roll Loot - Boss 12"] = {
188969,
},
["6.2 Raid Bonus Roll Loot - Boss 13"] = {
188970,
},
["6.2 Raid Bonus Roll Loot - World Boss 01"] = {
188971,
},
["6.2 Raid Bonus Roll Prompt - Boss 01"] = {
188972,
},
["6.2 Raid Bonus Roll Prompt - Boss 02"] = {
188973,
},
["6.2 Raid Bonus Roll Prompt - Boss 03"] = {
188974,
},
["6.2 Raid Bonus Roll Prompt - Boss 04"] = {
188975,
},
["6.2 Raid Bonus Roll Prompt - Boss 05"] = {
188976,
},
["6.2 Raid Bonus Roll Prompt - Boss 06"] = {
188977,
},
["6.2 Raid Bonus Roll Prompt - Boss 07"] = {
188978,
},
["6.2 Raid Bonus Roll Prompt - Boss 08"] = {
188979,
},
["6.2 Raid Bonus Roll Prompt - Boss 09"] = {
188980,
},
["6.2 Raid Bonus Roll Prompt - Boss 10"] = {
188981,
},
["6.2 Raid Bonus Roll Prompt - Boss 11"] = {
188982,
},
["6.2 Raid Bonus Roll Prompt - Boss 12"] = {
188983,
},
["6.2 Raid Bonus Roll Prompt - Boss 13"] = {
188984,
},
["6.2 Raid Bonus Roll Prompt - World Boss 01"] = {
188985,
},
["Eye Fail Safe Aura"] = {
188988,
},
["Update Bomb Hints"] = {
188992,
},
["枯竭灵魂"] = {
188998,
},
["艾尔传送"] = {
189005,
},
["艾尔传送触发"] = {
189006,
},
["面见格雷迈恩"] = {
189014,
},
["面见希尔瓦娜斯"] = {
189015,
},
["自我缴械"] = {
189017,
197795,
334662,
},
["召唤微风"] = {
189018,
189476,
190248,
},
["装饰性主手"] = {
189028,
},
["格雷迈恩之战"] = {
189033,
},
["奈奥祖强化霜之哀伤"] = {
189034,
},
["带刺短刀"] = {
189035,
},
["净化月棘"] = {
189036,
},
["隐秘陷阱"] = {
189039,
189050,
},
["场景触发"] = {
189045,
300906,
301870,
},
["邪影相位转移"] = {
189047,
},
["格雷迈恩之死"] = {
189051,
},
["射击格雷迈恩"] = {
189058,
190054,
},
["大地之鳞"] = {
189059,
189064,
203559,
},
["邪能欲望"] = {
189061,
},
["闪电漩涡"] = {
385980,
385986,
461081,
461085,
},
["黑暗敝目"] = {
189073,
},
["聚合漩涡"] = {
189078,
},
["猛烈打击"] = {
189079,
189282,
189284,
189788,
189791,
189793,
189798,
189801,
},
["凛冽寒冰"] = {
189080,
242100,
},
["Cosmetic - Fel Cloud"] = {
189081,
},
["冲击半径"] = {
189086,
},
["西风杀戮"] = {
189089,
},
["双手精通"] = {
189092,
284135,
341542,
381822,
},
["按照最大生命值获得入侵点数"] = {
189103,
},
["Souls"] = {
189113,
189115,
},
["杂技打击"] = {
189116,
189121,
},
["Darting Soul"] = {
189117,
},
["将战士传送到梦魇"] = {
189125,
},
["梦魇护身符"] = {
189126,
},
["Cosmetic - Fel Crystal Explosion"] = {
189127,
229003,
},
["Cosmetic - Fel Crystal Explosion Nova"] = {
189128,
},
["将战士传送回护身符的位置"] = {
189130,
},
["引爆中"] = {
189132,
189135,
189137,
},
["军团力量之源启动光环"] = {
189136,
},
["Destroy Legion Structure Test"] = {
189140,
},
["湮灭殆尽"] = {
189144,
},
["邪恶透骨"] = {
189147,
},
["制造引爆器"] = {
189152,
},
["寒冰之血"] = {
189154,
},
["死亡嚎叫"] = {
194684,
},
["Walls"] = {
189161,
},
["Ship Proximity Aura"] = {
189162,
},
["寒冬死神"] = {
189164,
287250,
},
["Despawn Structure"] = {
189167,
},
["压制之风"] = {
189168,
},
["宿命之音"] = {
189173,
},
["发射瘟疫桶"] = {
189176,
},
["军团击杀进度条"] = {
189177,
},
["反射之球"] = {
189180,
204917,
},
["死而复生"] = {
189181,
},
["风之图腾"] = {
189182,
},
["冰冻灵魂"] = {
189184,
204957,
},
["晶化双剑"] = {
189186,
205159,
205160,
},
["观看帕林教授的工作"] = {
189191,
},
["Launch Test Faction Scenario"] = {
189195,
},
["敬请期待！！！！"] = {
189196,
189220,
},
["守卫光束"] = {
189204,
189206,
189299,
189645,
200975,
291291,
},
["Portal Error"] = {
189207,
},
["BOT - Stats - Armor"] = {
189208,
},
["Portal to Draenor Visual"] = {
189211,
},
["召唤通往德拉诺的传送门"] = {
189212,
},
["Teleport Out Cover"] = {
189221,
},
["暗羽峡谷阶段"] = {
189224,
},
["火鸟"] = {
189227,
},
["Soul Visual"] = {
189229,
},
["World - Cancel All Camera Effects Scene"] = {
189232,
},
["Play Client-Side Scene: 7.0 Camera Test - Zoomed-Out"] = {
189240,
},
["十字弓射击"] = {
189241,
194155,
},
["陷阱重置"] = {
189249,
189253,
},
["山地徘徊者"] = {
189252,
235519,
239577,
},
["结尾"] = {
189256,
},
["Tortured Essence Cosmetics"] = {
189257,
},
["横扫连枷"] = {
189259,
189262,
},
["加入伊利达雷：灰舌—播放场景"] = {
189261,
},
["腐化的原始方尖碑"] = {
189428,
},
["格雷迈恩的狂乱"] = {
189270,
189271,
189630,
},
["召唤蝙蝠载具"] = {
189272,
189273,
190387,
190388,
190440,
190441,
190444,
190445,
190451,
190452,
190460,
190461,
190474,
190475,
194694,
194782,
194800,
194801,
194930,
194931,
194932,
194933,
197187,
197188,
197189,
197190,
197192,
197193,
197194,
197195,
197271,
197272,
197274,
197275,
197511,
197512,
197528,
197529,
197530,
},
["Launch The Legacy of the Icebreaker Scenario"] = {
189274,
},
["天火号坠落"] = {
189275,
},
["NPC Control Aura"] = {
189283,
},
["地狱火残骸"] = {
189285,
},
["碾磨"] = {
189287,
},
["军团之怒"] = {
189291,
211126,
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
["丛林之王"] = {
189325,
189326,
203052,
203059,
203080,
429075,
},
["才思敏捷"] = {
189375,
},
["转化为征服点数"] = {
189420,
190471,
},
["召唤虚空触须"] = {
312729,
312730,
},
["[DND] Launch"] = {
189423,
},
["Garrison Mine Marker"] = {
189437,
},
["扬帆"] = {
189438,
},
["掌掴"] = {
189441,
},
["当前"] = {
189443,
189458,
},
["寒冰剃刀"] = {
189445,
189487,
211067,
232660,
},
["梦境洗礼"] = {
189446,
210743,
210832,
},
["末日守卫刷新"] = {
189447,
},
["梦境克隆Aborb"] = {
189449,
},
["吹箭"] = {
189453,
246146,
270302,
270510,
272693,
272704,
277409,
1253745,
},
["小型宝藏"] = {
189461,
},
["召唤小型宝藏"] = {
189462,
189485,
},
["Within Gorefiend Playspace"] = {
189465,
},
["回转踢"] = {
189469,
197250,
},
["瓦雷迪斯·邪魂出现"] = {
189475,
189501,
},
["扭曲梦境"] = {
189479,
189625,
},
["蓟鬃熊"] = {
189481,
201285,
},
["瘟疫感染"] = {
189490,
},
["召唤巨大的地狱火"] = {
189494,
189495,
},
["艾迪说：洞穴"] = {
189499,
},
["独眼魔重击"] = {
189500,
},
["欺诈者的双刃"] = {
189523,
189524,
189525,
201010,
201012,
218932,
218933,
218936,
},
["欺诈者的愤怒"] = {
189527,
},
["耕地播种"] = {
189542,
},
["Banner Visual"] = {
189543,
},
["吞噬之痛"] = {
189555,
},
["斯考勒的坚果袋"] = {
189656,
189837,
},
["强化构装体"] = {
189566,
},
["拷问"] = {
189572,
353682,
},
["Summon Kirin Tor Platform"] = {
189574,
},
["Ally Shipyard Construction"] = {
189575,
189576,
},
["Horde Shipyard Construction"] = {
189577,
189579,
},
["Summon Kirin Tor Pillar"] = {
189578,
},
["Horde Tanaan Hub Construction"] = {
189580,
189581,
},
["Alliance Tanaan Hub Construction"] = {
189582,
189583,
},
["Alliance Tanaan Invasion"] = {
189584,
189585,
},
["Horde Tanaan Invasion"] = {
189586,
189587,
},
["Raid: Archimonde Intro"] = {
189588,
189589,
189672,
},
["Raid: Archimonde Outro"] = {
189590,
189591,
189790,
},
["熔炉之焰"] = {
246645,
313140,
313141,
},
["猛鹫"] = {
189603,
189605,
191765,
191766,
191767,
191774,
199258,
},
["恐怖伪装"] = {
189608,
},
["BOT - Stat Test 2"] = {
189615,
},
["BUG - effect redorder bug"] = {
189619,
},
["Leyflame Burner Scene A"] = {
189621,
},
["Leyflame Burner Scene B"] = {
189622,
},
["Leyflame Burner Scene C"] = {
189623,
},
["天坠"] = {
189634,
},
["欺诈者的拥抱"] = {
189640,
},
["飞入竞技场"] = {
189648,
},
["Khadgar Channel"] = {
189654,
},
["传送：伊利达雷哨所"] = {
189662,
},
["维库烈焰"] = {
189667,
},
["牢笼"] = {
189670,
308290,
},
["燃皮火酒"] = {
189671,
},
["Zone In Teleport"] = {
189676,
},
["A Murder of Crows (Visuals)"] = {
189681,
},
["A Murder of Crows (Visual 002)"] = {
189682,
},
["获取"] = {
189687,
248636,
255082,
271237,
278105,
278106,
423164,
1236722,
1238220,
1238222,
1238223,
1238224,
1238225,
1238226,
1282865,
},
["鹰身人套索"] = {
189689,
189700,
},
["通向天角部族"] = {
189692,
},
["Warrior Skyjump - Start"] = {
189695,
},
["荆棘之墙"] = {
189696,
},
["恶魔烈焰冲锋"] = {
189698,
},
["烈焰爆破"] = {
189699,
},
["反胃喷吐"] = {
197735,
323501,
},
["幽灵重击"] = {
189708,
189709,
},
["鬼灵风暴"] = {
189725,
},
["恶魔猎手坦克"] = {
189728,
},
["Imp Companion Test"] = {
189731,
},
["轻触"] = {
189734,
},
["Vigfus Reveal Scene"] = {
189740,
},
["Cancel/Complete Scene - Vigfus"] = {
189741,
},
["世界之树的祝福"] = {
189744,
},
["远古护甲"] = {
189754,
},
["自然灌注"] = {
189757,
242199,
409332,
409334,
409384,
},
["诺达希尔的精华"] = {
189760,
},
["伊瑟拉的怒吼"] = {
189763,
},
["恶魔蛛后：播放场景"] = {
189767,
},
["世界之树的种子"] = {
189768,
},
["强化黑洞"] = {
189780,
},
["邪能碎片"] = {
189783,
},
["Akkelion Defeated Tracker [DO NOT TRANSLATE]"] = {
189784,
},
["召唤幼龙助阵"] = {
189785,
},
["自然精华"] = {
189787,
},
["Omnus Defeated Tracker [DO NOT TRANSLATE]"] = {
189789,
},
["大地之涌"] = {
217027,
},
["烈焰尾迹"] = {
189799,
227778,
},
["天空飞跃"] = {
189802,
247825,
247832,
247865,
247953,
319738,
319741,
319746,
355017,
},
["蜡烛投掷"] = {
189805,
},
["虚空反馈"] = {
189806,
},
["Hidden Mythic Copydamage [DO NOT TRANSLATE]"] = {
189808,
},
["入侵"] = {
189818,
277614,
279483,
280771,
280774,
291261,
291262,
291629,
295055,
295057,
},
["Mal'Ganis Credit"] = {
189819,
},
["军团的视线"] = {
189822,
},
["获得1点入侵点数"] = {
189824,
},
["救火队员"] = {
189830,
},
["尖叫呼喊"] = {
189835,
},
["Screeching Felbat Despawn Ping"] = {
189836,
},
["Elothir Dialog"] = {
189839,
},
["死亡仪式"] = {
189844,
},
["Drogbar Weights - Bicep Curl"] = {
189845,
225363,
235911,
},
["指向逐除光环"] = {
189846,
},
["击杀奖励：恶魔羁押"] = {
189847,
191833,
191987,
},
["目标盟友"] = {
189848,
},
["梦行者"] = {
189849,
189854,
377082,
},
["Drogbar Weights - Walking Bicep Curls"] = {
189850,
},
["恶魔羁押：完成"] = {
189851,
},
["中箭"] = {
189852,
190076,
},
["宁静心灵"] = {
189857,
403521,
},
["Start Socrethar Ejection Convo [DO NOT TRANSLATE]"] = {
189861,
},
["风险投资公司救火员背包"] = {
189863,
},
["EFF Area Trigger Dummy Timer Aura A"] = {
189864,
},
["放置肉块"] = {
189867,
},
["吃掉肉"] = {
189868,
},
["大德鲁伊的力量"] = {
189870,
213121,
392302,
},
["Construct Detonation [DO NOT TRANSLATE]"] = {
189871,
},
["母亲之树的回忆"] = {
189877,
},
["Yrel VO Delay"] = {
189879,
},
["虚空之星"] = {
189894,
1231909,
1231921,
1231925,
1232397,
},
["虚空之星锁定"] = {
189895,
190806,
190807,
190808,
},
["召唤德崔斯"] = {
189900,
},
["召唤萨维娜和森斯"] = {
189901,
},
["召唤卡德加"] = {
189902,
191739,
202367,
230064,
},
["Reverse Cast Charm"] = {
189905,
190239,
197215,
},
["卓格巴尔重物"] = {
189910,
},
["中毒与易伤"] = {
189911,
},
["负重"] = {
189912,
189915,
191382,
},
["夜鬃猛击"] = {
189913,
},
["梦魇牢笼"] = {
189914,
},
["碎岩"] = {
189920,
189929,
189983,
189988,
189989,
1270438,
1270451,
1270452,
},
["Jeremy's Test Client Scene"] = {
189922,
},
["德鲁伊之触"] = {
189923,
189924,
195823,
195893,
195896,
195899,
203206,
},
["祭师召唤"] = {
189930,
},
["受难者的凝视：转移"] = {
189932,
},
["受难者的凝视"] = {
189933,
189934,
},
["受难者的凝视：心跳计时"] = {
189935,
},
["食魂者的牵挂：断裂"] = {
189936,
},
["食魂者的牵挂"] = {
189937,
189938,
},
["织暗的拥抱"] = {
189939,
189942,
},
["织暗的拥抱：心跳声"] = {
189940,
},
["织暗的拥抱：释放"] = {
189941,
},
["Kill Credit: Coven Bloodscreamer"] = {
189948,
},
["召唤复仇鹰身人"] = {
189955,
},
["邪能烈焰冲击"] = {
189956,
},
["邪能流星爆炸"] = {
189959,
189961,
},
["加急订单：船坞"] = {
191353,
191358,
191359,
191360,
191361,
191362,
191363,
191364,
191365,
191366,
191367,
191368,
191373,
},
["Ritualist FX Bunny Ping"] = {
189965,
},
["移除梦魇折磨地下城 LEVEL 1 PH"] = {
189969,
},
["移除梦魇折磨地下城 LEVEL 2 PH"] = {
189971,
},
["移除梦魇折磨地下城 LEVEL 3 PH"] = {
189974,
},
["祭师目标ping"] = {
189976,
},
["7.0 Val'sharah - TEST - twh SELF"] = {
189985,
},
["召唤萨维斯"] = {
189993,
190934,
193120,
},
["Create Shipment - Shipyard - Destroyer - Tutorial"] = {
190000,
190001,
},
["石刺喷发"] = {
190008,
},
["吸血旋风"] = {
190017,
},
["黑暗追击"] = {
1267121,
1267122,
1267124,
},
["移除梦魇折磨地下城 LEVEL 4 PH"] = {
190032,
},
["邪血打击"] = {
190043,
},
["邪血腐蚀"] = {
190044,
190045,
},
["Cosmetic Trash Fel Beam [DO NOT TRANSLATE]"] = {
190046,
},
["Cosmetic Trash Void Beam [DO NOT TRANSLATE]"] = {
190047,
},
["虚空腐化"] = {
194016,
},
["EFF Area Trigger Dummy Timer Aura B"] = {
190056,
},
["熔岩充能武器"] = {
190058,
},
["被希尔瓦娜斯射中"] = {
190059,
190061,
},
["蒙蔽怒火"] = {
190060,
},
["梦魇爆发"] = {
190063,
190066,
},
["邪火元素首领刷新"] = {
190065,
},
["溢流邪能"] = {
190068,
190071,
190077,
},
["召唤天角旋风"] = {
190069,
},
["Zephyrus Clean-Up"] = {
190075,
},
["Zephyrus Closing Scene"] = {
190079,
},
["低同步率"] = {
190087,
190466,
},
["召唤黑锋之门"] = {
190089,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 01"] = {
190093,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 02"] = {
190095,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 03"] = {
190096,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 04"] = {
190097,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 01"] = {
190098,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 02"] = {
190099,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 03"] = {
190100,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 04"] = {
190101,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 01"] = {
190102,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 02"] = {
190103,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 03"] = {
190104,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 01"] = {
190105,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 02"] = {
190106,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 03"] = {
190107,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 04"] = {
190108,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 01"] = {
190109,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 02"] = {
190111,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 03"] = {
190112,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 04"] = {
190113,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 01"] = {
190114,
},
["Allow Phase 2 Spells"] = {
190117,
},
["Allow Phase 3 Spells"] = {
190118,
},
["恐怖卫士攻击"] = {
190121,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 02"] = {
190123,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 03"] = {
190124,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 04"] = {
190125,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 05"] = {
190126,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 01"] = {
190127,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 02"] = {
190128,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 03"] = {
190129,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 04"] = {
190130,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 01"] = {
190131,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 02"] = {
190134,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 03"] = {
190135,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 04"] = {
190136,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 05"] = {
190137,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 01"] = {
190138,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 02"] = {
190139,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 03"] = {
190140,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 04"] = {
190141,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 01"] = {
190142,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 02"] = {
190143,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 03"] = {
190144,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 04"] = {
190146,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 01"] = {
190147,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 02"] = {
190148,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 03"] = {
190149,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 01"] = {
190150,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 02"] = {
190151,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 03"] = {
190152,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 04"] = {
190153,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 01"] = {
190154,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 02"] = {
190155,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 03"] = {
190156,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 04"] = {
190157,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 01"] = {
190158,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 02"] = {
190159,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 03"] = {
190160,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 04"] = {
190162,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 05"] = {
190163,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 01"] = {
190164,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 02"] = {
190165,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 03"] = {
190166,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 04"] = {
190167,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 01"] = {
190168,
},
["不稳定的爆盐炸弹"] = {
190169,
190174,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 02"] = {
190170,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 03"] = {
190171,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 04"] = {
190172,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 05"] = {
190173,
},
["哈维变形为奥丁"] = {
190176,
},
["变形触发"] = {
190178,
},
["Kill Credit: Burn the Candle at Both Ends"] = {
190179,
},
["魔法汁液"] = {
190182,
},
["祭师邪能之球bunny ping"] = {
190183,
},
["军团调整光环"] = {
190188,
},
["召唤奖励宝箱"] = {
190189,
195706,
},
["沉重扳手"] = {
190190,
},
["侏儒斥力盾"] = {
190192,
},
["梦魇之息"] = {
197056,
197503,
218824,
},
["艾露恩之光"] = {
190198,
190202,
191859,
192185,
192602,
192656,
197890,
197894,
197897,
197910,
197941,
197953,
198958,
201359,
204294,
204481,
204485,
204491,
204540,
208937,
209649,
209747,
213342,
214997,
215649,
224136,
224137,
224138,
224139,
224544,
224579,
224580,
224583,
224585,
224589,
224590,
224593,
224595,
224598,
224599,
224608,
224610,
224629,
224631,
224633,
224635,
224639,
224640,
224641,
224643,
228210,
228218,
277744,
},
["引导图腾"] = {
190199,
},
["Trap Saber"] = {
190200,
},
["变形：水晶之怒"] = {
190208,
},
["梦魇图腾光环"] = {
190209,
},
["腐化月爪光环"] = {
190211,
},
["Gryphon Rider Dummy Aura"] = {
190215,
190219,
},
["Ping Gryphon Rider"] = {
190216,
190217,
190221,
190222,
},
["魔火防护"] = {
190227,
},
["召唤轰炸！"] = {
190228,
},
["复仇回避"] = {
190229,
195327,
198793,
198795,
198813,
200899,
232709,
290291,
290292,
344866,
1227875,
1227882,
1227892,
},
["6.2 Shipyard - Replace Destroyer Blueprint"] = {
190241,
},
["[UNUSED]"] = {
190245,
192343,
192382,
192554,
192555,
196678,
282847,
},
["6.2 Shipyard - Replace Blast Furnace Blueprint"] = {
190247,
},
["俯冲攻击"] = {
190250,
190254,
196618,
196655,
324407,
324408,
},
["Rescue Townie Dummy Ping Self"] = {
190260,
},
["风暴巨龙的心脏"] = {
190276,
},
["Storm Dragon Heart Lightning FX"] = {
190285,
},
["营救雏鸟"] = {
190286,
},
["召唤获救的幼崽"] = {
192608,
},
["Rescued Hatchling Leave Periodic"] = {
190290,
},
["Test Charge"] = {
190293,
},
["召唤追猎者"] = {
190294,
223867,
},
["跳跃横扫"] = {
190297,
190298,
194881,
207876,
1251569,
},
["守望者的敬意"] = {
190299,
190318,
},
["乱窜"] = {
190302,
190304,
},
["亮爪"] = {
190303,
},
["Mythic Phase Combat Channel"] = {
190310,
},
["萨莉斯·黑暗猎手"] = {
190311,
},
["虚空升腾"] = {
190314,
190327,
},
["燃影射击"] = {
330063,
331416,
},
["挖取"] = {
190324,
},
["告诉玩家挖出我的心脏"] = {
190328,
},
["到塔纳安的传送门"] = {
190343,
},
["银色战旗"] = {
190349,
},
["疫染之箭"] = {
190351,
190353,
190354,
208027,
208050,
208054,
208055,
289720,
289721,
289722,
},
["银色战斗号角"] = {
190359,
190360,
},
["召唤洁儿"] = {
190369,
190370,
},
["11th Anniversary Test Spell"] = {
190378,
},
["黑暗导管"] = {
190395,
190396,
},
["旋转战刃"] = {
190410,
203482,
203639,
290066,
290067,
314491,
},
["灵魂导管"] = {
190418,
190423,
190424,
362298,
362436,
},
["尘云"] = {
190422,
200113,
374963,
383227,
389601,
389618,
389634,
389963,
389968,
390177,
390184,
390188,
390203,
394069,
395189,
400719,
400724,
1284655,
},
["芬芳酒意"] = {
190434,
},
["小动物投掷"] = {
190436,
},
["Area Trigger"] = {
190437,
190438,
197825,
212757,
233540,
250444,
256048,
287902,
287903,
287904,
287905,
287906,
287907,
287908,
287909,
287910,
287911,
287912,
287913,
287953,
287954,
287955,
287956,
287957,
287958,
287959,
287960,
287961,
287962,
287963,
287964,
287965,
287966,
306441,
306442,
306937,
306938,
312089,
326959,
327954,
344233,
366492,
414860,
422349,
},
["虹吸圣物"] = {
190442,
},
["护体飞轮"] = {
190443,
},
["释放魔法"] = {
190450,
},
["无视苦痛"] = {
190456,
316778,
1277297,
},
["风行者的指引"] = {
190457,
378905,
424571,
},
["后门"] = {
190465,
},
["精确射击"] = {
190467,
324984,
342522,
1231995,
},
["眼魔"] = {
190476,
},
["漂浮的碎片"] = {
190483,
},
["灵魂 01"] = {
190484,
},
["穆兹"] = {
190491,
191226,
},
["怒雷"] = {
190493,
193777,
},
["Work"] = {
190496,
},
["灵魂 02"] = {
190500,
},
["灵魂 03"] = {
190501,
},
["治疗之壳"] = {
190503,
},
["沸腾腐蚀"] = {
190508,
190510,
190511,
190512,
190513,
190518,
190519,
190521,
190524,
190525,
190589,
190590,
223490,
224114,
224115,
},
["暴风图腾强化熔岩"] = {
190507,
},
["召唤虚空传送门"] = {
190517,
},
["召唤贝贝"] = {
190545,
235344,
},
["巨龙全息影像"] = {
190546,
},
["收获鱼卵"] = {
190547,
},
["收割鱼人碎块"] = {
190548,
},
["Rulers Hologram Visual"] = {
190549,
},
["收割蜘蛛囊袋"] = {
190554,
},
["玩家全息影像"] = {
190556,
},
["召唤国王控制者"] = {
190557,
},
["Cosmetic - Fel Beam"] = {
190558,
236739,
},
["一罐蜘蛛"] = {
239943,
},
["召唤战士国王"] = {
190560,
},
["召唤神秘的国王"] = {
190561,
},
["召唤龙骑兵国王"] = {
190562,
},
["召唤女武神之王"] = {
190563,
},
["Kings Move Trigger"] = {
190564,
},
["Kings Point Trigger"] = {
190565,
},
["Kings Despawn Trigger"] = {
190566,
},
["玛格纳的榜样"] = {
190588,
},
["伊瑟拉的救赎"] = {
190595,
},
["召唤梦魇兽"] = {
190597,
},
["Engulfed Felstalker Cosmetics"] = {
190600,
},
["试验性邪能提取"] = {
190603,
},
["邪能宝珠装饰"] = {
190609,
209344,
},
["突袭玛顿：军团传送门爆炸"] = {
190610,
},
["邪能蛛网"] = {
190611,
190612,
190613,
192573,
},
["腐化藤蔓"] = {
190617,
190624,
192562,
192702,
},
["时空之力"] = {
190623,
},
["灵魂链接治疗"] = {
190625,
},
["开拓者"] = {
190632,
199921,
231390,
261678,
441347,
441352,
444849,
},
["怒火释放"] = {
190642,
},
["风暴强化武器"] = {
190648,
},
["火焰强化武器"] = {
190649,
},
["巫妖王的印记"] = {
190652,
191295,
},
["卡拉波仪式伪装"] = {
190657,
},
["霜狼蛮兵战甲"] = {
190660,
},
["暗影传送门"] = {
190664,
200604,
1301482,
1302195,
1303497,
},
["Drogbar \"Fishing\" Throw"] = {
190671,
196121,
},
["Drogbar \"Fishing\" Smash"] = {
190672,
},
["Drogbar \"Fishing\" Mouth Fling"] = {
190675,
196123,
},
["卡多雷书籍"] = {
190677,
},
["动力增强"] = {
190678,
190765,
},
["Mystic King Channel"] = {
190685,
},
["灵魂漩涡"] = {
190693,
204462,
204493,
208581,
270718,
284475,
284478,
284479,
295857,
},
["BOT - Stats - Enchants"] = {
190695,
},
["邪能撞击"] = {
200538,
200541,
200559,
251999,
},
["混沌之源"] = {
190698,
},
["召唤巨龙控制者"] = {
190707,
},
["召唤巨龙"] = {
190708,
369717,
395564,
395572,
396409,
396479,
398102,
398103,
398104,
398105,
398109,
400540,
},
["魔化公鸡"] = {
190710,
},
["增强之怒"] = {
190712,
},
["Dragons Powered Visual"] = {
190715,
},
["召唤鲜血图腾牛头人"] = {
190716,
},
["不稳定的雪橇"] = {
190720,
},
["召唤贝恩·血蹄"] = {
190729,
326294,
326295,
},
["召唤灵魂行者黑角"] = {
190730,
191562,
},
["梅拉就在附近"] = {
190731,
191564,
},
["War Harness"] = {
190732,
193918,
},
["畏缩！"] = {
190739,
},
["精通：法力专家"] = {
190740,
},
["Eye On the Prize: Inquisitor Baleful Dies 01"] = {
190742,
},
["Kings Powered Visual"] = {
190745,
},
["正在强化"] = {
190746,
},
["巨龙怒吼触发"] = {
190749,
},
["龙息触发"] = {
190750,
},
["邪能碎裂武器油"] = {
190755,
},
["BOT - Universal Potion - 6.x"] = {
190757,
},
["Storm Visual"] = {
190758,
},
["激活死亡符文"] = {
190759,
192559,
},
["Zeradar Spawn Visual"] = {
190760,
},
["泽拉达尔焦点"] = {
190761,
},
["泽拉达尔"] = {
190762,
},
["Watchers Powered Visual"] = {
190763,
},
["鱼蛋被动"] = {
190766,
190767,
},
["全息影像激活"] = {
190773,
},
["提取奴隶"] = {
190775,
},
["索克雷萨之咒"] = {
190776,
},
["释放风暴"] = {
190782,
190783,
},
["邪能鸡蛋加火腿"] = {
190834,
},
["Cancel Blackout"] = {
190790,
},
["6.1 Legendary Cinematic"] = {
190791,
190792,
},
["加入伊利达雷：库斯卡—播放场景"] = {
190793,
},
["集尸者"] = {
190805,
1264787,
1275454,
},
["Rune Visual"] = {
190814,
223037,
320438,
320440,
320441,
320442,
376897,
376902,
376903,
376904,
},
["虚空陷阱"] = {
245278,
245873,
246027,
470698,
},
["顽石"] = {
190832,
267336,
267377,
},
["3% Credit"] = {
190839,
},
["2% Credit"] = {
190840,
193190,
},
["加入伊利达雷：破坏魔—播放场景"] = {
190851,
},
["风行者的遗产"] = {
190852,
190854,
406425,
406449,
},
["风暴的召唤"] = {
190865,
190881,
266977,
266978,
278582,
285259,
392382,
},
["与拉希奥见面"] = {
190864,
},
["Chain Dummy Beam"] = {
190880,
},
["Kill Credit: Ebyssian"] = {
190885,
},
["召唤玛克斯韦尔·泰罗索斯男爵"] = {
190886,
216037,
216261,
},
["利爪之印"] = {
190888,
190909,
},
["远程大军之印"] = {
190889,
191380,
},
["隐匿萨特之印"] = {
190890,
191080,
},
["冥狱深渊之角"] = {
190895,
190896,
190906,
190911,
190916,
190920,
},
["梦魇射击"] = {
190897,
},
["召唤奥金·铁牛"] = {
190902,
190903,
},
["尤特纳的祝福"] = {
190904,
190905,
},
["力量试炼得分"] = {
190908,
},
["看着兰尔拉·亮纹传送"] = {
190912,
},
["鬼魂形态"] = {
190917,
199738,
199745,
207886,
267978,
},
["召唤蜘蛛宠物"] = {
190926,
},
["泰坦防御者死亡"] = {
190930,
},
["携带尤特纳的头"] = {
190939,
},
["扔出尤特纳的头"] = {
190941,
},
["场景追踪"] = {
190944,
190964,
},
["Create Area Trigger - XP"] = {
190946,
},
["召唤神王"] = {
190947,
},
["神王传送门"] = {
190948,
},
["拾荒者之赐"] = {
190949,
},
["寻宝者之赐"] = {
190950,
},
["收割者之赐"] = {
190951,
},
["屠戮者之赐"] = {
190952,
},
["Create Area Trigger - Rep"] = {
190961,
},
["Create Area Trigger - Artifact XP"] = {
190962,
},
["Create Area Trigger - Trade Mats"] = {
190963,
},
["从仪式洞穴传送到小岩洞"] = {
190967,
190983,
196790,
},
["移除神秘啤酒"] = {
190969,
},
["迅捷采药"] = {
190970,
255034,
},
["迅捷采矿"] = {
190971,
255037,
},
["夺魂之镰"] = {
190972,
190975,
199853,
205350,
288307,
},
["迅捷剥皮"] = {
190973,
255038,
},
["迅捷测量"] = {
190974,
255039,
},
["军团草药学"] = {
201702,
265832,
},
["军团采矿"] = {
201706,
265850,
},
["军团剥皮"] = {
201707,
265868,
},
["风之箭矢"] = {
191043,
214826,
},
["月光能量控制"] = {
191046,
},
["test spell for patt"] = {
191047,
},
["猎人的召唤"] = {
191048,
191070,
191323,
301722,
},
["水中奔跑"] = {
191049,
},
["沉睡雕像"] = {
191054,
191821,
},
["风之箭矢弹幕"] = {
191061,
},
["牛头人鼓手"] = {
191069,
},
["魔网振荡器"] = {
191077,
222924,
},
["亮剑"] = {
191084,
191090,
},
["INTERNAL BOT - 10 Minute Drain"] = {
191085,
},
["放逐到深岩之洲"] = {
191088,
},
["Give Me Sight Beyond Sight: Clear Spectral Sight Cooldown"] = {
191092,
},
["Give Me Sight Beyond Sight: Cancel Periodic Trigger Aura"] = {
191096,
},
["投掷剑舞"] = {
191102,
},
["冬幕节暴君维哈里"] = {
191105,
},
["欢乐掠夺者"] = {
191107,
},
["风暴回响"] = {
385714,
},
["召唤纳瓦罗格"] = {
191109,
191110,
192536,
192537,
206897,
206898,
233558,
233559,
},
["Give Me Sight Beyond Sight: Jace Darkweaver Option 1 Gossip"] = {
191126,
},
["呼啸风暴"] = {
191127,
191149,
191160,
191162,
210845,
},
["冬幕节上古执行者"] = {
191128,
},
["冬幕节上古先驱"] = {
191129,
},
["冬幕节上古统御者"] = {
191130,
},
["狼群攻击：动物嘲讽 01"] = {
191133,
},
["灵魂小屋对话"] = {
191142,
195622,
},
["通用魔法隐形"] = {
191143,
},
["营救儿童"] = {
191145,
},
["狼群攻击：动物嘲讽 02"] = {
191147,
},
["召唤梅拉·高岭"] = {
191148,
207991,
},
["牺牲供品"] = {
191151,
},
["莫拉舒的灵魂"] = {
191152,
},
["Ebonhorn Escort Control"] = {
191155,
191156,
},
["吸取宝珠之光"] = {
191159,
191166,
191169,
191171,
},
["小动物驱散"] = {
191163,
196973,
},
["Ebonhorn Escort Clean Up"] = {
191172,
},
["Drogbar Weights - Overhead Press"] = {
191173,
235912,
},
["邪能隐形"] = {
191174,
191175,
},
["Kill Credit: Spoke with Odyn"] = {
191178,
},
["锦标赛规则激活"] = {
191180,
},
["Fel Creeper: Descend from Ceiling Web Channel"] = {
191183,
},
["幻象：寒冬之握"] = {
191215,
},
["心脏被挖出"] = {
191217,
},
["Chieftain Escort Clean Up"] = {
191218,
},
["猫头鹰雕像外观"] = {
191235,
191287,
191297,
},
["魔石锻造入门"] = {
191237,
},
["Cosmetic - Emote - Eat Cookie"] = {
191242,
},
["初级魔石锻造"] = {
191243,
},
["瓦格里的速度"] = {
191245,
},
["死亡之翼的放逐"] = {
191254,
194994,
},
["Create Shipment - Shipyard - Destroyer - Tutorial 2"] = {
191256,
191372,
},
["Cosmetic - Bomb in Disguise"] = {
191277,
},
["Cosmetic - Dynamite Robot"] = {
191280,
},
["钢铁液氮"] = {
191282,
},
["勇气号角"] = {
191284,
228012,
228871,
228874,
},
["古怪的礼物"] = {
191285,
191291,
191298,
191299,
},
["烈焰迫击炮"] = {
191290,
251924,
251931,
},
["英灵殿的号角"] = {
191318,
191322,
191327,
},
["配方：魔石胸甲"] = {
191324,
},
["腐化之息"] = {
191325,
199329,
199332,
339393,
339397,
},
["配方：魔石手甲"] = {
191330,
},
["配方：魔石蹄铁"] = {
191331,
},
["Kill Credit: Naval Equipment Gossip"] = {
191333,
},
["精通：狩猎伙伴"] = {
191334,
},
["狩猎伙伴"] = {
191335,
191336,
201096,
376280,
},
["配方清单：高级魔石铸造"] = {
191338,
},
["快速击杀"] = {
191339,
191342,
},
["提神炸弹效果"] = {
191340,
},
["Vault Credit"] = {
191346,
},
["Kill Credit: Forged Weapon"] = {
191347,
},
["配方：魔石护臂"] = {
191348,
},
["水晶之怒"] = {
191350,
},
["恐惧魔王飞行形态"] = {
191351,
},
["配方：魔石护胫"] = {
191354,
},
["舔舐伤口"] = {
191379,
200561,
235060,
},
["穿刺碎片"] = {
191395,
191417,
191418,
191422,
193941,
194220,
226291,
1216204,
},
["野兽狡诈"] = {
191397,
},
["急促射击"] = {
191401,
},
["Orders for Your Captains: Play Scene - Shivarra"] = {
191402,
},
["邪能轰鸣"] = {
191403,
},
["Throw Ball Check"] = {
191404,
},
["野兽狂野"] = {
191413,
},
["野兽坚韧"] = {
191414,
200414,
},
["死亡仪祭"] = {
191415,
},
["折磨射线"] = {
191416,
},
["致命缠绕"] = {
191419,
},
["邪能骚动"] = {
191423,
},
["Send Order Formation Celebration Event"] = {
191424,
},
["Play Scene: Death Knight - Order Pronouncement Speech"] = {
191426,
},
["召唤萨维娜"] = {
191431,
},
["破裂"] = {
191435,
198752,
198891,
225919,
225921,
227202,
263642,
270539,
370763,
390362,
400381,
420939,
420940,
420941,
427361,
469966,
469967,
1222337,
1222365,
1241833,
1241837,
1241856,
1241908,
1241940,
1241999,
1242224,
1242257,
1289913,
},
["撤退！"] = {
191436,
191439,
},
["腐化之触"] = {
191442,
390275,
},
["清理克隆体"] = {
191445,
},
["砰，砰砰！"] = {
191447,
191448,
191468,
},
["Stop the Bombardment: Legion Devastator Fire"] = {
191454,
},
["Quest Credit - Leyweaver Erenyi"] = {
191458,
},
["铁角魔石铸造"] = {
191462,
},
["刃舞者的爪牙"] = {
191463,
},
["凡图斯符文：乌索克"] = {
208843,
},
["飞越"] = {
191465,
},
["伊利达雷援军"] = {
191466,
236780,
237196,
238015,
},
["天空飞跃去往达拉然"] = {
191473,
191474,
},
["Warrior Skyjump - Impact Visual"] = {
191477,
},
["释放战争领主加尔顿"] = {
191481,
},
["INTERNAL BOT - 5 Minute Drain"] = {
191482,
},
["传送到宝库"] = {
191484,
},
["疫病使者"] = {
191485,
},
["黑暗十字军"] = {
191488,
},
["无信者之灾"] = {
191492,
191494,
265147,
},
["召唤雷霆"] = {
191493,
260897,
},
["震颤大地"] = {
191499,
424368,
1218248,
},
["熔岩灌注"] = {
191504,
407678,
407692,
417958,
428473,
},
["岩石投掷"] = {
191509,
191530,
203694,
203695,
275665,
},
["Cosmetic - Emote - Eat Snowball"] = {
191518,
},
["追随者：大领主达里安·莫格莱尼"] = {
191521,
},
["精通：亲密伙伴"] = {
191528,
191529,
},
["Black Hole Knockback"] = {
191536,
},
["近战覆盖"] = {
191541,
191585,
230045,
296344,
301621,
},
["冥狱深渊"] = {
191542,
191543,
191558,
191559,
191560,
191806,
191835,
191849,
194496,
196024,
196025,
201147,
203081,
203154,
},
["统御之一"] = {
191545,
},
["统御之二"] = {
191548,
},
["统御之三"] = {
191549,
},
["统御之四"] = {
191550,
},
["统御之五"] = {
191551,
},
["统御之六"] = {
191552,
},
["统御之七"] = {
191553,
},
["统御之八"] = {
191554,
},
["致命坚韧"] = {
191565,
},
["Stop the Bombardment: Devastator Frost State"] = {
191568,
},
["萨满治疗"] = {
191582,
191591,
},
["刷新邪恶萨里斯"] = {
191583,
},
["邪恶耐性"] = {
191584,
389682,
},
["恶性病变"] = {
263691,
},
["符文刺青"] = {
191592,
191593,
191594,
224466,
224467,
224468,
239106,
239107,
},
["梦魇纠缠"] = {
191596,
},
["大地协调"] = {
191598,
},
["摧毁树根"] = {
191601,
},
["地狱火之一"] = {
191603,
},
["地狱火之二"] = {
191604,
},
["地狱火之三"] = {
191605,
},
["地狱火之四"] = {
191606,
},
["地狱火之五"] = {
191607,
},
["地狱火之六"] = {
191608,
},
["地狱火之七"] = {
191609,
},
["地狱火之八"] = {
191610,
},
["酒杯砸击"] = {
191614,
},
["应许之一"] = {
191615,
},
["应许之二"] = {
191616,
},
["应许之三"] = {
191617,
},
["应许之四"] = {
191618,
},
["应许之五"] = {
191619,
},
["应许之六"] = {
191620,
},
["应许之七"] = {
191621,
},
["应许之八"] = {
191622,
},
["不朽之一"] = {
191624,
},
["不朽之二"] = {
191625,
},
["不朽之三"] = {
191626,
},
["不朽之四"] = {
191627,
},
["不朽之五"] = {
191628,
},
["不朽之六"] = {
191629,
},
["不朽之七"] = {
191630,
},
["不朽之八"] = {
191631,
},
["风暴守护者"] = {
214440,
},
["灵界传送门"] = {
191636,
191637,
},
["德拉诺探路者"] = {
329284,
},
["学习德拉诺探路者"] = {
191646,
},
["恶魔猎手起始"] = {
191649,
193284,
223536,
},
["召唤阿黛雅·熔炉"] = {
191658,
},
["暗月军团卡片"] = {
191659,
},
["加入伊利达雷：召唤灰舌潜伏者"] = {
191662,
},
["加入伊利达雷：破坏魔—灵魂导弹02"] = {
191664,
},
["护手：对随机StringID 01的破坏者轰炸"] = {
191666,
},
["灭绝者轰炸"] = {
243700,
245036,
246223,
250916,
251186,
251205,
1238442,
},
["加入伊利达雷：召唤库斯卡唤海者"] = {
191668,
},
["护手：对玩家的破坏者轰炸"] = {
191669,
},
["加入伊利达雷：召唤破坏魔毁灭者"] = {
191671,
},
["配方：魔石护腰"] = {
191674,
},
["入侵开始：Banner Planted Client-Side Scene"] = {
191677,
},
["踩踏孵化中的鹰身人蛋"] = {
191681,
},
["投掷石环"] = {
191689,
},
["配方：魔石长靴"] = {
191690,
},
["紫色蜡烛火焰"] = {
191695,
197784,
},
["流明石：放弃"] = {
191699,
205642,
},
["配方清单：宗师级魔石铸造"] = {
191704,
},
["精神碾压"] = {
191709,
191710,
},
["骑乘独木舟"] = {
191714,
},
["重力之引"] = {
191721,
1263403,
1263449,
1278245,
},
["饥荒"] = {
191727,
327092,
},
["战争"] = {
191728,
},
["扩散"] = {
196105,
321233,
338664,
453096,
},
["诅咒大军"] = {
191731,
276837,
},
["闪光术"] = {
227422,
227423,
228521,
},
["双重末日"] = {
191741,
},
["诸界之灾"] = {
191747,
191748,
},
["蹒跚者"] = {
191760,
},
["顺风"] = {
191769,
191770,
198369,
198370,
390865,
},
["6.2 Shipyard - Tutorial Part 4 - Summon - Alliance"] = {
191776,
191796,
},
["拾荒"] = {
191778,
228929,
243707,
243711,
1296412,
},
["瘟疫毒云"] = {
191781,
191783,
333012,
},
["召唤阿拉托尔"] = {
191782,
1232071,
1232073,
1232341,
},
["受伤的守护者"] = {
191788,
},
["暴虐之风"] = {
191792,
191794,
191797,
191798,
191805,
192649,
217947,
218537,
218539,
225149,
367243,
},
["决斗 2"] = {
191793,
},
["瘟疫雕像"] = {
191795,
191810,
},
["邪灵"] = {
191800,
191892,
199831,
199836,
201173,
207971,
234152,
240327,
240329,
},
["阿苏纳选民"] = {
191808,
},
["选择瓦尔莎拉"] = {
191809,
},
["选中风暴峡湾"] = {
191812,
},
["至高岭 chosen"] = {
191813,
},
["Enable Rain Skybox"] = {
191815,
},
["Enable Lightning Skybox"] = {
191816,
},
["希尔格林饥渴状态"] = {
191817,
},
["桥梁爆破"] = {
191819,
},
["沉睡鬼魂"] = {
191820,
},
["指挥之颅"] = {
191824,
201095,
},
["塔拉萨饥饿状态"] = {
191825,
},
["坚石闪击"] = {
191826,
191834,
191836,
191852,
191854,
},
["摧毁邪能散播器"] = {
191827,
207501,
},
["更多气氛！"] = {
191830,
},
["Despawn Non-Holiday Guards"] = {
191838,
},
["检查坦克"] = {
191842,
},
["剧毒泥浆"] = {
1285495,
1286082,
1286086,
},
["漩涡之力"] = {
191861,
191877,
221664,
221665,
},
["Molten Regeneration [NEEDS VISUAL]"] = {
191862,
},
["自身昏迷"] = {
191863,
287385,
409291,
},
["黑锋战旗"] = {
191864,
},
["没有颅骨"] = {
191872,
},
["召唤罗萨琳"] = {
191874,
},
["罗萨琳就在附近"] = {
191875,
},
["Demon Detainment: Weaken Demon 02"] = {
191879,
},
["Demon Detainment: Weaken Demon 01"] = {
191880,
},
["五连击"] = {
191883,
191884,
191885,
},
["Animation Test - ArtMainLoop"] = {
191895,
192574,
},
["碎裂波动"] = {
191900,
191902,
240759,
257887,
1299256,
},
["矛"] = {
191903,
192021,
271882,
282481,
369351,
398860,
398887,
1288800,
},
["锯齿贝壳"] = {
191904,
},
["羁押"] = {
191905,
191925,
},
["Animation Test - ArtFistsLoop"] = {
191912,
192575,
},
["Animation Test - ArtDualLoop - Glaives"] = {
191913,
},
["Animation Test - ArtBowLoop"] = {
191914,
192577,
},
["转动"] = {
191917,
},
["Death Knight - Order Formation"] = {
191921,
218548,
},
["变形：碎地者"] = {
191923,
},
["符文效果"] = {
191926,
},
["阿曼萨加德的问候"] = {
191936,
191984,
},
["驯服阿鲁"] = {
191937,
},
["奥莉丝塔夫人的问候"] = {
191939,
191986,
},
["索瓦尔公爵的问候"] = {
191940,
191985,
},
["采矿技巧：魔石矿脉"] = {
191943,
191947,
191950,
},
["采矿技巧：魔石矿层"] = {
191944,
191951,
191952,
},
["采矿技巧：活性魔石"] = {
191945,
191953,
191954,
},
["腐烂爆破"] = {
215591,
215592,
},
["采矿技巧：邪能页岩矿脉"] = {
191956,
191957,
191958,
},
["采矿技巧：邪能页岩矿层"] = {
191959,
191961,
191963,
},
["带钩长矛"] = {
191960,
191972,
191980,
192024,
194673,
194674,
198927,
201238,
215400,
265376,
},
["围困碎片"] = {
191962,
},
["采矿技巧：活性邪能页岩"] = {
191964,
191965,
191966,
},
["采矿技巧：地狱硫磺"] = {
191968,
191969,
191971,
},
["冰冻爆裂"] = {
191982,
191988,
},
["战士传送俯冲"] = {
191983,
193446,
},
["链接灵魂"] = {
191998,
305316,
305320,
307266,
307305,
308216,
},
["业余时间：Hunter Invis"] = {
192009,
},
["召唤多头蛇子嗣"] = {
192010,
},
["驻留追随者：玛克斯韦尔·泰罗索斯男爵"] = {
192011,
},
["驻留追随者：守备官波鲁斯"] = {
192012,
},
["驻留追随者：奥伯妮·亮鬃"] = {
192013,
},
["光明之枪"] = {
198059,
198072,
198284,
198285,
198396,
202054,
202055,
202058,
227697,
227785,
423111,
423116,
},
["飞旋的灵魂"] = {
241118,
241645,
242898,
},
["驻留追随者：女伯爵莉亚德琳"] = {
192036,
},
["仪式光环"] = {
192051,
231328,
231333,
},
["绝望之吼"] = {
192061,
},
["莫格莱尼之誓任务完成"] = {
192064,
},
["玛格纳交谈结束"] = {
192065,
},
["飞跃至苍穹要塞"] = {
192084,
192085,
216016,
},
["梦魇兽压制"] = {
192086,
},
["恩赐之魂"] = {
192088,
},
["未激活的伐木机"] = {
192093,
},
["回旋战刃"] = {
192105,
192107,
},
["仪式碎裂"] = {
192110,
197731,
},
["破碎尖叫"] = {
238418,
255776,
},
["踢击诱饵"] = {
192117,
},
["打起精神！"] = {
192118,
},
["夜刃豹的祝福"] = {
192122,
},
["秘法师加护：追踪"] = {
192130,
},
["On Felbat Wings: Unlearned Taxi Illidari Foothold --> The Fel Hammer"] = {
192136,
},
["返回黑暗神殿：任务完成"] = {
192140,
},
["返回黑暗神殿：传送"] = {
192141,
},
["追者：纳兹格雷尔"] = {
192144,
},
["巴纳扎尔现身"] = {
192145,
192146,
},
["打破石块"] = {
192148,
286008,
286009,
},
["追随者：莱诺尔·风矛"] = {
192151,
},
["请打开"] = {
192154,
193272,
},
["取消符文石召唤"] = {
192159,
192160,
192161,
},
["幽灵织网蛛"] = {
192162,
},
["一袋蜘蛛"] = {
192164,
},
["一袋幽灵蜘蛛"] = {
192167,
},
["Banish (Blue) Chest"] = {
192168,
},
["搅拌"] = {
192172,
192175,
251713,
256523,
257808,
259900,
311655,
391187,
391188,
391190,
412711,
425836,
},
["纳瓦罗格传送"] = {
192186,
246961,
},
["AI Brain - AI Need - Remove Need (Override Points)"] = {
192187,
},
["释放奥图里斯：大师"] = {
192192,
},
["意志碎片"] = {
192197,
192207,
},
["检查内容"] = {
192199,
},
["传送：至高岭"] = {
192201,
},
["悲惨灵魂"] = {
192209,
192212,
},
["Personal Clone Prevention Aura"] = {
192210,
192213,
239981,
239982,
},
["维持召唤碎片"] = {
192216,
192488,
192491,
},
["正在释放"] = {
192217,
192387,
192493,
195039,
230905,
231196,
233758,
233792,
245621,
247890,
251546,
251744,
252674,
252830,
254869,
256330,
257991,
258654,
261753,
264831,
285718,
289185,
294518,
300656,
302472,
},
["守卫解散"] = {
192221,
},
["下水道守卫"] = {
192229,
223203,
},
["配方：邪钢锭"] = {
192236,
},
["配方：邪钢护臂"] = {
192239,
},
["开启PvP"] = {
192243,
},
["关闭PvP"] = {
192244,
},
["Cosmetic Holding Barrier"] = {
192245,
},
["连锁怒火"] = {
192247,
},
["Personal Clone Event A 1"] = {
192248,
},
["BOT - Player Health Regen"] = {
192251,
},
["摧毁灵魂收割器"] = {
192252,
195091,
201623,
231491,
},
["他们的编号是军团：灵魂收割器摧毁的导弹"] = {
192256,
},
["他们的编号是军团：灵魂残片，恶魔变种"] = {
192258,
},
["假人洞穴"] = {
192259,
192301,
},
["追踪者的印记"] = {
192260,
193548,
193564,
},
["濒死的伊利达雷"] = {
192264,
},
["主人鼓励"] = {
192265,
},
["河湾之路"] = {
192268,
197459,
202106,
},
["偷窃"] = {
192272,
210216,
210217,
1216621,
},
["收集海龟碎块"] = {
192273,
},
["收集血液样本"] = {
192276,
},
["Structure Stabilizer Presence Test"] = {
192279,
},
["召唤库尔迪拉"] = {
192285,
192286,
192290,
},
["夺目盛宴"] = {
192287,
192333,
},
["召唤死亡骑士追随者"] = {
192292,
},
["传送：画像室"] = {
192293,
},
["Structure Explosion on Random Bunny"] = {
192294,
},
["Structure Explosion on All Bunnies"] = {
192296,
},
["维持召唤艾希迪尔"] = {
192299,
192471,
},
["Despawn 艾希迪尔"] = {
192308,
},
["淬毒之刃"] = {
192310,
257281,
1307348,
},
["放入样品"] = {
192313,
192314,
},
["潜入暗影"] = {
192323,
},
["平衡刀刃"] = {
192326,
201470,
},
["追随者：纳兹戈林"] = {
192332,
},
["萃取毒素"] = {
192334,
},
["泼水"] = {
192336,
192337,
361921,
365330,
365433,
451050,
},
["Ping Test"] = {
192339,
},
["追随者：萨萨里安"] = {
192341,
},
["暗影行者"] = {
192345,
},
["传送至达拉然"] = {
192348,
199494,
205304,
},
["刺客大师"] = {
192349,
255989,
256735,
470676,
},
["他们的编号是军团：灵魂收割器—灵魂虹吸"] = {
192352,
},
["召唤罗娜载具 1"] = {
192354,
},
["召唤伊凡·奥希瓦"] = {
192356,
},
["腐化的种子"] = {
192361,
192383,
},
["到达台地"] = {
192363,
213725,
},
["召唤罗娜载具 2"] = {
192364,
},
["召唤罗娜载具 3"] = {
192368,
},
["纳瓦罗格到达传送"] = {
192369,
},
["拖曳目标"] = {
192374,
},
["爆炸 Ping"] = {
192375,
222056,
},
["淬毒刀刃"] = {
192376,
},
["艾迪经验条"] = {
192381,
195742,
197877,
},
["杀戮冲动"] = {
192384,
242164,
},
["深渊诅咒"] = {
192388,
217146,
},
["艾迪学徒转化"] = {
192397,
},
["恶魔链接"] = {
192399,
},
["收集枯萎样本"] = {
192408,
},
["食用"] = {
192410,
192418,
192419,
236747,
248211,
250264,
257823,
258168,
258270,
270392,
280927,
283383,
},
["你输了！"] = {
192413,
436270,
457582,
457583,
},
["Cosmetic - EmoteEat Rat - EJL"] = {
192416,
},
["Cosmetic - SitGround"] = {
192417,
},
["暗影迅捷"] = {
192422,
},
["毒素冲动"] = {
192424,
},
["标记玩家"] = {
192430,
},
["Despawn Charon's Key"] = {
192435,
},
["冰冠的召唤 - 放弃"] = {
192442,
},
["召唤好战的挑战者"] = {
192443,
192466,
},
["污染的匕首"] = {
192445,
192469,
},
["传送：瓦尔莎拉"] = {
192446,
},
["严酷坚韧"] = {
192447,
},
["血肉之盾"] = {
192453,
319357,
338435,
338438,
},
["移除腐化之刃"] = {
192456,
},
["血脉撕裂"] = {
192457,
},
["腐蚀吞噬"] = {
192464,
},
["传送：天火号"] = {
192465,
},
["护送武士奥罗"] = {
192467,
192727,
205051,
},
["达古尔的逃脱"] = {
192468,
},
["传送：黑暗女王的舰队"] = {
192477,
},
["海草"] = {
192483,
217128,
},
["邪能转化"] = {
192484,
},
["收集蒸馏粹取物"] = {
192494,
},
["携带蒸馏粹取物"] = {
192496,
},
["持有奥丁的宝珠"] = {
192498,
},
["投掷精华"] = {
192499,
},
["取消意志碎片"] = {
192509,
},
["取消力量碎片"] = {
192510,
},
["取消勇气碎片"] = {
192512,
},
["染疫"] = {
192513,
203315,
250674,
250678,
343652,
400163,
},
["黑暗之舞"] = {
192514,
},
["取消保持召唤艾希迪尔"] = {
192518,
192684,
},
["改装下水道的垃圾"] = {
192528,
},
["Cosmetic - Bear Swipe"] = {
192531,
},
["幼虫出生"] = {
192532,
192534,
},
["移除诅咒"] = {
192533,
},
["固定"] = {
192535,
292198,
},
["碎骨者"] = {
192538,
211936,
211941,
269188,
},
["骑乘瓦格里"] = {
192541,
},
["吸血鬼之牙"] = {
192542,
192543,
192544,
208793,
208794,
208795,
238686,
238687,
},
["血之盛宴"] = {
192548,
},
["Hallow's End Skybox"] = {
192556,
},
["喧哗之骨"] = {
192557,
274036,
},
["白骨破碎"] = {
192558,
225062,
},
["释放奥图里斯：完成"] = {
192560,
},
["无尽渴求"] = {
192567,
210081,
216019,
326982,
333119,
},
["地狱之口"] = {
192570,
},
["Animation Test - ArtDualLoop"] = {
192576,
},
["传送门光束"] = {
192578,
194560,
},
["艾格文的力量"] = {
192581,
193779,
211002,
},
["审判官之光"] = {
192596,
192597,
},
["重新提取"] = {
192599,
},
["Conversation: Illidan's Chamber Arrival"] = {
192605,
},
["Ashildir Talk Trigger"] = {
192606,
},
["瓦格里的周期"] = {
192616,
},
["强力激流"] = {
192620,
},
["火岩"] = {
192621,
248604,
},
["莱登之怒"] = {
192623,
192624,
},
["Conversation: Combat A"] = {
192626,
},
["Conversation: Combat B"] = {
192627,
},
["Conversation: Combat C"] = {
192628,
},
["地狱火山"] = {
192630,
205532,
},
["汹涌水流"] = {
192632,
314150,
314152,
},
["击杀奖励-被诅咒的维库人"] = {
192634,
},
["彩虹桥"] = {
192635,
215634,
},
["风暴猛击"] = {
192636,
381512,
381514,
},
["俘虏蛆虫"] = {
192638,
192639,
},
["抑魔金测试对话"] = {
192650,
},
["护腕爆炸"] = {
192655,
},
["袋里乾坤"] = {
192657,
192661,
312411,
318128,
},
["强化切割"] = {
192658,
194528,
},
["Council Credit"] = {
192659,
},
["议会会谈"] = {
192662,
},
["Conversation: Argument"] = {
192663,
},
["Before We're Overrun: Fel Beam"] = {
192664,
},
["军团之盾"] = {
192665,
221754,
},
["召唤Levitate Bunny"] = {
192666,
192667,
},
["秘法旋风"] = {
192673,
192679,
192680,
192681,
193014,
304170,
304171,
},
["Levitate Bunny Eject"] = {
192676,
},
["深渊领主传送门"] = {
192682,
},
["Ashildir Run Trigger"] = {
192683,
},
["军团集束炸弹"] = {
192687,
},
["互动：乌拉"] = {
192690,
},
["狂怒风暴"] = {
198361,
367798,
367801,
375066,
376637,
382555,
382556,
385490,
},
["灵魂激流"] = {
192714,
},
["他们的编号是军团：灵魂激流光束"] = {
192715,
},
["拒绝！"] = {
192724,
192725,
},
["被遗忘的知识卷轴"] = {
192730,
192731,
192748,
192749,
},
["投石车攻击"] = {
192733,
},
["投石车关闭"] = {
192734,
},
["Conversation: Gnome Pilot Banter"] = {
192738,
},
["审判之池：播放“使者”电影"] = {
192739,
},
["Pool of Judgement: Trigger Event"] = {
192740,
},
["逼真的小动物伪装"] = {
192744,
194690,
194691,
194692,
194693,
},
["海拉之握"] = {
192747,
},
["暗影庇体"] = {
192750,
204461,
},
["现形"] = {
192752,
216744,
332361,
359243,
386150,
413175,
},
["信号焰火（部落）"] = {
192755,
},
["Conversation: Khadgar"] = {
192756,
},
["传送到奥格瑞玛"] = {
192758,
208517,
473998,
},
["凡图斯符文：尼珊德拉"] = {
208844,
},
["凡图斯符文：伊格诺斯，腐蚀之心"] = {
208845,
},
["凡图斯符文：梦魇之龙"] = {
208846,
},
["凡图斯符文：萨维斯"] = {
208847,
},
["凡图斯符文：艾乐瑞瑟·雷弗拉尔"] = {
208848,
},
["凡图斯符文：塞纳留斯"] = {
208849,
},
["凡图斯符文：斯考匹隆"] = {
208850,
},
["凡图斯符文：时空畸体"] = {
208851,
},
["凡图斯符文：崔利艾克斯"] = {
208852,
},
["凡图斯符文：魔剑士奥鲁瑞尔"] = {
208853,
},
["凡图斯符文：提克迪奥斯"] = {
208854,
},
["凡图斯符文：高级植物学家特尔安"] = {
208855,
},
["凡图斯符文：克洛苏斯"] = {
208856,
},
["凡图斯符文：占星师艾塔乌斯"] = {
208857,
},
["凡图斯符文：大魔导师艾利桑德"] = {
208858,
},
["凡图斯符文：古尔丹"] = {
208859,
235167,
},
["言情小说创作包"] = {
192804,
},
["幽灵渐隐雕文"] = {
219669,
},
["火花雕文"] = {
219573,
},
["眩晕雕文"] = {
219693,
},
["惊鸿掠电雕文"] = {
219513,
},
["鬼灵迅猛龙雕文"] = {
212631,
},
["星光弹雕文"] = {
212462,
},
["女王雕文"] = {
212642,
},
["邪触之魂雕文"] = {
219713,
},
["熊熊烈焰雕文"] = {
219831,
},
["金黄之翼雕文"] = {
220083,
220179,
},
["破碎之翼雕文"] = {
220221,
220226,
},
["先知塔罗牌"] = {
192854,
},
["小型奥术消耗品"] = {
192857,
},
["遇刺者之血"] = {
192923,
192925,
},
["大型奥术消耗品"] = {
192926,
},
["巨型奥术消耗品"] = {
192927,
},
["传送至胡恩的回忆"] = {
192934,
},
["达古尔之握"] = {
192936,
195593,
195596,
195602,
},
["邪能精通"] = {
192939,
234244,
},
["腐蚀冲刺"] = {
192949,
192950,
192951,
},
["配方：职业雕文"] = {
192962,
},
["议会会谈 — 接受任务"] = {
192965,
},
["指定目标的闪电打击"] = {
192966,
},
["投掷飞盘"] = {
311889,
311922,
},
["将飞盘回传"] = {
192982,
},
["增加货币"] = {
192983,
},
["愤怒嚎叫"] = {
296356,
},
["提取货币"] = {
192994,
},
["胡恩的回忆：召唤载具"] = {
192995,
193750,
194244,
},
["狂血"] = {
193001,
214458,
},
["配方：先知塔罗牌"] = {
193005,
193386,
193527,
},
["狱卒的牢房"] = {
193006,
203923,
},
["鱼叉践踏"] = {
193718,
193719,
193722,
225478,
},
["作战姿态"] = {
193011,
463906,
464877,
465221,
467598,
467600,
1272844,
},
["神圣之怒"] = {
193012,
193013,
},
["抵角冲锋"] = {
193016,
193091,
194564,
452828,
452830,
454726,
},
["脱困"] = {
193017,
257256,
388558,
},
["抑魔金调和"] = {
193020,
},
["抑魔金小助手（不显示）"] = {
193021,
},
["Channel Artifact Power"] = {
193025,
},
["喂食塔莉萨"] = {
193044,
193123,
223434,
},
["强化塔莉萨"] = {
193126,
},
["配方：金黄之翼雕文"] = {
193049,
},
["配方：邪触之魂雕文"] = {
193050,
},
["召唤风暴幼龙"] = {
193052,
},
["[DNT] Camera Shake"] = {
193053,
199586,
322075,
},
["治疗风暴"] = {
193058,
},
["沙丘"] = {
193060,
193061,
193064,
193066,
},
["Ping Thrall"] = {
193062,
193321,
},
["防护圣光"] = {
193063,
},
["Generic Dismount Flyer Area Aura"] = {
193068,
369240,
},
["虚空房间引导"] = {
193071,
193084,
193087,
},
["Reuse"] = {
193072,
296052,
349124,
394533,
396240,
408169,
474567,
},
["风雨欲来"] = {
193073,
193982,
},
["Generic Teleport Safe Loc"] = {
193074,
},
["Generic Teleport Flying/Falling Player To Safe Loc Area Aura"] = {
193076,
},
["放血扫击"] = {
193083,
193092,
},
["巴瑞克的仪祭 — 查看符文"] = {
193086,
},
["召唤最终载具"] = {
193094,
},
["圣锤天降"] = {
193100,
},
["TBC Timewalking Marker"] = {
193101,
},
["WLK Timewalking Marker"] = {
193102,
},
["Max-Level Quest Event Marker"] = {
193103,
},
["Skirmish Event Quest Marker"] = {
193104,
},
["Dungeon Event Quest Marker"] = {
193105,
},
["Battleground Event Quest Marker"] = {
193106,
},
["Pet Battle Event Quest Marker"] = {
193107,
196645,
},
["圣光之剑"] = {
193108,
214081,
403664,
},
["强化漩涡之柱"] = {
193114,
},
["寻找圣光"] = {
193116,
193117,
},
["召唤达拉希尔"] = {
193122,
},
["摧毁结界"] = {
193124,
},
["喂食希尔格林"] = {
193129,
},
["刷新监督者费罗拉克斯"] = {
193131,
},
["强化希尔格林"] = {
193132,
},
["召唤莫格莱尼"] = {
193136,
193137,
312788,
312789,
325912,
444248,
454393,
},
["石化牛头人"] = {
193139,
},
["驻扎追随者：大领主达里安·莫格莱尼"] = {
193140,
},
["驻扎追随者：萨萨里安"] = {
193141,
},
["驻扎追随者：库尔迪拉·织亡者"] = {
193142,
},
["狂怒雕像"] = {
193143,
193144,
200933,
273809,
},
["Animation Test - ArtDualLoop - Sword + Shield"] = {
193156,
},
["圣光复苏"] = {
193157,
},
["Animation Test - ArtDualLoop - Swords"] = {
193158,
},
["Animation Test - ArtDualLoop - Daggers"] = {
193160,
},
["Animation Test - ArtDualLoop - Mace + Offhand"] = {
193161,
},
["Animation Test - ArtDualLoop - Maces"] = {
193162,
},
["狼群守护者"] = {
193170,
},
["漩涡强化元素冲击"] = {
193172,
193197,
},
["狂欢"] = {
193173,
195290,
},
["涡轮冲锋"] = {
193187,
193188,
278865,
},
["5% Credit"] = {
193191,
197885,
},
["踢击杯子"] = {
193194,
193203,
},
["意志壁垒"] = {
193195,
362053,
},
["风暴引导"] = {
301493,
329530,
1217092,
1223529,
},
["传送：离开牧师虚空形态"] = {
193198,
},
["传送：牧师虚空形态"] = {
193199,
},
["告诉玩家使用元素冲击"] = {
193200,
},
["兵营被摧毁文本"] = {
193201,
193204,
},
["Malfurion Holdout Kill Credit"] = {
193202,
},
["Tichondrius Kill Credit"] = {
193212,
232584,
232585,
},
["永恒脐带"] = {
193213,
193249,
193320,
391517,
391519,
391527,
},
["舞动之刃"] = {
193214,
193233,
193234,
193235,
228003,
228004,
228006,
228007,
229115,
241859,
241860,
241861,
241862,
247261,
247262,
247264,
247269,
423082,
423086,
423089,
423092,
423100,
423103,
423106,
423107,
},
["克瓦迪尔笼子"] = {
204001,
204002,
204003,
},
["魔血之杯"] = {
193217,
},
["艾特洛假人"] = {
193220,
},
["装备战刃"] = {
193228,
193780,
1228474,
},
["Our Last Hope: On Abandon"] = {
193230,
},
["神鹤的偏斜之风"] = {
193231,
193232,
},
["难民对话"] = {
193246,
},
["Test State Spell"] = {
193247,
},
["神鹤之卷"] = {
193248,
193250,
},
["Get to High Ground - Abandon"] = {
193251,
},
["掠食侦测"] = {
193252,
251987,
},
["大出血"] = {
193261,
},
["Credit - Vethir Freed"] = {
193262,
},
["自然纪念"] = {
193264,
},
["投掷手斧"] = {
193265,
212357,
},
["变形 - 海咒长矛手"] = {
193266,
},
["攫取重击"] = {
193268,
193276,
209824,
},
["激活精华池"] = {
193269,
193277,
193278,
},
["坚壁重击"] = {
193275,
209827,
},
["维库人活力"] = {
193283,
},
["Cancel Huln Charge"] = {
193286,
},
["Cosmetic - Alpha State 10%"] = {
193288,
272647,
},
["驱雾术"] = {
193289,
},
["草药学日志"] = {
193290,
},
["安瑟瑞尔花"] = {
193292,
193293,
193294,
211262,
211268,
},
["入梦叶"] = {
193295,
193296,
193297,
211263,
211269,
},
["狐尾花"] = {
193298,
193299,
193300,
211085,
211264,
},
["夏斯卡格草"] = {
193301,
193302,
193303,
211098,
211266,
},
["星光玫瑰"] = {
193304,
193305,
193306,
211100,
211267,
},
["邪能球茎"] = {
193307,
193308,
193309,
211090,
211265,
},
["艾维娜的礼物"] = {
193313,
296240,
},
["命运骨骰"] = {
193316,
208244,
315508,
473248,
1214909,
},
["呼叫维瑟尔"] = {
193328,
193329,
193330,
193336,
193341,
193342,
},
["Jump to Fury Scenario"] = {
193334,
193335,
232639,
232731,
232825,
},
["强势连击"] = {
193356,
},
["残忍精准"] = {
193357,
},
["大乱斗"] = {
193358,
315997,
1259469,
},
["精准定位"] = {
193359,
},
["配方：被遗忘的知识卷轴"] = {
193363,
},
["接地魔法"] = {
193366,
},
["Arcane Orb Visual"] = {
193369,
},
["蝌蚪谈判"] = {
193370,
194133,
},
["召唤虚空"] = {
193371,
247795,
281032,
281033,
316826,
1227304,
},
["深渊的轰鸣"] = {
193375,
193376,
},
["Herbalism Trap - Aethril"] = {
193378,
},
["草药师陷阱 - 入梦叶（健康）"] = {
193379,
},
["草药师陷阱 - 入梦叶（梦魇）"] = {
193380,
},
["草药师陷阱 - 狐尾花"] = {
193381,
},
["草药师陷阱 - 夏斯卡格草"] = {
193382,
},
["草药师陷阱 - 星光玫瑰"] = {
193383,
},
["草药师陷阱 - 邪能球茎"] = {
193384,
},
["擦镜子"] = {
193389,
},
["以左转开始"] = {
193390,
},
["以右转开始"] = {
193391,
},
["Tiny Fire"] = {
193401,
},
["召唤无法安息的先祖"] = {
193410,
},
["Player Teather Visual"] = {
193413,
},
["Ghost State V2 (Blue)"] = {
193414,
246418,
},
["草药学技术：安瑟瑞尔花（等级 1）"] = {
193415,
},
["草药学技术：安瑟瑞尔花（等级 2）"] = {
193416,
},
["草药学技术：安瑟瑞尔花安瑟瑞尔草（等级 3）"] = {
193417,
},
["草药学技术：入梦叶（等级 1）\013\010"] = {
193418,
},
["草药学技术：入梦叶（等级 2）"] = {
193419,
},
["草药学技术：入梦叶（等级 3）\013\010"] = {
193420,
},
["草药学技术：狐尾花（等级 1）\013\010"] = {
193421,
},
["草药学技术：狐尾花（等级 2）\013\010"] = {
193422,
},
["草药学技术：狐尾花（等级 3）"] = {
193423,
},
["草药学技术：夏斯卡格草（等级 1）"] = {
193424,
},
["草药学技术：夏斯卡格草（等级 2）"] = {
193425,
},
["草药学技术：夏斯卡格草（等级 3）"] = {
193426,
},
["草药学技术：星光玫瑰（等级 1）"] = {
193427,
},
["草药学技术：星光玫瑰（等级 2）"] = {
193428,
},
["草药学技术：星光玫瑰（等级 3）"] = {
193429,
},
["草药学技术：邪能球茎（等级 1）"] = {
193430,
},
["草药学技术：邪能球茎（等级 2）"] = {
193431,
},
["草药学技术：邪能球茎（等级 3）"] = {
193432,
},
["致命变形"] = {
193435,
193803,
},
["艾特洛召唤"] = {
193436,
193437,
},
["气泡区域触发"] = {
193447,
},
["Shaman Events Debug"] = {
193450,
},
["艾特洛的缠绕"] = {
193464,
},
["精通：狙击训练"] = {
193468,
},
["永恒虚空召唤"] = {
193470,
336216,
344751,
344753,
},
["雇佣合同"] = {
193472,
193475,
1246360,
1246361,
1248320,
},
["我就是毁灭之锤"] = {
193474,
},
["光栅"] = {
193476,
},
["配方：暗月军团卡片"] = {
193479,
},
["挑战托尔国王"] = {
193481,
},
["挑战拉努夫国王"] = {
193482,
},
["挑战布约恩国王"] = {
193483,
},
["挑战赫尔多国王"] = {
193484,
},
["风暴协调"] = {
193491,
197150,
197153,
211882,
},
["奔波尔霸"] = {
193494,
205363,
206918,
206919,
231112,
232199,
299290,
299383,
299385,
},
["法斯尼尔的复仇"] = {
193495,
},
["涨潮"] = {
193497,
201977,
201981,
264820,
264825,
268690,
268691,
270892,
287519,
371425,
1283142,
1283343,
1283349,
1283350,
},
["作为敌对阵营加入阿什兰队列"] = {
193499,
},
["自身伤害20%"] = {
193500,
},
["返回英灵殿"] = {
193501,
},
["Doomhammer Rocks Visual"] = {
193503,
},
["邪能轰炸"] = {
193506,
194689,
221130,
221135,
234068,
235083,
235084,
235982,
242723,
242728,
244533,
244536,
246220,
251092,
337849,
345604,
360852,
371764,
389969,
389972,
389973,
},
["尖刺碎片"] = {
193508,
193509,
193511,
193999,
},
["Valarjar Ghost Visual"] = {
193515,
},
["召唤托古斯"] = {
193516,
193699,
},
["哈维变形"] = {
193518,
230410,
},
["召唤塔里隆"] = {
193528,
},
["枯死的树木"] = {
193529,
},
["野性守护"] = {
193530,
},
["深邃诡计"] = {
193531,
},
["稳固集中"] = {
193533,
193534,
},
["武器掌握"] = {
193537,
},
["配方：催人泪下的言情小说"] = {
193542,
},
["Doomhammer Approach Aura"] = {
193544,
},
["铜肠铁胃"] = {
193546,
},
["鲜血图腾战争挽具Visual"] = {
193551,
},
["召唤堕夜精灵"] = {
193560,
193561,
},
["召唤梦魇蛇藤"] = {
193562,
},
["沉重的鱼"] = {
193563,
},
["狐尾花碎片"] = {
193567,
193568,
193569,
193570,
},
["被嘲讽！"] = {
193571,
},
["召唤疯狂的狐狸"] = {
193573,
},
["召回战刃"] = {
193575,
211068,
216799,
},
["串肉"] = {
193576,
193577,
227837,
454951,
},
["粉碎之潮"] = {
1287513,
1287522,
1287552,
},
["弗朗西斯·赛培根的指示"] = {
193586,
},
["传送：苏拉玛介绍"] = {
193590,
},
["召唤大法师2"] = {
193602,
},
["Arcane Shield Visual"] = {
193606,
245698,
},
["二连击"] = {
193607,
257464,
257465,
270697,
271310,
277291,
277907,
317904,
317905,
329744,
329745,
389247,
470296,
470316,
},
["凝聚闪电"] = {
193617,
},
["邪能之种"] = {
193612,
193613,
193615,
},
["刺激奥术序列"] = {
193618,
},
["比尔·比亚莎士的指导"] = {
193621,
},
["卡兹格罗斯之锤"] = {
193622,
194984,
194985,
},
["暗影游戏"] = {
193623,
},
["过量闪电"] = {
193625,
},
["昏暗冲锋"] = {
193630,
193634,
},
["水花飞溅"] = {
240066,
},
["巨龙之怒"] = {
193692,
193693,
193791,
193792,
193793,
193794,
250251,
},
["噬骨咀嚼"] = {
193639,
},
["深谋远虑"] = {
193640,
193641,
},
["迎接痛苦"] = {
193644,
},
["狂乱思维"] = {
193647,
},
["Cosmetic - Knocked Out"] = {
193649,
193650,
},
["后跃冲刺原型"] = {
193653,
},
["凄亡之火"] = {
193661,
193708,
201149,
207510,
},
["诅咒之鹰"] = {
193666,
},
["吵闹的"] = {
193667,
202034,
217888,
},
["狂野之剑"] = {
193668,
},
["基础空间漂移"] = {
193671,
193672,
193673,
193674,
193675,
193676,
193677,
},
["被诅咒的大鹏"] = {
193670,
},
["后跃冲刺原型B"] = {
193678,
},
["Spectre"] = {
193681,
195138,
243904,
244132,
},
["守望者的迷雾"] = {
193684,
},
["错乱伤痕"] = {
193686,
400941,
},
["Generic Teleport Flying/Falling Player To Safe Loc Area Aura (Draenor)"] = {
193690,
},
["Generic Teleport Safe Loc (Draenor)"] = {
193691,
},
["Warrior Order Formation Scene"] = {
193709,
},
["Cancel/Complete Scene - Order Formation"] = {
193711,
},
["阴燃的地狱火核心"] = {
193714,
241201,
},
["禅宗之旅"] = {
193724,
193733,
},
["声音"] = {
193726,
237731,
334416,
},
["阿格拉玛之盾"] = {
193765,
193769,
193781,
193783,
193940,
193988,
193991,
194001,
194126,
194214,
202709,
202711,
234125,
235062,
235065,
235072,
235469,
235552,
238406,
238410,
239349,
239350,
241387,
},
["取回毁灭之锤"] = {
193745,
193746,
193747,
},
["配方：破碎之翼雕文"] = {
193748,
},
["传送至胡恩的记忆 "] = {
193751,
194472,
194587,
},
["传送门：邪能之槌号"] = {
203582,
},
["梦境行者"] = {
204874,
},
["纳鲁光明传送"] = {
205041,
},
["回归仪式"] = {
205573,
},
["传送：守护者圣殿"] = {
204287,
},
["腐化之刃"] = {
193760,
},
["集结点"] = {
193761,
202535,
},
["愤怒延伸"] = {
193763,
},
["护法者的凝视"] = {
193764,
},
["火花冲击"] = {
193766,
290668,
},
["Cosmetic - Spell Visuals Test"] = {
193771,
},
["收集根须样本"] = {
193775,
},
["采集样本"] = {
193776,
401397,
},
["摧毁军团建筑"] = {
193782,
},
["安瑟瑞尔生长"] = {
193784,
193809,
},
["入梦叶生长"] = {
193785,
193810,
},
["狐尾花生长"] = {
193787,
193811,
},
["夏斯卡格草生长"] = {
193788,
193812,
},
["星光玫瑰生长"] = {
193789,
193813,
},
["邪能球茎生长"] = {
193790,
193814,
},
["刚离开阿什兰"] = {
193816,
},
["释放怒火"] = {
193817,
},
["诸神黄昏"] = {
193845,
},
["鱼人武器"] = {
193834,
},
["时光迷失"] = {
193838,
},
["正在刺"] = {
193839,
},
["摧心狂乱"] = {
193843,
},
["酒雾"] = {
193851,
},
["Divide"] = {
193852,
},
["骨语墨汁"] = {
193854,
},
["脚踢大碗"] = {
193856,
209991,
},
["艾欧娜尔的优雅"] = {
193859,
193871,
193873,
},
["艾露恩的神圣祝福"] = {
193860,
},
["恩赐消逝"] = {
193867,
},
["纹铭刺青"] = {
193872,
},
["驱除魔法"] = {
193874,
196297,
196352,
196360,
},
["萨满之道"] = {
193876,
},
["思维敏捷"] = {
193877,
195305,
213540,
213546,
213549,
213552,
213555,
},
["启蒙"] = {
193878,
213539,
213541,
213547,
213550,
213553,
213556,
225596,
},
["训练有素"] = {
193879,
195637,
195640,
213542,
213545,
213548,
213551,
213554,
228775,
342051,
},
["诺甘农圆盘"] = {
252516,
},
["DH_Template_Spell_Passive"] = {
193891,
},
["A Final Offer: Kil'jaeden Base FX"] = {
193920,
},
["部落战旗"] = {
193926,
270445,
1246072,
},
["烈火轰击"] = {
194036,
275770,
275771,
},
["胡恩闪回：发现艾特洛"] = {
193946,
},
["鱼人维京"] = {
193947,
193948,
193949,
193950,
},
["倒钩喷吐"] = {
193951,
275113,
},
["倒钩之网"] = {
193953,
193956,
215023,
260044,
454311,
},
["熊"] = {
193954,
1266182,
},
["Dust Bunny Visual"] = {
193955,
},
["投掷维库玩具船撞击"] = {
193957,
},
["被遗忘的历史"] = {
193959,
},
["维库武器"] = {
193965,
193971,
193974,
},
["锐刺"] = {
193967,
193968,
193969,
193973,
207174,
},
["雇佣兵伪装"] = {
193970,
},
["泰坦的疲惫"] = {
193972,
},
["Skovald Intro Conversation"] = {
193975,
201938,
},
["召唤达尼尔"] = {
193978,
224344,
},
["火焰效果"] = {
193981,
392736,
},
["Cosmetic - Channel - Shackled Spirit Beam"] = {
193990,
},
["退却的力量"] = {
193996,
},
["拉拽"] = {
193997,
193998,
430193,
430197,
1287372,
1287373,
1287377,
1287378,
1287389,
1287390,
1287549,
1287550,
1289550,
1289552,
1289562,
1289563,
1309239,
1309240,
},
["蠕行暗影"] = {
194002,
232664,
},
["Test for the Aegis"] = {
194008,
},
["Test for Aegis"] = {
194009,
},
["追踪者手册"] = {
194013,
},
["Ghost State V2 (Blue w/ Alpha)"] = {
194014,
310785,
},
["护盾属于我了"] = {
194015,
},
["意志坚定"] = {
194018,
194022,
377065,
377066,
},
["暗中生长"] = {
194024,
},
["邪恶思维"] = {
194026,
},
["释放凯恩：大师"] = {
194029,
},
["Attachment Test"] = {
194045,
},
["迅捷幽灵双头飞龙"] = {
194046,
},
["塔莉萨飞弹"] = {
194047,
},
["奥术闷烧"] = {
194049,
237253,
},
["死亡狂乱"] = {
194053,
},
["追踪者的视野"] = {
194054,
},
["塔莉萨飞弹弹幕"] = {
194055,
195220,
195235,
},
["收拾行李"] = {
194057,
},
["Ping Nearby Stag"] = {
194061,
},
["召唤牡鹿"] = {
194062,
},
["魔藤"] = {
194073,
211833,
216689,
218157,
232128,
232129,
232130,
247267,
},
["引力"] = {
194081,
1227548,
1228525,
1261173,
1261174,
1273103,
1273105,
},
["Cosmetic - Kvaldir Fog Shield"] = {
194087,
},
["召唤奔波尔霸"] = {
194088,
194089,
299286,
299382,
},
["释放暗影"] = {
194093,
377814,
},
["胡恩击杀叠加"] = {
194094,
},
["天角战争挽具Visual"] = {
194109,
},
["风暴的礼物"] = {
194110,
},
["获得护盾！"] = {
194112,
},
["Huln Flashback: Huln Eche'ro Credit"] = {
194115,
},
["炎女巫阶段"] = {
194117,
},
["狂乱突刺"] = {
194118,
},
["自身减速"] = {
1216942,
1265925,
1284440,
1285179,
1285193,
1285452,
},
["风暴召唤者米尔拉"] = {
194134,
194212,
218153,
},
["Mylra Mount and Earth Shield Check Aura"] = {
194135,
},
["迷惑践踏"] = {
194136,
194138,
194139,
},
["投掷抓钩绳索"] = {
194137,
},
["邪能石破坏事件"] = {
194141,
},
["军团全息影像"] = {
194150,
},
["远古守护者出现"] = {
194159,
},
["石皮皮革"] = {
194161,
194162,
194163,
},
["风暴之鳞"] = {
194164,
194165,
194166,
283687,
},
["剥皮日志"] = {
194174,
},
["召唤全息影像"] = {
194177,
231698,
},
["召唤远古保卫者"] = {
194178,
},
["狂乱之球"] = {
194179,
194182,
194200,
194225,
194230,
},
["米尔拉的熔岩图腾"] = {
194183,
},
["恐惧之咬"] = {
194184,
1213884,
},
["给你准备的惊喜"] = {
194195,
},
["获取战剑"] = {
194198,
194199,
194201,
},
["塞纳留斯召唤"] = {
194202,
},
["占位符"] = {
194204,
222961,
222963,
},
["冰冠之寒"] = {
194206,
},
["伊瑟拉的陨落"] = {
194213,
232602,
298921,
},
["空间之镰"] = {
194666,
198580,
205330,
227038,
},
["自由射击"] = {
194224,
},
["迷时之镜"] = {
194233,
},
["引燃过速"] = {
194234,
},
["多维镜像"] = {
194236,
194334,
194335,
194342,
194343,
194351,
194368,
194371,
194372,
194373,
194374,
194388,
194389,
194395,
194396,
194399,
194400,
194404,
194405,
194409,
194410,
194411,
194412,
194416,
194420,
194491,
194492,
194518,
194520,
195307,
195308,
195818,
195819,
},
["纵火狂乱"] = {
194239,
},
["召唤阿维亚什"] = {
194255,
194256,
194359,
198214,
198216,
283259,
283264,
},
["召唤拉善·天角"] = {
194258,
},
["被禁锢的仆从"] = {
194260,
},
["The Witchqueen - Clean Up"] = {
194263,
},
["抓捕科多兽"] = {
194264,
194271,
},
["爆盐雷管"] = {
194267,
194299,
194302,
194303,
194336,
194337,
},
["满地打滚"] = {
194273,
194274,
},
["翼龙飞斧"] = {
194275,
},
["铁蒺藜"] = {
194278,
352936,
353071,
357306,
453458,
453459,
453460,
453461,
453462,
453464,
453465,
453466,
453467,
453468,
453469,
459998,
460004,
460005,
460006,
1294900,
1294910,
1294916,
1294917,
1294925,
1309846,
1309850,
1309856,
},
["召唤女祭司德娅娜"] = {
194285,
},
["聚焦"] = {
194289,
194323,
194382,
194467,
200064,
204020,
282685,
282686,
283979,
359238,
372751,
374283,
1223327,
1223334,
1223344,
1223647,
1232055,
1232056,
1245392,
1245393,
1245418,
1245499,
1283147,
1287662,
},
["被惩罚标记"] = {
194296,
},
["巨斧冲击"] = {
194300,
},
["灼热之眼"] = {
194312,
},
["永燃消耗"] = {
194314,
},
["熔岩之肤"] = {
194315,
},
["火疗闪烁"] = {
194318,
280015,
280173,
280177,
},
["惊恐之息"] = {
231351,
},
["Test Periodc"] = {
194322,
},
["破碎"] = {
194344,
194345,
194381,
194847,
225482,
302447,
302448,
302449,
302451,
302461,
302463,
303177,
},
["炽烈之咒"] = {
194331,
},
["正在拆解"] = {
194349,
237243,
248566,
248593,
248594,
248595,
251834,
},
["焰怒光环"] = {
194354,
},
["黑暗运气"] = {
194356,
},
["火焰花环"] = {
194360,
},
["关注"] = {
342614,
},
["场景清理"] = {
194362,
228584,
},
["Hidden No More: Eye Beam 02"] = {
194366,
},
["梦之迷雾"] = {
194377,
},
["迷时回响"] = {
194380,
194391,
194671,
},
["魔网亲和"] = {
194383,
},
["眼镜蛇之道"] = {
194397,
},
["喷毒眼镜蛇"] = {
194407,
197140,
237838,
257891,
},
["Deathwing Fiery Ghost Visual"] = {
194413,
},
["苏拉玛场景"] = {
194415,
298925,
},
["赛兰娜的灌注"] = {
194419,
},
["Skull Artifact Visual"] = {
194428,
},
["涂上污泥！"] = {
194440,
257707,
},
["鳞之幻象"] = {
194448,
},
["邪能飞溅"] = {
194452,
418034,
1253811,
},
["散落的炸弹"] = {
194457,
},
["烈焰宝珠"] = {
194461,
226754,
226755,
232632,
232635,
232770,
232771,
232772,
250746,
250754,
250760,
410542,
429875,
},
["圣剑的意志"] = {
194462,
},
["自愈"] = {
194465,
194507,
},
["界门转移"] = {
194471,
194474,
194477,
194479,
},
["地狱顺劈"] = {
194473,
239166,
},
["神圣符文"] = {
194476,
1327807,
1327832,
1327833,
1327834,
1328016,
},
["投掷绷带"] = {
194478,
},
["召唤贝拉米强盗"] = {
194483,
},
["强迫玩家召唤米尔拉"] = {
194485,
},
["盘旋之风"] = {
194486,
194493,
},
["长矛飞跃"] = {
194489,
194490,
277495,
277496,
},
["被俘的女武神"] = {
194499,
},
["隐蔽打击"] = {
226245,
226493,
},
["维库人的意志"] = {
194524,
},
["铁矮人的意志"] = {
194525,
},
["牦牛人的意志"] = {
194526,
},
["Testing Lock"] = {
194530,
},
["被俘的刻符者"] = {
194532,
},
["圣言术：佑"] = {
194536,
194537,
},
["召唤咸涛元素"] = {
194540,
},
["向左挪一点"] = {
194549,
},
["向右挪一点"] = {
194550,
},
["Set Self to Pit Lord Death Phase"] = {
194551,
},
["烈焰之卵"] = {
194555,
},
["召唤凤凰卵"] = {
194556,
194567,
},
["召唤好战的头槌"] = {
194563,
},
["情人椅"] = {
194565,
194582,
},
["Conversation: Khadgar & Saurfang"] = {
194566,
},
["生命烈焰"] = {
194573,
},
["Item - Hourglass of Eternity Mirror Image"] = {
194577,
},
["以单手武器取代徒手攻击"] = {
194580,
},
["Item - Hourglass of Eternity Force Player Cast"] = {
194581,
},
["骨锤"] = {
194583,
},
["荷枪实弹"] = {
194594,
194595,
371952,
461805,
474190,
},
["墨菲尔的疯狂"] = {
194596,
},
["原始折磨"] = {
194598,
},
["业余时间：面对猎人"] = {
194600,
},
["海洋污染"] = {
194602,
227937,
228102,
230268,
232375,
},
["无魂者尖叫"] = {
194603,
194841,
},
["苦痛之矛"] = {
235923,
235932,
},
["狂野射击"] = {
194614,
},
["鹰身人的尖叫"] = {
194616,
},
["召唤恶毒之眼"] = {
194620,
194621,
},
["Bug Testing - Tier Transition"] = {
194622,
},
["Beam TEST"] = {
194628,
},
["根除"] = {
224943,
244969,
246408,
249114,
1245707,
1245711,
1245722,
1245723,
1245724,
1245743,
},
["法力虹吸缩小"] = {
194634,
},
["Item - Hourglass of Eternity - Spawn Whisper"] = {
194635,
},
["Play drum 3, summon NPCs, kill credit"] = {
194647,
},
["Item - Hourglass of Eternity - Despawn Whisper"] = {
194652,
},
["法力虹吸缩小叠加"] = {
194654,
},
["幽灵怒火"] = {
194663,
228611,
},
["灵魂之旅"] = {
194669,
208158,
214530,
368054,
368071,
368793,
368812,
},
["恶臭胆汁"] = {
194686,
194687,
194688,
208044,
},
["战甲裹腕"] = {
194695,
},
["战甲腰带"] = {
194696,
},
["战甲护肩"] = {
194697,
},
["战甲长裤"] = {
194698,
},
["战甲面具"] = {
194699,
},
["战甲手套"] = {
194700,
},
["战甲薄靴"] = {
194701,
},
["战甲卫衣"] = {
194702,
},
["战缚臂甲"] = {
194735,
},
["战缚腰带"] = {
194736,
},
["战缚肩甲"] = {
194737,
},
["战缚绑腿"] = {
194738,
},
["战缚护手"] = {
194740,
},
["战缚胸甲"] = {
194742,
},
["皮质宠物缰绳"] = {
445569,
},
["Play drum 2, summon NPC, kill credit"] = {
194804,
},
["Play drum 1, summon NPCs, kill credit"] = {
194805,
},
["鬼母"] = {
194806,
},
["配方清单：破碎群岛长靴"] = {
194813,
},
["德兰妮·语风"] = {
194814,
194816,
205733,
205737,
205738,
},
["剥皮技巧：石皮皮革（等级 1）"] = {
194817,
},
["剥皮技巧：石皮皮革（等级 2）"] = {
194818,
},
["剥皮技巧：石皮皮革（等级 3）"] = {
194819,
},
["剥皮技巧：风暴之鳞（等级 1）"] = {
194820,
},
["剥皮技巧：风暴之鳞（等级 2）"] = {
194821,
},
["剥皮技巧：风暴之鳞（等级 3）"] = {
194822,
},
["剥皮技巧：魔皮（等级 1）"] = {
194823,
},
["剥皮技巧：魔皮（等级 2）"] = {
194824,
},
["剥皮技巧：魔皮（等级 3）"] = {
194825,
},
["剥皮技巧：坚固利齿"] = {
194826,
},
["剥皮技巧：坚固利爪"] = {
194827,
},
["剥皮技巧：军团屠场"] = {
194828,
},
["剥皮技巧：军团解剖"] = {
194829,
},
["配方：战甲卫衣"] = {
194830,
},
["Test Legion Creep"] = {
194838,
},
["开始场景"] = {
194854,
195504,
199359,
199362,
200171,
200172,
200213,
200224,
200574,
201617,
201618,
202500,
202501,
203241,
203243,
215653,
218015,
232169,
233202,
292027,
389597,
389621,
397735,
401289,
405490,
412898,
1293798,
},
["龙焰手雷"] = {
194855,
},
["Ping Nearby Bear"] = {
194857,
},
["配方清单：战甲护甲"] = {
194862,
},
["跃起！"] = {
194864,
194874,
194908,
194934,
194944,
194950,
207917,
207923,
207925,
207926,
},
["法力虹吸控制器"] = {
194869,
},
["Test Legion Spike"] = {
194877,
},
["召唤卓格巴尔来敲鼓"] = {
194889,
},
["配方：战缚护甲"] = {
194891,
},
["配方：战缚胸甲"] = {
194892,
},
["孕育假人"] = {
194894,
},
["致残嚎叫"] = {
194896,
},
["Drum 3, summon NPC 2"] = {
194897,
},
["配方：破碎群岛头盔"] = {
194898,
},
["升级：初级"] = {
194901,
},
["掌控邪能兽"] = {
194903,
},
["敲打3号鼓召唤卓格巴尔"] = {
194905,
},
["3号鼓光环"] = {
194906,
},
["噬骨之风"] = {
314132,
314134,
},
["脓疮传染"] = {
220211,
},
["嘲讽守卫"] = {
194923,
194967,
194968,
},
["彼岸之门"] = {
194926,
},
["邪魔之秘：选择浩劫专精"] = {
194939,
},
["邪魔之秘：选择复仇专精"] = {
194940,
},
["无羁统御"] = {
194947,
245058,
245061,
},
["配方：战甲护肩"] = {
194948,
},
["配方清单：至高岭制皮"] = {
194952,
},
["偏转射线"] = {
194953,
},
["升级：中级"] = {
194957,
},
["配方清单：阿苏纳制皮"] = {
194959,
},
["灵魂回响"] = {
194969,
194981,
297025,
297026,
297031,
},
["升级：高级"] = {
194962,
},
["配方：战缚肩甲"] = {
194965,
},
["Play drum 2, summon NPC 2, cast"] = {
194974,
},
["Play drum 2, summon NPC 3"] = {
194975,
},
["配方：战甲卫衣（等级 2）"] = {
194976,
},
["Play drum 1, summon NPC 2"] = {
194989,
},
["邪能陷阱"] = {
194990,
194991,
214735,
214806,
254943,
},
["一饮而尽"] = {
194995,
},
["Cry Havoc and Let Slip the Illidari!: Allari Taught"] = {
194996,
},
["配方清单：高级至高岭制皮"] = {
194997,
},
["任务完成：驱邪"] = {
195002,
},
["配方清单：高级阿苏纳制皮"] = {
195003,
},
["传送至第二个地点"] = {
195009,
},
["传送至第三个地点"] = {
195012,
},
["Cry Havoc and Let Slip the Illidari!: Cyana Taught"] = {
195019,
},
["Cry Havoc and Let Slip the Illidari!: Kayn Taught"] = {
195020,
},
["Cry Havoc and Let Slip the Illidari!: Kor'vas Taught"] = {
195021,
},
["Cry Havoc and Let Slip the Illidari!: Mannethrel Taught"] = {
195022,
},
["时间印记"] = {
195023,
},
["梅拉的飞升"] = {
195026,
},
["翻腾的烟云"] = {
195027,
},
["伐木机驾驶员"] = {
195029,
},
["挑衅打击"] = {
195031,
195033,
195035,
195036,
195038,
224473,
260040,
},
["辐射强度"] = {
195034,
},
["召唤泽宁"] = {
195044,
195045,
},
["恐惧斜掠"] = {
195047,
},
["纳瓦罗格离场传送"] = {
195048,
},
["光束凝视"] = {
195058,
195061,
210156,
210157,
235826,
235828,
253993,
253994,
},
["污泥草触发"] = {
195053,
206943,
},
["Ping Slimeweed"] = {
195055,
},
["战刃的召唤"] = {
195057,
195151,
195154,
208338,
},
["Cosmetic - Channel - Helya Empowers Warswords"] = {
195062,
},
["召唤裘碧卡"] = {
195065,
195066,
},
["召唤辛菲儿"] = {
195067,
195068,
},
["夺取大地之环的领导权"] = {
195070,
},
["释放凯恩和奥图里斯"] = {
195075,
},
["大地之环"] = {
195078,
},
["侏儒变形"] = {
195086,
},
["杨护士的问候"] = {
195089,
195090,
},
["珊瑚猛击"] = {
195094,
},
["配方清单：专家级至高岭制皮"] = {
195098,
},
["Scout It Out: Back to Camp"] = {
195100,
},
["配方清单：专家级阿苏纳制皮"] = {
195101,
},
["放置防御者的箱子"] = {
195102,
},
["尖刺甲壳"] = {
195103,
219171,
298909,
298938,
},
["萨维斯之影"] = {
195106,
208728,
209014,
},
["锤之幻象"] = {
195111,
},
["希望幻象"] = {
195117,
},
["Force General Trigger to Kayn"] = {
195124,
},
["奥达奇印记"] = {
195131,
},
["召唤大地之魂"] = {
195132,
195134,
},
["The Invasion of Niskara: Quest Abandon"] = {
195133,
},
["艾比西安对话"] = {
195135,
},
["召唤红云"] = {
195136,
},
["召唤黯石"] = {
195144,
195145,
},
["召唤天角"] = {
195146,
195148,
},
["召唤河鬃"] = {
195149,
195150,
},
["Stop the Bombardment: Illidari Foothold Demon Ward Area Trigger"] = {
195152,
},
["阻止轰炸：恶魔防御飞弹01"] = {
195153,
},
["抓钩射击"] = {
195155,
256597,
261233,
},
["Cosmetic - Skin Hippogryph"] = {
195156,
},
["漩涡之池"] = {
195167,
},
["巨力猛击"] = {
195172,
257336,
277648,
296748,
},
["海盗帽"] = {
195175,
195184,
195208,
195209,
240354,
252046,
257086,
258160,
272859,
283236,
344769,
},
["萨吉塔三叉戟"] = {
195186,
},
["精髓分裂"] = {
195182,
290541,
316746,
},
["反制机关"] = {
195189,
},
["水柱"] = {
196027,
254172,
},
["启动反制机关"] = {
195213,
196169,
200364,
204588,
},
["起始任务选择 1"] = {
195221,
},
["起始任务选择 2"] = {
195223,
},
["起始任务选择 3"] = {
195224,
},
["Stop the Bombardment: Legion Devastator Missile Visual"] = {
195226,
},
["冷冻间"] = {
195227,
198229,
},
["召唤大法师3"] = {
195228,
},
["永久假死（点燃，昏迷，无法被追踪，无法互动，免疫）"] = {
195230,
},
["海拉出现"] = {
195231,
},
["吸收灵魂"] = {
195233,
338676,
},
["模块比例-90%"] = {
195239,
},
["锐利鱼鳃"] = {
195240,
},
["配方：火圈"] = {
195241,
},
["已收集的灵魂"] = {
195242,
},
["脚步轻盈"] = {
195244,
199401,
199407,
},
["Interact demon vellum, summon NPCs, kill credit"] = {
195246,
},
["双击"] = {
195250,
219051,
},
["漩涡之镰"] = {
195254,
196517,
},
["老妈的剥皮小刀"] = {
195260,
},
["狂风骤起"] = {
195263,
},
["遮天蔽日"] = {
195265,
},
["轮回之道"] = {
195266,
},
["千鹤之力"] = {
195269,
},
["进入漩涡"] = {
195271,
196756,
},
["强化护甲"] = {
195282,
212277,
232046,
232244,
267279,
472273,
},
["炽热连击"] = {
195283,
},
["召唤考瓦斯·血棘"] = {
195286,
},
["召唤凯恩·日怒"] = {
195287,
222951,
},
["疾风拳"] = {
195291,
},
["死神的抚摩"] = {
391877,
391885,
},
["善恶有报"] = {
195295,
195312,
195318,
280195,
285594,
},
["进入大型漩涡"] = {
195296,
},
["灵魂专注"] = {
195298,
280197,
},
["转化力量"] = {
195300,
195321,
395342,
},
["奥术投射体"] = {
195301,
225212,
303674,
1303983,
},
["感染之咬"] = {
195303,
202171,
263853,
337945,
373581,
},
["伊拉穆斯跳跃"] = {
195310,
},
["Interact Dormant Quill, kill credit"] = {
195313,
},
["配方：皮革挽具"] = {
195314,
},
["寒冰拥抱"] = {
195315,
},
["冰河时代"] = {
195317,
},
["Interact Dormant Broom, kill credit"] = {
195319,
},
["随冰而去"] = {
195322,
212378,
212416,
},
["净化枯法者"] = {
195325,
197242,
},
["配方清单：魔皮加工"] = {
195326,
},
["扶弱济困"] = {
195329,
195330,
},
["恶魔熔铸"] = {
195333,
},
["Interact Dormant Lantern, kill credit"] = {
195337,
},
["Finish druid quest, kill credit"] = {
195339,
},
["神器的召唤"] = {
195343,
},
["冰冻血脉"] = {
195345,
},
["冷静心智"] = {
195351,
},
["风暴狂怒"] = {
195352,
392352,
1310784,
},
["接受任务"] = {
195353,
198604,
204814,
232915,
232921,
232923,
232924,
232925,
232932,
232933,
232934,
232935,
232936,
232937,
232938,
232939,
232940,
232941,
232942,
232943,
232944,
232945,
232946,
232947,
232948,
232949,
232950,
232952,
232954,
232955,
232956,
232957,
232959,
232960,
232961,
232962,
232963,
232964,
232965,
232966,
233057,
262337,
387535,
},
["阿洛迪之盾"] = {
195354,
},
["成立法师组织"] = {
195356,
},
["GoGoGo Cancel"] = {
195358,
},
["先知的誓言"] = {
195359,
381785,
381786,
},
["开飞机"] = {
195361,
},
["狂热之怒"] = {
195363,
197156,
391078,
451327,
},
["取消开飞机"] = {
195364,
},
["Leave satyr at Felblaze, kill credit"] = {
195371,
},
["Leave satyr at temple, kill credit"] = {
195373,
},
["Demon Flyover Scene"] = {
195374,
},
["周期性气泡"] = {
195375,
},
["与水灵交谈"] = {
195376,
},
["奔波尔霸与鱼人交好"] = {
195382,
},
["弱化攻击"] = {
195389,
},
["刷新恶魔"] = {
195390,
},
["冰枪御体"] = {
195391,
214626,
},
["创建TH对话"] = {
195398,
195404,
195406,
195408,
195411,
195413,
195415,
195426,
195436,
195443,
197276,
197389,
197404,
197405,
198671,
198701,
198705,
198707,
198710,
198711,
199122,
199123,
199124,
199125,
199583,
199608,
200668,
200670,
200673,
200690,
200792,
200801,
200893,
200894,
200895,
200971,
201029,
201034,
201103,
201104,
201105,
201106,
201107,
201254,
201282,
201338,
201339,
201341,
201851,
201878,
201912,
201914,
201916,
201955,
202050,
202185,
202738,
203799,
204096,
204097,
204098,
204103,
204104,
204105,
204106,
204107,
204108,
204111,
204112,
204113,
204115,
204116,
204117,
204187,
204188,
204189,
204296,
204297,
204298,
206571,
206713,
206772,
206773,
206990,
207008,
207153,
207464,
207468,
207470,
207474,
207475,
207476,
207478,
207521,
207522,
207530,
207539,
207585,
207660,
207661,
208356,
208358,
208360,
208374,
208389,
208390,
208393,
208395,
208404,
208455,
208456,
208476,
208477,
209147,
209295,
209299,
209319,
209320,
209345,
209362,
209372,
209382,
209383,
209384,
209392,
209445,
209451,
209535,
210459,
210473,
210497,
210640,
210668,
210717,
211216,
211420,
211456,
211463,
211560,
211564,
211688,
211690,
211694,
211728,
211730,
211731,
211738,
211753,
211820,
211823,
211824,
211826,
211827,
211960,
212050,
214080,
214874,
218937,
218939,
228475,
228680,
228681,
309810,
},
["狂风爆发"] = {
195399,
195403,
},
["暗影烈火"] = {
368930,
368931,
},
["暗影撤退"] = {
196625,
},
["比赛演出"] = {
195407,
},
["引导魔法"] = {
195417,
195421,
196658,
196660,
196676,
196706,
196711,
196715,
200274,
200447,
},
["连锁反应"] = {
195418,
195419,
278309,
278310,
},
["中断进程"] = {
195431,
195437,
},
["极寒之心"] = {
195448,
338325,
},
["夜刃"] = {
357320,
357322,
357529,
357671,
},
["化身鱼叉"] = {
195476,
},
["离开鱼人载具"] = {
195477,
231127,
},
["离开鱼人载具条件"] = {
195478,
231161,
},
["精力旺盛"] = {
195483,
195488,
195497,
375542,
},
["没那么简单的箱子"] = {
195484,
},
["锈水特需品"] = {
195502,
},
["封锁穹顶"] = {
195501,
},
["超短引线"] = {
473115,
473117,
},
["锋锐之斧"] = {
195506,
195508,
},
["腐化伤口"] = {
195507,
205631,
},
["入侵开始：投掷战刃"] = {
195514,
},
["骑乘萨吉塔海马"] = {
195527,
},
["狂暴风元素"] = {
195531,
195538,
},
["冰雪骄阳"] = {
195532,
195533,
195536,
},
["召唤吸血魔蝠"] = {
195537,
},
["狂野劈砍"] = {
195540,
},
["移除被动生命回复（70%）"] = {
195548,
},
["Despawn Council"] = {
195550,
196044,
},
["Respawn Council"] = {
195551,
196045,
},
["努波顿正在行动"] = {
195552,
},
["Ping Council"] = {
195553,
196042,
199318,
},
["软弱的恐惧"] = {
195556,
},
["阶段准备"] = {
195557,
196043,
199195,
199876,
200488,
219076,
228629,
255080,
259785,
263954,
},
["至高正义之锤"] = {
195558,
195583,
},
["心灵恢复"] = {
195559,
195606,
},
["火云"] = {
195560,
195566,
},
["盲目啄击"] = {
195561,
233400,
258822,
291399,
394746,
},
["花生酱三明治"] = {
195562,
},
["盘旋迷雾"] = {
195576,
195577,
},
["鬼灵长枪"] = {
195579,
},
["诅咒长枪"] = {
195580,
},
["冥狱之咬"] = {
195581,
},
["鬼魂猛扑"] = {
195582,
},
["阴燃的火药桶"] = {
195586,
195598,
195603,
},
["迅捷如风"] = {
195599,
195605,
424468,
},
["玄冰之柱"] = {
195600,
},
["勤奋雇佣兵勋章"] = {
195607,
},
["制造一箱锁甲"] = {
195614,
},
["黑冰"] = {
195615,
},
["雇佣兵坐骑"] = {
195616,
195714,
195715,
195716,
195717,
195718,
195719,
195721,
195722,
195723,
195725,
195729,
195730,
261409,
261410,
261411,
261412,
281140,
281141,
},
["Path of Huln - Start Ping"] = {
195623,
},
["Spirit Journey Cancel"] = {
195624,
},
["可乘之机"] = {
195627,
279876,
473192,
1254567,
},
["醉拳大师"] = {
195630,
},
["恶作剧宝藏"] = {
195633,
},
["财宝陷阱的烟火"] = {
195634,
},
["来来回回"] = {
195639,
},
["灰尘出现"] = {
195642,
},
["The Gauntlet Event: The Gauntlet Event TH Warning Conversation"] = {
195644,
},
["Cancel Nobundo Aura"] = {
195648,
},
["无尽的宝藏"] = {
195649,
},
["横向烈风"] = {
195650,
196061,
196062,
},
["重合记忆"] = {
195655,
},
["宝藏结束"] = {
195663,
},
["传送门触发"] = {
195670,
},
["高音鼓点"] = {
195672,
206155,
206159,
},
["尖锐之角"] = {
195673,
},
["闪回"] = {
196262,
360819,
365972,
369285,
369483,
1270829,
},
["中音鼓点"] = {
195681,
206156,
},
["低音鼓点"] = {
195685,
},
["鼓点降低"] = {
195686,
},
["鼓点变低光环"] = {
195687,
},
["低鼓点光环"] = {
195689,
},
["中音鼓点光环"] = {
195690,
},
["高鼓点光环"] = {
195691,
},
["鼓点跳跃光环"] = {
195695,
195698,
},
["邪能腾跃"] = {
195697,
195705,
},
["起来吧！"] = {
195699,
},
["召唤狂怒鬼魂"] = {
195700,
},
["寻找幼崽"] = {
195702,
},
["幼崽已找到"] = {
195704,
},
["荣誉勋章"] = {
195710,
393075,
432163,
},
["召唤洛法·河皮"] = {
195711,
},
["野蛮爪击"] = {
195720,
253984,
369157,
369160,
},
["野蛮槌击"] = {
195724,
270121,
275086,
1303481,
1303488,
1303490,
},
["萨格拉斯的选民"] = {
195734,
195735,
197436,
},
["阴影之雾"] = {
195741,
},
["粉色光束"] = {
195743,
},
["Rivermane War Harness Visual"] = {
195746,
},
["召唤海勒瓦·轻风"] = {
195749,
},
["召唤贾鲁·石尾"] = {
195754,
},
["永恒桎梏"] = {
195755,
},
["泰坦圆盘"] = {
195762,
195763,
},
["净化冲击"] = {
295337,
295352,
295354,
295357,
295358,
295364,
295366,
299345,
299347,
},
["拉希奥对话"] = {
195766,
},
["Titan Orb Cosmetics"] = {
195768,
},
["漩涡能量降低"] = {
195769,
},
["月羽形态"] = {
195775,
},
["绝望之泪"] = {
195786,
},
["Ping Jubeka"] = {
195785,
199213,
},
["燃烧猛击"] = {
415408,
},
["1号鼓外观光环"] = {
195792,
},
["2号鼓外观光环"] = {
195796,
},
["3号鼓外观光环"] = {
195797,
},
["低语之风正在和玩家交谈"] = {
195798,
},
["枭兽羽毛"] = {
195802,
},
["召唤托古尔"] = {
195803,
},
["枭兽羽蜕"] = {
195805,
},
["嵌宝开锁器"] = {
195881,
},
["感觉像枭兽"] = {
195810,
},
["万用水晶"] = {
195814,
},
["灾厄降临"] = {
237883,
237933,
237935,
237936,
},
["鸟类的疫病"] = {
195816,
},
["Ping Zinnin"] = {
195817,
196041,
199209,
},
["Seat of Command: Jace's Demon Ward Area Trigger"] = {
195821,
},
["电铸哨兵"] = {
195822,
},
["Illidari Area Trigger"] = {
195834,
},
["红色光束"] = {
195842,
250523,
},
["Hub Intro Ping"] = {
195844,
},
["传送门缰绳"] = {
195847,
},
["万能苍穹石"] = {
195850,
},
["万能漩涡蓝玉"] = {
195854,
},
["珠宝争霸"] = {
195882,
},
["八音石"] = {
195883,
},
["神秘迷雾"] = {
195886,
196026,
285341,
},
["Thalyssra Transition Guardian Aura"] = {
195888,
},
["任务地图"] = {
195894,
},
["鲜血召唤"] = {
195959,
203381,
203405,
203452,
262212,
262214,
262215,
273889,
273893,
274098,
274099,
274119,
274122,
},
["埃洛瑟尔树叶之路"] = {
195948,
},
["冰霜屏障"] = {
195962,
},
["迷雾狐被动"] = {
195974,
},
["铁匠锤"] = {
195978,
389594,
},
["薄冰"] = {
195983,
201155,
},
["鬼灵冲撞"] = {
195986,
195996,
197852,
197853,
},
["真正的潜行者"] = {
196001,
},
["恶魔猎手：起始法术"] = {
196002,
228520,
298915,
},
["The Invasion of Niskara: See phaseableMO Fel Hammer"] = {
196003,
},
["Fire Boulder 00"] = {
196012,
196014,
196016,
196018,
},
["Fire Boulder 01"] = {
196013,
196015,
196017,
196019,
},
["获取烈焰之击"] = {
196020,
196021,
196022,
},
["_JKL Hover Test"] = {
196032,
},
["_JKL Speed Cap low"] = {
196036,
},
["_JKL Speed Cap high"] = {
196037,
},
["_JKL High Speed"] = {
196038,
},
["Ping Shinfel"] = {
196040,
},
["羽歌的药剂"] = {
196046,
},
["互动：弗里克"] = {
196048,
203190,
},
["互动：斯托卡弗"] = {
196049,
203198,
},
["制造蓝龙鳞"] = {
196054,
},
["二段跳"] = {
196055,
371587,
396850,
396853,
404605,
404606,
},
["Huln Flashback: Longer Blackout"] = {
196056,
},
["配方：战缚胸甲（等级 2）"] = {
196065,
},
["收集悬崖棘"] = {
196069,
},
["魔犬"] = {
196075,
196077,
},
["潜至深岩之洲"] = {
196083,
207282,
},
["传送门爆炸"] = {
231916,
235046,
},
["凯尔丹纳斯的笔记 01-02"] = {
196091,
},
["凯尔丹纳斯的笔记 03"] = {
196092,
},
["传送至黯石岩洞"] = {
196094,
196095,
},
["携带卓格巴尔坩埚"] = {
196096,
},
["翻腾痛楚"] = {
196102,
},
["呃哦哦！"] = {
196107,
196108,
},
["锯齿利爪"] = {
196111,
200409,
273624,
286673,
286674,
334971,
336810,
1269908,
},
["调查日记"] = {
196117,
},
["撕裂横扫"] = {
196122,
275090,
},
["燃烧之爪"] = {
401325,
401327,
417928,
1253519,
},
["奇袭悬槌堡"] = {
196130,
},
["Thunder Drum Circle Credit"] = {
196132,
},
["潮汐乱舞"] = {
196133,
196135,
},
["奇袭铸造厂"] = {
196134,
},
["不稳定的塑符术"] = {
196136,
},
["黑石克星"] = {
196138,
},
["盲目之沙"] = {
196154,
261732,
263914,
269970,
271457,
271777,
273704,
275192,
300474,
389364,
},
["投掷近程炸弹"] = {
196156,
},
["灰烬使者的选择"] = {
196163,
196168,
196193,
196212,
196323,
196324,
},
["引导怯懦"] = {
196167,
},
["凯尔丹纳斯的笔记04"] = {
196172,
},
["凯尔丹纳斯的笔记 07"] = {
196173,
},
["凯尔丹纳斯的笔记 08"] = {
196174,
},
["召唤守护者 - 塔尔达尼斯"] = {
196176,
},
["维持召唤守护者 - 塔尔达尼斯"] = {
196177,
},
["Testing the Metal - Kill Credit"] = {
196182,
},
["甲壳碎片"] = {
196183,
432026,
},
["Kel'danath Note Cover Spell"] = {
196185,
},
["从桥上跳下"] = {
196191,
},
["伪装放逐"] = {
196192,
},
["重击利爪"] = {
196201,
196203,
},
["撕裂时空"] = {
196204,
},
["召唤议会"] = {
196205,
208479,
},
["灾祸大师"] = {
196211,
},
["混乱动荡"] = {
196217,
},
["Conversation: Rivermane Refugees 001"] = {
196219,
},
["冲刺之刃"] = {
196220,
196221,
},
["腐蚀播种"] = {
196226,
},
["残留之焰"] = {
196227,
},
["灵魂窃贼"] = {
196236,
},
["指挥之座"] = {
196235,
196288,
196404,
},
["强化自然之愈"] = {
196240,
392378,
},
["Conversation: Bloodtotem Civilians 001"] = {
196241,
},
["强化清洁术"] = {
196248,
393024,
},
["强化净化灵魂"] = {
196250,
383016,
},
["召唤痛苦女妖"] = {
196251,
202726,
},
["召唤残酷卫士"] = {
196252,
202728,
},
["荡涤灵魂"] = {
279198,
},
["天降火雨"] = {
196258,
},
["双重生血"] = {
196260,
},
["Send Event - Objective Complete"] = {
196264,
199498,
200135,
200263,
218870,
},
["加尼尔的认可"] = {
196265,
196266,
},
["苹果投掷"] = {
196267,
196268,
},
["暗影启迪"] = {
196269,
},
["强化恐惧猎犬"] = {
196272,
196275,
},
["末日之手"] = {
196283,
},
["笨拙猛击"] = {
196289,
357108,
429108,
429180,
},
["混乱风暴"] = {
196290,
196292,
},
["翻滚风暴"] = {
196296,
196298,
279513,
279515,
},
["恶魔之箭"] = {
196300,
403090,
},
["生命吞噬者"] = {
196301,
215165,
},
["地之力量"] = {
196302,
},
["永恒斗争"] = {
196304,
196305,
},
["四分之三个圆"] = {
196307,
},
["撕扯之爪"] = {
196313,
203578,
},
["召唤收集者"] = {
196315,
196405,
},
["收割庄稼"] = {
196317,
},
["俯冲撞击"] = {
196319,
},
["凤凰冲击"] = {
196325,
},
["凤凰重生"] = {
328736,
453123,
},
["蓝风小吃"] = {
196328,
},
["召唤杀手"] = {
196329,
196407,
},
["召唤杀手的死蜥蜴"] = {
196330,
},
["麦格尼的拜访"] = {
196333,
},
["幼龙的咆哮"] = {
196335,
},
["召唤蜡烛"] = {
196337,
291342,
},
["海底行者药水"] = {
196338,
196344,
206905,
},
["退出传送"] = {
196340,
290763,
292712,
362201,
364414,
},
["痛苦之跃"] = {
196346,
196348,
196354,
197709,
198095,
198269,
203600,
},
["特殊的拜访"] = {
196350,
},
["伊崔格的拜访"] = {
196351,
},
["圣光信仰"] = {
196355,
196356,
},
["念诵祷言"] = {
196358,
391186,
},
["净化清创"] = {
196365,
196369,
},
["召唤矿工伙伴"] = {
196367,
},
["Artifact Shrine XP Boost"] = {
196374,
},
["光面石皮毛皮"] = {
196375,
},
["痛苦撕扯"] = {
196376,
},
["鞣制石皮皮革"] = {
196379,
},
["蜥蜴拖曳绳索"] = {
196380,
},
["石皮皮革内衬"] = {
196382,
},
["石皮皮革鞋面"] = {
196383,
196384,
},
["石皮皮带"] = {
196385,
208615,
},
["Ping Player"] = {
196386,
196389,
220707,
223936,
234666,
235024,
235203,
235577,
241599,
244648,
247496,
250017,
317232,
},
["光面魔皮"] = {
196387,
},
["鞣制魔皮"] = {
196388,
},
["蜥蜴之尘"] = {
196390,
},
["魔皮皮带"] = {
196395,
},
["石皮皮革骑甲"] = {
196397,
},
["水之智慧"] = {
196398,
196915,
},
["召唤卡里杜斯"] = {
196400,
196401,
215979,
},
["即刻宁静"] = {
196416,
},
["敬畏"] = {
196418,
219874,
},
["圣光专注"] = {
196419,
},
["雪盲台地之战"] = {
196424,
},
["石皮靴掌"] = {
196425,
},
["Candle Dude After Credit"] = {
196426,
},
["结实的石皮长靴"] = {
196427,
},
["粗燥的战甲面具"] = {
196428,
},
["治疗圣言"] = {
196430,
},
["神圣守护"] = {
196434,
},
["圣光守护者"] = {
196437,
196463,
},
["纯净御罪"] = {
196439,
},
["石皮皮质小床"] = {
196442,
},
["配方：宠物床"] = {
196443,
},
["配方：宠物缰绳"] = {
196445,
},
["海拉"] = {
196450,
196522,
197022,
197067,
197088,
197710,
197717,
197734,
198180,
228772,
228778,
228847,
234204,
234205,
243200,
},
["魔皮护腕"] = {
196456,
},
["魔皮腕轮"] = {
196457,
},
["风之迅捷"] = {
196458,
},
["围城抛石器"] = {
196459,
196465,
},
["潜在力量"] = {
196461,
196541,
196573,
197284,
197285,
197286,
197287,
197288,
197289,
197290,
197291,
197292,
197293,
197294,
197295,
197296,
197297,
197298,
197299,
197300,
197301,
197302,
197303,
197304,
197305,
197306,
197307,
197308,
197309,
197310,
197311,
197312,
197313,
197314,
197315,
197316,
197317,
197318,
197319,
},
["石皮护额"] = {
196467,
},
["石皮护颈"] = {
196468,
},
["石皮马衣"] = {
196469,
},
["紫色琉璃器皿"] = {
196470,
},
["惰性魔石护符"] = {
196471,
},
["鸩酒酒瓶"] = {
196472,
},
["战前上层精灵挂毯"] = {
196473,
},
["贵族拆信刀"] = {
196474,
},
["启程之鼓"] = {
196475,
},
["鹿骨鱼钩"] = {
196476,
},
["手工打磨的焚石"] = {
196477,
},
["卓格巴尔宝石滚筒"] = {
196478,
},
["石木长弓"] = {
196479,
},
["小鬼之杯"] = {
196480,
},
["剥皮编年史"] = {
196481,
},
["畸形深渊魔"] = {
196482,
},
["混沌心灵宝珠"] = {
196483,
},
["犬牙锁子甲"] = {
196484,
},
["强制制皮"] = {
196485,
},
["纯净恢复"] = {
196487,
},
["圣洁祷文"] = {
196489,
196490,
},
["萨吉塔气泡"] = {
196491,
},
["恢复信仰"] = {
196492,
196529,
210994,
},
["掠食飞扑"] = {
196495,
196496,
196497,
197549,
197556,
197558,
197560,
200115,
215662,
221324,
221325,
253605,
459751,
459753,
462027,
},
["焦躁的土元素"] = {
196498,
},
["与大地沟通"] = {
196505,
},
["Force Player to Commune with the Earth"] = {
196507,
},
["乱爪狂扫"] = {
196512,
213735,
213736,
283067,
283072,
467021,
},
["召唤星光焦镜"] = {
196521,
},
["Demon Detainment: Quest Complete"] = {
196523,
},
["星光道标"] = {
196525,
196531,
196554,
196572,
},
["守望者的陷阱"] = {
196533,
196544,
196579,
196580,
196584,
196585,
226093,
226098,
226099,
227215,
227216,
228624,
},
["萨格雷的敬意"] = {
196540,
},
["专注信仰"] = {
196542,
},
["混沌燃烧"] = {
196546,
219195,
387108,
},
["正在护理……"] = {
196556,
},
["召唤愤怒的土元素"] = {
196557,
},
["急速愈合"] = {
196559,
},
["蠕虫之声"] = {
196560,
196564,
},
["深渊降生"] = {
196565,
196568,
},
["配方：石皮骑甲"] = {
196574,
},
["抚慰光束"] = {
196577,
},
["图雷的祝福"] = {
196578,
196644,
},
["次元裂隙"] = {
196586,
1280868,
},
["灵魂爆发"] = {
236160,
270160,
270617,
1226093,
1226112,
1239729,
},
["慷慨治疗"] = {
196596,
},
["信仰焕发"] = {
196601,
},
["圣灵护体"] = {
196602,
},
["季风"] = {
196609,
196610,
196613,
196614,
196622,
196624,
196629,
196630,
196632,
196634,
196635,
},
["远离邪恶"] = {
196611,
},
["Conversation: Kor'vas Quest Accept"] = {
196626,
},
["冒险的渴望 - 击杀奖励"] = {
196628,
},
["凯尔丹纳斯的笔记 06"] = {
196631,
},
["凯尔丹纳斯的笔记 05"] = {
196636,
},
["冲——撞"] = {
196638,
},
["召唤平静的土元素"] = {
196640,
},
["砸——碎！"] = {
196647,
},
["星位交错"] = {
196649,
196663,
},
["防患于未然：邪能光束"] = {
196652,
196653,
196654,
},
["击穿"] = {
196656,
226783,
320249,
},
["新的方向：选择凯恩"] = {
196661,
},
["新的方向：选择奥图里斯"] = {
196662,
},
["宇宙物质"] = {
196667,
},
["宇宙物质触发"] = {
196668,
},
["剃刀利爪"] = {
196673,
196682,
256261,
},
["相位行者"] = {
196675,
},
["Kill Credit: Hunting Skill"] = {
196679,
196680,
212840,
},
["唤醒纳鲁"] = {
196684,
196685,
196687,
},
["Send Victory Ping"] = {
196689,
},
["Send Defeat Ping"] = {
196690,
},
["心灵之声"] = {
196704,
},
["神圣镜像"] = {
196705,
336401,
392988,
405216,
},
["死后余生"] = {
196707,
},
["艾萨斯"] = {
196708,
},
["烈焰领主"] = {
196710,
215320,
224103,
224105,
226802,
226804,
},
["投掷50分"] = {
196712,
},
["50分火炬（接住）"] = {
196713,
},
["醉酿投！"] = {
196720,
},
["酒仙轻酿"] = {
196721,
325093,
},
["接受秘法师的帮助"] = {
196724,
},
["特别快递"] = {
196730,
196732,
196733,
196734,
},
["使用瑟维斯·明焰的力量"] = {
196731,
},
["使用我的力量"] = {
196735,
},
["幻灭连击"] = {
196736,
228563,
},
["坚定不屈"] = {
196737,
},
["连击"] = {
196740,
196741,
392443,
392444,
392446,
392447,
392483,
395026,
},
["真气流转"] = {
196743,
196744,
196745,
196746,
196747,
450569,
450571,
450572,
450574,
450581,
450584,
450586,
},
["愤怒的小鬼"] = {
196765,
},
["召唤布莱德利"] = {
196754,
},
["召唤增援"] = {
196758,
244923,
},
["小鬼传送门"] = {
196760,
},
["心灵专注"] = {
196762,
196773,
390693,
},
["小鬼传送器传送门光环"] = {
196763,
},
["召唤：布兰多夫"] = {
196766,
},
["持续召唤：布兰多夫"] = {
196767,
},
["水晶增生"] = {
196776,
201165,
309442,
},
["闪电之手"] = {
196786,
220062,
},
["虚空链接"] = {
196806,
196835,
203583,
203584,
203585,
203586,
203587,
203588,
203589,
203590,
1246349,
1246350,
},
["石头转移"] = {
196791,
246935,
},
["踢击鲤鱼"] = {
196798,
296563,
},
["携带卓格巴尔路障"] = {
196803,
},
["莫尔葛猛击"] = {
196808,
},
["放置卓格巴尔路障"] = {
196815,
},
["Carp Toy Water Validate"] = {
196820,
},
["打开牢房"] = {
196992,
196993,
197009,
197010,
},
["狩猎时间：隐藏陷阱"] = {
196823,
},
["不稳定的桶"] = {
196827,
1232751,
},
["飞转利刃"] = {
196829,
196830,
},
["Sled Vehicle Visual"] = {
196831,
},
["Barrel Vehicle Visual"] = {
196832,
},
["Carp Toy Timeout Despawn"] = {
196837,
},
["投掷灵魂牢笼"] = {
196841,
},
["投掷卓格巴尔路障"] = {
196842,
196843,
},
["浮桶"] = {
196848,
},
["被刺穿的枯法者"] = {
196849,
},
["铁线"] = {
196861,
256148,
},
["战役盟约 - 击杀奖励"] = {
196863,
},
["毒物大师"] = {
196864,
378436,
},
["Ping Oakin Ironbull"] = {
196865,
},
["Cosmetic - Druid Morph Impact (5x)"] = {
196873,
},
["神圣集中"] = {
196874,
221660,
221661,
},
["庄重祈祷"] = {
196879,
},
["召唤拳手"] = {
196880,
},
["狂野扑击"] = {
196881,
196884,
202498,
202505,
215802,
1262328,
1263592,
1263594,
},
["绝不留情"] = {
305759,
350223,
444771,
},
["恐惧魔王的阴霾"] = {
196891,
196934,
},
["焦躁的大海"] = {
196900,
},
["侦测鲨鱼雷达"] = {
196906,
},
["召唤雪羽"] = {
196908,
211431,
219906,
224263,
},
["召唤潜伏者"] = {
196910,
198832,
198837,
248312,
},
["暗影技巧"] = {
196911,
196912,
426595,
},
["疯子或天才"] = {
196920,
},
["移形换位"] = {
196922,
462784,
462797,
1213890,
1219716,
},
["狂热殉道者"] = {
196923,
223316,
225833,
},
["十字军之力"] = {
196926,
},
["登船突击队"] = {
196927,
209752,
209754,
},
["弯钩精通"] = {
196931,
},
["巫毒图腾"] = {
297423,
},
["高爆弹药"] = {
196933,
},
["快速拔枪"] = {
196938,
434701,
459794,
1279347,
},
["严酷命运"] = {
327393,
327396,
},
["暗影之主"] = {
196945,
},
["暗影滑翔"] = {
196948,
196949,
},
["卡德加的魔杖"] = {
197024,
},
["暗中出击"] = {
196958,
222775,
248139,
},
["[DNT] Feeding Time"] = {
196968,
},
["暗影大师"] = {
196976,
196980,
252091,
},
["奥术施法指引"] = {
196978,
},
["暗影小鬼出生"] = {
196981,
},
["激烈的邪能能量"] = {
196988,
},
["活水"] = {
196994,
},
["Frost DK - Throne 1"] = {
196999,
},
["动若脱兔"] = {
197000,
197003,
201188,
},
["绿色阴暗光环"] = {
197005,
},
["进入萨吉塔弩炮"] = {
197006,
},
["杀意已决"] = {
197007,
381630,
},
["Living Water Aura Visual and Area Trigger"] = {
197011,
},
["吸血之咬"] = {
197013,
265725,
265735,
314451,
},
["鲨鱼召唤光环"] = {
197015,
},
["投石车射击"] = {
197025,
225910,
225913,
225955,
},
["暗淡的奥术回响"] = {
197027,
},
["回声鸣响"] = {
197029,
197094,
197095,
},
["激活牢房物体"] = {
197037,
},
["荒野专家"] = {
197038,
},
["致命阴谋"] = {
197044,
},
["狂怒横扫"] = {
197047,
203197,
225593,
225682,
225810,
329121,
329136,
},
["充能之门"] = {
197048,
},
["隐藏泰罗索斯"] = {
197057,
197058,
},
["石木树皮"] = {
197061,
},
["武士冲锋"] = {
197066,
197508,
},
["破坏孵化器"] = {
197069,
},
["巨石弹幕"] = {
197070,
197074,
197077,
},
["破解回响"] = {
197071,
},
["开始分裂的对话"] = {
197075,
},
["石之裂隙"] = {
197081,
197082,
},
["Stahp"] = {
197087,
},
["闪烁的奥术回响"] = {
197089,
},
["脉动的奥术回响"] = {
197090,
},
["Restless Sea Victory Reward (Shrine 01)"] = {
197093,
},
["死者的低语"] = {
197096,
197097,
228417,
228570,
228587,
228589,
228591,
},
["Cosmetic - Magic Channel Omni (State)"] = {
197100,
},
["变形术：鱼"] = {
197106,
197113,
},
["战斗伤害"] = {
197108,
286932,
},
["尖锐触须"] = {
197596,
197597,
},
["爬行生物"] = {
197114,
},
["Tormented Earth Visual"] = {
197116,
},
["General Trigger 10 to Hunter NPCs"] = {
197122,
},
["游荡的恶作剧"] = {
197126,
},
["飞刀投掷"] = {
197131,
440105,
440107,
448030,
},
["自然敏捷"] = {
197138,
410022,
},
["泰坦的专注"] = {
197139,
},
["地质冲击"] = {
197145,
275905,
275907,
1307110,
},
["Summon Tormentor 01 (Minion)"] = {
197146,
},
["主手打击"] = {
197148,
315414,
},
["General Trigger 20 to Hunter NPCs"] = {
197149,
},
["镜像爪牙"] = {
197151,
225816,
},
["Summon Tormentor 02 (Minion)"] = {
197158,
},
["Summon Tormentor 03 (Boss)"] = {
197159,
},
["米米尔隆的外壳"] = {
197160,
197161,
},
["雷霆之颚"] = {
197162,
},
["起伏之沙"] = {
197164,
197165,
},
["消沉的大地"] = {
197169,
197223,
},
["Send Disgraved Runecarver Event"] = {
197170,
},
["揭示折磨者"] = {
197176,
},
["猎手优势"] = {
197178,
211138,
},
["鬼魂视野"] = {
197182,
197183,
},
["邪能钻探"] = {
197185,
},
["爬虫盛宴"] = {
197196,
197212,
},
["Dakaar Shadow Visual"] = {
197200,
},
["Frostmourne Aura 2"] = {
197202,
},
["引雷针"] = {
197209,
211499,
311249,
356703,
359032,
372142,
372839,
374875,
386178,
386179,
396289,
1249381,
},
["裂地术"] = {
197214,
197619,
216170,
417447,
451385,
451386,
457531,
467283,
},
["伊瑟拉传送门"] = {
197216,
},
["救命，我在往下掉！"] = {
197225,
},
["武僧 - 成立组织"] = {
197230,
},
["寂静之刃"] = {
197231,
},
["窒息水流"] = {
197232,
},
["恶魔之吻"] = {
197233,
},
["裂肠者"] = {
197234,
222491,
257790,
269031,
270668,
},
["定点打击"] = {
197235,
},
["充能突刺"] = {
197237,
197239,
},
["灵猫敏捷"] = {
197241,
210144,
210145,
210146,
210147,
210148,
239290,
239291,
263892,
},
["幽灵护甲"] = {
197244,
},
["驯兽大师"] = {
197248,
389654,
424558,
},
["哈提生命值记录"] = {
197249,
},
["倒钩之舌"] = {
197252,
197253,
},
["The Frozen Flame - Abandon"] = {
197254,
197255,
},
["摇曳之影"] = {
197256,
220136,
},
["邪能战刃"] = {
197258,
197263,
197327,
197328,
197333,
},
["玛法里奥光束"] = {
197269,
},
["超光速触发"] = {
197270,
},
["吸魂迷雾"] = {
197273,
},
["风暴射击"] = {
197278,
197371,
},
["闪电竞技场"] = {
197325,
},
["击杀记分"] = {
197329,
198244,
198514,
198548,
199643,
199679,
204252,
204327,
},
["Cancel Client-Side Scene: Pre-Huln Flashback"] = {
197331,
},
["迷踪酒桶"] = {
197332,
197362,
212045,
212046,
212083,
},
["艾特洛的祝福"] = {
197342,
},
["寻路者"] = {
197343,
},
["哈提的契约"] = {
282143,
},
["随物品等级调整"] = {
197345,
197352,
197378,
202569,
202571,
202592,
},
["陈拿着酒桶与法杖"] = {
197347,
},
["残酷陷阱"] = {
197349,
197379,
197757,
204348,
204384,
204435,
204436,
204440,
395834,
395835,
395837,
},
["虎钳"] = {
197350,
},
["召唤云端翔龙"] = {
197353,
211870,
},
["风暴之神的涌动"] = {
197354,
},
["Cat Boss Reveal Scene"] = {
197355,
},
["AoE Dummy"] = {
197357,
212111,
},
["绑定至暴风城"] = {
197364,
},
["压抑深渊"] = {
197365,
303825,
303828,
1280155,
1280858,
1280860,
1280863,
},
["绑定至奥格瑞玛"] = {
197366,
},
["恶魔之怒能量过载"] = {
197367,
},
["机遇之咬"] = {
197369,
},
["Bug Sprayer Cosmetic"] = {
197377,
},
["拳击详细"] = {
197387,
},
["风暴之缚"] = {
255028,
255127,
},
["终结技：刺骨"] = {
197393,
197496,
340600,
385949,
},
["积累能量"] = {
197394,
338724,
},
["终结技：夜刃"] = {
197498,
},
["暗影连结"] = {
197396,
197400,
201196,
252875,
},
["治愈佳酿"] = {
305959,
},
["终结技"] = {
197406,
},
["暗影装扮"] = {
197407,
},
["葬礼场景"] = {
197410,
},
["标准视觉"] = {
197412,
},
["魔网虹吸"] = {
1285923,
},
["末日恶灵"] = {
197415,
197422,
197507,
199091,
199095,
199113,
213628,
213685,
},
["Riverbend Phase Nixxer"] = {
197416,
},
["复仇之剪"] = {
197418,
197429,
},
["风暴天气"] = {
392050,
},
["Riverbend Approach - Clean-Up"] = {
197424,
},
["杀戮跃击"] = {
197425,
197426,
},
["邪能挥砍"] = {
226730,
241212,
1294763,
},
["鞠躬"] = {
197431,
197434,
312977,
433684,
},
["Mesa Approach - Clean-Up"] = {
197435,
},
["复仇的化身"] = {
197438,
197796,
197802,
204984,
},
["科达光束"] = {
197445,
},
["埃洛瑟尔光束"] = {
197452,
},
["炫目之风"] = {
197455,
305046,
},
["前往前线"] = {
197457,
},
["飞向林荫瀑布"] = {
197460,
},
["Mesa Approach - Teleport 05"] = {
197461,
},
["地下河流"] = {
197462,
},
["复苏希望"] = {
197469,
},
["艾尔伊斯 - 介绍"] = {
197472,
197522,
},
["召唤迷雾幻影"] = {
197473,
},
["艾尔伊斯 - 泰德里森"] = {
197474,
},
["艾尔伊斯 - 伊什卡奈斯"] = {
197475,
},
["艾尔伊斯 - 更加疯狂"] = {
197476,
},
["艾尔伊斯 - 虹吸被破坏"] = {
197477,
},
["黑暗冲锋"] = {
197478,
197484,
212740,
212741,
1227558,
1255625,
1255626,
},
["Object Placement Visual"] = {
197485,
},
["蛛后之咬"] = {
197486,
},
["Kill Credit/Teleport - Summon Ysera Scene"] = {
197487,
},
["平衡亲和"] = {
197488,
197632,
},
["野性亲和"] = {
197490,
202155,
202157,
},
["守护亲和"] = {
197491,
217615,
},
["恢复亲和"] = {
197492,
},
["备受鼓舞"] = {
197495,
334470,
},
["狂怒之血"] = {
197500,
1331260,
},
["Ashran - Active Enable Flying Mounts"] = {
197510,
},
["自爆月刃"] = {
197513,
},
["烈焰路径"] = {
231912,
376754,
376756,
},
["枯萎之咬"] = {
197525,
},
["General Trigger 40 to Hunter NPCs"] = {
197533,
},
["General Trigger 30 to Hunter NPCs"] = {
197536,
},
["虹吸被破坏"] = {
197544,
},
["野蛮战刃"] = {
197546,
},
["General Trigger 45 to Hunter NPCs"] = {
197553,
},
["General Trigger 99 to Hunter NPCs"] = {
197555,
},
["恶魔杀手500"] = {
197557,
},
["奥罗的岗哨：事件开始"] = {
197559,
},
["黑暗洪流"] = {
197562,
197564,
250318,
250319,
250324,
254046,
254047,
},
["传送至狩猎场"] = {
197575,
},
["传送至蜜酒大厅"] = {
197577,
},
["邪能爆发"] = {
206620,
206627,
223800,
223801,
225084,
225238,
225256,
225266,
225267,
228896,
228903,
228904,
228905,
234346,
238492,
240361,
240494,
241555,
250903,
250906,
251748,
251749,
1218093,
},
["胆汁喷射"] = {
197594,
},
["Hess 3 Tribes Complete"] = {
197585,
197588,
},
["蠕虫标记"] = {
197591,
},
["马加洛到来"] = {
197593,
197685,
},
["混沌猛击"] = {
197599,
},
["黑暗之拥"] = {
197604,
},
["人群"] = {
197607,
225288,
},
["连发袖剑"] = {
197610,
197611,
},
["General Trigger 50 to Hunter NPCs"] = {
197612,
},
["Cat Boss Runs To Cave Scene"] = {
197615,
},
["教学飞行点"] = {
197631,
197633,
197634,
244467,
244468,
244469,
244470,
},
["保护射线"] = {
197642,
},
["单枪匹马"] = {
197643,
},
["爆炸暗影"] = {
197645,
},
["召唤吉恩·格雷迈恩"] = {
197648,
},
["获取长矛"] = {
197649,
197650,
197651,
},
["Amateur Hunter Conversation"] = {
197652,
},
["Conversation: Amateur Hunters"] = {
197655,
},
["Force Reaction 1 = Enemy"] = {
197656,
},
["黑角空军事件"] = {
197657,
},
["科达传送冲击"] = {
197667,
},
["末日之刃"] = {
381673,
},
["埃洛瑟尔自然之手"] = {
197671,
},
["我会的"] = {
197672,
},
["强制珠宝加工"] = {
197676,
},
["吉恩·格雷迈恩follow-up conversation"] = {
197678,
},
["移除腐化伤口"] = {
197679,
},
["石化恐惧"] = {
197681,
},
["阶段"] = {
197683,
277711,
279699,
279700,
280644,
327483,
330724,
331910,
},
["召唤暗裂水晶"] = {
197686,
},
["Conversation: Kindle Spawns"] = {
197693,
},
["Candle of Command: Complete"] = {
197698,
},
["邪能毒化"] = {
197702,
237887,
},
["Jared Test"] = {
197705,
},
["戒律法袍"] = {
197711,
216135,
},
["痛苦心智"] = {
197713,
},
["长者冲锋"] = {
197714,
197718,
197719,
197720,
},
["光影边缘"] = {
197715,
},
["繁盛"] = {
1246343,
},
["妨碍光环"] = {
197723,
197725,
214658,
227084,
231603,
236783,
246117,
258370,
258732,
258733,
258734,
305265,
},
["强力眼棱"] = {
197726,
197732,
},
["末日预言者"] = {
197727,
1247499,
},
["Anduin Intro Conversation"] = {
197728,
197865,
},
["信仰护盾"] = {
197729,
368424,
368861,
},
["Ping Anduin for Reaction on Enter"] = {
197730,
},
["蛮力上钩拳"] = {
197733,
},
["捕食者的凝视"] = {
197737,
197738,
289418,
298073,
298075,
},
["分解水晶"] = {
197741,
},
["邪能燃烧"] = {
216829,
239213,
},
["邪能之地"] = {
1218290,
1224000,
1231192,
},
["喧闹之水"] = {
197753,
},
["召唤载具前往瓦尔莎拉"] = {
197754,
},
["虔诚之速"] = {
197766,
197767,
},
["水晶陷阱"] = {
197769,
197771,
},
["圣光选民"] = {
197772,
197775,
},
["Test Client Scene"] = {
197777,
},
["触手"] = {
197778,
306259,
},
["驯服暗影"] = {
197779,
},
["共享光明"] = {
197781,
},
["玛法里奥预置自然之手"] = {
197808,
},
["玛法理奥自然之手"] = {
197809,
},
["邪恶重击"] = {
197810,
},
["虔诚屏障"] = {
197815,
},
["黑暗吞噬：周期性光环"] = {
197820,
},
["黑暗吞噬：周期性触发"] = {
197822,
},
["把瓦里安的信给玩家"] = {
197826,
},
["扭曲信仰"] = {
197831,
197832,
},
["The Fel Hammer Beam Event: Fel Beam from Top to Bottom Bunny"] = {
197833,
},
["袖剑风暴"] = {
197835,
203869,
212743,
224990,
235847,
1279401,
},
["The Fel Hammer Beam Event: Bottom Bunny Fel Orb & Grow Aura"] = {
197836,
},
["The Fel Hammer Beam Event: Shrink Aura"] = {
197843,
},
["The Fel Hammer Beam Event: Top Bunny Grow Aura"] = {
197844,
},
["The Fel Hammer Beam Event: Top Bunny Orb Aura"] = {
197845,
},
["至明之光，至暗之影"] = {
197846,
},
["The Fel Hammer Beam Event: Lady-in-Waiting Beam"] = {
197847,
},
["强化淹没打击"] = {
197854,
},
["地狱鞭笞"] = {
197856,
},
["前往潘达利亚"] = {
197869,
201202,
206575,
220623,
220907,
},
["Genn Outdoor Approach Conversation"] = {
197872,
197876,
},
["污泥草爆炸"] = {
197887,
},
["Send General Trigger 89"] = {
197888,
},
["雷光凝聚"] = {
197895,
},
["Set Self to Clawdayshus Phase"] = {
197898,
},
["剪影"] = {
197899,
},
["缭绕之雾"] = {
197900,
},
["心平气和"] = {
197903,
},
["满是尘土的靴子"] = {
197906,
},
["狗头人任务：离开王座"] = {
197907,
},
["至黯之影"] = {
197914,
197917,
216212,
},
["生生不息"] = {
197915,
371832,
371871,
371877,
381745,
388973,
},
["被诅咒的颅骨"] = {
201861,
1299732,
1299736,
1303876,
1303886,
1305352,
1305353,
},
["\"Meet with Vol'jin\" Credit"] = {
197927,
},
["风暴之愤"] = {
197929,
197930,
},
["图鉴：万能苍穹石"] = {
197931,
},
["冲击之风"] = {
197932,
197933,
},
["Cosmetic - Healing Wave"] = {
197935,
},
["挑战维库国王"] = {
197940,
},
["怜悯"] = {
197951,
336674,
},
["侵略性"] = {
197954,
},
["谨慎"] = {
197957,
457399,
},
["梦魇影像"] = {
197960,
200833,
200834,
204969,
204971,
207637,
209647,
},
["符文烙印"] = {
198381,
227602,
227610,
},
["震耳喧嚣"] = {
197969,
197982,
197984,
197986,
197988,
197989,
208642,
},
["格挡场景"] = {
197970,
},
["罗萨琳 Speaks: Bridge"] = {
197973,
},
["碎骨攻击"] = {
197974,
},
["开始护送"] = {
197978,
205692,
235171,
285370,
},
["召唤瑞维尔"] = {
197979,
197981,
198266,
198267,
198481,
198482,
199625,
199626,
199657,
},
["超出范围"] = {
197983,
205697,
212822,
235173,
243749,
1290061,
},
["号令旋风"] = {
197987,
},
["Range Check Trigger"] = {
197990,
205693,
235175,
},
["穿刺猛戳"] = {
197991,
},
["杰克的帽子"] = {
197993,
},
["召唤泰坦守护者"] = {
197998,
},
["继续护送"] = {
198001,
},
["翻滚猛冲"] = {
198002,
198003,
198004,
198007,
198093,
198102,
204881,
},
["生命之友（好的，中立的）"] = {
198005,
},
["继续护送Low"] = {
198012,
},
["局势逆转"] = {
198020,
198023,
198027,
},
["晶化大地"] = {
198024,
216470,
470381,
},
["神圣之锤"] = {
287439,
432929,
},
["急速光环<NYI>"] = {
198055,
},
["精通光环<NYI>"] = {
198056,
},
["复仇光环<NYI>"] = {
198057,
},
["Cue Mylra Spawn Actions"] = {
198061,
},
["灵风护甲"] = {
198062,
},
["燃烧意志"] = {
198063,
},
["棱彩屏障"] = {
198064,
198065,
},
["阴暗面之力"] = {
225795,
},
["诸罪加身"] = {
198074,
198076,
},
["光耀碎片"] = {
205807,
},
["怨恨凝视"] = {
198079,
331209,
339057,
},
["怨恨冲锋"] = {
198080,
198250,
224188,
},
["7.0珠宝加工 — 开始任务选项1"] = {
198082,
198218,
199429,
},
["7.0珠宝加工 — 开始任务选项2"] = {
198083,
198219,
199430,
},
["7.0珠宝加工 — 开始任务选项3"] = {
198084,
198220,
199431,
},
["图鉴：致命深海琥珀"] = {
198085,
},
["1st Ambush Ping"] = {
198087,
},
["迟缓毒液"] = {
198092,
354895,
},
["厚重寒冰"] = {
198096,
},
["未驻扎的追随者"] = {
198098,
},
["拾取战刃"] = {
198101,
1291426,
},
["翻滚冲击"] = {
198109,
},
["时光护盾"] = {
292868,
401280,
},
["残暴"] = {
198114,
366017,
366018,
366019,
366022,
376888,
1271524,
1292193,
},
["Rokmora Ability Callout 01"] = {
198122,
},
["深度碎裂"] = {
198123,
198124,
1247025,
},
["Rokmora Ability Callout 02"] = {
198125,
},
["匕首飞掷"] = {
198128,
381631,
},
["图鉴：迅捷阿苏奈特黄晶"] = {
198129,
},
["图鉴：精湛女王欧泊"] = {
198130,
},
["暴怒之风"] = {
386849,
401178,
401217,
401227,
},
["Rokmora Callout 01"] = {
198135,
},
["Rokmora Callout 02"] = {
198136,
},
["神经冲击"] = {
198145,
},
["凝结寒气"] = {
198148,
},
["千斤坠"] = {
198150,
},
["恃强凌弱"] = {
252906,
315832,
316037,
316077,
329395,
351686,
453056,
},
["浓缩能量"] = {
228790,
414379,
},
["返回黑暗神殿：钥石激活光束"] = {
198159,
},
["飞行路线：雷霆图腾"] = {
198160,
},
["召唤吸血蜘蛛"] = {
198164,
},
["关闭瓷砖"] = {
198165,
},
["打开瓷砖"] = {
198167,
},
["老兵"] = {
198173,
},
["传送至格罗玛什要塞"] = {
198174,
198175,
},
["踏风传送"] = {
198176,
},
["推迟护送"] = {
198181,
},
["追随者：伊崔格"] = {
198182,
},
["飞往天空之墙"] = {
198183,
199305,
199309,
199310,
199506,
},
["2nd Ambush Trigger"] = {
198184,
},
["没有价值"] = {
198189,
},
["失去资格"] = {
198190,
},
["2nd Ambush Ping"] = {
198196,
},
["Genn Greymane Main Conversation"] = {
198197,
},
["恢复资格"] = {
198198,
},
["Ping Outdoor Genn and Retinue for Departure"] = {
198199,
},
["Escort Flavor Trigger"] = {
198200,
},
["3rd Ambush Trigger"] = {
198203,
},
["吸血蜘蛛"] = {
198204,
},
["骑乘吉尔尼斯狮鹫"] = {
198209,
},
["Area Trigger 3"] = {
198212,
},
["解散瑞维尔"] = {
198215,
198268,
199627,
},
["圆梁"] = {
198217,
266116,
},
["最近进行过谈话"] = {
198223,
366817,
},
["开始小队战斗"] = {
198224,
},
["最近被削弱"] = {
198225,
},
["Intro Conversation"] = {
198226,
245641,
245896,
247657,
247658,
247659,
247662,
247664,
247665,
248569,
251424,
251426,
251428,
251430,
251432,
251434,
251436,
251438,
251440,
253017,
263804,
263879,
263888,
264842,
266302,
267130,
267284,
267392,
267438,
267505,
268289,
269190,
269209,
269211,
270937,
270940,
270943,
270944,
270947,
270948,
271060,
271065,
271067,
271118,
271119,
271122,
271123,
271124,
271125,
271126,
271127,
271128,
271129,
271130,
271131,
271150,
271151,
271153,
271155,
271159,
271161,
272158,
272159,
272160,
272963,
272964,
272965,
272966,
272967,
273158,
273163,
273187,
273205,
273207,
273210,
273212,
273399,
273407,
273425,
273575,
273579,
273638,
273789,
273801,
273877,
273883,
273965,
274028,
274035,
274422,
274950,
274966,
275048,
275114,
275285,
275289,
275501,
275503,
275505,
275519,
275520,
275521,
275533,
275534,
275536,
275626,
275643,
276043,
276044,
276052,
276062,
276063,
276064,
276073,
276075,
276077,
276269,
276271,
276284,
276288,
276843,
276875,
276877,
277640,
281337,
281339,
281856,
281857,
305610,
305614,
306966,
306993,
306997,
318284,
324674,
324675,
324711,
324799,
326850,
327537,
327969,
327971,
328810,
329055,
329179,
329356,
329897,
330949,
331358,
331373,
331466,
331625,
332138,
332219,
332348,
332587,
333324,
333822,
335666,
336018,
},
["发现宝藏"] = {
198230,
},
["缠绕蛛卵"] = {
198231,
},
["召唤恶魔陷阱"] = {
198232,
},
["蜘蛛卵"] = {
198235,
198237,
214799,
222045,
222047,
1216760,
1216762,
1216763,
},
["熔岩铸就"] = {
198236,
},
["漩涡之灵"] = {
198238,
198240,
204880,
},
["正在孵化"] = {
198239,
219533,
237751,
240319,
241560,
241561,
246850,
254135,
256610,
258735,
260901,
295575,
299400,
311252,
318351,
328067,
435006,
1257110,
1298363,
1298586,
},
["野蛮强击"] = {
198245,
214169,
228780,
228784,
},
["风行 - 介绍"] = {
198246,
},
["狂风奔涌"] = {
198247,
441691,
441704,
442562,
},
["元素治疗"] = {
198248,
198249,
},
["精华吞噬"] = {
246047,
247784,
},
["明光风暴"] = {
201006,
},
["人人有份"] = {
198265,
198368,
303764,
},
["掠夺冲锋"] = {
198270,
198272,
198336,
228638,
},
["召唤怨灵"] = {
198276,
198278,
198279,
1245796,
1270080,
},
["图鉴：苍穹石指环"] = {
198280,
},
["图鉴：深海琥珀指环"] = {
198281,
},
["图鉴：阿苏奈特黄晶指环"] = {
198282,
},
["丽丽的宝石甲虫"] = {
198291,
},
["疾风打击"] = {
198292,
198293,
262112,
262114,
262117,
1309590,
1309591,
1309605,
1309621,
1309625,
},
["Kill Credit: \"Mglrgrs Of Our Grmlgrlr\""] = {
198295,
208920,
215134,
},
["汇聚风暴"] = {
198300,
384363,
393532,
420305,
},
["搭建索迪尔的火葬堆"] = {
198301,
},
["科达娜简介"] = {
198309,
198312,
},
["剃刀之锋"] = {
198313,
},
["发现宝藏：追踪任务"] = {
198316,
198319,
198344,
},
["召唤丽丽"] = {
198322,
211890,
1257557,
1259854,
1285458,
1285943,
1286038,
},
["Jace's Escort Conversation"] = {
198325,
},
["提示丽丽使用炫目之风"] = {
198326,
},
["调整罗盘"] = {
198333,
198335,
198424,
198425,
198444,
198445,
},
["Flamescale Spawn"] = {
198338,
},
["布兰多夫的活力"] = {
198346,
},
["汇聚漩涡"] = {
198349,
},
["[UNUSED]Equip Fel-Infused Warglaives"] = {
198352,
},
["灵魂牵引"] = {
198354,
},
["Conversation: Immolanth Accept"] = {
198359,
},
["原始狂暴"] = {
198360,
198376,
198379,
198386,
198387,
},
["召唤任务NPC"] = {
198362,
},
["风暴之舞"] = {
198367,
},
["骑乘沃格斯"] = {
198373,
},
["黯石之拳"] = {
198380,
},
["投掷黯石水晶"] = {
198382,
198383,
213924,
},
["Runic Brand"] = {
198391,
},
["回荡杂音"] = {
198392,
},
["TBD <NYI>"] = {
198423,
},
["灵魂死亡"] = {
198426,
},
["山峦之击"] = {
198428,
216290,
216292,
},
["野兽控制"] = {
198433,
226324,
},
["头狼"] = {
198434,
198453,
198455,
198486,
234994,
},
["生存"] = {
198435,
208031,
223729,
226331,
},
["颠沛流离"] = {
198437,
198438,
198926,
},
["PvP Stats - Spec Stat Template - All Specs"] = {
198439,
},
["穿刺尖叫"] = {
198443,
231002,
241273,
1238392,
1259182,
1259183,
1266546,
},
["邪能呕吐"] = {
198446,
198499,
198502,
},
["Point Trigger"] = {
198447,
},
["Point Area Trigger"] = {
198450,
},
["符文之斧"] = {
212427,
},
["神圣武器装备被动"] = {
198456,
},
["邪能武器装备被动"] = {
198457,
198460,
},
["暗影武器装备被动"] = {
198458,
},
["鲜血武器装备被动"] = {
198459,
},
["灵魂武器装备被动"] = {
198461,
},
["闪电武器装备被动"] = {
198463,
},
["水之武器装备被动"] = {
198465,
},
["风之武器装备被动"] = {
198466,
},
["奥术武器装备被动"] = {
198467,
},
["冰霜武器装备被动"] = {
198468,
},
["Brew Weapon Equipped Passive"] = {
198469,
},
["装备迷雾武器被动"] = {
198471,
},
["自然武器装备被动"] = {
198472,
},
["地狱火之力"] = {
198479,
207375,
},
["开怀畅饮"] = {
198489,
198491,
212210,
354425,
},
["死亡喧嚣"] = {
198490,
217959,
},
["鲜血狩猎"] = {
198492,
198498,
198708,
},
["亡者之触"] = {
198504,
},
["末日狼群"] = {
198505,
226015,
},
["山峰形态"] = {
198509,
198510,
198564,
198565,
198569,
198616,
198617,
198619,
198630,
198631,
198713,
216249,
216250,
225928,
},
["碎骨践踏"] = {
198511,
},
["野蛮冲撞"] = {
198512,
199553,
221144,
314516,
317665,
381416,
381419,
381444,
381461,
},
["魔蝠信号"] = {
198515,
},
["杀人灭口"] = {
198517,
},
["掠夺护甲"] = {
198529,
208535,
},
["Accept Quest (Ping Questgiver)"] = {
198534,
},
["瓦尔基拉的印记"] = {
198535,
},
["晋升仪式"] = {
198546,
278503,
},
["断体劈砍"] = {
198553,
},
["Revil Talk Trigger"] = {
198554,
},
["Attack Ping"] = {
198566,
234050,
},
["Phantasm Area Trigger"] = {
198567,
},
["幻影传送"] = {
198570,
},
["分筋裂骨"] = {
198571,
198572,
},
["装备剑"] = {
198573,
},
["狂野冲击"] = {
198577,
214575,
468750,
},
["Flight Conversation 2"] = {
198585,
},
["Flight Conversation 1"] = {
198586,
},
["Flight Conversation 3"] = {
198587,
},
["Flight Conversation 4"] = {
198588,
},
["Catacombs Spirit Visual"] = {
198591,
198721,
},
["灵魂陷阱基础"] = {
198592,
},
["击杀沃格斯"] = {
198596,
},
["Despawn Azoran"] = {
198602,
},
["检查高等精灵的尸体"] = {
198606,
},
["愤怒机器"] = {
198613,
198614,
},
["召唤团伙"] = {
198615,
},
["雷霆冲击"] = {
237068,
237069,
255630,
265496,
265497,
265512,
265519,
273748,
273750,
273751,
273756,
273757,
280383,
281100,
297466,
},
["Bruls Before Jewels - Kill Credit"] = {
198620,
},
["全力备战"] = {
198621,
239966,
253900,
},
["无失之剪"] = {
198635,
},
["胜利台词对话1"] = {
198639,
},
["胜利台词对话2"] = {
198640,
},
["胜利台词对话3"] = {
198644,
},
["召唤守护者 - 贾布尔"] = {
198645,
},
["维持召唤守护者 - 贾布尔"] = {
198646,
},
["激怒台词对话1"] = {
198648,
},
["激怒台词对话2"] = {
198649,
},
["激怒台词对话3"] = {
198650,
},
["卑鄙伎俩"] = {
198652,
},
["贪婪的幽灵"] = {
224680,
224733,
318924,
318925,
},
["白骨幽魂"] = {
198661,
},
["暗影之抚"] = {
198665,
209427,
209708,
},
["暗里藏刀"] = {
198675,
198688,
337149,
372254,
372256,
},
["受折磨的灵魂"] = {
198702,
267226,
267227,
},
["鬼灵强化"] = {
198704,
},
["召唤鹰身人02"] = {
198706,
},
["跳跃逃生"] = {
198722,
198792,
278079,
},
["放肆之怒"] = {
198731,
},
["无边怒火"] = {
198732,
262226,
262227,
},
["毁灭释放"] = {
198736,
199055,
},
["圣光之束"] = {
198737,
233143,
241623,
241627,
},
["摧毁风暴之球"] = {
198742,
},
["勇气之光"] = {
198743,
},
["保护之光"] = {
1258877,
1258878,
},
["奥丁的祝福"] = {
198747,
202160,
231410,
},
["佐奥拉克"] = {
198749,
198840,
},
["灵魂"] = {
198753,
263222,
283999,
291794,
323674,
1250033,
},
["跳跃逃生目标"] = {
198759,
},
["跳跃逃生确认光环"] = {
198763,
},
["图鉴：万能漩涡蓝玉"] = {
198797,
},
["邪恶蘑菇"] = {
198910,
198915,
198937,
198953,
220369,
},
["破坏能手"] = {
198802,
212991,
},
["野蛮冲刺取消光环"] = {
198805,
},
["巨人之影"] = {
198807,
429635,
},
["Catacombs Skull Visual"] = {
198809,
},
["Ularogg Ability Callout 03"] = {
198815,
},
["符文守卫引导"] = {
198816,
},
["回音猛击"] = {
198821,
198827,
},
["召唤温蕾莎，触发下一个法术"] = {
198848,
},
["无尽之怒"] = {
198877,
411764,
412591,
412595,
412598,
},
["移除被动生命回复（50%）"] = {
198879,
},
["腐化重伤"] = {
198880,
},
["移除腐化重伤"] = {
198882,
},
["危险的迷雾"] = {
198883,
},
["超级横扫"] = {
198884,
},
["佐奥拉克离开坐骑"] = {
198887,
},
["Interact: Stokalfr Quest Accept"] = {
198890,
},
["传送至杜隆塔尔的葬礼"] = {
198896,
198897,
200282,
},
["剧毒之矛"] = {
1287628,
},
["踏风"] = {
198905,
223242,
226728,
},
["邪恶蘑菇触发"] = {
198907,
},
["Stop the Bombardment: Knockback from Devastator"] = {
198908,
},
["燃烬风暴"] = {
325873,
1254865,
},
["出去探险！"] = {
198932,
},
["在贾德维克保持中立"] = {
198938,
},
["头戴式瞬发机枪"] = {
198939,
},
["抓住辛菲儿"] = {
198940,
198942,
198949,
198951,
199175,
},
["飞往护灵岗哨"] = {
198941,
218564,
},
["Teleport Hunter to Scenario"] = {
198946,
},
["飞往风暴峡湾"] = {
198950,
199020,
209884,
209907,
209908,
210411,
210433,
210450,
224107,
},
["午夜帷幕"] = {
198952,
199027,
},
["Carrion Storm Visual"] = {
198957,
213891,
213893,
213894,
},
["侵蚀灵魂"] = {
198961,
200904,
200905,
206303,
312582,
},
["鹤"] = {
198964,
},
["头戴式战术机枪"] = {
198965,
},
["头戴式栓动机枪"] = {
198966,
},
["头戴式加固机枪"] = {
198967,
},
["便携式洒弹器"] = {
198972,
200297,
200341,
},
["火药炸弹"] = {
198973,
396307,
},
["泵动式绷带枪"] = {
198974,
200300,
},
["飞天火枪背包"] = {
198975,
199056,
199084,
200301,
},
["自动铁锤"] = {
198976,
},
["故障检测晶塔"] = {
198977,
199117,
199923,
},
["火枪鞋"] = {
198978,
},
["图格"] = {
198981,
312650,
},
["里弗斯电池"] = {
198982,
},
["里弗斯模块：故障检测模式"] = {
200159,
},
["里弗斯模块：烟火表演模式"] = {
198987,
},
["里弗斯模块：零食发放模式"] = {
198988,
},
["里弗斯模块：驾驶战斗模式"] = {
198990,
},
["土灵之力"] = {
199019,
409689,
452472,
},
["士气重挫"] = {
199023,
},
["扶危助困"] = {
199037,
199038,
},
["假死Ping"] = {
199048,
},
["致死劈砍"] = {
199050,
},
["闪电释放"] = {
199884,
199886,
},
["召唤飞行的阿帕塔"] = {
199065,
},
["邪能之面"] = {
199081,
199082,
224079,
},
["隐藏的意图 — 击杀奖励"] = {
199083,
},
["战路"] = {
199085,
199088,
},
["战争之道"] = {
199086,
},
["低沉践踏"] = {
199090,
260275,
289511,
358475,
},
["催眠之云"] = {
199092,
199101,
199141,
199143,
},
["收获水晶"] = {
199098,
237240,
237241,
},
["邪能箭"] = {
423587,
},
["击碎斧头"] = {
199102,
199169,
},
["毁灭漩涡"] = {
199107,
199121,
},
["狂乱穿刺"] = {
199108,
},
["无比痛楚"] = {
199111,
},
["丑恶腐蚀"] = {
199112,
},
["故障检测光环"] = {
199118,
199119,
},
["油尽灯枯"] = {
199120,
424981,
},
["剑盾猛攻"] = {
199127,
273444,
273445,
392533,
397843,
397844,
},
["森提内尔"] = {
199130,
},
["纯粹暗影"] = {
199131,
},
["末日恶灵/钉刺之矛对话1"] = {
199133,
},
["末日恶灵/钉刺之矛对话2"] = {
199134,
},
["末日恶灵/钉刺之矛对话3"] = {
199135,
},
["末日恶灵/钉刺之矛对话4"] = {
199136,
},
["石化诅咒/穿刺之矛对话1"] = {
199137,
},
["石化诅咒/穿刺之矛对话2"] = {
199138,
},
["石化诅咒/穿刺之矛对话3"] = {
199139,
},
["石化诅咒/穿刺之矛对话4"] = {
199140,
},
["猛烈冲锋"] = {
199146,
},
["野人"] = {
199148,
280745,
280746,
},
["贾格诺斯重击"] = {
199150,
199154,
199156,
199162,
199166,
199170,
199189,
199190,
199191,
199192,
},
["穿刺之角"] = {
199151,
},
["无常永在"] = {
199152,
},
["末日之种"] = {
199153,
},
["针刺虫群"] = {
199155,
199157,
201733,
291421,
438677,
438687,
441641,
460041,
},
["酸蚀长矛"] = {
199159,
199161,
199164,
},
["针刺虫群外观"] = {
199160,
},
["暗影白热"] = {
199163,
},
["好痒！"] = {
199168,
},
["直取敌喉"] = {
199179,
199182,
},
["Elerion Intro Conversation"] = {
199181,
},
["灵魂链接充能"] = {
199183,
},
["恐惧魔王的狡诈"] = {
199193,
},
["召唤议会/卡里杜斯"] = {
199196,
},
["炎灸"] = {
199197,
},
["情绪控制"] = {
199201,
},
["渴望战斗"] = {
199202,
199203,
200847,
},
["屠宰场"] = {
199204,
280747,
352998,
354788,
},
["血肉之影"] = {
199212,
},
["灵魂长夜"] = {
199214,
},
["地狱火召唤"] = {
199215,
},
["溺水的维库人"] = {
199217,
},
["甜美的灵魂"] = {
199220,
199221,
386620,
386621,
},
["解散泽宁"] = {
199223,
},
["解散裘碧卡"] = {
199224,
},
["General Trigger 10 (Target Self and Summons)"] = {
199228,
},
["邪能火墙"] = {
199231,
},
["Teleport: Hub 1"] = {
199236,
},
["践踏猛击"] = {
199237,
},
["恐惧魔王对话"] = {
199239,
},
["拉文凯斯鬼魂外观"] = {
199243,
},
["暴食"] = {
199246,
276000,
290705,
294187,
297896,
297897,
298424,
298428,
305915,
428750,
428751,
447412,
1306308,
},
["安全跳跃"] = {
199247,
199248,
},
["致命回响"] = {
199257,
1260229,
},
["堕入疯狂"] = {
199259,
},
["死亡之愿"] = {
199261,
331510,
},
["召唤先知维伦"] = {
199263,
},
["Attune: Start to Hub 1"] = {
199264,
},
["Attune: Hub 1 to 1-1a"] = {
199265,
},
["Attune: Hub 1 to 1-2"] = {
199266,
},
["Attune: Hub 1 to Hub 2"] = {
199267,
},
["Attune: Hub 2 to Hub 1"] = {
199268,
},
["Attune: Hub 2 to 2-2"] = {
199269,
},
["Attune: Hub 2 to 2-3"] = {
199270,
},
["Attune: 1-1a to 1-1b"] = {
199271,
},
["Attune: 1-1b to Hub 1"] = {
199272,
},
["Attune: 1-2 to Start"] = {
199273,
},
["Attune: 2-1 to Hub 2"] = {
199274,
},
["Attune: 2-2 to Hub 2"] = {
199275,
},
["Attune: 2-3 to Hub 1"] = {
199276,
},
["召唤大德鲁伊哈缪尔·符文图腾"] = {
199277,
224335,
},
["Teleport: 1-1a"] = {
199278,
},
["延绵恐惧"] = {
199281,
199282,
},
["Teleport: 1-1b"] = {
199283,
},
["Teleport: 1-2"] = {
199285,
},
["Teleport: Hub 2"] = {
199286,
},
["Teleport: 2-1"] = {
199288,
},
["调谐光束：黄"] = {
199291,
},
["调谐光束：绿"] = {
199293,
},
["调谐光束：紫"] = {
199294,
},
["传送：起点"] = {
199295,
},
["启动巨型传送门"] = {
199301,
},
["恶魔猎手滑翔状态"] = {
199303,
},
["诞下幼崽"] = {
199304,
},
["鲨鱼！"] = {
199306,
199308,
199314,
199315,
262541,
262542,
262543,
262544,
},
["指令：攻击！"] = {
199311,
},
["幼崽破壳"] = {
199313,
},
["Archive Boss Death"] = {
199317,
},
["解散评议会"] = {
199319,
},
["神圣视野"] = {
199324,
},
["无拘自由"] = {
199325,
305394,
},
["净化虚弱"] = {
199330,
236184,
},
["奴役贝什塔尔"] = {
199336,
},
["Intro Conversation 2"] = {
199353,
225432,
},
["Intro Conversation 3"] = {
199354,
225433,
},
["Stage 1 Port"] = {
199358,
225152,
},
["快速劈砍"] = {
199361,
},
["抓兔子"] = {
199363,
},
["愈合之雾"] = {
199364,
},
["迷雾笼罩"] = {
199365,
},
["织雾之道"] = {
199366,
},
["少昊的保护"] = {
199367,
},
["拉文凯斯的遗产"] = {
199368,
},
["被诅咒者的灵魂"] = {
199369,
216463,
216721,
216722,
216724,
244840,
},
["延续疗伤"] = {
199372,
},
["强效抚慰"] = {
199377,
},
["被诅咒的操纵者之魂"] = {
199378,
231100,
},
["生灵灌注"] = {
199380,
},
["召唤守护者游侠俄瑞斯忒斯"] = {
199381,
},
["激怒咆哮"] = {
199382,
203348,
1214656,
},
["魂体束缚"] = {
199384,
199391,
},
["大地咆哮"] = {
199385,
199389,
},
["送葬者变形"] = {
199386,
},
["短暂拥抱"] = {
199388,
},
["白雪尾迹"] = {
199390,
},
["Barrel Callout Convo"] = {
199392,
},
["米尔拉"] = {
199395,
},
["行进征途"] = {
199398,
},
["Portal Arrive Conversation"] = {
199399,
},
["Leaders Funeral Intro Mourning Conversation"] = {
199400,
},
["邪能熔炉"] = {
199402,
254402,
},
["Spiked Tongue Check Auras"] = {
199403,
},
["恶魔学识"] = {
199406,
223301,
226497,
},
["图鉴：致命先知之眼"] = {
199417,
},
["图鉴：迅捷晨光石"] = {
199418,
},
["图鉴：精湛暗影紫玉"] = {
199419,
},
["神圣仪式"] = {
199422,
},
["纯净心灵"] = {
199424,
210540,
},
["邪能仪祭"] = {
199426,
199438,
252496,
},
["明光"] = {
199428,
556606,
},
["High Elf Corpse RP Finished"] = {
199434,
},
["Teleport: 2-2"] = {
199436,
},
["Teleport: 2-3"] = {
199437,
},
["逆风收割者"] = {
199440,
216708,
},
["复仇之光"] = {
199441,
},
["时间冲突"] = {
199442,
},
["Jace Exit Conversation"] = {
199444,
},
["精神创伤"] = {
199445,
},
["无尽牺牲"] = {
199452,
},
["漂移穿行"] = {
199451,
},
["漂移跃迁"] = {
199453,
},
["祝福之手"] = {
199454,
},
["荣耀祝福"] = {
199455,
},
["广布圣言"] = {
199456,
},
["索迪尔的篝火助手"] = {
199459,
},
["丽丽的风筝"] = {
199463,
199464,
202474,
202475,
311877,
},
["踏风返乡"] = {
199468,
},
["飞跃转移"] = {
199470,
199474,
199551,
373946,
},
["吞噬之怒"] = {
199472,
199646,
337130,
387065,
387066,
},
["索迪尔的火葬柴堆"] = {
199473,
},
["Shoulderl Charge Cancel Aura"] = {
199478,
},
["心智联结"] = {
199484,
},
["迷雾精华"] = {
199485,
},
["编织梦境"] = {
199488,
},
["Jace Intro Conversation"] = {
199489,
},
["Launch The Demons Among Us"] = {
199491,
},
["Ping Jaina for Exit"] = {
199496,
200110,
},
["获取诸天之拳"] = {
199499,
199500,
199501,
200107,
},
["阿布尔克"] = {
224657,
},
["漂移充能"] = {
199503,
},
["强化陷阱"] = {
199518,
},
["远遁"] = {
199523,
199564,
},
["图鉴：八音石"] = {
199526,
},
["稳定瞄准"] = {
199527,
199803,
338652,
},
["兽行成群"] = {
199528,
},
["杀戮眼镜蛇"] = {
199532,
201422,
},
["开始检查高等精灵的尸体，发送事件和火焰法术"] = {
199534,
},
["十字军冲锋"] = {
199540,
248802,
249982,
},
["荣耀战马"] = {
199542,
},
["Can See Outdoor Genn"] = {
199550,
},
["Demon Attack Client Scene"] = {
199555,
225500,
225644,
226700,
226847,
},
["凶蛮打击"] = {
199556,
199557,
},
["逃脱结束"] = {
199558,
},
["召唤风筝"] = {
199559,
266200,
267038,
},
["感知不义"] = {
199561,
199566,
},
["Start Karazhan Scenario"] = {
199562,
},
["生命之雾"] = {
199563,
199565,
388548,
},
["毁灭协议"] = {
199571,
},
["缥缈之雾"] = {
199573,
388701,
},
["恶魔追猎"] = {
199585,
},
["野蛮杀戮之力"] = {
199590,
},
["岩石峭壁之力"] = {
199591,
},
["黑色风暴之力"] = {
199592,
},
["恐怖深渊之力"] = {
199593,
},
["图鉴：豹眼石"] = {
199597,
},
["Conversation: Meet Arch Druid"] = {
199599,
},
["埋藏的宝藏"] = {
199600,
},
["骷髅黑帆"] = {
199603,
},
["淡入"] = {
199613,
241195,
453970,
1301414,
},
["诸王之契"] = {
199614,
199620,
199621,
199622,
},
["淡出"] = {
199615,
222787,
244593,
260831,
356777,
470328,
474276,
1215180,
1233523,
1241818,
1310455,
},
["Assault on Mardum: Fel Spreader Fel Explosion"] = {
199617,
},
["护卫恶魔变形"] = {
199623,
199635,
199637,
199639,
222311,
},
["模块比例15%"] = {
199624,
},
["Damage Self 10%"] = {
199630,
},
["Ping Revil"] = {
199631,
199734,
},
["天神之息"] = {
199640,
199641,
199656,
214411,
325210,
325213,
},
["传说武器：玩家的选择"] = {
199653,
},
["Dummy AOE Rat Alert"] = {
199655,
},
["制造大块石头碎片"] = {
199659,
},
["玉珑的祝福"] = {
199665,
389422,
},
["战术照明"] = {
199666,
},
["邪恶短匕"] = {
199674,
},
["Tower Destroyed 2"] = {
199675,
},
["Tower Destroyed 3"] = {
199676,
224905,
},
["阿加诺斯着陆对话"] = {
199677,
},
["裂纹之灰烬使者"] = {
199684,
},
["Force Add Advert"] = {
199688,
199692,
199716,
219968,
219971,
219972,
219973,
219974,
224898,
224961,
224962,
224963,
224964,
224965,
224966,
},
["追随者：丽丽·风暴烈酒"] = {
199697,
},
["陷阱昏迷玩家"] = {
199698,
},
["Trapper Triggers Stun"] = {
199702,
},
["戒律"] = {
199704,
419835,
419839,
419852,
420561,
},
["代号是军团：邪能射线"] = {
199707,
},
["Their Numbers Are Legion: Fel Beam 001"] = {
199708,
},
["传送：龙眠神殿"] = {
199711,
},
["Artifact XP Missile Test Spell"] = {
199712,
},
["Artifact Destroy Object Test Spell"] = {
199713,
},
["Artifact Channel Test Spell"] = {
199714,
},
["熔岩武器装备被动"] = {
199715,
},
["援军首脑"] = {
199717,
},
["Move to Varian Conversation"] = {
199718,
},
["凛冬帷幕"] = {
199719,
214975,
228579,
359011,
372114,
372115,
},
["墓穴疫病"] = {
199722,
},
["生死攸关"] = {
288855,
},
["蛮横怒吼"] = {
199726,
},
["正在获取……"] = {
199728,
203480,
213015,
},
["窒息瑞维尔"] = {
199735,
},
["符文结界石"] = {
199739,
199769,
},
["谈判"] = {
199743,
},
["梦魇之缚"] = {
199752,
},
["乌萨勒斯掉落"] = {
199756,
199771,
},
["检查魔典"] = {
199759,
},
["捕获灵魂"] = {
199764,
199766,
},
["吸取灵魂基本"] = {
199781,
},
["飞往提瑞斯法林地"] = {
199782,
199793,
199794,
},
["图鉴：晨光指轮"] = {
199783,
},
["图鉴：先知指轮"] = {
199784,
},
["图鉴：漩涡指轮"] = {
199785,
},
["冰川尖刺"] = {
214325,
338488,
338493,
1292270,
1294151,
1294155,
},
["遁入翡翠梦境"] = {
199790,
199791,
200640,
206552,
206553,
},
["奥术符文"] = {
199792,
200480,
200483,
200629,
221769,
228518,
386493,
},
["我是风暴的武器"] = {
199795,
},
["防护之球"] = {
199797,
},
["能量槽"] = {
199800,
325285,
338726,
429974,
442274,
470364,
1310147,
},
["少昊的智慧之雾"] = {
199806,
199875,
199877,
199878,
199879,
199882,
},
["Ursoc's Lair: Stage 1 Conversation"] = {
199821,
},
["始终处于出鞘状态"] = {
199832,
},
["返转施法"] = {
199843,
},
["取消达尼尔"] = {
199846,
},
["强力撞击"] = {
279803,
},
["延宕狂乱"] = {
199849,
},
["萨莱因"] = {
199855,
},
["阶段转换对话1"] = {
199857,
},
["阶段转换对话2"] = {
199858,
},
["取得风暴武器"] = {
199860,
199862,
199863,
},
["头盔"] = {
199867,
246839,
266932,
},
["Warm Up For Shadow Priest Acquisition Scenario"] = {
199874,
},
["神龙之雾"] = {
199887,
199888,
},
["Ursoc's Lair: Stage 4.1 Conversation"] = {
199904,
},
["Ursoc's Lair: Stage 4.3 Conversation"] = {
199906,
},
["Ursoc's Lair: Stage 4.5 Conversation"] = {
199909,
},
["玛法里奥逃离对话1"] = {
199912,
},
["自然统御"] = {
199922,
},
["7.0 Zone Intro - Highmountain"] = {
199942,
},
["艾萨拉之眼"] = {
199944,
},
["取得乌索克之爪"] = {
199953,
199960,
},
["Conversation - Khadgar Walks Up Stairs"] = {
199955,
},
["虚空毒液"] = {
199956,
200036,
},
["布告板"] = {
199958,
199959,
},
["获得图鉴：巫术暗影紫玉吊坠"] = {
199968,
},
["获得图鉴：祝福晨光垂饰"] = {
199970,
},
["强化生命通道"] = {
199973,
199998,
},
["获得图鉴：扭曲邪魔绿晶项圈"] = {
199974,
},
["获得图鉴：诡秘暗影紫玉吊坠"] = {
199975,
},
["获得图鉴：宁静先知项链"] = {
199976,
},
["获得图鉴：复仇邪魔绿晶项圈"] = {
199977,
},
["达拉然内部虫洞"] = {
199981,
209230,
},
["获得图鉴：森林漩涡护符"] = {
199979,
},
["操纵火炮"] = {
199980,
259605,
259607,
},
["获得图鉴：无畏先知项链"] = {
199982,
},
["获得图鉴：远古漩涡护符"] = {
199983,
},
["获得图鉴：正义晨光垂饰"] = {
199984,
},
["获得图鉴：嗜血怒焰石颈链"] = {
199987,
},
["获得图鉴：冷酷怒焰石颈链"] = {
199988,
},
["停止引导"] = {
199989,
199990,
},
["图鉴：职业项链"] = {
199991,
},
["邪能炮弹"] = {
200009,
203701,
234527,
234546,
},
["传送门错误"] = {
199994,
},
["迅疾暗影"] = {
200003,
},
["传送门涌动"] = {
200005,
200104,
200353,
},
["邪能湮灭"] = {
200006,
200008,
},
["Summoned Khadgar Part 2 Conversation Selector"] = {
200013,
},
["抓住泽里法克斯"] = {
200016,
200017,
200018,
},
["Conversation - Violet Citadel Leaders"] = {
200019,
},
["Spoils Visuals"] = {
200020,
},
["召唤虫胆"] = {
200022,
},
["腐蚀痕迹"] = {
200031,
200034,
200042,
200043,
},
["召唤狱卒"] = {
200032,
200038,
200039,
202115,
209260,
},
["被囚禁"] = {
200033,
353446,
1224572,
1237836,
1237838,
1237843,
},
["取消虫胆"] = {
200044,
},
["Mobilizing for War- Abandon"] = {
200045,
},
["结界石激活"] = {
200047,
},
["天启梦魇"] = {
200067,
221062,
221063,
221068,
221267,
221268,
431587,
431588,
},
["召唤里弗斯"] = {
200246,
},
["鲜血"] = {
200079,
223175,
226514,
1245012,
1245965,
1245969,
1245971,
},
["邪恶"] = {
200080,
223193,
226516,
},
["死亡与诅咒"] = {
200094,
202243,
},
["剖取心脏"] = {
200095,
},
["猛力撕咬"] = {
200100,
},
["续魂"] = {
200101,
},
["Player Listening to Leaders"] = {
200102,
202552,
228893,
},
["流血的伤口"] = {
200103,
231999,
},
["游侠之网"] = {
200108,
206755,
},
["神秘的书"] = {
200109,
231937,
},
["传送至海滩"] = {
200112,
},
["获取诅咒之喉"] = {
200114,
200134,
200136,
200143,
201206,
},
["传送：乌索尔之巢"] = {
200590,
},
["Cosmetic - Dalaran Portal"] = {
200127,
},
["光明尾迹"] = {
200128,
},
["召唤地狱火守护者"] = {
200129,
},
["Sound Test Object Spell"] = {
200137,
},
["Grizzly Hills: Lea Arrival Conversation"] = {
200147,
},
["图鉴：嵌宝开锁器"] = {
200151,
},
["诅咒之喉"] = {
205138,
},
["Debris Falls 01"] = {
200169,
203006,
},
["Debris Falls 02"] = {
200173,
},
["邪刃豹"] = {
200175,
200176,
},
["溃烂割裂"] = {
440084,
},
["神圣化身"] = {
1272478,
1272489,
},
["Assign Credit, Despawn Target"] = {
200184,
},
["梦魇箭"] = {
204808,
},
["杜隆塔尔区域光环"] = {
200187,
},
["梦魇脓液"] = {
200190,
200191,
212854,
222027,
},
["召唤信使"] = {
200197,
},
["谴罚"] = {
200199,
},
["自动铁锤模式"] = {
200204,
200205,
},
["[DNT] Pearl Throw"] = {
200207,
},
["守护天使"] = {
200209,
345108,
440151,
},
["故障检测模式"] = {
200210,
200211,
414476,
},
["烟火表演模式"] = {
200212,
200214,
},
["零食发放模式"] = {
200215,
200216,
},
["华丽模式"] = {
200217,
200218,
},
["驾驶战斗模式"] = {
200219,
200220,
203465,
203466,
},
["虫洞发生器模式"] = {
200221,
200222,
414477,
},
["热砧模式"] = {
200223,
200225,
},
["战争的召唤"] = {
200226,
},
["缠绕之网"] = {
200230,
200251,
200288,
248592,
},
["Monkey Test Visual - Primal Rage"] = {
200236,
},
["弱肉强食"] = {
214229,
},
["Monkey Test Visual - Bubble Shield"] = {
200240,
},
["Monkey Test Visual - Electrocute"] = {
200241,
},
["斯利文男爵召唤恶魔卫士"] = {
200245,
},
["失控的火焰"] = {
200249,
200250,
},
["\"Learn the Fate of the Horde\" Credit"] = {
200252,
200253,
},
["接受邪刃豹的礼物"] = {
200255,
},
["追猎者"] = {
200258,
},
["即将推出"] = {
200259,
205599,
205623,
205624,
264186,
265949,
268044,
270559,
271464,
275459,
279622,
319674,
322117,
432645,
1259001,
1264258,
},
["获取萨斯多拉"] = {
200262,
200264,
200267,
200269,
},
["炮台引导光环"] = {
200266,
203193,
},
["把贾布尔装到箱子里"] = {
200270,
},
["解缠"] = {
200272,
233673,
},
["懦弱"] = {
200273,
208287,
},
["解缠效果"] = {
200277,
233674,
},
["Ping Khadgar for Exit"] = {
200278,
},
["邮寄贾布尔"] = {
200280,
},
["调谐：开始终章"] = {
200281,
},
["增长妄想"] = {
200289,
},
["深化痛苦"] = {
200290,
},
["利刃之舞"] = {
200291,
200325,
235823,
235824,
241064,
241065,
},
["灵巧触摸"] = {
200293,
},
["持续痛苦"] = {
200295,
},
["驱除黑暗"] = {
200296,
},
["白银之手的祝福"] = {
200298,
221653,
221654,
},
["白银之手骑士"] = {
200302,
211422,
218735,
218736,
218737,
},
["变形治愈"] = {
200308,
236245,
236248,
236303,
236310,
236311,
236312,
},
["光明圣殿骑士"] = {
200311,
},
["Portal-Spawned Demon Visual"] = {
200312,
},
["震击治疗"] = {
200315,
},
["舍生取义"] = {
200316,
},
["熔火焦皮"] = {
200318,
},
["专注治疗"] = {
200326,
},
["传送师的陷阱"] = {
200330,
296202,
296204,
301204,
301209,
},
["猎豹潜踪"] = {
200334,
},
["始终处于出鞘状态，仅限右手"] = {
200336,
},
["_Boost 2.0 - Despawn All"] = {
200337,
},
["水晶尖刺"] = {
200571,
394037,
},
["强化恶魔增效"] = {
200339,
},
["恶魔韧性"] = {
200340,
1266307,
},
["商店里的Jabrul"] = {
200346,
},
["邪恶突袭"] = {
200348,
},
["诱发性妄想"] = {
200359,
},
["向上旋转"] = {
200360,
},
["向下旋转"] = {
200361,
},
["向左旋转"] = {
200362,
},
["向右旋转"] = {
200363,
},
["退出珠宝切割装置"] = {
200365,
},
["水晶屏障"] = {
200367,
},
["地震视角摇晃10秒"] = {
200368,
208447,
227997,
},
["地狱之力"] = {
200372,
},
["守备官"] = {
200373,
200376,
},
["Fight Banter Conversation 01"] = {
200375,
},
["Tracking Quest - W1 - Intro to Illidari Complete"] = {
200377,
228347,
},
["Fight Banter Conversation 02"] = {
200380,
},
["欣欣向荣"] = {
200383,
},
["小鬼之雨"] = {
200398,
},
["强化鬃毛"] = {
200395,
393618,
},
["乌索尔的坚韧"] = {
200399,
280013,
280161,
280165,
393611,
},
["荒野血肉"] = {
200400,
},
["固执"] = {
200401,
},
["永恒之春"] = {
200402,
},
["清空商人记录"] = {
200403,
},
["圣光守御"] = {
200407,
},
["图鉴：珠宝争霸"] = {
200410,
},
["塑造本能"] = {
200415,
},
["图腾涌动"] = {
200416,
},
["召唤小精灵载具"] = {
200427,
},
["提尔的保护"] = {
200430,
211210,
},
["Oculeth Talking Head 01"] = {
200432,
},
["枭兽赠礼"] = {
200433,
},
["野蛮践踏"] = {
200436,
200437,
203916,
203917,
203968,
203971,
204562,
204563,
220959,
220961,
240627,
247106,
1258288,
},
["邪恶撕咬"] = {
200440,
388962,
1251537,
1282244,
},
["腐蚀折磨"] = {
200448,
},
["奥术能量 "] = {
200449,
225396,
225409,
229209,
},
["正中熊抱"] = {
200450,
},
["法术石"] = {
200451,
212225,
},
["抓捕野兔"] = {
200457,
},
["Test Force Cast (JAK)"] = {
200458,
},
["大首领着陆"] = {
200460,
},
["邪能爆裂"] = {
226717,
239573,
1216839,
1253497,
},
["音波增幅器"] = {
210413,
210437,
210624,
225005,
225006,
},
["反向施法"] = {
200467,
},
["重新校准"] = {
200468,
200469,
300759,
},
["白银之手的力量"] = {
200474,
219853,
},
["模块比例25%"] = {
200477,
220520,
},
["模块比例50%"] = {
200478,
247070,
},
["旭日再升"] = {
200482,
278074,
},
["在这里等待"] = {
200484,
200593,
},
["制作仿制的致命深海琥珀"] = {
200485,
},
["制作仿制的迅捷阿苏奈特黄晶"] = {
200486,
},
["制作仿制的精湛女王欧泊"] = {
200487,
},
["恐惧疯犬"] = {
200489,
},
["强化混乱之箭"] = {
200501,
456951,
},
["痛苦的灵魂"] = {
213897,
213898,
216961,
},
["Oculeth Talking Head 02"] = {
200505,
},
["Conversation: Kipp's Story"] = {
200508,
},
["血腥之爪"] = {
200515,
214995,
296261,
296263,
385737,
},
["离子炮"] = {
200520,
},
["地狱火战斧"] = {
200525,
},
["Conversation: Kobold Guards"] = {
200534,
},
["奉上镰刀"] = {
200537,
},
["血迹"] = {
200539,
200553,
223426,
223520,
267231,
317935,
1284567,
},
["刺杀瓦洛恩"] = {
200543,
},
["浩劫灾祸"] = {
200548,
},
["激活道标"] = {
200547,
200556,
229400,
307953,
326598,
326600,
326612,
413901,
},
["瓦洛恩死亡"] = {
200558,
},
["醒来"] = {
200566,
203824,
226072,
235595,
},
["新月燃烧"] = {
200567,
},
["召唤飞行生物"] = {
200569,
},
["Oculeth Talking Head 03"] = {
200583,
},
["Teleport: Start (From Drift)"] = {
200584,
},
["打开邪能传送门"] = {
200597,
},
["邪能传送门"] = {
200599,
},
["Oculeth Talking Head 04"] = {
200601,
},
["Oculeth Talking Head 05"] = {
200602,
},
["Oculeth Talking Head 06"] = {
200606,
},
["Oculeth Talking Head 07"] = {
200607,
},
["狂乱割裂"] = {
200620,
357827,
},
["凶恶撕咬"] = {
200626,
},
["强化邪能"] = {
200627,
200634,
},
["吸引萤火虫"] = {
200628,
},
["挫志尖叫"] = {
200630,
200631,
},
["岩浆雕刻"] = {
200637,
200641,
},
["罂粟芬芳"] = {
200645,
},
["邪恶畸变"] = {
201934,
222372,
},
["Assault on Mardum: Destroying Fel Spreader 02"] = {
200649,
},
["Adam's Hunter's Mark Aura Random"] = {
200650,
},
["提尔的拯救"] = {
200653,
},
["星辰之雨"] = {
278118,
278121,
417790,
417793,
424617,
424680,
440440,
},
["黏滑喷吐"] = {
200661,
},
["蜘蛛形态"] = {
200666,
210326,
226020,
},
["水晶迸裂"] = {
200672,
227168,
},
["Turn Cancels Bug"] = {
200676,
},
["Cosmetic - Random 7XP Fel Ground Crack A01 or A02 [scale x0.50]"] = {
200681,
},
["破碎残影"] = {
200689,
200691,
200692,
200696,
200701,
200702,
},
["虚空脚步"] = {
200718,
236993,
236994,
},
["星落如雨"] = {
200726,
},
["Boost 2.0 [Mage|Frost] - Advanced Combat A - Watcher"] = {
200727,
},
["蒙祖拉的印记"] = {
200730,
},
["召唤蒙祖拉的猎手"] = {
200731,
},
["刺激弥散"] = {
200733,
},
["Glide (TEST)"] = {
200734,
},
["选择专精"] = {
200736,
},
["Glide (TEST, FOTF)"] = {
200737,
},
["启用专精"] = {
200749,
218386,
300166,
},
["Hidden No More: Eye Beam 01 [Female]"] = {
200754,
},
["暴躁的爪牙"] = {
200756,
},
["幽暗之刃"] = {
246332,
},
["抚慰之黯"] = {
200759,
393970,
393971,
},
["大地根须"] = {
200760,
},
["邪恶授粉"] = {
200764,
},
["挑战奥丁"] = {
200765,
227299,
},
["推进冲锋"] = {
200768,
200769,
200770,
200771,
},
["夜之子魔刃"] = {
200777,
},
["延伸技巧"] = {
200780,
},
["“饮用”古代药水"] = {
200784,
},
["僵尸化"] = {
200787,
202888,
413830,
},
["奥术激活"] = {
200790,
229818,
},
["Mount Gilnean Gryphon (Tess)"] = {
200791,
},
["夜之子法杖"] = {
200794,
},
["夜之子盾牌"] = {
200796,
},
["飞往迷踪岛"] = {
200799,
217818,
217819,
217820,
},
["木化"] = {
200807,
},
["Cata Timewalking Marker"] = {
200811,
},
["腐烂之土"] = {
200817,
},
["双生月火"] = {
372567,
},
["藤蔓抓握"] = {
200826,
},
["Convo - Marksman - Orestes Dies"] = {
200832,
},
["Weeping Angel Area Trigger"] = {
200835,
254191,
},
["Weeping Angel Effect"] = {
200837,
},
["喂食蜥蜴"] = {
200842,
201383,
},
["Boost 2.0 [Mage|Fire] - Advanced Combat B - Use Hot Streak Timer"] = {
200843,
},
["Boost 2.0 [Mage|Frost] - Advanced Combat B - Watcher"] = {
200844,
},
["瓦拉加尔之怒"] = {
241269,
},
["俄瑞斯忒斯·托维斯"] = {
200848,
},
["愤与怒"] = {
200849,
386045,
392936,
392937,
},
["抗性毛皮"] = {
200850,
200940,
200941,
200942,
200943,
200944,
200945,
},
["沉睡者之怒"] = {
200851,
},
["血污毛皮"] = {
200854,
201671,
1307881,
},
["梦魇之拥"] = {
200855,
},
["不羁怒火"] = {
200856,
231854,
231881,
231896,
247403,
},
["战争疤痕"] = {
200857,
200954,
},
["血腥疯狂"] = {
200859,
273423,
273428,
393950,
393951,
1254689,
1254690,
1254691,
},
["无匹之力"] = {
200860,
200977,
},
["狂怒斗士"] = {
200861,
},
["控制台超载"] = {
200862,
},
["感受死亡"] = {
200863,
200979,
},
["召唤欧库勒斯守护者"] = {
200864,
},
["维持召唤：欧库勒斯守护者"] = {
200865,
},
["套圈"] = {
200889,
200892,
},
["Deathstone Visual"] = {
200867,
},
["精通三道"] = {
200868,
},
["海拉之怒"] = {
200870,
200980,
},
["混沌专注"] = {
200871,
200876,
383485,
383486,
},
["奥丁的勇士"] = {
200872,
200986,
},
["奥丁之火"] = {
200874,
},
["主宰"] = {
200875,
201009,
280731,
383290,
383292,
393967,
393968,
1224814,
1233492,
1281364,
1281365,
},
["幻象联结"] = {
200887,
},
["恶魔猎手飞翼"] = {
200888,
},
["召唤杰斯·织暗"] = {
200891,
},
["Night Elf Statue Area Trigger"] = {
200915,
},
["Night Elf Statue Effect"] = {
200917,
},
["邪能护盾爆炸"] = {
200919,
205080,
},
["曙光"] = {
200920,
},
["抑制圣光"] = {
200923,
},
["Send Event - Orestes Begin Death RP"] = {
200927,
},
["夏至"] = {
200928,
},
["混乱挥砍"] = {
200930,
222623,
},
["高天狂风"] = {
200931,
},
["死亡之石"] = {
200932,
},
["制造宝石"] = {
200934,
212125,
212134,
212137,
398430,
},
["尖刺壁垒"] = {
200936,
200938,
200939,
200950,
},
["驻留追随者：丽丽"] = {
200955,
},
["风暴降生"] = {
232341,
},
["治愈雕像"] = {
200964,
200965,
},
["召唤：多利安"] = {
200973,
},
["Valendrel death touch trigger"] = {
200982,
},
["欧库勒斯攻击泰温"] = {
200983,
},
["科斯拉佐的爆炸之眼"] = {
200987,
200998,
200999,
},
["Treasure Goblin Visual"] = {
200989,
},
["周期强化"] = {
200991,
},
["幽绿之眼"] = {
200995,
},
["群星之触"] = {
200997,
},
["Cataclysm Timewalking Marker"] = {
201001,
},
["熔锤与你同在！"] = {
201002,
201004,
201005,
},
["Cancel Aura: Oculeth Maintain Summon"] = {
201017,
},
["科斯拉佐的渗透之眼"] = {
201035,
},
["奥能贯注"] = {
201053,
201059,
},
["泰温攻击欧库勒斯"] = {
201054,
},
["Oculeth's Bolt (Dest)"] = {
201056,
},
["泰温战斗转换"] = {
201058,
},
["狂暴药水"] = {
201061,
},
["大吃一惊！"] = {
201062,
},
["躁动"] = {
201063,
201064,
},
["Lightforged Battery Cleanup"] = {
201069,
},
["戈博格的闪光宝贝"] = {
201323,
},
["毒蛇猎手"] = {
201078,
},
["莫克纳萨的作战技巧"] = {
201082,
},
["加入宴会"] = {
201087,
},
["被奴役"] = {
201089,
204831,
211680,
222424,
268192,
299156,
303622,
323961,
},
["摧毁稳定器"] = {
201112,
},
["恶魔蛛后：接受任务"] = {
201114,
},
["Orders For Your Captains: Quest Accept"] = {
201115,
},
["Ping Lili"] = {
201116,
},
["暴怒的风暴元素"] = {
224866,
224868,
227804,
},
["根须爆裂"] = {
201123,
201129,
201145,
},
["Explosion Ping 02"] = {
201130,
},
["泰温死亡"] = {
201131,
},
["Ping Legion Portal"] = {
201137,
201144,
206348,
206349,
},
["体有余寒"] = {
201142,
},
["Thwen Encounter Teleport Out"] = {
201156,
},
["追随者：露露贝拉·菲兹班"] = {
207253,
},
["召唤大师"] = {
201169,
204551,
212628,
1240189,
},
["孽生妖花"] = {
201180,
201181,
201182,
201183,
},
["溃蚀绽放"] = {
201185,
},
["召唤钳鱼"] = {
201187,
},
["双魂并立"] = {
201190,
},
["背负欧库勒斯"] = {
201194,
201195,
225473,
},
["达拉然传送"] = {
201197,
},
["无影步"] = {
201198,
201201,
388809,
1261543,
},
["精钢陷阱专家"] = {
201199,
},
["带上欧库勒斯"] = {
201200,
},
["Order Hall Transition"] = {
201205,
205574,
},
["拉文霍德信使"] = {
201208,
},
["召唤雷铸者"] = {
201209,
201221,
},
["不斩来使"] = {
201212,
},
["召唤雷铸毁灭者"] = {
201215,
},
["冬眠生长"] = {
201216,
},
["粉碎爪击"] = {
201219,
314618,
316598,
427670,
455543,
472544,
},
["鲜血突袭"] = {
201226,
201229,
201231,
436209,
},
["打开……"] = {
201228,
210480,
},
["冬眠生长计时"] = {
201230,
},
["旋风回旋踢"] = {
229843,
},
["传递信息"] = {
201234,
323382,
},
["自然之赐"] = {
424997,
425397,
426983,
426984,
426985,
},
["源质松鼠炸弹"] = {
201240,
201241,
201243,
},
["古代暗夜精灵头盔"] = {
201244,
},
["蛮兵猛击"] = {
201249,
201873,
},
["牢笼爆破"] = {
201252,
210482,
},
["密封的信函"] = {
201264,
214082,
},
["塌缩之影"] = {
303517,
},
["被束缚的愤怒卫士"] = {
201258,
},
["被束缚的恶魔卫士"] = {
201260,
},
["被束缚的邪能领主"] = {
201262,
},
["正在拆除……"] = {
201265,
320140,
1257119,
1264640,
1264642,
},
["邪能喷吐"] = {
213595,
213596,
213597,
213599,
230063,
230065,
},
["鲜血炸弹"] = {
201272,
254153,
1302085,
1308982,
},
["被破坏的信"] = {
201275,
201292,
},
["不让一个骑士掉队"] = {
201277,
},
["岩角鹿"] = {
201284,
},
["洞穴咆哮"] = {
201289,
},
["破雾炮弹"] = {
201294,
},
["召唤尖啸魔蝠"] = {
201296,
},
["炸弹松鼠炸弹"] = {
201302,
201305,
201311,
201313,
201443,
},
["深渊的嗥叫"] = {
201309,
},
["变形：山地徘徊者"] = {
201316,
},
["加入队伍"] = {
201317,
207411,
207770,
210283,
212162,
212218,
235937,
235938,
235939,
},
["Boss Reveal Scene: Shadow Priest"] = {
201321,
},
["启动秘门"] = {
201324,
209893,
},
["Permanent Feign Death (Spawn, Untrackable, No Stun)"] = {
201326,
},
["折魔加成增益"] = {
201327,
},
["奇袭"] = {
201345,
223582,
226392,
436867,
436870,
436963,
436971,
440650,
442573,
1248339,
1249943,
1302558,
},
["战斗"] = {
201346,
212700,
212702,
223586,
226393,
227005,
227006,
319729,
335780,
336014,
336015,
336016,
361280,
1228173,
1228195,
1228233,
1310134,
},
["丰盛大餐"] = {
462857,
1232247,
},
["鸡群火箭"] = {
201356,
201384,
201385,
201386,
},
["双截龙"] = {
201357,
},
["夜之子传送门"] = {
201358,
210559,
},
["变形：岩角鹿"] = {
201366,
},
["变形：蓟鬃熊"] = {
201367,
},
["神圣审判"] = {
201378,
253806,
},
["瑟银火箭鸡"] = {
201392,
201393,
},
["Summon Niskara Portal Visual"] = {
201398,
},
["恐惧炼狱"] = {
201399,
},
["放开欧库勒斯"] = {
201412,
},
["纯洁壁垒"] = {
202052,
},
["原型X"] = {
201415,
},
["过剩能量"] = {
1292280,
1297959,
1297965,
},
["哭泣的天使放弃"] = {
201417,
},
["灵魂之镰"] = {
201424,
},
["恶魔撕裂"] = {
201429,
},
["过载的源质松鼠炸弹"] = {
201432,
201433,
},
["过载！"] = {
201434,
201436,
210538,
215428,
387977,
1300222,
},
["分割围栏"] = {
201437,
},
["强化瑟银火箭鸡"] = {
201438,
201439,
},
["瑟银板"] = {
201441,
},
["欧库勒斯饥饿状态"] = {
201446,
},
["喂食欧库勒斯"] = {
201448,
201449,
1270658,
},
["强化欧库勒斯"] = {
201450,
},
["怒意掌控"] = {
201454,
},
["致命混沌"] = {
201455,
320413,
},
["混沌视觉"] = {
201456,
},
["锋锐战刃"] = {
201457,
},
["伊利达雷的知识"] = {
201459,
389696,
},
["魔性释放"] = {
201460,
},
["海盗的欢呼"] = {
201462,
},
["欺诈者的狂怒"] = {
201463,
202120,
},
["伊利达雷之怒"] = {
201467,
201627,
201628,
201789,
202796,
202799,
202809,
218924,
218925,
218926,
},
["灵魂飨宴"] = {
201468,
},
["恶魔之速"] = {
201469,
},
["心中的恶魔"] = {
201471,
202387,
202388,
337549,
337550,
},
["伊利达雷之愤"] = {
201472,
217060,
217070,
226948,
},
["欺诈者的痛苦"] = {
201473,
},
["启航"] = {
201474,
201475,
202180,
206911,
206917,
},
["寄生占据"] = {
201486,
337253,
337255,
},
["米尔菲丝的盛怒"] = {
208114,
},
["再度凝结"] = {
201495,
202265,
},
["Wisp Area Trigger"] = {
201509,
},
["Wisp Effect"] = {
201510,
},
["湮灭突袭"] = {
201519,
},
["兽穴之母"] = {
201522,
236180,
236181,
},
["凝结的呕吐物"] = {
201569,
201571,
201592,
201624,
},
["Set Health 25% with Death Anim (Spawn)"] = {
201570,
},
["米尔菲丝的暴怒"] = {
201572,
},
["Cosmetic Aura - Warglaive Visual"] = {
201578,
},
["奥术腐化"] = {
201579,
},
["超级微缩涡轮射线"] = {
201581,
},
["结构图：自动铁锤"] = {
201584,
},
["结构图：头戴式机枪"] = {
201585,
},
["结构图：便携式洒弹器"] = {
201587,
},
["结构图：火药炸弹"] = {
201588,
},
["结构图：里弗斯电池"] = {
201590,
},
["结构图：里弗斯模块：修理模式"] = {
201593,
},
["结构图：音波增幅器"] = {
201596,
},
["Kill Credit: Pathfinder Linny"] = {
201601,
},
["结构图：达拉然内部虫洞发生器"] = {
201602,
},
["结构图：泵动式绷带枪"] = {
201603,
},
["兽穴之母目标效果"] = {
201604,
},
["结构图：里弗斯模块：烟火表演模式"] = {
201605,
},
["结构图：火枪鞋"] = {
201606,
},
["结构图：飞天火枪背包"] = {
201607,
},
["结构图：故障检测晶塔"] = {
201608,
},
["结构图：更好的头戴式机枪"] = {
201611,
},
["结构图：图格"] = {
201612,
},
["结构图：里弗斯模块：故障检测模式"] = {
201613,
},
["结构图：里弗斯模块：驾驶战斗模式"] = {
201614,
},
["结构图：布林顿电路设计教程"] = {
201615,
},
["结构图：里弗斯模块：华丽模式"] = {
201616,
},
["搜索尸体"] = {
201621,
224870,
224876,
224883,
312269,
},
["破坏月之守卫徽记"] = {
201630,
},
["雪地"] = {
201649,
1259783,
},
["Manafiend Periodic Trigger"] = {
201667,
},
["出售蜗牛"] = {
201682,
},
["食肉蜗牛"] = {
201687,
201688,
201689,
},
["投掷蜗牛壳"] = {
201691,
},
["军团炼金"] = {
201697,
},
["军团附魔"] = {
201698,
264471,
264472,
},
["军团锻造"] = {
201699,
263010,
264446,
264447,
},
["军团工程学"] = {
201700,
264490,
264491,
},
["军团急救"] = {
201701,
},
["军团铭文"] = {
201703,
264506,
264507,
},
["军团珠宝加工"] = {
201704,
264546,
264547,
},
["军团制皮"] = {
201705,
264590,
264591,
},
["军团裁缝"] = {
201708,
264628,
264629,
},
["军团厨师"] = {
201710,
},
["学院的钥匙"] = {
201711,
},
["出售蘑菇"] = {
201713,
},
["真好吃！"] = {
201715,
},
["爆裂软泥"] = {
201949,
320113,
320115,
334579,
341593,
341595,
343999,
344000,
},
["召唤月落嗜魔者"] = {
201717,
227375,
},
["治疗青翠守卫者"] = {
201718,
},
["海底探索装置"] = {
201720,
},
["毒素免疫"] = {
201723,
},
["团队治疗"] = {
201725,
},
["卡兹格罗斯之锤激活"] = {
201727,
},
["艾露恩之泪激活"] = {
201728,
},
["阿格拉玛之盾激活"] = {
201730,
},
["高戈奈斯潮汐之石激活"] = {
201731,
},
["飓风怒吼"] = {
201736,
},
["灵魂陷阱"] = {
201737,
244322,
244323,
1287156,
1292905,
1293042,
1293100,
1293104,
},
["呕骨仪式"] = {
201743,
201744,
},
["武器范围"] = {
201746,
},
["引导利刃"] = {
201750,
},
["催眠蘑菇"] = {
201755,
},
["集骨者"] = {
201768,
},
["隔山打牛"] = {
201769,
},
["获取利剑"] = {
201775,
201776,
201777,
201778,
204771,
206357,
206360,
},
["黑暗帝国之刃"] = {
205774,
},
["蘑菇！"] = {
201781,
201782,
},
["入侵警报！"] = {
201785,
201786,
282974,
},
["重拳出击"] = {
201787,
205003,
232054,
},
["亡灵舰长伊丽扎出场"] = {
201794,
},
["海巨人趾甲"] = {
202047,
},
["腐烂的鱼骨"] = {
202082,
},
["恶臭海蜗牛"] = {
202078,
},
["袋中的骷髅"] = {
201840,
201843,
},
["快速繁育"] = {
201844,
},
["Spawn Fake Artifact"] = {
201849,
},
["杀虫剂"] = {
204482,
},
["Demon Lord Despawn"] = {
201855,
},
["血帆轰炸"] = {
201856,
201871,
201906,
201907,
},
["黑暗之魂"] = {
201862,
},
["虫群的召唤"] = {
201863,
201866,
201868,
438249,
},
["诅咒意志"] = {
201870,
},
["潮汐之势"] = {
201874,
201876,
},
["诅咒女王鱼钓鱼术"] = {
201880,
201921,
201927,
},
["藓鳃鲈鱼钓鱼术"] = {
201881,
201922,
201928,
},
["至高岭鲑鱼钓鱼术"] = {
201882,
201923,
201929,
},
["风暴鳐鱼钓鱼术"] = {
201883,
201924,
201930,
},
["符鳞锦鲤钓鱼术"] = {
201884,
201925,
201931,
},
["黑梭鱼钓鱼术"] = {
201887,
201926,
201932,
},
["暗影诱饵形态"] = {
201888,
},
["暗流"] = {
201891,
216426,
216438,
363768,
363769,
363770,
382194,
383235,
},
["咸水引导"] = {
201893,
},
["海藻孢子"] = {
201895,
},
["深渊的呼唤"] = {
201896,
266494,
270186,
270483,
271028,
278313,
369605,
},
["嘎！"] = {
201903,
419940,
420409,
424323,
1257209,
},
["黑暗汲取"] = {
245442,
},
["黑暗汲取 2"] = {
201905,
},
["蜥蜴医师"] = {
201936,
},
["蜥蜴肉"] = {
201937,
},
["保护者咆哮"] = {
201940,
},
["祝下次好运"] = {
201943,
},
["表面张力"] = {
201944,
216441,
},
["鲜血垂钓"] = {
201945,
},
["诱饵大师"] = {
201946,
},
["安详垂钓"] = {
201952,
216425,
},
["重新激活"] = {
210836,
210841,
237220,
241313,
311031,
311032,
384045,
397702,
1235818,
1240165,
},
["头戴式机枪护目镜"] = {
201979,
},
["装满软泥的罐子"] = {
201980,
201999,
},
["被污染 "] = {
201988,
291579,
296544,
311260,
312497,
312499,
312500,
},
["死亡苍白"] = {
201995,
245255,
},
["被诅咒者的礼物"] = {
201997,
201998,
},
["溃面激怒 VO"] = {
202000,
},
["腐化之手"] = {
202001,
},
["蜘蛛幼崽"] = {
202008,
202009,
202010,
},
["Cosmetic - Holy Wards"] = {
202014,
202015,
},
["掠食者"] = {
202021,
260257,
449864,
},
["野蛮挥砍"] = {
202028,
218613,
236973,
274252,
283720,
292625,
1257723,
},
["Send Event & Cancel Aura"] = {
202029,
},
["钓鱼技能"] = {
202030,
},
["剑齿利刃"] = {
202031,
391722,
},
["锯齿创伤"] = {
202032,
217157,
231998,
311122,
313674,
1265044,
},
["生命值设为10%"] = {
202035,
},
["Halls of Valor Scenario Start Conversation"] = {
202036,
},
["摧毁书卷"] = {
202038,
},
["兽群守护者"] = {
202043,
378986,
378987,
395336,
},
["召唤牧师信使"] = {
202051,
226409,
226412,
},
["Cosmetic - Holy Precast and Holy Flash Cast"] = {
202053,
},
["鱼人的祝福"] = {
202056,
},
["月神的守护"] = {
202060,
273609,
},
["白骨武器"] = {
202061,
255265,
},
["破坏军团传送门"] = {
202064,
221472,
224094,
224095,
224096,
233170,
},
["蓟叶林精的祝福"] = {
202067,
},
["孕育蛛卵"] = {
202069,
},
["深度撕裂"] = {
202070,
},
["透骨打击"] = {
202071,
},
["胫骨"] = {
202072,
208140,
},
["暴怒裂伤"] = {
202076,
202085,
},
["洛拉希尔德鲁伊"] = {
202091,
},
["伪装02"] = {
202096,
},
["投掷白骨"] = {
202104,
},
["私家陈酿"] = {
202107,
},
["在提瑞斯法召唤法奥"] = {
202109,
202112,
},
["邪能撕裂"] = {
202111,
202114,
216950,
},
["墨菲斯托斯 1"] = {
202116,
},
["墨菲斯托斯 2"] = {
202117,
},
["墨菲斯托斯 3"] = {
202118,
},
["巴斯提拉克斯 4"] = {
202119,
},
["催眠之云充能"] = {
202121,
},
["热酿"] = {
202126,
410346,
410364,
},
["割裂灵魂"] = {
202128,
202177,
232706,
},
["卓格伪装"] = {
202129,
},
["饥饿的苍蝇"] = {
202130,
202132,
},
["恐惧变身"] = {
220841,
},
["沉默咒符"] = {
202137,
204490,
207682,
208709,
320417,
389809,
},
["锁链咒符"] = {
202138,
204843,
207665,
208673,
208674,
389807,
1214200,
1223592,
1223599,
1223621,
1223624,
1223637,
1223639,
1240890,
1240891,
1240897,
1240900,
1241210,
1245529,
},
["悲苦咒符"] = {
202140,
207684,
207685,
208714,
389813,
1223443,
1223451,
1223452,
},
["融化冰柱"] = {
202141,
},
["Trigger: Mal'kess Killed"] = {
202144,
},
["空能量 [DNT]"] = {
202146,
205270,
205283,
},
["夜之子的优雅"] = {
202148,
},
["Hymdall Defeated Conversation"] = {
202152,
},
["充入邪能"] = {
202154,
},
["腾跃步伐"] = {
202163,
202164,
},
["胜利在望"] = {
202166,
202168,
283429,
296920,
458055,
1217880,
1235382,
},
["热量吸收"] = {
202169,
},
["Legion Invasion (Small) Criteria Spell"] = {
202170,
},
["Cancel Legion Invasion (Small) Criteria Spell"] = {
202172,
},
["歌利亚的克星"] = {
202173,
202323,
},
["Reset Invasion Quests (Small)"] = {
202176,
},
["天启顺劈"] = {
202179,
},
["巨人杀手之矛"] = {
202187,
202189,
202190,
202191,
202194,
202201,
203117,
},
["偏转冥想"] = {
202200,
202248,
},
["猎人召唤蜥蜴"] = {
202203,
},
["恐惧炮轰"] = {
202211,
202215,
},
["Cosmetic - Purple Cat Mark State (5.00)"] = {
202212,
},
["Players Cast VO Spell"] = {
202213,
},
["天穹"] = {
202216,
207069,
},
["颚骨打击"] = {
202217,
221380,
450718,
},
["托里尔变形"] = {
202221,
},
["纠缠利爪"] = {
202226,
},
["金牌竞赛蜗牛"] = {
202241,
},
["活血"] = {
202251,
},
["巨人杀手之怒"] = {
202258,
},
["跃迁之匕"] = {
202260,
},
["星辰尾迹"] = {
202263,
},
["烈焰之息"] = {
202272,
},
["移除卡尔德的光环"] = {
202276,
},
["小精灵尾迹"] = {
202279,
},
["发送事件"] = {
202280,
207467,
207568,
207570,
210527,
210530,
212651,
214745,
214943,
215091,
291780,
292497,
298560,
307045,
307522,
307921,
315816,
333592,
333665,
349639,
},
["召唤艾纳尔"] = {
202281,
202549,
},
["移除艾纳尔的光环"] = {
202282,
},
["一杯蜜酒"] = {
202284,
202285,
202287,
202298,
},
["Brewmaster Staff Sheathing Passive"] = {
202286,
},
["狂暴复兴"] = {
202288,
202289,
},
["坚定"] = {
202297,
254250,
276989,
288021,
431885,
},
["利刃之羽"] = {
202302,
},
["潜伏猎手"] = {
202306,
202309,
227585,
},
["军团囚徒"] = {
202308,
},
["冰冻羽毛"] = {
202313,
},
["战斗狂热"] = {
202316,
316045,
1246780,
1295735,
},
["传送：牧师职业大厅"] = {
202324,
},
["米尔豪斯的娱乐"] = {
202329,
},
["Larry Test"] = {
202334,
202336,
235545,
},
["醉上加醉"] = {
202335,
202346,
},
["地底暗刺"] = {
202337,
},
["星辰领主"] = {
202345,
},
["星辰耀斑"] = {
366653,
1223418,
},
["烹饪研究 - 精瘦腿肉"] = {
202349,
},
["晶化苦痛"] = {
202358,
},
["远古祝福"] = {
206492,
206498,
352105,
352106,
352107,
},
["浅墓"] = {
202363,
},
["取消奥丁的祝福"] = {
202366,
225585,
},
["蛮牛踢"] = {
202370,
202372,
227996,
},
["召唤潜行者"] = {
202373,
202374,
202375,
202376,
202377,
202378,
202379,
202380,
397586,
397587,
},
["月之暗面"] = {
202384,
213062,
213063,
227688,
227689,
227690,
227691,
227692,
234668,
239306,
239307,
},
["吾乃迷雾之杖神龙"] = {
202385,
},
["黄昏之辉"] = {
202386,
310741,
},
["十字军之火"] = {
202390,
},
["破坏枷锁"] = {
202391,
},
["布兰多夫的鼓舞"] = {
202393,
},
["烹饪研究 - 野稚蛋"] = {
202395,
},
["烹饪研究 - 大块异香肋排"] = {
202396,
},
["烹饪研究 - 肥美熊肉排"] = {
202397,
},
["烹饪研究 - 魔力之血"] = {
202398,
},
["烹饪研究 - 诅咒女王鱼"] = {
202399,
},
["烹饪研究 - 藓鳃鲈鱼"] = {
202400,
},
["烹饪研究 - 至高岭鲑鱼"] = {
202401,
},
["烹饪研究 - 风暴鳐鱼"] = {
202402,
},
["烹饪研究 - 符鳞锦鲤"] = {
202403,
},
["烹饪研究 - 黑梭鱼"] = {
202404,
},
["烹饪研究 - 厚切培根"] = {
202405,
},
["前往薄暮岛礁"] = {
202407,
},
["补药茶"] = {
202415,
},
["建立队伍"] = {
202418,
},
["破蛹化蝶"] = {
202424,
},
["骄阳之刺"] = {
202426,
},
["法术中和"] = {
202428,
353502,
353503,
},
["卡特琳至布兰多夫"] = {
202429,
},
["自然平衡"] = {
202430,
279649,
279652,
},
["群星之镰"] = {
202433,
},
["取得神龙，迷雾之杖"] = {
202436,
202437,
202438,
},
["萨吉塔联结"] = {
202450,
},
["萨吉塔联结被破坏"] = {
202452,
},
["Splash FX"] = {
202456,
},
["成立牧师组织"] = {
202457,
},
["弗里克至布兰多夫"] = {
202459,
},
["时来运转"] = {
202460,
202468,
216913,
216915,
},
["诅咒刀刃"] = {
202463,
},
["炽烈阳炎"] = {
202466,
},
["Laith Spawn Effect"] = {
202467,
},
["索斯坦传送"] = {
202471,
202479,
},
["飞往奥丹姆"] = {
202478,
},
["飞往沙漠"] = {
202481,
},
["起泡软泥"] = {
202483,
202487,
},
["传送道标"] = {
202488,
202581,
222981,
223069,
223077,
230915,
230916,
},
["传送：职业大厅成型之后"] = {
202491,
},
["说服瑞维尔"] = {
202502,
204809,
},
["击败瑞维尔"] = {
202503,
202504,
204810,
204811,
},
["刃舞者"] = {
202507,
},
["召唤软泥甲虫"] = {
202513,
202526,
},
["命运的渴望"] = {
202514,
},
["送走"] = {
202515,
},
["命运之击"] = {
202521,
},
["枪手"] = {
202522,
},
["提神微风"] = {
202523,
353508,
353509,
353557,
},
["命运使者"] = {
202524,
},
["机遇之击"] = {
202530,
},
["幽灵护体"] = {
202533,
202534,
202536,
},
["成立组织"] = {
202537,
},
["勇士：梵妮莎·范克里夫"] = {
202538,
},
["Toryl Random Lines Trigger"] = {
202546,
},
["使用绷带"] = {
202550,
261622,
},
["萨吉塔吸取"] = {
202551,
},
["沟通大自然"] = {
202556,
},
["Dark Waters Credit"] = {
202558,
},
["痛宰"] = {
202560,
1234772,
},
["绝不屈服"] = {
202561,
279996,
},
["Spawn Corpse"] = {
202564,
202565,
},
["透视"] = {
202568,
},
["报复：复仇"] = {
202573,
},
["报复：无视苦痛"] = {
202574,
},
["迷雾护体"] = {
202577,
},
["喝下海底行者药水"] = {
202578,
},
["Cooking Research - Dried Mackerel Strips"] = {
202580,
},
["拖曳弗加拉什的船首像"] = {
202582,
},
["召唤弗加拉什的船首像"] = {
202584,
},
["龙鳞护甲"] = {
202589,
},
["致死连击"] = {
202593,
262029,
262144,
339386,
401308,
},
["投入战斗"] = {
202602,
202603,
288281,
288524,
425546,
},
["传送：基地"] = {
202605,
224236,
232241,
263029,
},
["结构图：里弗斯模块"] = {
202616,
},
["Second Sight: Conversation"] = {
202620,
},
["狱卒的牢笼"] = {
202621,
},
["猎豹敏捷"] = {
202624,
202627,
},
["惊吓！"] = {
202637,
},
["召唤欧恩哈拉"] = {
202640,
},
["Oculeth Talking Head 08"] = {
202643,
},
["初代泵动式绷带枪"] = {
202647,
},
["暗影清扫"] = {
202650,
202677,
202682,
202694,
234440,
},
["吸血鬼之吻"] = {
202652,
202676,
202766,
},
["校准火枪"] = {
202653,
202655,
},
["抽取"] = {
202706,
202707,
202716,
202717,
222488,
247742,
287799,
287800,
287860,
310107,
310110,
},
["鲜血浸没"] = {
202659,
},
["传送：艾露尼斯废墟"] = {
202664,
},
["恐惧之刃诅咒"] = {
208245,
},
["虚空之神交互"] = {
202678,
},
["多头蛇"] = {
202680,
202681,
},
["英雄的决心"] = {
202685,
419265,
},
["绷带枪光环"] = {
202692,
},
["Summon Tak-Tak's Kite (TO Scenario)"] = {
202693,
},
["召唤觅法者"] = {
202696,
},
["Spell Seeker Dummy Aura"] = {
202699,
},
["红色烟火"] = {
202700,
},
["恐惧之刃的命运"] = {
202710,
202732,
},
["恐惧之刃的机遇"] = {
202712,
202730,
},
["Katarine's Trigger"] = {
202723,
},
["Fjolrik's Trigger"] = {
202724,
},
["Stokalfr's Trigger"] = {
202725,
},
["腐烂凋零"] = {
202727,
258722,
258724,
258725,
258726,
},
["行尸走肉"] = {
202731,
},
["无法拒绝的提议"] = {
202734,
202735,
},
["黏糊糊的气囊"] = {
202736,
},
["Spell Seeker Dummy Aura 2"] = {
202741,
},
["Travel to Pandaria on Kite"] = {
202742,
},
["诅咒之韧"] = {
202744,
},
["生存战术"] = {
202746,
202748,
},
["Dark Drain Void God Spell Bar"] = {
202749,
},
["羽石"] = {
202750,
},
["学会前往猎手小屋的飞行路径"] = {
202752,
},
["隐秘刀刃"] = {
202753,
202754,
},
["Assign Priest Spell Bar"] = {
202756,
},
["Spell Seeker Dummy Aura 3"] = {
202759,
},
["Spell Seeker Dummy Aura 4"] = {
202760,
},
["斯托卡弗的叫喊"] = {
202764,
},
["迷离时刻"] = {
202769,
202776,
},
["石块投掷"] = {
202772,
202773,
},
["召唤激光光束目标"] = {
202780,
},
["蜥蜴挽具"] = {
202786,
},
["新月过载"] = {
202787,
274295,
373256,
},
["半月过载"] = {
202788,
274297,
373259,
},
["满月过载"] = {
202789,
},
["扑击"] = {
202790,
213151,
},
["扑击冲锋效果"] = {
202794,
},
["角斗之王"] = {
202806,
},
["高瑞里克斯讲话"] = {
202807,
202884,
203301,
203302,
},
["原始活力"] = {
202808,
},
["乌克都克"] = {
202813,
},
["深层回春水"] = {
202814,
},
["特工：莉莉安·沃斯"] = {
202815,
},
["释放蝌蚪"] = {
202816,
},
["贪婪"] = {
202820,
202822,
202823,
202824,
206356,
220050,
284940,
284943,
},
["传送门周期性精英"] = {
202827,
},
["Summon Tak-Tak's Kite (FROM Scenario)"] = {
202828,
},
["Warm Up Apocalypse Scenario"] = {
202830,
},
["Travel to Turtle on Kite"] = {
202831,
},
["深藏暗影"] = {
202832,
228668,
},
["可以施放仪式法术"] = {
202835,
204544,
},
["迅捷激活"] = {
202890,
},
["血债血偿"] = {
202846,
233411,
356450,
356456,
1245769,
},
["前膛火枪"] = {
202848,
202895,
202897,
},
["丝纹绷带"] = {
202853,
202855,
202857,
},
["丝纹夹板"] = {
202854,
202856,
202858,
},
["托尔里变形"] = {
202865,
},
["Xavius Intro Conversation"] = {
202867,
},
["召唤狂怒碎片"] = {
204769,
},
["魔能涌动"] = {
202879,
},
["Priest Ritual Event"] = {
202881,
},
["Boss 1 Death Conversation"] = {
202882,
},
["Boss 2 Death Conversation"] = {
202883,
},
["使用恶魔语"] = {
202885,
},
["Yang's Test Spell 01"] = {
202892,
},
["纳瓦罗格的指引"] = {
202905,
},
["机遇之赐"] = {
202907,
},
["邪能岩弹"] = {
202913,
229595,
254400,
},
["蜘蛛钉刺"] = {
202914,
202933,
233022,
},
["烈日之光"] = {
202918,
},
["给矮爆剃头"] = {
202921,
},
["Conversation Starter"] = {
202923,
202938,
374298,
374415,
},
["萨维斯"] = {
202924,
},
["受到抑制"] = {
202981,
},
["随机邪能冲击"] = {
202927,
},
["复制结构图"] = {
202929,
},
["Conversation: Poachers 01"] = {
202931,
},
["携带萨吉塔鱼叉"] = {
202932,
},
["月之疯狂"] = {
202937,
},
["Conversation: Poachers 02"] = {
202939,
},
["明月繁星"] = {
202940,
202941,
233750,
233756,
234084,
},
["给予一个狂怒碎片"] = {
202943,
},
["Their Numbers Are Legion: Stabilizer Fel Explosion"] = {
202948,
},
["Their Numbers Are Legion: Soul Harvester Fel Explosion"] = {
202951,
},
["Fell Emerge FX"] = {
202952,
},
["召唤鱼人奴隶"] = {
202954,
219344,
221398,
},
["感染吐息"] = {
204163,
},
["未经雕琢的宝石"] = {
202980,
203005,
203023,
242152,
},
["Conversation: Poachers 03"] = {
202985,
},
["Conversation: Poachers 04"] = {
202986,
},
["Conversation: Poachers 05"] = {
202987,
},
["Conversation: Poachers 06"] = {
202988,
},
["Conversation: Poachers 07"] = {
202990,
},
["Conversation: Poachers 08"] = {
202991,
},
["Cosmetic - Chains v2 (Left Hand --> Right Foot)"] = {
202993,
},
["戈德林之力"] = {
202996,
},
["暴雪嘉年华15：加里的眼棱"] = {
202999,
},
["戈德林之魂"] = {
203002,
204628,
},
["角鹰兽召唤"] = {
203004,
},
["营救蝌蚪"] = {
203008,
203009,
},
["月神之触"] = {
203018,
},
["夜空子嗣"] = {
203019,
},
["制造小鬼"] = {
203020,
},
["发射萨吉塔弩炮"] = {
203021,
},
["Blade Dancer Spawn (B)"] = {
203022,
},
["玛格拉弗的释放"] = {
203030,
},
["Reverse Cast Ride Seat 1 Custom"] = {
203031,
},
["大地传送"] = {
203039,
},
["斯托卡弗至布兰多夫"] = {
203043,
},
["放置炮塔"] = {
203046,
203183,
203184,
203185,
203187,
203188,
},
["Ping Slaves for Escape"] = {
203047,
},
["垃圾"] = {
203053,
233842,
324354,
1223513,
},
["Archaeology Trap - Highmountain Tauren"] = {
203082,
238528,
},
["伊森德雷标记"] = {
203083,
},
["艾莫莉丝标记"] = {
203084,
224625,
},
["泰拉尔标记"] = {
203085,
224627,
},
["莱索恩标记"] = {
203086,
224626,
},
["Boost 2.0 - General Aura"] = {
203089,
},
["Despawn Personal Turrets"] = {
203093,
},
["召唤暴怒的牛头人之魂"] = {
203094,
238299,
},
["Archaeology Trap - Highborne"] = {
203098,
238530,
},
["召唤暴怒的上层精灵之魂"] = {
203099,
},
["Archaeology Trap - Demonic"] = {
203100,
238531,
},
["召唤石光束"] = {
203103,
},
["魔网节点光束 低"] = {
203106,
},
["晶化顺劈"] = {
203107,
},
["暗影撕裂"] = {
203109,
270244,
430177,
},
["嗜睡梦魇"] = {
203110,
210034,
},
["酋长刷新"] = {
203111,
},
["暮光漩涡"] = {
203114,
203115,
},
["血之恐慌"] = {
203116,
},
["暮光边界"] = {
203119,
},
["高价值的目标"] = {
203120,
260912,
},
["酋长消失"] = {
203122,
},
["Convo Aggro Line"] = {
203127,
},
["强化百发百中"] = {
203129,
203132,
},
["漫天花雨"] = {
203133,
203135,
},
["Convo Ability Callout 01"] = {
203134,
},
["Convo MC 01"] = {
203136,
},
["Convo MC 02"] = {
203137,
},
["Convo Death"] = {
203138,
},
["虹吸裂隙"] = {
203146,
},
["动物本能"] = {
203149,
204315,
232646,
},
["宣誓"] = {
203156,
203240,
335923,
},
["水晶光束"] = {
203158,
},
["砸碎水晶"] = {
203159,
},
["传导水晶"] = {
203162,
},
["可恶的蝙蝠！"] = {
203163,
},
["被锁定！"] = {
203164,
445215,
},
["召唤恶魔猎手"] = {
203165,
203167,
203169,
203170,
},
["死亡锁链"] = {
350828,
351143,
354772,
},
["强力反击"] = {
203177,
},
["邪能裂隙"] = {
203202,
203217,
203661,
205131,
219061,
219269,
249265,
},
["三重顺劈"] = {
203195,
},
["荒野大师"] = {
203205,
},
["Gateway Vision"] = {
203211,
203220,
203221,
203222,
203223,
},
["诱导转向"] = {
203213,
203214,
457034,
},
["虚空虹吸"] = {
203215,
203246,
206815,
215322,
1227310,
1247046,
1261763,
},
["Cosmetic - Earth Channel (ReadyUnarmed w/World effects)"] = {
203216,
},
["新伤"] = {
203224,
},
["龙肤术"] = {
203225,
},
["警戒之光"] = {
203229,
},
["跳跃的巨人"] = {
203230,
},
["Reflect Generates Rage Proc Trigger"] = {
203231,
},
["狩猎队伍"] = {
203235,
},
["收集肉类"] = {
203236,
},
["Enraged Darkshard Spawn Visual"] = {
203237,
},
["危机气泡"] = {
203251,
},
["拿着蛋"] = {
203255,
},
["巨型护盾"] = {
203257,
},
["获取控制"] = {
203269,
203442,
203459,
1220421,
1231305,
1232586,
},
["烈焰触媒"] = {
203275,
203277,
203278,
453282,
453283,
},
["骤燃"] = {
203282,
},
["控火师"] = {
203283,
},
["烈焰轰击"] = {
203284,
203285,
246976,
},
["释放幼蜥"] = {
203293,
},
["鱼叉射击冲击"] = {
203299,
},
["锋锐利爪"] = {
203303,
203304,
222790,
},
["召唤贾德维克长船"] = {
203305,
},
["奔波尔霸抓到鱼了"] = {
203308,
203309,
},
["召唤贪婪的兔妖"] = {
203310,
},
["月落守卫者"] = {
203314,
},
["藤蔓粉尘"] = {
203319,
},
["Crop Appears Poof"] = {
203322,
},
["木棍重击"] = {
203323,
275882,
},
["正在释放……"] = {
203333,
},
["Grow And Taunt 1"] = {
203334,
},
["寒冰钻石"] = {
203340,
},
["抓住跳跃的庄稼"] = {
203344,
},
["Attack and Assail Combat Aura"] = {
203349,
},
["Remove Aura: Attack and Assail"] = {
203350,
},
["Control Panel FX"] = {
203351,
},
["召唤暗影烈焰"] = {
203352,
203353,
},
["守护者的印记"] = {
203363,
203390,
},
["召唤主母玛沃伦丝"] = {
203369,
},
["光环侦测"] = {
203370,
},
["抓起大树"] = {
203371,
1321858,
1321859,
1321925,
},
["驱逐阴影"] = {
203373,
223643,
243618,
317359,
},
["追随者：伊墨瑞尔·影卫"] = {
203376,
},
["Well of Souls FX"] = {
203380,
},
["陈举着酒桶"] = {
203383,
},
["暗影镜像"] = {
203384,
203385,
203514,
},
["陈举着木棍"] = {
203386,
},
["召唤帮手"] = {
203387,
203391,
203426,
203431,
203432,
203434,
203435,
},
["占用印记"] = {
203389,
},
["活性树脂"] = {
203399,
203407,
409785,
468146,
},
["投掷大树"] = {
203400,
1276505,
},
["双重打击"] = {
203412,
203414,
203486,
1294571,
1294572,
1302194,
},
["雄鹰之怒"] = {
203413,
203415,
},
["Cosmetic - Fel Meteor (KMS)"] = {
203425,
},
["风暴烈酒大妈"] = {
203427,
},
["炼金师老蒋"] = {
203428,
},
["彭戍"] = {
203430,
},
["迷宫"] = {
203433,
203599,
251301,
251304,
},
["跃向中心"] = {
203437,
252559,
264710,
},
["窒息梅瑞尔"] = {
203440,
},
["烈性卓格酒"] = {
203575,
},
["传送门维护"] = {
203448,
},
["坚韧树皮"] = {
203453,
203454,
},
["Congealed Blood Trigger"] = {
203456,
},
["印记驱散"] = {
203458,
203461,
},
["心魔意志"] = {
203463,
},
["Spell Seeker Portal Area Trigger Summon"] = {
203464,
},
["Congealed Blood Destruct Trigger"] = {
203469,
},
["Congealed Blood Destruct Effect"] = {
203471,
},
["麦迪尔"] = {
203474,
},
["召唤泰兰德"] = {
203477,
},
["召唤钥石"] = {
203481,
},
["Mission Control FX"] = {
203483,
},
["强化海巨人"] = {
203492,
},
["Ping Communication Orb"] = {
203502,
203503,
},
["召唤艾吉拉"] = {
203504,
},
["切换冲击"] = {
203506,
},
["酸败的风暴蜜酒"] = {
203507,
},
["炽烈的风暴蜜酒"] = {
203510,
},
["Drive-by Fruiting"] = {
203511,
},
["恶魔结界"] = {
203513,
278386,
320381,
320382,
1227146,
1227161,
1277736,
},
["品尝炽烈的风暴蜜酒"] = {
203517,
},
["品尝低度风暴蜜酒"] = {
203521,
},
["品尝酸败的风暴蜜酒"] = {
203522,
},
["奈萨里奥之怒"] = {
203524,
1223268,
},
["回收玩具转化"] = {
203531,
203532,
},
["梦魇之球"] = {
203540,
},
["狂暴魔爆术"] = {
203542,
},
["勇士：召唤载具（生存猎人）"] = {
203544,
},
["勇士：召唤载具（萨满）"] = {
203547,
},
["盲目之怒"] = {
203550,
},
["虫群之心"] = {
203635,
203636,
203647,
204545,
},
["专注生长"] = {
203553,
203554,
347621,
351236,
},
["恶魔之刃"] = {
203555,
},
["战刃大师"] = {
203556,
213405,
389763,
},
["尖利之牙"] = {
203566,
},
["大地守护者之鳞"] = {
203567,
203568,
205340,
208562,
},
["Cosmetic - Frosty Circle (Small)"] = {
203570,
},
["龙鳞"] = {
203576,
203581,
},
["心爱的怪物"] = {
203577,
},
["勇士：召唤载具（天角号）"] = {
203598,
},
["Cosmetic - Fel Explosion"] = {
203612,
240894,
},
["偷窃气泡"] = {
203614,
},
["召唤赛丝诺女士"] = {
203616,
},
["混沌能量"] = {
214831,
239339,
239340,
324989,
324990,
},
["熟练顺劈"] = {
203621,
},
["万物复苏"] = {
203624,
},
["萨满谜题等级01完成"] = {
203627,
},
["萨满谜题等级02完成"] = {
203628,
},
["萨满谜题等级03完成"] = {
203629,
},
["萨满谜题等级04完成"] = {
203630,
},
["萨满谜题等级05完成"] = {
203631,
},
["仆从：赛丝诺女士"] = {
203633,
203663,
},
["猛禽之吼"] = {
203638,
203640,
},
["奥术"] = {
203642,
219834,
226028,
226029,
226030,
},
["勇士：召唤载具（战士）"] = {
203658,
},
["Start Interrogation Scene"] = {
203660,
},
["诱惑夜之子"] = {
203662,
},
["梦魇花蕾"] = {
203667,
203672,
203686,
203687,
205278,
205945,
211497,
220938,
225699,
},
["毛毛，上"] = {
203669,
218955,
},
["爆炸之力"] = {
203670,
},
["木棍猛击"] = {
203671,
},
["地狱削凿"] = {
203673,
},
["塞纳苟斯场景"] = {
203674,
214276,
},
["正在传送"] = {
203675,
211121,
241271,
245565,
245573,
},
["召唤战争领主加尔顿"] = {
203676,
203721,
},
["邪火强化"] = {
203682,
},
["Cosmetic - Shine Bright"] = {
203692,
},
["熊爪状态"] = {
203696,
},
["交朋友"] = {
203703,
203705,
336657,
},
["尖角状态"] = {
203708,
},
["野性赐福"] = {
203709,
},
["Level 01 Victory"] = {
203714,
310213,
},
["Level 02 Victory"] = {
203715,
310214,
},
["Level 03 Victory"] = {
203716,
310215,
},
["Level 04 Victory"] = {
203717,
310216,
},
["Level 05 Victory"] = {
203718,
310217,
},
["恶魔尖刺"] = {
203720,
203819,
321028,
391159,
},
["猎人职业大厅"] = {
203722,
},
["扳机"] = {
203723,
},
["召唤灰舌战士"] = {
203725,
203726,
},
["召唤美猴王"] = {
203730,
217304,
},
["主人降临"] = {
203732,
203734,
},
["主人飞升"] = {
203733,
203735,
},
["在饮料中吐唾沫"] = {
203739,
},
["艾维娜的祝福"] = {
203740,
203741,
},
["翡翠戒指"] = {
203743,
203744,
},
["轻风推送"] = {
203745,
},
["精通：邪能之血"] = {
203747,
321299,
},
["猎手的赏金"] = {
203749,
},
["驱散幻象"] = {
245966,
312596,
312616,
312701,
312716,
315737,
321213,
321435,
344490,
},
["超级陷阱"] = {
203751,
},
["猎人的伪装"] = {
203752,
},
["接战协定"] = {
203754,
265895,
265896,
265898,
},
["啸天者守护"] = {
203755,
203927,
},
["背后伤人"] = {
203756,
},
["雄鹰之咬"] = {
203757,
},
["嗅探"] = {
391521,
391565,
431908,
431909,
431922,
431959,
431961,
431967,
432025,
432482,
432485,
432488,
432516,
432517,
432518,
432523,
432578,
432583,
432612,
432614,
432617,
432618,
432653,
432654,
432657,
432659,
432660,
432666,
432667,
432792,
433227,
433228,
433270,
462622,
462677,
462678,
463026,
463027,
463028,
463029,
463030,
463031,
463032,
463033,
463034,
463035,
463036,
463037,
463038,
463039,
1287178,
1295428,
},
["探测器"] = {
203761,
230368,
248705,
276675,
298085,
307007,
309748,
333670,
339781,
351410,
},
["Reverse Cast Ride Jandvik Boat"] = {
203763,
},
["被亵渎的幽灵"] = {
203768,
203772,
},
["复仇原点"] = {
203776,
327225,
},
["最终防御者"] = {
203791,
},
["在竞技场中"] = {
203793,
},
["雄鹰之爪标记"] = {
203807,
},
["荣誉旗帜"] = {
203812,
203814,
},
["梦境腐蚀"] = {
204008,
204009,
204010,
205528,
},
["困倦"] = {
203810,
388053,
460879,
460881,
1301803,
},
["帽子里的兔子"] = {
203811,
203818,
239529,
239540,
239561,
},
["腐化喷发"] = {
1298859,
},
["雅丽亚到达"] = {
203821,
},
["林地驱逐"] = {
203822,
},
["Chrono Shard Spawn Visual"] = {
203823,
},
["阿卡扎曼扎拉克的帽子"] = {
203826,
239526,
},
["两袖清风"] = {
203830,
},
["Chrono Shard Pulse Visual"] = {
203835,
203878,
},
["虹吸灵魂"] = {
203837,
203839,
203840,
203888,
205474,
224438,
251615,
251663,
319562,
319940,
},
["威望旗帜"] = {
203846,
203849,
},
["精英旗帜"] = {
203847,
203850,
},
["敬仰旗帜"] = {
203848,
203852,
},
["冒险者的精龙"] = {
203853,
},
["永远不要相信法师"] = {
203857,
203863,
},
["熊猫人热气球"] = {
203866,
},
["少昊的祝福"] = {
203870,
},
["瓦尔托伊会说话的头颅 01"] = {
203873,
},
["仆从：凯恩·日怒"] = {
203874,
},
["仆从：受难者奥图里斯"] = {
203875,
},
["召唤气球"] = {
203877,
},
["时空放逐"] = {
203882,
203883,
203922,
203941,
215627,
},
["取消猎豹形态"] = {
203885,
},
["奥术感知"] = {
203886,
},
["召唤下水道守卫"] = {
203892,
},
["侧击撕碎"] = {
203898,
294335,
},
["盾与盔"] = {
203910,
},
["原型F"] = {
203912,
},
["原型D"] = {
203913,
},
["时间放逐"] = {
203914,
},
["Thar She Blows Marker"] = {
203915,
},
["Jump to Arms Scenario"] = {
203920,
203921,
},
["获取力量"] = {
203925,
210093,
210105,
210453,
210467,
210485,
210489,
210499,
210502,
},
["Lens Spawn Spell"] = {
203926,
},
["转向"] = {
203928,
},
["召唤贾德维克战士 01"] = {
203929,
},
["召唤贾德维克战士 02"] = {
203930,
},
["召唤贾德维克战士 03"] = {
203931,
},
["召唤贾德维克战士 04"] = {
203932,
},
["召唤贾德维克战士 05"] = {
203933,
},
["召唤贾德维克战士 06"] = {
203936,
},
["召唤贾德维克战士 07"] = {
203937,
},
["召唤贾德维克战士 08"] = {
203938,
},
["召唤贾德维克战士 09"] = {
203939,
},
["召唤贾德维克战士 10"] = {
203940,
},
["完全治愈"] = {
203942,
203943,
},
["刺藤"] = {
203953,
1285733,
},
["碎地重击"] = {
203956,
278720,
},
["凭空消失"] = {
203959,
},
["瓦尔托伊会说话的头颅 02"] = {
203960,
},
["星河守护者"] = {
203964,
213708,
},
["优胜劣汰"] = {
203965,
264735,
281195,
400926,
},
["梦魇联结"] = {
203966,
203969,
},
["点燃索迪尔的火葬堆"] = {
203967,
},
["自定义AI"] = {
203970,
208726,
208740,
211407,
211492,
},
["瓦尔托伊会说话的头颅 03"] = {
203973,
},
["大地守卫者"] = {
203974,
203975,
},
["解除旅行形态"] = {
203979,
255543,
287120,
},
["看到希萨莉"] = {
203984,
},
["传送自军团战舰"] = {
203985,
},
["传送到军团战舰"] = {
203986,
217014,
},
["放弃野性的呼唤"] = {
203987,
},
["魔尘"] = {
203988,
},
["Despawn Library Portal"] = {
203990,
},
["Cosmetic Phase Aura"] = {
203991,
204519,
204535,
},
["投入暗裂水晶"] = {
203993,
},
["投入啤酒花"] = {
203994,
204392,
},
["投入黑脓菇"] = {
203995,
},
["完美的风暴蜜酒"] = {
203997,
},
["追随者：陈·风暴烈酒"] = {
203998,
},
["投入谷物"] = {
203999,
216922,
},
["进场对话"] = {
204004,
204161,
204168,
204173,
204177,
204670,
204673,
204675,
204997,
205010,
205529,
205859,
206322,
206324,
206325,
206437,
206501,
206511,
206518,
206521,
206522,
206582,
206691,
206692,
206693,
206703,
206736,
207015,
207019,
207021,
207024,
207026,
207031,
207211,
207482,
208251,
208254,
208259,
208261,
208263,
208265,
208267,
208303,
208305,
208310,
208441,
208449,
208457,
208484,
208502,
208603,
208632,
208711,
208745,
208750,
208754,
208787,
208810,
208933,
208976,
209051,
209053,
209074,
209077,
209143,
209265,
209305,
209327,
209361,
209397,
209550,
209588,
209710,
209736,
209750,
209759,
209761,
209763,
209770,
209772,
209774,
209776,
209899,
209922,
209995,
210192,
210407,
210440,
210561,
210627,
210709,
210869,
211323,
211351,
211355,
211358,
211360,
211363,
211373,
211518,
211595,
211604,
211608,
211620,
211651,
211889,
212249,
212344,
212345,
212346,
212347,
212417,
212446,
213067,
213069,
213071,
213073,
213346,
213926,
213928,
214387,
214981,
214983,
215340,
215360,
215371,
215473,
215610,
215612,
215614,
215616,
215676,
215823,
215894,
215958,
215989,
216049,
216052,
216061,
216081,
216083,
216148,
216737,
217405,
217406,
217407,
217408,
217409,
217775,
217797,
218030,
218031,
218032,
218033,
218034,
218037,
218044,
218045,
218046,
218047,
218048,
218049,
218050,
218066,
218067,
218068,
218069,
218070,
218071,
218074,
218364,
218978,
218980,
218981,
218982,
218984,
218985,
219850,
220798,
220800,
220804,
220806,
220809,
220811,
220813,
220818,
220820,
220822,
220824,
220826,
220828,
220830,
220833,
220837,
220858,
220863,
220866,
221066,
221072,
221073,
221074,
221077,
221125,
221644,
221712,
221716,
221717,
221850,
221852,
221854,
221870,
221879,
221888,
221892,
221894,
222107,
222263,
222496,
222698,
222700,
222708,
222718,
222721,
222723,
222729,
222732,
222736,
222739,
222742,
222745,
222750,
222753,
222757,
222765,
222817,
222940,
223072,
223073,
223139,
223293,
223319,
223349,
223367,
223680,
223859,
223877,
223879,
223881,
223883,
223888,
223890,
223906,
223909,
224493,
224644,
224645,
226485,
226488,
226490,
226981,
226985,
226986,
227831,
227835,
227863,
228892,
229047,
229068,
229078,
229364,
229446,
229472,
229482,
229552,
229668,
229672,
229801,
229814,
229891,
229896,
229901,
230019,
230127,
230128,
230129,
230130,
230131,
230151,
230278,
230279,
230393,
230402,
230426,
230427,
230485,
230494,
230856,
230876,
230895,
230938,
231011,
231128,
231274,
231365,
231366,
231471,
231472,
231473,
231474,
231475,
231476,
231477,
231478,
231703,
231712,
231883,
232064,
232288,
232333,
232410,
232420,
232614,
232625,
232970,
233042,
233825,
233889,
234116,
234118,
234465,
234467,
234470,
234471,
234484,
234486,
234601,
234695,
234708,
234961,
234963,
234981,
234982,
234988,
235000,
235066,
235093,
235145,
235147,
235149,
235233,
235244,
235290,
235428,
235481,
235546,
235548,
235549,
235593,
235632,
235634,
235636,
235643,
235668,
235671,
235717,
235771,
235865,
236080,
236083,
236084,
236085,
236090,
236091,
236092,
236096,
236097,
236098,
236099,
236100,
236250,
236266,
236270,
236331,
236342,
236533,
236580,
236759,
237224,
237334,
237556,
237694,
237717,
237877,
238248,
239025,
239028,
239030,
239032,
239034,
239036,
239062,
239332,
239347,
239801,
239839,
239841,
239844,
239848,
239850,
239853,
239857,
239861,
239864,
239866,
239868,
239869,
239872,
239889,
239894,
240282,
240320,
240407,
240489,
240587,
240597,
240615,
240617,
240619,
240714,
240722,
240756,
241029,
241037,
241051,
241054,
241073,
241075,
241080,
241086,
241126,
242095,
254319,
257080,
257082,
257083,
258268,
258894,
258934,
259118,
262386,
262565,
263000,
263491,
263530,
264043,
264182,
270245,
270253,
270255,
},
["离场对话"] = {
204007,
204164,
204169,
204174,
204183,
204672,
204674,
204676,
204998,
205008,
205068,
205530,
205861,
206321,
206326,
206327,
206438,
206502,
206512,
206520,
206523,
206524,
206584,
206694,
206695,
206696,
206708,
206752,
207016,
207020,
207022,
207023,
207027,
207032,
207213,
207486,
208252,
208256,
208260,
208262,
208264,
208266,
208268,
208304,
208306,
208318,
208442,
208450,
208458,
208485,
208503,
208604,
208633,
208712,
208747,
208751,
208756,
208788,
208812,
208975,
208977,
209052,
209054,
209075,
209078,
209144,
209266,
209306,
209328,
209398,
209551,
209589,
209711,
209738,
209751,
209760,
209762,
209766,
209771,
209773,
209775,
209777,
209900,
209924,
210193,
210408,
210442,
210564,
210629,
210710,
210870,
211324,
211352,
211356,
211359,
211361,
211365,
211374,
211597,
211606,
211609,
211622,
211652,
211909,
212239,
212348,
212349,
212350,
212351,
212447,
213068,
213070,
213072,
213074,
213347,
213927,
213929,
214389,
214982,
214984,
215341,
215361,
215372,
215474,
215611,
215613,
215615,
215617,
215677,
215831,
215897,
215959,
215990,
216051,
216053,
216063,
216084,
216147,
217418,
217419,
217420,
217422,
217423,
218038,
218039,
218040,
218041,
218042,
218043,
218051,
218053,
218054,
218055,
218056,
218057,
218058,
218059,
218060,
218061,
218062,
218063,
218064,
218065,
218970,
218971,
218972,
218973,
218974,
218975,
219851,
220797,
220801,
220805,
220808,
220810,
220812,
220815,
220819,
220821,
220823,
220825,
220827,
220829,
220832,
220834,
220838,
220859,
220864,
220867,
221108,
221109,
221110,
221111,
221112,
221650,
221851,
221853,
221855,
221871,
221880,
221889,
221893,
221895,
222264,
222498,
222699,
222704,
222710,
222720,
222722,
222724,
222731,
222734,
222737,
222740,
222743,
222747,
222751,
222756,
222758,
222768,
222821,
222941,
223074,
223075,
223140,
223294,
223320,
223351,
223368,
223502,
223681,
223860,
223878,
223880,
223882,
223885,
223889,
223891,
223907,
223910,
224494,
226487,
226983,
229049,
229070,
229089,
229365,
229474,
229483,
229669,
229673,
229883,
229892,
229897,
229910,
230020,
230132,
230133,
230134,
230135,
230136,
230157,
230281,
230282,
230321,
230409,
230429,
230430,
230486,
230495,
230857,
230879,
230897,
230939,
231223,
231369,
231370,
231479,
231480,
231481,
231482,
231483,
231484,
231485,
231486,
231714,
231743,
231887,
231888,
232035,
232065,
232289,
232334,
232411,
232422,
232622,
232969,
233142,
233145,
233826,
233890,
234117,
234120,
234466,
234468,
234469,
234474,
234485,
234487,
234605,
234699,
234709,
234962,
234964,
234983,
234984,
234992,
235001,
235067,
235094,
235146,
235148,
235184,
235238,
235282,
235291,
235441,
235482,
235547,
235594,
235633,
235635,
235637,
235644,
235670,
235672,
235718,
235772,
235867,
236081,
236087,
236088,
236089,
236093,
236094,
236095,
236101,
236102,
236103,
236104,
236105,
236260,
236268,
236271,
236332,
236534,
236579,
236581,
236760,
237225,
237335,
237557,
237695,
237701,
237718,
237878,
238249,
239027,
239029,
239035,
239067,
239333,
239348,
239802,
239840,
239845,
239849,
239851,
239854,
239858,
239862,
239865,
239867,
239870,
239873,
239890,
239895,
240283,
240321,
240408,
240491,
240589,
240613,
240616,
240618,
240620,
240715,
240723,
240757,
241031,
241038,
241052,
241053,
241071,
241074,
241079,
241085,
241127,
242096,
258895,
258937,
259119,
263493,
263531,
264044,
264183,
270247,
270254,
270256,
276270,
276273,
276285,
276287,
277369,
277371,
},
["拯救祝福"] = {
204015,
},
["King Mrgl Mrgl Intro Convo"] = {
204014,
},
["看到鱼"] = {
204016,
},
["King Mrgl Mrgl Outro Convo"] = {
204017,
},
["祝福之锤"] = {
229976,
332894,
343032,
343035,
343036,
343039,
343044,
404047,
404139,
404140,
410640,
},
["烈火烙印"] = {
204022,
209247,
320962,
343010,
},
["十字军审判"] = {
204023,
},
["Summon Test Vehicle"] = {
204026,
},
["召唤驼鹿"] = {
204027,
},
["眼球炸弹"] = {
204118,
204121,
},
["农场载具：维护"] = {
204033,
204047,
204049,
},
["农场载具：召唤"] = {
204034,
204037,
},
["徘徊烈焰"] = {
204050,
244477,
244505,
245184,
},
["圣洁之地"] = {
204054,
400643,
440126,
},
["幽灵闪烁"] = {
204063,
204064,
1270630,
},
["灵魂尖刺强化"] = {
204072,
},
["正义保护者"] = {
204074,
},
["Reward Chest FX"] = {
204076,
},
["决一死战"] = {
204077,
278804,
406984,
},
["死亡之寒"] = {
204080,
357282,
357283,
},
["利刃留痕"] = {
204081,
},
["正中靶心"] = {
204089,
204090,
},
["灵魂石强化"] = {
204091,
},
["泰拉尔之影"] = {
204100,
204109,
204110,
},
["Galarthus and NB Ping"] = {
204102,
},
["贴上炸药"] = {
204120,
},
["暗影折磨"] = {
204125,
},
["召唤诱饵"] = {
204126,
373811,
},
["地下城坦克治疗"] = {
204127,
},
["aedm2"] = {
204128,
},
["冻土行者"] = {
204132,
279941,
},
["严寒中心"] = {
204135,
232520,
},
["幼虫刷新"] = {
204137,
},
["强化魔法护盾"] = {
204138,
},
["圣堂骑士"] = {
204139,
},
["自定义AI关闭"] = {
204145,
},
["Summon Reward Chest FX"] = {
204146,
},
["风之爆裂"] = {
204147,
204475,
204477,
223114,
226872,
385098,
},
["迅速传送"] = {
204149,
},
["圣光护盾"] = {
215995,
216109,
227558,
237379,
237384,
243393,
243598,
244085,
248691,
248850,
353367,
},
["召唤希尔弗纳"] = {
204152,
},
["寒冰联结"] = {
204165,
204199,
426666,
427272,
},
["强化瓦尔托伊"] = {
204176,
},
["喂食瓦尔托伊"] = {
204182,
204184,
},
["瓦尔托伊饥饿状态"] = {
204185,
},
["诱饵嘲讽"] = {
204186,
},
["荒野守护者"] = {
204190,
204205,
204358,
1269614,
1269616,
1269617,
1269619,
1269658,
1270277,
},
["召唤陷阱符文"] = {
227722,
229048,
},
["背后伤人！"] = {
204216,
},
["风行者的印记"] = {
204219,
},
["猛烈狂热"] = {
204222,
204223,
322930,
322931,
323640,
323641,
},
["萨格拉斯之怒"] = {
204225,
207417,
},
["染血的利刃"] = {
204227,
241093,
260401,
},
["纳拉雷克斯的气味"] = {
204228,
},
["启动大门"] = {
204229,
},
["纳拉雷克斯的营地"] = {
204230,
},
["追踪气味"] = {
204231,
204233,
204234,
},
["召唤洛克纳什鳗鱼"] = {
204232,
},
["折磨之眼"] = {
234428,
234810,
234811,
240548,
},
["召唤洛克纳什鳗鱼（瞬发）"] = {
204244,
},
["折磨恐惧"] = {
204246,
},
["洁净之水"] = {
204247,
333188,
},
["取消追踪气味"] = {
204250,
},
["零碎的睡眠"] = {
204253,
},
["清除克隆体"] = {
204259,
345758,
},
["Eye On the Prize: Taking Power 02"] = {
204265,
},
["巫毒掌握"] = {
204268,
},
["水之涟漪"] = {
204269,
},
["World - Send General Trigger 1 To Self - 120s - 50% fail - Spawn"] = {
204272,
233476,
233477,
233478,
233479,
},
["Clones Cheer"] = {
204274,
},
["原始暴怒"] = {
204276,
243818,
244812,
272678,
275200,
288267,
288269,
368511,
},
["护盾发射器"] = {
204278,
},
["特斯拉炮"] = {
204280,
},
["黑暗陷阱"] = {
204282,
},
["LOS障碍"] = {
204289,
204291,
209972,
209974,
},
["晶体碎块"] = {
204306,
204509,
209696,
209958,
},
["Serpent Queen Spawn Conversation"] = {
204299,
},
["王牌猎人"] = {
204308,
},
["追踪拳击"] = {
204334,
},
["哈克斯的美餐"] = {
204340,
},
["雷霆战狼"] = {
204352,
},
["目标完成"] = {
204355,
350493,
},
["Cosmetic - Big Shadow Explosion"] = {
204356,
},
["Cosmetic - Soulgorged"] = {
204360,
},
["部族领袖"] = {
204365,
},
["灰石的囚犯"] = {
204367,
204368,
207243,
207245,
},
["啮岩大盗"] = {
204369,
204370,
},
["奥术桎梏"] = {
204373,
204378,
470216,
},
["缚石赏金"] = {
204374,
204375,
},
["蝎尾"] = {
204376,
209787,
209791,
441604,
441607,
},
["酸性碎片"] = {
204381,
214651,
214652,
214657,
},
["星辰之浴"] = {
204383,
204407,
213631,
213635,
},
["元素协调"] = {
204385,
1263288,
},
["冰火夹击"] = {
204389,
247526,
382886,
},
["Cosmetic - Miniboss Reveal"] = {
204394,
},
["召唤陈的船只"] = {
204396,
},
["旅行风暴"] = {
204403,
},
["陈举着谷袋"] = {
204404,
},
["军团的阴谋：灵魂漩涡"] = {
204405,
227056,
},
["Aegira Talking Head 1"] = {
204438,
},
["Chen Talking Head 2"] = {
204439,
},
["相位移动"] = {
204441,
204442,
},
["神圣之池"] = {
204445,
},
["几丁质外壳"] = {
204448,
204975,
206947,
},
["阿卡扎曼扎拉克的传送门"] = {
204454,
},
["开启英雄的回归"] = {
204458,
},
["易伤外壳"] = {
204459,
},
["喷射瘟疫"] = {
204469,
},
["打断召唤者"] = {
204474,
},
["雾霭风怒"] = {
204496,
204505,
},
["倾倒"] = {
204510,
},
["梦魇护盾"] = {
204511,
},
["烈焰咒符"] = {
204513,
204596,
208710,
228973,
320794,
389787,
389810,
430644,
430645,
430646,
430647,
430648,
},
["艾萨拉的意志"] = {
204515,
},
["Druid Order Formation"] = {
204538,
},
["净化凝视"] = {
204539,
220640,
},
["自然汇聚 2"] = {
204541,
},
["Assign Druid Spell Bar"] = {
204543,
},
["纳迦鱼叉"] = {
204579,
204580,
204586,
204587,
},
["穿刺纳迦三叉戟"] = {
204589,
},
["龟裂碎片"] = {
204592,
204602,
204603,
},
["穿刺维库战斧"] = {
204594,
},
["卡德加的护盾"] = {
204601,
},
["Fel Prison Summon Trigger"] = {
204606,
},
["Fake Shadow Death Grip"] = {
204612,
204615,
204620,
},
["邪能污秽立即击杀"] = {
204618,
},
["Ping Captured Vrykul Aura"] = {
204634,
},
["Ping Captured Vrykul"] = {
204639,
},
["大型屏障"] = {
204640,
},
["震荡大地"] = {
204647,
},
["小型屏障"] = {
204648,
375995,
375996,
},
["鲜血收割"] = {
204659,
204660,
265015,
265016,
1301686,
1301689,
},
["告别符文图腾"] = {
204662,
},
["符文图腾飞行"] = {
204663,
},
["符文图腾飞行移除"] = {
204664,
},
["国王姆嘎姆嘎入场对话"] = {
204671,
},
["国王姆嘎姆嘎离场对话"] = {
204678,
},
["Naga Intro Convo"] = {
204679,
},
["自然恢复"] = {
204680,
267277,
377796,
},
["Naga Outro Convo"] = {
204681,
},
["黑暗低语"] = {
214927,
},
["起始任务完成"] = {
204687,
204826,
},
["火焰灌注"] = {
204690,
409175,
409185,
410671,
},
["呼唤巨石"] = {
204693,
},
["毒蝎虫群"] = {
204697,
204698,
},
["生锈的钩子"] = {
204702,
},
["Iceblock 1.5"] = {
204704,
},
["勇士载具：传送"] = {
204706,
211273,
},
["气流漩涡"] = {
204713,
204851,
247049,
247051,
},
["背麻袋的女矮人"] = {
204716,
},
["艾黎"] = {
204720,
},
["Dummy Ping"] = {
258849,
263451,
},
["凤凰之箭"] = {
204734,
247048,
},
["放置贾德维克旗帜"] = {
204753,
204803,
204804,
204805,
204806,
204807,
},
["允许腐化施法"] = {
204755,
},
["Permanent Feign Death (NO Stun, Untrackable, Immune) var2"] = {
204758,
},
["猛烈邪能能量"] = {
204763,
},
["艾露恩的诅咒"] = {
204764,
},
["Maelstrom Fly In Intro Scene"] = {
204772,
},
["自我移除"] = {
204776,
},
["和米尔拉一起前往大漩涡"] = {
204780,
210079,
},
["Summon Test Burd DNT"] = {
204812,
},
["Warm Up Ulthalesh Scenario"] = {
204816,
},
["取消遁入黑暗"] = {
204818,
},
["Reverse Cast Ride Sea Giant Vehicle"] = {
204823,
},
["召唤海巨人载具"] = {
204824,
},
["邪能软泥怪"] = {
209020,
},
["召唤雷姆洛斯"] = {
204836,
205654,
205709,
},
["AI Cast"] = {
204838,
216405,
221256,
223321,
223450,
224157,
224358,
245758,
245892,
248161,
249811,
251360,
259573,
286075,
291551,
292582,
292957,
315621,
315632,
334306,
339418,
341334,
342343,
344628,
},
["邪能凝聚"] = {
204845,
204846,
204847,
228665,
228666,
228667,
},
["苏醒之根"] = {
204852,
},
["传送到河湾"] = {
204855,
},
["强化软泥"] = {
204856,
},
["雷特森的传送门"] = {
204857,
231030,
},
["召唤雷特森的传送门"] = {
204858,
},
["召唤雷特森"] = {
204860,
},
["主母咆哮"] = {
204869,
204907,
},
["激活奥术结界"] = {
204867,
},
["奥术结界"] = {
204868,
204887,
216836,
1234367,
1234368,
1234369,
1234370,
1234371,
1242202,
1242204,
1242205,
1242207,
1242209,
},
["鹰头小猫结界"] = {
204871,
211795,
},
["鹰头小猫恐惧"] = {
204872,
},
["冰冻皮肤"] = {
204875,
},
["Arane Ward Visual"] = {
204889,
},
["Cosmetic - Shadow Wall Flame"] = {
204891,
},
["矿脉之击"] = {
204931,
},
["变形BUG"] = {
204894,
220976,
},
["勇士：召唤载具（矿工）"] = {
204900,
227017,
},
["灵魂劈裂"] = {
204909,
217996,
},
["神罚者"] = {
204914,
216762,
},
["Sashj'tar Brainsucker Ping"] = {
204916,
},
["黑暗吸取虚空之神法术条"] = {
204919,
},
["复仇者之触"] = {
204920,
},
["炽天使祝福"] = {
204927,
210532,
213646,
225057,
225120,
248878,
290788,
290789,
},
["眼镜蛇毒液"] = {
204928,
},
["法律与秩序"] = {
204934,
},
["奥术之怒"] = {
212004,
389686,
},
["恐惧印记"] = {
204936,
},
["召唤纳拉雷克斯"] = {
204938,
205869,
219470,
},
["诅咒印记"] = {
204943,
204944,
},
["毁灭之风"] = {
204945,
335903,
335904,
384352,
388101,
466772,
469270,
},
["Dreamgrove Aura"] = {
204949,
},
["催眠云雾"] = {
204954,
},
["倒钩撕咬"] = {
204967,
},
["出血倒钩"] = {
204968,
},
["海巨人火炮射击"] = {
204977,
},
["海巨人火炮射击冲击"] = {
204978,
},
["神圣制裁"] = {
204979,
204980,
402971,
},
["Cosmetic - Oozeling"] = {
204985,
},
["探矿"] = {
204986,
},
["雷电风暴"] = {
205002,
266009,
266012,
266019,
266021,
266054,
266055,
},
["撞墙"] = {
205017,
},
["Infested Corruptor Visuals"] = {
205018,
},
["洪荒烈火"] = {
248208,
248313,
248315,
248352,
250136,
250138,
251606,
434588,
},
["烈焰飞舞"] = {
1275858,
},
["可控燃烧"] = {
280450,
421971,
424719,
},
["奥术侵蚀"] = {
210154,
215702,
},
["达拉然传送石"] = {
205040,
},
["Cosmetic Empowering Aura"] = {
205052,
},
["硫磺毁灭者核心"] = {
205053,
206528,
206529,
206530,
206531,
206532,
206533,
206534,
206535,
206536,
206537,
206538,
206539,
206540,
206541,
},
["圣光之土"] = {
205056,
},
["隐藏的力量"] = {
205057,
216864,
},
["联盟阵营转换"] = {
205062,
},
["部落阵营转换"] = {
205063,
},
["探测"] = {
205071,
205079,
205083,
205085,
205086,
205087,
205176,
205257,
205457,
},
["愤怒之盾"] = {
205082,
},
["虚空恐魔"] = {
205084,
},
["Down to Azsuna: Zone Title Client-Side Scene"] = {
205104,
},
["织刃"] = {
205106,
},
["侵掠突袭"] = {
205107,
205108,
},
["毁灭旋风"] = {
205115,
205116,
226386,
226389,
392561,
392563,
392565,
},
["召唤猎人向导"] = {
205137,
},
["草药师陷阱 - 茂盛的狐尾花"] = {
205139,
},
["魔性征召"] = {
205145,
1276947,
},
["怪味发酵"] = {
205147,
243943,
},
["强制装备"] = {
205152,
208779,
211764,
214715,
447467,
1246071,
},
["精灵之灾发动攻击"] = {
205153,
},
["Watcher"] = {
205158,
205162,
},
["激励怒吼"] = {
205163,
},
["邪能球茎光束"] = {
205166,
},
["山地双头怪装束行走"] = {
205174,
},
["一簇狐尾花"] = {
205177,
},
["灵魂雕像"] = {
278556,
278563,
278567,
},
["召唤黑眼"] = {
1251564,
},
["Down to Azsuna: Teleport at End of Client-Side Scene"] = {
205182,
},
["反抗"] = {
205186,
205197,
},
["死亡惩罚"] = {
205201,
348619,
403607,
403608,
},
["前往阿苏纳：召唤渡鸦形态卡德加"] = {
205204,
},
["墓穴之寒"] = {
205209,
},
["强能水滴"] = {
205213,
},
["强能水滴飞弹"] = {
205214,
},
["强能水滴飞弹 02"] = {
205215,
},
["强能水滴召唤"] = {
205216,
},
["静电水晶"] = {
205225,
205226,
205230,
205346,
},
["打破水晶"] = {
205227,
},
["Water Spout Spawn Aura"] = {
205229,
},
["邪皮巨怪死亡"] = {
205241,
206588,
206590,
206591,
206592,
206593,
206594,
206595,
206596,
206597,
206598,
206599,
206600,
206601,
206602,
},
["Cancel Ritual Spell Bar"] = {
205263,
},
["Infernal Spawn v2"] = {
205266,
205267,
227657,
},
["返转施法：火药桶"] = {
205269,
},
["Boss 3 Defeated Convo"] = {
205271,
},
["Boss 4 Intro Convo"] = {
205275,
},
["Energize (Long, DNT)"] = {
205281,
},
["Energize (Short, DNT)"] = {
205282,
},
["Energize (+Energy, DNT)"] = {
205284,
},
["火药桶引爆"] = {
205286,
},
["爬虫安全掉落"] = {
205288,
},
["毒蝎之赐"] = {
205289,
},
["埃辛诺斯之焰"] = {
205312,
},
["邪能之枪"] = {
205313,
205315,
233810,
233821,
},
["风领主之击"] = {
205320,
205414,
222029,
392983,
395519,
395521,
},
["Set Health (Random 15%-55%)"] = {
205322,
244971,
},
["失败的法术"] = {
205323,
},
["希尔瓦娜斯守护光环"] = {
205325,
},
["振奋怒吼"] = {
205326,
205327,
},
["阴霾"] = {
206758,
222876,
},
["Ping Jale"] = {
205333,
},
["飞向沉船海湾"] = {
205336,
},
["树脂软泥"] = {
205338,
},
["Phase Nixxer Tracking Flag"] = {
205349,
},
["恶魔猎手"] = {
205356,
212611,
217311,
462065,
},
["套索射击"] = {
205365,
},
["领航"] = {
205375,
288065,
},
["传送：英灵殿"] = {
213529,
228931,
232624,
},
["漂浮的萨吉塔罐子"] = {
205388,
},
["Luron - Assign Kill Credit"] = {
205389,
},
["复制幼崽"] = {
205396,
},
["Spearfishing Credit"] = {
205401,
},
["Luron - Summoned Aura"] = {
205402,
},
["长矛捕鱼"] = {
205405,
},
["绝望本能"] = {
205411,
205478,
358528,
},
["猎人近战"] = {
205413,
},
["重击光环"] = {
205416,
},
["建造中"] = {
205419,
315336,
},
["哀恸箭"] = {
348064,
355839,
459805,
459806,
459808,
},
["Globe of Azeroth Visual"] = {
205422,
},
["与海拉沟通"] = {
205424,
},
["Warm Up Scythe Scenario"] = {
205426,
},
["Flag Treasure Quests"] = {
205427,
},
["Bitestone Enclave Crystal - Assign Kill Credit"] = {
205428,
},
["Stonedark Grotto Crystal - Assign Kill Credit"] = {
205430,
},
["Rockcrawler Chasm Crystal - Assign Kill Credit"] = {
205431,
},
["Greystone Enclave Crystal - Assign Kill Credit"] = {
205432,
},
["Mucksnout Den Crystal - Assign Kill Credit"] = {
205433,
},
["标记射击"] = {
205441,
},
["猎人远程"] = {
205442,
},
["勇气之剑"] = {
208578,
},
["恶魔护甲"] = {
205444,
},
["持有长矛"] = {
205449,
},
["Conversation - Kathra Fight"] = {
205450,
205451,
205452,
205453,
205454,
205455,
205456,
},
["Despawn Kitten Ping"] = {
205463,
},
["火箭板捕鱼"] = {
205466,
222262,
},
["ID"] = {
205477,
205535,
},
["Nathanos Talking Head: Step 2"] = {
205479,
},
["Nathanos Talking Head: Step 3"] = {
205480,
},
["Nathanos Talking Head: Step 4 Part 1"] = {
205481,
},
["Nathanos Talking Head: Step 5 Part 1"] = {
205482,
},
["Nathanos Talking Head: Step 5 Part 2"] = {
205483,
},
["看到达古尔之怒的尸体"] = {
205489,
},
["Play Hub Intro Finale Scene"] = {
205490,
},
["Owlcat King Escort Dummy 1"] = {
205494,
},
["Owlcat King Escort Dummy 2"] = {
205496,
},
["Owlcat King Escort Dummy 3"] = {
205498,
},
["Owlcat King Escort Dummy 4"] = {
205506,
},
["Owlcat King Escort Dummy 5"] = {
205511,
},
["Conversation - Dreadlord Fight"] = {
205514,
},
["Nathanos Talking Head: Step 4 Part 2"] = {
205519,
},
["战地止血包"] = {
236262,
},
["1H Weapon Equipped Passive - Dagger"] = {
205524,
},
["死亡印痕"] = {
205531,
205616,
205619,
356712,
1293340,
},
["浓雾闪电"] = {
205534,
},
["漩涡之柱强化"] = {
205538,
},
["Abandon Quest - Marks"] = {
205540,
},
["幽灵光环"] = {
205543,
205544,
329441,
1286911,
},
["奥丁之怒"] = {
205545,
228902,
354128,
385059,
385060,
385062,
1223155,
1223156,
},
["召唤小虫图金斯"] = {
205550,
},
["日冕喷射"] = {
1238176,
},
["Lorna Talking Head 01"] = {
205555,
},
["Lorna Talking Head 02"] = {
205557,
},
["Lorna Talking Head 03"] = {
205558,
},
["Lorna Talking Head 04"] = {
205559,
},
["Lorna Talking Head 05"] = {
205560,
},
["Lorna Talking Head 07"] = {
205561,
},
["Coronal Ejection Visual"] = {
205563,
},
["Lorna Talking Head 06"] = {
205564,
},
["Rogers Talking Head 01"] = {
205565,
},
["Rogers Talking Head 02"] = {
205566,
},
["Rogers Talking Head 03"] = {
205568,
},
["Rogers Talking Head 04"] = {
205569,
},
["Lorna Talking Head 08"] = {
205570,
},
["Lorna Talking Head 09"] = {
205571,
},
["Kill Credit: Return to Dalaran"] = {
205575,
},
["看着我"] = {
205578,
},
["卖弄"] = {
205579,
426423,
426479,
449231,
},
["别看我"] = {
205583,
},
["梦魇召唤"] = {
205588,
223117,
223120,
},
["雄鹰之爪"] = {
205589,
208601,
},
["Maelstrom Pillar Empowerment FX"] = {
205591,
},
["瓦尔基拉的回音"] = {
205592,
205593,
},
["拘押"] = {
205596,
1224443,
},
["唤醒心魔"] = {
205598,
207128,
},
["冲刺跳跃"] = {
205601,
},
["混乱冲刺"] = {
205602,
207532,
211495,
},
["反转魔法"] = {
205604,
},
["Spawn Aura - Wyrmy Tunkins"] = {
205608,
},
["毒瘴"] = {
272540,
341457,
358624,
358633,
377582,
},
["黑化"] = {
205612,
},
["召唤海龟载具"] = {
205615,
},
["骑乘海龟载具"] = {
205617,
},
["Reverse Cast Ride Sea Turtle Vehicle"] = {
205618,
},
["烈焰净化"] = {
205625,
208770,
},
["无尽猎杀"] = {
205626,
208769,
},
["锯齿尖刺"] = {
205627,
208790,
208796,
212881,
311121,
},
["伊利丹之握"] = {
208175,
1233409,
1233417,
1233418,
1233579,
1233589,
},
["刺客信号枪"] = {
205635,
},
["邪魂顺劈"] = {
205646,
239352,
},
["邪能喷射"] = {
244390,
244414,
},
["图拉旺的寒霜腕轮"] = {
205659,
},
["狂野冲撞"] = {
205673,
392932,
392933,
392934,
},
["时空畸体"] = {
205674,
377826,
395552,
407552,
407569,
407570,
407572,
407602,
},
["奥蕾塞丝的高温"] = {
205675,
},
["安瑟瑞尔花丛"] = {
205685,
},
["入梦叶丛"] = {
205686,
},
["夏斯卡格草丛"] = {
205687,
},
["星光玫瑰丛"] = {
205688,
},
["凶暴野兽：蜥蜴"] = {
205691,
209967,
1218223,
},
["凶暴野兽：猩猩"] = {
205694,
208548,
},
["草药师陷阱 - 茂盛的安瑟瑞尔花"] = {
205695,
},
["Cue Pillar Charge Up and Path of Destruction"] = {
205696,
},
["重新开始护送"] = {
205700,
235176,
292203,
},
["延迟护送"] = {
205701,
235170,
},
["放置魔法路灯"] = {
205703,
},
["炽热灵魂"] = {
391144,
},
["时光珠"] = {
216030,
},
["草药师陷阱 - 茂盛的入梦叶"] = {
205712,
},
["草药师陷阱 - 茂盛的夏斯卡格草"] = {
205713,
},
["草药师陷阱 - 茂盛的星光玫瑰"] = {
205714,
},
["安古斯·雷酒"] = {
205719,
},
["Warrior Fake Death and Summon"] = {
205720,
},
["赤红渴望"] = {
205723,
},
["召唤伪造的神器"] = {
205724,
},
["放置贾德维克的旗帜"] = {
205732,
},
["Spawn Inconceivable"] = {
205739,
},
["潜袭喷发"] = {
208237,
208322,
341547,
342498,
},
["莫格拉什之盾"] = {
205742,
205776,
},
["Warrior Skyjump - Finish Jump"] = {
205744,
},
["投石车发射"] = {
205754,
205767,
},
["Arcane Barrier Post Visual"] = {
205764,
},
["灵龟守护 - 平静光环"] = {
205769,
},
["折磨锁定"] = {
205770,
205771,
},
["冷却模具"] = {
205778,
},
["熔炼金属锭"] = {
205779,
},
["折磨引爆"] = {
205780,
205794,
},
["制造金属锭"] = {
205781,
},
["元素"] = {
205787,
223054,
},
["凯尔丹纳斯的笔记 09-10"] = {
205789,
},
["Player Choice - Clear"] = {
205793,
227834,
},
["安放炸药"] = {
205799,
285725,
289951,
289952,
},
["压迫"] = {
205800,
328454,
1242182,
},
["Mining Trap - Felslate Outcropping"] = {
205802,
},
["Mining Trap - Enormous Felslate Seam"] = {
205804,
},
["Mining Trap - Massive Felslate Deposit"] = {
205805,
},
["装载源质矿石"] = {
205810,
},
["天空飞跃去往至高岭"] = {
205813,
205814,
},
["Tracking Quest - Highmountain Teleport"] = {
205815,
},
["血骨傀儡的腿甲"] = {
216140,
},
["Sylvanas Attack Conversation - Intro 01"] = {
205831,
},
["Sylvanas Attack Conversation - Outro 01"] = {
205832,
},
["Greymane Attack Conversation - Intro 01"] = {
205833,
},
["Greymane Attack Conversation - Outro 01"] = {
205834,
},
["Tame Beast (Mechanical) Visual"] = {
205835,
},
["修理投石车"] = {
205836,
262740,
262747,
},
["投石车伤害"] = {
205839,
},
["驼背五兄弟"] = {
205840,
},
["Ballista Spawn Effect"] = {
205841,
},
["梦境之中"] = {
205843,
206000,
206001,
206243,
},
["Cast - Plant Explosives"] = {
205846,
},
["派遣战舰"] = {
205847,
205966,
},
["联盟战列舰"] = {
205860,
},
["TEST Ride Ballista"] = {
205864,
},
["TEST Ballista Vehicle Missile"] = {
205867,
},
["召唤黑鸦堡垒钥匙"] = {
205873,
},
["Slam - Right Hand Aura"] = {
205879,
},
["Slam - Left Hand Aura"] = {
205882,
},
["TEST Flight Aura"] = {
205883,
},
["TEST Missile"] = {
205887,
},
["被包裹"] = {
209714,
},
["满帆"] = {
205909,
},
["Clomp Low"] = {
205911,
},
["Clomp Medium"] = {
205914,
},
["Clomp High"] = {
205915,
},
["施放神器召唤"] = {
205920,
},
["右舷火炮"] = {
205921,
},
["准备充分"] = {
1273396,
},
["军团免疫"] = {
205940,
},
["大德鲁伊的印记"] = {
205944,
},
["Bop High"] = {
205949,
},
["Bop Medium"] = {
205950,
},
["Bop Low"] = {
205951,
},
["活跃火炮"] = {
205959,
206163,
},
["加热空气"] = {
205960,
},
["左舷火炮"] = {
205961,
},
["释放气体"] = {
205962,
},
["部落战舰"] = {
205977,
},
["出售"] = {
205997,
},
["The Dreaming Player Appearance"] = {
206002,
},
["梦境幻影"] = {
206005,
},
["嗜睡"] = {
206006,
},
["克罗普尔的外套"] = {
206007,
},
["阻止觉醒"] = {
206008,
},
["Cancel/Complete Scene - Druid Cheers"] = {
206018,
},
["在船中"] = {
206024,
},
["召唤叮叮"] = {
206026,
},
["纪念闪闪"] = {
206028,
},
["碰拳"] = {
206029,
232854,
},
["击毁舰船"] = {
206048,
209429,
},
["长弓猛刺"] = {
206051,
},
["穿刺箭矢"] = {
206061,
},
["梦魇套装"] = {
206068,
},
["航行"] = {
206077,
206084,
},
["梦魇惊魂"] = {
206101,
206103,
206109,
},
["挑战者的力量"] = {
206150,
},
["挑战者的负担"] = {
206151,
},
["递送坚固的石头"] = {
206157,
206158,
},
["举起"] = {
206183,
211421,
258992,
280646,
287718,
386543,
409298,
419911,
424527,
445460,
1225014,
1233793,
1311785,
},
["传送到邮政长的办公室"] = {
206185,
},
["TURTLE 02 Bomb Create Bomb Creature"] = {
206199,
},
["引爆火药桶"] = {
206202,
},
["TURTLE 06 Bomb Time Cast at Bunny"] = {
206203,
},
["液态地狱火"] = {
206204,
206554,
206561,
206611,
206616,
206621,
206622,
206624,
},
["Powder Keg Visual Aura"] = {
206208,
},
["强化邪能束缚"] = {
206366,
209029,
209086,
},
["暗夜井实体"] = {
206225,
206255,
},
["古尔丹之眼"] = {
206226,
207718,
209324,
209463,
1250208,
},
["时间停止力场"] = {
208917,
},
["回到海龟旁边"] = {
206240,
},
["睡眠恐惧"] = {
206242,
},
["施放箱子召唤"] = {
206244,
},
["瘟疫盒子"] = {
206253,
},
["Encounter Bounds Aura (Intact Room)"] = {
206261,
},
["大德鲁伊"] = {
206300,
},
["Toogus Spawn Aura"] = {
206301,
},
["Toogus Vehicle Spawn Aura"] = {
206302,
},
["埃辛诺斯具象"] = {
206305,
221148,
221149,
221151,
226932,
227264,
227277,
227281,
},
["腐蚀流星"] = {
206308,
},
["灯光"] = {
206309,
227148,
},
["幻象之夜"] = {
206385,
206391,
467378,
},
["召唤蠕行生物"] = {
206314,
206489,
206550,
206551,
206643,
206644,
206646,
208695,
208784,
212832,
212876,
},
["投机取巧"] = {
206317,
209417,
},
["腐蚀荒芜"] = {
206323,
},
["荒野的召唤"] = {
361582,
361641,
361709,
361712,
362753,
362754,
},
["血腥气息"] = {
206333,
340682,
384665,
1285598,
},
["萨恩的锁链"] = {
281573,
},
["玛法里奥的印记"] = {
206353,
},
["召唤神器碎片"] = {
206359,
},
["传送门刷新"] = {
206368,
234803,
},
["Cosmetic - Spawn Legion Structure"] = {
206375,
},
["神器碎片飞弹"] = {
206379,
},
["Trigger Artifact Explosion"] = {
206381,
},
["窃取光明"] = {
206387,
206567,
216944,
},
["Conversation - Boss Fight Start Conversation"] = {
206394,
},
["制造圆球"] = {
206395,
},
["炸药鱼饵"] = {
206396,
226650,
},
["召唤守护者 - 布莱恩·铜须"] = {
206404,
},
["维持召唤守护者 - 布莱恩·铜须"] = {
206405,
},
["Kill Credit: The Skyhorn"] = {
206410,
},
["Marksman - Orestes Captured"] = {
206411,
},
["Location Kill Criteria"] = {
206414,
},
["Death Aura: Test Location"] = {
206415,
},
["第一滴血"] = {
206416,
},
["Cancel Criteria Spell"] = {
206418,
},
["Conversation - Boss Fight Final Phase Conversation"] = {
206426,
},
["Jandvik's Last Hope Update Aura"] = {
206428,
},
["灭战者"] = {
206436,
206439,
262161,
404529,
405698,
1223103,
1223108,
1223110,
},
["Shadowy Ghost Cosmetic Spawn Spell Green"] = {
206435,
},
["Abandon Quest - Arms Warrior"] = {
206441,
206445,
},
["Greetings Aura"] = {
206443,
206449,
206450,
},
["眼泪"] = {
206447,
},
["Execute Old God Spell Bar"] = {
206448,
},
["Dark Secrets - Brann Instruction 01"] = {
206451,
},
["Dark Secrets - Brann Instruction 02"] = {
206452,
},
["Dark Secrets - Brann Instruction 03"] = {
206453,
},
["处决！"] = {
206455,
206456,
},
["Boost 2.0 - Wait For Player"] = {
206457,
},
["碎裂灵魂"] = {
227042,
353069,
354002,
},
["召唤海斯·高岭"] = {
206461,
},
["Dark Secrets - Kill Credit A"] = {
206465,
},
["干涸的扎卡兹"] = {
206467,
},
["Kill Credit: Test Location"] = {
206468,
},
["移除蠕动的碎心魔"] = {
206469,
},
["天赋名称"] = {
206471,
},
["血滴子"] = {
206473,
207690,
},
["混乱顺劈"] = {
206475,
},
["能量放射"] = {
206476,
208628,
},
["释放力量"] = {
206477,
229511,
232697,
1226834,
1259196,
},
["恶魔食欲"] = {
206478,
210041,
},
["奥术渗流"] = {
206482,
206484,
206487,
214182,
},
["Despawn Legion Objects"] = {
206493,
206619,
},
["Death Aura: Crossroads Portal #1"] = {
206495,
},
["Kill Credit: Crossroads Portal #1"] = {
206496,
},
["共鸣壁垒"] = {
206497,
},
["萨格拉斯之焰"] = {
238074,
},
["撕裂的灵魂"] = {
229524,
229534,
230951,
230981,
262966,
267196,
267622,
278275,
325661,
337687,
},
["邪能挥发"] = {
206513,
206525,
216952,
216953,
},
["Despawn Creep"] = {
206542,
212833,
},
["翡翠梦境"] = {
206556,
206812,
370368,
371268,
371269,
373032,
375232,
},
["狂热者"] = {
206557,
219896,
219897,
219898,
},
["看管者"] = {
206559,
208095,
208098,
},
["清洁者"] = {
206560,
206570,
},
["寒冰凝视"] = {
223411,
},
["共鸣挥砍"] = {
257703,
},
["彗星冲击"] = {
206577,
206628,
},
["加快时间流逝"] = {
206578,
},
["减慢时间流逝"] = {
206587,
},
["扶正马车……"] = {
206605,
209013,
},
["时间释放"] = {
219964,
219965,
219966,
},
["梦魇根须"] = {
206625,
},
["收集谷物……"] = {
206631,
209039,
},
["整理箱子..."] = {
206632,
},
["扶起长凳..."] = {
206634,
},
["魅惑援救"] = {
206639,
233128,
245475,
245478,
},
["奥术猛袭"] = {
211428,
1231222,
1235368,
1235408,
},
["法力割裂"] = {
206645,
206711,
206748,
},
["晦暗灵魂"] = {
222209,
222222,
440042,
},
["梦魇之刃"] = {
206653,
206654,
206655,
206656,
209000,
209001,
209118,
211579,
211802,
341552,
341553,
341554,
341560,
341562,
342312,
342486,
342488,
},
["啮岩集市"] = {
206659,
206660,
},
["经验锁定"] = {
206662,
306600,
306715,
348443,
},
["边界支援"] = {
206666,
206667,
},
["Despawn Kitten Ping 2"] = {
206669,
},
["吞噬岩石"] = {
206671,
},
["破碎精华"] = {
212519,
332239,
332250,
332255,
},
["灼烧烙印"] = {
211633,
},
["自然的净化"] = {
206681,
},
["暗夜井的共鸣"] = {
206682,
},
["时间增进"] = {
206683,
},
["时间减缓"] = {
206684,
},
["眼镜蛇喷吐"] = {
255759,
},
["Boost 2.0 [Rogue|Sub] - Event - On Eviscerate With 5 Combo Points"] = {
206686,
},
["窒息浓雾"] = {
272004,
272005,
272006,
},
["首领火焰"] = {
206705,
},
["天角载具：维护"] = {
206714,
},
["Survival Hunter Vehicle: Maintain"] = {
206715,
},
["萨满载具：维护"] = {
206716,
},
["召唤随机载具"] = {
206718,
211271,
},
["从上古之战传送（至高岭）"] = {
206720,
234251,
234252,
234253,
},
["矿工载具：维护"] = {
206721,
},
["围攻紫喉"] = {
206724,
206726,
},
["Player Cast Scene Summon"] = {
206734,
208443,
},
["神圣烈焰"] = {
206735,
207036,
406545,
444548,
},
["邪能方尖碑"] = {
206737,
206841,
206875,
210273,
229946,
229947,
229951,
229952,
229953,
229990,
353602,
},
["Random Vehicle Pre (Zone Aura)"] = {
206759,
211272,
},
["净化恢复"] = {
206761,
},
["恐惧尖叫"] = {
206762,
465718,
},
["摧毁神像"] = {
206766,
},
["腐蚀软泥"] = {
206774,
206846,
358048,
358050,
},
["精华割裂"] = {
279449,
},
["梦魇虚空"] = {
206776,
},
["Cancel Ride Azuregale Paddlefoot"] = {
206781,
},
["腐化气息"] = {
206782,
207581,
207607,
267508,
271198,
273295,
},
["毒性薄片"] = {
206788,
206789,
206796,
215062,
},
["Brytag Quests Complete"] = {
206790,
},
["竞技场边界"] = {
206797,
},
["释放布里塔格"] = {
206800,
},
["从天而降"] = {
206803,
206804,
206959,
1233185,
1233187,
1233188,
1247163,
1247171,
1247188,
1247195,
1247199,
1247201,
},
["以太闪电"] = {
206814,
},
["哨兵"] = {
206817,
236348,
284721,
285846,
450369,
1253599,
1277684,
},
["净化之怒"] = {
206820,
206824,
206834,
215072,
},
["多汁盛宴"] = {
206835,
207502,
207503,
207505,
},
["维斯瑞兹的凝视"] = {
207627,
208533,
},
["Send Event - Orestes Death RP"] = {
206842,
},
["虚空浸染刀刃"] = {
206845,
},
["根深蒂固"] = {
206852,
233755,
287610,
},
["梦魇之触"] = {
206855,
},
["拾取腐化的加尼尔"] = {
206858,
},
["乌索尔出现"] = {
206862,
},
["守护者的觉醒"] = {
206863,
},
["觉醒"] = {
206865,
259322,
},
["腐蚀：虚幻现实"] = {
206876,
206878,
207160,
},
["污秽之水"] = {
206890,
},
["撕裂灵魂"] = {
330880,
},
["释放兽性"] = {
206910,
},
["召唤卡雷的影像"] = {
206916,
},
["饮血者"] = {
291338,
314980,
},
["奥术护甲"] = {
206932,
},
["PH Holy Words Trigger Serendipity On Other Holy Words"] = {
206950,
},
["刺豚鱼"] = {
206955,
206956,
},
["浮空城意志"] = {
206967,
},
["紧绷之握"] = {
374776,
},
["硬壳击碎"] = {
206972,
},
["召唤加尼尔的守护者"] = {
206979,
206981,
206982,
},
["突袭雷霆图腾"] = {
206992,
206993,
224824,
224827,
},
["迅疾闪电"] = {
207001,
},
["Legion Ship Cosmetic"] = {
207004,
213496,
217825,
235782,
},
["乌索尔"] = {
207007,
207937,
},
["头号挑战"] = {
207017,
},
["杀戮意图"] = {
207018,
252191,
},
["劝诫"] = {
207025,
},
["酷刑折磨"] = {
207029,
240798,
},
["触须鞭打"] = {
207041,
},
["撕裂现实"] = {
207129,
207133,
207134,
207135,
472704,
472854,
472860,
472864,
},
["Sashj'tar Cannon Aura"] = {
207050,
},
["Sashj'tar Cannon Aura Dead"] = {
207054,
},
["萨吉塔鱼叉"] = {
207059,
},
["冰冻之雾"] = {
207060,
222532,
},
["杀戮效率"] = {
207061,
},
["萨吉塔冲击"] = {
207064,
},
["不稳定的神圣能量"] = {
207066,
},
["泰坦之雷"] = {
207068,
207081,
207094,
},
["生命值34%时触发"] = {
207075,
},
["生命值99%时触发"] = {
207077,
207107,
207534,
209379,
209380,
},
["生命值99%"] = {
207078,
207109,
207535,
},
["生命值34%"] = {
207080,
},
["召唤：泰林守护者"] = {
207082,
},
["维持召唤：泰林"] = {
207083,
},
["圣火中烧"] = {
207086,
},
["潮汐之链"] = {
207088,
},
["_JKL - No Agro"] = {
207089,
},
["凶猛浪潮"] = {
207092,
},
["邪焰之手"] = {
207098,
},
["邪能之手"] = {
207101,
218209,
},
["取消骑乘里弗斯"] = {
207102,
224977,
},
["骑乘里弗斯"] = {
207103,
},
["符文调谐"] = {
207104,
221322,
},
["生命值16%"] = {
207105,
},
["生命值16%时触发"] = {
207106,
},
["一捆绷带"] = {
207115,
},
["绝望深渊"] = {
207117,
208483,
269965,
},
["海之牵引"] = {
207118,
210029,
210030,
210031,
210032,
210033,
},
["在达拉然召唤米尔拉"] = {
207124,
},
["在达拉然召唤风暴比克"] = {
207125,
},
["冰盖"] = {
207126,
},
["饥饿符文武器"] = {
207127,
},
["Random Power Boost Variant"] = {
207138,
},
["净化毁灭"] = {
207327,
},
["压制捕食"] = {
207144,
207149,
},
["虚空爆发"] = {
310003,
310004,
310011,
310012,
310015,
449664,
467998,
1228248,
1228250,
1252102,
1252104,
1252105,
1252107,
1264806,
},
["对话：瓦尔托伊到达"] = {
207152,
},
["迷雾覆盖"] = {
207154,
207155,
},
["泥鼻横行"] = {
207156,
207157,
},
["给予"] = {
207158,
227027,
227029,
},
["狗头人偷袭"] = {
207159,
},
["憎恶之力"] = {
207161,
207165,
211831,
},
["凛冬将至"] = {
207170,
207171,
391805,
},
["摧毁神器：狂徒潜行者"] = {
207176,
},
["摧毁神器：惩戒圣骑士"] = {
207177,
},
["摧毁神器：恢复德鲁伊"] = {
207178,
},
["摧毁神器：复仇恶魔猎手"] = {
207179,
},
["Mirror Image Spawn Cosmetic"] = {
207180,
},
["摧毁神器：浩劫恶魔猎手"] = {
207181,
},
["镜像死亡Cosmetic"] = {
207182,
},
["收复苍穹之角"] = {
207183,
207184,
},
["Ping Tyrande 1"] = {
207189,
},
["追随者：祝踏岚"] = {
207190,
207217,
},
["Ping Tyrande 2"] = {
207191,
},
["Ping Tyrande 3"] = {
207192,
},
["Ping Tyrande 4"] = {
207193,
},
["Kell Quests Accepted"] = {
207198,
},
["死亡之翼的武器"] = {
207201,
207202,
207204,
207205,
},
["波涛汹涌"] = {
207206,
},
["Ping Tyrande 0"] = {
207208,
225112,
},
["摧毁神器：萨斯多拉"] = {
207216,
},
["摧毁神器：泰坦之击"] = {
207218,
},
["追随者：美猴王"] = {
207219,
},
["追随者：安古斯·铁拳"] = {
207220,
},
["追随者：希罗"] = {
207222,
},
["追随者：赛莱拉·钢咏"] = {
207223,
},
["追随者：艾吉拉"] = {
207225,
},
["建造弩车"] = {
207227,
},
["临时鱼叉"] = {
207231,
},
["追随者：风暴召唤者米尔拉"] = {
207232,
211710,
},
["追随者：海达克西斯公爵"] = {
207233,
211707,
},
["追随者：赛莱托斯"] = {
207235,
},
["追随者：努波顿"] = {
207236,
},
["追随者：雷加尔·大地之怒"] = {
207237,
},
["追随者：斯卡迪乌斯"] = {
207238,
},
["追随者：阿瓦兰奇奥"] = {
207239,
},
["追随者：穆恩·大地之怒"] = {
207240,
},
["追随者：卡里杜斯"] = {
207247,
},
["追随者：裘碧卡·碎影"] = {
207248,
},
["追随者：奇拉·艾索尔"] = {
207250,
},
["追随者：辛菲儿·疫誓"] = {
207251,
},
["追随者：泽宁·斯米瑟"] = {
207252,
},
["追随者：艾瑞达双子"] = {
207254,
},
["充能雨滴"] = {
207255,
},
["蝙蝠产卵者"] = {
207257,
},
["玩家召唤瓦妮莎"] = {
207259,
207270,
},
["生命值5%时触发"] = {
207262,
},
["生命值5%"] = {
207263,
},
["翡翠之灵"] = {
207266,
},
["死亡结界"] = {
207273,
},
["迪托马斯出现"] = {
207276,
},
["奥术锁定"] = {
370678,
},
["Boost 2.0 - Drop Combat"] = {
207279,
},
["七狮群啸"] = {
207318,
},
["女王崛起"] = {
207285,
207288,
},
["苏拉玛"] = {
207286,
455253,
},
["Set Self to Deathwarder Phase"] = {
207287,
},
["阻滞之光"] = {
207293,
},
["摧毁神器：鲜血死亡骑士"] = {
207303,
},
["摧毁神器：冰霜死亡骑士"] = {
207306,
},
["摧毁神器：邪恶死亡骑士"] = {
207307,
},
["摧毁神器：平衡德鲁伊"] = {
207308,
},
["摧毁神器：野性德鲁伊"] = {
207309,
},
["摧毁神器：守护德鲁伊"] = {
207310,
},
["对话：萨鲁法尔"] = {
207312,
207463,
207466,
207747,
207848,
214279,
214958,
216190,
216191,
216199,
216201,
216202,
216203,
216207,
216208,
216238,
216239,
216280,
216281,
216283,
216284,
216285,
216286,
216287,
},
["淤泥喷射者"] = {
212027,
},
["摧毁神器：雄鹰之爪"] = {
207314,
231089,
},
["千魂之刑"] = {
207320,
},
["Tyrande and Elothir 1"] = {
207322,
},
["摧毁神器：奥术法师"] = {
207329,
},
["摧毁神器：火焰法师"] = {
207330,
},
["摧毁神器：冰霜法师"] = {
207331,
},
["摧毁神器：酒仙武僧"] = {
207332,
},
["摧毁神器：织雾武僧"] = {
207334,
},
["摧毁神器：踏风武僧"] = {
207335,
},
["摧毁神器：神圣圣骑士"] = {
207336,
},
["摧毁神器：防护圣骑士"] = {
207337,
},
["摧毁神器：戒律牧师"] = {
207338,
},
["摧毁神器：神圣牧师"] = {
207339,
210423,
},
["摧毁神器：暗影牧师"] = {
207340,
},
["泽菲鲁斯之魂"] = {
207341,
},
["奥达奇的设计"] = {
207343,
391409,
},
["偷来的精华"] = {
1244626,
},
["痛苦光环"] = {
207347,
1227151,
1227154,
},
["洪流之水"] = {
207348,
},
["迷雾幽灵"] = {
207351,
207524,
207527,
},
["磨砺战刃"] = {
207352,
},
["潮汐之母的抚慰"] = {
207354,
209950,
},
["十万火急"] = {
207355,
208416,
},
["复苏浪潮"] = {
207356,
},
["潮汐之池"] = {
207358,
},
["女王法令"] = {
207360,
302161,
302266,
302267,
},
["摧毁神器：堕落王子之剑"] = {
207361,
},
["日积月累"] = {
207362,
208205,
228948,
},
["摧毁神器：诅咒之喉"] = {
207363,
},
["波涛之力"] = {
207364,
209843,
},
["摧毁神器：烈焰之击"] = {
207365,
},
["Teleport Violet Citadel Spire Up - Broken Isles"] = {
207368,
},
["摧毁神器：诸天之拳"] = {
207369,
},
["Teleport Violet Citadel Spire Down - Broken Isles"] = {
207370,
},
["Boost 2.0 [Rogue|Assn] - Advanced Combat A - Watcher"] = {
207372,
},
["邪能天空"] = {
207373,
225515,
},
["摧毁神器：天启"] = {
207377,
},
["摧毁神器：逆风收割者"] = {
207378,
},
["摧毁神器：月神镰刀"] = {
207379,
},
["丰饶"] = {
207383,
1220518,
1248190,
1251294,
},
["春暖花开"] = {
207385,
},
["痛苦使者"] = {
351931,
358270,
},
["摧毁神器：奇袭潜行者"] = {
207388,
},
["摧毁神器：敏锐潜行者"] = {
207389,
},
["摧毁神器：元素萨满祭司"] = {
207390,
},
["摧毁神器：增强萨满祭司"] = {
207391,
},
["摧毁神器：恢复萨满祭司"] = {
207392,
},
["摧毁神器：痛苦术士"] = {
207393,
},
["摧毁神器：恶魔学识术士"] = {
207394,
},
["摧毁神器：毁灭术士"] = {
207395,
},
["摧毁神器：武器战士"] = {
207396,
},
["摧毁神器：狂怒战士"] = {
207397,
},
["摧毁神器：防护战士"] = {
207398,
},
["先祖活力"] = {
207401,
},
["凯尔丹纳斯的法术石"] = {
207402,
223622,
223768,
},
["Withered Guardian Aura Timer"] = {
207403,
},
["摧毁所有神器"] = {
207405,
},
["灵魂切削"] = {
216218,
},
["Zakajz Phase 2 Handler"] = {
207414,
},
["梦魇标记"] = {
207419,
},
["Ping Tyrande 5"] = {
207425,
},
["Ping Tyrande 6"] = {
207426,
},
["Tyrande Ride AshAlah"] = {
207427,
},
["萨瓦里克的杰作"] = {
207472,
},
["被魅惑的枯法者"] = {
207429,
},
["能量100%"] = {
207430,
285891,
},
["装备腐化了的加尼尔"] = {
207431,
},
["制造腐化的加尼尔备份"] = {
207432,
208482,
},
["能量50%"] = {
207434,
},
["魅惑移除昏迷"] = {
207436,
},
["能量75%"] = {
207437,
},
["阿格拉玛的步伐"] = {
226974,
1221408,
},
["Credit - Breach Absorbed"] = {
207449,
211693,
},
["神圣之隙"] = {
207452,
},
["Cosmetic Dissolve"] = {
207454,
},
["梦魇之种Spawn"] = {
207455,
},
["河湾灵魂之旅"] = {
207457,
},
["狩猎赌注"] = {
207461,
207473,
},
["神圣愤怒大型"] = {
207477,
},
["生命值35%"] = {
207479,
},
["生命值35%时触发"] = {
207480,
},
["传送自灵魂之旅"] = {
207483,
},
["取消熊形态"] = {
207484,
},
["Abandon Aura Cancels"] = {
207485,
225350,
},
["狩猎挑战完成"] = {
207489,
},
["聚焦虚空"] = {
207492,
244817,
244823,
244828,
244859,
244861,
},
["灌注能量 "] = {
207493,
},
["Credit - Energy Expelled"] = {
207494,
},
["过载聚焦虚空"] = {
207496,
},
["进入火炮"] = {
207497,
},
["鱼叉猛攻"] = {
207499,
207504,
},
["邪能散播器爆炸"] = {
207508,
},
["清扫"] = {
207513,
207531,
211897,
211907,
211948,
271691,
272097,
288850,
447506,
455216,
455371,
1219118,
},
["生命值65%时触发"] = {
207515,
},
["生命值65%"] = {
207517,
},
["生命值90%时触发"] = {
207518,
},
["生命值90%"] = {
207519,
},
["无尽愤怒"] = {
207528,
213479,
213480,
},
["Credit - Any Needle Destroyed"] = {
207529,
},
["痛苦忍耐"] = {
207549,
},
["传送 - 魔枢宝库"] = {
207551,
207901,
208013,
211719,
},
["图腾复生"] = {
255234,
},
["加尼尔"] = {
207561,
207562,
207563,
},
["响风峭壁"] = {
207571,
207572,
},
["掠夺尸体"] = {
207577,
207590,
},
["母亲之树的召唤"] = {
207582,
},
["神器知识增加"] = {
219978,
227852,
236477,
236488,
236489,
236490,
240745,
243176,
243177,
243178,
243182,
243183,
243187,
245133,
},
["制造妖术神像"] = {
207596,
},
["灰烬使者之光"] = {
207604,
},
["Kill Credit: \"Apex Predator\""] = {
207605,
},
["金色瓦格里的礼物"] = {
378279,
},
["梦境惊魂"] = {
207634,
207636,
207814,
},
["召唤凶猛的幼崽"] = {
207638,
},
["梦魇之锐"] = {
207663,
},
["集结咒符"] = {
207666,
},
["幼龙猎手"] = {
207670,
207671,
},
["守护者的降临"] = {
207672,
},
["能量追踪器"] = {
207677,
229929,
234632,
236630,
236633,
236634,
239338,
268745,
270561,
287213,
287243,
296465,
348739,
},
["融解"] = {
207679,
209267,
218089,
228572,
233280,
233680,
237075,
253647,
274467,
307478,
368161,
373572,
373574,
373575,
373576,
373577,
373621,
422617,
422632,
1230573,
1231037,
1233506,
1233690,
1246992,
1266417,
1292629,
},
["潜至潮汐王座"] = {
207683,
},
["军营"] = {
207688,
218416,
},
["衰弱蔓延"] = {
207689,
},
["召唤乌索尔"] = {
207691,
},
["共生之击"] = {
207694,
},
["移除遮蔽"] = {
207703,
},
["速度之魔"] = {
207704,
},
["刷新狼群"] = {
207708,
},
["ChannelCastDirected"] = {
207710,
},
["血石"] = {
207711,
211664,
211682,
1224133,
},
["提高物品等级"] = {
207713,
428324,
436448,
436449,
436450,
436451,
436452,
436453,
436454,
440514,
440538,
1219105,
},
["旅行者的背包"] = {
207725,
},
["Kill Credit: Kira Iresoul"] = {
207726,
209987,
},
["有酒同喝！"] = {
207733,
},
["Cosmetic - Combat Attack 2HL - With Impact"] = {
207735,
},
["暗影决斗"] = {
207736,
207756,
210558,
},
["黯淡前景"] = {
207737,
},
["火刑"] = {
207760,
},
["事件占位符"] = {
207746,
207797,
207798,
207839,
},
["Ping占位"] = {
207749,
207751,
},
["Event - Azuregos Healed"] = {
207750,
},
["艾索雷苟斯变形"] = {
207752,
207763,
207897,
},
["召唤艾索雷苟斯"] = {
207754,
207755,
207838,
211724,
211725,
},
["谈话占位符"] = {
207758,
207782,
207783,
207784,
207785,
207786,
207787,
207788,
207789,
207790,
211721,
211726,
},
["血石控制"] = {
207761,
209985,
},
["释放灰石之王"] = {
207774,
207828,
},
["弗吉达之怒"] = {
207776,
},
["卸除武装"] = {
207777,
386488,
386490,
390515,
},
["倾盆大雨"] = {
462486,
462488,
1252978,
},
["西奥尔之怒"] = {
207780,
},
["Ping Azuregos - Run to Librarium"] = {
207793,
208029,
},
["召唤食魂者阿莱利"] = {
207795,
},
["召唤对手"] = {
207796,
207823,
207829,
253669,
255336,
262608,
},
["神圣审判刷新"] = {
207799,
},
["被黑暗之王占据"] = {
207801,
},
["发送信号"] = {
207806,
},
["生命值为40时触发"] = {
207808,
},
["反应 - 生命值大于40"] = {
207809,
},
["庄严静夜合剂"] = {
207815,
208182,
210385,
},
["手枪光环"] = {
207817,
},
["Boost 2.0 - Temp - Damage Compensation"] = {
207822,
},
["联结"] = {
350400,
374539,
440761,
},
["Ping Azuregos - Run to Rift"] = {
207836,
},
["Conversation - Rift"] = {
207837,
211763,
},
["Ping Azuregos - Post-Librarium RP"] = {
207840,
},
["卡库善的风暴之鳞手甲"] = {
207844,
},
["卡加斯的献祭之手"] = {
207845,
207846,
},
["野兽之力"] = {
207852,
207854,
207855,
441841,
},
["第二项试炼"] = {
207858,
},
["遗弃"] = {
207860,
208172,
210060,
},
["震地之能"] = {
207863,
369611,
},
["风暴光环"] = {
207864,
207869,
207875,
},
["劲风怒号"] = {
207867,
},
["亚当的猎人印记光环 玩家名字"] = {
207874,
},
["夺舍寄魂"] = {
207882,
208364,
},
["怨灵变形"] = {
207884,
},
["埃鲁纳克与奔波尔霸相遇"] = {
207894,
},
["Ping Azuregos - Nexus Portal RP"] = {
207896,
},
["Create Shipment - Troop - Monk - Niuzao - Ox Initiate"] = {
207899,
},
["组建部队 - 砮皂的弟子 - 玄牛弟子"] = {
207900,
},
["召唤防御目标"] = {
207902,
},
["破冰熔岩爆裂"] = {
207904,
},
["莉娅小队成员"] = {
207905,
208528,
},
["强烈燃烧"] = {
215816,
},
["Aft Rope Beam Beam"] = {
207910,
},
["云瀑讲话"] = {
207911,
},
["拜拉尔刷新"] = {
207916,
},
["Ping占位符"] = {
207921,
},
["Fore Rope Beam Beam"] = {
207922,
},
["Summon Tak-Tak's Kite (TO Wandering Isle 1)"] = {
207924,
},
["Summon Tak-Tak's Kite (TO Wandering Isle 2)"] = {
207928,
},
["小鬼之手状态"] = {
207929,
},
["法术光环：金属锭"] = {
207931,
},
["Boost 2.0 [Rogue|Assn] - Advanced Combat B - Watcher"] = {
207933,
},
["法术光环：熔火炉渣"] = {
207935,
},
["法术光环：模具"] = {
207936,
},
["圣光之怒默认"] = {
207945,
},
["控制"] = {
207949,
211759,
251387,
251566,
255574,
321675,
442390,
1257999,
},
["萨洛拉丝的黑暗之击"] = {
386986,
},
["Kill Credit: The Grey One"] = {
207962,
},
["愤怒火花"] = {
207966,
},
["怒火聚焦"] = {
207982,
},
["Criteria: Barracks #1"] = {
207989,
},
["Cancel Aura: Barracks #1"] = {
207990,
},
["梅拉·高岭就在附近"] = {
207992,
},
["控制圣光之怒"] = {
207993,
207996,
},
["扭曲虚空的火焰"] = {
207995,
},
["扭曲虚空的冰冷"] = {
207998,
},
["扭曲虚空的冲击"] = {
207999,
},
["开始试炼"] = {
208000,
228814,
},
["躯壳中的力量"] = {
208002,
246978,
},
["Create Shipment - Troop - Monk - Xuen - Tiger Initiate"] = {
208016,
},
["组建部队 - 雪怒的弟子 - 白虎弟子"] = {
208017,
},
["Create Shipment - Troop - Monk - Chi-Ji - Crane Initiate"] = {
208018,
},
["组建部队 - 赤精的弟子 - 朱雀弟子"] = {
208019,
},
["Ping Tyrande 6.5"] = {
208020,
},
["Kill Credit: Ritssyn Flamescowl"] = {
208021,
},
["召唤梅拉"] = {
208022,
208023,
},
["召唤灰天"] = {
208024,
208025,
},
["塞弗斯的秘密"] = {
208052,
226262,
228005,
236763,
},
["召唤卡尔"] = {
208053,
},
["召唤动物"] = {
208062,
},
["召唤安古斯·铁拳"] = {
208063,
208417,
},
["召唤巨熊"] = {
208066,
210585,
423783,
},
["摧毁神器：圣光之怒"] = {
208067,
},
["取消召唤棕熊"] = {
208070,
208074,
208077,
},
["召唤大鹏"] = {
208073,
},
["召唤山猫"] = {
208076,
329850,
329851,
329885,
329888,
},
["寄生的暗影恶魔"] = {
208079,
210425,
221087,
221089,
},
["召唤赛莱拉·影心"] = {
208084,
},
["Credit - Portal Taken"] = {
208087,
},
["Kill Credit: Shinfel Blightsworn"] = {
208092,
},
["安德莉与埃鲁纳克交谈"] = {
208096,
},
["进入战斗对话"] = {
208104,
243034,
},
["临近起点对话"] = {
208105,
},
["中途对话"] = {
208106,
},
["临近终点对话"] = {
208107,
},
["伊瑟拉死亡对话"] = {
208108,
},
["对话 - 节点亲王"] = {
208110,
208111,
208112,
208113,
},
["发火"] = {
208115,
},
["碾死"] = {
208116,
208118,
208119,
208123,
258890,
258891,
258892,
258893,
259242,
259243,
},
["气恼"] = {
208117,
},
["越帮越忙"] = {
208122,
},
["取消追踪光环"] = {
208124,
228351,
232891,
241335,
},
["Shared Legion Invasion Complete/Abandon Spell"] = {
208129,
},
["召唤衰减水晶"] = {
208136,
},
["Shared Legion Invasion Complete/Abandon Spell 2"] = {
208138,
},
["骨质打击"] = {
208139,
},
["点亮火堆"] = {
208143,
1275548,
},
["开始"] = {
208144,
211066,
238601,
256838,
257387,
271648,
271941,
272068,
292066,
342976,
368837,
368839,
421539,
423655,
423733,
423812,
424179,
424511,
425367,
425797,
425877,
426103,
431564,
432906,
432960,
449599,
449600,
449601,
449602,
449603,
449649,
452135,
452140,
452141,
452159,
472364,
1215063,
1215064,
1230122,
1246458,
1248314,
1248315,
1248316,
1279986,
1317905,
1327605,
1327635,
1327636,
1327637,
},
["前往起点"] = {
208145,
228476,
},
["灵魂之旅切入"] = {
208150,
},
["Cancel T1 Tracking Aura"] = {
208152,
},
["Kill Credit: Ernest Carlisle"] = {
208153,
},
["取消衰减水晶"] = {
208155,
},
["传送到台地"] = {
208156,
},
["捕获"] = {
208159,
248965,
260536,
290695,
295903,
318207,
339745,
360720,
369947,
374651,
381562,
396205,
417894,
437581,
437653,
471344,
1224403,
1239174,
},
["灵魂之旅迷雾"] = {
208160,
},
["道格尔，永生之王的腰带"] = {
224166,
},
["传送至墓穴"] = {
208162,
},
["风暴蜜酒"] = {
208169,
208187,
218569,
218574,
233137,
233192,
},
["释放寄魂"] = {
208164,
},
["枯萎灵魂"] = {
1253842,
1293781,
},
["Barrens - Rescue Site #1"] = {
208178,
208180,
},
["Shared Completion/Abandon Spell 2"] = {
208183,
},
["Shared Completion/Abandon Spell 1"] = {
208184,
208311,
},
["灰角山羊"] = {
208185,
},
["黑暗之息"] = {
208186,
216264,
},
["TEMPLATE - Hearth Return Tech"] = {
208188,
},
["废弃的火枪"] = {
208193,
},
["隔绝怒火"] = {
208194,
208201,
208203,
208211,
},
["被绑住的山羊"] = {
208198,
},
["移除绳索"] = {
208204,
},
["猎豹之步"] = {
226014,
},
["拯救希罗事件"] = {
208212,
208233,
208234,
208235,
208236,
},
["诺甘农的预见"] = {
208213,
208215,
234797,
236374,
236375,
236380,
236430,
236431,
1221410,
1221413,
1221414,
1221415,
},
["斯凯塞克的坚守"] = {
208218,
},
["阿曼苏尔的智慧"] = {
208221,
214062,
},
["火枪弹幕"] = {
208226,
208227,
},
["鲜血盛宴"] = {
208230,
216421,
216423,
255239,
391386,
391389,
433537,
433825,
433827,
433828,
465275,
1308607,
1308698,
},
["Conversation: Give Elixir"] = {
208231,
},
["召唤希罗：召唤"] = {
208238,
},
["召唤希罗"] = {
208239,
208421,
},
["Create TH Conversation"] = {
208241,
215162,
215163,
215379,
215408,
215609,
216237,
228498,
231307,
232540,
232570,
232571,
246077,
246079,
246226,
246227,
247047,
247052,
247053,
247055,
250200,
250202,
251632,
251633,
251848,
251850,
251886,
251887,
262068,
262866,
268661,
275716,
},
["堪索尔会说话的脑袋"] = {
208249,
},
["奥术能量导管"] = {
208274,
210466,
},
["梦魇形态"] = {
208288,
208289,
},
["梦魇之尘"] = {
208290,
},
["Mirror Negative Clone"] = {
208293,
},
["Mirror Negative Clone Ride"] = {
208296,
208297,
},
["Death Aura: Rescue Site #1"] = {
208298,
},
["奥达奇战刃"] = {
208299,
208300,
208301,
208302,
208325,
},
["被占据的鱼人交谈"] = {
208309,
},
["Barrens - Portal #1"] = {
208313,
208314,
},
["托拉纳尔的蔑视"] = {
208323,
},
["取回戒指"] = {
208327,
},
["妄想"] = {
208332,
233291,
233292,
290021,
},
["意志控制"] = {
208330,
},
["添加毒药"] = {
208331,
208333,
},
["吸取……"] = {
208334,
208335,
234072,
234073,
},
["虚空割裂"] = {
1281453,
},
["污染倾泻"] = {
208355,
208362,
208363,
208386,
208387,
212124,
},
["联盟的英雄"] = {
208359,
},
["虚空回响"] = {
208369,
208413,
215669,
215875,
215879,
215918,
216295,
307236,
1225878,
1225879,
1239409,
},
["瓦里安特工对话"] = {
208377,
},
["残余"] = {
208378,
211151,
211154,
},
["阶段结束对话"] = {
208379,
},
["生命值49%时触发"] = {
208381,
},
["亡黯阴云"] = {
208392,
250243,
},
["召唤丽丽·风暴烈酒"] = {
208397,
},
["瓦莉拉的意志"] = {
208403,
},
["爆裂暗影冰块"] = {
208406,
},
["箭"] = {
208407,
372516,
373099,
373100,
373102,
373103,
373104,
373105,
373115,
373117,
373118,
373119,
},
["召唤赛莱拉"] = {
208419,
},
["Disc Mount Effect"] = {
208423,
},
["梦魇帷幕"] = {
208424,
},
["Stage 3 Outro Conversation"] = {
208425,
},
["Conversation: Mayla & Ulan 01"] = {
208429,
},
["Conversation: Mayla & Ulan 02"] = {
208430,
},
["腐蚀：坠入疯狂"] = {
208431,
},
["暗影萨特之步"] = {
208440,
224914,
},
["Val'sharah - Tyrande's Choice Scene - JSB"] = {
208444,
},
["暗影神像"] = {
208462,
},
["死疽鞭打"] = {
208470,
},
["产生怀疑"] = {
208478,
248709,
254335,
276677,
307006,
333669,
351415,
442045,
},
["The Necrodark - Wrap Up"] = {
208487,
},
["部落的英雄"] = {
208489,
253081,
},
["Stage 4 Intro Conversation"] = {
208490,
},
["Power in a Vessel 01"] = {
208492,
},
["Power in a Vessel 02"] = {
208493,
},
["Power in a Vessel 03"] = {
208494,
},
["克洛苏斯出现"] = {
208495,
},
["Power in a Vessel - Convesration Trigger"] = {
208497,
},
["吸取活力"] = {
208499,
208500,
208506,
211615,
211617,
214582,
218247,
293960,
293961,
293962,
293963,
293964,
293966,
294008,
294010,
},
["地震视角摇晃3秒"] = {
208509,
223751,
},
["灵魂结晶"] = {
208510,
},
["军团告别"] = {
208511,
},
["Stage 4 Krosus Conversation"] = {
208512,
},
["破碎海滩完成"] = {
208513,
208516,
},
["Generic - Register with Target as Health Listener"] = {
208518,
},
["Generic - Unregister with Target as Health Listener"] = {
208519,
},
["召唤莉娅"] = {
208521,
},
["取消莉娅光环"] = {
208526,
},
["Sylvanas Attack Conversation - Intro 02"] = {
208530,
},
["Greymane Attack Conversation - Intro 02"] = {
208531,
},
["Greymane Attack Conversation - Outro 02"] = {
208532,
},
["电涌保护器"] = {
208534,
},
["翡翠行者"] = {
208538,
},
["赫米特·奈辛瓦里 - 没穿裤子"] = {
208543,
},
["气泡效果"] = {
208553,
392725,
},
["Ping Tyrande 1 (Horde)"] = {
208555,
},
["Ping Tyrande 2 (Horde)"] = {
208556,
},
["Ping Tyrande 3 (Horde)"] = {
208557,
},
["Ping Tyrande 4 (Horde)"] = {
208558,
},
["召唤升降机载具"] = {
208560,
},
["Ping Tyrande 5 (horde)"] = {
208563,
},
["Ping Tyrande 6.5 (Horde)"] = {
208564,
},
["离开升降机"] = {
208565,
272524,
},
["腐化精华"] = {
317358,
1227102,
1255438,
},
["Kanthor Talking Head 1"] = {
208575,
},
["Kanthor Talking Head 2"] = {
208576,
},
["Kanthor Talking Head 3"] = {
208577,
},
["涅墨西斯"] = {
208579,
208605,
208607,
208608,
208609,
208610,
208611,
208612,
208613,
208614,
270471,
},
["升降机视角"] = {
208580,
},
["进食……"] = {
208584,
208585,
},
["鞣制石皮毛皮"] = {
208596,
},
["模糊视线"] = {
208597,
},
["扭曲的力量"] = {
352047,
352049,
363241,
},
["Ursoc's Lair: Reached Ursoc Conversation"] = {
208623,
},
["沉睡呼吸"] = {
208627,
},
["沉睡烟雾"] = {
208629,
},
["放弃传送"] = {
208630,
},
["召唤船只"] = {
208631,
262443,
270682,
271790,
273458,
287708,
},
["Rare Spawn Affix Selector"] = {
208636,
},
["代替卡雷的水晶"] = {
208638,
},
["雄鹰哨兵"] = {
208643,
},
["_JKL - Absorb Proc Test"] = {
208644,
},
["雄鹰放逐"] = {
208649,
},
["飞行眩晕"] = {
208651,
},
["凶暴野兽：雄鹰"] = {
208652,
208679,
208819,
240698,
},
["召唤讲述者"] = {
208676,
215170,
},
["Test Grip"] = {
208680,
},
["学习角斗士勋章"] = {
208682,
},
["角斗士勋章"] = {
208683,
},
["割裂咆哮"] = {
208685,
},
["公式列表：披风附魔"] = {
208686,
},
["地下城介绍对话"] = {
208687,
240707,
},
["Boss 03 Defeated Convo"] = {
208691,
},
["恐惧魔王的谎言"] = {
208693,
228224,
},
["Nightmare Spawn Cosmetics"] = {
208694,
},
["公式：魔网振荡器"] = {
208698,
},
["召唤树妖和树人"] = {
208700,
},
["下船"] = {
208702,
208703,
258828,
259019,
},
["Moonbeam State World (3x)"] = {
208704,
},
["米露恩小队成员"] = {
208708,
},
["Doomhammer Off-hand Appearance Aura"] = {
208715,
},
["守护者小队成员"] = {
208716,
},
["Doomhammer Off-hand Active"] = {
208717,
},
["公式列表：戒指附魔"] = {
208718,
},
["大分裂的回响"] = {
336217,
384087,
384088,
},
["毁灭痛击"] = {
208724,
},
["苦痛缠藤"] = {
208727,
},
["Doomhammer Off-hand Dissolving"] = {
208729,
},
["腐蚀：毁灭之影"] = {
208748,
208860,
},
["Ping Player Health"] = {
208752,
208753,
},
["召唤恶魔猎犬"] = {
208757,
208758,
208761,
},
["重殴专家"] = {
208762,
},
["Update Phase Shift and Despawn Summons (Demon Creator)"] = {
208768,
},
["花"] = {
208773,
211112,
226738,
226744,
226751,
226753,
228292,
},
["驼鹿守护光环"] = {
208781,
},
["库尔迪拉的新意志"] = {
208783,
},
["乌凡莫尔，丑陋者"] = {
208800,
},
["魔法宴会面具"] = {
208791,
1219468,
},
["摧毁神器：乌索克之爪"] = {
208792,
},
["梦魇来袭 - 放弃"] = {
208797,
208798,
208799,
},
["符文石"] = {
208811,
268500,
277867,
},
["临时挽具"] = {
208817,
208820,
},
["Quest Credit for Speaking to Tyrande at Shala'nir"] = {
208818,
},
["斯特顿的疯狂"] = {
208822,
},
["巨人之怒"] = {
208828,
},
["狱卒"] = {
208831,
209593,
212275,
},
["Kill Credit: Crossroads Portal #2"] = {
208832,
},
["Find the Book Credit"] = {
208833,
},
["Speak to Khadgar Credit"] = {
208834,
},
["公式：军团剥皮"] = {
208836,
},
["盖平的御酒"] = {
208840,
383700,
383701,
},
["分裂猛击"] = {
333939,
},
["暗夜宝珠"] = {
208862,
},
["施放位面"] = {
208864,
336454,
342365,
},
["辛多雷之怨"] = {
208871,
242690,
},
["符文束缚"] = {
208876,
},
["原初观察器"] = {
387035,
},
["暗影猎手的回复"] = {
208888,
},
["Kill Credit: Crossroads Portal #3"] = {
208894,
},
["晨风的附魔"] = {
208896,
},
["公式：远程大军之印"] = {
208897,
},
["德娅娜的附魔"] = {
208898,
},
["竖琴"] = {
208900,
},
["复苏之怒"] = {
208909,
},
["弧光连接"] = {
208910,
208915,
208924,
208930,
209023,
},
["哨兵的视野"] = {
208913,
},
["Joel Proxmap Debug"] = {
208919,
},
["Kill Credit: \"Delivering the Goods\" Objective 2"] = {
208921,
},
["Kill Credit: \"Delivering the Goods\" Objective 3"] = {
208922,
},
["末日难逃"] = {
455386,
},
["挑战者的仪式"] = {
208934,
},
["暗夜井"] = {
208936,
},
["烈焰降生"] = {
208938,
},
["Astromancer Skybox 1"] = {
208952,
},
["Astromancer Skybox 2"] = {
208955,
},
["Boost 2.0 [All] - Begin Scenario"] = {
208956,
},
["Astromancer Skybox 3"] = {
208957,
},
["揭示烈焰"] = {
208958,
208959,
208960,
208961,
208962,
},
["揭示暴雪"] = {
208965,
208966,
208967,
208968,
208969,
},
["上缴"] = {
208973,
208974,
227067,
},
["强化余烬"] = {
208978,
208979,
211111,
},
["莎拉达希尔的根须"] = {
208980,
},
["莎拉达希尔的滋养"] = {
208981,
},
["召唤瓦莉拉"] = {
209003,
},
["Conversation 1: Mayruna"] = {
209004,
},
["公式列表：高级披风附魔"] = {
209009,
},
["Kill Credit: Crossroads Portal #4"] = {
209010,
},
["公式列表：附魔伙伴"] = {
209012,
},
["公式列表：高级戒指附魔"] = {
209015,
},
["压制打击"] = {
269882,
274511,
355637,
355638,
},
["恐惧连结"] = {
209032,
210449,
},
["扶起长凳……"] = {
209038,
},
["整理箱子……"] = {
209040,
},
["Conversation 4: Solendra"] = {
209042,
},
["Conversation 3: Mythandros"] = {
209044,
},
["Conversation 2: Mardranel"] = {
209045,
},
["Owlkitten Perimeter (Spawn)"] = {
209048,
},
["Kill Credit: Crossroads Portal #5"] = {
209049,
},
["[DND] Start"] = {
209050,
},
["扭曲的传送门"] = {
209056,
209065,
},
["艾维娜的咏叹"] = {
209057,
},
["预兆降临"] = {
209058,
281718,
},
["猛然觉醒"] = {
209059,
},
["召唤瓦尔祖恩"] = {
209060,
209830,
},
["海加尔之风"] = {
209062,
209430,
},
["艾维娜的玩笑"] = {
209064,
227139,
},
["通往影血堡垒的传送门"] = {
209066,
},
["梦魇帷幕允许打断"] = {
209079,
},
["Kill Credit: Crossroads Portal #6"] = {
209081,
},
["Ping Echeyakee"] = {
209096,
},
["Kill Credit: Rescue Echeyakee"] = {
209100,
},
["梦魇碎片"] = {
209115,
},
["Kill Credit: Rescue Regthar Deathgate"] = {
209119,
},
["恐惧魔王"] = {
209142,
209148,
},
["气馁"] = {
209128,
},
["地狱之门"] = {
209129,
211325,
211326,
},
["Comet Test"] = {
209131,
},
["Wave FX"] = {
209132,
},
["Summon Wave (Center)"] = {
209133,
},
["Cosmetic - Layline A"] = {
209137,
},
["彗星"] = {
209141,
},
["幻灭猛击"] = {
209149,
},
["Illidari Stand: Jace Beam to Demon Ward"] = {
209151,
},
["Summon Wave (Left)"] = {
209155,
},
["Summon Wave (Right)"] = {
209156,
},
["黑化灵魂"] = {
440043,
},
["Scene: Enter Smolderon Throne"] = {
209159,
},
["神龙吐息"] = {
209162,
},
["减缓时间"] = {
209165,
240479,
306431,
361427,
},
["时间加速"] = {
209166,
306427,
361429,
363379,
383418,
396195,
396204,
417581,
1230571,
},
["守护者的反击"] = {
209173,
211984,
},
["宴会装束-顶点"] = {
209175,
},
["Kill Credit: Crossroads Portal #7"] = {
209176,
},
["圆柱飞溅"] = {
209184,
},
["Kill Credit: Rescue Tinkerer Sniggles"] = {
209185,
},
["邪咒伤口"] = {
209190,
},
["Flag Daily Cooldown Tracking Quest"] = {
209197,
},
["宴会装束：飞蛾"] = {
209213,
},
["宴会装束：角马"] = {
209214,
},
["治疗高烧"] = {
209215,
211353,
221988,
},
["真理堡垒"] = {
209216,
},
["严厉审判"] = {
209217,
},
["烈火奉献"] = {
209218,
379022,
},
["PH 躲闪攻击产生能量"] = {
209221,
209222,
},
["撕裂暗影"] = {
209223,
},
["坚毅真理"] = {
209224,
278076,
},
["信仰之盾"] = {
209225,
211903,
211905,
211912,
211913,
211914,
211915,
211916,
239295,
239296,
379017,
406101,
},
["正义的十字军"] = {
209226,
213570,
213571,
213572,
213573,
213574,
239293,
239294,
},
["End Cosmetic Combat Trigger"] = {
209227,
},
["布伦达尔的镣铐"] = {
209232,
},
["杀出暗影"] = {
209240,
},
["神秘射线"] = {
423746,
423771,
},
["Kill Credit: Defend Gold Road Tower"] = {
209243,
},
["沐浴烈焰"] = {
209250,
},
["Kill Credit: Rescue Erk"] = {
209253,
},
["角杯盖子"] = {
391370,
},
["脱缰邪能"] = {
209261,
},
["快速咒符"] = {
209281,
},
["正义牺牲"] = {
209285,
384820,
},
["Dungeon Workers Intro Rope"] = {
209286,
},
["黑暗毁灭"] = {
245059,
324170,
1304925,
1304929,
1304930,
1304947,
1316062,
},
["预言者努波顿"] = {
209289,
},
["时间回响"] = {
209292,
281328,
},
["宴会装束-凤凰"] = {
209303,
},
["寒冰薄片"] = {
209304,
},
["虚空之刃"] = {
1241285,
1245412,
},
["对话结束"] = {
209310,
},
["Wave Event Intro Conversation"] = {
209312,
},
["地下城工人打破绳索"] = {
209313,
209314,
},
["痛苦真理"] = {
209332,
209341,
},
["Boost 2.0 [Paladin|Ret] - Advanced Combat B - Watcher"] = {
209335,
},
["Boost 2.0 [Paladin|Ret] - Advanced Combat A - Watcher"] = {
209337,
},
["灵魂吸收"] = {
209343,
244978,
255517,
},
["邪能宝珠引导"] = {
209346,
},
["Worker Intro Convo"] = {
209347,
},
["Kill Credit: Defend Ratchet"] = {
209348,
},
["Boost 2.0 [Paladin+Priest] - On Shield"] = {
209353,
},
["Large Blue Aura with Windfury Base"] = {
209355,
226903,
},
["Intro Sequence Trigger"] = {
209363,
},
["Spawn Cosmetics"] = {
209367,
214746,
217166,
217191,
217250,
240130,
241351,
241353,
245088,
249105,
263443,
295107,
297562,
301016,
302083,
345265,
346697,
346791,
},
["蹒跚打击"] = {
209370,
356234,
},
["Kill Credit: Rescue Wenikee Boltbucket"] = {
209373,
},
["Boss 01 Intro Convo"] = {
209374,
},
["自律信仰"] = {
209376,
},
["渗透腐蚀"] = {
458017,
},
["秩序壁垒"] = {
209389,
},
["Boss 01 Intro Ularogg Cast"] = {
209390,
},
["Kill Credit: Crossroads Portal #8"] = {
209391,
},
["束缚咒符"] = {
209393,
264836,
264860,
},
["Boss 01 Intro Emerge"] = {
209394,
},
["魂"] = {
209399,
},
["Ping Yowlon - Pushing the Boundaries"] = {
209401,
},
["Kill Credit: Defend Oil Rig"] = {
209403,
},
["Event Trigger w/Validator"] = {
209408,
},
["Kill Credit - Arch-Desecrator Malithar"] = {
209411,
},
["PH - Ferocious Bite Refreshes Rake/Thrash Duration Below 25%"] = {
209414,
},
["Startalon Summon w/Validator"] = {
209415,
},
["Mayruna Ping w/Validator"] = {
209416,
},
["破坏魔引导"] = {
209419,
},
["绿皮的浸水腕轮"] = {
209423,
},
["破坏魔引导飞弹"] = {
209421,
},
["召唤银牙"] = {
209422,
},
["Dummy Ping Solendra and Mythandros"] = {
209424,
},
["制造研钵和捣杵"] = {
209425,
},
["开启鬼船"] = {
209428,
},
["烈焰之手"] = {
209435,
},
["凝血旋风"] = {
209436,
},
["Firework Launcher Anim Switcher"] = {
209437,
},
["奥术之手"] = {
209438,
},
["凝血水滴"] = {
209439,
209440,
209446,
},
["文本冷却"] = {
209442,
},
["梦魇灌注"] = {
209443,
209444,
},
["邪火引导"] = {
209448,
},
["割头者"] = {
209449,
260065,
},
["凯尔萨斯的绝招"] = {
209455,
},
["dummy string ID"] = {
209458,
},
["不灭怒火"] = {
209459,
},
["Worker Regrets Dropping Rope"] = {
209461,
},
["以一敌众"] = {
209462,
271547,
271548,
271550,
324872,
429637,
},
["Spawn Tentacles"] = {
209464,
},
["不稳定的血液"] = {
209466,
},
["不稳定的眼魔"] = {
209491,
},
["碾碎重击"] = {
209472,
},
["提尔的执行者"] = {
209474,
378285,
},
["水中漫步"] = {
209479,
},
["索拉丁之威"] = {
209480,
},
["瓦拉加尔鱼叉"] = {
209482,
209488,
},
["战术优势"] = {
209483,
209484,
378951,
1261051,
1261185,
},
["强化古尔丹之眼"] = {
211107,
},
["虫噬的尸体"] = {
209513,
},
["纳瓦罗格堵塞通道"] = {
209517,
},
["灯笼"] = {
209519,
322726,
},
["织雾古法"] = {
209520,
233502,
},
["召唤梅鲁娜"] = {
209521,
},
["召唤马德兰尼尔"] = {
209522,
},
["发出信号……"] = {
209523,
209524,
258830,
258831,
},
["生之酷刑"] = {
209526,
},
["泰坦之光"] = {
209528,
209539,
378405,
},
["召唤邪能污染之血"] = {
209529,
},
["Lookout Callout Convo"] = {
209531,
},
["Market Intro Convo"] = {
209536,
},
["信号船"] = {
209537,
},
["耐心"] = {
209538,
},
["扎卡兹之触"] = {
209541,
},
["Boost 2.0 [Hunter|Beast] - Advanced Combat A - Watcher"] = {
209542,
},
["Boost 2.0 [Hunter|Beast] - Advanced Combat B - Watcher"] = {
209543,
},
["强化献祭"] = {
387093,
},
["先王之志"] = {
209548,
209553,
},
["Boss Death Conversation"] = {
209552,
},
["触发博罗什"] = {
209555,
},
["Conversation: Gryan Stoutmantle"] = {
209558,
209875,
209961,
209970,
210021,
210201,
214092,
214102,
217624,
217625,
217630,
217631,
217633,
217635,
217638,
217639,
217653,
217654,
217657,
217658,
217660,
217661,
217662,
217663,
},
["防御措施"] = {
209559,
},
["灌注祝福"] = {
209883,
},
["邪钢马镫"] = {
233043,
},
["扎卡兹的腐化之血"] = {
209566,
209567,
},
["制造塔胡之石"] = {
209570,
},
["虚空顺劈"] = {
209573,
1280928,
},
["玩家失败表情"] = {
209575,
227053,
},
["Use - Correct Grave"] = {
209576,
},
["斯多姆卡的延伸"] = {
209579,
209732,
},
["Debug Speed Boost"] = {
209581,
},
["Worm Approach Convo"] = {
209582,
},
["禅意聚神茶"] = {
209584,
468430,
},
["Kill Credit: \"Estate Jewelry: Fascinating Fascinators\""] = {
209585,
},
["邪能领主"] = {
209600,
209601,
212292,
},
["剑刃奔涌"] = {
209602,
209613,
209667,
211335,
211337,
},
["狂风镜像"] = {
209614,
},
["消融"] = {
423480,
431131,
},
["破碎护甲"] = {
209619,
},
["梦魇心魔"] = {
209622,
},
["Boss 03 Intro Mystic Cast"] = {
209625,
},
["阿卡丽现身"] = {
209626,
},
["Summon Creep Area Trigger"] = {
209627,
209631,
209734,
209735,
209880,
209889,
209916,
209917,
210178,
210179,
210404,
210405,
211806,
216126,
216127,
219165,
232868,
234690,
234691,
250816,
255603,
255604,
264691,
272750,
272751,
281849,
300118,
300119,
312475,
312476,
326000,
326001,
351051,
351052,
},
["穿刺风暴"] = {
209628,
209630,
209671,
209675,
210534,
},
["Boss 03 Intro Convo"] = {
209629,
},
["前往达拉然"] = {
209633,
209634,
},
["审判官"] = {
209637,
212293,
},
["Conversation - Tomb Corruption - Precast"] = {
209638,
},
["Conversation - Pummeling Tendrils"] = {
209639,
},
["Conversation - Pummeling Tendrils - Precast"] = {
209640,
},
["Boss 03 Intro Emerge"] = {
209641,
},
["Boss 03 Intro Eats Mystic"] = {
209642,
},
["召唤欧瑞克 1"] = {
209652,
},
["召唤欧瑞克 2"] = {
209653,
},
["召唤欧瑞克 3"] = {
209654,
},
["召唤塔胡 1"] = {
209655,
},
["召唤塔胡 2"] = {
209656,
},
["召唤塔胡 3"] = {
209657,
},
["批量研磨安瑟瑞尔花"] = {
209658,
},
["批量研磨入梦叶"] = {
209659,
},
["批量研磨狐尾花"] = {
209660,
},
["批量研磨夏斯卡格草"] = {
209661,
},
["批量研磨星光玫瑰"] = {
209662,
},
["召唤高沃德 1"] = {
209663,
},
["批量研磨邪能球茎"] = {
209664,
},
["召唤高沃德 2"] = {
209665,
},
["召唤高沃德 3"] = {
209666,
},
["我是莎拉达尔，潮汐权杖"] = {
209668,
},
["Mending the Filter - Take Draughts and Cloth"] = {
209669,
},
["Kill Credit: \"Estate Jewelery: A Braggart's Brooch\""] = {
209673,
},
["切割漩涡"] = {
209676,
209678,
209741,
209742,
214985,
},
["凿毁"] = {
209679,
209681,
},
["Conversation - Ghost Vrykul Ritual"] = {
209680,
},
["纳瓦罗格跳下坑洞"] = {
209682,
},
["莎拉达尔，潮汐权杖"] = {
209685,
},
["Kill Credit: Galius Miremoore"] = {
209686,
},
["DH_Template_Basic"] = {
209688,
},
["埋地"] = {
209689,
},
["利爪德鲁伊"] = {
209690,
215200,
215202,
215203,
439460,
},
["多彩外壳"] = {
209691,
},
["暴怒！"] = {
209694,
209697,
210972,
263571,
1251429,
},
["严刑逼供"] = {
209695,
},
["Boss 04 Intro Convo"] = {
209698,
},
["Boss 04 Defeated Convo"] = {
209702,
},
["维库鬼魂场景"] = {
209705,
},
["狡诈契约"] = {
288964,
288981,
288989,
289007,
289014,
},
["召唤梦魇松鼠"] = {
209724,
},
["Complete Scene - Vrykul Ghost Scene"] = {
209726,
},
["林地保护者"] = {
209730,
209731,
},
["召唤博罗什"] = {
209737,
209845,
217789,
},
["Akaari Empowerment FX"] = {
209739,
},
["枭兽光环"] = {
209740,
},
["Portal Home Conversation"] = {
209743,
},
["邪能宝典"] = {
209756,
211082,
},
["净化……"] = {
209765,
209767,
234079,
234080,
},
["赤喉之咬"] = {
209782,
426591,
426593,
1309274,
},
["Ping NPCs for Defeat"] = {
209796,
},
["吞噬者之牙"] = {
209809,
209810,
209817,
209818,
209819,
},
["Arcane Shield State (Pink)"] = {
209811,
},
["Ping Azuregos"] = {
209821,
},
["蜘蛛挤压"] = {
209828,
},
["踩踏蜘蛛"] = {
246449,
311575,
},
["Arcane Web Beam (Boss)"] = {
209833,
},
["Arcane Web Beam (Trash)"] = {
209834,
},
["阿卡丽之魂"] = {
209835,
209836,
209837,
212204,
},
["博罗什到达"] = {
209844,
},
["冰刺弹幕"] = {
209846,
210996,
},
["Cancel Boros"] = {
209850,
},
["死疽溃烂"] = {
209858,
},
["岩浆柱"] = {
209860,
209861,
371789,
},
["重力牵引"] = {
209863,
209864,
209865,
209866,
},
["纷乱之风"] = {
388369,
388398,
388988,
},
["矿车水晶"] = {
209876,
},
["Doug Test - Teleport"] = {
209877,
},
["Custom AI - Player Aura"] = {
209878,
},
["制造卡德加的头发"] = {
209886,
},
["Serving Platter Male"] = {
209887,
216452,
},
["入口run"] = {
209888,
},
["Abandon Quest - Prot Paladin"] = {
209890,
209891,
},
["召唤激活的容器"] = {
209894,
},
["Force Cast Summon Vessel"] = {
209896,
},
["仆人面具"] = {
209898,
},
["Serving Platter Female"] = {
209901,
216450,
},
["狂热者的献祭"] = {
209902,
},
["锁定葛拉什"] = {
209903,
},
["Despawn Nightmares"] = {
209909,
},
["熔岩破裂"] = {
209920,
209926,
209930,
216368,
},
["梦魇引导"] = {
209925,
225565,
},
["水球装扮"] = {
209927,
},
["蠕行梦魇"] = {
209928,
210280,
},
["梦魇之握"] = {
209941,
212240,
},
["将盟友移出水球"] = {
209942,
},
["Scenario - Summon Orik 1"] = {
209943,
},
["召唤勒斯平"] = {
209944,
},
["Scenario - Summon Orik 2"] = {
209945,
},
["Scenario - Summon Orik 3"] = {
209946,
},
["拉娜的蔑视"] = {
209949,
},
["Scenario - Summon Cato 1"] = {
209952,
},
["Scenario - Summon Cato 2"] = {
209953,
},
["Scenario - Summon Cato 3"] = {
209954,
},
["召唤勒斯平仆从 1"] = {
209955,
},
["召唤勒斯平仆从 2"] = {
209956,
},
["旅行形态：雄鹿"] = {
209959,
},
["解放赛兰德拉"] = {
209962,
},
["水晶墙碰撞"] = {
209963,
209964,
},
["Spawn Blood"] = {
209965,
209966,
},
["举着玻璃酒杯"] = {
209976,
},
["检查玛洛恩祭坛"] = {
209977,
},
["召唤布罗尔·熊皮"] = {
209978,
210183,
212687,
},
["处理好的法力尘"] = {
209988,
},
["真言术：赎"] = {
209990,
},
["Exit Elevator (Cancel Scene)"] = {
209992,
},
["Cancel Execute Bar"] = {
209996,
},
["入座"] = {
210001,
},
["锋锐之刺"] = {
210003,
},
["General Trigger 46 to Hunter NPCs"] = {
210006,
},
["强化魔网药剂"] = {
210007,
},
["General Trigger 98 to Boss"] = {
210009,
},
["维持博罗什"] = {
210010,
},
["激活波鲁斯"] = {
210011,
},
["至高拯救"] = {
210016,
},
["Scenario - Summon Orik 1a"] = {
210036,
},
["Scenario - Summon Cato 1a"] = {
210043,
},
["Azshara's Power - Abandon Teleport"] = {
210044,
},
["Azshara's Power - Abandon"] = {
210045,
},
["Boost 2.0 [Warlock|Aff] - Advanced Combat A - Watcher"] = {
210051,
},
["Boost 2.0 [Warlock|Aff] - Advanced Combat B - Watcher"] = {
210052,
},
["强效保护祝福"] = {
210054,
210059,
},
["使自己进入嗜睡梦魇阶段"] = {
210058,
},
["NPCs Jumps Down Hole of Dungeon Intro"] = {
210061,
},
["替代徽记"] = {
210062,
},
["玩家净化"] = {
210063,
212420,
},
["进入暗影大厅"] = {
210064,
212422,
},
["Manawraith Cosmetic Channel"] = {
210069,
},
["Skip Fly-In Teleport"] = {
210076,
},
["移除伊森德雷的封印"] = {
210078,
},
["已召唤乔拉齐"] = {
210082,
},
["婆婆的信号枪"] = {
210084,
},
["Before We're Overrun: Doom Commander Beliash Dies 01"] = {
210087,
},
["Before We're Overrun: Taking Power 02"] = {
210091,
},
["Ping Illidari"] = {
210096,
},
["Jace Darkwaver Credit"] = {
210098,
},
["General Trigger 10 to Allies"] = {
210100,
},
["Hidden No More: Fel Lord Caza Dies 01"] = {
210101,
},
["货物"] = {
210106,
211129,
},
["Hidden No More: Taking Power 02"] = {
210107,
},
["General Trigger 16 to Allies"] = {
210111,
},
["Emperor's Gift - Abandon"] = {
210114,
},
["Emperor's Gift - Abandon Teleport"] = {
210115,
},
["批量研磨伊瑟拉莱之种"] = {
210116,
},
["Shadowy Ghost Visual V2"] = {
210118,
},
["Dummy Cone of Cold"] = {
210120,
},
["检查线索 2"] = {
210123,
},
["Dummy Frostbolt"] = {
210127,
},
["闪光的灯笼"] = {
210129,
211095,
},
["践踏冲锋"] = {
210131,
272272,
277530,
288518,
1255712,
1256086,
1257330,
1299674,
1299675,
1299676,
1299677,
1299679,
},
["真理守护者"] = {
210133,
1268904,
},
["狂风之手"] = {
210140,
},
["饱含泪水的萨维斯"] = {
210142,
},
["足迹：不可见"] = {
210149,
},
["毒性污秽"] = {
210159,
210164,
217828,
224719,
},
["死亡横扫"] = {
210152,
210153,
210155,
334107,
393054,
393055,
},
["足迹：看到光环"] = {
210163,
},
["制造月郡饮品"] = {
210169,
},
["Kill Credit: Choose a Sixth"] = {
210174,
210175,
},
["离开暗影大厅"] = {
210176,
212425,
},
["尖刺盾牌"] = {
210177,
213512,
277505,
},
["重组议会"] = {
210181,
},
["蓝焰专家"] = {
210182,
},
["召唤拉娜·巨蹄"] = {
210185,
210186,
},
["放弃选择"] = {
210188,
},
["军团之翼"] = {
210189,
},
["虚空形态 4"] = {
210196,
},
["虚空形态 3"] = {
210197,
},
["虚空形态 2"] = {
210198,
},
["虚空形态 1"] = {
210199,
},
["狂乱等级 1"] = {
210203,
},
["狂乱等级 2"] = {
210204,
},
["Infested Mind - Immunity Aura"] = {
210207,
},
["召唤守夜人"] = {
210208,
210209,
210210,
210211,
},
["Conversation: Ritssyn's Speech"] = {
210221,
},
["欢呼"] = {
210224,
216474,
241842,
387703,
418836,
419063,
436796,
453793,
453801,
453807,
466499,
1266756,
},
["General Trigger 15 to Allies"] = {
210225,
},
["梦魇释放"] = {
210234,
210236,
},
["流毒獠牙"] = {
210229,
},
["痛苦之网"] = {
210242,
210245,
210254,
215303,
218656,
},
["Conversation: Golarb's Speech"] = {
210244,
},
["抬着卡亚"] = {
210246,
},
["Despawn All Followers"] = {
210247,
},
["破坏道标"] = {
210253,
},
["被破坏"] = {
210257,
},
["General Trigger 20 to Allies"] = {
210259,
},
["奥术成长"] = {
210260,
},
["梦魇死亡"] = {
210262,
},
["Boss Reveal Scene: Prot Paladin"] = {
210269,
},
["浸水的卷轴"] = {
210270,
211087,
},
["Cancel/Complete Scene - Prot Paladin Boss Reveal"] = {
210271,
},
["古代保卫者"] = {
210272,
226021,
227115,
227116,
302664,
},
["瘫痪粉"] = {
210381,
},
["梦魇天空"] = {
210278,
},
["蜘蛛开始"] = {
210284,
},
["召唤梦魇恐魔"] = {
210289,
313721,
},
["梦魇荆棘"] = {
210311,
210312,
210316,
210331,
},
["蜘蛛变形"] = {
210292,
226055,
228523,
},
["鸟类变形"] = {
210293,
226039,
},
["神恩术"] = {
210294,
210303,
460422,
1270916,
},
["交互"] = {
210295,
217187,
223975,
233554,
243909,
265713,
266291,
268294,
268714,
268728,
270234,
271444,
274094,
274158,
274486,
274512,
275855,
282066,
282076,
282185,
282402,
283114,
287191,
287484,
295016,
299901,
304602,
304855,
309682,
310211,
318063,
320306,
320472,
324738,
325308,
328047,
329861,
334096,
337586,
340534,
340560,
346995,
347634,
349843,
363428,
363433,
363435,
363438,
363439,
369455,
382790,
415507,
427128,
472730,
1266542,
1283769,
1291362,
},
["循环狂乱"] = {
210297,
},
["Boost 2.0 [Hunter|Beast] - Set CD for BW for practice"] = {
210298,
},
["虚空形态基础"] = {
210299,
},
["A Ring Unbroken - Abandon Teleport"] = {
210300,
},
["A Ring Unbroken - Abandon"] = {
210301,
},
["荆棘之丛"] = {
210302,
},
["背负伤员"] = {
210304,
375817,
},
["强能冰霜引导"] = {
210306,
},
["暗翼形态"] = {
210308,
},
["变形消解"] = {
210309,
},
["Golden Ghost Visual V2"] = {
210310,
},
["暮光催眠"] = {
210313,
},
["潮汐巨兽击杀"] = {
210325,
},
["网行者"] = {
210327,
210644,
224833,
},
["野性变色龙雕文"] = {
210333,
},
["恐惧荆棘"] = {
210340,
210601,
},
["光明战士"] = {
210341,
},
["配方：熊熊烈焰雕文"] = {
210344,
},
["召唤魔刃幼豹"] = {
210348,
},
["追随者：岑塔布拉"] = {
210349,
},
["追随者：纳拉雷克斯"] = {
210350,
},
["追随者：布罗尔·熊皮"] = {
210351,
},
["追随者：赛兰德拉·林歌"] = {
210352,
},
["加入宴会 - 杰斯"] = {
210353,
212211,
},
["追随者：光明之翼"] = {
210354,
},
["追随者：米露恩"] = {
210355,
},
["追随者：哈缪尔·符文图腾"] = {
210356,
},
["追随者：雷姆洛斯"] = {
210357,
},
["返回达拉然"] = {
210358,
210359,
210360,
211980,
213022,
},
["General Trigger 99 to Allies"] = {
210364,
211697,
},
["隐形？"] = {
210365,
},
["Bird Transform Cast Initial"] = {
210366,
},
["抓住小蜘蛛"] = {
210367,
},
["拂晓的黑暗"] = {
210378,
210391,
},
["光明猛攻"] = {
210379,
},
["透心折磨"] = {
210382,
210384,
210386,
210387,
210406,
210409,
210445,
210456,
210458,
211258,
211259,
},
["跟我来，可爱的小家伙"] = {
210389,
},
["召唤枯法俘虏"] = {
210392,
},
["召唤精灵龙"] = {
210393,
219201,
},
["有毒的合剂"] = {
210397,
},
["拔箭……"] = {
210402,
},
["变形泽瑞西亚"] = {
210403,
},
["Return of the Light - Abandon Teleport"] = {
210419,
},
["Summon Anarys Actor Female"] = {
210420,
},
["Return of the Light - Abandon"] = {
210424,
},
["传送：暮光王座"] = {
210431,
},
["Summon Anarys Actor Male"] = {
210432,
},
["传送：暮光深渊"] = {
210434,
},
["召唤警惕的守夜人"] = {
210435,
},
["召唤笨拙的守夜人"] = {
210436,
},
["Stop Gul'dan!: Crusher Dies 01"] = {
210439,
},
["穆恩·大地之怒"] = {
210443,
},
["End of Phase 2"] = {
210457,
},
["Stop Gul'dan!: Taking Power 02"] = {
210461,
},
["协助杰斯"] = {
210468,
},
["启动水晶"] = {
210469,
},
["治疗10"] = {
210470,
},
["目标2完成"] = {
210474,
},
["开始阶段3"] = {
210475,
},
["逃脱大师"] = {
210476,
},
["Join the Party - Boja"] = {
210481,
212214,
},
["Forged in Fire: Immolanth Dies 01"] = {
210483,
},
["Forged in Fire: Taking Power 02"] = {
210486,
},
["Between Us and Freedom: Bastillax Dies 01"] = {
210493,
},
["Between Us and Freedom: Bastillax Dies 02"] = {
210496,
},
["Between Us and Freedom: Taking Power 02"] = {
210500,
},
["恶魔之力"] = {
210508,
},
["Marksman Temp Quiver Passive"] = {
210509,
},
["Objective 3 Boss Slain Convo"] = {
210511,
},
["Phase 3 - Boss Defeated"] = {
210512,
},
["召唤月之守卫俘虏"] = {
210513,
},
["激活邪能目标"] = {
210514,
},
["坐在椅子里"] = {
210518,
271243,
279054,
},
["Summon Anarys Quest Boss Male"] = {
210521,
},
["Summon Anarys Quest Boss Female"] = {
210522,
},
["中毒！"] = {
210524,
},
["Able to Raise Glass"] = {
210531,
},
["鼓舞守夜人"] = {
210543,
210554,
},
["Ping for Anarys Male"] = {
210545,
},
["剃刀之翼"] = {
212842,
222140,
222142,
222143,
228743,
317908,
319275,
},
["Condition Aura"] = {
210548,
212732,
328044,
329045,
333934,
338281,
342029,
342030,
},
["网状射线 "] = {
210550,
},
["荒野仪式"] = {
210552,
},
["敏锐本能"] = {
210557,
},
["Build Troop - Warlock A - Black Harvest Acolytes"] = {
210562,
},
["组建部队 - 恶魔卫士"] = {
210567,
},
["锋锐利齿"] = {
210570,
},
["野性之力"] = {
210571,
},
["阿莎曼的能量"] = {
210579,
210583,
},
["Ping for Anarys Female"] = {
210587,
},
["Anarys Guardian Aura"] = {
210596,
},
["春季大扫除"] = {
210598,
},
["扫视空地"] = {
210605,
},
["战斗之歌"] = {
338518,
338522,
},
["法力渴求"] = {
210615,
},
["毁灭梦魇"] = {
210617,
},
["翡翠传送门"] = {
210625,
},
["艾森娜的祝福"] = {
210633,
},
["重锤打击"] = {
210635,
},
["硬化之根"] = {
210638,
},
["玛洛恩的讲话"] = {
210647,
},
["风暴波浪"] = {
210648,
},
["阿莎曼的庇护"] = {
210650,
210655,
213557,
214274,
},
["余烬图腾"] = {
297590,
},
["暗影痛击"] = {
210676,
210686,
},
["锁定随机目标"] = {
210685,
210744,
210746,
},
["紫色巢蛛"] = {
210692,
},
["黄色巢蛛"] = {
210693,
},
["阿莎曼之咬"] = {
210702,
},
["暗影缠绕"] = {
210703,
},
["Ping Shae"] = {
210708,
},
["神圣审判 "] = {
210715,
210718,
},
["阿莎曼的狂乱"] = {
210722,
210723,
217363,
217364,
},
["解缚仪式"] = {
210724,
210763,
210768,
},
["大法师之触"] = {
210725,
343215,
},
["艾露尼斯的印记"] = {
210726,
},
["超能缓速"] = {
210730,
210732,
},
["图雷"] = {
210734,
},
["介绍"] = {
210739,
403714,
},
["尾声"] = {
210742,
},
["静电风暴"] = {
210747,
},
["灵狐守护"] = {
210751,
1219162,
1223907,
},
["龙鹰守护"] = {
210752,
},
["灵猴守护"] = {
210753,
435533,
},
["蝰蛇守护"] = {
210754,
},
["Warm Up For Holy Paladin Acquisition Scenario"] = {
210769,
},
["潮汐仪式"] = {
210773,
210876,
},
["至黯梦魇"] = {
210786,
},
["扭曲暗影"] = {
316632,
316642,
316644,
316645,
316647,
316648,
},
["升腾之雷"] = {
210804,
},
["水之光环"] = {
210809,
},
["配方：批量研磨伊瑟拉莱之种"] = {
210810,
},
["配方：批量研磨安瑟瑞尔花"] = {
210811,
},
["配方：批量研磨入梦叶"] = {
210812,
},
["配方：批量研磨狐尾花"] = {
210813,
},
["配方：批量研磨夏斯卡格草"] = {
210814,
},
["配方：批量研磨星光玫瑰"] = {
210815,
},
["配方：批量研磨邪能球茎"] = {
210816,
},
["召唤梯子"] = {
210821,
},
["潮汐仪式地震"] = {
210823,
},
["Final Boss Defeated Convo"] = {
210828,
},
["军团钓鱼"] = {
210829,
271672,
271673,
},
["Final Boss Convo Complete"] = {
210834,
214499,
},
["就在脚下"] = {
210837,
},
["Generic Solo Experience Confirmation Dialogue"] = {
210839,
},
["Ping Ly'leth 03"] = {
210843,
},
["接骨"] = {
210849,
211926,
221991,
},
["阿彻鲁斯披风"] = {
210862,
},
["元素突袭"] = {
210853,
},
["毒蛇结界专注"] = {
210855,
247571,
},
["邪能伤口"] = {
210860,
},
["唤醒文本"] = {
210871,
210872,
},
["组建部队 - 法师 水元素"] = {
210878,
},
["组建部队 - 法师 学徒"] = {
210881,
},
["组建部队 - 法师C"] = {
210882,
},
["组建部队 - 死亡骑士 - 食尸鬼"] = {
210883,
},
["组建部队 - 死亡骑士 - 黑锋骑士"] = {
210884,
},
["组建部队 - 死亡骑士C"] = {
210885,
},
["组建部队 - 恶魔猎手 - 灰舌战士"] = {
210886,
},
["组建部队 - 恶魔猎手 - 伊利达雷精锐"] = {
210887,
},
["组建部队 - 恶魔猎手C"] = {
210888,
},
["组建部队 - 德鲁伊 树妖"] = {
210889,
},
["组建部队 - 利爪德鲁伊"] = {
210890,
},
["洁儿之角"] = {
210983,
},
["组建部队 - 德鲁伊 林地守护者"] = {
210892,
},
["组建部队 - 猎人 弓箭手"] = {
210893,
},
["组建部队 - 猎人 追踪者"] = {
210894,
},
["组建部队 - 猎人C"] = {
210895,
},
["组建部队 - 圣骑士 白银之手侍从"] = {
210898,
},
["组建部队 - 圣骑士 白银之手骑士"] = {
210899,
},
["组建部队 - 圣骑士C"] = {
210900,
},
["组建部队 - 牧师 - 助祭"] = {
210901,
},
["组建部队 - 牧师 - 狂热者"] = {
210902,
},
["组建部队 - 牧师C"] = {
210903,
},
["组建部队 - 潜行者 - 盗匪"] = {
210904,
},
["组建部队 - 潜行者 - 海盗"] = {
210905,
},
["组建部队 - 潜行者C"] = {
210906,
},
["组建部队 - 萨满祭司A - 唤地者"] = {
210907,
},
["Create Garrison and Confirm Solo Experience Package"] = {
210908,
},
["Build Troop - Shaman - Lesser Elementals"] = {
210909,
},
["组建部队 - 萨满祭司C - 升腾者"] = {
210910,
},
["组建部队 - 战士 - 瓦拉加尔候选者"] = {
210911,
},
["组建部队 - 战士 - 女武神"] = {
210912,
},
["组建部队 - 战士C"] = {
210914,
},
["根脉相连"] = {
210946,
},
["正在治疗"] = {
210925,
210926,
381536,
},
["静电附着"] = {
211062,
390286,
390335,
390338,
390437,
390438,
396004,
412610,
412611,
412612,
415214,
},
["潜行打击"] = {
210929,
212428,
},
["酒仙财运"] = {
210930,
},
["梦魇凝视"] = {
311520,
311522,
311523,
},
["暗影之心"] = {
210932,
212352,
212458,
},
["奥丁怒火"] = {
210935,
211393,
},
["Create Shipment - Troop - Demon Hunter - Illidari Adept"] = {
210943,
},
["Create Shipment - Troop - Druid - Dryads"] = {
210945,
},
["树苗幻象"] = {
210947,
},
["制造物品 - 部队- 圣骑士 - 白银之手学徒"] = {
210954,
},
["制造物品 - 部队- 圣骑士 - 白银之手骑士"] = {
210955,
},
["溶解净化"] = {
210988,
},
["雷霆之火枪管"] = {
210993,
},
["Ping Elder 2"] = {
210997,
},
["Ping Elder 3"] = {
210998,
},
["虚空伤口"] = {
1272936,
},
["威能"] = {
211005,
},
["更新心跳上的交互"] = {
211024,
},
["Ping Elder Reverse Cast 2"] = {
211030,
},
["Ping Elder Reverse Cast 3"] = {
211031,
},
["Ping Dreadlord"] = {
211035,
232762,
},
["套装特效占位"] = {
211039,
211041,
211042,
211045,
211047,
211050,
211054,
211074,
211075,
211077,
211092,
211104,
211140,
211142,
211149,
211150,
211165,
211170,
211172,
211181,
211340,
211379,
211386,
211394,
211395,
211404,
211411,
211415,
211417,
211418,
211423,
211427,
211430,
211436,
211438,
211444,
211448,
211553,
211554,
211556,
211563,
211638,
211640,
211646,
211654,
211661,
211663,
211667,
211668,
211671,
211673,
211951,
211963,
211987,
211992,
211993,
212002,
212003,
212005,
212007,
212017,
212018,
212149,
212156,
212157,
212158,
212237,
212244,
232469,
},
["取消骑乘载具"] = {
211044,
211072,
234101,
308988,
310156,
},
["State Visual Bug"] = {
211055,
},
["Adam's Hunter's Mark Everything"] = {
211059,
},
["玛洛恩到来"] = {
211069,
},
["开始引导"] = {
211070,
237909,
},
["脱水践踏"] = {
226816,
},
["黑暗护盾"] = {
211096,
},
["暗影之喉"] = {
211099,
238109,
},
["食物"] = {
211103,
216338,
327697,
327699,
354761,
396918,
432577,
},
["肮脏之手"] = {
211105,
},
["艾泽拉斯的末日"] = {
211106,
},
["召唤者的才能"] = {
211108,
},
["破裂的联结"] = {
294366,
294369,
294373,
345902,
1219550,
1219551,
1219554,
},
["地狱熔炉"] = {
211119,
},
["恐惧利齿"] = {
211123,
215111,
},
["黑鸦大乱斗"] = {
211128,
211197,
220098,
},
["坚实决心"] = {
211131,
},
["妖精之尘"] = {
211134,
211364,
319214,
332913,
342397,
},
["腐溃之风"] = {
264572,
355127,
355128,
},
["召唤喝醉的法师"] = {
211143,
},
["开放链接"] = {
211144,
},
["被穿刺！"] = {
211153,
1282228,
},
["召唤鳞卫"] = {
211157,
211159,
211163,
211164,
211166,
211167,
211175,
211281,
},
["小鬼激励"] = {
211158,
416230,
},
["自然防御"] = {
1233585,
},
["制造半瓶魔力酒"] = {
211168,
},
["搜索恶魔"] = {
211184,
},
["时光冻结"] = {
211187,
},
["腐败之息"] = {
211188,
211189,
241879,
},
["Arcane Energy Big Fill"] = {
211201,
},
["奥术切割者"] = {
211204,
211217,
211221,
211424,
1277975,
1277978,
1277979,
1277980,
},
["Arcane Energy Small Fill"] = {
211206,
},
["5P-2x3D启动"] = {
211207,
},
["强力专精"] = {
211211,
211214,
211215,
211222,
211223,
211225,
211226,
211227,
211228,
211229,
211230,
211231,
211232,
211233,
211234,
211235,
211236,
211237,
211238,
211239,
211240,
211241,
211242,
211243,
211244,
211245,
211246,
211247,
211248,
211249,
211250,
211251,
211252,
211253,
211254,
211255,
292644,
},
["风暴峡湾之王"] = {
211212,
211213,
},
["牺牲品"] = {
211218,
211219,
217005,
228906,
387601,
},
["正在下载"] = {
211257,
},
["熊怪载具：维持"] = {
211270,
},
["勇士：召唤载具（熊怪）"] = {
211276,
},
["Boost 2.0 [Warrior|Arms] - Advanced Combat A - Watcher"] = {
211277,
},
["自上古之战传送而来（瓦尔莎拉）"] = {
211278,
234248,
234249,
234250,
},
["Boost 2.0 [Warrior|Arms] - Advanced Combat B - Watcher"] = {
211279,
},
["获得血液样本"] = {
211284,
211467,
},
["击杀所得：与苍穹会谈谈"] = {
211287,
},
["纳萨尼斯 - 装饰附魔"] = {
211288,
},
["熊爪"] = {
211290,
211292,
},
["汲取之血"] = {
211291,
},
["阿克萨拉克斯姿态"] = {
211294,
},
["暗夜精灵载具：维持"] = {
211301,
},
["勇士：召唤载具（暗夜精灵）"] = {
211302,
},
["神器耐力"] = {
211309,
},
["Q:42128 Abandon"] = {
211312,
},
["沙拉·泰斯特"] = {
211318,
237549,
},
["代偿"] = {
391124,
},
["Item - Hunter T19 Marksmanship 4P Bonus"] = {
211322,
},
["Item - Hunter T19 Marksmanship 2P Bonus"] = {
211331,
},
["疯狂突袭"] = {
211338,
211339,
},
["Troubled Air Visual"] = {
211341,
},
["聚变高压"] = {
211343,
},
["Empyrean Arcane Beam (Cosmetic)"] = {
211350,
},
["自读"] = {
211366,
},
["Hammer Ghostly Visual"] = {
211367,
},
["扭曲生命之触"] = {
211462,
},
["Evil Butler Ability Callout 01"] = {
211371,
},
["Evil Butler Ability Callout 02"] = {
211372,
},
["Good Butler Ability Callout 01"] = {
211376,
},
["Whirlwind Area Trigger Aura"] = {
211377,
},
["Good Butler Ability Callout 05"] = {
211378,
},
["卡琳迪丝的影像"] = {
211380,
},
["Maniac Ability Callout 01"] = {
211381,
},
["战友"] = {
211390,
},
["沉重的石头"] = {
211392,
211413,
211465,
},
["召唤苏拉玛流亡者"] = {
211396,
},
["勇士：召唤载具（树妖）"] = {
211397,
},
["树妖载具：维持"] = {
211398,
},
["游移余烬"] = {
402736,
402745,
},
["狡诈撤退"] = {
211414,
211416,
},
["舒展之风"] = {
211419,
},
["连击大师"] = {
211432,
401299,
401301,
},
["召唤玛洛恩"] = {
211445,
},
["林中一木"] = {
211446,
211447,
211580,
},
["掉落的石头"] = {
211458,
211460,
},
["生物进食"] = {
211459,
},
["Ping Whirlwind to Move"] = {
211468,
},
["掉在这里"] = {
211469,
},
["轻蔑之触"] = {
211487,
},
["瓦尔莎拉上古战争光环"] = {
211474,
},
["树之载具：维持"] = {
211479,
},
["Highmountain War of the Ancients Aura"] = {
211481,
},
["Thwen Encounter Transition Self"] = {
211482,
},
["勇士：召唤载具（树）"] = {
211483,
},
["雷霆射击"] = {
211484,
211486,
213379,
},
["紧急问题"] = {
211485,
},
["咒符掌握"] = {
211489,
},
["Victory Condition Area Aura"] = {
211490,
},
["荆棘缠绕"] = {
1266013,
},
["裂魂冲刺"] = {
211494,
},
["White Fluffy Cloud Transform"] = {
211500,
},
["神圣宝珠闪光"] = {
211502,
},
["多萝茜"] = {
211506,
},
["命源"] = {
211508,
211509,
211510,
},
["Electrosnack"] = {
211515,
211516,
},
["Troubled Air Victory Reward (Shrine 01)"] = {
211517,
},
["铁皮人"] = {
211519,
},
["巫婆"] = {
211523,
},
["罗密欧"] = {
211524,
},
["朱丽叶"] = {
211525,
},
["Opera House Costume"] = {
211527,
},
["公式：全能真言"] = {
211528,
},
["艾露恩的白日梦"] = {
211531,
},
["奥术师"] = {
211534,
1318454,
1331604,
},
["恶魔之心"] = {
211536,
},
["巨人追猎者"] = {
211537,
},
["塞纳里奥"] = {
211539,
},
["夜幕杀手"] = {
211540,
},
["预言"] = {
211542,
},
["Tier 1 Costume"] = {
211544,
},
["达拉然市民"] = {
211548,
},
["夺回墨尔海姆"] = {
211549,
211550,
},
["震击吸收器"] = {
211551,
211552,
},
["稳定光束"] = {
211555,
292595,
452989,
},
["Fel Frozen (cosmetic)"] = {
211559,
},
["再来一次"] = {
211568,
211569,
},
["黑鸦竞技场"] = {
211570,
},
["召唤艾莎拉·维林克斯"] = {
211572,
},
["艾莎拉·维林德就在附近"] = {
211573,
},
["水晶咀嚼"] = {
211574,
},
["强化武器外观"] = {
211577,
},
["借用神器"] = {
211587,
},
["借用神器效果"] = {
211594,
},
["借用神器取消"] = {
211600,
},
["完成：调查问卷指出..."] = {
211602,
},
["完成目标：调查问卷指出..."] = {
211603,
},
["Consumed Holy Glow"] = {
211605,
},
["登船"] = {
211607,
250455,
250458,
269221,
283196,
286328,
289785,
399780,
1263246,
},
["魔虫坑道"] = {
211611,
},
["恢复根须"] = {
211612,
},
["魔力爆竹"] = {
211814,
211817,
},
["对话内容 占位"] = {
211621,
211630,
211660,
211815,
211902,
212052,
212055,
212080,
212202,
212301,
212484,
212584,
212760,
212762,
212890,
212891,
212892,
212898,
212900,
212902,
212903,
212904,
212907,
212916,
212917,
212918,
212919,
212961,
213129,
213171,
213247,
213368,
},
["飞往风暴神殿"] = {
211623,
211624,
211655,
},
["梦魇忽略移动力"] = {
211627,
},
["永恒黑暗"] = {
428283,
},
["施放有益法术"] = {
211639,
},
["召唤时癍魔"] = {
211641,
},
["召唤量子吞噬者"] = {
211642,
},
["完成事件"] = {
211644,
211679,
211892,
213604,
213671,
213684,
213827,
214149,
214150,
214151,
214152,
214153,
214154,
214155,
214156,
214157,
214159,
214160,
214161,
215436,
215437,
215438,
215439,
223916,
223927,
},
["Owlkitten Perimeter (Spawn) Tutorial"] = {
211648,
},
["Launch Order Hall Tech Tree"] = {
211650,
},
["腐肉喷发"] = {
242540,
},
["血脉铭刻"] = {
211662,
},
["舞刀弄剑"] = {
211669,
},
["维尔德联结"] = {
211683,
},
["毁伤血肉"] = {
211672,
340431,
381672,
394021,
},
["Tear in Reality"] = {
211678,
},
["军团锁链"] = {
211684,
211686,
211689,
236727,
},
["取回武器……"] = {
211687,
},
["不稳定的奥术能量"] = {
211691,
211748,
211755,
299165,
299166,
381695,
383491,
},
["稳定伤势 "] = {
211696,
},
["Boss 1 Trigger"] = {
211700,
},
["爱心猛扑"] = {
211709,
},
["Assign Warlock Spell Bar"] = {
211718,
},
["萨奇尔的纷乱"] = {
211720,
211729,
},
["奥能火花"] = {
211737,
304808,
304809,
386492,
1270170,
},
["泰坦飞升"] = {
211739,
},
["剧烈镜头抖动"] = {
211741,
},
["Cosmetic Arcane Energy 1"] = {
211746,
236252,
},
["Cosmetic Arcane Energy 2"] = {
211747,
},
["望入黑暗"] = {
211749,
},
["传送门：阿古斯"] = {
211758,
},
["Aluneth Default"] = {
211760,
},
["邪能溶解"] = {
211762,
232302,
235664,
237765,
256583,
1242137,
1245632,
},
["艾露尼斯的回声刷新"] = {
211768,
},
["Aluneth Controlled"] = {
211770,
211772,
},
["野兽之眼"] = {
211774,
},
["水之仪式"] = {
274341,
274343,
287795,
287813,
430686,
},
["异端宝典"] = {
211791,
},
["混乱之刃"] = {
211796,
211797,
247938,
},
["奇迹生长"] = {
211798,
},
["爆裂碎片"] = {
214660,
214661,
214663,
226279,
},
["纳迦宝箱"] = {
211803,
},
["喷发显形"] = {
211804,
},
["Summon Creep Area Trigger Periodic, Spawn"] = {
211807,
},
["扔出纳迦宝箱"] = {
211809,
},
["焦灼燃烧"] = {
211812,
227108,
},
["Launch Tutorial Breadcrumb"] = {
211818,
211819,
212806,
213938,
214327,
214356,
214361,
215140,
216957,
218673,
218675,
218697,
218698,
},
["正在检查神奇的书"] = {
211822,
},
["普通触发器10到目标"] = {
211825,
},
["炽燃拯救者雕文"] = {
211829,
},
["白银之手"] = {
211842,
},
["血祭突刺"] = {
211845,
211846,
},
["艾萨拉之怒：Tidestone of Golganneth Scale & State Visual"] = {
211850,
},
["冷酷守卫"] = {
211861,
211864,
},
["提尔之墓被摧毁"] = {
211862,
211867,
},
["Warp Rift Visual"] = {
211880,
},
["关闭迁跃裂隙"] = {
211883,
},
["巨钩"] = {
211885,
},
["Demonology Skull Visual"] = {
211888,
},
["审判官之眼雕文"] = {
211899,
},
["审判官之眼"] = {
386389,
386393,
386396,
},
["召唤索罗克斯"] = {
211908,
},
["恶魔之眼雕文"] = {
211910,
},
["召唤迁跃火花"] = {
211923,
},
["Reverse Cast Summon Warp Spark"] = {
211924,
},
["Quantum Devourer Visual"] = {
211929,
},
["量子吞噬者"] = {
211930,
},
["大脚"] = {
211931,
},
["上古之梦"] = {
211935,
216512,
},
["乱扔东西入门读物"] = {
211950,
},
["扔蜡烛"] = {
211956,
},
["扔书"] = {
211958,
233489,
316716,
473512,
1239289,
},
["扔箱子"] = {
211959,
256911,
256967,
},
["Earthquake Camera Shake"] = {
211965,
245935,
246247,
},
["携带战利品"] = {
211968,
237290,
271613,
},
["扔骨头"] = {
211975,
260136,
265241,
370598,
1229728,
1229729,
},
["狂暴之触"] = {
211976,
},
["给予种子"] = {
211977,
},
["Azuregos Elf Form Prevention Aura"] = {
211978,
},
["Cancel Azuregos Elf Form Prevention Aura"] = {
211979,
},
["纽带"] = {
211982,
211983,
},
["雷霆联结"] = {
211985,
},
["扔药瓶"] = {
211994,
306959,
},
["扔毛毯"] = {
211995,
},
["扔蛋糕"] = {
211999,
},
["扔出雷霆之怒，逐风者的祝福之剑"] = {
212001,
},
["扔出埃辛诺斯战刃"] = {
212006,
},
["扔鞋子"] = {
212008,
261017,
},
["泰坦之击"] = {
212010,
212011,
212012,
212013,
222926,
},
["拥抱混乱"] = {
212019,
},
["充能冲击"] = {
342204,
},
["阴险伎俩"] = {
212035,
212150,
213995,
},
["Decal Test"] = {
212038,
247241,
247244,
},
["治疗联盟的队友"] = {
212041,
},
["木桶变形"] = {
212042,
218902,
},
["治疗部落的队友"] = {
212043,
},
["艾露尼斯的啜饮"] = {
212044,
212220,
228421,
},
["先祖视界"] = {
1309117,
},
["邪能禁锢"] = {
236724,
},
["仪式效果"] = {
212066,
},
["治疗烧伤"] = {
212067,
212068,
221989,
},
["时光强化"] = {
212074,
},
["爆破手的炸弹"] = {
212075,
212122,
},
["被诱拐的鬼魂"] = {
212078,
212120,
},
["窃贼的交易"] = {
212081,
213985,
354825,
354827,
},
["鼓舞呐喊"] = {
212089,
},
["Farondis Credit"] = {
212092,
},
["Irisse Credit"] = {
212093,
},
["Garuhod Credit"] = {
212094,
},
["奥术之泉区域光环"] = {
212102,
212221,
212248,
228419,
},
["时空斩"] = {
212109,
212115,
222283,
},
["公式：拾荒者之赐"] = {
212114,
},
["消失离开战斗"] = {
212121,
},
["谐唱"] = {
213804,
388478,
},
["世界任务 - 成就施放"] = {
212128,
212759,
212761,
},
["公式：垂青者之赐"] = {
212139,
},
["净化大地"] = {
212170,
212639,
212681,
212724,
214249,
295959,
},
["更新交互，阶段转换，区域光环"] = {
212176,
},
["Neuxs Vault Final Completion"] = {
212180,
},
["Mage Order Return Launch"] = {
212181,
},
["Nighteyes Credit Trigger"] = {
212189,
},
["埃格尔之矛"] = {
212196,
212969,
},
["制造：猩红之瓶"] = {
212205,
},
["凶猛利爪"] = {
212207,
256619,
256620,
270120,
275085,
288517,
},
["神圣宝珠激活"] = {
212208,
},
["力量释放"] = {
212215,
},
["制者为王"] = {
212217,
354406,
354420,
},
["公式：采集者之赐"] = {
212226,
},
["召唤树妖"] = {
212242,
212243,
},
["精确格挡"] = {
212245,
},
["脆弱的雕像"] = {
212246,
},
["金睛凝视"] = {
212247,
},
["Evil Butler Transform Callout 03"] = {
212259,
},
["Evil Butler Transform Callout 04"] = {
212260,
},
["Evil Butler Transform Callout 05"] = {
212261,
},
["Maniac Transform Callout 02"] = {
212263,
},
["Maniac Transform Callout 03"] = {
212264,
},
["Maniac Transform Callout 04"] = {
212265,
},
["Maniac Transform Callout 05"] = {
212266,
},
["挑战者之心"] = {
212270,
},
["莫多斯虚空形态"] = {
212271,
},
["发光的武器"] = {
212272,
},
["亘久守卫"] = {
212273,
},
["火葬"] = {
212282,
},
["死亡符记"] = {
212283,
227151,
247895,
319063,
328077,
},
["火焰石"] = {
374232,
},
["Force Therazane Reaction"] = {
212285,
262703,
},
["点击盒"] = {
212286,
279597,
},
["自私"] = {
212287,
},
["燃烧军团"] = {
212291,
},
["时光动荡"] = {
212297,
212320,
252249,
252263,
},
["Good Butler Transform Callout 02"] = {
212308,
},
["Good Butler Transform Callout 03"] = {
212309,
},
["Good Butler Transform Callout 04"] = {
212310,
},
["附魔休眠之书"] = {
212315,
212360,
},
["拔刀斩"] = {
212326,
},
["Rotunda Mini Boss Completion Phase"] = {
212330,
},
["劈肉斧"] = {
212333,
212335,
},
["猛力打击"] = {
212337,
},
["三叉戟雕文"] = {
212339,
},
["Enchanted Object Aura"] = {
212340,
},
["倒钩雕文"] = {
212354,
},
["钩子"] = {
212468,
212469,
212472,
221525,
221599,
256591,
256592,
343584,
},
["猎头煞星雕文"] = {
212358,
},
["邪能火焰正在引导"] = {
212361,
},
["Check for Creep"] = {
212362,
},
["附魔休眠的箱子"] = {
212363,
212372,
212374,
},
["Cancel Creep Stack"] = {
212369,
},
["腐化枯萎"] = {
212371,
},
["神器修改视觉效果"] = {
212377,
},
["充气胃囊"] = {
212383,
},
["护体胆汁"] = {
212384,
212385,
},
["堕落者的虹吸"] = {
212391,
},
["附魔休眠的羽毛笔"] = {
212392,
},
["公式：魔化羽毛笔"] = {
212398,
},
["治疗者希罗"] = {
212399,
213473,
},
["希罗的酒"] = {
212401,
},
["召唤树妖视觉投掷物"] = {
212402,
212409,
212432,
212433,
213025,
},
["变形地狱火"] = {
212405,
},
["蜘蛛克星雕文"] = {
212407,
},
["奈辛瓦里宿敌雕文"] = {
212410,
},
["Adam's Clearall Everything"] = {
212413,
},
["符文斧兵勇士"] = {
212415,
},
["虚空裂缝"] = {
244621,
244667,
245086,
251478,
254620,
305142,
430696,
430828,
450594,
451407,
472726,
472759,
472856,
472861,
472863,
1245646,
1248424,
1248430,
1265823,
1270906,
},
["风暴之触岩羊坐骑"] = {
212421,
},
["鬼灵射击"] = {
212423,
248856,
},
["沙度打击"] = {
212435,
},
["召唤怪物元素生物"] = {
212450,
},
["地精反重力照明弹雕文"] = {
212451,
},
["召唤邪能领主"] = {
1220773,
},
["梦魇溶入"] = {
212461,
},
["召唤小精灵视觉效果"] = {
212466,
212467,
},
["召唤血蛆"] = {
212473,
212475,
212476,
},
["投射镜像"] = {
212474,
},
["岗哨辖区"] = {
212479,
212480,
},
["公式：军团草药学"] = {
212485,
},
["公式：军团勘测"] = {
212487,
},
["公式：军团采矿"] = {
212488,
},
["骑乘施法"] = {
212493,
},
["船难水手：启动任务的联盟视角"] = {
212516,
},
["船难水手：启动任务的部落视角"] = {
212517,
},
["裂冰雕文"] = {
212524,
},
["干冰雕文"] = {
212526,
},
["阿斯托里尔的传送器"] = {
212534,
},
["怒爪的腐化"] = {
212536,
},
["Create Smuggler Area Trigger"] = {
212538,
},
["湮灭之球"] = {
212542,
},
["唤醒之呼"] = {
212546,
213689,
233141,
},
["神圣飞弹"] = {
212548,
243555,
},
["幻影步"] = {
212552,
212654,
218999,
219006,
219014,
223804,
},
["召唤邪能之怒"] = {
212558,
},
["Cleansed Dissolve Out"] = {
212562,
},
["Nightmare Dissolve Out"] = {
212563,
},
["好奇凝视"] = {
212564,
212565,
214957,
234425,
234426,
234427,
},
["召唤折磨宝珠"] = {
212567,
212569,
214970,
216934,
216935,
216936,
},
["石血之拥"] = {
212572,
},
["奈辛瓦里的诱饵长靴"] = {
212575,
},
["沉重的木桶"] = {
212578,
},
["竞技场边界等级A"] = {
212585,
},
["风暴之翼打击"] = {
212586,
},
["竞技场边界等级B"] = {
212588,
},
["竞技场边界等级C"] = {
212589,
},
["竞技场边界等级D"] = {
212590,
},
["竞技场边界等级E"] = {
212591,
},
["史诗狂乱等级A"] = {
212592,
},
["史诗狂乱等级B"] = {
212593,
},
["史诗狂乱等级C"] = {
212594,
},
["史诗狂乱等级D"] = {
212595,
},
["丢掉酒桶（酿酒师）"] = {
212596,
},
["史诗狂乱等级E"] = {
212597,
},
["携带法力酒"] = {
212598,
},
["闪烁浮龙场景"] = {
212602,
},
["浩劫恶魔猎手"] = {
212612,
462066,
1256955,
},
["复仇恶魔猎手"] = {
212613,
462067,
1256959,
},
["Enable Wind Skybox"] = {
212614,
},
["Enable Hurricane Skybox"] = {
212615,
},
["苍穹邪能冰霜射线（装饰）"] = {
212616,
},
["呼儿嘿呦"] = {
212617,
257000,
257002,
257003,
257039,
257041,
257087,
257089,
257098,
},
["痛中作乐"] = {
212618,
},
["Dude Tracker"] = {
212622,
212624,
226953,
226954,
},
["砾石"] = {
228353,
},
["砾石雕文"] = {
212635,
},
["闪烁雕文"] = {
212636,
},
["闪烁"] = {
228355,
1255530,
1255531,
1255556,
1269039,
},
["追踪者之网"] = {
212638,
361127,
},
["治疗绷带"] = {
212640,
},
["Snail Race Participant Achievement Credit"] = {
212657,
},
["狩猎小队"] = {
212658,
},
["达拉然光辉"] = {
292848,
},
["无畏打击"] = {
212661,
212671,
212672,
257345,
},
["苍穹邪能光环（装饰）"] = {
212662,
},
["斯卡迪乌斯男爵"] = {
212665,
},
["光环：守卫移除"] = {
212666,
213965,
234658,
236227,
},
["给泰林喂食"] = {
212674,
},
["召唤闲置的容器"] = {
212675,
},
["闪电！"] = {
212677,
334251,
334253,
},
["古代盟友：放弃"] = {
212684,
},
["Cinderweb Thread"] = {
212685,
},
["召唤赛兰德拉·林歌"] = {
212689,
},
["召唤米露恩"] = {
212693,
219164,
},
["Boombrul's Getup"] = {
212695,
},
["制造魔力酒"] = {
212703,
},
["制造魔力酒桶"] = {
212705,
},
["移走酒桶"] = {
212706,
},
["召云聚气"] = {
212707,
212708,
212709,
212710,
212711,
212712,
},
["伊芙琳之怒"] = {
212713,
212714,
215416,
215420,
},
["力量战旗"] = {
212719,
},
["灵魂之火飞弹"] = {
212725,
},
["梦魇大军"] = {
212976,
212978,
},
["地狱火鹰"] = {
212737,
},
["Vault Door Knockback W"] = {
212745,
},
["死亡之书"] = {
212766,
},
["Storm Drake Eating"] = {
212768,
},
["传送至指挥官塔楼"] = {
212769,
},
["恶魔引导"] = {
212774,
236660,
249060,
},
["首领的命令"] = {
212775,
},
["装满魔力酒囊"] = {
212779,
},
["魔杖练习"] = {
212782,
},
["Create Full Arcwine Skin"] = {
212783,
},
["眼球风暴"] = {
212790,
},
["拔根而起"] = {
212786,
212788,
418030,
1244277,
1244278,
1244316,
1244318,
},
["阿古斯之印"] = {
213740,
215413,
220109,
},
["海洋陷阱"] = {
212798,
212844,
},
["书页之间"] = {
212804,
212949,
212956,
212957,
229726,
229731,
229735,
371003,
},
["Launch Tutorial Breadcrumb Master"] = {
212807,
},
["夹住了！"] = {
212808,
},
["珍珠奖励"] = {
212810,
},
["海草恶臭"] = {
212811,
},
["???"] = {
212812,
},
["冰霜新星状态"] = {
212815,
},
["拥抱痛苦"] = {
212816,
},
["猛烈的死亡"] = {
212817,
},
["伊利达雷的意志"] = {
212819,
389695,
},
["返回射程内"] = {
212823,
1290064,
},
["过近"] = {
212825,
},
["Valtrois Transition Guardian Aura"] = {
212828,
},
["防御尖刺"] = {
212829,
212871,
},
["降低侦测距离"] = {
212843,
},
["议会的智慧"] = {
212846,
},
["施放冰霜魔法"] = {
212848,
},
["邪焰传送门阶段"] = {
212865,
},
["冲击巨吼"] = {
212868,
},
["智慧分享"] = {
212869,
212923,
},
["火红割裂者"] = {
236757,
},
["7.0宠物对战 - 宠物补给"] = {
212883,
},
["佐斯的视界"] = {
212893,
},
["恶魔之炎"] = {
212894,
},
["闪光力场效果"] = {
212896,
},
["灼烧之地"] = {
212899,
371504,
425438,
},
["Book Credit 01"] = {
212912,
},
["Book Credit 02"] = {
212913,
},
["Book Credit 03"] = {
212914,
},
["静电宝珠刷新装饰"] = {
212915,
},
["闪光力场潜行"] = {
212922,
},
["保护之赐"] = {
212929,
},
["萨萨拉比姆的力量"] = {
383697,
},
["保护战旗"] = {
212936,
},
["召唤洛林"] = {
212938,
},
["召唤塞莱莎"] = {
212939,
},
["召唤希尔乐"] = {
212941,
},
["疗愈之赐"] = {
212953,
212954,
},
["召唤刺客三人组"] = {
212955,
},
["互动延迟"] = {
212958,
},
["召唤治疗者三人组"] = {
212959,
},
["召唤伤害输出三人组"] = {
212960,
},
["水体腐蚀"] = {
212963,
},
["疗愈战旗"] = {
212964,
},
["奴隶贩子的网"] = {
212968,
},
["假人陷阱"] = {
212970,
213002,
},
["兰娜瑟尔的挽歌"] = {
212975,
},
["定身撞击"] = {
212977,
},
["闪跃耀动"] = {
212979,
212982,
212983,
},
["山羊击退"] = {
212980,
327099,
},
["藏进篮子"] = {
212984,
213204,
},
["结束隐形"] = {
212985,
213206,
},
["微光之羽"] = {
212986,
212992,
212993,
213064,
221913,
221993,
221994,
222004,
},
["召唤篮子"] = {
212990,
},
["获得阿莎曼之牙"] = {
214714,
},
["Ping Basket"] = {
212995,
},
["弹出所有乘客并消失"] = {
213007,
},
["爱尔达苟萨的无尽智慧"] = {
213008,
},
["焦油战刃"] = {
213010,
},
["瓦罗森的节制"] = {
213019,
},
["Seed Shield Visual"] = {
213016,
},
["灌入痛苦"] = {
213017,
},
["Web Visual"] = {
213023,
},
["Stop the Bombardment:Demon Ward Defense Missile 02"] = {
213024,
},
["Spider Anim Replacement"] = {
213027,
},
["神秘被动"] = {
213028,
},
["隐藏内容"] = {
213030,
},
["大灰狼"] = {
213034,
},
["绳降"] = {
213041,
233523,
},
["击退/击飞"] = {
213042,
},
["强力推进器"] = {
213043,
},
["蒸气清扫"] = {
213045,
248782,
},
["蒸汽爆发"] = {
213046,
248781,
},
["金刚不坏"] = {
213047,
},
["如幻似灭"] = {
213051,
},
["菲欧拉的符文充能"] = {
213053,
},
["醉拳步"] = {
213055,
},
["弹力绳取消"] = {
213065,
},
["传送门效果：大法师瓦格斯的隐居所"] = {
213077,
},
["投石载具"] = {
213078,
252129,
372063,
387305,
387736,
440398,
1237850,
},
["Costume 01"] = {
213080,
},
["Costume Assigner"] = {
213081,
213091,
225472,
},
["Costume 09"] = {
213089,
},
["肉！"] = {
213090,
},
["Costume 02"] = {
213095,
},
["Costume 03"] = {
213096,
},
["Costume 04"] = {
213097,
},
["Costume 05"] = {
213098,
},
["Costume 06"] = {
213099,
},
["Costume 07"] = {
213100,
},
["Costume 08"] = {
213101,
},
["Costume 10"] = {
213102,
},
["Costume 11"] = {
213103,
},
["Costume 12"] = {
213104,
},
["Costume 13"] = {
213105,
},
["Costume 14"] = {
213106,
},
["Costume 15"] = {
213107,
},
["Costume 16"] = {
213108,
},
["隐世大师的禁忌之触"] = {
213114,
},
["迎面铁掌"] = {
213116,
227679,
337569,
360726,
389942,
389943,
},
["积怨火炮光环"] = {
213117,
},
["传送到大法师瓦格斯的居所"] = {
213119,
},
["传送离开大法师瓦格斯的居所"] = {
213120,
},
["召唤眼"] = {
213122,
},
["菲尔麦夫的法杖"] = {
213128,
},
["胃口大开"] = {
213133,
},
["一块恶臭的肉"] = {
213135,
},
["天才学徒"] = {
213136,
227678,
},
["被肉所覆盖"] = {
213138,
},
["Taming Dummy Aura 1"] = {
213139,
},
["Taming Dummy Aura 2"] = {
213140,
},
["Taming Dummy Aura 3"] = {
213141,
},
["Taming Dummy Aura 4"] = {
213142,
},
["碾碎他们"] = {
213144,
},
["灼热烙印"] = {
214341,
1235582,
},
["黑暗凝视"] = {
308670,
},
["风暴之触座狼坐骑"] = {
213147,
},
["冥海之水的印记"] = {
213156,
},
["双巧手"] = {
213160,
},
["利涉大川"] = {
213161,
213177,
1263345,
1263346,
},
["释放Cora"] = {
213169,
},
["命令行"] = {
213170,
260534,
344857,
},
["共鸣链接"] = {
213172,
},
["内力翻涌"] = {
213180,
224320,
224354,
224356,
},
["龙焰酒"] = {
213183,
383994,
},
["Taming Dummy Aura 5"] = {
213199,
},
["兽群的自由"] = {
213200,
},
["喷吐闪电"] = {
213202,
},
["召唤私人间谍乘篮"] = {
213203,
},
["召唤哨兵"] = {
274933,
275634,
275655,
302473,
393855,
393946,
393947,
},
["召唤纳茨"] = {
213211,
},
["召唤艾德瑞斯"] = {
213215,
},
["审判凝视"] = {
213223,
221742,
226912,
314650,
},
["暮光百合印记"] = {
213225,
},
["夜之子伪装"] = {
213228,
},
["召唤霍鲁克斯"] = {
213230,
},
["召唤佐鲁克斯"] = {
213231,
},
["不速之客"] = {
213233,
213235,
340857,
343007,
343008,
1293854,
},
["圣物护盾"] = {
213234,
},
["看到圣物"] = {
213246,
},
["转化：矿石到布料"] = {
213248,
213259,
251310,
},
["转化：布料到皮革"] = {
213249,
213260,
251314,
},
["转化：皮革到矿石"] = {
213250,
213261,
},
["转化：矿石到草药"] = {
213251,
213262,
251309,
},
["转化：布料到草药"] = {
213252,
213263,
},
["转化：皮革到草药"] = {
213253,
213264,
},
["转化：鱼到宝石"] = {
213254,
213266,
251822,
},
["转化：肉到裤子"] = {
213255,
213267,
},
["转化：肉到宠物"] = {
213256,
213268,
251808,
},
["转化：萨格拉斯之血"] = {
213257,
213271,
},
["Iadreth Ping - Intro"] = {
213265,
},
["Iadreth Ping - Wave 1 Complete"] = {
213269,
},
["Iadreth Ping - Wave 2 Complete"] = {
213270,
},
["Iadreth Ping - Banter Self"] = {
213272,
},
["线索分发者"] = {
213280,
},
["辐射邪能"] = {
213292,
},
["Clue Assigner"] = {
213285,
225474,
},
["为荣耀而战！"] = {
213289,
},
["制造火花"] = {
213293,
219297,
},
["Commander Area Trigger"] = {
213295,
},
["Cancel Commander Ping Aura"] = {
213296,
},
["烹制肉块"] = {
213297,
262246,
},
["义愤填膺"] = {
213304,
},
["狡猾之眼"] = {
213305,
},
["大块肉排"] = {
213308,
},
["飞往阿莎曼之墓"] = {
213310,
213317,
213321,
213322,
},
["母兽咆哮"] = {
213312,
},
["Ping Ravenbear"] = {
213315,
},
["梦境林地角鹰兽"] = {
213318,
213319,
213330,
213332,
},
["生存失败"] = {
213323,
},
["引爆：奥术宝珠"] = {
213390,
},
["挥手"] = {
213333,
241841,
454364,
454368,
454369,
1228429,
},
["飞往梦境林地"] = {
213335,
213336,
},
["胆略"] = {
213340,
213341,
},
["全面禁闭"] = {
213343,
259711,
296019,
302004,
},
["腐蚀恐魔生成"] = {
213345,
},
["鸦熊仪式"] = {
213351,
},
["Memory Actor Visual"] = {
213352,
},
["撼地击"] = {
213354,
213355,
213356,
},
["The Dreaming Mythic Timer"] = {
213364,
},
["变更舞步"] = {
213365,
},
["路匪视觉效果"] = {
213366,
},
["停止跳舞"] = {
213367,
},
["神鹤治疗"] = {
213370,
213373,
},
["取消跳舞"] = {
213371,
},
["驱散回忆"] = {
213372,
},
["Memory Interact Aura Wave 1"] = {
213374,
},
["到这里来"] = {
213375,
},
["仪式失败"] = {
213383,
235036,
311898,
},
["制造鱼人美酒"] = {
213388,
},
["投掷陷阱"] = {
213396,
213401,
213402,
213406,
213412,
261874,
261878,
276006,
287210,
},
["徘徊的灵魂"] = {
259485,
259616,
269834,
269840,
273825,
280204,
326404,
340516,
},
["鱼人美酒"] = {
213408,
},
["追踪光环"] = {
213409,
299179,
300096,
311285,
414784,
},
["魔化"] = {
213410,
321453,
},
["纳拉雷克斯的结局"] = {
213419,
},
["触手猛击"] = {
213420,
},
["灵魂精华"] = {
1233447,
},
["Nesingwary Camp Reaction"] = {
213425,
},
["神器伤害"] = {
213428,
219655,
226829,
},
["移除物品"] = {
213429,
},
["啃噬之鹰"] = {
213431,
},
["战斗蠕虫2（天角）"] = {
213433,
},
["Battle Worm 1 (Rivermane)"] = {
213439,
},
["Battle Worm 3 (Stonedark)"] = {
213440,
},
["佐兹提克跳下"] = {
213446,
},
["小鬼消失倒计时"] = {
213452,
},
["Memory Aura"] = {
213454,
},
["Ping Thalyssra (Scenes from a Memory)"] = {
213455,
},
["生成"] = {
213457,
259018,
271772,
271966,
278885,
279780,
279784,
303204,
319793,
319801,
320055,
320107,
320296,
320303,
320470,
320479,
320760,
320765,
320795,
323991,
324753,
324847,
325000,
325048,
325306,
325307,
326924,
326950,
326961,
327019,
327042,
327799,
327837,
327838,
327840,
327843,
327846,
327853,
327854,
327855,
327858,
327869,
327874,
327906,
327916,
328066,
328083,
328088,
328102,
328113,
328114,
328116,
328138,
328144,
328147,
328151,
328153,
328156,
328159,
328240,
328244,
328245,
328252,
328340,
328794,
329024,
329039,
329833,
329847,
330126,
330281,
330283,
330291,
330293,
330306,
330321,
330322,
330328,
330441,
330442,
330533,
330534,
330536,
330876,
331111,
331281,
331298,
331308,
331556,
331560,
331564,
331602,
331996,
332297,
332465,
333039,
333048,
333052,
333055,
333566,
333569,
333572,
333591,
333594,
333596,
334105,
334841,
336032,
336072,
336173,
336174,
336175,
337226,
338326,
339611,
340614,
342642,
349790,
350519,
350807,
351191,
351592,
352931,
355280,
355289,
355791,
357325,
358279,
358745,
358746,
359118,
359147,
362478,
362485,
363792,
367390,
376648,
376717,
388571,
406252,
406253,
406269,
420196,
430140,
432105,
432484,
434614,
434731,
434858,
434867,
435002,
447109,
450171,
458024,
471283,
473382,
1219465,
1225048,
1225049,
1225052,
1225053,
1231121,
1234346,
1237370,
1237821,
1237982,
1238820,
1238823,
1253944,
1257108,
1272745,
1282597,
1282926,
1283765,
1283768,
1292394,
1294259,
1302034,
1302070,
1302806,
1302866,
1303329,
1303508,
1303510,
1303514,
1303515,
1303516,
1303517,
1303518,
1303522,
1303525,
1304622,
1304686,
1304692,
1304730,
1304732,
1306003,
1307027,
1308124,
1308382,
1308612,
1310144,
1311166,
1311567,
1311652,
1311708,
1311784,
1311960,
1312231,
1312246,
1312352,
1312473,
1312480,
1312739,
1312744,
1312751,
1312847,
1315086,
1315735,
1316325,
1317672,
1317691,
1317698,
1317700,
1317706,
1317710,
1318223,
1318224,
1318749,
1318750,
1318751,
1318752,
1318828,
1318925,
1319338,
1319471,
1319494,
1319495,
1319496,
1319574,
1319599,
1319696,
1319698,
1319699,
1319795,
1319798,
1319799,
1319800,
1319801,
1319802,
1319808,
1320893,
1320985,
1320986,
1320987,
1321109,
1321110,
1321111,
1321533,
1321534,
1321536,
1321537,
1321538,
1321539,
1323712,
1323713,
1323714,
1323715,
1323716,
1323717,
1323718,
1323719,
1323720,
1323721,
1323722,
1323723,
1323724,
1323725,
1323905,
1323906,
1331350,
1331352,
},
["Memory Interact Aura Wave 2"] = {
213459,
},
["Memory Interact Aura Wave 3"] = {
213461,
},
["天角空中扫射"] = {
213467,
213474,
241897,
},
["Memory Interact Aura Wave 4"] = {
213468,
},
["陈的防御"] = {
213471,
},
["猴王戏法"] = {
213472,
},
["制造钻石"] = {
213482,
},
["恶魔视觉"] = {
213486,
},
["摧毁恶魔"] = {
213488,
},
["鸦熊死亡"] = {
213489,
},
["酒有余香"] = {
213494,
213495,
214372,
214373,
},
["驾船"] = {
213507,
258957,
262440,
287703,
287749,
287750,
},
["被诅咒的船员"] = {
213522,
213523,
213530,
249930,
},
["武士痊愈"] = {
213524,
},
["粉碎船员"] = {
213533,
},
["幼龙死亡光环"] = {
213536,
},
["血之钉刺"] = {
213537,
},
["疾速射击"] = {
213538,
256864,
},
["取回莫纳斯的钥匙"] = {
213558,
},
["Drake Dead Aura Effect (2)"] = {
213561,
},
["Kill Credit: \"Estate Jewelery: Haute Claw-ture\""] = {
213562,
},
["水兵的破坏"] = {
213580,
213581,
213584,
213588,
213590,
},
["尖叫冲击"] = {
213582,
238590,
},
["腐蚀弹幕"] = {
213585,
213586,
213591,
213592,
},
["召唤造物之柱"] = {
213589,
},
["面罩"] = {
213601,
},
["Kill Credit: Arrexis Note Found"] = {
213603,
},
["暗影集会"] = {
213637,
213639,
},
["复活骑士"] = {
213614,
213633,
213679,
213930,
215173,
215174,
215175,
215181,
217690,
217691,
217692,
220560,
220561,
220562,
224211,
224227,
},
["引爆树苗"] = {
213615,
},
["祭坛的危机"] = {
213616,
213675,
228497,
},
["Despawn Door"] = {
213618,
214818,
},
["残酷切割"] = {
213620,
},
["明月之牙"] = {
213630,
},
["玄牛新兵"] = {
213636,
213727,
213729,
218101,
218102,
218103,
218113,
218114,
218115,
},
["制造逍遥酒"] = {
213658,
289922,
},
["Last Bunny Ping"] = {
213659,
},
["Third Bunny Ping"] = {
213660,
},
["Second Bunny Ping"] = {
213661,
},
["First Bunny Ping"] = {
213662,
},
["窒息之网"] = {
373027,
373048,
373085,
395306,
},
["逍遥酒"] = {
354540,
},
["揭示自我"] = {
213668,
213683,
214677,
},
["传送：阿洛迪的地窖"] = {
213681,
},
["灼目之阳"] = {
213682,
},
["召集幼蛛"] = {
241494,
},
["Cosmetic Arcane Lightning"] = {
213696,
},
["Wave 4 Timeout Aura"] = {
213700,
},
["给予魔法食物"] = {
213704,
225715,
225722,
},
["结束奥术传动"] = {
213705,
},
["清除所有记忆"] = {
213707,
},
["装备绿色泡沫剑"] = {
213715,
},
["Fourth Bunny Ping"] = {
213717,
},
["Fifth Bunny Ping"] = {
213718,
},
["Sixth Bunny Ping"] = {
213719,
},
["Seventh Bunny Ping"] = {
213720,
},
["Fate and Fortune Blood Drinking Aura"] = {
213721,
},
["小蜘蛛毒素"] = {
213741,
},
["铁鳞"] = {
213742,
},
["战栗之地"] = {
213743,
},
["白虎新兵"] = {
213752,
213755,
213756,
218093,
218094,
218095,
218149,
218150,
218151,
},
["Update Player Phase/Auras After 1 Sec"] = {
213759,
},
["爬行融合"] = {
213766,
},
["朱鹤新兵"] = {
213767,
213774,
213775,
},
["Spawn Creeping Horror"] = {
213773,
213776,
},
["制造元素"] = {
213783,
},
["美味大餐"] = {
213787,
273803,
},
["泡沫水"] = {
213794,
240480,
},
["袖里藏刀"] = {
213819,
},
["神奇的充能戒指"] = {
213821,
},
["震耳嚎叫"] = {
213822,
241876,
},
["囫囵大口"] = {
213823,
},
["飞溅之水"] = {
213828,
},
["模糊的仪式圆环"] = {
213837,
237784,
},
["小精灵的赐福"] = {
213838,
},
["Hold Sidearm"] = {
213845,
},
["Shoot Sidearm"] = {
213848,
},
["小精灵保护者"] = {
213849,
},
["折磨撕咬"] = {
213851,
213856,
},
["邪能地狱"] = {
213860,
371762,
1223720,
1225567,
1228238,
1228242,
1228243,
1228278,
1233007,
1233008,
1233009,
1233010,
1239260,
},
["分离焦虑"] = {
213875,
213882,
246118,
248490,
248492,
},
["Kill Credit: Focus Taken"] = {
213880,
},
["Kyrtos Finale Cosmetic Phase"] = {
213881,
},
["Test Fireball"] = {
213892,
},
["欢迎来到阿莎曼之墓"] = {
213906,
},
["心比金坚"] = {
213907,
213908,
214374,
214376,
216424,
},
["召唤鬼魂/女妖"] = {
213912,
},
["弹反"] = {
213915,
},
["Memories Apply Interact Shader"] = {
213917,
},
["复活骑士 冰霜光环"] = {
213919,
213920,
},
["Fangs of the Devourer Demon React Aura"] = {
213925,
},
["复活骑士 - 光环"] = {
213932,
215201,
217693,
220847,
},
["鱼叉横扫"] = {
213933,
},
["召唤罗丝·智水"] = {
213937,
214307,
},
["与乌牙同行"] = {
213939,
213940,
213968,
214609,
},
["Talking Head Intro (What Lies in Moonfall)"] = {
213941,
},
["罗丝·智水召唤停止光环"] = {
213943,
226404,
},
["前往法兰纳尔"] = {
213944,
213945,
},
["召唤康妮"] = {
213948,
},
["普通触发器20"] = {
213949,
},
["Corine Tracker"] = {
213950,
},
["普通触发器21"] = {
213952,
},
["Remove Corine Tracker"] = {
213953,
},
["Hold Tray"] = {
213954,
},
["Q:42430 Start"] = {
213957,
},
["Worg Eating"] = {
213961,
},
["殊死抗击"] = {
213962,
265754,
271768,
},
["召唤米尔豪斯·法力风暴"] = {
213966,
},
["米尔豪斯·法力风暴就在附近"] = {
213967,
},
["幻影刺杀"] = {
213986,
216883,
},
["蹒跚喷涌"] = {
213988,
},
["损坏的开关"] = {
213989,
213996,
},
["碎片钻孔"] = {
213990,
},
["捶门"] = {
213997,
},
["渡鸦的俯冲"] = {
214001,
214002,
},
["玩火"] = {
214004,
214005,
214006,
},
["惊悚之夜"] = {
214023,
214024,
},
["气味踪迹"] = {
214025,
214026,
},
["沉迷"] = {
214029,
},
["微弱的魔力"] = {
214030,
},
["Let it Go v2"] = {
214031,
},
["不稳定的法力"] = {
474512,
1223001,
1223002,
},
["携带有鱼"] = {
214064,
},
["梦魇生成"] = {
214065,
},
["Aluneth Charge Whispers Half-Hour Timer"] = {
214074,
},
["奥术能量屏障光环"] = {
214075,
},
["艾露尼斯充能低语者"] = {
214077,
},
["Scene:Moonfall Intro"] = {
214097,
},
["Summon Aluneth Charge Bunny"] = {
214098,
},
["飞向法罗纳尔"] = {
214099,
},
["Grapple Gun Visual"] = {
214101,
},
["Warm Up For Frost Mage Acquisition Scenario"] = {
214106,
},
["Ability Cover"] = {
214111,
},
["在烈酒中浸泡"] = {
214118,
},
["召唤年轻的幼龙"] = {
214119,
},
["携带酒桶"] = {
214133,
329088,
427003,
},
["漩涡炸弹"] = {
214145,
},
["运货麝牛"] = {
214146,
},
["Push Quest:月落顽徒"] = {
214172,
214174,
},
["灵魂视觉"] = {
214175,
},
["麝牛头牛"] = {
214176,
},
["Scene: Moonfall Outro OLD"] = {
214188,
},
["Moonfall Holdout Outro Complete"] = {
214189,
},
["火炬之光"] = {
214190,
},
["Valewalker Transition Guardian Aura"] = {
214193,
},
["暗影花环"] = {
314536,
314569,
},
["律法之则"] = {
1249271,
1327766,
},
["三位一体"] = {
214205,
},
["艾瑟·智水空循环"] = {
214207,
},
["艾瑟·智水移动回路"] = {
214211,
225676,
},
["召唤折磨者01（小鬼仆从）"] = {
214214,
},
["召唤折磨者02（小鬼仆从）"] = {
214215,
},
["召唤折磨者03（小鬼仆从）"] = {
214217,
},
["召唤折磨者04（小鬼仆从）"] = {
214218,
},
["召唤折磨者（萨特首领）"] = {
214219,
},
["暗夜井的庇护"] = {
214221,
},
["弧光之刃"] = {
262907,
262926,
},
["VO Trigger"] = {
214234,
},
["水桶幻象"] = {
214242,
},
["巨大的仪式结界"] = {
214246,
},
["邪能抑制结界激活"] = {
214247,
},
["阿哈拉召唤会话"] = {
214250,
},
["阿哈拉触发灵魂"] = {
214258,
},
["消耗灵魂"] = {
214261,
},
["恶魔处决"] = {
214270,
},
["恶魔魅惑"] = {
214271,
},
["穆兹·吉格"] = {
214272,
},
["制造结界"] = {
214277,
214283,
},
["小滩油渍"] = {
214280,
214281,
},
["伊利达雷的领袖：伊利达雷之礼"] = {
214282,
},
["艾瑟·智水立式回路"] = {
214285,
},
["会谈：信号弹"] = {
214287,
},
["装备回收的武器"] = {
214290,
},
["阿哈拉复活盐须"] = {
214291,
},
["奶奶在这里"] = {
214293,
},
["取消艾瑟召唤"] = {
214309,
},
["击杀所得：伊墨瑞尔·影卫"] = {
214317,
},
["Restless Sea Victory Reward (Shrine 02)"] = {
214319,
},
["穿越时光"] = {
214324,
},
["邪恶伏击"] = {
214328,
214339,
214346,
214348,
215215,
215219,
215253,
388942,
388982,
388984,
},
["Ping Snaggle"] = {
214329,
},
["Scepter of Tides AFK Aura"] = {
214330,
},
["恶魔之门施法"] = {
214332,
},
["驼鹿聚集区域触发器已进入"] = {
214333,
214347,
231608,
231609,
},
["思维潮汐"] = {
214334,
},
["Ping Guardians"] = {
214344,
307843,
312028,
312075,
314887,
},
["追随者：拉格瓦尔德·龙脉"] = {
214353,
},
["追随者：菲娜·伯恩多提尔"] = {
214354,
},
["恶魔爆炸"] = {
214355,
},
["发射套索"] = {
214357,
214542,
214544,
220419,
251909,
},
["恶魔上勾拳"] = {
214358,
},
["邪霜之环"] = {
214359,
214364,
},
["Orathis Holding Seed Visual"] = {
214362,
},
["Warm Up Assassination Rogue Acquisition Scenario"] = {
214363,
228927,
},
["刺杀之刃"] = {
214368,
},
["魔典：奥术之道"] = {
214370,
},
["Move Like No Other:邪能传送门"] = {
214378,
},
["检查箱子"] = {
214379,
221263,
},
["追随者：斯沃根暗影斗篷"] = {
214381,
},
["追随者：海姆达尔"] = {
214382,
},
["追随者：铁矮人"] = {
214383,
},
["追随者：伊米隆国王"] = {
214384,
},
["追随者：托里姆"] = {
214385,
},
["追随者：霍迪尔"] = {
214386,
},
["艾瑞达传送出去"] = {
214390,
},
["乔装潜入"] = {
214391,
345716,
},
["昏睡凝视"] = {
214401,
},
["Valewalker Guardian Aura"] = {
214393,
},
["盐须被复活"] = {
214395,
},
["瓦格斯传送出去"] = {
214400,
},
["丝黛拉苟萨卫士 + 场景光环"] = {
214402,
},
["玛瑟里顿之力"] = {
214404,
},
["召唤山谷行者守卫"] = {
214406,
},
["维持召唤：山谷行者守卫"] = {
214407,
},
["雷霆之跃"] = {
214408,
214409,
},
["装满的酒桶"] = {
214428,
},
["Fist of Ra-Den AFK Aura"] = {
214438,
},
["恶魔之门召唤"] = {
214442,
},
["凶猛之角"] = {
214448,
214453,
},
["纠缠梦魇"] = {
214460,
214462,
214463,
},
["悲鸣"] = {
214461,
},
["在碎风小径行走"] = {
214468,
},
["Ping Raging Tempests"] = {
214470,
},
["沉重的践踏"] = {
214472,
},
["燃烧的套索"] = {
214476,
220467,
},
["Energize (Longer, DNT)"] = {
214487,
},
["梦魇灵魂"] = {
214497,
},
["Kill Credit: Unseen Protection"] = {
214504,
},
["回荡之星"] = {
214508,
214519,
},
["Ping Ebonhorn"] = {
214509,
},
["恶魔隐形"] = {
214510,
},
["移除障碍"] = {
214512,
220011,
334801,
1235643,
1235644,
},
["血红之月"] = {
214513,
214518,
214520,
214521,
214523,
},
["天怒"] = {
214514,
465660,
465661,
},
["智慧之雾"] = {
214516,
},
["芬利的装扮"] = {
214517,
},
["梦魇之矛"] = {
214529,
},
["Move Like No Other:箱子爆炸"] = {
214531,
},
["召唤套索发射器"] = {
214537,
214538,
219123,
},
["重型践踏"] = {
214541,
395936,
412283,
412614,
},
["隆起"] = {
214552,
},
["放弃套索任务"] = {
214554,
},
["召唤男爵"] = {
214555,
},
["男爵就在附近"] = {
214556,
},
["Corine Escort Combat Ping"] = {
214558,
},
["取消召唤光环"] = {
214562,
},
["清除康妮"] = {
214568,
},
["激怒符角牛"] = {
214580,
214590,
},
["维斯托克的俘获"] = {
214585,
},
["霜寒护甲"] = {
289400,
},
["仪式 等级1"] = {
214595,
},
["领土冲锋"] = {
214596,
214597,
},
["扔出一堆鱼"] = {
214598,
},
["仪式 等级2"] = {
214600,
},
["仪式 等级3"] = {
214602,
},
["干草叉"] = {
214603,
},
["虚空增效"] = {
403303,
403304,
403305,
403306,
403308,
404557,
404564,
406915,
406916,
406917,
406920,
406922,
408577,
411718,
450138,
1238921,
1238922,
},
["巨大仪式法术条"] = {
214607,
},
["早先破损的海岸天空盒子"] = {
214608,
226036,
},
["被激怒！"] = {
214613,
275370,
455062,
463742,
473165,
},
["奥术能量陷阱"] = {
214615,
254084,
},
["追踪睡眠"] = {
214617,
},
["溃烂凋零"] = {
214618,
},
["奥术能量陷阱符文"] = {
214619,
},
["督军的坚韧"] = {
214624,
},
["暗影烈焰爆发"] = {
1257799,
},
["碎裂箭"] = {
214629,
},
["奥术能量陷阱光环"] = {
214630,
},
["Decal Bug"] = {
214635,
},
["套索放射器底座"] = {
214639,
},
["清除艾德瑞斯"] = {
214640,
},
["召唤通往黑暗神殿的传送门"] = {
214642,
},
["昏厥"] = {
214644,
214646,
214647,
251597,
251598,
251600,
},
["督军的力竭"] = {
214648,
},
["男爵卫士"] = {
214650,
},
["九重寒冰"] = {
214664,
},
["刺入"] = {
214669,
},
["小鼓"] = {
214674,
},
["锋锐之牙"] = {
214675,
214676,
258798,
},
["Maniac Transform Red Minion Callout 02"] = {
214678,
},
["Maniac Transform Red Minion Callout 03"] = {
214679,
},
["Maniac Transform Red Minion Callout 04"] = {
214680,
},
["Maniac Transform Red Minion Callout 05"] = {
214681,
},
["烟雾掩护"] = {
214682,
},
["卡德加守卫"] = {
214684,
},
["脆弱的护板"] = {
214691,
},
["共鸣板"] = {
214693,
214698,
},
["邪能伏击传送门"] = {
214695,
},
["魔法钥匙"] = {
214696,
},
["邪能传送门到达爆炸"] = {
214699,
},
["邪能传送门爆炸"] = {
214701,
},
["丢弃钥匙"] = {
214702,
},
["梦魇冲击拯救者"] = {
214706,
},
["上古之种"] = {
214708,
},
["凡多斯装束引导"] = {
214709,
},
["邪能之握并传送"] = {
214730,
214751,
},
["摧毁神器：阿莎曼之牙"] = {
214725,
},
["乘船"] = {
214728,
268925,
271618,
},
["黑锋之翼的视界"] = {
214733,
},
["撕碎者之牙"] = {
214736,
},
["发现法师"] = {
214741,
},
["冥海之水的永恒印记"] = {
214742,
},
["受难灵魂"] = {
214744,
},
["Boss Reveal Scene: Frost Mage"] = {
214758,
},
["召唤鼓"] = {
214759,
},
["Set Self to Drum Phase"] = {
214760,
},
["制造一叠书籍"] = {
214763,
},
["制造精美的餐具"] = {
214764,
},
["制作塔莉萨的法袍"] = {
214765,
},
["已收集的卷轴"] = {
214767,
},
["阶段：“上古的秘密”条件完成"] = {
214768,
},
["米尔豪斯守卫移除"] = {
214770,
},
["Drum Summon to Threat List"] = {
214772,
},
["哈卡出现"] = {
214774,
},
["寒冰世界"] = {
214776,
},
["传送：离开艾瑞达国度"] = {
214778,
},
["孵化蜘蛛卵"] = {
214781,
266139,
},
["取消临时光环"] = {
214783,
},
["Accept Conversation"] = {
214784,
219986,
243507,
243537,
},
["Dress Conversation"] = {
214785,
},
["Tomes Conversation"] = {
214786,
},
["Spawn Hatchlings"] = {
214787,
214792,
},
["Scrolls Conversation"] = {
214788,
},
["警醒"] = {
214793,
},
["短剑痛击"] = {
214794,
269996,
274957,
277300,
},
["混沌战刃"] = {
214795,
},
["血之剑刃"] = {
214797,
214801,
},
["因格瓦尔的嚎叫"] = {
214802,
},
["席瓦拉的哀嚎"] = {
214803,
},
["法尔多拉道标已激活"] = {
214805,
},
["安格博达的挽歌"] = {
214807,
},
["XL号烟火小马"] = {
214813,
},
["下跪使用通道"] = {
214819,
},
["完成谈话"] = {
214822,
},
["迷魂步"] = {
214824,
},
["蠕行"] = {
214825,
214827,
217349,
},
["联结燃烧"] = {
214873,
},
["梦魇猛兽"] = {
214876,
},
["蚀心之雾"] = {
214878,
225797,
},
["人格转移"] = {
214880,
215065,
},
["未激活的构造体"] = {
214881,
},
["人格重合"] = {
214882,
215066,
},
["黑暗神殿的冲突：玛沃伦丝的门口光芒"] = {
214885,
},
["Confrontation at the Black Temple: Eye Beam [Male]"] = {
214886,
},
["黑暗神殿的冲突：阿卡玛抓住了伊利达雷"] = {
214888,
},
["召唤到达邪能之槌号的传送门"] = {
214890,
},
["黑暗神殿的冲突：传送至邪能之槌号"] = {
214891,
},
["饥饿之喉"] = {
214903,
273254,
273255,
},
["灵魂撕咬者"] = {
214904,
},
["血肉灼烧"] = {
214906,
},
["灵魂吞噬者"] = {
214909,
},
["戈德林之怒"] = {
214910,
},
["始祖之牙"] = {
214911,
},
["乌索克的联结"] = {
214912,
},
["加尼尔绽放"] = {
214913,
},
["飞风箭矢"] = {
214915,
},
["荒野诸神之声"] = {
214916,
},
["强化法术之刃"] = {
214918,
},
["法力降生"] = {
214919,
},
["云游者的坚韧"] = {
214920,
},
["烈风劲啸"] = {
214922,
},
["白银之触"] = {
214923,
},
["无尽光明"] = {
214924,
},
["禁忌烈焰"] = {
214925,
},
["杀手的精准"] = {
214928,
},
["诅咒钢刀"] = {
214929,
},
["军团之刃"] = {
214930,
},
["风暴守护者之力"] = {
214931,
},
["碎地猛击"] = {
214932,
418119,
433216,
435020,
435022,
435024,
},
["潮汐之流"] = {
214933,
382039,
},
["萨奇尔的残留之力"] = {
214935,
},
["不破之钢"] = {
214937,
},
["不破之壁"] = {
214939,
},
["炼狱之握"] = {
214940,
},
["梅里斯现身"] = {
214942,
},
["斯沃根的愤怒"] = {
214954,
},
["Combat Tracker"] = {
214955,
},
["敌对守卫"] = {
214959,
},
["击杀所得：艾比西安闪回："] = {
214960,
},
["霜覆"] = {
1249705,
},
["隐形伤害减免"] = {
214963,
},
["染血利刃"] = {
214967,
458753,
460499,
460500,
},
["DK Shadow Channel"] = {
214973,
},
["死亡骑士射线"] = {
214978,
227814,
},
["追随者：大法师卡雷"] = {
214986,
},
["吞噬生者"] = {
214999,
215000,
215018,
},
["守望者猫头鹰"] = {
214994,
},
["勇士：阿卡玛"] = {
215001,
},
["暂停时间"] = {
417309,
419298,
},
["困住地狱犬"] = {
215007,
215010,
},
["追随者：大法师茉德拉"] = {
215009,
},
["转化"] = {
215012,
394207,
},
["冰霜法师任务完成"] = {
215019,
215095,
215520,
},
["切掉"] = {
215025,
},
["恶魔幻象刷新装饰物"] = {
215026,
},
["Deactivated Construct Cosmetic Freeze"] = {
215039,
},
["萦绕的饥饿"] = {
215041,
215059,
215063,
},
["假肉投掷"] = {
215044,
},
["弹性电路"] = {
215045,
},
["Arcane Cast Omni"] = {
215046,
},
["Energy Aura state 01"] = {
215048,
},
["裂体撕扯"] = {
215056,
},
["Hold Rock"] = {
215060,
},
["钢铁之爪"] = {
215061,
},
["召唤肉块"] = {
215067,
},
["塔克瑟里特克斯的命令"] = {
215069,
},
["假人充能"] = {
215082,
},
["躲避跳跃"] = {
215084,
},
["对话：诺格弗格"] = {
215085,
215086,
215118,
215619,
215621,
215622,
215623,
215624,
217577,
217578,
217579,
217580,
217585,
217586,
217591,
217596,
217598,
217599,
217601,
217602,
217604,
217605,
217609,
217610,
},
["抬走母鹿"] = {
215087,
},
["吃腰肉"] = {
215088,
},
["命运驾驭者"] = {
215157,
},
["实验"] = {
215093,
},
["纳因图斯的脊骨"] = {
227201,
227203,
},
["传送：离开阿洛迪的地窖"] = {
215097,
},
["标枪投掷"] = {
317875,
317876,
319411,
319924,
324309,
},
["Quest Complete: Valewalker's Burden"] = {
215108,
},
["弑君者"] = {
215113,
215114,
215115,
},
["勇士：阿卡玛之影"] = {
215116,
},
["勇士：主母玛沃伦丝"] = {
215117,
},
["Sound Super Regen"] = {
215121,
},
["Sound Super Block"] = {
215122,
},
["Sound Super Crit"] = {
215123,
},
["Sound Super Parry"] = {
215124,
},
["邪风"] = {
215125,
215142,
},
["勇士：受难者奥图里斯"] = {
215129,
},
["勇士：凯恩·日怒"] = {
215133,
},
["[DNT]Holding Pearl"] = {
215135,
},
["给予细砂"] = {
215136,
},
["勇士：阿莎·鸦歌"] = {
215138,
},
["长期引导"] = {
215141,
},
["前往新达拉然"] = {
215144,
},
["正在稳定"] = {
215146,
215147,
233342,
284298,
284739,
284742,
284975,
360173,
},
["勇士：考瓦斯·血棘"] = {
215148,
},
["坐下时饮用"] = {
215150,
},
["追随者：米尔豪斯·法力风暴"] = {
215152,
},
["携带种子到达枢纽"] = {
215153,
},
["魔虫诱饵"] = {
215154,
},
["投掷鱼人"] = {
215156,
215161,
295723,
388563,
388572,
},
["追随者：奥术元素"] = {
215164,
},
["被肉块击中"] = {
215166,
},
["肉块的泥泞血池"] = {
215167,
},
["追随者：拉文德维尔"] = {
215168,
},
["追随者：艾莎拉·维林克斯"] = {
215171,
},
["深渊之焰"] = {
215183,
},
["投掷之矛"] = {
215185,
259603,
259608,
},
["Gurglrgmrgl!"] = {
215186,
223412,
},
["奇怪的宝石"] = {
227164,
},
["相位之网"] = {
215197,
},
["相位结网"] = {
215198,
},
["霜符卷轴"] = {
215199,
},
["治疗我"] = {
215211,
255806,
369407,
},
["恶魔耐久"] = {
215223,
},
["一箱蔚蓝武器"] = {
215229,
},
["梦魇之怒"] = {
215233,
215234,
},
["覆舟"] = {
215237,
},
["扫除职责"] = {
215238,
},
["烫符卷轴"] = {
215239,
},
["击杀所得：铁匠凯瑞尔"] = {
215242,
},
["和NPC谈谈"] = {
215243,
},
["魔符卷轴"] = {
215244,
},
["自动清扫器"] = {
215245,
215252,
},
["莎赫拉丝主母的诱惑"] = {
215250,
},
["Mod Scale -40%"] = {
215251,
},
["幽灵视觉过载"] = {
215254,
},
["带来光明……"] = {
215258,
},
["黑暗神殿的冲突：传送视觉效果"] = {
215261,
},
["Zone Breadcrumb Already Obtained"] = {
215269,
},
["小鬼烧尽"] = {
215273,
},
["开镜"] = {
215274,
},
["混乱裂隙"] = {
215276,
219117,
246887,
246898,
302256,
350394,
394243,
},
["线索已提供"] = {
215281,
},
["肆虐风暴"] = {
371331,
371332,
376323,
383106,
395962,
405290,
},
["Cage Rematch"] = {
215299,
215321,
},
["占卜宝珠"] = {
215301,
},
["取消禁忌魔典光环"] = {
215304,
},
["猛烈生长"] = {
215312,
223518,
223603,
280551,
},
["钢铁神经"] = {
215313,
},
["空气激流"] = {
313425,
313430,
},
["Crystal Dummy Aura 1"] = {
215316,
},
["Crystal Dummy Aura 2"] = {
215325,
},
["Crystal Dummy Aura 3"] = {
215326,
},
["Crystal Dummy Aura 4"] = {
215327,
},
["Crystal Dummy Aura 5"] = {
215328,
},
["协调"] = {
215333,
},
["狰狞的长矛"] = {
215337,
215342,
215346,
},
["黑暗神殿的冲突：眼棱【女】"] = {
215343,
},
["黑暗神殿的冲突：被捕视觉效果"] = {
215344,
},
["召唤失落已久的角鹰兽"] = {
215345,
},
["消除屏障"] = {
215359,
230934,
},
["召唤骨骸"] = {
215363,
},
["腕爪"] = {
215364,
},
["陶森之力"] = {
215366,
215367,
},
["重拳出击！"] = {
215373,
},
["巨口饿了"] = {
215377,
},
["邪能能量"] = {
215378,
224219,
233111,
239496,
240121,
},
["元素武器"] = {
215381,
384355,
408390,
},
["Ping Captive"] = {
215384,
287473,
312519,
320264,
343966,
345401,
},
["Summan Than"] = {
215389,
},
["召唤艾斯提娜"] = {
215392,
},
["小型灵魂残片"] = {
215393,
},
["石化冲击"] = {
215394,
},
["惊愕猛击"] = {
215395,
357862,
},
["追踪大师"] = {
215403,
},
["灵魂的轰鸣"] = {
215445,
215447,
215487,
},
["能量湍流"] = {
215414,
},
["开始强化"] = {
215417,
},
["黑暗神殿的冲突：召唤阿卡玛之影"] = {
215422,
},
["Boost 2.0 [Priest|Disc] - Advanced Combat B - Watcher"] = {
215423,
},
["Boost 2.0 [Priest|Disc] - Advanced Combat A - Watcher"] = {
215424,
},
["召唤迦罗娜"] = {
215426,
},
["气旋"] = {
215431,
215434,
},
["热能对流"] = {
215440,
215441,
372083,
416715,
},
["死灵毒液"] = {
215449,
215451,
215452,
215459,
215469,
218831,
331192,
358012,
},
["追随者：伊芙琳"] = {
215453,
},
["召唤法力酒杯"] = {
215462,
},
["驱逐暗影"] = {
242475,
},
["Arrive in Suramar Intro"] = {
215470,
},
["Set Quest Credit for Ebonchill"] = {
215477,
},
["焚烧殆尽"] = {
1257343,
1257348,
1257349,
1257350,
1271320,
},
["酒醒入定"] = {
215479,
322120,
},
["召唤维伦妮"] = {
215481,
},
["军团战舰"] = {
215486,
225710,
226225,
235074,
241214,
},
["长角打击"] = {
215488,
},
["鬼魂幻影"] = {
215491,
},
["坚持住"] = {
215504,
},
["召唤敏捷的小蜘蛛"] = {
215505,
215507,
215508,
},
["锯齿羽翼"] = {
215506,
},
["清除菲恩"] = {
215531,
},
["召唤菲恩"] = {
215532,
},
["创伤"] = {
215537,
215538,
},
["Set Quest Credit for non Frost Mages"] = {
215539,
},
["光环：卡雷消除"] = {
215540,
},
["保护莉安娜：参与光环"] = {
215548,
},
["击杀所得：保护莉安娜"] = {
215549,
},
["结束事件"] = {
215554,
},
["一箱附魔蔚蓝武器"] = {
215561,
},
["Ping Arthas"] = {
215563,
283766,
},
["鸟以群分"] = {
215564,
425109,
},
["Fake Nether Skybox"] = {
215565,
233573,
},
["新鲜血肉"] = {
215568,
220713,
259568,
316044,
340395,
340403,
},
["发送事件：波数1"] = {
215575,
},
["踏雾而行"] = {
353110,
353111,
},
["发送事件：波数2"] = {
215578,
},
["发送事件：波数3"] = {
215580,
},
["Pulsing Egg Cosmetic"] = {
215581,
},
["幻象：虚空"] = {
215600,
},
["Bat Ghost Visual"] = {
215605,
},
["Legion Expansion Started Tracking Quest"] = {
215608,
},
["幽灵火盆"] = {
215620,
},
["烹骨"] = {
215633,
215708,
},
["Impaled Visual"] = {
215635,
},
["击杀记分：关闭军团传送门"] = {
215642,
},
["召唤守卫（战斗）"] = {
215651,
},
["美德之盾"] = {
215652,
},
["召唤不稳定的元素假人法术"] = {
215665,
},
["Preload Suramar Intro Personal Phase"] = {
215671,
},
["放弃任务：残响回声"] = {
215675,
},
["召唤不稳定的元素"] = {
215691,
},
["海卫猛击"] = {
215697,
},
["击杀所得：大法师卡德加"] = {
215704,
},
["装饰性熔岩喷发"] = {
215716,
},
["内脏打击"] = {
215721,
},
["艾莉娜步行谈话"] = {
215722,
},
["乌瑟尔的狼人祭品"] = {
215726,
},
["乌瑟尔的熊猫人祭品"] = {
215728,
},
["跪地挽弓"] = {
215731,
},
["Scene:Moonfall Outro"] = {
215733,
},
["格罗姆的地精祭品"] = {
215734,
},
["格罗姆的熊猫人祭品"] = {
215735,
},
["邪眼"] = {
215737,
231985,
233560,
233677,
236261,
1292388,
1292752,
1292758,
1292761,
},
["揭示恶魔"] = {
215743,
},
["磨砺宝剑"] = {
215744,
},
["瑟芬崔斯克的子嗣"] = {
215750,
},
["虹吸"] = {
215749,
219647,
239477,
248819,
255111,
294129,
294162,
302921,
339469,
346490,
392250,
392254,
399312,
409907,
409908,
416111,
1231833,
1244330,
},
["邪能聚爆"] = {
215762,
},
["邪能聚爆次级法术02"] = {
215764,
},
["圣光之耀"] = {
215768,
355851,
356084,
},
["Strange Bedfellows: Spawn Lochaber Spacer Aura & Malace Met Kill Credit"] = {
215770,
},
["光环：瓦格斯获救"] = {
215772,
},
["传送到恶魔猎手职业大厅"] = {
215782,
232170,
},
["传送到死亡骑士职业大厅"] = {
215783,
},
["传送到德鲁伊职业大厅"] = {
215784,
},
["传送到猎人职业大厅"] = {
215786,
},
["传送到法师职业大厅"] = {
215787,
},
["传送到武僧职业大厅"] = {
215788,
},
["传送到圣骑士的职业大厅"] = {
215789,
},
["传送到牧师职业大厅"] = {
215790,
},
["传送到潜行者职业大厅"] = {
215791,
},
["传送送到艾泽拉斯之心"] = {
215792,
},
["传送到术士职业大厅"] = {
215793,
},
["传送到战士职业大厅"] = {
215794,
},
["大嘴"] = {
215796,
},
["巨熊拥抱"] = {
215799,
},
["小鬼"] = {
215809,
215812,
215814,
},
["邪能愤怒卫士恶魔"] = {
215827,
215828,
215829,
},
["黑暗收割助祭"] = {
215832,
215833,
215834,
},
["Set Quest Credit for End of Saga"] = {
215838,
},
["Zone Support - All Zones / Building Activation Manager"] = {
215843,
255686,
},
["邪能魔仆"] = {
215847,
},
["六魂包"] = {
215850,
218837,
},
["取消骑乘维瑟尔"] = {
215851,
},
["真理追寻者"] = {
215854,
215903,
215907,
215951,
227259,
},
["燃烧大地"] = {
215856,
215872,
},
["事件：玩家走向瓦格斯"] = {
215862,
},
["光环：瓦格斯定住玩家"] = {
215863,
},
["Boost 2.0 [Mage|Frost] - Watch for Ice Lance With Fingers of Frost"] = {
215878,
},
["Boost 2.0 [Mage|Frost] - On Ice Lance With Fingers of Frost"] = {
215880,
},
["Boost 2.0 [Mage|Frost] - Watch for Fingers of Frost"] = {
215881,
},
["装饰性邪能喷发"] = {
215882,
},
["Permanent Feign Death (Burned v2)"] = {
215899,
},
["易爆能量"] = {
215908,
451303,
},
["持久凶暴"] = {
215911,
},
["暴露回声"] = {
215912,
},
["Conversation - Vethir Flavor"] = {
215914,
},
["Truthguard Area Trigger"] = {
215919,
227258,
254055,
364956,
},
["会见欧瑞克·图哈特"] = {
215922,
215924,
},
["会见塔瓦德"] = {
215926,
215927,
},
["会见伊芙瑞娜"] = {
215930,
215932,
},
["会见塔胡"] = {
215933,
215934,
},
["灵魂侵蚀"] = {
304164,
307790,
},
["魔棒火花"] = {
215937,
},
["Cosmetic - Holy Glow"] = {
215939,
},
["Wand Spark Guardian Aura"] = {
215947,
},
["Summon:Wand Spark 1"] = {
215948,
},
["Summon:Wand Spark 2"] = {
215953,
},
["Summon:Wand Spark 3"] = {
215954,
},
["瓦拉加尔之道"] = {
215964,
215965,
216010,
216011,
216012,
216013,
216014,
216015,
},
["双重光束"] = {
215961,
},
["Boost 2.0 [Mage|Frost] - Frost Nova Refunder"] = {
215968,
},
["血溅四方"] = {
215975,
},
["腐肉梦魇"] = {
215973,
},
["瑟莉亚区域触发器"] = {
215981,
},
["救赎者之魂"] = {
215982,
217941,
},
["奎因艾尔区域触发器"] = {
215983,
},
["柯拉艾尔区域触发器"] = {
215984,
},
["没有余烬生成"] = {
215991,
},
["法力尖刺"] = {
235984,
},
["变形为枯法者"] = {
215994,
},
["奥丁的凝视"] = {
215997,
},
["Summon:Wand Spark 4"] = {
216017,
},
["鱼人爸爸装扮"] = {
216018,
},
["鱼人妈妈装扮"] = {
216021,
},
["奥比斯光束"] = {
216022,
},
["急速追击"] = {
216028,
},
["通往晴日峰的传送门"] = {
216029,
312010,
},
["勇士：贝拉斯·黎明之刃"] = {
216031,
},
["刀锋冲刺"] = {
216035,
216036,
256644,
256645,
271877,
271878,
271881,
271896,
377013,
418793,
418794,
418796,
1254460,
1254475,
1254477,
1254478,
1254479,
1254497,
1254498,
},
["燃烧的灵魂"] = {
274289,
280012,
352572,
},
["物品光环"] = {
230167,
230207,
230211,
},
["折磨哭号"] = {
216044,
},
["召唤古薇娜"] = {
216056,
216057,
},
["召唤大法师瓦格斯"] = {
216060,
},
["追踪者之影"] = {
216068,
216069,
216070,
216091,
216103,
},
["凶猛暴怒"] = {
216072,
216073,
},
["迷雾涌动"] = {
216074,
},
["Set Quest Credit for Brother's Trail"] = {
216077,
},
["Starting Area Marker (A)"] = {
216078,
},
["大法师瓦格斯就在附近"] = {
216080,
},
["机械炸弹松鼠"] = {
216092,
216093,
320793,
},
["狂暴猛击"] = {
216088,
},
["雷特森·焰怒"] = {
216089,
},
["Clear Area"] = {
216112,
},
["Phin Ping - Bad Pile"] = {
216119,
},
["祈求光明"] = {
216122,
},
["致命刺寒"] = {
216123,
216155,
216177,
},
["血之腐蚀"] = {
252600,
253579,
255045,
255705,
262987,
},
["逐雾猎犬"] = {
216133,
},
["利羽飞舞"] = {
216198,
216205,
},
["烈焰本质"] = {
216152,
},
["艾瑞达双子"] = {
216153,
216156,
216162,
},
["萨洛拉丝女王"] = {
216157,
},
["高阶术士奥蕾塞丝"] = {
216160,
},
["光环：夜之子灵魂石可用"] = {
216166,
},
["隐形检测"] = {
216171,
},
["召唤邪能蝙蝠营救载具"] = {
216174,
225306,
},
["苏和现身"] = {
216179,
},
["能量喷发"] = {
216184,
216185,
},
["召唤脉动的水晶"] = {
216193,
},
["Conversation - Vydhar Flavor"] = {
216211,
},
["飞往神射手营地"] = {
216213,
216216,
},
["仪式焦镜"] = {
216530,
216534,
},
["力量印记"] = {
216228,
},
["配方：战甲面具（等级2）"] = {
216231,
},
["配方：战甲手套（等级2）"] = {
216232,
},
["配方：战甲长裤（等级2）"] = {
216233,
},
["配方：战缚护手（等级2）"] = {
216234,
},
["配方：战缚头盔（等级2）"] = {
216235,
},
["配方：战缚绑腿（等级2）"] = {
216236,
},
["水晶之力"] = {
216248,
216252,
},
["焰缚"] = {
216256,
216257,
221429,
221430,
},
["Client-Side Trail"] = {
216258,
221806,
},
["深思"] = {
216268,
},
["Allowance Aura"] = {
216269,
},
["狂野挥砍"] = {
216273,
},
["会谈：勇士奇拉"] = {
216275,
},
["召唤砂石"] = {
216297,
},
["夜之子灵魂石"] = {
216307,
235223,
},
["坐下时进食"] = {
216322,
262289,
},
["复仇十字军"] = {
394088,
},
["炖土豆"] = {
216334,
},
["军团入侵 Spawn Cosmetic"] = {
216335,
222514,
},
["重置任务"] = {
216336,
241751,
},
["自然的报复"] = {
216340,
},
["符文铭刻"] = {
216341,
268207,
268210,
288097,
469379,
},
["肋排大餐"] = {
216354,
},
["奥术轰炸"] = {
291230,
352556,
424951,
458423,
458438,
458439,
458444,
},
["水裔"] = {
216355,
},
["前往破碎海滩（客户端场景）"] = {
216356,
},
["符文蚀刻"] = {
216357,
216358,
312533,
312536,
},
["炼狱升腾"] = {
216359,
216369,
},
["Mythic HP Overflow Adjustor"] = {
216362,
},
["维持召唤：菲恩"] = {
216364,
},
["爆炸的弩炮"] = {
216365,
},
["大地复苏"] = {
216366,
217648,
},
["Eternal Tether Periodic"] = {
216370,
},
["Battle for the Exodar Launcher"] = {
216378,
220513,
},
["卡萨纳提尔装饰射线"] = {
216381,
},
["携带两只酒桶"] = {
216397,
217943,
},
["净化暗影"] = {
436130,
1218018,
1218019,
},
["哀难"] = {
216412,
238558,
362189,
362190,
},
["奥术放逐"] = {
216414,
},
["Conversation: Yalia Yells"] = {
216415,
},
["Disc Priest Spell Bar"] = {
216416,
},
["Holy Priest Spell Bar"] = {
216419,
},
["火焰轰炸"] = {
216427,
},
["携带酒桶 - 右臂"] = {
216439,
},
["携带酒桶 - 左臂"] = {
216440,
},
["召唤伊崔格"] = {
216443,
233790,
269222,
277385,
277386,
305920,
},
["Cancel Eitrigg Aura"] = {
216447,
},
["Move Like No Other:鬼祟小鬼的轨迹"] = {
216454,
},
["咸水气泡"] = {
216460,
216462,
297324,
297335,
297338,
297398,
297402,
303276,
},
["碎片动荡"] = {
216457,
},
["被折磨的幽魂产生"] = {
216459,
},
["幽光鱼竿"] = {
216461,
216487,
216489,
216490,
216491,
216492,
},
["碎片分裂"] = {
216466,
},
["Emote - HandsClosed"] = {
216469,
},
["会谈：伊墨瑞尔结束演讲"] = {
216477,
218560,
},
["投掷鱼"] = {
216486,
225322,
},
["召唤达尔顿"] = {
216497,
},
["Cancel Dalton Aura"] = {
216503,
},
["粉碎波浪"] = {
276984,
276985,
276986,
276988,
375385,
},
["Cosmetic - Kathra Beam State"] = {
216505,
},
["最终的提议：召唤基尔加丹"] = {
216525,
},
["最终的提议：召唤传送门"] = {
216532,
},
["最终的提议：传送门符文"] = {
216533,
},
["Generic - Earthquake Camera Shake - 4 sec - Only Seen By Caster"] = {
216537,
},
["Cosmetic - Demonic Circle - Teleport Visual [Spawn]"] = {
216540,
},
["Cosmetic - Demonic Circle - Teleport Visual"] = {
216563,
},
["不速之客：凯丽娅和瓦雷迪斯离开"] = {
216609,
},
["尼斯卡拉的入侵：Teleport to the Niskara Scenario - Altruis Version"] = {
216677,
},
["尼斯卡拉的入侵：Scenario Start Client-Side Scene"] = {
216678,
},
["激活控制面板"] = {
216679,
232566,
232591,
},
["尼斯卡拉的入侵：Teleport to the Niskara Scenario - Kayn Version"] = {
216680,
},
["夜之终结"] = {
339341,
},
["冰水晶"] = {
216696,
},
["假死并复活"] = {
216709,
},
["被折磨的灵魂消耗"] = {
216714,
},
["虚空喷发"] = {
1235362,
},
["暗影之环"] = {
216725,
216728,
},
["溢出能量"] = {
216746,
459275,
459276,
459282,
459320,
},
["召唤枯法流亡者"] = {
216747,
219220,
223091,
223745,
},
["召唤枯法狂战士"] = {
216750,
},
["召唤枯法怒法者"] = {
216752,
},
["召唤枯法魔力先知"] = {
216753,
},
["黑暗之波"] = {
216756,
216866,
234685,
235047,
235048,
235049,
235050,
},
["能量驱逐"] = {
216765,
216766,
216770,
216771,
216772,
386077,
386338,
},
["鬼灵"] = {
216764,
},
["Legertha Cosmetics"] = {
216778,
},
["追随者：罗伦·雷蹄"] = {
216785,
},
["追随者：雷克萨"] = {
216787,
273025,
},
["追随者：兽王希莱尔"] = {
216788,
},
["追随者：艾迪·泡沼"] = {
216789,
},
["追随者：赫米特·奈辛瓦里"] = {
216790,
},
["追随者：猎手布雷克"] = {
216791,
},
["Ping Citizen"] = {
216792,
334278,
},
["追随者：哈杜伦·明翼"] = {
216793,
},
["Phin Ping - Check House"] = {
216795,
},
["吞食狂热者"] = {
216797,
216826,
},
["Riddle of the Land Complete"] = {
216801,
},
["邪恶之跃"] = {
216808,
},
["灵魂投射"] = {
216816,
},
["艾希迪尔被困"] = {
216818,
},
["召唤构造体"] = {
216835,
252240,
313731,
365776,
365779,
},
["Conversation - H - Saurfang Flight"] = {
216838,
},
["谜语完成"] = {
216839,
},
["大地之谜完成"] = {
216840,
},
["鲜花之谜完成"] = {
216841,
216842,
},
["踹门"] = {
216844,
217035,
},
["净化之谜完成"] = {
216845,
216846,
},
["撼地之棍"] = {
216847,
},
["夜之子灵魂石邪能"] = {
216848,
},
["神圣职责"] = {
216853,
1229246,
1229247,
},
["吞噬蝗虫"] = {
216854,
},
["圣光守护"] = {
216855,
},
["光环：瓦格斯守卫移除"] = {
216858,
},
["真菌迷乱"] = {
216859,
},
["纯洁审判"] = {
216860,
217848,
355858,
},
["Credit - Ritual Stone Destroyed"] = {
216863,
},
["吸收安瑟瑞尔"] = {
216865,
},
["抓住捕蝇者"] = {
216874,
},
["暗影化身"] = {
216885,
216887,
216888,
},
["Conversation - A - Danath Flight"] = {
216892,
},
["虚空溶解"] = {
216900,
252489,
297330,
404172,
1221942,
1227907,
1236915,
1237943,
},
["定速死亡"] = {
216902,
},
["鱼人之爱"] = {
216905,
},
["吞噬世界之力"] = {
217039,
},
["恐惧波"] = {
216911,
249246,
},
["7.0 Artifacts - Monk - Wyrmtounge - Carrying Grain"] = {
216921,
},
["追随者：朱莉亚·塞雷斯蒂"] = {
216923,
},
["追随者：德拉丝·月牙"] = {
216924,
},
["追随者：救赎者阿拉托尔"] = {
216925,
},
["追随者：洛萨克森"] = {
216926,
},
["尼斯卡拉的入侵：飞行"] = {
216927,
},
["枯法指挥官 - 进攻模式"] = {
216937,
},
["枯法指挥官 - 跟随模式"] = {
216938,
},
["跟着我！"] = {
216942,
},
["进攻！"] = {
216943,
216958,
277702,
292151,
292154,
317773,
317789,
319564,
354339,
392274,
392290,
392428,
392431,
392433,
432511,
444424,
},
["Nightborne Civilian Trust [DNT]"] = {
216949,
},
["Palenquin Costume"] = {
216951,
228113,
},
["击杀所得：远行者"] = {
216955,
},
["Bearer Front Right"] = {
216959,
},
["地狱犬幼崽"] = {
216962,
224201,
},
["元素共鸣"] = {
216964,
216970,
1258895,
},
["紫色能量棒"] = {
216966,
},
["Silgryn Transition Guardian Aura"] = {
216971,
},
["Credit - God-King Scene"] = {
216973,
},
["会谈：温蕾萨帮助"] = {
216975,
},
["Conversation - Havi's Task"] = {
216979,
},
["召唤肩舆"] = {
216980,
},
["Dancing Fox Aura"] = {
216982,
},
["虚空之眼溶解"] = {
216984,
},
["尼斯卡拉的入侵：褪入黑暗"] = {
216986,
},
["吸收不稳定的能量"] = {
216998,
381574,
},
["蛮兽窒息"] = {
217002,
217007,
},
["催眠之雾"] = {
217003,
217018,
249235,
249239,
356984,
},
["Res Timer"] = {
217004,
},
["邪能爆炸"] = {
217013,
},
["传送到凯托斯的巢穴"] = {
217015,
},
["敏锐感知"] = {
217016,
},
["迟钝感知"] = {
217021,
},
["鹿角冲撞"] = {
217023,
},
["召唤成群的愤怒仆从"] = {
217028,
},
["鬼魂消失"] = {
217038,
},
["Cosmetic - Kathra Explosion"] = {
217047,
},
["踩踏法力果"] = {
217056,
217057,
217062,
},
["审判打击"] = {
217058,
},
["携带木桶"] = {
217059,
289024,
},
["Intro Skybox"] = {
217061,
},
["正在激活夜之子灵魂石"] = {
217063,
},
["哀伤噬咬"] = {
217066,
},
["AI Cast - Empowered Runestone"] = {
217072,
},
["收集蚱蜢"] = {
217074,
},
["强化符文石"] = {
217077,
},
["荣耀杀戮"] = {
217078,
},
["隐匿通道"] = {
217084,
235739,
382195,
},
["睡眠保护"] = {
217086,
},
["穿刺戳击"] = {
217091,
},
["了解猎物"] = {
217094,
},
["饥饿暴怒"] = {
217095,
},
["尼斯卡拉的入侵：Step 01 - Summon Artillery Vehicle"] = {
217100,
},
["邪能活力"] = {
217101,
},
["邪能之槌号舰炮"] = {
217102,
},
["携带藤壶"] = {
217103,
},
["尼斯卡拉的入侵：Step 01 - Channel at Artillery Vehicle Facing Target"] = {
217105,
},
["蠕行之雾"] = {
217125,
},
["Cosmetic - Daze (Head Swirl, Looping)"] = {
217120,
},
["梦魇之棘"] = {
217124,
},
["变形的十字军"] = {
217133,
},
["Warm Up For Fury Warrior Acquisition Scenario"] = {
217143,
},
["开始游戏"] = {
217144,
230842,
271446,
271585,
272999,
273000,
273001,
273002,
273003,
276200,
},
["尼斯卡拉的入侵：Step 01 - Legion Devastator - Fel Cannon Cast"] = {
217147,
},
["月光滑翔"] = {
217155,
},
["尼斯卡拉的入侵：Step 01 - Legion Devastator - Fel Cannon Effect"] = {
217154,
},
["仪式"] = {
217156,
235089,
235095,
235099,
235100,
258386,
258388,
278135,
293036,
293041,
308920,
312166,
319449,
320133,
329890,
338139,
1242450,
1257630,
1257652,
},
["锯齿武器"] = {
217158,
},
["奥术责难"] = {
217161,
},
["清除游戏"] = {
217162,
},
["入梦叶腐蚀"] = {
217164,
},
["Know Your Prey - Mechanical"] = {
217168,
},
["机械猎手"] = {
217170,
},
["抓取枯法者"] = {
217179,
220642,
220646,
220648,
},
["乌拉罗格装饰"] = {
217181,
},
["酿造稀薄的魔力酒"] = {
217189,
223149,
},
["Vintner Iltheux Fruit Stomp Start Conversation"] = {
217192,
},
["Bonk Wall"] = {
217193,
217195,
},
["正在取样..."] = {
217194,
},
["Infusion Credit"] = {
217196,
},
["Nectar Credit"] = {
217199,
},
["Draught Credit"] = {
217201,
},
["踩踏葡萄"] = {
217202,
},
["Add Shadefruit"] = {
217203,
},
["Add Purified Water"] = {
217204,
},
["Add Night Lily"] = {
217205,
},
["添加纯水"] = {
217213,
},
["Add Pure Water - First"] = {
217214,
},
["甜彻心扉"] = {
217215,
},
["添加谷物"] = {
217216,
},
["Add Grain - First"] = {
217217,
},
["添加怪味啤酒"] = {
217219,
},
["Add Smelly Brew - First"] = {
217220,
},
["强化灯笼"] = {
217223,
217231,
217275,
},
["添加香蕉"] = {
217224,
},
["Add Bananas - First"] = {
217225,
},
["好酸！"] = {
217232,
},
["Intro Jump"] = {
217233,
217234,
},
["Conversation - Helya"] = {
217241,
},
["Monkey King - General Trigger 49"] = {
217244,
},
["Pure Water Credit"] = {
217248,
},
["加入纯水"] = {
217251,
},
["Fail - Timeout Failure Text"] = {
217252,
},
["纯水蒸汽"] = {
217256,
},
["传送 - 布莱克斯通大桥"] = {
217259,
},
["蓟叶 - 举着入梦叶"] = {
217268,
},
["进入破碎海滩 联盟"] = {
217273,
},
["Fail - Monkey King Says Random Failure Text"] = {
217274,
},
["谷物"] = {
217278,
},
["Grain Credit"] = {
217280,
},
["酿造魔力酒失败"] = {
217281,
},
["加入谷物"] = {
217282,
},
["双头魔发动攻击"] = {
217284,
},
["怪味啤酒"] = {
217286,
},
["Smelly Brew Credit"] = {
217287,
},
["怪味啤酒蒸汽"] = {
217288,
},
["萨萨里安"] = {
217289,
},
["加入怪味啤酒"] = {
217290,
},
["马戈斯的声望"] = {
217291,
219392,
},
["Remove Stack of Stomp Grapes"] = {
217292,
223159,
},
["香蕉"] = {
217294,
},
["Banana Credit"] = {
217295,
},
["已添加香蕉"] = {
217296,
},
["The Monkey Kings Challenge - Main"] = {
217297,
},
["事件 - 高姆大嚼特嚼"] = {
217298,
},
["召唤美猴王主人"] = {
217302,
},
["高姆大嚼特嚼"] = {
217303,
},
["追随者：梅瑞尔·邪风"] = {
217305,
},
["Know Your Prey - Beast"] = {
217306,
},
["野兽猎手"] = {
217307,
},
["Know Your Prey - Demon"] = {
217308,
},
["召唤玛尔迦"] = {
217309,
},
["追随者：大法师瓦格斯"] = {
217310,
},
["Know Your Prey - Dragon"] = {
217312,
},
["巨龙猎手"] = {
217313,
},
["Know Your Prey - Elemental"] = {
217314,
},
["元素猎人"] = {
217315,
},
["Know Your Prey - Giant"] = {
217316,
},
["巨人猎手"] = {
217317,
},
["Know Your Prey - Undead"] = {
217318,
},
["亡灵猎人"] = {
217319,
},
["Know Your Prey - Humanoid"] = {
217320,
},
["酒力测试"] = {
217321,
},
["人形猎手"] = {
217322,
},
["Trigger Remove Stack of Stomp Grapes"] = {
217323,
},
["Trigger Remove Shadefruit"] = {
217327,
},
["Trigger Remove Purified Water"] = {
217328,
},
["Trigger Remove Night Lily"] = {
217329,
},
["给予补给"] = {
217330,
218166,
},
["酿酒完成"] = {
217331,
},
["酿酒完成光环"] = {
217332,
},
["Abandon Q:42868"] = {
217333,
},
["Fill Brew Power Meter"] = {
217334,
},
["Lower Brew Power Meter"] = {
217336,
217346,
},
["Clear Brew Power Meter"] = {
217337,
},
["Force Cast Failure"] = {
217339,
},
["邪恶缠网"] = {
434828,
439205,
},
["召唤阿帕塔的伙伴，飞往至高岭"] = {
217343,
},
["传送 - 攻击者起始位置"] = {
217350,
},
["传送 - 防守者起始位置"] = {
217351,
},
["奥术故障"] = {
217354,
},
["Ashildir Range Trigger"] = {
217358,
},
["Teleporter Switch Open Visual"] = {
217366,
},
["Ping Margaux 1"] = {
217367,
},
["强势梦魇"] = {
217368,
},
["Ping Margaux 2"] = {
217370,
},
["Ping Margaux 3"] = {
217372,
},
["强势梦魇效果显示"] = {
217375,
},
["死刑"] = {
217376,
217377,
},
["最后的讯息"] = {
217378,
217379,
217528,
217566,
217567,
217569,
217570,
},
["倒刺突击"] = {
217385,
},
["尼斯卡拉的入侵：Step 01 - Legion Devastator - Fel Cannon PC Effect"] = {
217393,
},
["对话：穆拉丁"] = {
217395,
217396,
217397,
217399,
217403,
217404,
217415,
217531,
217533,
217536,
217539,
217544,
217550,
217557,
217558,
217560,
217561,
217568,
217571,
217573,
217574,
},
["持有鱼"] = {
217400,
267970,
375027,
396228,
},
["对话：弗斯塔德"] = {
217411,
217564,
217565,
},
["奥术涡流"] = {
225091,
225094,
225095,
},
["陈化室加速"] = {
217437,
217438,
},
["召唤泰克泰克的风筝（Blackout Taxi）"] = {
217441,
},
["飞往潘达利亚"] = {
217442,
217444,
},
["时空裂痕"] = {
217458,
217719,
217723,
244016,
245628,
261421,
261431,
274849,
274916,
274918,
315765,
315766,
},
["暗影幻像"] = {
217468,
310662,
310762,
},
["Elya阶段"] = {
217472,
217619,
},
["扭曲观察者科里度斯的凝视"] = {
226902,
},
["哈提的嚎叫"] = {
217475,
217477,
217503,
},
["Throw Shadefruit Visual"] = {
217476,
},
["邪能制伏"] = {
217480,
},
["Throw Purified Water Visual"] = {
217482,
},
["Throw Silver Jasmine Visual"] = {
217485,
},
["召唤邪岩秘法师"] = {
217486,
217487,
},
["召唤邪岩驯兽师"] = {
217488,
},
["动荡风暴"] = {
217491,
217556,
217562,
217575,
},
["调节光束：蓝"] = {
217492,
},
["结束游戏"] = {
217493,
217972,
272069,
},
["背叛者的牢笼碎片"] = {
217500,
},
["Tich Light"] = {
217507,
},
["尼斯卡拉的入侵：Step 01 - Summon Fel Bat Rescue Vehicle"] = {
217513,
},
["折骨者"] = {
217515,
217516,
217542,
},
["黑暗之门柱石"] = {
217551,
337096,
},
["尼斯卡拉的入侵：Step 01 - Felbat Rescue Exit Seat Spell"] = {
217520,
},
["Suramar Demon Reaction Ping - Demon"] = {
217538,
},
["石幼龙获救"] = {
217547,
},
["混乱邪爆"] = {
223428,
},
["上古之怒：烈焰"] = {
217563,
},
["血图腾先祖装饰"] = {
217572,
},
["最终消息：放弃任务"] = {
217576,
},
["盐晶利刃"] = {
217582,
217584,
217587,
217588,
},
["奥术折磨"] = {
395651,
1278280,
1278777,
1278781,
1278787,
1278904,
1278905,
1278931,
1278972,
1279016,
},
["组建部队 - 术士 A - 黑暗收割祈祷者"] = {
217594,
},
["Riddles Complete - Maintain"] = {
217606,
},
["Brewmaster - General Trigger 50"] = {
217608,
},
["传送到联盟追猎者"] = {
217614,
228799,
},
["暗夜井之泉 - 飞弹"] = {
217616,
},
["前往青龙寺"] = {
217618,
},
["Credit - Shield Examined"] = {
217623,
},
["Elya变形"] = {
217632,
},
["欧维德的冬日裹布"] = {
217647,
},
["幻象之书：艾泽拉斯"] = {
217637,
},
["收集能量"] = {
217640,
218813,
311274,
},
["幻象之书：外域"] = {
217641,
},
["幻象之书：诺森德"] = {
217644,
},
["幻象之书：大地的裂变"] = {
217645,
},
["幻象之书：元素领主"] = {
217649,
},
["幻象之书：潘达利亚"] = {
217650,
},
["小型魔网水晶"] = {
217652,
},
["Scenario - Summon Summerpetal 1a"] = {
217659,
},
["Elya Books A"] = {
217664,
},
["Elya Books B"] = {
217665,
},
["Scenario - Summon Summerpetal 2"] = {
217666,
},
["Scenario - Summon Monkey King 1a"] = {
217667,
},
["Scenario - Summon Monkey King 2"] = {
217669,
},
["Ping Daglop - Questgiver"] = {
217678,
},
["尼斯卡拉的入侵：Step 02 - Demon Hunters Jump"] = {
217680,
},
["黑暗收割祈祷者"] = {
217682,
217683,
217684,
224291,
224292,
224293,
},
["扔出香肠"] = {
217686,
},
["Credit - Shield Examined (Delay)"] = {
217696,
},
["召唤夜之子间谍"] = {
217698,
},
["乳光守护者"] = {
217700,
},
["Rendezvous Effect"] = {
217706,
},
["开始子弹地狱"] = {
217709,
217711,
217712,
217713,
217714,
},
["驱逐！"] = {
356559,
357799,
},
["Tomb of Sargeras VFX"] = {
217717,
},
["Summon Shield Stalker"] = {
217718,
},
["结束子弹地狱"] = {
217720,
},
["轨道轰炸"] = {
217734,
217736,
222182,
},
["邪焰斗篷"] = {
217741,
},
["奥术撕扯"] = {
217823,
290014,
},
["启程"] = {
217751,
221360,
432170,
},
["召唤夜之子中士"] = {
217753,
},
["邪能引擎"] = {
217754,
225713,
226226,
235783,
240062,
241764,
241769,
},
["召唤中尉皮耶特"] = {
217755,
},
["Elvire Talking Head"] = {
217757,
},
["Oculeth Talking Head"] = {
217758,
},
["Vineyard Teleport and Kill Credit"] = {
217759,
},
["Play Hub Scene:第1章"] = {
217760,
},
["分享魔力酒"] = {
217761,
},
["公式：幻象之书：元素领主"] = {
217762,
},
["杀虫"] = {
217763,
},
["洛肯的狂野月光"] = {
217764,
},
["Bribe Arluin Credit/Mana Spend"] = {
217772,
},
["军团指挥中心：发动机尾焰"] = {
217773,
},
["完成对话"] = {
217774,
227830,
227836,
},
["吞噬意志"] = {
217777,
217778,
},
["阶段更新"] = {
217781,
259239,
332832,
},
["跳上邪能蝙蝠"] = {
217798,
},
["召唤朱莉亚·塞雷斯蒂"] = {
217799,
224350,
},
["尼斯卡兰魔蝠无骑手间歇性"] = {
217811,
},
["霍迪尔的命运"] = {
217812,
},
["福枬"] = {
217813,
},
["强化跳跃"] = {
217815,
218028,
354675,
354698,
1285695,
},
["Wave Event Start Ready"] = {
217816,
},
["波浪事件对话"] = {
217817,
},
["子嗣效果"] = {
217822,
},
["Pickup Trigger Convo"] = {
217829,
},
["上古之怒：冰霜"] = {
217831,
},
["The Trial at the Temple - Abandon"] = {
217833,
217862,
217863,
217864,
},
["上古之怒：奥术"] = {
217834,
},
["创建暗夜井能量瓶"] = {
217843,
},
["Pickup Arcwine Credit"] = {
217845,
},
["幽魂狼群"] = {
217850,
226888,
280021,
280203,
},
["激活牢房3-5x1"] = {
217865,
},
["打开牢门"] = {
217881,
},
["Hold Oars"] = {
217882,
217910,
},
["传奇威能压制光环"] = {
217883,
},
["隐藏的埃奥瑟拉"] = {
217885,
},
["清除埃奥瑟拉光环"] = {
217886,
},
["解放的精萃"] = {
218277,
222542,
},
["召唤预言者努波顿"] = {
217895,
},
["努波顿的仪式"] = {
217896,
},
["正在构建..."] = {
217898,
},
["Start Rowing"] = {
217904,
},
["Stop Rowing"] = {
217906,
},
["Exit Taxi"] = {
217915,
},
["Ping Rowboat"] = {
217918,
},
["地狱践踏"] = {
217931,
248506,
},
["Out of Range Indicator"] = {
217932,
228413,
},
["Update Quest Extra data"] = {
217935,
},
["Discard Casks"] = {
217944,
},
["Discard Cask Left"] = {
217945,
},
["噩梦产物"] = {
217953,
218629,
218630,
218632,
},
["摧毁瓶子"] = {
217960,
},
["召唤邪能之槌号"] = {
217961,
219975,
},
["Kill Credit: New Blood"] = {
217962,
},
["尼斯卡拉的入侵：Fel Hammer Beam - Channel"] = {
217963,
},
["化石蛋"] = {
217964,
},
["尼斯卡拉的入侵：Step 05 - Call in the Fel Hammer - Part 2"] = {
217965,
},
["哨兵爪牙法术"] = {
217971,
},
["虚空地带"] = {
217974,
288942,
},
["海沫蜘茧"] = {
217976,
},
["跪地蜷缩起来"] = {
217977,
},
["Spire Visual Bunny State"] = {
217980,
235533,
},
["鼓舞守卫者"] = {
217984,
},
["折磨感染"] = {
217990,
},
["尼斯卡拉的入侵：Step 06 - Kil'jaeden Base FX & Damaging Area Trigger"] = {
217988,
},
["获取箱子 01"] = {
218002,
},
["奥能脉冲"] = {
299580,
299581,
},
["Velen Interact Dummy"] = {
218007,
},
["Discard Cask Right"] = {
218008,
},
["水晶回响"] = {
218020,
218021,
},
["武器更新"] = {
218022,
},
["英雄的荣耀"] = {
218023,
218029,
218036,
218084,
328583,
328584,
},
["尼斯卡拉的入侵：Fel Hammer Beam - Effect"] = {
218052,
},
["剧毒小蜘蛛召唤蛛卵"] = {
218073,
},
["巨人猛击"] = {
218077,
},
["Cosmetic ettin throw"] = {
218080,
},
["月刃"] = {
218081,
218085,
282269,
282271,
286274,
},
["Hero's Honor"] = {
218086,
},
["收集宝箱"] = {
218088,
},
["纯粹梦魇"] = {
218108,
},
["守望者之击"] = {
218109,
254325,
},
["剁肉"] = {
218111,
218167,
258691,
},
["Detect Overseer Invis"] = {
218116,
},
["Quest Invis"] = {
218119,
245408,
},
["Caravan Escort Death Aura"] = {
218120,
},
["介绍场景：深岩之洲飞行"] = {
218125,
},
["获取箱子 02"] = {
218129,
},
["奥术活化"] = {
218136,
},
["获取箱子 03"] = {
218139,
},
["埋葬"] = {
218142,
267702,
267707,
271555,
271556,
271569,
311080,
},
["Conversation - Gryphon Argument"] = {
218147,
},
["阳光坍缩"] = {
218152,
223734,
},
["朝圣之旅"] = {
218156,
},
["神秘姿态"] = {
218158,
},
["面粉包"] = {
218171,
},
["Spawn - Replace 2H with 2HL"] = {
218176,
},
["强效审判"] = {
218178,
},
["进阶训练"] = {
218182,
218185,
218186,
},
["老旧的捕熊陷阱"] = {
218188,
},
["大陷坑：传送回入口处"] = {
218193,
},
["奥德瑞尔的狂暴头盔"] = {
218196,
},
["魔蛛"] = {
218202,
},
["冰霜弹幕"] = {
264969,
264987,
264989,
264991,
264992,
264999,
449873,
1280104,
1280115,
1280117,
1310307,
},
["召唤菲娜·伯恩多提尔"] = {
218210,
},
["菲娜·伯恩多提尔就在附近"] = {
218211,
},
["召唤守卫左"] = {
218212,
},
["召唤守卫右"] = {
218213,
},
["召唤拉格瓦尔德·龙脉"] = {
218214,
},
["拉格瓦尔德·龙脉就在附近"] = {
218216,
},
["释放能量"] = {
299986,
300848,
314357,
439491,
439492,
439493,
439494,
},
["光环：菲娜守卫动作"] = {
218221,
},
["光环：拉格瓦尔德守卫动作"] = {
218223,
},
["召唤风暴比克"] = {
218227,
223171,
},
["Grappling Hook Rope Effect"] = {
218242,
219382,
219388,
286604,
286620,
414440,
},
["尼斯卡拉的入侵：Step 07 - Scenario End Client-Side Scene"] = {
218243,
},
["尼斯卡拉的入侵：Step 05 - Everyone Step Back"] = {
218244,
},
["极地激流"] = {
218245,
},
["噗拉嘟噜嘟噜咕噜"] = {
218250,
218251,
},
["奥术师之怒面具"] = {
218257,
},
["流星轰击"] = {
218258,
},
["魔力先知德里安的透镜"] = {
218260,
},
["Conversation - Portal Destroyed"] = {
218265,
},
["尼斯卡拉的入侵：Felsoul Jailer Soul Prison - Missile"] = {
218266,
},
["Conversation - Last Portal Destroyed"] = {
218267,
},
["唤星者的圆盘"] = {
218269,
},
["Conversation - Skovald Defeated"] = {
218272,
},
["召唤枯法唤星者"] = {
218276,
},
["Boost 2.0 [Druid|Feral] - Advanced Combat A - Watcher"] = {
218282,
},
["Boost 2.0 [Druid|Feral] - Advanced Combat B - Watcher"] = {
218283,
},
["Conversation - Havi Transform"] = {
218288,
},
["保护惊恐的平民"] = {
218296,
},
["飞行路线"] = {
218299,
218950,
351457,
},
["组建部队 - 萨满 - 巨型元素"] = {
218301,
},
["组建部队 - 萨满A - 地卜师"] = {
218303,
},
["寄生镣铐"] = {
218357,
219259,
219278,
},
["小型元素"] = {
218306,
218307,
218308,
},
["炫目之刃"] = {
218309,
},
["巨型元素"] = {
218313,
218314,
218315,
},
["对话完成"] = {
218316,
218318,
},
["邪能符文引导"] = {
218319,
},
["Ping Celestos"] = {
218320,
},
["尼斯卡拉的入侵：Step 07 - Teleport to the Fel Hammer"] = {
218323,
},
["注意小劣魔"] = {
218328,
},
["唤地者"] = {
218331,
218332,
218334,
},
["晋升者"] = {
218339,
218340,
218341,
},
["寄生凝视"] = {
218342,
},
["费尔伯特发消息中"] = {
218347,
},
["暗夜帷幕"] = {
218351,
},
["Green Braid Channel 2"] = {
218355,
},
["军团重击"] = {
218359,
},
["阿古斯碎片"] = {
218361,
218509,
248653,
248655,
},
["扭曲之树的诅咒"] = {
218367,
},
["Rafting Visual, Fishing Barrel, Shadowy"] = {
218370,
},
["艾林努斯的捕鱼木筏"] = {
218371,
},
["尼斯卡拉的入侵：Step 07 - Illidari Teleport Out Visual"] = {
218372,
},
["Val'sharah - Fall of the Awakened Scene - Wrap Up Event"] = {
218378,
},
["露劳拉的禀赋"] = {
218379,
},
["萨满职业大厅到希利苏斯"] = {
218380,
},
["希利苏斯到萨满职业大厅"] = {
218381,
},
["Rauren Cosmetic Singing"] = {
218383,
},
["撕咬狂乱"] = {
218385,
218401,
},
["圣光召唤"] = {
218391,
218392,
},
["军营大门"] = {
218393,
},
["和米尔拉一起前往深岩之洲"] = {
218394,
},
["迫使玩家在介绍场景的深岩之洲中飞行"] = {
218395,
},
["传送门：紫罗兰监狱"] = {
218398,
},
["切裂射击"] = {
218399,
218417,
},
["迫使玩家取消遁入黑暗"] = {
218400,
},
["加成 2.0 【武僧|风】-高级战斗A-哨兵"] = {
218402,
},
["加成 2.0 【武僧|风】-高级战斗B-哨兵"] = {
218403,
},
["街头恐慌"] = {
218405,
},
["空容器"] = {
218411,
},
["引导精华"] = {
218414,
},
["棱光物品"] = {
218418,
},
["会谈：卡德加谈话"] = {
218421,
},
["Fel Marred Corpse"] = {
218423,
},
["约束混沌"] = {
218447,
1276816,
},
["Ysera Post-Corrupted"] = {
218440,
},
["防护漩涡"] = {
218441,
},
["Flight Intro Complete - Cue Thrall"] = {
218443,
},
["肩舆暂停"] = {
218445,
},
["从肩舆跳跃冲锋"] = {
218446,
},
["Contained"] = {
218452,
378278,
},
["获取箱子 04"] = {
218455,
},
["获取箱子 05"] = {
218458,
},
["获取箱子 06"] = {
218460,
},
["获取箱子 07"] = {
218462,
},
["获取箱子 08"] = {
218465,
},
["获取箱子 09"] = {
218468,
},
["获取箱子 10"] = {
218471,
},
["获取箱子 11"] = {
218473,
},
["获取箱子 12"] = {
218475,
},
["获取箱子 13"] = {
218478,
},
["获取箱子 14"] = {
218480,
},
["获取箱子 15"] = {
218482,
},
["获取箱子 16"] = {
218485,
},
["获取箱子 17"] = {
218487,
},
["获取箱子 18"] = {
218489,
},
["传送门：至高岭"] = {
218490,
},
["准备好交互"] = {
218491,
},
["取消兵营"] = {
218493,
},
["Jeremy's LFG Dungeon Teleport"] = {
218495,
},
["摧毁兵营"] = {
218496,
227775,
},
["被困的鹬鸟"] = {
218497,
},
["Jump-Capable:传送到位于邪魂堡垒的指挥中心"] = {
218499,
},
["回归打击"] = {
218502,
218503,
218508,
225736,
225739,
},
["重置游戏"] = {
218511,
},
["掠食扑跳"] = {
218514,
218515,
},
["军团吐息"] = {
218517,
},
["摧毁临时弩车"] = {
218518,
},
["铁砧打击"] = {
218524,
408533,
410264,
},
["地卜师"] = {
218525,
218526,
218527,
},
["脱离束缚触发器"] = {
218530,
},
["Dark Storm Cosmetic"] = {
218536,
221588,
221600,
},
["Out of Bounds Teleport Cosmetic"] = {
218544,
},
["耶戈什的伪装"] = {
218545,
},
["Death Knight - Mograine"] = {
218547,
218550,
},
["粉碎之水"] = {
218556,
268029,
287521,
287524,
440296,
},
["灵魂之肤"] = {
218565,
218567,
},
["魔能之肤"] = {
218566,
},
["末日，再临"] = {
218571,
218572,
},
["堪索尔的最后一战"] = {
218578,
},
["气泡昏迷"] = {
218579,
218582,
},
["Bat - General Trigger 5 to Passengers"] = {
218591,
},
["移除扭曲之树诅咒"] = {
218593,
},
["蝙蝠视线"] = {
218598,
},
["Bat - General Trigger 10 to Boss"] = {
218600,
},
["法力收集光束"] = {
218601,
},
["熊皮之怒"] = {
218602,
218803,
311736,
},
["阿尔恩迷雾裂隙"] = {
218606,
},
["猛虎之爪"] = {
218607,
},
["游泳者传送"] = {
218611,
225595,
290399,
290401,
},
["喂食恶魔"] = {
218612,
},
["摧毁塔楼 2"] = {
218619,
224903,
224904,
},
["邪能猛击"] = {
241189,
},
["召唤泰克泰克的风筝"] = {
218623,
},
["Stage 2 Scene"] = {
218626,
224947,
},
["[DND]"] = {
218628,
},
["拉基什对仆从发出命令"] = {
218634,
},
["Stage 2 Far Sight"] = {
218636,
224983,
},
["组建部队 - 猎人 神射手"] = {
218655,
},
["血肉灰烬"] = {
264002,
336639,
336640,
},
["Last, But Not Least: Quest Accept Private Conversation"] = {
218658,
},
["组建部队 - 猎人 游侠"] = {
218662,
},
["追踪者"] = {
218663,
218664,
218665,
425702,
},
["游侠"] = {
218666,
218667,
218668,
385695,
},
["焦化"] = {
413904,
467454,
},
["勇士：半兽人迦罗娜"] = {
218670,
},
["幽魂炸弹"] = {
1222459,
},
["勇士：食魂者阿莱利"] = {
218681,
},
["勇士：杰斯·织暗"] = {
218682,
},
["魔刺爆发"] = {
218683,
},
["水元素"] = {
218689,
218690,
218691,
1292093,
1292094,
1292095,
1292096,
},
["奥术傀儡"] = {
218692,
218693,
218694,
},
["组建部队 - 法师 奥术傀儡"] = {
218696,
},
["学徒"] = {
218699,
218700,
218701,
},
["咒术师"] = {
218702,
218703,
218704,
},
["组建部队 - 法师 咒术师"] = {
218706,
},
["召唤埃奥瑟拉坐骑"] = {
218707,
},
["餐桌"] = {
218708,
},
["组建部队 - 德鲁伊 树人"] = {
218710,
},
["取消埃奥瑟拉光环"] = {
218712,
},
["树人"] = {
218716,
218717,
218718,
},
["树妖"] = {
218719,
218720,
218721,
},
["丛林守护者"] = {
218722,
218723,
218724,
},
["制造物品 - 部队- 圣骑士 - 白银之手方阵兵"] = {
218725,
},
["组建部队 - 圣骑士 - 白银之手方阵兵"] = {
218726,
},
["制造物品 - 部队- 圣骑士 - 白银之手圣殿骑士"] = {
218727,
},
["组建部队 - 圣骑士 - 白银之手圣殿骑士"] = {
218728,
},
["白银之手侍从"] = {
218729,
218730,
218731,
},
["白银之手方阵兵"] = {
218732,
218733,
218734,
},
["白银之手勇士"] = {
218738,
218739,
218740,
},
["组建部队 - 战士 - 雷铸瓦拉加尔"] = {
218743,
},
["I Am the Slayer!: Kill Credit & Send Event to Salute"] = {
218745,
},
["组建部队 - 战士 - 瓦尔基拉女武神"] = {
218746,
},
["魔枢宝库出口"] = {
218764,
},
["邪能熔铸"] = {
218770,
218771,
218775,
218776,
218777,
221900,
221901,
221902,
},
["梅特里卷轴"] = {
218773,
},
["可以收集"] = {
218779,
},
["瓦拉加尔候选者"] = {
218781,
218782,
218783,
},
["瓦拉加尔雷铸者"] = {
218784,
218785,
218786,
},
["女武神"] = {
218787,
218788,
218789,
},
["瓦尔基拉女武神"] = {
218790,
218791,
218792,
},
["血汗"] = {
218799,
},
["Fiery Visual"] = {
218802,
223748,
},
["艾露恩的救赎"] = {
218805,
},
["黑夜的召唤"] = {
218820,
218821,
220249,
220250,
220251,
},
["_JKL - Pause Idle Animation"] = {
218808,
},
["召唤恐魔蝙蝠"] = {
218810,
218811,
},
["风暴之跃"] = {
218814,
},
["风暴之触雄鹿坐骑"] = {
218815,
},
["魔网节点"] = {
218817,
},
["收集魔网能量"] = {
218819,
218830,
},
["瓦格里的凝视"] = {
218822,
218834,
218835,
218836,
218850,
218877,
},
["战斗考验"] = {
218826,
},
["魔网能量已经收集"] = {
218827,
},
["激活所有魔网结点"] = {
218828,
},
["关闭所有魔网节点"] = {
218839,
},
["Boost 2.0 [DeathKnight|Unholy] - Advanced Combat A - Watcher"] = {
218840,
},
["Boost 2.0 [DeathKnight|Unholy] - Advanced Combat B - Watcher"] = {
218841,
},
["激活幻象"] = {
218843,
218848,
},
["能量已满"] = {
218847,
},
["粉墨登场"] = {
218852,
},
["Boost 2.0 - Player Death Fake"] = {
218854,
},
["风雷冲"] = {
218855,
218856,
218857,
},
["结束千里眼"] = {
218873,
},
["陈·风暴烈酒"] = {
218874,
218876,
},
["开门FX"] = {
218881,
},
["Trigger - Monkey King Summon"] = {
218882,
},
["Trigger - Summerpetal Summon"] = {
218883,
},
["战熊之韧"] = {
218890,
},
["风暴之触战熊坐骑"] = {
218891,
},
["阅读加密信息"] = {
218893,
},
["PvP冒险地面坐骑"] = {
218901,
},
["Focused War Effort"] = {
218904,
},
["组建部队 - 恶魔猎手 - 纳迦忠仆"] = {
218906,
},
["组建部队 - 恶魔猎手 - 伊利达雷之怒"] = {
218909,
},
["翻滚的酒桶"] = {
218911,
218920,
},
["灰舌战士"] = {
218914,
218915,
218916,
},
["纳迦忠仆"] = {
218917,
218918,
218919,
298291,
},
["伊利达雷精锐"] = {
218921,
218922,
218923,
},
["结束对话"] = {
218929,
},
["强化混乱新星"] = {
218930,
219824,
219846,
},
["冰霜之刃"] = {
218931,
},
["Leystation Final Beam"] = {
218935,
},
["幻影陷阱"] = {
218944,
218948,
223311,
},
["初始化提米苟斯"] = {
218945,
},
["清除提米苟斯"] = {
218946,
},
["深岩之洲场景引导"] = {
218949,
},
["A Time to Reflect Kill Credit"] = {
218952,
},
["Ley Station Beam High"] = {
218957,
},
["风暴之爪"] = {
218964,
},
["米露恩的旋律"] = {
218965,
219192,
},
["复活食尸鬼"] = {
218968,
},
["米露恩的旋律 - 动物召唤"] = {
218976,
},
["赤壳雕文"] = {
218979,
},
["脆弱的绘画"] = {
218986,
},
["橡木之心自动攻击音效"] = {
218987,
218993,
},
["冰壳雕文"] = {
218989,
},
["PvP冒险飞行坐骑"] = {
218994,
},
["Conversation - D-Block Intro"] = {
218995,
},
["消极战斗"] = {
219003,
},
["Raise Ghouls - Aura"] = {
219005,
},
["烈焰裂隙"] = {
219056,
238146,
242983,
243045,
423874,
423884,
1280875,
},
["羊棒变形"] = {
219021,
},
["坚毅护甲"] = {
219024,
},
["血液翻滚"] = {
219033,
219034,
219035,
},
["虚空吮吸传送门"] = {
219036,
},
["慈母之拥"] = {
227351,
},
["追踪蔑潮：放弃"] = {
219050,
228622,
},
["Wall Hook Visual"] = {
219063,
},
["骑乘炮兵载具"] = {
219066,
},
["召唤眼线追寻者"] = {
219067,
219074,
},
["旋转齐射"] = {
219081,
},
["米露恩的旋律 - AoE Critter Check"] = {
219082,
},
["传送到洞穴"] = {
219086,
},
["传送到陆地"] = {
219089,
},
["林荫小路雕文"] = {
219093,
},
["增加能量"] = {
219096,
},
["降低能量"] = {
219097,
314368,
314391,
},
["米露恩的旋律 - AoE Critter Despawn"] = {
219099,
},
["轻风"] = {
219113,
220515,
250683,
316460,
385446,
},
["剃刀之盾"] = {
219115,
219122,
},
["激怒之吼"] = {
219121,
},
["Cosmetic Portal Visual"] = {
219124,
},
["炮台目标"] = {
219127,
},
["重度横扫"] = {
219128,
222469,
},
["清除火炮目标"] = {
219130,
},
["恩赐之池"] = {
219136,
},
["吞噬鹤"] = {
219137,
},
["激活邪能水晶"] = {
219144,
},
["吸引马尔戴斯"] = {
219148,
},
["Kobold Scavenger Cosmetic"] = {
219149,
},
["格姆面具"] = {
219150,
221071,
},
["食尸鬼"] = {
219154,
219155,
219156,
},
["组建部队 - 死亡骑士 - 恶鬼"] = {
219169,
},
["制造物品 - 部队- 死亡骑士 - 黑锋掠夺者"] = {
219170,
},
["组建部队 - 死亡骑士 - 黑锋复仇者"] = {
219172,
},
["凶暴兽栏雕文"] = {
219183,
},
["黑锋骑士"] = {
219185,
219186,
219187,
},
["闪光冲击"] = {
219200,
219204,
219205,
219206,
219207,
277464,
},
["翡翠冲锋"] = {
219210,
219261,
},
["召唤守护者雷姆洛斯"] = {
219211,
},
["小动物妖术雕文"] = {
219213,
},
["疾风之行"] = {
219222,
219223,
},
["Velen Commands Light's Chosen"] = {
219224,
},
["金币"] = {
219232,
1214649,
1216292,
1216293,
},
["金币之弧"] = {
219236,
},
["血之弹射"] = {
219237,
219239,
219240,
219242,
},
["暗淡轻剑"] = {
219238,
},
["双重暗影"] = {
219251,
},
["地形主题"] = {
219246,
219250,
219262,
251308,
251313,
},
["谜团"] = {
219247,
219335,
1224854,
},
["头盔光环"] = {
219273,
},
["进攻锁定"] = {
219274,
},
["左肩"] = {
219276,
},
["右肩"] = {
219277,
},
["叠加护甲！"] = {
219279,
},
["在劫难逃"] = {
260197,
315179,
},
["目标达成"] = {
219295,
225461,
230336,
251307,
},
["叠加护甲把手"] = {
219298,
},
["小偷"] = {
219300,
219301,
219302,
},
["迪菲亚强盗"] = {
219303,
219304,
219305,
},
["铁心冲锋"] = {
219307,
},
["Velen Objective Update"] = {
219309,
},
["近期召唤了祝踏岚"] = {
219311,
},
["头盔光环飞弹"] = {
219312,
},
["Create Shipment - Troop - Rogue - Defias Thieves"] = {
219313,
},
["组建部队 - 潜行者 - 迪菲亚强盗"] = {
219314,
},
["左肩光环飞弹"] = {
219317,
},
["右肩光环飞弹"] = {
219318,
},
["格斗家"] = {
219319,
219320,
219321,
},
["海盗"] = {
219322,
219324,
219326,
},
["组建部队 - 潜行者 - 格斗家"] = {
219332,
},
["幕后交易"] = {
219337,
},
["传送：巴拉丁监狱"] = {
219338,
},
["子弹地狱领地"] = {
219342,
},
["7.0 - 职业大厅 - 所有 - 武器"] = {
219343,
},
["骸骨噬咬"] = {
219346,
219347,
},
["母性本能"] = {
219370,
},
["达拉然之眼外观"] = {
219391,
},
["雄鹰天降"] = {
219397,
390253,
390278,
},
["指挥官的勇气"] = {
219410,
219565,
219567,
219568,
219634,
219650,
},
["次元撕裂者"] = {
219415,
457025,
},
["惩罚者的印记"] = {
219427,
219428,
219429,
219433,
},
["爆裂宝珠"] = {
219462,
249439,
},
["碎石侍女引导"] = {
219465,
},
["Eternal Unrest:Ghost Spawn Visual"] = {
219473,
},
["普通触发器99"] = {
219474,
234662,
},
["清道夫"] = {
219475,
219477,
219482,
219483,
219496,
},
["即抛型冬幕节服装"] = {
219485,
222368,
},
["Illusions Explode Area Trigger"] = {
219489,
},
["Illusion Blow Self Up"] = {
219491,
},
["冰雪崩裂"] = {
219493,
219497,
219520,
},
["盲目之眼"] = {
219494,
225342,
353606,
},
["Cosmetic Exit"] = {
219499,
},
["Cosmetic Arrival No Portal"] = {
219500,
},
["Deepholm Fly-In - Cancel Scene"] = {
219501,
},
["集合织梦者:放弃"] = {
219508,
},
["蛮牛吼雷雕文"] = {
219510,
},
["Artifact Upgrade Transition Test - 4 - Arms Warrior"] = {
219516,
},
["Rakeesh Reacts to Portals"] = {
219517,
219667,
},
["小鬼可不容易对付 "] = {
219519,
},
["召唤邪缚愤怒领主"] = {
219541,
219576,
},
["Phased Arluin Greeting"] = {
219526,
},
["光柱"] = {
219538,
1224345,
1233876,
},
["扔出团状梦魇"] = {
219539,
219545,
219566,
},
["Arluin Completion Dialog"] = {
219543,
},
["Arluin Start Dialog"] = {
219547,
},
["Niskara - Odyn - Talking Head 01"] = {
219550,
},
["Conversation - Aegis Turn-In"] = {
219552,
},
["折磨之枝"] = {
219554,
219579,
},
["玉珑的优雅雕文"] = {
219557,
},
["玉珑的优雅"] = {
414131,
},
["搜寻提米苟斯"] = {
219564,
},
["投掷垃圾"] = {
219569,
223179,
241914,
265390,
294035,
294298,
295359,
298485,
298491,
300525,
324115,
324127,
324129,
324147,
337354,
440551,
472555,
472576,
472578,
474438,
1291933,
1291934,
1291935,
1306014,
1306127,
1306137,
1306145,
},
["Image of Mimiron Dummy Aura"] = {
219570,
},
["暗影痴迷"] = {
219577,
},
["那是我的！"] = {
219578,
219590,
219637,
219640,
219652,
},
["Eternal Unrest:灵魂飞弹 02"] = {
219581,
},
["Eternal Unrest:灵魂飞弹 01"] = {
219582,
},
["Legion Invader Spawn Visual (Crash to Ground)"] = {
219584,
},
["爆裂穴居人效果"] = {
219587,
},
["基底坍缩"] = {
219591,
219600,
},
["解锁米米尔隆的任务"] = {
219599,
},
["穿冰破雪"] = {
219601,
219602,
219610,
219612,
219625,
},
["Valarjar Dungeon Boss Reputation"] = {
219605,
},
["冲击穴居人"] = {
219606,
},
["Highmountain Tribe Dungeon Boss Reputation"] = {
219607,
},
["Wardens Dungeon Boss Reputation"] = {
219609,
},
["Near Rax Aura"] = {
219613,
},
["失控！"] = {
219614,
219623,
219628,
219629,
243926,
},
["Boost 2.0 [All] - On Talk to Paragon"] = {
219615,
},
["试验药水"] = {
219622,
219723,
219725,
219726,
219730,
219731,
219841,
219842,
219845,
219862,
219863,
219864,
219988,
},
["H-AV-0C火箭"] = {
219838,
},
["末日！"] = {
219642,
},
["末日来啦！！！"] = {
219649,
},
["给予零件"] = {
219662,
},
["英雄的武器"] = {
219663,
222351,
},
["给予精华交换器"] = {
219664,
},
["受控腐蚀"] = {
219665,
},
["埋下炸药"] = {
219666,
},
["艾迪·泡沼"] = {
219671,
},
["水晶状态"] = {
219672,
},
["闪光弹雕文"] = {
219678,
},
["取消眼之光环"] = {
219684,
},
["Cosmetic Nightborne Small Arcane Bomb"] = {
219685,
},
["召唤梦魇水晶"] = {
219695,
},
["Eredar Sorcerer Vehicle Visual"] = {
219696,
},
["伊墨瑞尔的突袭"] = {
219699,
},
["召唤伊墨瑞尔·影卫"] = {
219700,
},
["译解信件：Client-Side Scene"] = {
219701,
},
["召唤姐妹"] = {
219703,
219704,
},
["到达拉然的恶魔传送门"] = {
219705,
},
["Conversation - End Scenario"] = {
219706,
219927,
},
["恶魔之颅"] = {
358909,
},
["Legion Invader Spawn Visual (Sisters)"] = {
219709,
},
["Timeworn Artifact Turn-in"] = {
219710,
},
["黑暗大地"] = {
219717,
},
["隔墙有耳"] = {
219722,
},
["Campaign: Tutorial - Troops Built"] = {
219728,
},
["组建部队 - 小鬼 - 教程"] = {
219732,
},
["自然冲锋"] = {
219733,
219734,
},
["魔触之魂雕文"] = {
219744,
},
["组建部队 - 萨满 - 小型元素教程"] = {
219745,
},
["对话：赫尔库拉"] = {
219747,
219749,
219750,
219751,
219752,
219753,
219754,
219755,
220299,
220300,
220301,
220302,
220303,
220305,
220307,
220309,
220310,
220311,
220312,
220313,
220314,
220315,
220316,
220317,
},
["追随者：佳莉娅·米奈希尔"] = {
219756,
},
["追随者：高阶女祭司伊莎娜"] = {
219757,
},
["追随者：扎布拉·海克斯"] = {
219758,
},
["追随者：雅丽亚·圣言者"] = {
219759,
},
["追随者：光耀之子"] = {
219761,
},
["追随者：马丽拉·瓦尔德"] = {
219762,
},
["追随者：娜塔莉·塞林"] = {
219763,
},
["追随者：阿隆索斯·法奥"] = {
219764,
},
["组建部队 - 砮皂的弟子 - 玄牛弟子教程"] = {
219766,
},
["山谷行者对话 2"] = {
219768,
},
["山谷行者对话 3"] = {
219769,
},
["山谷行者对话 4"] = {
219770,
},
["山谷行者对话 1"] = {
219771,
},
["组建部队 - 战士 - 瓦拉加尔候选者教程"] = {
219777,
},
["召唤山谷行者"] = {
219778,
},
["诅咒进军"] = {
280011,
280143,
280149,
363116,
363133,
1316728,
1316797,
},
["诅咒进军免疫"] = {
219780,
},
["Create Shipment - Troop - Rogue - Bandits  Tutorial"] = {
219781,
},
["组建部队 - 潜行者 - 盗匪教程"] = {
219782,
},
["制造物品 - 部队- 圣骑士 - 白银之手学徒教练"] = {
219783,
},
["组建部队 - 圣骑士白银之手侍从教程"] = {
219784,
},
["组建部队 - 法师水元素教程"] = {
219789,
},
["组建部队 - 猎人 弓箭手教程"] = {
219791,
},
["组建部队 - 德鲁伊 树人教程"] = {
219793,
},
["Underflight"] = {
219794,
219795,
},
["组建部队 - 恶魔猎手 - 灰舌战士教程"] = {
219797,
},
["玷污爆发"] = {
219800,
219804,
},
["组建部队 - 死亡骑士 - 食尸鬼教程"] = {
219802,
},
["时光打击"] = {
412135,
412136,
412137,
412138,
},
["吸收魔石"] = {
219813,
},
["短路的炸弹"] = {
219817,
},
["划船区域触发器"] = {
219822,
},
["Cosmetic Nightborne Large Arcane Bomb"] = {
219825,
},
["我在船上！"] = {
219828,
},
["Warlock Scepter Scene"] = {
219829,
},
["Purified Ghost Ascend"] = {
219857,
},
["寻找受害者"] = {
219867,
},
["找到受害者"] = {
219868,
},
["跳向受害者"] = {
219872,
},
["敬畏光环"] = {
219873,
},
["飞向终点"] = {
219877,
219917,
},
["侍僧"] = {
219878,
219879,
219880,
},
["种植梦境种子"] = {
219881,
},
["圣贤"] = {
219882,
219883,
219884,
},
["组建部队 - 牧师 - 英杰"] = {
219887,
},
["组建部队 - 牧师 - 助祭教程"] = {
219889,
},
["黑暗狂热者"] = {
219899,
219900,
219901,
},
["组建部队 - 牧师 - 黑暗狂热者"] = {
219905,
},
["亵渎光环"] = {
219909,
248187,
1265327,
},
["[DND]离开"] = {
219912,
},
["Abandon Quest - Dest Warlock - Ritual Ruination"] = {
219918,
219919,
},
["传送门过载"] = {
219920,
219923,
},
["扔出蔬菜"] = {
219921,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
