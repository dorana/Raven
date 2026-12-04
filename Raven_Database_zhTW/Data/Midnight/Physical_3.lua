local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["呼叫轟炸"] = {
147120,
},
["偵測瓶子"] = {
147121,
},
["召喚席瑞妮"] = {
147128,
},
["Dread Ship Cosmetic"] = {
147137,
},
["Launch Quest Free the Frostwolves (JP3)"] = {
147142,
},
["不穩定的鋼鐵之星"] = {
147148,
},
["怒西昂尖嘯"] = {
147149,
},
["Shadowmoon Glider Blaster Test"] = {
147150,
147151,
},
["飢如餓狼"] = {
147159,
},
["生命力觀察者"] = {
147163,
},
["我族因何而戰?"] = {
147165,
},
["See Wrathion Tantrum"] = {
147168,
},
["浪潮"] = {
147169,
},
["好動的水靈投擲"] = {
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
["北渦流區"] = {
147178,
},
["5.4 Cooking - Noodle Cart - Noodle Time - Stand Spawn"] = {
147180,
},
["東北渦流區"] = {
147181,
},
["西北渦流區"] = {
147182,
},
["渦流區"] = {
147184,
},
["腐化之隙"] = {
147186,
147199,
147205,
147210,
147211,
},
["召喚砲艇"] = {
147187,
},
["東南渦流區"] = {
147189,
},
["西南渦流區"] = {
147191,
},
["Noodle Time Intro"] = {
147197,
},
["削弱意志"] = {
147207,
331440,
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
["世代的智慧"] = {
147228,
},
["啟動單位框架"] = {
147233,
177629,
177630,
177631,
178310,
178311,
220669,
},
["雲擊家傳頭盔"] = {
147278,
},
["時佚智慧"] = {
147280,
},
["怒兆之韌"] = {
147281,
264022,
264023,
440832,
},
["玉龍的智慧"] = {
147282,
},
["赤吉的希望"] = {
147283,
},
["雪怒的力量"] = {
147284,
},
["爆燃琥珀血珠"] = {
147287,
147292,
},
["巨牙"] = {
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
["風羽"] = {
147306,
},
["偵測自我"] = {
147307,
210243,
},
["熔岩射擊"] = {
147311,
},
["Strip See Invis - TONG"] = {
147315,
},
["榮耀之火爆炸"] = {
147316,
149332,
},
["在塔中"] = {
147317,
},
["偵測老童"] = {
147318,
},
["恐懼壓境"] = {
147319,
147325,
147327,
},
["召喚老童"] = {
147322,
},
["選擇盒子"] = {
147330,
},
["泡泡護盾"] = {
147333,
147450,
},
["Cosmetic - Green Cat Mark State"] = {
147334,
},
["惡臭酒雨"] = {
147346,
},
["永恆敏捷"] = {
147355,
},
["偵測老童02"] = {
147356,
},
["永恆智力"] = {
147357,
},
["水元素雕紋變形"] = {
147358,
},
["永恆力量"] = {
147359,
},
["翻轉托盤"] = {
147360,
},
["永恆耐力"] = {
147361,
},
["Cosmetic Chains"] = {
147363,
214055,
214056,
303684,
372544,
372546,
},
["反轉鏡像光環"] = {
147366,
},
["武器大師"] = {
147367,
193537,
},
["鐵毛"] = {
147368,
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
["鐵牛衝"] = {
147385,
147386,
},
["The Sleeper Has Awakened: Ground Rumble Controller"] = {
147397,
},
["The Sleeper Has Awakened: Ground Rumble Effect"] = {
147399,
},
["大口咬定"] = {
147400,
},
["遊蕩幽靈藥劑"] = {
147402,
147403,
147405,
147406,
147407,
147409,
147410,
147411,
},
["那魯的榮耀"] = {
147491,
149805,
},
["天人合一"] = {
1238648,
},
["Eye Need That: Ogzor's Soul Ribbons"] = {
147436,
},
["亞煞拉懼之血"] = {
147437,
},
["曲電打擊"] = {
261823,
},
["魂焰打擊"] = {
147448,
},
["The Crumble Bundle"] = {
147453,
},
["The Crumble Bundle - Clean-Up"] = {
147455,
},
["碧火之擊"] = {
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
["觸怒半徑標記"] = {
147466,
},
["Shrouding Stones: Shrouding Stone Destroyed - Southern"] = {
147474,
},
["順劈巨人斬"] = {
147477,
},
["摧毀中"] = {
147478,
167955,
167956,
176407,
180381,
180382,
181151,
209778,
209779,
217794,
217795,
219041,
219058,
219970,
220087,
221586,
228208,
229864,
229880,
230493,
231204,
231458,
232668,
232677,
232678,
232680,
232682,
232683,
233643,
233644,
233965,
234038,
234076,
234077,
234078,
234528,
235714,
235817,
236562,
236719,
237142,
237548,
239431,
240091,
240774,
246188,
246276,
247868,
247869,
247873,
248308,
248311,
248314,
248478,
248483,
250484,
250491,
251290,
251805,
252470,
252662,
253071,
253090,
258780,
259064,
259486,
260602,
263347,
264369,
266506,
268505,
272460,
272632,
272633,
274044,
274326,
274349,
275044,
277912,
278167,
278226,
282184,
282365,
282565,
282719,
284905,
287689,
294724,
295296,
297265,
298865,
298867,
300057,
306394,
307631,
308099,
308651,
309013,
311262,
312039,
312040,
312044,
313200,
313201,
313203,
315618,
316625,
322750,
341697,
417539,
417611,
418298,
419544,
},
["Gul'var Chain Victim: Fel Chain to Left Hand"] = {
147480,
},
["鬼魅虛無"] = {
147495,
},
["試煉成功"] = {
147499,
207918,
},
["Cosmetic - Burrow Earth Brown Missile V2 State"] = {
147505,
},
["霜狼戰旗"] = {
147507,
148884,
},
["The Sleeper Has Awakened: Cho'gall Area Trigger 2 Dummy to Cho'gall"] = {
147508,
},
["連環滾翻"] = {
147518,
},
["熔岩洪流"] = {
147524,
147774,
},
["深水炸彈"] = {
147529,
147594,
182707,
182708,
207002,
207003,
207040,
309021,
},
["設定隨機生命力"] = {
147532,
},
["尖牙打擊"] = {
147533,
1301405,
},
["傳送屍體"] = {
147534,
147536,
340847,
345378,
396893,
},
["召喚復仇者厄爾"] = {
147548,
},
["大地束縛"] = {
147549,
},
["鉗擊亂舞"] = {
147557,
147558,
147559,
147560,
},
["盛怒"] = {
1298948,
},
["召喚亞煞拉懼之血"] = {
147566,
},
["偵測自我02"] = {
147593,
},
["風暴烏鴉"] = {
223184,
223185,
},
["Shadowmoon Intro: Rope Visual"] = {
147596,
},
["保鏢"] = {
147602,
152212,
152213,
188738,
211945,
212145,
213871,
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
222365,
222820,
222827,
222842,
222964,
229258,
231701,
},
["破壞鐵球"] = {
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
432457,
1213845,
1213848,
},
["狂暴燃炎爆炸"] = {
147611,
},
["土製魚叉獵槍"] = {
147612,
},
["我恨跑步"] = {
147614,
},
["Runnin' Sucks"] = {
147615,
},
["Mod Speed -80%"] = {
147616,
},
["Mod Damage Done 100%"] = {
147617,
},
["冰凍之力"] = {
192055,
287459,
321992,
},
["計時器視覺效果 - 30"] = {
147621,
},
["計時器視覺效果 - 25"] = {
147622,
},
["計時器視覺效果 - 20"] = {
147623,
},
["計時器視覺效果 - 16"] = {
147624,
},
["壓盤"] = {
147626,
147639,
193274,
197157,
},
["嗄哇!"] = {
147628,
},
["魔化詛咒"] = {
147629,
},
["巨人殺手的戰利品"] = {
147630,
147750,
147751,
},
["被詛咒的潛水頭盔"] = {
147636,
},
["巨魔怒酒"] = {
147637,
147663,
},
["割取"] = {
391260,
436749,
436759,
1245040,
1245042,
1250845,
1250847,
1295754,
},
["撕裂揮擊"] = {
147646,
158453,
244835,
251794,
340619,
373947,
},
["亞煞拉懼之握"] = {
147648,
},
["防禦性跳躍"] = {
147650,
218953,
},
["大力揮擊"] = {
147652,
147653,
174776,
389567,
},
["毒膚"] = {
147654,
},
["咕嚕蛙毒"] = {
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
["永恆之擁"] = {
147676,
147677,
147678,
147686,
147687,
},
["All is Revealed: Play Scene"] = {
147679,
},
["鎖住的控制桿"] = {
147680,
},
["守護之誓"] = {
147682,
},
["盾牌防禦"] = {
147689,
201319,
},
["解鎖的控制桿"] = {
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
["熾炎衝鋒"] = {
157347,
157402,
},
["傾盆蛙雨"] = {
147745,
},
["Cloak Reveal - Xuen"] = {
147710,
},
["劇毒詛咒"] = {
147711,
},
["黑火烈怒"] = {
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
["嗄吱嗄吱"] = {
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
["回憶石"] = {
147737,
147738,
147742,
147743,
166944,
166950,
166958,
166960,
},
["與亞煞拉懼能量結合"] = {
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
["煞之雕紋"] = {
147776,
},
["永恆急流"] = {
147782,
147809,
147920,
},
["幽靈迅猛龍雕紋"] = {
147783,
},
["祖靈盤桓雕紋"] = {
147784,
},
["See Wrathion's Flunkies in Tavern"] = {
147793,
},
["See Wrathion's Looted Hoard in Tavern"] = {
147795,
},
["假人陷阱法術"] = {
147796,
},
["寒霜狀態"] = {
147801,
},
["時間裂隙"] = {
147812,
147840,
408633,
409045,
},
["時間之鎖"] = {
147841,
232636,
375500,
375604,
375616,
419163,
424609,
},
["啟動中"] = {
147814,
158367,
179491,
179537,
192644,
203356,
207281,
207791,
207792,
229027,
229032,
229813,
234165,
234869,
235221,
236325,
240423,
243531,
243533,
243534,
245358,
245757,
246792,
246843,
250718,
251359,
253052,
256667,
260036,
263971,
271301,
276857,
277995,
291368,
292385,
292633,
292636,
296627,
296687,
301073,
306020,
308315,
308707,
308964,
315131,
334267,
337259,
337529,
339419,
341330,
344627,
344632,
},
["呼喚元素"] = {
168070,
},
["槍口噴射"] = {
147823,
147824,
147825,
147830,
},
["風暴之花"] = {
147827,
147828,
},
["攻擊奴兵"] = {
147831,
},
["Burn Frostwolf Bodies (Self)"] = {
147835,
},
["勁湧之喉"] = {
147843,
},
["The Master of Disguise: Hat 1"] = {
147860,
},
["Karabor Scene - Draenei Attack Tank 01"] = {
147862,
},
["腎上腺素暴衝"] = {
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
["白熱化"] = {
147885,
},
["End Area Aura"] = {
147890,
},
["攻擊卡爾洛斯"] = {
147892,
},
["世上最複雜的炸彈"] = {
147897,
147916,
},
["外表轉移雕紋"] = {
147898,
},
["阻擋奴兵"] = {
147899,
},
["迅猛龍變形"] = {
147908,
224845,
},
["祖靈視覺效果"] = {
147943,
},
["破壞鐵球視覺效果"] = {
147946,
},
["攜帶炸彈"] = {
147966,
179724,
179727,
464637,
},
["光柱"] = {
193476,
219538,
1232616,
},
["吸血狂亂"] = {
147977,
147978,
147980,
147981,
},
["回收幽靈貓"] = {
147982,
},
["權勢符文"] = {
147983,
},
["測試載具"] = {
147984,
},
["拉控制桿"] = {
147986,
195273,
},
["閃電連鎖"] = {
147987,
},
["暴動"] = {
147989,
},
["步槍射擊"] = {
147990,
148309,
153974,
159085,
170121,
174412,
},
["轟隆射擊"] = {
147991,
},
["房間很亂"] = {
147992,
},
["房間沒那麼亂"] = {
147993,
},
["擊殺獄卒"] = {
147994,
},
["中斷引導"] = {
147995,
},
["召喚光核魔像"] = {
148001,
},
["熾炎猛擊"] = {
227097,
},
["召喚永恆窯爐"] = {
148004,
},
["窯火"] = {
148005,
152178,
},
["龍之順劈斬"] = {
148025,
},
["信天翁衝鋒"] = {
148027,
},
["信天翁騎乘觸發器"] = {
148028,
},
["尖嘯嚎叫"] = {
148029,
236594,
260409,
265534,
},
["抓住"] = {
148031,
148033,
148038,
148090,
149262,
251627,
278401,
316448,
321037,
430209,
437581,
437653,
},
["卸除崇聖護盾（神聖）"] = {
148040,
},
["談笑"] = {
148041,
148042,
188368,
},
["Holding a Rat"] = {
148057,
},
["不祥之焰"] = {
148551,
},
["天翼之蛾"] = {
148065,
},
["塵翼之蛾"] = {
148068,
},
["焰翼之蛾"] = {
148069,
},
["營養不良"] = {
148072,
},
["被詛咒的墓穴"] = {
148078,
},
["治療噴霧"] = {
148085,
},
["鬼靈骷髏海盜"] = {
148086,
},
["放出小狼"] = {
148089,
},
["召喚傑內斯特視覺效果"] = {
148093,
},
["Cosmetic - Flies (Base, Forward/Up 0.5 yds)"] = {
148094,
},
["元素之靈"] = {
148098,
148101,
262624,
262629,
262717,
},
["巨魔攜帶原木"] = {
148102,
},
["塔的兵力"] = {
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
["被砍了"] = {
148127,
148436,
149676,
149677,
},
["A Timeless Question Kill Credit"] = {
148129,
},
["破碎掃擊"] = {
148133,
158141,
158146,
175438,
357920,
},
["天體盒"] = {
148137,
199644,
239453,
239944,
243347,
244538,
337389,
},
["Ashwing Moth Visual（DNT）"] = {
148142,
},
["Player Farm - Reverse Cast Summon Squatting Virmen"] = {
148151,
},
["岩漿噴發"] = {
148160,
207298,
446051,
447257,
},
["殘留的紅鶴精華"] = {
148162,
},
["Marcio's Test Live Update [DNL]"] = {
148163,
},
["骷髏的眼睛"] = {
148167,
},
["鬼靈海盜"] = {
148170,
},
["Cosmetic - HoldRifle and Shoot"] = {
148179,
},
["Trial End Kill Credit"] = {
148180,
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
["岩漿爆炸"] = {
148205,
407636,
408855,
},
["歐朵視覺效果光環"] = {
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
["投擲木箱"] = {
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
211959,
221293,
240088,
256911,
256967,
286786,
1259129,
},
["團結一心"] = {
148248,
148249,
280856,
280858,
431881,
},
["已充能"] = {
149328,
172178,
174407,
},
["Frostfire Ridge - Grimfrost Hill - Ogre Wolf Spawn (JP3)"] = {
148297,
},
["砲擊"] = {
148302,
148311,
286876,
286885,
286892,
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
["超級蝸牛大戰巨型恐龍"] = {
148348,
148353,
148355,
},
["懲罰奴隸"] = {
148349,
},
["龍火"] = {
148351,
148352,
},
["染血"] = {
148354,
167741,
167746,
179778,
179779,
179780,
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
["天尊防禦者"] = {
148369,
149229,
},
["奪風者技藝"] = {
148370,
148371,
},
["Battle Pet - Bonkers"] = {
148374,
},
["殘暴出血"] = {
148375,
},
["無盡苦難香爐"] = {
148398,
},
["Throw Wolf Dummy Spell (Jp3)"] = {
148389,
},
["預謀屠殺"] = {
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
["帳篷包"] = {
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
["救助"] = {
148414,
309731,
315075,
329353,
},
["離開隊伍"] = {
148416,
},
["下一頂帽子"] = {
148419,
},
["Cosmetic - Chain Breaking"] = {
148420,
152335,
},
["下一件護軀"] = {
148421,
},
["下一件束褲"] = {
148422,
},
["進行卡拉伯爾防衛戰"] = {
148425,
160532,
},
["傳送門效果：卡爾洛斯團隊副本出口"] = {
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
["比賽結束"] = {
148441,
369996,
370253,
370254,
370255,
370713,
371205,
371590,
373922,
373951,
},
["召喚虛無咆哮者"] = {
148442,
154001,
},
["活陶武器"] = {
148443,
148444,
},
["拾起石塊"] = {
148445,
149867,
344657,
},
["時間之風"] = {
148447,
},
["鍊金術專精"] = {
148448,
},
["The Master of Disguise: Credit"] = {
148454,
},
["鋼鐵破滅邪神死亡"] = {
148459,
},
["戒律"] = {
148462,
199704,
419835,
419839,
419852,
420561,
},
["召喚熔渣元素"] = {
148464,
},
["Slag Elemental Spawn"] = {
148465,
},
["Generic - Scale NPC by 133%"] = {
148486,
},
["薩魯法爾角色扮演事件"] = {
148492,
},
["薩魯法爾角色扮演斧頭"] = {
148498,
},
["碎裂護甲"] = {
148510,
262600,
},
["獲勝"] = {
148512,
246910,
247202,
298477,
298566,
298596,
298597,
298656,
298658,
298660,
298662,
298664,
298666,
300497,
300861,
300928,
302285,
304097,
404560,
423796,
1221275,
1227452,
},
["粘絲"] = {
1227036,
1231692,
},
["著陸觸發器"] = {
148531,
148532,
},
["歐朵獻祭風鈴"] = {
148536,
},
["日落"] = {
148541,
148546,
},
["沙塵暴"] = {
148542,
148545,
422142,
},
["黃金苔效果3"] = {
148555,
},
["黃金苔效果2"] = {
148556,
},
["黃金苔效果"] = {
148557,
},
["黃金苔效果4"] = {
148559,
},
["鬼靈烈酒"] = {
148563,
148564,
},
["移除薩魯法爾角色扮演斧頭"] = {
148566,
},
["爆裂衝擊"] = {
148575,
},
["心跳聲"] = {
148574,
148591,
},
["後燃器"] = {
148579,
285569,
},
["_JKL Blink Trail Missile Test"] = {
148580,
},
["惡臭泡沫"] = {
148584,
148585,
},
["異常突變"] = {
148587,
},
["解除召喚腐爛的小助手"] = {
148588,
},
["Kovok Swarm [REPLACE]"] = {
148592,
},
["Going Undercover: Force Reaction"] = {
150454,
},
["開啟伐木機箱子"] = {
148595,
},
["科沃克蟲群"] = {
148598,
},
["藤壺號船員回收"] = {
148599,
},
["影月獸人偽裝"] = {
148600,
148601,
150455,
150456,
},
["召喚虛無之狼"] = {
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
["這把錘"] = {
148606,
148802,
},
["那把錘"] = {
148609,
148800,
},
["第五把錘子"] = {
148613,
148759,
290485,
290486,
290488,
290489,
},
["遞送瑟格的報告"] = {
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
["警告標誌"] = {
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
},
["Karabor Scene - Karabor Prep"] = {
148657,
},
["\"Let the Hunt Begin\" - Pre-quest Flavor Spawns"] = {
148658,
},
["影月信差"] = {
148659,
},
["拿起錘子"] = {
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
["丟出錘子"] = {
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
["召喚庫魯娜"] = {
148692,
148716,
},
["Flamering Moth Visual（DNT）"] = {
148693,
},
["Skywisp Moth Visual（DNT）"] = {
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
["Catching His Eye：Cordana Felsong's Warden Chain"] = {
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
["聚鐵成鋼"] = {
148741,
148750,
148795,
271547,
271548,
271550,
324872,
},
["Ominous Portents: Play Scene"] = {
148754,
},
["費洛蒙之雲"] = {
148762,
455385,
},
["Complete \"Taking Back What's Ours\" Clean Up"] = {
148766,
},
["Abandon  \"Taking Back What's Ours\" Clean Up"] = {
148769,
},
["幫助庫魯娜"] = {
148771,
},
["傳輸器管道關閉操作裝置"] = {
148779,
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
["長尾鯊砲塔基座"] = {
148788,
},
["Area RAF"] = {
148790,
},
["連續烹飪"] = {
148791,
},
["Kill Credit: Enter Foreling Forest Kill Credit"] = {
148792,
},
["連續就座"] = {
148793,
},
["連續上餐"] = {
148794,
},
["Dummy to Foreman/Kill Credit for \"A Light In the Dark\""] = {
148796,
},
["戰爭號角"] = {
148797,
157965,
170909,
178385,
329102,
},
["神聖束縛"] = {
148799,
158838,
422244,
},
["Orc Aggro Trigger"] = {
148801,
},
["狂暴打擊"] = {
148805,
247218,
261163,
1251714,
1251830,
1251893,
1251950,
},
["33%生命力"] = {
148808,
},
["計分（連鎖獎勵）"] = {
148809,
},
["計時器視覺效果 - 40"] = {
148811,
},
["計時器視覺效果 - 12"] = {
148812,
},
["計時器視覺效果 - 37.5"] = {
148813,
},
["計時器視覺效果 - 50"] = {
148814,
},
["Shadow Binding"] = {
148816,
172181,
},
["暗影鎖鍊"] = {
148820,
148821,
158714,
175292,
},
["Item Dispaly Bug"] = {
148822,
},
["懲罰（食物腐壞）"] = {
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
["New Spears"] = {
148836,
},
["月亮石"] = {
148843,
},
["跳"] = {
148845,
148878,
148879,
148880,
148882,
148887,
370165,
370333,
372020,
386569,
392299,
392300,
397493,
397500,
405378,
405474,
425692,
427316,
427933,
427934,
427945,
427963,
427975,
427976,
429198,
429281,
429282,
430573,
431613,
431862,
433234,
441302,
443079,
449881,
457187,
1241151,
1243092,
1282099,
},
["老陳的節慶烈酒"] = {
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
["暗影幻靈"] = {
341491,
},
["Cosmetic - Chains (Base to Spell Right Hand)"] = {
148865,
},
["Cosmetic - Chains (Base to Spell Left Hand)"] = {
148867,
},
["已摧毀長尾鯊砲塔"] = {
148881,
},
["蘋果桶"] = {
148885,
148886,
302192,
},
["強酸風暴"] = {
148888,
148889,
148890,
},
["使用中"] = {
148892,
407754,
457472,
},
["Telescope Scene"] = {
148894,
},
["緊握之力"] = {
148899,
},
["巨石拋射"] = {
148900,
148902,
148929,
149061,
},
["Boulderbolt Ride"] = {
148905,
},
["劇毒能量"] = {
1292200,
1298955,
},
["舒心之力"] = {
148911,
},
["The Fel Crystals: Southern Fel Crystal"] = {
148913,
},
["延遲管道彈出跳躍"] = {
148920,
},
["長尾鯊砲塔控制器"] = {
148921,
},
["Launch Task: Free Karabor Citizens"] = {
148924,
},
["The Fel Crystals: Central Fel Crystal"] = {
148925,
},
["可使用3次"] = {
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
["強能之血"] = {
148938,
},
["長尾鯊砲塔破片"] = {
148941,
},
["冰凍光線"] = {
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
["魔化防護"] = {
148951,
208775,
210762,
229336,
},
["Remove Leifling Guardian (Jp3)"] = {
148953,
},
["喝熊貓人啤酒"] = {
148961,
305428,
},
["Tractor to Dest"] = {
148973,
},
["邪惡連結"] = {
148974,
149189,
},
["障礙免疫"] = {
148975,
},
["怒吼"] = {
148978,
262668,
264034,
264035,
388633,
388997,
454697,
454698,
454701,
466500,
1214669,
1231044,
1231940,
1231941,
1231942,
1240905,
1242637,
1266759,
1267112,
1311659,
},
["勇氣"] = {
148980,
148982,
434037,
},
["充能的防禦矩陣"] = {
148990,
},
["信念"] = {
148991,
148992,
},
["Summon Distraction Dummy NE"] = {
148993,
},
["喝苦味啤酒"] = {
148995,
},
["喝風暴烈酒佳釀"] = {
148996,
},
["喝仰加酒"] = {
148997,
},
["喝搖擺猴子啤酒"] = {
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
["喝轟隆酒"] = {
149006,
},
["釋放小動物"] = {
149007,
},
["喝綠石酒"] = {
149009,
},
["Launch Quest Captured Critters (JP3)"] = {
149010,
},
["被吞噬的勇氣"] = {
149011,
},
["喝琥珀酒"] = {
149012,
},
["Medium Leap (Front)"] = {
149015,
},
["危險突進"] = {
149496,
},
["召喚小動物夥伴"] = {
149019,
},
["喝熾火酒"] = {
149024,
},
["虛靈腐化之煞"] = {
149027,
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
["召喚弗努斯之心"] = {
149036,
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
["巨石拋射反彈"] = {
149058,
},
["Quest Launch: Kill Orcs"] = {
149063,
},
["競賽取消"] = {
149066,
},
["Shockwave Destruction Visual"] = {
149069,
},
["影潘的突襲"] = {
149070,
},
["Marker 2"] = {
149072,
},
["攻城機匠黑引信節慶裝飾"] = {
149077,
},
["Launch Quest: To The Last"] = {
149078,
},
["To Catch a Shadow: Gul'dan's Repulsor Field"] = {
149085,
},
["鋸刃節慶視覺效果"] = {
149086,
},
["巨魔踐踏"] = {
149090,
149095,
},
["爬行者地雷節慶視覺效果"] = {
149091,
},
["調查中"] = {
149096,
164132,
167424,
167430,
167446,
167455,
167456,
167457,
181532,
183626,
243657,
244078,
253366,
256564,
283285,
372319,
411050,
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
["與萊格拉交談"] = {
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
["預知幻象"] = {
160941,
},
["To Catch a Shadow: Gul'dan's Repulsor Foot Drag"] = {
149120,
},
["Flag Intro Tracking - Tom Bone Apart"] = {
149122,
},
["時光衝擊"] = {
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
["伊芮爾守護者"] = {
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
["天尊光束"] = {
149149,
},
["Powerup Bunny onSpawn - Dash"] = {
149151,
},
["什麼都不留!"] = {
149152,
},
["Remove Powerup Bunny"] = {
149153,
},
["生成爬行者地雷"] = {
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
["在天尊競技場"] = {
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
["Explosions and Burning"] = {
149171,
},
["撿起顱骨"] = {
149173,
},
["致殘猛擊"] = {
149174,
},
["召喚法術"] = {
149177,
},
["震盪"] = {
149179,
1214893,
1310321,
},
["金屬巨靴"] = {
149181,
},
["Ignored By Smart Heals"] = {
149182,
},
["碎頭者"] = {
149183,
},
["鳴顱"] = {
149184,
},
["挫傷"] = {
149185,
},
["裂骨之擊"] = {
149186,
},
["Powerup Bunny onSpawn - Jump"] = {
149193,
},
["抽出"] = {
149194,
},
["堅實護盾"] = {
149197,
149198,
149201,
149225,
},
["投石機停止運作"] = {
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
["重創盾擊"] = {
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
["Explosion - Cannon"] = {
149217,
},
["呼叫援助"] = {
149218,
},
["Cosmetic - Wearable Warsong Banner"] = {
149226,
},
["Cosmetic - Wearable Blackrock Banner"] = {
149227,
},
["不在視野中"] = {
149234,
},
["影奔"] = {
149240,
160476,
160481,
160498,
},
["Summon Ga'nar's Wolf"] = {
149244,
},
["松鼠變形術"] = {
149246,
},
["GJC Dummy Effect 1"] = {
149251,
},
["Track Humanoids"] = {
149256,
},
["碉堡破壞器"] = {
149268,
},
["歐朵斯的祭品"] = {
149274,
149275,
149624,
},
["寵物咆哮（怒沼）"] = {
149282,
},
["召喚闊卡"] = {
149286,
150153,
151716,
155269,
},
["燃燒的間諜"] = {
149287,
},
["拿起斧頭"] = {
149288,
391105,
},
["召喚霜狼中尉"] = {
149289,
150587,
151728,
},
["快速轟擊"] = {
149292,
},
["Powerup - Area Trigger - Generic - OnSpawn"] = {
149293,
},
["Powerup - Generic Effect"] = {
149294,
},
["坦克潰擊"] = {
149295,
},
["召喚杜洛坦"] = {
149297,
149298,
150150,
154239,
154240,
172923,
},
["騎乘被劫持的伐木機"] = {
149299,
},
["摧毀蜘蛛坦克"] = {
149300,
},
["Celestials Push Loot Nth time"] = {
149304,
},
["天尊生成"] = {
149307,
},
["凍霜腳"] = {
149318,
},
["天尊之風"] = {
149322,
},
["凱洛斯任務完成法術"] = {
149323,
},
["假人觸怒"] = {
149329,
161026,
},
["Trigger Nearby Barrels"] = {
149331,
},
["焰心披巾"] = {
149333,
},
["痛揍"] = {
149341,
149834,
149835,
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
["河語者三叉戟"] = {
149345,
},
["雪迅虎爪"] = {
149350,
},
["近戰"] = {
149356,
154121,
171438,
185657,
189012,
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
["召喚金妮"] = {
149357,
},
["雷霆王偽裝"] = {
149358,
},
["Ping Ginni: Correct"] = {
149359,
},
["復仇怒吼"] = {
149360,
149362,
},
["那魯的幻象"] = {
149361,
},
["Shadowmoon Valley - Foreling Forest - Chief Attack (Jp3)"] = {
149376,
},
["Kron'mar: Despawn Karg Rescued Actor"] = {
149377,
},
["烈焰之雨"] = {
149387,
149389,
149396,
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
["求助"] = {
149392,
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
["傳送至亞煞拉懼穹殿"] = {
149407,
},
["巨石打擊"] = {
149411,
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
["被束縛的古羅"] = {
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
["釋放古羅"] = {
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
["黑色天空"] = {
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
["召喚布瑞茲恩"] = {
149461,
},
["Launch Task: Propaganda Tactics"] = {
149462,
},
["吃掉生物"] = {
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
["騎乘載具"] = {
149494,
156336,
},
["消匿"] = {
149501,
149502,
},
["Send Event: Boss Battle Intro"] = {
149504,
},
["Send Event: Thrall Speak"] = {
149510,
},
["已標示"] = {
149512,
189502,
245410,
251136,
252602,
276244,
},
["Out of Sight: Summon Vehicle"] = {
149514,
},
["Cancel Telescope"] = {
149515,
},
["破壞大砲"] = {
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
["伸出援手"] = {
149539,
1292043,
},
["古羅的洞穴"] = {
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
["劍刃突刺"] = {
149561,
289636,
},
["Start Trial"] = {
149562,
},
["傳送至碼頭"] = {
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
["藍色計時器"] = {
149576,
},
["Start Trial, Marker 1 (blue)"] = {
149578,
},
["Red Timer"] = {
149579,
},
["Green Timer"] = {
149580,
},
["紫色計時器"] = {
149581,
},
["最終計時器"] = {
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
["壓制潰擊"] = {
149599,
169736,
169737,
186777,
186779,
186780,
372730,
382592,
382593,
382723,
384400,
},
["Trigger Toss Frostwolf"] = {
149607,
149608,
},
["抓住霜狼"] = {
149609,
149613,
},
["投擲霜狼"] = {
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
["召喚萊格拉"] = {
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
["狼群的憤怒"] = {
149628,
222495,
},
["Start Trial, Marker 1 (blue), Long"] = {
149630,
},
["恐懼狂嗥"] = {
149631,
},
["Kill Credit: Korga"] = {
149632,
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
["強臂"] = {
149643,
149651,
},
["釋放阿卡萊納"] = {
149644,
},
["滾岩潰擊"] = {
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
["伊萊克衝鋒"] = {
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
["戈倫屍體"] = {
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
["可使用2次"] = {
149667,
},
["競賽"] = {
149669,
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
},
["可使用1次"] = {
149675,
},
["那魯的迅急"] = {
149678,
},
["Naaru's Urgency UNUSED"] = {
149679,
},
["那魯的力量"] = {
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
["伊萊克突進"] = {
149690,
},
["釋放獸人俘虜"] = {
149697,
},
["Cosmetic - Chains (Breath to Chest)"] = {
149698,
},
["卡拉的恩慈"] = {
149699,
},
["那魯的恩慈"] = {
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
["黑石潰擊"] = {
149719,
149721,
},
["Powerup - Area Trigger - Marker"] = {
149720,
},
["Hit Marker Area Effect"] = {
149724,
},
["黑石震懾波"] = {
149726,
149728,
149730,
149731,
},
["Communing with the Spirits - Complete"] = {
149733,
},
["坐下來吃"] = {
149734,
},
["Kill Credit: Meet at Stairs"] = {
149735,
},
["Summon Phlox 001"] = {
149737,
},
["Charges Remaining: Abandon Quest"] = {
149739,
},
["召喚鬼鬃"] = {
149740,
150162,
151535,
},
["騎乘鬼鬃"] = {
149741,
150176,
},
["Charges Remaining: Client-Side Fire Controller at Train A"] = {
149742,
},
["放置炸藥包"] = {
149743,
151591,
},
["黑石重擊"] = {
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
["召喚雪莉‧漢彼001"] = {
149756,
},
["Frosty Glow"] = {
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
},
["Force Cast Demon Creator General Trigger 2"] = {
149772,
},
["Void Bar"] = {
149780,
},
["填滿虛無"] = {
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
["火焰化身"] = {
149786,
397448,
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
["奇怪的蘑菇"] = {
150654,
150656,
150657,
233565,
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
["召喚卡拉"] = {
149798,
},
["傳送至卡拉伯爾"] = {
149800,
165484,
},
["Blackfathom Deeps - Entrance - Wounded (Cosmetic)"] = {
149802,
},
["黑石震動"] = {
149803,
150075,
150079,
150080,
},
["召喚德拉卡"] = {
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
["Draw Shadows"] = {
149811,
},
["熔岩巨蜥死亡"] = {
149815,
149816,
},
["Charges Remaining: Client Scene Train A"] = {
149817,
},
["救治中"] = {
149819,
},
["大地引導"] = {
149820,
},
["Summon Drek'Thar"] = {
149823,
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
["馬卡爾的治療"] = {
149833,
},
["爬行者地雷免疫"] = {
149836,
},
["Ambush Trigger"] = {
149840,
},
["已隱匿"] = {
338030,
},
["胃痛"] = {
151547,
},
["Event - AO - Northshire Sprint Official"] = {
149853,
},
["呼吸困難"] = {
149854,
166227,
239775,
374425,
},
["困獸撕咬"] = {
149856,
},
["Water Wings (Under Water)"] = {
149857,
},
["黑石炸藥"] = {
149858,
},
["掉落"] = {
149860,
150875,
159165,
159166,
205515,
208774,
210728,
210729,
267343,
268304,
289548,
324199,
346202,
350544,
357080,
361527,
372454,
400153,
400455,
412452,
1284473,
},
["甲殼震盪"] = {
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
["Event - AO - Elwynn Official"] = {
149889,
},
["死亡深淵"] = {
149893,
152456,
},
["保護屏障"] = {
152973,
152975,
309054,
309300,
},
["Bloodsplat no bones"] = {
149899,
},
["Summon Tick"] = {
149900,
},
["已穿過時光傳送門"] = {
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
["當日漁獲"] = {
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
["血肉重擊"] = {
149913,
},
["魔音穿腦"] = {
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
["瘟疫怒濤"] = {
149933,
},
["凍結"] = {
165266,
196314,
200354,
222536,
222538,
236666,
245530,
283375,
305781,
353116,
370088,
374005,
374118,
374886,
374986,
375659,
384390,
400554,
440579,
463407,
1244439,
1271762,
1271763,
1294342,
},
["傷害吸收 - 速度強化"] = {
149940,
},
["野蠻潰擊"] = {
149941,
258135,
258172,
275358,
309882,
315932,
424621,
1298922,
1298924,
1298933,
},
["岩石心臟"] = {
149942,
},
["處決者之擊"] = {
152550,
},
["Ritual Summoning"] = {
149946,
},
["毒性武器"] = {
149947,
},
["Shatter Earth NE"] = {
149959,
},
["召喚德萊尼生還者"] = {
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
["嘲諷骷髏"] = {
149981,
1297413,
},
["Far From Invulnerable: Rakish's Hammer 02"] = {
149985,
},
["奴隸計數器"] = {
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
["Cancel Timer Ticks"] = {
150008,
},
["Thrall Vision"] = {
150012,
150109,
},
["盜寶哥布林死亡"] = {
150013,
},
["召喚熾火僕從"] = {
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
["熔渣潰擊"] = {
150023,
},
["召喚恢復之水"] = {
150024,
},
["水爆"] = {
150027,
},
["搜托加的身"] = {
150026,
},
["釋放被俘虜的狼"] = {
150029,
},
["洗劫口袋"] = {
150031,
150731,
},
["凋萎烈焰"] = {
472006,
472009,
1233381,
},
["抖抖遮羞布"] = {
150033,
},
["吸收治療"] = {
150035,
412998,
},
["幻影"] = {
150036,
150054,
150077,
1301143,
1301152,
},
["近戰攻擊"] = {
150039,
150042,
},
["Free Our Brothers and Sisters: Cosmetic Chain to Wolf"] = {
150043,
},
["火山怒爆"] = {
150049,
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
["蛛絲網"] = {
150070,
150072,
150074,
214451,
},
["Goc's Revenge: Summon Yrel at Quest Accept"] = {
150073,
},
["投擲烈焰"] = {
266455,
},
["精兵的徽章"] = {
150083,
},
["掌控怒火"] = {
150086,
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
["血腥"] = {
150103,
},
["Powerup Visual - Rocket"] = {
150104,
},
["Launch Task: Kill Goren"] = {
150107,
},
["苟克的復仇：放棄任務"] = {
150112,
},
["苟克的復仇：任務接受時保持召喚伊芮爾"] = {
150113,
},
["Cosmetic Pustule Scale"] = {
150115,
},
["Cosmetic Pustule"] = {
150116,
},
["爆裂膿瘡"] = {
1221787,
1281443,
},
["戰鬥野豬"] = {
150130,
},
["Summon Phlox 002A"] = {
150131,
},
["表情工作斧"] = {
150135,
},
["擲網蛛網"] = {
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
["火爐束縛"] = {
150157,
},
["召喚葛索克"] = {
150158,
},
["近戰盾擊"] = {
150159,
},
["召喚霜狼騎士"] = {
150163,
150164,
150165,
},
["Goren Emerge"] = {
150166,
},
["Ping Morkra 01"] = {
150167,
},
["Charges Remaining: Client-Side Fire Controller at Train C"] = {
150168,
},
["召喚怒雪"] = {
150170,
153577,
},
["騎乘怒雪"] = {
150173,
},
["騎乘狼"] = {
150175,
},
["德雷克塔爾，治療我!"] = {
150179,
},
["德拉卡之怒"] = {
150182,
339014,
339017,
339022,
},
["散射"] = {
153931,
1308853,
1312853,
1312868,
1313394,
},
["Beam to Target, green lightning"] = {
150186,
},
["Smokebelcher Depot: Area Trigger Flavor - D'kaan to Maraad Spacer"] = {
150188,
},
["Fishing Pole"] = {
150189,
},
["Cancel Aura"] = {
150192,
150205,
155019,
155020,
155945,
156872,
156898,
157407,
157434,
157531,
250971,
255520,
255964,
265627,
266503,
269923,
272579,
273311,
275474,
280397,
280399,
280558,
280603,
281453,
293061,
296353,
299798,
300040,
307942,
309487,
309489,
314097,
318283,
319907,
320043,
327680,
329901,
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
["晶火圖騰"] = {
150194,
150221,
153526,
},
["Erupting Strike"] = {
150200,
},
["Shadowmoon Valley 6.0 - Gloomshade Grove - Summon phlox 001 aura (JP3)"] = {
150201,
},
["淨化詛咒"] = {
150203,
},
["Reset Storming the Citadel"] = {
150206,
},
["原始嚎叫"] = {
150207,
},
["Hammer"] = {
150208,
},
["無盡之力"] = {
150210,
},
["隨機威脅"] = {
150211,
150212,
},
["Karabor Scene - Chronalis Crash"] = {
150213,
},
["異常力量"] = {
150220,
},
["Summon Borisari 001"] = {
150224,
},
["隱藏武器"] = {
150225,
},
["怒火之子"] = {
150226,
},
["晶火釋放"] = {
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
["投石車幻象"] = {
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
["隱沒在冰雪中"] = {
150268,
},
["放置共振水晶"] = {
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
["火力支援：黑色天空"] = {
150273,
160743,
160929,
},
["Wind Turbine"] = {
150275,
},
["熾熱射擊"] = {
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
["怒靈之子"] = {
150305,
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
["日晶圖騰"] = {
150329,
153530,
},
["斷法突進"] = {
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
["召喚火焰小怒靈"] = {
150346,
},
["整體地面速度"] = {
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
["日晶光束"] = {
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
["好快啊！"] = {
150369,
152297,
},
["感染爪擊"] = {
150373,
432550,
454840,
454841,
1241792,
},
["Transform"] = {
150375,
347329,
},
["強力一擊"] = {
150381,
},
["岩石衝擊"] = {
150389,
150390,
1229341,
1230480,
},
["Ogre Barricade Death Event: Dust Explosion Effect"] = {
150395,
},
["Ogre Barricade Death Event: Dust Explosion Trigger"] = {
150396,
},
["被污染"] = {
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
["火焰噴射器方向"] = {
150403,
},
["自由革命"] = {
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
["時間限制：11"] = {
150420,
},
["Spineling Knockback 15（Self）"] = {
150422,
},
["時間限制：99"] = {
150423,
},
["點燃補給品"] = {
150426,
},
["Cosmetic - Combat Attack Slam (ignore target requirements, impact)"] = {
150427,
},
["閃現"] = {
1255530,
1255531,
1255556,
1257928,
1269039,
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
["旋轉刀刃"] = {
150438,
150442,
293053,
374619,
},
["混沌箭雨"] = {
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
["火焰噴射器鎖定"] = {
150444,
},
["[DND] Shadowy Ghost Visual (Light)"] = {
150445,
},
["Damage Self 100%"] = {
150446,
},
["幻影充能"] = {
150448,
150458,
},
["召喚羅克拉"] = {
150449,
150450,
},
["Frenzied Strikes Cooldown Trigger"] = {
150460,
150461,
},
["釋放旋翼機"] = {
150467,
},
["Powerup Hover"] = {
150468,
},
["熔岩流"] = {
150478,
395200,
395214,
395216,
416232,
426997,
},
["Scouting Clues: Area Trigger Dummy to D'kaan"] = {
150477,
},
["全力以赴"] = {
150479,
},
["爬行跳躍"] = {
150480,
150482,
150484,
},
["Marker Charge Up"] = {
150481,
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
["On a Trial, Multiplayer"] = {
150501,
},
["Summon Thaelin's Bomb 001"] = {
150503,
},
["轉換"] = {
150505,
252569,
1312091,
},
["斬潮"] = {
150507,
152500,
302157,
},
["[DND] Maxima Jets"] = {
150512,
},
["毒液新星"] = {
440699,
440701,
1309067,
},
["魔化火箭掉落"] = {
150515,
},
["魔化火箭發射"] = {
150516,
},
["Summon Exploding Copter"] = {
150518,
},
["Beam to Target, green lightning, 2 seconds High impact"] = {
150519,
},
["Summon Green Lightning Bunny"] = {
150520,
},
["綑綁"] = {
150525,
150530,
252012,
377613,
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
["調查巨魔的屍體"] = {
150539,
},
["重塑"] = {
294297,
361282,
361442,
428269,
448718,
462126,
},
["隨機召喚最喜愛的坐騎"] = {
150544,
},
["Random Powerup"] = {
150545,
},
["Powerup Visual - Random"] = {
150547,
},
["粉碎奇異點"] = {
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
["瑪克希瑪衝擊"] = {
150558,
},
["霜狼繩索"] = {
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
["往前直衝"] = {
150567,
},
["Powerup Visual - Wander Cloud"] = {
150571,
},
["Jump Charge"] = {
150574,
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
["列車"] = {
150605,
156632,
156635,
156650,
156651,
162455,
163868,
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
178215,
178231,
178232,
178255,
178260,
178261,
178264,
178265,
},
["弓箭之火"] = {
150607,
},
["Cast Spell After Delay: Trap"] = {
150617,
},
["龍形"] = {
150621,
150622,
152718,
},
["Powerup Visual - Back Jump"] = {
150623,
},
["Summon Burning Bunny Cannon"] = {
150632,
},
["召喚騎士"] = {
150633,
274320,
},
["巨神海蛇之握"] = {
150634,
150638,
},
["Cosmetic Souls"] = {
150635,
150636,
},
["召喚亞門納爾"] = {
150637,
150882,
},
["附身植物"] = {
150640,
},
["藤蔓網"] = {
150711,
},
["泰朗戈爾聯盟聲望"] = {
150647,
},
["腿股撕裂"] = {
150648,
},
["泰朗戈爾部落聲望"] = {
150649,
},
["製作自拍相機第一代"] = {
150653,
},
["Calling Down the Dark God"] = {
150662,
},
["救贖之地"] = {
150663,
150666,
150853,
150865,
},
["Gargantuan Flora Test"] = {
150667,
},
["挑選巨影魔座位"] = {
150668,
},
["Get Gargantuan Flora Buff"] = {
150669,
},
["Siege Break Scene"] = {
150671,
},
["檢查腳趾之間"] = {
150675,
},
["熔火之心"] = {
150678,
378172,
378281,
378282,
378301,
378311,
463115,
463130,
},
["時光漫步"] = {
150683,
},
["Luck"] = {
150689,
},
["召喚幻覺"] = {
150692,
},
["曲時熔岩"] = {
150699,
},
["滾動巨石"] = {
150701,
150758,
150760,
},
["冰霜彗星"] = {
150703,
150704,
},
["補給品"] = {
150708,
287421,
},
["Force Conclusion Scene"] = {
150713,
},
["Summon Gnome on Claw Copter"] = {
150718,
},
["時光之翼"] = {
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
["毒液釋放水晶"] = {
150735,
},
["Ping - Player is <= 10% Health"] = {
150742,
},
["潮汐風暴水晶"] = {
150744,
},
["Blue Coloration"] = {
150747,
},
["沼澤藤蔓"] = {
150748,
151510,
151783,
154047,
},
["虛無碎片"] = {
151059,
151136,
151140,
151141,
151142,
151143,
250187,
251117,
251118,
},
["狂野猛擊"] = {
150753,
},
["Flung Powerup - Find Multiplayer Target"] = {
150754,
},
["召喚不穩定的熔渣元素"] = {
150755,
},
["奴役熔渣"] = {
150756,
},
["兇猛吶喊"] = {
150759,
204990,
223503,
},
["熔岩釋放"] = {
150761,
150766,
150767,
150824,
150825,
150828,
151194,
151195,
},
["大地摑擊"] = {
150770,
150790,
150793,
150794,
361211,
},
["Flung Powerup Periodic"] = {
150772,
},
["Flung Powerup, Ping"] = {
150773,
},
["召集礦工"] = {
150801,
},
["虛無傳送門"] = {
150781,
151842,
159781,
170485,
249973,
250012,
261614,
275025,
275246,
275284,
288635,
304301,
306074,
307510,
315269,
319029,
453701,
453755,
463496,
1231750,
1233501,
1233509,
1234436,
1245062,
1245386,
1245845,
1245855,
1245873,
1245877,
1245882,
1245913,
1256846,
1265605,
1265626,
1269238,
1277953,
1281409,
1283270,
1283275,
1283328,
1283329,
},
["Void Portal 2"] = {
150782,
},
["Adam's - Test Channel"] = {
150788,
},
["火怒之靈"] = {
150789,
},
["繩索陷阱"] = {
150792,
150809,
151818,
},
["黑石大劍師"] = {
150800,
},
["劇創打擊"] = {
150807,
151092,
},
["Shrink Effect"] = {
150810,
},
["意志弱化"] = {
150811,
},
["Shrink - Counter"] = {
150812,
},
["Powerup Visual - Shrink"] = {
150815,
},
["Dodg'em Boulder Vehicle Base"] = {
150819,
150821,
},
["虛無囚牢"] = {
150888,
161835,
162093,
417212,
1247564,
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
["減半能量恢復"] = {
150845,
},
["符文武器鎖定"] = {
150846,
},
["冷酷打擊"] = {
150848,
},
["攀爬繩梯"] = {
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
["吃下蘑菇"] = {
150867,
},
["召喚場景"] = {
150870,
187468,
189997,
207598,
207657,
437149,
},
["滯空"] = {
150871,
150872,
},
["Amnennar Phylactery Cosmetics"] = {
150878,
},
["Trigger Devour Ogre"] = {
150890,
},
["吞噬巨魔"] = {
150891,
},
["Devoured Effect"] = {
150892,
151330,
},
["接走嚴霜苦工"] = {
150895,
},
["聯盟地圖桌"] = {
150900,
},
["海嶼佇列（普通難度）"] = {
150901,
268366,
},
["殺死教徒"] = {
150902,
231822,
},
["卡爾洛斯"] = {
150903,
},
["虛無光束"] = {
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
["四分五裂"] = {
150911,
150920,
150923,
150924,
381430,
1239414,
1272689,
1272726,
},
["黑暗獻祭"] = {
150913,
195069,
},
["野豬之怒噴霧"] = {
150953,
},
["Dark Sacrifice Hover"] = {
150919,
150922,
},
["Powerup - Area Trigger - Generic TRAP - Tripwire"] = {
150925,
},
["水晶背脊"] = {
150927,
},
["封能水晶光束"] = {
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
["野豬穿刺"] = {
150967,
150968,
},
["Cancel Carrying Aura"] = {
150980,
},
["吞噬玩家"] = {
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
["野豬人戰吼"] = {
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
["奮力跳躍"] = {
150996,
151002,
151067,
167069,
167070,
},
["虛無撕裂"] = {
151004,
151005,
450594,
1265823,
1270906,
},
["餵食區"] = {
151007,
151190,
},
["迴光一斬"] = {
151008,
},
["Random Powerup - Picked up Visual - Wander Cloud"] = {
151009,
},
["Random Powerup - Picked up Visual - Back Jump"] = {
151011,
},
["巨力猛擊"] = {
151012,
151015,
168083,
183791,
253523,
404472,
407011,
407733,
412117,
1331716,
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
["鋼鐵古羅"] = {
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
152423,
},
["Random Loot - Base Visual"] = {
151055,
},
["Kill Credit: Portal Destroyed"] = {
151057,
151544,
151727,
},
["烈焰之球"] = {
151058,
186841,
187164,
187883,
187884,
187885,
187886,
194461,
226754,
226755,
232632,
232635,
232770,
232771,
232772,
410542,
429875,
},
["Lava Burst（Left Hand）"] = {
151060,
},
["Fire Splash"] = {
151066,
},
["拉寇什到來"] = {
151069,
},
["Save Auchenai: Interaction Spell"] = {
151074,
},
["Invert Gravity"] = {
151076,
},
["禁忌之愛項鍊"] = {
151084,
},
["召喚魔化池"] = {
151089,
151095,
151096,
151177,
151178,
151179,
},
["召喚結晶變異體"] = {
151090,
},
["召喚結晶裂片"] = {
151091,
},
["束縛之握"] = {
151094,
151097,
151133,
151146,
152226,
152227,
152243,
412920,
412924,
},
["Fearguard Aura"] = {
151099,
},
["攀爬鎖鍊"] = {
151102,
},
["著地"] = {
151103,
166716,
448534,
448541,
449270,
449272,
449291,
449882,
449883,
449884,
450031,
1232801,
1232803,
1250169,
1250182,
1281979,
1287497,
},
["安心撫摸"] = {
151106,
},
["被冰凍"] = {
151107,
},
["騎乘伊萊克"] = {
151111,
},
["召喚伊萊克"] = {
151115,
},
["Cancel Timers - turn in lasso"] = {
151123,
},
["破壞路障"] = {
151126,
151147,
151148,
},
["Update Nearby Powerup Area Triggers"] = {
151129,
},
["升降梯擊碎"] = {
151130,
},
["Cancel Beam"] = {
151134,
},
["Counter Aura Removed - ping powerup"] = {
151138,
},
["Cancel Flames"] = {
151145,
},
["Drive Powerup"] = {
151150,
},
["破牆射擊"] = {
151155,
151244,
151256,
},
["蔓生術"] = {
151156,
167237,
172881,
172882,
173006,
173008,
203652,
227370,
},
["黑暗呼喚"] = {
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
["龍捲風飼料"] = {
151162,
},
["Cyclone Stalker Area Trigger 2"] = {
151167,
},
["召喚宗師瓦皮歐的影像"] = {
151168,
},
["Cyclone Stalker Area Trigger 1"] = {
151169,
},
["正在拾取"] = {
151171,
171161,
175673,
179185,
181399,
203719,
214697,
215338,
256492,
262823,
265610,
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
345071,
348492,
348493,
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
439757,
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
465774,
468174,
1218106,
1282123,
1299250,
},
["吐出胃石"] = {
151180,
},
["Crafty Spell"] = {
151186,
},
["惡魔樹脂"] = {
151188,
},
["放置颶風圖騰"] = {
151192,
},
["巨魔奔竄"] = {
151201,
},
["Cosmetic - Green Cat Mark State (5.00)"] = {
151205,
},
["熔岩朔流"] = {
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
["刺穿靈魂"] = {
338609,
350475,
},
["野豬人靈魂"] = {
151223,
151225,
151233,
},
["Camera Shake"] = {
151230,
252041,
},
["Crystal Assignments Scene"] = {
151234,
},
["Summon Exploding Copter 003"] = {
151235,
},
["洛托爾召喚視覺效果"] = {
151236,
164535,
},
["召喚羅穆爾"] = {
151237,
155833,
},
["召喚塞普菲索"] = {
151238,
},
["戈爾索格死亡"] = {
151243,
},
["虛無天落"] = {
151248,
151252,
151282,
},
["帶著嚴霜苦工"] = {
151262,
},
["猛毒膽汁"] = {
151267,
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
["炸掉補給品"] = {
151287,
},
["斷肢"] = {
151290,
153386,
},
["Summon Lorgosh (Now Durotan)"] = {
151291,
151292,
},
["收集炸藥包"] = {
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
["熔岩唾沫"] = {
151301,
407023,
},
["Satchel Charges： Thaelin Satchel Controller"] = {
151302,
},
["撕裂虛無"] = {
151304,
151305,
151306,
},
["可怖訊息"] = {
151308,
},
["霜狼之勇"] = {
151310,
},
["恐懼深淵"] = {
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
["黑暗心靈"] = {
151326,
},
["Cancel Dark Mind"] = {
151328,
},
["Gorgrond - Rock Forest - Spineling - Area Trigger Knockback (JP3)"] = {
151331,
},
["裂肢者變得更...瘋了"] = {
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
["熔爐衝擊"] = {
151342,
151344,
151373,
151395,
151492,
151495,
151497,
151498,
},
["檢查脈搏"] = {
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
["召喚洛爾戈許"] = {
151354,
151714,
},
["召喚古柯什"] = {
151355,
151356,
151374,
151556,
151557,
151715,
},
["Vortex：Lord Magmathar On Death"] = {
151360,
},
["Powerup Visual - Fork - Beams Periodic Launch"] = {
151365,
},
["Jump to Powerup (Get Target) - Fork, Long"] = {
151366,
},
["圖騰偽裝"] = {
151379,
},
["Conversation Trigger to Liadrin"] = {
151382,
151383,
},
["血怒"] = {
151388,
329038,
465211,
},
["Jump to Powerup（Get Target） - Fork, Long, Widest"] = {
151394,
},
["The Big Cannon: Big Cannon Button Pushed 02"] = {
151402,
},
["跳到臉上"] = {
151417,
151418,
151458,
151474,
151476,
},
["召喚原始煙霧"] = {
151420,
},
["Summon Primal Oilmental"] = {
151422,
},
["召喚原始黑石元素"] = {
151423,
},
["Cancel Vehicle"] = {
151426,
},
["Jump Forward (Flying) - Powerup"] = {
151428,
},
["塞林‧暗砧"] = {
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
["蔓延之網"] = {
151471,
},
["Tanks: Cosmetic Cannon Fire"] = {
151477,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 002 (JP3)"] = {
151479,
},
["Conclusion Scene"] = {
151486,
},
["召喚被污染的死網跳躍者"] = {
151488,
},
["費倫的反應"] = {
151494,
151496,
},
["Summon Jagahari (Jp3)"] = {
151504,
},
["Scouting Clues: Quest Accept Dummy to D'kaan"] = {
151508,
},
["召喚暴掠侍徒"] = {
151515,
},
["空包蛋"] = {
151516,
},
["召喚死網跳躍者"] = {
151518,
},
["野火堆"] = {
151523,
152187,
152349,
},
["音波之牆"] = {
151525,
},
["控制火勢"] = {
151530,
280450,
421971,
424719,
},
["Aura Tall - Purple"] = {
151531,
},
["The Big Cannon: Big Cannon Button Pushed 01"] = {
151533,
},
["結晶命令"] = {
151534,
152090,
},
["Altar of Blood (Cosmetic)"] = {
151538,
},
["熔岩煉獄水晶"] = {
151539,
},
["Cosmetic Scale"] = {
151540,
},
["笨重躍擊"] = {
151541,
151542,
},
["恫嚇咆哮"] = {
171155,
},
["驅逐屏障"] = {
151546,
},
["結晶圖騰"] = {
151549,
151554,
151555,
},
["召喚羅科"] = {
151550,
},
["支配奴隸"] = {
151553,
},
["潮汐風暴"] = {
151560,
151562,
},
["小型火焰"] = {
151561,
174148,
},
["毒液釋放"] = {
151565,
151569,
151573,
},
["Cast Spell After Delay: Fork"] = {
151567,
},
["Before We Can Leave: War Machine Fire 01"] = {
151568,
},
["摧毀屏障"] = {
151572,
},
["元素束縛"] = {
151580,
286963,
297713,
406159,
},
["壓制力場"] = {
303810,
1232539,
},
["Summon Telmor Refugee"] = {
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
["鋼鐵衝擊"] = {
151621,
151628,
151692,
},
["飽滿的內臟"] = {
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
["召喚暴掠強奪者"] = {
151653,
},
["Frostfire Intro - Client-Side Flavor"] = {
151654,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 003 (JP3)"] = {
151655,
},
["火力支援：至黑天空"] = {
151659,
},
["至黑天空"] = {
151661,
},
["Kill Credit - Gorgrond - Spineling Spires - Jagahari the Protector Quest - Kill Credit (JP3)"] = {
151671,
},
["3個炸藥包"] = {
151674,
},
["2個炸藥包"] = {
151677,
},
["1個炸藥包"] = {
151678,
},
["損甲術"] = {
151685,
},
["召喚霜狼"] = {
151688,
153703,
153830,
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
["召喚伊格瑞瑪"] = {
151713,
},
["Kill Credit - Gorgrond - Spineling Spires - Muddy Waters Quest - Kill Credit (JP3)"] = {
151717,
},
["戰爭機器火焰"] = {
151721,
},
["Conversation Area Trigger"] = {
151723,
174817,
},
["劫奪者之火"] = {
151730,
},
["戰蹄踐踏"] = {
151733,
},
["氣爆"] = {
151735,
298943,
},
["收集氣體"] = {
151738,
},
["Summon Spell Focus"] = {
151739,
},
["鎖鍊範圍"] = {
151740,
},
["Summon Frost Wolf Taxi"] = {
151741,
151743,
154276,
154277,
162072,
},
["擒人鎖鍊"] = {
151749,
238253,
},
["齒輪"] = {
151753,
155375,
},
["Telmor: Summon Nitrin Guardian"] = {
151754,
},
["Telmor: Maintain Summon - Nitrin Guardian"] = {
151759,
},
["悶燃的黑石"] = {
151760,
151762,
151773,
},
["巨魔擲石"] = {
151768,
},
["充能的黑石"] = {
151769,
},
["召喚充能的黑石"] = {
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
["淨化結界"] = {
151782,
151784,
151785,
},
["鎖鍊風暴"] = {
151786,
151799,
},
["Send General Trigger 99"] = {
151787,
152398,
155117,
},
["阿庫麥爾的恩惠"] = {
151792,
},
["異變之境"] = {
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
["牽引鎖鍊"] = {
316057,
316059,
325882,
},
["飛身潰擊"] = {
151809,
151811,
175450,
175451,
203946,
203947,
1245157,
},
["冰凍炸彈"] = {
152190,
201986,
201989,
201993,
201994,
},
["Medium Leap (Front, Short)"] = {
151812,
},
["穿刺暴雨"] = {
151813,
151814,
152884,
424969,
424972,
425001,
},
["飛身牽引"] = {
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
["火焰之錘"] = {
151827,
151830,
151832,
151833,
151834,
151846,
151850,
151882,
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
["牽引打擊"] = {
151856,
},
["投石車與裂蹄"] = {
151857,
},
["熾炎連結"] = {
151867,
154961,
162308,
},
["釣線"] = {
151865,
166855,
175303,
247830,
437883,
},
["Fire Line - I'm New"] = {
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
["火焰奔流"] = {
151887,
151889,
151892,
},
["王者氣息"] = {
151896,
},
["Desummon Minions"] = {
151901,
},
["See Outcast Chat Bubbles"] = {
151902,
},
["烈火紋身"] = {
151911,
151981,
151982,
151983,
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
["騎乘霜狼"] = {
151920,
},
["Durotan Cosmetic Prevention Aura"] = {
151921,
},
["Detonate Aftermath"] = {
151926,
},
["燃燒熔渣"] = {
151927,
151956,
152913,
163726,
163744,
},
["Search for Kaz Clean-Up"] = {
151930,
},
["備妥的餐點"] = {
151931,
},
["鎖定玩家"] = {
151932,
151938,
191157,
191158,
274228,
274229,
},
["Limbflayer Escort Control"] = {
151933,
151939,
},
["攜帶肉食"] = {
151936,
1253620,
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
["巨魔牽引"] = {
151959,
},
["奴隸販子之怒"] = {
151965,
},
["What the Draenei Found: Summon Outro"] = {
151967,
},
["暗影彈"] = {
151968,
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
["鎖鍊之握"] = {
151990,
151991,
152000,
152024,
156173,
156174,
156175,
},
["熔渣脊骨"] = {
151992,
},
["Charges Remaining: Summon Satchel Charge C"] = {
152002,
},
["黑曜脊骨"] = {
152015,
152037,
152065,
152066,
},
["Mud Effect"] = {
152017,
},
["血槌補給品"] = {
152022,
},
["熱呼呼的奧特蘭克白蘭地"] = {
152028,
},
["冰寒武器"] = {
152044,
152045,
152046,
},
["Forbidden Knowledge: Complete"] = {
152053,
},
["Kura's Vengeance: Complete"] = {
152054,
},
["The Purge of Veil Shadar：Complete"] = {
152055,
},
["運送獸人"] = {
152056,
159541,
},
["Powerup Visual - Loot - Wander Cloud"] = {
152059,
},
["生成暗影寶珠"] = {
152064,
},
["What the Draenei Found: Complete"] = {
152068,
},
["Ping Iskar 1"] = {
152070,
},
["電擊縛錘彈"] = {
152073,
},
["偵測伊斯卡0"] = {
152074,
},
["Powerup Visual - Loot - Jump Back"] = {
152075,
},
["Barum and Melani Escape: Summon Barum"] = {
152076,
},
["強力烈焰"] = {
152091,
401287,
401288,
401290,
},
["Flung Trap Root"] = {
152093,
},
["凍結凝視"] = {
152094,
152095,
},
["召喚冰育雛獸"] = {
152097,
152098,
152099,
152102,
},
["I just threw Wander Clouds"] = {
152100,
},
["酸性唾沫"] = {
152101,
},
["Summon Aku'mai Venom"] = {
152103,
152104,
152105,
152106,
},
["至尊魔典"] = {
152107,
},
["火焰轟炸"] = {
152113,
},
["火光標記"] = {
152125,
},
["尖嚎"] = {
152132,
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
["播放颶風場景"] = {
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
["毒液刺激"] = {
152152,
256522,
298545,
},
["漂浮匕首"] = {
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
["暗影儀式"] = {
152158,
158516,
158517,
158518,
158524,
269067,
269076,
269078,
269079,
269081,
425172,
435471,
1238244,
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
["漂浮死者"] = {
152171,
160467,
178094,
},
["操控水晶"] = {
152172,
153162,
},
["迴龍升天破"] = {
152175,
158221,
196742,
451767,
},
["焚窯踢"] = {
152177,
},
["Gorgrond Clefthoof: Chain to Left Tusk"] = {
152181,
},
["Gorgrond Clefthoof: Chain to Right Tusk"] = {
152182,
},
["Spawn Dead and On Fire"] = {
152186,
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
["魚人食料"] = {
152214,
152215,
152303,
},
["Summon Rooter (Jp3)"] = {
152219,
},
["極樂境界"] = {
152222,
},
["Wrought Iron Havoc: Iron Horde Crate - Open"] = {
152228,
},
["水晶收割"] = {
152230,
152345,
152346,
199098,
},
["隨遇而安"] = {
152244,
},
["葡萄彈衝擊"] = {
152247,
152248,
158696,
},
["沙礫噴霧"] = {
392285,
395174,
},
["Clean Up Throne Room Auras"] = {
152260,
},
["強化聖印"] = {
152263,
172319,
},
["Climb the Chain Cancel"] = {
152264,
},
["刺針拳擊"] = {
152265,
},
["穿刺擊打"] = {
152266,
},
["設定"] = {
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
["憤怒掌控"] = {
152278,
},
["辛德拉苟莎之息"] = {
175546,
303753,
1234304,
},
["藤鞭"] = {
152282,
},
["Summon Darktalon A"] = {
152285,
},
["Summon Darktalon B"] = {
152286,
},
["崩毀"] = {
152289,
152322,
152323,
171028,
171032,
374013,
1293909,
},
["壓爛魚人"] = {
152300,
},
["犧牲儀式"] = {
152308,
156708,
162584,
1306962,
1306965,
},
["Area Trigger - Baby Centipede"] = {
152321,
},
["破壞戰爭機器"] = {
155930,
},
["Get the Ogre: Summon Cosmetic Slavemaster Ok'mok"] = {
152326,
},
["粉碎衝鋒"] = {
152329,
152334,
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
["化外之地（6.0 BlizzCon部落鎖鍊）"] = {
152344,
},
["中型火焰"] = {
152352,
159946,
},
["鋸割劈砍"] = {
152354,
},
["破片手榴彈"] = {
152358,
},
["長矛亂舞"] = {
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
["消滅者彈幕"] = {
152368,
152371,
152372,
152409,
},
["消滅者衝鋒"] = {
152373,
},
["Kill Credit - Gorgrond - Giant Cauldronl -  Live Centipede Quest - Kill Credit (JP3)"] = {
152377,
},
["化外之地（6.0 BlizzCon聯盟鎖鍊）"] = {
152381,
},
["消滅者護甲"] = {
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
["召喚迅影攻擊（Jp3）"] = {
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
["巨獸"] = {
152419,
152420,
},
["乘筏視覺效果（冰凍）"] = {
152422,
},
["Send General Trigger 41"] = {
152424,
},
["Fill Progress Bar"] = {
152435,
152465,
},
["召喚鋼鐵部落"] = {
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
["取消進度條"] = {
152438,
},
["Bastion Rise: Nuke Client-Side Scene"] = {
152444,
},
["Bastion Rise: Client-Side Fire Scene Controller"] = {
152445,
},
["重錘扔擲"] = {
152446,
152449,
152458,
152472,
},
["朦朧幻象"] = {
152447,
152448,
152452,
173640,
208597,
268283,
},
["Forcecast Summon Iron Horde Wave 2"] = {
152451,
},
["治療之光"] = {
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
["火怒試煉"] = {
152475,
152664,
178626,
178627,
},
["Visual Bunny"] = {
152477,
152482,
},
["清除附近障礙"] = {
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
["噴油"] = {
152490,
269304,
269306,
331140,
331143,
331158,
331159,
459666,
459669,
459671,
459674,
468545,
},
["炸彈袋"] = {
152496,
152497,
268712,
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
["古羅巡者的戰利品"] = {
152510,
152513,
152514,
},
["黑火藥"] = {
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
["補給品起火"] = {
152525,
},
["Camp Burned"] = {
152527,
},
["Withdraw Eligible Ping"] = {
152529,
},
["迎頭痛擊"] = {
152530,
},
["輕彈火柴"] = {
152537,
152596,
},
["Invis"] = {
152540,
186932,
},
["油池"] = {
152541,
152546,
297389,
},
["Update Player Phase/Auras"] = {
152542,
153431,
387852,
1228505,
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
["腳底浸油"] = {
152553,
},
["Shadow Ritual 2"] = {
152557,
},
["能量黑洞"] = {
152558,
152588,
},
["火焰路障"] = {
152559,
},
["難民之患"] = {
152567,
152595,
},
["Marcio's Test Aura [DNL]"] = {
152570,
},
["搜尋卡拉伯爾防衛者"] = {
152572,
},
["擊殺命令：穿刺"] = {
152575,
},
["動作更新"] = {
152576,
},
["Magmolatus Dies Last"] = {
152582,
},
["剩餘時間"] = {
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
["燼蛛壓擊"] = {
152586,
},
["油門踩到底"] = {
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
["擊殺命令：踐踏"] = {
152602,
},
["熔岩灼息"] = {
152613,
152614,
},
["顯示比賽記錄"] = {
152616,
},
["Get the Ogre: Chain to Rangari D'kaan"] = {
152638,
},
["擊殺命令：飛撲"] = {
152640,
},
["Farmhand Warning"] = {
152641,
},
["部署攻擊者"] = {
152646,
},
["餓了"] = {
152647,
280037,
280754,
280824,
},
["Cosmetic - Kick"] = {
152648,
},
["籠中的小動物"] = {
152651,
152653,
},
["Self Destruction: Play Scene"] = {
152652,
},
["Self Destruction: Thaelin's Cower - QZ-S 1 Aura Vision Rq'd"] = {
152655,
},
["槍盾"] = {
152656,
},
["Dorogg Encounter Secondary Condition Aura"] = {
152659,
},
["護盾衝擊"] = {
152660,
152716,
},
["召喚裂蹄"] = {
152667,
},
["獠牙掃擊"] = {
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
["開始比賽"] = {
152676,
344647,
},
["擊潰柵欄柱子"] = {
152678,
},
["反手錘擊"] = {
152679,
},
["鍊住古羅"] = {
152680,
},
["Shadow Rune 1"] = {
152684,
},
["暗影符文"] = {
227438,
},
["Shadow Rune 2"] = {
152691,
},
["Jump to Safety"] = {
152692,
},
["Shadow Rune 3"] = {
152695,
},
["Self Destruction: Prototype Fires Scene"] = {
152699,
},
["Purple Dark Banish State"] = {
152704,
},
["Wooden Explosion（Smaller）"] = {
152705,
161458,
269565,
},
["遭到攻擊"] = {
152714,
268428,
},
["破壞古羅裝備"] = {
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
["割裂打擊"] = {
152724,
1288485,
1288486,
},
["跳向強化道具"] = {
152725,
},
["Summon Iron Oiler"] = {
152729,
},
["Forcecast Summon Iron Oiler"] = {
152730,
},
["Ride Vehicle (Pacify)"] = {
152731,
},
["磁化虛無"] = {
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
["鋼鐵衝鋒"] = {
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
["人騎合一"] = {
152751,
},
["Powerup Visual - Pitstop - Powermonger Basic"] = {
152756,
},
["武裝的苦工"] = {
152758,
},
["死亡掙扎"] = {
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
["已停用"] = {
152762,
177394,
},
["Powerup Visual - Pitstop - Rocketeer Basic"] = {
152763,
},
["Powerup Visual - Pitstop - Wanderluster Standard"] = {
152764,
},
["薩哈斯鬼魂形態"] = {
152767,
},
["餵食時間"] = {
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
214275,
214305,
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
["古羅彈"] = {
152777,
152778,
},
["打招呼"] = {
152779,
152780,
152892,
307890,
},
["守護者守護"] = {
152782,
},
["召喚塔巴克"] = {
152783,
},
["測量古羅"] = {
152784,
},
["Summon Gronn Rider"] = {
152788,
},
["綁架古羅"] = {
152793,
},
["威勢"] = {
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
161463,
161490,
161491,
161492,
161743,
161754,
169314,
169323,
207467,
207568,
207570,
209975,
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
272141,
272328,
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
298560,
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
333592,
333665,
335405,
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
155805,
156811,
156815,
156874,
},
["虛無漩渦"] = {
316754,
316755,
},
["Free Yrel: Unarmed"] = {
152805,
},
["奴隸管理者歐克莫克"] = {
152807,
153168,
155875,
},
["遺骨幽語"] = {
192557,
274036,
},
["Rescue Talbuk: Interaction Spell"] = {
152820,
},
["Invisible Man Transform"] = {
152821,
207185,
225199,
284366,
},
["圍捕"] = {
152825,
207413,
},
["健忘"] = {
152828,
},
["召喚腐化治療圖騰"] = {
152830,
},
["腐化治療圖騰治療"] = {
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
["Spineling Crevice: 給Rangari D'kaan的鎖鍊"] = {
152857,
},
["Talador Scene - Beach Explosions"] = {
152861,
},
["危險偵測器"] = {
152874,
},
["危險區域"] = {
152875,
275039,
309754,
},
["Jump Forward to Humanoid2 (Get Target)"] = {
152877,
},
["圍捕塔巴克"] = {
152879,
},
["Auto-Detecting Parachute (Grounded)"] = {
152882,
},
["Auto-Detecting Parachute (Check)"] = {
152886,
},
["自動打包滑翔翼"] = {
152887,
},
["Auto-Detecting Parachute (Parent)"] = {
152889,
},
["劍齒人潛行"] = {
152891,
},
["太陽治療"] = {
152893,
},
["Throw Y'kish Potion (JP3)"] = {
152895,
},
["Free Yrel: Force Reaction Controller"] = {
152898,
},
["奴隸偽裝"] = {
152899,
},
["自動打包滑翔翼初始效果"] = {
152901,
},
["Summon Decommissioned Iron Shredder"] = {
152903,
152904,
},
["製作風之飾品"] = {
152906,
},
["轉站更新"] = {
152907,
},
["Auto-Detecting Parachute - Can Use"] = {
152909,
},
["完全群體驅魔"] = {
152910,
},
["Auto-Detecting Parachute - Can Use Cooldown"] = {
152915,
},
["元素增能"] = {
152917,
153990,
},
["Summon Beldos"] = {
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
["熔火之觸"] = {
244072,
244084,
244086,
244095,
249119,
249241,
},
["Reinvoke Powerup"] = {
152942,
},
["套索強化道具"] = {
152943,
315643,
},
["聖化打擊"] = {
163583,
169705,
},
["巨疤烏鴉攻擊"] = {
152956,
},
["You Can Summon Gazlowe's Solution"] = {
152959,
},
["靈魂扭曲"] = {
258689,
259075,
259228,
},
["掉落的殘骸"] = {
152963,
152965,
152966,
152967,
162579,
162580,
162583,
162585,
162590,
202059,
202063,
202066,
202092,
202093,
202094,
251059,
259763,
259765,
259766,
304203,
306526,
306529,
349997,
350008,
365802,
436848,
436849,
452018,
452019,
1297940,
1297942,
1297943,
},
["Explosive Gaseous Nova"] = {
152968,
},
["Explosion Wind Impact"] = {
152969,
},
["緩速"] = {
206826,
212600,
239448,
471052,
1243009,
1282591,
},
["咬噬亂舞"] = {
152971,
},
["獄卒任務：接受"] = {
152977,
},
["You Can't Summon Gazlowe's Solution"] = {
152980,
152981,
},
["破壞者"] = {
152983,
},
["自動火砲就位"] = {
152984,
},
["覆寫"] = {
152985,
251167,
267009,
338480,
431710,
431712,
431797,
461552,
461554,
461564,
461565,
461566,
461567,
461624,
461626,
461627,
1224291,
},
["Explosion Wind Impact + Vertical Plume"] = {
152986,
154943,
},
["最後的儀式"] = {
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
["投擲鬥棍"] = {
153003,
},
["Spellbar Cast Visual"] = {
153004,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit (JP3)"] = {
153017,
},
["落塵如雨"] = {
153019,
288603,
456177,
},
["德萊尼靈魂"] = {
153020,
153021,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 02 (JP3)"] = {
153022,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 03 (JP3)"] = {
153023,
},
["儲存強化道具"] = {
153025,
},
["奧齊頓防衛傀儡"] = {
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
["Target: Maximum Firepower"] = {
153050,
153078,
153081,
153083,
},
["UNUSED RJH"] = {
153054,
153056,
},
["燒殺擄掠"] = {
168593,
168594,
168599,
168603,
},
["破壞牆壁"] = {
153059,
},
["你不夠資格"] = {
153060,
},
["破壞岩石"] = {
153062,
},
["你夠資格"] = {
153063,
},
["Powerup Visual - Jump, Grabbed"] = {
153065,
},
["虛無破壞"] = {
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
["進入香爐"] = {
153076,
},
["林間低語"] = {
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
["透過鏡子"] = {
153088,
},
["Powerup Visual - Drive, Grabbed"] = {
153090,
},
["Trigger Elekk Attacks"] = {
153091,
},
["黑暗之星的呢喃"] = {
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
["戰輪外表"] = {
153105,
},
["旋轉利刃"] = {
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
319689,
324041,
324049,
},
["Morph Last"] = {
153122,
},
["Gronn Theft Autocannon - Clean-uP"] = {
153126,
},
["四方之風"] = {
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
["巴魯姆和梅蘭妮的脫逃行動：召喚梅蘭妮"] = {
153145,
},
["油膩"] = {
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
["黑暗共融"] = {
211722,
213971,
326794,
326802,
326822,
326832,
},
["撤退!"] = {
153157,
},
["Free Yrel: Proving Your Worth - Quest Accept"] = {
153158,
},
["德萊尼發現的物品：接受"] = {
153159,
},
["撕裂之爪"] = {
153161,
153163,
155065,
185715,
186319,
259836,
266505,
286313,
289848,
311811,
374865,
396476,
1258136,
1284583,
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
["燃燒破片"] = {
153175,
153176,
153180,
153181,
153208,
153211,
170804,
},
["碎羽"] = {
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
["召喚阿拉卡賤民"] = {
153190,
170798,
},
["Aura"] = {
172749,
},
["Unshackled: Slave Carrying Rock Master"] = {
153193,
},
["Unshackled: Cancel Slave Carrying Rock"] = {
153194,
},
["監督者"] = {
153195,
154368,
},
["礦脈節點"] = {
153196,
153198,
155079,
},
["監察"] = {
153197,
171420,
},
["秘法領域"] = {
157852,
},
["刃雨"] = {
153200,
153216,
153225,
153236,
153240,
153335,
153369,
153370,
},
["垂直線"] = {
153205,
},
["水平線"] = {
153206,
},
["石毀車飛彈"] = {
153215,
153230,
153242,
153246,
153768,
},
["Abandon Your Vehicle"] = {
153217,
},
["召喚隱形灰塵"] = {
153218,
},
["狠咬"] = {
153226,
160018,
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
["貝爾多斯的勇氣"] = {
153258,
},
["細磨水晶"] = {
153260,
},
["慕菈的祝福"] = {
153261,
},
["拋光水晶"] = {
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
["和諧水晶"] = {
153265,
},
["彈著中心"] = {
153267,
153273,
},
["發掘墓穴"] = {
153275,
},
["一團爛泥"] = {
1251020,
},
["破壞物件"] = {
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
["光明之路"] = {
153278,
},
["開採玄鐵石"] = {
153279,
},
["Free Yrel: Tracking Her Down - Crate Delivered to Killstripe Completed 01"] = {
153283,
},
["伊蘿娜的狡詐"] = {
153284,
},
["獲得蒸汽能量"] = {
153290,
},
["虛無充溢"] = {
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
["暈擊"] = {
153310,
},
["風牆"] = {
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
["鎖鍊拴"] = {
153313,
},
["犧牲之淵"] = {
153353,
153382,
153384,
},
["盜寶哥布林之死"] = {
153317,
},
["掉落硬幣"] = {
153319,
178986,
231012,
274572,
},
["零散硬幣"] = {
153322,
},
["Aggro Trigger"] = {
153325,
167892,
},
["鬥棍重擊"] = {
153331,
},
["虛無守護"] = {
153332,
},
["死亡輪轉"] = {
153336,
153340,
},
["Goo Flow State Purple"] = {
153338,
},
["鐵錘"] = {
153341,
},
["鐵火槍"] = {
153342,
},
["Free Yrel: PC Chain to Ok'mok"] = {
153345,
},
["取消降落傘"] = {
153347,
339157,
},
["和諧能量"] = {
153348,
153349,
},
["Free Yrel: Tracking Her Down - Quest Abandon"] = {
153350,
},
["召喚掃帚"] = {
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
["伊芮爾"] = {
153377,
154197,
},
["召喚進擊蜈蚣"] = {
153378,
},
["召喚伊芮爾"] = {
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
["詭異赤紅能量"] = {
153383,
153388,
},
["競賽材料"] = {
153385,
153387,
},
["Summon Ostrich Attack (Jp3)"] = {
153390,
},
["火焰帷幕"] = {
153396,
153400,
213449,
213450,
},
["跳向危險"] = {
153397,
},
["Transition"] = {
153399,
},
["Debug - Garrison - Create Townie, Female"] = {
153402,
},
["Timer"] = {
153405,
468673,
},
["Free Yrel: Tracking Her Down - Cancel PC Chain to Ok'mok"] = {
153408,
},
["炸彈計時器"] = {
153409,
1299973,
},
["防護暗影結界"] = {
153415,
177763,
301676,
},
["清空蒸汽能量"] = {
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
["沐聖之地"] = {
387479,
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
["地城通關"] = {
153483,
},
["Cosmetic Soul Missiles 02"] = {
153484,
},
["惡臭吐息"] = {
1308862,
},
["重新取回靈魂"] = {
153486,
153487,
154921,
154925,
},
["熔岩噴射器背包"] = {
153490,
},
["奴隸的骷髏鑰匙"] = {
153491,
},
["誓死報仇"] = {
153492,
},
["Mirror Image"] = {
153493,
},
["邪惡暴擊"] = {
153499,
},
["魔化池"] = {
153500,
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
["Remove Reagents"] = {
153502,
},
["召喚觸怒機器人"] = {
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
["製造太陽飾品"] = {
153521,
},
["製造颶風飾品"] = {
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
["凌波微步"] = {
153592,
387254,
387256,
},
["彗星風暴"] = {
216337,
287330,
320774,
321951,
326670,
329877,
329879,
},
["雷霆潰擊"] = {
153599,
187030,
211083,
},
["被德坎標記"] = {
153601,
},
["召喚鋼鐵騎士"] = {
153603,
},
["Wind Ramp A"] = {
153622,
},
["跳躍衝鋒"] = {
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
323139,
323140,
323141,
331506,
346786,
459464,
1213925,
1213926,
1254111,
},
["鋼鐵之箭"] = {
153642,
166996,
169414,
},
["治療冬蜂之毒"] = {
153669,
154882,
154884,
154887,
},
["岩石風暴"] = {
153670,
153671,
153672,
153708,
153720,
269706,
},
["撼地"] = {
153673,
265709,
},
["火箭俠"] = {
153675,
179252,
},
["Spellbar - Powermonger, Tallstrider"] = {
153676,
},
["安靜自殺（秘法）"] = {
153678,
},
["大地碾壓"] = {
153679,
153732,
153735,
167246,
167514,
},
["Send Trigger"] = {
153683,
234064,
},
["Soul Missile Visual"] = {
153684,
},
["亡域瀝青"] = {
153690,
},
["雷殞之地古羅鎖鍊（左手）"] = {
153695,
},
["雷殞之地古羅鎖鍊（右手）"] = {
153696,
},
["Copy Weapon (No Threat)"] = {
153698,
},
["雷殞之地古羅掙扎"] = {
153700,
},
["Harpooned"] = {
153701,
259821,
},
["Boulder Cosmetic"] = {
153704,
},
["Permanent Feign Death (Drowned Anim Kit)"] = {
153706,
231580,
},
["Shadowmoon - MRN Test"] = {
153711,
},
["雷殞之地古羅逃脫"] = {
153712,
},
["真愛之光"] = {
153715,
},
["競速陸行鳥"] = {
153722,
179283,
179750,
},
["魔化火光"] = {
153725,
195745,
},
["魔化火花週期性生成"] = {
153727,
},
["Gronn Theft Autocannon: Maintain Draka Summons"] = {
153728,
},
["苦痛扳手"] = {
153730,
},
["Cosmetic Throw"] = {
153734,
},
["長矛打擊"] = {
153737,
},
["雇農的低泣"] = {
153738,
154520,
},
["逃亡的難民"] = {
153740,
153744,
154525,
},
["脈動電池"] = {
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
["震盪暴擊"] = {
153748,
},
["Racer, Basic"] = {
153756,
},
["Attack Warning"] = {
153758,
},
["船塢"] = {
153760,
},
["阿古斯之爪"] = {
153762,
153764,
},
["Summon Karmaan"] = {
153763,
},
["Summon Bunny"] = {
153766,
158465,
159082,
247290,
295023,
344206,
},
["黑石爐缸"] = {
153771,
},
["衝鋒打擊"] = {
153774,
188269,
},
["入魔"] = {
153775,
153777,
164127,
164128,
},
["摩克里克炸彈"] = {
153776,
},
["振奮旌旗"] = {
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
["護甲穿透"] = {
153795,
167615,
},
["召喚太陽閃焰"] = {
153810,
},
["黏性手榴彈"] = {
153833,
153886,
153889,
153891,
},
["製造阿薩斯之淚"] = {
153840,
},
["Debug - Garrison - Create Townie, Male"] = {
153893,
},
["Debug - Garrison - Create Townie, Spread, Male"] = {
153894,
},
["裂空順劈斬"] = {
153897,
167815,
272273,
341827,
341833,
412505,
},
["召喚蘇珊娜"] = {
153900,
153951,
},
["研磨生命之蘭"] = {
153901,
},
["生命之蘭"] = {
153902,
},
["旋曲刀"] = {
153905,
153907,
261476,
261478,
261480,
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
["刺激"] = {
153923,
327346,
327452,
333322,
472291,
1214164,
},
["給予德萊尼武器"] = {
153925,
},
["Debug - Garrison - Create Object, Signpost"] = {
153927,
},
["加入河獸之心"] = {
153928,
},
["已加入心臟"] = {
153930,
},
["加入孢子蝙蝠毒液"] = {
153932,
},
["已加入毒液"] = {
153933,
},
["加入毒藤藻葉"] = {
153934,
},
["已加入藻葉"] = {
153935,
},
["破片風暴"] = {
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
["扔下去"] = {
153954,
153955,
156789,
165845,
1253998,
},
["給予武器物品"] = {
153956,
},
["選擇藻葉"] = {
153957,
},
["授粉"] = {
327334,
367181,
},
["選擇毒液"] = {
153959,
},
["選擇草藥"] = {
153960,
},
["Save Wolf Home: Cosmetic Combat Attack Slam"] = {
153966,
},
["選擇心臟"] = {
153969,
},
["加入月光草"] = {
153970,
},
["Teleport to 5"] = {
153972,
},
["已加入草藥"] = {
153973,
},
["Debug - Garrison - Create Townie, Blacksmith"] = {
153976,
},
["眾魂之杖"] = {
153978,
154038,
155848,
},
["Debug - Garrison - Create Object, Blacksmith, Anvil"] = {
153979,
},
["燃夷砲彈"] = {
172802,
},
["魂飛魄散"] = {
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
180738,
180948,
190891,
195316,
197904,
199289,
200206,
201232,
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
},
["碎骨打擊"] = {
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
["Fade to Black"] = {
154008,
},
["黑石狂犬病"] = {
154017,
},
["無處可逃"] = {
154021,
154022,
154024,
167492,
167497,
167498,
167499,
279720,
305128,
311326,
311327,
315930,
315931,
316437,
318458,
321432,
407343,
407347,
411784,
451204,
470337,
1293941,
},
["血淋淋的肉排"] = {
154023,
},
["被絞死"] = {
154026,
},
["防禦者"] = {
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
["狂亂爪擊"] = {
154039,
154041,
},
["呼叫塞林‧暗砧"] = {
154040,
},
["Teleport to 3"] = {
154046,
},
["Teleport to 9"] = {
154048,
},
["賢者"] = {
154053,
154056,
},
["Shadow Skeleton Giant Aura"] = {
154054,
},
["護盾"] = {
154055,
158641,
168264,
169075,
246246,
365639,
366548,
371128,
397574,
1217239,
1224055,
1224306,
},
["傳送邏輯"] = {
154057,
},
["Debug - Garrison - Create Object, Blacksmith, Forge"] = {
154061,
},
["Debug - Garrison - Create Object, Blacksmith, Trough"] = {
154062,
},
["Shadow Skeleton Giant Death Aura"] = {
154076,
},
["全像儀化"] = {
154084,
154806,
155059,
167131,
179375,
449225,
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
["獵槍轟擊"] = {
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
["Save Wolf Home: Trokar Slain Step Complete 01"] = {
154098,
},
["Save Wolf Home: Trokar Slain Step Complete 02"] = {
154099,
},
["Blackrock Crucibles and Their Uses"] = {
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
["召喚黑石元素"] = {
154106,
},
["The Farseer: Warleader Gargrak Slain Step Complete 01"] = {
154107,
},
["The Farseer: Warleader Gargrak Slain Step Complete 02"] = {
154108,
},
["熾熱潰擊"] = {
154110,
154113,
154115,
},
["召喚蒼白獸人"] = {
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
["鋼鐵彈幕"] = {
154145,
154154,
167856,
167857,
169311,
169312,
},
["脫逃按鈕"] = {
154148,
},
["召喚羅克納"] = {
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
169324,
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
["意念"] = {
154172,
157953,
},
["成熟的卡里瑞"] = {
154180,
},
["強化戰禽"] = {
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
328566,
329994,
1271428,
},
["Debug - Garrison - Job - Infirmary - cot, Heal"] = {
154189,
},
["戰鬥的號角警戒哨衛"] = {
154190,
},
["Spotlight Visual"] = {
154198,
},
["取消旌旗召喚"] = {
154199,
},
["潮汐暴擊"] = {
154202,
154207,
154208,
154210,
154212,
259376,
},
["召喚雷蹄"] = {
154204,
},
["召喚蘿卡"] = {
154205,
},
["哨衛 - 死亡"] = {
154209,
},
["Pale Cave: Maintain Summon - Roka Guardian"] = {
154211,
},
["閒置哨衛"] = {
154213,
},
["戰鬥的號角警戒"] = {
154215,
},
["太陽治療新星"] = {
154216,
},
["回覆蘿卡"] = {
154220,
},
["不受監督"] = {
154225,
},
["Rune Glow"] = {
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
["薩滿石：野狼祝福"] = {
154253,
154274,
},
["野狼祝福"] = {
154255,
154256,
},
["Debug - Garrison - Dowse At Trough"] = {
154258,
},
["薩滿石：野狼之魂"] = {
154259,
154275,
155347,
},
["輻光之怒"] = {
155525,
},
["失控能量之魂"] = {
154265,
},
["Summon Spirits Effect"] = {
154272,
},
["乘騎根鬚"] = {
154278,
},
["耐祖奧的儀式"] = {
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
["莫德雷斯鏈條光環"] = {
154287,
},
["Debug - Garrison - Create Object, Infirmary, Crate"] = {
154289,
},
["吃得很飽"] = {
154295,
},
["干擾導管"] = {
154296,
},
["耐祖奧結尾天體盒"] = {
154297,
},
["Totally Generic Chains"] = {
154298,
},
["自殺，總是會自殺"] = {
154299,
},
["Debug - Garrison - Create Object, Infirmary, Cloth Bolt"] = {
154300,
},
["密封導體"] = {
154302,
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
["污濁吐息"] = {
154379,
},
["劇喘之顎"] = {
154312,
},
["猛擊之顱"] = {
154313,
},
["Heaving Craw"] = {
154314,
},
["Debug - Garrison - Create Object, Infirmary, IV"] = {
154316,
},
["再生中"] = {
154317,
154398,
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
["播放耐祖奧儀式"] = {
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
["凋零液珠"] = {
154384,
},
["召喚卡度斯"] = {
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
},
["Debug - Garrison - Push Advert - Dehydrate (NOT WORKING. NEEDS UNIQUE SCRIPT)"] = {
154348,
},
["Venomshade Copy Damage Aura"] = {
154349,
},
["死亡預兆"] = {
154350,
154351,
154352,
177691,
},
["心靈恐懼"] = {
154354,
287828,
},
["100%治療乘客"] = {
154358,
},
["使用藥水"] = {
154361,
272656,
},
["Moving Target: Summon Iron Wolf"] = {
154378,
},
["召喚赫瑪"] = {
154380,
},
["騎乘岩蹄"] = {
154385,
},
["強制施法"] = {
154387,
},
["虛無彈幕"] = {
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
["召喚赫瑪和卡度斯"] = {
154401,
154402,
},
["Give Item - Ritual Remains"] = {
154407,
},
["溼熱"] = {
154409,
},
["Lokra's Axe Throw"] = {
154411,
},
["Iron Wolf Spear Toss"] = {
154412,
},
["刺中"] = {
154413,
353868,
404847,
},
["鋼鐵之刃"] = {
154417,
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
["那魯的懲戒"] = {
154430,
},
["Debug - Garrison - Create Object, Bench"] = {
154432,
},
["召喚疤翼"] = {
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
["碎片新星"] = {
154448,
},
["縛魂者"] = {
154452,
154789,
},
["Summon Controller"] = {
154454,
},
["Child of Fury - Credit"] = {
154456,
},
["腺體超載"] = {
154473,
},
["先祖治療波"] = {
154461,
},
["祭儀骸骨"] = {
154671,
},
["Debug - Garrison - Create Townie, cat"] = {
154463,
},
["Debug - Garrison - Spellbar - NPCs 2"] = {
154464,
},
["Eject from Boarmother"] = {
154466,
},
["Summon Adds"] = {
154467,
},
["Permanent Feign Death (Flies)"] = {
154470,
235678,
},
["水晶之光"] = {
154492,
},
["給予武器"] = {
154475,
154485,
267503,
267577,
329920,
},
["召喚贊克利‧腐蝕之拳"] = {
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
["穿刺之角"] = {
154489,
},
["勇猛"] = {
154493,
},
["Spawn Ghosts Visual"] = {
154494,
},
["靈魂井"] = {
154507,
154509,
154510,
308427,
335542,
},
["溫暖"] = {
154511,
154513,
398118,
398849,
1295528,
},
["Soul Well Summon"] = {
154512,
},
["蘑菇"] = {
154515,
154517,
154595,
1222409,
1327493,
1327496,
1327497,
},
["吸血蘑菇"] = {
154519,
},
["Debug - Garrison - Create Townie, Guard"] = {
154539,
},
["工作，工作"] = {
154542,
},
["恐懼尖嚎"] = {
154543,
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
["叢彈射擊"] = {
154556,
155264,
162711,
},
["Summon Client-Side Scene: Orc Boat to Wor'gol"] = {
154558,
},
["蘑菇成長"] = {
154560,
154561,
174532,
174533,
174534,
178951,
223581,
},
["Weezer Ability Timer"] = {
154564,
},
["破除防禦"] = {
154568,
154585,
154589,
154596,
154597,
154598,
},
["爆炸蘑菇"] = {
163777,
163784,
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
["Cancel Summon Thrall, Drek'thar, Wise-ear"] = {
154587,
},
["Debug - Garrison - Spellbar - Adverts"] = {
154590,
},
["基爾羅格傳送門"] = {
154591,
},
["Piece of Cake Abandon Aura"] = {
154593,
},
["由富致貧"] = {
154599,
},
["充能週期"] = {
154607,
},
["Summon Vehicle"] = {
154609,
283563,
},
["Summon Illona Vehicle"] = {
154610,
},
["生化孢子"] = {
154611,
},
["蘑菇的秘密"] = {
154614,
},
["Drek'Thar Summon Stopper Aura"] = {
154619,
},
["General Trigger 21 (Target Self and Summons)"] = {
154620,
},
["孢子遍地"] = {
154621,
},
["Ping Leafreader"] = {
154622,
},
["拋出機械零件"] = {
154624,
},
["Debug - Garrison - Align Facing with Closest Garrison Bunny"] = {
154627,
},
["吞食孢子"] = {
154629,
},
["孢子滿載"] = {
154630,
},
["大力揮動"] = {
154632,
},
["Permanent Feign Death (Stun, Untrackable)"] = {
154633,
},
["Play Scene: Ga'nar Arrives at Beach"] = {
154634,
},
["召喚聰明耳"] = {
154637,
154638,
},
["SmeltCraft場景"] = {
154640,
},
["召喚鋼鐵援軍"] = {
154643,
154644,
},
["Summon Iron Reinforcements"] = {
154645,
},
["Debug - Garrison - Populate, Increase"] = {
154649,
},
["Summon Drek'Thar, Thrall"] = {
154650,
},
["召喚德雷克塔爾"] = {
154652,
165179,
172904,
},
["Debug - Garrison - Population, Remove People"] = {
154653,
},
["SmeltCraft - Ping"] = {
154654,
},
["啟動砲塔"] = {
154659,
165401,
},
["黑暗預言"] = {
154660,
154687,
154689,
154690,
154691,
154692,
154716,
},
["安置地雷"] = {
154664,
},
["Summon Caravan"] = {
154666,
},
["Summon Durotan and Thrall"] = {
154673,
},
["召喚鬼鐵庫藏"] = {
154675,
},
["召喚延齡礦床"] = {
154676,
},
["召喚活化鋼礦床"] = {
154677,
},
["Dust Cosmetic"] = {
154678,
},
["尾仔"] = {
154685,
},
["黑石塔事件"] = {
154686,
},
["Debug - Garrison - Noodle Cart"] = {
154688,
},
["Debug - Garrison - Create Bunny, Noodle Cart"] = {
154693,
},
["Scene Complete"] = {
154695,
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
["武裝"] = {
154722,
179670,
192444,
196769,
257068,
262327,
263052,
263053,
265491,
267489,
278786,
350079,
},
["Debug - Garrison - Push Advert to Self - Vendor"] = {
154726,
},
["看守者之錘"] = {
154729,
154730,
154738,
154740,
154741,
},
["Debug - Garrison - Cooking Noodle Cart - Tier 3 - 10p Spawn"] = {
154732,
},
["毀滅儀式"] = {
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
["秘法敏銳"] = {
154742,
},
["大地搥擊"] = {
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
["Ghost Visual"] = {
154755,
},
["Emote"] = {
154756,
},
["Debug - Garrison - Cloud of Indigestion"] = {
154759,
},
["霜狼靈魂"] = {
154760,
},
["虛弱免疫系統"] = {
154761,
},
["召喚遠古靈魂"] = {
154763,
},
["召喚遠古幽魂"] = {
154766,
154768,
},
["讓峽谷崩毀"] = {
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
["賈格哈里之盾"] = {
154782,
},
["Debug - Garrison - Smelting"] = {
154786,
},
["拿取Plunge"] = {
154787,
},
["對故障安全性免疫"] = {
154788,
},
["靈魂波"] = {
154794,
1305638,
},
["賈格哈里的護符"] = {
154791,
154792,
},
["縛魂"] = {
307786,
},
["Stealth Animation"] = {
154795,
},
["Kill Credit - Gorgrond - Forgotten Caves - Invite Greblin - Kill Credit (JP3)"] = {
154804,
},
["騎乘藤蔓"] = {
154812,
},
["召喚冰霜蓮"] = {
154816,
},
["孢子炸彈"] = {
154824,
154825,
154826,
231456,
231463,
231465,
231466,
},
["治療蔓藤"] = {
154829,
154830,
},
["Gol'kosh Cosmetic Sustain Aura"] = {
154832,
},
["拋出護符"] = {
154833,
},
["分裂靈魂"] = {
154834,
},
["鼠黨"] = {
230240,
270208,
},
["虛無靜滯"] = {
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
["召喚屍體"] = {
154862,
155461,
259040,
347053,
356282,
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
["檢查金庫"] = {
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
["使用解毒劑"] = {
154888,
1256543,
1256557,
},
["重新校準鎖定目標機械裝置"] = {
154886,
},
["Debug - Garrison - Create Object, Tombstone"] = {
154893,
},
["安全協定"] = {
366278,
},
["Summon Velen"] = {
154895,
155892,
155906,
155915,
158760,
},
["野豬之母庫瑞特"] = {
154897,
},
["封印導管"] = {
154900,
154901,
},
["Debug - Garrison - Create Object, Look at Me Object"] = {
154902,
},
["阿古斯全像儀"] = {
154903,
},
["Fury of Frostfire: Summon Conversation Stalker"] = {
154905,
},
["召喚基爾加丹專家"] = {
154908,
},
["召喚費倫專家"] = {
154909,
},
["召喚那魯專家"] = {
154910,
},
["召喚Crash專家"] = {
154911,
},
["召喚阿古斯專家"] = {
154912,
},
["格納爾之怒"] = {
154913,
},
["熔岩斬擊"] = {
154914,
154915,
},
["建造防禦稜石"] = {
154917,
154918,
},
["靈魂光環"] = {
154920,
181260,
203950,
267881,
351471,
},
["生命契約"] = {
154923,
154924,
159308,
159309,
159353,
},
["召喚生命契約魔寵"] = {
154926,
},
["生命契約：獻祭"] = {
154927,
159310,
},
["黑暗騷動"] = {
154929,
154930,
},
["熔岩灼流"] = {
155852,
155890,
},
["Play Scene"] = {
154933,
155901,
156867,
157598,
157747,
158199,
158286,
158380,
159352,
161758,
161759,
161760,
161762,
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
311007,
316684,
325363,
326252,
357162,
357292,
},
["Debug - Garrison - Populate, Plateau - Infirmary"] = {
154939,
},
["Debug - Garrison - Populate, Plateau - Blacksmith"] = {
154940,
},
["玩「月光柱」活動"] = {
154941,
},
["跑進"] = {
154944,
},
["Apply Area Trigger"] = {
154945,
208879,
},
["無魂者"] = {
154947,
},
["釘倒在地"] = {
154951,
154956,
154960,
155365,
155376,
210394,
210395,
210396,
210400,
210416,
210426,
210444,
210700,
210704,
},
["Debug - Garrison - Create Object, Event - Danger - Hide"] = {
154957,
},
["靈魂旋風"] = {
154967,
154973,
},
["Attack Me Cue"] = {
154969,
156402,
},
["Attack Me Periodic Aura"] = {
154970,
156403,
},
["Soul Recovery"] = {
154972,
},
["呼叫獸群"] = {
154975,
155668,
239669,
239671,
356386,
356387,
356388,
395265,
395288,
},
["Debug - Garrison - Event - Danger - Headless Horseman"] = {
154977,
},
["Ner'zhul's Ritual"] = {
154985,
154995,
},
["煉獄吐息"] = {
154988,
},
["侵噬之火"] = {
154996,
155025,
155029,
},
["召喚Ormus"] = {
155001,
},
["召喚救贖戰馬"] = {
155002,
},
["Skull Eater Cosmetic"] = {
155021,
},
[" 奴役鎖鍊"] = {
155024,
},
["巨怪之爪"] = {
155032,
},
["巨怪掃擊"] = {
155033,
283091,
},
["Frostfire Finale Scenario - Attack Boss"] = {
155034,
},
["召喚Orac"] = {
155035,
},
["開鎖箱子"] = {
356265,
},
["強化之力"] = {
155040,
158012,
},
["競技場大師的戰爭號角"] = {
155043,
},
["Debug - Garrison - Push Advert to Self - Infirmary Cot"] = {
155044,
},
["召喚小霜狼"] = {
155045,
},
["Interact Spell"] = {
155046,
},
["Cosmetic - Arakkoa Scout Carrying Frostwind Rock A01"] = {
155048,
},
["鬥士衝鋒"] = {
155054,
},
["碎裂撕扯"] = {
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
["血腥爆炸前方"] = {
155063,
},
["復燃"] = {
253101,
253193,
},
["互動法術"] = {
155071,
},
["Garrison Owner"] = {
155075,
},
["魔地裂痕"] = {
155076,
228656,
228657,
},
["極限打擊"] = {
155077,
155078,
},
["召喚冰蜘蛛"] = {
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
["德拉諾巨蚌"] = {
155089,
},
["Summon Shivertail's Mother"] = {
155090,
},
["Summon Found Pup 001"] = {
155091,
},
["初始之刃"] = {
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
["古羅之怒"] = {
155097,
155099,
},
["釋放"] = {
155103,
159378,
178389,
181547,
182682,
188455,
188462,
189457,
190979,
192217,
192387,
192493,
194321,
195039,
202595,
207930,
212117,
222387,
222693,
230905,
231196,
233758,
233792,
234025,
236723,
245621,
247890,
251546,
251744,
252674,
252830,
253096,
254869,
254972,
254991,
255889,
256330,
257991,
258632,
258654,
260624,
261753,
262085,
263850,
264017,
264831,
265373,
272117,
272857,
276750,
285718,
285868,
289185,
289188,
291308,
294518,
297416,
300656,
302375,
302472,
302489,
315595,
319761,
323953,
323993,
324053,
324056,
324060,
327913,
327914,
330821,
332317,
334079,
336250,
342127,
342826,
344391,
345965,
347724,
348919,
352607,
354178,
360445,
362196,
369194,
369389,
369390,
369440,
369914,
370089,
370488,
371064,
372301,
374541,
374581,
374888,
374951,
375292,
376242,
385177,
386807,
400409,
430809,
433001,
433596,
440460,
445796,
449497,
457538,
461070,
463247,
463248,
468614,
470913,
473832,
474643,
474646,
1222952,
1225692,
1234215,
1235167,
1254397,
1257538,
1259357,
1272843,
1280243,
1287193,
1288072,
1313207,
},
["召喚Rok'nar"] = {
155104,
},
["虛空之盾"] = {
155110,
155113,
156729,
},
["鐮刀掃擊"] = {
155115,
233426,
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
["拯救瓦倫兔"] = {
155122,
},
["救出或殺死受驚嚇的瓦倫兔"] = {
155124,
},
["攀繩光環"] = {
155125,
},
["登山繩"] = {
155126,
},
["囚禁鎖鍊"] = {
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
["<池中小馬>"] = {
155142,
},
["Debug - Garrison - Target Stays in Place, 5 seconds"] = {
155143,
},
["Rafting Visual (Pool Pony)"] = {
155144,
},
["能量滿載"] = {
155147,
428064,
},
["引火"] = {
155148,
1254194,
},
["熱能虛空"] = {
155149,
1247729,
},
["Debug - Garrison - Face You if Not Sitting"] = {
155151,
},
["採花者的標記"] = {
155154,
},
["未上鎖的幼龍牢籠"] = {
155155,
},
["Summon Named Frostwolf 001"] = {
155156,
},
["Update Phases/Remove Spirit World Debuff"] = {
155162,
},
["Update Phases"] = {
155164,
284644,
295441,
295442,
296611,
308985,
308987,
370256,
},
["反應大地之盾"] = {
155171,
155173,
156966,
},
["鼓風"] = {
155180,
155181,
},
["偵測隱形與潛行"] = {
155183,
312398,
363794,
371325,
372149,
412892,
1223119,
1239985,
},
["Cosmetic (Dead)"] = {
155184,
},
["牽制"] = {
155185,
155265,
155266,
155267,
224182,
1231675,
},
["野蠻嚎叫"] = {
155198,
155208,
},
["鎮壓裝置"] = {
155203,
},
["不受拘束的元龍"] = {
155205,
},
["破膽潰擊"] = {
155206,
},
["Remove Invisibility"] = {
155210,
},
["召喚黑暗融合體"] = {
155212,
155227,
},
["Suicide (No Log, Wood Burst)"] = {
155214,
},
["不諧之種"] = {
155219,
},
["孤狼"] = {
155228,
164273,
295390,
},
["崩擊掌"] = {
155230,
},
["已消除腐化"] = {
155231,
155232,
},
["靈魂暴雨"] = {
155234,
155258,
155293,
155303,
},
["Play Client-Side Scene: Flowerpicker Homage"] = {
155237,
},
["鍛火"] = {
155240,
},
["左撞錘"] = {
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
["右撞錘"] = {
155255,
},
["召喚瑞卡拉"] = {
155257,
},
["Attacking While Invisible"] = {
155262,
},
["復仇之斧"] = {
155279,
155292,
},
["熔爐之心"] = {
155288,
},
["震地擊"] = {
257747,
},
["搥地猛擊"] = {
155299,
155300,
158631,
175765,
266998,
304202,
},
["Kaz Visuals"] = {
155302,
},
["燒焦的屍體"] = {
155304,
},
["Award Loot - PvP - Battleground - Winner - Gold"] = {
155306,
},
["Award Loot - PvP - Battleground - Loser - Bronze"] = {
155307,
},
["放置爆破彈藥"] = {
155308,
},
["召喚卡茲"] = {
155309,
},
["薩滿石：火焰之觸"] = {
155313,
155315,
},
["NLC Aura Test"] = {
155316,
},
["火焰之觸"] = {
346121,
357392,
370176,
453699,
},
["所向披靡"] = {
155320,
155321,
155823,
173538,
},
["石化猛擊"] = {
155798,
},
["Rubble Open Visual"] = {
155324,
},
["薩滿石：寒冰之觸"] = {
155333,
155334,
},
["巨魔韌性"] = {
155337,
},
["狂風之怒"] = {
155339,
},
["Shamanstone: Buffeting Galefury"] = {
155343,
},
["薩滿石：狂風之怒"] = {
155344,
},
["薩滿石：巨魔之韌"] = {
155345,
155346,
},
["發現野狼祝福"] = {
155348,
},
["發現野狼之魂"] = {
155351,
},
["發現狂風之怒"] = {
155352,
},
["Ogrish Fortitude Discovered"] = {
155353,
},
["Touched by Fire Discovered"] = {
155354,
},
["Touched by Ice Discovered"] = {
155355,
},
["Draenei Mine Cave-In Dustfall"] = {
155359,
},
["投擲肥料"] = {
155372,
},
["風箱"] = {
155373,
},
["Talador 6.x: JLR - Side Quest - Jorune Mine - Intro Sequence Flag Quest"] = {
155374,
},
["德坎的獵人標記"] = {
155386,
},
["德拉諾敏捷精煉藥劑"] = {
155396,
},
["卡克思坦摔"] = {
155417,
},
["Follow The Tracks: Area Trigger Dummy to D'kaan"] = {
155420,
},
["面對隨機非坦克"] = {
155423,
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
["投擲炸藥桶"] = {
155437,
156282,
},
["握著炸藥桶"] = {
155438,
},
["鋼鐵船艦"] = {
155439,
},
["逼近的救生艙"] = {
155440,
160773,
165666,
179581,
},
["葉影"] = {
155446,
164676,
},
["Summon Fires"] = {
155453,
},
["高山狂怒"] = {
155454,
155456,
155457,
},
["野狼之速"] = {
155458,
155565,
},
["萊拉克之魂"] = {
155459,
},
["伊萊克之怒"] = {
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
["Sawpeggio OLD"] = {
155478,
155479,
155483,
},
["Ride Dethroller - Teleport"] = {
155481,
},
["搭乘死亡輪車"] = {
155482,
},
["升天鋸刃"] = {
155490,
155491,
},
["奧格林展覽會"] = {
155495,
},
["Give 99 Mana"] = {
155496,
},
["極炙破片"] = {
155497,
},
["回春藥水"] = {
188938,
},
["碎肋者"] = {
155510,
},
["虐骨者"] = {
155513,
},
["Generic - 2H Melee Instakill"] = {
155516,
},
["斷脊者"] = {
155518,
155519,
156113,
156130,
156144,
156163,
},
["攻擊奧格林"] = {
155533,
},
["怒氣恢復"] = {
155534,
173204,
},
["The Iron Front: Flavor Area Trigger Summon Iron Front Survivor"] = {
155535,
},
["Generic - Timer Aura - 2 Seconds"] = {
155536,
},
["震地暴怒"] = {
155539,
240928,
240948,
240951,
1240286,
},
["Vindicator Maraad: Dummy Attack w/Knockback"] = {
155544,
},
["黑暗聚化體"] = {
155545,
},
["Iron Horde Raider: Maraad's Attackers Attack"] = {
155546,
},
["可緹雅的強化護甲"] = {
155551,
},
["防止騷擾"] = {
155552,
},
["關閉鋼鐵伐木機"] = {
155553,
},
["Clickable Box"] = {
155554,
},
["奧格林戰鬥階段"] = {
155559,
},
["奧格林之鏈"] = {
155560,
},
["Failure Aura"] = {
155562,
},
["Bastion Rise: Client-Side Incoming Event to Maraad"] = {
155566,
},
["召喚燼狼"] = {
155570,
155776,
},
["跳出熔岩"] = {
155571,
},
["Yrel Attack"] = {
155573,
},
["亞瑞爾光環"] = {
155574,
},
["伊露恩的守護者"] = {
155578,
213680,
},
["月之鼓舞"] = {
155580,
155627,
},
["虛無之奴"] = {
155591,
},
["The Ascent - Clean up (self)"] = {
155602,
},
["Face Random Non-Tank"] = {
155603,
},
["注入烈焰"] = {
155604,
155650,
1293971,
1298489,
},
["Flame Vault - Effects"] = {
155608,
},
["Cosmetic Lava"] = {
155609,
},
["熾烈之怒"] = {
155620,
232743,
307799,
427341,
458692,
460278,
},
["激怒"] = {
155628,
155633,
348022,
},
["Cosmetic - Camouflage State"] = {
155632,
},
["烈焰不滅"] = {
155634,
155635,
},
["憤怒狼靈"] = {
155636,
},
["摧毀障礙"] = {
155637,
},
["Cosmetic Explosion"] = {
155638,
},
["Abandon Quest"] = {
155639,
155642,
155660,
156518,
159154,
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
["伊萊克蒼蠅"] = {
155645,
},
["NPC Reaction"] = {
155647,
},
["鼓舞士氣"] = {
155649,
155695,
155842,
155844,
155845,
},
["穿戴中"] = {
155652,
},
["鼓舞怒氣"] = {
155654,
},
["Red CTF Flag Visual"] = {
155655,
},
["高山之怒"] = {
155656,
},
["隱匿面容"] = {
155658,
155678,
},
["解放釋奴"] = {
155666,
},
["Debug - Garrison - Create Object, Wanted Poster"] = {
155667,
},
["毀滅懲擊"] = {
155673,
169158,
280155,
},
["萌芽生長"] = {
155675,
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
["死劫難逃"] = {
155677,
},
["粉碎咆哮"] = {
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
["Ping"] = {
155683,
187018,
190305,
190320,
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
199487,
199893,
199908,
199964,
200231,
201306,
201388,
203290,
206791,
209369,
210090,
210190,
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
240182,
244344,
244744,
244870,
245511,
245901,
246847,
247449,
248027,
250045,
250046,
250935,
250936,
251209,
251489,
251507,
252292,
253958,
254085,
254141,
254368,
254553,
254555,
254698,
255699,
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
311602,
311652,
311656,
311661,
311664,
311666,
311667,
311668,
315064,
318411,
318412,
318414,
318415,
318416,
318417,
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
336466,
343586,
343587,
343639,
360234,
360238,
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
["Iron Star Area Trigger"] = {
155693,
},
["Launch Talador Iron Horde Finale Scenario"] = {
155696,
},
["鎖住奧格林"] = {
155698,
},
["落地生根"] = {
155699,
},
["彈射之刃"] = {
155705,
155711,
189200,
189216,
333861,
},
["We Need Three Things: Black Powder Trail - Scene Aura"] = {
155717,
},
["離開列車"] = {
155719,
156164,
163827,
},
["玄鐵颶風"] = {
155720,
155721,
155728,
166149,
},
["熔岩之核"] = {
155723,
},
["生擒奧格林"] = {
155724,
},
["Tuurem Explosion (Flag Quest)"] = {
155725,
},
["Play Client-Side Scene: Tuurem Explosion"] = {
155726,
},
["熔核跳躍"] = {
155732,
},
["熔渣之池"] = {
155738,
163532,
},
["充能頂尖水晶"] = {
155744,
},
["General Trigger 45 (Target Self and Summons)"] = {
155749,
},
["Cancel Summon Functional Iron Shredder"] = {
155750,
},
["原始熔岩"] = {
155754,
},
["頂尖充能"] = {
155755,
},
["Khadgar and Durotan Conversation"] = {
155761,
},
["Give 49 Mana"] = {
155770,
},
["製造鎮壓裝置"] = {
155771,
},
["Debug - Garrison - NPC Takes Break - Current Target"] = {
155775,
},
["黑暗深淵"] = {
155779,
230274,
240274,
},
["Debug - Garrison - NPC Takes Break - Self Target"] = {
155780,
},
["精通：自然守護者"] = {
155783,
159195,
},
["Self Destruction: Trigger Scene Advance"] = {
155787,
},
["刀刃突進"] = {
155794,
155830,
155840,
155841,
155843,
160796,
173878,
},
["召喚熔渣裂片"] = {
155799,
155800,
},
["Debug - Garrison - Push Need - 1-Shot, Despawn"] = {
155801,
},
["Debug - Garrison - Push Need - 1-Shot, Comfort"] = {
155806,
},
["召喚卡杜茲"] = {
155808,
},
["開始資料分析"] = {
155811,
},
["Transition: Kaz leaving Stonemaul"] = {
155812,
},
["見證折磨"] = {
155813,
},
["鋼鐵徵兵"] = {
155817,
},
["灼燒烈焰"] = {
161823,
229985,
},
["飢餓慾望"] = {
155819,
165127,
},
["假人消耗黑石咒語"] = {
155822,
},
["搖搖欲墜"] = {
155826,
162276,
439328,
441711,
},
["針刺毛皮"] = {
362723,
362725,
},
["火焰受害者"] = {
155839,
},
["放逐薩瑪菈"] = {
155846,
},
["召喚凱瑞許"] = {
155851,
},
["Cosmetic - Shadow Fissure"] = {
155854,
},
["熱度提高"] = {
155855,
},
["製造黑石礦"] = {
155856,
155857,
155859,
},
["蹂躪旋風"] = {
155865,
206851,
},
["Velen's Staff - PH MODEL"] = {
155867,
},
["Summon Velen's Staff"] = {
155871,
155896,
155904,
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
["召喚費倫的影像"] = {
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
["Velen Charging Up"] = {
155891,
},
["No NPC Damage Below Override Points%"] = {
155893,
317703,
318002,
352930,
369446,
},
["召喚瑪銳德"] = {
155894,
155941,
161665,
164797,
165800,
172898,
178326,
},
["翻滾暴衝"] = {
155898,
155900,
174183,
},
["釋放不穩定的熔渣"] = {
155907,
155908,
155916,
},
["熔岩湧擊"] = {
155909,
},
["不穩定的熔渣爆炸"] = {
155910,
},
["強化秘法"] = {
241460,
241462,
1286727,
},
["Allow Molten Torrent Cast"] = {
155912,
},
["召喚費倫的法杖"] = {
155914,
241612,
},
["火焰燒燃"] = {
175904,
},
["斬開鎖練"] = {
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
["召喚費倫"] = {
155955,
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
["開箱"] = {
155986,
},
["Maintain Summon: The Suit Guardian"] = {
155988,
},
["粉碎潰擊"] = {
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
408972,
1218457,
},
["黑暗之星結界"] = {
155993,
},
["蓋印重壓"] = {
155995,
158139,
160143,
160346,
160578,
160718,
174826,
178334,
},
["製作灰塵樣品"] = {
155999,
},
["戰矛臂鏈"] = {
156005,
},
["Give Boss Kill Credit"] = {
156014,
},
["爆裂凝視"] = {
156015,
158242,
},
["Ruptering Gaze Cosmetic"] = {
156019,
},
["Create Garrison: Shadowmoon Valley Alliance"] = {
156020,
},
["阿塔魯爾之光"] = {
156021,
},
["三重揮擊"] = {
156022,
156023,
156027,
},
["投擲熔渣彈"] = {
156030,
156031,
156033,
156034,
156991,
156996,
156997,
156998,
156999,
159179,
},
["熔渣彈"] = {
156032,
156035,
156036,
156037,
156053,
156057,
},
["戰槌猛擊"] = {
156038,
156039,
156040,
},
["身陷熔渣"] = {
156420,
156548,
},
["Give Item - Barbed Thunderlord Spear"] = {
156049,
},
["奧格索普的彈藥分裂機"] = {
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
["熔渣坑"] = {
156056,
156065,
157021,
},
["蠻橫踢"] = {
156058,
176194,
176688,
319167,
},
["Megawatt Filament (DND)"] = {
156059,
},
["百萬瓦特電絲"] = {
156060,
},
["德拉諾護甲精煉藥劑"] = {
162289,
},
["你可以召喚塞林的應急裝置"] = {
156076,
177844,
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
["安格拉斯儀式"] = {
156087,
},
["召喚魔典：綁定術"] = {
156092,
},
["瀝青炸彈爆炸"] = {
157004,
},
["Summon Ango'rosh Spellbook"] = {
156102,
},
["孢子毒莢"] = {
156108,
},
["驟發暗影"] = {
156112,
},
["Cosmetic - Red Beam"] = {
156117,
},
["鏈結光環"] = {
156118,
},
["毒氣孢子"] = {
156119,
156159,
},
["Summon Spirit Ogre"] = {
156121,
},
["Cosmetic - Blue Beam"] = {
156124,
},
["肉鉤"] = {
156125,
156127,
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
343584,
454544,
},
["勁道威猛"] = {
156135,
156138,
179003,
179004,
416192,
1235088,
},
["斬斧"] = {
156143,
156147,
},
["隱沒 + 30%成長"] = {
156145,
},
["狂亂的藤蔓"] = {
156149,
},
["拍肉錘"] = {
156151,
},
["安格拉斯之力"] = {
156154,
},
["[DND] Shadowy Ghost Visual - Custom Talador"] = {
156155,
},
["彈跳順劈斬"] = {
156160,
156171,
156197,
156257,
},
["強迫反應"] = {
156161,
177138,
},
["Khadgar and Maraad Conversation"] = {
156166,
},
["Scenario Queue/Kill Credit: Speak to Khadgar"] = {
156169,
},
["反芻黑石"] = {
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
["衝鋒野獸"] = {
156192,
},
["Summon Remnants"] = {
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
["召喚白牙"] = {
156205,
},
["召喚夜巡者"] = {
156206,
},
["Summon Wise-ear"] = {
156207,
},
["滯延暗影"] = {
156210,
382524,
385960,
},
["符文啟動"] = {
156219,
},
["Debug - Garrison - Create Townie, Lumberjack"] = {
156221,
},
["Damaged Tanked Cosmetic"] = {
156224,
},
["Damaged Tank"] = {
156226,
156227,
156229,
156230,
156231,
156232,
},
["秘法懲戒"] = {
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
325311,
367709,
},
["Update Phases and Zone Auras"] = {
156263,
399009,
},
["取得炸藥桶"] = {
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
["礦石碰撞"] = {
156269,
347298,
347352,
347582,
347585,
347588,
347589,
347591,
},
["射擊步槍"] = {
156270,
1228037,
1233855,
},
["嚴厲譴責"] = {
156274,
156281,
164684,
166385,
},
["發射冠軍"] = {
156284,
},
["清場"] = {
156286,
168871,
172096,
172136,
188754,
262271,
298819,
299311,
299462,
333830,
343513,
345354,
347752,
363177,
372531,
},
["Chest-Bump NPC"] = {
156298,
},
["破片射擊"] = {
160943,
166675,
168910,
221357,
221358,
221432,
221433,
221438,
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
313666,
465089,
474310,
},
["沉重痛擊"] = {
156305,
229611,
465905,
},
["鋼鐵暴怒"] = {
156307,
156308,
},
["熔岩震擊"] = {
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
["灼焚箭"] = {
160177,
1236115,
1236118,
1236122,
1241245,
},
["惡魔之翼"] = {
156326,
},
["Skall Trigger"] = {
156331,
},
["媽咪?"] = {
156339,
156342,
},
["Dummy to Confused Peachick"] = {
156343,
},
["葛羅瑪潛水頭盔"] = {
156344,
},
["葛羅瑪潛水裝"] = {
156347,
156353,
},
["火山彈"] = {
156348,
156413,
},
["黑石破片"] = {
156357,
160996,
},
["恐軌車站"] = {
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
["鮮血旋風"] = {
156366,
},
["血腥漩渦"] = {
156367,
},
["Thunderlord Outer Barrier Credit"] = {
156372,
},
["爆炸裂片"] = {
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
["精華傳輸"] = {
156381,
366744,
366749,
},
["神經電擊"] = {
156387,
},
["Play Yuuri Scene"] = {
156394,
},
["Test Cup Visual"] = {
156397,
},
["鋼鐵反手擊"] = {
156398,
},
["庫房爆炸"] = {
156399,
},
["熔化的熔渣"] = {
156400,
229394,
403040,
403043,
},
["殲滅火砲"] = {
156406,
175139,
},
["地雷區發射器"] = {
156407,
},
["高爆彈"] = {
156409,
198720,
246111,
},
["放置環罩地雷"] = {
156416,
},
["爆破"] = {
156425,
156497,
179579,
},
["機動突進"] = {
156427,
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
["召喚暗刺毒液潛獵者"] = {
156435,
156911,
},
["急速暈眩"] = {
156437,
},
["隨機爆破"] = {
156440,
},
["爆破玩家"] = {
156441,
},
["爆破衰減"] = {
156442,
},
["召喚暗刺毒蜘蛛"] = {
156443,
},
["暗刺毒蜘蛛之網"] = {
156447,
},
["噬骨繩索"] = {
156456,
156459,
156462,
156463,
},
["大規模爆破"] = {
156479,
},
["沉醉幻象"] = {
156461,
},
["毀滅共鳴"] = {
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
["血魔監獄"] = {
156468,
},
["煉獄火能量"] = {
156470,
},
["召喚秘法畸獸"] = {
164318,
},
["衝擊啟動"] = {
156473,
156474,
},
["磁性效應"] = {
156482,
156483,
},
["定時攻城炸彈"] = {
156489,
159480,
159481,
159482,
162286,
174816,
},
["Summon Bonechewer Spear"] = {
156490,
},
["Create Reset Area Triggers"] = {
156492,
},
["噬骨長矛"] = {
156495,
},
["重力虛無"] = {
156499,
156502,
},
["Ping Boss"] = {
156500,
231732,
281704,
},
["Cosmetic Spear"] = {
156504,
},
["詭異幻覺"] = {
156512,
},
["回收幻影"] = {
156514,
},
["惡魔精華"] = {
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
["烈炎掌控"] = {
156532,
},
["烈炎助長"] = {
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
["從蒼白巨影魔彈射"] = {
156541,
},
["致殘摔"] = {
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
["行駛中的列車"] = {
156553,
176312,
176823,
},
["鍊金師的大鍋"] = {
156586,
167622,
},
["鍊金催化劑"] = {
168042,
},
["書籍起火"] = {
156594,
},
["燃燒書籍"] = {
156595,
160016,
373919,
382248,
},
["Debug - Garrison - Create Townie, Laborer"] = {
156597,
},
["濺血打擊"] = {
156601,
},
["Dummy Aura"] = {
156603,
156897,
157433,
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
["德拉諾鍊金師"] = {
156608,
},
["召喚敵手"] = {
156615,
},
["壓扁小蜘蛛"] = {
156622,
209828,
},
["死網小蜘蛛光環"] = {
156623,
},
["鍊球"] = {
156638,
167049,
254966,
327863,
331014,
331165,
331170,
},
["熾炎軍火"] = {
156642,
229352,
},
["急速射擊目標視覺效果"] = {
156649,
},
["暗刺毒蜘蛛之咬"] = {
156658,
},
["流水爆發"] = {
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
["蛛毒血清"] = {
156664,
},
["鋼鐵射擊"] = {
156666,
156669,
},
["玄鐵裝甲"] = {
156667,
},
["Summon Helga"] = {
156668,
},
["召喚格魯爾克"] = {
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
["頭部射擊血腥爆裂"] = {
156679,
},
["燃夷裝置"] = {
156681,
156683,
156685,
156688,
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
["爆炸彈"] = {
156698,
156730,
190240,
190243,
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
["萊拉克寶寶"] = {
156715,
},
["寶珠凝視"] = {
156716,
156721,
},
["召喚附魔武裝"] = {
156725,
161409,
163050,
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
["化外之地 -> 霜火峰（部落）"] = {
156737,
},
["化外之地 -> 影月谷（聯盟）"] = {
156740,
},
["灼熱羽刺"] = {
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
["實驗室爆炸"] = {
156760,
},
["召喚鋼鐵部落新兵"] = {
156761,
},
["雷射防禦"] = {
156771,
156786,
176565,
},
["傳送至霜火峰"] = {
156773,
},
["傳送至詛咒之地的黑暗之門"] = {
156774,
347354,
},
["回收靈魂裂片"] = {
156781,
},
["Debug - Garrison - Remove Need, LumberJack - Store Log - Self"] = {
156782,
},
["魔花人過場首領"] = {
156783,
},
["Garrison - Human Male - Carrying Lumber"] = {
156784,
},
["模糊不清"] = {
156785,
160131,
412223,
1254758,
1254824,
},
["高階靈魂牧師杜瑞姆視覺效果"] = {
156787,
},
["吸取靈魂造型"] = {
156792,
156862,
175502,
},
["戰輪漩渦"] = {
156793,
1252843,
1281396,
1281411,
1281786,
},
["召喚鋼鐵部落坦克"] = {
156795,
},
["未墮落的靈魂視覺效果"] = {
156797,
156798,
},
["滿溢"] = {
156804,
159172,
159173,
159183,
},
["在距離內"] = {
156805,
197985,
205698,
235174,
243750,
},
["傳送到中央"] = {
156806,
},
["Cancel Summon Thrall, Drek'thar, Durotan"] = {
156820,
},
["熔渣坑洞"] = {
156826,
156827,
},
["Debug - Garrison - Create Townie, Jewelcrafter"] = {
156828,
},
["在水中"] = {
156830,
},
["德拉諾調整光環"] = {
156832,
},
["黑石脊刺"] = {
156834,
},
["腐化光束"] = {
156835,
159437,
229665,
362507,
},
["分解物品"] = {
156837,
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
["惡魔法陣視覺效果"] = {
156860,
},
["Summon Screaming Telmor Citizen"] = {
156869,
},
["Apply Aura"] = {
156870,
156871,
},
["召喚瑞斯塔朗與守衛"] = {
156875,
},
["Script Effect"] = {
156876,
363876,
},
["黑石彈幕"] = {
156877,
156878,
156879,
159289,
173459,
173461,
},
["召喚柯爾奇"] = {
156884,
},
["坦克碾壓"] = {
156889,
},
["音頻召喚"] = {
156894,
},
["召喚瑞斯塔朗"] = {
156900,
},
["壓力超載"] = {
156902,
},
["莫爾墨火花"] = {
156904,
},
["Ride Out: Summon Suit Actor Outro"] = {
156905,
},
["製造莫爾墨寵物"] = {
156906,
},
["Summon Guard 1"] = {
156907,
165615,
},
["Summon Guard 2"] = {
156908,
165616,
},
["虔信信標"] = {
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
["壓力調節閥"] = {
156918,
},
["靈魂之盾"] = {
329805,
329806,
},
["熔渣噴發"] = {
157029,
},
["岩牆石壁"] = {
156931,
},
["裂地"] = {
156933,
156934,
233566,
234389,
234394,
250617,
252629,
255117,
269696,
269700,
269701,
294617,
298074,
305153,
305155,
313903,
},
["Helga Entrance Tmer"] = {
156942,
},
["Create Shipment Test"] = {
156944,
},
["大型熔渣噴發"] = {
157032,
},
["海爾嘉乘巨像"] = {
156949,
},
["Helga Mounts Gargatuan"] = {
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
["複製地雷"] = {
156957,
},
["位移地雷"] = {
156959,
},
["基礎地雷"] = {
156961,
},
["混沌之觸"] = {
156967,
156968,
169028,
174754,
},
["施放光環"] = {
156976,
205613,
205657,
205663,
205664,
205665,
205666,
205728,
},
["複製視覺效果"] = {
156977,
},
["Send General Trigger 333"] = {
156978,
156979,
},
["大地碾壓符文"] = {
156980,
161807,
},
["強化視覺效果"] = {
156982,
},
["位移視覺效果"] = {
156983,
},
["終極毀滅機爆炸"] = {
156985,
},
["圖拉揚的裁決"] = {
156987,
},
["烏瑟的洞察"] = {
156988,
},
["莉雅德倫的正義"] = {
156989,
},
["瑪銳德的真理"] = {
156990,
},
["破壞封印"] = {
156992,
},
["召喚勾腸"] = {
156993,
},
["恢復燒烤"] = {
156995,
},
["裝置熔渣彈"] = {
157000,
},
["混沌波"] = {
157001,
157002,
177288,
177289,
217954,
248650,
},
["惡魔洞窟"] = {
157003,
},
["巨力打擊"] = {
157005,
173582,
292903,
320734,
347091,
},
["Thunderlord Barricade Destroyed - Inner"] = {
157009,
},
["隱穿射擊"] = {
157013,
},
["太陽之怒"] = {
204842,
235953,
235954,
235955,
341316,
1236972,
},
["神聖光束"] = {
157030,
158565,
313569,
},
["Ride Out: The Suit's Rockets"] = {
157033,
},
["那魯的韌性"] = {
157035,
},
["那魯的迅捷"] = {
157038,
},
["惡魔飛躍"] = {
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
["聖光救贖"] = {
157047,
157128,
461578,
},
["大地之握符文"] = {
157056,
157061,
157212,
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
["Reverse Death"] = {
157099,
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
["已觸發聖光救贖"] = {
157131,
},
["跳至甲板"] = {
157137,
157198,
},
["粉碎脊椎"] = {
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
["毀筋"] = {
157165,
157167,
375430,
},
["職業專用復活"] = {
157175,
},
["虛無之握"] = {
310246,
310247,
313280,
313291,
1233794,
1233797,
1250054,
},
["Garrison - Farm - Fear Varmints"] = {
157185,
},
["Burn Them Down Accepted"] = {
157195,
},
["悼念死去的傳奇人物"] = {
157201,
},
["Debug - Garrison - Suppress Advert - Dogs Chase Me"] = {
157205,
},
["召喚剃骨鳥"] = {
157213,
},
["物競天擇"] = {
157224,
157658,
},
["梟獸狂暴"] = {
157228,
},
["虛無護罩"] = {
430748,
445262,
1264148,
1271770,
},
["召喚遊俠阿爾菲奧"] = {
157236,
},
["Thunderlord Barricade Destroyed - Middle"] = {
157237,
},
["Thunderlord Barricade Destroyed - Outer"] = {
157238,
},
["混沌釋放"] = {
407395,
407396,
407398,
},
["迴音震波"] = {
157246,
157247,
157248,
157250,
157257,
157410,
157567,
165554,
170372,
},
["複製再生"] = {
157249,
},
["遺忘者之怒"] = {
157251,
},
["鐵砧之歌"] = {
173709,
176458,
},
["興奮"] = {
157259,
},
["召喚旋翼機"] = {
157260,
157876,
276249,
277238,
280606,
299855,
383484,
383741,
},
["Aura Purple Short"] = {
157262,
},
["階段控制器"] = {
157263,
1299471,
},
["烈性異象"] = {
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
["吞食獵物"] = {
157285,
},
["Cosmetic - Evil Teleport Visual Only (Spawn)"] = {
157315,
},
["力量新星"] = {
157320,
157325,
164227,
},
["菈琳的祝福"] = {
157321,
},
["力量新星：強化"] = {
157323,
164253,
},
["召喚菈琳"] = {
157324,
157456,
},
["腐化儀式"] = {
157326,
157419,
159439,
},
["Break the Seals - Abandon"] = {
157329,
},
["褻瀆靈魂"] = {
157330,
},
["疾風"] = {
182552,
314123,
},
["虛無狀態"] = {
250611,
255954,
256112,
256482,
},
["力量新星：複製"] = {
164254,
},
["恐懼衝擊"] = {
157360,
},
["翻滾速度控制"] = {
157361,
},
["熾熱炎痕"] = {
157364,
},
["虛無之怒"] = {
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
["庫瑞特"] = {
157385,
},
["斥候的信號"] = {
157386,
158374,
},
["獵人的信號"] = {
157387,
158375,
},
["殺戮者的信號"] = {
157388,
158377,
},
["領軍的信號"] = {
157390,
158378,
},
["御風而行"] = {
157411,
166646,
364944,
365080,
377860,
460478,
},
["Stun (Permanent)"] = {
157416,
},
["Launch NPC Pet Battle"] = {
157417,
},
["毒葵的頭"] = {
157418,
},
["以牙還牙"] = {
157423,
219103,
},
["岩漿爬行蛛壓擊"] = {
157429,
},
["踐踏岩漿爬行蛛"] = {
157430,
},
["Cosmetic Phase 3132"] = {
157463,
},
["Bloodmaul Shadowlands"] = {
157509,
157511,
},
["神聖施法"] = {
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
},
["虛無之盾圖騰"] = {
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
["掃描器光束"] = {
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
["冰心訣"] = {
157558,
285272,
},
["召喚提克爾的直升機"] = {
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
["震撼痛擊"] = {
157592,
161049,
161437,
173812,
173813,
173825,
},
["Bug 383622 - No Apply Aura Root"] = {
157596,
},
["Bug 383622 - Bug? What bug?"] = {
157597,
},
["鑽孔離合器A開啟"] = {
157600,
},
["鑽孔離合器B關閉"] = {
157602,
},
["發現目標!"] = {
157623,
},
["Summon Tuulani and Mehlar"] = {
157626,
},
["虛無射線"] = {
157628,
157638,
468720,
1249003,
},
["Ping Void Claw"] = {
157635,
},
["控火術"] = {
157642,
157644,
},
["The Search for...: Slaves - On Gossip"] = {
157690,
},
["奴隸資訊"] = {
157691,
157692,
157693,
157694,
157706,
},
["General Trigger 99"] = {
157710,
219474,
234662,
255576,
275120,
},
["Debug - Garrison - Impose Need, Conga"] = {
157720,
},
["整裝"] = {
157739,
173331,
},
["Summon Tuulani and Namuun"] = {
157746,
},
["Debug - Garrison - Restore Needs"] = {
157806,
},
["Replication Power Up Visual"] = {
157820,
},
["召喚史奈普"] = {
157827,
},
["虎龜獸"] = {
157829,
},
["懸賞：『毀滅者』格茨馬許"] = {
157833,
157835,
},
["懸賞：格隆多的獎金"] = {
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
["轟炸模式：阿爾法"] = {
157854,
},
["釋放虛無"] = {
157855,
171901,
274710,
274711,
},
["召喚虛無異變體"] = {
157866,
},
["連環爆炸"] = {
157867,
},
["歐維恩看臺"] = {
157869,
},
["燒盡抵銷"] = {
157871,
},
["Debug - Garrison - Create Object, Seat - Inn"] = {
157873,
},
["飛行 -！內部使用！"] = {
157875,
},
["Mod Aura Vision - Quest Zone-Specific 1"] = {
157881,
172458,
250328,
250332,
},
["Mod Aura Vision - Quest Zone-Specific 01"] = {
157882,
172457,
245482,
290971,
},
["Adam Test Missile"] = {
157883,
},
["喝下鋼鐵部落藏酒"] = {
157885,
},
["轟炸模式：奧米加"] = {
157886,
},
["Fel Chain to Neck"] = {
157887,
},
["召喚鼠襲"] = {
157888,
},
["潛雪模式"] = {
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
["雷克薩的鳥"] = {
157911,
},
["追隨者：暗影獵手雷拉"] = {
157914,
},
["群攻"] = {
157920,
157936,
214456,
},
["跳摔"] = {
157922,
157923,
157925,
157926,
161906,
},
["Summon Owynn Graddock (Seeking The Truth)"] = {
157930,
},
["腐化光鋒"] = {
232162,
},
["歐維恩"] = {
157935,
},
["Cosmetic - Smoke / Spark"] = {
157937,
},
["回力飛斧"] = {
157949,
},
["浸血的尋心斧"] = {
157950,
158008,
158009,
158010,
},
["狂暴意念"] = {
157951,
},
["歐格隆剋星"] = {
157954,
},
["Summon Thisalee"] = {
157955,
170311,
},
["Maker's Mark: Credit Check"] = {
157958,
},
["Kill Credit 001"] = {
157963,
},
["複製之力"] = {
157964,
166389,
},
["Cosmetic - Druid Morph Impact"] = {
157966,
},
["灼燒之熱"] = {
157973,
315497,
408851,
},
["站著吃肉"] = {
157989,
},
["站著啃骨"] = {
157990,
},
["戈倫挖土"] = {
157991,
},
["戈倫吃石頭"] = {
157992,
},
["Earthquake Impact With Sound (Players Only)"] = {
157994,
},
["Debug - Garrison - Push Advert - NPC Banter (Self)"] = {
157996,
},
["碾魂磨"] = {
157999,
163157,
176585,
176601,
},
["Soulgrinder Death Beam"] = {
158000,
},
["受損坦克"] = {
158002,
},
["召喚幼小萊拉克"] = {
158003,
},
["蜈蚣雪穴"] = {
158004,
159282,
},
["安裝黑鐵地雷"] = {
158005,
},
["位移之力"] = {
158013,
},
["強勢衝鋒"] = {
158014,
158020,
302972,
314852,
330394,
},
["兇猛意念"] = {
158016,
},
["野蠻意念"] = {
158017,
},
["Marked for Death Clear"] = {
158021,
},
["雙蹄猛踏"] = {
158024,
},
["削弱怒吼"] = {
158026,
158057,
357233,
},
["光環"] = {
158030,
164341,
164488,
1231439,
},
["Stone Cosmetic"] = {
158041,
},
["收集巨像之心"] = {
158042,
},
["被拉入地底的獸人"] = {
158043,
},
["上踢"] = {
158045,
158046,
181353,
},
["完全驅魔"] = {
158047,
160208,
},
["Garrison - Banter with Target"] = {
158048,
},
["塔巴克之賜"] = {
158050,
158056,
158058,
158059,
},
["奧齊頓傳送者"] = {
158055,
164001,
},
["自我犧牲"] = {
158060,
1250957,
},
["Summon Rylak Taxi/Scene"] = {
158062,
},
["Summon Gazlowe Guardian"] = {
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
["鮮血結晶"] = {
158080,
},
["_JKL GlobalScriptFunctionsTest"] = {
158081,
},
["戰鬥堅志"] = {
158082,
},
["穿刺衝撞"] = {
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
["迴旋戰輪"] = {
158086,
158088,
},
["Corpse Phase"] = {
158092,
},
["斷法怒吼"] = {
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
["電能戰輪"] = {
158099,
158100,
158105,
158107,
},
["迴旋順劈斬"] = {
158101,
},
["電化之雲"] = {
158115,
158116,
},
["破魔者鎖鍊"] = {
158109,
158121,
158122,
158123,
159000,
},
["火箭彈射"] = {
158113,
283038,
1217190,
},
["鎖鍊戰輪"] = {
158114,
158117,
158118,
},
["破碎斬擊"] = {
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
["徹底粉碎"] = {
158140,
174825,
},
["Chain - Infant Rylak"] = {
158145,
},
["鋼鐵部落引擎控制扳手"] = {
158147,
},
["戰輪之扇"] = {
158149,
},
["利角揮擊"] = {
158150,
162672,
329563,
},
["Kill Credit - Shadowmoon Valley 6.0 - Darktide Roost - Free Rylak (JP3)"] = {
158152,
},
["戰輪萬花筒"] = {
158160,
158161,
158163,
158167,
},
["Gazlowe Throws Fuel to Thaelin"] = {
158164,
},
["鼓膜破裂"] = {
158166,
},
["Debug - Garrison - Suppress Advert - Banter (self)"] = {
158174,
},
["萬花筒"] = {
158178,
158179,
158180,
158181,
158182,
160038,
},
["丟下補給品"] = {
387873,
},
["微光"] = {
158192,
209826,
},
["蠻擊"] = {
158193,
174478,
200424,
200425,
1298900,
1298901,
},
["帶著補給箱"] = {
158196,
},
["呼叫母獸"] = {
158197,
},
["完成儀式"] = {
173002,
213417,
235035,
298723,
332827,
},
["復仇意念"] = {
158203,
},
["霜狼補給"] = {
158211,
},
["山脈呼喚"] = {
158215,
158217,
},
["狼與戰士"] = {
158228,
},
["狼與戰士 - 清除"] = {
158229,
},
["集束炸彈"] = {
158240,
158243,
158266,
158271,
158272,
166080,
177546,
194457,
213974,
244439,
244464,
},
["投擲集束炸彈"] = {
158244,
158265,
166077,
166078,
172572,
},
["熱血沸騰"] = {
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
384361,
384362,
1241226,
1254826,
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
["裝備檢查"] = {
158251,
},
["超載水晶"] = {
158255,
158262,
220006,
},
["裝備護甲"] = {
158258,
},
["全副武裝"] = {
158264,
250999,
275576,
384124,
388658,
},
["Ride Spell"] = {
158269,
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
["淨化過的靈魂"] = {
158282,
158520,
258121,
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
["破膽衝擊"] = {
158302,
},
["反轉施法騎乘降獸者"] = {
158303,
},
["護幼母性"] = {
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
["自殺凝視"] = {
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
["黑暗狩獵"] = {
158315,
201595,
},
["Scene: Mole Machine Ride"] = {
158317,
},
["黑暗狩獵：處決"] = {
158321,
},
["冰霜清算"] = {
158324,
},
["召喚歐維恩‧葛瑞達克"] = {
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
["召喚歐菈娜‧濃眉"] = {
158328,
158926,
},
["收集的木材"] = {
158329,
},
["困惑手榴彈"] = {
158330,
158470,
158471,
},
["聚能轟擊"] = {
219852,
220013,
},
["散彈"] = {
158339,
},
["瘋狂的靈魂"] = {
158344,
},
["喪失護盾"] = {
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
["尖角"] = {
158349,
},
["蔓延的苔蘚2"] = {
158351,
},
["鋼鐵炸藥"] = {
158353,
163494,
163496,
163497,
170514,
},
["Summon Wave Event - Rylak Rider Boss"] = {
158354,
},
["裝備熔岩丟擲者"] = {
158363,
},
["Summon Wraith"] = {
158368,
},
["毒氣雲"] = {
158369,
238445,
241804,
},
["雷霆王狩獵號角"] = {
158370,
},
["時光驅散"] = {
158379,
},
["Temporal Distortion"] = {
158382,
},
["回收脈動電池"] = {
158383,
158384,
},
["鋼鐵束縛"] = {
158388,
158393,
},
["Iron Binding Summon"] = {
158389,
158391,
},
["Iron Binding Instakill"] = {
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
["客戶端事件傳送"] = {
158406,
178093,
},
["Light's Hammer Cosmetic"] = {
158407,
158408,
338929,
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
["炫目神光"] = {
158431,
167954,
},
["Temporal Distortion 2"] = {
158432,
},
["太陽領域"] = {
158438,
158439,
158440,
160281,
160935,
163330,
},
["結晶衝擊"] = {
158443,
243690,
},
["Attack Unit"] = {
158446,
},
["孤軍奮戰"] = {
158456,
211508,
211509,
211510,
442714,
},
["無盡絕望"] = {
158458,
158460,
},
["Void Horror Cosmetic"] = {
158462,
},
["召喚雷霆王萊拉克"] = {
158463,
},
["Summon Rylak Wave 002"] = {
158466,
},
["Summon Rylak Wave 003"] = {
158469,
},
["暫時失明"] = {
158472,
},
["角色對話"] = {
158473,
162803,
169873,
},
["Tracking Aura"] = {
158475,
159130,
161421,
213409,
331513,
353283,
},
["Tracking Aura Remove"] = {
158479,
161424,
},
["局部風暴"] = {
158480,
158492,
174770,
},
["Orlana Event Complete"] = {
158482,
},
["哥布林燙手山芋"] = {
158494,
},
["空氣漩渦"] = {
158485,
},
["大肆慶祝！"] = {
158487,
},
["哥布林燙手山芋走火"] = {
158489,
},
["哥布林健美選手"] = {
158491,
},
["彈跳碎擊"] = {
158493,
158499,
158813,
},
["蹦跳猛擊"] = {
158502,
158811,
158812,
278703,
278705,
1257840,
1257841,
},
["瀝青衝擊"] = {
158505,
158585,
158593,
},
["哥布林燙手山芋逆火"] = {
158510,
},
["蜻蜓伏擊者"] = {
158511,
},
["Play Client-Side Scene: Flight to Wor'gol"] = {
158513,
},
["靈魂消散"] = {
158514,
223932,
1284151,
},
["雙重斬擊"] = {
158521,
164218,
167198,
},
["Vertical Tree Chop"] = {
158523,
},
["北極熊大驚喜"] = {
158525,
158527,
158529,
158604,
},
["毒性痛懲"] = {
158528,
158532,
},
["伏擊蜻蜓"] = {
158545,
},
["The Totems that Bind - Gossip"] = {
158536,
},
["The Totems that Bind - Accept"] = {
158538,
},
["Mind Controller（Visual）"] = {
158539,
},
["極地佳餚"] = {
158541,
},
["Garrison - Attack - Leadership（Reinforcements） Bar - Horde"] = {
158543,
},
["Ping Dranei"] = {
158544,
},
["壞滅震懾波"] = {
158547,
},
["困在暗影之中"] = {
158550,
},
["Scene: Rocket Chicken Ride Out"] = {
158554,
},
["皮製海灘球二代"] = {
158555,
},
["皮製海灘球三代"] = {
158562,
},
["踢臉"] = {
158563,
306399,
433539,
1270770,
},
["投擲戰錘"] = {
158566,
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
["聖光"] = {
158580,
177553,
182782,
234294,
234783,
234929,
237246,
445876,
446053,
446065,
1265531,
1270211,
1284936,
1313973,
},
["束縛岩漿元素"] = {
158586,
},
["聖光輻輝"] = {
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
["秘法閃電箭"] = {
158592,
},
["Dominator Blast Timing Aura"] = {
158598,
},
["部署砲塔"] = {
158599,
159585,
},
["制霸者火砲"] = {
158602,
},
["混沌印記"] = {
164161,
},
["Electric Zap"] = {
158606,
171176,
},
["Test - Larry's Prod"] = {
158613,
},
["鎖鍊爪鉤"] = {
158615,
158616,
158618,
},
["中場結束"] = {
158622,
227603,
},
["Void Horror Cosmetic Summon"] = {
158627,
},
["Test Garrison - Strike（Pierce Anim）"] = {
158629,
},
["Timber! [DNT]"] = {
158630,
},
["All is Revealed: Replay Scene"] = {
158633,
},
["混沌寶珠"] = {
158639,
160447,
178415,
},
["制霸者砲塔死亡視覺效果"] = {
158640,
},
["旭日東升"] = {
158642,
414204,
461250,
1277651,
},
["Scene: Mole Machine Ride Out"] = {
158645,
},
["Ride Vehicle - Infinite Range"] = {
158646,
160159,
},
["秘法消散"] = {
256395,
256543,
},
["束縛元素"] = {
158654,
},
["酸液腫脹"] = {
158655,
},
["還沒準備好"] = {
158656,
},
["Debug - Garrison - Test Push Advert"] = {
158663,
},
["領軍之矛"] = {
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
["要塞 - 攻擊 - 階段2 - 敵人擊殺（送出事件）"] = {
158677,
},
["Add Enemy Killed"] = {
158678,
},
["重置"] = {
158679,
235742,
237747,
241020,
265137,
265180,
265184,
317300,
317316,
343549,
345768,
361740,
373906,
397457,
403560,
406541,
407101,
407105,
407106,
407130,
412817,
417578,
1225565,
1234437,
1246634,
},
["召喚守護狼"] = {
158687,
},
["Multiple Spells - Wolf Guardians"] = {
158688,
},
["暗影領域"] = {
158704,
158848,
158852,
183162,
190818,
},
["Summon Spirit 001"] = {
158715,
},
["德拉諾附魔師"] = {
158717,
},
["召喚暗影刻像"] = {
158719,
158728,
158853,
158854,
},
["結束船艦階段"] = {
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
["無畏毀滅"] = {
158730,
178845,
178853,
},
["血腐光環"] = {
158731,
},
["時光干擾就在附近"] = {
158736,
},
["德拉諾鐵匠"] = {
158738,
},
["德拉諾工程師"] = {
158740,
},
["德拉諾急救"] = {
158742,
},
["德拉諾釣魚"] = {
158744,
271664,
271665,
},
["德拉諾草藥師"] = {
158746,
},
["德拉諾雕銘師"] = {
158749,
},
["德拉諾珠寶設計師"] = {
158751,
},
["德拉諾製皮師"] = {
158753,
},
["德拉諾礦工"] = {
158755,
},
["德拉諾剝皮師"] = {
158757,
},
["德拉諾裁縫師"] = {
158759,
},
["德拉諾考古學"] = {
158763,
},
["德拉諾廚師"] = {
158766,
},
["冰封寶藏開場"] = {
158767,
},
["Velen Cancels Grip of Death"] = {
158787,
},
["追隨者：大法師瓦戈斯的影像"] = {
158791,
},
["古爾丹之賜"] = {
158799,
},
["已收割靈魂"] = {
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
["召喚琪安娜"] = {
158818,
},
["Ice Fury Death Visual"] = {
158820,
},
["Ice Block Shatters Visual"] = {
158822,
},
["發光爐石"] = {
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
["內在黑暗"] = {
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
["Rainstorm"] = {
158839,
161112,
},
["Ner'zhul beam"] = {
158840,
},
["Velen beam"] = {
158841,
},
["薩滿石視覺效果"] = {
158842,
},
["Garrison Event"] = {
158843,
},
["Mod Aura Vision - Quest Zone-Specific 2"] = {
158847,
159198,
211295,
364316,
},
["預熱"] = {
158849,
273332,
273333,
},
["Owynn Visual/Pause Aura"] = {
158858,
},
["導向前方"] = {
158869,
158870,
},
["Utility Belt Visual Male"] = {
158875,
},
["毀滅燒烤"] = {
158888,
},
["召喚妮莎"] = {
158921,
258266,
309503,
},
["Force Demon Creator to Ride Haratha"] = {
158922,
},
["召喚曼杜爾"] = {
158930,
},
["召喚伊蘭卓"] = {
158932,
},
["召喚水晶"] = {
158933,
165618,
},
["時空之困"] = {
158935,
176849,
},
["召喚凱莉娜拉"] = {
158937,
},
["Orlana Casting Visual"] = {
158941,
},
["Borgal's Totem Active Visual"] = {
158944,
},
["獎勵成就"] = {
158945,
},
["你沒有增益效果！"] = {
158946,
},
["光熵"] = {
158947,
165103,
},
["千杯不倒的喝酒大賽"] = {
158948,
},
["Garrison - Event - Attack - Torch - Building Burning"] = {
158949,
},
["深淵裂口"] = {
158952,
158978,
},
["加入綠石村的佇列"] = {
158957,
},
["加入仰加印古的佇列"] = {
158958,
},
["加入遺忘諸王墓穴的佇列"] = {
158959,
},
["加入殲滅競技場的佇列"] = {
158960,
},
["加入雷電佳釀的佇列"] = {
158961,
},
["加入襲擊贊斐斯的佇列"] = {
158962,
442479,
442480,
},
["加入酒月節的佇列"] = {
158963,
},
["加入塞拉摩攻防戰的佇列"] = {
158964,
442469,
442471,
},
["加入暗箭難防的佇列"] = {
158965,
442470,
442472,
},
["加入怒海之戰的佇列"] = {
158966,
442475,
442476,
},
["加入雄獅灘的佇列"] = {
158967,
},
["加入制霸岬的佇列"] = {
158968,
},
["加入耐心試煉的佇列"] = {
158969,
442473,
442474,
},
["加入血染滄雪的佇列"] = {
158970,
},
["加入潘達利亞的黑暗之心佇列"] = {
158971,
},
["加入怒焰之秘的佇列"] = {
158972,
},
["Summon Unmanned Iron Shredder 001"] = {
158975,
},
["Hover Ogre Mage w. Staff"] = {
158976,
},
["影魔衝擊"] = {
158977,
183634,
189430,
},
["外盒上畫像的姿勢"] = {
158979,
},
["召喚波格爾‧末日拳"] = {
158980,
},
["To Capture Gul'dan: Portal to Throm'var"] = {
158981,
},
["蝕甲噬咬"] = {
205113,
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
["火焰之柱"] = {
158994,
},
["Gul'dan's Dome Visual"] = {
158995,
},
["Summon Unmanned Iron Shredder 002"] = {
158996,
},
["翻滾衝鋒"] = {
158997,
158998,
167508,
167510,
301119,
328859,
328860,
},
["Kill Credit 002"] = {
159003,
},
["狂暴突進"] = {
159009,
},
["Kaleidescope B"] = {
159010,
159011,
159012,
159013,
159014,
},
["Debug - Garrison - Push Need - 1-Shot, Gather Water"] = {
159020,
},
["奴役魔典"] = {
159021,
},
["空無之盾"] = {
159026,
},
["怒劈"] = {
159035,
},
["Cast Multiple Spells"] = {
159038,
159039,
},
["Teleport Visual"] = {
159040,
286210,
},
["普雅站立位置"] = {
159042,
},
["加入怒海之戰英雄模式的佇列"] = {
159047,
442477,
442478,
},
["加入潘達利亞的黑暗之心英雄模式的佇列"] = {
159048,
},
["加入怒焰之秘英雄模式的佇列"] = {
159049,
},
["加入血染滄雪英雄模式的佇列"] = {
159050,
},
["加入雷電佳釀英雄模式的佇列"] = {
159051,
},
["加入遺忘諸王墓穴英雄模式的佇列"] = {
159052,
},
["工作腰帶"] = {
159057,
},
["Utility Belt Visual Female"] = {
159058,
},
["Garrison - Event - Roll Random Event, Stage 2"] = {
159059,
},
["普雅"] = {
159060,
},
["纏繞藤蔓"] = {
207908,
284458,
284476,
362183,
387038,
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
["蜘蛛地盤"] = {
159076,
159181,
},
["Garrison - Event - Attack - Place Bomb"] = {
159077,
},
["射擊挑選器"] = {
159084,
},
["吊貨鐵鍊視覺效果"] = {
159086,
},
["燒夷彈藥"] = {
159093,
},
["Cosmetic Aura"] = {
159095,
257568,
303973,
425743,
427101,
468738,
},
["大地護盾"] = {
159096,
294282,
},
["Oglom the Arm: Steam from Forge"] = {
159099,
},
["產生幻覺"] = {
159102,
159109,
163592,
164694,
},
["共鳴裂片"] = {
159106,
159108,
163696,
163699,
},
["音速共振"] = {
159114,
},
["放棄任務"] = {
159117,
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
224352,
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
300148,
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
["酸脊"] = {
159118,
},
["酸脊泥漿"] = {
159119,
159121,
},
["Projected  Texture Test Bug - EP"] = {
159120,
},
["Summon Bwu'ja (The Shadow Gate)"] = {
159122,
},
["哭叫"] = {
159124,
463987,
463989,
463991,
},
["Eastern Cage Scene"] = {
159126,
},
["Southern Cage Scene"] = {
159127,
},
["召喚普雅"] = {
159132,
159143,
243356,
243615,
251185,
},
["火砲爆擊"] = {
188896,
188898,
},
["戰斧潰擊"] = {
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
["雷克薩戰斧潰擊"] = {
159152,
},
["之狩"] = {
159153,
},
["Bloody Explosion (No Vertex Color)"] = {
159155,
},
["秘法颶風"] = {
159157,
159162,
161335,
162343,
167003,
167005,
},
["相位轉換安全降落"] = {
159160,
161359,
},
["滿身是血的萊拉克"] = {
159161,
},
["Mastery: Primal Tenacity"] = {
159164,
},
["Cosmetic - Shadow Nova"] = {
159167,
186854,
},
["解除炸彈"] = {
159168,
159174,
},
["蔓延的苔蘚"] = {
159169,
164637,
165495,
173229,
173272,
173274,
},
["有晚餐了！"] = {
159170,
},
["狼吞虎嚥"] = {
159175,
199246,
257295,
276000,
290705,
294187,
},
["Blood Bowl Scene"] = {
159176,
},
["Rooftop Hatchet Scene"] = {
159177,
},
["開放性傷口"] = {
159178,
174125,
188400,
210666,
210670,
},
["召喚受傷的萊拉克"] = {
159185,
},
["餵食雛鳥"] = {
159186,
},
["Cosmetic - Quench Blade"] = {
159187,
},
["Garrison - Event - Attack - Under Attack Icon"] = {
159189,
},
["縫補者"] = {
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
["怪物鬥陣"] = {
159213,
160135,
174838,
177815,
},
["太陽風暴"] = {
159215,
159216,
159218,
159221,
},
["投擲熔渣彈表情"] = {
159223,
},
["移除空無之盾"] = {
159229,
},
["大熊之力"] = {
159233,
},
["雷霆王印記"] = {
159243,
},
["破碎之手印記"] = {
159239,
},
["暗影扭曲傳送門"] = {
159237,
},
["破碎血湧"] = {
159238,
},
["防禦者姿態"] = {
159241,
271884,
},
["Test: Upgrade Player Garrison"] = {
159244,
},
["Mirror Image Spawn"] = {
159246,
159247,
},
["活力蘑菇"] = {
159253,
177820,
},
["迦拿瑪的倒鉤"] = {
159254,
166322,
},
["破魔者符文"] = {
159255,
159279,
161901,
},
["凱洛茲多姆的角"] = {
159256,
159281,
},
["黑暗之門：古爾丹的自由"] = {
159260,
},
["Ping Kargath"] = {
159261,
170228,
},
["冰刃斬擊"] = {
159262,
},
["Cosmetic Water Toss"] = {
159264,
159267,
},
["極寒潰擊"] = {
159266,
},
["嚴霜腐化"] = {
159276,
},
["Summon Rexxar Summon 002"] = {
159277,
},
["與阿利歐克交談獎勵"] = {
159278,
},
["生命蘑菇"] = {
159280,
160022,
},
["解凍"] = {
159284,
159285,
159346,
159349,
422617,
422632,
},
["生命孢子"] = {
159291,
324824,
},
["活力孢子"] = {
159292,
415252,
415375,
415377,
415383,
},
["Mushroom Meter"] = {
159299,
},
["Fill Mushroom Meter"] = {
159300,
},
["擠壓"] = {
159303,
159305,
159306,
159614,
161549,
161550,
161551,
161554,
161557,
162225,
162226,
162235,
162237,
162240,
271831,
292794,
343833,
1231426,
1266800,
1283802,
1287548,
},
["Summon Great Rylak Finale"] = {
159312,
},
["琪安娜/歐林獎勵"] = {
159324,
},
["Incendiary Cancel"] = {
159331,
},
["鋼鐵意志"] = {
159336,
159337,
175429,
214105,
315933,
},
["融解"] = {
159347,
159348,
},
["不穩定彈藥喊叫"] = {
159355,
},
["凍雨"] = {
166723,
166913,
},
["熔爐烈焰"] = {
246645,
359033,
},
["Dialog Trigger"] = {
159369,
},
["烏魯卡格之死"] = {
159371,
},
["存活戰鬥"] = {
159380,
},
["Rexxar Finale - Stop Rexxar Summon Aura"] = {
159383,
},
["進階戰鬥機制"] = {
159388,
},
["操作機制"] = {
159389,
166313,
},
["冷卻時間"] = {
159390,
166314,
},
["致殘摔衝鋒"] = {
159402,
159406,
},
["召喚阿利歐克"] = {
159403,
161618,
},
["Ariok Summon Aura"] = {
159404,
},
["連段破：真氣破"] = {
159407,
},
["大槌烈酒"] = {
159414,
},
["水果籃"] = {
159411,
},
["德萊尼籃子"] = {
159420,
},
["古爾丹遮罩"] = {
159435,
164322,
},
["Summon Bleeding Shaman"] = {
159440,
},
["攻擊祭壇"] = {
159446,
},
["Bloody Ritualist Check"] = {
159447,
},
["屍體拖行"] = {
159451,
},
["Sack of Draenor Herbs（TEMP）"] = {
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
196391,
208348,
245302,
246970,
248748,
},
["腐化的心臟碎片"] = {
159477,
159478,
},
["魯莽斬擊"] = {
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
["薩滿之道"] = {
159488,
},
["噬心真菌"] = {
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
["滾地行動"] = {
159511,
},
["虛無閃電"] = {
206814,
},
["迅擊"] = {
434701,
},
["炎爆術!"] = {
159517,
},
["Chain - Sedated Rylak"] = {
159530,
},
["異界恐獸"] = {
159532,
},
["召喚鬼魂之狼"] = {
159533,
310855,
310868,
},
["玉龍之賜"] = {
159534,
232879,
},
["乘風而行"] = {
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
["召喚哥布林商人"] = {
159563,
159564,
159565,
159566,
},
["雷克薩的呼喚"] = {
159574,
},
["召喚赫拉薩"] = {
159577,
},
["Summon Hungry Wolf 001"] = {
159600,
},
["納葛蘭畜欄"] = {
159604,
},
["Nagrand Corral - Remove"] = {
159605,
},
["Toad Juice"] = {
159619,
},
["追隨者：穆維里克"] = {
159622,
},
["無盡飢餓"] = {
159631,
159632,
159700,
258876,
287664,
287665,
287668,
287669,
287674,
297294,
299492,
327823,
361741,
362581,
362582,
372441,
1238799,
1265629,
1269561,
1269568,
1269593,
1269625,
},
["Summon Rexxar Final Snip Scene"] = {
159633,
},
["大逃殺"] = {
159639,
159641,
},
["隱形生物"] = {
159645,
},
["重獲安寧"] = {
159654,
159737,
},
["博多庫魯斯食物箱"] = {
159664,
},
["武裝囚犯場景"] = {
159668,
161978,
},
["戰歌印記"] = {
159682,
},
["霜狼印記"] = {
159683,
},
["影月印記"] = {
159684,
},
["黑石印記"] = {
159679,
159685,
},
["Arm Prisoner Credit"] = {
159699,
},
["火柱目標選擇器"] = {
159705,
159712,
},
["火柱召喚"] = {
159706,
},
["火柱已滅"] = {
159717,
},
["幼犬獲釋！"] = {
159718,
161651,
},
["石鱗"] = {
159733,
},
["Unsummon Ghost Wolf"] = {
159745,
},
["裂片散射"] = {
159769,
159775,
},
["爭鬥者猛擊"] = {
159770,
},
["Bazwix Phase Aura"] = {
159771,
},
["虛無洪流光環"] = {
159774,
},
["爭鬥者速度"] = {
159780,
},
["鋼鐵之怒"] = {
159782,
},
["雄獅護盾"] = {
159783,
},
["雄獅之心"] = {
159784,
},
["Summon Anima Rexxars Mount 001"] = {
159785,
},
["風暴之斧"] = {
434603,
434609,
434610,
},
["Spawn - Spirit of Asha"] = {
159806,
},
["鋼鐵行軍"] = {
159847,
159857,
},
["霜狼援助"] = {
159891,
159994,
},
["鋼鐵戰線打擊"] = {
159922,
},
["Ability Timings Targeted"] = {
159933,
},
["死咬"] = {
159936,
362413,
},
["Ring of Fire Scene"] = {
159942,
},
["艾薩指路"] = {
159943,
},
["鋼鐵戰線防禦"] = {
159944,
},
["鎖鍊投擲"] = {
159947,
159948,
159995,
160061,
160062,
},
["鋼鐵戰線射擊"] = {
159949,
168699,
},
["鋼鐵戰線戰旗"] = {
159962,
},
["鋼鐵氣勢"] = {
159963,
},
["鋼鐵戰線炸彈"] = {
159967,
},
["魔化火焰彈"] = {
168191,
170837,
},
["Armory/MageTower Choice"] = {
159975,
160028,
176503,
176587,
},
["軍械庫前哨"] = {
159984,
159985,
160026,
160027,
176505,
176506,
176589,
176590,
180992,
180995,
},
["法師塔前哨"] = {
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
["Ed Piper's Base Raid heal"] = {
159998,
},
["鋼鐵戰線火炬"] = {
160001,
},
["Summon Anima Final Taxi"] = {
160005,
},
["火烙武器"] = {
160009,
},
["靈敏反應"] = {
160011,
358874,
},
["Quest Bang for Talador Outpost Choice"] = {
160015,
},
["召喚活力蘑菇"] = {
160021,
},
["復活中"] = {
160030,
160031,
160033,
391110,
},
["回魂中"] = {
160032,
},
["Cosmetic - Tend to Pumpkin"] = {
160037,
},
["原始敏捷"] = {
160044,
},
["岩石護甲"] = {
160048,
160049,
},
["Debug - Garrison - Push Need - Attack, Sneaky"] = {
160053,
},
["Debug - Garrison - Push Need - Attack, Approach Building"] = {
160054,
},
["鋼鐵戰線戰狼"] = {
160055,
},
["嗅出敵人"] = {
160056,
391521,
391565,
},
["狼吻"] = {
160059,
},
["致命釘刺"] = {
160060,
},
["牢不可破"] = {
160063,
},
["孢子射擊"] = {
160064,
160254,
173241,
178696,
},
["閃光爆炸"] = {
160066,
},
["放置地雷"] = {
160068,
},
["鋼鐵戰線地雷"] = {
160071,
},
["碎矛"] = {
160079,
},
["偵測生命"] = {
160081,
},
["追隨者：古羅巡者洛卡什"] = {
160086,
},
["裂片激射"] = {
160087,
160088,
160228,
},
["Flowers Picked"] = {
160091,
},
["撕裂斬"] = {
160092,
161236,
161239,
161243,
161298,
161309,
162910,
166185,
168184,
251218,
272106,
369408,
388377,
390194,
396641,
418624,
1233587,
1290138,
},
["Stealthman Tracker"] = {
160094,
},
["重捶打擊"] = {
160102,
258155,
},
["巨魔雕像"] = {
160105,
},
["Combat Elekk"] = {
160106,
},
["Test - Debug Desaturation Bug - (LWB)"] = {
160108,
},
["育母護盾"] = {
160110,
},
["熾炎之觸"] = {
160111,
},
["貪婪翻滾"] = {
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
["競技場看臺"] = {
160118,
},
["冷酷之息"] = {
160119,
},
["Shadowmoon Garrison Teleport 001"] = {
160121,
},
["肉臟需要骨頭：將骨頭丟進煮菜鍋"] = {
160122,
},
["Test Grow"] = {
160123,
},
["蓋印重壓動畫觸發"] = {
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
["鋼鐵戰線錦旗"] = {
160145,
},
["伐木機視覺效果"] = {
160146,
},
["召喚伐木機"] = {
160148,
165933,
165945,
178184,
265179,
287898,
470825,
},
["靜電扭曲"] = {
160151,
160152,
},
["瘋狂火箭"] = {
160154,
},
["Task ID: 70987 Test Cast"] = {
160155,
},
["Cosmetic - Ball & Chain (Right Foot)"] = {
160158,
},
["Maraad Cosmetic Weapon"] = {
160160,
},
["地震圖騰"] = {
204036,
223964,
},
["碎晶吐息"] = {
160164,
},
["呼叫戈倫"] = {
160172,
160173,
},
["爆裂柵門"] = {
160174,
},
["二次爆炸"] = {
160185,
},
["Summon Dwarven Mortarer"] = {
160186,
},
["手動操控"] = {
160189,
},
["泰拉蕊坦克"] = {
160192,
},
["Ley Portal"] = {
160196,
},
["之後埋雷"] = {
160202,
160270,
},
["Set Self to All Phases"] = {
160207,
},
["Keg Pack Cosmetic"] = {
160213,
},
["<DEPRECATED> Raining Blood Trigger"] = {
160215,
},
["召喚遊俠偵察者"] = {
160217,
160220,
},
["劇毒斬擊"] = {
160219,
1303443,
},
["Bloody Strikes Trigger"] = {
160223,
},
["Summon Scene"] = {
160226,
},
["沃瓦爾石毀車冷卻時間"] = {
160232,
},
["泰拉蕊坦克冷卻時間"] = {
160238,
},
["泰拉蕊攻城機具"] = {
160240,
},
["沃瓦爾石毀車"] = {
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
["黑石火棍"] = {
160253,
168913,
},
["血魄充能"] = {
160257,
256144,
292344,
},
["酸蝕衝鋒"] = {
160271,
160272,
160273,
},
["日能之雨"] = {
160274,
},
["Ner'zhul Event 2"] = {
160276,
},
["滑翔測試"] = {
160277,
},
["日能引爆"] = {
160288,
160303,
},
["水銀塗料"] = {
160286,
},
["Telaari Tank: Rain of Death - Extra Cosmetic Missiles"] = {
160289,
},
["霜鐵塗料"] = {
160291,
},
["Crit Buff"] = {
160292,
},
["酸液蝕痕"] = {
160293,
160294,
174958,
},
["呼叫砲擊"] = {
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
["毒爪"] = {
160323,
465882,
},
["Fishing Guide to Draenor - test"] = {
160327,
},
["剪除"] = {
160328,
374519,
},
["德拉諾急救術"] = {
160329,
},
["責打囚犯"] = {
160330,
},
["跳躍打擊"] = {
160334,
160335,
},
["秘法漩渦"] = {
160338,
172638,
172639,
221284,
399719,
1254342,
},
["微風跳躍"] = {
160344,
},
["劇毒衝撞"] = {
252284,
},
["閃躲行駛中的列車"] = {
160350,
},
["召喚符文視覺效果"] = {
160351,
},
["熱情毒蕈魔"] = {
160355,
},
["Tanaan Prisoner: Chain to Left Side"] = {
160356,
},
["Tanaan Prisoner: Chain to Right Side"] = {
160357,
},
["懸浮魔蕈"] = {
160361,
160362,
},
["咬臉"] = {
160364,
},
["石化崩毀"] = {
160365,
},
["召喚戰爭法師"] = {
160366,
},
["Soul Absorption Cosmetic Effect"] = {
160368,
},
["狂亂低語"] = {
160378,
},
["隱形轟擊"] = {
160380,
165472,
272522,
330936,
},
["靈敏之蕈"] = {
160385,
},
["鏡像生成"] = {
160386,
260826,
307170,
},
["復仇聖盾"] = {
1261562,
},
["Tanaan Prisoner: Chain to Right Side, Dead"] = {
160391,
},
["幻虛變換"] = {
160392,
},
["強制召喚變形軟泥怪"] = {
160393,
},
["召喚變形軟泥怪"] = {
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
["Trigger Multi Spell - Garrison Intro（Portal Summons）"] = {
160405,
},
["元素回饋"] = {
160408,
160409,
160410,
},
["地震波"] = {
160412,
},
["海潮呼喚"] = {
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
["Summon - Zipfizzle（Portal Summon）"] = {
160417,
},
["Summon - Packmule（Portal Summon）"] = {
160418,
},
["Summon - Baros Alexston"] = {
160419,
},
["心靈空明"] = {
160424,
160678,
},
["Summon - Portal Effects Bunny"] = {
160429,
},
["安撫中"] = {
160430,
248951,
262239,
268299,
280299,
281874,
291331,
360517,
369724,
401104,
410979,
439542,
446143,
467140,
1233868,
},
["燃燒反射"] = {
160433,
},
["無定猛擊"] = {
160439,
160443,
171890,
},
["隱形武器"] = {
160440,
},
["孢子射擊者"] = {
160446,
163594,
324825,
},
["鮮美的肉"] = {
160448,
160449,
160450,
160459,
160461,
},
["Play Client Scene: Cordana Gul'dan Accept"] = {
160451,
},
["吃飽睏倦"] = {
160464,
},
["Client Scene - Cluster Explosions"] = {
160466,
},
["受驚錯亂"] = {
160469,
},
["Nagrand Vehicle: Loot Corpses"] = {
160482,
},
["Nagrand Vehicle: Open Objects"] = {
160483,
},
["灼燒汁液"] = {
160484,
160485,
},
["Missile Swarm Test"] = {
160486,
},
["駭牙之死"] = {
160499,
160504,
},
["艾斯蘭神器"] = {
160500,
},
["TEST - Kill Credit Highmaul Ogres"] = {
160501,
},
["TEST - Force Kill Credit Highmaul Ogres"] = {
160502,
},
["痛苦的靈魂"] = {
160508,
166452,
188948,
199425,
213897,
213898,
214744,
216695,
216961,
347148,
1291793,
1291795,
},
["遁入黑暗"] = {
160510,
1322131,
},
["法術"] = {
160511,
209580,
311916,
},
["葛羅莉雅的絕妙滑翔糖"] = {
160514,
},
["暗影跳躍"] = {
160517,
1247078,
1247115,
1247117,
},
["Kargath Trigger Cosmetic Aura"] = {
160519,
},
["Play Client Scene: Dagg Freed"] = {
160520,
160588,
},
["臭氣沖天"] = {
160521,
163973,
164754,
289026,
410800,
},
["Void Wolf Aura - Vertex Color & Alpha"] = {
160524,
},
["Void Wolf Aura - Eyes and Void Form"] = {
160525,
},
["虛無骷髏光環"] = {
160530,
160531,
165419,
},
["冰霜動盪"] = {
341904,
341905,
341906,
394823,
},
["無畏之怒"] = {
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
["暗影裂隙"] = {
160589,
196639,
219107,
322566,
322571,
394235,
440208,
441806,
441808,
455671,
},
["無定之風"] = {
426921,
},
["製造傳家寶"] = {
160597,
},
["Shattered Hand: Run to Hill"] = {
160601,
},
["Garrison - Event - Attack - Destroyed Icon"] = {
160602,
},
["釋放囚犯"] = {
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
166213,
166214,
167022,
167023,
172113,
172630,
197448,
197449,
211429,
236504,
240591,
241438,
257814,
265644,
326925,
1249239,
},
["Talonpriest Channel"] = {
160605,
},
["正式版本"] = {
160606,
},
["Garrison - Attack - Enemy - Has Torches（grenades）"] = {
160634,
},
["Talonpriest Shadow-Form"] = {
160636,
},
["無定烈焰"] = {
279900,
},
["牢籠偽裝"] = {
160640,
174083,
},
["樹木偽裝"] = {
160645,
},
["冥淵飛彈"] = {
160649,
},
["虛空之門關閉"] = {
160652,
},
["雙頭偽裝"] = {
160653,
},
["奧奇奈攻城武器"] = {
160655,
},
["Summon Horde Lumberjack"] = {
160657,
},
["Hypnocroak Cosmetics"] = {
160658,
},
["山卓斯之焰"] = {
160697,
160700,
160706,
160709,
},
["TEST - Summon Trap - JMC"] = {
160661,
},
["震壁咆哮"] = {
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
["滾動箱子"] = {
160665,
},
["TEST - Aura of Stealth - JMC"] = {
160667,
},
["酸液灼燒"] = {
1264442,
},
["TEST - Movement Aura Cast - JMC"] = {
160669,
},
["TEST - Aura of Ghost - JMC"] = {
160670,
},
["虛無褻瀆波"] = {
160673,
},
["虛無褻瀆"] = {
160675,
309777,
},
["Void Channelling"] = {
160677,
167217,
255522,
},
["箱之光"] = {
160691,
},
["虛無鞭笞"] = {
267963,
309698,
309702,
312690,
1252436,
1282665,
},
["Garrison - Event - Clear Random Events, Stage 2"] = {
160701,
},
["黑石迫擊砲彈"] = {
160702,
160965,
},
["黑石手榴彈"] = {
160703,
160997,
},
["追蹤砲彈"] = {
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
["腐蝕能量"] = {
160720,
},
["符文充能"] = {
160721,
174415,
},
["血肉盛宴"] = {
208230,
216421,
216423,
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
["鎖定黑色天空"] = {
160785,
},
["日誌"] = {
160787,
433948,
},
["艾斯蘭貨幣兌換商"] = {
160798,
},
["Summon - Shelly Hamby （Portal）"] = {
160800,
},
["Summon - Jarrod Hamby（Portal）"] = {
160801,
},
["Garrison - Attack - Enemy - Has Bombs"] = {
160803,
},
["Garrison - Event - Toggle Stage 2"] = {
160804,
},
["開始競技場決鬥"] = {
160805,
160806,
160807,
160808,
160809,
},
["見招拆招"] = {
160810,
195425,
232045,
232245,
382938,
},
["Throw Torch (Artillery)"] = {
160812,
},
["Summon Velen 001 (Walk to Garrison)"] = {
160815,
},
["Item - Attacks Proc Critical Strike"] = {
165838,
},
["Olin Combat Anim"] = {
160820,
},
["Garrison - Event - Roll Random Event, Stage 2 (Force Artillery)"] = {
160821,
},
["呼喚血牙野豬"] = {
160822,
},
["爆衝釋放"] = {
160823,
160827,
160833,
},
["呼喚剃骨鳥"] = {
160824,
},
["治療玩家"] = {
160825,
},
["送出事件"] = {
160831,
161046,
161047,
161051,
161054,
161055,
161058,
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
180497,
181030,
181109,
181110,
181111,
181898,
182386,
182394,
182396,
182397,
182402,
182403,
182553,
182555,
183177,
183178,
183184,
183186,
183380,
183382,
183387,
183388,
183714,
183716,
184208,
186395,
186664,
186707,
187046,
188834,
189678,
191345,
191356,
196066,
196399,
196825,
196826,
196886,
196887,
197120,
197337,
197338,
197339,
197340,
197519,
197770,
199316,
199326,
199605,
199632,
199757,
200096,
201320,
202280,
202492,
202962,
204124,
204129,
204130,
204131,
204191,
204193,
204194,
204200,
204202,
204203,
204815,
205130,
205193,
205194,
205195,
207950,
208312,
208315,
208316,
208317,
208324,
208491,
208496,
208982,
209101,
209815,
210200,
210527,
210530,
212651,
214745,
214943,
215091,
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
261650,
270300,
270301,
272335,
291780,
292497,
307045,
307522,
307921,
315816,
340610,
341376,
349639,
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
["Trigger Multi Spell - Garrison Intro（Walk to Garrison）"] = {
160856,
},
["Summon Yrel 001 (Walk to Garrison)"] = {
160857,
},
["酸性腺體"] = {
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
["召喚納茲格雷爾"] = {
160892,
},
["鎖鍊投擲NPC擊倒"] = {
160904,
},
["卡拉能量"] = {
160909,
160936,
},
["存入木材"] = {
160910,
160926,
},
["塞林的直升機"] = {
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
["交還艾斯蘭聯盟貨幣"] = {
160922,
},
["Operation: Surprise Party: Copter Mini-Explosion"] = {
160923,
},
["Play Scene: End Camera"] = {
160931,
},
["Cancel Weather（Rainstorm, Snowstorm）"] = {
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
["追隨者：達戈"] = {
160946,
},
["追隨者：琪安娜‧月影"] = {
160947,
},
["高爐"] = {
160950,
},
["追隨者：歐林‧棕皮"] = {
160951,
},
["伊芮爾之盾"] = {
160955,
},
["Yrel's Glowy Aura"] = {
160956,
},
["Player Health Tracker - MRN"] = {
160970,
},
["偷蛋賊"] = {
160977,
161770,
},
["秘法哨衛"] = {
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
["挑戰！"] = {
160991,
192120,
192121,
},
["競技場爭奪者"] = {
160992,
},
["劍魚湯"] = {
161001,
},
["烤劍魚"] = {
161002,
},
["擲蛋於地"] = {
161005,
},
["聯盟幻影"] = {
161008,
},
["架設砲塔"] = {
161012,
165324,
},
["部落幻影"] = {
161013,
},
["摩莫爾或許知道：垂降繩索 - 下"] = {
161016,
},
["摩莫爾或許知道：垂降繩索光束"] = {
161018,
},
["Garrison - Event - Danger - Gather at Garrison Owner"] = {
161019,
},
["Cosmetic - Slap"] = {
161022,
},
["來玩吧!"] = {
161023,
},
["Play Scene: Ga'nar Arrives at Beach [Flag Quest]"] = {
161024,
},
["珀西的卷軸"] = {
161028,
},
["血濃於水"] = {
161029,
161030,
},
["卡拉的降臨"] = {
161032,
},
["Kill Credit - Shadowmoon Valley 6.0 - Garrison Intro - Establish you Garrison"] = {
161033,
},
["調幅"] = {
161037,
210874,
263817,
263823,
431605,
473480,
473481,
},
["卡拉的防禦"] = {
161045,
},
["瑞薩德的卷軸"] = {
161061,
},
["召喚寇達娜"] = {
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
["狂亂的憎惡體"] = {
161072,
},
["聯盟召喚光環"] = {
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
["B計畫！"] = {
161091,
163927,
},
["失控暴走"] = {
161092,
},
["Holding Bucket"] = {
161095,
},
["秘法裂縫"] = {
388547,
388651,
},
["秘法虹吸"] = {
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
["卡拉的勝利"] = {
161114,
},
["K'ara's Triumph Visual"] = {
161115,
161116,
161130,
161138,
161151,
},
["競技場看臺清場"] = {
161118,
},
["Keli'dan FX Scene"] = {
161119,
},
["魔指恐懼"] = {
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
["摧毀明晰藥劑"] = {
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
["小豬衝撞"] = {
161158,
},
["黑石彈藥"] = {
161159,
167709,
167716,
167721,
},
["衝鋒搜索"] = {
161160,
},
["召喚歐林"] = {
161166,
},
["召喚莉雅德倫"] = {
161167,
},
["部落召喚光環"] = {
161168,
},
["Liadrin Summon Aura"] = {
161169,
},
["Shields Down!: Arkonite Shield - Play Scene"] = {
161171,
},
["護子心切"] = {
161182,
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
["微風疾襲"] = {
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
["進食時間"] = {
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
["衰弱凝視"] = {
177660,
},
["Saberon Prisoners - Interaction Spell"] = {
161201,
},
["碎身亂舞"] = {
161206,
},
["邪血藥水"] = {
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
},
["要塞附魔"] = {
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
["肉槌爆炸01"] = {
161219,
},
["肉槌爆炸02"] = {
161221,
},
["肉槌爆炸03"] = {
161227,
},
["召喚赫頓特隆"] = {
161228,
161285,
},
["Debug - Garrison - Create Townie, Male, Orc"] = {
161240,
},
["Area 1"] = {
161244,
},
["Area 2"] = {
161245,
},
["Area 3"] = {
161246,
},
["Area 4"] = {
161247,
},
["Area 5"] = {
161248,
},
["Area 6"] = {
161249,
},
["原始突襲"] = {
161256,
171422,
184105,
},
["Flame Breath Stalker"] = {
161262,
},
["[PH] Test"] = {
161265,
},
["召喚巴茲維斯"] = {
161280,
161432,
},
["從恐軌列車掉下"] = {
161289,
178486,
},
["魔翼之炎"] = {
161291,
},
["斷層之決"] = {
161292,
},
["碎鐵者之怒"] = {
161293,
},
["虐牙迅捷"] = {
161294,
},
["Glitterwing Cosmetics"] = {
161296,
},
["衝擊噴吐"] = {
161299,
161304,
},
["馬栓鎖鍊"] = {
161300,
},
["黏液噴吐"] = {
161311,
161314,
},
["滲液噴吐"] = {
161317,
161319,
161321,
161322,
1291993,
},
["Cosmetic Flamethrower"] = {
161320,
},
["爆炸噴吐"] = {
161325,
161327,
},
["Garrison - Orc Male - Carrying Lumber"] = {
161329,
},
["催生噴吐"] = {
161342,
161344,
},
["Jump To Second Floor"] = {
161347,
},
["Jump To Third Floor"] = {
161348,
},
["自然噴射"] = {
161349,
},
["Morketh's Cage Open"] = {
161352,
},
["追隨者：『劍刃』蘭崔索"] = {
161361,
},
["Garrison - Attack -  Leadership (Reinforcements) Bar - Alliance"] = {
161374,
},
["Garrison - Attack - Reinforcements Bar - Branch"] = {
161375,
},
["被咬"] = {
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
["調換"] = {
1255971,
1264545,
1266608,
},
["Create Garrison Blueprint - Alchemy, Level 1"] = {
161400,
164105,
},
["製作要塞藍圖 - 鍛造1級"] = {
161401,
},
["製作要塞藍圖 - 珠寶設計1級"] = {
161402,
},
["製作要塞藍圖 - 銘文學1級"] = {
161403,
},
["製作要塞藍圖 - 裁縫1級"] = {
161404,
},
["製作要塞藍圖 - 附魔1級"] = {
161405,
},
["製作要塞藍圖 - 製皮1級"] = {
161407,
},
["製作要塞藍圖 - 工程學作坊等級1"] = {
161408,
},
["阿諾克地區發現"] = {
161410,
},
["釋放法能：冰霜"] = {
172813,
},
["Garrison - Fishing Shack - Create Fish Shipment"] = {
161412,
},
["開始戰鬥"] = {
161415,
161426,
317307,
317319,
},
["Teach Taxi Node: Wor'gol"] = {
161419,
},
["召喚摩克斯"] = {
161420,
162188,
162189,
162192,
162331,
},
["在格鬥場中"] = {
161423,
178129,
},
["星根塊莖"] = {
161427,
},
["No Mirror Image Test"] = {
161434,
},
["Create Pristine Star Lily"] = {
161435,
},
["毒液噴射週期性增益"] = {
161436,
},
["任務： 霜火巡邏"] = {
161438,
},
["影月幻象"] = {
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
["彈跳噴吐"] = {
161443,
161462,
},
["Test for Jon"] = {
161454,
},
["<配方樣本>"] = {
161455,
},
["AI Minion Clear Target"] = {
161456,
},
["彈跳泥漿"] = {
161468,
161470,
},
["彈跳軟泥"] = {
161475,
161476,
161478,
},
["盲目之贖"] = {
176773,
},
["不定彈跳"] = {
161483,
161485,
},
["召喚閒置的鋼鐵伐木機"] = {
161488,
161489,
},
["狂熱的防衛者"] = {
161493,
},
["Garrison Building Skip Construction Time - Large Plot 1"] = {
161494,
},
["彈跳種子"] = {
161505,
161507,
},
["腐惡吐息"] = {
261716,
290241,
},
["垂直懸掛"] = {
161514,
161516,
},
["機械訓練假人"] = {
161522,
},
["Shooting Gallery Client Scene"] = {
161523,
278470,
},
["離開砲塔"] = {
161529,
},
["狂暴孢子"] = {
161532,
},
["咬嚼"] = {
161533,
177654,
200506,
204727,
219167,
226169,
251721,
253408,
254981,
255595,
256504,
266285,
275100,
289491,
450440,
456138,
456271,
471076,
1227962,
1232610,
1236494,
1244258,
1295920,
1310257,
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
["暗影病疫"] = {
161542,
170694,
170695,
},
["蝦蟆油"] = {
161544,
},
["召喚納杜爾"] = {
161546,
},
["金魚草藥劑"] = {
161548,
},
["Garrison - Orc Male - Carrying Stone"] = {
161555,
},
["拔羽毛"] = {
161556,
},
["散射能量"] = {
161558,
161589,
},
["Ping Peon"] = {
161566,
},
["充電吐息"] = {
161569,
162239,
},
["Ping Peasant"] = {
161573,
},
["滿溢能量"] = {
161700,
263972,
390218,
394195,
},
["突進衝擊"] = {
161575,
161579,
},
["Spore Spawn"] = {
161593,
},
["鋼鐵踐踏"] = {
161602,
161603,
161604,
161615,
161616,
161617,
},
["血盆"] = {
161606,
},
["花語"] = {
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
["熔岩彈"] = {
161631,
},
["Ping Pylon - Insert Crystal [INTERNAL ONLY]"] = {
161636,
},
["登上祭壇"] = {
161637,
},
["碎片生成"] = {
161639,
},
["拿著水晶"] = {
161644,
},
["變色龍"] = {
161645,
163702,
163703,
163704,
165400,
165453,
165454,
165457,
},
["召喚晶簇碎片"] = {
161649,
},
["Summon Root Effect Bunny"] = {
161657,
},
["隆隆天雷"] = {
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
["Summon Hataaru"] = {
161671,
},
["摩莫爾或許知道：垂降繩索 - 上"] = {
161672,
},
["爆炸長矛"] = {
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
["召喚大法師卡德加"] = {
161686,
161737,
161749,
161752,
161753,
180394,
182193,
199896,
},
["Ping Tiger"] = {
161687,
161688,
},
["遺棄哭嚎"] = {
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
},
["Bleeding Hollow: Khadgar Leaves"] = {
161695,
},
["熔岩裝飾雕像"] = {
161696,
161698,
},
["石化的弟兄"] = {
161697,
},
["召喚祈倫托守護者"] = {
161704,
161751,
},
["Primary Pylon Powerup Effects"] = {
161706,
},
["Disenchant Helper (DO NOT DISPLAY)"] = {
161710,
},
["退！"] = {
161714,
169789,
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
["精華同步"] = {
161724,
},
["召喚第一水晶塔"] = {
161725,
},
["召喚第二水晶塔"] = {
161726,
},
["召喚第三水晶塔"] = {
161728,
},
["可拾取"] = {
161733,
},
["馱運野豬"] = {
161734,
},
["召喚鐵刺奪天獸載具"] = {
161738,
},
["給予鍊金術任務"] = {
161739,
},
["Cosmetic - SitChairLow and Eat Meat Breakable"] = {
161740,
},
["召喚盧瑞斯"] = {
161741,
162384,
},
["舉起抗議標語"] = {
161764,
},
["鐵斧"] = {
161765,
},
["6FX Bonfire"] = {
161766,
252723,
},
["守護寶珠"] = {
161767,
161768,
},
["Bleeding Hollow: Kilrogg Reveal"] = {
161771,
},
["焚化氣息"] = {
161882,
161883,
161884,
},
["臭氣瓦斯"] = {
161774,
},
["召喚咒術師盧瑞斯"] = {
161776,
161777,
161897,
162326,
162327,
162328,
},
["黑龍王子的凝視"] = {
161780,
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
["召喚星界僕從"] = {
161793,
},
["悍勇之心"] = {
161795,
},
["雷霆氣息"] = {
171914,
371276,
},
["召喚蒼月凝星者"] = {
161799,
},
["劇毒唾液"] = {
161811,
161824,
161827,
204970,
204973,
},
["浩浩天雷"] = {
161817,
161819,
},
["召喚哥布林挖掘者"] = {
161829,
161830,
161831,
161832,
},
["冰縛之網"] = {
161844,
161852,
},
["轟天雷"] = {
161849,
161871,
273076,
280400,
},
["扳毀的倉儲報告"] = {
161864,
},
["史卡吉特的倉儲報告"] = {
161866,
},
["召喚惱人的小鬼"] = {
161872,
},
["綿綿天雷"] = {
161875,
161876,
},
["雷電交擊"] = {
161879,
161881,
312737,
312744,
313755,
},
["Garrison - Cosmetic - Orc - Accessory"] = {
161885,
},
["驗證"] = {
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
["崩解領域"] = {
161889,
161934,
162325,
162779,
},
["噴霜"] = {
161895,
161896,
},
["召喚卡德加"] = {
161898,
161916,
189902,
191739,
202367,
230064,
},
["Take the Hill: Summon Aura"] = {
161899,
},
["Garrison - Force Banter"] = {
161908,
},
["Generic - Face Random StringID (100 yds)"] = {
161917,
},
["復仇者之怒"] = {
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
["咬穿"] = {
161933,
170489,
},
["召喚咒護師貝馬拉"] = {
161935,
161936,
161942,
162780,
162781,
162786,
},
["痛咬"] = {
161939,
},
["火焰戒律"] = {
161945,
},
["一般觸發器"] = {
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
415411,
},
["The Crone: Summon Reshad Actor Outro"] = {
161951,
},
["Shadow Terror Arrival"] = {
161954,
},
["噬嚙"] = {
161967,
},
["召喚哥布林抗議者"] = {
161958,
161959,
161960,
161961,
161962,
161964,
},
["召喚黑暗亡魂"] = {
161963,
},
["召喚工頭薩茲威斯"] = {
161965,
},
["The Crone: Summon Percy Actor Outro"] = {
161966,
},
["清除所有變身、變形和鏡像"] = {
161969,
},
["噬穿"] = {
161970,
161971,
1290565,
},
["痛噬"] = {
161973,
161975,
270424,
270425,
270427,
},
["士官製造區域觸發"] = {
161976,
},
["Strike Broken Scene"] = {
161977,
},
["噬咬"] = {
161979,
161982,
278671,
427996,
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
["鋼鐵狂怒"] = {
161985,
},
["鋼鐵劫掠"] = {
161987,
161989,
162000,
162458,
162459,
},
["Cosmetic Green Fire - MRN"] = {
161988,
179802,
},
["Hataaru Tracking Aura"] = {
161993,
},
["輸送帶"] = {
162011,
},
["英勇鼓舞"] = {
162026,
184264,
234042,
299825,
419179,
},
["上尉製造區域觸發"] = {
162027,
},
["靈魂灌注"] = {
323463,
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
["旋轉長矛"] = {
162055,
162057,
162058,
},
["尾巴"] = {
162073,
255372,
255373,
},
["深度衝擊"] = {
162102,
1254857,
},
["Permanent Feign Death (Burned)"] = {
162084,
},
["灌魔鐵斧"] = {
162085,
162090,
162091,
162092,
},
["Garrison - Attack - Assign Invasion Kill Credit"] = {
162094,
},
["場景：旋翼機搬運木箱"] = {
162103,
},
["裂地之擊"] = {
162111,
277310,
277311,
289585,
289586,
},
["掙脫"] = {
162115,
303675,
341409,
341410,
417462,
},
["抵達格莫爾"] = {
162117,
},
["Cosmetic - Fire FX - Smoldering"] = {
162121,
180075,
},
["智慧型蓋印"] = {
162123,
},
["智慧型蓋印機"] = {
162124,
162223,
162690,
162730,
},
["坍塌的地板"] = {
162125,
},
["場景：取物旋翼機搬運木箱"] = {
162126,
},
["Warm Up Fate of Karabor Scenario"] = {
162129,
},
["選擇精通"] = {
162134,
171738,
183257,
},
["Despawn Self and Summons"] = {
162159,
},
["階段 2 - 跳躍"] = {
162161,
},
["制高點"] = {
162162,
},
["促使波爾卡衝鋒"] = {
162164,
},
["Grappling Hook and rope aura"] = {
162168,
},
["繩鉤和繩索"] = {
162169,
162173,
162330,
},
["更好位置"] = {
162171,
162571,
},
["在換位期間定身"] = {
162172,
},
["取回補給任務追蹤"] = {
162176,
162177,
162931,
162932,
},
["重拾珍貴的財產任務追蹤"] = {
162178,
162179,
162928,
162929,
},
["強行通關任務追蹤"] = {
162180,
162181,
162926,
162927,
},
["究極地精軍用小刀"] = {
169140,
},
["彈跳掃擊"] = {
162227,
},
["灼熱護甲"] = {
162231,
177705,
},
["召喚蟾蜍守護者"] = {
162241,
},
["惡魔之咬"] = {
162243,
190226,
344859,
472554,
},
["炙燒護甲"] = {
162249,
},
["卷軸"] = {
162250,
174779,
275480,
275628,
},
["天槌神器"] = {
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
["摧毀傳送門"] = {
162268,
164131,
195570,
195572,
227788,
},
["Scene: Morketh Scale Wall"] = {
162269,
},
["破地猛擊"] = {
162467,
162472,
162972,
163933,
170573,
369335,
388310,
392364,
392365,
1259111,
1259112,
1259115,
},
["Challenge of the Masters: Blade Pulled Horde Kill Credit"] = {
162272,
},
["大發「慈悲」"] = {
162273,
170792,
},
["活動山峰"] = {
162287,
},
["凝聚"] = {
162288,
162893,
407876,
411932,
},
["入骨之擊"] = {
162295,
222789,
1270709,
1270840,
},
["活化岩石"] = {
162302,
162303,
162305,
162307,
},
["霜雪暴"] = {
162309,
211712,
},
["已變形"] = {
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
["安全通路"] = {
162315,
},
["摧毀星界水晶"] = {
162316,
},
["Quest Complete - Tracking Quest - Stealthed Rangari"] = {
162317,
},
["Empowering Roar"] = {
162321,
},
["Permanent Feign Death (Untrackable, Uninteractible, Immune)"] = {
162323,
},
["尤維特炸彈"] = {
162332,
177455,
},
["標記投石車"] = {
162352,
162354,
162430,
162515,
162550,
},
["Garrison - Cosmetic - Added Currency"] = {
162368,
},
["飛彈艙"] = {
162372,
},
["歸於塵土"] = {
162373,
162374,
},
["Flagquest"] = {
162389,
},
["消耗阿斯塔皮礦簇"] = {
162401,
},
["X21-01A飛彈彈幕"] = {
162407,
},
["放心"] = {
162410,
},
["在扭曲虛空中"] = {
162427,
172082,
172330,
230298,
},
["召喚熔岩軟泥怪"] = {
162429,
162453,
162454,
162456,
167372,
167376,
167377,
167378,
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
["召喚阿斯塔皮礦簇"] = {
162449,
},
["Throw (Garrison Ambient)"] = {
162461,
},
["Cosmetic - Spirit Rises from the Corpse (Not on player)"] = {
162462,
},
["無定漂泊"] = {
162465,
162466,
},
["召喚烏拉"] = {
162470,
},
["召喚聯盟士兵"] = {
162943,
},
["Garrison - Goblin Explosive Charge"] = {
162473,
},
["Garrison - Goblin Explosive Charge - Detonate"] = {
162474,
},
["地殼劇變"] = {
178568,
},
["鋼鐵陷阱"] = {
162480,
162487,
162488,
162496,
167724,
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
["組合城鎮破壞者結構圖"] = {
162483,
162484,
162485,
162486,
},
["狩獵開始"] = {
162497,
261149,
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
["拾起土蠶"] = {
162517,
},
["地柱術"] = {
162518,
162519,
162520,
162522,
166024,
171045,
},
["孵化伊奇的蛋"] = {
162521,
},
["銅牆鐵壁"] = {
162523,
162547,
253428,
},
["翠玉清風"] = {
457397,
},
["奇特彈藥"] = {
162534,
},
["撒塔斯事件熱身戰"] = {
162535,
},
["毒液彈"] = {
162537,
173831,
},
["冰凍彈"] = {
162539,
173833,
205785,
},
["黑石：揭露黑手"] = {
162540,
},
["Periodic Taunt Impact (Head - Orange - No Sound)"] = {
162542,
162544,
},
["TEMPLATE - Gender Specific Transform"] = {
162549,
},
["變成食人妖"] = {
162551,
},
["無盡之夜"] = {
162552,
},
["變形阿格利"] = {
162553,
},
["帷幕背後"] = {
162563,
},
["Trillium Geode Death Tracker"] = {
162566,
281709,
},
["召喚祈倫托巫術師"] = {
162567,
162643,
162646,
},
["破源者之力"] = {
162569,
},
["飛彈煙幕"] = {
162572,
},
["提供結構圖"] = {
162573,
},
["烈焰團"] = {
162576,
162577,
216375,
},
["協助矮人"] = {
162575,
},
["Garrison Activate Building Test"] = {
162582,
},
["星界滅殺"] = {
162586,
162597,
},
["AICast Targetting Template"] = {
162587,
170119,
},
["毒煙藥膏"] = {
162589,
162600,
},
["消耗孢子"] = {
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
["淨化月光"] = {
162620,
162652,
},
["壓下引爆器"] = {
162626,
},
["消化獵物"] = {
162636,
},
["召喚加爾洛克"] = {
162645,
},
["升起護盾！泰拉蕊水晶在發光！"] = {
162648,
},
["召喚阿格利"] = {
162650,
},
["Summon Agrea Aura"] = {
162654,
},
["Ashran Currency Reset"] = {
162656,
},
["山峰裂片"] = {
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
},
["Debug - Garrison - Push Need - Skaggit Becomes a Townie"] = {
162669,
},
["山脈微粒"] = {
162674,
},
["會漏的火藥桶"] = {
162676,
},
["荒野秘能"] = {
162687,
},
["視野"] = {
162680,
187396,
229485,
229594,
229609,
},
["Cancel Vision"] = {
162681,
162755,
162756,
},
["黑石：水壩員工場景"] = {
162685,
},
["蓋印機碰撞"] = {
162691,
162731,
},
["斷層"] = {
162694,
374335,
374790,
},
["血爪繩索"] = {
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
["Carrying Crate"] = {
162706,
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
["召喚迅雨"] = {
162716,
},
["被魚叉擊中的恐懼烏鴉"] = {
162717,
},
["Cosmetic Cave Fog"] = {
162719,
},
["釋放歐林"] = {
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
["Warm Up Battle for Shattrath Scenario"] = {
162733,
},
["測試法術"] = {
162734,
164003,
392261,
},
["巫王的呼喚"] = {
162735,
162736,
162737,
},
["完工"] = {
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
},
["Not Without My Honor: Alliance - Open Fake Chest Kill Credit"] = {
162766,
},
["斷筋後空翻"] = {
162769,
},
["Arakkoa Holding Scroll"] = {
162770,
},
["Play Client-Side Scene: Head Toward Shattrath"] = {
162771,
},
["巨像怒吼"] = {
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
["召喚貝馬拉"] = {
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
["死敵夢魘"] = {
162801,
},
["Nightmare Aggro Visual"] = {
162804,
},
["Nightmare Orb Spawn Flavor"] = {
162888,
},
["大地之賜"] = {
162894,
162895,
},
["緊急降落傘"] = {
162898,
276838,
339156,
},
["Scene: The Only Way to Travel"] = {
162900,
163628,
},
["戰鬥士氣"] = {
162902,
},
["附魔之塵"] = {
162948,
},
["Cosmetic - Sleep Zzz Breakable, Low"] = {
162907,
},
["邪毒之血"] = {
162908,
202314,
},
["未來諭示"] = {
162913,
},
["酋長精神"] = {
162915,
},
["鋼鐵力量"] = {
162917,
469769,
},
["夢魘灼火"] = {
162919,
193395,
},
["啄擊"] = {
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
["鴉鳴"] = {
162922,
162924,
},
["混亂夢魘"] = {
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
["召喚米歐"] = {
162944,
162945,
163646,
163655,
},
["割裂脊刺"] = {
162949,
162951,
165115,
169585,
},
["加入魔古山的守護者的佇列"] = {
162952,
},
["加入秘法寶庫的佇列"] = {
162953,
},
["加入恐懼門徑的佇列"] = {
162954,
},
["加入杉齊爾的夢魘的佇列"] = {
162955,
},
["加入豐泉台的佇列"] = {
162956,
},
["加入贊達拉的最後防線的佇列"] = {
162957,
},
["加入遺忘深淵的佇列"] = {
162958,
},
["加入血肉塑形大廳的佇列"] = {
162959,
},
["加入風暴之巔的佇列"] = {
162960,
},
["加入恆憂谷的佇列"] = {
162961,
},
["加入懲戒之門的佇列"] = {
162962,
},
["加入地下要塞的佇列"] = {
162963,
},
["加入霸權隕落的佇列"] = {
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
["熾熱突圍者"] = {
162971,
},
["旋轉打擊"] = {
162974,
},
["夢魘馬栓"] = {
163022,
},
["嘶嘶聲"] = {
162981,
275745,
},
["Area Trigger - Botani Bloom"] = {
162983,
},
["Blackrock: Backup Building Explosion"] = {
162988,
},
["強化突圍者"] = {
162989,
},
["Sleepy Splash"] = {
162991,
},
["晶化"] = {
207885,
309463,
342531,
},
["召喚伊克提斯"] = {
162993,
},
["夢魘韁繩"] = {
162997,
},
["超級充能突圍者"] = {
163002,
},
["爆破突圍者"] = {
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
["Cosmetic - Combat Attack Offhand（Thrust）（No Target）"] = {
163012,
},
["戰鑄夢魘戰馬"] = {
163016,
},
["地之調和"] = {
163018,
},
["風之調和"] = {
163019,
},
["火之調和"] = {
163020,
411650,
},
["水之調和"] = {
163021,
},
["破碎之手：橋梁爆破"] = {
163023,
},
["游離的生命精華"] = {
163026,
163027,
},
["Felbreaker Channeling"] = {
163028,
},
["Escaping Life Essence Area Trigger"] = {
163029,
},
["加入圍攻龍眠神殿的佇列"] = {
163031,
},
["加入死亡之翼隕落的佇列"] = {
163032,
},
["Summon Snowfury (Spawned)"] = {
163033,
},
["Shattered Hand: Felbreaker FX"] = {
163034,
},
["狂奔打擊"] = {
163035,
},
["跳下"] = {
163036,
190857,
190862,
199132,
200948,
200972,
218382,
312655,
320569,
431092,
},
["Bubble Effect (Until Canceled)"] = {
163038,
},
["蒼白硫酸"] = {
163042,
},
["追隨者：博學者克雷拉斯"] = {
163043,
},
["追隨者：博學者塞瑞娜"] = {
163044,
},
["蒼白炸彈"] = {
163047,
163051,
},
["召喚塞司之子"] = {
163049,
},
["Garrison - Attack - Complete Kill Credit"] = {
163052,
},
["激奮咆哮"] = {
163054,
169775,
},
["Purple Bonfire"] = {
163055,
163056,
},
["丟出水桶"] = {
163060,
217784,
},
["Bringing Down the Canyon (Fire)"] = {
163066,
},
["Garrison - Goblin Explosive Charge - Detonate Precast Advert"] = {
163067,
},
["石化的教徒"] = {
163068,
163072,
170444,
},
["Bringing Down the Canyon (Air)"] = {
163069,
},
["精雕細琢的雕像"] = {
163070,
},
["Bringing Down the Canyon (Earth)"] = {
163071,
},
["惡魔之魂"] = {
1238675,
1238676,
},
["衰弱感染"] = {
163074,
278190,
},
["老練度"] = {
163076,
},
["擲石"] = {
163077,
191509,
191530,
275665,
},
["Permanent Feign Death ( Untrackable) (no Stun)"] = {
163090,
},
["Permanent Stun (No Visual)"] = {
163091,
},
["Cosmetic - Amber Gas State"] = {
163094,
},
["灌魔"] = {
163095,
214336,
},
["Enchanted Armament - Periodic"] = {
163096,
},
["借武器"] = {
163104,
163117,
163118,
163131,
},
["Ping Trash Shaman"] = {
163105,
},
["Don't Imbue Aura"] = {
163106,
},
["菲歐娜的治療"] = {
163107,
},
["索菲里歐斯"] = {
163108,
},
["Force Cast - Wake up the Gnome"] = {
163114,
},
["忠於任務"] = {
163121,
163125,
},
["骨製吉他"] = {
163123,
},
["Tiger Trigger"] = {
163128,
163129,
},
["Summon - Paralyzed Herbalist"] = {
163132,
},
["召喚鋼鐵部落戰獸載具"] = {
163139,
163158,
},
["召喚噬心真菌"] = {
163141,
},
["召喚真菌食肉者"] = {
163142,
},
["關閉中"] = {
163144,
163346,
185904,
201919,
203297,
206722,
235820,
240933,
243086,
251684,
285353,
298538,
298555,
298557,
322744,
374872,
407415,
439889,
440034,
1230535,
1247229,
1249674,
},
["暗黑符文"] = {
163145,
},
["高階鴉語者"] = {
163148,
},
["收集爪子"] = {
163150,
},
["附魔武裝"] = {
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
["焦黑龍鱗"] = {
163216,
},
["靈魂研磨"] = {
163165,
163238,
163239,
},
["深海鱗片"] = {
163218,
},
["稜彩鱗片"] = {
163220,
},
["Ominous Portents: Generic Quest Zone-Specific 23 Invisibility"] = {
163172,
},
["玄牛雕像"] = {
163177,
},
["冰結龍鱗"] = {
163222,
},
["死亡偵測"] = {
163184,
},
["設定戰利品"] = {
163185,
},
["奈幽蟲族甲殼"] = {
163223,
214493,
214494,
},
["Pause (1 second)"] = {
163187,
},
["蟄猛巨蟲鱗片"] = {
163224,
},
["厚裂蹄皮"] = {
163225,
},
["水晶灌注皮革"] = {
163226,
},
["魔化鱗片"] = {
163228,
},
["最終烈焰"] = {
1258738,
1258739,
1260083,
1260092,
1260520,
1264704,
1264705,
},
["魔化皮革"] = {
163229,
},
["布沃特的錘子"] = {
163197,
},
["虛空龍鱗"] = {
163230,
},
["眼鏡蛇鱗"] = {
163231,
},
["風鱗"] = {
163232,
},
["做筆記"] = {
163207,
164999,
256935,
298877,
315292,
343476,
473322,
473325,
474260,
474672,
},
["Throw (Garrison Ambient), Axe Sticks"] = {
163213,
},
["要塞環境，斧柄，正中紅心"] = {
163217,
},
["反射稜石"] = {
163260,
},
["要塞環境，斧柄，選擇位置"] = {
163221,
},
["勇氣點數+100"] = {
163227,
},
["巨像踐踏"] = {
163233,
342898,
},
["召喚碾魂磨"] = {
163234,
},
["研磨靈魂"] = {
163235,
163363,
163364,
},
["On Arrival Despawn"] = {
163237,
},
["歐克潰擊"] = {
163243,
163244,
},
["黑石：武裝囚犯（部落）"] = {
163246,
},
["拾取頭顱"] = {
163251,
},
["離開洞穴"] = {
163255,
},
["Coldtusk Knockback Aura"] = {
163258,
},
["要塞，玩家用練習斧"] = {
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
["稜彩反射"] = {
163267,
},
["鴉語者營地"] = {
163268,
},
["真氣玉"] = {
163271,
163272,
179124,
327561,
},
["巨魔陷阱"] = {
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
["撕碎肌腱"] = {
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
["秘法扭曲"] = {
163297,
},
["Attach Spell Template"] = {
163298,
},
["群眾歡呼"] = {
163302,
247821,
336651,
1279763,
1279764,
1279768,
1279769,
},
["狂擊"] = {
163312,
163318,
163323,
},
["黑石：水壩爆破"] = {
163319,
},
["灰燼"] = {
163324,
186985,
187113,
187115,
316820,
355559,
356198,
393785,
405654,
405655,
},
["使用中的鐵砧"] = {
163328,
},
["Frostfire - Garrison - Horde - Bind"] = {
163331,
},
["炎炙火息"] = {
163332,
170457,
},
["臟腑射擊"] = {
163334,
167115,
},
["Garrison - Summon Lightning Strike"] = {
163335,
},
["秘法衝鋒"] = {
299968,
},
["Dark Portal: Soul Train"] = {
163341,
},
["Deaggro > 100yds"] = {
163343,
163344,
},
["蔓延的苔蘚1"] = {
163347,
},
["沃爾卡生成"] = {
163348,
},
["Rangari Station Intro"] = {
163350,
163351,
163354,
163355,
},
["解構幻象"] = {
163352,
163353,
165526,
165537,
176619,
176620,
176731,
176736,
},
["秘法碎片"] = {
163915,
166193,
},
["爆爆兵"] = {
163362,
},
["群眾支持"] = {
163366,
163368,
163369,
163370,
},
["Ga'nar Full Shovel Visual"] = {
163367,
},
["採集孢子"] = {
163371,
},
["拍背示好"] = {
163375,
},
["開門"] = {
190586,
190587,
218846,
218863,
218864,
218865,
218867,
218868,
222329,
230980,
286415,
324721,
340866,
350470,
},
["伊克提斯移動至中心"] = {
163383,
},
["跳躍伏擊"] = {
163384,
171917,
},
["Garrison - Nagletest - Create Unit"] = {
163385,
},
["召喚塞林"] = {
163387,
163436,
172899,
279688,
279689,
},
["A Taste of Iron: Summon Aura"] = {
163388,
},
["Crowd Minion Killed"] = {
163392,
},
["耐力跑者"] = {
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
["打掃中"] = {
163405,
259906,
259907,
267220,
273630,
315468,
447506,
455216,
455371,
1219118,
1248750,
1261981,
},
["奚落"] = {
163408,
471274,
471276,
},
["霜凍大地"] = {
215182,
215323,
246264,
261172,
261174,
300715,
303473,
303518,
353143,
353144,
},
["Gorgrond Vine Burrow"] = {
163412,
},
["CK Test Transform"] = {
163418,
},
["相約在墜星哨站：放棄任務"] = {
163419,
},
["莉斯克事件"] = {
163425,
173420,
},
["佈滿箭矢"] = {
163426,
},
["召喚格魯克爾"] = {
163428,
163873,
171565,
173158,
},
["德萊尼採礦作業"] = {
163429,
},
["Garrison Ambient, Axe Sticks, dmg, For Players"] = {
163430,
},
["先祖之風光環"] = {
163438,
},
["成就獎勵"] = {
163440,
207766,
208120,
219241,
220169,
220171,
232699,
232700,
314181,
366295,
415430,
1223307,
},
["召喚遊俠德坎"] = {
163442,
},
["召喚遊俠凱爾雅"] = {
163443,
},
["科里卡生成"] = {
163444,
},
["Ga'nar Escapes Scene"] = {
163452,
},
["採集烈性黑石"] = {
163453,
},
["攜帶烈性黑石"] = {
163454,
},
["投擲烈性礦石"] = {
163455,
},
["Periodically Check Demon Creator for Stealth"] = {
163460,
},
["Ancestral Wind Give"] = {
163462,
},
["Generic Quest Invisibility 1"] = {
163465,
382756,
},
["Trigger Miall"] = {
163467,
},
["米歐看臺"] = {
163470,
},
["支配之力"] = {
173151,
},
["丘加利傳送"] = {
163474,
},
["米歐生成"] = {
163475,
},
["Kill Credit: Miall"] = {
163476,
},
["Show Pale Spawn Points"] = {
163478,
163479,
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
["德萊尼採礦作業衝擊"] = {
163484,
},
["鍊金師的大鍋 - 蘭"] = {
163486,
167619,
},
["鍊金師的大鍋 - 變色蓮花"] = {
163487,
167618,
},
["鍊金師的大鍋 - 霜草"] = {
163488,
},
["鍊金師的大鍋 - 火草"] = {
163489,
167623,
},
["鍊金師的大鍋 - 捕蠅草"] = {
163490,
167617,
},
["鍊金師的大鍋 - 星辰花"] = {
163491,
167621,
},
["鍊金師的大鍋 - 箭矢花"] = {
163493,
167620,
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
["臭味四溢彈"] = {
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
["黑石裝甲護手"] = {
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
["秘法光環"] = {
163546,
298615,
1250712,
1264016,
},
["召喚格魯克爾至終場"] = {
163552,
},
["Draenei Carrying a Plank"] = {
163553,
},
["Set Player To Check for Combat"] = {
163555,
},
["副手斬殺"] = {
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
["星界免疫"] = {
163572,
},
["追隨者：摩克斯‧刃嚎"] = {
163574,
},
["奴隸販子殺手"] = {
163577,
},
["召喚怪物"] = {
163578,
163595,
163596,
340396,
1266486,
},
["Alternate Power Bar"] = {
163584,
163585,
},
["Force Player to Summon Monsters"] = {
163588,
},
["兇蠻一擊"] = {
163589,
},
["Scene: Sethekk Ritual Circle A"] = {
163591,
},
["洛克拉斯的驕傲：召喚斬敵者烏魯克"] = {
163593,
},
["投擲短斧"] = {
163597,
163598,
173112,
173113,
193265,
212357,
},
["檢查非戰鬥狀態"] = {
163600,
},
["Combat Ping Aura"] = {
163601,
},
["休眠的古樹"] = {
163605,
},
["踐踏儀式法陣"] = {
163609,
},
["被剝皮"] = {
163614,
},
["血腥旋風"] = {
1216637,
1216643,
1270805,
},
["Iron Bastion Scene"] = {
163618,
},
["召喚賢者"] = {
163619,
163620,
163621,
163622,
163650,
163651,
163653,
163654,
},
["聯盟傳送"] = {
226284,
},
["追隨者：米歐"] = {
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
["德萊尼水晶工藝"] = {
163643,
},
["坐下工作"] = {
163645,
},
["召喚克羅曼"] = {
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
},
["Cancel Combat Check Aura"] = {
163660,
},
["丘加利之夜"] = {
163661,
},
["烈焰斬擊"] = {
163662,
163664,
163665,
163669,
163670,
},
["脈動高溫"] = {
163666,
},
["Flamethrower \"Regen\""] = {
163667,
},
["以太化"] = {
163671,
265591,
284311,
384443,
1234535,
},
["Cancel Ore Carry"] = {
163673,
},
["裝飾成長"] = {
163679,
},
["Cosmetic - Orange Acid Spew"] = {
163680,
},
["Sawing Wood"] = {
163681,
},
["每天我都要鏟"] = {
163682,
},
["迅步"] = {
163683,
},
["不想死就跟我走"] = {
163684,
},
["錮法烈焰"] = {
163692,
},
["Silence the War Machines: War Machine Fire"] = {
163688,
},
["血紅之球"] = {
166591,
},
["過場經驗值獎勵"] = {
163693,
},
["Debug - Garrison - Push Need - Ground Target"] = {
163695,
},
["Tanaan Prisoner: Chain to Neck"] = {
163701,
},
["驟然恢復"] = {
163705,
},
["幻光之塵"] = {
163707,
},
["錮法篝火"] = {
163708,
},
["Carry Hay"] = {
163709,
},
["Garrison - Attack - Goren Eating Building, Target Impact"] = {
163717,
},
["Summon - Ragari (Exploring The Bloom)"] = {
163718,
},
["Play Harp"] = {
163720,
},
["召喚戈倫伏擊者"] = {
163729,
163730,
164893,
},
["鋸木廠/搏擊競技場選擇"] = {
163731,
164025,
},
["Ping Crystal - Deactivate [INTERNAL ONLY]"] = {
163732,
},
["搏擊競技場前哨"] = {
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
["鋸木廠前哨"] = {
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
["腐壞之血"] = {
184357,
255559,
255592,
260670,
},
["土石漩渦"] = {
163743,
},
["塵泥拍擊"] = {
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
["鋼鐵咆哮"] = {
163753,
163754,
},
["毒寡婦之母"] = {
163758,
},
["Summon Scout Valdez"] = {
163761,
},
["白霜守護者"] = {
163766,
},
["巨魔牙齒項鍊"] = {
163767,
},
["擲魚"] = {
260533,
},
["黑石：從山洞到山脊"] = {
163770,
},
["Shadowmoon: Ner'zhul Reveal"] = {
163772,
},
["血腥槌擊"] = {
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
["Injured Crewman Healing Tracker Dummy"] = {
163787,
},
["受傷的船員治療追蹤器"] = {
163788,
},
["戈倫爬上牆壁"] = {
163789,
},
["綁繃帶"] = {
163792,
284984,
308000,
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
},
["特殊迴避"] = {
163797,
},
["Dark Portal: Looming Army"] = {
163799,
},
["魂散"] = {
163800,
163801,
169694,
},
["殞落的黑暗之星"] = {
163805,
},
["Dark Portal: Khadgar Sets Off Bombs"] = {
163806,
},
["Dark Portal: Gul'dan Reveal"] = {
163807,
},
["轉移力量"] = {
163814,
},
["摧毀圖騰"] = {
163819,
184060,
191525,
},
["I am a Draenei Wheelbarrow"] = {
163821,
},
["蜈蚣鑽岩"] = {
163824,
},
["聖靈領域"] = {
163825,
163826,
},
["跳到跳躍點"] = {
163828,
},
["傳送至跳躍點"] = {
163829,
},
["Summon Intro Dread Raven"] = {
163831,
243303,
},
["蟲洞傳送"] = {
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
["冠軍的榮耀"] = {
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
190471,
},
["Pack Talbuk Aura [INTERNAL ONLY]"] = {
163872,
},
["Uber Mana Regen"] = {
163874,
},
["打臉王的嗜血"] = {
163880,
163883,
164015,
164017,
164018,
164019,
},
["召喚鬥士"] = {
163881,
163899,
},
["假人自身"] = {
163887,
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
["坦克介紹"] = {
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
["壓落巨石"] = {
163902,
163903,
},
["Cosmetic - Orange Gas State (12.00)"] = {
163907,
},
["Holding Spear [INTERNAL ONLY]"] = {
163908,
},
["微光光束"] = {
163910,
163911,
168484,
168486,
},
["Glimmer Beam Visual"] = {
163914,
},
["捕捉戈倫寶寶"] = {
163917,
},
["AE Ping"] = {
163919,
},
["Intro Narrator"] = {
163922,
198289,
},
["設置法力炸彈"] = {
163928,
245010,
},
["不要鎖定我！"] = {
163932,
},
["Knockback Inclusion Aura"] = {
163934,
},
["助我好運"] = {
163935,
},
["Knockback Targetting"] = {
163937,
},
["Crushing Rock Knockback"] = {
163938,
},
["燃燒大地"] = {
163940,
215856,
215872,
228910,
401167,
401170,
401244,
401249,
406988,
417610,
417631,
421788,
426629,
426630,
430532,
},
["Carrier Has Arrived: Summon Thaelin Darkanvil"] = {
163942,
},
["除菌作業：燃燒真菌"] = {
163944,
},
["Carrier Has Arrived: NPCs Laughing - QZ-S 1 Aura Vision Rq'd"] = {
163945,
},
["Cosmetic - Orange Gas State - Base (8.00)"] = {
163946,
},
["恢復中"] = {
163947,
189687,
248636,
255082,
271237,
278105,
278106,
328421,
423164,
1238220,
1238222,
1238223,
1238224,
1238225,
1238226,
1282865,
},
["Carrying Outcast Basket"] = {
163951,
},
["Crushing Rock Teleport"] = {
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
["鋼鐵之星三號"] = {
163969,
163972,
163979,
},
["Fire Pillar Steam Cosmetic"] = {
163970,
},
["邪惡衝擊"] = {
163975,
163977,
416341,
},
["邪惡球"] = {
163982,
163983,
},
["濃縮膽汁"] = {
163991,
163993,
},
["爆裂膽汁"] = {
163996,
163998,
},
["範圍內：位移"] = {
164007,
},
["範圍內：複製"] = {
164008,
},
["防止召喚戈倫伏擊者"] = {
164011,
},
["召喚古羅/雷克薩"] = {
164016,
164056,
164085,
},
["強迫惡魔製造者騎乘我"] = {
164022,
164023,
167605,
167606,
230341,
288310,
430386,
1287920,
},
["戰歌旌旗"] = {
164024,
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
["迎戰納葛蘭騎兵：塵霧之雲"] = {
164045,
},
["查普曼的夢魘"] = {
164048,
},
["召喚機械伐木機5000型"] = {
164050,
},
["Kill Credit - Kickboxer Vaandaam"] = {
164055,
},
["Rumble 2"] = {
164060,
},
["啟動鋼鐵之星"] = {
164062,
},
["範圍內：強化"] = {
164069,
},
["Kill Credit - Y'kish"] = {
164070,
},
["電能猛擊"] = {
164073,
},
["毀滅共鳴：位移"] = {
164075,
164086,
},
["毀滅共鳴：強化"] = {
164076,
164088,
},
["毀滅共鳴：複製"] = {
164077,
164096,
},
["水壓踢"] = {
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
["充填油表"] = {
164089,
},
["Test - Get Adverts"] = {
164097,
},
["Defending the Mine [INTERNAL ONLY]"] = {
164099,
},
["伐木機搭乘載具"] = {
164101,
},
["奮力一擊"] = {
164102,
170099,
259899,
287712,
295992,
361399,
368662,
386532,
418566,
1313630,
},
["握住長矛"] = {
164104,
164121,
286590,
1278002,
},
["戰喉之道"] = {
164110,
164116,
164117,
164118,
164119,
164120,
},
["武器煙霧"] = {
164122,
},
["Anims: Hover -> Stand"] = {
164126,
},
["戈倫吃水晶"] = {
164129,
},
["召喚 - 奧齊頓之魂"] = {
164130,
164146,
164147,
164148,
164149,
164150,
164152,
164153,
},
["范達姆之復仇"] = {
164133,
164134,
164135,
164136,
},
["Kill Credit Anima"] = {
164138,
},
["Quest Object Interact"] = {
164141,
},
["切割者殘骸"] = {
164142,
},
["沙夏之迅捷"] = {
164143,
164144,
164145,
},
["卡許德拉寇之秒殺"] = {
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
["要塞 - 攻擊 - 階段2 - 分配進攻擊殺獎勵"] = {
164160,
},
["Kill Credit - Heart of Zangar"] = {
164162,
},
["近身橫掃"] = {
164163,
},
["接受任務"] = {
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
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage"] = {
164169,
},
["Shredder Debris Missile"] = {
164172,
164184,
164185,
},
["奴隸管理者卜魯恩相移中"] = {
164174,
},
["BFC9000"] = {
164175,
},
["黑石炸彈"] = {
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
["被奴役的元素"] = {
164190,
},
["50,000伏特"] = {
164224,
},
["Garrison - Attack - Assign Invasion Kill Credit, Stage 2"] = {
164195,
},
["G-14破壞者火箭標記"] = {
164196,
},
["Play Client-Side Scene: Weaponizer Brak Leaves"] = {
164199,
},
["Kill Credit Mangled Gronn"] = {
164200,
},
["從要塞飛向塔拉多爾"] = {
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
["找掩護"] = {
164209,
164210,
164211,
},
["艾卡妮之消袪"] = {
164214,
164215,
164216,
164217,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage, Sub-boss"] = {
164219,
},
["霜狼戰狼"] = {
164222,
},
["鴉奇虛之虛像"] = {
164223,
164229,
164230,
},
["力量新星：位移"] = {
164252,
},
["燃燒箭"] = {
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
215376,
233346,
253603,
316724,
335976,
335978,
336172,
358178,
391315,
391363,
418804,
455604,
1216776,
1271933,
},
["出血傷口"] = {
164241,
},
["Living Mushroom L1 VISUAL"] = {
164245,
},
["活力蘑菇1級視覺效果"] = {
164246,
},
["Give Item - Shelly's Report"] = {
164249,
},
["召喚戈倫地底載具"] = {
164250,
164333,
164359,
164360,
164361,
170549,
},
["大腳踢"] = {
164251,
276992,
},
["Felled Demon"] = {
164256,
164267,
},
["飛到納葛蘭：從聯盟要塞飛到納葛蘭"] = {
164269,
},
["坑道踐踏"] = {
164270,
},
["魔化移形"] = {
164274,
},
["易碎樹皮"] = {
164275,
},
["召喚失效的水晶"] = {
164277,
},
["倒鉤箭雨"] = {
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
["任務：清除腐化"] = {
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
["理弗特轉換"] = {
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
["失控的增生植物"] = {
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
178838,
},
["反衝選取目標"] = {
164312,
},
["飛到納葛蘭：從部落要塞飛到納葛蘭"] = {
164317,
},
["塞司的詛咒"] = {
164329,
},
["戈倫偽裝"] = {
164332,
183110,
},
["塞司的詛咒衝擊"] = {
164335,
},
["傳送至位移"] = {
164336,
},
["泰朗戈爾之怒"] = {
164338,
},
["地下隧道"] = {
164339,
},
["破魔者免疫"] = {
164344,
},
["Give Item - Perfect Pelts"] = {
164345,
},
["不死仇恨：法術完成"] = {
164346,
},
["召喚布瑞恩‧煤件"] = {
164347,
166725,
},
["薩格萊偽裝"] = {
164353,
164354,
176568,
176569,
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
},
["Channel Into Crystal"] = {
164381,
},
["_JKL Performance Test"] = {
164383,
},
["週期性觸發"] = {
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
},
["Globule Cosmetics"] = {
164391,
},
["Cancel Channeling"] = {
164393,
},
["要塞推車行李"] = {
164395,
},
["要塞推車繩索(左)"] = {
164400,
},
["召喚 - 防衛者之魂"] = {
164401,
164402,
164404,
164405,
},
["戰嚎箭雨"] = {
164403,
},
["戰嚎燃火"] = {
164406,
},
["裂肢者之失心"] = {
164409,
164412,
164413,
164414,
},
["喬納之正義"] = {
164416,
164417,
164418,
164419,
},
["要塞推車繩索(右)"] = {
164422,
},
["飛天洋梨"] = {
164423,
},
["裂肢者的篝火"] = {
164424,
164431,
164432,
},
["魯莽挑釁"] = {
164426,
},
["Cosmetic Jump Charge From Water"] = {
164434,
},
["爆炸洋梨"] = {
164435,
},
["召喚元水之珠"] = {
164437,
},
["Channel Shield"] = {
164442,
},
["Garrison - Update Conditional Spawns"] = {
164451,
},
["暗言術：瘋"] = {
471800,
},
["移除戈倫偽裝"] = {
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
["磨爪"] = {
164474,
},
["迅捷獵豹形態"] = {
164476,
},
["召喚艾努瑪飛向哨站"] = {
164477,
166580,
},
["膿瘡裂喉"] = {
164478,
171526,
},
["召喚術士"] = {
164483,
},
["巨槌踐踏"] = {
164489,
},
["召喚血珠"] = {
164490,
},
["小睡時間"] = {
164495,
},
["Instantly Despawn Personal Phase"] = {
164496,
165853,
165854,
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
["要塞 - 攻擊 - 階段3 - 離開 - 清除單位"] = {
164503,
},
["Kneel and Heal"] = {
164505,
174609,
},
["召喚瀝青泥漿怪"] = {
164509,
164528,
164529,
164534,
},
["古爾丹圓形護罩視覺效果"] = {
164512,
},
["召喚NPC - 中尉A"] = {
164514,
164516,
},
["召喚NPC - 中尉B"] = {
164515,
164517,
},
["召喚NPC - 杜洛塔"] = {
164518,
164519,
},
["召喚NPC - 奧格林"] = {
164520,
164521,
},
["召喚NPC - 所有人+獎勵"] = {
164522,
},
["召喚NPC - 船隻"] = {
164523,
164524,
},
["Garrison - Goren scoot back"] = {
164526,
},
["黑暗之門：北方力量尖塔"] = {
164530,
},
["尖嘯之刃"] = {
164532,
164533,
},
["開始對話"] = {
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
243326,
243571,
253292,
253293,
258729,
258769,
325198,
325199,
325200,
386447,
386455,
386456,
386457,
386459,
386461,
386463,
386464,
386465,
386466,
386467,
386468,
386469,
386470,
386471,
400876,
401035,
401149,
404237,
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
["元水爆發"] = {
240725,
},
["魔化之觸"] = {
164540,
181321,
237582,
1231982,
},
["召喚原型鋼鐵伐木機"] = {
164544,
},
["Kill Credit - Foreman Zipfizzle"] = {
164548,
},
["更多懶惰的苦工：召喚被激勵的苦工"] = {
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
["電磁毀滅"] = {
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
["召喚安格拉斯粉碎者"] = {
164591,
},
["召喚漢瑟爾‧重拳"] = {
164599,
164654,
},
["銳爪"] = {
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
["不知所措的小馬"] = {
164601,
},
["給予物品"] = {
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
["追隨者： 快樂機器人8000"] = {
164608,
},
["Bleeding Hollow: Holdout"] = {
164609,
},
["Bleeding Hollow: Trail of Flame"] = {
164611,
},
["追隨者：薇薇安妮"] = {
164614,
},
["爆炸烈焰"] = {
167701,
469604,
},
["荊棘藤蔓"] = {
1297708,
1297711,
1297720,
},
["Adam's - Test Explosion Spell"] = {
164622,
},
["古爾丹"] = {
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
["Range Buff"] = {
164626,
},
["疾衝"] = {
164636,
164638,
164639,
303447,
316935,
330359,
342753,
374659,
},
["Summon Qiana Moonshadow 001 (Follower Quest)"] = {
164640,
},
["感染之水"] = {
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
["艾猶就在附近"] = {
164651,
},
["Channel Into Siege Munition"] = {
164652,
},
["Iyu - Abandon"] = {
164653,
},
["煉獄粉碎"] = {
164655,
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
239649,
419509,
},
["惡魔打擊"] = {
164656,
219065,
239276,
240151,
},
["大劍師的榮耀：召喚『劍刃』蘭崔索 - 聯盟"] = {
164664,
},
["大劍師的榮耀：召喚『劍刃』蘭崔索 - 部落"] = {
164666,
},
["Bounty of Bladespire Credit"] = {
164668,
},
["匿蹤力場"] = {
164675,
},
["塞林事件"] = {
164677,
},
["Dark Portal: Dwarves Event"] = {
164678,
},
["Ritual of Shadows"] = {
164683,
},
["黑暗之蝕"] = {
164685,
164704,
164974,
},
["末日之擊"] = {
164687,
164688,
173846,
},
["塞林事件旗幟"] = {
164691,
},
["Trigger Thaelin"] = {
164692,
},
["月之符文1"] = {
164693,
},
["月之符文2"] = {
164695,
},
["月之符文3"] = {
164696,
},
["奧齊頓之怒"] = {
164703,
},
["莉雅德倫之怒"] = {
164707,
164708,
},
["劇毒藤蔓"] = {
164712,
},
["Cosmetic Roots"] = {
164715,
},
["Cancel Brittle Bark"] = {
164718,
},
["取消石化樹皮"] = {
164719,
},
["受傷的船員"] = {
164720,
},
["+10點採礦和剝皮技能"] = {
164722,
},
["撕碎掃擊"] = {
164730,
164731,
164732,
164733,
164734,
164735,
},
["珍品粉末"] = {
164738,
},
["旋射膽汁"] = {
164740,
164741,
},
["殘留膽汁"] = {
164744,
164745,
},
["吞噬腐肉"] = {
164746,
},
["離開扭曲虛空"] = {
164747,
},
["噴吐內臟"] = {
164750,
340071,
340072,
},
["傳送至強化符文"] = {
164751,
},
["unused"] = {
164752,
},
["污穢箭"] = {
164756,
164757,
1289334,
1292018,
},
["熾熱衝擊"] = {
164760,
164762,
},
["爆燃熔岩"] = {
164771,
164773,
},
["怒炎彈幕"] = {
164777,
164779,
},
["熾炎爆裂"] = {
164783,
164785,
},
["熾熱箭"] = {
164793,
164794,
},
["召喚矮人"] = {
164799,
},
["召喚人類"] = {
164800,
},
["召喚熊貓人"] = {
164801,
},
["召喚工作馬"] = {
164802,
},
["格古隆德鞭笞者"] = {
164806,
},
["傳送至複製"] = {
164810,
},
["黑石砲塔"] = {
164813,
167682,
},
["擊殺獎勵/光環"] = {
164814,
},
["朝目標發射弩箭"] = {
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
["召喚奇美拉"] = {
164824,
},
["朝目標發射弓箭"] = {
164826,
326800,
},
["朝地面發射弩箭"] = {
164827,
},
["Summon Flavor Orc"] = {
164829,
},
["Taxi: Frostfire Garrison to Anchorite's Rise, Shadowmoon Valley"] = {
164831,
},
["追隨者：遊俠凱爾雅"] = {
164832,
},
["飛葉彈幕"] = {
165113,
},
["放血嚎叫"] = {
164835,
},
["野蠻搥擊"] = {
164837,
447429,
447439,
447443,
},
["強力盲目之光"] = {
164838,
},
["棘刺縛錘彈"] = {
164839,
171134,
},
["公正之鐮"] = {
164840,
},
["伊瑞敦之盾"] = {
164853,
},
["巨魔之躍"] = {
164854,
},
["生存專家"] = {
164856,
164857,
194347,
194348,
391011,
},
["Zamaya Completion Phase"] = {
164859,
164861,
},
["天選之人"] = {
164863,
},
["25枚聯盟貨幣交還"] = {
164864,
166484,
167122,
167125,
},
["Scene: The Mother Lode"] = {
164865,
},
["巨魔之落"] = {
164868,
165096,
},
["Bleeding Hollow Altar FX"] = {
164869,
},
["Bleeding Hollow Hulk Channel FX"] = {
164871,
},
["泰洛卡爪衛"] = {
164873,
164874,
164876,
},
["Bleeding Hollow: Eye of Kilrogg"] = {
164877,
},
["飛葉風暴"] = {
164878,
175194,
175195,
},
["旋轉漩渦"] = {
164880,
},
["鮮血漩渦"] = {
164881,
164883,
},
["發射戈倫蛋"] = {
164884,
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
["召喚熾熱之風圖騰"] = {
164896,
},
["召喚暗影獵手烏坎貝"] = {
164898,
165056,
},
["熾熱之風"] = {
164899,
164903,
175421,
175423,
175424,
},
["召喚賈斯伯‧菲爾"] = {
164900,
165060,
},
["熔岩揮擊"] = {
164901,
164956,
},
["Holding Polearm"] = {
164902,
},
["Transform: Enslaved Outcast"] = {
164905,
},
["炎衝"] = {
164906,
164908,
},
["虛無之斬"] = {
251034,
408422,
408425,
1263484,
1263492,
},
["動能衝擊"] = {
164915,
164917,
164918,
},
["陷坑"] = {
164924,
164926,
164927,
273125,
1226550,
1226576,
},
["泥坑"] = {
164939,
164940,
164942,
},
["污穢風暴"] = {
164944,
164945,
164946,
164948,
},
["大地箭"] = {
164951,
164952,
164953,
275820,
302275,
385166,
385171,
409016,
},
["Rumble 3 (Impact)"] = {
164954,
},
["搭乘載具/維持召喚"] = {
164968,
},
["玩家選擇"] = {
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
["貿易站"] = {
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
["航空快遞"] = {
164995,
},
["Garrison - Force Banter - Guard - Danger"] = {
165005,
},
["灌注肖像"] = {
165007,
},
["追隨者：鍊金師安可菈"] = {
165012,
},
["召喚活化液體"] = {
165014,
165015,
},
["Holding Spider Corpse"] = {
165016,
},
["搭乘載具取消"] = {
165018,
},
["風暴雕紋"] = {
165020,
},
["召喚短砲"] = {
165022,
},
["召喚幻影之像"] = {
165025,
165107,
},
["放置幻影之像"] = {
165026,
},
["Dummy Aura - See Qiana Moonshadow (Follower Mission Turn In)"] = {
165027,
},
["Cancel Dummy Aura - See Qiana Moonshadow (Follower Mission Turn In)"] = {
165028,
},
["與瑪銳德一起護送"] = {
165032,
},
["變形：被奴役的流亡者"] = {
165033,
},
["腦部凍結"] = {
165035,
205423,
},
["傲慢之煞額外戰利品"] = {
165037,
},
["葛拉卡斯額外戰利品"] = {
165038,
},
["黑暗薩滿額外戰利品"] = {
165043,
},
["納茲格寧姆將軍額外戰利品"] = {
165044,
},
["馬可羅克額外戰利品"] = {
165045,
},
["潘達利亞之寶額外戰利品"] = {
165046,
},
["『嗜血巨龍』梭克額外戰利品"] = {
165047,
},
["攻城機匠黑引信額外戰利品"] = {
165048,
},
["卡拉西聖螳額外戰利品"] = {
165049,
},
["卡爾洛斯‧地獄吼額外戰利品"] = {
165050,
},
["Kilrogg Reveal Phase Aura"] = {
165052,
},
["取消階段光環"] = {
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
["誘哄年幼的踏草伊萊克"] = {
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
["傷心的伊萊克"] = {
165081,
},
["Close Personal Phase"] = {
165084,
},
["艾猶來了"] = {
165087,
},
["冰封聖地"] = {
165090,
},
["沐聖"] = {
165092,
},
["Decimatus Transform"] = {
165095,
},
["永久假死（昏迷，無法被追蹤，免疫）"] = {
165097,
169093,
},
["無盡黑暗"] = {
1241188,
},
["Debug - Garrison - Remove Need, Ground Target"] = {
165104,
},
["鎖在古羅右腳"] = {
165105,
},
["鎖在古羅左腳"] = {
165106,
},
["鎖在古羅左臂"] = {
165108,
},
["鎖在古羅右臂"] = {
165109,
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
295709,
},
["Ping Hataaru - First Crystal"] = {
165118,
},
["Ping Hataaru - Finished"] = {
165119,
},
["毒液爆發"] = {
426350,
1291594,
},
["牽引觸鬚"] = {
165124,
165125,
165130,
165198,
},
["不再拿著水晶"] = {
165126,
},
["克龍恩的詛咒"] = {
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
["塔巴克馱獸光環 [僅限內部]"] = {
165141,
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
["傳送至元素王座"] = {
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
["鬼靈調和"] = {
165170,
},
["鬼靈薄霧"] = {
165171,
165235,
165801,
165869,
},
["聯盟勝利叮噹聲"] = {
165174,
165176,
},
["球莖之中"] = {
165177,
},
["虛無邊際"] = {
166128,
},
["收集礦石"] = {
165184,
437017,
451027,
},
["原生礦石"] = {
165186,
},
["哈塔魯水晶的能量提升"] = {
165187,
},
["Debug - Garrison - Push Advert - Attack Enemy (short)"] = {
165188,
},
["Debug - Garrison - Suppress Advert - Attack Enemy"] = {
165189,
},
["寇洛克詛咒"] = {
165192,
},
["Tugging Tendril - Death"] = {
165200,
},
["困惑尖嘯"] = {
165203,
220060,
1252805,
},
["哈塔魯的水晶飛彈"] = {
165205,
},
["Fish Chomp"] = {
165207,
},
["疫病爪擊"] = {
1256584,
},
["哈塔魯的水晶衝擊"] = {
165212,
},
["狂怒生長"] = {
169486,
},
["召喚建築師"] = {
165214,
},
["Force Current Target to Ride Me"] = {
165217,
},
["締結儀式幻象"] = {
165218,
},
["碎石擊"] = {
165220,
165224,
1288484,
1288533,
1288538,
1289092,
1289153,
1289154,
1302772,
1310371,
},
["熱意灌注"] = {
165223,
},
["古羅巡者之矛"] = {
165228,
},
["追隨者：鍊金師安可菈 - 聯盟"] = {
165229,
},
["召喚旅店老闆"] = {
165240,
300542,
},
["Summon - Khadgar (Opens Portal)"] = {
165242,
},
["蘑菇入侵"] = {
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
["召喚生病的阿吉安多頭蛇"] = {
165256,
},
["Escape Arena Credit"] = {
165265,
},
["召喚 - 派伯（傳送門）"] = {
165273,
},
["Summon - Garrison Laborer 001 (Portal)"] = {
165274,
},
["Summon - Assistant Brightstone 002（Portal）"] = {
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
["召喚頂尖砲塔"] = {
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
["燃炎彈"] = {
165303,
285964,
},
["召喚獅鷲獸"] = {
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
},
["土石攻擊"] = {
165318,
165322,
},
["閃光幼蛾"] = {
165319,
},
["狂亂風暴"] = {
165329,
},
["Item - Warrior T17 Arms 4P Bonus"] = {
165336,
},
["Item - Warrior T17 Fury 2P Bonus"] = {
165337,
},
["Item - Warrior T17 Protection 2P Bonus"] = {
165338,
},
["Item - Warrior T17 Arms 2P Bonus"] = {
165345,
},
["龍眠"] = {
165347,
385656,
},
["赫米特的啤酒酒桶"] = {
165348,
},
["Item - Warrior T17 Fury 4P Bonus"] = {
165349,
},
["駕馭暴怒"] = {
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
["迅雷反擊"] = {
165356,
},
["穿透迴旋"] = {
165371,
165373,
165384,
165385,
},
["Defense System Trigger Aura"] = {
165382,
},
["虛空瘋狂"] = {
165388,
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
["Item - Druid T17 Guardian 2P Bonus"] = {
165410,
},
["秘法異常體"] = {
165412,
165413,
},
["撿回動物"] = {
165417,
},
["大地之力特殊無裝備"] = {
165420,
},
["Item - Druid T17 Guardian 4P Bonus"] = {
165423,
},
["暗影生成"] = {
165428,
296844,
297007,
},
["召喚 - 燦眼的塔巴克"] = {
165429,
},
["Item - Druid T17 Feral 2P Bonus"] = {
165431,
},
["物品 - 德魯伊T17野性4件加成"] = {
165432,
},
["Item - Druid T17 Balance 2P Bonus"] = {
165433,
},
["向卡拉回報"] = {
165434,
},
["如影隨形"] = {
165435,
165436,
},
["Item - Druid T17 Restoration 2P Bonus"] = {
165437,
},
["Item - Paladin T17 Holy 2P Bonus"] = {
165438,
},
["zzOld物品 - 聖騎士T17懲戒4件獎勵"] = {
165439,
},
["zzOld物品 - 聖騎士T17懲戒2件獎勵"] = {
165440,
},
["Item - Paladin T17 Protection 2P Bonus"] = {
165446,
},
["虔信屏障"] = {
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
["研究：雄獅墨水"] = {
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
["研究：天界墨水"] = {
165461,
},
["研究：幻光墨水"] = {
165463,
},
["研究：以太墨水"] = {
165464,
},
["研究：海洋墨水"] = {
165465,
},
["研究：黑棕墨水"] = {
165466,
},
["研究：夢境墨水"] = {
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
["演很大"] = {
165483,
},
["Sleep Powder Visual"] = {
165489,
},
["Warm Up Defense of Karabor Scenario"] = {
165490,
},
["打入高檔"] = {
165491,
177292,
280115,
},
["召喚卡特"] = {
165496,
165709,
165725,
},
["陽炎之球"] = {
165497,
},
["The Might of the Alliance: Launch Nagrand 6.0 Finale Scenario"] = {
165499,
},
["The Might of the Alliance: Spin Up Scenario"] = {
165500,
},
["吐雷"] = {
165502,
177901,
177902,
},
["回春菇"] = {
165504,
},
["蹄爪亂舞"] = {
165506,
165507,
178703,
268739,
268741,
456255,
},
["全面壓制"] = {
165508,
166828,
181510,
197943,
197946,
197947,
329774,
1226101,
},
["快刀斬擊"] = {
165509,
},
["獰笑骷髏"] = {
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
["物品 - 獵人T17射擊2件獎勵"] = {
165519,
},
["The Might of the Horde: Spin Up Scenario"] = {
165522,
},
["物品 - 獵人T17射擊4件獎勵"] = {
165525,
},
["The Might of the Horde: Launch Nagrand 6.0 Finale Scenario"] = {
165529,
},
["受傷的防衛者"] = {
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
["硬蹄踢"] = {
165548,
374137,
},
["逃離競技場"] = {
165549,
},
["The Might of the Alliance: Speak with Vindicator Yrel Kill Credit"] = {
165550,
},
["恢復鬥志"] = {
165551,
226071,
238576,
240005,
1224481,
1263289,
},
["The Might of the Horde: Speak with Durotan Kill Credit"] = {
165552,
},
["消毒劑"] = {
165560,
},
["重新騎乘計時器"] = {
165563,
},
["研究：月色墨水"] = {
165564,
},
["Cosmetic Lobstrok Undeath"] = {
165565,
},
["後退"] = {
165566,
334369,
334375,
},
["飛踢"] = {
165567,
},
["Item - Death Knight T17 Frost 4P Bonus"] = {
165568,
},
["恢復元氣"] = {
165570,
},
["Item - Death Knight T17 Blood 4P Bonus"] = {
165571,
},
["重新騎乘豬排"] = {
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
["召喚兵營"] = {
165588,
},
["召喚軍械庫"] = {
165590,
},
["Trigger Biting Flurry"] = {
165592,
},
["夢魘召喚"] = {
165593,
168891,
200687,
},
["夢魘爆發"] = {
190063,
190066,
332930,
332931,
},
["幻影之像鏡像"] = {
165596,
},
["Illusion Effigy Area Trigger"] = {
165597,
},
["Trigger Iron Charge"] = {
165598,
},
["追逐速度增益"] = {
165599,
},
["第一階天賦解鎖"] = {
165600,
},
["Cosmetic - Mayor Nurg's Shredder Fungus"] = {
165602,
},
["Item - Shaman T17 Enhancement 2P Bonus"] = {
165605,
},
["太陽灌注"] = {
165606,
171503,
},
["虛無鏈結"] = {
165607,
},
["Kill Credit - Iron Demolisher"] = {
165608,
},
["Item - Shaman T17 Enhancement 4P Bonus"] = {
165610,
},
["召喚哈塔魯"] = {
165611,
},
["召喚奈艾麗"] = {
165612,
},
["Item - Priest T17 Discipline 2P Bonus"] = {
165614,
},
["Summon Guard 3"] = {
165617,
},
["召喚真菌怪胎"] = {
165619,
},
["Item - Priest T17 Holy 2P Bonus"] = {
165621,
},
["要塞 - 攻擊 - 勝利 - 部落 - 高"] = {
165624,
},
["Test Skybox"] = {
165626,
},
["Garrison - Attack - Victory Sound（Music） - Horde"] = {
165627,
},
["Item - Priest T17 Shadow 2P Bonus"] = {
165628,
},
["Item - Priest T17 Shadow 4P Bonus"] = {
165629,
},
["瑪拉達爾和琪安娜進入"] = {
165632,
},
["莉雅德倫和歐林進入"] = {
165633,
},
["Item - Warrior WoD PvP Arms 2P Bonus"] = {
165636,
},
["攻擊水晶"] = {
165637,
},
["Item - Warrior WoD PvP Fury 2P Bonus"] = {
165639,
},
["Item - Warrior WoD PvP Protection 2P Bonus"] = {
165641,
},
["殺死豬排"] = {
165643,
},
["地雷區"] = {
165645,
165646,
165649,
165651,
165652,
165654,
165659,
165661,
},
["Vignette - Summon Nizzix Missfire"] = {
165653,
},
["Summon - Explosion"] = {
165656,
},
["影子島"] = {
165660,
},
["犧牲契印"] = {
175555,
175556,
175900,
320004,
320005,
},
["騎乘豬排"] = {
165665,
},
["秘法庇護"] = {
1232707,
1232711,
1232720,
1234422,
1234423,
},
["聚合靈魂"] = {
165668,
230247,
},
["Item - Warrior WoD Warrior 4P Bonus"] = {
165670,
},
["虛無巨怪圖騰"] = {
165689,
},
["召喚受傷的船員"] = {
165690,
},
["Item - Monk WoD PvP Brewmaster 2P Bonus"] = {
165691,
},
["Force Cast Summon Injured Crewman"] = {
165693,
},
["虛無巨怪"] = {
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
["燒焦的古樹"] = {
165710,
},
["Garrison - Attack - Goren Spawn in, Pre-"] = {
165716,
},
["Garrison - Attack - Goren Spawn in, Pre-, Attack Guard"] = {
165727,
},
["追隨者： 『尖嘯者』卡茲"] = {
165729,
},
["熔爐風暴"] = {
165756,
165759,
166649,
},
["復活屍體"] = {
165765,
},
["幼蛛爆發"] = {
241941,
241944,
},
["無盡肆掠符文"] = {
165794,
},
["Garrison - Attack - Boss Intro Sound - Breakers"] = {
165789,
},
["Garrison - Attack - Boss Intro Sound - minions -  Breakers"] = {
165790,
},
["與虛無溝通"] = {
1248050,
1248055,
1262475,
},
["虛無飛彈"] = {
165793,
275584,
307268,
1242161,
1242387,
1282109,
1282112,
},
["焦火儀式"] = {
165795,
},
["加入戰鬥"] = {
165796,
228194,
1253752,
},
["Give Ritual Participant Quest Credit"] = {
165799,
},
["泰拉蕊塔巴克"] = {
165803,
},
["召喚打臉王"] = {
165805,
172365,
172380,
},
["虛無風暴"] = {
244925,
426819,
427353,
427354,
1225336,
1226380,
1227729,
1259263,
1259408,
1263767,
},
["升級武器"] = {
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
["焚化者"] = {
165813,
165829,
464149,
464163,
464164,
467821,
},
["穢邪帷幕"] = {
165814,
},
["場景：烈焰不滅"] = {
165816,
},
["Ping Maraad - Starting Exarch Quests"] = {
165827,
},
["Jump Charge Demon Creator + Ride Me"] = {
165834,
},
["升級防具"] = {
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
["穿刺藤蔓"] = {
165839,
},
["鬥士的特質"] = {
165844,
181201,
344883,
365043,
396081,
1307761,
1317188,
},
["風之束縛法術"] = {
165859,
},
["準備好出副本"] = {
165860,
},
["Turog Area Trigger"] = {
165861,
},
["競技場預覽"] = {
165862,
},
["召喚迪歐諾"] = {
165863,
},
["消滅殆盡"] = {
165865,
165868,
},
["破壞橋樑"] = {
165867,
},
["選擇要召喚的夥伴"] = {
165872,
},
["載入"] = {
165873,
},
["虛無箭雨"] = {
1230903,
1239451,
1242171,
},
["造型虛無飛彈"] = {
165877,
171058,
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
["正義決心"] = {
165889,
},
["Summon - Alliance Marine 002"] = {
165890,
},
["Summon - Alliance Marine 003"] = {
165891,
},
["閃光蕈光環"] = {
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
["天槌堅韌"] = {
165898,
},
["原始生命"] = {
165899,
},
["伊露恩之匿"] = {
165900,
},
["殘暴"] = {
165901,
188010,
198114,
1292193,
},
["Item - Paladin WoD PvP Protection 2P Bonus"] = {
165905,
},
["裂地猛擊"] = {
165907,
235927,
235956,
238627,
1318796,
},
["碎地猛擊"] = {
165908,
223317,
1235123,
1253268,
1270428,
},
["立即使個人相位消失"] = {
165910,
172128,
173046,
177800,
},
["攜帶容器"] = {
165913,
},
["投擲箱子"] = {
165915,
261779,
280146,
280213,
296745,
324786,
430535,
430537,
430542,
430543,
},
["真理光環"] = {
165916,
188381,
},
["放大…強化"] = {
165918,
},
["明心見性"] = {
165919,
},
["Remove Powerup Bunny (forward cone)"] = {
165928,
},
["Test Camera Shake Spell 1"] = {
165931,
},
["哥布林火箭"] = {
165932,
287847,
289280,
},
["滅地猛擊"] = {
165934,
165935,
166174,
166175,
},
["哥布林火箭著陸"] = {
165936,
},
["Test Camera Shake Spell"] = {
165937,
165938,
},
["Powerup Visual - Fork - Beams (garrison)"] = {
165940,
},
["Powerup Visual - Fork - Find Valid Fork Targets（garrison）, parent"] = {
165941,
},
["造型光環"] = {
165942,
167079,
180047,
},
["設置"] = {
165943,
165946,
},
["Powerup Visual - Fork (garrison)"] = {
165948,
},
["設置完成"] = {
165949,
472815,
1294731,
},
["扎根"] = {
165950,
},
["拔根"] = {
165953,
212786,
212788,
287608,
418030,
},
["啟動哥布林火箭"] = {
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
["念力投擲"] = {
165971,
323142,
323143,
323148,
323150,
323209,
323221,
329262,
1237634,
},
["哥布林鬼魂剋星光束"] = {
165972,
},
["魔法飛天貓"] = {
165974,
},
["莫加克的看守者傳送門起點"] = {
165975,
},
["Item - Mage WoD PvP Fire 2P Bonus"] = {
165977,
},
["念力崩解"] = {
165978,
},
["金茲的飛行器"] = {
165982,
166065,
},
["騎乘飛行器"] = {
165984,
183067,
},
["強迫召喚者騎乘載具"] = {
165986,
},
["Powerup - Area Trigger - Generic - OnSpawn (garrison)"] = {
165987,
},
["摧毀孢子"] = {
165989,
},
["Trail of Flame Visual（Large）"] = {
165991,
},
["Cancel Trail of Flame Visual"] = {
165993,
},
["Item - Rogue WoD PvP 2P Bonus"] = {
165995,
},
["巨魔符文陣"] = {
165998,
},
["念力寶珠"] = {
166000,
166069,
},
["彈出"] = {
166001,
},
["Item - Hunter WoD PvP 2P Bonus"] = {
166005,
},
["井蛙之見"] = {
166007,
},
["莫加克的看守者傳送門終點"] = {
166011,
},
["Item - Hunter WoD PvP Survival 4P Bonus"] = {
166012,
},
["睡眠中"] = {
166014,
169479,
204765,
207221,
258336,
274520,
451743,
452305,
462833,
1223892,
1270851,
1292086,
1292092,
},
["堆肥"] = {
166019,
},
["Item - Death Knight WoD PvP 2P Bonus"] = {
166020,
},
["病態打擊"] = {
166021,
},
["Flaming Boomspark (Cosmetic)"] = {
166023,
},
["10枚部落貨幣交還"] = {
166025,
},
["Burninator Explodes (Cosmetic)"] = {
166026,
},
["Void Glow"] = {
166027,
},
["摧毀！"] = {
166031,
313972,
},
["Shatter Ground Visuals"] = {
166042,
},
["Garrison - Construct - Power Up Control Visual"] = {
166043,
},
["藏寶圖：影月谷"] = {
166046,
},
["藏寶圖：格古隆德"] = {
166047,
},
["藏寶圖：塔拉多爾"] = {
166048,
},
["藏寶圖：阿拉卡山"] = {
166049,
},
["藏寶圖：納葛蘭"] = {
166050,
170685,
},
["藏寶圖：塔南森林"] = {
166051,
},
["跳機"] = {
166053,
},
["追隨者：『剝皮者』金毛"] = {
166054,
},
["Moss Filler"] = {
166055,
},
["Item - Death Knight WoD PvP Frost 4P Bonus"] = {
166056,
},
["火箭輔助發射"] = {
166058,
},
["Summon Maraad (Blasted Lands Boss Fight)"] = {
166059,
},
["Item - Death Knight WoD PvP Unholy 4P Bonus"] = {
166061,
},
["奪命煞星"] = {
166062,
408376,
},
["Item - Shaman WoD PvP Restoration 4P Bonus"] = {
166063,
},
["油漆刷"] = {
166067,
294174,
},
["金茲的飛行器 - 理弗特"] = {
166068,
},
["召喚特遣小組"] = {
166072,
},
["Summon Away Team (Reverse Cast)"] = {
166073,
},
["放置信標"] = {
1259434,
},
["取消召喚使用中的鋼鐵伐木機"] = {
166076,
},
["啟動滑翔裝置"] = {
166083,
166091,
},
["風暴的復仇"] = {
166093,
166114,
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
["先祖專注"] = {
166100,
},
["Cromaug Dead - General Trigger 10"] = {
166101,
},
["A- Check if Viziers Dead (Cromaug)"] = {
166102,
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
["Use Spyglass"] = {
166109,
},
["追隨者：工藝師羅穆爾"] = {
166111,
},
["Powerup Visual - Fork - Beams (garrison), While Moving"] = {
166112,
},
["追隨者：菲歐娜"] = {
166113,
},
["Powerup Visual - Fork - (garrison), Track State, NOT moving"] = {
166115,
},
["追隨者：基德溫‧金辮"] = {
166116,
},
["追隨者：塔瑞納爾‧日擊"] = {
166117,
},
["A- Check if Viziers Dead（Cromaug）"] = {
166119,
},
["顯示蒼白獸人生成點"] = {
166122,
},
["Cosmetic - Fiery Explosion + Nova"] = {
166124,
},
["賦能孵化池"] = {
166125,
},
["追隨者：璐娜"] = {
166126,
},
["追隨者：雪莉‧漢彼"] = {
166127,
},
["Holding Ball"] = {
166129,
376312,
396319,
},
["追隨者：見習工藝師安德倫"] = {
166130,
},
["隔山打牛"] = {
166131,
166132,
},
["Cosmetic - Knockdown"] = {
166134,
166447,
},
["追隨者：遊俠雪兒"] = {
166135,
},
["追隨者：復仇者歐納拉"] = {
166136,
},
["年邁的珠齒伊萊克"] = {
166137,
},
["炫目光輝"] = {
166140,
},
["追隨者：蘿坎"] = {
166141,
},
["Interact Spell (Freeing)"] = {
166144,
},
["丟擲聖物"] = {
166145,
},
["焦焰古樹"] = {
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
["追隨者：『鍊金師』艾芭莎"] = {
166167,
},
["能量導體殘餘"] = {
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
["聖光的復仇"] = {
166184,
},
["Ritual of Binding: Play Scene - Into the Underpale"] = {
166190,
},
["瑞薩德幻影"] = {
166203,
},
["歐格隆巨礫"] = {
166206,
166208,
166209,
},
["破碎幻影"] = {
166212,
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
["阻擾血槌"] = {
166220,
166222,
},
["波塔尼引導"] = {
166228,
},
["波塔尼之日"] = {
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
["Shadowlands Area State"] = {
166240,
},
["個人相位"] = {
348194,
},
["Carry Relic"] = {
166244,
},
["5枚聯盟01貨幣交還"] = {
166246,
},
["100枚聯盟貨幣交還"] = {
166247,
166485,
167123,
167126,
177613,
},
["放棄璐娜"] = {
166248,
},
["Carry Relic Bunny"] = {
166249,
},
["碾魂磨傳送門"] = {
166250,
},
["階段性事件已結束"] = {
166257,
},
["Send Event - Inn Greeting"] = {
166287,
194624,
},
["狂噬之咬"] = {
166290,
372557,
383452,
394287,
1251539,
},
["召喚擁護者黑爪"] = {
166297,
},
["Cancel All Targeting Auras"] = {
166299,
},
["微光之翼"] = {
166300,
},
["殺戮時刻"] = {
166302,
},
["輝煌鋒刃"] = {
166303,
166311,
166327,
166332,
166344,
166345,
},
["異界之息召喚"] = {
166307,
},
["軟漿噴灑"] = {
166308,
},
["軟漿噴吐"] = {
166309,
},
["天賦解鎖"] = {
166315,
},
["Morph Powerup: Fork (garrison)"] = {
166316,
},
["Powerup Visual - Fork - (garrison), Track Stage, moving"] = {
166318,
},
["傳送門之下獎勵"] = {
166319,
},
["碾魂磨飛彈"] = {
166320,
166321,
},
["碾魂磨狀態"] = {
166325,
},
["[INTERNAL] - Destroy Toxin Barrel"] = {
166326,
},
["搜尋"] = {
166330,
331218,
331220,
340626,
359845,
359881,
359882,
359883,
370300,
},
["生成波數"] = {
166333,
},
["Free Gul'dan Credit"] = {
166334,
},
["觸發丘加利"] = {
166337,
},
["亮點指示"] = {
171579,
405913,
},
["引爆法力炸彈獎勵"] = {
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
["視界偵察"] = {
166350,
},
["Garrison - Attack - Force Cast Make Sergeant Ignore Combat"] = {
166351,
},
["竊魂者"] = {
214934,
},
["Quest Credit - Start Ritual [INTERNAL ONLY]"] = {
166358,
},
["Quest Credit - Finish Ritual [INTERNAL ONLY]"] = {
166360,
},
["Goren Burrow Visual"] = {
166362,
},
["在死亡之心召喚坎諾"] = {
166365,
173161,
},
["強效武器水晶"] = {
166367,
},
["恐軌補給品"] = {
166368,
166370,
},
["召喚坎諾至終場"] = {
166383,
171553,
},
["Phase Transition Pet Saver"] = {
166384,
},
["拾取蜂巢"] = {
166386,
},
["Replication Achievement"] = {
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
["階段性事件：召喚瑞薩德"] = {
166395,
},
["秘法閃擊"] = {
1219700,
},
["黑暗之門：南方力量尖塔"] = {
166402,
},
["力量道具：泰洛克的傳說"] = {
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
["卡德加對話"] = {
166416,
},
["Grommash Conversation"] = {
166417,
},
["強化防禦工事"] = {
166418,
},
["符文"] = {
166419,
174039,
224349,
261392,
292418,
350401,
350402,
350403,
350404,
},
["猛毒攻擊"] = {
166428,
175465,
282069,
},
["BIC Dummy Effect 1"] = {
166423,
},
["Sound -  Loose File Test zZ-TEST ONLY-Zz"] = {
166424,
},
["強化符文啟動"] = {
166429,
},
["Advert（Horde）"] = {
166431,
},
["Debug - Garrison - Push Need , Fras' Need"] = {
166433,
},
["扭曲之矛"] = {
166436,
166440,
},
["Cancel No NPC Damage Below 45-90%"] = {
166438,
166439,
},
["墮落十字軍"] = {
166441,
333117,
},
["鎮壓聖物"] = {
166444,
},
["Summon Taxi Raven Mother - Master"] = {
166450,
},
["Gul'dan's Souls Visual"] = {
166453,
},
["召喚精靈龍軍團至哨站"] = {
166454,
},
["希斯的秘密：召喚瑞薩德"] = {
166455,
},
["疑惑風暴"] = {
166456,
166458,
},
["Weapontrail - Warrior - Fury"] = {
166457,
},
["設定中"] = {
166459,
166470,
},
["惡意之花"] = {
166461,
166462,
},
["回到鴉語者營地。"] = {
166471,
},
["召喚懷恨變異怪"] = {
166472,
},
["思緒之繭"] = {
166474,
},
["釋出痛苦"] = {
183788,
183804,
344913,
356951,
},
["烏格洛克的寒冰之墓"] = {
166480,
178346,
},
["無效符文獲得強化"] = {
166482,
},
["5枚聯盟02貨幣交還"] = {
166483,
},
["回音獵手：召喚瑞薩德"] = {
166486,
},
["恐怖存在"] = {
166495,
166496,
},
["魔化光環"] = {
166497,
},
["強制要塞技能"] = {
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
["Flag Tracking Quest - Enavra Varandi"] = {
166501,
},
["Cosmetic Ogre Sword"] = {
166506,
},
["發出挑戰"] = {
166508,
},
["去礦場！"] = {
166511,
169259,
},
["到競技場去！"] = {
166512,
169258,
},
["遞交和平祭品"] = {
166515,
},
["暗影集結：召喚瑞薩德"] = {
166521,
},
["割碎藤蔓"] = {
166522,
170025,
361589,
},
["暗影集結：召喚珀西"] = {
166527,
},
["脆烤蟑螂"] = {
166532,
166684,
},
["鼠肉串烤"] = {
166536,
},
["推車（聯盟）"] = {
166537,
},
["推車（部落）"] = {
166538,
},
["魔化牢籠"] = {
166539,
184955,
204605,
204607,
204631,
226405,
},
["燒烤野豬肉"] = {
166540,
166687,
},
["Garrison - Push Advert - Narrative - Guard Gather"] = {
166541,
},
["遠視術"] = {
166546,
166846,
166847,
166848,
},
["暗影集結：召喚伊斯卡"] = {
166548,
},
["放棄高山之戰"] = {
166549,
},
["暗影集結：召喚羅史達克"] = {
166552,
},
["暗影集結：召喚庫拉"] = {
166553,
},
["更新互動（150碼區域）"] = {
166555,
},
["屍劫輪迴"] = {
166556,
},
["鎖定！"] = {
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
["召喚鴉語者侍僧"] = {
166577,
168216,
168249,
},
["帶著賦能礦石"] = {
166579,
},
["騎乘召喚者的載具"] = {
166581,
168344,
},
["致命沉著"] = {
166587,
262228,
314522,
},
["鋸刃葉片"] = {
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
["堅毅之風"] = {
166603,
},
["荊棘迴旋"] = {
166605,
},
["Magma Channeling"] = {
166622,
166816,
},
["業餘士兵"] = {
166626,
},
["劇毒膽汁"] = {
1298880,
1298882,
1298884,
1311673,
},
["回音獵手：召喚珀西"] = {
166630,
},
["緩衝護罩"] = {
166634,
},
["Item - Druid T17 Feral 4P Bonus Proc Driver"] = {
166639,
},
["影月的命運"] = {
166644,
},
["要塞 - 攻擊 - 恐懼的市民1 - 目前目標"] = {
166645,
},
["階段性事件：召喚珀西"] = {
166647,
},
["血槌貯藏箱"] = {
166648,
},
["惡魔防護壁壘"] = {
166650,
},
["Garrison - Terrified NPC"] = {
166651,
},
["摧毀水晶"] = {
166653,
167628,
182678,
},
["Garrison - Terrified NPC, Post"] = {
166654,
},
["飛沙走石"] = {
166656,
166667,
},
["希斯的秘密：召喚珀西"] = {
166657,
},
["繩索藤蔓"] = {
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
["Give Item -Strumner's Sword"] = {
166666,
},
["預兆套卡"] = {
166669,
},
["The Others: Arbiter Khan Gossip Kill Credit"] = {
166671,
},
["索奎薩爾變形"] = {
166672,
},
["揮動單手錘"] = {
166674,
},
["Item - Druid T17 Balance 4P Bonus"] = {
166677,
},
["Error If Not Leader"] = {
166678,
},
["Garrison - Push Advert - Terrified Townie, Follow"] = {
166681,
},
["造型 - 弓箭射擊"] = {
166682,
},
["著火的橋樑"] = {
166683,
166685,
166721,
},
["醃鼠肉串燒"] = {
166686,
},
["可用火箭"] = {
166688,
},
["可用子彈"] = {
166689,
},
["可用手榴彈"] = {
166690,
},
["惡魔裂隙"] = {
166692,
},
["關鍵一擊"] = {
166693,
166695,
166845,
166993,
166994,
},
["Elevator Sound Trigger"] = {
166694,
},
["破損的日誌書頁"] = {
166697,
},
["Debug - Garrison - Terrified Townie2"] = {
166699,
},
["\"Build your Barracks\" - Backup"] = {
166700,
},
["奧薩爾的相位"] = {
166705,
},
["Finale Kill Credit 1 [INTERNAL ONLY]"] = {
166709,
},
["Finale Kill Credit 2 [INTERNAL ONLY]"] = {
166710,
},
["投擲礦石"] = {
166711,
174877,
},
["Debug - Garrison - Terrified Townie1 Random Townie"] = {
166713,
},
["召喚大肚蛙"] = {
166718,
},
["活體生命"] = {
166719,
},
["燃燒熔岩"] = {
353247,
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
["Conceal Chicks"] = {
166745,
},
["Summon - Horde Marine 001"] = {
166746,
},
["Morph Powerup: Shield (garrison)"] = {
166750,
},
["秘法之花"] = {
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
["血腥劈斬"] = {
166767,
273316,
348385,
},
["Debug - Garrison - Terrified Townie3（Following Player）"] = {
166775,
},
["凜風"] = {
166789,
176265,
177139,
240954,
},
["循矩聖言"] = {
166780,
},
["聯盟賽騎"] = {
166784,
236928,
},
["耙爪"] = {
166786,
},
["耙爪召喚"] = {
166790,
},
["秘密姐妹相位"] = {
166791,
},
["耙爪呼叫寶寶"] = {
166792,
166793,
166807,
},
["永久假死（燒焦）"] = {
166794,
},
["虛空洪流"] = {
166799,
},
["收集生命之風"] = {
166798,
},
["寵愛寶寶"] = {
166808,
},
["召喚大劍師先祖"] = {
166809,
},
["轟炸行動監工頭"] = {
166810,
},
["風之步"] = {
166812,
166841,
166842,
175362,
175367,
175368,
},
["魔化遺毒"] = {
166814,
},
["部落賽騎"] = {
166819,
236920,
},
["鎖鏈綑綁"] = {
166822,
267943,
288063,
288064,
296631,
296633,
296947,
299328,
354005,
354008,
354009,
354010,
354012,
470152,
470153,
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
["魔化追蹤"] = {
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
["攜帶木箱（男矮人）"] = {
166852,
},
["去皮"] = {
166853,
166857,
166858,
},
["Arena Teleport: In"] = {
166854,
},
["抓住釣竿"] = {
166856,
167103,
},
["沃戈爾死亡群眾音效"] = {
166860,
},
["Kargath Dies Crowd Sound"] = {
166861,
},
["Summon Nobundo At Throne"] = {
166863,
},
["復仇者諾柏多正跟著你。"] = {
166870,
},
["秘法易變"] = {
390661,
},
["精神光束"] = {
166873,
166874,
166887,
166889,
167284,
167285,
},
["Cancel Follower Auras"] = {
166876,
},
["詐欺"] = {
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
["劈顱者之怒"] = {
166898,
},
["熾烈打擊"] = {
166927,
403443,
},
["削骨戰輪"] = {
166904,
166907,
166908,
176625,
176626,
176627,
176630,
},
["野蠻攻擊"] = {
166917,
166918,
},
["火岩鑽地"] = {
166919,
},
["召喚鴉母卡雅露 - 鴉語者1"] = {
166921,
},
["召喚鴉母卡雅露 - 鴉語者2"] = {
166922,
},
["召喚鴉母卡雅露"] = {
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
["髒鐵幣"] = {
166937,
},
["召喚鴉母卡雅露 - 鴉語者3"] = {
166931,
},
["軍歌"] = {
166932,
},
["鼓舞之風"] = {
166938,
},
["Dummy Aura - See Rexxar Quest Giver 002(Darktide Roost)"] = {
166964,
},
["翻找搜尋…"] = {
166966,
},
["Near Terrace of Dawn"] = {
166967,
},
["Cancel Dummy Aura - Dummy Aura - See Rexxar Quest Giver 002"] = {
166970,
},
["Trigger Multi Spells - Darktide Roost - Accept Quest - Q34450 (Rylak Rescue)"] = {
166974,
},
["狂怒強風"] = {
386849,
401178,
401217,
401227,
1299561,
1299626,
1299628,
1303627,
},
["Summon Anima (Ride to the top of Darktide Roost)"] = {
166983,
},
["召喚大魚"] = {
166987,
},
["Nuke Picker"] = {
166989,
},
["冤魂領域"] = {
167010,
},
["鐐銬鑰匙"] = {
297413,
},
["可怕旗幟"] = {
167024,
167025,
167026,
},
["爆炸風暴"] = {
167028,
167029,
167031,
167032,
},
["Cosmetic Void Storm Missile"] = {
167033,
},
["生成巫法之王"] = {
167047,
},
["Arena Intro Conversation"] = {
167052,
},
["Vul'gor Defeated Conversation"] = {
167059,
},
["低吼突襲"] = {
167063,
167064,
167066,
167067,
},
["雙重衝鋒"] = {
167065,
},
["遠古猛擊"] = {
167068,
},
["扭曲氣息"] = {
167071,
},
["Cho'gall Escapes Explosion"] = {
167073,
},
["Cho'gall Escaped Conversation"] = {
167074,
},
["Void Cosmetics"] = {
167081,
},
["Cancel Void Stone Aura"] = {
167083,
},
["永久假死（無法被追蹤）（沒有昏迷）"] = {
167084,
},
["腐化之風"] = {
167087,
237247,
},
["Shadow Hunter Kajassa: 1H Melee Instakill"] = {
167099,
},
["Shadow Hunter Kajassa: 2H Melee Instakill"] = {
167101,
},
["燒毀古樹屍體"] = {
167108,
170769,
},
["巨像潰擊"] = {
167110,
167111,
},
["Taxi: Shadowmoon Garrison to Darktide Roost, Shadowmoon Valley"] = {
167114,
},
["召喚崔克希‧焊炸"] = {
167116,
167154,
167160,
},
["召喚迪伯特‧翻鍋"] = {
167117,
167173,
167174,
167175,
},
["5枚聯盟03貨幣交還"] = {
167121,
},
["5枚聯盟04貨幣交還"] = {
167124,
},
["Void Glow Small"] = {
167127,
},
["鷹王：開始"] = {
167128,
},
["嗡鳴狂亂"] = {
167130,
},
["切下肉塊"] = {
167133,
},
["保護蜂后！"] = {
167136,
167137,
},
["鷹王"] = {
167138,
},
["鷹王：召喚載具"] = {
167140,
},
["刺入背部！"] = {
167142,
},
["查看雷射儀器"] = {
167144,
},
["Taxi: Frostfire Garrison to Darktide Roost, Shadowmoon Valley"] = {
167149,
},
["召喚亞茲珈"] = {
167157,
},
["鷹王：離開傳送門"] = {
167162,
},
["Summon Client-Side Scene: Crows"] = {
167163,
},
["震地撲擊"] = {
167164,
},
["Summon Conversation Bunny"] = {
167166,
},
["Control Point Credit"] = {
167168,
168792,
},
["傳送至日春"] = {
167169,
},
["召喚日春殘暴者"] = {
167176,
167177,
},
["壓縮"] = {
167178,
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
["Wor'var: Motivate Peon"] = {
167189,
},
["Item - Death Knight T17 Blood 2P Bonus"] = {
167192,
},
["回到基地！"] = {
167193,
169295,
},
["Channel Storm"] = {
167196,
},
["種植藤蔓"] = {
167197,
},
["元素專注"] = {
167205,
},
["金黃箭"] = {
167209,
1225181,
},
["Finale: Horde Boat"] = {
167212,
},
["Finale: Alliance Boat"] = {
167213,
},
["追隨者： 布魯多"] = {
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
["追隨者：鬥士范達姆"] = {
167225,
},
["召喚布魯多"] = {
167226,
},
["Zaela - General Trigger 4 to Passengers"] = {
167228,
},
["偉大怒靈"] = {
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
["鋼鐵之擊"] = {
167239,
167365,
168994,
172327,
174177,
174209,
176285,
},
["射擊膝蓋"] = {
167240,
},
["Cancel Dummy Aura - See Shelly Hamby"] = {
167243,
},
["召喚鬥士范達姆"] = {
167245,
},
["被詛咒的靈魂"] = {
167247,
243794,
243803,
243827,
243838,
243839,
243847,
243884,
247118,
287017,
351752,
353453,
},
["用長矛刺入"] = {
167248,
},
["鐵鉤"] = {
167255,
272662,
454546,
},
["Test Axis State"] = {
167256,
},
["Garrison - Attack - Terrified Townie in Tow"] = {
167258,
},
["召喚弗林特‧沙多摩爾"] = {
167263,
},
["Kill Credit: Saw Warlord's Meeting"] = {
167265,
},
["強打"] = {
167269,
168988,
},
["沉重之擊"] = {
167272,
168989,
},
["召喚凝血瓣"] = {
167274,
},
["真理之魂"] = {
167275,
},
["塔巴克守護者"] = {
167276,
},
["Debug Facing"] = {
167278,
},
["魯莽攻擊"] = {
167287,
},
["傳送回去"] = {
167288,
},
["召喚鴉奇虛牢籠"] = {
167289,
},
["Abandon Teleport"] = {
167292,
208630,
290257,
},
["Debug - Garrison - Bunny - Safe Location"] = {
167297,
},
["向前發射"] = {
167299,
},
["取下水晶"] = {
167301,
},
["岩石造型"] = {
167302,
167537,
168337,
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
["百人斬：召喚戰鬥員"] = {
167314,
},
["成功防守部落基地"] = {
167315,
167425,
},
["泰洛克的隕落：序章"] = {
167316,
},
["泰洛克的化身：序章"] = {
167317,
},
["擊碎"] = {
167318,
254875,
294645,
1241844,
},
["轟炸任務 - 佔領目標點1"] = {
167320,
},
["轟炸任務 - 佔領目標點2"] = {
167321,
},
["轟炸任務 - 佔領目標點3"] = {
167322,
},
["轟炸任務 - 佔領目標點4"] = {
167323,
},
["轟炸任務 - 佔領目標點5"] = {
167324,
},
["轟炸任務 - 佔領目標點6"] = {
167325,
},
["從哨站飛到暗影之藐"] = {
167328,
167360,
},
["風牙噬咬"] = {
167334,
},
["打鬥者衝鋒"] = {
167331,
},
["泰洛克的隕落"] = {
167333,
},
["泰洛克的隕落：召喚載具"] = {
167335,
},
["Kill Credit: Tanaan Gates"] = {
167337,
},
["召喚懷特西"] = {
167338,
},
["召喚路霸"] = {
167339,
167340,
},
["衰弱瓦斯"] = {
167344,
},
["Passive Uber DoT"] = {
167347,
},
["擊碎！"] = {
167348,
167357,
167847,
167862,
172129,
172130,
172131,
254876,
446139,
},
["Juan's Aura of Goodness"] = {
167349,
},
["燃焰爆發"] = {
300853,
300865,
300910,
},
["玩火自焚"] = {
214004,
214005,
214006,
},
["Gorgrond - Mill Treasure Barrier - B1 - Force Cast on Vehicle"] = {
167359,
},
["Dummy Strike"] = {
167381,
},
["召喚黑暗遊俠薇蘿娜拉"] = {
167382,
176056,
176074,
},
["召喚荷爾達‧影刃"] = {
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
["超打擊"] = {
335642,
},
["召喚梅格麥爾之子"] = {
167386,
167387,
167388,
},
["召喚梅格麥爾之子的後裔"] = {
167391,
167393,
167396,
},
["前踢"] = {
167404,
},
["泰洛克的隕落：深陷詛咒"] = {
167408,
},
["臨機應變增益效果"] = {
167409,
},
["卡德加的守望"] = {
167410,
167421,
167459,
167461,
},
["敲碎"] = {
167416,
1289913,
},
["地殼猛擊"] = {
167417,
388211,
418121,
1264503,
},
["召喚卡佳莎"] = {
167418,
},
["召喚大師"] = {
167419,
201169,
204551,
212628,
1240189,
},
["恐懼咆哮"] = {
167427,
},
["加入薰香"] = {
167443,
},
["加入的薰香"] = {
167444,
},
["一般觸發1"] = {
167447,
},
["薰香"] = {
167448,
198730,
290725,
397747,
},
["Fail - Krika Says Random Failure Text"] = {
167450,
},
["失敗光環"] = {
167451,
217247,
},
["Incense Credit"] = {
167452,
},
["泰洛克的隕落：頓失光明"] = {
167454,
},
["暗影爆"] = {
1242075,
1242076,
},
["Cosmetic - Void Explosion Self"] = {
167460,
183185,
},
["Trigger Rokhan"] = {
167464,
},
["毀滅者火砲"] = {
167467,
167468,
265751,
267172,
279516,
279517,
280324,
280325,
288289,
},
["用長矛困住"] = {
167473,
},
["閱讀神聖卷軸"] = {
167475,
167476,
167745,
},
["已選擇神聖卷軸"] = {
167481,
},
["Scroll Credit"] = {
167482,
},
["丟出神聖之羽"] = {
167488,
167489,
},
["神聖之羽"] = {
167490,
440670,
},
["Feathers Credit"] = {
167491,
},
["加入祝福之水"] = {
167493,
},
["加入的祝福之水"] = {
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
["召喚科里卡"] = {
167507,
},
["Play Client-Side Scene: Mangled Gronn Quest Credit"] = {
167509,
},
["強迫施放召喚科里卡"] = {
167511,
},
["Play Client-Side Scene: Mangled Gronn Cancel"] = {
167512,
},
["技能徹底解鎖"] = {
167517,
167518,
168021,
},
["萊拉克陷阱"] = {
167520,
},
["召喚破碎之手"] = {
167521,
},
["鷹王之令"] = {
167522,
},
["眼球"] = {
265315,
265348,
},
["血魄寶珠衝擊"] = {
167540,
},
["Carrying Wood"] = {
167542,
},
["解鎖"] = {
167545,
272225,
352846,
395826,
403008,
408054,
413243,
430229,
430232,
430878,
430879,
432338,
441193,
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
1219533,
1228225,
1237347,
1239225,
1251085,
1251086,
1251087,
1251088,
1252532,
1267134,
1276438,
1281972,
1281973,
1289057,
1289534,
1289729,
1291564,
1302385,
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
["Bleeding Hollow Altar FX（Vert）"] = {
167552,
},
["找到骨頭"] = {
167557,
},
["暗影斬擊"] = {
212028,
439621,
439686,
457502,
1311941,
},
["殘痛毒藥"] = {
167565,
167566,
167728,
168589,
168606,
},
["『君王』佩克斯"] = {
167568,
},
["受傷的伊萊克"] = {
167570,
},
["霜舞聚焦石"] = {
167572,
},
["撬開"] = {
167573,
},
["泰洛克的隕落：召喚爪衛"] = {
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
["召喚卡雅露"] = {
167580,
168579,
174120,
},
["強迫施放召喚卡雅露"] = {
167581,
},
["野性呼喚"] = {
167583,
185789,
185791,
361582,
361641,
361709,
361712,
362753,
362754,
},
["過熱砲擊"] = {
167589,
},
["推一把"] = {
167592,
218614,
237328,
},
["Blade Fist Amputation"] = {
167593,
167613,
177400,
},
["撕裂利爪"] = {
167597,
1245565,
1257780,
1257781,
1257782,
1265819,
1270822,
},
["要塞 - 攻擊 - 階段3 - 結束事件階段"] = {
167601,
},
["機械伐木機自訂騎乘"] = {
167608,
},
["Garrison - Push Need - Lumberjack Exit"] = {
167612,
},
["尖喙"] = {
167614,
278139,
},
["奮戰至死"] = {
167624,
167751,
167776,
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
["離開恐軌列車"] = {
167638,
167639,
167644,
167645,
},
["Blood Splatter"] = {
167641,
},
["尖刺爆射"] = {
167642,
},
["追隨者： 布魯克"] = {
167643,
},
["落羽"] = {
167647,
167648,
167649,
425655,
427652,
429592,
},
["元素禍害"] = {
167652,
167653,
167654,
},
["Sleep While Sitting"] = {
167659,
},
["恐軌列車"] = {
167663,
167665,
174943,
174944,
387368,
387369,
},
["突破暗潮"] = {
167673,
},
["陽炎吐息"] = {
167679,
},
["巨礫爆炸"] = {
167681,
222388,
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
["專心致志"] = {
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
["元素和諧"] = {
167703,
462866,
},
["Trigger Hansel"] = {
167704,
},
["Garrison - Walla Generator - Tavern"] = {
167705,
178678,
},
["烈陽輻射"] = {
167708,
},
["Garrison - Walla Generator - Get NPC Density"] = {
167713,
},
["Item - Druid T17 Restoration 4P Bonus"] = {
167714,
},
["自然智慧"] = {
167715,
177794,
},
["赤吉導引"] = {
167717,
},
["Item - Monk T17 Mistweaver 4P Bonus"] = {
167718,
},
["安裝好的陷阱"] = {
167733,
},
["受傷！"] = {
167734,
172200,
1297031,
},
["5枚部落04貨幣交還"] = {
167735,
},
["25枚部落04貨幣交還"] = {
167736,
},
["100枚部落04貨幣交還"] = {
167737,
},
["灼燒光環"] = {
167738,
167739,
},
["Item - Paladin T17 Protection 4P Bonus"] = {
167740,
},
["聖光防衛者"] = {
167742,
},
["祝福之水蒸氣"] = {
167744,
},
["A Potential Ally: Scene Flusher"] = {
167747,
},
["聯盟勝利"] = {
167748,
177783,
},
["部落勝利"] = {
167749,
177782,
},
["斬首之擊"] = {
167753,
},
["Lugging Large Rock"] = {
167754,
},
["尋血者"] = {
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
["傳送至塔南"] = {
167771,
},
["Garrison - Standard Bearer - Set New Spot"] = {
167773,
},
["眩目衝擊"] = {
167774,
},
["Garrison - Standard Bearer - Set New Spot (interact spell)"] = {
167778,
},
["Garrison - Standard Bearer - Horde（self）"] = {
167779,
},
["巨魔太陽眼鏡"] = {
167780,
},
["Painting Visual"] = {
167790,
},
["颶風之刃"] = {
167791,
},
["5枚部落03貨幣交還"] = {
167793,
},
["25枚部落03貨幣交還"] = {
167794,
},
["100枚部落03貨幣交還"] = {
167795,
},
["5枚部落02貨幣交還"] = {
167796,
},
["25枚部落02貨幣交還"] = {
167797,
},
["100枚部落02貨幣交還"] = {
167798,
},
["5枚部落01貨幣交還"] = {
167799,
},
["25枚部落01貨幣交還"] = {
167800,
},
["100枚部落01貨幣交還"] = {
167801,
},
["召喚鋒背野豬"] = {
167802,
},
["Jennica Visual"] = {
167804,
},
["召喚薇蘿娜拉"] = {
167805,
},
["Mercy Kill"] = {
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
427586,
427587,
427599,
466521,
1322315,
},
["亞茲珈‧刃怒"] = {
167816,
},
["召喚荷爾達"] = {
167818,
},
["巨魔武器護鞘"] = {
167820,
},
["艾斯蘭傳送門"] = {
167821,
167840,
},
["Goren Eating Meat"] = {
167829,
167836,
},
["摧毀靈魂水晶"] = {
167832,
},
["催眠護目鏡"] = {
167833,
},
["格古隆德傳送門"] = {
167835,
373516,
},
["接受托爾瑪克追隨者任務"] = {
167837,
},
["擊殺獎勵和清除"] = {
167842,
169319,
169472,
169746,
170199,
170590,
170610,
},
["追隨者：高階百夫長托爾瑪克"] = {
167843,
},
["Taxi: Shadowmoon Garrison to Broken Precipice, Nagrand"] = {
167848,
},
["單位框架"] = {
167854,
177684,
244310,
252157,
262260,
},
["玩家生命追蹤器 - MRN"] = {
167855,
},
["Garrison - Standard Bearer Loc Aura"] = {
167858,
},
["塔拉多爾傳送門"] = {
167859,
},
["納葛蘭傳送門"] = {
167861,
1223329,
},
["『裂地者』托格"] = {
167863,
},
["Garrison - Set Ignmore Combat"] = {
167864,
},
["洗劫"] = {
167874,
167875,
167876,
183838,
},
["鎖鍊拖行"] = {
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
["尋找要塞木料"] = {
167898,
167924,
},
["回收額外敵人"] = {
167900,
},
["泰洛克的隕落：暗無天日"] = {
167901,
},
["召喚聯盟伐木工"] = {
167902,
167969,
168201,
170207,
170500,
},
["魔化烈焰防火罩"] = {
167909,
},
["科瓦迪爾長船"] = {
230464,
230491,
},
["初級伐木"] = {
167911,
},
["惡魔寶典"] = {
167916,
176538,
176543,
176545,
176546,
},
["Summon Grunt Combatant"] = {
167918,
167939,
},
["Ping Combatant Summoner"] = {
167919,
},
["安裝中"] = {
167920,
169448,
169449,
237764,
265138,
269295,
291162,
291555,
348276,
},
["Kill Summoned Combatant"] = {
167921,
254705,
254709,
273037,
},
["洞中一聚: 接受任務"] = {
167925,
},
["陷阱發動"] = {
167929,
167933,
169163,
169164,
169441,
169443,
169444,
},
["Summon Cavalry Combatant"] = {
167930,
167938,
},
["A Worthy Vessel: Phase Aura"] = {
167934,
},
["召喚霍莫爾"] = {
167936,
169166,
169168,
},
["召喚湯米‧喬"] = {
167937,
169167,
169169,
},
["Start Shipment"] = {
167940,
},
["獻身捐軀：傳送術"] = {
167941,
},
["Cosmetic - Ogre LavaPillar Impact Base (scale x3.00)"] = {
167943,
},
["中級伐木"] = {
167946,
},
["高級伐木"] = {
167947,
},
["研究：戰爭守縛者墨水"] = {
167950,
},
["騎乘中"] = {
167949,
168144,
168147,
256439,
261141,
263139,
272577,
352560,
362462,
},
["痛苦的靈魂死亡"] = {
167951,
199383,
},
["Peon Axe Visual"] = {
167957,
},
["Kill Your Hundred: Teleport to Center"] = {
167960,
},
["召喚部落伐木苦工"] = {
167961,
168043,
168200,
170206,
170501,
},
["召喚伐木工陣營挑選器"] = {
167962,
167970,
168202,
170162,
170499,
},
["Early Cave-In Phase Time"] = {
167963,
},
["刺藤堆"] = {
167966,
167967,
177497,
},
["生成燃燒中的死者"] = {
167968,
},
["黃金星星"] = {
167971,
289409,
},
["伐木工垂降"] = {
167972,
167974,
},
["伏擊地點"] = {
167973,
},
["傾斜坦克車頂"] = {
167976,
},
["鋸齒利刃"] = {
167978,
},
["阻撓阿拉卡"] = {
167990,
},
["張貼階段性事件對話"] = {
167991,
},
["呼喚復仇者摩莫爾"] = {
167995,
},
["泰洛克的化身：召喚載具"] = {
167996,
},
["呼喚暗影獵手卡佳莎"] = {
167997,
},
["零件廠火焰噴射器"] = {
168000,
},
["卸載"] = {
168001,
168107,
},
["降落"] = {
168007,
168106,
},
["戰歌之力"] = {
168008,
168586,
168587,
168620,
},
["Arrow Patch"] = {
168012,
},
["Summon Windswept Raven Mother - Master"] = {
168022,
},
["Pinchwhistle Gearworks Flamethrower - Master (ELP)"] = {
168024,
},
["伐木狂背包"] = {
168026,
170069,
},
["伐木狂手鋸"] = {
168028,
},
["燃燒挑戰"] = {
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
["造型 - 射擊"] = {
168050,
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
["尚戈的暗影祝福"] = {
168063,
},
["Cosmetic - Shoot B"] = {
168064,
},
["召喚英雄"] = {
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
["破裂怒吼"] = {
168085,
},
["過勞"] = {
168088,
239661,
},
["秘能之牆"] = {
192933,
},
["伐木機炸彈"] = {
168097,
},
["Spore Burner Area Trigger"] = {
168100,
},
["震懾吼叫"] = {
168104,
196543,
255899,
},
["第二階天賦解鎖"] = {
168109,
},
["第三階天賦解鎖"] = {
168110,
},
["第四階天賦解鎖"] = {
168111,
},
["第五階天賦解鎖"] = {
168113,
},
["第六階天賦解鎖"] = {
168114,
},
["建立你的要塞。"] = {
168116,
},
["Cosmetic - Emote Eat (Bread)"] = {
168117,
},
["OLD - Restore Dionor"] = {
168119,
},
["拿鑰匙"] = {
168122,
233981,
},
["衝鋒！"] = {
168125,
169784,
183682,
289572,
323965,
325271,
325273,
357760,
357763,
357764,
},
["燒夷噴射器"] = {
168127,
},
["水晶工匠法杖"] = {
168130,
},
["泰洛克的化身"] = {
168131,
174708,
},
["設定相位"] = {
168136,
271820,
},
["泰洛克的化身：回收相位人工智慧施法"] = {
168140,
178794,
},
["設定等級"] = {
168245,
},
["提高等級"] = {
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
["Carrying Squash"] = {
168166,
},
["古羅潰擊"] = {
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
["Sleep Visual - Flavor"] = {
168181,
},
["Arena Credit"] = {
168182,
},
["觸發衝鋒"] = {
168185,
},
["攜帶袋子"] = {
168189,
172964,
255711,
370753,
},
["復活迪歐諾"] = {
168190,
},
["Grave Visual"] = {
168193,
},
["死靈法師引導"] = {
168194,
},
["Carrying Squash 2"] = {
168195,
},
["死靈法師引導飛彈"] = {
168196,
},
["Taxi: Frostfire Garrison to Broken Precipice, Nagrand"] = {
168209,
},
["召喚跳躍目標"] = {
168211,
},
["鋼鐵之星碰撞"] = {
168217,
168218,
179530,
179531,
},
["火箭燃油"] = {
168225,
194021,
},
["破碎之翼"] = {
168230,
},
["給予戰利品"] = {
168231,
},
["鋼鐵泊具"] = {
168251,
168252,
},
["升空！"] = {
168253,
},
["Ogre Raise Visual"] = {
168260,
},
["電霆之刃亮點指示"] = {
168262,
},
["週期性電霆之刃亮點指示"] = {
168263,
},
["要塞 - 攻擊 - 勝利 - 部落 - 中等"] = {
168265,
},
["要塞 - 攻擊 - 勝利 - 部落 - 低等"] = {
168266,
},
["啟動被遺忘的看守者"] = {
168267,
},
["造型引導"] = {
168271,
1267034,
},
["被遺忘的傀儡"] = {
168272,
168276,
},
["召喚的迪歐諾永久FX"] = {
168277,
},
["卡加斯詠唱音效"] = {
168278,
},
["啟動被遺忘的充能者"] = {
168281,
},
["侍僧亮點指示"] = {
168282,
},
["盤旋衝鋒單位"] = {
168283,
},
["Trinket Visual"] = {
168285,
},
["泰洛克的化身：卡加斯大屠殺"] = {
168287,
170424,
170439,
},
["Archaeology Template Spell"] = {
168289,
},
["齒痕斑斑的霜狼之斧"] = {
168290,
},
["霜狼先祖骨雕"] = {
168291,
},
["狼皮雪鞋"] = {
168292,
},
["頌戰者之鼓"] = {
168293,
},
["尖嘯吼板"] = {
168294,
},
["戰歌儀祭長槍"] = {
168295,
},
["金匠工錘"] = {
168296,
},
["元素風箱"] = {
168297,
},
["黑石剃刀"] = {
168298,
},
["增重砍斧"] = {
168299,
},
["帶勾匕首"] = {
168300,
},
["倒刺魚鉤"] = {
168301,
},
["罐裝石化眼珠"] = {
168302,
},
["儀祭刺青針具"] = {
168303,
},
["破損的象牙雕像"] = {
168304,
},
["先祖咒符"] = {
168305,
},
["燃油瓶"] = {
168306,
},
["古羅牙項鍊"] = {
168307,
},
["末日預言"] = {
168308,
},
["石槌繼承石"] = {
168309,
},
["石製鐐銬"] = {
168310,
},
["巨魔刻像"] = {
168311,
},
["雕刻象形圖案"] = {
168312,
},
["鬥士盾牌"] = {
168313,
},
["研缽和搗杵"] = {
168314,
},
["『盲目者』哈耿之眼"] = {
168315,
},
["石製假牙"] = {
168316,
},
["萊拉克騎乘鞍座"] = {
168317,
},
["帝國敕令石碑"] = {
168318,
},
["巫王趾戒"] = {
168319,
},
["戰槌酋長的戰槌"] = {
168320,
},
["攝夢符"] = {
168321,
},
["葬禮瓦罐"] = {
168322,
},
["敕令卷軸"] = {
168323,
},
["太陽寶珠"] = {
168324,
1254326,
1254353,
},
["日晷"] = {
168325,
},
["魔爪祭司面具"] = {
168326,
},
["流亡者攝夢符"] = {
168327,
},
["頂尖水晶"] = {
168328,
},
["頂尖象形文字"] = {
168329,
},
["頂尖卷軸"] = {
168330,
},
["泰洛克的破喙者"] = {
168331,
},
["Aggra Ghost Wolf"] = {
168340,
},
["「天懼式」個人運輸系統"] = {
168342,
},
["Roast Marshmallow"] = {
168346,
},
["遺忘伐木"] = {
168353,
},
["被網包住"] = {
168355,
168357,
168358,
178695,
178699,
178700,
178701,
212489,
212491,
212512,
212514,
212579,
212599,
212606,
212608,
212609,
212667,
215188,
442304,
442309,
},
["丟下魚"] = {
168359,
202097,
202103,
214112,
},
["救生艙撞擊"] = {
181326,
187996,
},
["捕到的魚"] = {
168364,
168465,
373490,
373537,
},
["召喚柏科斯"] = {
168365,
177446,
},
["炸彈狂"] = {
168367,
},
["抵達獸望崗哨"] = {
168368,
},
["暗夜利爪"] = {
168369,
168371,
168372,
},
["猛獸之牙"] = {
168392,
},
["局部暴雨"] = {
168393,
},
["泰洛克的化身：變成肖像"] = {
168397,
},
["急速射擊鎖定目標"] = {
168398,
},
["狂戰躍擊"] = {
168400,
168964,
168970,
},
["被動區域光環"] = {
168405,
},
["機器雞"] = {
168496,
168508,
},
["部落獸欄：切換至工坊03"] = {
168411,
},
["士兵"] = {
168413,
243229,
},
["士官"] = {
168415,
168432,
},
["上士"] = {
168416,
},
["士官長"] = {
168417,
},
["騎士"] = {
168418,
},
["中尉騎士"] = {
168419,
},
["上尉騎士"] = {
168420,
},
["一等騎士"] = {
168421,
},
["少校"] = {
168422,
},
["指揮官"] = {
168423,
243231,
},
["元帥"] = {
168424,
},
["戰場元帥"] = {
168425,
},
["總元帥"] = {
168426,
},
["城市保衛者"] = {
168427,
168428,
168444,
},
["斥候"] = {
168430,
400562,
},
["蠻兵"] = {
168431,
},
["資深士官"] = {
168433,
},
["一等士官"] = {
168434,
},
["石衛士"] = {
168435,
},
["血衛士"] = {
168436,
},
["軍團士兵"] = {
168437,
},
["百夫長"] = {
168438,
},
["勇士"] = {
168439,
277789,
278584,
283792,
},
["中將"] = {
168440,
},
["將軍"] = {
168441,
1221234,
1238125,
1259734,
},
["督軍"] = {
168442,
},
["高階督軍"] = {
168443,
},
["部落工坊：切換至獸欄03"] = {
168445,
},
["聯盟獸欄：切換至工坊03"] = {
168449,
},
["聯盟工坊：切換至獸欄03"] = {
168452,
},
["被發現了！"] = {
201935,
225488,
232158,
241829,
245310,
310992,
311300,
321738,
441129,
1243857,
1258376,
},
["召喚鋼鐵部落救生艙碰撞"] = {
168461,
168462,
},
["召喚鋼鐵部落爭鬥者"] = {
168463,
168464,
},
["Fall"] = {
168467,
},
["先祖狂亂"] = {
168468,
},
["Garrison - Force Banter - Guard - Danger - Cone - Get Guard"] = {
168483,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 4 Enter]"] = {
168485,
},
["處處無家處處家"] = {
168487,
168499,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 1 Killed] Breakers"] = {
168488,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Breakers"] = {
168490,
},
["爆炸觸發器"] = {
168494,
194040,
},
["箱子"] = {
168498,
433669,
1281682,
},
["Garrison Building Skip Construction Test"] = {
168505,
},
["遠古文物"] = {
168506,
176722,
},
["製造木材貨物"] = {
168507,
169082,
},
["更換釣餌"] = {
168510,
169212,
},
["Finish Taxi"] = {
168512,
},
["秘法轟擊"] = {
168513,
168516,
168518,
270670,
270671,
300359,
},
["Test Sentry Turret"] = {
168519,
},
["塑形者的堅韌"] = {
168520,
},
["製造木材+05"] = {
168523,
},
["製造木材+10"] = {
168524,
},
["製造木材+20"] = {
168525,
},
["強制爆炸"] = {
168528,
},
["Summon Ka'alu the Raven Mother - Reshad"] = {
168530,
168567,
},
["釋出靈魂"] = {
213638,
272238,
288857,
288859,
},
["精通：元素超載"] = {
168534,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 2 Killed] Primals"] = {
168546,
},
["哨衛砲塔"] = {
168549,
168550,
173498,
},
["Send Event - On Ebon Wings Complete"] = {
168558,
},
["戈瓦許復仇"] = {
168559,
},
["We Will Protect You! Horde"] = {
168560,
},
["戈瓦許復仇易傷效果"] = {
168561,
},
["燼槌復仇"] = {
168564,
},
["燼槌復仇易傷效果"] = {
168565,
},
["魔化束縛"] = {
195772,
195773,
218354,
226351,
236724,
248659,
252624,
},
["吃巨魔"] = {
168570,
},
["Summon Ka'alu the Raven Mother - Ravenspeaker 1"] = {
168571,
},
["Flagquest 36294"] = {
168572,
},
["Summon Ka'alu the Raven Mother - Ravenspeaker 2"] = {
168573,
},
["Flagquest 36295"] = {
168574,
},
["Summon Ka'alu the Raven Mother - Ravenspeaker 3"] = {
168575,
},
["召喚裂肢者"] = {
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
["召喚瑞薩德"] = {
168584,
168918,
181338,
},
["毀滅者復仇"] = {
168595,
},
["塑形者復仇"] = {
168596,
},
["Play Client-Side Scene: Spirit Sight"] = {
168597,
},
["+10 Timber"] = {
168600,
},
["塑形者易傷效果"] = {
168601,
},
["毀滅者復仇易傷效果"] = {
168602,
},
["服藥"] = {
168609,
168610,
},
["Garrison - Attack -  Building Burning - High (Burning) Force Cast on Ground Target"] = {
168611,
},
["召喚柯爾雷格‧史塔克"] = {
168612,
},
["召喚倫祖爾"] = {
168613,
},
["戰歌劫掠者！"] = {
168626,
170185,
},
["靈魂切割"] = {
202128,
202177,
232706,
247957,
452436,
},
["硫磺"] = {
168633,
168637,
168638,
},
["Ring of Trials: Varamhu - Cosmetic Aura"] = {
168631,
},
["已啟動風之圖騰"] = {
168632,
},
["關閉圖騰"] = {
168635,
},
["Skybeam, Lightning"] = {
168640,
},
["Vertex Color Bright Red (Less Awful)"] = {
168642,
},
["Alpha Ghost Cosmetic Spawn Spell Blue"] = {
168644,
},
["雇用貝露瑪‧迅石"] = {
176946,
},
["史立塞"] = {
168646,
},
["製造木材"] = {
168647,
168942,
168954,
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
["製造武器"] = {
1261787,
},
["製造飾品"] = {
1270703,
},
["製造項鍊"] = {
1270707,
},
["製造胸甲"] = {
295729,
295823,
296159,
296313,
302790,
310973,
326782,
326785,
454408,
469461,
},
["吐網"] = {
168689,
434578,
},
["召喚魯比"] = {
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
["Stun Players"] = {
168771,
},
["魔化灌注"] = {
186204,
190145,
230294,
240909,
241181,
1214966,
1290882,
},
["已啟動大地圖騰"] = {
168773,
},
["Skybeam, Nature"] = {
168775,
},
["Skybeam, Water"] = {
168777,
},
["Iron Docks Banter 04"] = {
168778,
},
["Skybeam, Fire"] = {
168779,
},
["已啟動水之圖騰"] = {
168780,
},
["已啟動火焰圖騰"] = {
168781,
},
["Ping Players"] = {
168782,
},
["卡爾洛斯亮點指示"] = {
168783,
},
["Iron Docks Banter 05"] = {
168784,
},
["Iron Docks Banter 06"] = {
168785,
},
["Boss Finale"] = {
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
["藤蔓造型引導"] = {
168807,
},
["魯比回家去"] = {
168813,
},
["魯比請客"] = {
168815,
},
["追隨者：金茲‧急嘯"] = {
168816,
171588,
},
["Summon - Buring Blade Assassin 003"] = {
168817,
},
["醉後大無畏"] = {
168832,
},
["[DND]Stacked The Deck"] = {
168834,
177839,
178541,
178542,
183895,
},
["咒織布"] = {
169669,
},
["強效咒織精華劑"] = {
168856,
},
["萬全準備"] = {
168857,
168899,
240987,
340550,
},
["黎明台"] = {
168858,
},
["迎風台"] = {
168859,
},
["減去5個貨幣"] = {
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
["清除複製體"] = {
168869,
204259,
345758,
},
["Cosmetic Attack Loop"] = {
168872,
},
["首領亮點指示"] = {
168873,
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
["元素之盾啟動"] = {
168886,
},
["強酸絲"] = {
168893,
},
["Cosmetic - Love is in the Air Heart State"] = {
168896,
233822,
},
["震動大地"] = {
168897,
252262,
257624,
370467,
375021,
376267,
378037,
},
["科里卡儀式引導"] = {
168898,
},
["傳送門效果：暴風之盾"] = {
168901,
176245,
},
["傳送門效果：戰爭之矛"] = {
168904,
176241,
},
["火焰孢子"] = {
168905,
},
["冰霜孢子"] = {
168906,
},
["強迫施放召喚瑞薩德"] = {
168919,
},
["召喚珀西"] = {
168920,
},
["強迫施放召喚珀西"] = {
168921,
},
["召喚爪衛"] = {
168924,
},
["強迫施放召喚爪衛"] = {
168925,
},
["戰略踢擊"] = {
168930,
169413,
401065,
401067,
401069,
},
["縛錘爆彈"] = {
168931,
168932,
168946,
},
["And Justice for Thrall: End of Cinematic 01 - Heal Full"] = {
168934,
},
["Cosmetic Flame Thrower"] = {
168937,
177621,
},
["碎刃片"] = {
169073,
},
["Aimed Shot Copy"] = {
168941,
},
["領袖的恩惠"] = {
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
["神聖大地圖騰"] = {
168960,
168962,
168972,
},
["Cosmetic - Cauldron"] = {
168966,
178564,
},
["召喚居民"] = {
168973,
},
["飛艇墜毀"] = {
168974,
},
["瑞薩德"] = {
168978,
},
["獎勵戰利品"] = {
168990,
},
["Ping Aggra"] = {
168991,
},
["打死不退"] = {
168992,
},
["臨終決戰"] = {
168993,
},
["劍刃洪流"] = {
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
["鋼鐵之星"] = {
169005,
169006,
},
["爆炸彈射座位"] = {
169032,
},
["彈射座位降落傘"] = {
169034,
},
["黑石巨腳"] = {
169041,
},
["鋼鐵之星爆發"] = {
169045,
},
["攜帶毒氣彈"] = {
169049,
},
["攜帶煙霧彈"] = {
169050,
},
["攜帶摧狂雷"] = {
169051,
},
["Tracking Quest - Garrison Attack - Hide old Baros / Thorn / Brightstone"] = {
169052,
},
["攜帶閃光雷"] = {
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
["Cancel Barrage"] = {
169072,
},
["Dummy Test"] = {
169074,
},
["摩登的驚人玩意兒"] = {
169077,
},
["發條零件"] = {
178242,
},
["戰爭顏料"] = {
169081,
178240,
},
["時光水晶"] = {
178241,
},
["風之憤怒"] = {
169095,
},
["火之憤怒"] = {
169096,
},
["大地之憤怒"] = {
169097,
},
["水之憤怒"] = {
169098,
},
["Poison Impact Chest"] = {
169099,
},
["活躍之血"] = {
169101,
169102,
169214,
176138,
},
["保齡球成就"] = {
169103,
169104,
169105,
},
["附加傷害"] = {
169108,
334779,
334783,
},
["生命洗禮"] = {
199380,
337209,
},
["生生不息"] = {
173537,
173539,
175976,
175977,
197915,
387228,
1302255,
},
["生成鞭笞者"] = {
344784,
},
["跳躍之腿"] = {
169133,
169137,
169138,
},
["跳躍吞食者殘渣"] = {
169134,
},
["跳躍吞食者"] = {
169135,
},
["隱士之躍"] = {
169139,
},
["建造繩梯"] = {
169141,
},
["Rope Ladder Visual"] = {
169142,
},
["Ashran Zone Aura"] = {
169143,
},
["歡迎來到艾斯蘭"] = {
169144,
169146,
},
["腐爛俯衝"] = {
169149,
169150,
},
["Jeremy's Test Everywhere Spell"] = {
169160,
},
["Wounded and Lying Down"] = {
169161,
},
["Player Damages Blackhand"] = {
169162,
},
["毒性砍擊"] = {
169172,
215319,
},
["Magaron Smash Scene"] = {
169173,
},
["強迫玩家對黑手造成致命傷害"] = {
169176,
},
["巨刃猛擊"] = {
169755,
169756,
175964,
175973,
},
["Ogron Exit Scene"] = {
169181,
},
["糾纏藤蔓"] = {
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
317705,
},
["Leather Item 1"] = {
169193,
},
["Leather Item 2"] = {
169194,
},
["搜索屍體"] = {
169195,
263761,
312269,
},
["棘狼出籠"] = {
169200,
},
["Dummy Aura - Garrison Attack 002"] = {
169210,
},
["Cancel Dummy Aura - Dummy Aura - Garrison Attack 002"] = {
169211,
},
["呼叫打臉王"] = {
169222,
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
["生長木質葉片"] = {
169265,
},
["形成軸刃"] = {
169266,
169306,
169320,
},
["超載起搏器9000-XL型"] = {
169268,
},
["絲網爬行"] = {
169271,
169293,
210644,
},
["Summon Guardians Horde"] = {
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
["Beast Burned"] = {
169283,
},
["Generic Tracking Aura [INTERNAL ONLY]"] = {
169289,
169290,
},
["氣動外骨骼護甲"] = {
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
["擊昏杜洛坦"] = {
169305,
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
["召喚獸人先祖"] = {
169321,
},
["落下 - 光束"] = {
169326,
},
["召喚巨魔先祖"] = {
169327,
},
["召喚鬼魅阿拉卡"] = {
169328,
},
["Forcecast Ghostly Arakkoa Ancestor"] = {
169329,
},
["強迫施放召喚巨魔先祖"] = {
169330,
},
["And Justice for Thrall: Garrosh's Feign Death"] = {
169333,
},
["碎裂大地"] = {
169334,
169343,
316837,
378454,
455255,
1240233,
},
["絕命掌"] = {
169340,
},
["勝利潰擊"] = {
169344,
},
["魔化尖刺"] = {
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
["歌頌花"] = {
169355,
},
["Garrison - Attack - Primals - Vines attacking Structure"] = {
169357,
},
["Kill Credit and Summon Conversation Bunny"] = {
169363,
},
["Garrison - Attack - Primals - Vines on Structure"] = {
169366,
},
["巨礫護盾"] = {
169372,
172038,
226236,
452546,
},
["有型"] = {
169374,
},
["Podling Biters"] = {
169378,
},
["Boulder Shield Visual"] = {
169379,
169380,
169381,
226238,
226239,
226240,
},
["Create Conversation"] = {
169385,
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
208391,
215780,
215781,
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
251251,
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
["釋放塑石者"] = {
169386,
},
["Wizard-in-Training Hat"] = {
169394,
},
["Summon Kairoz (Boss)"] = {
169396,
},
["塑石者傳送"] = {
169397,
},
["Placing"] = {
169400,
},
["小古羅潰擊"] = {
169401,
169402,
},
["血石"] = {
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
207711,
211664,
211682,
1224133,
},
["三重攻擊"] = {
169418,
169424,
169577,
169579,
176292,
176293,
},
["突圍者衝擊"] = {
169419,
169420,
169423,
288377,
},
["Meat Item 1"] = {
169434,
},
["Meat Item 2"] = {
169435,
},
["REUSE"] = {
169436,
169439,
169440,
169442,
169446,
179295,
200239,
288127,
292109,
360723,
360731,
360732,
360735,
360736,
360739,
360741,
445743,
445749,
470395,
1285773,
},
["Fur Item 1"] = {
169437,
},
["Fur Item 2"] = {
169438,
},
["劇毒爆發"] = {
1294656,
1294965,
1294968,
},
["Stun Durotan"] = {
169450,
},
["暗影之翼"] = {
169451,
200472,
218451,
},
["強化鋼鐵陷阱"] = {
169454,
},
["致命鋼鐵陷阱"] = {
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
["燃燒軍團公文"] = {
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
["星象圖"] = {
169468,
},
["Summon Khadgar - Upgrade Ring"] = {
169473,
},
["摧毀火砲"] = {
169474,
},
["Channel Shadow"] = {
169475,
},
["亞茲珈之焰"] = {
169485,
169578,
169625,
},
["Hataaru Encounter"] = {
169487,
},
["鋼喉"] = {
169488,
},
["哥布林火箭包"] = {
169490,
},
["生命之葉"] = {
169494,
},
["震耳狂吼"] = {
169498,
191527,
},
["人滿為患"] = {
169501,
},
["與葛爾薩克交談"] = {
169505,
179941,
},
["Kill Credit: Damek Bloombeard"] = {
169506,
},
["血紅威能"] = {
169507,
},
["Start The Trial of Faith"] = {
169509,
},
["Tuulani Encounter"] = {
169511,
},
["Garrison - Primals - Spawn Plant - Summon Podling, melee"] = {
169513,
},
["Garrison - Primals - Spawn Plant - Summon Podling, missile"] = {
169514,
},
["召喚托雷格‧石怒"] = {
169517,
},
["毒液彈幕"] = {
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
["投擲種子"] = {
169567,
345599,
345605,
345621,
},
["能量震波打擊"] = {
169569,
},
["要塞 - 攻擊 - 原始 - 吹葉"] = {
169573,
},
["殲滅護甲"] = {
169581,
},
["附魔粉碎"] = {
169582,
},
["紅矢"] = {
169583,
},
["鋸齒脊刺"] = {
169584,
320518,
338960,
},
["毒藥桶"] = {
169586,
},
["維爾泰洛克到鴉爪崗哨"] = {
169588,
},
["成功溶解"] = {
169589,
},
["Maraad Arrival"] = {
169591,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 2 Killed] Breakers"] = {
169592,
},
["滑溜"] = {
169593,
169598,
239420,
253709,
253710,
253713,
257833,
257949,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 2 Wave 1 Killed] Primals"] = {
169594,
},
["Maraad Encounter"] = {
169600,
169646,
},
["猛戰兵"] = {
169605,
},
["銀幣俱樂部"] = {
169606,
},
["大師級斥候"] = {
169607,
},
["迅捷恢復"] = {
169608,
169647,
},
["倖存者"] = {
169612,
},
["爭奪者"] = {
169616,
177374,
178854,
178856,
178858,
},
["部落最終之門"] = {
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
},
["Garrison - Attack - Victory - No Buildings Damaged - Primals"] = {
169637,
},
["Garrison - Attack - Primal - Spawn Plant - Trigger Thornbloom（Self）"] = {
169645,
},
["騎上坐騎"] = {
169650,
227584,
244457,
261963,
270265,
375372,
1229466,
},
["蓓琪‧轟籃"] = {
169654,
},
["劇毒之爪"] = {
169657,
172734,
177141,
264713,
},
["追隨者：『萬年青』菲拉爾克"] = {
169659,
169661,
169663,
169664,
},
["卡爾洛斯介紹部落"] = {
169660,
},
["Reverse Cast Ride Yrel"] = {
169662,
},
["Fel Lava Pillar Cosmetic"] = {
169682,
181298,
195751,
208435,
},
["投擲戰輪"] = {
169687,
169689,
169690,
},
["燃燒之力"] = {
169698,
},
["南海鎮怪物增幅光環"] = {
169704,
},
["暴躁"] = {
169710,
1292203,
1298974,
},
["菲拉爾克迷彩"] = {
169713,
},
["入侵的荊棘花"] = {
169715,
},
["Cosmetic: Dummy Aura - See Thrall Static 002"] = {
169717,
},
["頭錘！"] = {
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
["原始生成"] = {
169728,
},
["空洞的山峰裂片"] = {
169729,
},
["野蠻重擊"] = {
169733,
},
["Cosmetic: Dummy Aura - See Maraad Static 002"] = {
169735,
},
["Summon - Maraad (Running deeper into Blasted Lands)"] = {
169738,
},
["孢子已控制"] = {
169743,
},
["Summon Khadgar - Scrying Game"] = {
169745,
},
["孢子傳染"] = {
169747,
169828,
169829,
},
["召喚蒂瑪"] = {
169748,
},
["Solar Channeling"] = {
169751,
170594,
},
["鎖定殲滅"] = {
169759,
},
["開啟部落補給箱"] = {
178292,
},
["全滅傳送"] = {
169772,
169773,
169977,
169978,
288948,
369233,
369234,
369235,
},
["D'kaan Camouflage"] = {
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
["掃踢"] = {
169779,
},
["造型 - 持弓射箭C"] = {
169780,
},
["Cosmetic - HoldBow and Shoot A"] = {
169781,
},
["隊伍"] = {
169785,
247167,
},
["攻擊最高威脅者"] = {
169791,
},
["勇士試煉：放棄"] = {
169794,
},
["追蹤傳送"] = {
169795,
},
["魔化裂縫"] = {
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
["升降梯下方傳送"] = {
169799,
169800,
},
["逐漸失控"] = {
169801,
},
["放大300%"] = {
169802,
},
["將影像複製到目標上"] = {
169817,
},
["孢子影像生成法術"] = {
169818,
169819,
169820,
169821,
169822,
169884,
},
["釋放孢子"] = {
169834,
169835,
169836,
169837,
169838,
208939,
208940,
},
["瞬間凍結"] = {
169847,
169848,
},
["取回所有物"] = {
169853,
},
["孢子感染"] = {
169854,
},
["薩塔的所有物"] = {
169855,
175616,
},
["飄浮孢子"] = {
169856,
169877,
},
["召喚哈德利‧瑞卡德醫生"] = {
169857,
},
["Summon Podlings - 0"] = {
169864,
},
["變形虛弱"] = {
169869,
},
["Dark Void Aura"] = {
169870,
},
["Void Explosion Self"] = {
169871,
},
["召喚瓜瓜"] = {
169875,
},
["孢子進化"] = {
169885,
169886,
169887,
169888,
169889,
169890,
169891,
},
["Demolisher Volley Alliance Cosmetic"] = {
169911,
},
["We Will Protect You! Alliance"] = {
169914,
},
["魔化猛擊"] = {
187994,
194979,
},
["Final Gate Alliance"] = {
169921,
},
["Garrosh Intro Alliance"] = {
169922,
},
["德拉諾鍛造"] = {
263009,
264444,
264445,
},
["德拉諾裁縫"] = {
264626,
264627,
},
["德拉諾製皮"] = {
264588,
264589,
},
["德拉諾珠寶學"] = {
264544,
264545,
},
["手持肉塊"] = {
169927,
},
["Override Interact Radius - 10 Yards"] = {
169928,
},
["笨重揮擊"] = {
169929,
169930,
277482,
},
["生成泰克塔裂片"] = {
169931,
},
["重組聯盟"] = {
169934,
},
["突變的防衛者"] = {
169935,
},
["歐魯凱的法杖"] = {
169936,
169944,
},
["使伊芮爾昏迷"] = {
169937,
},
["Ping Alliance Heroes"] = {
169938,
},
["Ping Yrel Finale"] = {
169939,
},
["Cleanup Phases"] = {
169940,
},
["伊芮爾亮點指示"] = {
169941,
},
["Rocket Boots XTreme"] = {
169942,
},
["真菌增大"] = {
169945,
},
["Garrison - Attack - Ambient Light - Primals"] = {
169948,
},
["Highmaul Raid - Earth Fury - Spawn Dust Cloud"] = {
169949,
},
["場景：滅絕者雷米逃跑"] = {
169950,
},
["召喚佩妮"] = {
169953,
172890,
},
["Holding Quill"] = {
169954,
},
["召喚真菌腦"] = {
169955,
},
["Anchorite's Rise Kill Credit"] = {
169956,
169957,
169959,
169960,
169961,
},
["鋼鐵部落軍需品"] = {
169964,
},
["摧毀花粉莢"] = {
169965,
},
["時光抽取"] = {
169970,
},
["進入鑽地機"] = {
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
["聯盟之力"] = {
169976,
},
["Summon Guardians Alliance"] = {
169979,
169980,
169982,
169984,
169985,
169986,
169988,
},
["追隨者：泰勒上將"] = {
169987,
169991,
},
["歐魯凱的時間異常"] = {
169996,
},
["Garrison - Attack - Primals - Mutated Defender Start"] = {
169999,
},
["Cosmetic Ice Thrower"] = {
170002,
},
["召喚洛克勒博"] = {
170004,
170005,
170006,
},
["Cosmetic Frozen Wolves"] = {
170008,
},
["被俘"] = {
170010,
252803,
253048,
259703,
316908,
413100,
1225297,
},
["靈魂水晶"] = {
170011,
171966,
},
["吃水果"] = {
170013,
1285000,
},
["煥光球花粉"] = {
170349,
},
["Gorgrond - Vine Obstacle - A - Force Cast on Vehicle"] = {
170026,
},
["召喚杜納"] = {
170031,
},
["Phylarch Escape"] = {
170034,
},
["暗影符文2"] = {
170036,
},
["暗影符文1"] = {
170037,
},
["暗影符文3"] = {
170038,
},
["血祭之球光束"] = {
170044,
187398,
},
["Garrison - Attack - Primals - Mutated Defender Dies"] = {
170045,
},
["TEST Logging (NEW VISUAL)"] = {
170048,
},
["亞茲珈"] = {
170050,
170056,
},
["召喚葛里林"] = {
170051,
172892,
},
["炸藥介紹"] = {
170055,
},
["Horde 01 Currency Turn-in Everything"] = {
170057,
},
["踢爆木箱"] = {
170058,
},
["Override Interact Radius - 7 Yards"] = {
170060,
},
["烈焰衝鋒"] = {
255780,
263244,
419196,
419203,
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
["符文引導"] = {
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
["紫羅蘭堡監禁符文"] = {
170076,
},
["召喚樹樁"] = {
170079,
258413,
},
["時光考驗的知識"] = {
170086,
},
["Statue Effect"] = {
170087,
},
["Durn Chain Right"] = {
170088,
171392,
},
["General Trigger 5"] = {
170089,
258642,
321879,
},
["強迫召喚者觸發事件"] = {
170090,
},
["Durn Chain Released"] = {
170093,
},
["召喚金茲"] = {
170096,
},
["走私交易！"] = {
170097,
170108,
},
["召喚改裝車"] = {
170100,
457968,
},
["金茲轉換"] = {
170101,
},
["歐魯凱的權杖"] = {
170103,
170106,
},
["歐魯凱的冰霜異象"] = {
170104,
},
["Durn Chain Left"] = {
170112,
},
["Screen Effect Test - For Tina"] = {
170113,
},
["Invisible Targetting Aura"] = {
170115,
},
["唐恩擊碎獸人"] = {
170130,
},
["Enforce LOD 1"] = {
170133,
},
["Enforce LOD 2"] = {
170134,
},
["寶石粉末"] = {
170140,
},
["Duna Tracking Aura"] = {
170142,
},
["考量寒冰屏障"] = {
170144,
},
["Generic - Scale NPC by -50%"] = {
170147,
},
["破岩動畫"] = {
170151,
172371,
},
["Durn Root"] = {
170154,
},
["寒冰引導"] = {
170157,
},
["餵食虛無之狼"] = {
170158,
170168,
},
["舔舐"] = {
170159,
367322,
367339,
411409,
},
["杜納回到父親身邊"] = {
170160,
},
["Spore Colony Cosmetic"] = {
170165,
170172,
},
["回收杜納"] = {
170167,
},
["僵化古樹"] = {
170169,
},
["可開始伐木"] = {
170174,
},
["粉碎引導"] = {
170175,
},
["暗影籠罩"] = {
238104,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Primals"] = {
170179,
},
["寒冷氣候知識"] = {
170184,
},
["Deadly Aim Driver"] = {
170186,
},
["撕裂迴旋斬"] = {
170196,
},
["Summon Khadgar - Ring Upgrade"] = {
170197,
170589,
},
["接近神殿"] = {
170198,
},
["交易協定"] = {
170200,
},
["Cancel Shadow Sight"] = {
170210,
},
["伐木工解散"] = {
170217,
},
["黑暗蔓延"] = {
170220,
},
["Khadgar is Recovering"] = {
170219,
},
["播放《Legends of Azeroth》"] = {
170229,
1296033,
1296060,
},
["冰霜氣息"] = {
170230,
},
["Garrison - Attack - Gronnling Intro Sound"] = {
170231,
},
["播放《The Burning Legion》"] = {
170232,
1296080,
1296081,
},
["播放《Wrath of the Lich King》"] = {
170233,
1296090,
1296091,
},
["播放《The Shattering》"] = {
170234,
1296096,
1296097,
},
["播放《Heart of Pandaria》"] = {
170257,
1296100,
1296101,
},
["播放《A Siege of Worlds》"] = {
170264,
1296103,
1296104,
1296112,
},
["播放《Stormwind》"] = {
170265,
},
["播放《High Seas》"] = {
170266,
},
["伊奇"] = {
177399,
},
["觀察之眼"] = {
234155,
},
["侏儒乳牛（G4BC）"] = {
170284,
},
["暴風之翼"] = {
471565,
},
["侏儒乳牛（BSG）"] = {
170290,
},
["Garrison - Attack - Gronnling Intro Sound 0"] = {
170294,
},
["雙重踐踏"] = {
170299,
},
["驚嚇的化石"] = {
170309,
},
["彈藥"] = {
170310,
},
["伊芮爾對話"] = {
170315,
},
["看見葛羅瑪許"] = {
170316,
},
["加速凋零"] = {
170319,
},
["感染治療假人"] = {
170321,
},
["彈藥+5！"] = {
170323,
172874,
},
["彈藥+15！"] = {
170324,
},
["鐮形迴旋斬"] = {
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
["蝙蝠項圈"] = {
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
["Summon Kuruk（Shadowmoon）"] = {
170341,
},
["Alliance 00 Currency Turn-in Everything"] = {
170342,
},
["Horde 00 Currency Turn-in Everything"] = {
170343,
},
["獰笑骷髏面具"] = {
170345,
},
["拾取裁決錘"] = {
170346,
},
["召喚護礦人"] = {
170356,
185498,
185776,
},
["兇惡投擲"] = {
170367,
},
["不太真實的大腿骨"] = {
170368,
},
["刺藤旋"] = {
170369,
},
["推車召喚"] = {
170370,
},
["大地怒火"] = {
170374,
170377,
451837,
},
["裝備戰輪"] = {
170378,
},
["[DND]Raise Alchemy Skill"] = {
170380,
},
["召喚拉克索斯"] = {
170382,
},
["萬花爭妍"] = {
170383,
},
["Forcecast Summon Ore Protector"] = {
170384,
},
["傳送器重新充能中…"] = {
170385,
},
["Engineering TP Aura - Quest Completed - TP Activated"] = {
170386,
},
["幼鳥：完成事件"] = {
170387,
},
["召喚幽影谷刺棘魔花"] = {
170388,
},
["召喚幽影谷噴濺魔花"] = {
170391,
},
["靈魂通道"] = {
175688,
175690,
},
["索爾卡的獵物"] = {
170395,
},
["Diamonds Are Forever Quest Credit"] = {
170399,
},
["蔓藤拉扯"] = {
170400,
170404,
},
["瑪拉克的血性呼喚"] = {
170405,
},
["邪惡圖騰"] = {
170414,
170426,
174845,
},
["邪惡斬擊"] = {
170418,
},
["杜洛坦對話"] = {
170419,
},
["孢子已覆蓋"] = {
170421,
},
["被寄生"] = {
170423,
174761,
},
["Infesting"] = {
170427,
},
["巨魔之靴"] = {
170433,
170450,
},
["一刀兩斷"] = {
170436,
},
["亞克水晶塔"] = {
170441,
},
["Smoke Ring"] = {
170445,
172847,
},
["蒸汽翻騰"] = {
170449,
170464,
170475,
172351,
},
["招募沙琵"] = {
170451,
},
["粉碎亞克水晶"] = {
170454,
},
["塔拉多爾樹木幻象"] = {
170455,
},
["笨拙揮擊"] = {
170456,
},
["腥紅斬擊"] = {
170465,
190133,
},
["And Justice for Thrall: Summon Warsong Hit Arrow"] = {
170467,
},
["鬼靈斬擊"] = {
189288,
1255570,
1262577,
},
["And Justice for Thrall: Warsong Hit Arrow 01"] = {
170471,
},
["暗影藥劑螢幕效果"] = {
170472,
},
["And Justice for Thrall: Warsong Hit Arrow 02"] = {
170473,
},
["Garrison - Attack - Damage Building"] = {
170476,
},
["索爾的正義：戰歌箭沒射中"] = {
170492,
},
["征服精煉藥劑"] = {
170494,
},
["集束手榴彈"] = {
170497,
},
["召喚阿萊克斯‧巴羅夫"] = {
170502,
},
["召喚維爾頓‧巴羅夫"] = {
170503,
},
["跳躍孢子"] = {
170504,
170507,
342070,
342099,
},
["要塞：寵物園"] = {
170506,
},
["And Justice for Thrall: Summon Warsong Miss Arrow"] = {
170513,
},
["猛烈毒霧"] = {
170515,
342110,
},
["Barov Dummy Visual"] = {
170516,
},
["引爆中"] = {
170517,
170734,
189132,
189135,
189137,
},
["炸藥"] = {
240444,
243110,
243175,
243180,
305674,
305717,
305718,
341671,
412653,
469987,
1239166,
},
["Feral Spirit Windfury Driver"] = {
170523,
},
["X光掃描"] = {
170524,
170525,
177609,
},
["Kill Credit - Grom'kar Dispatch"] = {
170527,
},
["召喚霜草護草人"] = {
170531,
},
["建立對話"] = {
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
208383,
208388,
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
225117,
226278,
228178,
228522,
228529,
228573,
228759,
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
386093,
},
["Creature - Fail 95"] = {
170534,
},
["召喚火草護草人"] = {
170539,
},
["Forcecast Summon Fireweed Herb Protector"] = {
170540,
},
["召喚星辰花護草人"] = {
170541,
},
["Forcecast Summon Starflower Herb Protector"] = {
170542,
},
["召喚塔拉多爾蘭花護草人"] = {
170543,
},
["強迫施放召喚塔拉多爾蘭花草保衛者"] = {
170544,
},
["召喚格古隆德捕蠅草護草人"] = {
170545,
},
["Forcecast Summon Gorgond Flytrap Herb Protector"] = {
170546,
},
["召喚納葛蘭箭矢花護草人"] = {
170547,
},
["Forcecast Summon Nagrand Arrowbloom Herb Protector"] = {
170548,
},
["追隨者： 阿萊克斯‧巴羅夫"] = {
170550,
},
["追隨者： 維爾頓‧巴羅夫"] = {
170551,
},
["製造銅錠"] = {
170552,
},
["奎克索的神奇藥水"] = {
170553,
},
["流動暗影"] = {
170558,
},
["觸發生物特殊表情5秒"] = {
170560,
},
["Play Scene - Cosmetic Rylak"] = {
170562,
},
["德米之擊"] = {
170563,
},
["弧形揮擊"] = {
170565,
},
["踢蛋"] = {
170568,
170570,
},
["被蛋攻擊"] = {
203253,
},
["鎖鏈擒握"] = {
170574,
},
["岩石呼喚"] = {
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
["快刀手"] = {
170584,
},
["元能"] = {
170585,
170586,
170587,
170588,
187828,
255832,
255834,
343725,
},
["S.O.S.信號槍"] = {
170591,
170593,
},
["大師姿態"] = {
170595,
},
["召喚阿塔烏爾"] = {
170600,
},
["呼叫伐木工"] = {
170601,
},
["強烈猛擊"] = {
170607,
357096,
1310754,
1310755,
},
["Summon Khadgar - Garona Scene"] = {
170609,
},
["召喚阿萊克斯‧巴羅夫和農民"] = {
170611,
},
["S.O.S. Flare Visual"] = {
170613,
170649,
},
["消耗虛無"] = {
177307,
},
["惡毒之握"] = {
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
["拖走屍體"] = {
170638,
},
["Penny Quests Complete"] = {
170641,
},
["Glirin Quests Complete"] = {
170642,
},
["Shadow Orbs (Spawn Spell)"] = {
170643,
},
["獵頭"] = {
170644,
170645,
},
["Generic - Small Cammera Shake on Cast (Players only - 150 yard radius)"] = {
170662,
},
["水波投擲"] = {
170668,
399513,
399682,
399683,
399686,
399698,
399703,
},
["Goren Spawn"] = {
170670,
170671,
172678,
},
["虛無引導"] = {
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
["鎖鍊齊射"] = {
170679,
171041,
173043,
},
["Gorgrond - Vine Obstacle - A - Riding Shredder Check"] = {
170688,
},
["劇毒之刃"] = {
257281,
},
["Cosmetic - Earth Dustcloud State"] = {
170690,
},
["Play Anim Kit Mill Treasure Obstacle"] = {
170692,
},
["製造草藥貨物"] = {
170693,
178655,
},
["製造礦場貨物"] = {
170696,
178656,
},
["塔岩水晶"] = {
170700,
170832,
},
["塔岩再結晶裝置"] = {
178351,
178381,
178382,
178383,
},
["大型塔岩增幅器"] = {
170703,
},
["加速塔岩"] = {
170722,
},
["大型加速塔岩"] = {
170728,
},
["啟動炸彈機器人"] = {
170736,
170737,
170739,
170745,
},
["黑暗之熵"] = {
170746,
},
["暗影吐息"] = {
466868,
467218,
467220,
472217,
},
["寵物訓練師"] = {
170758,
},
["Goren Egg Trigger"] = {
170760,
},
["喝下藥劑"] = {
170770,
},
["Swarmleaf Visual"] = {
170771,
},
["Shadowbark Visual"] = {
170789,
},
["傳送到影月谷"] = {
170790,
},
["治療受傷的目標"] = {
170791,
},
["精華複製"] = {
170793,
170797,
},
["Item - Monk WoD PvP Mistweaver 2P Bonus"] = {
170799,
},
["Abandon Quest Rylak Rescue (Darktide Roost)"] = {
170805,
},
["赤吉護佑"] = {
170808,
},
["釋放阿拉卡流亡者"] = {
170810,
},
["瘟疫之池"] = {
170811,
170867,
170868,
},
["鋼鐵部落執旗者"] = {
170814,
},
["召喚戒指"] = {
170815,
170817,
},
["卡特就在附近"] = {
170816,
},
["風"] = {
170818,
219113,
220515,
227878,
250683,
286452,
286453,
316460,
385446,
1300930,
},
["Dummy Aura - Hide Rylak - Quest \"A Good Death\""] = {
170822,
},
["熾亮火圈"] = {
170823,
},
["Cancel Dummy Aura - Dummy Aura - Hide Rylak - Quest \"A Good Death\""] = {
170829,
},
["吸水"] = {
170849,
},
["Push Action Set to Self"] = {
170841,
},
["脫水"] = {
170843,
},
["Despawn Area Triggers"] = {
170844,
171034,
172595,
276861,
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
["德希克斯死亡"] = {
170861,
},
["10戒指獎勵法術"] = {
170862,
},
["25戒指獎勵法術"] = {
170863,
},
["50戒指獎勵法術"] = {
170864,
},
["Adrian Throw Boulder Test Copy"] = {
170865,
},
["腐爛箭"] = {
243463,
},
["Item - Rogue WoD PvP Subtlety 4P Bonus"] = {
170877,
},
["虛無氣息"] = {
1241864,
1241880,
1243775,
1243850,
1243853,
1256762,
1256855,
1257629,
1286266,
},
["暗影變換"] = {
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
["釣魚技能+4"] = {
170885,
},
["獻上靈魂"] = {
306594,
342027,
},
["擊喉"] = {
170889,
170890,
170891,
},
["岩石活化"] = {
170896,
},
["雙手近戰攻擊"] = {
170899,
},
["食物和飲料"] = {
170906,
225743,
251232,
272819,
297098,
318086,
327786,
340109,
455961,
458739,
462177,
470284,
471335,
1232065,
1269916,
1269917,
1284472,
1284501,
1286537,
1291849,
1291850,
1291852,
1291853,
1291854,
1291856,
1291858,
1291860,
1291940,
1291941,
1291942,
1291943,
1291944,
1291945,
1291946,
},
["從哨站飛到急嘯零件廠"] = {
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
["包得緊緊的"] = {
246387,
},
["回生光輝"] = {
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
["翻覆符石"] = {
170943,
171449,
},
["變成幻影之像"] = {
170944,
},
["召喚羅史達克轉換"] = {
170945,
},
["時光行者的呼喚"] = {
170946,
},
["切割機亮點指示"] = {
170959,
},
["時間對我們有利"] = {
170962,
},
["虛無"] = {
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
},
["牧牛"] = {
170970,
170976,
},
["野蠻人"] = {
170972,
199148,
280745,
280746,
},
["Dew Warping"] = {
170973,
},
["Victory Cleanup"] = {
170977,
},
["音波攻擊"] = {
170983,
170984,
312511,
312512,
312513,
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
["強迫召喚者觸發事件6"] = {
171008,
},
["惡意滋長"] = {
171009,
274576,
274582,
274664,
1322739,
1323041,
},
["燃燒守護"] = {
171011,
171012,
1297064,
},
["活力滋長"] = {
171013,
},
["Wrecked Hotrod State"] = {
171015,
},
["威猛咆哮"] = {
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
["鋼鐵戰吼"] = {
171036,
173042,
},
["悶燃衝鋒"] = {
171037,
171038,
},
["掃蕩轟炸"] = {
171039,
},
["透穿戳刺"] = {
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
["吞噬虛無"] = {
283799,
284890,
1228003,
1228179,
1228184,
1231327,
1267105,
1267111,
1322634,
},
["虛無內爆"] = {
1246576,
},
["熵之盾"] = {
430125,
450628,
},
["強化復活戰寵"] = {
171081,
},
["聚合虛無"] = {
244602,
246139,
1277350,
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
["水球"] = {
172182,
240478,
470372,
1293208,
},
["黑色火焰"] = {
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
["巨魔陷阱音效"] = {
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
["Taxi Path to Gorgrond"] = {
171127,
},
["Duna & Haephest Conversation"] = {
171128,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Despawn (cosmetic)"] = {
171129,
},
["鋸齒長矛"] = {
171132,
},
["元素焊接器"] = {
171133,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Spawn In"] = {
171137,
},
["暗影枷鎖"] = {
171140,
},
["Item - Priest WoD PvP Discipline 4P Bonus"] = {
171141,
},
["Item - Priest WoD PvP Holy4P Bonus"] = {
171142,
},
["虛無天空"] = {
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
["召喚維爾頓‧巴羅夫和農民"] = {
171160,
},
["神聖集中"] = {
171162,
},
["Item - Mage WoD PvP Fire 4P Bonus"] = {
171169,
},
["點火棒"] = {
171170,
},
["解毒劑"] = {
171173,
438357,
441887,
},
["活潑煙火發射器"] = {
171184,
},
["攜帶木箱"] = {
171187,
171198,
171205,
172990,
173166,
188220,
189451,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Controller"] = {
171188,
},
["Garrison - Attack - Shadowmoon - Summon Circle - Despawn Nearby Nodes"] = {
171190,
},
["踩扁劇毒黏菌"] = {
171191,
},
["追隨者： 縛魂者圖菈妮"] = {
171192,
},
["Engineering TP Aura - Flavor - Player Left Elodor"] = {
171195,
},
["追隨者： 愛伊達‧明曦"] = {
171202,
},
["Garrison - Attack - Shadowmoon - Summoning Circle Spawn Aura"] = {
171203,
},
["吊載木箱"] = {
171209,
},
["追隨者： 防衛者伊蘿娜"] = {
171221,
},
["傳送門效果：破碎臺地，部落"] = {
171229,
},
["Summon Kenos - Mid Point Cosmetics"] = {
171230,
},
["Garrison - Shadowmoon - Spawn Skeleton 1"] = {
171235,
},
["追隨者： 阿哈姆"] = {
171244,
},
["隱形卷軸"] = {
255878,
},
["城鎮傳送卷軸"] = {
270819,
299697,
299699,
302809,
302810,
},
["傳送門效果：破碎灘頭，聯盟"] = {
171248,
},
["Garrison - Attack - Shadowmoon - Summon Building Damaged Tracker"] = {
171251,
},
["啟動每日最大等級選擇"] = {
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
["啟動選擇：霜火血槌對影月萊拉克"] = {
171257,
},
["強效光潔精華劑"] = {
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
474284,
},
["多頭蛇蛋"] = {
171339,
265554,
},
["摧毀陷阱"] = {
171340,
},
["扭曲現實"] = {
174430,
302669,
302670,
304241,
403900,
},
["副本樣板產生器"] = {
171344,
},
["Item - Mage WoD PvP Arcane 2P Bonus"] = {
171349,
},
["Item - Mage WoD PvP Arcane 4P Bonus"] = {
171351,
},
["攻城戰鎚"] = {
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
["咬碎"] = {
171359,
171371,
252783,
330636,
387049,
389572,
393609,
1227061,
1237166,
1237167,
1237267,
1295398,
},
["Kimzee's Flying Machine - Cured Infected 2"] = {
171360,
},
["Garrison - Attack - Shadowmoon - Summon Circle Controller Beam"] = {
171365,
},
["秘法監牢"] = {
229150,
398947,
1237728,
},
["更換發光爐石"] = {
171367,
},
["Item - Warlock WoD PvP Affliction 2P Bonus"] = {
171377,
},
["Item - Warlock WoD PvP Affliction 4P Bonus"] = {
171379,
},
["惡魔強化"] = {
171380,
172681,
230217,
253430,
},
["Item - Shaman WoD PvP Restoration 2P Bonus"] = {
171381,
},
["精神活力"] = {
171382,
279646,
279648,
289335,
},
["Item - Warlock WoD PvP Destruction 2P Bonus"] = {
171383,
},
["破壞繩子"] = {
171387,
},
["踢飛魔花人"] = {
171389,
174732,
},
["光潔皮革"] = {
171391,
171713,
},
["Item - Warlock WoD PvP Demonology 2P Bonus"] = {
171393,
174610,
},
["繩索樁"] = {
171395,
},
["惡魔堅韌"] = {
171397,
386617,
},
["鎖住自己"] = {
171399,
181963,
182255,
},
["召喚繩索樁"] = {
171403,
},
["Item - Warlock WoD PvP Demonology 2P Bonus（Low HP Buff）"] = {
171404,
},
["粉碎之石"] = {
171410,
413387,
},
["Item - Druid WoD PvP Guardian 2P Bonus"] = {
171408,
},
["打斷玩家的引導過程"] = {
171413,
},
["寶藏炸彈"] = {
171415,
171416,
171417,
171423,
171424,
171426,
171428,
171437,
},
["Destroy Rope Cosmetic"] = {
171419,
},
["機油炸魚片"] = {
171421,
},
["Item - Paladin WoD PvP Protection 4P Bonus"] = {
171427,
},
["Item - WoD PvP Set Bonus Tank PBAOE Target Finder"] = {
171431,
},
["Garona Teleports Away"] = {
171435,
},
["Kalandrios' Winds"] = {
171441,
},
["Item - Monk WoD PvP Brewmaster 4P Bonus"] = {
171445,
},
["Sea Mine Visual"] = {
171447,
},
["高爆榴彈"] = {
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
["阿曼蘇爾之眼"] = {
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
["魔化衝鋒"] = {
171459,
171461,
219294,
235920,
},
["召喚哥布林"] = {
171464,
269584,
},
["裂片轟炸"] = {
171467,
171468,
171469,
},
["Flying Machine Dismount - Kimzee"] = {
171472,
},
["重學伐木精通"] = {
171474,
},
["虛無精華"] = {
293454,
293461,
1233445,
1266008,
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
["僅限太陽灌注光束"] = {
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
["太陽灌注光束與目標狀態"] = {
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
["召喚露瑪"] = {
171512,
},
["Quest Invisibility 1"] = {
171514,
},
["酸液之池"] = {
171530,
},
["Gate Teleport 01"] = {
171534,
},
["Gate Teleport 02"] = {
171535,
},
["月沐"] = {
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
["切割旋風"] = {
171537,
},
["Cancel Summon Dummy Aura"] = {
171538,
},
["拯救靈魂"] = {
331627,
341826,
342615,
342616,
353543,
363049,
363066,
},
["團結工作"] = {
171543,
171545,
},
["薊尾草果實"] = {
171548,
},
["打碎萊拉克的蛋"] = {
171550,
},
["復仇之魂"] = {
185296,
185312,
185318,
185320,
},
["彈簧尖刺陷阱"] = {
171572,
},
["投擲大型彈藥箱"] = {
171580,
},
["金茲生成"] = {
171587,
},
["Summon Faerie Dragon Flight Taxi to Scenario"] = {
171589,
},
["Summon Laughing Ravager Flight Taxi to Scenario"] = {
171593,
},
["移除飛行器"] = {
171594,
},
["影月谷傳送門"] = {
171595,
396417,
},
["霜火峰傳送門"] = {
171596,
},
["傳送至阿拉卡山"] = {
171597,
1277390,
},
["格古隆德熱身賽"] = {
171598,
},
["牧地傳送門"] = {
171600,
171602,
},
["汲魂儀式"] = {
171601,
171611,
171679,
171680,
171681,
171682,
171683,
171684,
171685,
},
["快速拆卸標記"] = {
171603,
},
["聲音"] = {
171608,
193726,
237731,
334416,
},
["格古隆德終章"] = {
171610,
172526,
172535,
176740,
176741,
176743,
},
["緩行的靈魂"] = {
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
["50光環獎勵法術"] = {
171643,
},
["25光環獎勵法術"] = {
171644,
},
["10光環獎勵法術"] = {
171645,
},
["能量之泉"] = {
171651,
227054,
227055,
},
["鋼鐵火砲殘骸"] = {
171650,
},
["選擇追隨者：遊俠雪兒"] = {
171655,
},
["選擇追隨者：見習工藝師安德倫"] = {
171656,
},
["選擇追隨者：復仇者歐納拉"] = {
171657,
},
["選擇追隨者：放棄任務"] = {
171661,
178302,
},
["選擇追隨者：完成選擇"] = {
171662,
178301,
},
["產生火砲殘骸"] = {
171663,
171667,
171670,
},
["鋼鐵火砲殘骸飛彈"] = {
171665,
171668,
171671,
},
["PRINT ALL INCOMING SPELLS"] = {
171687,
},
["真鋼錠"] = {
171690,
171718,
},
["強化真鋼精華劑"] = {
171709,
},
["強效鋼鑄精華劑"] = {
171711,
},
["Zone Aura - Test Aura"] = {
171724,
},
["頂尖砲塔離開法術"] = {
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
["召喚阿哈姆"] = {
171734,
},
["排泄物拋擲"] = {
171739,
},
["Cancel Hookshot Bait Aura"] = {
171741,
},
["追隨者： 納特‧帕格"] = {
171742,
},
["Lost Spirit Visual"] = {
171748,
},
["粉碎黑石"] = {
171749,
},
["黑石回震"] = {
171750,
},
["憎惡裂片"] = {
171751,
171762,
171763,
},
["虛無儀式"] = {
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
["閱讀"] = {
208841,
210401,
240226,
312393,
317901,
464912,
1228282,
1254495,
1255692,
1303861,
},
["加入儀式"] = {
171770,
},
["洛爾丹層級檢查器"] = {
171778,
},
["儲存的殘影"] = {
171785,
},
["毒液噴散"] = {
171786,
171790,
171904,
174990,
174992,
},
["擊昏儲存的殘影"] = {
171789,
},
["Trail Visibility 01"] = {
171797,
},
["Trail Visibility 02"] = {
171798,
},
["碎骨斬"] = {
171799,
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
["太陽雕紋"] = {
171803,
182158,
},
["集合！"] = {
171853,
171855,
177847,
177848,
},
["Demonspeaker Visual"] = {
171854,
},
["摧毀補給品"] = {
171860,
},
["干涉"] = {
171864,
},
["機動跳躍"] = {
171874,
171875,
},
["Create Shipment - Blacksmithing - Intro Quest"] = {
171885,
173056,
},
["強制降低LOD"] = {
171887,
},
["碎裂之網"] = {
171892,
},
["Big Frostfire Gun Kill Credit"] = {
171895,
},
["召喚妮莎飛到怒之裂口"] = {
171896,
171898,
},
["Create Garrison"] = {
171903,
171910,
171976,
171977,
309391,
},
["Upgrade Garrison"] = {
171905,
171913,
},
["暗影防衛"] = {
171908,
},
["時間異常FX"] = {
171925,
},
["破碎之手陷阱"] = {
171927,
171931,
171932,
171994,
},
["斷骨斬"] = {
171928,
},
["安裝陷阱"] = {
171934,
},
["Learn Blueprints"] = {
171939,
171940,
171954,
171955,
},
["Finalize Buildings"] = {
171944,
174881,
174882,
},
["皮開肉綻"] = {
171946,
177066,
1233453,
},
["Garrison - Attack - Terrified Townie1 - Self"] = {
171947,
},
["Create Shipment - Blacksmithing"] = {
171949,
},
["搭乘鋼鐵石毀車"] = {
171956,
},
["Create Shipment - Blacksmithing - Shipment"] = {
171959,
173066,
},
["召喚士兵崔斯坦"] = {
171960,
},
["魔法羽刺"] = {
171962,
171980,
171981,
313898,
},
["Grant Resources"] = {
171964,
171965,
219962,
},
["水晶死亡"] = {
171969,
},
["Grant Followers"] = {
171971,
171972,
171978,
171979,
},
["托爾瓦斯水晶劍"] = {
171973,
},
["Taxi: Shadowmoon Garrison to Ashran Staging Area"] = {
171974,
},
["鬆綁"] = {
171983,
276760,
},
["Channel Arcane"] = {
171984,
},
["吞食萊拉克"] = {
171985,
171986,
171988,
},
["Hold Potion"] = {
171987,
175959,
},
["傳教"] = {
171991,
172013,
},
["Rylak Egg Bloody Explosion (Green, target Object)"] = {
171995,
},
["Large Rylak Egg Bloody Explosion (Green, target Object)"] = {
171996,
},
["窒息煙霧"] = {
257651,
387582,
387584,
},
["奴役生物偽裝"] = {
172016,
},
["刺尾蜂毒"] = {
172019,
},
["綻放玫瑰"] = {
172045,
},
["Hold Bread Basket"] = {
172032,
},
["Have Not completed Quest 34355 Invisiblity 25"] = {
172036,
},
["爬繩子"] = {
172037,
191253,
291202,
},
["魯恰多裝束"] = {
172039,
},
["毀滅傳送門"] = {
172041,
184693,
},
["骨串"] = {
172042,
},
["終極打擊"] = {
172046,
},
["紫色幽靈"] = {
172048,
},
["桑托之日"] = {
172050,
},
["暗夜惡魔"] = {
172051,
},
["白色貓頭鷹"] = {
172054,
},
["Have Not completed Quest 34355 See Invisible 25"] = {
172055,
},
["快速連打"] = {
172057,
172614,
},
["召喚再活化的骸骨"] = {
172059,
},
["Carry Broken Sword"] = {
172063,
},
["召喚鋼鐵伏擊者"] = {
172064,
172065,
},
["Carry Heated Sword"] = {
172067,
},
["易形之覺"] = {
172709,
173250,
178901,
},
["Carry New Sword"] = {
172072,
},
["Have completed Quest 34355 Invisiblity 26"] = {
172076,
},
["召喚夜影怨靈"] = {
172079,
},
["Have completed Quest 34355 See Invisible 26"] = {
172080,
},
["預支意念"] = {
172084,
},
["儲存意念"] = {
172089,
},
["現實泡泡"] = {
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
["饜足薰香"] = {
172117,
},
["Lean Against Shovel"] = {
172121,
},
["Laughing Skull Mask Visual"] = {
172123,
295918,
},
["召喚崗哨"] = {
172124,
},
["捆綁"] = {
172125,
},
["我被攻擊了！"] = {
172134,
},
["希瓦拉"] = {
172143,
172144,
242811,
},
["召喚虛無碎片"] = {
172151,
},
["不穩定的虛無傳送門"] = {
172152,
},
["靈魂"] = {
172153,
189113,
189115,
198753,
209399,
263222,
283999,
291794,
323674,
1250033,
1266714,
1306653,
},
["Play First Clue"] = {
172154,
},
["Play Second Clue"] = {
172155,
},
["Friends w/in 10yd Salute"] = {
172156,
},
["Time-Lost Ghost Visual"] = {
172157,
194413,
},
["死者復甦"] = {
172158,
266167,
},
["虛無裂片"] = {
250639,
254748,
467575,
1235130,
1266647,
},
["抽取充能"] = {
172175,
174399,
},
["已抽取充能"] = {
172177,
174408,
},
["Temporal Juxtaposition - OnAbandon"] = {
172180,
},
["納卡達特別課程"] = {
172183,
},
["實驗體"] = {
172184,
},
["提供協助…"] = {
172258,
},
["安祖之眼"] = {
172668,
179202,
181492,
181496,
185128,
},
["六翼天使"] = {
172320,
172321,
},
["向下傳送"] = {
172323,
},
["Botani Nature Cosmetic Channel"] = {
172325,
},
["Set Self to Normal Phase"] = {
172329,
},
["陷坑爆炸"] = {
172331,
},
["追隨者： 肉糰"] = {
172335,
232004,
330698,
},
["暴怒之風"] = {
172336,
228887,
},
["呼喚暴怒之風"] = {
172341,
},
["乘坐鋼鐵砲台"] = {
172342,
},
["Play Third Clue"] = {
172344,
},
["搭乘鋼鐵之星"] = {
172348,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Horde 02"] = {
172353,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Alliance 02"] = {
172354,
},
["活化老骨頭"] = {
172355,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Alliance 02"] = {
172356,
},
["A Choice to Make: Stables Tracking Event Quest Complete - Horde 02"] = {
172358,
},
["Play Fourth Clue"] = {
172363,
},
["Gorgrond - Arena Treasure Barrier - Open Method and Validate"] = {
172364,
},
["鋸齒斬擊"] = {
172366,
218506,
450176,
451246,
},
["Call of the Raven Mother - Complete Event"] = {
172367,
},
["放棄「鴉母的呼喚」"] = {
172369,
},
["去坐牢吧！"] = {
172370,
172372,
},
["肌腱撕咬"] = {
172374,
},
["Call of the Raven Mother - Summon"] = {
172375,
},
["召喚機械羊"] = {
172381,
},
["驗收建築"] = {
172384,
172385,
},
["劇毒噴吐"] = {
1228038,
1283385,
},
["追隨者： 阿布加爾"] = {
172392,
},
["投下彈藥"] = {
172407,
},
["Void Shadowy State"] = {
172408,
},
["騎士亮點指示"] = {
172409,
},
["粉碎水晶"] = {
172411,
},
["崩潰虛無"] = {
244789,
448403,
1263530,
1263531,
1263534,
},
["介紹效果1"] = {
172422,
},
["強迫送出事件1.0"] = {
172423,
},
["Well-Rested Tracking Aura"] = {
172424,
},
["精神飽滿"] = {
172425,
222116,
230390,
},
["Taxi: Frostfire Garrison to Ashran Staging Area, Ashran"] = {
172428,
},
["介紹效果2"] = {
172430,
},
["強迫送出事件2.0"] = {
172431,
},
["Taxi: Shadowmoon Garrison to Bloodmaul Slag Mines, Frostfire Ridge"] = {
172432,
},
["強迫送出事件3"] = {
172433,
},
["介紹效果3"] = {
172434,
},
["介紹效果4"] = {
172439,
},
["強迫送出事件4"] = {
172440,
},
["介紹效果5"] = {
172441,
},
["強迫送出事件5"] = {
172442,
},
["介紹效果6"] = {
172443,
},
["強迫送出事件6"] = {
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
["破魔者冰霜引導"] = {
172448,
},
["鬼魅嚎叫"] = {
172449,
172451,
172453,
174555,
},
["破魔者火焰引導"] = {
172455,
},
["Cosmetic Void Whirl"] = {
172456,
},
["遠古巢衛"] = {
172460,
},
["瑞薩德追蹤"] = {
172461,
},
["上古霜狼之牙"] = {
172466,
},
["傳送到圖書館"] = {
172475,
},
["瑞薩德啟動黑翼"] = {
172481,
},
["追隨者：柯男"] = {
172483,
345915,
345962,
},
["燒掉訓練手冊"] = {
172496,
},
["可以看到凱洛斯的原形"] = {
172506,
},
["閱讀中"] = {
172524,
180437,
188192,
188872,
228937,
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
356716,
371883,
376362,
377712,
389743,
395613,
396727,
426210,
427693,
},
["爆炸羊"] = {
172525,
},
["General Trigger 55"] = {
172530,
253734,
},
["丟下手冊"] = {
172531,
172532,
},
["Force general trigger 55"] = {
172533,
},
["消毒繃帶"] = {
172539,
},
["Nat Pagle Spawn Controller Aura"] = {
172552,
},
["鷹王之怒"] = {
172553,
},
["Hold Kitten"] = {
172554,
},
["冬青萬歲！"] = {
172566,
},
["Cancel Nat Pagle Spawn Controller Aura"] = {
172569,
},
["鬼靈松露"] = {
172571,
},
["彈跳旋擊"] = {
172576,
172577,
172578,
172579,
},
["戈倫式鑽地"] = {
172580,
},
["Carrying Ammo"] = {
172581,
},
["炸雞時間"] = {
172584,
},
["Hold Elekk Plushie"] = {
172587,
},
["召喚士兵踏蹄"] = {
172590,
},
["威力掃擊"] = {
172602,
172615,
},
["生成好人"] = {
172617,
},
["Luchador成就追蹤器"] = {
172621,
},
["潤滑油罐"] = {
172625,
},
["Praise the Light"] = {
172626,
173487,
},
["神聖屏障"] = {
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
["潤滑油瓶"] = {
172628,
172629,
172649,
},
["塞司克谷地：召喚庫瑞克守護者"] = {
172633,
},
["塞司克谷地：庫瑞克守護者"] = {
172634,
},
["鋸齒荊棘"] = {
172635,
},
["超滑潤滑油"] = {
172636,
},
["Attachment Point Axis Check State"] = {
172637,
},
["召喚諾柏多"] = {
172647,
},
["穿刺之爪"] = {
172650,
},
["鋸刃刀緣"] = {
172657,
192315,
298739,
298756,
313673,
344312,
},
["開始介紹對話"] = {
172658,
},
["Garrison - Attack - Ogre Spawn in, Pre-"] = {
172663,
},
["破魔者魔化引導"] = {
172664,
},
["Garrison - Attack - Ogre Spawn in"] = {
172671,
},
["使用神器"] = {
172674,
},
["大地符文"] = {
172684,
172812,
172815,
172821,
375418,
},
["開始Post-Trash Convo"] = {
172686,
},
["超限跳躍"] = {
172689,
},
["無縛衝鋒"] = {
172690,
},
["Kurekk Guardian: Nest Lines Controller"] = {
172699,
},
["納特的一網打盡釣餌"] = {
172700,
},
["戰錘拋擲"] = {
172703,
},
["節能"] = {
172707,
},
["消袪"] = {
410031,
},
["亡域撕咬"] = {
172720,
},
["巨石猛擊"] = {
172722,
275680,
},
["劇毒噴灑"] = {
202411,
},
["育母之嚎"] = {
459347,
459348,
459355,
},
["追隨者： 佩妮‧捶底"] = {
172735,
},
["原始復仇"] = {
172739,
172740,
210318,
},
["斷肢者"] = {
172744,
172754,
177577,
},
["\"Let the Hunt Begin\" - Personal Phase Pre-Load"] = {
172745,
},
["皮皮"] = {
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
["粉碎地面"] = {
172774,
177487,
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
["銅鑼蜘蛛"] = {
172776,
},
["Primal Channeling"] = {
172789,
},
["充填儀式能量計"] = {
172790,
},
["儀式能量計"] = {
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
["庫瑞克守護者：任務接受觸發"] = {
172798,
},
["Cosmetic Green Fire - JSB"] = {
172804,
},
["轉動雕像"] = {
172805,
179469,
180514,
},
["追隨者： 葛里林"] = {
172808,
},
["點燃篝火"] = {
174723,
198513,
},
["清涼光環"] = {
172811,
},
["賽車拱門"] = {
172820,
},
["賽車速度"] = {
172822,
},
["蛛網衝擊"] = {
172828,
172832,
172850,
372124,
372129,
385083,
},
["搭乘部隊發射裝置"] = {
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
["Create Shipment - Alchemy - Shipment"] = {
172840,
173067,
},
["Create Shipment - Enchanting - Shipment"] = {
172841,
173065,
},
["Create Shipment - Engineering - Shipment"] = {
172842,
173072,
},
["Create Shipment - Inscription - Shipment"] = {
172843,
173071,
},
["Create Shipment - Jewelcrafting - Shipment"] = {
172844,
173070,
},
["Create Shipment - Leatherworking - Shipment"] = {
172845,
173069,
},
["Create Shipment - Tailoring - Shipment"] = {
172846,
173068,
},
["Blue Energy"] = {
172848,
},
["\"The Eldest\" - Personal Phase Pre-Load"] = {
172849,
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
["源生者神器"] = {
172862,
172875,
173905,
},
["彈藥雪橇"] = {
172863,
172867,
},
["舒緩的篝火"] = {
172868,
},
["攜帶南瓜"] = {
172879,
},
["衝鋒斬擊"] = {
172885,
172889,
1258449,
1258450,
1258451,
},
["追隨者： 骸骨蘇克之魂"] = {
172894,
},
["釋放法能：魔化"] = {
172915,
},
["Summon NPCs"] = {
172900,
172927,
},
["小蜘蛛群"] = {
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
["感染爆發"] = {
452314,
452317,
},
["追隨者： 遊俠厄達妮"] = {
172916,
},
["召喚加茲魯維"] = {
172926,
296876,
297516,
299856,
},
["Add Incense - First"] = {
172930,
},
["關閉甬道之門"] = {
172931,
172937,
173802,
173810,
173814,
173818,
190371,
},
["召喚遊俠厄達妮"] = {
172933,
},
["LeCraft Enchant Visual Test"] = {
172938,
},
["滅世者咆哮"] = {
172942,
},
["野蠻鼓舞"] = {
172943,
},
["引爆鋼鐵手榴彈"] = {
172944,
},
["要來本小冊子嗎？"] = {
172946,
},
["鋼鐵手榴彈"] = {
172948,
172949,
172951,
172955,
},
["扔擲破門巨斧"] = {
172952,
172953,
172961,
},
["Add Blessed Water - First"] = {
172954,
},
["Flask Tracker"] = {
172956,
},
["奪走他們的一切"] = {
172957,
},
["Fruit Tracker"] = {
172958,
},
["Gem Tracker"] = {
172959,
},
["Crate Tracker"] = {
172960,
},
["破門巨斧"] = {
172963,
},
["破碎打擊"] = {
172982,
172983,
174930,
176296,
177182,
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
["應急步槍射擊"] = {
172992,
},
["Gun Blast"] = {
172995,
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
["禁忌之書"] = {
172997,
},
["Trip Wire"] = {
172999,
173007,
},
["General Trigger 50"] = {
173004,
217356,
},
["召喚奧比"] = {
173012,
173013,
},
["狂熱者儀式引導"] = {
173019,
},
["召喚狂熱者1"] = {
173030,
},
["召喚狂熱者2"] = {
173031,
},
["電荷釋放"] = {
173034,
},
["召喚狂熱者3"] = {
173036,
},
["召喚狂熱者4"] = {
173038,
},
["地面標記"] = {
173048,
173073,
},
["擒人藤蔓"] = {
173050,
},
["吸入薰香"] = {
173053,
},
["閃電法杖與漩渦"] = {
173074,
},
["迴旋鎖鍊"] = {
173075,
173105,
173108,
},
["勇士風采"] = {
173091,
177188,
},
["徘徊的艾格文精華"] = {
173101,
},
["魔法食品"] = {
173110,
},
["召喚虛無原生狼"] = {
173119,
},
["冰霜風雪"] = {
363544,
},
["驚天動地"] = {
173128,
},
["貓頭鷹傳送"] = {
173136,
},
["Teleport to Ashran - Alliance"] = {
173140,
},
["塞司：任務接受"] = {
173141,
},
["Teleport to Ashran - Horde"] = {
173143,
},
["回春藤蔓"] = {
173159,
},
["傳送門效果：塔拉多爾"] = {
173162,
},
["撕裂爪擊"] = {
173173,
173876,
174820,
184025,
185425,
194639,
258143,
304538,
},
["石化吐息"] = {
173180,
},
["追隨者：班傑明‧吉布"] = {
173193,
},
["Red Zangar State"] = {
173194,
},
["召喚班傑明‧吉布"] = {
173199,
},
["拯救市民"] = {
173200,
},
["燃燒影像"] = {
173217,
173218,
},
["燃燒躍擊"] = {
173221,
},
["武器原型"] = {
173223,
173224,
287246,
},
["Prototype Weapon Visual"] = {
173225,
},
["燃刃水晶"] = {
173226,
},
["Taxi: Shadowmoon Garrison to Pinchwhistle Gearworks, Spires"] = {
173227,
},
["尖銳利爪"] = {
173230,
},
["鋼鐵戰怒"] = {
173238,
},
["重創打擊"] = {
173240,
221139,
339975,
},
["召喚易形之覺"] = {
173242,
},
["重擊、重擊！"] = {
173243,
},
["噁心膿瘡"] = {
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
["倏忽即逝"] = {
173256,
},
["穢邪敕令"] = {
316941,
},
["Ashran Taxi Path"] = {
173259,
},
["年久失修"] = {
173261,
},
["林地的命運"] = {
173262,
173263,
173298,
},
["開機"] = {
173264,
173676,
},
["放電！"] = {
284182,
366684,
391261,
},
["傳送至艾斯蘭"] = {
173268,
176807,
176809,
},
["劫掠切割"] = {
173269,
173270,
173271,
214430,
},
["脊刺裂片"] = {
173275,
173276,
173277,
173278,
},
["召喚暴躁的淤泥怪"] = {
173282,
},
["立體影像能源"] = {
173283,
},
["Hemet's Heartseeker (DND)"] = {
173286,
},
["赫米特的尋心者"] = {
173288,
},
["知覺扭曲"] = {
173305,
},
["鋸刃長矛"] = {
173307,
},
["清算"] = {
211348,
},
["血之谷印記"] = {
173321,
173322,
},
["鋸齒釘爪刺"] = {
173324,
173325,
173336,
1272289,
1272299,
1272346,
1289621,
},
["擺放魔法食物"] = {
173333,
},
["挑釁"] = {
173338,
},
["充能地面"] = {
173341,
258231,
},
["守衛"] = {
173343,
},
["製造征服者貢品"] = {
173348,
},
["踐踏奔竄"] = {
173350,
173351,
173352,
173384,
},
["搥地猛擊偵測"] = {
173361,
},
["Garrison - Add Vignette Icon - Enemy Invader"] = {
173364,
},
["準備無武裝"] = {
173366,
},
["Pet Toy - Fetch Ball - Has Ball (Rubber Duck)"] = {
173369,
},
["Pet Toy - Fetch Ball (Rubber Duck) - Change Action Trigger"] = {
173371,
},
["兇蠻痛擊"] = {
173374,
173375,
173376,
},
["凝神絕釀"] = {
173377,
422031,
},
["撕肉狂咬"] = {
173378,
263900,
265536,
285874,
285875,
365336,
366275,
375475,
},
["神聖光輝"] = {
349923,
},
["Botani Water Cosmetic Channel"] = {
173380,
},
["塞司：任務完成"] = {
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
["啟動P2"] = {
173389,
},
["飢餓痛楚"] = {
173391,
},
["凱洛斯之力"] = {
173392,
},
["塞司：任務完成02"] = {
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
["贊格拉捷徑"] = {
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
["秘法狂喜"] = {
173410,
},
["Scroll Flip [Internal Only]"] = {
173413,
},
["製造斷骨"] = {
173417,
173492,
},
["秘法回春"] = {
173422,
},
["Hold Artifact"] = {
173423,
},
["Wall Knockback FX"] = {
173433,
},
["衝衝衝"] = {
173436,
195355,
213818,
},
["威猛飛彈"] = {
173442,
},
["Summon - Khadgar - Horde - (After Telescope Interact)"] = {
173443,
},
["Create Shipment - Trading Post"] = {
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
},
["召喚托爾瑪克"] = {
173449,
},
["保留托爾瑪克"] = {
173450,
},
["Tormmok Tracking Quest"] = {
173452,
},
["鮮血注入"] = {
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
["消耗儀式能量計"] = {
173465,
},
["Give Captain Brak Quest Credit"] = {
173466,
},
["儀式完成光環"] = {
173469,
},
["Khadgar's Column of Light"] = {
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
["Cancel Column of Light"] = {
173478,
174587,
},
["Fail - Krika Says Timeout Failure Text"] = {
173483,
},
["降低儀式能量計"] = {
173486,
},
["開啟巨魔甬道之門"] = {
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
["庖丁解牛"] = {
173496,
},
["環形擊倒"] = {
173500,
174144,
},
["開啟甬道之門"] = {
173503,
173553,
173797,
173808,
173816,
173820,
190374,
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
["不散陰魂"] = {
173519,
},
["神性祈求"] = {
415244,
},
["Target Tracking Aura"] = {
173523,
},
["召喚鋼鐵之星"] = {
173524,
173525,
283266,
},
["暗影凝望"] = {
173528,
},
["Copy Threat List To Vehicle"] = {
173531,
},
["堅守陣地"] = {
173534,
298193,
298204,
298351,
298352,
299274,
299277,
},
["塔防"] = {
173541,
},
["魔化火焰彈轟炸"] = {
173546,
},
["馬上備戰！"] = {
173549,
},
["星穹連線"] = {
173562,
},
["力有所窮"] = {
173567,
},
["裝備頭盔"] = {
173568,
272088,
},
["飛蛾球"] = {
173569,
173570,
173573,
},
["前往阿拉卡山的急嘯零件廠"] = {
173589,
},
["魔爪祭司的儀式"] = {
173594,
173610,
},
["魔化符文"] = {
173677,
173807,
177978,
227418,
},
["選擇人類死敵"] = {
173598,
},
["選擇矮人死敵"] = {
173599,
},
["選擇地精死敵"] = {
173600,
},
["選擇夜精靈死敵"] = {
173601,
},
["選擇德萊尼死敵"] = {
173602,
},
["選擇狼人死敵"] = {
173603,
},
["選擇熊貓人死敵"] = {
173605,
174263,
},
["召喚主劇本"] = {
173606,
},
["微光射擊"] = {
173607,
173608,
173609,
},
["狂焰"] = {
173616,
173618,
173796,
173823,
173824,
1278898,
1278953,
1278955,
1278956,
1278959,
},
["死敵全部解決"] = {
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
["死敵之火"] = {
173620,
},
["煙霧罐"] = {
173623,
173645,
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
["召喚薇薇安妮"] = {
173630,
175951,
},
["召喚愛伊達‧明曦"] = {
173631,
175949,
},
["召喚魔爪祭司艾夏歐"] = {
173632,
},
["召喚德爾瓦‧鐵拳"] = {
173633,
175947,
},
["召喚防衛者伊蘿娜"] = {
173634,
175943,
},
["保留薇薇安妮"] = {
173635,
175952,
},
["保留愛伊達‧明曦"] = {
173636,
175950,
},
["維持魔爪祭司艾夏歐"] = {
173637,
},
["保留德爾瓦‧鐵拳"] = {
173638,
175948,
},
["保留防衛者伊蘿娜"] = {
173639,
175945,
},
["鑽刺拳"] = {
173643,
},
["召喚貓頭鷹夥伴"] = {
173644,
},
["Ogre Waygate - Activation"] = {
173646,
},
["托爾瑪克被擊敗"] = {
173649,
173656,
},
["防衛者伊蘿娜被擊敗"] = {
173657,
173662,
},
["德爾瓦‧鐵拳被擊敗"] = {
173658,
173664,
},
["已擊敗魔爪祭司艾夏歐"] = {
173659,
173665,
},
["擊敗愛伊達‧明曦"] = {
173660,
173663,
},
["薇薇安妮被擊敗"] = {
173661,
173666,
},
["Kill Credit:Senior Peon II"] = {
173673,
},
["Defense of Karabor - End Scene"] = {
173681,
},
["蟲蛹"] = {
173684,
173696,
173715,
173733,
},
["瑟卡拉啟動蕾爾夏拉的消亡"] = {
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
["蛻變"] = {
173700,
260416,
268257,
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
},
["套索過遠效果"] = {
173701,
224787,
},
["套索斷掉"] = {
173702,
224788,
},
["恐怖的戰旗"] = {
176314,
176316,
},
["Summon Scene - Chapter 09 Aftermath"] = {
173712,
},
["召喚基岡"] = {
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
["啟用"] = {
173741,
213850,
229575,
229694,
249972,
414310,
414311,
456426,
467383,
467385,
1265393,
},
["Stalker Transform（2.0）"] = {
173743,
},
["Talbuk Kill Credit"] = {
173745,
},
["超級武器"] = {
173748,
},
["K'ara's Triumph Visual - Fires"] = {
173752,
},
["引導虛無"] = {
287050,
1251403,
},
["Summon Aluneth Credit"] = {
173755,
},
["Kill Aluneth Credit"] = {
173765,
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
["爆燃之怒"] = {
173822,
174727,
},
["Nemesis Total Quest Reset"] = {
173800,
},
["熾熱斬擊"] = {
173829,
},
["蘋果"] = {
173844,
},
["Learn Garrison Blueprints level 1"] = {
173845,
},
["永燃"] = {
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
["怒火中燒"] = {
173864,
173888,
174066,
174084,
174089,
201454,
396018,
},
["Katsou Spawn Cosmetics"] = {
173867,
174269,
},
["Intro Conversation（Ally）"] = {
173868,
},
["雙牙斬"] = {
173869,
1272139,
},
["火焰箭雨"] = {
173870,
173871,
173873,
},
["符文水晶：魔化火焰"] = {
173875,
},
["勝利！"] = {
173881,
258154,
395888,
},
["熾熱突進"] = {
173884,
173889,
173890,
174259,
174261,
174264,
},
["Intro Conversation（Horde）"] = {
173887,
},
["巴希歐克視覺效果"] = {
173899,
},
["狂暴的血魄寶珠"] = {
173900,
},
["易爆血箭"] = {
173902,
174045,
},
["Summon Correct Conversation"] = {
173909,
},
["沒有動力"] = {
173912,
},
["Garrison - Attack - Shadow Council - Spawn In"] = {
173913,
},
["大地震盪符文"] = {
173917,
},
["威力潰擊"] = {
173918,
},
["符文水晶：火焰"] = {
173925,
},
["驅逐力場"] = {
173922,
},
["驅逐衝擊"] = {
173927,
},
["迦羅娜的牢籠"] = {
173928,
},
["Garrison - Attack - ALL - Carrion Worm Skirt"] = {
173934,
},
["Khaano Mushroom Visuals"] = {
173936,
},
["重置巨魔甬道之門"] = {
173938,
},
["震撼大地"] = {
259598,
263845,
424368,
1218248,
},
["威力猛擊"] = {
173942,
173943,
173944,
},
["符文水晶：秘法"] = {
173960,
},
["製造人類心臟"] = {
173961,
},
["物質轉移"] = {
173962,
173963,
},
["惡性毒藥瓶"] = {
173964,
},
["召喚莫奇"] = {
173966,
194088,
194089,
299286,
299382,
},
["蕃葛蘿誕生"] = {
173967,
},
["回生光芒"] = {
173969,
},
["注入烈焰！"] = {
173974,
173980,
},
["雷歐拉杰被擊敗"] = {
173976,
173977,
},
["安祖的贈禮"] = {
173981,
},
["納葛蘭守護狼"] = {
173983,
},
["找回被偷的貨物"] = {
173986,
},
["雷歐拉杰追蹤任務"] = {
173988,
},
["符文水晶：靈魂"] = {
174006,
},
["召喚雷歐拉杰"] = {
173993,
},
["無效化"] = {
230083,
230094,
230098,
230115,
403398,
403399,
403439,
403442,
},
["保留雷歐拉杰"] = {
173995,
},
["製造夜精靈心臟"] = {
173996,
},
["製造矮人心臟"] = {
173997,
},
["製造地精心臟"] = {
173998,
},
["製造德萊尼心臟"] = {
173999,
},
["製造熊貓人心臟"] = {
174000,
174290,
},
["製造狼人心臟"] = {
174002,
},
["戰歌咆哮"] = {
174007,
},
["穿刺匕首"] = {
174013,
},
["位移變形"] = {
174020,
174023,
},
["背叛的回音"] = {
174038,
174076,
},
["強化變形"] = {
174022,
},
["Rune of Displacement Base Visual"] = {
174026,
},
["Rune of Displacement Rune Visual"] = {
174033,
},
["召喚縛魂者艾卓菈"] = {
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
["燒掉狼窩"] = {
174068,
},
["複製符文啟動"] = {
174085,
},
["一般觸發器60"] = {
174086,
},
["Debug - Garrison - Attack - Traitorous Turncoat"] = {
174088,
},
["一般觸發器60載具"] = {
174090,
},
["一般觸發器70載具"] = {
174091,
},
["召喚托邁克"] = {
174093,
},
["召喚一切"] = {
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
["聚焦光束"] = {
174107,
},
["燃燒兵營"] = {
174109,
},
["長手長腳"] = {
174110,
174111,
},
["Cosmetic Small Fireball"] = {
174115,
},
["Summon Windswept Ka'alu - Master"] = {
174121,
},
["燒掉酒館"] = {
174122,
},
["制霸光環"] = {
174126,
},
["UseKneeling"] = {
174127,
1264579,
1279770,
},
["Wave 1 Dialogue"] = {
174129,
},
["Ka'alu Success"] = {
174132,
},
["震懾嘶鳴"] = {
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
["大火"] = {
174150,
},
["鎮壓怒吼"] = {
174162,
},
["Garrison - Attack - Mineral Thief"] = {
174175,
},
["聲望調查"] = {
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
["托爾瑪克技能：化身"] = {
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
["輻光之握"] = {
174205,
174206,
174207,
},
["神聖止境"] = {
174214,
},
["移除String_ID"] = {
174226,
},
["選擇獸人死敵"] = {
174255,
},
["選擇被遺忘者死敵"] = {
174256,
},
["選擇牛頭人死敵"] = {
174257,
},
["選擇食人妖死敵"] = {
174258,
},
["選擇血精靈死敵"] = {
174260,
},
["選擇哥布林死敵"] = {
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
["閃電衝鋒"] = {
174273,
174274,
174275,
174276,
174277,
434439,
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
["製造獸人心臟"] = {
174285,
},
["製造食人妖心臟"] = {
174286,
},
["製造被遺忘者心臟"] = {
174287,
},
["製造牛頭人心臟"] = {
174288,
},
["製造血精靈心臟"] = {
174289,
},
["製造哥布林心臟"] = {
174291,
},
["食譜靈感：火烤大嘴鰻"] = {
174308,
},
["食譜靈感：潛藏者巧達湯"] = {
174309,
},
["食譜靈感：水產盛宴"] = {
174310,
},
["食譜靈感：血肉盛宴"] = {
174311,
},
["食譜靈感：黑石火腿"] = {
174312,
},
["食譜靈感：黑石燒烤"] = {
174313,
},
["食譜靈感：燉鱘魚"] = {
174314,
},
["食譜靈感：炙烤塔巴克"] = {
174315,
},
["食譜靈感：冰霜燉菜"] = {
174316,
},
["食譜靈感：胖睡魚魚板"] = {
174317,
},
["食譜靈感：燜燒河獸"] = {
174318,
},
["食譜靈感：驚奇胖睡魚"] = {
174319,
},
["食譜靈感：熾炎花枝"] = {
174320,
},
["食譜靈感：萊拉克可麗餅"] = {
174321,
},
["食譜靈感：花枝可麗餅"] = {
174322,
},
["食譜靈感：裂蹄香腸"] = {
174323,
},
["食譜靈感：格古隆德巧達湯"] = {
174324,
},
["食譜靈感：清蒸蠍"] = {
174325,
},
["食譜靈感：伊萊克營養肉排"] = {
174326,
},
["食譜靈感：塔拉多爾海陸大餐"] = {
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
["已裝備雙手武器"] = {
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
["吃苔蘚"] = {
174393,
},
["吃蘑菇"] = {
174396,
},
["拾取武器"] = {
174397,
1242253,
},
["裝備盾牌"] = {
174398,
390587,
426047,
},
["啟動哨兵"] = {
174400,
},
["魔化新星"] = {
192547,
},
["冰霜之心"] = {
189179,
190509,
196913,
1292228,
1293880,
},
["威力斬擊"] = {
174409,
},
["致命射擊"] = {
174411,
184647,
221113,
221114,
256037,
256038,
256039,
256044,
272936,
272940,
294171,
336048,
355069,
},
["彈幕射擊"] = {
174414,
184800,
184802,
184804,
},
["定身脊刺"] = {
174423,
},
["鋼鐵鐐銬"] = {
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
["激怒小蟲"] = {
174427,
},
["虛空洗禮"] = {
174435,
1244564,
},
["打斷腿骨"] = {
174438,
},
["兇猛捶擊"] = {
174439,
},
["黑手符印"] = {
174441,
174443,
174444,
},
["無盡衝鋒"] = {
174461,
174462,
174465,
174466,
330962,
330963,
1243993,
},
["打臉"] = {
174467,
},
["伐木機X-5023型"] = {
174501,
},
["下肢調節裝置"] = {
174502,
},
["下肢調節程序"] = {
174504,
},
["集合開趴"] = {
174507,
},
["真菌之根"] = {
174523,
174526,
},
["Debug - Garrison - Attack - Cat Mark Red"] = {
174525,
},
["伊蘿娜技能：遠古諸王守護者"] = {
174537,
},
["愛伊達技能：召喚煉獄火"] = {
174550,
},
["德爾瓦技能：辛德拉苟莎之息"] = {
174553,
},
["摧毀戰歌圖騰"] = {
174554,
},
["薇薇安妮技能：隕石術"] = {
174557,
},
["艾夏歐技能：最後的儀式"] = {
174560,
},
["雷歐拉杰技能：原始嗜血"] = {
174562,
},
["蘑菇花"] = {
174565,
178952,
415297,
415368,
415369,
},
["蘑菇爆發"] = {
1292177,
1305772,
1310992,
},
["修復護甲"] = {
174566,
},
["別急!"] = {
174567,
174568,
174571,
},
["砍砍砍"] = {
174570,
},
["你死了"] = {
174577,
},
["助燃"] = {
393827,
},
["World Broadcast Text Test"] = {
174582,
},
["召喚搬運工"] = {
174583,
174603,
},
["召喚薩滿圖騰"] = {
174584,
174585,
},
["收割之鐮"] = {
275355,
324424,
},
["Summon Beam Bunny"] = {
174588,
},
["尾部雷射"] = {
174590,
174591,
},
["Eat Ribs"] = {
174594,
},
["Eat Chicken"] = {
174598,
174778,
},
["切割之刃"] = {
174599,
},
["焰靈"] = {
174612,
174623,
},
["幻魅武器生成"] = {
174605,
},
["盲眼蒼白魚"] = {
174613,
},
["裂風"] = {
221800,
},
["獻身捐軀：泰洛克變形"] = {
174616,
},
["追隨者：黎沙莉‧烏鴉"] = {
174618,
},
["追隨者：克魯娜"] = {
174619,
},
["被石化！"] = {
174624,
200434,
461897,
},
["天槌商隊"] = {
174630,
176184,
},
["Invoke Yu'lon Visual"] = {
174691,
},
["Debug - Garrison - Spellbar - Test Walla"] = {
174705,
},
["玉龍的復活"] = {
174710,
},
["迴旋戰斧"] = {
174717,
174720,
264114,
264141,
266191,
266192,
266206,
1251801,
1251805,
1300768,
1301560,
},
["魔化炸彈"] = {
181753,
229618,
229619,
229620,
},
["丟下引燃炸彈"] = {
174726,
},
["持槍"] = {
174728,
},
["引燃炸彈串"] = {
174731,
},
["戰斧打臉！"] = {
174734,
},
["蘑菇瘤"] = {
174735,
174739,
174741,
174742,
174743,
},
["戰斧套索"] = {
174744,
174757,
},
["死亡束縛"] = {
174745,
174746,
174747,
174748,
},
["亞茲珈首領悄悄話"] = {
174751,
},
["重踢"] = {
174758,
198549,
},
["波克哈爾的戰斧"] = {
174759,
},
["信標號角"] = {
329686,
350199,
},
["Rylak Aura"] = {
174762,
174763,
},
["Earth Dust Cloud"] = {
174764,
},
["燒掉公文"] = {
174765,
},
["薩格萊公文"] = {
174766,
},
["大競技場發射器"] = {
174767,
176148,
},
["召喚卷軸"] = {
174771,
174772,
},
["排出煙霧"] = {
174774,
468713,
1216987,
},
["腐氣噴射"] = {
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
["戰利品爆炸"] = {
174805,
175039,
175040,
175041,
},
["虛無驅逐"] = {
1264569,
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
["Khaano's Helm"] = {
174819,
},
["吞沒"] = {
174830,
321392,
321396,
321397,
},
["游泳攻擊"] = {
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
["攜帶礦石"] = {
174871,
450692,
},
["托爾瑪克特殊能力：武具大師"] = {
174886,
},
["伊蘿娜特殊能力：引路聖光"] = {
174887,
},
["愛伊達特殊能力：召喚儀式"] = {
174889,
},
["你被移出場外"] = {
174890,
},
["威布森出擊！"] = {
174891,
},
["躲在威布森背後"] = {
174895,
},
["威布森之怒"] = {
174899,
},
["不穩定的熔渣地雷"] = {
174900,
174901,
174902,
174903,
174911,
175199,
},
["德爾瓦特殊能力：死亡之門"] = {
174904,
},
["Coliseum Faction Override"] = {
174906,
},
["卡爾洛斯的鐐銬"] = {
174907,
},
["薇薇安妮特殊能力：傳送門：要塞"] = {
174909,
},
["呼叫酸脊嚙咬者"] = {
174912,
174929,
},
["戰歌聖物"] = {
174913,
},
["擊殺命令：威布森"] = {
174915,
},
["戰歌遺骸"] = {
174918,
},
["Garrison - Attack - Intro Sound - Terrified Townie, Alliance Male"] = {
174919,
},
["被偷的德萊尼秘典"] = {
174920,
},
["小狼遺骸"] = {
174922,
},
["瘤骨"] = {
174924,
},
["艾夏歐特殊能力：烏鴉信差"] = {
174927,
},
["穿刺投擲額外飛彈"] = {
174933,
},
["土堆"] = {
174942,
271969,
},
["召喚戰歌遺骸"] = {
174946,
},
["魔化賦能"] = {
180785,
181831,
183783,
183900,
183903,
183906,
193744,
220095,
245642,
251467,
362994,
},
["召喚小狼遺骸"] = {
174948,
},
["召喚瘤骨"] = {
174949,
},
["震地者咆哮"] = {
174954,
},
["Garrison - Attack - Intro Sound - Shadowmoon Summoner"] = {
174960,
},
["Garrison - Attack - Intro Sound - Horde Opportunist"] = {
174963,
},
["雷歐拉杰特殊能力：語風者"] = {
174965,
},
["Unused"] = {
174966,
302140,
429884,
429886,
},
["Winner Broadcast"] = {
174969,
},
["Nagrand: Taxi Node Alliance"] = {
174970,
},
["Nagrand: Taxi Node Horde"] = {
174972,
},
["追隨者：阿克諾爾‧鋼鐵使者"] = {
174973,
},
["追隨者：魔爪祭司艾夏歐"] = {
174975,
},
["劫掠搶奪"] = {
174983,
},
["追隨者： 李洛伊‧詹金斯"] = {
174984,
},
["托爾瑪克之劍"] = {
174985,
175019,
},
["群聚猛擊"] = {
174989,
},
["追隨者：爪衛庫瑞克"] = {
174991,
},
["召喚蟲葉釘刺者"] = {
174993,
},
["你輸了"] = {
174995,
192413,
},
["淨化之泉"] = {
271094,
},
["Tank Healing"] = {
175000,
},
["不受控制的生長物"] = {
175002,
175031,
175038,
},
["津津有味"] = {
282087,
290290,
},
["痛擊！"] = {
175011,
},
["追隨者： 德爾瓦‧鐵拳"] = {
175015,
176224,
},
["追隨者：雷歐拉杰"] = {
175017,
},
["奪回"] = {
175024,
412642,
},
["追隨者：澤利亞克"] = {
175025,
},
["秘法召喚"] = {
175028,
175029,
390233,
},
["Legendary Test Spell [INTERNAL ONLY]"] = {
175030,
},
["攻城模式"] = {
175032,
259585,
271223,
},
["戰爭之矛前哨站到暴風之盾堡壘"] = {
175042,
177801,
},
["Garrison - Force Banter - Guard - Danger - Cone - [Stage 3 Intro] Shadowmoon"] = {
175053,
},
["抓鉤"] = {
175054,
175063,
},
["大競技場勝利者"] = {
175059,
176747,
},
["碎屍萬段"] = {
175064,
175066,
175067,
175068,
},
["大跳熱舞！"] = {
175065,
},
["堤克"] = {
175069,
},
["戈倫啃咬者"] = {
175075,
},
["啃咬者隱沒"] = {
175082,
},
["活化熔渣"] = {
175088,
175089,
175091,
},
["Update Resources on Apply"] = {
175090,
},
["指揮官戰旗"] = {
175092,
175095,
},
["獎勵"] = {
175093,
175094,
178365,
178366,
351903,
461316,
1214066,
},
["刀槍不入"] = {
175097,
},
["褻瀆之血"] = {
175098,
175101,
},
["出血打擊"] = {
175105,
1251091,
1251683,
},
["私藏爆裂物"] = {
175109,
175137,
182438,
182453,
182699,
},
["大快朵頤"] = {
175112,
},
["Carry Sack"] = {
175121,
175394,
},
["騎乘小古羅"] = {
175125,
},
["大競技場禁區"] = {
175126,
},
["啟動P2（受損地板）"] = {
175127,
},
["飛彈集火"] = {
175130,
175131,
175133,
175138,
182439,
182440,
182454,
182456,
},
["爆炸黏液"] = {
175140,
175141,
},
["When All Is Aligned - See Quest Invis 5"] = {
175143,
},
["刀刃粉碎者"] = {
175147,
175148,
175149,
175150,
},
["無數利齒"] = {
175151,
},
["蠻魚狂亂"] = {
175153,
},
["狼群之絆"] = {
175154,
},
["雙手長柄準備"] = {
175155,
},
["痛苦箝擊"] = {
175156,
},
["暴風之盾堡壘到戰爭之矛前哨站"] = {
175157,
177799,
},
["流亡者崇拜任務啟動"] = {
175159,
},
["流亡者崇拜任務推手"] = {
175160,
},
["幻象：拉格納羅斯之焰"] = {
175165,
},
["吃飯時間！"] = {
175169,
175170,
175171,
175172,
},
["虛無領域"] = {
216026,
243508,
246913,
431239,
434208,
465283,
1235726,
},
["破壞露臺"] = {
175178,
178300,
},
["酸性土壤"] = {
175179,
},
["消失瑪銳德"] = {
175180,
},
["Forcecast Summon Ore Protector - Ashran"] = {
175185,
},
["黑暗降臨"] = {
274733,
425825,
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
["塗毒匕首"] = {
277989,
},
["Garrison - Standard Bearer - Alliance (self)"] = {
175237,
},
["Garrison - Standard Bearer - Alliance"] = {
175238,
},
["設定生命力（隨機65%-85%）"] = {
175248,
},
["遭受壓力"] = {
175256,
},
["成年戈倫隱沒"] = {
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
["攜帶熔渣密封箱"] = {
175285,
},
["虛無護甲"] = {
175286,
},
["Flag Quest"] = {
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
["尚恩‧懷特西對話"] = {
175288,
},
["投擲熔渣密封箱"] = {
175290,
},
["黑暗降臨：立即使個人相位消失"] = {
175298,
},
["月亮的陰暗面：立即使個人相位消失"] = {
175304,
},
["蒼藍風暴"] = {
175318,
},
["克羅莫格之怒"] = {
175330,
175331,
},
["火箭聲"] = {
175333,
},
["血腥重擊"] = {
175335,
178820,
},
["\"Seeking the Truth\" - spawn check"] = {
175357,
},
["The Talon King: Bonus Objective Blocker Aura"] = {
175361,
},
["銳齒"] = {
175372,
},
["屍捶"] = {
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
["單手準備"] = {
175387,
},
["海洋塔羅牌"] = {
175389,
},
["歡笑塔羅牌"] = {
175390,
},
["Tracking Quest - See Rexxar Quest Giver 002 (Complete Quest)"] = {
175391,
},
["蠻荒塔羅牌"] = {
175392,
},
["Tracking Quest - See Rexxar Quest Giver 002 (Clear Quest)"] = {
175393,
},
["在B露台"] = {
175398,
},
["在A露台"] = {
175399,
},
["鋼鐵蠻槌兵"] = {
175400,
175401,
},
["庫爾的祝福"] = {
175409,
},
["Akatha Cosmetics"] = {
175413,
},
["挖啊！"] = {
175415,
},
["巧妙偽裝"] = {
175416,
175819,
},
["No Resurrect Aura"] = {
175422,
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
292563,
292566,
292570,
},
["迪歐瑞的祝福"] = {
175446,
175448,
175449,
},
["磨骨者"] = {
175453,
175454,
},
["敬禮"] = {
175455,
191515,
191516,
220291,
220293,
220525,
220526,
377006,
454618,
454620,
454649,
466501,
},
["燃燒吧！"] = {
175459,
233080,
},
["奴隸協助者"] = {
175460,
},
["暴虐切割"] = {
175461,
},
["掃盪猛擊"] = {
175462,
},
["暴虐狂亂"] = {
175463,
},
["撫摸"] = {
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
["復原文物"] = {
175470,
},
["魔焰箭"] = {
423587,
},
["魔化燃燒"] = {
217521,
239642,
248500,
},
["攻擊蒼白獸人"] = {
175491,
175505,
},
["附近的蒼白獸人"] = {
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
["獻身捐軀：放棄"] = {
175508,
},
["引路聖光"] = {
175511,
181198,
294216,
294371,
},
["挑選吞噬目標"] = {
175514,
},
["A露臺的玩家"] = {
175515,
},
["B露臺的玩家"] = {
175518,
},
["火焰精華"] = {
409679,
},
["魚人突擊"] = {
175523,
179088,
},
["傳送門： 要塞"] = {
175522,
175525,
},
["Dummy Interact (Looting)"] = {
175534,
},
["初入要塞"] = {
175536,
},
["快趴下！"] = {
175537,
175538,
175889,
175890,
},
["Firaga Kill Credit"] = {
175541,
},
["神聖干涉"] = {
175552,
175553,
175893,
348505,
},
["泰洛克的擁抱"] = {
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
["火焰晶華掉落"] = {
175582,
175584,
},
["有生烈焰"] = {
175583,
},
["守護心切"] = {
175586,
},
["虛無召喚"] = {
201864,
251468,
251469,
261413,
276959,
1228192,
1228325,
1234124,
1237761,
1237869,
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
["議會補給箱：堅韌"] = {
175595,
175669,
},
["議會補給箱：速度"] = {
175596,
175667,
},
["議會補給箱：恢復"] = {
175597,
175662,
},
["吞噬之躍"] = {
175598,
},
["血脈斬擊"] = {
175611,
219182,
},
["燒掉所有物"] = {
175615,
},
["觸手摑擊"] = {
245005,
},
["身受重創"] = {
175624,
},
["振奮戰旗"] = {
176313,
176315,
},
["瓦解符文"] = {
1236583,
},
["讓火焰…融合一切？"] = {
175655,
},
["熔渣末日"] = {
175659,
},
["Carry Scroll"] = {
175660,
213399,
},
["完全沒必要"] = {
175661,
},
["議會補給箱"] = {
175663,
},
["裝入爆炸礦石"] = {
175670,
},
["空袋子"] = {
175671,
},
["丟擲爆炸礦石"] = {
175672,
},
["刺尾蜂群"] = {
175676,
175677,
},
["自然掌控"] = {
175682,
},
["野性擊退"] = {
175684,
},
["遏止之力"] = {
175686,
},
["靈魂虛無"] = {
175698,
},
["禁用技巧"] = {
175697,
},
["攻城砲擊"] = {
175703,
175704,
175705,
175706,
175709,
},
["被偷"] = {
175716,
175717,
175718,
},
["血潮"] = {
175721,
},
["霜狼"] = {
175725,
},
["聖騎士保衛者"] = {
175733,
},
["劍齒人保鏢"] = {
175735,
},
["捶擊者"] = {
175737,
},
["獰笑骷髏狂戰士"] = {
175739,
},
["薩塔魔像"] = {
175741,
},
["Garrison - Standard Bearer - Set New Spot (Set Guards to Ignore Combat)"] = {
175746,
},
["銳利巨爪"] = {
175747,
},
["熔渣之息"] = {
175748,
},
["熾火水晶"] = {
175750,
},
["皮恩奇先生"] = {
175753,
},
["分發食物丸"] = {
175758,
175794,
},
["Garrison - Guard (Battle Standard)"] = {
175760,
},
["歐格隆之力"] = {
175766,
176029,
},
["巨礫堆"] = {
175772,
176610,
},
["Ultra-refined Nutrient Sphere Cosmetic"] = {
175773,
},
["現出寶石"] = {
175777,
175778,
},
["現出寶箱"] = {
175782,
175783,
},
["觸怒黏液"] = {
175786,
},
["巨像重擊"] = {
175788,
175789,
},
["德拉諾迅捷藥水"] = {
175853,
},
["釋放阿拉卡苦力"] = {
175795,
},
["超級充分進食"] = {
175797,
},
["錘子"] = {
175798,
363352,
375560,
375562,
},
["士氣"] = {
175802,
178197,
},
["塑像"] = {
175805,
},
["項鍊"] = {
175807,
},
["飢餓踐踏"] = {
175810,
},
["Sea Giant Temp FX"] = {
175813,
},
["德拉諾活力行動藥水"] = {
175867,
299260,
},
["Feast (AI Cast)"] = {
175818,
},
["召喚錘子"] = {
175822,
},
["召喚半身塑像"] = {
175823,
},
["召喚塑像"] = {
175824,
},
["召喚項鍊"] = {
175825,
},
["飢餓衝鋒"] = {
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
["大地呼喚"] = {
175827,
},
["頂尖能量"] = {
175838,
175843,
},
["Summon Khaano At Dead Heart"] = {
175849,
},
["Summon Grulkor At Dead Heart"] = {
175852,
},
["瑪爾戈克傳送"] = {
175855,
},
["熔岩飛射"] = {
175883,
175886,
},
["Retake Faronaar: Libram of Fel Knowledge Impact"] = {
175864,
},
["德拉諾隱形藥水"] = {
175865,
},
["德拉諾水下呼吸藥劑"] = {
175866,
},
["純粹怒氣藥水"] = {
175868,
},
["德拉諾水上行走藥劑"] = {
175869,
},
["摧毀戰利品"] = {
175884,
},
["漂浮衣物"] = {
175885,
175908,
},
["跳坑"] = {
175888,
},
["Cosmetic - Sit and Cry Breakable"] = {
175902,
},
["熾熱殺手"] = {
175905,
},
["瑪爾戈克厭倦量表"] = {
175907,
},
["戈倫現身"] = {
175911,
},
["秘密會議對話"] = {
175916,
},
["破碎衝鋒"] = {
175917,
175918,
175919,
175923,
244307,
245718,
245719,
},
["魔化彗星"] = {
175930,
176044,
176045,
176046,
},
["筋肉緊繃"] = {
175934,
175935,
},
["肌肉無力"] = {
175936,
175937,
},
["Summon Nat Pagle - Draenor Fishing - Garrison Perk"] = {
175955,
},
["震撼踐踏"] = {
175956,
197816,
208730,
211186,
211190,
217733,
},
["偵測召喚者"] = {
175958,
240669,
249282,
},
["劇毒之牙"] = {
369417,
},
["Cosmetic Axe Throw"] = {
175961,
175962,
},
["轉化惡魔召喚"] = {
175989,
},
["大葛羅的大杯啤酒"] = {
175990,
},
["死亡之嚎"] = {
175992,
},
["無腦蠻力"] = {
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
["Chain to Gronn Right Arm"] = {
176003,
},
["Cosmetic Axe Throw Kill"] = {
176007,
},
["熔岩火圈"] = {
192571,
192631,
193353,
193354,
213212,
213216,
},
["虛無之風"] = {
176030,
},
["火舌"] = {
176034,
},
["三連擊"] = {
176043,
466446,
466449,
466452,
466456,
},
["釋放狂怒"] = {
193817,
},
["Give Ketya Shrediron Quest Credit"] = {
176063,
},
["鳳凰打擊"] = {
176066,
176086,
282039,
282043,
287163,
},
["回到過去：詛咒之地"] = {
176068,
},
["Player Health Watcher"] = {
176073,
},
["追隨者：黑暗遊俠薇蘿娜拉"] = {
176075,
},
["被高塔法師鎖定。"] = {
176076,
},
["施放聖光閃現"] = {
176077,
},
["施放聖療術"] = {
176078,
},
["喪志打擊"] = {
176079,
},
["鳳凰之炎"] = {
176098,
},
["追隨者：荷爾達‧影刃"] = {
176101,
},
["鎖定瑪拉達爾"] = {
176102,
176103,
},
["說明"] = {
176104,
},
["變形：神燈精靈"] = {
176110,
},
["厄蹄"] = {
176118,
326400,
},
["刀刃亂舞"] = {
176120,
176122,
176135,
},
["硬化熔渣"] = {
176141,
},
["元素殺戮"] = {
176143,
},
["暴露弱點"] = {
176145,
282055,
282056,
282057,
282058,
282059,
282060,
282062,
282063,
341196,
},
["不入虎穴焉得虎子"] = {
176153,
176154,
},
["Flag Players for Freebie Queue"] = {
176155,
},
["醉醺醺"] = {
176156,
},
["塔南介紹終場影片"] = {
176159,
},
["變形：窈窕奶爸"] = {
176161,
},
["Tower Mage Targeting Aura"] = {
176162,
},
["冰凍領域"] = {
176163,
176165,
},
["上古符文"] = {
176164,
176216,
176229,
462413,
462414,
462417,
},
["虛無呼喚者消失"] = {
176167,
},
["熔火風暴"] = {
176171,
176183,
},
["疑惑之火"] = {
176175,
},
["Coliseum Kill Credit"] = {
176176,
176299,
},
["加摩爾的英勇精神"] = {
176197,
},
["複製米歐浩斯"] = {
176196,
},
["神秘的桶子"] = {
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
["召喚默克艾"] = {
176201,
},
["冰冷之風"] = {
176207,
176215,
},
["滾地衝鋒"] = {
176210,
},
["蓄力衝鋒"] = {
176211,
},
["Ice Shard Cosmetic Frozen Wind"] = {
176213,
},
["強大！"] = {
176214,
},
["踢籃子"] = {
176222,
},
["頒發魯蛇安慰獎"] = {
176223,
},
["安慰獎旗幟"] = {
176226,
},
["開心一點"] = {
176234,
},
["震盪餘波"] = {
176237,
176240,
178441,
395667,
395668,
395669,
},
["Set Gladiator Triggers"] = {
176239,
},
["硬木拳"] = {
176249,
},
["快速恢復"] = {
176253,
},
["大地爆發"] = {
176259,
178679,
178682,
},
["北裂境之風"] = {
204088,
},
["毒性打擊"] = {
443397,
1287102,
1287116,
1287118,
1287121,
},
["Shadow Wraith Visual"] = {
176272,
},
["遁入虛無"] = {
176277,
178801,
},
["重生之水"] = {
444127,
},
["艾維娜之羽"] = {
176286,
},
["膝蓋射擊"] = {
176284,
},
["Controller Bunny Area Trigger"] = {
176294,
},
["盡情轟炸！"] = {
271438,
275545,
275546,
1262561,
},
["打開炸彈艙門！"] = {
176298,
},
["噴泉爆發"] = {
176305,
176307,
176308,
176311,
176317,
},
["野性鞭笞"] = {
176309,
},
["滲透薩格萊"] = {
176319,
},
["Battle for Shattrath Cinematic"] = {
176320,
176321,
176323,
176880,
},
["巨魔牢籠鑰匙"] = {
176324,
},
["永恆契印"] = {
176325,
},
["Objective Beam"] = {
176329,
},
["製造昏頭佳釀"] = {
176348,
},
["窒息粉末"] = {
176354,
176355,
176368,
176370,
},
["熾烈衝鋒"] = {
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
["昏頭佳釀"] = {
176375,
},
["Foggy Noggin Brew (Consume Brew)"] = {
176376,
},
["多脂羊肉"] = {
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
["再來一杯"] = {
176390,
},
["優質藍金色帳篷"] = {
176392,
},
["暗焰斧"] = {
176395,
176396,
},
["優質藍紫色帳篷"] = {
176397,
},
["尖刺項圈"] = {
176398,
176428,
},
["優質藍綠色帳篷"] = {
176399,
},
["鐵皮帳篷"] = {
176401,
},
["流亡者帳篷"] = {
176402,
},
["鑰匙圈"] = {
176403,
176406,
},
["附魔師帳篷"] = {
176404,
},
["野性皮革帳篷"] = {
176405,
},
["大法師帳篷"] = {
176408,
},
["蠻卒帳篷"] = {
176409,
},
["穩固的帳篷"] = {
176411,
},
["十字軍帳篷"] = {
176412,
},
["血精靈帳篷"] = {
176413,
},
["高等精靈帳篷"] = {
176414,
},
["亡織者棚屋"] = {
176415,
},
["縫補者小屋"] = {
176416,
},
["伊露恩居所"] = {
176417,
},
["奧格瑪領地"] = {
176418,
},
["簡易帳篷"] = {
176420,
},
["討人厭的毛茸茸帳篷"] = {
176421,
},
["華麗聯盟帳篷"] = {
176422,
},
["華麗部落帳篷"] = {
176424,
},
["巫醫棚屋"] = {
176425,
},
["牧民尖刺帳篷"] = {
176426,
},
["World - No Pants, no Belt, no shirt"] = {
176443,
},
["腐蝕吐息"] = {
191325,
199329,
199332,
339393,
339397,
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
["丟蘋果"] = {
196267,
196268,
277339,
277938,
1284615,
},
["秘法超新星"] = {
176465,
177569,
},
["秘法操控"] = {
176466,
},
["Last Steps - Abandon"] = {
176477,
176478,
},
["日能囚牢"] = {
176479,
},
["繪圖桌互動"] = {
176480,
176723,
},
["面對惡魔：放棄"] = {
176481,
},
["合成"] = {
176791,
360814,
363032,
363033,
363068,
363130,
363305,
363564,
369789,
1250167,
1250183,
},
["尖刺之網"] = {
176502,
},
["德拉諾貿易訂單"] = {
176513,
},
["Spawn Spell Flames"] = {
176520,
},
["壓制突襲"] = {
176526,
176528,
},
["陰影之像"] = {
176536,
},
["收集計畫"] = {
176531,
},
["薩格萊作戰計畫"] = {
176532,
},
["開啟寶典"] = {
176535,
},
["Gaze Range Indicator"] = {
176539,
},
["暗影利爪"] = {
183946,
183948,
183952,
260019,
307545,
310129,
314903,
314904,
315880,
315881,
},
["召喚鋼鐵部落伏擊者"] = {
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
["倒鉤鎖鍊"] = {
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
["人頭賞金"] = {
176556,
},
["迅捷狂風"] = {
176559,
},
["召喚鋼鐵部落伏擊者防止"] = {
176561,
},
["Spawn Smoke (Spirit Lion)"] = {
176563,
},
["追隨者：米歐浩斯"] = {
176571,
},
["Cosmetic - Sit Chair Low (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
176572,
},
["熔爐守護者"] = {
176588,
},
["鋼鐵裂片"] = {
176607,
},
["腐蝕裂片"] = {
176609,
},
["火山氣孔"] = {
176611,
},
["聖化新星"] = {
176667,
},
["硫酸池"] = {
176622,
176623,
},
["剔骨打擊"] = {
176628,
176631,
},
["黑石火焰放射器"] = {
176632,
176653,
177381,
177627,
},
["無比野蠻"] = {
176633,
},
["裂肉斧"] = {
176634,
176635,
},
["悄行"] = {
176643,
176645,
176661,
358696,
},
["熔爐的慰藉"] = {
176644,
},
["Push Corpse to Aftermath Phase"] = {
176650,
176651,
},
["Debug"] = {
176654,
176656,
176657,
176658,
176771,
176772,
176774,
176775,
344092,
451009,
},
["召喚岩漿怒靈"] = {
176664,
},
["搔癢圖騰"] = {
176668,
},
["Titan Ball"] = {
176674,
},
["惡魔之眼"] = {
176678,
},
["吸魂"] = {
176699,
176700,
178485,
},
["召喚雷歐拉杰角色"] = {
176682,
},
["威力踐踏"] = {
176683,
336666,
336667,
336668,
336669,
},
["神聖潰擊"] = {
176689,
176694,
},
["神性"] = {
176690,
},
["撒塔斯防禦系統"] = {
176693,
176697,
},
["骨頭碎片"] = {
176695,
},
["1級擊殺獎勵"] = {
176698,
},
["右側鎖鍊"] = {
176703,
},
["左側鎖鍊"] = {
176705,
},
["會爆炸的鋼鐵之星"] = {
176717,
177472,
},
["尖嘯光環"] = {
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
["燃刃部族"] = {
176755,
},
["衝擊！"] = {
176763,
},
["勇士石"] = {
176764,
},
["猛烈爆發！"] = {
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
["靈魂救星"] = {
176787,
},
["魂鏡"] = {
176788,
176789,
},
["回春能量"] = {
177480,
},
["魂靈的祝福"] = {
176798,
},
["Quest Complete: 37318"] = {
176801,
},
["傳送至艾斯蘭 - 部落"] = {
176802,
},
["Quest Accept: 37318"] = {
176808,
},
["先祖的記憶"] = {
176832,
},
["Generic Play Temp Mono"] = {
176834,
},
["Fate of Karabor Music Timer"] = {
176835,
178705,
},
["Yrel Conversation"] = {
176838,
178710,
},
["沒錘子"] = {
176839,
},
["孢子"] = {
176847,
405648,
405649,
1294524,
},
["惡毒猛擊"] = {
176851,
176852,
176854,
176855,
},
["躁動"] = {
176853,
},
["怪異藤蔓"] = {
176856,
176857,
176858,
176860,
},
["無瑕挑釁"] = {
176869,
},
["Play Fifth Clue"] = {
176872,
},
["Garrison - Attack - Ambient Light - Ogres"] = {
176877,
},
["鎖定伊芮爾"] = {
176886,
},
["召喚尖刺"] = {
235342,
},
["法隆迪斯的日記"] = {
177080,
},
["大酋長旌旗"] = {
176901,
},
["Decontamination Credit"] = {
176908,
},
["鋸刃匕首"] = {
176916,
},
["冬幕版獸王達馬克"] = {
176919,
},
["冬幕版控火者卡格拉茲"] = {
176920,
},
["快樂屠夫"] = {
176921,
},
["冬幕版指揮官薩貝克"] = {
176922,
},
["冬幕版耐祖奧"] = {
176923,
},
["冬幕版歐席爾"] = {
176924,
},
["冬幕版古格洛克"] = {
176925,
},
["冬幕版縛魂者妮雅蜜"] = {
176926,
},
["肉糰"] = {
231702,
},
["米歐浩斯‧曼納斯頓"] = {
220213,
},
["黎沙莉‧烏鴉"] = {
235500,
235501,
235502,
235503,
239109,
239110,
292100,
},
["Velen's Memorial [INTERNAL ONLY]"] = {
177037,
},
["凝視之眼"] = {
297314,
297316,
297811,
297843,
299066,
},
["Wives and Family [INTERNAL ONLY]"] = {
177058,
},
["3級擊殺獎勵"] = {
177069,
},
["Tanaan Intro Finale Cinematic"] = {
177078,
177079,
},
["匕首連擲"] = {
177094,
},
["鍛造大師的活力"] = {
177096,
},
["Special - Expansion Post-Launch Patch Quest Launch [DND] - JSB"] = {
177111,
},
["神聖淨化"] = {
254345,
254349,
},
["鬥士之躍"] = {
177148,
177149,
177151,
},
["劫毀者迅捷"] = {
177153,
177156,
177162,
},
["用力一踢！"] = {
177157,
},
["寇洛克的恩惠"] = {
177164,
},
["劍刃龍捲風"] = {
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
["投擲碎界者"] = {
177183,
177184,
177186,
},
["碎界者"] = {
177187,
},
["薩塔防衛者"] = {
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
["召喚蝙蝠夥伴"] = {
177204,
},
["製造能量超載的石毀車"] = {
177205,
},
["製造超載的攻城機具"] = {
177208,
},
["虛無炎徑"] = {
177211,
},
["烈焰之徑"] = {
201909,
},
["奈瑟拉之光"] = {
177220,
184978,
},
["急奔"] = {
209679,
209681,
},
["熾熱炎徑"] = {
177245,
},
["Abandon Scenario Quest"] = {
177249,
},
["斷魂"] = {
206232,
208830,
220957,
221064,
221065,
227070,
227293,
227294,
},
["強化背刺"] = {
319949,
},
["強擊"] = {
288613,
310330,
},
["水擊者10000型"] = {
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
["虛無之域"] = {
177297,
244061,
244620,
293837,
293860,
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
},
["瀑布水氣"] = {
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
["黑石膛線裝置"] = {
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
["收集到的文物"] = {
177393,
},
["Loading [DNT]"] = {
177397,
},
["[DO NOT LOCALIZE] Irrefutable Challenge Test"] = {
177398,
},
["[DO NOT LOCALIZE] Irrefutable Challenge Effect"] = {
177401,
},
["General Trigger 1（Target Self and Summons）"] = {
177405,
},
["General Trigger 2（Target Self and Summons）"] = {
177406,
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
["烏鴉形態"] = {
177425,
187983,
229645,
},
["龍形態"] = {
177428,
306556,
419117,
1240864,
},
["羽落術"] = {
177430,
230477,
245071,
335675,
378153,
1235339,
1246024,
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
["暗卜者的圓形護罩"] = {
177437,
},
["訓練中坐騎之哨：塔巴克"] = {
177440,
},
["訓練中坐騎之哨：裂蹄"] = {
177441,
},
["訓練中坐騎之哨：野豬"] = {
177442,
},
["訓練中坐騎之哨：河獸"] = {
177443,
},
["訓練中坐騎之哨：伊萊克"] = {
177444,
},
["訓練中坐騎之哨：狼"] = {
177445,
},
["召喚時間之沙"] = {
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
["Friendly With Drowned Gardens Elves"] = {
177456,
},
["Kill Credit 1"] = {
177457,
},
["最終儀式"] = {
1228084,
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
["Let Sleeping Giants Lie: Sleepy Dhow's Guardian Aura - Success"] = {
177471,
},
["治療者"] = {
177474,
230325,
},
["Loading End [DNT]"] = {
177482,
},
["Garrison - Attack - Summon Hungry Goren Kill Credit"] = {
177486,
},
["加克的水銀酊劑"] = {
177488,
177821,
},
["Avatar of Terokk Visual"] = {
177490,
},
["賈魯克的薑汁啤酒"] = {
177491,
177841,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Complete Quest)"] = {
177492,
},
["Tracking Quest - See Qiana Moonshadow - Follower Quest (Clear Quest)"] = {
177493,
},
["弗利司基的火水"] = {
177495,
},
["格羅姆卡順喉蘋果酒"] = {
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
["Let Sleeping Giants Lie: Summon Sleepy Dhow - Success"] = {
177540,
},
["吃伊萊克"] = {
177580,
},
["捕捉復活之靈"] = {
177583,
},
["捕捉到的復活之靈"] = {
177585,
},
["Garrison - Attack - Flame Tank Spawn Sound"] = {
177588,
},
["Magma Channeling [INTERNAL ONLY]"] = {
177589,
},
["召喚寒冰裂片"] = {
177599,
},
["召喚口袋飛行器"] = {
177610,
177611,
},
["100枚部落盟99貨幣交還"] = {
177612,
},
["Despawn Time Bombs"] = {
177624,
},
["熱銷中"] = {
177625,
},
["召喚火焰噴射器"] = {
177628,
},
["極炙噴火器"] = {
177636,
},
["透明度"] = {
177646,
},
["Spell 8"] = {
177648,
},
["Spell 9"] = {
177649,
},
["冒泡苔蘚"] = {
177653,
},
["Jump Down [DNT]"] = {
177662,
177663,
1241960,
},
["鬥士之力"] = {
177666,
},
["煙薰"] = {
177670,
},
["Burn Tavern"] = {
177671,
},
["岩蟲隱沒"] = {
177694,
},
["Ga'nar Holds Skulls [INTERNAL ONLY]"] = {
177697,
},
["致死痛擊"] = {
177698,
185838,
194142,
207753,
285193,
332630,
1233013,
1252994,
},
["Alliance Charge"] = {
177701,
},
["Horde Charge"] = {
177702,
},
["治療樹"] = {
177703,
},
["Searing Armor"] = {
177704,
},
["Garrison - Cosmetic - Human - Accessory"] = {
177706,
},
["Lord Blastington's Scope of Doom（DND）"] = {
177707,
},
["Mirror Scope（DND）"] = {
177708,
},
["爆裂熔渣地雷"] = {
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
["法隆迪斯引導"] = {
177720,
},
["No Broken Bones"] = {
177721,
},
["附魔水"] = {
177722,
298347,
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
["激水箭"] = {
177732,
177733,
},
["Doug Test - Script"] = {
177747,
},
["Durability Loss Reduction（Road of Glory）"] = {
177748,
},
["Awbee's Player Ping"] = {
177753,
},
["召喚法隆迪斯"] = {
177755,
177816,
178100,
},
["Give Iyu Quest Credit"] = {
177758,
},
["召喚魚人"] = {
177765,
179587,
202718,
296391,
1292066,
1292068,
},
["Ga'nar's Discarded Axe [INTERNAL ONLY]"] = {
177770,
},
["法隆迪斯/艾德莉守護者光環"] = {
177771,
},
["Defense [DNT]"] = {
177773,
177774,
},
["Arena Sweeper"] = {
177776,
},
["Cancel Ga'nar Invisibility [INTERNAL ONLY]"] = {
177786,
},
["Open Fur Shipment NPC L1"] = {
177787,
},
["召喚魔陀羅種子"] = {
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
["召喚巨怪"] = {
177818,
},
["Meat Shipment 1"] = {
177827,
},
["Meat Shipment 2"] = {
177828,
},
["Fur Shipment 1"] = {
177829,
},
["弗利司基的火水蒸餾桶"] = {
177830,
},
["Fur Shipment 2"] = {
177831,
},
["Leather Shipment 1"] = {
177832,
},
["Leather Shipment 2"] = {
177833,
},
["Activate Esence Font（CustomSpell01: Start）"] = {
177834,
},
["Activate Esence Font（CustomSpell01: Stop）"] = {
177835,
},
["Garrison - Attack - Alliance Infiltrator"] = {
177842,
},
["你可以召喚加茲魯維的解決方案"] = {
177843,
},
["打破蛋殼"] = {
177853,
227306,
},
["風中餘燼"] = {
177854,
177858,
177859,
},
["吃薊尾草果實"] = {
177857,
},
["Boss Whalebelly's in Charge: Summon Boss Whalebelly"] = {
177867,
},
["Boss Whalebelly's in Charge: Summon Bildgerudder"] = {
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
["震盪吐息"] = {
177887,
},
["面對控制"] = {
177889,
},
["Ritual of Destruction [DNT]"] = {
177893,
177894,
177895,
177899,
},
["開啟巨魔牢籠"] = {
177897,
},
["Spawn [DNT]"] = {
177903,
1227896,
1255222,
},
["塗毒"] = {
177905,
},
["Power Growth [DNT]"] = {
177907,
},
["Garrison - Attack - Victory Sound（Music） - Alliance"] = {
177910,
},
["Toxic Gore"] = {
177911,
},
["Power Down [DNT]"] = {
177913,
},
["召喚彼提"] = {
177914,
},
["召喚彼得二世"] = {
177915,
},
["召喚小彼得"] = {
177916,
},
["力之柱"] = {
177921,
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
["暗影殘渣"] = {
181205,
191453,
},
["以火淨化"] = {
177930,
177933,
298991,
},
["文件傳送裝置"] = {
177936,
},
["Cancel Slag Mine Aura"] = {
177937,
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
["迷幻痛懲"] = {
177962,
177964,
},
["Superimage [DNT]"] = {
177963,
177966,
177967,
177971,
},
["Garrison - Attack - Void Intro Sound（Shadowmoon Boss）"] = {
177968,
},
["原始治療"] = {
177969,
},
["Garrison - Attack - Infernal Intro Sound（Shadow Council Boss）"] = {
177970,
},
["Learn Taxi: Everbloom Overlook"] = {
177973,
},
["Garrison - Attack - Gronn Intro Sound（Breakers Boss）"] = {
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
["Whirlwind Prototype"] = {
177982,
178962,
178979,
178980,
179086,
188933,
},
["寶庫門擊退E"] = {
177984,
},
["Garrison - Attack - Genesaur Intro Sound（Primals Boss）"] = {
177985,
},
["Vault Door Electricity"] = {
177987,
},
["Garrison - Attack - Wolf Intro Sound（Iron Horde Boss）"] = {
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
["召喚銳牙"] = {
178017,
},
["事件：收集賦能礦石"] = {
178019,
},
["事件：復活之靈"] = {
178020,
},
["事件：巨魔火坑"] = {
178021,
},
["事件：競速大賽"] = {
178022,
},
["無眼"] = {
178027,
},
["Memory D: See Azshara"] = {
178029,
},
["Kill Credit [INTERNAL ONLY]"] = {
178041,
},
["遊戲對話"] = {
178049,
},
["拋擲船錨"] = {
178065,
178067,
178068,
},
["Random Infection [DNT]"] = {
178066,
},
["傳送到奴隸洞穴"] = {
178078,
},
["召喚亞曦莎"] = {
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
["開始挑戰模式"] = {
178092,
},
["鎖鏈平息"] = {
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
["Let Sleeping Giants Lie: Summon Sleepy Dhow - Failure"] = {
178106,
},
["Let Sleeping Giants Lie: Sleepy Dhow's Guardian Aura - Failure"] = {
178108,
},
["Stat Negation Aura - Sub 10 - Strength/Intellect"] = {
178112,
},
["Stat Negation Aura - Sub 10 - Agility/Intellect"] = {
178113,
},
["Sternfathom's Pet: Summon Okuna Longtusk"] = {
178117,
},
["加速學習"] = {
178119,
},
["越獄"] = {
178120,
178126,
178128,
463988,
},
["猛獸出柙"] = {
178124,
},
["Boss Whalebelly's in Charge: Summon Brashtide Pirate"] = {
178127,
},
["Boss Whalebelly's in Charge: Summon Kul Tiras Marine Male"] = {
178133,
},
["打開"] = {
306940,
326508,
327209,
330332,
334474,
336558,
339279,
339475,
340004,
340010,
340013,
340014,
343885,
343964,
344392,
344393,
345352,
345400,
346270,
350642,
352728,
355368,
355371,
355377,
355378,
355446,
357366,
359910,
363000,
363159,
364162,
364185,
365236,
366103,
366593,
366600,
366601,
366602,
366603,
366604,
366605,
366666,
366765,
367217,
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
384832,
392391,
392543,
397917,
399308,
408917,
410841,
411576,
426267,
426508,
433810,
433820,
461486,
461749,
1273156,
1330057,
1330061,
1330064,
1330069,
},
["Boss Whalebelly's in Charge: Summon Kul Tiras Marine Female"] = {
178137,
},
["狼觸怒"] = {
178138,
},
["Boss Whalebelly's in Charge: Summon Vrykul Harpooner"] = {
178141,
},
["Dummy Aura - See Closed Heart of Gorgorek (Garrison Attack)"] = {
178142,
},
["Cancel Dummy Aura - See Closed Heart of Gorgorek"] = {
178143,
},
["Boss Whalebelly's in Charge: Summon Zandalaari Striker"] = {
178145,
},
["Boss Whalebelly's in Charge: Summon Steamwheedle Rocketeer"] = {
178148,
},
["放棄任務清除"] = {
178151,
},
["Rally To Party"] = {
178158,
178159,
},
["波塔尼突變物質造型引導"] = {
178171,
178172,
},
["幻象：蝴蝶"] = {
178174,
},
["經驗值爆發"] = {
227195,
},
["Train"] = {
178189,
},
["中空山脈之心"] = {
178191,
},
["爆炸球莖"] = {
178192,
},
["泰克塔傷害適量減少"] = {
178193,
},
["泰克塔微粒傷害減少"] = {
178194,
},
["製造貨物 - 軍械庫"] = {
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
["進入暗影之境"] = {
178244,
238478,
},
["Tectus Mote Death [DO NOT LOCALIZE]"] = {
178246,
},
["強效蠱惑塔羅牌"] = {
178249,
},
["倉皇突進"] = {
178256,
},
["儀式石碰撞"] = {
178257,
178258,
},
["Round 1, Fight!: Fight Started Kill Credit"] = {
178259,
},
["Ball and Chain [DNT]"] = {
178263,
},
["Round 1, Fight!: Sternfathom Ride Vehicle Spell"] = {
178267,
},
["Round 1, Fight!: Summon Sternfathom"] = {
178268,
},
["受縛於大工匠梅卡托克"] = {
178270,
},
["Round 1, Fight!: Sternfathom's Exit Seat Spell"] = {
178272,
},
["莫格格格！"] = {
178273,
},
["Gul'dan SFX"] = {
178274,
},
["Cosmetic - Cloying Incense"] = {
178275,
},
["召喚帕傑許"] = {
178278,
},
["受縛於復仇者艾德"] = {
178280,
},
["Save Yourself: Summon Farondis Vehicle"] = {
178283,
},
["法隆迪斯的故事"] = {
178284,
},
["Save Yourself: Teleport In, Start Loc"] = {
178285,
},
["受縛於暗影牧師薩維斯"] = {
178287,
},
["Save Yourself: Summon Doppelganger"] = {
178288,
},
["受縛於安威瑪"] = {
178289,
},
["伊芮爾之錘"] = {
178290,
},
["追隨者：主母吉雅"] = {
178303,
},
["追隨者：『尊榮的』卡爾戈"] = {
178304,
},
["幻象：光榮暴君"] = {
178308,
},
["幻象：原始凱旋"] = {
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
["護送完成"] = {
178327,
},
["Cosmetic: Cancel Dummy Aura - See Maraad Static 002"] = {
178328,
},
["Play Cho'Gall Scene"] = {
178333,
},
["拯救水手"] = {
178335,
},
["Cancel Maraad Escort Phase"] = {
178336,
},
["巨礫粉碎"] = {
178337,
222378,
222397,
222417,
1306192,
},
["召喚飛行點"] = {
178339,
296011,
296024,
},
["Despawn Haratha"] = {
178340,
},
["要塞戰鬥調節"] = {
178343,
},
["瑪銳德護送範圍檢查"] = {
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
["蕃葛蘿"] = {
178358,
},
["克羅努斯"] = {
178359,
},
["聯盟軍官"] = {
178360,
},
["部落軍官"] = {
178361,
},
["戰爭之矛鬥士"] = {
178362,
},
["暴風之盾鬥士"] = {
178363,
},
["Intro Event Backup"] = {
178370,
},
["發出火砲掩護法術"] = {
178374,
178375,
178376,
},
["巨魔大王寇洛克"] = {
178380,
303877,
},
["心跳"] = {
178384,
271708,
},
["傳送到卡德加之塔"] = {
178386,
},
["大法師之眼"] = {
178387,
205305,
},
["Grab Cage [DNT]"] = {
178388,
},
["Put Cage Down [DNT]"] = {
178391,
},
["漫漫長路：召喚艾崔斯"] = {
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
["放置中"] = {
178402,
230153,
235042,
241513,
242610,
251932,
254340,
261402,
262067,
265309,
311288,
316479,
317360,
331617,
331619,
334082,
334681,
336787,
338347,
343606,
344665,
1273069,
1310793,
1310984,
},
["The Avatar of Terokk: Bonus Objective Blocker Aura"] = {
178403,
},
["時光行者之羽落術"] = {
178404,
},
["Invasion Cooldown"] = {
178438,
},
["戈倫洞"] = {
178443,
},
["使戈倫洞坍塌"] = {
178446,
},
["召喚酸脊翻滾者"] = {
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
["幽能光束"] = {
178461,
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
["戰士雜煮"] = {
178475,
},
["鋼鐵之星包"] = {
178477,
},
["飲酒桶"] = {
178478,
},
["關閉傳送門"] = {
178481,
178482,
186272,
203358,
233382,
233383,
236505,
240522,
295931,
342311,
350941,
418521,
},
["Abandon Quest Cleanup"] = {
178483,
178572,
179826,
},
["優勢命令"] = {
178487,
178488,
},
["青銅獎勵"] = {
178490,
},
["白銀獎勵"] = {
178491,
},
["黃金獎勵"] = {
178492,
182787,
},
["戰爭守縛者墨水"] = {
178497,
},
["The Future of the Rockpool: Quest Launch Reverse Cast"] = {
178498,
},
["骷髏復生"] = {
472093,
472105,
472106,
472107,
472108,
472119,
472147,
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
["無效符文"] = {
178529,
},
["符文傳送"] = {
178530,
},
["Alliance Reward"] = {
178531,
},
["部落獎勵"] = {
178533,
},
["術士傳送門"] = {
178534,
178535,
},
["狼騎兵"] = {
178536,
},
["騎兵騎士"] = {
178537,
},
["法師傳送門"] = {
178538,
178539,
356697,
},
["天牢"] = {
178546,
178547,
178548,
},
["Participation Award"] = {
178544,
},
["指南：百發百中"] = {
178549,
},
["借用德萊尼研缽"] = {
178550,
},
["活體炸彈"] = {
178551,
},
["長引信"] = {
178554,
},
["烈性炸彈"] = {
271045,
271047,
271050,
},
["Rune of Nullification Base Visual"] = {
178559,
},
["Finale"] = {
178560,
},
["Dummy Aura - Garrison Intro - On quest \"For the Alliance\""] = {
178563,
},
["Eject Passenger 5 & Dispell"] = {
178566,
},
["鐐銬解放者"] = {
178567,
},
["暗影覺醒音樂"] = {
178571,
},
["偵測附近玩家"] = {
178573,
},
["Key to the Hatecoil Offerings"] = {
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
["Ping Self on Player Damage（Not Periodic Damage）"] = {
178592,
},
["刺客的目標"] = {
178593,
},
["衰弱光環"] = {
178594,
440059,
449587,
},
["Downsizing the Darktide - Apply Aura \"Summon Haratha\""] = {
178595,
},
["給予成就"] = {
178605,
},
["要塞追隨者隱形"] = {
178606,
},
["刺殺攻擊"] = {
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
["受傷35%"] = {
178638,
},
["受傷20%"] = {
178639,
},
["Garrison - Attack - Shadowmoon Spawn in, Pre-"] = {
178645,
},
["回到現實"] = {
178648,
296300,
},
["重新整隊中"] = {
178649,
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
["攜帶木箱（男獸人）"] = {
178683,
},
["受傷的追隨者"] = {
178684,
},
["Override Interact Radius - 20 Yards"] = {
178706,
},
["The Scythe of Souls: Quest Accept - Summon Allari the Souleater"] = {
178711,
},
["Reignite the Wards: Bunny Area Trigger"] = {
178712,
},
["Summon Naga（Cover）"] = {
178714,
},
["Error If Too Many Players"] = {
178715,
},
["Powerup Visual - Fork（garrison）"] = {
178732,
178733,
},
["部落視覺效果"] = {
178736,
178739,
},
["聯盟視覺效果"] = {
178737,
178738,
},
["Cosmetic - Ball & Chain（Chain Breaking Sound on State Done）"] = {
178744,
},
["Teron'gor Intro"] = {
178749,
178880,
},
["The Scythe of Souls: Summon Maintained Allari the Souleater"] = {
178750,
},
["Demon Souls: Soul Gem Transform"] = {
178752,
},
["Demon Souls: Soul Missile"] = {
178753,
},
["鹹水毒素"] = {
178755,
},
["Creature - Suicide（Head Explosion）"] = {
178756,
},
["Save Yourself: Dragging Aura"] = {
178757,
},
["Save Yourself: Rope A"] = {
178758,
},
["Save Yourself: Summon Player A"] = {
178759,
},
["Save Yourself: Rope B"] = {
178760,
},
["Save Yourself: Summon Player B"] = {
178761,
},
["靈魂受困"] = {
178763,
},
["Cosmetic - Goblin Carrying O_Egg_05"] = {
178767,
},
["Queen's Reprisal Sailor: Forsaken Food Rides Mak'rana Elder Vehicle"] = {
178774,
},
["Cancel Spell - Trigger Multi Spell - Garrison Intro（Portal Summons）"] = {
178778,
},
["死亡帷幕"] = {
178780,
178781,
},
["Queen's Reprisal Sailor: Forsaken Food Meat Chunks"] = {
178785,
},
["Dummy Aura - See Second Velen - backup for quest \"Finding a Foothold\""] = {
178788,
},
["PvP Rules Enabled for Dummy"] = {
178806,
228695,
},
["Spawn - Cosmetic"] = {
178809,
},
["All Due Respect: Abandon Cleanup 1"] = {
178817,
},
["Whirlwind Prototype - Visual Test - 50% - AWK"] = {
178836,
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
["Faronaar: Summon Kor'vas Bloodthorn"] = {
178860,
},
["Maiden Abandon Cannon"] = {
178861,
},
["RBG Win Loot Roll"] = {
178867,
},
["Summon Naga D"] = {
178884,
},
["Veil"] = {
178888,
178892,
},
["Reignite the Wards: Ward Reignited"] = {
178889,
},
["Cleanse Acog"] = {
178900,
178905,
},
["獄卒結界"] = {
178902,
},
["有型的頭巾"] = {
178906,
},
["Okuna Longtusk: Cosmetic Stealth"] = {
178907,
},
["Morale Booster: Ooka Dooker Throw Bottle"] = {
178908,
},
["Amorphic Cognitor Swarm"] = {
178921,
},
["Dark Revelations: Summon Stellagosa Ride"] = {
178923,
188358,
},
["Nowhere to Hide（NYI）"] = {
178927,
},
["Sweeping Rush（NYI）"] = {
178928,
},
["Fel Machinations: Summon Demon Hunter - Blood Elf Female"] = {
178934,
},
["縮小載具"] = {
178935,
},
["通道"] = {
178936,
},
["Ten Thousand Years Ago: Play Scene - The Council at Val'Sharah"] = {
178938,
},
["The Scythe of Souls: Scythe Beam"] = {
178939,
},
["真菌拖引"] = {
178954,
178955,
178996,
179067,
},
["有蘑菇"] = {
178958,
},
["Saving Stellagosa: Summon Stellagosa"] = {
178960,
},
["召喚艾德莉"] = {
178969,
},
["奪魂鐮：惡魔之魂1釋放假人"] = {
178973,
},
["Demon Souls: Soul Gem Ping"] = {
178974,
},
["頭巾桶追蹤器"] = {
178975,
},
["聽見談話"] = {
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
["脫逃傳送門"] = {
178997,
406141,
1244962,
},
["貪吃的巨人"] = {
178998,
},
["暗影巨怪"] = {
178999,
},
["海潮之矛"] = {
179042,
},
["The Fate of Nar'thalas: Play Scene - Memory"] = {
179022,
},
["自爆河豚"] = {
179023,
179040,
218504,
220153,
299329,
299330,
299342,
301809,
},
["安全泡泡"] = {
179038,
197875,
299344,
364351,
},
["心靈同步"] = {
179052,
231114,
232200,
},
["魚人進行曲"] = {
299362,
},
["Hatecoil Gonna Hate: Cosmetic Knockdown"] = {
179070,
},
["奧布里翁的控制"] = {
179073,
},
["Clear Four Winds [DNT]"] = {
179081,
},
["Drowned Gardens Greeter"] = {
179083,
},
["Greeter Area Trigger"] = {
179084,
},
["海蛇衝鋒"] = {
179089,
},
["風暴之喚"] = {
179090,
190865,
190881,
208621,
266977,
266978,
278582,
285259,
392382,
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
["聖光波"] = {
283587,
283590,
283598,
284530,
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
["熟稔反應"] = {
179129,
},
["Item - LFR T17 Mail Agility 2P Bonus"] = {
179130,
},
["Item - LFR T17 Mail Agility 4P Bonus"] = {
179131,
},
["尖刺匯集"] = {
179132,
},
["Item - LFR T17 Mail Caster 2P Bonus"] = {
179133,
},
["Item - LFR T17 Mail Caster 4P Bonus"] = {
179134,
},
["電球"] = {
179135,
1289165,
1289169,
1289177,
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
["鋼鐵之牆"] = {
179144,
203261,
},
["Item - LFR T17 Plate Healer 2P Bonus"] = {
179145,
},
["Item - LFR T17 Plate Healer 4P Bonus"] = {
179146,
},
["聖光光束"] = {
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
["Presentation is Everything: Quest Complete - Summon Magister Garuhod"] = {
179162,
},
["Jump-Capable: Quest Complete"] = {
179173,
},
["魔杖射擊"] = {
179174,
179178,
},
["獎勵榮譽 - PvP - 戰場 - 勝方"] = {
179176,
},
["獎勵榮譽 - PvP - 戰場 - 敗方"] = {
179177,
},
["失去帽子"] = {
179179,
},
["沒有帽子"] = {
179180,
},
["The Scythe of Souls: Cancel \"In the Soul Gem\" Aura"] = {
179182,
},
["身處靈魂寶石中"] = {
179183,
},
["奪魂鐮：惡魔之魂2釋放假人"] = {
179184,
},
["納薩拉斯學院偽裝"] = {
179190,
},
["法隆迪斯座位轉換"] = {
179195,
},
["Dressing With Class: Quest Complete"] = {
179203,
},
["偵測到一號駕駛"] = {
179208,
},
["偵測到二號駕駛"] = {
179209,
},
["左螺旋槳"] = {
179210,
},
["右螺旋槳"] = {
179211,
},
["Boss Emote 1"] = {
179212,
},
["配有司機的機械重機車"] = {
179214,
},
["Boss Emote 2"] = {
179216,
},
["幻魅滅卻"] = {
179218,
},
["幻魅魔化炸彈"] = {
181822,
},
["不祥預兆：全視之眼的月光"] = {
179221,
},
["埃夫洛溫"] = {
179222,
},
["戰刃迴旋"] = {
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
["召喚司機"] = {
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
["電能高手"] = {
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
["荒野飆客"] = {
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
["狀態"] = {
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
["On a Trial - Timer Running（i.e. mobs and powerups enabled）"] = {
179308,
},
["德萊尼力場全像投射器 "] = {
179311,
},
["重導輔助能量"] = {
179325,
},
["啟動維修子系統"] = {
179326,
},
["緊急自動維修"] = {
179327,
},
["瞄準雷射"] = {
179328,
},
["雷射充能"] = {
179329,
},
["發射雷射"] = {
473957,
473979,
},
["Emergency Auto-Repair Ping"] = {
179332,
},
["裝備三叉戟"] = {
179336,
},
["Credit"] = {
187508,
198889,
227818,
228324,
228336,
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
["Water Skirt"] = {
179344,
},
["Taxi: H - Garrison to Iron Docks"] = {
179346,
},
["Check Point Invis, Blue-to-End"] = {
179349,
},
["召喚水晶潛獵者"] = {
179351,
179352,
179353,
},
["形成水晶"] = {
179355,
},
["靈魂濃煙"] = {
179357,
},
["靈魂蒸氣"] = {
179358,
},
["Forge Effect"] = {
179361,
},
["_JKL Test Mount Suppress Transform"] = {
179363,
},
["加熱中"] = {
179365,
179366,
},
["敲打中"] = {
179367,
179368,
},
["水晶牢籠"] = {
179369,
179372,
179373,
},
["吃裂蹄"] = {
179374,
},
["Interaction Update"] = {
179376,
},
["暗流"] = {
179381,
179476,
179481,
201891,
216426,
216438,
268689,
289487,
289490,
355451,
363768,
363769,
363770,
382194,
383235,
},
["餵食時間召喚"] = {
179383,
},
["鬼靈劍齒人"] = {
179405,
},
["虛體"] = {
179407,
189163,
},
["鮮肉"] = {
179408,
179410,
179412,
179532,
},
["Draenic Field Holographic Emitter - Ground Effect"] = {
179414,
},
["看見賽柱箭頭"] = {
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
["轟隆裂隙"] = {
179582,
179648,
179741,
181937,
},
["_JKL Test Visual"] = {
179430,
},
["啟動灰燼使者的傳說事件"] = {
179431,
},
["完成清理"] = {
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
["Throw Trident, Cosmetic"] = {
179470,
},
["太陽傳送門"] = {
179471,
179486,
},
["烏龜繩"] = {
179472,
},
["傳送門召喚"] = {
179475,
239123,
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
["封閉裂隙"] = {
179502,
},
["從獵手357複製傷害至368"] = {
179506,
},
["歐美加傳輸"] = {
179509,
},
["充能伺服馬達"] = {
179510,
},
["歐美加猛擊"] = {
179511,
},
["召喚鋼鐵碼頭工人"] = {
179513,
179781,
},
["Rift Port: Floating Rock"] = {
179516,
},
["裂隙傳送門：地脈遺跡"] = {
179517,
},
["拋擲灰燼使者"] = {
179518,
179519,
179521,
179522,
},
["陣地"] = {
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
["大跳躍"] = {
179533,
247519,
283008,
283009,
283014,
298400,
300378,
300379,
},
["Proximity Trigger"] = {
179536,
},
["清理"] = {
179540,
179544,
179702,
179788,
179973,
180099,
321829,
328014,
334976,
336662,
344584,
344585,
363040,
418032,
1250159,
},
["日誌獎勵"] = {
179541,
179543,
},
["PRINT ALL OUTGOING SPELLS"] = {
179542,
},
["灰燼使者聖印"] = {
179545,
},
["塵歸塵"] = {
250355,
364371,
},
["onDash - Surface Me"] = {
179548,
},
["灰燼使者之怒"] = {
180765,
183862,
186945,
},
["真鐵炸彈"] = {
179562,
},
["ResueMe 179563"] = {
179563,
},
["沙裙"] = {
179565,
},
["纏住！"] = {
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
["迎沙網"] = {
179576,
},
["盤恨怨語師儀式"] = {
179580,
},
["Templar's Infusion"] = {
179584,
179588,
179589,
},
["Start Trial, Marker 1（purple）, Long"] = {
179585,
},
["沙塵吐息"] = {
179591,
},
["Wait for Demon Creator's Condition"] = {
179592,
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
["惡魔水晶"] = {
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
["傳家寶升級石"] = {
179621,
},
["強力惡魔爆炸"] = {
179663,
},
["戰艦生命力"] = {
179628,
},
["Captain Health"] = {
179647,
},
["光束陷阱"] = {
179650,
},
["盲目衝鋒"] = {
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
["惡魔揮擊"] = {
179652,
},
["煉獄轟擊彈藥"] = {
179656,
180041,
},
["Disable ALL Mounts"] = {
179665,
},
["魔化之斧"] = {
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
["重裝上陣"] = {
179671,
179672,
},
["召回斧頭"] = {
179673,
179674,
179675,
184970,
},
["屏障效果"] = {
179676,
},
["地脈能量"] = {
179677,
},
["秘法匯流"] = {
179680,
179685,
},
["追蹤任務 - 鐵握港"] = {
179679,
179904,
},
["Egg Hatch Targeting Cover"] = {
179682,
},
["炸彈效果"] = {
179683,
},
["6.2 Tanaan - Launch Daily Max-Level Choice"] = {
179687,
179903,
},
["Event - AO - Test Explode"] = {
179689,
},
["取代徒手攻擊"] = {
179690,
},
["開始進攻塔南"] = {
179693,
},
["達庫爾之眼"] = {
179694,
},
["腐惡焰擊"] = {
179714,
179715,
179718,
},
["Summon NPCs - Lieutenant B"] = {
179716,
},
["放下炸彈"] = {
179725,
179732,
1223207,
},
["與迦羅娜潛行"] = {
179738,
},
["Conversation - Council Start"] = {
179739,
179784,
},
["取消滑翔翼"] = {
179740,
399677,
399679,
},
["真鐵裝甲"] = {
179742,
},
["跳向旗門"] = {
179748,
},
["Powerup Visual - Pitstop - Tallstrider Advanced"] = {
179749,
},
["像風一樣"] = {
179768,
355119,
},
["Invasion Prototype Visual"] = {
179769,
179770,
180449,
},
["Jump to Powerup（Get Target） - Fork, Long Wider"] = {
179771,
},
["Craig's Test Area Aura"] = {
179772,
},
["獲得祝福"] = {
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
["炸彈運輸機"] = {
179786,
},
["Miall Transfer"] = {
179791,
},
["Morketh Bladehowl Transfer"] = {
179797,
},
["燒毀屍體"] = {
179801,
},
["跳向參賽者"] = {
179804,
},
["電流絆索"] = {
179807,
396529,
396530,
396535,
396541,
396548,
},
["提里奧最初的招呼"] = {
179808,
},
["小石像鬼"] = {
179812,
},
["Cosmetic - Submerge Emerge"] = {
179813,
281455,
390806,
},
["Reverse Cast Dest"] = {
179814,
},
["追隨者：澤羅斯"] = {
179815,
},
["澤羅斯變形"] = {
179817,
},
["傳送到聖光之願會堂"] = {
179819,
},
["Mana Flare Aura"] = {
179820,
},
["尋找兇手"] = {
179821,
},
["雕像檢查"] = {
179824,
},
["派出幼龍"] = {
179825,
},
["德拉卡的協助"] = {
179828,
179829,
179855,
},
["小冥淵地獄火"] = {
180549,
},
["憤怒碎片"] = {
180639,
},
["苦難碎片"] = {
180640,
},
["欲望碎片"] = {
180641,
},
["誘惑之女"] = {
180552,
},
["臭腐"] = {
180554,
},
["海加爾幽光"] = {
180556,
},
["日刃微型防衛者"] = {
180559,
},
["混沌幼犬"] = {
180624,
},
["悲慘的僕從"] = {
180519,
},
["庫特"] = {
180666,
180667,
180668,
},
["召喚諾曼提司屍體"] = {
179842,
},
["召喚諾曼提司倖存者"] = {
179843,
},
["遭擊敗"] = {
179844,
},
["召喚衛兵"] = {
179845,
},
["獻祭之石"] = {
179849,
},
["卡德加救回了你"] = {
179851,
182266,
182694,
},
["解開鎖鏈"] = {
179852,
},
["Launch Wander Cloud Variable Dest（Water Surface）"] = {
179854,
},
["Skull Visual"] = {
179857,
},
["找到莉雅德倫女士"] = {
179859,
},
["不穩定的幻象"] = {
179860,
},
["生鏽的傀儡"] = {
179861,
},
["Sparkle Trail"] = {
179863,
179912,
},
["卡德加救回迦羅娜"] = {
179868,
},
["Darkmoon Gazer Passive"] = {
179874,
},
["拋棄水晶"] = {
179876,
},
["騎乘劫毀者"] = {
179877,
},
["Event - AO - Error Message - No tokens"] = {
179878,
},
["Powerup - Area Trigger - Start Arch, No Game Tokens"] = {
179879,
},
["拋環"] = {
179884,
},
["Whelpling De-Transform"] = {
179887,
},
["Event - AO - Spectators - Cheer"] = {
179893,
},
["Shadow Base"] = {
179906,
},
["炸藥引爆器"] = {
179921,
182629,
},
["拋擲水晶"] = {
179913,
179915,
179916,
},
["Cosmetic - 2H Melee Attack - With Impact"] = {
179918,
},
["太陽彈幕"] = {
179919,
179926,
},
["Cosmetic - 1H Melee Attack Unarmed（With Blocked Impact）"] = {
179927,
},
["Mana Collector Explosion"] = {
179935,
},
["Delirious Charge"] = {
179938,
},
["引路標誌"] = {
179944,
},
["Injured Soldier - Credit Aura"] = {
179943,
},
["療傷"] = {
179945,
189084,
230266,
326969,
330012,
},
["Injured Soldier - Kill Credit"] = {
179946,
},
["壓迫光環"] = {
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
["魔焰火盆"] = {
180848,
},
["抽取威力"] = {
179960,
},
["Cannon Exit Jump"] = {
179965,
},
["找到格里安‧斯托曼"] = {
179966,
},
["拿取瓶子"] = {
179968,
},
["Blacksmith Hammer Visual"] = {
179970,
},
["Darkmoon Cannon Fire Cosmetic"] = {
179972,
},
["點燃旌旗"] = {
179974,
378156,
},
["末日之觸"] = {
185062,
186872,
},
["蔑視光環"] = {
179986,
179987,
180789,
180790,
180798,
180946,
180952,
},
["惡意光環"] = {
179991,
179993,
180804,
180806,
180810,
},
["法力虹吸"] = {
194050,
194617,
},
["Conversation - Draka Near Bleeding Hollow"] = {
179998,
},
["凋零徽印"] = {
179999,
184985,
},
["會見莉雅德倫準備飛行"] = {
180001,
},
["迦羅娜很傷心"] = {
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
["迴盪之擊"] = {
180008,
182635,
343209,
},
["迦羅娜的低語"] = {
180009,
},
["Conversation - Tharguk Shouts Near Cannon"] = {
180010,
},
["卡德加帶你回家"] = {
180011,
},
["暗影之環"] = {
180012,
216725,
216728,
},
["Summon Victory Movie"] = {
180013,
},
["召喚魯那斯"] = {
180019,
180081,
},
["魯那斯守護者光環"] = {
180020,
},
["鑽擊"] = {
308341,
308342,
},
["先驅者之癒"] = {
180826,
181989,
},
["開始破碎海岸事件"] = {
180028,
},
["傳送保險庫"] = {
191484,
},
["集束炸彈背袋"] = {
180030,
},
["攜帶煉獄轟擊彈藥"] = {
180036,
},
["統御者之禦"] = {
187355,
},
["恐怖幻影"] = {
180042,
182533,
189608,
},
["在達拉然與大法師卡德加會面"] = {
180043,
},
["Conversation - Mutumba Attracts Player"] = {
180044,
},
["裝填港口火砲"] = {
180045,
},
["Conversation - Mutumba At Hub"] = {
180049,
},
["Summon Mutumba To Run To Hub"] = {
180051,
},
["達拉然動畫"] = {
180053,
},
["解鎖獎勵目標"] = {
180056,
},
["追隨者：迦羅娜‧半血"] = {
180057,
},
["熔燬水晶"] = {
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
["Infernal Spawn"] = {
180065,
180067,
219418,
219419,
219443,
219452,
239528,
239530,
},
["召喚魯那斯守護者"] = {
180066,
},
["Runas the Shamed: Senegos Conversation"] = {
180074,
},
["Tracking Quest - Temple of Sha'naar"] = {
180078,
182393,
},
["魔焰彈藥"] = {
180145,
180147,
180226,
180230,
180236,
},
["攜帶火砲彈藥"] = {
180084,
},
["放下彈藥"] = {
180085,
1241257,
},
["機械地精"] = {
180091,
},
["Drake Ride Conversation"] = {
180101,
},
["吸收法力"] = {
180104,
},
["Error Message Test"] = {
180105,
},
["召喚莫古的寶物"] = {
180107,
180108,
},
["召喚微型點唱機"] = {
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
["摧毀水晶塔"] = {
180113,
},
["召喚惡魔之塔"] = {
180114,
},
["炸裂能量"] = {
180116,
186880,
189198,
},
["邪惡能量"] = {
180117,
186881,
189199,
},
["Conversation - Draka at the Gates"] = {
180118,
},
["爆裂震擊"] = {
180119,
},
["Globule Trigger"] = {
180121,
},
["鮮血澎湃"] = {
443275,
461510,
461512,
461519,
},
["嗜命"] = {
180133,
180148,
185034,
185038,
},
["生成小鬼"] = {
180134,
182922,
212787,
},
["強化靈魂"] = {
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
1236996,
},
["Launch Kill Quest"] = {
180144,
},
["Questlog Cleanup"] = {
180151,
180152,
180196,
},
["正義顯彰"] = {
180157,
},
["Bouncy Hammer of Justice Target Spell"] = {
180158,
},
["微型點唱機音軌1"] = {
180162,
},
["微型點唱機音軌2"] = {
180165,
},
["微型點唱機音軌3"] = {
180169,
},
["膨脹"] = {
180171,
182139,
},
["符化"] = {
180172,
},
["波動"] = {
180173,
},
["Fel Machinations: Summon Demon Hunter - Night Elf Female"] = {
180174,
},
["Fel Machinations: Summon Demon Hunter - Blood Elf Male"] = {
180175,
},
["Fel Machinations: Summon Demon Hunter - Night Elf Male"] = {
180176,
},
["血之契印"] = {
180178,
180180,
182230,
182231,
182232,
182233,
182237,
183861,
262213,
445272,
},
["燃燒軍團入侵"] = {
180179,
184190,
187092,
216776,
217514,
218273,
218285,
218336,
218337,
227520,
227521,
232186,
233539,
240622,
384604,
384664,
1240253,
},
["烈焰之心"] = {
180182,
},
["Draw Power Trigger"] = {
180186,
},
["Haunted Effects"] = {
180188,
},
["死亡時沒入水中"] = {
180193,
},
["飛行點：部落 - 從沃爾瑪到鋼鐵前線 - JMC"] = {
180195,
},
["炸彈貨物"] = {
180197,
},
["Summon Senegos A"] = {
180208,
},
["Summon Senegos B"] = {
180209,
},
["恐怖惡魔束縛"] = {
180214,
},
["架好的古羅火砲"] = {
180222,
184171,
},
["魔能調和"] = {
180227,
},
["播放《Tinkertown》"] = {
180228,
},
["播放《Lament of the Highborne》"] = {
180229,
},
["播放《Night Song》"] = {
180233,
},
["播放《Gnomeregan》"] = {
180235,
},
["播放《Exodar》"] = {
180237,
},
["播放《Curse of the Worgen》"] = {
180239,
},
["播放《Way of the Monk》"] = {
180240,
},
["播放《Song of Liu Lang》"] = {
180241,
},
["播放《Angelic》"] = {
180242,
1296122,
1296123,
},
["魔化爆裂"] = {
184556,
184560,
186382,
217459,
217463,
217466,
217494,
217497,
217499,
226717,
239573,
241664,
241665,
241667,
241668,
241669,
241676,
1216839,
1253497,
},
["播放《Ghost》"] = {
180245,
1296125,
1296126,
},
["播放《Jungle》"] = {
180249,
},
["播放《Magic》"] = {
180250,
},
["播放《The Black Temple》"] = {
180253,
},
["法力收集器爆炸"] = {
180254,
},
["播放《Invincible》"] = {
180255,
},
["殲滅打擊"] = {
180256,
187170,
},
["傀儡是邪惡的"] = {
180257,
},
["傀儡是善良的"] = {
180258,
},
["播放《Bronze Jam》"] = {
180259,
},
["加速魔典"] = {
180265,
},
["紫氣波"] = {
180271,
180273,
180274,
180275,
180648,
180649,
180650,
180651,
},
["強力治療石"] = {
180272,
262031,
262080,
},
["Fuse Crystal Impact"] = {
180276,
},
["收集水晶"] = {
180277,
237240,
237241,
},
["召喚魔狼"] = {
180279,
},
["持續召喚：惡魔守衛"] = {
180286,
},
["持續召喚：小鬼"] = {
180287,
},
["持續召喚：魅魔"] = {
180288,
},
["持續召喚：狼"] = {
180289,
},
["拯救斯黛拉茍莎：魔化鎖鍊"] = {
180291,
},
["Agapanthus: Conversation"] = {
180292,
},
["撕成碎片"] = {
180293,
180294,
185450,
185451,
},
["塔南鎧木種子"] = {
180297,
},
["Summon Gaiju Pearl"] = {
180299,
},
["煉獄風暴"] = {
180300,
187592,
187593,
187594,
187595,
249855,
249856,
},
["橙氣波"] = {
180301,
180302,
180303,
180304,
180652,
180653,
180654,
180655,
},
["綠氣波"] = {
180305,
180306,
180307,
180308,
180656,
180657,
180658,
180659,
},
["投擲安祖之眼"] = {
180310,
},
["惡魔附身"] = {
238540,
238647,
284011,
291799,
426115,
},
["傳送至胃部"] = {
180315,
},
["傳送至胃部出口"] = {
180318,
},
["振奮狂哮"] = {
180319,
189535,
},
["Hyldsmeet Proto-Drake No Rider Peridoic"] = {
180320,
},
["牽引光束"] = {
180326,
},
["追隨者契約：哈里遜‧瓊斯"] = {
180332,
},
["召喚魔火小鬼"] = {
180333,
180334,
180339,
183286,
183287,
184294,
},
["召喚卡德加 - 釋放迦羅娜場景"] = {
180335,
},
["召喚黏液獸"] = {
180337,
180338,
180341,
},
["召喚惡魔欺詐者"] = {
180340,
},
["巨大珍珠"] = {
180342,
},
["Hold the Orb"] = {
180344,
},
["Fighting Shadow Garona [INTERNAL ONLY]"] = {
180346,
},
["召喚暗影迦羅娜"] = {
180347,
},
["Shadow Garona Timing Aura"] = {
180348,
},
["Victory Aura [INTERNAL ONLY]"] = {
180349,
},
["Player Detection"] = {
180350,
243546,
247354,
},
["召喚眼魔"] = {
180352,
},
["播放《Ironforge》"] = {
180357,
180363,
},
["播放預設的要塞音樂。"] = {
180360,
180694,
},
["追心飛刀"] = {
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
["惡魔灼燒"] = {
252457,
},
["強硬掃擊"] = {
180368,
180369,
180371,
201024,
204573,
},
["製造塞拉摩外袍"] = {
180373,
},
["恐懼之刃"] = {
233404,
},
["刺網陷阱！"] = {
180380,
},
["強力一擲"] = {
180384,
180386,
182183,
182194,
182209,
182389,
182390,
424235,
},
["Felguard Passive Damage Reduction"] = {
180390,
},
["魔焰之球"] = {
180391,
},
["播放《Karazhan Opera House》"] = {
180393,
},
["播放《The Argent Tournament》"] = {
180397,
},
["播放《Faerie Dragon》"] = {
180398,
},
["播放《Totems of the Grizzlemaw》"] = {
180400,
},
["播放《Mountains of Thunder》"] = {
180401,
},
["播放《Darkmoon Carousel》"] = {
180403,
},
["播放《Shalandis Isle》"] = {
180405,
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
["燃燒軍團入侵生成"] = {
180433,
216240,
216241,
220433,
231533,
},
["驅散符文"] = {
180434,
231761,
},
["靈魂削擊"] = {
180435,
},
["強化靈魂之井"] = {
180438,
},
["未使用的刺網陷阱"] = {
180454,
},
["刺網陷阱"] = {
180455,
180485,
182875,
},
["穢邪復生"] = {
180457,
226096,
321403,
},
["聯盟勇士"] = {
180458,
},
["召喚血塊"] = {
180459,
},
["猛擊地面"] = {
180461,
180464,
},
["焚燒卷軸"] = {
180462,
},
["Dimensional Anchor Cosmetic"] = {
180465,
},
["釋放幼龍"] = {
180466,
183245,
212748,
387051,
},
["Dancing Flames HD"] = {
180468,
},
["召喚代表"] = {
180471,
180475,
181561,
181562,
},
["Summon Representative"] = {
180476,
181560,
181613,
},
["live update test"] = {
180479,
},
["六邊形"] = {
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
["召喚BH導魔師"] = {
180494,
180495,
},
["召喚祈倫托法師"] = {
180496,
184950,
},
["追蹤任務 - 薩斯格爾"] = {
180499,
180501,
},
["召喚斯黛拉茍莎"] = {
180503,
180542,
180770,
},
["輕輕抱起"] = {
180515,
},
["Statue Check"] = {
180517,
},
["Summon Hawk（Holder of Giant Eyes）"] = {
180518,
},
["Cosmetic - Emote Eat Crystal - Pet"] = {
180520,
},
["腐化洗禮"] = {
180526,
},
["產生幼龍"] = {
180527,
},
["拋擲幼龍"] = {
180529,
180530,
180531,
},
["腐壞暗影"] = {
180568,
},
["召喚艾迦潘索斯"] = {
180535,
},
["Summon Agapanthus Follower A"] = {
180536,
},
["Summon Agapanthus Follower B"] = {
180537,
},
["鬼在睡覺"] = {
180538,
},
["變身為龍"] = {
180541,
},
["捉迷藏！"] = {
180543,
180544,
},
["魔化飛彈"] = {
180546,
},
["巨神海蛇寶寶"] = {
180548,
},
["Cosmetic - Infernal - Fall apart/Rebuild - Pet"] = {
180551,
},
["Cosmetic - Entice & Force Love Reaction - Pet"] = {
180553,
},
["臭彈"] = {
180555,
},
["Cosmetic - Grow a Tiny Tree - Pet"] = {
180557,
},
["阿格拉瑪的祝福"] = {
180558,
197103,
},
["Copy Damage from Yaeger 357 to 369"] = {
180562,
180567,
},
["Copy Damage from Yaeger 357 to 368"] = {
180566,
},
["Terrie's Awesome Bloodlust Test Spell"] = {
180574,
},
["天氣"] = {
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
["保鏢縮小裝置"] = {
180580,
181639,
181640,
181641,
181644,
181645,
181646,
},
["播放《Cold Mountain》"] = {
180581,
},
["放下書籍"] = {
180582,
180583,
180584,
180585,
180586,
180587,
180588,
},
["攜帶一冊文宣"] = {
180589,
},
["Sleeping Sleep - Battle Pet"] = {
180590,
},
["Freeze（no visual） - AWK"] = {
180591,
},
["躲藏"] = {
180592,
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
},
["Adored - Pet"] = {
180594,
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
["暴君壁壘"] = {
181692,
},
["_JKL Hat on a cat test"] = {
180615,
},
["播放《Orgrimmar》"] = {
180616,
},
["突破敵陣"] = {
180634,
},
["Enrage - Battle Pet"] = {
180643,
},
["緊握之拳"] = {
180644,
},
["發信機背包"] = {
180645,
224454,
},
["聚集暗影"] = {
180678,
1255749,
1261253,
},
["召喚雷諾之靈"] = {
180673,
},
["Push Week 3 Quests"] = {
180679,
232604,
},
["播放《War March》"] = {
180682,
},
["播放《Thunderbluff》"] = {
180683,
},
["播放《Mulgore Plains》"] = {
180685,
},
["播放《Undercity》"] = {
180687,
},
["播放《Zul'Gurub Voo Doo》"] = {
180689,
},
["播放《The Zandalari》"] = {
180691,
},
["播放《Silvermoon》"] = {
180692,
},
["播放《Rescue the Warchief》"] = {
180693,
},
["折磨糾纏"] = {
180695,
},
["Boss Health"] = {
180696,
},
["Whelpling Interact"] = {
180700,
},
["Broken Shore Screen Effects"] = {
180701,
},
["趕工令視覺效果"] = {
180704,
},
["摧毀燃燒軍團傳送門"] = {
180705,
243550,
},
["軍團之禍"] = {
180782,
},
["Intro Conversation 1"] = {
180708,
225430,
},
["正在復甦"] = {
180709,
180713,
},
["看不見的達拉然"] = {
180710,
},
["Jukebox Visual"] = {
180711,
},
["最後氣息"] = {
180712,
183991,
183993,
1266500,
},
["Jukebox Player Visual"] = {
180714,
},
["惡魔腐化"] = {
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
240087,
241424,
241429,
416206,
422562,
1214370,
},
["糾纏星湧術"] = {
180716,
},
["Item - Druid WoD PvP Balance 4P Bonus"] = {
180717,
},
["天界之怒"] = {
180719,
},
["開桶"] = {
180720,
},
["Item - Mage WoD PvP Frost 2P Bonus"] = {
180721,
180723,
},
["滑冰"] = {
327509,
327511,
},
["Progress Bar Check"] = {
180730,
},
["Energize Progress Bar"] = {
180732,
181044,
181050,
},
["解除靜電力場"] = {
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
310567,
},
["Item - Paladin WoD PvP Holy 4P Bonus"] = {
180766,
},
["斯黛拉苟莎"] = {
180768,
},
["召喚酒窖管理員伍達尼"] = {
180773,
},
["烈焰呼喚"] = {
251411,
251412,
251413,
338303,
1259712,
},
["伊露恩庭園"] = {
180786,
},
["製造貨物 - 貿易站"] = {
180787,
180788,
},
["傳送至要塞"] = {
180791,
188792,
},
["Moonlight Channel"] = {
180792,
},
["黑暗連結"] = {
180796,
246943,
246944,
246945,
307914,
},
["呼叫被遺忘者懼翼蝙蝠"] = {
180797,
185582,
},
["神諭者引導"] = {
180800,
},
["摧毀哨衛"] = {
180801,
},
["救贖之光"] = {
180803,
180807,
180811,
},
["召喚亞歷山卓斯‧莫格萊尼"] = {
180812,
337245,
},
["Push Week 1 Quests"] = {
180823,
},
["沉睡孢子"] = {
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
["火之卓越術"] = {
180841,
},
["風之卓越術"] = {
180842,
},
["水之卓越術"] = {
180843,
},
["召喚酸爆戈倫"] = {
180845,
180879,
},
["Death of the Eldest: Accept Conversation"] = {
180847,
},
["取得灰燼使者"] = {
180903,
181257,
182354,
199827,
},
["偵察文件：麥奈洛克"] = {
180852,
},
["地獄火突襲戰"] = {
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
["充滿電的發信機背包"] = {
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
["魔化之沼"] = {
180863,
184067,
184991,
185011,
189106,
244415,
},
["找魯那斯討論法力"] = {
180865,
},
["大地猛擊"] = {
180868,
394765,
394770,
460102,
},
["強化召喚儀式"] = {
180873,
},
["前線運兵車"] = {
180874,
},
["鎖鍊束縛"] = {
180880,
},
["鋼鐵躍擊"] = {
180885,
180888,
180889,
},
["魔化彈幕"] = {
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
["潮池噴濺狀態"] = {
180895,
},
["多頭蛇頭生成"] = {
180897,
180898,
},
["Remove Shadow of Death Aura"] = {
180901,
},
["Summon Demon - Quest Razing Your Rivals"] = {
180907,
},
["復甦幽光"] = {
180910,
},
["Summon Demon - Quest Captured Imp"] = {
180911,
},
["塔南之潮事件：召喚瑞薩德"] = {
180912,
},
["燃燒的天空"] = {
180914,
189062,
193243,
385151,
},
["納斯雷茲姆的意志"] = {
180915,
},
["飛到破碎海岸"] = {
180919,
193478,
197878,
197881,
216520,
},
["為亞歷山卓斯‧莫格萊尼復仇"] = {
180920,
},
["擊敗四騎士"] = {
180921,
},
["擊敗亞歷山卓斯‧莫格萊尼"] = {
180922,
180978,
},
["召喚聖騎士"] = {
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
["力量道具：伊斯卡的暗影寶典"] = {
180929,
},
["喚醒德魯伊"] = {
180935,
},
["惡魔知識聖契"] = {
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
["扭曲心智"] = {
307785,
},
["Tanaan Wave Event: Summon Scene 2"] = {
180957,
},
["塔南之潮事件：場景"] = {
180958,
},
["生命力提高"] = {
223762,
},
["力量提升"] = {
324397,
324398,
324402,
324403,
324581,
334634,
},
["肩上小惡魔"] = {
180975,
180985,
181013,
239343,
239353,
},
["飛到聖光之願會堂"] = {
180977,
},
["認可"] = {
180982,
},
["指揮桌"] = {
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
["聖光照耀"] = {
180984,
},
["互動"] = {
180999,
189245,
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
293048,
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
385007,
403481,
415507,
427128,
472730,
1237846,
1266542,
1283769,
1286786,
1291362,
1299976,
1302807,
1303512,
1304695,
1306065,
1307221,
1308638,
1308727,
1309172,
1310149,
},
["召喚血騎士"] = {
181006,
185876,
186057,
186080,
186252,
},
["驅散石化"] = {
181007,
},
["追隨者：麥斯威爾‧泰羅索斯"] = {
181009,
},
["召喚艾絲拉瑟"] = {
181010,
},
["Pillars of Creation Introduction"] = {
181011,
},
["Shoulder Demon - Clean-Up"] = {
181015,
239354,
},
["召喚創世之石"] = {
181019,
181021,
181022,
181023,
181024,
181025,
181026,
181027,
},
["召喚夏拉贊"] = {
181029,
},
["召喚提里奧‧弗丁"] = {
181032,
},
["Ping Daglop 1"] = {
181035,
},
["Ping Daglop 2"] = {
181036,
},
["Ping Daglop 3"] = {
181037,
},
["Ping Daglop 4"] = {
181038,
},
["Charge Prototype"] = {
181051,
},
["裂隙連結"] = {
181054,
},
["地脈轉移"] = {
181055,
},
["地脈魔法"] = {
181056,
},
["地脈裂隙"] = {
181057,
},
["匿蹤影劫者視覺效果"] = {
181064,
},
["看見影劫者"] = {
181065,
181066,
},
["吸取"] = {
187340,
202706,
202707,
202716,
202717,
215749,
222488,
247785,
248941,
266173,
267237,
314021,
325737,
326079,
326971,
326975,
329085,
333584,
336181,
336193,
337276,
337371,
339460,
360930,
469376,
1231833,
1244330,
},
["沈睡者之穴"] = {
181069,
},
["瑞薩德的爆炸性混合物"] = {
181070,
},
["遠古諸王防禦"] = {
181074,
},
["召喚蔻妲"] = {
181076,
},
["吸取血月"] = {
181077,
},
["熾焰火池"] = {
181080,
},
["邪惡之池"] = {
181081,
},
["血月生命力"] = {
181087,
},
["Encounter Event"] = {
181089,
},
["血月首領生命力"] = {
181097,
},
["追蹤任務 - 可拉納克廢墟"] = {
181101,
181117,
},
["Encounter Spawn"] = {
181113,
},
["傳導震波衝擊"] = {
186762,
},
["末日尖刺"] = {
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
["相位閃現"] = {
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
["虹彩魔力"] = {
181140,
},
["召喚法爾班克斯"] = {
181142,
},
["Grappling Hook"] = {
181145,
181168,
181174,
467403,
},
["腐惡陷阱"] = {
181152,
239663,
},
["Trailing the Tidestone: Citizen A Conversation"] = {
181164,
},
["Gogg'nathog Spawn In Visual"] = {
181169,
},
["動盪沙塵"] = {
181177,
},
["Fleshsear Spawn In Visual"] = {
181181,
},
["Fleshsear Spawn in Finished"] = {
181182,
},
["沙塵噴濺"] = {
181183,
},
["Fel Streak Targeting Periodic Trigger"] = {
181184,
},
["魔化焦痕目標"] = {
181185,
183420,
},
["Annihilon Spawn In Visual"] = {
181186,
},
["Bear Test"] = {
181187,
},
["Bear Test 2"] = {
181189,
},
["Retake Faronaar: Legion Portal Explosion"] = {
181199,
},
["黑暗占卜者"] = {
181207,
},
["清除殘渣"] = {
181209,
},
["Grappling Hook Line"] = {
181211,
},
["飛行點：雄獅堡到阿克塔崗哨"] = {
181216,
},
["艾蘇納傳送門"] = {
181218,
241132,
296901,
},
["飛行點：沃爾瑪到阿克塔崗哨"] = {
181225,
},
["Trailing the Tidestone: Farondis Arrives Conversation"] = {
181247,
},
["Nar'thalas Has Fallen: Farondis' Torment Conversation"] = {
181248,
},
["魔化小鬼爆破"] = {
229054,
},
["獸穴幽光"] = {
181258,
181259,
},
["TARGETING - Has Soul Link Aura"] = {
181262,
},
["製造知識之石"] = {
181271,
},
["瑞薩德生成"] = {
181272,
181279,
},
["Percy Spawn"] = {
181273,
181278,
},
["魔化之怒"] = {
1235034,
1235049,
},
["炸開車廂"] = {
181287,
183148,
},
["召喚阿利歐克1"] = {
181289,
},
["虛空法陣"] = {
181290,
},
["The Master's Promontory: Falling Catcher Area Trigger"] = {
181291,
},
["魔化奔湧"] = {
181292,
},
["強力魔化奔湧"] = {
181293,
},
["強力爆炸符文"] = {
181297,
187658,
},
["抓握之手"] = {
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
["拖曳之手"] = {
181300,
},
["Hearthstone Flavor"] = {
181304,
},
["炸裂爆發"] = {
256101,
256105,
},
["邪惡碎擊"] = {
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
["正義之力"] = {
181911,
},
["Yesterday's Worlds: Illidan Stormrage's Guardian Aura"] = {
181329,
},
["Yesterday's Worlds: Summon Illidan Stormrage"] = {
181330,
},
["召喚老油"] = {
181332,
181333,
181334,
},
["召喚阿利歐克2"] = {
181336,
},
["召喚腐化滲液"] = {
181342,
},
["星穹投影"] = {
181343,
},
["Test - Clear Spirit Targeting Aura"] = {
181344,
},
["割裂揮擊"] = {
181346,
288516,
308938,
311748,
},
["飢餓噬咬"] = {
181348,
},
["血之谷的陷阱！"] = {
181350,
},
["旋刃連擊"] = {
181354,
},
["旋刃戳刺"] = {
181358,
183377,
},
["狂烈反應"] = {
181365,
181370,
181371,
},
["尋獲筆記"] = {
181373,
},
["尋獲遺跡"] = {
181376,
},
["尋獲聖壇"] = {
181377,
},
["基爾加丹障蔽"] = {
181381,
181754,
},
["聖光顯形"] = {
181382,
181707,
},
["尋獲秘典"] = {
181384,
},
["夾腳"] = {
181386,
},
["地脈灌注"] = {
181392,
},
["撒鹽"] = {
181393,
},
["大領主的呼喚"] = {
181395,
},
["潮石之怒"] = {
197936,
},
["Head of the Snake: Farondis Finale Conversation"] = {
181404,
},
["特強光潔精華劑"] = {
181415,
},
["特強鋼鑄精華劑"] = {
181416,
},
["特強真鋼精華劑"] = {
181417,
},
["特強咒織精華劑"] = {
181418,
},
["特強塔岩增幅器"] = {
181419,
},
["特強武器水晶"] = {
181420,
},
["特強蠱惑塔羅牌"] = {
181421,
},
["瞄準鏡精確微調器"] = {
181422,
},
["奧格索普的八面鏡"] = {
181423,
},
["受到傷害"] = {
181432,
},
["魔化地獄風暴"] = {
181434,
181563,
},
["橫掃斬擊"] = {
181437,
181548,
181549,
181550,
181554,
181890,
197002,
208582,
},
["阿利歐克在這裡！"] = {
181440,
181441,
},
["月能風暴"] = {
181448,
1253732,
},
["Darkmoon Tonk Achievement Spell"] = {
181451,
},
["靈魂三叉戟"] = {
181454,
},
["移除三叉戟"] = {
181456,
210231,
},
["Vision of Azshara Despawn"] = {
181460,
},
["空穴"] = {
181461,
189009,
189964,
247415,
247416,
247417,
416154,
416157,
},
["魔化揮擊"] = {
181462,
238618,
},
["恐怖的哀號"] = {
455012,
},
["Kill Credit: Spoke with BH Ghost Chief"] = {
181472,
},
["核心外露"] = {
181477,
219102,
366514,
366556,
366608,
366609,
},
["召喚瑪法里恩"] = {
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
["Cenarius' Plight: Conversation"] = {
181485,
},
["Conversation - Reshad Note"] = {
181487,
187297,
},
["Trigger Convo - Reshad Shrine"] = {
181489,
},
["Rolling With the Tidestone: Conversation"] = {
181490,
},
["眼球再造術"] = {
181493,
},
["Grappling Gun Button"] = {
181497,
},
["毀滅種子"] = {
1259838,
},
["暗意漸生"] = {
231817,
247915,
},
["狂怒進擊"] = {
181516,
},
["追隨者：風濤"] = {
181526,
},
["違抗死亡"] = {
181528,
187034,
},
["鋸齒刀刃"] = {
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
["卡德加簡介對話"] = {
181544,
},
["混沌之盾"] = {
181545,
},
["Stage 3 Port"] = {
181546,
224997,
},
["煞化"] = {
181552,
},
["被綁起來"] = {
181555,
214139,
248932,
250699,
254963,
268975,
284671,
305504,
429628,
1226278,
1239006,
1249333,
},
["召喚女皇"] = {
181556,
},
["召喚被孢子感染的哥布林"] = {
181558,
},
["薩格拉斯的凝視"] = {
181559,
233457,
},
["Create Shipment - Mage Tower"] = {
181564,
181565,
181677,
},
["拖曳船錨"] = {
181573,
},
["低沉怒吼"] = {
181582,
},
["移除玩家的死亡階段"] = {
181595,
},
["內心的惡靈"] = {
242951,
272176,
272178,
272182,
},
["聖光活力"] = {
181618,
181619,
181620,
},
["守法治癒"] = {
181621,
181622,
181623,
},
["轉化：術法之火轉術法之土"] = {
181625,
},
["轉化：術法之火轉術法之風"] = {
181627,
},
["轉化：術法之火轉術法之水"] = {
181628,
},
["轉化：術法之水轉術法之土"] = {
181629,
},
["轉化：術法之水轉術法之風"] = {
181630,
},
["轉化：術法之土轉術法之風"] = {
181631,
},
["轉化：術法之土轉術法之火"] = {
181632,
},
["轉化：術法之風轉術法之火"] = {
181633,
},
["轉化：術法之水轉術法之火"] = {
181634,
},
["轉化：術法之土轉術法之水"] = {
181635,
},
["轉化：術法之風轉術法之水"] = {
181636,
},
["轉化：術法之風轉術法之土"] = {
181637,
},
["風之石"] = {
181647,
},
["大地之石"] = {
181648,
},
["水之石"] = {
181649,
},
["火之石"] = {
181650,
},
["生成幻影流亡者"] = {
181660,
},
["Pydarter - Costume Scale"] = {
181661,
},
["Conversation - BH Chief Ghost On Enter"] = {
181664,
},
["魔襲"] = {
181670,
181674,
181675,
},
["基爾羅格的幻象"] = {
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
["召喚斥候"] = {
181686,
183448,
205485,
205487,
248474,
},
["Ladder Teleport"] = {
181687,
244451,
},
["Kill Credit and Cleanup - Ally"] = {
181691,
},
["熾熱殘渣"] = {
181694,
191452,
},
["邪惡殘渣"] = {
181695,
191451,
},
["甦醒儀式"] = {
181703,
181850,
1289683,
1295124,
},
["拯救幼龍"] = {
181704,
},
["科瓦迪爾偽裝"] = {
181705,
},
["黑爾雅之視"] = {
181709,
},
["Event - Ariok To Guard Eye Cave"] = {
181713,
},
["解鎖要塞點唱機"] = {
181715,
},
["取消阿利歐克保鏢"] = {
181716,
},
["召喚阿利歐克4"] = {
181727,
},
["冒煙"] = {
181734,
305788,
436634,
},
["魔尋之焰"] = {
181735,
181736,
434404,
438973,
},
["Item - Monk WoD PvP Windwalker 4P Bonus"] = {
181742,
},
["雪怒之韌"] = {
181744,
},
["古爾丹之杯"] = {
181745,
181761,
181763,
},
["事件 - 阿利歐克看著儀式地點"] = {
181755,
},
["拯救夜刃豹寶寶"] = {
181756,
},
["召喚魔化血塊"] = {
181757,
},
["惡魔足跡"] = {
181760,
},
["自拍相機"] = {
286166,
},
["素描濾鏡"] = {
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
["黑白濾鏡"] = {
181773,
},
["《Ghost》樂曲戰利品"] = {
181774,
},
["取消自拍相機"] = {
181775,
257752,
262340,
385092,
1231661,
},
["Angry Spirit Visual"] = {
181776,
},
["靈魂濾鏡"] = {
181779,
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
["Transform - Worthy Warrior"] = {
181794,
},
["Retake Faronaar: Lord Perdition's Cosmetic Aura"] = {
181795,
},
["Azsuna Finale Cinematic"] = {
181797,
181798,
},
["回應"] = {
181800,
},
["幻魅晦光"] = {
181823,
},
["魔化導體"] = {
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
["來張自拍"] = {
181842,
257754,
262332,
1231358,
},
["召喚蒼翼藍龍"] = {
181843,
},
["Generic - Aura Blue Tall （Large）"] = {
181846,
},
["摧毀武裝"] = {
181858,
181859,
},
["《Totems of the Grizzlemaw》樂曲戰利品"] = {
181866,
},
["吞噬能量"] = {
186575,
186577,
273628,
},
["幻象：神聖之能"] = {
181870,
},
["_JKL Transform Suppression Test"] = {
181872,
},
["暗影脫離"] = {
181873,
},
["和艾拉蕾雅交談"] = {
181877,
},
["瑞薩德離開"] = {
181882,
},
["Mounted Gronn Cannons - Disabled"] = {
181891,
},
["魔化炸彈轟炸"] = {
181892,
181894,
},
["Never Use This Aura"] = {
181895,
},
["黑暗審問"] = {
181899,
181901,
181902,
181903,
},
["地脈傳送門"] = {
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
["General Trigger 1 to DPS Add"] = {
181916,
},
["General Trigger 1 to Healer Add"] = {
181919,
},
["General Trigger 1 to Tank Add"] = {
181920,
},
["地面階段"] = {
181923,
},
["Stage 3 Scene"] = {
181926,
224998,
},
["燃料污漬"] = {
181931,
181932,
185283,
},
["神聖聖所"] = {
181933,
181944,
},
["靈魂消耗引導"] = {
181946,
},
["強化魔化地獄風暴"] = {
181951,
},
["守護者之警戒"] = {
181950,
},
["幻魅之風"] = {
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
["黑暗復甦"] = {
331605,
331607,
},
["封存裝置"] = {
181970,
182151,
},
["摧毀膿液"] = {
181971,
181972,
},
["靈魂饗宴"] = {
185274,
188663,
188920,
197083,
201468,
205311,
207697,
218280,
444072,
444842,
449706,
450752,
},
["移除靈魂能量"] = {
181976,
},
["Tower Destroyed 1"] = {
181978,
218618,
224901,
224902,
},
["Finale Ship VFX"] = {
181979,
},
["裝滿"] = {
181981,
},
["黑暗屍骸"] = {
181982,
},
["在競技場中"] = {
181983,
203793,
340413,
},
["無盡懲戒"] = {
181984,
182034,
182035,
},
["無盡守護"] = {
181986,
},
["歐菈娜事件完成"] = {
181993,
},
["GJC"] = {
181995,
},
["開始任務：新貨到"] = {
181996,
182175,
},
["易爆火焰彈"] = {
182010,
182534,
},
["提高生命力上限"] = {
182012,
},
["跳向池子"] = {
182013,
},
["Dummy Interact（Kick）"] = {
182014,
},
["Eye of Anzu Hidden Movement force canceling aura"] = {
182016,
},
["Phantasmal Winds cleanup"] = {
182019,
},
["裝填中"] = {
182021,
287799,
287860,
},
["召喚漂泊的統領"] = {
182023,
},
["Despawn Scout"] = {
182029,
},
["Force Clear Advert"] = {
182036,
},
["召喚賽諾苟斯"] = {
182037,
},
["粉碎防禦"] = {
182038,
209574,
209706,
248580,
248625,
266238,
321312,
427360,
},
["強化魔尋之焰"] = {
182336,
},
["摧毀束縛"] = {
182046,
193480,
193637,
},
["魔火風暴"] = {
182050,
182053,
},
["Ashbringer - Jailer - Floating Flavor Scene"] = {
182061,
},
["Warm Up Azsuna Finale"] = {
182064,
},
["墜落猛擊"] = {
182348,
},
["強化暗影之力"] = {
182086,
},
["Ride Dragon Cast"] = {
182101,
},
["Task 85743"] = {
182102,
182103,
},
["取得能量"] = {
182114,
185538,
193245,
200086,
201444,
223304,
},
["惡魔狂亂"] = {
182118,
217975,
254293,
417641,
423576,
},
["水晶爆炸"] = {
182124,
},
["聚魔感染水晶"] = {
182126,
},
["膽汁噴吐"] = {
182134,
},
["充水"] = {
182144,
},
["污穢之雲"] = {
182147,
},
["魔化之爪"] = {
239931,
239932,
245509,
},
["Conversation - Eredar and Teron on Enter"] = {
182163,
},
["場景：擊敗泰朗"] = {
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
["瑪諾洛斯之血"] = {
182168,
420083,
},
["魔化戰輪"] = {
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
["偷長靴"] = {
182177,
},
["瞬移步"] = {
182184,
},
["瞬移砍劈"] = {
182185,
},
["Conversation - Gorefiend Defeated"] = {
182186,
},
["惡魔幼狼"] = {
182188,
},
["Cancel Gorefiend Scene"] = {
182190,
},
["Please Recycle!"] = {
182201,
},
["Demon Portal Visual"] = {
182206,
},
["魔化之躍"] = {
182207,
182208,
},
["被雷射命中"] = {
182211,
},
["Rally Prevention Aura"] = {
182213,
},
["泰朗出來了！"] = {
182214,
},
["Test Grid"] = {
182215,
},
["阻斷疾風"] = {
182219,
},
["沃爾瑪傳送門"] = {
182220,
},
["Spawn Gul'dan Visual"] = {
182221,
},
["Scene: Fel Cannon Explodes - Fel Cannon"] = {
182222,
},
["場景：惡魔火砲爆炸"] = {
182223,
},
["Gul'dan Spire Cosmetic Channel Visual"] = {
182224,
},
["雄獅堡傳送門"] = {
182228,
},
["Please Recycle"] = {
182229,
},
["強化聖禦"] = {
182238,
182239,
182240,
},
["傳頌聖光"] = {
182241,
182242,
182243,
182479,
200294,
},
["驅逐暗影"] = {
182245,
182246,
182247,
203373,
223643,
243618,
317359,
},
["聖劍之觸"] = {
182248,
183306,
},
["破咒者"] = {
182249,
},
["憤怒使者"] = {
182250,
338904,
338913,
},
["聲討不義（通常能用）"] = {
182251,
},
["啟動傳送門"] = {
182252,
182253,
182256,
182260,
182261,
230119,
253909,
315118,
315119,
318094,
318095,
318096,
318097,
318098,
401144,
472482,
472486,
},
["Tracking Quest - W1 - Start Demon Attack"] = {
182254,
},
["Zap Mannoroth Visual"] = {
182258,
182259,
186648,
},
["第三階段變形"] = {
182263,
},
["P3 Transform"] = {
182264,
},
["Rocket Cheat Detection"] = {
182265,
},
["解散迦羅娜"] = {
182267,
},
["清理漁獲"] = {
182268,
},
["Quest Abandon Cleanup"] = {
182269,
},
["Scene Cancelled"] = {
182270,
},
["力量色彩"] = {
182274,
325856,
},
["深層睡眠 - 巨神海蛇寶寶"] = {
182277,
},
["Power Released On Contact"] = {
182282,
},
["Kill Credit: Destroyed Mortar"] = {
182283,
},
["深淵魚人"] = {
241420,
},
["魔化破甲"] = {
182285,
188909,
},
["扛起木板"] = {
182286,
182301,
262418,
},
["Morgan Test 5"] = {
182288,
},
["深淵潰擊"] = {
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
["Big Fel Explosion"] = {
182291,
189069,
},
["刃怒"] = {
182294,
182296,
182505,
182507,
},
["Grapple Ready"] = {
182299,
182300,
182602,
182637,
182638,
182655,
215262,
},
["Item - Rogue WoD PvP Combat 4P Bonus"] = {
182303,
},
["帶著瘟疫桶"] = {
182305,
327657,
},
["Rated PvP Transform Suppression"] = {
182306,
},
["與風對抗"] = {
182308,
},
["地獄火射擊彈藥"] = {
182309,
183919,
183947,
183955,
183957,
229997,
233881,
233952,
},
["解開"] = {
182313,
275240,
1266024,
},
["貪噬突擊"] = {
182314,
182315,
},
["黑暗儀式"] = {
182316,
253240,
308579,
309511,
309537,
309582,
1269285,
},
["6.2 - Tanaan Invasion - Boat Scene - Teleport Units"] = {
182317,
},
["伊芮爾的協助"] = {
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
["幻魅之傷"] = {
182323,
182324,
},
["Chains of Despair Self Aura C"] = {
182326,
},
["惡魔存在"] = {
182335,
200382,
},
["Tracking Quest - The Fel Forge"] = {
182339,
182340,
},
["尖刺甲殼"] = {
182341,
195103,
219171,
256339,
256340,
298909,
298938,
},
["燃焰短笛"] = {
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
["Area Trigger Dialog"] = {
182363,
182474,
182481,
182501,
},
["Apply Aura: Trapped Soul"] = {
182364,
},
["魔炎"] = {
215311,
},
["召喚奈艾麗跑至中心"] = {
182368,
},
["Conversation - Naielle Attracts Player"] = {
182371,
},
["Conversation - Naielle At Hub"] = {
182374,
},
["Cancel Aura: Trapped Soul"] = {
182376,
},
["Summon Nightmane - 1"] = {
182377,
},
["召喚歐德林"] = {
182378,
},
["召喚艾拉蕾雅"] = {
182379,
},
["Force Cast: Summon"] = {
182385,
},
["Taxi: A - From Lion's Watch to Iron Front - JMC"] = {
182388,
},
["Nathanos Leaves Island"] = {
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
["Nathanos Arrives on Beach"] = {
182426,
},
["Training Gear Area Trigger"] = {
182432,
},
["Beam to Portal"] = {
182435,
},
["Arganoth Combat Conversation"] = {
182441,
},
["弗克所持有"] = {
182460,
},
["瘟疫之箭"] = {
182465,
182466,
},
["要塞傳送門"] = {
182464,
},
["靈魂之箭"] = {
182498,
},
["爪鉤處"] = {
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
441183,
},
["Summon Oldrin（Moonrise Cavern）"] = {
182482,
},
["緩慢的血塊"] = {
182500,
},
["PH Elevator Ride Down"] = {
182502,
},
["PH Elevator Ride Up"] = {
182503,
},
["燃燒軍團的呼喚"] = {
182510,
182511,
},
["搶鏡頭"] = {
182563,
290843,
},
["扭曲折磨"] = {
182513,
},
["Call of the Highlord（NYI）"] = {
182514,
},
["熊鴉偽裝"] = {
182517,
},
["閃焰之火"] = {
427319,
},
["召喚莉雅德倫女士"] = {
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
["尖刺鎖鏈"] = {
182529,
},
["Digest Warning Aura"] = {
182530,
},
["黑暗妄想"] = {
182535,
},
["召喚伯洛德瓦勒"] = {
182539,
185878,
186060,
186077,
186250,
},
["召喚血怒"] = {
182540,
185879,
186062,
186079,
186251,
},
["召喚克萊倫"] = {
182541,
},
["Gul'dan Corruption Beam"] = {
182542,
},
["召喚梅拉爾"] = {
182543,
},
["腐化傷口"] = {
182544,
},
["Jump to current Target"] = {
182558,
237347,
},
["悲慘嚎叫"] = {
182561,
},
["簡介對話"] = {
182564,
223950,
},
["翻騰捲雲"] = {
182571,
182579,
},
["惡魔元素屏障"] = {
182573,
},
["清醒牢籠"] = {
182578,
182581,
},
["惡魔焚化"] = {
182582,
182588,
182595,
184630,
184839,
230333,
},
["黛特賽爾船長離開"] = {
182584,
},
["Maintain Summon: Drifting Jarl"] = {
182587,
},
["凝視焚化"] = {
182589,
},
["騎兵泥土步道"] = {
182590,
270973,
},
["簽署合約"] = {
182592,
182593,
},
["召喚暗巡者"] = {
184417,
},
["召喚日行者"] = {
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
["Grapple Point Marker"] = {
182605,
182634,
182636,
},
["AOE Dummy"] = {
182607,
182610,
190005,
},
["Grapple Marker"] = {
182612,
},
["屍塚魔像週期性"] = {
182625,
182626,
},
["塞納里奧的協助"] = {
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
["Game Object Despawn Periodic"] = {
182641,
},
["黑暗天命"] = {
182644,
182659,
182664,
},
["Arganoth Death Conversation"] = {
182647,
},
["Summon Ships Visual"] = {
182662,
},
["吐沫狂怒"] = {
182666,
228174,
278143,
},
["Game Object Despawn Effect"] = {
182669,
402892,
},
["勢不可擋"] = {
182670,
335522,
352471,
371791,
371890,
1280658,
},
["Conversation - Flightmaster Shouts At Player"] = {
182676,
},
["怪酒"] = {
182681,
},
["煉獄火之核"] = {
182692,
188989,
},
["Feather Cheat Detection"] = {
182695,
},
["傳送門封閉者存在"] = {
182696,
},
["Setup Portal Closer Area Trigger"] = {
182697,
},
["破壞傳送門"] = {
182698,
183102,
200598,
212839,
218184,
220176,
233993,
245882,
247315,
},
["魚腥打擊"] = {
182701,
},
["灌注死亡"] = {
189736,
},
["場景：古爾丹偷竊密碼"] = {
182715,
},
["Scene: Gul'dan Steals Cipher - Gul'dan"] = {
182716,
},
["Omnibus Phantasma"] = {
182718,
},
["Grapple Land"] = {
182719,
218238,
347374,
},
["發射爪鉤"] = {
182725,
184306,
187766,
},
["我是鉤子"] = {
182727,
},
["鮪魚肚撞擊"] = {
182728,
},
["Gul'dan Fire Channeling"] = {
182729,
},
["盤繞的繩索"] = {
182730,
226390,
},
["原始衝鋒"] = {
182732,
},
["原始暈擊"] = {
182733,
},
["拉緊繩索"] = {
182737,
226396,
},
["場景：古爾丹緊接著賽洛庫被殺"] = {
182738,
},
["怨恨"] = {
382428,
384979,
384980,
384981,
388550,
},
["保護"] = {
182740,
354801,
361836,
},
["原始揮擊"] = {
182741,
},
["Summoning Visual"] = {
182742,
},
["用爪鉤抓住碉堡"] = {
182745,
},
["我是一綑繩索"] = {
182746,
},
["攀著繩索落地"] = {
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
["護送羅亞克"] = {
182755,
189973,
},
["啟迪"] = {
414378,
},
["Tell Roark to Despawn"] = {
182757,
},
["Rampant Mandragora Area Trigger"] = {
182761,
},
["場景：古爾丹終章"] = {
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
["重武裝"] = {
182773,
},
["烏瑞恩先鋒"] = {
182775,
},
["失去蒸氣"] = {
182777,
182779,
},
["妄想"] = {
182778,
208332,
233291,
290021,
316504,
316543,
316544,
316545,
316546,
316550,
316878,
317293,
317294,
318439,
318440,
318441,
318442,
318443,
318444,
318445,
320346,
320349,
320351,
320352,
320353,
320354,
320355,
320356,
320357,
341781,
341795,
341807,
343427,
343428,
343431,
361284,
},
["Elune's Kiss Area Trigger"] = {
182781,
},
["枯竭的煉獄火"] = {
182784,
},
["羅亞克的繩子"] = {
182785,
},
["Ping Roark: Use the Grapple"] = {
182786,
},
["原始咆哮"] = {
182789,
305894,
355417,
355418,
},
["召喚羅亞克的受害者"] = {
182790,
},
["Judgement Credit"] = {
182792,
182793,
182796,
},
["原始割碎"] = {
182795,
},
["傳送到山上"] = {
182799,
182800,
},
["虛空之門"] = {
182802,
},
["Interrupt Credit"] = {
182803,
182804,
182805,
},
["腐屍蟲群"] = {
189559,
189562,
204902,
217097,
222155,
233175,
233176,
249229,
},
["RESUE_182816"] = {
182816,
},
["Oakleaf Area Trigger"] = {
182818,
},
["Oakleaf Cleansing Beam"] = {
182821,
},
["轉化煉獄火之核"] = {
182825,
},
["Tayla's Rescue Trigger"] = {
182827,
},
["Snap Shut"] = {
182829,
},
["放下蛋"] = {
182834,
1298273,
1298282,
1306390,
1312181,
1312195,
},
["汲取能量"] = {
240497,
250497,
252042,
261351,
261356,
261357,
261358,
307014,
310016,
371449,
371540,
},
["石血飛撲"] = {
182836,
},
["石血噴泉"] = {
182844,
},
["召喚布林比：維持召喚"] = {
182850,
},
["召喚薩特墮落者"] = {
182851,
},
["不穩定的煉獄火僕從"] = {
182852,
},
["召喚海狸"] = {
182858,
374884,
},
["Kill Credit: Brimbil's Journey"] = {
182859,
},
["追隨者：歐朗諾克‧碎心"] = {
182864,
},
["疾風衝刺"] = {
182869,
},
["林地祝福"] = {
182870,
},
["啟動獎勵目標"] = {
182873,
192414,
220051,
220065,
},
["毀滅之火鎖定"] = {
182879,
},
["Portal Kill Credit"] = {
182881,
},
["彈指"] = {
182885,
},
["聖物灌注"] = {
182886,
},
["惡性糾纏"] = {
182925,
},
["Launch Docks Bonus Objective - Alliance"] = {
182902,
},
["噴灑夢魘"] = {
182906,
},
["知識聖契"] = {
182910,
},
["白銀之手大領主"] = {
182913,
},
["Illusory Cosmetic Effect"] = {
182919,
},
["騎乘維瑟"] = {
182921,
209076,
215846,
232855,
},
["Illusory Spawn"] = {
182923,
182927,
184413,
},
["照亮聯盟地圖"] = {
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
["召喚阿利歐克3"] = {
182942,
},
["惡魔鋼臂甲"] = {
235159,
},
["惡魔鋼護腰"] = {
235160,
},
["惡魔鋼肩鎧"] = {
235161,
},
["惡魔鋼護脛"] = {
235162,
},
["惡魔鋼頭盔"] = {
235163,
},
["惡魔鋼護手"] = {
235164,
},
["惡魔鋼長靴"] = {
235165,
},
["惡魔鋼胸甲"] = {
235166,
},
["召喚暗影幻象"] = {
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
["_JKL Shadowy Red"] = {
182955,
},
["_JKL Shadowy Blue"] = {
182956,
},
["Ride Dragon Precast"] = {
182961,
},
["脈石蹄甲"] = {
233044,
},
["Attacker Grapple Area Trigger"] = {
182995,
},
["捶地碎擊"] = {
183001,
472896,
},
["魔化之刃"] = {
183016,
183019,
183210,
183370,
183641,
183643,
187015,
},
["水冷"] = {
183018,
},
["驅逐靈魂"] = {
183022,
183023,
},
["撕裂鞭笞"] = {
183025,
},
["魔化驅逐"] = {
183050,
184241,
},
["感應弱點"] = {
183052,
},
["場景：歐朗諾克和盟友在避難所內"] = {
183053,
},
["Scene: Oronok and Allies Inside Refuge - Oronok"] = {
183055,
},
["Event - Cipher Collected"] = {
183056,
},
["地精飛行器"] = {
183057,
},
["Cancel Stuff At Finale"] = {
183063,
},
["James Shadowy Test"] = {
183071,
},
["Tempest's Call Bunny Area Trigger"] = {
183073,
},
["Tempest Credit"] = {
183084,
},
["Corrupted Priest Spawn Cosmetic"] = {
183085,
},
["崩擊"] = {
183088,
183092,
183094,
183095,
183100,
207142,
219555,
219559,
219683,
219687,
219689,
},
["敲打"] = {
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
["加熱"] = {
183103,
200981,
1234200,
},
["淬火"] = {
183104,
453118,
1247247,
1247251,
1247514,
},
["腳踢小鬼"] = {
183105,
183106,
},
["The Properties of Leystone: Play Scene - Explosion"] = {
183107,
},
["戰鼓"] = {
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
194352,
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
["夢魘腐化"] = {
183119,
224942,
},
["Launch Docks Bonus Objective - Horde"] = {
183121,
},
["惡魔之喚"] = {
183122,
},
["銘刻你的姓名"] = {
183124,
183133,
191440,
191539,
191544,
},
["Inscribing Your Name"] = {
183125,
183134,
},
["威力"] = {
183130,
1246347,
},
["翻轉"] = {
183136,
183137,
381682,
},
["泰坦殞落"] = {
183143,
},
["瘟疫唾沫"] = {
183151,
},
["鷹身人呼喚"] = {
183150,
},
["Kill Credit and Cleanup - Horde"] = {
183152,
},
["召喚辛德羅的殘軀"] = {
183154,
},
["生成惡魔守衛"] = {
183157,
},
["_JKL Test Possess"] = {
183171,
},
["打開瓶子"] = {
183172,
},
["龍血佳釀"] = {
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
["Barrel to the Left"] = {
183187,
},
["Barrel to the Middle"] = {
183188,
},
["Barrel to the Right"] = {
183189,
},
["照亮部落地圖"] = {
183190,
},
["Teleport - Quest - Titan Vehicle - Teleport to Start"] = {
183193,
},
["沉睡"] = {
183195,
229596,
243958,
274807,
284190,
307464,
326726,
326727,
350407,
350951,
370501,
389599,
421213,
422429,
427150,
427307,
429729,
429859,
1252549,
1269044,
1270353,
1271308,
1279051,
1279052,
1295907,
1306846,
},
["Tracking Quest - Throne of Kil'jaeden"] = {
183200,
183203,
},
["過肩斬擊"] = {
183202,
},
["痛苦契約"] = {
183205,
},
["搭乘木桶"] = {
183213,
},
["軍團魔物"] = {
230280,
},
["維酷爆炸"] = {
183228,
},
["摧毀魔化導體"] = {
183229,
183230,
183231,
},
["吞噬撕咬"] = {
183232,
},
["暗影揮擊"] = {
1235497,
1235584,
1235585,
1235586,
1265352,
},
["Amber Spittle"] = {
183234,
183235,
183238,
},
["Tutorial Camera"] = {
183236,
183237,
183450,
183451,
},
["Grapple Impact"] = {
183240,
},
["啟迪聖光"] = {
183242,
183244,
183338,
184769,
},
["瘟疫爆發"] = {
1315049,
1315050,
},
["Whitewater Typhoon Cosmetic"] = {
183247,
},
["觸怒派對咖"] = {
183250,
183253,
},
["火焰誘惑"] = {
190048,
},
["場景：空中偵測系統"] = {
183258,
183259,
},
["腿上坐"] = {
183260,
183261,
183310,
183311,
183312,
183313,
},
["強力武器"] = {
183264,
},
["求救信號"] = {
183266,
183267,
470354,
},
["脈石熔渣"] = {
183278,
184181,
184308,
},
["脈石鑄塊"] = {
183279,
},
["加熱的脈石鑄塊"] = {
183280,
},
["脈石袖甲"] = {
183281,
},
["兇猛狂嚎"] = {
286810,
290605,
471287,
473533,
},
["脈石護指"] = {
183283,
},
["超級易爆炸彈"] = {
183289,
282359,
},
["召喚蒂薩‧熱爐"] = {
183294,
183295,
},
["God-King Scene"] = {
183296,
183300,
183301,
},
["召喚薩繆爾修士"] = {
183297,
183298,
},
["短路爆炸"] = {
252166,
},
["釘馬蹄鐵"] = {
183315,
},
["聲討不義"] = {
183321,
183403,
},
["超級魔化施放"] = {
183322,
},
["砲彈場景"] = {
183341,
225502,
},
["Nature Cosmetic Channel"] = {
183343,
},
["黑牙視覺效果"] = {
183351,
},
["斷開鎖鍊"] = {
183352,
},
["快速跳躍"] = {
183355,
1281788,
},
["活屍變形"] = {
183358,
183360,
},
["惡魔祭品"] = {
183361,
183372,
},
["Reverse Cast Ride Dreadwing Dropoff"] = {
183364,
},
["裂地跺擊"] = {
183379,
},
["泰坦旅途"] = {
183381,
},
["Quest Cleared - Titan Vehicle Bonus Objective"] = {
183384,
},
["削劈之刃"] = {
183390,
},
["Tribal Knowledge: Conversation"] = {
183392,
},
["Force Blacksmithing"] = {
183400,
},
["傳送：聖光之願禮拜堂"] = {
183405,
},
["召喚祈倫托魔導師"] = {
183406,
},
["秘法護盾"] = {
246001,
249132,
268048,
304788,
352555,
377317,
1264675,
1270914,
},
["慈悲光環"] = {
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
["嘿，莫恩！"] = {
183421,
},
["B-2人員傳送器"] = {
183422,
},
["靜電漩渦"] = {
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
["釋放夢魘"] = {
183428,
210234,
210236,
306654,
},
["大首領落地"] = {
183429,
200460,
},
["黏膩膽汁"] = {
183430,
183443,
},
["懲戒光環"] = {
284468,
342227,
342228,
344217,
392503,
1264765,
},
["Emerge Test"] = {
183437,
},
["Distress Signal Visual"] = {
183439,
},
["滅塵"] = {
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
["召喚惡魔潛獵者"] = {
208757,
208758,
208761,
},
["消耗殆盡"] = {
183445,
183446,
473756,
473757,
},
["幻影帷幕"] = {
183447,
},
["雙腳發軟"] = {
183456,
},
["拿箱子"] = {
183458,
},
["Mod Damage Done -25%"] = {
183467,
},
["結束飛行"] = {
183471,
191803,
191804,
},
["劍"] = {
183472,
246038,
},
["神聖禱言"] = {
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
["迷蹤步"] = {
183480,
},
["進度落後"] = {
183485,
},
["瀕死"] = {
183486,
1250012,
1253905,
},
["該敲碎了"] = {
183494,
},
["毀滅之球"] = {
188061,
221107,
},
["召集農民"] = {
183500,
},
["氣泡神秘藥水"] = {
183501,
183505,
},
["清除仇恨攻擊鄰近目標"] = {
183504,
},
["元素灌注"] = {
198735,
398852,
},
["魔化附能：破甲"] = {
183509,
},
["召喚惡魔守衛指揮官"] = {
183511,
},
["魔化護盾"] = {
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
},
["魔化操縱"] = {
183515,
},
["魔化附能：新星"] = {
183516,
},
["護盾水晶死亡"] = {
183518,
},
["毀滅之火射擊"] = {
183529,
},
["錘"] = {
183534,
},
["鉤刺之舌"] = {
183538,
183539,
183540,
194846,
194851,
194852,
204136,
},
["傳送至目的地"] = {
183544,
},
["喚蟲"] = {
183548,
183554,
183573,
},
["Drain Removed Test"] = {
183552,
},
["歐沃斯巴克的控制器"] = {
183557,
},
["腐臭之池"] = {
183560,
193605,
},
["手工脈石護手"] = {
183562,
},
["Tanaan 6.2 - Fel Forge - Engineer Carrying Crate"] = {
183563,
},
["Tanaan 6.2 - Fel Forge - Engineer Drop Crate"] = {
183564,
},
["Summon Storm Dragon - Taxi to Gatekeeper"] = {
183570,
},
["摧毀鐵縛箱"] = {
183572,
184470,
},
["黑暗意圖"] = {
268074,
269507,
},
["藤蔓光束"] = {
317760,
},
["粉碎踏擊"] = {
183605,
183606,
183618,
183619,
183620,
183628,
186369,
203777,
203778,
203780,
},
["末日驟臨"] = {
259793,
357543,
},
["Summon Storm Dragon - Taxi to Portal"] = {
183627,
},
["鋸齒狀圓盤"] = {
183633,
},
["背負貨物"] = {
183635,
},
["再度武裝"] = {
183639,
184058,
184074,
},
["Haunting Soul Notification"] = {
183644,
},
["召喚夜魂"] = {
183664,
},
["魔焰之錘"] = {
183671,
},
["潛入暗影"] = {
183789,
245856,
245864,
245871,
330495,
422965,
},
["Hellfire Cannons Periodic 1"] = {
183675,
224956,
},
["飛往破碎海岸"] = {
183677,
183681,
184177,
195236,
195237,
197545,
197552,
197554,
197879,
197883,
199021,
201568,
202229,
202261,
209441,
209758,
227213,
227226,
227230,
231695,
232728,
},
["信號彈"] = {
183686,
},
["Summon Dragon 001 - Quest Defeat the GateKeeper"] = {
183688,
},
["Summon -  Ashildir - Quest Defeat Bloodbeard"] = {
183689,
},
["Summon Dragon 002 - Quest Defeat the GateKeeper"] = {
183690,
},
["沼澤之力"] = {
183693,
},
["神秘的沼澤果實"] = {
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
["激勵之吼"] = {
183698,
},
["魔化風暴"] = {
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
1264106,
},
["噴發猛擊"] = {
183707,
218684,
218686,
218687,
},
["召喚提里奧"] = {
183717,
183738,
},
["Wyrmtongue Bone Kit - Tier 1"] = {
183718,
},
["召喚獅鷲騎士"] = {
183727,
},
["Demon Taint"] = {
183728,
183729,
184431,
189235,
189986,
},
["天選者之光"] = {
183730,
250384,
},
["魔鬣犬傳送門"] = {
183733,
183735,
183739,
},
["Shoot Skeleton"] = {
183736,
},
["The Lost Legion: Complete"] = {
183741,
},
["花粉雲"] = {
326703,
367180,
},
["See Rhodes Trapped"] = {
183750,
},
["摧毀魔化裂片"] = {
183753,
},
["_JKL No Items Test"] = {
183754,
},
["Summon Cosmetic Ysera at Nightmare"] = {
183755,
},
["花粉免疫"] = {
183756,
},
["增益效果覆蓋A"] = {
183761,
},
["末日菇"] = {
270153,
327995,
328000,
415560,
415561,
1221975,
1221980,
},
["召喚魔炫小鬼"] = {
183771,
},
["Summon Family 1 - Master"] = {
183772,
},
["Summon Family 1 - Kid"] = {
183773,
},
["Family 1: Force Credit"] = {
183777,
},
["Powered Down"] = {
183779,
},
["干擾之怒"] = {
183782,
},
["反物質"] = {
183786,
183799,
364885,
1243700,
1243701,
1243703,
1250051,
},
["掉落地獄火砲彈"] = {
183792,
},
["攜帶地獄火砲彈"] = {
183793,
},
["召喚惡魔守衛隊長"] = {
183796,
},
["召喚埃雷達爾"] = {
183798,
184418,
210085,
},
["沉重衝鋒"] = {
183802,
183805,
274951,
274952,
274954,
274955,
},
["Summon Family 2 - Wife"] = {
183807,
},
["懲戒之靈"] = {
183809,
},
["奮進咆哮"] = {
183814,
185221,
},
["魔化塑形"] = {
183815,
},
["摧毀惡魔傳送門"] = {
183816,
226984,
},
["召喚潘妮洛琵"] = {
183818,
186926,
},
["Family 3: Force Credit"] = {
183819,
},
["神聖亂舞"] = {
183823,
183824,
183825,
184959,
},
["1點傷害"] = {
183826,
},
["大領主之手"] = {
183827,
185269,
},
["死亡烙印"] = {
187622,
189003,
},
["Hellfire Siege Tank Death"] = {
183829,
},
["恐懼潛獵犬傳送"] = {
183830,
},
["聖化猛擊"] = {
183831,
183832,
183833,
},
["聖殿騎士之道"] = {
183835,
},
["Portal Despawn"] = {
183842,
},
["那魯之聲"] = {
183844,
184756,
184757,
},
["亞歷山卓斯的復仇"] = {
183845,
},
["魔焰護盾"] = {
183847,
205826,
214717,
217806,
240377,
1270412,
},
["舒緩飢渴"] = {
183848,
},
["嗜血之刃轉換"] = {
183850,
},
["Summon Taxi Ysera to Nightmare"] = {
183851,
},
["魔焰引爆"] = {
183853,
},
["Change Name"] = {
183855,
},
["惡魔羈絆"] = {
183866,
183884,
183891,
183892,
},
["Laughing Skull Mask On Top of Head"] = {
183867,
},
["裘比索斯的目標"] = {
183869,
183877,
},
["Nightmare 01 Kill Credit"] = {
183875,
},
["Cosmetic - Big Fire Explosion and Nova"] = {
183880,
},
["Cosmetic - Blacksmith Water Steam Impact - In Front of You"] = {
183882,
},
["血雨腥風"] = {
183893,
},
["召喚無名之王"] = {
183911,
},
["撕裂嚎叫"] = {
183917,
186919,
189612,
216843,
},
["裂隙先鋒"] = {
183925,
},
["大軍壓境：魔蛛王渥拉斯死亡02 - TH對話"] = {
183937,
},
["煉獄碎擊"] = {
183938,
192709,
},
["Backpack Cosmetic"] = {
183939,
},
["燃料有限"] = {
183945,
250001,
},
["7.0 Artifact Treasure - Interact Effect - Good - Beam"] = {
183954,
},
["召喚魔焰煉獄火"] = {
183956,
},
["Injured Druid - Credit Aura"] = {
183958,
},
["震撼潰擊"] = {
183960,
},
["7.0 Artifact Treasure - Summon Stalker - Good"] = {
183966,
184026,
},
["Shadow Channeler Notification"] = {
183971,
},
["惡魔免疫"] = {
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
["生成幼龍寶寶"] = {
183986,
},
["族母狂怒"] = {
183987,
},
["Stage 1 Crystal Hint"] = {
183988,
224822,
},
["受到致命的傷害"] = {
183989,
247540,
},
["殉難者之光"] = {
447985,
447988,
447998,
},
["致敬"] = {
183999,
184000,
223415,
223475,
251372,
251373,
285525,
305185,
461042,
1243274,
1293465,
1300043,
1300054,
},
["Place Flowers: AI Cast"] = {
184002,
},
["Summon Skeleton: AI Cast"] = {
184004,
},
["Despawn Images"] = {
184008,
},
["進入夢魘戰鬥階段"] = {
184011,
},
["Leave Combat Check"] = {
184019,
184020,
},
["計時引爆"] = {
184022,
},
["Stomach Spirit Cosmetics"] = {
184024,
},
["夢魘爆炸"] = {
184029,
},
["拆除炸彈"] = {
184033,
470522,
470525,
470526,
470527,
470528,
470529,
},
["呼叫媽咪"] = {
184038,
194861,
255209,
257554,
},
["為母則強"] = {
184039,
},
["Activate Stomach Add"] = {
184040,
184041,
184042,
},
["鋒緣"] = {
184046,
184050,
316422,
1272138,
},
["噴吐腐化"] = {
218755,
218756,
218757,
218758,
},
["_JKL GetVehiclePassengersTargetingTest"] = {
184051,
},
["召喚麥斯威爾‧泰羅索斯"] = {
184052,
204822,
},
["斧"] = {
184055,
281075,
},
["大地撼動"] = {
184064,
},
["腐化箭"] = {
184072,
189599,
364649,
},
["限制目標鎖定"] = {
184068,
271242,
313020,
455439,
},
["爬上藤鬚"] = {
184070,
},
["Interactive Object Callout"] = {
184080,
},
["飛到達拉然"] = {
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
["召喚提里奧及泰羅索斯"] = {
184085,
184086,
184087,
},
["血腥弧斬"] = {
184090,
},
["魅惑救援"] = {
184093,
189904,
199813,
199815,
204414,
204421,
206639,
233128,
245475,
245478,
},
["無拘成長"] = {
184095,
184372,
184373,
},
["殘餘能量"] = {
184096,
184101,
186534,
393605,
393606,
},
["原始潛行"] = {
184097,
},
["Tracking Quest - The Iron Front"] = {
184099,
184106,
},
["Rescue Ally Area Trigger"] = {
184104,
},
["原始猛撲"] = {
184109,
},
["戰場口糧"] = {
184112,
184115,
},
["氮氣注入器"] = {
184114,
},
["Teleport Self - Grove of Cenarius"] = {
184131,
},
["追隨者：阿利歐克"] = {
184133,
},
["Legion Forces Kill Credit via Player"] = {
184151,
},
["軍用古羅氣爆"] = {
184163,
184192,
},
["召喚迦希耶菈"] = {
184169,
},
["破碎靈魂"] = {
184186,
321966,
1272143,
},
["靈魂幻象"] = {
184173,
303616,
303786,
307373,
307390,
313240,
329309,
},
["原始掃擊"] = {
184175,
},
["原始撕咬"] = {
184180,
},
["特硬脈石鑄塊"] = {
184182,
184309,
},
["加熱的特硬脈石鑄塊"] = {
184183,
},
["粗製特硬脈石臂甲"] = {
184184,
},
["特硬脈石臂甲"] = {
184185,
},
["黏稠餐點"] = {
184187,
},
["THE IRON FRONT TEST"] = {
184191,
},
["起飛！"] = {
184194,
246719,
283327,
},
["受折磨的屏障"] = {
184198,
186786,
189683,
},
["Shadow Hand Cosmetic"] = {
184210,
},
["加熱過的小型金屬碎塊"] = {
184214,
},
["熱處理過的中型金屬塊"] = {
184215,
},
["加熱過的大型金屬碎塊"] = {
184216,
},
["廢五金護指"] = {
184217,
},
["廢五金護掌"] = {
184218,
},
["廢五金手甲"] = {
184219,
},
["廢五金袖甲"] = {
184220,
},
["中立旗幟"] = {
184221,
},
["解放酷虐囚犯"] = {
184224,
},
["佔領中"] = {
184226,
184227,
184275,
184276,
190009,
190016,
244197,
253820,
253821,
253823,
253824,
255257,
256486,
258306,
318148,
},
["Sargerei Dominator Notification"] = {
184230,
},
["混沌之刃"] = {
184236,
211796,
211797,
247938,
},
["畏縮！"] = {
184238,
190739,
},
["草藥師的簡易鏟子"] = {
184240,
},
["納夏爾之顎佇列"] = {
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
["重獲生氣"] = {
184258,
428656,
},
["防護符文"] = {
184260,
},
["召喚騎士領主伯洛德瓦勒"] = {
184261,
},
["召喚梅拉爾‧曦刃"] = {
184262,
},
["勝利暴衝"] = {
184267,
},
["Toggle Finale"] = {
184269,
},
["魔炎衝刺"] = {
184277,
184283,
185049,
193658,
222035,
},
["Breaking Binding"] = {
184285,
},
["我是哥布林地圖"] = {
184299,
},
["伊瑟拉的援助"] = {
184304,
},
["抓住！"] = {
184307,
452762,
453032,
},
["脈石碎片"] = {
184310,
},
["釋放瑪翼夫"] = {
184311,
},
["脈石熔渣塊"] = {
184312,
},
["特硬脈石錠"] = {
184313,
},
["加熱過的特硬脈石錠"] = {
184314,
},
["特硬脈石釘"] = {
184315,
},
["亡眼"] = {
184324,
},
["召喚死亡幻象"] = {
184326,
184594,
},
["狂亂墜陷"] = {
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
["種植世界種子"] = {
184332,
},
["Capture Point Kill Credit"] = {
184333,
},
["紅熱的脈石鑄塊"] = {
184336,
},
["脈石脛護"] = {
184337,
},
["脈石護踵"] = {
184338,
},
["脈石護足"] = {
184339,
},
["脈石靴底"] = {
184340,
},
["脈石面甲"] = {
184341,
},
["脈石頭蓋"] = {
184342,
},
["脈石頸甲"] = {
184343,
},
["手工脈石長靴"] = {
184344,
},
["手工脈石頭盔"] = {
184345,
},
["Nightmare 02 Tracking Flag Complete"] = {
184349,
},
["哀嚎之斧"] = {
184350,
184370,
},
["狂怒恢復"] = {
184364,
316474,
397410,
397411,
397412,
},
["破壞躍擊"] = {
184365,
184366,
185379,
185384,
185584,
188562,
},
["Spirit Cosmetics"] = {
184375,
184451,
},
["簡易採礦鎬"] = {
184376,
},
["Black Rook Hold Ghost Visual"] = {
184387,
},
["Permanent Feign Death（25 yds AoE, Stun, Untrackable, ImmunePC, ImmuneNPC）"] = {
184390,
},
["嗜血戳擊"] = {
184399,
184411,
184415,
},
["獎勵目標：骨頭"] = {
184400,
},
["紋刻脈石臂甲"] = {
184403,
},
["硫磺塗層臂甲"] = {
184405,
},
["硫磺鑲嵌臂甲"] = {
184407,
},
["精工脈石臂甲"] = {
184408,
},
["脅迫"] = {
184409,
},
["砲火爆炸"] = {
184420,
184427,
186304,
},
["Brittle Warrior:Ribcage"] = {
184423,
},
["攜帶長矛"] = {
184426,
390574,
1303818,
},
["Makrura Water Cosmetic Channel"] = {
184432,
},
["清理胃部"] = {
184434,
},
["不穩定的靈魂"] = {
186634,
},
["巨石泰坦"] = {
184443,
},
["Demon Hunter: Learn New Ability Spell Visual Test"] = {
184444,
},
["Shadow Beam Cosmetic"] = {
184445,
},
["踢紙"] = {
184446,
},
["Treasure Trap Explosion Spawn"] = {
184462,
},
["Summon - Soul Orb"] = {
184466,
},
["陷捕水元素"] = {
184467,
},
["Titan Beam"] = {
184468,
},
["激勵精神"] = {
210544,
210549,
},
["虛無薄霧"] = {
184475,
},
["S0410: DND"] = {
184483,
},
["煉獄硫磺"] = {
191970,
},
["Pet Sit/Sleep/Dance/Use/Special"] = {
184506,
},
["I am an Iron Horde Transport"] = {
184512,
},
["Create - Area Trigger（Soul Orb）"] = {
184516,
},
["Cooldown: Creature Special 1（3s）"] = {
184517,
},
["Transport Explodes"] = {
184522,
},
["隕石墜落"] = {
184524,
},
["Magic Burst Impact（Base / Offset up）"] = {
184536,
},
["弄沉"] = {
184544,
},
["薄霧"] = {
184546,
1239531,
1239532,
1247638,
1247639,
},
["薄霧清除"] = {
184547,
},
["Darkwater Dryad Channel"] = {
184548,
},
["驚慌！"] = {
184549,
247279,
269278,
411635,
442436,
},
["遭到褻瀆的遺骸"] = {
184550,
},
["夢魘之門"] = {
184555,
204617,
208573,
208725,
208738,
312722,
},
["靈魂爆發"] = {
236160,
270617,
1253909,
1279514,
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
["阿克塔的幻象"] = {
184572,
184581,
},
["灌注暗影"] = {
184573,
},
["折光披風"] = {
184574,
},
["正義之刃"] = {
283580,
294072,
357784,
363971,
},
["轉動符石"] = {
184579,
},
["召喚符石"] = {
184582,
184792,
184794,
192155,
192156,
192157,
},
["Eye On the Prize: Summon Infernal Ball Bunny"] = {
184583,
},
["符石已啟動"] = {
184585,
},
["致命之觸"] = {
184586,
394123,
450832,
},
["Activate Pillars Start"] = {
184588,
},
["回收符石"] = {
184589,
184796,
184797,
},
["裝設中"] = {
184593,
184604,
184605,
},
["Light Bomb Placement Hints"] = {
184598,
},
["地獄烈焰爆炸"] = {
184607,
184608,
},
["Clear All Auras"] = {
184609,
189878,
},
["奴役心靈"] = {
184615,
},
["Darkmoon Gnoll Achievement Spell"] = {
184616,
},
["墮落君王的祝福"] = {
184624,
},
["召喚阿古斯之手"] = {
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
["安撫寵物"] = {
184634,
},
["阿利歐克死亡"] = {
184642,
},
["Val'sharah - Fall of the Awakened Scene - JSB"] = {
184643,
},
["失落的靈魂"] = {
184646,
195268,
304043,
362055,
362342,
362472,
365641,
365650,
365652,
367770,
1289978,
1290272,
1290310,
},
["惡魔教唆者"] = {
184648,
},
["Ysera（Circling） - OnSpellHit Ping - twh"] = {
184650,
},
["魔獄火花"] = {
184653,
},
["夢魘幻貌"] = {
203025,
203909,
204084,
},
["Cosmetic Water Explosion Toss（Large）"] = {
184659,
},
["幻影形態"] = {
184669,
},
["哀嚎之懼"] = {
184679,
184680,
184683,
184684,
},
["迦希耶菈冰凍"] = {
184691,
},
["複製姓名和外型"] = {
184694,
},
["玩家死亡亮點指示"] = {
184695,
},
["複製玩家外觀"] = {
184701,
474022,
1286563,
},
["Player Death Ping"] = {
184702,
},
["燃燒之手"] = {
184703,
260575,
},
["Allari Demon Interrogation: Scythe Beam"] = {
184710,
},
["Darkwater Keeper Channel"] = {
184716,
},
["特殊"] = {
184717,
184718,
184719,
184786,
},
["Fel Beam Cosmetic"] = {
184731,
187195,
218551,
},
["裝載砲彈"] = {
184732,
184733,
},
["蒼天之石"] = {
184735,
184737,
184738,
184758,
},
["Fel Hand Cosmetic"] = {
184736,
186150,
186151,
250923,
},
["召喚傳送門守護者"] = {
184739,
190402,
190403,
190404,
190405,
},
["召喚傳送門小鬼"] = {
184742,
},
["召喚傳送門惡魔犬"] = {
184743,
},
["Pinned Wrathguard Invader: Permanent Feign Death w/ Salute in Freeze Frame"] = {
184744,
},
["The Art of Demonsteel: Play Scene - Triple Hit"] = {
184749,
},
["裝填砲彈"] = {
184755,
252505,
},
["鋒利劍刃"] = {
184759,
},
["Spirit Bear（Summon）"] = {
184765,
},
["Clone Me!（Self）"] = {
184766,
},
["Jump to Ground Cosmetic"] = {
184768,
},
["女暴君的不朽"] = {
184770,
},
["復仇者的活力"] = {
184771,
},
["Into the Fray: Summon Archmage Khadgar"] = {
184775,
},
["Ysera（Circling） - OnSpawn Periodic Aura - twh"] = {
184776,
},
["Temp - Cutscene"] = {
184782,
184790,
194132,
},
["Overrun and Overgrown Kill Credit"] = {
184789,
},
["阿利歐克逃脫"] = {
184791,
184795,
},
["攪動"] = {
184793,
255615,
299067,
299107,
},
["Activate Pillars Cancel"] = {
184798,
},
["召喚元素防禦者"] = {
184803,
},
["追隨者：莉雅德倫女士"] = {
184818,
},
["追隨者：阿波尼‧亮鬃"] = {
184819,
},
["魯莽破綻"] = {
184824,
},
["追隨者：復仇者波羅斯"] = {
184825,
},
["Well of Souls Cosmetic"] = {
184829,
},
["Torch Flame Visual"] = {
184830,
},
["Incense Visual"] = {
184831,
},
["Ashen"] = {
184833,
186015,
},
["Glowing Hands"] = {
184834,
},
["懸浮動畫置換"] = {
184840,
},
["_JKL Hotfix Test - New Spell + Visual"] = {
184841,
},
["正義劍刃"] = {
184843,
},
["聖化劍刃"] = {
184848,
184849,
184850,
},
["復仇風暴"] = {
184851,
184855,
},
["放射性"] = {
184852,
184853,
184854,
},
["VFX Bunny -  Spirit Chain"] = {
184856,
},
["輻射中毒"] = {
469076,
},
["Aktar Conversation"] = {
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
["穢邪纏繞"] = {
184968,
},
["碎冰長矛"] = {
185058,
288665,
288799,
337124,
},
["聖光普照"] = {
185100,
},
["那魯戒律"] = {
185103,
},
["低潮"] = {
185201,
429045,
1242662,
},
["戰術奔騰"] = {
186604,
},
["狂戰士之怒"] = {
185230,
237947,
1236727,
1236728,
1241723,
},
["束縛折磨"] = {
184942,
184943,
},
["符文防護"] = {
454788,
},
["死亡感知"] = {
469642,
},
["控制大地之僕"] = {
184935,
},
["凝視衝擊"] = {
1246923,
},
["召喚暴風城騎士"] = {
184951,
},
["7.0 Artifact Treasure - Altar - Prayer Puddle"] = {
184953,
},
["7.0 Artifact Treasure - Altar - Prayer Lightning"] = {
184962,
},
["混沌之球"] = {
185028,
195050,
195052,
1263940,
1263943,
1263950,
1263953,
1264232,
},
["惡魔潛獵者生成"] = {
184973,
},
["奈瑟拉之光週期性"] = {
184977,
},
["憤怒守衛生成"] = {
184981,
},
["混合體"] = {
184987,
230340,
340530,
340535,
},
["Chain Upper Right"] = {
184988,
},
["Chain Upper Left"] = {
184992,
},
["Chain Lower Right"] = {
184993,
},
["Break Spirit"] = {
184994,
185006,
},
["Chain Lower Left"] = {
184995,
},
["治療偵測"] = {
184998,
},
["獄火大砲"] = {
185007,
185596,
200461,
200463,
224955,
224957,
224959,
},
["Scene: Velhari/Gorefiend Talk - Summon Velhari"] = {
185009,
},
["犧牲姿勢"] = {
185010,
},
["Catapult A"] = {
185012,
},
["聚集混沌"] = {
328438,
},
["Warning"] = {
185015,
296969,
},
["7.0 Artifact Treasure - Detected DK/Paladin"] = {
185018,
},
["集結作戰！"] = {
185020,
185021,
185023,
185025,
},
["Catapult B"] = {
185022,
},
["Tyr's Hand Visual"] = {
185029,
185031,
},
["召喚中"] = {
185030,
199966,
199967,
199971,
208042,
208058,
212241,
212424,
212434,
234316,
237713,
292733,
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
1224126,
1250163,
1252782,
1265556,
1266479,
1287720,
},
["面對符文先知"] = {
185032,
},
["黑爾海姆傳送門"] = {
185033,
185037,
},
["獄火砲彈"] = {
185042,
185067,
},
["A Favor for Mr. Shackle: Summon Seska Seafang"] = {
185045,
},
["開始事件"] = {
185051,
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
241025,
292027,
313103,
323514,
343000,
389597,
389621,
397735,
401289,
405490,
412898,
414211,
1293798,
},
["幫薛克先生一個忙：召喚克列夫‧雷丘"] = {
185054,
},
["幫薛克先生一個忙：召喚溫和的羅許"] = {
185056,
},
["召喚戰士之靈"] = {
185060,
253532,
},
["打斷長矛"] = {
185061,
398998,
},
["召喚秘術使之靈"] = {
185063,
},
["召喚龍騎士靈魂"] = {
185064,
},
["聖潔的灰燼使者"] = {
185068,
198754,
199685,
},
["薊葉藤蔓"] = {
185069,
},
["召喚灰燼使者"] = {
185070,
185078,
},
["釋放月翼"] = {
185071,
225082,
234146,
},
["A Favor for Mr. Shackle: Summon Grace the Green"] = {
185073,
},
["召喚獲釋的月翼"] = {
185076,
},
["無盡的毅力"] = {
185086,
},
["遠古看守者的祝福"] = {
185088,
},
["振奮風采"] = {
185089,
185090,
192944,
320973,
320980,
327808,
327812,
335034,
343502,
382310,
1264923,
},
["吮吸拳擊"] = {
185096,
},
["Ping Legion Invaders"] = {
185111,
},
["Mount Nightmane"] = {
185112,
},
["投擲刺藤"] = {
185113,
186638,
},
["魔化衝刺"] = {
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
["魔刃斬擊"] = {
212950,
},
["Summon - Colborn the Unworthy 001"] = {
185120,
},
["召喚吉爾尼斯皇家守衛"] = {
185122,
},
["投擲戰刃"] = {
185123,
188667,
189513,
189514,
189519,
189639,
190252,
190253,
190256,
192014,
192027,
193559,
193578,
195441,
200881,
204157,
204251,
211057,
211058,
211813,
216775,
216782,
216825,
220897,
224605,
224606,
244996,
244998,
271628,
290294,
337819,
346665,
393035,
1216595,
1222554,
1222555,
1222565,
1222720,
1222723,
1270094,
1270746,
},
["厭憎"] = {
185124,
},
["召喚諾姆瑞根技工"] = {
185125,
},
["Item - Monk T18 Mistweaver 2P Bonus"] = {
185126,
},
["帶著抹布"] = {
185132,
},
["Holy Beam Cosmetic"] = {
185133,
},
["能量弧"] = {
386135,
386141,
386240,
386242,
},
["符文狂亂"] = {
185151,
},
["烈焰束縛"] = {
216256,
216257,
221429,
221430,
},
["召喚夢魘刃豹"] = {
185161,
},
["精通：魔化之心"] = {
185164,
},
["Sea Dog Visual"] = {
185166,
},
["7.0 Val'sharah - BO: Faerie Pond - Monster - Sprite - twh"] = {
185174,
},
["回復全滿"] = {
185176,
},
["揮斧"] = {
185177,
},
["Force Cast - Drain Soul"] = {
185179,
},
["鋼鐵砲台"] = {
185184,
},
["毀滅領主變形"] = {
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
["狂野共鳴"] = {
185202,
},
["Leyfall: Play Scene - Dragon Lifts Big Crystal"] = {
185203,
},
["啟動凶暴野獸"] = {
185204,
},
["Timed Phase Update - 7 Seconds"] = {
185225,
},
["產生幻魅共鳴"] = {
185243,
},
["魔痛"] = {
185244,
187724,
},
["General Trigger 1 to Target"] = {
185246,
},
["Drunk Sea Dog Visual"] = {
185247,
},
["召喚幻魅共鳴"] = {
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
["葛羅瑪許"] = {
185263,
185578,
190734,
},
["Summon Nightmane - 2"] = {
185264,
},
["為了聯盟！"] = {
279533,
289062,
418047,
425720,
460680,
},
["Summon Nightmane - 3"] = {
185266,
},
["Vehicle Aura"] = {
185270,
257384,
326720,
346154,
350341,
},
["Arganoth 25% Conversation"] = {
185271,
},
["Earth Channeling Level 2"] = {
185272,
},
["混沌風暴"] = {
185279,
},
["救醒艾琳蒂雅"] = {
185285,
},
["Scene: Oronok Destroys Wall - A"] = {
185286,
},
["7.0 - Soul Explosion"] = {
185289,
},
["Guide Path Marker Vertical"] = {
185290,
},
["Guide Path Marker Horizontal"] = {
185292,
},
["Item - Druid T18 Restoration 2P Bonus"] = {
185294,
},
["無所不見之眼"] = {
185295,
},
["Infernal Spawn v2"] = {
185302,
185303,
185309,
185310,
205266,
205267,
227657,
},
["召喚暗魔薩特"] = {
185305,
},
["Luchador Achievement Tracker"] = {
185307,
},
["Summon Ashildir's Guard  001 - Quest Beat up Bloodbeard"] = {
185308,
},
["赤紅藥瓶"] = {
1293149,
},
["深邃暗影"] = {
185314,
197551,
197578,
212267,
1271702,
},
["Conversation - Finale Gul'dan Shouts at Player"] = {
185316,
},
["Scene: Gul'dan After Cyrukh Killed - Gul'dan"] = {
185317,
},
["魔化鏈"] = {
185322,
},
["欺詐打擊"] = {
185325,
},
["Scene: Oronok and Allies Inside Refuge - Yrel"] = {
185332,
},
["Set Health 1 and State Dead"] = {
185333,
},
["Scene: Oronok and Allies Inside Refuge - Drek'thar"] = {
185336,
},
["測試 Mirror Image"] = {
185339,
},
["Set Health 50% and State Dead"] = {
185341,
},
["召喚天空元帥石衣"] = {
185342,
},
["暗影還擊"] = {
185343,
185348,
185349,
},
["剛加強過"] = {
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
["被蠱惑"] = {
185354,
292111,
292115,
292116,
},
["在天火號上"] = {
185359,
},
["Shivering Ashmaw Cub Area Trigger"] = {
185363,
},
["聖殿騎士之力"] = {
185368,
},
["暗月冒險者"] = {
185387,
185391,
},
["影分身"] = {
201885,
201892,
},
["伐木機踐踏"] = {
185389,
185395,
257767,
257768,
},
["影像計數器"] = {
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
["石血劇毒隱藏"] = {
185403,
},
["魔暴強風"] = {
185406,
185407,
},
["Vignette Reward - Shivering Ashmaw Cub"] = {
185412,
},
["Holy Channeling Level 2"] = {
185414,
190933,
},
["TEST LOL"] = {
185423,
},
["Allow Shivering Bear Cub Quest"] = {
185439,
},
["軍團入侵者的威脅"] = {
185441,
},
["硝基電擊"] = {
185572,
185573,
},
["傳送到底層"] = {
185453,
187745,
343168,
},
["傳送到中層"] = {
185454,
187744,
},
["絕望之鏈"] = {
185456,
},
["術士召喚"] = {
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
["採礦陷阱 - 脈石礦床"] = {
185496,
},
["Summon Rethu A"] = {
185505,
},
["建立要塞：神兵武器"] = {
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
["Small Fel Fire"] = {
185511,
},
["Med Fel Fire"] = {
185514,
},
["Chains of Despair Targetting Aura A"] = {
185517,
185526,
185527,
185537,
},
["採礦陷阱 - 脈石礦層"] = {
185528,
},
["採礦陷阱 - 活化脈石"] = {
185529,
},
["Summon Rethu B"] = {
185530,
},
["Summon Rethu C"] = {
185531,
},
["Cancel Quest - Machines of War"] = {
185532,
},
["快速裂地"] = {
185539,
},
["Stand-in And Bar"] = {
185540,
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
["染血狂亂"] = {
185554,
265633,
},
["撕碎之喙"] = {
185557,
},
["強力揮擊"] = {
185559,
239782,
326997,
335497,
335523,
335553,
335556,
392338,
392341,
429576,
},
["Antydas Nightcaller Interaction Tracking"] = {
185560,
},
["不死救贖"] = {
185563,
185577,
},
["給予硝基電能除顫器"] = {
185564,
},
["劇毒匕首"] = {
185565,
291355,
},
["對話A"] = {
185566,
},
["對話B"] = {
185567,
},
["對話C"] = {
185568,
},
["對話D"] = {
185569,
},
["對話E"] = {
185570,
},
["Item - Paladin T18 Holy 4P Bonus"] = {
185571,
},
["Item - Paladin T18 Retribution 2P Bonus"] = {
185581,
},
["解除暫停"] = {
185583,
},
["打成一團泥"] = {
185586,
},
["Gateway Destruction Visual"] = {
185595,
},
["致殘射擊"] = {
185605,
},
["傳送：天火號殘骸"] = {
185613,
},
["Maw of Nashal Alliance Outro"] = {
185614,
},
["傳送：被遺忘者艦隊殘骸"] = {
185615,
},
["Maw of Nashal Horde Outro"] = {
185616,
},
["死後前往英靈殿"] = {
185620,
185622,
},
["強化部落"] = {
185621,
228742,
},
["強化聯盟"] = {
185623,
228741,
228836,
},
["詐死的戰士"] = {
185627,
},
["馬維克的炸彈"] = {
185628,
186126,
},
["抓握"] = {
185638,
185650,
188079,
188080,
367465,
},
["矛尾撞擊"] = {
185641,
},
["拖曳"] = {
185642,
185651,
312417,
356711,
429733,
429969,
434006,
434010,
443076,
474682,
},
["自由之翼"] = {
185647,
239737,
239738,
},
["Item - Paladin T18 Retribution 4P Bonus"] = {
185648,
},
["攻擊撤銷"] = {
185654,
},
["自由之翼駕駛員"] = {
185655,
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
["憤怒啄擊"] = {
185685,
188894,
},
["硬體故障"] = {
185688,
},
["P4 Transform"] = {
185690,
190401,
},
["灌注武裝"] = {
185691,
},
["血腥砍劈"] = {
185698,
},
["精緻暗月大餐"] = {
185707,
347524,
},
["糖霜鮮魚大餐"] = {
185710,
347184,
},
["魔化充能"] = {
185713,
},
["更多能量！"] = {
185717,
},
["Charge v2"] = {
185720,
},
["Really Big Fel Explosion"] = {
185725,
},
["衝力"] = {
185729,
185741,
198099,
198108,
201362,
322331,
},
["克難運輸裝置"] = {
185730,
185731,
},
["對轟炸機發出信號"] = {
185740,
185745,
185756,
},
["彈飛"] = {
195526,
195547,
},
["Event - Close to Gul'Dan"] = {
185744,
},
["魔化能量光束鎖定"] = {
185747,
},
["召喚斯卡德"] = {
185749,
},
["額外坦克非法防護"] = {
185753,
185754,
},
["手槍射擊"] = {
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
["注入法力"] = {
227413,
},
["採礦陷阱 - 魔岩礦床"] = {
185768,
},
["採礦陷阱 - 魔岩礦層"] = {
185769,
},
["採礦陷阱 - 活化魔岩"] = {
185770,
},
["召喚琳曦莎"] = {
185772,
},
["召喚黎芮兒"] = {
185774,
},
["召喚昂德莉"] = {
185775,
},
["Create Shipment - Shipyard - Destroyer"] = {
185781,
189246,
},
["魔化符文屏障"] = {
185783,
185784,
241082,
241083,
245939,
245940,
},
["Use Standing Aura"] = {
185787,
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
["胃部階段"] = {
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
["時尚食客"] = {
185815,
185833,
185834,
185837,
},
["強化旋刃戳刺"] = {
185831,
185847,
},
["燒燃"] = {
252585,
},
["Create Shipment - Shipyard - Submarine"] = {
185844,
189226,
},
["變形：瑪法里恩雄鹿"] = {
185846,
},
["夢魘炸彈"] = {
194450,
},
["炸藥擊退"] = {
185859,
381991,
387654,
},
["惡魔堡壘爆炸"] = {
185860,
188746,
},
["Enter Icecrown Credit"] = {
185861,
},
["嗜法"] = {
185862,
},
["傳送至王座"] = {
185869,
},
["粗野咆哮"] = {
185870,
221328,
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
["血魔的命令"] = {
185898,
},
["Burnt World State"] = {
185906,
},
["瘋狂1"] = {
185908,
},
["瘋狂2"] = {
185909,
},
["瘋狂3"] = {
185910,
},
["瘋狂4"] = {
185911,
},
["要塞船塢"] = {
185915,
186007,
},
["絲織護腕"] = {
185918,
},
["絲織繫腰"] = {
185919,
},
["絲織肩冑"] = {
185920,
},
["絲織窄褲"] = {
185921,
186020,
},
["絲織兜帽"] = {
185922,
186023,
},
["絲織手套"] = {
185923,
186022,
},
["絲織軟靴"] = {
185924,
186021,
},
["絲織長袍"] = {
185925,
},
["灌魔絲織護腕"] = {
185926,
186029,
},
["灌魔絲織繫腰"] = {
186031,
},
["灌魔絲織肩冑"] = {
186032,
},
["灌魔絲織窄褲"] = {
186033,
186611,
},
["灌魔絲織兜帽"] = {
186034,
},
["灌魔絲織手套"] = {
186035,
186603,
},
["灌魔絲織軟靴"] = {
186036,
},
["灌魔絲織長袍"] = {
186037,
186623,
},
["灌魔絲織布"] = {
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
["光之箭"] = {
185968,
185975,
186345,
232605,
},
["Item - Mage T18 Frost 2P Bonus"] = {
185969,
},
["制伏鎖鏈"] = {
185970,
},
["Item - Mage T18 Frost 4P Bonus"] = {
185971,
},
["泰坦防禦光球閃電"] = {
185974,
},
["夢魘禦盾"] = {
185981,
},
["血縛堅韌"] = {
449701,
},
["Cosmetic - Citadel Vortex"] = {
185983,
},
["地穴震顫"] = {
185985,
185986,
},
["Docks Conversation（Horde）"] = {
185994,
},
["祝福之弓"] = {
185998,
},
["Black Rook Micro Boss Fight Conversation 01"] = {
186003,
},
["消化畫面效果"] = {
186004,
},
["攜帶木材"] = {
186005,
349048,
},
["Docks Conversation（Ally）"] = {
186011,
},
["混沌驟臨"] = {
186013,
},
["絲織技巧簡介"] = {
186017,
},
["新手絲織技巧"] = {
186018,
},
["中級絲織技巧"] = {
186019,
186351,
},
["進階絲織技巧"] = {
186025,
},
["灌魔絲織簡介"] = {
186028,
186587,
},
["Arganoth Intro Yell"] = {
186030,
},
["進階灌魔絲織"] = {
186038,
},
["寒冰皇冠傳送門"] = {
1277411,
},
["Encounter Botanist TRACKING AURA"] = {
186043,
},
["日能戰輪"] = {
186044,
186045,
401140,
},
["瘟疫之箭警告"] = {
186047,
},
["Sorcery and Suction Area Trigger"] = {
186050,
},
["標記目標"] = {
186849,
186852,
186858,
186860,
186867,
186868,
333543,
432171,
},
["鉗爪猛夾"] = {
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
["Gargoyle - Kill Me"] = {
186058,
},
["Random Circumference Point Meat"] = {
186066,
},
["Random Circumference Point TJ Large Rock C03"] = {
186067,
},
["魔化焦灼"] = {
1221490,
},
["Summon Representatives"] = {
186075,
},
["諾達希爾木枝"] = {
186087,
},
["Plague Bomb Visual"] = {
186119,
186121,
},
["命令：殺！"] = {
186122,
186125,
274121,
},
["Damage Tracker Aura"] = {
186133,
},
["命令：衝！"] = {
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
["靈魂淨化"] = {
186158,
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
["召喚鳳凰"] = {
328739,
370787,
1249779,
},
["Item - Rogue T18 Assassination 2P Bonus"] = {
186182,
},
["AI Brain - AI Need - Add Need（Override Points）"] = {
186184,
},
["魔性犧牲"] = {
186185,
186187,
186197,
},
["Warm Up Temple of Elune Scenario"] = {
186186,
},
["惡魔犧牲"] = {
186188,
},
["碎骨撕咬"] = {
186189,
195105,
312542,
},
["放血斬擊"] = {
186191,
210013,
},
["視野光環"] = {
186196,
186425,
188709,
},
["卓越術雕紋"] = {
186199,
186200,
186201,
},
["墮落王子之刃"] = {
186202,
186389,
190789,
192436,
192437,
197962,
201217,
},
["取得霜之哀傷雙刃"] = {
186203,
186209,
},
["What Could It Be This Time: Conversation"] = {
186210,
},
["Imp Holding Gem"] = {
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
["熊熊烈火"] = {
258785,
260873,
},
["鋼鐵劫奪者"] = {
186246,
},
["事件：頂尖印記"] = {
186255,
},
["巨龜守護"] = {
186265,
437461,
},
["魔化鑽刺光束"] = {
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
["神鷹守護"] = {
186289,
},
["The Wayward Tailor: Conversation"] = {
186291,
},
["The Wayward Tailor: Completion Conversation"] = {
186297,
},
["Item - Priest T18 Holy 2P Bonus"] = {
186298,
},
["飛羽亂舞"] = {
186301,
186307,
186308,
286316,
286317,
286319,
311813,
311814,
311815,
},
["見到蒂芬妮‧卡地亞工作中"] = {
186311,
},
["頂尖救贖印記"] = {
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
["自然之撫"] = {
186324,
186329,
186330,
186331,
},
["Botanist Darkgrove Despawn FX"] = {
186328,
},
["虛無怒濤"] = {
410710,
450080,
465439,
465440,
1221889,
},
["榮耀勇士"] = {
186334,
},
["召喚林德拉斯"] = {
186335,
186359,
186392,
186405,
},
["Generic - Instakill Self"] = {
186336,
},
["Ashran Mine Event Turnin Spell"] = {
186340,
},
["Event - Enter Combat with Gorefiend"] = {
186341,
189903,
},
["鏽蝕彎劍"] = {
186343,
},
["潮汐潰擊"] = {
286994,
464761,
471181,
},
["錨鍊"] = {
186346,
},
["古爾丹之怒"] = {
186362,
186374,
},
["Tome of Chaos Visual"] = {
186349,
},
["Create Turnin Area Trigger"] = {
186353,
},
["Ashran Mine Event Turnin NPC Cast"] = {
186354,
},
["Skyfire Exploding"] = {
186355,
},
["Cosmetic Explosion 03"] = {
186361,
},
["水泡泡"] = {
186363,
194421,
},
["淌血之刃"] = {
186365,
},
["變身印記"] = {
186372,
},
["AI Brain - AI Advert - Add Advertisement（Override Points）"] = {
186373,
},
["AI Brain - AI Advert - Remove Advertisement（Override Points）"] = {
186375,
},
["Item - Priest T18 Holy 4P Bonus"] = {
186378,
},
["Summoner Encounter Grid Fill"] = {
186379,
},
["恢復平衡"] = {
186385,
358263,
442719,
},
["爆破射擊"] = {
186387,
205439,
224729,
238559,
256707,
},
["絲織背袋"] = {
186390,
186391,
},
["格哈尼爾的綻放"] = {
186393,
},
["持之以恒"] = {
186396,
395134,
1251406,
1251407,
},
["Cosmetic - SitGround（Breakable）"] = {
186399,
},
["頂尖之兆"] = {
186400,
},
["爭鬥者之兆"] = {
186401,
},
["生命之種"] = {
186402,
426389,
426394,
426399,
},
["戰爭之兆"] = {
186403,
},
["特使之兆"] = {
186404,
225788,
415451,
},
["小動物之兆"] = {
186406,
},
["劈斬猛擊"] = {
186409,
261646,
},
["癱瘓撕咬"] = {
186410,
186647,
},
["Maintain Portal"] = {
186411,
},
["Warrior Fake Death Kill Credit"] = {
186412,
},
["Cosmetic - EmoteEat（Breakable）"] = {
186413,
},
["無名之王的呼喚"] = {
186417,
186418,
186419,
186420,
186421,
},
["[UNUSED]Fake Warrior Death"] = {
186422,
},
["軍團號令：殺！"] = {
186423,
},
["召喚銀白侍從"] = {
186424,
},
["混沌免傷"] = {
186427,
},
["移除護盾堆疊"] = {
186428,
},
["跳躍指示器"] = {
186430,
186431,
186432,
186434,
186435,
186436,
},
["Cosmetic - EmoteWork（Breakable）"] = {
186438,
},
["Command Ship Cosmetic"] = {
186442,
},
["空中階段"] = {
186443,
},
["噁心作嘔"] = {
247441,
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
["Skyfire Cannon Barrage Right"] = {
186473,
},
["Summoned Creature - God-King Intro"] = {
186475,
},
["鋼鐵亂舞"] = {
186476,
277039,
372047,
372794,
455896,
},
["Item - Priest T18 Discipline 2P Bonus"] = {
186477,
},
["魔化致盲"] = {
186481,
},
["Permanent Feign Death（50 yds AoE, Stun, Untrackable, ImmunePC, ImmuneNPC）"] = {
186482,
},
["Skyfire Cannon Barrage Miss Left"] = {
186483,
},
["Cosmetic - Fel Fire"] = {
186484,
209797,
},
["檢查任務進度"] = {
186487,
},
["巨力斬擊"] = {
186488,
247181,
277481,
277922,
278322,
320866,
320959,
320960,
320966,
400439,
1283402,
},
["魔化鎖鍊"] = {
186589,
216819,
230875,
232717,
},
["Item - Priest T18 Discipline 4P Bonus"] = {
186492,
},
["Skyfire Cannon Barrage Left"] = {
186502,
},
["Skyfire Cannon Barrage Miss Right"] = {
186503,
},
["肩撞撲倒"] = {
186516,
217030,
294337,
294339,
},
["弩砲射擊"] = {
186519,
186520,
197012,
197025,
205754,
205767,
225910,
225913,
225955,
1266332,
},
["石化圖騰"] = {
186522,
226371,
},
["援助德萊尼群眾"] = {
186525,
},
["Maw of Nashal Alliance Intro"] = {
186528,
},
["鹹水湧浪"] = {
186531,
},
["石化之雲"] = {
470556,
},
["Area Trigger Scale Test - MRN"] = {
186535,
},
["噴射烈焰"] = {
291946,
},
["Thisteleaf Sprite Ride Dragon"] = {
186548,
},
["Summon Yotnar - Aggramar's Vault - Yotnar Enters Vault"] = {
186550,
},
["持續召喚希瓦娜斯"] = {
186552,
},
["挖掘聖物"] = {
186556,
},
["取消召喚希瓦娜斯"] = {
186557,
},
["恐懼灌魔"] = {
186558,
},
["Loom Credit"] = {
186564,
},
["維酷的靈魂"] = {
186568,
},
["拖時間"] = {
186566,
186804,
},
["Permanent Feign Death（Burned, Fel）"] = {
186571,
239512,
241337,
},
["Stun（Kneeling）"] = {
186573,
},
["釋放生還者"] = {
186585,
},
["The Queen's Grace Loom: Completion Conversation"] = {
186586,
},
["投擲魔法之沙"] = {
186592,
},
["Cosmetic - Fel Chain to demon"] = {
186595,
},
["跳到中間"] = {
186597,
},
["Bottom of Cliff Conversation"] = {
186598,
224945,
},
["Decaying Blast"] = {
186599,
186600,
186601,
186602,
},
["裂地浩劫之石"] = {
186608,
215350,
},
["Ashran Dominance Weekly"] = {
186626,
186829,
190538,
190539,
},
["開啟結界石"] = {
186628,
},
["Drain Summoners Visual"] = {
186632,
},
["咕嚕呣葛葛…"] = {
186637,
},
["銳利巨齒"] = {
186639,
277077,
387473,
},
["急爆火焰彈"] = {
186652,
},
["Mythic Add Timer"] = {
186659,
},
["荒疫感染"] = {
186665,
},
["燃燒火焰彈"] = {
186667,
},
["攜帶"] = {
186669,
186677,
186678,
360356,
368497,
369324,
},
["飛到魔魂堡"] = {
186671,
186709,
227214,
227218,
},
["放下"] = {
186672,
285498,
285683,
285711,
290293,
356358,
376113,
426814,
436096,
1214626,
},
["Test Teleport"] = {
186673,
},
["撼地撞擊"] = {
454889,
454891,
},
["反應式火焰彈"] = {
186676,
},
["反應之躍"] = {
186680,
},
["反應毀滅"] = {
186681,
},
["戰刃"] = {
186685,
195304,
},
["蟲熊吃鳥"] = {
186690,
},
["Tanaan Wave Event: Summon Scene 1"] = {
186698,
},
["清除水晶"] = {
186703,
},
["獲得卡拉的祝福"] = {
186708,
},
["Plague Pack"] = {
186725,
204400,
},
["揭開瘡疤"] = {
186730,
197381,
},
["Force Tailoring"] = {
186732,
},
["手工絲織長袍"] = {
186738,
},
["灰燼使者的審判"] = {
186742,
186743,
186753,
186759,
},
["燒毀疫病槽"] = {
186746,
186747,
186748,
},
["元素活化"] = {
186756,
},
["Play Client-Side Scene: DH Camp Explosion"] = {
186760,
},
["符線絲織長袍"] = {
186763,
},
["符線絲織護腕"] = {
186764,
},
["Ashran Dominance Repeatable"] = {
186765,
186830,
190540,
190541,
},
["著陸"] = {
186766,
230385,
249569,
286372,
350452,
375670,
400894,
},
["Holloway Event Tracking Aura"] = {
186769,
},
["DH Camp Explosion（Event）"] = {
186771,
},
["惡魔感化"] = {
186772,
186774,
186891,
187696,
187783,
192174,
},
["神聖暴風"] = {
186773,
},
["Divine Tempest"] = {
186775,
},
["Gorebound Spirit Cosmetics"] = {
186776,
},
["援助獸人群眾"] = {
186782,
},
["大領主的迴響"] = {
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
["基礎絲織長袍"] = {
186799,
},
["鑲邊絲織長袍"] = {
186801,
},
["手工絲織包"] = {
186803,
},
["德拉諾的祝福"] = {
186809,
},
["雙重拳擊"] = {
324779,
324781,
351972,
351975,
},
["Target Filter Aura"] = {
186817,
},
["靈魂收藏"] = {
186819,
186910,
186913,
},
["Cosmetic - Fel Barrier"] = {
186831,
},
["砲彈震擊"] = {
186850,
186862,
186869,
},
["召喚雷擊"] = {
186871,
},
["Summon Frostmourne Bunny"] = {
186886,
},
["霜之哀傷轉移"] = {
186888,
},
["Frostmourne Aura"] = {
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
["強力噴濺"] = {
186897,
},
["巫妖王之聲"] = {
186904,
},
["議會傳送"] = {
186905,
},
["無止加速"] = {
186907,
},
["腐化的靈魂能量周期"] = {
186908,
},
["奈薩斯傳送"] = {
186909,
},
["瑪諾洛斯傳送"] = {
186911,
},
["黑暗之門傳送"] = {
186912,
},
["吊索"] = {
186915,
191711,
363650,
377862,
},
["1% Credit"] = {
186916,
},
["建造傳送門"] = {
186922,
},
["Cosmetic - Void Beam"] = {
186924,
468961,
},
["伸張正義"] = {
186927,
264677,
264685,
},
["聖光恩典"] = {
186930,
216327,
250290,
},
["Test Invisibility"] = {
186933,
},
["擁抱聖光"] = {
186934,
},
["晉見王者"] = {
186935,
},
["灰燼使者的自由"] = {
186938,
186939,
186940,
},
["大領主的審判"] = {
186941,
231738,
231790,
383271,
449198,
},
["灰燼之刃守護者"] = {
186944,
},
["Frost Death Knight - Dalaran Aura"] = {
186946,
},
["Docks Built Kill Credit"] = {
186948,
191501,
},
["檢查碼頭是否已建造完成"] = {
186949,
191500,
},
["虛空死亡平面"] = {
186954,
190798,
190799,
190802,
},
["艾雪笛爾的眷顧"] = {
186962,
187785,
},
["夢境形態"] = {
186963,
},
["志士之力"] = {
186964,
},
["志士之智"] = {
186965,
},
["P2 Transform"] = {
186966,
},
["志士之擊"] = {
186972,
},
["Item - Priest T18 Shadow 2P Bonus"] = {
186980,
},
["Item - Priest T18 Shadow 4P Bonus"] = {
186981,
},
["溝通中"] = {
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
},
["飛舞魔刃"] = {
186988,
186990,
186991,
186992,
},
["致命毒箭"] = {
186989,
},
["排除"] = {
186995,
255580,
302155,
302156,
},
["Thisteleaf Sprite Capture Dragon"] = {
186996,
},
["Summon Thisteleaf Capture"] = {
186997,
},
["納夏爾之顎部落佇列"] = {
186998,
228560,
},
["朝向目標"] = {
187007,
433280,
},
["持續召喚克羅雷"] = {
187009,
},
["取消召喚克羅雷"] = {
187010,
},
["惡魔傳送門啟動"] = {
187012,
},
["虛無傳送門啟動"] = {
187013,
},
["骨頭爆炸"] = {
187021,
1287854,
},
["Despawn Image"] = {
187024,
},
["大地碎擊"] = {
187032,
188160,
410219,
},
["虛空重量"] = {
187049,
},
["燃燒軍團印記"] = {
187051,
},
["織品染色"] = {
187055,
187061,
},
["琥珀染料"] = {
187056,
},
["Dye Bunny Visual"] = {
187057,
187063,
},
["絲織兜帽襯裡"] = {
187058,
},
["絲織兜帽：外層"] = {
187059,
},
["手工絲織兜帽"] = {
187060,
},
["硫磺綠色染料"] = {
187062,
},
["絲織護腕襯裡"] = {
187064,
},
["絲織護腕：外層"] = {
187065,
},
["精工絲織護腕"] = {
187066,
},
["刮鬍子"] = {
187067,
},
["傳奇生成法力周期"] = {
187070,
},
["Item - LFR T18 Cloth DPS 2P Bonus"] = {
187075,
},
["扭曲心志"] = {
187076,
},
["Item - LFR T18 Cloth DPS 4P Bonus"] = {
187079,
},
["傳送：艾蘇納"] = {
187087,
},
["TEST Undying Salvation TEST"] = {
187088,
},
["淨化光環"] = {
187089,
},
["暗影殘留"] = {
187100,
},
["已摧毀虛空聚焦石"] = {
187102,
},
["Citadel Kill Credit via Player"] = {
187104,
},
["Clear Assault Base Tracking Quests"] = {
187109,
},
["煉獄火末日使者生成"] = {
187111,
},
["召喚夢魘水元素"] = {
187116,
},
["淨化大鍋"] = {
187118,
},
["傳送到雷霆圖騰"] = {
187119,
207954,
207955,
},
["傳送到雷霆圖騰基地"] = {
187120,
},
["淨化死亡沼澤"] = {
187125,
},
["豎起屏障"] = {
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
["魔化壁壘"] = {
187145,
254356,
},
["魔化之風"] = {
187147,
215125,
215142,
},
["Artifact Class Shrine Teleport Storage Aura I"] = {
187149,
},
["地獄火珠寶"] = {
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
["血光榮耀"] = {
187175,
187177,
},
["Blood Honor: Heartbeat Ping"] = {
187176,
},
["血光榮耀：完成"] = {
187178,
},
["血腥惡魔"] = {
187179,
},
["阿古斯之光/黎明升起"] = {
187184,
},
["阿古斯之光"] = {
187185,
187186,
},
["阿古斯之光：消失"] = {
187187,
},
["死亡沼澤之霧"] = {
187189,
},
["犧牲聖禦"] = {
187190,
},
["殘暴斬擊"] = {
187191,
},
["Force Cast - \"Cleansing the Fountains\" [WIP]"] = {
187193,
},
["致殘斬擊"] = {
187194,
194584,
212755,
277479,
381519,
455865,
},
["魔化回饋"] = {
187196,
},
["黎明升起"] = {
187198,
187199,
},
["黎明升起：升起"] = {
187200,
},
["Summon VFX - Cleansing the Fountain"] = {
187201,
},
["虔誠守護"] = {
187202,
187215,
},
["極度混沌"] = {
187204,
187209,
},
["Devout Protection: Heartbeat Ping"] = {
187211,
},
["虔誠守護：誓縛"] = {
187214,
},
["Summon Nathanos Taxi 1"] = {
187217,
},
["霜之哀傷終章光環"] = {
187222,
},
["鯨鯊啃咬"] = {
187224,
297429,
},
["紫色模式"] = {
187225,
},
["Summon Invisible Player Vehicle"] = {
187227,
187280,
},
["被長矛殺死"] = {
187234,
300998,
301170,
304956,
},
["Lodestone Cosmetics"] = {
187236,
187992,
},
["Larry Test Swarm"] = {
187245,
},
["TEST Vision of Death"] = {
187246,
},
["大法師之韌"] = {
187247,
},
["虛空風暴"] = {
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
},
["紫晶覺醒"] = {
187251,
},
["艾格文之令"] = {
187264,
},
["聖光降臨"] = {
187267,
},
["Felblood Fountain - Impact"] = {
187270,
},
["Wicked Strike Test"] = {
187271,
},
["以太靈敏"] = {
187276,
},
["召喚瑟萊希亞"] = {
187279,
},
["艾格文之憤"] = {
187287,
},
["以三為多"] = {
187292,
215463,
264354,
264774,
},
["召喚奧肯"] = {
187296,
},
["潔爾‧河鬃就在附近"] = {
187298,
},
["無所不在"] = {
187301,
},
["彈幕奔流"] = {
187304,
},
["易爆木桶"] = {
187308,
1232751,
},
["能量湧現"] = {
187310,
321752,
1221071,
},
["秘法淨化"] = {
187313,
},
["守護者之力"] = {
187318,
},
["艾格文之怒"] = {
187321,
},
["Get to High Ground - Resolve"] = {
187324,
211009,
},
["光之緞帶"] = {
187326,
},
["轟"] = {
233546,
},
["Summon -  Ashildir - Quest Defeat Gatekeeper"] = {
187345,
},
["強力旋刃連擊"] = {
187347,
},
["灰燼使者之力"] = {
187348,
192717,
192719,
192721,
},
["踢薊葉點心"] = {
187351,
},
["對火砲發出信號"] = {
187353,
187354,
},
["神秘幻象"] = {
187358,
},
["Summon Cannon Bunnies"] = {
187357,
187419,
187476,
},
["Summon - Storm Dragon - \"Defeat the Gatekeeper:Awaken the Gatekeeper\""] = {
187360,
},
["Cannon Bunny Fire"] = {
187361,
187415,
187472,
},
["Cosmetic - Fel Barrier Explosion"] = {
187362,
},
["Visual - Storm Dragon Breath"] = {
187363,
},
["Summon Left Cannon Bunny"] = {
187366,
187416,
187473,
},
["Summon Right Cannon Bunny"] = {
187367,
187417,
187474,
},
["Summon Center Cannon Bunny"] = {
187368,
187418,
187475,
},
["Door Opener Test"] = {
187369,
},
["不穩定的裂縫"] = {
187370,
219290,
387979,
387983,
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
["The Invasion Begins: Quest Accept"] = {
187379,
},
["The Invasion Begins: Summon Wrath Warrior"] = {
187382,
},
["混沌彈幕"] = {
187385,
187412,
387984,
387986,
},
["召喚腥風"] = {
187387,
},
["射出繩鉤"] = {
187388,
187390,
187391,
},
["攻擊建築"] = {
187389,
},
["惡魔劫奪者生成傳送門"] = {
187392,
},
["Fire Bunny Effect"] = {
187397,
},
["靈魂能量"] = {
362404,
},
["Bradensbrook - Dead Falcon Conversation"] = {
187401,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Leaving"] = {
187403,
},
["視覺效果"] = {
187404,
200882,
292930,
306443,
306939,
306950,
306951,
315501,
315503,
315693,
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
["召喚達古爾"] = {
187405,
},
["寒冰皇冠的呼喚"] = {
187409,
},
["肥龍在天"] = {
187411,
187414,
},
["Begin Tanaan Invasion 2"] = {
187413,
},
["劫奪衝擊"] = {
187420,
187421,
},
["怨靈電擊槍"] = {
187422,
},
["Gryphon Melt"] = {
187423,
187424,
},
["纏鬥"] = {
274514,
274515,
},
["腐敗之力"] = {
187427,
},
["赫德夏爾號角"] = {
187429,
},
["Item - LFR T18 Cloth Healer 4P Bonus"] = {
187430,
},
["薊葉猛衝"] = {
187432,
},
["Item - LFR T18 Leather Caster DPS 4P Bonus"] = {
187435,
},
["Throw Nightmare Bomb Aura"] = {
187437,
},
["Reverse Cast Summon Nyandra"] = {
187438,
},
["艾格文的影像"] = {
187443,
187452,
},
["注入神兵之力"] = {
187446,
187447,
},
["召喚卓哥‧黑石"] = {
187467,
},
["處決者傳送門"] = {
187478,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene"] = {
187479,
},
["迷失靈魂"] = {
187481,
415007,
},
["頭骨碎裂"] = {
187486,
},
["踢蘑菇"] = {
187487,
},
["觸發點"] = {
187509,
203723,
},
["Vehicle and Rider Share Health"] = {
187533,
},
["機械松鼠形態"] = {
187542,
},
["設置炸藥"] = {
261765,
273176,
273177,
},
["下一個受害者"] = {
187549,
187739,
188013,
188014,
},
["違抗"] = {
187556,
354055,
},
["Black Hole Beam Visual"] = {
187557,
},
["夢魘衝擊"] = {
214711,
},
["還原"] = {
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
["Collect Sample Aura"] = {
187597,
187662,
},
["Item - LFR T18 Leather Healer 4P Bonus"] = {
187604,
},
["瑪勒斯"] = {
187806,
},
["山塔斯"] = {
187808,
},
["伊澤拉勒斯"] = {
187807,
},
["玩圖騰遊戲"] = {
187627,
},
["圖騰影響"] = {
187628,
},
["無瑕的致命一擊塔岩"] = {
187634,
},
["無瑕的加速塔岩"] = {
187635,
187637,
187756,
},
["無瑕的精通塔岩"] = {
187636,
},
["無瑕的臨機應變塔岩"] = {
187639,
},
["無瑕的耐力塔岩"] = {
187640,
},
["幻影造物"] = {
187643,
187644,
187669,
187670,
187672,
187674,
},
["放血撲襲"] = {
187645,
187647,
},
["魔化癒合"] = {
187649,
},
["Apexis Crystal Credit"] = {
187666,
},
["火焰專注"] = {
187673,
},
["艾格文的靈力"] = {
187680,
210847,
},
["Summon Gemcutter Construct"] = {
187679,
},
["魔焰木箱"] = {
187683,
187692,
187721,
},
["Sylvanas Talk 01"] = {
187684,
},
["Item - LFR T18 Mail Agility 4P Bonus"] = {
187688,
},
["Rune Deleted"] = {
187693,
},
["封口"] = {
187707,
282220,
},
["橫劈"] = {
187708,
205435,
220913,
231006,
270544,
285681,
},
["NLC Fight Pacing Tester"] = {
187712,
},
["鷹身人的詛咒"] = {
187713,
},
["DH_Template_WeaponAndGlobal"] = {
187723,
},
["召喚華爾琪拉"] = {
187735,
},
["Sylvanas Talk 02"] = {
187736,
},
["Binding Eyir"] = {
187740,
},
["召喚黑暗華爾琪"] = {
187746,
187747,
},
["覺醒火盆"] = {
187759,
187761,
},
["Trash Event Visual"] = {
187752,
},
["垃圾事件巡者成長"] = {
187758,
},
["敲敲"] = {
187762,
},
["Shadow Channeling 2"] = {
187764,
},
["放下蠟燭"] = {
187765,
},
["召喚維酷亡魂"] = {
187771,
},
["我是雷霆王長矛"] = {
187772,
},
["天生的獵人：任務完成"] = {
187774,
},
["折磨飛彈"] = {
187775,
352632,
353045,
},
["Item - LFR T18 Mail Caster 4P Bonus"] = {
187778,
},
["_JKL守衛死亡錯誤"] = {
187779,
},
["志士之念"] = {
187780,
},
["Summon Spear Vehicle"] = {
187781,
},
["Cancel Aura - Area Trigger Cosmetics"] = {
187784,
},
["對卡爾奈保持中立"] = {
187786,
},
["牢籠光束"] = {
187790,
187796,
},
["Holding a Spear"] = {
187792,
205449,
},
["Event - Start Amulet Fight"] = {
187795,
},
["Event - End Amulet Fight"] = {
187799,
},
["Jump to Prot Scenario"] = {
187803,
},
["Chosen Visual"] = {
187804,
225330,
},
["狂怒衝鋒"] = {
187814,
187815,
},
["捲曲鏈繩"] = {
187817,
},
["束緊鎖鏈"] = {
187818,
},
["打破月井罐子"] = {
187820,
},
["Scene: Demon Scout at Tomb"] = {
187823,
},
["艾雪笛爾的祝福"] = {
187826,
},
["召喚艾雪笛爾"] = {
187829,
187830,
187831,
187832,
187858,
192298,
192470,
},
["Summon Nathanos Taxi 2"] = {
187838,
},
["Summon Levitate Bunny"] = {
187860,
192666,
192667,
228702,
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
["Summon Nathanos Taxi 3"] = {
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
["閃電轟擊"] = {
193730,
},
["Item - Druid T18 Balance 2P Bonus"] = {
187875,
},
["Item - Druid T18 Balance 4P Bonus"] = {
187877,
},
["虛無注視"] = {
310390,
310393,
310396,
310404,
},
["Shadow Beam Cosmetic 2"] = {
187882,
},
["暈眩箭"] = {
432989,
},
["凍痕"] = {
187894,
201142,
},
["災變消亡"] = {
337336,
},
["炫光魔棒"] = {
188095,
},
["Vault Phase Prereq"] = {
187962,
},
["Cosmetic Shoot"] = {
187966,
},
["Despawn Visual"] = {
187968,
201956,
},
["瘋狂巨怪"] = {
187970,
187981,
},
["Kill Credit: Spiritwalker Ebonhorn"] = {
187971,
},
["炫光魔棒分數"] = {
187974,
},
["Ready to Forge Credit"] = {
187977,
},
["Seek the Fragments - Abandon Cleanup"] = {
187978,
},
["炫光魔棒尺寸"] = {
187980,
},
["充能磁石"] = {
280634,
404669,
},
["Khadgar Intro Convo"] = {
187989,
},
["毀滅者傳送門"] = {
187993,
},
["摧毀蠟燭"] = {
188001,
},
["殘暴怒吼"] = {
188004,
188012,
},
["Nightmare Candle Aura"] = {
188005,
},
["秘法彈射"] = {
188006,
1223800,
},
["Summon Nathanos Taxi 4"] = {
188007,
},
["原生魔法藥水"] = {
188151,
188152,
188153,
188155,
188178,
188227,
188854,
188856,
},
["雪崩藥劑"] = {
188416,
},
["Icecrown - Mograine Ping"] = {
188022,
},
["Cosmetic - Demon Cart"] = {
188025,
},
["煉獄鍊金石"] = {
237235,
},
["致命恩典藥水"] = {
208646,
208653,
},
["遠古戰役藥水"] = {
233150,
},
["Cosmetic Dressing - Havi"] = {
188032,
},
["靈魂大鍋"] = {
188115,
},
["召喚塔爾達茲"] = {
188037,
189977,
},
["繁星閃耀"] = {
188038,
},
["Summon Player Vehicle"] = {
188041,
},
["粼光祝福"] = {
188042,
188051,
},
["浸在月之水"] = {
188044,
},
["擊倒巨龍"] = {
188047,
},
["拷問惡魔：大師光環"] = {
188049,
},
["Summon Spikes Scene"] = {
188050,
},
["發送試煉開始事件"] = {
188052,
},
["Generic Quest Zone-Specific 23 Invisibility"] = {
188055,
},
["掩護"] = {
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
["灼熱鞭笞"] = {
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
["允許混沌風暴"] = {
188062,
},
["濕透月之水"] = {
188066,
},
["拾取武裝"] = {
188067,
188068,
188074,
},
["Orb of Destruction Visual"] = {
188069,
},
["捏碎"] = {
188081,
},
["落單的鯊魚"] = {
188094,
188096,
},
["獄織"] = {
188087,
},
["精靈祝福"] = {
188086,
},
["強力惡魔打擊"] = {
188092,
418464,
},
["盾躍"] = {
188098,
},
["致命傷口"] = {
188099,
287672,
},
["Spawn - Nature Explosion"] = {
188102,
},
["Cosmetic - Wyrmtongue Pack Visual"] = {
188107,
},
["穢邪熔煉"] = {
188108,
},
["黑羽墓園"] = {
188110,
},
["Send Demon Boss Spawn Shout Event"] = {
188111,
},
["拷問惡魔：結果1"] = {
188118,
},
["拷問惡魔：結果2"] = {
188119,
},
["拷問惡魔：結果3"] = {
188120,
},
["End Scene"] = {
188121,
239198,
239200,
239497,
239498,
240181,
},
["拷問惡魔：結果4"] = {
188122,
},
["亡者之焰"] = {
188154,
188161,
},
["灼熱鞭笞格擋"] = {
188157,
},
["騾踢"] = {
188165,
},
["驟燃餘燼"] = {
188168,
},
["銳利岩片"] = {
188207,
197920,
},
["個人聚光燈"] = {
188175,
},
["Bleeding Dreadlord Interact"] = {
188174,
},
["風暴條"] = {
188179,
},
["暗影步"] = {
254993,
},
["Sylvanas Talk 03"] = {
188184,
},
["風暴控制器減少"] = {
188186,
},
["風暴能量減少"] = {
188187,
},
["風暴能量增加"] = {
188188,
},
["Item - Hunter T18 Marksmanship 2P Bonus"] = {
188190,
},
["Item - Hunter T18 Marksmanship 4P Bonus"] = {
188191,
},
["Clue 3"] = {
228939,
},
["Clue 3: Kill Credit"] = {
188195,
},
["Collision Area Trigger"] = {
188197,
200116,
200126,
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
["已收集的骨髓"] = {
188209,
},
["風暴震擊"] = {
1278253,
},
["珍娜‧普勞德摩爾"] = {
283992,
},
["丟擲骨髓"] = {
188218,
188219,
},
["投擲炸藥箱"] = {
188221,
},
["_JKL Mushroom Test"] = {
188222,
},
["魔化殘渣"] = {
221676,
},
["真理之劍"] = {
188233,
188377,
},
["Mild Spotlight"] = {
188234,
},
["Fel Beam Channel"] = {
188237,
},
["Launch The Warglaives of Kil'Jaeden Scenario"] = {
188242,
},
["破壞神歡呼"] = {
188243,
},
["追隨者：『受難者』奧翠司"] = {
188249,
188388,
},
["高壓熔爐"] = {
192039,
194487,
},
["破冰器"] = {
377105,
},
["Ghostly Cosmetic"] = {
188272,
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
336751,
414412,
425486,
429079,
431487,
474318,
1295163,
},
["USed for Fel Rangari Anaara so She Doesn't Re-sTealth"] = {
188274,
},
["Priestess Heal"] = {
188285,
},
["強化火焰彈"] = {
188294,
},
["噴濺的沼澤死水"] = {
188295,
},
["呼叫腥風"] = {
188296,
},
["腐木光束"] = {
188354,
},
["[UNUSED]Dark Revelations: Summon Stellagosa Ride"] = {
188357,
},
["Fel Cauterize Target"] = {
188359,
},
["Create Shipment - Shipyard - Transport - Both - Tutorial"] = {
188361,
},
["解散"] = {
188362,
223766,
223815,
223868,
244474,
1244485,
1244486,
1244491,
1244492,
},
["噓…"] = {
188363,
},
["熔渣陷阱"] = {
188364,
188373,
188376,
},
["暗影火焰"] = {
188366,
},
["風暴充能"] = {
391989,
394572,
394581,
439476,
},
["杜洛坦說話"] = {
188374,
},
["風暴控制器增加"] = {
188379,
},
["瑪拉達爾說話"] = {
188382,
},
["真實之池"] = {
188383,
},
["籃球"] = {
188390,
393253,
},
["召喚尼斯蘭德瑪斯"] = {
188392,
188420,
188459,
188525,
188707,
188717,
188824,
},
["失神狂擊"] = {
188394,
188396,
},
["魔焰營火"] = {
188409,
},
["風暴之息"] = {
311163,
},
["Launch The Blades of the Fallen Prince Scenario"] = {
188406,
},
["嘲諷女盾侍"] = {
188407,
},
["召喚『受難者』奧翠司"] = {
188415,
222927,
},
["坐騎突擊獅鷲獸"] = {
188417,
},
["召喚奧翠司"] = {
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
["釋放巨鷹"] = {
188432,
},
["暗影漩渦洞口"] = {
188433,
},
["受困飛鷹"] = {
188434,
},
["Allari the Souleater: Scythe of Souls Beam"] = {
188437,
},
["現實波動"] = {
188441,
},
["與槍共飲"] = {
188442,
},
["巨鉗"] = {
188446,
},
["踢鯉魚"] = {
188447,
196798,
296563,
},
["虛空控制器"] = {
188451,
},
["棘刺甲殼"] = {
456124,
},
["殘缺之死"] = {
188457,
},
["Free Prisoner 3"] = {
188463,
},
["Creature: Epic Flight Form（NE）"] = {
188464,
235571,
},
["誘蟲噴霧器"] = {
188465,
190419,
190420,
204484,
},
["血月之力"] = {
188467,
},
["虛空控制指示"] = {
188468,
},
["荊棘風暴"] = {
188470,
188471,
},
["Play Client-Side Scene: 7.0 Camera Test"] = {
188473,
189230,
},
["魔化感染"] = {
188479,
188483,
235438,
235504,
235517,
},
["召喚敵方幼蟲"] = {
188481,
188487,
190421,
},
["魔化之病"] = {
188484,
},
["魔化引導"] = {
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
["強力魔化衝擊"] = {
188488,
},
["憤怒吟唱"] = {
188489,
188491,
389275,
389276,
},
["Summon Invasion Bat Taxi"] = {
188497,
188540,
},
["靈視"] = {
188501,
199461,
199490,
202688,
215725,
220239,
220243,
233028,
284884,
320379,
1251417,
1268900,
},
["召喚艾萊莉"] = {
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
["葛拉格拉潰擊"] = {
188510,
188511,
188516,
},
["Vision Aura"] = {
188521,
191575,
191576,
},
["召喚伊利達瑞"] = {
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
["Hexing Harpies: Hexbag Explosion"] = {
188535,
},
["Meeting With the Queen: Ritual Complete"] = {
188539,
},
["NPC重擊者"] = {
188549,
},
["Cosmetic - Fel Fire Channel Omni [Allow While Invisible]"] = {
188553,
},
["Eredar Summoner: Fel Channel Omni"] = {
188560,
},
["靈魂囚牢"] = {
188567,
193166,
241207,
},
["Black Rook Micro Boss Health Dummy 01"] = {
188569,
},
["傾覆！"] = {
188570,
},
["釋放瘋狂"] = {
188571,
188578,
188605,
188612,
188619,
},
["Black Rook Micro Boss Fight Dummy"] = {
188572,
},
["NPC Threat Passive Effect"] = {
188581,
},
["NPC Threat Passive"] = {
188582,
},
["召喚潔爾‧河鬃"] = {
188583,
},
["焦皮巨人"] = {
188587,
},
["複製我！"] = {
282453,
321748,
434650,
1223732,
},
["贊瑪諾洛斯尖塔"] = {
188611,
},
["目標守護"] = {
188617,
},
["夢魘幻象出生"] = {
188620,
},
["Vengeance Cosmetic"] = {
188621,
},
["野性腐化"] = {
188622,
},
["Velhari Cosmetic"] = {
188623,
},
["重斬"] = {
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
["Black Rook Micro Boss Fight Conversation 02"] = {
188628,
},
["Black Rook Micro Boss Fight Conversation 03"] = {
188631,
},
["維酷盾牌訓練"] = {
188635,
},
["碎骨猛擊"] = {
188639,
},
["地護之力"] = {
188647,
},
["暴風雨圖騰火焰奔騰"] = {
188650,
},
["咆哮迴盪"] = {
188651,
},
["Fixate Periodic"] = {
188654,
},
["找到瑪翼夫"] = {
188657,
188684,
},
["Before We're Overrun: Brood Queen Tyranna's Teleport"] = {
188658,
},
["追隨者：『噬魂者』艾萊莉"] = {
188659,
},
["6.2 - Tanaan Invasion - Boat Scene - Taxi"] = {
188661,
},
["永世飢渴"] = {
216758,
337381,
1268903,
},
["反魔盾牌"] = {
188672,
203234,
},
["夢魘折磨"] = {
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
["元素蒸餾"] = {
188676,
},
["Generic - 1s Fade In"] = {
188678,
},
["生存意志"] = {
188683,
},
["無極堅毅"] = {
188692,
},
["Eye On the Prize: Doomguard Eradicator's Soul"] = {
188695,
},
["致命暗影"] = {
188700,
341202,
350964,
},
["漂浮的牛頭人嬰兒"] = {
188702,
},
["召喚塔南護草人"] = {
188705,
},
["強制召喚塔南護草人"] = {
188706,
},
["Shadow Channeling 2 Large"] = {
188711,
},
["6.2 - Tanaan Invasion - Boat Scene - A - Play Scene Arriving"] = {
188712,
},
["黑引信護衛"] = {
188713,
188716,
},
["召喚艾笛"] = {
188720,
194936,
194964,
194977,
},
["艾笛在附近"] = {
188723,
194937,
194963,
194978,
},
["鯉魚"] = {
188729,
188740,
281597,
304618,
},
["機械戰鬥服"] = {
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
["鯉魚區域檢查"] = {
188748,
262756,
},
["精鍊贊吉爾精華"] = {
188755,
},
["Cosmetic - Structure Explosion Nova"] = {
188760,
},
["染血追蹤者"] = {
188767,
},
["塔南獎勵"] = {
188772,
},
["水下爆彈"] = {
188773,
},
["維酷神威"] = {
188778,
188783,
189041,
189046,
},
["Eyir Visual Effect"] = {
188780,
},
["P4 Skybox"] = {
188781,
},
["召喚石像鬼追兵"] = {
188785,
188786,
},
["拾取"] = {
188791,
361181,
1302186,
},
["去除夜魂的標記"] = {
188797,
188798,
},
["Force Alchemy"] = {
188799,
},
["狂野轉化"] = {
224505,
224506,
},
["辛德蕾爾的視線"] = {
188817,
},
["召喚獵人寵物"] = {
188819,
189436,
193916,
},
["[TEMP]Inferno Peak: Fel Lava Pillar Cosmetic"] = {
188827,
},
["尋寶之旅"] = {
188830,
188844,
},
["掠食咆哮"] = {
188833,
},
["Megalomania [PH Effects]"] = {
188835,
},
["蘑菇酒副作用"] = {
188840,
},
["強化物品"] = {
189832,
189833,
301708,
},
["Masochism [PH Effects]"] = {
188848,
},
["Blood Splatter Spawn"] = {
188847,
},
["Panic [PH Effects, PH Icon]"] = {
188849,
},
["奈薩里奧的巢穴"] = {
188860,
},
["傳送至軍團世界"] = {
188861,
},
["6.2 - Tanaan Invasion - Boat Scene - H - Play Scene Leaving"] = {
188862,
},
["鬼魅光環"] = {
188874,
205543,
205544,
227526,
230196,
236752,
329441,
1286911,
},
["Summon Theryssia: AI Cast"] = {
188877,
},
["Permanent Feign Death（NO Stun, Untrackable, Immune）"] = {
188885,
193048,
193842,
294598,
311106,
321120,
407682,
413028,
},
["召喚貪噬靈魂潛獵者"] = {
188890,
188891,
},
["召喚機械小陸行鳥"] = {
188897,
},
["Legion Ship Cosmetic"] = {
188899,
201057,
207004,
213496,
217825,
235782,
},
["魔能砲擊"] = {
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
["翻新"] = {
188903,
},
["Critter Kill Credit"] = {
188906,
},
["召喚看守傀儡"] = {
188910,
188916,
188917,
},
["天角部族火焰"] = {
188911,
188914,
},
["移除辛德蕾爾之視"] = {
188915,
},
["握槍"] = {
188921,
188943,
},
["傳送至魔魂堡"] = {
188922,
},
["鍋爐催化劑"] = {
188932,
188990,
188991,
189007,
},
["Cosmetic - Falling Green Motes"] = {
188940,
},
["碰"] = {
188947,
422316,
424518,
1219727,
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
["耗竭靈魂"] = {
188998,
},
["DH Camp Explosion"] = {
189002,
},
["Eyir Teleport"] = {
189005,
},
["Eyir Teleport Trigger"] = {
189006,
},
["火槍發射"] = {
189011,
189021,
},
["葛雷邁恩檢查"] = {
189014,
},
["希瓦娜斯檢查"] = {
189015,
},
["Cosmetic Main Hand"] = {
189028,
},
["葛雷邁恩戰鬥"] = {
189033,
},
["耐祖奧強化霜之哀傷"] = {
189034,
},
["有刺彎劍"] = {
189035,
},
["淨化的月菇"] = {
189036,
},
["匿蹤陷阱"] = {
189039,
189050,
},
["Dragon Breath Trigger"] = {
189045,
190178,
190564,
190565,
190566,
190749,
190750,
},
["影魔轉換"] = {
189047,
},
["Greymane Death"] = {
189051,
},
["射擊葛雷邁恩"] = {
189058,
190054,
},
["大地之鱗"] = {
189059,
189064,
203559,
},
["魔慾"] = {
189061,
},
["閃電漩渦"] = {
461081,
461085,
},
["漩渦召喚"] = {
189078,
},
["狂敲猛打"] = {
189079,
189282,
189284,
189788,
189791,
189793,
189798,
189801,
1263444,
},
["寒冽如冰"] = {
189080,
242100,
},
["Cosmetic - Fel Cloud"] = {
189081,
},
["風徑"] = {
189086,
},
["西風殺"] = {
189089,
},
["左右連擊"] = {
189092,
284135,
341542,
381822,
},
["符能滿載"] = {
189097,
},
["依生命力上限給予入侵點數"] = {
189103,
},
["煉獄轟擊"] = {
189110,
189111,
226778,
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
["特技打擊"] = {
189116,
189121,
455143,
455144,
},
["疾行之魂"] = {
189117,
},
["將戰士傳送至夢魘"] = {
189125,
},
["護符夢魘"] = {
189126,
},
["Cosmetic - Fel Crystal Explosion"] = {
189127,
229003,
},
["Cosmetic - Fel Crystal Explosion Nova"] = {
189128,
},
["將戰士傳送回護符"] = {
189130,
},
["抵抗"] = {
365499,
1310550,
},
["Legion Power Source Active Aura"] = {
189136,
},
["Destroy Legion Structure Test"] = {
189140,
},
["屍骨無存"] = {
189144,
},
["剃骨冰寒"] = {
189147,
},
["製造引爆器"] = {
189152,
},
["AI Cast: Reading"] = {
189153,
},
["冰體凍血"] = {
189154,
},
["死亡慟哭"] = {
194684,
},
["Walls"] = {
189161,
},
["Ship Proximity Aura"] = {
189162,
},
["寒冬死寂"] = {
189164,
287250,
},
["消除建築"] = {
189167,
},
["壓制之風"] = {
189168,
},
["宿命之聲"] = {
189173,
},
["發射瘟疫桶"] = {
189176,
},
["燃燒軍團擊殺進度條"] = {
189177,
},
["撿起瘟疫桶"] = {
189178,
217948,
},
["鏡像護罩"] = {
189180,
204917,
},
["復甦聽命"] = {
189181,
},
["冰凍之魂"] = {
189184,
204957,
},
["體溫驟降"] = {
189185,
212307,
},
["冰晶劍刃"] = {
189186,
205159,
205160,
},
["見到帕林教授工作中"] = {
189191,
},
["Launch Test Faction Scenario"] = {
189195,
},
["COMING SOON!!!!"] = {
189196,
189220,
},
["護禦光束"] = {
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
["召喚德拉諾傳送門"] = {
189212,
},
["Encounter Botanist TRACKING"] = {
189214,
},
["傳送出胃部"] = {
189221,
},
["Darkfeather Valley Phase"] = {
189224,
},
["火鳥"] = {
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
["十字弓射擊"] = {
189241,
194155,
},
["陷阱重置"] = {
189249,
189253,
},
["山嶺徘徊者"] = {
189252,
235519,
239577,
},
["終章"] = {
189256,
},
["Tortured Essence Cosmetics"] = {
189257,
},
["裂魂"] = {
204909,
217996,
428517,
},
["Enter the Illidari: Ashtongue - Play Scene"] = {
189261,
},
["腐化的源生方尖碑"] = {
189428,
},
["葛雷邁恩的狂亂"] = {
189270,
189271,
189630,
},
["Summon Bat Taxi"] = {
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
["開始碎冰者的遺贈事件"] = {
189274,
},
["天火落下"] = {
189275,
},
["NPC Control Aura"] = {
189283,
},
["煉獄火殘骸"] = {
189285,
},
["磨碎"] = {
189287,
},
["軍團怒火"] = {
189291,
},
["叢林之王"] = {
189325,
189326,
203052,
203059,
203080,
429075,
},
["靈敏心智"] = {
189375,
},
["轉換為征服點數"] = {
189420,
},
["[DND] Launch"] = {
189423,
},
["要塞水雷標記"] = {
189437,
},
["揚帆"] = {
189438,
},
["擊打守衛"] = {
189441,
},
["Saber Visual Aura"] = {
189442,
},
["銳利寒冰"] = {
189445,
189487,
211067,
232660,
},
["夢境之泉"] = {
189446,
210743,
210832,
},
["軍團 - 從傳送門生成"] = {
189447,
},
["夢境複製吸收"] = {
189449,
},
["小型寶藏"] = {
189461,
},
["召喚小型寶藏"] = {
189462,
189485,
},
["Within Gorefiend Playspace"] = {
189465,
},
["揭露瓦瑞迪斯‧魔魂"] = {
189475,
189501,
},
["扭曲夢境"] = {
189479,
189625,
},
["鬃毛熊"] = {
189481,
201285,
},
["夢之型態"] = {
189483,
},
["召喚高大的煉獄火"] = {
189494,
189495,
},
["Addie Speaks: Cave"] = {
189499,
},
["歐格隆潰擊"] = {
189500,
},
["燃燒的火焰"] = {
189518,
260294,
260305,
280932,
417252,
457552,
1304362,
},
["欺詐者雙刃"] = {
189523,
189524,
189525,
201010,
201012,
218932,
218933,
218936,
},
["欺詐者之怒"] = {
189527,
201463,
202120,
},
["Banner Visual"] = {
189543,
},
["吞噬之痛"] = {
189555,
},
["一袋史寇勒的松鼠點心"] = {
189656,
189837,
},
["強化巨像"] = {
189566,
},
["召喚祈倫托平台"] = {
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
["召喚祈倫托之柱"] = {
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
["聯盟進攻塔南"] = {
189584,
189585,
},
["部落進攻塔南"] = {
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
["欺詐者之擁"] = {
189640,
},
["踢入競技場"] = {
189648,
},
["Force Cast - Kick to Arena"] = {
189653,
},
["Khadgar Channel"] = {
189654,
},
["傳送：伊利達瑞陣地"] = {
189662,
},
["維酷火焰"] = {
189667,
},
["牢房"] = {
189670,
},
["燃皮火水"] = {
189671,
},
["Zone In Teleport"] = {
189676,
},
["A Murder of Crows（Visuals）"] = {
189681,
},
["A Murder of Crows（Visual 002）"] = {
189682,
},
["Xavius Event TRACKING"] = {
189685,
},
["鷹身人縛錘"] = {
189689,
189700,
},
["前往天角部族"] = {
189692,
},
["Smolderhide Thicket: Force Reaction"] = {
189693,
},
["Warrior Skyjump - Start"] = {
189695,
},
["刺藤牆"] = {
189696,
},
["惡魔烈焰衝刺"] = {
189698,
},
["烈焰爆炸"] = {
189699,
},
["作嘔打嗝"] = {
197735,
323501,
},
["幽魂懲擊"] = {
189708,
189709,
},
["Cancel/Complete Scene - Magnar Intro"] = {
189718,
},
["Magnar Intro Scene"] = {
189721,
},
["轟！"] = {
342729,
342764,
},
["鬼靈風暴"] = {
189725,
},
["惡魔獵人坦克"] = {
189728,
},
["Imp Companion Test"] = {
189731,
},
["The Call of Icecrown - Abandon"] = {
189732,
189733,
192442,
},
["Vigfus Reveal Scene"] = {
189740,
},
["Cancel/Complete Scene - Vigfus"] = {
189741,
},
["世界樹的祝福"] = {
189744,
},
["自然之癒"] = {
189749,
260386,
260387,
270581,
},
["先祖防護"] = {
189754,
},
["自然灌注"] = {
189757,
242199,
409332,
409334,
409384,
},
["諾達希爾精華"] = {
189760,
},
["Ysera Roar"] = {
189763,
},
["Meeting With the Queen: Play Scene"] = {
189767,
},
["世界樹種子"] = {
189768,
},
["先祖知識"] = {
189772,
},
["強化黑洞"] = {
189780,
},
["魔化裂片"] = {
189783,
},
["Akkelion Defeated Tracker [DO NOT TRANSLATE]"] = {
189784,
},
["召喚龍族加入戰鬥"] = {
189785,
},
["自然精華"] = {
189787,
},
["Omnus Defeated Tracker [DO NOT TRANSLATE]"] = {
189789,
},
["火焰蹤跡"] = {
189799,
227778,
},
["天躍"] = {
189802,
231167,
231168,
231173,
231179,
247825,
247832,
247865,
247953,
319738,
319741,
319746,
355017,
},
["丟蠟燭"] = {
189805,
},
["虛無回饋"] = {
189806,
},
["Hidden Mythic Copydamage [DO NOT TRANSLATE]"] = {
189808,
},
["入侵"] = {
189818,
262334,
277614,
279483,
280771,
280774,
291261,
291262,
291629,
295055,
295057,
1245436,
},
["Mal'Ganis Credit"] = {
189819,
},
["軍團之視"] = {
189822,
},
["獲得1點入侵點數"] = {
189824,
},
["救火高手"] = {
189830,
},
["召喚尖嘯魔蝠"] = {
201296,
},
["高聲一呼"] = {
189835,
},
["Screeching Felbat Despawn Ping"] = {
189836,
},
["艾洛瑟對話"] = {
189839,
189840,
189841,
},
["死亡儀式"] = {
189844,
},
["Drogbar Weights - Bicep Curl"] = {
189845,
225363,
235911,
},
["Targeting Exclusion Aura"] = {
189846,
},
["Kill Credit: Demon Detainment"] = {
189847,
191833,
191987,
},
["目標盟友"] = {
189848,
},
["Drogbar Weights - Walking Bicep Curls"] = {
189850,
},
["Demon Detainment: Finished"] = {
189851,
},
["中箭"] = {
189852,
190076,
},
["深沉睡眠"] = {
189855,
226381,
},
["心寧神靜"] = {
189857,
403521,
},
["鎖鏈光束"] = {
189860,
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
},
["風險投資公司消防員背包"] = {
189863,
},
["EFF Area Trigger Dummy Timer Aura A"] = {
189864,
},
["放置鮮肉"] = {
189867,
},
["吃肉"] = {
189868,
294998,
},
["大德魯伊之力"] = {
189870,
213121,
392302,
},
["Construct Detonation [DO NOT TRANSLATE]"] = {
189871,
},
["始祖之樹的記憶"] = {
189877,
},
["Yrel VO Delay"] = {
189879,
},
["虛無之星"] = {
189894,
1231909,
1231921,
1231925,
1232397,
},
["虛無之星鎖定"] = {
189895,
190806,
190807,
190808,
},
["召喚德克斯"] = {
189900,
},
["Summon Svena and Scene"] = {
189901,
},
["Reverse Cast Charm"] = {
189905,
190239,
197215,
},
["蜜蜂！"] = {
189909,
426710,
428753,
441137,
441185,
442054,
1255243,
},
["卓格巴重物"] = {
189910,
},
["中毒而易傷"] = {
189911,
},
["舉重好手"] = {
189912,
189915,
191382,
},
["Nightmane's Slash"] = {
189913,
},
["夢魘牢籠"] = {
189914,
},
["碎岩者"] = {
189920,
189929,
189983,
189988,
189989,
},
["Jeremy's Test Client Scene"] = {
189922,
},
["德魯伊之觸"] = {
189923,
189924,
195823,
195893,
195896,
195899,
203206,
},
["祭儀師召喚"] = {
189930,
},
["受難者的凝視：避開"] = {
189932,
},
["受難者的凝視"] = {
189933,
189934,
},
["Gaze of the Sufferer: Heartbeat Ping"] = {
189935,
},
["噬魂者的羈絆：截斷"] = {
189936,
},
["噬魂者的羈絆"] = {
189937,
189938,
},
["暗織者的擁抱"] = {
189939,
189942,
},
["Darkweaver's Embrace: Heartbeat Ping"] = {
189940,
},
["暗織者的擁抱：釋放"] = {
189941,
},
["Kill Credit: Coven Bloodscreamer"] = {
189948,
},
["召喚復仇鷹身人"] = {
189955,
},
["魔化烈焰衝擊"] = {
189956,
},
["魔化隕石爆炸"] = {
189959,
189961,
},
["趕工令：船塢"] = {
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
["Nightmare Torment Dungeon LEVEL 1 PH"] = {
189968,
},
["Remove Nightmare Torment Dungeon LEVEL 1 PH"] = {
189969,
},
["Nightmare Torment Dungeon LEVEL 2 PH"] = {
189970,
},
["Remove Nightmare Torment Dungeon LEVEL 2 PH"] = {
189971,
},
["Nightmare Torment Dungeon LEVEL 3 PH"] = {
189972,
},
["Remove Nightmare Torment Dungeon LEVEL 3 PH"] = {
189974,
},
["Ritualist Target Ping"] = {
189976,
},
["7.0 Val'sharah - TEST - twh SELF"] = {
189985,
},
["召喚薩維斯"] = {
189993,
190934,
193120,
},
["林地看守者"] = {
218722,
218723,
218724,
},
["Create Shipment - Shipyard - Destroyer - Tutorial"] = {
190000,
190001,
},
["岩塊爆裂"] = {
190008,
},
["吸血漩渦"] = {
190017,
},
["黑暗追擊"] = {
1267121,
1267122,
1267124,
},
["Set Health 1 with Death Anim"] = {
190023,
},
["Nightmare Torment Dungeon LEVEL 4 PH"] = {
190031,
},
["Remove Nightmare Torment Dungeon LEVEL 4 PH"] = {
190032,
},
["魔血打擊"] = {
190043,
},
["魔血腐化"] = {
190044,
190045,
},
["Cosmetic Trash Fel Beam [DO NOT TRANSLATE]"] = {
190046,
},
["Cosmetic Trash Void Beam [DO NOT TRANSLATE]"] = {
190047,
},
["Vale POI Event TRACKING"] = {
190055,
},
["EFF Area Trigger Dummy Timer Aura B"] = {
190056,
},
["熔岩灌注武器"] = {
190058,
},
["遭希瓦娜斯射傷"] = {
190059,
190061,
},
["狂怒幻覺"] = {
190060,
},
["Fel Fire Elemental Boss Spawn"] = {
190065,
},
["滿溢魔化能量"] = {
190068,
190071,
190077,
},
["呼叫一個天角颶風"] = {
190069,
},
["蠱惑"] = {
190074,
197905,
},
["賽佛路斯清理"] = {
190075,
},
["Zephyrus Closing Scene"] = {
190079,
},
["未竟的束縛"] = {
190087,
190466,
},
["召喚死亡之門"] = {
190089,
357779,
357781,
358113,
},
["Special - Frost Death Knight Quest Launch"] = {
190092,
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
["Bradensbrook - Thorntons Conversation"] = {
190116,
},
["Allow Phase 2 Spells"] = {
190117,
},
["Allow Phase 3 Spells"] = {
190118,
},
["恐怖衛士攻擊"] = {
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
["烈性爆鹽炸藥"] = {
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
["Havi Transforms to Odyn"] = {
190176,
},
["Kill Credit: Burn the Candle at Both Ends"] = {
190179,
},
["魔法汁液"] = {
190182,
},
["Ritualist Fel Orb Bunny Ping"] = {
190183,
},
["Legion Scaling Aura"] = {
190188,
},
["Summon Reward Chest"] = {
190189,
195706,
},
["重型扳手"] = {
190190,
},
["地精拒斥護盾"] = {
190192,
},
["夢魘氣息"] = {
197056,
197503,
218824,
},
["引導圖騰"] = {
190199,
},
["陷捕軍刀"] = {
190200,
},
["變形：水晶怒靈"] = {
190208,
},
["夢魘圖騰靈氣"] = {
190209,
},
["Corrupted Moonclaw Aura"] = {
190211,
},
["Generic - Unarmed Attack Melee Instakill"] = {
190213,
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
["毀滅之火保護"] = {
190227,
},
["呼叫轟炸！"] = {
190228,
},
["蠻恨撤離"] = {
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
["猛撲"] = {
190244,
206259,
206260,
213149,
218954,
218956,
226826,
226828,
233016,
233017,
239507,
241737,
241738,
241739,
241740,
241748,
241759,
241760,
242824,
242831,
244836,
244837,
246062,
250939,
250941,
251737,
251738,
251795,
251796,
252640,
252641,
253982,
253983,
256483,
256484,
256916,
260615,
275009,
275010,
286087,
294334,
301711,
301712,
307452,
308937,
309762,
309763,
318990,
323744,
327711,
330619,
330621,
339959,
347841,
347842,
350019,
350020,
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
["Summon Zephyr"] = {
190248,
},
["俯衝攻擊"] = {
190250,
190254,
196319,
196618,
196655,
324407,
324408,
},
["Rescue Townie Dummy Ping Self"] = {
190260,
},
["風暴巨龍之心"] = {
190276,
},
["Storm Dragon Heart Lightning FX"] = {
190285,
},
["拯救初生幼雛"] = {
190286,
},
["召喚獲救的幼獸"] = {
192608,
},
["Rescued Hatchling Leave Periodic"] = {
190290,
},
["Test Charge"] = {
190293,
},
["召喚潛獵者"] = {
190294,
223867,
},
["跳躍揮擊"] = {
190297,
190298,
194881,
207876,
1241641,
1241644,
1241647,
1251569,
},
["看守者敬禮"] = {
190299,
190318,
},
["衝"] = {
190302,
190304,
},
["亮爪"] = {
190303,
},
["Mythic Phase Combat Channel"] = {
190310,
},
["夏莉斯‧暗獵"] = {
190311,
},
["虛空飛升"] = {
190314,
190327,
},
["影灼射擊"] = {
330063,
331416,
},
["鑿挖"] = {
190324,
},
["叫玩家挖出我的心臟"] = {
190328,
},
["塔南傳送門"] = {
190343,
},
["銀白旌旗"] = {
190349,
},
["染疫之箭"] = {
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
["Dummy to Elothir Bunny"] = {
190352,
},
["銀白戰爭號角"] = {
190359,
190360,
},
["Nightmare Corruption Spreading Melee ability [PH]"] = {
190361,
},
["Nightmare Corruption Spreading Ranged ability [PH]"] = {
190363,
},
["Subbed in Melee ability [PH]"] = {
190365,
},
["Subbed in Ranged ability [PH]"] = {
190366,
},
["召喚潔爾"] = {
190369,
190370,
},
["11th Anniversary Test Spell"] = {
190378,
},
["黑暗導體"] = {
190395,
190396,
},
["Chakram in Flight - Right"] = {
190409,
},
["迴旋戰刃"] = {
190410,
203482,
203639,
290066,
290067,
314491,
},
["Chakram in Flight - Left"] = {
190412,
},
["靈魂導體"] = {
190418,
190423,
190424,
362298,
362436,
},
["Spawn Set Health 1 and State Dead"] = {
190425,
},
["Chakram Arrived - Main Hand"] = {
190431,
},
["Chakram Arrived - Off Hand"] = {
190432,
},
["酒酣耳熱"] = {
190434,
},
["小動物投擲"] = {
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
326959,
327954,
344233,
414860,
422349,
},
["虹吸聖物"] = {
190442,
},
["防護中的戰輪"] = {
190443,
},
["釋放法力"] = {
190450,
221666,
226019,
226077,
226080,
},
["無視苦痛"] = {
190456,
316778,
1277297,
},
["風行者指引"] = {
190457,
378905,
424571,
},
["後門"] = {
190465,
},
["精確射擊"] = {
190467,
324984,
1231995,
},
["魔眼"] = {
190476,
215737,
231985,
233560,
233677,
236261,
},
["漂浮碎片"] = {
190483,
},
["Soul 01"] = {
190484,
},
["牧西"] = {
190491,
191226,
},
["撼天雷電"] = {
190493,
193777,
},
["Work"] = {
190496,
},
["Soul 02"] = {
190500,
},
["Soul 03"] = {
190501,
},
["Nether Portal FX"] = {
190502,
},
["療癒甲殼"] = {
190503,
},
["沸騰腐化"] = {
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
["暴風雨圖騰強化熔岩"] = {
190507,
},
["適者生存"] = {
190514,
203965,
234756,
235757,
264735,
281195,
400926,
},
["召喚虛空傳送門"] = {
190517,
},
["靈魂守衛者"] = {
190531,
},
["召喚蜘蛛寶寶"] = {
190545,
},
["Dragon Hologram Visual"] = {
190546,
},
["正在採收蛋"] = {
190547,
},
["正在採收魚人軀塊"] = {
190548,
},
["Rulers Hologram Visual"] = {
190549,
},
["正在採收蜘蛛毒囊"] = {
190554,
},
["玩家立體影像"] = {
190556,
},
["召喚王者控制器"] = {
190557,
},
["Cosmetic - Fel Beam"] = {
190558,
236739,
},
["蜘蛛罐"] = {
239943,
},
["召喚戰士之王"] = {
190560,
},
["召喚神秘的王者"] = {
190561,
},
["召喚龍騎士王者"] = {
190562,
},
["Summon Shieldmaiden Queen"] = {
190563,
},
["士氣低落"] = {
190570,
228466,
1264094,
1264795,
},
["麥格納爾設置全部"] = {
190588,
},
["伊瑟拉的救贖"] = {
190595,
},
["召喚夢魘野獸"] = {
190597,
},
["Engulfed Felstalker Cosmetics"] = {
190600,
},
["實驗性的魔化萃取物"] = {
190603,
},
["魔炎之球"] = {
239320,
},
["Fel Orb Cosmetics"] = {
190609,
},
["Assault on Mardum: Legion Portal Explosion"] = {
190610,
},
["魔能之網"] = {
190611,
190612,
190613,
192573,
},
["腐化蔓生藤"] = {
190617,
190624,
192562,
192702,
},
["時光之力"] = {
190623,
},
["靈魂連結治療"] = {
190625,
},
["拓荒先鋒"] = {
190632,
},
["風暴強化武器"] = {
190648,
},
["火焰強化武器"] = {
190649,
},
["巫妖王的印記"] = {
190652,
191295,
},
["卡拉伯爾祭儀偽裝"] = {
190657,
},
["霜狼蠻兵的戰裝"] = {
190660,
},
["Drogbar \"Fishing\" Throw"] = {
190671,
196121,
},
["Drogbar \"Fishing\" Smash"] = {
190672,
},
["飽食靈魂"] = {
190674,
254341,
254347,
},
["Drogbar \"Fishing\" Mouth Fling"] = {
190675,
196123,
},
["卡多雷秘典"] = {
190677,
},
["動力充沛"] = {
190678,
190765,
},
["神秘王者引導"] = {
190685,
},
["靈魂漩渦"] = {
190693,
204462,
204493,
208581,
284475,
284478,
284479,
295857,
},
["BOT - Stats - Enchants"] = {
190695,
},
["惡魔躍擊"] = {
200538,
200541,
200559,
},
["混沌之源"] = {
190698,
},
["召喚龍族控制者"] = {
190707,
},
["召喚龍"] = {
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
["附魔小雞"] = {
190710,
},
["強化狂怒"] = {
190712,
},
["Dragons Powered Visual"] = {
190715,
},
["召喚血圖騰牛頭人"] = {
190716,
},
["不穩的雪橇"] = {
190720,
},
["召喚貝恩‧血蹄"] = {
190729,
326294,
326295,
},
["召喚靈行者黯角"] = {
190730,
191562,
},
["梅拉就在附近"] = {
190731,
191564,
},
["戰裝"] = {
190732,
},
["精通：法力學者"] = {
190740,
},
["Eye On the Prize: Inquisitor Baleful Dies 01"] = {
190742,
},
["Kings Powered Visual"] = {
190745,
},
["靈魂撕毀"] = {
190753,
},
["碎魔武器油"] = {
190755,
},
["Check for Players Aura - 30 Yards"] = {
190756,
},
["BOT - Universal Potion - 6.x"] = {
190757,
},
["Storm Visual"] = {
190758,
},
["死亡符文充能"] = {
190759,
192559,
},
["澤拉達生成視覺效果"] = {
190760,
},
["澤拉達專注"] = {
190761,
},
["澤拉達"] = {
190762,
},
["Watchers Powered Visual"] = {
190763,
},
["莫奇丹被動"] = {
190766,
190767,
},
["啟用立體影像"] = {
190773,
},
["正在抽取油膏"] = {
190775,
},
["索奎薩爾的應變之計"] = {
190776,
},
["釋放風暴"] = {
190782,
190783,
471382,
},
["魔化火腿蛋"] = {
190834,
},
["取消昏厥"] = {
190790,
},
["6.1 Legendary Cinematic"] = {
190791,
190792,
},
["Enter the Illidari: Coilskar - Play Scene"] = {
190793,
},
["Corpse Catcher"] = {
190805,
},
["尋找獵物"] = {
190811,
},
["符文視覺效果"] = {
190814,
223037,
},
["石"] = {
190832,
267336,
267377,
279973,
279976,
},
["3% Credit"] = {
190839,
},
["2% Credit"] = {
190840,
193190,
},
["Enter the Illidari: Shivarra - Play Scene"] = {
190851,
},
["風行者之遺"] = {
190852,
190854,
406425,
406449,
},
["會見怒西昂"] = {
190864,
},
["敏捷之縛"] = {
450520,
},
["Chain Dummy Beam"] = {
190880,
},
["Kill Credit: Ebyssian"] = {
190885,
},
["召喚麥斯威爾‧泰羅索斯領主"] = {
190886,
216037,
216261,
},
["利爪印記"] = {
190888,
190909,
},
["遠水印記"] = {
190889,
191380,
},
["隱藏薩特印記"] = {
190890,
191080,
},
["黑爾海姆號角"] = {
190895,
190896,
190906,
190911,
190916,
190920,
},
["夢魘射擊"] = {
190897,
},
["召喚奧肯‧鐵牛"] = {
190902,
190903,
},
["尤特納的祝福"] = {
190904,
190905,
},
["Trial of Might Credit"] = {
190908,
},
["見到拉菈‧亮織傳送中"] = {
190912,
},
["Vrykul Spirit Spawn Cosmetics"] = {
190918,
},
["守護光球"] = {
190921,
190940,
190942,
215900,
215901,
},
["無縛之力"] = {
298455,
298456,
298457,
},
["Red Shadowy Aura"] = {
190924,
},
["召喚蜘蛛寵物"] = {
190926,
},
["泰坦防衛者死亡"] = {
190930,
},
["拿著尤特納的頭"] = {
190939,
},
["扔出尤特納的頭"] = {
190941,
},
["Scene Tracker"] = {
190944,
190964,
},
["Create Area Trigger - XP"] = {
190946,
},
["召喚神御之王"] = {
190947,
},
["神御之王傳送門"] = {
190948,
},
["拾荒者恩澤"] = {
190949,
},
["寶石追尋者恩澤"] = {
190950,
},
["採集者恩澤"] = {
190951,
},
["屠夫恩澤"] = {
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
["Teleport to Small Cave from Trial Cavern"] = {
190967,
190983,
196790,
},
["已消除神秘佳釀"] = {
190969,
},
["快速採草"] = {
190970,
255034,
},
["快速採礦"] = {
190971,
255037,
},
["奪魂鐮"] = {
190972,
190975,
205350,
},
["快速剝皮"] = {
190973,
255038,
},
["快速勘察"] = {
190974,
255039,
},
["軍團草藥學"] = {
265832,
},
["軍團採礦"] = {
265850,
},
["軍團剝皮"] = {
265868,
},
["風之箭"] = {
191043,
214826,
},
["月能控制器"] = {
191046,
},
["test spell for patt"] = {
191047,
},
["獵手呼喚"] = {
191048,
191070,
191323,
301722,
},
["兩棲鐵人"] = {
191049,
},
["沉睡中的雕像"] = {
191054,
191821,
},
["瀕臨死亡"] = {
191056,
},
["獵手呼喚週期性"] = {
191060,
},
["風箭彈幕"] = {
191061,
},
["Shadowy Ghost Cosmetic Spell Blue"] = {
191065,
},
["牛頭人鼓手"] = {
191069,
},
["地脈震盪者"] = {
191077,
222924,
},
["露出武器"] = {
191084,
191090,
},
["INTERNAL BOT - 10 Minute Drain"] = {
191085,
},
["滴落中"] = {
191087,
},
["放逐到地深之源"] = {
191088,
},
["Give Me Sight Beyond Sight: Clear Spectral Sight Cooldown"] = {
191092,
},
["Give Me Sight Beyond Sight: Cancel Periodic Trigger Aura"] = {
191096,
},
["亂舞投擲"] = {
191102,
},
["冬幕版女暴君維哈里"] = {
191105,
},
["The Merry Reaver"] = {
191107,
},
["召喚納瓦羅格"] = {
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
["迴旋風暴"] = {
191127,
191149,
191160,
191162,
210845,
},
["冬幕版上古執行者"] = {
191128,
},
["冬幕版上古先驅者"] = {
191129,
},
["冬幕版上古統御者"] = {
191130,
},
["Wolf Pack Attack: Critter Taunt 01"] = {
191133,
},
["Spirit Lodge Conversation"] = {
191142,
195622,
},
["Generic Magic Invisibility"] = {
191143,
},
["拯救孩童"] = {
191145,
},
["Wolf Pack Attack: Critter Taunt 02"] = {
191147,
},
["召喚梅拉‧高嶺"] = {
191148,
207991,
},
["摩拉休之魂"] = {
191152,
},
["OLD - Teleport Warrior to Suicide Mission"] = {
191154,
},
["Ebonhorn Escort Control"] = {
191155,
191156,
},
["吸取球體燈光"] = {
191159,
191166,
191169,
191171,
},
["小動物奔竄"] = {
191163,
196973,
},
["雪景擺飾"] = {
191165,
219624,
219626,
219643,
219644,
219645,
246235,
246236,
253969,
253973,
},
["Ebonhorn Escort Clean Up"] = {
191172,
},
["Drogbar Weights - Overhead Press"] = {
191173,
235912,
},
["魔化隱形術"] = {
191174,
191175,
},
["Kill Credit: Spoke with Odyn"] = {
191178,
},
["全球爭霸戰規則生效"] = {
191180,
},
["Fel Creeper: Descend from Ceiling Web Channel"] = {
191183,
},
["幻象：冬之握"] = {
191215,
},
["跳往防戰事件"] = {
191216,
},
["心被挖出"] = {
191217,
},
["酋長護送清理"] = {
191218,
},
["Owl Statue Visual"] = {
191235,
191287,
191297,
},
["脈石鍛造簡介"] = {
191237,
},
["Cosmetic - Emote - Eat Cookie"] = {
191242,
},
["初學者的脈石鍛造"] = {
191243,
},
["華爾琪之速"] = {
191245,
},
["驅逐死亡之翼"] = {
191254,
194994,
},
["Create Shipment - Shipyard - Destroyer - Tutorial 2"] = {
191256,
191372,
},
["清除瓦爾格林行動按鈕"] = {
191257,
},
["生成夢魘小鬼"] = {
191262,
},
["Cosmetic - Bomb in Disguise"] = {
191277,
},
["Cosmetic - Dynamite Robot"] = {
191280,
},
["鋼鐵氮氣裝置"] = {
191282,
},
["勇氣號角"] = {
191284,
228012,
228871,
228874,
},
["奇怪的禮物"] = {
191285,
191291,
191298,
191299,
},
["燃燒迫擊砲"] = {
191290,
},
["Orders for Your Captains: Play Scene - Ashtongue"] = {
191315,
},
["英靈殿號角"] = {
191318,
191322,
191327,
},
["設計圖：脈石胸甲"] = {
191324,
},
["設計圖：脈石護手"] = {
191330,
},
["設計圖：脈石蹄甲"] = {
191331,
},
["Kill Credit: Naval Equipment Gossip"] = {
191333,
},
["精通：狩獵夥伴"] = {
191334,
},
["狩獵夥伴"] = {
191335,
191336,
201096,
376280,
},
["設計圖清單：進階脈石鍛造"] = {
191338,
},
["快速擊殺"] = {
191339,
191342,
},
["開心炸彈效果"] = {
191340,
},
["Vault Credit"] = {
191346,
},
["Kill Credit: Forged Weapon"] = {
191347,
},
["設計圖：脈石臂甲"] = {
191348,
},
["水晶之怒"] = {
191350,
},
["驚懼領主飛翔狀態"] = {
191351,
},
["設計圖：脈石護脛"] = {
191354,
},
["舔舐傷口"] = {
191379,
200561,
235060,
},
["穿刺裂片"] = {
191395,
191417,
191418,
191422,
193941,
194220,
226291,
1216204,
},
["野獸狡黠"] = {
191397,
},
["Play Scene: Gryan Tirion Funeral Speech"] = {
191398,
191399,
},
["Orders for Your Captains: Play Scene - Coilskar"] = {
191400,
},
["Orders for Your Captains: Play Scene - Shivarra"] = {
191402,
},
["魔化震動"] = {
191403,
},
["擲球檢查"] = {
191404,
},
["野獸兇猛"] = {
191413,
},
["野獸堅毅"] = {
191414,
},
["死亡足跡"] = {
191415,
},
["折磨光束"] = {
191416,
},
["致死纏繞"] = {
191419,
},
["魔化沸騰"] = {
191423,
},
["Send Order Formation Celebration Event"] = {
191424,
},
["Play Scene: Death Knight - Order Pronouncement Speech"] = {
191426,
},
["召喚絲維娜"] = {
191431,
},
["撤退！"] = {
191436,
191439,
460701,
},
["掃除複製體"] = {
191445,
},
["碰、碰碰！"] = {
191447,
191448,
191468,
},
["Stop the Bombardment: Legion Devastator Fire"] = {
191454,
},
["任務獎勵 - 織能師艾芮伊"] = {
191458,
},
["鐵角脈石鍛造"] = {
191462,
},
["刃舞者生成"] = {
191463,
},
["梵陀符文：厄索克"] = {
208843,
},
["伊利達瑞援軍"] = {
191466,
236780,
237196,
238015,
},
["使用天躍前往達拉然"] = {
191473,
191474,
},
["晉升"] = {
191475,
191478,
205299,
205321,
287998,
295319,
296484,
334012,
341851,
457801,
457878,
457880,
463059,
1239336,
},
["Warrior Skyjump - Impact Visual"] = {
191477,
},
["釋放戰鬥領主蓋爾道恩"] = {
191481,
},
["INTERNAL BOT - 5 Minute Drain"] = {
191482,
},
["瘟疫散佈者"] = {
191485,
288314,
},
["黑暗征伐"] = {
191488,
},
["譴滅異己"] = {
191492,
191494,
265147,
},
["大地顫動"] = {
191499,
},
["熔岩灌注"] = {
191504,
407678,
407692,
428473,
},
["元素師"] = {
191512,
},
["Cosmetic - Emote - Eat Snowball"] = {
191518,
},
["追隨者：大領主達瑞安‧莫格萊尼"] = {
191521,
},
["精通：心繫夥伴"] = {
191528,
191529,
},
["Black Hole Knockback"] = {
191536,
},
["近戰制伏"] = {
191541,
191585,
230045,
296344,
301621,
},
["黑爾海姆"] = {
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
["統轄之一"] = {
191545,
},
["統轄之二"] = {
191548,
},
["統轄之三"] = {
191549,
},
["統轄之四"] = {
191550,
},
["統轄之五"] = {
191551,
},
["統轄之六"] = {
191552,
},
["統轄之七"] = {
191553,
},
["統轄之八"] = {
191554,
},
["致命耐力"] = {
191565,
},
["Stop the Bombardment: Devastator Frost State"] = {
191568,
},
["元素護佑"] = {
191569,
},
["薩滿靈癒"] = {
191582,
191591,
},
["生成邪惡薩里斯"] = {
191583,
},
["穢邪堅毅"] = {
191584,
389682,
},
["惡性瘟疫"] = {
263691,
},
["符文紋身"] = {
191592,
191593,
191594,
224466,
224467,
224468,
239106,
239107,
},
["夢魘糾纏"] = {
191596,
214460,
214462,
214463,
},
["大地調和"] = {
191598,
},
["摧毀根部"] = {
191601,
},
["地獄火之一"] = {
191603,
},
["地獄火之二"] = {
191604,
},
["地獄火之三"] = {
191605,
},
["地獄火之四"] = {
191606,
},
["地獄火之五"] = {
191607,
},
["地獄火之六"] = {
191608,
},
["地獄火之七"] = {
191609,
},
["地獄火之八"] = {
191610,
},
["酒杯潰擊"] = {
191614,
},
["約定之一"] = {
191615,
},
["約定之二"] = {
191616,
},
["約定之三"] = {
191617,
},
["約定之四"] = {
191618,
},
["約定之五"] = {
191619,
},
["約定之六"] = {
191620,
},
["約定之七"] = {
191621,
},
["約定之八"] = {
191622,
},
["永生之一"] = {
191624,
},
["永生之二"] = {
191625,
},
["永生之三"] = {
191626,
},
["永生之四"] = {
191627,
},
["永生之五"] = {
191628,
},
["永生之六"] = {
191629,
},
["永生之七"] = {
191630,
},
["永生之八"] = {
191631,
},
["冥界傳送門"] = {
191636,
191637,
},
["德拉諾探路者"] = {
329284,
},
["學習德拉諾探路者"] = {
191646,
},
["惡魔獵人起始"] = {
191649,
193284,
223536,
},
["召喚艾黛拉‧爐裔"] = {
191658,
},
["軍團暗月卡"] = {
191659,
},
["Enter the Illidari: Summon Ashtongue Stalker"] = {
191662,
},
["Enter the Illidari: Shivarra - Soul Missiles 02"] = {
191664,
},
["The Gauntlet Event: Devastator Bombardment to Random StringID 01"] = {
191666,
},
["毀滅者轟炸"] = {
243700,
245036,
246223,
250916,
251186,
251205,
1238442,
},
["Enter the Illidari: Summon Coilskar Sea-Caller"] = {
191668,
},
["The Gauntlet Event: Devastator Bombardment to Player"] = {
191669,
},
["Enter the Illidari: Summon Shivarra Destroyer"] = {
191671,
},
["惡臭"] = {
191672,
191673,
340645,
340654,
},
["設計圖：脈石護腰"] = {
191674,
},
["The Invasion Begins: Banner Planted Client-Side Scene"] = {
191677,
},
["Hatching Harpy Egg Aura"] = {
191679,
},
["打破孵化中的鷹身人的蛋"] = {
191681,
},
["投石戒指"] = {
191689,
},
["設計圖：脈石長靴"] = {
191690,
},
["Purple Candle Flame"] = {
191695,
197784,
},
["輝石：放棄"] = {
191699,
205642,
},
["設計圖清單：宗師級脈石鍛造"] = {
191704,
},
["心情不好"] = {
191709,
191710,
},
["乘舟"] = {
191714,
},
["閃電狂怒"] = {
191717,
},
["重力牽引"] = {
191721,
1263403,
1263449,
1278245,
},
["饑荒"] = {
191727,
327092,
},
["戰爭"] = {
191728,
},
["神譴大軍"] = {
191731,
},
["閃爍"] = {
227422,
227423,
228521,
},
["禍不單行"] = {
191741,
315857,
},
["諸界煞星"] = {
191747,
191748,
},
["跛行者"] = {
191760,
},
["Ping Scout"] = {
191763,
324529,
},
["逆風"] = {
191771,
191772,
389495,
},
["6.2 Shipyard - Tutorial Part 4 - Summon - Alliance"] = {
191776,
191796,
},
["正在拾荒"] = {
191778,
228929,
},
["Vethir Convo"] = {
191780,
},
["召喚阿拉特"] = {
191782,
1232071,
1232073,
},
["Artifact Power Slotted"] = {
191787,
191790,
},
["受傷的守護者"] = {
191788,
},
["7.0 Dalaran - Apply Adverts to Player"] = {
191791,
},
["猛烈強風"] = {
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
["決鬥2"] = {
191793,
},
["瘟疫塑像"] = {
191795,
191810,
},
["惡魔靈魂"] = {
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
["Vethir Talk Trigger"] = {
191801,
191802,
193485,
193493,
},
["選擇艾蘇納"] = {
191808,
},
["選擇維爾薩拉"] = {
191809,
},
["選擇斯鐸海姆"] = {
191812,
},
["選擇高嶺"] = {
191813,
},
["啟用降雨天體盒"] = {
191815,
},
["啟用閃電天體盒"] = {
191816,
},
["西爾格林飢餓狀態"] = {
191817,
},
["橋樑爆炸"] = {
191819,
},
["沉睡的鬼魂"] = {
191820,
},
["狂怒衝擊"] = {
274645,
274648,
},
["耍威風顱骨"] = {
191824,
201095,
},
["薩莉瑟拉飢餓狀態"] = {
191825,
},
["岩石閃擊"] = {
191826,
191834,
191836,
191852,
191854,
},
["破壞魔能擴散水晶"] = {
191827,
207501,
},
["過節氣氛更濃了！"] = {
191830,
},
["Grapple Credit"] = {
191831,
},
["7.0 Dalaran - Rince Winded - Summon Angry Dog"] = {
191832,
},
["回收非節慶守衛"] = {
191838,
},
["坦克檢查"] = {
191842,
},
["Shieldmaiden Spawn Cosmetics"] = {
191851,
},
["劇毒膿血"] = {
1285495,
1286082,
1286086,
},
["7.0 Dalaran - Angry Dog Interact"] = {
191860,
},
["大漩渦之力"] = {
191861,
191877,
},
["Molten Regeneration [NEEDS VISUAL]"] = {
191862,
},
["無顱骨"] = {
191872,
},
["召喚羅莎琳"] = {
191874,
},
["羅莎琳在附近"] = {
191875,
},
["Demon Detainment: Weaken Demon 02"] = {
191879,
},
["Demon Detainment: Weaken Demon 01"] = {
191880,
},
["五連斬"] = {
191883,
191884,
191885,
},
["風暴刀刃"] = {
191893,
241954,
241955,
241956,
},
["Animation Test - ArtMainLoop"] = {
191895,
192574,
},
["Olmyr The Enlightned - Spawn Cosmetics"] = {
191899,
},
["長矛"] = {
191903,
192021,
271882,
369351,
398860,
398887,
1288800,
1293620,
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
["聚焦"] = {
191915,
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
1223327,
1223334,
1223344,
1223647,
1232055,
1232056,
1245499,
},
["Death Knight - Order Formation"] = {
191921,
218548,
},
["變形：大地粉碎者"] = {
191923,
},
["符文效果"] = {
191926,
},
["Solsten - Spawn Cosmetics"] = {
191932,
192147,
},
["艾默薩札德打招呼"] = {
191936,
191984,
},
["馴服亞魯"] = {
191937,
},
["Lady Alistra Greeting"] = {
191939,
191986,
},
["索瓦爾領主打招呼"] = {
191940,
191985,
},
["黑暗之擊"] = {
191941,
204151,
252773,
},
["採礦技術：脈石礦床"] = {
191943,
191947,
191950,
},
["採礦技術：脈石礦層"] = {
191944,
191951,
191952,
},
["採礦技術：活化脈石"] = {
191945,
191953,
191954,
},
["穢惡衝擊"] = {
215591,
215592,
},
["採礦技術：魔岩礦床"] = {
191956,
191957,
191958,
},
["採礦技術：魔岩礦層"] = {
191959,
191961,
191963,
},
["鉤刺長矛"] = {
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
["攻城裂岩"] = {
191962,
},
["採礦技術：活化魔岩"] = {
191964,
191965,
191966,
},
["採礦技巧：煉獄硫磺"] = {
191968,
191969,
191971,
},
["戰士假死與召喚"] = {
191979,
},
["戰士傳送俯衝"] = {
191983,
193446,
},
["讓靈魂安息"] = {
191996,
},
["虛弱的靈魂"] = {
191995,
},
["Amateur Hour: Hunter Invis"] = {
192009,
},
["召喚多頭蛇爪牙"] = {
192010,
},
["派駐追隨者：麥斯威爾‧泰羅索斯領主"] = {
192011,
},
["派駐追隨者：復仇者波羅斯"] = {
192012,
},
["派駐追隨者：阿波尼‧亮鬃"] = {
192013,
},
["光之矛"] = {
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
["Ysera Combat Check"] = {
192025,
192026,
},
["擲刃"] = {
192028,
192092,
192108,
193565,
214163,
},
["靈魂環繞"] = {
241118,
241645,
242898,
},
["派駐追隨者：莉雅德倫女士"] = {
192036,
},
["Ritual Aura"] = {
192051,
231328,
231333,
},
["Bone Effect"] = {
192062,
},
["Mograine's Oath Quest Complete"] = {
192064,
},
["Magnar Conversation Finale"] = {
192065,
},
["腳步迅捷"] = {
192066,
197166,
362510,
},
["Summon Bone Effect"] = {
192069,
},
["跳到擎天堡"] = {
192084,
192085,
216016,
},
["夢魘野獸掐喉"] = {
192086,
},
["優雅靈魂"] = {
192088,
},
["未啟動的伐木機"] = {
192093,
},
["取回戰刃"] = {
192105,
192107,
},
["儀式粉碎"] = {
192110,
197731,
},
["粉碎尖叫"] = {
238418,
255776,
},
["踢誘餌"] = {
192117,
},
["爬起來！"] = {
192118,
},
["夜刃豹的祝福"] = {
192122,
},
["熊的祝福"] = {
192127,
},
["Mystic Empowerment Tracker"] = {
192130,
},
["On Felbat Wings: Unlearned Taxi Illidari Foothold --> The Fel Hammer"] = {
192136,
},
["Return to the Black Temple: Quest Completion"] = {
192140,
},
["Return to the Black Temple: Teleport"] = {
192141,
},
["追隨者：納茲格雷爾"] = {
192144,
},
["巴納札爾現身"] = {
192145,
192146,
},
["Break Stone"] = {
192148,
},
["追隨者：萊諾爾‧風矛"] = {
192151,
},
["請打開"] = {
192154,
193272,
},
["取消召喚符石"] = {
192159,
192160,
192161,
},
["鬼靈紡織者"] = {
192162,
},
["一袋蜘蛛"] = {
192164,
},
["一袋鬼靈蜘蛛"] = {
192167,
},
["Banish（Blue） Chest"] = {
192168,
},
["Havi Conversation"] = {
192170,
},
["屠宰中"] = {
192171,
1234313,
1234317,
},
["攪拌"] = {
192172,
192175,
251713,
256523,
257808,
259900,
273934,
311655,
391187,
391188,
391190,
412711,
425836,
},
["撕扯颶風"] = {
192177,
192179,
192180,
192181,
192182,
192183,
},
["Navarrogg Teleport"] = {
192186,
},
["AI Brain - AI Need - Remove Need（Override Points）"] = {
192187,
},
["釋放奧翠司：大師"] = {
192192,
},
["意志碎片"] = {
192197,
192207,
},
["檢查內容"] = {
192199,
},
["傳送：高嶺"] = {
192201,
},
["卑劣靈魂"] = {
192209,
192212,
},
["Personal Clone Prevention Aura"] = {
192210,
192213,
239981,
239982,
},
["召喚碎片"] = {
192211,
192487,
192490,
},
["維持召喚碎片"] = {
192216,
192488,
192491,
},
["沒有守衛"] = {
192221,
223202,
},
["Their Numbers Are Legion: Bridge TH Conversation + Kill Credit"] = {
192228,
},
["下水道守衛"] = {
192229,
223203,
},
["7.0 Dalaran - Apply Shopkeeper Greet Advert"] = {
192232,
},
["元素融合"] = {
462840,
},
["配方：惡魔鋼錠"] = {
192236,
},
["設計圖：惡魔鋼臂甲"] = {
192239,
},
["開啟PvP"] = {
192243,
},
["關閉PvP"] = {
192244,
},
["Cosmetic Holding Barrier"] = {
192245,
},
["暴風轟擊"] = {
192246,
},
["狂怒鎖鏈"] = {
192247,
},
["Personal Clone Event A 1"] = {
192248,
},
["BOT - Player Health Regen"] = {
192251,
},
["破壞靈魂收割者"] = {
192252,
195091,
201623,
},
["Their Numbers Are Legion: Soul Harvester Destroyed 02 - Missile"] = {
192256,
},
["Their Numbers Are Legion: Soul Fragment, Demon Variant"] = {
192258,
},
["Dummy Burrow"] = {
192259,
192301,
},
["扒手印記"] = {
192260,
193548,
193564,
},
["Generic - Timer Aura - Duration from Points（Override in Milliseconds）"] = {
192261,
},
["瀕死的伊利達瑞"] = {
192264,
},
["團長的激勵"] = {
192265,
},
["河彎靠近"] = {
192268,
197459,
202106,
},
["收集烏龜的軀塊"] = {
192273,
},
["Enter the Illidari: Ashtongue - Quest Complete"] = {
192275,
},
["收集血液樣本"] = {
192276,
},
["Dummy Burrow End"] = {
192277,
},
["Structure Stabilizer Presence Test"] = {
192279,
},
["召喚寇爾提拉"] = {
192285,
192286,
192290,
},
["眼之饗宴"] = {
192287,
192333,
},
["召喚死亡騎士追隨者"] = {
192292,
},
["傳送：肖像廳"] = {
192293,
},
["Structure Explosion on Random Bunny"] = {
192294,
},
["Structure Explosion on All Bunnies"] = {
192296,
},
["維持召喚艾雪笛爾"] = {
192299,
192471,
},
["Dummy Burrow（2nd Effect）"] = {
192302,
},
["Despawn Ashildir"] = {
192308,
},
["7.0 Dalaran - Apply Reaction Advert to Player"] = {
192309,
},
["輸送樣本"] = {
192313,
192314,
},
["淡入陰影"] = {
192323,
},
["刀身平衡"] = {
192326,
201470,
},
["追隨者：納茲格寧姆"] = {
192332,
},
["正在抽取劇毒"] = {
192334,
},
["Generic - Timer Aura - Duration from Points（Override in Seconds）"] = {
192338,
},
["Ping Test"] = {
192339,
},
["追隨者：薩沙理安"] = {
192341,
},
["暗影行者"] = {
192345,
},
["頂尖刺客"] = {
192349,
},
["Their Numbers Are Legion: Soul Harvester - Soul Siphon"] = {
192352,
},
["Summon Lorna Taxi 1"] = {
192354,
},
["召喚伊凡‧歐席佛斯"] = {
192356,
},
["腐化種子"] = {
192361,
192383,
430047,
430048,
430050,
430426,
430430,
430431,
432845,
},
["靠近台地"] = {
192363,
213725,
},
["Summon Lorna Taxi 2"] = {
192364,
},
["Summon Lorna Taxi 3"] = {
192368,
},
["Navarrogg Arrival Teleport"] = {
192369,
},
["Drag Object"] = {
192374,
},
["Explosion Ping"] = {
192375,
222056,
},
["淬毒飛刀"] = {
192376,
},
["Addie XP Bar"] = {
192381,
195742,
197877,
},
["殺人衝動"] = {
192384,
242164,
},
["取得追隨者"] = {
192385,
192386,
},
["深淵詛咒"] = {
192388,
217146,
},
["Kill Credit: Level Up Journeyman"] = {
192396,
},
["Addie Journeyman Transform"] = {
192397,
},
["惡魔連結"] = {
192399,
},
["收集荒疫樣本"] = {
192408,
},
["標籤"] = {
192409,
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
["飽足"] = {
192423,
299863,
336650,
1297945,
},
["毒性蔓延"] = {
192424,
},
["Summon -  Charon's Key - Free Souls: Cursed Kvaldir"] = {
192426,
},
["Summon -  Charon's Key - Free Souls: Cursed Kvaldir - Follower"] = {
192429,
},
["標記玩家"] = {
192430,
},
["Despawn Charon's Key"] = {
192435,
},
["召喚好戰挑戰者"] = {
192443,
192466,
},
["腐化匕首"] = {
192445,
192469,
},
["傳送：維爾薩拉"] = {
192446,
},
["冷酷堅忍"] = {
192447,
},
["鐵石心腸"] = {
192450,
369684,
391395,
1253322,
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
["血管爆裂"] = {
192457,
465228,
},
["血流不止"] = {
192460,
391477,
391481,
},
["聚光燈"] = {
192463,
206309,
227148,
227927,
262517,
469446,
},
["萬物凋零"] = {
192464,
},
["傳送：天火號"] = {
192465,
},
["勇戰者歐洛護送"] = {
192467,
192727,
205051,
},
["達古爾的脫逃"] = {
192468,
},
["傳送：黑暗女王的艦隊"] = {
192477,
},
["實驗對象"] = {
192478,
},
["破壞圖騰"] = {
192481,
192952,
200413,
262225,
},
["儀式準備"] = {
192482,
},
["海草"] = {
192483,
217128,
},
["魔化轉換"] = {
192484,
},
["Mushroom Brew Side Effects"] = {
192489,
},
["收集蒸餾物"] = {
192494,
},
["攜帶蒸餾的萃取物"] = {
192496,
},
["Holding Odyn's Orb"] = {
192498,
},
["投擲萃取物"] = {
192499,
},
["Ping Chain Bunnies"] = {
192500,
},
["取消意志碎片"] = {
192509,
},
["取消力量碎片"] = {
192510,
},
["取消勇氣碎片"] = {
192512,
},
["染疫"] = {
192513,
203315,
343652,
400163,
},
["黑暗幻舞"] = {
192514,
},
["Cancel Maintain Summon Ashildir"] = {
192518,
192684,
},
["回收利用城底區垃圾"] = {
192528,
},
["Cosmetic - Bear Swipe"] = {
192531,
},
["幼蟲出生"] = {
192532,
192534,
},
["移除詛咒"] = {
192533,
},
["修理中"] = {
192535,
290637,
407304,
445540,
446784,
473148,
},
["斷骨者"] = {
192538,
269188,
1220869,
},
["騎乘華爾琪"] = {
192541,
},
["吸血獠牙"] = {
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
["萬鬼節天體盒"] = {
192556,
},
["粉骨碎脊"] = {
192558,
225062,
},
["釋放奧翠司：打勾。"] = {
192560,
},
["Ping Rotting Jailer"] = {
192564,
},
["無盡飢渴"] = {
192567,
210081,
216019,
326982,
333119,
},
["地獄之口"] = {
192570,
},
["Animation Test - ArtDualLoop"] = {
192576,
},
["艾格文之力"] = {
192581,
193779,
211002,
},
["審判光束"] = {
192596,
192597,
},
["重新使用抽取物"] = {
192599,
},
["Before We're Overrun: Spire of Woe - Area Trigger"] = {
192604,
},
["Conversation: Illidan's Chamber Arrival"] = {
192605,
},
["Ashildir Talk Trigger"] = {
192606,
},
["華爾琪週期"] = {
192616,
},
["傾盆暴雨"] = {
192620,
},
["怒炎彈"] = {
192621,
248604,
},
["萊公之怒"] = {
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
["火山煉獄"] = {
192630,
205532,
},
["奔騰之水"] = {
192632,
314150,
314152,
},
["Kill Credit - Cursed Vrykul"] = {
192634,
},
["彩虹橋"] = {
192635,
215634,
},
["風暴碎擊"] = {
192636,
},
["正在奪取蛆蟲"] = {
192638,
},
["Maggot Captured"] = {
192639,
},
["Obliterum Test Conversation"] = {
192650,
},
["護腕爆炸"] = {
192655,
},
["暗藏玄機"] = {
192657,
192661,
},
["強化削切"] = {
192658,
194528,
},
["Council Credit"] = {
192659,
},
["Council Conversation"] = {
192662,
},
["Conversation: Argument"] = {
192663,
},
["Before We're Overrun: Fel Beam"] = {
192664,
196652,
196653,
196654,
},
["軍團之盾"] = {
192665,
221754,
},
["Leaving Helheim Effect"] = {
192668,
},
["黑爾海姆離開傳送門"] = {
192669,
192670,
192671,
192672,
},
["秘法龍捲風"] = {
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
["深淵領主傳送門"] = {
192682,
},
["Ashildir Run Trigger"] = {
192683,
},
["燃燒軍團破壞炸彈"] = {
192687,
},
["Interact: Uriah"] = {
192690,
},
["華爾琪拉飛行視覺效果"] = {
192699,
},
["靈魂洪流"] = {
192714,
},
["Their Numbers Are Legion: Torrent of Souls Beam"] = {
192715,
},
["拒絕！"] = {
192724,
192725,
},
["失傳知識卷軸"] = {
192730,
192731,
192748,
192749,
},
["Catapult AttackThrown"] = {
192733,
},
["Catapult Close"] = {
192734,
},
["Val'kyr Spawn Cosmetics"] = {
192735,
},
["Conversation: Gnome Pilot Banter"] = {
192738,
},
["Pool of Judgement: Play \"Harbingers\" Movie"] = {
192739,
},
["Pool of Judgement: Trigger Event"] = {
192740,
},
["擬真小動物偽裝"] = {
192744,
194690,
194691,
194692,
194693,
},
["黑爾雅之握"] = {
192747,
},
["Signal Flare（Horde）"] = {
192755,
},
["Conversation: Khadgar"] = {
192756,
},
["梵陀符文：奈珊卓拉"] = {
208844,
},
["梵陀符文：『腐化之心』伊蓋諾斯"] = {
208845,
},
["梵陀符文：夢魘之龍"] = {
208846,
},
["梵陀符文：薩維斯"] = {
208847,
},
["梵陀符文：艾樂瑞斯‧雷弗拉爾"] = {
208848,
},
["梵陀符文：塞納留斯"] = {
208849,
},
["梵陀符文：斯寇派隆"] = {
208850,
},
["梵陀符文：時光異象"] = {
208851,
},
["梵陀符文：提里埃斯"] = {
208852,
},
["梵陀符文：法刃艾露莉亞"] = {
208853,
},
["梵陀符文：提克迪奧斯"] = {
208854,
},
["梵陀符文：大植物學家泰亞恩"] = {
208855,
},
["梵陀符文：克羅索斯"] = {
208856,
},
["梵陀符文：星占師伊崔斯"] = {
208857,
},
["梵陀符文：大博學者艾莉珊德"] = {
208858,
},
["梵陀符文：古爾丹"] = {
208859,
235167,
},
["煽情羅曼史小說套組"] = {
192804,
},
["鬼隱雕紋"] = {
219669,
},
["火花雕紋"] = {
219573,
},
["昏厥雕紋"] = {
219693,
},
["紅鶴轟雷掌雕紋"] = {
219513,
},
["鬼靈迅猛龍雕紋"] = {
212631,
},
["星光閃焰雕紋"] = {
212462,
},
["女王雕紋"] = {
212642,
},
["魔觸靈魂雕紋"] = {
219713,
},
["劈啪火焰雕紋"] = {
219831,
},
["鵝黃之翼雕紋"] = {
220083,
220179,
},
["破損之翼雕紋"] = {
220221,
220226,
},
["預言塔羅牌"] = {
192854,
},
["小型秘法消耗品"] = {
192857,
},
["Thalyssra Rep - Small"] = {
192858,
},
["逝者之血"] = {
192923,
192925,
},
["大型秘法消耗品"] = {
192926,
},
["巨型秘法消耗品"] = {
192927,
},
["傳送進胡恩的回憶"] = {
192934,
193751,
},
["達古爾之握"] = {
192936,
195593,
195596,
195602,
},
["精通魔能"] = {
192939,
234244,
},
["腐屍衝鋒"] = {
192949,
192950,
192951,
},
["7.0 Dalaran - Push Advert - Mammoth Parade - BJI"] = {
192957,
},
["7.0 Dalaran - Impose Need - Mammoth Parade - BJI"] = {
192958,
},
["包紮傷口"] = {
192960,
249236,
255316,
258651,
269034,
274450,
280642,
283345,
285202,
292072,
305584,
312580,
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
1277859,
1288446,
},
["配方：職業雕紋"] = {
192962,
},
["Council Conversation - Quest Accept"] = {
192965,
},
["閃電之擊已鎖定"] = {
192966,
},
["投擲飛盤"] = {
311889,
311922,
},
["回擲飛盤"] = {
192982,
},
["Add Currency"] = {
192983,
},
["扣除貨幣"] = {
192994,
},
["Huln Flashback: Summon Vehicle"] = {
192995,
193750,
194244,
},
["Red Aura - Self"] = {
193000,
},
["7.0 Dalaran - Mammoth Parade Initialize - BJI"] = {
193003,
},
["設計圖：預言塔羅"] = {
193005,
193386,
193527,
},
["獄卒囚牢"] = {
193006,
203923,
},
["魚叉踐踏"] = {
193718,
193719,
193722,
225478,
},
["作戰姿態"] = {
193011,
463906,
464877,
465221,
467598,
467600,
1272844,
},
["重獲自由"] = {
193017,
257256,
},
["滅形"] = {
193019,
193023,
193024,
},
["滅塵調諧"] = {
193020,
},
["Obliterum Helper（DO NOT DISPLAY）"] = {
193021,
},
["引導神兵之力"] = {
193025,
},
["旋風身法"] = {
193026,
},
["餵食薩莉瑟拉"] = {
193044,
193123,
223434,
},
["強化薩莉瑟拉"] = {
193126,
},
["配方：鵝黃之翼雕紋"] = {
193049,
},
["配方：魔觸靈魂雕紋"] = {
193050,
},
["召喚風暴飛龍"] = {
193052,
},
["[DNT] Camera Shake"] = {
193053,
199586,
322075,
},
["治療風暴"] = {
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
["保護之光"] = {
193063,
},
["通用離開飛行坐騎區域光環"] = {
193068,
},
["Void Chamber Channel"] = {
193071,
193084,
193087,
},
["Reuse"] = {
193072,
349124,
394533,
396240,
408169,
474567,
},
["風暴前夕"] = {
193073,
},
["Generic Teleport Safe Loc"] = {
193074,
},
["Generic Teleport Flying/Falling Player To Safe Loc Area Aura"] = {
193076,
},
["放血掃擊"] = {
193083,
193092,
},
["Baric's Ritual - See Runes"] = {
193086,
},
["Summon Finale Vehicle"] = {
193094,
265479,
},
["丟下錘子"] = {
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
["Dungeon Event Quest Marker"] = {
193105,
},
["Pet Battle Event Quest Marker"] = {
193107,
196645,
},
["漩渦之柱充能完畢"] = {
193114,
},
["尋找聖光"] = {
193116,
193117,
},
["召喚達拉喜爾"] = {
193122,
},
["摧毀結界"] = {
193124,
},
["餵食西爾格林"] = {
193129,
},
["生成監督者菲洛拉斯"] = {
193131,
},
["強化西爾格林"] = {
193132,
},
["厲懲"] = {
193134,
},
["召喚莫格萊尼"] = {
193136,
193137,
312788,
312789,
325912,
444248,
454393,
},
["石化的牛頭人"] = {
193139,
},
["派駐追隨者：大領主達瑞安‧莫格萊尼"] = {
193140,
},
["派駐追隨者：薩沙理安"] = {
193141,
},
["派駐追隨者：寇爾提拉‧亡織者"] = {
193142,
},
["狂怒塑像"] = {
193143,
193144,
200933,
273809,
},
["大膽"] = {
193145,
193146,
193151,
},
["Animation Test - ArtDualLoop - Sword + Shield"] = {
193156,
},
["聖光復甦"] = {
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
["狼群守護者"] = {
193170,
},
["大漩渦充能元素衝擊"] = {
193172,
193197,
},
["Kill Credit: Illidari Prisoner"] = {
193174,
},
["渦輪衝鋒"] = {
193187,
193188,
465456,
465463,
465497,
465503,
465506,
465507,
},
["5% Credit"] = {
193191,
197885,
},
["踢杯子"] = {
193194,
193203,
},
["心靈要塞"] = {
193195,
},
["風暴傳導"] = {
329530,
1217092,
1223529,
},
["傳送：離開牧師虛無"] = {
193198,
},
["傳送：牧師虛無"] = {
193199,
},
["Tell Player to Cast Elemental Blast"] = {
193200,
},
["兵營遭毀滅後的文字"] = {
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
["不滅血系"] = {
193213,
193249,
193320,
391517,
391519,
391527,
},
["科瓦迪爾牢籠"] = {
204001,
204002,
204003,
},
["魔血杯"] = {
193217,
},
["Eche'ro Dummy"] = {
193220,
},
["裝備戰刃"] = {
193228,
193780,
},
["Our Last Hope: On Abandon"] = {
193230,
},
["紅鶴靈風罩"] = {
193231,
193232,
},
["Refugee Conversation"] = {
193246,
},
["Test State Spell"] = {
193247,
},
["紅鶴卷軸"] = {
193248,
193250,
},
["Get to High Ground - Abandon"] = {
193251,
},
["發現獵物"] = {
193252,
251987,
},
["大量出血"] = {
193261,
},
["Credit - Vethir Freed"] = {
193262,
},
["大自然的追憶"] = {
193264,
},
["Transform - Seacursed Spearman"] = {
193266,
},
["崩塌的岩石"] = {
193267,
193270,
193271,
193273,
198717,
198719,
369212,
415506,
415537,
},
["攫奪潰擊"] = {
193268,
193276,
209824,
},
["啟動精華池"] = {
193269,
193277,
193278,
},
["碎壁潰擊"] = {
193275,
209827,
},
["維酷活力"] = {
193283,
},
["Cancel Huln Charge"] = {
193286,
},
["Cosmetic - Alpha State 10%"] = {
193288,
272647,
},
["迷霧驅離"] = {
193289,
},
["草藥學日誌"] = {
193290,
},
["紫地根草"] = {
193292,
193293,
193294,
211262,
211268,
},
["幻夢草"] = {
193295,
193296,
193297,
211263,
211269,
},
["狐花"] = {
193298,
193299,
193300,
211085,
211264,
},
["鬼燈果"] = {
193301,
193302,
193303,
211098,
211266,
},
["星輝玫瑰"] = {
193304,
193305,
193306,
211100,
211267,
},
["魔草"] = {
193307,
193308,
193309,
211090,
211265,
},
["艾維娜的賜禮"] = {
193313,
296240,
},
["命運之骰"] = {
193316,
208244,
315508,
473248,
1214909,
},
["呼喚維瑟"] = {
193328,
193329,
193330,
193336,
193341,
193342,
},
["跳至狂戰事件"] = {
193334,
193335,
232639,
232731,
232825,
},
["投擲長木。"] = {
400796,
},
["無情精準"] = {
193357,
},
["大亂鬥"] = {
193358,
315997,
1259469,
},
["絕對方位"] = {
193359,
},
["Ping Vethir"] = {
193362,
},
["配方：失傳知識卷軸"] = {
193363,
},
["吸收中"] = {
193365,
374068,
},
["禁錮法力"] = {
193366,
},
["Arcane Orb Visual"] = {
193369,
},
["教育蝌蚪"] = {
193370,
194133,
},
["呼喚虛無"] = {
193371,
247795,
281032,
281033,
306169,
316826,
429553,
1227304,
},
["地底巨吼"] = {
193375,
193376,
},
["星界傳送門"] = {
193377,
204688,
206486,
210252,
1254872,
1254873,
},
["Herbalism Trap - Aethril"] = {
193378,
},
["草藥學陷阱 - 幻夢草（健康）"] = {
193379,
},
["草藥學陷阱 - 幻夢草（夢魘）"] = {
193380,
},
["草藥學陷阱 - 狐花"] = {
193381,
},
["草藥學陷阱 - 鬼燈果"] = {
193382,
},
["草藥學陷阱 - 星輝玫瑰"] = {
193383,
},
["草藥學陷阱 - 魔草"] = {
193384,
},
["被砸"] = {
193385,
},
["The Keystone: Quest Completion -  Play Metamorphosis Scene"] = {
193387,
},
["清除鏡子"] = {
193389,
},
["開始左轉"] = {
193390,
},
["開始右轉"] = {
193391,
},
["微小的火光"] = {
193401,
},
["Activate Object - Custom"] = {
193405,
},
["召喚受擾的祖先"] = {
193410,
},
["Player Teather Visual"] = {
193413,
},
["Ghost State V2（Blue）"] = {
193414,
},
["採藥技術：紫地根草（等級1）"] = {
193415,
},
["採藥技術：紫地根草（等級2）"] = {
193416,
},
["採藥技術：紫地根草（等級3）"] = {
193417,
},
["採藥技術：幻夢草（等級1）"] = {
193418,
},
["採藥技術：幻夢草（等級2）"] = {
193419,
},
["採藥技術：幻夢草（等級3）"] = {
193420,
},
["採藥技術：狐花（等級1）"] = {
193421,
},
["採藥技術：狐花（等級2）"] = {
193422,
},
["採藥技術：狐花（等級3）"] = {
193423,
},
["採藥技術：鬼燈果（等級1）"] = {
193424,
},
["採藥技術：鬼燈果（等級2）"] = {
193425,
},
["採藥技術：鬼燈果（等級3）"] = {
193426,
},
["採藥技術：星輝玫瑰（等級1）"] = {
193427,
},
["採藥技術：星輝玫瑰（等級2）"] = {
193428,
},
["採藥技術：星輝玫瑰（等級3）"] = {
193429,
},
["採藥技術：魔草（等級1）"] = {
193430,
},
["採藥技術：魔草（等級2）"] = {
193431,
},
["採藥技術：魔草（等級3）"] = {
193432,
},
["艾切羅召喚"] = {
193436,
193437,
},
["Fall of Ysera Kill Credit"] = {
193441,
193519,
},
["Air Bubble Area Trigger"] = {
193447,
},
["Shaman Events Debug"] = {
193450,
},
["軍團凝視"] = {
230152,
},
["艾切羅的糾纏藤蔓"] = {
193464,
},
["精通：狙擊訓練"] = {
193468,
},
["永喚虛無"] = {
193470,
336216,
344751,
344753,
},
["傭兵契約"] = {
193472,
193475,
1246360,
1246361,
1248320,
},
["我是末日錘"] = {
193474,
},
["設計圖：燃燒軍團暗月卡"] = {
193479,
},
["挑戰托爾王"] = {
193481,
},
["挑戰拉努夫王"] = {
193482,
},
["挑戰畢雍王"] = {
193483,
},
["挑戰海多爾王"] = {
193484,
},
["風暴同調"] = {
193491,
197150,
197153,
211882,
},
["OLD -  Fly to Broken Shore"] = {
193492,
},
["法斯納的復仇"] = {
193495,
},
["法斯納的復仇觸發"] = {
193498,
},
["以對立陣營的身份加入艾斯蘭的佇列"] = {
193499,
},
["傷害自身20%"] = {
193500,
},
["回到英靈殿"] = {
193501,
},
["Doomhammer Rocks Visual"] = {
193503,
},
["Vethir Land Trigger"] = {
193504,
},
["魔化轟炸"] = {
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
["釘刺裂片"] = {
193508,
193509,
193511,
193999,
},
["Valarjar Ghost Visual"] = {
193515,
},
["召喚托格斯"] = {
193516,
193699,
},
["哈維變形"] = {
193518,
230410,
},
["Start: Demon Hunters - Play Scene"] = {
193525,
},
["召喚薩里隆"] = {
193528,
},
["死掉的樹"] = {
193529,
},
["野性守護"] = {
193530,
},
["精明戰略"] = {
193531,
},
["穩固集中"] = {
193533,
193534,
},
["設計圖：煽情羅曼史小說"] = {
193542,
},
["Doomhammer Approach Aura"] = {
193544,
},
["鐵胃"] = {
193546,
},
["Bloodtotem War Harness Visual"] = {
193551,
},
["召喚夜落精靈"] = {
193560,
193561,
},
["召喚夢魘蠕行者"] = {
193562,
},
["重魚"] = {
193563,
},
["狐花碎屑"] = {
193567,
193568,
193569,
193570,
},
["被嘲諷！"] = {
193571,
},
["召喚發狂的狐狸"] = {
193573,
},
["喚回戰刃"] = {
193575,
211068,
216799,
},
["串魚"] = {
193576,
193577,
227837,
},
["法蘭西斯‧烤培根的指示"] = {
193586,
},
["Teleport: Suramar Intro"] = {
193590,
},
["Ping Havi"] = {
193593,
},
["Summon Archmage 2"] = {
193602,
},
["Arcane Shield Visual"] = {
193606,
245698,
},
["二連擊"] = {
193607,
257464,
257465,
260431,
270697,
271310,
277291,
277907,
384177,
},
["魔化種子"] = {
193612,
193613,
193615,
},
["催化秘法過程"] = {
193618,
},
["威廉‧沙士比亞的指示"] = {
193621,
},
["卡茲格羅斯之錘"] = {
193622,
194984,
194985,
},
["暗影戲法"] = {
193623,
},
["滿溢閃電"] = {
193625,
},
["陰暗衝刺"] = {
193630,
193634,
},
["濺水"] = {
213828,
240066,
},
["精密計畫"] = {
193640,
193641,
},
["來自暗影"] = {
193642,
},
["心靈粉碎"] = {
193643,
},
["歸於痛楚"] = {
193644,
},
["瘋狂心緒"] = {
193647,
},
["Cosmetic - Knocked Out"] = {
193649,
193650,
},
["Backwards dash prototype"] = {
193653,
},
["哀痛之焰"] = {
193661,
193708,
201149,
207510,
},
["正在詛咒飛鷹"] = {
193666,
},
["野蠻之刃"] = {
193668,
},
["基礎次元裂隙旅行"] = {
193671,
193672,
193673,
193674,
193675,
193676,
193677,
},
["詛咒鵬鳥"] = {
193670,
},
["Backwards dash prototype B"] = {
193678,
},
["召喚風暴"] = {
205074,
241329,
377414,
377426,
394936,
394937,
413150,
413152,
413153,
413154,
413155,
},
["看守者迷霧"] = {
193684,
},
["Fall of Ysera phase 2 to 3 play scene"] = {
193685,
},
["破碎斬痕"] = {
193686,
400941,
},
["Generic Teleport Flying/Falling Player To Safe Loc Area Aura（Draenor）"] = {
193690,
},
["Generic Teleport Safe Loc（Draenor）"] = {
193691,
},
["砰！"] = {
209904,
224666,
1258150,
},
["準備好搭乘"] = {
193707,
293893,
},
["Warrior Order Formation Scene"] = {
193709,
},
["Cancel/Complete Scene - Order Formation"] = {
193711,
},
["悶燃煉獄火之核"] = {
193714,
241201,
},
["Permanent Feign Death（Dead, untrackable, Immune, Burned Visual - Fel）"] = {
193723,
},
["禪行"] = {
193724,
193733,
},
["Permanent Feign Death（Dead, untrackable, Immune, Burned Visual - Fel Flames）"] = {
193742,
},
["阿格拉瑪之盾"] = {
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
["取得末日錘"] = {
193745,
193746,
193747,
},
["配方：破損之翼雕紋"] = {
193748,
},
["傳送門：魔錘號"] = {
203582,
},
["夢行"] = {
204874,
},
["呼叫神鷹之魂"] = {
193756,
194058,
194059,
194060,
205362,
},
["那魯光移"] = {
205041,
},
["歸返儀式"] = {
205573,
},
["傳送：守護者殿堂"] = {
204287,
},
["腐壞之刃"] = {
193760,
},
["轉移陣地"] = {
193761,
202535,
},
["憤怒耗盡"] = {
193763,
},
["尊者之視"] = {
193764,
},
["火花爆炸"] = {
193766,
},
["Cosmetic - Spell Visuals Test"] = {
193771,
},
["受到震擊"] = {
193772,
194902,
1240378,
},
["採集根部樣本"] = {
193775,
},
["抽取樣本"] = {
193776,
},
["摧毀燃燒軍團建築"] = {
193782,
},
["紫地根草成長"] = {
193784,
193809,
},
["幻夢草成長"] = {
193785,
193810,
},
["狐花成長"] = {
193787,
193811,
},
["鬼燈果成長"] = {
193788,
193812,
},
["星輝玫瑰成長"] = {
193789,
193813,
},
["魔草成長"] = {
193790,
193814,
},
["播下種子"] = {
193802,
251904,
394172,
394183,
394186,
394187,
394190,
394191,
394192,
394193,
442847,
442849,
442851,
442852,
442853,
442870,
442871,
442872,
442873,
442874,
442875,
442877,
442878,
442879,
442880,
442882,
442883,
442884,
442885,
442886,
1223248,
1223249,
1223250,
1223251,
1223252,
1224740,
1224741,
1224742,
1224743,
1224744,
1224745,
1224746,
1224747,
1224748,
1224750,
1224753,
1224754,
1224755,
1224756,
1224757,
},
["狂亂的魔像"] = {
193804,
},
["剛離開艾斯蘭"] = {
193816,
},
["諸神的黃昏"] = {
193845,
},
["魚人武器"] = {
193834,
},
["時佚"] = {
193838,
},
["刺青中"] = {
193839,
},
["心碎狂亂"] = {
193843,
},
["酒液噴灑"] = {
193851,
},
["分化"] = {
193852,
},
["骸語墨水"] = {
193854,
},
["踢碗盆"] = {
193856,
209991,
},
["伊歐娜之賜"] = {
193859,
193871,
193873,
},
["伊魯恩的神恩"] = {
193860,
},
["恩典消逝"] = {
193867,
},
["傳送進入"] = {
193869,
448439,
},
["符文銘刻刺青"] = {
193872,
},
["驅除魔法"] = {
193874,
196297,
196352,
196360,
},
["薩滿信仰"] = {
193876,
},
["思緒敏銳"] = {
193877,
195305,
213540,
213546,
213549,
213552,
213555,
},
["思脈"] = {
193879,
195637,
195640,
213542,
213545,
213548,
213551,
213554,
228775,
},
["諾甘農圓盤"] = {
252516,
},
["DH_Template_Passive"] = {
193891,
},
["暗影複製體"] = {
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
["Summon Hunter Pet - Plainstrider"] = {
193917,
},
["作戰裝備"] = {
193918,
244142,
},
["最後提議：基爾加丹基本特效"] = {
193920,
},
["Huln Flashback: Eche'ro Found"] = {
193946,
},
["維京魚人"] = {
193947,
193948,
193949,
193950,
},
["帶刺噴吐"] = {
193951,
275113,
},
["蛛刺之網"] = {
193953,
193956,
215023,
260044,
},
["熊"] = {
193954,
1266182,
},
["Dust Bunny Visual"] = {
193955,
},
["投擲維酷玩具船造成的衝擊"] = {
193957,
},
["遺史"] = {
193959,
},
["葛剛尼斯之怒"] = {
245933,
246488,
246739,
246769,
},
["維酷武裝"] = {
193965,
193971,
193974,
},
["利刃"] = {
193967,
193968,
193969,
193973,
207174,
},
["傭兵變身偽裝"] = {
193970,
},
["泰坦之力枯竭"] = {
193972,
},
["Skovald Intro Conversation"] = {
193975,
201938,
},
["召喚達奈"] = {
193978,
224344,
},
["Fire Effect"] = {
193981,
392736,
},
["The Coming Storm 1"] = {
193982,
},
["Cosmetic - Channel - Shackled Spirit Beam"] = {
193990,
},
["神力消逝"] = {
193996,
},
["拉"] = {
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
["跟蹤狂指南"] = {
194013,
},
["Ghost State V2（Blue w/ Alpha）"] = {
194014,
},
["我拿到神盾"] = {
194015,
},
["虛無腐化"] = {
194016,
316821,
316822,
448609,
464919,
471002,
471024,
1214747,
1256268,
},
["心靈堅韌"] = {
194018,
194022,
304734,
377065,
377066,
},
["Before the Storm Credit"] = {
194020,
},
["暗影繁盛"] = {
194024,
},
["險惡思緒"] = {
194026,
},
["釋放凱恩大師"] = {
194029,
},
["Attachment Test"] = {
194045,
},
["迅捷鬼靈萊拉克"] = {
194046,
},
["薩莉瑟拉之箭"] = {
194047,
},
["秘法悶燃"] = {
194049,
237253,
},
["死亡狂亂"] = {
194053,
},
["跟蹤狂的目光"] = {
194054,
},
["薩莉瑟拉彈幕"] = {
194055,
195220,
195235,
},
["岩石爆發"] = {
273772,
273773,
377394,
387045,
1283887,
1283889,
},
["整理隨身物品"] = {
194057,
},
["Ping Nearby Stag"] = {
194061,
},
["呼叫雄鹿"] = {
194062,
},
["Burned Corpse"] = {
194072,
},
["魔藤"] = {
194073,
211833,
216689,
218157,
},
["重力"] = {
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
["胡恩擊殺堆疊"] = {
194094,
},
["地獄爆發"] = {
194100,
},
["Skyhorn War Harness Visual"] = {
194109,
},
["風暴之賜"] = {
194110,
},
["奪走神盾！"] = {
194112,
},
["胡恩回憶：胡恩‧艾切羅獎勵"] = {
194115,
},
["Cinderwitch Phase"] = {
194117,
},
["狂亂穿刺"] = {
194118,
},
["7.0 Dalaran - Shoe Shiner Disappear"] = {
194127,
},
["風暴召喚者米爾拉"] = {
194134,
194212,
218153,
},
["Mylra Mount and Earth Shield Check Aura"] = {
194135,
},
["困惑踐踏"] = {
194136,
194138,
194139,
},
["投出鉤繩"] = {
194137,
},
["魔石毀滅事件"] = {
194141,
},
["軍團立體影像"] = {
194150,
},
["古樹現身"] = {
194159,
},
["石皮皮革"] = {
194161,
194162,
194163,
},
["雷鱗"] = {
194164,
194165,
194166,
},
["魔能皮革"] = {
194167,
194168,
194169,
},
["剝皮日誌"] = {
194174,
196481,
},
["召喚立體影像"] = {
194177,
231698,
},
["召喚古樹保衛者"] = {
194178,
},
["瘋狂法球"] = {
194179,
194182,
194200,
194225,
194230,
},
["Before the Storm - Abandon"] = {
194181,
197174,
197175,
},
["米爾拉的熔岩圖騰"] = {
194183,
},
["恐懼撕咬"] = {
194184,
},
["It's You Surprise"] = {
194195,
},
["拿起戰劍"] = {
194198,
194199,
194201,
},
["塞納留斯召喚"] = {
194202,
},
["6TD_Web_B03 State"] = {
194204,
},
["寒冰皇冠凜風"] = {
194206,
},
["伊瑟拉殞落"] = {
194213,
232602,
298921,
},
["巨鐮"] = {
194666,
198580,
205330,
227038,
},
["自由開火"] = {
194224,
},
["時佚之鏡"] = {
194233,
},
["重燃超載"] = {
194234,
},
["次元鏡"] = {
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
["烈焰偏執狂"] = {
194239,
},
["召喚艾維希"] = {
194255,
194256,
194359,
198214,
198216,
283259,
283264,
},
["召喚拉桑‧天角"] = {
194258,
},
["受縛僕從"] = {
194260,
},
["The Witchqueen - Clean Up"] = {
194263,
},
["捕捉科多獸"] = {
194264,
194271,
},
["爆鹽轟砲槍"] = {
194267,
194299,
194302,
194303,
194336,
194337,
},
["盤繞痛苦"] = {
194273,
194274,
},
["投擲蠍尾獅短斧"] = {
194275,
},
["釘爪刺"] = {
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
["驅法"] = {
194283,
195543,
},
["召喚女祭司德蕾安娜"] = {
194285,
},
["懲罰標記"] = {
194296,
},
["巨斧衝擊"] = {
194300,
},
["野獸之怒"] = {
194306,
256971,
256986,
},
["巨大火焰球"] = {
194313,
},
["永燃吞噬"] = {
194314,
},
["炎膚術"] = {
194315,
},
["燒灼閃現"] = {
194318,
280015,
280173,
280177,
},
["恐怖之息"] = {
231351,
},
["Test Periodc"] = {
194322,
},
["碎魂"] = {
194344,
194345,
194381,
194847,
225482,
},
["Hidden No More: Eye Beam 01 [Male]"] = {
194326,
},
["火炎咒術"] = {
194331,
},
["Reward 1 Invasion Credit"] = {
194338,
},
["The Coming Storm 2"] = {
194339,
},
["The Coming Storm 3"] = {
194340,
},
["The Coming Storm 4"] = {
194341,
},
["Geth'xun Attempts to Grab Doomhammer - Scene"] = {
194353,
},
["焰慍光環"] = {
194354,
},
["黑暗機運"] = {
194356,
},
["火焰護冠"] = {
194360,
},
["照護"] = {
342614,
},
["Scene Cleanup"] = {
194362,
228584,
},
["Hidden No More: Eye Beam 02"] = {
194366,
},
["Hidden No More: Quest Abandon"] = {
194376,
},
["夢霧"] = {
194377,
},
["時佚回聲"] = {
194380,
194391,
194671,
},
["地脈共鳴"] = {
194383,
},
["眼鏡蛇之道"] = {
194397,
},
["腐朽根鬚"] = {
373897,
},
["噴液眼鏡蛇"] = {
194407,
197140,
237838,
257891,
},
["蘇拉瑪爾動畫"] = {
194415,
298925,
},
["賽拉娜注能"] = {
194419,
},
["Skull Artifact Visual"] = {
194428,
},
["餘焰不熄"] = {
194431,
},
["鱗片幻象"] = {
194448,
},
["魔化噴霧"] = {
194452,
418034,
1253811,
},
["法刃意志"] = {
194462,
},
["靜療"] = {
194465,
194507,
},
["甬道之門傳送"] = {
194471,
194474,
194477,
194479,
},
["傳送出胡恩的回憶"] = {
194472,
194587,
231726,
},
["煉獄順劈斬"] = {
194473,
239166,
},
["神聖符文"] = {
194476,
1327807,
1327832,
1327833,
1327834,
1328016,
},
["投擲繃帶"] = {
194478,
},
["召喚貝拉密強盜"] = {
194483,
},
["Force Players to Summon Mylra"] = {
194485,
},
["氣旋環繞"] = {
194486,
194493,
},
["跳躍突刺"] = {
194489,
194490,
277495,
277496,
},
["Force Cast - Encircling Winds"] = {
194494,
},
["被俘虜的女盾侍"] = {
194499,
},
["毀滅踐踏"] = {
194500,
225249,
313967,
332318,
332358,
332845,
347761,
},
["穿霧奇襲"] = {
226245,
226493,
},
["聖光匯聚"] = {
339984,
1238436,
1238705,
1238712,
1241688,
1280061,
1281669,
},
["維酷人的意志"] = {
194524,
},
["鐵矮人的意志"] = {
194525,
},
["坦卡族的意志"] = {
194526,
},
["Testing Lock"] = {
194530,
},
["被俘虜的符刻師"] = {
194532,
},
["召喚淡海洪水元素"] = {
194540,
},
["魔縛"] = {
194546,
226203,
233757,
233795,
235009,
236632,
1266762,
},
["靠左坐"] = {
194549,
},
["靠右坐"] = {
194550,
},
["Set Self to Pit Lord Death Phase"] = {
194551,
},
["召喚鳳凰蛋"] = {
194556,
194567,
},
["召喚好戰者頭錘"] = {
194563,
},
["情人椅"] = {
194565,
194582,
},
["Conversation: Khadgar & Saurfang"] = {
194566,
},
["Infusion Credit"] = {
194572,
},
["重生烈焰"] = {
194573,
},
["Item - Hourglass of Eternity Mirror Image"] = {
194577,
},
["Replace Unarmed with 1H"] = {
194580,
},
["Item - Hourglass of Eternity Force Player Cast"] = {
194581,
},
["骨錘"] = {
194583,
},
["蓄勢待發"] = {
194594,
194595,
371952,
474190,
1235091,
},
["摩菲爾的瘋狂"] = {
194596,
},
["原始折磨"] = {
194598,
},
["Amateur Hour: Confront Hunter"] = {
194600,
},
["深海污穢"] = {
194602,
227937,
228102,
230268,
232375,
},
["失魂尖嚎"] = {
194603,
194841,
},
["苦痛長矛"] = {
235923,
235932,
},
["狂野射擊"] = {
194614,
},
["鷹身人尖嘯"] = {
194616,
},
["召喚邪惡之眼"] = {
194620,
194621,
},
["Bug Testing - Tier Transition"] = {
194622,
},
["把握時機！"] = {
194627,
},
["Beam TEST"] = {
194628,
},
["法力虹吸縮小"] = {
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
["法力虹吸縮小堆疊"] = {
194654,
},
["鬼魅狂怒"] = {
194663,
228611,
},
["靈魂之旅"] = {
194669,
208158,
368054,
368071,
368793,
368812,
},
["時空裂隙"] = {
194670,
194672,
},
["腐惡膽汁"] = {
194686,
194687,
194688,
208044,
},
["戰皮束腕"] = {
194695,
},
["戰皮腰帶"] = {
194696,
},
["戰皮肩衛"] = {
194697,
},
["戰皮束褲"] = {
194698,
},
["戰皮面具"] = {
194699,
},
["戰皮手套"] = {
194700,
},
["戰皮薄靴"] = {
194701,
},
["戰皮上衣"] = {
194702,
},
["鬥縛臂環"] = {
194735,
},
["鬥縛束腰"] = {
194736,
},
["鬥縛肩甲"] = {
194737,
},
["鬥縛護腿"] = {
194738,
},
["鬥縛之握"] = {
194740,
},
["鬥縛鍊衫"] = {
194742,
},
["皮製寵物鍊"] = {
445569,
},
["General Trigger 10 to Chained Stuff"] = {
194802,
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
["設計圖清單：破碎群島長靴"] = {
194813,
},
["蕾拉妮‧語風"] = {
194814,
194816,
205733,
205737,
205738,
},
["剝皮技術：石皮皮革（等級1）"] = {
194817,
},
["剝皮技術：石皮皮革（等級2）"] = {
194818,
},
["剝皮技術：石皮皮革（等級3）"] = {
194819,
},
["剝皮技術：雷鱗（等級1）"] = {
194820,
},
["剝皮技術：雷鱗（等級2）"] = {
194821,
},
["剝皮技術：雷鱗（等級3）"] = {
194822,
},
["剝皮技術：魔能皮革（等級1）"] = {
194823,
},
["剝皮技術：魔能皮革（等級2）"] = {
194824,
},
["剝皮技術：魔能皮革（等級3）"] = {
194825,
},
["剝皮技術：完整的獸牙"] = {
194826,
},
["剝皮技術：完整的獸爪"] = {
194827,
},
["剝皮技術：軍團屠宰學"] = {
194828,
},
["剝皮技術：軍團除臟學"] = {
194829,
},
["設計圖：戰皮上衣"] = {
194830,
},
["破法者"] = {
255726,
469895,
1235023,
},
["Test Legion Creep"] = {
194838,
},
["龍火手榴彈"] = {
194855,
},
["Ping Nearby Bear"] = {
194857,
},
["設計圖清單：戰皮護甲"] = {
194862,
},
["跳！"] = {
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
365365,
365367,
365375,
367214,
367215,
1236831,
1238951,
1239382,
},
["劇毒箭"] = {
194868,
339155,
},
["法力虹吸控制器"] = {
194869,
},
["落地"] = {
194871,
194899,
204719,
210465,
287135,
287136,
346953,
},
["Risstyn Convo 01"] = {
194876,
},
["Test Legion Spike"] = {
194877,
},
["水蛭"] = {
194888,
215638,
215639,
},
["Summon drogbar for drum quest"] = {
194889,
},
["設計圖：鬥縛護甲"] = {
194891,
},
["設計圖：鬥縛鍊衫"] = {
194892,
},
["Gestate Dummy"] = {
194894,
},
["致殘嚎叫"] = {
194896,
},
["Drum 3, summon NPC 2"] = {
194897,
},
["設計圖：破碎群島頭盔"] = {
194898,
},
["暗黑箭"] = {
443605,
443617,
448569,
448571,
},
["升級：初級"] = {
194901,
},
["控制惡魔野獸"] = {
194903,
},
["Play drum 3 summon drogbar"] = {
194905,
},
["Drum 3 aura"] = {
194906,
},
["無悔"] = {
1266328,
},
["刺骨寒風"] = {
314132,
314134,
},
["蓄寒冰暴"] = {
376098,
376118,
376144,
376151,
376154,
377705,
454907,
1251356,
1251357,
1251366,
1251367,
1254864,
1254870,
1264790,
1264791,
1264796,
},
["瘟疫膿瘡"] = {
220211,
},
["嘲諷守衛"] = {
194923,
194967,
194968,
},
["城門之外"] = {
194926,
},
["Fel Secrets: Choice - Havoc/Vengeance"] = {
194938,
},
["Fel Secrets: Havoc Spec Chosen"] = {
194939,
},
["Fel Secrets: Vengeance Spec Chosen"] = {
194940,
},
["無束支配"] = {
194947,
245058,
245061,
},
["設計圖：戰皮肩衛"] = {
194948,
},
["設計圖清單：高嶺製皮"] = {
194952,
},
["Genn Taunt Dreadguard 04"] = {
194954,
},
["Genn Taunt Dreadguard 01"] = {
194955,
},
["收割靈魂"] = {
256542,
258399,
},
["升級：中級"] = {
194957,
},
["設計圖清單：艾蘇納製皮"] = {
194959,
},
["靈魂迴響"] = {
194969,
194981,
1232941,
},
["升級：高級"] = {
194962,
},
["設計圖：鬥縛肩甲"] = {
194965,
},
["Play drum 2, summon NPC 2, cast"] = {
194974,
},
["Play drum 2, summon NPC 3"] = {
194975,
},
["配方：戰皮上衣（等級2）"] = {
194976,
},
["戰鬥吼叫"] = {
194980,
},
["Play drum 1, summon NPC 2"] = {
194989,
},
["魔化陷阱"] = {
194990,
194991,
214735,
214806,
235957,
235958,
235962,
254943,
},
["Cry Havoc and Let Slip the Illidari!: Allari Taught"] = {
194996,
},
["設計圖清單：進階高嶺製皮"] = {
194997,
},
["Quest Complete: Exorcism"] = {
195002,
},
["設計圖清單：進階艾蘇納製皮"] = {
195003,
},
["傳送到二樓"] = {
195009,
},
["Chi - Teleport to First"] = {
195010,
},
["傳送到三樓"] = {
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
["時光封印"] = {
195023,
229899,
},
["梅拉的晉升"] = {
195026,
},
["滾滾翻騰的煙霧雲"] = {
195027,
},
["回收中"] = {
195028,
215656,
259224,
259368,
260491,
360204,
360205,
360208,
468749,
1302710,
1303355,
},
["伐木機操作員"] = {
195029,
},
["違抗猛襲"] = {
195031,
195033,
195035,
195036,
195038,
224473,
260040,
},
["輻射等級"] = {
195034,
},
["回春之水"] = {
195043,
267602,
267606,
},
["召喚辛尼"] = {
195044,
195045,
},
["恐嚇掃擊"] = {
195047,
},
["Navarrogg Exit Teleport"] = {
195048,
},
["刺眼凝視"] = {
195058,
195061,
210156,
210157,
235826,
235828,
253993,
253994,
},
["Slimeweed Trigger"] = {
195053,
206943,
},
["Ping Slimeweed"] = {
195055,
},
["戰刃的呼喚"] = {
195057,
195151,
195154,
208338,
},
["Cosmetic - Channel - Helya Empowers Warswords"] = {
195062,
},
["召喚裘貝卡"] = {
195065,
195066,
},
["召喚馨菲"] = {
195067,
195068,
},
["獲取陶土議會的掌控權。"] = {
195070,
},
["釋放凱恩與奧翠司"] = {
195075,
},
["陶土議會之誓"] = {
195078,
},
["地精變形"] = {
195086,
},
["護士楊打招呼"] = {
195089,
195090,
},
["珊瑚斬擊"] = {
195094,
},
["設計圖清單：高嶺製皮專家"] = {
195098,
},
["偵察行蹤：回到營地"] = {
195100,
},
["設計圖清單：艾蘇納製皮專家"] = {
195101,
},
["安置防禦者的儲物箱"] = {
195102,
},
["薩維斯之影"] = {
195106,
208728,
209014,
},
["Dungeon Temp Nightmare Shader"] = {
195110,
},
["神錘幻象"] = {
195111,
},
["希望幻象"] = {
195117,
},
["Force General Trigger to Kayn"] = {
195124,
},
["奧達奇烙印"] = {
195131,
},
["呼喚大地之靈"] = {
195132,
195134,
},
["入侵尼斯卡拉：放棄任務"] = {
195133,
},
["Ebyssian Conversation"] = {
195135,
},
["召喚紅雲"] = {
195136,
},
["呼喚石暗"] = {
195144,
195145,
},
["呼喚天角"] = {
195146,
195148,
},
["呼喚河鬃"] = {
195149,
195150,
},
["Stop the Bombardment: Illidari Foothold Demon Ward Area Trigger"] = {
195152,
},
["Stop the Bombardment: Demon Ward Defense Missile 01"] = {
195153,
},
["蟲鉤射擊"] = {
195155,
},
["Cosmetic - Skin Hippogryph"] = {
195156,
},
["漩渦池"] = {
195167,
},
["餘燼肆虐"] = {
195170,
202145,
},
["海賊帽"] = {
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
["沙許塔爾三叉戟"] = {
195186,
},
["撕骨裂髓"] = {
195182,
290541,
316746,
},
["反制系統"] = {
195189,
},
["水之噴射"] = {
196027,
254172,
},
["啟動反制系統"] = {
195213,
196169,
200364,
},
["眼罩"] = {
195219,
284907,
},
["開始任務選擇1"] = {
195221,
},
["風暴鞭笞"] = {
284302,
284305,
},
["開始任務選擇2"] = {
195223,
},
["開始任務選擇3"] = {
195224,
},
["Stop the Bombardment: Legion Devastator Missile Visual"] = {
195226,
},
["凍結房間"] = {
195227,
198229,
},
["Summon Archmage 3"] = {
195228,
},
["Permanent Feign Death（Burned, Stun, Untrackable, Uninteractible, Immune）"] = {
195230,
},
["黑爾雅登場"] = {
195231,
},
["吞噬的靈魂"] = {
195233,
},
["Mod Scale -90%"] = {
195239,
},
["鋒利魚鰓"] = {
195240,
},
["設計圖：燃燒火圈"] = {
195241,
},
["收集的靈魂"] = {
195242,
},
["健步如飛"] = {
195244,
199401,
199407,
382260,
},
["Interact demon vellum, summon NPCs, kill credit"] = {
195246,
},
["雙重攻擊"] = {
195250,
219051,
},
["迴旋鐮刀"] = {
195254,
196517,
},
["媽媽的剝皮小刀"] = {
195260,
},
["黑暗蒼穹"] = {
195265,
},
["死亡藝術"] = {
195266,
},
["雪怒之力"] = {
195267,
},
["千鶴群起"] = {
195269,
},
["進入漩渦"] = {
195271,
196756,
},
["強化護甲"] = {
195282,
212277,
232046,
232244,
267279,
472273,
},
["焦炎之痕"] = {
195283,
},
["召喚珂娃絲‧血棘"] = {
195286,
},
["召喚凱恩‧日怒"] = {
195287,
222951,
},
["烈風拳"] = {
195291,
},
["善報"] = {
195295,
195312,
195318,
280195,
285594,
},
["進入大漩渦"] = {
195296,
},
["內力移轉"] = {
195300,
195321,
395342,
},
["秘法投影"] = {
195301,
225212,
303674,
1303983,
},
["埃瑞莫斯之躍"] = {
195310,
},
["Interact Dormant Quill, kill credit"] = {
195313,
},
["設計圖：皮革騎乘鞍座"] = {
195314,
},
["冰冷之撫"] = {
195315,
},
["冰河時期"] = {
195317,
},
["Interact Dormant Broom, kill credit"] = {
195319,
},
["放手一搏"] = {
195322,
212378,
212416,
},
["迴旋冰球"] = {
195323,
},
["驅散凋萎者"] = {
195325,
197242,
},
["設計圖清單：魔化皮革製皮"] = {
195326,
},
["傷弱救星"] = {
195329,
195330,
},
["魔鑄"] = {
195333,
},
["Interact Dormant Lantern, kill credit"] = {
195337,
},
["Finish druid quest, kill credit"] = {
195339,
},
["神兵的呼喚"] = {
195343,
},
["水晶呼喚"] = {
195344,
},
["極寒脈動"] = {
195345,
},
["思維清晰"] = {
195351,
},
["暴風狂襲"] = {
195352,
},
["艾洛岱之盾"] = {
195354,
},
["組成法師議會"] = {
195356,
},
["GoGoGo Cancel"] = {
195358,
},
["先知之誓"] = {
195359,
381785,
381786,
},
["駕駛飛機"] = {
195361,
},
["怒靈狂吼"] = {
195363,
197156,
},
["Cancel Fly Plane"] = {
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
["週期性泡泡"] = {
195375,
},
["與水靈交談"] = {
195376,
},
["莫奇是魚人好朋友"] = {
195382,
},
["生成惡魔"] = {
195390,
},
["長矛衛士"] = {
195391,
214626,
},
["Create TH Conversation"] = {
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
208241,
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
215162,
215163,
215379,
215408,
215609,
216237,
218937,
218939,
228475,
228498,
228680,
228681,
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
309810,
},
["陣風狂襲"] = {
195399,
195403,
356335,
},
["暗影退避"] = {
196625,
},
["比賽大顯身手"] = {
195407,
},
["引導魔法"] = {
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
["阻斷服務"] = {
195431,
195437,
},
["凍徹心扉"] = {
195448,
338325,
},
["殘影"] = {
195450,
198589,
202818,
202819,
212800,
292222,
},
["Thieving Thistleleaf Start Credit"] = {
195468,
},
["我是一支魚叉"] = {
195476,
},
["Leave Murky Vehicle"] = {
195477,
231127,
},
["Leave Murky Vehicle Condition"] = {
195478,
231161,
},
["精力充沛"] = {
195483,
195488,
195497,
251137,
252171,
},
["沒那麼單純的寶箱"] = {
195484,
},
["污水特製炸彈"] = {
195502,
},
["酒吧保險庫"] = {
195501,
},
["利刃斧擊"] = {
195506,
195508,
},
["腐化之傷"] = {
195507,
205631,
362137,
362138,
},
["串刺"] = {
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
["The Invasion Begins: Throw Glaives"] = {
195514,
},
["黑暗撕裂"] = {
473629,
},
["騎乘沙許塔爾海馬"] = {
195527,
},
["風暴強風"] = {
195531,
195538,
},
["霜凍之日"] = {
195532,
195533,
195536,
},
["召喚吸血魔蝠"] = {
195537,
},
["凶暴劈砍"] = {
195540,
},
["Remove Passive Health Regen（70%）"] = {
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
["諾柏多展開行動"] = {
195552,
},
["Ping Council"] = {
195553,
196042,
199318,
},
["弱化的恐懼術"] = {
195556,
},
["Phase Prereq"] = {
195557,
196043,
199195,
199876,
200488,
219076,
228629,
255080,
259785,
261016,
261927,
263954,
},
["至高裁決錘"] = {
195558,
195583,
},
["心靈自癒"] = {
195559,
195606,
},
["火雲"] = {
195560,
195566,
},
["致盲啄擊"] = {
195561,
233400,
258822,
291399,
394746,
},
["花生醬與果醬三明治"] = {
195562,
},
["迷霧迴旋"] = {
195576,
195577,
},
["幻魅之矛"] = {
195579,
},
["神譴之矛"] = {
195580,
},
["地獄撕咬"] = {
195581,
},
["鬼魂突擊"] = {
195582,
},
["悶燒桶子"] = {
195586,
195598,
195603,
},
["疾如風"] = {
195599,
195605,
},
["黑色冰柱"] = {
195600,
},
["Push Mercenary Medallion"] = {
195607,
},
["Kill Credit: \"Bad Intentions\" Feathersong Quest Gossip"] = {
195612,
},
["Item - Pocket Portal Imp Summon"] = {
195613,
},
["製作一箱鎖甲"] = {
195614,
},
["黑冰"] = {
195615,
},
["傭兵坐騎"] = {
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
["靈魂之旅取消"] = {
195624,
},
["口袋夢魘之門週期效果"] = {
195626,
},
["大好機會"] = {
195627,
279876,
473192,
1254567,
},
["飄渺絕學"] = {
195630,
},
["惡作劇的財寶"] = {
195633,
},
["寶物陷阱的煙火"] = {
195634,
},
["去而復返"] = {
195639,
},
["Dust Emerge"] = {
195642,
},
["The Gauntlet Event: The Gauntlet Event TH Warning Conversation"] = {
195644,
},
["Cancel Nobundo Aura"] = {
195648,
},
["無止盡的玩具寶箱"] = {
195649,
},
["側風"] = {
195650,
196061,
196062,
388369,
388398,
388988,
},
["交錯的回憶"] = {
195655,
},
["財寶結尾"] = {
195663,
},
["Gateway Trigger"] = {
195670,
},
["高音鼓"] = {
195672,
},
["鋒利獸角"] = {
195673,
},
["Blazesight Occulus Summon Cosmetics"] = {
195678,
},
["中音鼓"] = {
195681,
},
["低音鼓"] = {
195685,
},
["超低音鼓"] = {
195686,
},
["Lower Drum Aura"] = {
195687,
},
["Low Drum Aura"] = {
195689,
},
["Medium Drum Aura"] = {
195690,
},
["High Drum Aura"] = {
195691,
},
["Drum Jump Aura"] = {
195695,
},
["魔化飛昇"] = {
195697,
195705,
},
["Drump Jump Aura"] = {
195698,
},
["復甦！"] = {
195699,
},
["召喚怒靈化身"] = {
195700,
},
["找出小動物"] = {
195702,
},
["找到小動物"] = {
195704,
},
["榮耀勳章"] = {
195710,
},
["召喚洛法爾‧河皮"] = {
195711,
},
["Kill Credit: Level Up Expert"] = {
195713,
},
["蠻野之爪"] = {
195720,
253984,
369157,
369160,
},
["野蠻槌擊"] = {
195724,
270121,
275086,
1303481,
1303488,
1303490,
},
["Item - Pocket Portal Imp Instakill"] = {
195733,
},
["薩格拉斯的選擇"] = {
195734,
195735,
197436,
},
["Red Cloud Cosmetic"] = {
195736,
},
["暗影濃霧"] = {
195741,
},
["Pink Beam"] = {
195743,
},
["防空彈幕"] = {
195744,
},
["Rivermane War Harness Visual"] = {
195746,
},
["召喚哈樂娃‧輕風"] = {
195749,
},
["召喚迦魯‧石尾"] = {
195754,
},
["永恆束鏈"] = {
195755,
},
["化險為夷"] = {
195756,
195845,
195885,
195895,
195901,
214027,
336136,
336139,
336145,
336146,
},
["檢查屍體"] = {
195759,
},
["泰坦圓盤"] = {
195762,
195763,
},
["Wrathion Conversation"] = {
195766,
},
["Titan Orb Cosmetics"] = {
195768,
},
["元能減少"] = {
195769,
},
["月羽呈現"] = {
195775,
},
["月羽熱疫"] = {
195816,
},
["孤獨之淚"] = {
195786,
},
["Ping Jubeka"] = {
195785,
199213,
},
["Drum 1 Visual Aura"] = {
195792,
},
["Drum 2 Visual Aura"] = {
195796,
},
["Drum 3 Visual Aura"] = {
195797,
},
["低語之風和玩家對話"] = {
195798,
},
["月夜梟獸羽毛"] = {
195802,
},
["召喚托格魯爾"] = {
195803,
},
["月夜梟獸脫毛"] = {
195805,
},
["鑲嵌珠寶的開鎖工具"] = {
195881,
},
["梟獸的感覺"] = {
195810,
},
["主體水晶"] = {
195814,
},
["Ping Zinnin"] = {
195817,
196041,
199209,
},
["Seat of Command: Jace's Demon Ward Area Trigger"] = {
195821,
},
["光鑄哨兵"] = {
195822,
},
["Kill Credit: \"End of the Line\" Feathersong Quest Gossip"] = {
195825,
},
["Illidari Area Trigger"] = {
195834,
},
["Unused - Moonfeather Presence"] = {
195841,
},
["Hub Intro Ping"] = {
195844,
},
["傳送門韁繩"] = {
195847,
},
["多用途的天岩"] = {
195850,
},
["多用途的漩渦藍晶"] = {
195854,
},
["寶石爭霸"] = {
195882,
},
["聊天石"] = {
195883,
},
["Thalyssra Transition Guardian Aura"] = {
195888,
228954,
},
["任務地圖"] = {
195894,
},
["血腥呼喚"] = {
195959,
203381,
203405,
203452,
},
["艾洛瑟之徑離開"] = {
195948,
},
["冰塊"] = {
195962,
},
["Mist Vulpes Passive"] = {
195974,
},
["鐵匠之錘"] = {
195978,
389594,
},
["易碎薄冰"] = {
195983,
201155,
},
["幽魂分體"] = {
195986,
195996,
197852,
197853,
},
["無間盜賊"] = {
196001,
},
["惡魔獵人：起始法術"] = {
196002,
228520,
298915,
},
["入侵尼斯卡拉：看見phaseableMO魔錘號"] = {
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
["拿取費羅米隆"] = {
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
["投毒"] = {
423819,
423826,
1285901,
},
["Ping Shinfel"] = {
196040,
},
["羽歌的藥劑"] = {
196046,
},
["Interact: Fjolrik"] = {
196048,
203190,
},
["Interact: Stokalfr"] = {
196049,
203198,
},
["FOF Mirror Image"] = {
196050,
},
["FOF Visual Dummy"] = {
196051,
},
["製作藍龍鱗片"] = {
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
["撕裂之咬"] = {
196064,
277075,
322965,
},
["配方：鬥縛鍊衫（等級2）"] = {
196065,
},
["收集峭壁荊棘"] = {
196069,
},
["惡魔潛獵者"] = {
196075,
196077,
},
["前往地深之源"] = {
196083,
207282,
},
["傳送門爆炸"] = {
231916,
235046,
},
["淨化之力"] = {
268286,
},
["克達納茲的筆記 01-02"] = {
196091,
},
["克達納茲的筆記 03"] = {
196092,
},
["傳送到石暗岩洞"] = {
196094,
196095,
},
["Holding Drogbarian Cauldron"] = {
196096,
},
["痛苦折騰"] = {
196102,
},
["動盪蔓延"] = {
196105,
453096,
},
["呣啦呱啦呱啦！"] = {
196107,
196108,
},
["鋸齒利爪"] = {
196111,
200409,
273624,
286673,
286674,
334971,
},
["Kill Credit for Scenario Completion"] = {
196116,
},
["檢察日誌"] = {
196117,
},
["劈斬揮擊"] = {
196122,
275090,
},
["燃炎爪擊"] = {
401325,
401327,
417928,
1253519,
},
["打擊天槌"] = {
196130,
},
["Thunder Drum Circle Credit"] = {
196132,
},
["海潮亂舞"] = {
196133,
196135,
},
["突襲鑄造場"] = {
196134,
},
["不穩定的符文塑造"] = {
196136,
},
["黑石破壞者"] = {
196138,
},
["目盲沙塵"] = {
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
["石塊堆"] = {
196161,
204899,
204905,
},
["灰燼使者的認可"] = {
196163,
196168,
196323,
},
["引導顫抖"] = {
196167,
},
["克達納茲的筆記 04"] = {
196172,
},
["克達納茲的筆記 07"] = {
196173,
},
["克達納茲的筆記 08"] = {
196174,
},
["Summon Guardian - Taldranis"] = {
196176,
},
["Maintained Summon Guardian - Taldranis"] = {
196177,
},
["Testing the Metal - Kill Credit"] = {
196182,
},
["護甲外殼破片"] = {
196183,
},
["取得控制"] = {
203269,
203442,
203459,
245227,
245229,
1220421,
1231305,
1232586,
},
["克達納茲的註釋覆蓋法術"] = {
196185,
},
["染血利爪"] = {
196189,
239543,
239545,
},
["從橋樑跳躍"] = {
196191,
},
["假意放逐"] = {
196192,
},
["Ashbringer Recognition"] = {
196193,
196212,
196324,
},
["捶擊之爪"] = {
196201,
196203,
},
["撕裂時空"] = {
196204,
},
["重新召喚議會"] = {
196205,
},
["災難大師"] = {
196211,
},
["無定混沌"] = {
196217,
},
["Conversation: Rivermane Refugees 001"] = {
196219,
},
["奔流之刃"] = {
196220,
196221,
},
["散播魔種"] = {
196226,
},
["餘焰"] = {
196227,
},
["竊取靈魂"] = {
196236,
},
["號令王座"] = {
196235,
196288,
196404,
},
["強化自然療癒"] = {
196240,
392378,
},
["Conversation: Bloodtotem Civilians 001"] = {
196241,
},
["強化淨化術"] = {
196248,
393024,
},
["強化淨化靈魂"] = {
196250,
383016,
},
["召喚悲慘之女"] = {
196251,
202726,
},
["召喚恐怖守衛"] = {
196252,
202728,
},
["天火降臨"] = {
196258,
},
["雙重袪毒"] = {
196260,
},
["Send Event - Objective Complete"] = {
196264,
199498,
200135,
200263,
},
["格哈尼爾認可"] = {
196265,
196266,
},
["暗影啟發"] = {
196269,
},
["強化恐懼潛獵犬"] = {
196272,
196275,
},
["小鬼爆破"] = {
205205,
268583,
296578,
296581,
464904,
464905,
},
["末日之手"] = {
196283,
},
["笨重斬擊"] = {
196289,
},
["渾沌暴風雨"] = {
196290,
196292,
},
["翻騰風暴"] = {
196296,
196298,
279513,
279515,
},
["惡魔箭"] = {
196300,
403090,
},
["生命吞噬者"] = {
196301,
215165,
},
["無盡掙扎"] = {
196304,
196305,
},
["Eye Sore"] = {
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
},
["Far Mid Cone Slice"] = {
196311,
},
["Far Cone Slice"] = {
196312,
},
["割裂爪襲"] = {
196313,
203578,
},
["召喚收集者"] = {
196315,
196405,
},
["收割農作"] = {
196317,
},
["鳳凰衝擊"] = {
196325,
},
["浴火重生"] = {
328736,
453123,
},
["青風雅致"] = {
196328,
},
["召喚殺手"] = {
196329,
196407,
},
["召喚殺手死掉的蜥蜴"] = {
196330,
},
["重生"] = {
196331,
224112,
305117,
325501,
418154,
1282155,
1290197,
},
["麥格尼來訪"] = {
196333,
},
["[PH] Mana Missile"] = {
196334,
},
["飛龍怒吼"] = {
196335,
},
["召喚蠟燭老兄"] = {
196337,
},
["海行藥水"] = {
196338,
196344,
206905,
},
["殘暴躍擊"] = {
196346,
196348,
196354,
197709,
198095,
198269,
203600,
},
["特別的訪客"] = {
196350,
},
["伊崔格來訪"] = {
196351,
},
["信仰聖光"] = {
196355,
196356,
},
["虔誠禱告"] = {
196358,
391186,
},
["淨化袪毒"] = {
196365,
196369,
},
["召喚礦工老兄"] = {
196367,
},
["神兵武器祭壇經驗加成"] = {
196374,
},
["刮淨的石皮生獸皮"] = {
196375,
},
["兇殘撕裂"] = {
196376,
},
["鞣製石皮皮革"] = {
196379,
208596,
},
["蜥蜴拖曳繩索"] = {
196380,
},
["秘法反衝"] = {
196381,
251529,
},
["石皮皮革襯裡"] = {
196382,
},
["石皮皮革補片"] = {
196383,
},
["石皮靴外層"] = {
196384,
},
["石皮皮革條"] = {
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
["刮淨的魔能皮革"] = {
196387,
},
["鞣製魔化皮革"] = {
196388,
},
["蜥蜴之塵"] = {
196390,
},
["超載法力"] = {
299522,
},
["魔化皮革皮帶"] = {
196395,
},
["石皮皮革坐騎護具"] = {
196397,
},
["浪潮之智"] = {
196398,
196915,
},
["召喚卡萊德斯"] = {
196400,
196401,
215979,
},
["滅絕"] = {
196412,
196414,
212497,
224943,
244969,
246408,
249114,
360180,
364528,
364531,
370133,
370134,
1238764,
1238765,
1238766,
1238774,
1238775,
1245734,
1252455,
},
["黑暗之光"] = {
1271817,
1271896,
1271934,
},
["聖光賜寧"] = {
196416,
},
["崇敬"] = {
196418,
219874,
},
["凝視聖光"] = {
196419,
},
["雪盲台地之戰"] = {
196424,
},
["石皮靴底"] = {
196425,
},
["Candle Dude After Credit"] = {
196426,
},
["結實的石皮長靴"] = {
196427,
},
["劣質戰皮面具"] = {
196428,
},
["治療箴言"] = {
196430,
},
["飢渴獻祭"] = {
196432,
},
["神聖指引"] = {
196434,
},
["聖光守護靈"] = {
196437,
196463,
},
["烈火之怒"] = {
196438,
},
["滌淨"] = {
196439,
},
["石皮皮革床墊"] = {
196442,
},
["設計圖：寵物床"] = {
196443,
},
["設計圖：寵物鍊"] = {
196445,
},
["黑爾雅"] = {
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
["Fire - Intro Boss"] = {
196455,
},
["魔皮護腕"] = {
196456,
},
["魔化皮革腕輪"] = {
196457,
},
["疾風之速"] = {
196458,
},
["攻城拋射"] = {
196459,
196465,
},
["潛在的力量"] = {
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
["Conversation: Torok Frag Taunt"] = {
196464,
},
["Conversation: Torok Kill Quest Taunt"] = {
196466,
},
["石皮座騎頭甲"] = {
196467,
},
["石皮座騎頸甲"] = {
196468,
},
["石皮座騎軀甲"] = {
196469,
},
["紫晶器皿"] = {
196470,
},
["惰性脈石項鍊"] = {
196471,
},
["寂酒酒瓶"] = {
196472,
},
["戰前精靈貴族織錦"] = {
196473,
},
["貴族拆信刀"] = {
196474,
},
["始途之鼓"] = {
196475,
},
["鹿骨魚鉤"] = {
196476,
},
["潤澤焚石"] = {
196477,
},
["卓格巴珠寶打磨器"] = {
196478,
},
["石木弓"] = {
196479,
},
["小鬼酒杯"] = {
196480,
},
["畸形冥淵火"] = {
196482,
},
["混沌心靈寶珠"] = {
196483,
},
["犬牙鍊衫"] = {
196484,
},
["Force Leatherworking"] = {
196485,
},
["純淨回生"] = {
196487,
},
["沐聖禱言"] = {
196489,
196490,
},
["沙許塔爾氣泡"] = {
196491,
},
["恢復信仰"] = {
196492,
196529,
210994,
},
["Channel Magic - Small Artifact XP"] = {
196493,
},
["獵食躍擊"] = {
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
["不安的大地"] = {
196498,
366115,
395559,
395560,
395561,
395562,
395563,
395565,
},
["Channel Magic - Medium Artifact XP"] = {
196499,
},
["Channel Magic - Large Artifact XP"] = {
196500,
},
["與大地之靈溝通"] = {
196505,
},
["強制玩家與大地之靈溝通"] = {
196507,
},
["狂亂利爪"] = {
196512,
213735,
213736,
283067,
283072,
467021,
},
["Fire - Boss Defeated"] = {
196520,
},
["召喚星輝透鏡"] = {
196521,
},
["Demon Detainment: Quest Complete"] = {
196523,
},
["星光信標"] = {
196525,
196531,
196554,
196572,
},
["看守者的陷阱"] = {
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
["拯救墮者"] = {
196537,
196539,
196547,
},
["薩格萊的問候"] = {
196540,
},
["孤注信仰"] = {
196542,
},
["混沌焚燒"] = {
196546,
219195,
387108,
},
["照顧…"] = {
196556,
},
["召喚憤怒的大地"] = {
196557,
},
["急速癒合"] = {
196559,
},
["蠕蟲之聲"] = {
196560,
196564,
},
["Fire - Boss Fight"] = {
196561,
},
["猛烈魔法"] = {
1234412,
},
["深淵爪牙"] = {
196565,
196568,
},
["Fire - Boss Shout"] = {
196571,
},
["設計圖：石皮坐騎護具"] = {
196574,
},
["安撫光束"] = {
196577,
},
["杜爾的祝福"] = {
196578,
196644,
},
["次元裂隙"] = {
196586,
1280868,
},
["Summon Miniboss A"] = {
196588,
196619,
},
["Summon Miniboss B"] = {
196589,
196620,
},
["Summon Miniboss C"] = {
196590,
196646,
},
["死亡怒視"] = {
237236,
},
["豐饒神癒"] = {
196596,
},
["信仰恢復"] = {
196601,
},
["神聖侍衛"] = {
196602,
},
["季風"] = {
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
["遠離邪惡"] = {
196611,
},
["Conversation: Kor'vas Quest Accept"] = {
196626,
},
["Adventuring Anxieties - Kill Credit"] = {
196628,
},
["克達納茲的筆記 06"] = {
196631,
},
["獲救"] = {
196633,
264920,
350963,
},
["克達納茲的筆記 05"] = {
196636,
},
["衝衝衝啊啊啊"] = {
196638,
},
["召喚平靜的大地"] = {
196640,
},
["砸啊啊啊"] = {
196647,
},
["星辰交會"] = {
196649,
196663,
},
["A New Direction: Choice - Kayn/Altruis"] = {
196650,
},
["擊穿"] = {
196656,
226783,
320249,
},
["A New Direction: Chose Kayn"] = {
196661,
},
["A New Direction: Chose Altruis"] = {
196662,
},
["宇宙物質"] = {
196667,
},
["Stuff of the Universe Trigger"] = {
196668,
},
["摘"] = {
196672,
220599,
},
["利刃爪"] = {
196673,
196682,
256261,
},
["界域行者"] = {
196675,
},
["Kill Credit: Hunting Skill"] = {
196679,
196680,
212840,
},
["召喚那魯"] = {
196684,
196685,
196687,
},
["發出勝利聲響"] = {
196689,
},
["發出失敗聲響"] = {
196690,
},
["Level Up Eligible Shaman - Earth"] = {
196692,
},
["心靈之聲"] = {
196704,
},
["神聖影像"] = {
196705,
336401,
392988,
405216,
},
["來生"] = {
196707,
322719,
},
["埃薩"] = {
196708,
},
["獄火之王"] = {
196710,
215320,
224103,
224105,
226802,
226804,
},
["丟50分"] = {
196712,
},
["50 Point Torch（Catch）"] = {
196713,
},
["酒罈破！"] = {
196720,
},
["清爽佳釀"] = {
196721,
325093,
},
["犧牲秘法師的靈魂"] = {
196724,
},
["特別快遞"] = {
196730,
196732,
196733,
196734,
287049,
1217874,
},
["犧牲賽維斯‧明焰"] = {
196731,
},
["賽維斯犧牲我"] = {
196735,
},
["滅寂連打"] = {
196736,
228563,
},
["千杯不醉"] = {
196737,
},
["連珠狂拳"] = {
196740,
196741,
},
["真氣環身"] = {
196743,
196744,
196745,
196746,
196747,
},
["生氣小鬼"] = {
196765,
},
["召喚布瑞德利砲塔"] = {
196754,
},
["小鬼傳送門"] = {
196760,
},
["Kill Credit: Level Up Apprentice"] = {
196761,
},
["心靈專注"] = {
196762,
196773,
390693,
},
["Imp Generator Portal Aura"] = {
196763,
},
["召喚：布蘭道夫"] = {
196766,
},
["持續召喚：布蘭道夫"] = {
196767,
},
["水晶增生"] = {
196776,
201165,
},
["閃電之手"] = {
196786,
220062,
},
["虛空連結"] = {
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
},
["岩轉石移"] = {
196791,
246935,
},
["攜帶卓格巴路障"] = {
196803,
},
["莫阿格碎擊"] = {
196808,
},
["聖光爆發"] = {
361393,
361654,
1230609,
1230612,
1230640,
1237284,
1246583,
1282897,
1284126,
1284176,
},
["死亡氣息"] = {
331084,
346244,
},
["布署卓格巴路障"] = {
196815,
},
["鯉魚玩具水域測試"] = {
196820,
},
["開啟牢門"] = {
196992,
196993,
197009,
197010,
},
["天生的獵人：隱蔽陷阱"] = {
196823,
},
["不穩定的桶子"] = {
196827,
},
["旋風刃"] = {
196829,
196830,
},
["Sled Vehicle Visual"] = {
196831,
},
["Barrel Vehicle Visual"] = {
196832,
},
["靈魂囚房"] = {
196833,
},
["Carp Toy Timeout Despawn"] = {
196837,
},
["投擲靈魂囚房"] = {
196841,
},
["投擲卓格巴路障"] = {
196842,
196843,
},
["漂浮的桶子"] = {
196848,
},
["刺穿凋萎者"] = {
196849,
},
["Play Summon Ysera Scene"] = {
196850,
},
["鐵線絞纏"] = {
196861,
256148,
},
["Battle Bonds - Kill Credit"] = {
196863,
},
["毒藥大師"] = {
196864,
378436,
},
["Ping Oakin Ironbull"] = {
196865,
},
["Pilfered Provisions Start Credit"] = {
196872,
},
["Cosmetic - Druid Morph Impact（5x）"] = {
196873,
},
["神聖專注"] = {
196874,
221660,
221661,
},
["Conversation: Torok Stonedark Crystal Taunt"] = {
196878,
},
["肅穆禱言"] = {
196879,
},
["召喚刮爪"] = {
196880,
},
["野性突擊"] = {
196881,
196884,
202498,
202505,
215802,
1262328,
1263592,
1263594,
},
["絕不留情"] = {
305759,
350223,
442612,
442613,
472660,
},
["驚懼毒霧"] = {
196891,
196934,
},
["海潮之靈"] = {
196900,
},
["鯊魚偵測範圍"] = {
196906,
},
["召喚雪羽"] = {
196908,
219906,
224263,
},
["Hunter Artifacts - Dalaran Aura"] = {
196909,
},
["潛藏者復生"] = {
196910,
198832,
198837,
},
["暗影技法"] = {
196911,
196912,
426595,
},
["天才或瘋子"] = {
196920,
},
["打帶跑"] = {
196922,
462784,
462797,
1213890,
1219716,
},
["熾熱殉難者"] = {
196923,
223316,
225833,
},
["Call Souls"] = {
196925,
},
["十字軍之力"] = {
196926,
},
["登船小隊"] = {
196927,
209752,
209754,
},
["備用繩鉤"] = {
196931,
},
["巫毒圖騰"] = {
297423,
},
["高能炸藥"] = {
196933,
},
["快速拔槍"] = {
196938,
459794,
1279347,
},
["殘酷命運"] = {
327393,
327396,
},
["暗影領主"] = {
196945,
},
["暗影飛襲"] = {
196948,
196949,
},
["召喚鯊魚"] = {
196950,
278136,
},
["卡德加的魔杖"] = {
197024,
},
["燃燒彈幕"] = {
196956,
196967,
},
["Frost DK - Entrance"] = {
196966,
},
["[DNT] Feeding Time"] = {
196968,
},
["Suramar Intro - Preload Personal Phase"] = {
196972,
},
["Conversation - Disgraced Runecarver"] = {
196975,
},
["暗影大師"] = {
196976,
196980,
252091,
},
["軍團的呼喚"] = {
1237710,
1242433,
},
["Arcane Cast Directed"] = {
196978,
},
["Shadow Imp Spawn"] = {
196981,
},
["猛烈魔化能量"] = {
196988,
204763,
},
["活水"] = {
196994,
},
["Frost DK - Throne 1"] = {
196999,
},
["機動出擊"] = {
197000,
197003,
},
["Frost DK - Complete 1"] = {
197001,
197079,
},
["Green Shadowy Aura"] = {
197005,
},
["進入沙許塔爾弩砲"] = {
197006,
},
["殺人意圖"] = {
197007,
381630,
},
["Living Water Aura Visual and Area Trigger"] = {
197011,
},
["吸血撕咬"] = {
197013,
265725,
265735,
314451,
},
["鯊魚召喚光環"] = {
197015,
},
["機械陸行"] = {
197021,
},
["微弱的秘法殘影"] = {
197027,
},
["Echo Ping"] = {
197029,
197094,
197095,
},
["Activate Prison Objects"] = {
197037,
},
["野外求生高手"] = {
197038,
},
["致命毒釀"] = {
197044,
},
["衝鋒大門"] = {
197048,
},
["隱藏泰羅索斯"] = {
197057,
197058,
},
["石樹皮術"] = {
197061,
},
["Frost DK - Complete 2"] = {
197063,
},
["Frost DK - Complete 3"] = {
197065,
},
["勇戰衝鋒"] = {
197066,
197508,
},
["Collecting Spirits Credit"] = {
197068,
},
["摧毀孵化器"] = {
197069,
},
["礫石彈幕"] = {
197070,
197074,
197077,
},
["解讀殘影"] = {
197071,
},
["Start Split Conversation"] = {
197075,
},
["巨岩突擊"] = {
197081,
197082,
},
["Stahp"] = {
197087,
},
["一閃而逝的秘法殘影"] = {
197089,
},
["脈動的秘法殘影"] = {
197090,
},
["Blade Credit"] = {
197092,
},
["Restless Sea Victory Reward（Shrine 01）"] = {
197093,
},
["亡靈低語"] = {
197096,
197097,
228417,
228570,
228587,
228589,
228591,
},
["Cosmetic - Magic Channel Omni（State）"] = {
197100,
},
["Polymorph: Fish"] = {
197106,
197113,
},
["戰鬥傷害"] = {
197108,
286932,
},
["穿刺觸手"] = {
197596,
197597,
},
["野怪"] = {
197114,
217349,
},
["秘法同化"] = {
197115,
},
["Tormented Earth Visual"] = {
197116,
},
["General Trigger 10 to Hunter NPCs"] = {
197122,
},
["還有一點淘氣"] = {
197126,
},
["神聖"] = {
197128,
199701,
222872,
223840,
226350,
226633,
},
["Knife Throwing - Points +1"] = {
197132,
},
["Knife Throwing - Points +5"] = {
197133,
},
["避難處"] = {
197134,
310841,
},
["泰坦專注"] = {
197139,
245346,
245704,
245825,
251086,
},
["地殼碎擊"] = {
197145,
275905,
275907,
1307110,
},
["Summon Tormentor 01（Minion）"] = {
197146,
},
["主手攻擊"] = {
197148,
315414,
},
["General Trigger 20 to Hunter NPCs"] = {
197149,
},
["生成稜鏡"] = {
197151,
225816,
},
["Summon Tormentor 02（Minion）"] = {
197158,
},
["Summon Tormentor 03（Boss）"] = {
197159,
},
["彌米倫的甲殼"] = {
197160,
197161,
},
["雷霆之顎"] = {
197162,
},
["起伏之沙"] = {
197164,
197165,
},
["壓制大地"] = {
197169,
197223,
},
["Send Disgraved Runecarver Event"] = {
197170,
},
["揭露折磨者"] = {
197176,
},
["Kill Credit: \"A Way Back In\" Astoril Quest Gossip"] = {
197177,
},
["獵手優勢"] = {
197178,
211138,
},
["鬼魂視野"] = {
197182,
197183,
199612,
199616,
200885,
},
["魔化鑽刺"] = {
197185,
},
["蠕蟲饗宴"] = {
197196,
197212,
},
["Dakaar Shadow Visual"] = {
197200,
},
["Frostmourne Aura 2"] = {
197202,
},
["裂地浩劫"] = {
197214,
197619,
216170,
417447,
451385,
451386,
457531,
467283,
},
["伊瑟拉傳送門"] = {
197216,
},
["救命，我在掉落"] = {
197225,
},
["Play Scene: Monk - Order Pronouncement Speech"] = {
197229,
},
["Monk - Order Formation"] = {
197230,
},
["靜默刃襲"] = {
197231,
},
["窒息之流"] = {
197232,
},
["惡魔之吻"] = {
197233,
},
["斷腸"] = {
197234,
222491,
},
["奮力突刺"] = {
197237,
197239,
},
["蹂躪"] = {
197238,
263857,
},
["貓類反應"] = {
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
["幽靈護甲"] = {
197244,
},
["萬獸之王"] = {
197248,
},
["哈提生命力追蹤器"] = {
197249,
},
["鉤舌"] = {
197252,
197253,
},
["The Frozen Flame - Abandon"] = {
197254,
197255,
},
["閃爍暗影"] = {
197256,
220136,
},
["魔化戰刃"] = {
197258,
197263,
197327,
197328,
197333,
},
["Malfurion Beam"] = {
197269,
},
["超光速觸發"] = {
197270,
},
["靈魂汲取迷霧"] = {
197273,
},
["風暴射擊"] = {
197278,
197371,
},
["Test - Tic Tac Toe interact"] = {
197280,
},
["閃電競技場"] = {
197325,
},
["Cancel Client-Side Scene: Pre-Huln Flashback"] = {
197331,
},
["酒桶狂飆"] = {
197332,
197362,
212045,
212046,
212083,
},
["艾切羅的祝福"] = {
197342,
},
["探路者"] = {
197343,
228350,
},
["哈提之絆"] = {
282143,
},
["Scaling By Item Level"] = {
197345,
197352,
197378,
202569,
202571,
202592,
},
["Chen Holding Keg and Staff"] = {
197347,
},
["兇殘陷阱"] = {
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
["螯鉗"] = {
197350,
},
["召喚雲蛟"] = {
197353,
211870,
},
["風暴神威奔騰"] = {
197354,
},
["Cat Boss Reveal Scene"] = {
197355,
},
["Cancel/Complete Scene - Hunter Boss"] = {
197356,
},
["AoE Dummy"] = {
197357,
212111,
},
["投效暴風城"] = {
197364,
},
["投效奧格瑪"] = {
197366,
},
["憤怒之力覆蓋"] = {
197367,
},
["機運撕咬"] = {
197369,
},
["Bug Sprayer Cosmetic"] = {
197377,
},
["包中乾坤"] = {
197387,
},
["風暴羈絆"] = {
255028,
255127,
},
["終局：剔骨"] = {
197393,
197496,
},
["終局：夜刃"] = {
197498,
},
["暗影束縛"] = {
197396,
197400,
201196,
252875,
1246300,
1264991,
},
["終局"] = {
197406,
},
["Shadow Cosmetic"] = {
197407,
},
["Funeral Cinematic"] = {
197410,
},
["向量視線"] = {
197412,
},
["地脈虹吸"] = {
1285923,
},
["厄滅之魂"] = {
197415,
197422,
197507,
213628,
213685,
},
["Riverbend Phase Nixxer"] = {
197416,
},
["復仇削斬"] = {
197418,
197429,
},
["Riverbend Approach - Clean-Up"] = {
197424,
},
["擊殺猛撲"] = {
197425,
197426,
},
["魔化斬"] = {
226730,
241212,
1294763,
},
["鞠躬"] = {
197431,
197434,
433684,
},
["Mesa Approach - Clean-Up"] = {
197435,
},
["復仇化身"] = {
197438,
197796,
197802,
204984,
},
["蔻妲光束"] = {
197445,
},
["艾洛瑟光束"] = {
197452,
},
["目盲之風"] = {
197455,
},
["上前線"] = {
197457,
},
["Kill Credit: Understone Breacher"] = {
197458,
},
["飛行到森林瀑布"] = {
197460,
},
["Mesa Approach - Teleport 05"] = {
197461,
},
["地底河流"] = {
197462,
},
["希望重現"] = {
197469,
},
["Ael'yith - Intro"] = {
197472,
197522,
},
["召喚迷霧魅影"] = {
197473,
},
["Ael'yith - Tyndrissen"] = {
197474,
},
["Ael'yith - Ishkaneth"] = {
197475,
},
["Ael'yith - Getting Madder"] = {
197476,
},
["Ael'yith - Siphon Destroyed"] = {
197477,
},
["黑暗衝刺"] = {
197478,
197484,
1227558,
1255625,
1255626,
},
["水銀之速"] = {
197479,
197481,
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
["平衡共鳴"] = {
197488,
197632,
},
["野性戰鬥共鳴"] = {
197490,
202155,
202157,
},
["守護者共鳴"] = {
197491,
217615,
},
["恢復共鳴"] = {
197492,
},
["狂怒之血"] = {
197500,
273172,
1331260,
},
["艾斯蘭 - 啟動啟用飛行坐騎"] = {
197510,
},
["爆裂月刃"] = {
197513,
},
["Credit - Revil Convinced"] = {
197516,
},
["凋萎噬咬"] = {
197525,
},
["General Trigger 40 to Hunter NPCs"] = {
197533,
},
["General Trigger 30 to Hunter NPCs"] = {
197536,
},
["虹吸被毀"] = {
197544,
},
["殘暴刃擊"] = {
197546,
},
["General Trigger 45 to Hunter NPCs"] = {
197553,
},
["General Trigger 99 to Hunter NPCs"] = {
197555,
},
["惡魔殺手 500"] = {
197557,
},
["Oro's Overlook: Event Start"] = {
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
1289598,
},
["傳送到狩獵場"] = {
197575,
},
["傳送到宴廳"] = {
197577,
},
["魔能爆發"] = {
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
["膽汁噴射"] = {
197594,
},
["Hess 3 Tribes Complete"] = {
197585,
197588,
},
["巨蟲標記"] = {
197591,
},
["馬爾加洛抵達"] = {
197593,
197685,
},
["Kill Credit: \"Quality of Life\" Iadreth Found"] = {
197600,
},
["黑暗之擁"] = {
197604,
},
["人群"] = {
197607,
225288,
},
["影手裏劍"] = {
197610,
197611,
},
["General Trigger 50 to Hunter NPCs"] = {
197612,
},
["貓首領跑向洞穴場景"] = {
197615,
},
["Cancel/Complete Scene - Boss To Cave"] = {
197616,
},
["告知飛行點"] = {
197631,
197633,
197634,
244467,
244468,
244469,
244470,
},
["Corrupted Wounds - AI Cast"] = {
197635,
},
["The Dawning Light - Abandon"] = {
197636,
},
["保育光線"] = {
197642,
},
["一人軍團"] = {
197643,
},
["爆裂黑影"] = {
197645,
},
["取得長矛"] = {
197649,
197650,
197651,
},
["Amateur Hunter Conversation"] = {
197652,
},
["Val'sharah Playtest"] = {
197654,
},
["Conversation: Amateur Hunters"] = {
197655,
},
["Force Reaction 1 = Enemy"] = {
197656,
},
["黯角空中事件"] = {
197657,
},
["Koda Green Shout FX"] = {
197665,
},
["蔻妲傳送門衝擊"] = {
197667,
},
["Portal Precast Visual"] = {
197669,
},
["艾洛瑟自然之手"] = {
197671,
},
["我會"] = {
197672,
},
["Force Jewelcrafting"] = {
197676,
},
["Genn Greymane Follow-Up Conversation"] = {
197678,
},
["移除腐化之傷"] = {
197679,
},
["Play Summon Ysera Scene REVISED"] = {
197680,
},
["無盡的恐懼"] = {
197681,
},
["Scenario - Advance Step Dummy Spell"] = {
197682,
},
["鏡相"] = {
197683,
277711,
279699,
279700,
280644,
327483,
330724,
331910,
1230315,
},
["Reactivate Ward Credit"] = {
197684,
},
["召喚暗碎水晶"] = {
197686,
},
["Conversation: Kindle Spawns"] = {
197693,
},
["Candle of Command: Complete"] = {
197698,
},
["魔化劇毒"] = {
197702,
},
["Jared Test"] = {
197705,
},
["戒律法衣"] = {
197711,
216135,
},
["痛苦源於心"] = {
197713,
},
["領角鹿衝鋒"] = {
197714,
197718,
197719,
197720,
},
["光影之緣"] = {
197715,
},
["Generic - Small Camera Shake on Impact（Players only - 150 yard radius）"] = {
197722,
},
["Prevention Aura"] = {
197723,
197725,
214658,
227084,
231603,
},
["強制施放魔眼光束"] = {
197726,
197732,
},
["末日預言者"] = {
197727,
1247499,
},
["Anduin Intro Conversation"] = {
197728,
197865,
},
["信仰為盾"] = {
197729,
368424,
368861,
},
["Ping Anduin for Reaction on Enter"] = {
197730,
},
["殘暴上鉤拳"] = {
197733,
},
["捕獵者的凝視"] = {
197737,
197738,
289418,
298073,
298075,
},
["消散水晶"] = {
197741,
},
["吃雞"] = {
197742,
243870,
370740,
403448,
},
["魔化焚燒"] = {
216829,
},
["騷動之水"] = {
197753,
},
["Summon Taxi to Val'sharah"] = {
197754,
},
["Conversation - Player Intro"] = {
197755,
},
["Kill Credit: Portal to Val'sharah"] = {
197756,
},
["Fire - Boss Talk"] = {
197760,
},
["Template Spell"] = {
197761,
237625,
},
["預支時間"] = {
197762,
197763,
390691,
390692,
},
["虔誠疾步"] = {
197766,
197767,
},
["水晶陷阱"] = {
197769,
197771,
},
["聖光選召"] = {
197772,
197775,
},
["Test Client Scene"] = {
197777,
},
["觸鬚"] = {
197778,
201178,
277141,
1278771,
},
["馴服暗影"] = {
197779,
},
["共享榮光"] = {
197781,
},
["Save Yourself: Teleport In, Intermediate Loc"] = {
197790,
},
["Save Yourself: Summon Farondis Vehicle, Intermediate Loc"] = {
197791,
},
["Leaders Conversation + Kill Credit"] = {
197794,
},
["殲滅猛擊"] = {
337491,
},
["瑪法里恩預先施放自然之手"] = {
197808,
},
["瑪法里恩自然之手"] = {
197809,
},
["邪惡猛擊"] = {
197810,
},
["虔誠壁壘"] = {
197815,
},
["Enveloping Darkness: Periodic Aura"] = {
197820,
},
["Enveloping Darkness: Periodic Trigger"] = {
197822,
},
["把瓦里安的信交給玩家"] = {
197826,
},
["Sigurd Kill Credit"] = {
197830,
},
["信仰扭曲"] = {
197831,
197832,
},
["The Fel Hammer Beam Event: Fel Beam from Top to Bottom Bunny"] = {
197833,
},
["手裏劍風暴"] = {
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
["狂風暴怒"] = {
197839,
198213,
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
["明光邃影"] = {
197846,
},
["The Fel Hammer Beam Event: Lady-in-Waiting Beam"] = {
197847,
},
["強力溺水潰擊"] = {
197854,
},
["黑爾痛擊"] = {
197856,
},
["前往潘達利亞"] = {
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
["Slimeweed Explosion"] = {
197887,
},
["Send General Trigger 89"] = {
197888,
197893,
},
["天雷聚頂"] = {
197895,
},
["Set Self to Clawdayshus Phase"] = {
197898,
},
["剪影"] = {
197899,
},
["迷霧裹身"] = {
197900,
},
["Warrior Order Formation - Dalaran Aura"] = {
197902,
},
["心平氣和"] = {
197903,
},
["骯髒的靴子"] = {
197906,
},
["Kobold Quests: Leave Throne"] = {
197907,
},
["邃影"] = {
197914,
197917,
216212,
},
["Meet with Saurfang Credit"] = {
197921,
},
["\"Meet with Vol'jin\" Credit"] = {
197927,
},
["設計圖：多用途的天岩"] = {
197931,
},
["呼嘯狂風"] = {
197932,
197933,
},
["Cosmetic - Healing Wave"] = {
197935,
},
["挑戰維酷諸王"] = {
197940,
},
["Conversation - Horde Leaders"] = {
197944,
},
["憐憫"] = {
197951,
336674,
},
["快速割裂"] = {
197952,
},
["好鬥"] = {
197954,
},
["Interact: Fjolrik Firm"] = {
197955,
},
["小心謹慎"] = {
197957,
},
["Interact: Fjolrik Poke"] = {
197958,
},
["夢魘影像"] = {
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
["咆哮轟鳴"] = {
197969,
197982,
197984,
197986,
197988,
197989,
208642,
},
["阻擋場景"] = {
197970,
},
["Rosalyn Speaks: Bridge"] = {
197973,
},
["碎骨猛襲"] = {
197974,
},
["開始護送"] = {
197978,
205692,
235171,
285370,
},
["召喚瑞維爾"] = {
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
["超出距離"] = {
197983,
205697,
212822,
235173,
243749,
},
["命令龍捲風"] = {
197987,
},
["Range Check Trigger"] = {
197990,
205693,
235175,
},
["戳擊之刺"] = {
197991,
},
["傑基的帽子"] = {
197993,
},
["Accept Saurfang's Offer Credit"] = {
197994,
},
["被烙印"] = {
1252138,
1252793,
},
["召喚泰坦守衛者"] = {
197998,
},
["繼續護送"] = {
198001,
205700,
235176,
292203,
},
["橫衝直撞"] = {
198002,
198003,
198004,
198007,
198093,
198102,
204881,
},
["一輩子的好朋友（好啦，其實只是中立）"] = {
198005,
},
["繼續護送低"] = {
198012,
205699,
235172,
},
["逆轉情勢"] = {
198020,
198023,
198027,
},
["晶化地面"] = {
198024,
216470,
470381,
},
["神聖之錘"] = {
432929,
},
["Stage 1 RP"] = {
198043,
},
["Stage 2 RP"] = {
198044,
},
["Stage 3 RP"] = {
198045,
},
["Stage 4 RP"] = {
198046,
},
["Stage 5 RP"] = {
198047,
},
["Stage 6 RP"] = {
198048,
},
["Aura of Haste <NYI>"] = {
198055,
},
["Aura of Mastery <NYI>"] = {
198056,
},
["Aura of Vengeance <NYI>"] = {
198057,
},
["開始米爾拉生成動作"] = {
198061,
},
["靈風護甲"] = {
198062,
},
["燃燒的決心"] = {
198063,
221404,
233973,
},
["稜彩披風"] = {
198064,
198065,
},
["Aura - Mylra has Fallen"] = {
198066,
},
["黑暗原力"] = {
225795,
},
["眾人之罪"] = {
198074,
198076,
},
["發光碎片"] = {
205807,
},
["憎恨凝視"] = {
198079,
331209,
339057,
},
["憎恨衝鋒"] = {
198080,
198250,
224188,
},
["7.0 Jewelcrafting - Startquest Choice 1"] = {
198082,
198218,
199429,
},
["7.0 Jewelcrafting - Startquest Choice 2"] = {
198083,
198219,
199430,
},
["7.0 Jewelcrafting - Startquest Choice 3"] = {
198084,
198220,
199431,
},
["設計圖：致命的深淵琥珀"] = {
198085,
},
["1st Ambush Ping"] = {
198087,
},
["召喚黑騎兵"] = {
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
["蔓延劇毒"] = {
198092,
354895,
},
["緻密寒冰"] = {
198096,
},
["撤回追隨者"] = {
198098,
},
["拾取戰刃"] = {
198101,
},
["高速撞擊"] = {
198109,
},
["時光護盾"] = {
401280,
},
["Leyfall: Seen Scene - Dragon Lifts Big Crystal"] = {
198113,
},
["Rokmora Ability Callout 01"] = {
198122,
},
["深層碎冰"] = {
198123,
198124,
1247025,
},
["Rokmora Ability Callout 02"] = {
198125,
},
["破空飛刀"] = {
198128,
381631,
},
["設計圖：迅速的艾蘇石"] = {
198129,
},
["設計圖：精湛的皇后蛋白石"] = {
198130,
},
["Rokmora Callout 01"] = {
198135,
},
["Rokmora Callout 02"] = {
198136,
},
["神經休克"] = {
198145,
301484,
},
["噴射水柱"] = {
405419,
},
["PvP Stats - Set Stats - Script Effect"] = {
198147,
},
["酷寒凝聚"] = {
198148,
},
["折磨弱者"] = {
252906,
},
["集中強化"] = {
414379,
},
["Return to the Black Temple: Keystone Activated Beam"] = {
198159,
},
["飛行路線：雷霆圖騰"] = {
198160,
},
["召喚吸血蜘蛛"] = {
198164,
},
["關閉地磚"] = {
198165,
},
["打開地磚"] = {
198167,
},
["老兵"] = {
198173,
},
["傳送到葛羅瑪許堡"] = {
198174,
198175,
},
["Windwalker Teleport"] = {
198176,
},
["延緩護送"] = {
198181,
205701,
235170,
},
["追隨者：伊崔格"] = {
198182,
},
["飛到天空之牆"] = {
198183,
199305,
199309,
199310,
199506,
},
["2nd Ambush Trigger"] = {
198184,
},
["榮譽束縛"] = {
468809,
},
["沒價值"] = {
198189,
198190,
},
["2nd Ambush Ping"] = {
198196,
},
["Genn Greymane Main Conversation"] = {
198197,
},
["重獲價值"] = {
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
["Conversation - Alfhild Saves Player"] = {
198208,
},
["吉爾尼斯獅鷲獸坐騎"] = {
198209,
},
["Area Trigger 3"] = {
198212,
},
["取消召喚瑞維爾"] = {
198215,
198268,
199627,
},
["比劃"] = {
198217,
266116,
},
["最近才談過"] = {
198223,
366817,
},
["開始組隊戰鬥"] = {
198224,
},
["最近剛暈倒"] = {
198225,
},
["Intro Conversation"] = {
198226,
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
263804,
263879,
263888,
264043,
264182,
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
270245,
270253,
270255,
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
277368,
277370,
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
["看到寶藏"] = {
198230,
},
["蛛卵纏繞"] = {
198231,
},
["召喚惡魔陷捕者"] = {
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
["鑄以熔岩"] = {
198236,
},
["元能之魂"] = {
198238,
198240,
204880,
},
["正在孵化"] = {
198239,
219533,
},
["殘暴重擊"] = {
198245,
214169,
228780,
228784,
},
["Windwalker - Intro"] = {
198246,
},
["狂風澎湃"] = {
198247,
},
["元素治療"] = {
198248,
198249,
},
["耀眼風暴"] = {
201006,
},
["見者有分"] = {
198265,
198368,
},
["Pirate Charge"] = {
198270,
198272,
198336,
},
["Follow Messenger Grozrug Credit"] = {
198274,
},
["召喚怨靈"] = {
198276,
198278,
198279,
1245796,
1270080,
},
["設計圖：天岩戒環"] = {
198280,
},
["設計圖：深淵琥珀戒環"] = {
198281,
},
["設計圖：艾蘇石戒環"] = {
198282,
},
["Credit - Camp Investigated"] = {
198287,
},
["莉莉的寶石甲蟲"] = {
198291,
},
["疾風打擊"] = {
198292,
198293,
},
["Kill Credit: \"Mglrgrs Of Our Grmlgrlr\""] = {
198295,
208920,
215134,
},
["風暴匯聚"] = {
198299,
198300,
384363,
394864,
420305,
},
["搭建索隆迪爾的火葬柴堆"] = {
198301,
},
["Cordana Intro"] = {
198309,
198312,
},
["剃刀刃"] = {
198313,
},
["See Treasure: Tracking Quest"] = {
198316,
198319,
198344,
},
["Jace's Escort Conversation"] = {
198325,
},
["提示莉莉施放目盲之風"] = {
198326,
},
["調校指南針"] = {
198333,
198335,
198424,
198425,
198444,
198445,
},
["火鱗生成"] = {
198338,
},
["布蘭道夫的鬥志"] = {
198346,
},
["元能匯聚"] = {
198349,
},
["[UNUSED]Equip Fel-Infused Warglaives"] = {
198352,
},
["幽靈牽引"] = {
198354,
},
["Conversation: Immolanth Accept"] = {
198359,
},
["原始暴怒"] = {
198360,
198376,
198379,
198386,
198387,
},
["Summon Quest Flavor NPC"] = {
198362,
},
["風暴亂舞"] = {
198367,
},
["騎乘沃戈斯"] = {
198373,
},
["石暗卜魯之拳"] = {
198380,
},
["投擲石暗水晶"] = {
198382,
198383,
213924,
},
["Runic Brand"] = {
198391,
},
["不諧回音"] = {
198392,
},
["夢魘隕星"] = {
198400,
198401,
198402,
198432,
198464,
212464,
213784,
},
["Placeholder Completion Button"] = {
198403,
},
["墜落"] = {
198413,
198420,
330923,
330924,
377135,
426657,
},
["TBD <NYI>"] = {
198423,
},
["山之擊"] = {
198428,
216290,
216292,
},
["野獸控制"] = {
198433,
223727,
226324,
},
["狼群首領"] = {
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
["獨行俠"] = {
198437,
198438,
198926,
},
["PvP Stats - Spec Stat Template - All Specs"] = {
198439,
},
["慟哭"] = {
288019,
292574,
344438,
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
["Legion Gateway - Teleporter On"] = {
198452,
},
["已裝備了神聖武器被動能力"] = {
198456,
},
["已裝備了魔化武器被動能力"] = {
198457,
},
["已裝備了暗影武器被動能力"] = {
198458,
},
["已裝備了血魄武器被動能力"] = {
198459,
},
["已裝備了火焰武器被動能力"] = {
198460,
},
["已裝備了靈魂武器被動能力"] = {
198461,
},
["已裝備了閃電武器被動能力"] = {
198463,
},
["已裝備了水之武器被動能力"] = {
198465,
},
["已裝備了風之武器被動能力"] = {
198466,
},
["已裝備了秘法武器被動能力"] = {
198467,
},
["已裝備了冰霜武器被動能力"] = {
198468,
},
["已裝備了釀酒武器被動能力"] = {
198469,
},
["已裝備了迷霧武器被動能力"] = {
198471,
},
["已裝備了自然武器被動能力"] = {
198472,
},
["煉獄之力"] = {
198479,
207375,
},
["伙伴們乾杯"] = {
198489,
198491,
212210,
354425,
},
["死亡喧鬧"] = {
198490,
217959,
},
["血腥狩獵"] = {
198492,
198498,
198708,
},
["碎裂"] = {
302447,
302448,
302449,
302451,
302461,
302463,
303177,
350732,
400417,
448610,
463227,
469966,
469967,
1235552,
1235555,
},
["亡徒之握"] = {
198504,
},
["末日狼群"] = {
198505,
226015,
},
["高山姿態"] = {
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
["裂骨踏擊"] = {
198511,
},
["殘暴衝擊"] = {
198512,
199553,
221144,
},
["魔化蝙蝠信號"] = {
198515,
},
["AOE Credit"] = {
198516,
198531,
},
["死人不會告密"] = {
198517,
},
["觸發華爾琪"] = {
198522,
198523,
198536,
198539,
198540,
198542,
},
["掠奪護甲"] = {
198529,
208535,
},
["Conversation - Necromancer Mystics"] = {
198532,
},
["Accept Quest（Ping Questgiver）"] = {
198534,
},
["華爾琪拉印記"] = {
198535,
},
["Conversation - Helarjar Sentry"] = {
198537,
},
["Conversation - Helarjar Commander"] = {
198538,
},
["劈斬重砍"] = {
198553,
},
["Revil Talk Trigger"] = {
198554,
},
["碎脊猛擊"] = {
198559,
198563,
},
["Conversation - Boss Spawn"] = {
198562,
},
["Attack Ping"] = {
198566,
234050,
},
["Phantasm Area Trigger"] = {
198567,
},
["魅靈傳送"] = {
198570,
},
["斷筋碎骨"] = {
198571,
198572,
258195,
262369,
262371,
264921,
264923,
280031,
316906,
388933,
434705,
463206,
1307099,
},
["裝備巨劍"] = {
198573,
},
["Ysera To Nightmare - Talking Head"] = {
198574,
},
["Conversation - Helya and the Blades"] = {
198575,
},
["凶暴拳擊"] = {
198577,
214575,
468750,
},
["Ysera Circling Nightmare - Talking Head 01"] = {
198578,
},
["Ysera Circling Nightmare - Talking Head 02"] = {
198581,
},
["Ysera Circling Nightmare - Talking Head 03"] = {
198582,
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
["墓穴幽靈視覺效果"] = {
198591,
198721,
},
["幽靈陷阱基座"] = {
198592,
},
["Ysera At Cave - Talking Head"] = {
198593,
},
["殺死沃戈斯"] = {
198596,
},
["燃燒重踢"] = {
198597,
},
["雷霆之擊"] = {
215553,
430038,
437717,
437719,
437743,
455094,
},
["Despawn Azoran"] = {
198602,
},
["檢查高等精靈的屍體"] = {
198606,
},
["Strafe Run Timer"] = {
198609,
},
["Conversation - Helya Post Fight 1"] = {
198611,
198612,
},
["憤怒機器"] = {
198613,
198614,
},
["呼叫盟友"] = {
198615,
256488,
272189,
},
["雷霆爆裂"] = {
393206,
},
["Bruls Before Jewels - Kill Credit"] = {
198620,
},
["Valhallas - To Hunting Ground"] = {
198624,
},
["精準削斬"] = {
198635,
},
["Victory Line Conversation 1"] = {
198639,
},
["Victory Line Conversation 2"] = {
198640,
},
["Victory Line Conversation 3"] = {
198644,
},
["Summon Guardian - Jabrul"] = {
198645,
},
["Maintained Summon Guardian - Jabrul"] = {
198646,
},
["Aggro Line Conversation 1"] = {
198648,
},
["Aggro Line Conversation 2"] = {
198649,
},
["Aggro Line Conversation 3"] = {
198650,
},
["下流技倆"] = {
198652,
},
["詛咒冤魂"] = {
224680,
224733,
},
["白骨之魂"] = {
198661,
},
["暗影之撫"] = {
198665,
209427,
209708,
},
["暗刀難防"] = {
198675,
198688,
337149,
},
["召喚鷹身人"] = {
198692,
300026,
300035,
300821,
},
["受折磨的鬼魂"] = {
198702,
267226,
267227,
},
["鬼靈強化"] = {
198704,
},
["召喚鷹身人02"] = {
198706,
},
["騰躍撤離"] = {
198722,
198792,
278079,
},
["怒不可遏"] = {
198731,
198732,
262226,
262227,
},
["釋放末日"] = {
198736,
199055,
},
["摧毀風暴寶珠"] = {
198742,
},
["悍勇之光"] = {
198743,
},
["歐丁的祝福"] = {
198747,
202160,
231410,
},
["佐拉克"] = {
198749,
198840,
},
["澎湃"] = {
280561,
300082,
300086,
302639,
302699,
302714,
302718,
},
["騰躍撤離目標"] = {
198759,
},
["Prancing Escape Validation Aura"] = {
198763,
},
["設計圖：多用途的漩渦藍晶"] = {
198797,
},
["邪惡蘑菇"] = {
198910,
198915,
198937,
198953,
220369,
},
["破壞專家"] = {
198802,
212991,
},
["殘暴衝鋒取消光環"] = {
198805,
221142,
},
["巨像之影"] = {
198807,
429635,
},
["墓穴骷髏視覺效果"] = {
198809,
},
["Ularogg Ability Callout 03"] = {
198815,
},
["引導符文結界"] = {
198816,
},
["回響碎擊"] = {
198821,
198827,
},
["Ularogg Callout 01"] = {
198822,
},
["Ularogg Callout 03"] = {
198823,
},
["Ularogg Ability Callout 02"] = {
198824,
},
["Ularogg Ability Callout 01"] = {
198825,
},
["Ularogg Ability Callout 04"] = {
198826,
},
["放置外觀"] = {
198829,
199694,
},
["Summon Vereesa, trigger next spell"] = {
198848,
},
["耐久狂怒"] = {
198877,
411764,
412591,
412595,
412598,
},
["Remove Passive Health Regen（50%）"] = {
198879,
},
["腐化重傷"] = {
198880,
},
["Heavily Corrupted Wounds - AI Cast"] = {
198881,
},
["移除腐化重傷"] = {
198882,
},
["危險迷霧"] = {
198883,
},
["超級揮擊"] = {
198884,
},
["佐拉克解除坐騎"] = {
198887,
},
["Interact: Stokalfr Quest Accept"] = {
198890,
},
["碎裂風暴"] = {
198895,
198899,
198900,
198901,
},
["Learn of the Fate of the Horde Credit"] = {
198893,
},
["傳送到杜洛塔的葬禮"] = {
198896,
198897,
200282,
},
["御風"] = {
198905,
223242,
226728,
},
["Vile Mushroom Trigger"] = {
198907,
},
["Stop the Bombardment: Knockback from Devastator"] = {
198908,
},
["邪惡爆發"] = {
330614,
},
["釀酒"] = {
198921,
223240,
226726,
},
["燼火風暴"] = {
1254865,
},
["出發去冒險囉！"] = {
198932,
},
["與詹德維克保持中立"] = {
198938,
},
["眨眼擊發的槍盔"] = {
198939,
},
["抓住馨菲"] = {
198940,
198942,
198949,
198951,
199175,
},
["飛往靈魂守望"] = {
198941,
218564,
},
["傳送獵人進入劇情"] = {
198946,
},
["蟲群風暴"] = {
382570,
382572,
1309352,
1309361,
1309367,
},
["飛到斯鐸海姆"] = {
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
["蟲群風暴視覺效果"] = {
198957,
213891,
213893,
213894,
},
["靈魂銷蝕"] = {
198961,
200904,
200905,
206303,
},
["鶴"] = {
198964,
},
["戰術槍盔"] = {
198965,
},
["手動槍機槍盔"] = {
198966,
},
["強化槍盔"] = {
198967,
},
["可攜式子彈發射器"] = {
198972,
200297,
200341,
},
["火藥炸彈"] = {
198973,
396307,
},
["壓動式繃帶槍"] = {
198974,
200300,
},
["槍枝組"] = {
198975,
199056,
199084,
200301,
},
["自動鐵錘"] = {
198976,
},
["滅團偵測水晶塔"] = {
198977,
199117,
199923,
200210,
200211,
},
["槍靴"] = {
198978,
},
["達拉然內部蟲洞產生器"] = {
199981,
},
["扳機"] = {
198981,
},
["劫福斯電池"] = {
198982,
},
["劫福斯滅團偵測模組"] = {
200159,
},
["劫福斯煙火展示模組"] = {
198987,
},
["劫福斯點心發送模組"] = {
198988,
},
["劫福斯機甲戰鬥模組"] = {
198990,
},
["潰敵士氣"] = {
199023,
},
["7.0 Artifacts - Dalaran Aura"] = {
199028,
},
["捨身護友"] = {
199037,
199038,
},
["Speak to the Warchief Credit"] = {
199039,
},
["Speak with Jace Credit"] = {
199046,
},
["Conversation - Funeral"] = {
199047,
},
["Feign Death Ping"] = {
199048,
},
["凡人劈斬"] = {
199050,
},
["General Trigger 99（Override Points）（AE）"] = {
199052,
},
["Attend the Ceremony Credit"] = {
199057,
},
["Summon Flying Apata"] = {
199065,
},
["魔化之視"] = {
199081,
199082,
224079,
},
["Hidden Intentions - Kill Credit"] = {
199083,
},
["征途戰狼"] = {
199085,
199086,
199088,
},
["轟隆踐踏"] = {
199090,
260275,
289511,
358475,
},
["厄運蟲群"] = {
199091,
199095,
199113,
},
["催眠雲霧"] = {
199092,
199101,
199141,
199143,
204954,
},
["粉碎之斧"] = {
199102,
199169,
},
["末日旋風"] = {
199107,
199121,
},
["血腥狂亂"] = {
199108,
377965,
},
["痛苦無比"] = {
199111,
},
["險惡腐蝕"] = {
199112,
},
["滅團偵測光環"] = {
199118,
199119,
},
["吸取殆盡"] = {
199120,
329307,
},
["劍盾合璧"] = {
199127,
273444,
273445,
392533,
397843,
397844,
},
["哨兵"] = {
199130,
206817,
236348,
284721,
385438,
393504,
393505,
393506,
450369,
1253599,
1277684,
},
["純淨暗影"] = {
199131,
},
["Creeping Doom / Pinning Spears Conversation 1"] = {
199133,
},
["Creeping Doom / Pinning Spears Conversation 2"] = {
199134,
},
["Creeping Doom / Pinning Spears Conversation 3"] = {
199135,
},
["Creeping Doom / Pinning Spears Conversation 4"] = {
199136,
},
["Petrifying Curse / Penetrating Spears Conversation 1"] = {
199137,
},
["Petrifying Curse / Penetrating Spears Conversation 2"] = {
199138,
},
["Petrifying Curse / Penetrating Spears Conversation 3"] = {
199139,
},
["Petrifying Curse / Penetrating Spears Conversation 4"] = {
199140,
},
["低姿衝鋒"] = {
199146,
},
["Adam's Hunter's Mark Invisible Camera"] = {
199149,
},
["賈岡諾斯碎擊"] = {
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
["穿刺犄角"] = {
199151,
458409,
},
["動盪本質"] = {
199152,
},
["末日種子"] = {
199153,
},
["刺螫蟲群"] = {
199155,
199157,
201733,
291421,
438677,
438687,
441641,
460041,
},
["酸性之矛"] = {
199159,
199161,
199164,
},
["Stinging Swarm Visual"] = {
199160,
},
["暗影咒術"] = {
199163,
},
["癢癢！"] = {
199168,
},
["尖刺之舌"] = {
199176,
199178,
199187,
199335,
205417,
205418,
216910,
276314,
},
["躍擊封喉"] = {
199179,
199182,
},
["Elerion Intro Conversation"] = {
199181,
},
["靈魂連結充能"] = {
199183,
},
["獵食撕咬"] = {
211877,
271782,
368514,
},
["驚懼領主之詐"] = {
199193,
},
["破碎"] = {
199194,
250081,
250083,
339480,
357990,
},
["召喚議會/卡萊德斯"] = {
199196,
},
["烈焰劍身"] = {
199197,
},
["調整情緒"] = {
199201,
},
["戰鬥渴望"] = {
199202,
199203,
200847,
410311,
419602,
419603,
1244547,
1244550,
1244553,
},
["屠宰場"] = {
199204,
280747,
352998,
354788,
},
["血肉暗影"] = {
199212,
},
["靈魂長夜"] = {
199214,
},
["煉獄火召喚"] = {
199215,
},
["溺斃的維酷人"] = {
199217,
},
["甜美靈魂"] = {
199220,
199221,
386620,
386621,
},
["取消召喚辛尼"] = {
199223,
},
["取消召喚裘貝卡"] = {
199224,
},
["石之心"] = {
199227,
199230,
199233,
},
["General Trigger 10（Target Self and Summons）"] = {
199228,
},
["魔化火焰牆"] = {
199231,
},
["Teleport: Hub 1"] = {
199236,
},
["踐踏猛擊"] = {
199237,
},
["Dreadlord Conversation"] = {
199239,
},
["Ravencrest Ghost Visual"] = {
199243,
},
["跳往安全地帶"] = {
199247,
199248,
},
["致命迴盪"] = {
199257,
1260229,
},
["逼入瘋狂"] = {
199259,
},
["死亡之願"] = {
199261,
331510,
},
["Tracking Quest - Stage 1 Demon Attack Complete"] = {
199262,
},
["召喚預言者費倫"] = {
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
["召喚大德魯伊哈繆爾‧符文圖騰"] = {
199277,
224335,
},
["Teleport: 1-1a"] = {
199278,
},
["恐懼倍增"] = {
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
["調協光束：黃"] = {
199291,
},
["Attune Beam: Green"] = {
199293,
},
["Attune Beam: Purple"] = {
199294,
},
["Teleport: Start"] = {
199295,
},
["啟動大型傳送門"] = {
199301,
},
["惡魔獵人滑翔狀態"] = {
199303,
},
["幼龍出生"] = {
199304,
},
["鯊魚！"] = {
199306,
199308,
199314,
199315,
262542,
262543,
262544,
386036,
},
["召喚旋風"] = {
211461,
},
["命令：進攻！"] = {
199311,
},
["孵化幼龍"] = {
199313,
372619,
373159,
},
["寶庫首領死亡"] = {
199317,
},
["取消召喚議會"] = {
199319,
},
["神聖視野"] = {
199324,
},
["自由無束"] = {
199325,
305394,
},
["移除虛弱"] = {
199330,
236184,
},
["奴役貝許塔爾"] = {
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
["抓住兔子"] = {
199363,
},
["凝結之霧"] = {
199364,
},
["霧之罩氅"] = {
199365,
},
["織霧之道"] = {
199366,
},
["紹昊之護"] = {
199367,
},
["黑羽堡主的餘韻"] = {
199368,
},
["詛咒之魂"] = {
199369,
216463,
216721,
216722,
216724,
244840,
},
["延長治療"] = {
199372,
},
["舒和療癒"] = {
199377,
},
["詛咒之魂啟動"] = {
199378,
231100,
},
["召喚遊俠歐瑞斯提守護者"] = {
199381,
},
["靈魂綑綁"] = {
199384,
199391,
},
["震地狂哮"] = {
199385,
199389,
},
["Mourner Transform"] = {
199386,
},
["倏忽的擁抱"] = {
199388,
},
["雪跡"] = {
199390,
},
["Barrel Callout Convo"] = {
199392,
},
["崩碎潰擊"] = {
199394,
199414,
199462,
199504,
199505,
},
["米爾拉"] = {
199395,
},
["進展的行軍"] = {
199398,
},
["Portal Arrive Conversation"] = {
199399,
224948,
},
["Leaders Funeral Intro Mourning Conversation"] = {
199400,
},
["魔化熔爐"] = {
199402,
254402,
},
["Spiked Tongue Check Auras"] = {
199403,
},
["惡魔學識"] = {
199406,
223301,
226497,
},
["設計圖：致命的先知之眼"] = {
199417,
},
["設計圖：迅速的曙光石"] = {
199418,
},
["設計圖：精湛的暗影紅寶石"] = {
199419,
},
["General Trigger 20（Target Self and Summons）"] = {
199421,
},
["神聖儀式"] = {
199422,
},
["純淨之心"] = {
199424,
210540,
},
["魔化儀式"] = {
199426,
199438,
252496,
},
["光暈"] = {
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
["Conversation: Arrival at Moonglade"] = {
199439,
},
["逆風收割者"] = {
199440,
216708,
},
["復仇聖光"] = {
199441,
},
["時間不諧"] = {
199442,
},
["Jace Exit Conversation"] = {
199444,
},
["心靈創傷"] = {
199445,
},
["終極犧牲"] = {
199452,
},
["漂泊行走"] = {
199451,
},
["漂泊躍擊"] = {
199453,
},
["祝福之手"] = {
199454,
},
["榮耀祝福"] = {
199455,
},
["廣傳福音"] = {
199456,
},
["索隆迪爾篝火幫手"] = {
199459,
},
["莉莉的風箏"] = {
199463,
199464,
202474,
202475,
311877,
},
["Windwalker Fly Home"] = {
199468,
},
["跳躍退避"] = {
199470,
199474,
199551,
373946,
},
["吞噬怒火"] = {
199472,
199646,
337130,
387065,
387066,
},
["索隆迪爾的火葬柴堆火焰"] = {
199473,
},
["Shoulderl Charge Cancel Aura"] = {
199478,
},
["心靈連結"] = {
199484,
322649,
331432,
},
["迷霧精華"] = {
199485,
},
["織夢"] = {
199488,
1242114,
1242115,
1242116,
},
["Jace Intro Conversation"] = {
199489,
},
["啟動惡魔四伏"] = {
199491,
},
["Ping Jaina for Exit"] = {
199496,
200110,
},
["拿取蒼天之拳"] = {
199499,
199500,
199501,
200107,
},
["奧柏克"] = {
224657,
},
["漂泊衝鋒"] = {
199503,
},
["強化陷阱"] = {
199518,
},
["騎士之怒"] = {
444069,
},
["遠行者"] = {
199523,
199564,
},
["騎士勇武"] = {
199524,
213613,
},
["設計圖：聊天石"] = {
199526,
},
["精確瞄準"] = {
199527,
199803,
338652,
},
["與獸群合一"] = {
199528,
},
["致命蛇咬"] = {
199532,
201422,
},
["Aspect of the Beast - NYI"] = {
199533,
},
["Begin Examining High Elf Corpse, Send Event and Fire Spell"] = {
199534,
},
["Misha, Charge! - NYI"] = {
199535,
},
["Bird of Prey - NYI"] = {
199538,
},
["十字軍衝鋒"] = {
199540,
248802,
249982,
},
["光榮戰馬"] = {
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
["殘暴攻擊"] = {
199556,
199557,
},
["逃脫結束"] = {
199558,
},
["召喚風箏"] = {
199559,
266200,
267038,
},
["感應不義"] = {
199561,
199566,
},
["Start Karazhan Scenario"] = {
199562,
},
["生命迷霧"] = {
199563,
199565,
388548,
},
["躍動之霧"] = {
199573,
388701,
},
["惡魔狩獵"] = {
199585,
},
["Conversation"] = {
199588,
199611,
199633,
199670,
199774,
200012,
200455,
200519,
203291,
203989,
214091,
214094,
214100,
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
237860,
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
244889,
245043,
245116,
245117,
246802,
246987,
246988,
246990,
247822,
247823,
247824,
248282,
248283,
248284,
248285,
248286,
248287,
248431,
248432,
248433,
248434,
248994,
250094,
250129,
250180,
250181,
250518,
250561,
250562,
250563,
250564,
250565,
250566,
250667,
250668,
250920,
250972,
251066,
251099,
251194,
251214,
251250,
251252,
251255,
251256,
251343,
251348,
251950,
251951,
252058,
252059,
252069,
252079,
252081,
252160,
252161,
252218,
252223,
252224,
252225,
252226,
252227,
252228,
252229,
252332,
252333,
252466,
252467,
252491,
252492,
252604,
252805,
252806,
252807,
252808,
252809,
252810,
252811,
252812,
252813,
252814,
252815,
252816,
252817,
252818,
252819,
252820,
252821,
252822,
252823,
252824,
252825,
252826,
252898,
252899,
252900,
252901,
252999,
253225,
253315,
253316,
253388,
253389,
253392,
253393,
253637,
253638,
253792,
253800,
253811,
253812,
253835,
253836,
255766,
255823,
255962,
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
263836,
263837,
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
264601,
264602,
264695,
264696,
264707,
264716,
264717,
264718,
264719,
264721,
264722,
264723,
264724,
264726,
264727,
264728,
264729,
264781,
264782,
264808,
264809,
264822,
264824,
264850,
264851,
264932,
264933,
264934,
265058,
265059,
265406,
265603,
265619,
265696,
265697,
265795,
265796,
267123,
267124,
267125,
267126,
267151,
267352,
267353,
267363,
267365,
267829,
267946,
268090,
268092,
268093,
268097,
268098,
268100,
268102,
268104,
268105,
268106,
268107,
268108,
268109,
268110,
268111,
268112,
268113,
268114,
268115,
268116,
268117,
268118,
268119,
268120,
268121,
268123,
268124,
268132,
268133,
268134,
268135,
268136,
268137,
268138,
268139,
268141,
268142,
268143,
268145,
268146,
268147,
268149,
268150,
268151,
268152,
268154,
268155,
268156,
268157,
268159,
268160,
268161,
268162,
268163,
268164,
268181,
268182,
268189,
268190,
268318,
268319,
268320,
268321,
268323,
268324,
268325,
268326,
268327,
268328,
268367,
268368,
268379,
268380,
268404,
268406,
268445,
268449,
268453,
268454,
268455,
268456,
268487,
268488,
268588,
268601,
268606,
268614,
268628,
268630,
268633,
268635,
268687,
268688,
268821,
268822,
269012,
269014,
269158,
269159,
269488,
269489,
270712,
270715,
270716,
270725,
270726,
270728,
270729,
270730,
270731,
270732,
270733,
270735,
270736,
270737,
270738,
270739,
270740,
270741,
270743,
270744,
270745,
270746,
270747,
270748,
270749,
270750,
270751,
270752,
270753,
270754,
270755,
270761,
270762,
270763,
270764,
270765,
270766,
270768,
270769,
270770,
270771,
270772,
270773,
270774,
270775,
270776,
270777,
270778,
270779,
270780,
270781,
270782,
270783,
270784,
270786,
270787,
270788,
270789,
270790,
270791,
270792,
270793,
270794,
270795,
270796,
270797,
270798,
270799,
270800,
270801,
270802,
270803,
270805,
270806,
270807,
270821,
270822,
270840,
270847,
270848,
270849,
270850,
270851,
270852,
270853,
270854,
270855,
270856,
270857,
270858,
270859,
270860,
270861,
270862,
270863,
270864,
270880,
270883,
270884,
270906,
270907,
270909,
270911,
270912,
270913,
270914,
270915,
270916,
270917,
270918,
270919,
271081,
271082,
271085,
271086,
271088,
271089,
271090,
271091,
271235,
271236,
271469,
271470,
271471,
271472,
271473,
271474,
271475,
271476,
271477,
271478,
271506,
271507,
271512,
271513,
271514,
271515,
271516,
271517,
271521,
271522,
271523,
271524,
271525,
272198,
272199,
273442,
273582,
273584,
273585,
273586,
273588,
273589,
273590,
273591,
273592,
273593,
273594,
273595,
273596,
273648,
273649,
273722,
273723,
273879,
273880,
273881,
273882,
273894,
273925,
273926,
273928,
273929,
274622,
274640,
274641,
274666,
274667,
274668,
274669,
274670,
274672,
274673,
274674,
274675,
274677,
274678,
274679,
274681,
274863,
274864,
274865,
274866,
274867,
274868,
274869,
274870,
274871,
274872,
274873,
274874,
274875,
274876,
274877,
274878,
274879,
274880,
274881,
274882,
274883,
274884,
275075,
275938,
275939,
275941,
275942,
275943,
275944,
275945,
275946,
275947,
275948,
275949,
275950,
275951,
275952,
278451,
278453,
278586,
278590,
279188,
279192,
279279,
279280,
279625,
279627,
281500,
281645,
281646,
281647,
281649,
281967,
281972,
282639,
282640,
282641,
282643,
282644,
282645,
282646,
282647,
282648,
282649,
282650,
282651,
282652,
282653,
282654,
282655,
282656,
282657,
282658,
282659,
282660,
282661,
283115,
283116,
283119,
283120,
283154,
283155,
283355,
283356,
283568,
283569,
283702,
283703,
283820,
283821,
283822,
283872,
283873,
283874,
283875,
284303,
284304,
284531,
284533,
284535,
284536,
284537,
284538,
284539,
284541,
284574,
284575,
285102,
285103,
285104,
285105,
285106,
285107,
285108,
285109,
285110,
285111,
285112,
285113,
285114,
285115,
285116,
285117,
285119,
285121,
285122,
285123,
285129,
285130,
285131,
285132,
285133,
286013,
286014,
286303,
286507,
286513,
286678,
286679,
287008,
287010,
287012,
287013,
287014,
287018,
287019,
287022,
287023,
287029,
287031,
287032,
287077,
287078,
287148,
287248,
287422,
287426,
287489,
287555,
287577,
287584,
287618,
287628,
287842,
287856,
287857,
287858,
287985,
288003,
288367,
288762,
288805,
288886,
289008,
289010,
289020,
289029,
289046,
289049,
289056,
289227,
289231,
289309,
292546,
292548,
292549,
292554,
295103,
295104,
295105,
295106,
297884,
297885,
297886,
297887,
298506,
298773,
298775,
298778,
298780,
299633,
299634,
299635,
299636,
299637,
299638,
299639,
299640,
299641,
299642,
299643,
299644,
300089,
300094,
300592,
300725,
303066,
316681,
316682,
323082,
323083,
323084,
323085,
323086,
327033,
327034,
327035,
327036,
327333,
331184,
331720,
331724,
333025,
333026,
333169,
338440,
339592,
344514,
},
["殘暴屠殺之力"] = {
199590,
},
["巨岩絕壁之力"] = {
199591,
},
["黑色風暴之力"] = {
199592,
},
["尖嘯淵獄之力"] = {
199593,
},
["設計圖：豹眼石"] = {
199597,
},
["Conversation: Meet Arch Druid"] = {
199599,
},
["地底藏寶"] = {
199600,
},
["骷髏旗"] = {
199603,
},
["The Invasion Begins: Silent Assist - 02 Ping"] = {
199610,
},
["淡入"] = {
199613,
241195,
453970,
},
["諸王之絆"] = {
199614,
199620,
199621,
199622,
},
["Assault on Mardum: Fel Spreader Fel Explosion"] = {
199617,
},
["守衛惡魔變形"] = {
199623,
199635,
199637,
199639,
222311,
},
["Mod Scale 15%"] = {
199624,
},
["吞噬中"] = {
199629,
199705,
396959,
},
["傷害自身10%"] = {
199630,
},
["Ping Revil"] = {
199631,
199734,
},
["天尊吐息"] = {
199640,
199641,
199656,
214411,
325210,
325213,
},
["野性戰鬥"] = {
199649,
223258,
287224,
},
["傳說中的武器：玩家選擇"] = {
199653,
},
["Dummy AOE Rat Alert"] = {
199655,
},
["製造強效石頭碎片"] = {
199659,
},
["Kill Credit: \"One Small step for Magic\" Ritual Complete"] = {
199660,
},
["Forge FX"] = {
199664,
},
["玉龍的祝福"] = {
199665,
389422,
},
["星星之火"] = {
199666,
},
["邪惡匕首"] = {
199674,
},
["Tower Destroyed 2"] = {
199675,
218619,
224903,
224904,
},
["Tower Destroyed 3"] = {
199676,
224905,
},
["Arganoth Lands Conversation"] = {
199677,
},
["末語"] = {
199683,
199816,
215776,
263716,
},
["破碎的灰燼使者"] = {
199684,
},
["震撼衝擊"] = {
199686,
199687,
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
["The Adventure Continues - Quest Complete"] = {
199696,
},
["追隨者：莉莉‧風暴烈酒"] = {
199697,
},
["陷捕者擊暈玩家"] = {
199698,
},
["陷捕者觸發擊暈"] = {
199702,
},
["Their Numbers Are Legion: Fel Beam"] = {
199707,
},
["Their Numbers Are Legion: Fel Beam 001"] = {
199708,
},
["傳送：龍眠神殿"] = {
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
["已裝備了熔岩武器被動能力"] = {
199715,
},
["Force Add Brain"] = {
199717,
224949,
250785,
},
["Move to Varian Conversation"] = {
199718,
},
["寒冬罩氅"] = {
199719,
214975,
228579,
359011,
372114,
372115,
},
["腐朽光環"] = {
199720,
199721,
228581,
232352,
},
["墓穴熱疫"] = {
199722,
},
["生與死"] = {
288855,
},
["災疫"] = {
199724,
},
["難馴吶喊"] = {
199726,
},
["拿取…"] = {
199728,
203480,
213015,
409680,
1302187,
},
["掐死瑞維爾"] = {
199735,
},
["符刻結界石"] = {
199739,
199769,
},
["談判"] = {
199743,
},
["夢魘束縛"] = {
199752,
313263,
313266,
313268,
},
["Ulthalesh Dropped"] = {
199756,
199771,
},
["檢視秘典"] = {
199759,
},
["General Trigger 1"] = {
199762,
210121,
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
["吸取靈魂基礎"] = {
199781,
},
["飛到提里斯法林地"] = {
199782,
199793,
199794,
},
["設計圖：曙光指環"] = {
199783,
},
["設計圖：預言指環"] = {
199784,
},
["設計圖：大漩渦指環"] = {
199785,
},
["進入翡翠夢境"] = {
199790,
199791,
200640,
206552,
206553,
},
["秘法符文"] = {
199792,
200480,
200483,
200629,
221769,
228518,
386493,
},
["我乃風暴神兵"] = {
199795,
},
["Ursoc's Lair: Spawn Scenario"] = {
199796,
},
["防護球體"] = {
199797,
},
["能量條"] = {
199800,
325285,
338726,
429974,
442274,
470364,
1310147,
},
["紹昊的智慧迷霧"] = {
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
["Ursoc's Lair: Scenario Credit"] = {
199830,
},
["隨時出鞘"] = {
199832,
},
["啟動符文"] = {
199840,
200471,
259788,
259800,
259801,
259802,
259838,
375375,
},
["Dummy Interact"] = {
199841,
275333,
},
["Reverse Cast"] = {
199843,
200467,
},
["取消達奈"] = {
199846,
},
["瘋狂殘念"] = {
199849,
},
["奪魂之言"] = {
199853,
288307,
},
["煞婪"] = {
199855,
},
["Phase Change Conversation 1"] = {
199857,
},
["Phase Change Conversation 2"] = {
199858,
},
["取得風暴神兵"] = {
199860,
199862,
199863,
},
["秘法防禦"] = {
226033,
},
["頭盔"] = {
199867,
246839,
266932,
419700,
419711,
419735,
419756,
420019,
420041,
420043,
420045,
},
["Credit - Scenario Complete"] = {
199868,
200229,
},
["Warm Up For Shadow Priest Acquisition Scenario"] = {
199874,
},
["無縛閃電"] = {
199884,
199886,
},
["雪崙之霧"] = {
199887,
199888,
},
["Meet with Khadgar Credit"] = {
199889,
},
["Boost 2.0 - UI Call - Unhighlight Spells"] = {
199891,
},
["Ursoc's Lair: Wave 1 Conversation"] = {
199897,
},
["Ursoc's Lair: Wave 2 Conversation"] = {
199898,
},
["Ursoc's Lair: Wave 3 Conversation"] = {
199899,
},
["Ursoc's Lair: Wave 4 Conversation"] = {
199900,
},
["Ursoc's Lair: Wave 5 Conversation"] = {
199901,
},
["Ursoc's Lair: Wave 6 Conversation"] = {
199902,
},
["Ursoc's Lair: Wave 7 Conversation"] = {
199903,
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
["Malfurion Escapes Conversation 1"] = {
199912,
},
["Generic Camera Scene With Text"] = {
199913,
397379,
463887,
},
["追獵高手"] = {
199921,
231390,
261678,
441347,
441352,
444849,
},
["自然支配之力"] = {
199922,
},
["神聖特效"] = {
199932,
},
["7.0 Zone Intro - Highmountain"] = {
199942,
},
["艾薩拉之眼"] = {
199944,
},
["取得厄索克之爪"] = {
199953,
199960,
},
["對話 - 卡德加走上台階"] = {
199955,
},
["虛空蛛毒"] = {
199956,
200036,
},
["看板"] = {
199958,
199959,
},
["Conversation - Summoned Khadgar Part 2 - Alliance"] = {
199961,
},
["Conversation - Summoned Khadgar Part 2 - Horde"] = {
199962,
},
["獲得設計圖：巫術暗影紅寶石墜飾"] = {
199968,
},
["獲得設計圖：祝福曙光勳章"] = {
199970,
},
["強化生命通道"] = {
199973,
199998,
},
["獲得設計圖：扭曲混沌魔石頸飾"] = {
199974,
},
["獲得設計圖：隱匿暗影紅寶石墜飾"] = {
199975,
},
["獲得設計圖：寧靜先知項鍊"] = {
199976,
},
["獲得設計圖：復仇混沌魔石頸飾"] = {
199977,
},
["獲得設計圖：森林漩渦護符"] = {
199979,
},
["操控大砲"] = {
199980,
},
["獲得設計圖：無畏先知項鍊"] = {
199982,
},
["獲得設計圖：遠古漩渦護符"] = {
199983,
},
["獲得設計圖：正義曙光勳章"] = {
199984,
},
["獲得設計圖：噬血怒岩頸甲"] = {
199987,
},
["獲得設計圖：恐怖怒岩頸飾"] = {
199988,
},
["停止引導"] = {
199989,
199990,
},
["設計圖：職業項鍊"] = {
199991,
},
["惡魔砲彈"] = {
200009,
203701,
234527,
234546,
},
["傳送門異常"] = {
199994,
234815,
},
["Walk with Khadgar Credit"] = {
199996,
},
["Ticks Cosmetic"] = {
199997,
199999,
200000,
},
["殘影朦朧"] = {
200003,
},
["召喚援軍"] = {
200005,
200104,
200353,
245546,
263112,
321823,
322730,
328518,
342255,
},
["魔化殲滅"] = {
200006,
200008,
},
["Summoned Khadgar Part 2 Conversation Selector"] = {
200013,
},
["抓住賽里福瑞"] = {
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
["召喚蟲腸"] = {
200022,
},
["覲見國王"] = {
200023,
},
["腐蝕蹤跡"] = {
200031,
200034,
200042,
200043,
},
["召喚獄卒"] = {
200032,
200038,
200039,
202115,
209260,
},
["被監禁"] = {
200033,
},
["取消蟲腸"] = {
200044,
},
["Mobilizing for War- Abandon"] = {
200045,
},
["結界石啟動"] = {
200047,
},
["末日夢魘"] = {
200067,
221062,
221063,
221068,
221267,
221268,
431587,
431588,
},
["召喚劫福斯"] = {
200246,
},
["秘法特效"] = {
200065,
},
["治療波動"] = {
200071,
216251,
463865,
},
["血魄"] = {
200079,
223175,
226514,
},
["穢邪"] = {
200080,
223193,
226516,
},
["Conversation - Ritual Announce"] = {
200089,
},
["亡者與遭譴者"] = {
200094,
202243,
},
["取出心臟"] = {
200095,
},
["Listen to the Council of Six Credit"] = {
200097,
},
["巨大撕咬"] = {
200100,
},
["借魂殺人"] = {
200101,
},
["Player Listening to Leaders"] = {
200102,
202552,
228893,
},
["血腥傷口"] = {
200103,
231999,
},
["遊俠獵網"] = {
200108,
206755,
},
["神秘的書籍"] = {
200109,
231937,
},
["傳送至岸邊"] = {
200112,
},
["拿起遭譴者之顎"] = {
200114,
200134,
200136,
200143,
201206,
},
["Cosmetic - Dalaran Portal"] = {
200127,
},
["聖光顯跡"] = {
200128,
},
["召喚煉獄保衛者"] = {
200129,
},
["Sound Test Object Spell"] = {
200137,
},
["Meet the Envoy Credit"] = {
200138,
},
["Conversation - Kirin Tor Envoy"] = {
200141,
},
["Grizzly Hills: Lea Arrival Conversation"] = {
200147,
},
["設計圖：鑲嵌珠寶的開鎖工具"] = {
200151,
},
["遭譴者之顎"] = {
205138,
},
["投擲飛斧"] = {
200163,
200167,
},
["Conversation - Player Enters First Area"] = {
200165,
},
["Kill Credit: Relic of Ursoc"] = {
200168,
},
["Debris Falls 01"] = {
200169,
203006,
},
["Debris Falls 02"] = {
200173,
},
["魔刃豹"] = {
200175,
200176,
},
["膿瘡撕裂"] = {
440084,
},
["Assign Credit, Despawn Target"] = {
200184,
},
["Durotar Zone Aura"] = {
200187,
},
["夢魘黏液"] = {
200190,
200191,
212854,
222027,
},
["召喚信使"] = {
200197,
},
["自動鐵錘模式"] = {
200204,
200205,
},
["[DNT] Pearl Throw"] = {
200207,
},
["守護天使"] = {
200209,
345108,
440151,
},
["煙火展示模式"] = {
200212,
200214,
},
["點心發送模式"] = {
200215,
200216,
},
["閃亮模式"] = {
200217,
200218,
},
["機甲戰鬥模式"] = {
200219,
200220,
203465,
203466,
},
["蟲洞生成模式"] = {
200221,
200222,
},
["熱能鐵砧模式"] = {
200223,
200225,
},
["戰爭召喚"] = {
200226,
},
["Monkey Test Visual - Primal Rage"] = {
200236,
},
["吞噬弱者"] = {
214229,
},
["Monkey Test Visual - Bubble Shield"] = {
200240,
},
["Monkey Test Visual - Electrocute"] = {
200241,
},
["史力弗男爵召喚惡魔守衛"] = {
200245,
},
["火勢失控"] = {
200249,
200250,
},
["\"Learn the Fate of the Horde\" Credit"] = {
200252,
200253,
},
["接受魔刃豹贈禮"] = {
200255,
},
["潛獵者"] = {
200258,
},
["即將推出"] = {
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
1264973,
},
["斷骨猛襲"] = {
200261,
},
["拿取薩斯朵拉"] = {
200262,
200264,
200267,
200269,
},
["Turret Channel Aura"] = {
200266,
203193,
},
["砲台射擊"] = {
200268,
203192,
},
["將賈卜爾裝箱"] = {
200270,
},
["解圍"] = {
200272,
233673,
},
["Accept Hitting the Books Quest Credit"] = {
200275,
},
["Conversation - Citadel Khadgar"] = {
200276,
},
["解圍效果"] = {
200277,
233674,
},
["Ping Khadgar for Exit"] = {
200278,
},
["寄出賈卜爾"] = {
200280,
},
["Attune: Start to Finale"] = {
200281,
},
["Teleport: Start to Finale"] = {
200283,
},
["開箱子"] = {
200286,
},
["漸趨偏執"] = {
200289,
},
["痛苦增幅"] = {
200290,
},
["靈巧妙手"] = {
200293,
},
["無間痛苦"] = {
200295,
},
["驅逐暗夜"] = {
200296,
},
["白銀之手的祝福"] = {
200298,
},
["白銀之手騎士"] = {
200302,
218735,
218736,
218737,
},
["癒形者"] = {
200308,
236245,
236248,
236303,
236310,
236311,
236312,
},
["聖殿騎士之光"] = {
200311,
},
["Portal-Spawned Demon Visual"] = {
200312,
},
["強效震擊"] = {
200315,
},
["從容就義"] = {
200316,
},
["熔岩焦皮巨人"] = {
200318,
},
["集中治療"] = {
200326,
},
["傳送師陷阱"] = {
200330,
296202,
296204,
301204,
301209,
},
["貓影遁形"] = {
200334,
},
["隨時出鞘，限右手"] = {
200336,
},
["_Boost 2.0 - Despawn All"] = {
200337,
},
["增強惡魔強化"] = {
200339,
},
["惡魔韌性"] = {
200340,
1266307,
},
["賈卜爾在店裡"] = {
200346,
},
["轟燃烈焰"] = {
200350,
},
["惡魔突進"] = {
200352,
253036,
253037,
253040,
},
["誘發妄想"] = {
200359,
},
["向上轉"] = {
200360,
},
["向下轉"] = {
200361,
},
["向左旋轉"] = {
200362,
},
["向右旋轉"] = {
200363,
},
["離開寶石切割裝置"] = {
200365,
},
["水晶封鎖器"] = {
200367,
},
["Earthquake Camera Shake 10s"] = {
200368,
208447,
227997,
242604,
},
["地獄之火"] = {
200372,
},
["復仇者"] = {
200373,
200376,
352771,
352783,
363183,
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
["富饒"] = {
200383,
},
["小鬼火雨"] = {
200398,
},
["強化毛皮"] = {
200395,
280541,
393618,
},
["厄索克之毅"] = {
200399,
280013,
280161,
280165,
393611,
},
["野性皮肉"] = {
200400,
},
["固執"] = {
200401,
385427,
},
["四季如春"] = {
200402,
},
["Clear Vendor Record"] = {
200403,
},
["聖光護佑"] = {
200407,
},
["設計圖：寶石爭霸"] = {
200410,
},
["野獸堅韌"] = {
200414,
},
["敏銳直覺"] = {
200415,
},
["圖騰波濤"] = {
200416,
},
["聖光救援"] = {
200421,
200423,
211426,
},
["Summon Wisp Vehicle"] = {
200427,
},
["提爾聖護"] = {
200430,
211210,
},
["Oculeth Talking Head 01"] = {
200432,
},
["月夜梟獸的贈禮"] = {
200433,
},
["兇蠻踐踏"] = {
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
247106,
1258288,
},
["兇惡利牙"] = {
200440,
},
["電化"] = {
200445,
},
["腐化痛苦"] = {
200448,
},
["狂暴熊爪"] = {
200450,
},
["法術石"] = {
200451,
212225,
},
["Valendrel Quest Credit"] = {
200456,
},
["捕捉野兔"] = {
200457,
},
["Test Force Cast (JAK)"] = {
200458,
},
["Hellfire Cannons Periodic 2"] = {
200462,
224958,
},
["Hellfire Cannons Periodic 3"] = {
200464,
224960,
},
["音波環境強化器"] = {
210413,
210437,
210624,
225005,
225006,
},
["重新校準"] = {
200468,
200469,
300759,
},
["白銀之手神威"] = {
200474,
},
["Mod Scale 25%"] = {
200477,
220520,
},
["Mod Scale 50%"] = {
200478,
247070,
},
["黎明再現"] = {
200482,
278074,
},
["在這裡等"] = {
200484,
200593,
},
["製作致命深淵琥珀贗品"] = {
200485,
},
["製作迅速的艾蘇石贗品"] = {
200486,
},
["製作精湛的皇后蛋白石贗品"] = {
200487,
},
["恐懼潛獵犬狂亂"] = {
200489,
},
["強化混沌箭"] = {
200501,
456951,
},
["Oculeth Talking Head 02"] = {
200505,
},
["Conversation: Kipp's Story"] = {
200508,
},
["血腥熊掌"] = {
200515,
214995,
},
["離子砲"] = {
200520,
},
["靈魂之井靈魂視覺效果"] = {
200521,
},
["煉獄之斧"] = {
200525,
},
["Conversation: Kobold Guards"] = {
200534,
},
["獻上鐮刀"] = {
200537,
},
["鮮血濺灑"] = {
200539,
200553,
267231,
317935,
},
["刺殺瓦隆恩"] = {
200543,
},
["浩劫之禍"] = {
200548,
},
["屠宰"] = {
212436,
474002,
474003,
1252539,
},
["瓦隆恩死亡"] = {
200558,
},
["新月燃燒"] = {
200567,
},
["召喚飛行生物"] = {
200569,
},
["Kill Credit: Mom'zula"] = {
200578,
},
["狂亂咆哮"] = {
1218447,
},
["Oculeth Talking Head 03"] = {
200583,
},
["Teleport: Start（From Drift）"] = {
200584,
},
["Boost 2.0 [Mage] - Reduce Cooldowns - Blink, Frost Nova"] = {
200585,
},
["Title Intro: Ursoc's Lair"] = {
200590,
},
["開起惡魔傳送門"] = {
200597,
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
["Cloud Cosmetics"] = {
200610,
},
["Portal Cosmetics"] = {
200611,
},
["Camera Cosmetics"] = {
200613,
215855,
},
["狂亂跳躍"] = {
200618,
263142,
263143,
357828,
},
["狂亂撕扯"] = {
200620,
357827,
},
["Start Credit: Relief for Parim"] = {
200622,
},
["Zone Fly In - Master"] = {
200624,
},
["巨型撕咬"] = {
200626,
},
["強化魔能"] = {
200627,
200634,
},
["吸引螢火蟲"] = {
200628,
},
["震懾尖嘯"] = {
200630,
200631,
},
["Valhallas - From Hunting Ground"] = {
200633,
},
["雕塑熔岩"] = {
200637,
200641,
},
["罌粟香氣"] = {
200645,
},
["穢邪異變"] = {
201934,
222372,
},
["Assault on Mardum: Destroying Fel Spreader 02"] = {
200649,
},
["Adam's Hunter's Mark Aura Random"] = {
200650,
},
["提爾救贖"] = {
200653,
},
["星雨術"] = {
204383,
204407,
213631,
213635,
278118,
278121,
417790,
417793,
424617,
424680,
440440,
},
["黏滑噴吐"] = {
200661,
},
["蜘蛛形態"] = {
200666,
210326,
226020,
},
["水晶破裂"] = {
200672,
227168,
},
["Turn Cancels Bug"] = {
200676,
},
["Cosmetic - Random 7XP Fel Ground Crack A01 or A02 [scale x0.50]"] = {
200681,
},
["破碎幻象"] = {
200689,
200691,
200692,
200696,
200701,
200702,
},
["巴拉丁鐵衛的禮讚"] = {
200707,
},
["地獄吼先鋒的禮讚"] = {
200710,
},
["虛無瞬步"] = {
200718,
236993,
236994,
1227299,
1227355,
1227359,
1227361,
},
["熔岩猛擊"] = {
217353,
217357,
241903,
392347,
},
["星穹驟雨"] = {
200726,
},
["Boost 2.0 [Mage|Frost] - Advanced Combat A - Watcher"] = {
200727,
},
["姆默祖拉印記"] = {
200730,
},
["召喚姆默祖拉獵人"] = {
200731,
},
["空降刺激物"] = {
200733,
},
["Glide (TEST)"] = {
200734,
},
["選擇特殊"] = {
200736,
},
["Glide (TEST, FOTF)"] = {
200737,
},
["啟用專精"] = {
200749,
218386,
},
["Hidden No More: Eye Beam 01 [Female]"] = {
200754,
},
["火爆爪牙"] = {
200756,
},
["幽暗刃"] = {
246332,
},
["靜謐黑暗"] = {
200759,
393970,
393971,
},
["地面根纏"] = {
200760,
288108,
},
["邪惡花粉"] = {
200764,
236070,
236071,
},
["挑戰歐丁"] = {
200765,
227299,
},
["衝鋒推進"] = {
200768,
200769,
200770,
200771,
},
["夜裔法刃"] = {
200777,
},
["糾纏暗影"] = {
200778,
459541,
},
["延伸技法"] = {
200780,
},
["「喝我」遠古藥水"] = {
200784,
},
["殭屍化"] = {
200787,
202888,
413830,
},
["秘法啟動"] = {
200790,
229818,
},
["Mount Gilnean Gryphon（Tess）"] = {
200791,
},
["夜裔法杖"] = {
200794,
},
["夜裔之盾"] = {
200796,
},
["飛到漂流島"] = {
200799,
217818,
},
["木製"] = {
200807,
},
["Cata Timewalking Marker"] = {
200811,
},
["腐爛大地"] = {
200817,
},
["雙月火術"] = {
372567,
},
["藤蔓攫握"] = {
200826,
},
["悲魂轟擊"] = {
200828,
200830,
250709,
},
["祈求"] = {
1299673,
1299722,
},
["Convo - Marksman - Orestes Dies"] = {
200832,
},
["Weeping Angel Area Trigger"] = {
200835,
254191,
},
["哀泣天使效果"] = {
200837,
},
["餵食石化蜥蜴"] = {
200842,
201383,
},
["Boost 2.0 [Mage|Fire] - Advanced Combat B - Use Hot Streak Timer"] = {
200843,
},
["Boost 2.0 [Mage|Frost] - Advanced Combat B - Watcher"] = {
200844,
},
["歐瑞斯提托薇絲"] = {
200848,
},
["怒上加怒"] = {
200849,
386045,
392936,
392937,
},
["毛皮適應"] = {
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
["無堅不摧"] = {
200853,
351075,
},
["瀝血毛皮"] = {
200854,
201671,
1307881,
},
["夢魘之擁"] = {
200855,
},
["失控狂怒"] = {
200856,
},
["戰痕纍纍"] = {
200857,
200954,
},
["渴求鮮血"] = {
200859,
273423,
273428,
393950,
393951,
},
["無比巨力"] = {
200860,
200977,
},
["烈怒狂戰士"] = {
200861,
},
["控制臺超載了"] = {
200862,
},
["死亡直覺"] = {
200863,
200979,
},
["召喚歐庫雷斯守護者"] = {
200864,
},
["Maintain Summon: Oculeth Guardian"] = {
200865,
},
["Deathstone Visual"] = {
200867,
},
["三合大師"] = {
200868,
},
["黑爾雅之怒"] = {
200870,
200980,
},
["混沌專注"] = {
200871,
200876,
383485,
383486,
},
["歐丁的勇士"] = {
200872,
200986,
},
["歐丁之火"] = {
200874,
},
["形影相連"] = {
200887,
},
["惡魔獵人之翼"] = {
200888,
},
["召喚捷斯‧暗織者"] = {
200891,
},
["傳送師陷阱造型"] = {
200903,
},
["Night Elf Statue Area Trigger"] = {
200915,
},
["夜精靈雕像效果"] = {
200917,
},
["魔化護盾衝擊"] = {
200919,
205080,
},
["黎明之光"] = {
200920,
},
["抑制聖光"] = {
200923,
},
["Valendrel Quest Credit 3"] = {
200925,
},
["Send Event - Orestes Begin Death RP"] = {
200927,
},
["夏至"] = {
200928,
},
["混沌斬擊"] = {
200930,
222623,
},
["死亡之石"] = {
200932,
},
["製作寶石"] = {
200934,
212125,
212134,
212137,
398430,
},
["尖刺壁壘"] = {
200936,
200938,
200939,
200950,
},
["派駐追隨者：莉莉"] = {
200955,
},
["癒療塑像"] = {
200964,
200965,
},
["Kill Credit: Speak to Dorion"] = {
200967,
},
["召喚：多利安"] = {
200973,
},
["Valendrel death touch trigger"] = {
200982,
},
["歐庫雷斯對抗瑟文"] = {
200983,
},
["克斯拉佐的爆裂之眼"] = {
200987,
200998,
200999,
},
["Treasure Goblin Visual"] = {
200989,
},
["週期活化"] = {
200991,
},
["野蠻突襲"] = {
200992,
200994,
444694,
},
["綠眼"] = {
200995,
},
["觸及星辰"] = {
200997,
},
["Cataclysm Timewalking Marker"] = {
201001,
},
["渣錘罩你！"] = {
201002,
201004,
201005,
},
["扭曲傳送護甲"] = {
201011,
},
["Cancel Aura: Oculeth Maintain Summon"] = {
201017,
},
["蔓延的克斯拉佐之眼"] = {
201035,
},
["瑟文對抗歐庫雷斯"] = {
201054,
},
["Oculeth's Bolt（Dest）"] = {
201056,
},
["瑟文遭遇轉換"] = {
201058,
},
["狂亂藥水"] = {
201061,
},
["擊翻！"] = {
201062,
},
["過動"] = {
201063,
201064,
},
["Lightforged Battery Cleanup"] = {
201069,
},
["葛爾巴果的發光小珠"] = {
201323,
},
["Grasping Roots [NYI]"] = {
201073,
},
["Boost 2.0 [Mage] - Area Trigger - Short Cooldowns"] = {
201074,
},
["毒蛇獵人（替換）"] = {
201078,
},
["摩克納薩爾之道"] = {
201082,
},
["加入隊伍"] = {
201087,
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
["受奴役"] = {
201089,
204831,
},
["災虐"] = {
201093,
226414,
},
["Reignite the Wards: Demon Hunter Ward Missile"] = {
201109,
},
["Their Numbers Are Legion: Destroying Stabilizer 02 - Dummy"] = {
201111,
},
["破壞穩定裝置"] = {
201112,
},
["Meeting With the Queen: Quest Accept"] = {
201114,
},
["Orders For Your Captains: Quest Accept"] = {
201115,
},
["Ping Lili"] = {
201116,
},
["根鬚爆發"] = {
201123,
201129,
201145,
},
["爆炸測試02"] = {
201130,
},
["瑟文之死"] = {
201131,
},
["Thwen Kill Credit"] = {
201132,
},
["Ping Legion Portal"] = {
201137,
201144,
206348,
206349,
},
["歇斯底里"] = {
223894,
312677,
},
["Kill Credit: FTW-001 located"] = {
201154,
},
["瑟文遭遇傳送出去"] = {
201156,
},
["Trigger at Health 11"] = {
201160,
},
["React - Health Over 11"] = {
201161,
},
["Trigger at Health 99"] = {
201162,
},
["React - Health Over 99"] = {
201164,
},
["追隨者：露露貝兒‧菲斯巴恩"] = {
207253,
},
["丟出無價文物"] = {
201176,
434659,
434662,
},
["生命猖獗"] = {
201180,
201181,
201182,
201183,
},
["腐爛花綻"] = {
201185,
},
["召喚鉗擊者。"] = {
201187,
},
["來去自如"] = {
201188,
},
["一人三化"] = {
201190,
},
["正在帶著歐庫雷斯"] = {
201194,
225473,
},
["帶著歐庫雷斯"] = {
201195,
},
["達拉然傳送"] = {
201197,
},
["動如脫兔"] = {
201198,
201201,
388809,
1261543,
},
["鋼鐵陷阱專家"] = {
201199,
},
["背起歐庫雷斯"] = {
201200,
},
["雙重揮擊"] = {
201203,
201225,
},
["Kill Credit: \"A Desperate Journey\" Wave 1"] = {
201204,
},
["Order Hall Transition"] = {
201205,
205574,
},
["拉文霍德信差"] = {
201208,
},
["召喚風鑄勇士"] = {
201209,
201221,
},
["信差是無辜的"] = {
201212,
},
["召喚風鑄殲滅者"] = {
201215,
},
["休眠治療"] = {
201216,
},
["Kill Credit: \"A Desperate Journey\" Wave 2"] = {
201218,
},
["碾碎裂爪"] = {
201219,
314618,
316598,
427670,
455543,
472544,
},
["血腥突襲"] = {
201226,
201229,
201231,
396637,
396639,
411809,
427173,
427175,
427182,
436209,
},
["開啟…"] = {
201228,
210480,
311691,
311692,
311716,
},
["休眠治療計時器"] = {
201230,
},
["傳遞訊息"] = {
201234,
323382,
},
["大自然的恩惠"] = {
424997,
425397,
426983,
426984,
426985,
},
["立體影像化"] = {
201239,
207408,
},
["源質松鼠炸彈"] = {
201240,
201241,
201243,
},
["遠古夜精靈頭盔"] = {
201244,
},
["卜魯重擊"] = {
201249,
201873,
},
["牢籠爆炸"] = {
201252,
210482,
},
["密封的信件"] = {
201264,
214082,
},
["崩潰暗影"] = {
303517,
},
["被鏈住的憤怒守衛"] = {
201258,
},
["被鏈住的惡魔守衛"] = {
201260,
},
["7.0 Artifacts - Death Knight"] = {
201261,
},
["被鏈住的惡魔領主"] = {
201262,
},
["解除…"] = {
201265,
320140,
1257119,
1264640,
1264642,
},
["魔液噴吐"] = {
213595,
213596,
213597,
213599,
230063,
230065,
},
["鮮血炸彈"] = {
201272,
254153,
1302085,
1308982,
},
["燒毀信件"] = {
201275,
201292,
},
["一個騎士都不能少"] = {
201277,
},
["Kill Credit: \"A Desperate Journey\" Wave 3"] = {
201280,
},
["岩角雄鹿"] = {
201284,
},
["洞穴咆哮"] = {
201289,
},
["爆炸！"] = {
423629,
462877,
},
["破霧者飛彈"] = {
201294,
},
["松鼠炸彈"] = {
201302,
201305,
201311,
201313,
201443,
},
["深處的嚎叫"] = {
201309,
},
["變形：山嶺徘徊者"] = {
201316,
},
["Boss Reveal Scene: Shadow Priest"] = {
201321,
},
["Cancel/Complete Scene - Shadow Priest Boss Reveal"] = {
201322,
},
["開啟暗門"] = {
201324,
209893,
},
["Permanent Feign Death（Spawn, Untrackable, No Stun）"] = {
201326,
},
["折磨額外增益"] = {
201327,
},
["血之誓約"] = {
201340,
201342,
201374,
202351,
202352,
},
["刺殺"] = {
201345,
223582,
226392,
436867,
436870,
436963,
436971,
440650,
442573,
},
["戰鬥"] = {
201346,
212700,
212702,
223586,
226393,
227005,
227006,
319729,
336014,
336015,
336016,
361280,
1228173,
1228195,
1228233,
1310134,
},
["敏銳"] = {
201347,
223587,
226394,
},
["澎湃盛宴"] = {
462857,
1232247,
},
["鐵母雞火箭群"] = {
201356,
201384,
201385,
201386,
},
["雙龍齊翔"] = {
201357,
},
["夜裔傳送門"] = {
201358,
210559,
},
["變形：岩角雄鹿"] = {
201366,
},
["變形：鬃毛熊"] = {
201367,
},
["神性審判"] = {
201378,
},
["Summoning Portal - Magus Solgaze"] = {
201373,
},
["瑟銀火箭雞"] = {
201392,
201393,
},
["Summon Niskara Portal Visual"] = {
201398,
},
["驚懼獄火"] = {
201399,
},
["野性"] = {
201403,
226747,
226774,
},
["惡魔剋星"] = {
255653,
473355,
},
["虛無之視"] = {
1220978,
1221016,
1231432,
1233380,
1241929,
},
["放下歐庫雷斯"] = {
201412,
},
["純淨壁壘"] = {
202052,
},
["原型X號"] = {
201415,
},
["過剩能量"] = {
1292280,
1297959,
1297965,
},
["哀泣天使放棄"] = {
201417,
},
["Fel Hand Cosmetic With Sound"] = {
201418,
},
["開啟牢籠"] = {
201420,
},
["惡魔撕裂"] = {
201429,
},
["超載的源質松鼠炸彈"] = {
201432,
201433,
},
["超載！"] = {
201434,
201436,
210538,
215428,
474419,
474430,
474432,
1300222,
},
["擊碎獸欄"] = {
201437,
},
["強化瑟銀火箭雞"] = {
201438,
201439,
},
["瑟銀裝甲"] = {
201441,
},
["歐庫雷斯飢餓狀態"] = {
201446,
},
["餵食歐庫雷斯"] = {
201448,
201449,
1270658,
},
["強化歐庫雷斯"] = {
201450,
},
["致命混沌"] = {
201455,
320413,
},
["混沌之視"] = {
201456,
240104,
},
["鋒利戰刃"] = {
201457,
},
["伊利達瑞知識"] = {
201459,
389696,
},
["惡魔解放"] = {
201460,
},
["海盜歡呼"] = {
201462,
},
["無窮威能"] = {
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
271705,
314826,
353242,
462813,
1270330,
},
["伊利達瑞怒火"] = {
201467,
201627,
201628,
201789,
202796,
202799,
202809,
},
["心內惡魔"] = {
201471,
202387,
202388,
267216,
279917,
337549,
337550,
389693,
390137,
390139,
390145,
},
["伊利達瑞狂怒"] = {
201472,
217060,
217070,
226948,
},
["欺詐者的苦痛"] = {
201473,
},
["出海"] = {
201474,
201475,
202180,
206911,
206917,
},
["寄生掌控"] = {
201486,
},
["米歐菲瑟之怒"] = {
208114,
},
["重新凝結"] = {
201495,
202265,
},
["Wisp Area Trigger"] = {
201509,
},
["幽光效果"] = {
201510,
257948,
},
["增大"] = {
201518,
},
["滅絕襲擊"] = {
201519,
},
["獸母保護"] = {
201522,
236180,
236181,
},
["凝結嘔吐物"] = {
201569,
201571,
201592,
201624,
},
["Set Health 25% with Death Anim（Spawn）"] = {
201570,
},
["狂暴的米歐菲瑟"] = {
201572,
},
["Conversation - Revil Escort"] = {
201575,
201576,
201577,
202016,
},
["Cosmetic Aura - Warglaive Visual"] = {
201578,
},
["秘法腐蝕"] = {
201579,
},
["超強縮小光束"] = {
201581,
},
["結構圖：自動鐵錘"] = {
201584,
},
["結構圖：槍盔"] = {
201585,
},
["結構圖：可攜式子彈發射器"] = {
201587,
},
["結構圖：火藥炸彈"] = {
201588,
},
["結構圖：劫福斯電池"] = {
201590,
},
["結構圖：劫福斯維修模組"] = {
201593,
},
["結構圖：音波環境強化器"] = {
201596,
},
["Kill Credit: Pathfinder Linny"] = {
201601,
},
["結構圖：達拉然內部蟲洞產生器"] = {
201602,
},
["結構圖：壓動式繃帶槍"] = {
201603,
},
["Den Mother Targeting Effect"] = {
201604,
},
["結構圖：劫福斯煙火展示模組"] = {
201605,
},
["結構圖：槍靴"] = {
201606,
},
["結構圖：槍枝組"] = {
201607,
},
["結構圖：滅團偵測水晶塔"] = {
201608,
},
["結構圖：更好的槍盔"] = {
201611,
},
["結構圖：扳機"] = {
201612,
},
["結構圖：劫福斯滅團偵測模組"] = {
201613,
},
["結構圖：劫福斯機甲戰鬥模組"] = {
201614,
},
["結構圖：布靈登的電路設計導覽"] = {
201615,
},
["結構圖：劫福斯模組：閃亮模式"] = {
201616,
},
["搜尋屍體"] = {
201621,
346768,
},
["難逃法眼"] = {
201626,
},
["摧毀月之守衛符印"] = {
201630,
},
["雪地"] = {
201649,
},
["Dargrul Ability Callout 01"] = {
201659,
},
["Dargrul Ability Callout 02"] = {
201661,
},
["Dargrul Ability Callout 03"] = {
201663,
},
["Dargrul Ability Callout 04"] = {
201665,
},
["Dargrul Ability Callout 05"] = {
201666,
},
["Manafiend Periodic Trigger"] = {
201667,
},
["Ysera To Nightmare - Talking Head Periodic Trigger"] = {
201675,
},
["蝸牛待售"] = {
201682,
},
["食肉蝸牛"] = {
201687,
201688,
201689,
},
["投擲蝸牛殼"] = {
201691,
},
["軍團鍊金師"] = {
201697,
},
["軍團附魔師"] = {
201698,
},
["軍團鐵匠"] = {
201699,
},
["軍團工程師"] = {
201700,
},
["軍團急救"] = {
201701,
},
["軍團草藥師"] = {
201702,
},
["軍團雕銘師"] = {
201703,
},
["軍團珠寶設計師"] = {
201704,
},
["軍團製皮師"] = {
201705,
},
["軍團礦工"] = {
201706,
},
["軍團剝皮師"] = {
201707,
},
["軍團裁縫師"] = {
201708,
},
["軍團廚師"] = {
201710,
},
["學院鑰匙"] = {
201711,
},
["蘑菇待售"] = {
201713,
},
["好吃！"] = {
201715,
},
["爆裂軟泥"] = {
201949,
},
["召喚月落法力惡魔"] = {
201717,
227375,
},
["正在治療蒼綠看守者"] = {
201718,
},
["水下探索裝備"] = {
201720,
},
["毒性免疫"] = {
201723,
},
["Raid Healing"] = {
201725,
},
["啟動了卡茲格羅斯之錘"] = {
201727,
},
["啟動了伊露恩之淚"] = {
201728,
},
["啟動了阿格拉瑪之盾"] = {
201730,
},
["啟動了葛剛尼斯潮石"] = {
201731,
},
["颶風怒吼"] = {
201736,
},
["靈魂陷阱"] = {
201737,
244322,
244323,
1287156,
1292905,
1293042,
1293100,
1293104,
},
["吐骨祭儀"] = {
201743,
201744,
},
["武器瞄準鏡"] = {
201746,
},
["引導匕首"] = {
201750,
},
["催眠菇"] = {
201755,
},
["集骨者"] = {
201768,
},
["錯骨長拳"] = {
201769,
},
["拿取匕首"] = {
201775,
201776,
201777,
201778,
},
["黑暗帝國之刃"] = {
205774,
},
["蘑菇！"] = {
201781,
201782,
},
["發現入侵者！"] = {
201785,
201786,
282974,
},
["重拳連擊"] = {
201787,
205003,
232054,
},
["Conversation - Death of the Deacon"] = {
201791,
},
["驚懼上將伊莉莎現身"] = {
201794,
},
["畫面震動 - 大"] = {
201797,
},
["斯闊格腳趾甲"] = {
202047,
},
["腐爛的魚骨"] = {
202082,
},
["異味海螺"] = {
202078,
},
["附魔誘餌"] = {
1265936,
1265967,
},
["袋中骷髏"] = {
201840,
201843,
},
["快速孵化懷孕期"] = {
201844,
},
["產生神兵贗品"] = {
201849,
},
["毒蟲噴霧"] = {
204482,
},
["Demon Lord Despawn"] = {
201855,
},
["血帆轟炸"] = {
201856,
201871,
201906,
201907,
},
["Teleportation Portal Visual"] = {
201859,
},
["被詛咒的顱骨"] = {
201861,
1299732,
1299736,
1303876,
1303886,
1305352,
1305353,
},
["黑暗靈魂"] = {
201862,
},
["蟲群呼喚"] = {
201863,
201866,
201868,
438249,
},
["受詛咒的心志"] = {
201870,
},
["浪潮之勢"] = {
201874,
201876,
},
["詛咒皇后魚垂釣術"] = {
201880,
201921,
201927,
},
["蘚鰓鱸魚垂釣術"] = {
201881,
201922,
201928,
},
["高嶺鮭魚垂釣術"] = {
201882,
201923,
201929,
},
["風暴魟魚垂釣術"] = {
201883,
201924,
201930,
},
["符鱗錦鯉垂釣術"] = {
201884,
201925,
201931,
},
["黑色梭子魚垂釣術"] = {
201887,
201926,
201932,
},
["影分身狀態"] = {
201888,
},
["海藻孢子"] = {
201895,
},
["淡海引導"] = {
201893,
},
["Feral Kin - NYI"] = {
201894,
},
["深淵呼喚"] = {
201896,
266494,
270186,
270483,
271028,
278313,
298989,
298990,
369605,
},
["壓扁！"] = {
201903,
255828,
255833,
417718,
},
["黑暗吸取"] = {
245442,
},
["黑暗吸取2"] = {
201905,
},
["Totemic Warrior - NYI"] = {
201911,
},
["Conversation - Death to Zakajz"] = {
201917,
},
["石化蜥蜴醃肉箱"] = {
201936,
},
["石化蜥蜴肉"] = {
201937,
},
["守護者咆哮"] = {
201940,
},
["Spawn Saboteur Visual"] = {
201942,
},
["銘謝惠顧"] = {
201943,
},
["表面張力"] = {
201944,
216441,
},
["血釣"] = {
201945,
},
["誘餌大師"] = {
201946,
},
["比目魚之道"] = {
201952,
216425,
},
["重新啟動"] = {
210836,
210841,
236132,
236134,
237220,
241313,
311031,
311032,
384045,
397702,
411360,
423795,
1235818,
1240165,
},
["槍盔護目鏡"] = {
201979,
},
["裝滿軟泥的罐子"] = {
201980,
201999,
},
["蒼白屍軀"] = {
201995,
},
["受詛咒者之賜"] = {
201997,
201998,
},
["Festerface Aggro VO"] = {
202000,
},
["腐化之手"] = {
202001,
},
["蜘蛛工具包"] = {
202008,
},
["Spider Kit"] = {
202009,
202010,
},
["Cosmetic - Holy Wards"] = {
202014,
202015,
},
["捕獵者"] = {
202021,
449864,
},
["兇蠻刈殺"] = {
202028,
218613,
236973,
274252,
283720,
292625,
},
["Send Event & Cancel Aura"] = {
202029,
},
["釣魚技能"] = {
202030,
},
["劍齒"] = {
202031,
391722,
},
["遍體鱗傷"] = {
202032,
455847,
1265044,
},
["Set Health 10%"] = {
202035,
},
["Halls of Valor Scenario Start Conversation"] = {
202036,
},
["正在破壞聖典"] = {
202038,
},
["驚懼雙刀"] = {
202040,
202049,
202182,
202183,
224571,
224582,
343142,
343143,
},
["獸群守護者"] = {
202043,
378986,
378987,
395336,
},
["召喚牧師信差"] = {
202051,
226409,
226412,
},
["Cosmetic - Holy Precast and Holy Flash Cast"] = {
202053,
},
["魚人的祝福"] = {
202056,
},
["伊露恩的指引"] = {
202060,
273609,
},
["白骨武器"] = {
202061,
255265,
},
["破壞燃燒軍團傳送門"] = {
202064,
221472,
224094,
224095,
224096,
233170,
},
["薊葉祝福"] = {
202067,
},
["待孵之蛋"] = {
202069,
},
["割裂見骨"] = {
202070,
},
["白骨之擊"] = {
202071,
},
["脛骨"] = {
202072,
208140,
},
["狂怒割碎"] = {
202076,
202085,
},
["洛拉希爾德魯伊"] = {
202091,
},
["偽裝02"] = {
202096,
},
["把魚丟下"] = {
202099,
},
["投擲骨頭"] = {
202104,
260136,
265241,
370598,
1229728,
1229729,
},
["精心佳釀"] = {
202107,
},
["在提里斯法召喚法奧"] = {
202109,
202112,
},
["惡魔撕扯"] = {
202111,
202114,
216950,
},
["Mephistos 1"] = {
202116,
},
["Mephistos 2"] = {
202117,
},
["Mephistos 3"] = {
202118,
},
["巴斯提萊斯4"] = {
202119,
},
["Cloud of Hypnosis Charge"] = {
202121,
},
["灼熱酒糟"] = {
202126,
410346,
410364,
},
["偽裝卓格酒"] = {
202129,
},
["飢餓蒼蠅"] = {
202130,
202132,
},
["恐怖惡魔化身"] = {
220841,
},
["沉默符印"] = {
202137,
204490,
207682,
208709,
320417,
389809,
},
["鎖鏈符印"] = {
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
["苦難符印"] = {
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
["Empty Energy [DNT]"] = {
202146,
205270,
205283,
247142,
347774,
},
["夜裔恩典"] = {
202148,
},
["Doug Test - Frontal Cone AOE Blizzard"] = {
202150,
},
["召喚：布蘭道夫致統領"] = {
202151,
},
["Hymdall Defeated Conversation"] = {
202152,
},
["Odyn VO - Hunting Ground Intro"] = {
202153,
},
["充滿魔能"] = {
202154,
},
["Odyn VO - Fenryr & Hymdall Defeated"] = {
202159,
},
["移傷氣勁"] = {
202162,
},
["昂首闊步"] = {
202163,
202164,
},
["勝利在望"] = {
202166,
202168,
283429,
296920,
458055,
1217880,
1235382,
},
["「火」掉他們"] = {
202169,
372450,
1257343,
1257348,
1257349,
1257350,
1271320,
},
["Legion Invasion（Small） Criteria Spell"] = {
202170,
},
["Cancel Legion Invasion（Small） Criteria Spell"] = {
202172,
},
["巨獸剋星"] = {
202173,
202323,
},
["Reset Invasion Quests（Small）"] = {
202176,
},
["天啟順劈斬"] = {
202179,
},
["巨人殺手長矛"] = {
202187,
202189,
202190,
202191,
202194,
202201,
203117,
},
["引導冥思"] = {
202200,
202248,
},
["獵人召喚石化蜥蜴"] = {
202203,
},
["裝備了三叉戟"] = {
202204,
267797,
},
["驚懼轟炸"] = {
202211,
202215,
},
["Cosmetic - Purple Cat Mark State（5.00）"] = {
202212,
},
["Players Cast VO Spell"] = {
202213,
},
["下顎打擊"] = {
202217,
221380,
450718,
},
["Kill Credit: Toryl Found（Threat List）"] = {
202219,
},
["托莉爾變形"] = {
202221,
202865,
},
["糾纏獸爪"] = {
202226,
},
["Kill Credit: Toryl Found（Aura Threat List）"] = {
202234,
},
["獲獎的競速蝸牛"] = {
202241,
},
["Conversation - Returned With Artifact"] = {
202250,
},
["生意盎然"] = {
202251,
},
["巨人殺手之怒"] = {
202258,
},
["扭曲匕首"] = {
202260,
},
["星塵蹤跡"] = {
202263,
},
["燃火之息"] = {
202272,
},
["Remove Calder's Aura"] = {
202276,
},
["幽光蹤跡"] = {
202279,
},
["召喚艾納爾"] = {
202281,
202549,
},
["Remove Eynar's Aura"] = {
202282,
},
["Conversation - Revil Intro"] = {
202283,
},
["一杯蜜酒"] = {
202284,
202285,
202287,
202298,
},
["釀酒大師法杖覆蓋被動能力"] = {
202286,
},
["怒火重燃"] = {
202288,
202289,
},
["無盡狂怒"] = {
202296,
275681,
280283,
},
["無懼"] = {
202297,
381845,
},
["鋒利羽毛"] = {
202302,
},
["爬行殺手"] = {
202306,
202309,
227585,
},
["燃燒軍團囚犯"] = {
202308,
},
["冰凍之羽"] = {
202313,
},
["沙場熱血"] = {
202316,
316045,
},
["傳送：牧師職業大廳"] = {
202324,
},
["愉快的米歐浩斯"] = {
202329,
},
["Larry Test"] = {
202334,
202336,
235545,
},
["雙酒罈"] = {
202335,
202346,
},
["鑽地脊刺"] = {
202337,
},
["流星術"] = {
202342,
},
["星爵"] = {
202345,
},
["星光閃焰"] = {
366653,
1223418,
},
["烹飪研究 - 精腿肉"] = {
202349,
},
["Natures Balance - NYI"] = {
202356,
},
["晶化折磨"] = {
202358,
},
["古樹祝福"] = {
206492,
206498,
},
["死不瞑目"] = {
202363,
},
["取消歐丁的祝福"] = {
202366,
225585,
},
["玄牛踢"] = {
202370,
202372,
227996,
},
["召喚盜賊"] = {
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
["召喚法師"] = {
202381,
202382,
202383,
},
["月亮的陰暗面"] = {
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
["我是雪崙，迷霧之杖"] = {
202385,
},
["暮光之灼"] = {
202386,
310741,
},
["十字軍聖火"] = {
202390,
},
["摧毀鐐銬"] = {
202391,
},
["布蘭道夫的靈感"] = {
202393,
},
["烹飪研究 - 野雉蛋"] = {
202395,
},
["烹飪研究 - 野味大肋排"] = {
202396,
},
["烹飪研究 - 肥美熊排"] = {
202397,
},
["烹飪研究 - 脈能之血"] = {
202398,
},
["烹飪研究 - 詛咒皇后魚"] = {
202399,
},
["烹飪研究 - 蘚鰓鱸魚"] = {
202400,
},
["烹飪研究 - 高嶺鮭魚"] = {
202401,
},
["烹飪研究 - 風暴魟魚"] = {
202402,
},
["烹飪研究 - 符鱗錦鯉"] = {
202403,
},
["烹飪研究 - 黑色梭子魚"] = {
202404,
},
["烹飪研究 - 培根肉片"] = {
202405,
},
["前往薄暮嶼"] = {
202407,
},
["苦藥茶"] = {
202415,
},
["組成兄弟會"] = {
202418,
202537,
},
["羽化新生"] = {
202424,
},
["烈日灼身"] = {
202426,
},
["魔法抗衡"] = {
202428,
353502,
353503,
},
["卡塔琳致布蘭道夫"] = {
202429,
},
["自然平衡"] = {
202430,
279649,
279652,
},
["眾星之鐮"] = {
202433,
},
["取得雪崙，迷霧之杖"] = {
202436,
202437,
202438,
},
["沙許塔爾束縛"] = {
202450,
},
["摧毀了沙許塔爾束縛"] = {
202452,
},
["Splash FX"] = {
202456,
},
["Priest Order Formation"] = {
202457,
},
["弗喬里克致布蘭道夫"] = {
202459,
},
["時來運轉"] = {
202460,
202468,
216913,
216915,
},
["詛咒刀鋒"] = {
202463,
},
["強效活化"] = {
202464,
},
["日炎灼燒"] = {
202466,
},
["Laith Spawn Effect"] = {
202467,
},
["Criteria - Complete Criteria Dummy"] = {
202469,
},
["索斯登傳送"] = {
202471,
202479,
},
["飛向奧丹姆"] = {
202478,
},
["飛向沙漠"] = {
202481,
},
["熾怒汙泥"] = {
202483,
202487,
},
["傳送信標"] = {
202488,
202581,
222981,
223069,
223077,
230915,
230916,
},
["傳送：職業大廳建立完成"] = {
202491,
},
["說服瑞維爾"] = {
202502,
204809,
},
["擊敗瑞維爾"] = {
202503,
202504,
204810,
204811,
},
["劍舞者"] = {
202507,
},
["召喚滲液甲蟲"] = {
202513,
202526,
},
["天命渴望"] = {
202514,
},
["驅趕"] = {
202515,
257217,
279313,
295626,
448147,
451408,
1219657,
1262675,
},
["機運連擊"] = {
202521,
},
["快槍手"] = {
202522,
},
["清淨和風"] = {
202523,
353508,
353509,
353557,
},
["天命使者"] = {
202524,
},
["機運打擊"] = {
202530,
},
["鬼魂護罩"] = {
202533,
202534,
202536,
},
["勇士：凡妮莎‧范克里夫"] = {
202538,
},
["Toryl Random Lines Trigger"] = {
202546,
},
["包紮繃帶"] = {
202550,
261622,
},
["沙許塔爾吸取"] = {
202551,
},
["與自然溝通"] = {
202556,
},
["Dark Waters Credit"] = {
202558,
},
["冷酷復仇"] = {
202560,
1234772,
},
["永不屈服"] = {
202561,
279996,
},
["生成屍體"] = {
202564,
202565,
},
["看穿幻象"] = {
202568,
},
["復仇：復仇"] = {
202573,
},
["復仇：無視苦痛"] = {
202574,
},
["迷霧護體"] = {
202577,
},
["飲用海行藥水"] = {
202578,
},
["烹飪研究 - 風乾鯖魚"] = {
202580,
},
["拖曳弗加拉許的船艏"] = {
202582,
},
["召喚：弗加拉許的船艏"] = {
202584,
},
["龍鱗護甲"] = {
202589,
},
["致死連擊"] = {
202593,
262029,
262144,
339386,
401308,
},
["充能水晶"] = {
296027,
429744,
432902,
1236135,
1236169,
1236279,
1241240,
},
["身先士卒"] = {
202602,
202603,
288281,
288524,
309716,
450985,
472743,
},
["Teleport: Hub"] = {
202605,
224236,
232241,
},
["結構圖：劫福斯模組"] = {
202616,
},
["[DND]Boost 2.0 - Target Dummy NPC Pointer"] = {
202617,
},
["Second Sight: Conversation"] = {
202620,
},
["獄卒的籠子"] = {
202621,
},
["靈貓迅閃"] = {
202624,
202627,
},
["Into The Heavens - Abandon"] = {
202629,
202632,
},
["Into the Heavens  - Abandon"] = {
202630,
},
["受驚了！"] = {
202637,
},
["召喚雍亞拉"] = {
202640,
},
["Credit - Karazhan Portal"] = {
202641,
},
["Oculeth Talking Head 08"] = {
202643,
},
["原型壓動式繃帶槍 - 治療效果"] = {
202647,
},
["原型壓動式繃帶槍 - 第1版"] = {
202649,
},
["原型壓動式繃帶槍 - 第2版"] = {
202651,
},
["吸血鬼之吻"] = {
202652,
202676,
202766,
},
["槍枝校準中"] = {
202653,
202655,
},
["原型壓動式繃帶槍 - 第3版"] = {
202657,
},
["鮮血群襲"] = {
202659,
},
["傳送：伊露恩斯遺址"] = {
202664,
},
["驚懼雙刀的詛咒"] = {
208245,
},
["虛無之神轉化"] = {
202678,
},
["Spawn Visual"] = {
254267,
254273,
388314,
},
["多頭蛇之首"] = {
202680,
202681,
},
["英雄的決心"] = {
202685,
419265,
},
["Bandage Gun Aura"] = {
202692,
},
["Summon Tak-Tak's Kite（TO Scenario）"] = {
202693,
},
["召喚覓法者"] = {
202696,
},
["Spell Seeker Dummy Aura"] = {
202699,
},
["天命難逃"] = {
202710,
202732,
},
["機不可失"] = {
202712,
202730,
},
["Kill Credit: \"A Desperate Journey\" Final Escort"] = {
202720,
},
["Glowing State"] = {
202722,
204258,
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
["腐爛凋萎"] = {
202727,
},
["匍匐活屍"] = {
202731,
},
["無法拒絕的交易"] = {
202734,
202735,
},
["泥漿束縛空氣袋"] = {
202736,
},
["Spell Seeker Dummy Aura 2"] = {
202741,
},
["搭乘風箏前往潘達利亞"] = {
202742,
224985,
},
["震耳嗓音"] = {
202743,
},
["詛咒堅韌"] = {
202744,
},
["求生戰術"] = {
202746,
202748,
},
["黑暗吸取虛無之神法術條"] = {
202749,
204919,
},
["羽毛石"] = {
202750,
},
["教導前往神獵廳的飛行途徑"] = {
202752,
},
["袖劍"] = {
202753,
202754,
270061,
270070,
280718,
},
["欺瞞"] = {
202755,
202757,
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
["斯多克法的吶喊"] = {
202764,
},
["時光模糊"] = {
202769,
202776,
},
["Summon Laser Beam Target"] = {
202780,
},
["石化蜥蜴鞍"] = {
202786,
},
["新月籠罩"] = {
202787,
274295,
373256,
},
["半月籠罩"] = {
202788,
274297,
373259,
},
["滿月籠罩"] = {
202789,
},
["猛撲之擊"] = {
202790,
},
["猛撲之擊衝鋒效果"] = {
202794,
},
["Blood Princess - Mind Control Me"] = {
202798,
},
["吸血之咬"] = {
202805,
},
["卜魯澤王"] = {
202806,
},
["葛里克斯開口"] = {
202807,
202884,
203301,
203302,
},
["原始活力"] = {
202808,
},
["烏克嘟克"] = {
202813,
},
["深層回春"] = {
202814,
},
["密探：莉莉安‧佛斯"] = {
202815,
},
["釋放蝌蚪"] = {
202816,
455422,
},
["貪婪"] = {
202820,
202822,
202823,
202824,
206356,
220050,
284940,
284943,
428750,
428751,
447412,
1306308,
},
["傳送門週期性效果精英"] = {
202827,
},
["Summon Tak-Tak's Kite（FROM Scenario）"] = {
202828,
},
["Warm Up Apocalypse Scenario"] = {
202830,
},
["搭乘風箏前往漂流島"] = {
202831,
},
["深沉暗影"] = {
202832,
228668,
451308,
},
["可以施放儀式法術"] = {
202835,
204544,
},
["加速啟動"] = {
202890,
},
["血債血償"] = {
202846,
233411,
356450,
356456,
},
["火槍"] = {
202848,
202895,
202897,
1261193,
1261215,
},
["絲織繃帶"] = {
202853,
202855,
202857,
},
["絲織夾板"] = {
202854,
202856,
202858,
},
["Xavius Intro Conversation"] = {
202867,
},
["召喚怒土裂片"] = {
204769,
},
["地脈澎湃"] = {
202879,
},
["牧師儀式事件"] = {
202881,
},
["Boss 1 Death Conversation"] = {
202882,
},
["Boss 2 Death Conversation"] = {
202883,
},
["Yang's Test Spell 01"] = {
202892,
},
["納瓦羅格的指引"] = {
202905,
},
["機運降臨"] = {
202907,
},
["魔化迫擊砲"] = {
202913,
229595,
254400,
},
["蜘蛛釘刺"] = {
202914,
202933,
233022,
},
["陽光普照"] = {
202918,
},
["刮掉羅平的鬍子"] = {
202921,
},
["Conversation Starter"] = {
202923,
202938,
374298,
374415,
1265905,
},
["Xavius Precast"] = {
202924,
},
["已抑制"] = {
202981,
},
["AI Cast - Player Cast - Shaving Lowping"] = {
202926,
},
["隨機魔化衝擊"] = {
202927,
},
["抄寫結構圖"] = {
202929,
},
["AI Cast - Player Cast - Copy Head"] = {
202930,
},
["Conversation: Poachers 01"] = {
202931,
},
["攜帶沙許塔爾魚叉"] = {
202932,
},
["World Generic NPC Area Trigger - Player-Triggered - General Trigger 1 to Self - 120s Personal C/D"] = {
202935,
},
["醉月"] = {
202937,
282574,
},
["Conversation: Poachers 02"] = {
202939,
},
["日月星辰"] = {
202940,
202941,
233750,
},
["給予怒土裂片"] = {
202943,
},
["Kill Credit: Priest Promoted"] = {
202945,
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
["召喚魚人奴隸"] = {
202954,
219344,
221398,
},
["感染之息"] = {
204163,
},
["未研磨的寶石"] = {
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
["Hippogryph Drop Dummy"] = {
202992,
},
["Cosmetic - Chains v2（Left Hand --> Right Foot）"] = {
202993,
},
["陰暗末日"] = {
202995,
},
["戈德林之力"] = {
202996,
},
["BlizzCon 15: Eye Beam for Gary"] = {
202999,
},
["戈德林之靈"] = {
203002,
204628,
},
["角鷹獸召喚"] = {
203004,
},
["蝌蚪搜救"] = {
203008,
203009,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 2 - Start Conversation"] = {
203015,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 3 - Start Conversation"] = {
203016,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 4 - Start Conversation"] = {
203017,
},
["明月之觸"] = {
203018,
},
["夜空之裔"] = {
203019,
},
["發射沙許塔爾弩砲"] = {
203021,
},
["Blade Dancer Spawn（B）"] = {
203022,
},
["釋放瑪葛瑞弗"] = {
203030,
},
["Reverse Cast Ride Seat 1 Custom"] = {
203031,
},
["召喚騎乘用角鷹獸"] = {
203034,
219844,
222257,
222258,
222259,
222260,
},
["大地傳送"] = {
203039,
},
["把水晶扔了"] = {
203041,
},
["Boost 2.0 - Imp Spawn Point Effect"] = {
203042,
},
["斯多克法致布蘭道夫"] = {
203043,
},
["放置砲台"] = {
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
["摧毀碎片"] = {
229894,
},
["垃圾"] = {
203053,
1223513,
1253980,
},
["Archaeology Trap - Highmountain Tauren"] = {
203082,
238528,
},
["伊索德雷印記"] = {
203083,
},
["艾莫莉絲印記"] = {
203084,
224625,
},
["泰拉爾印記"] = {
203085,
224627,
},
["雷索印記"] = {
203086,
224626,
},
["Boost 2.0 - General Aura"] = {
203089,
},
["Despawn Personal Turrets"] = {
203093,
},
["召喚憤怒的牛頭人靈魂"] = {
203094,
238299,
},
["Archaeology Trap - Highborne"] = {
203098,
238530,
},
["召喚憤怒的精靈貴族靈魂"] = {
203099,
},
["Archaeology Trap - Demonic"] = {
203100,
238531,
},
["Beam to Summoning Stone"] = {
203103,
},
["Ley Station Beam Low"] = {
203106,
},
["水晶順劈斬"] = {
203107,
},
["暗影撕裂"] = {
203109,
270244,
430177,
},
["沉睡夢魘"] = {
203110,
210034,
},
["Chieftain Spawn"] = {
203111,
},
["暮光旋風"] = {
203114,
203115,
},
["淌血創傷"] = {
203116,
},
["暮光邊界"] = {
203119,
},
["高價目標"] = {
203120,
260912,
},
["Chieftain Despawn"] = {
203122,
},
["Convo Aggro Line"] = {
203127,
},
["精通強擊"] = {
203129,
203132,
},
["亂箭打鳥"] = {
203133,
203135,
466544,
466545,
466546,
469369,
1221299,
1225930,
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
["不穩定的法力"] = {
203439,
474512,
1223001,
1223002,
},
["動物本能"] = {
203149,
204315,
232646,
},
["宣誓效忠"] = {
203156,
203240,
316884,
316907,
},
["水晶光束"] = {
203158,
},
["擊碎導體"] = {
203159,
},
["水晶導體"] = {
203162,
},
["蝙蝠亂擊！"] = {
203163,
},
["專注！"] = {
203164,
},
["召喚惡魔獵人"] = {
203165,
203167,
203169,
203170,
},
["救治"] = {
203168,
229086,
250084,
280574,
302508,
307183,
307214,
310682,
376369,
376869,
386076,
386258,
386269,
386317,
},
["沉重反衝"] = {
203177,
},
["Cancel/Complete Scene - Margrave's Release"] = {
203181,
},
["魔化裂隙"] = {
203202,
203217,
203661,
205131,
219061,
219269,
249265,
},
["三叉順劈"] = {
203195,
},
["烈怒揮擊"] = {
203197,
},
["崩響雷霆"] = {
203201,
},
["荒野大師"] = {
203205,
},
["傳送門幻象"] = {
203211,
203220,
203221,
203222,
203223,
},
["誘餌與攻擊"] = {
203213,
203214,
},
["虛無虹吸"] = {
203215,
203246,
206815,
215322,
1227310,
1261763,
},
["Cosmetic - Earth Channel（ReadyUnarmed w/World effects）"] = {
203216,
},
["包覆在寒冰之中。"] = {
203218,
},
["新鮮獵物"] = {
203224,
},
["龍皮"] = {
203225,
},
["無可容忍"] = {
203227,
},
["警戒之燈"] = {
203229,
},
["巨人之躍"] = {
203230,
},
["Reflect Generates Rage Proc Trigger"] = {
203231,
},
["狩獵獸群"] = {
203235,
},
["採集蜥蜴肉"] = {
203236,
},
["Enraged Darkshard Spawn Visual"] = {
203237,
},
["渾身冒泡"] = {
203251,
},
["Holding Egg"] = {
203255,
},
["巨盾"] = {
203257,
},
["Conversation - Dreadlord Fight"] = {
203262,
203265,
203417,
203420,
203421,
203422,
203424,
203444,
203446,
203488,
204489,
205514,
},
["烈焰催化"] = {
203275,
203277,
203278,
453282,
453283,
},
["煉獄燃炎"] = {
203282,
},
["火動力"] = {
203283,
},
["On Accept: Testing the Waters"] = {
203287,
},
["Camera Shake - Small"] = {
203288,
203289,
203746,
210428,
},
["釋放石化幼蜥"] = {
203293,
},
["闊斬"] = {
203294,
204052,
263583,
},
["發射魚叉衝擊"] = {
203299,
},
["鋒利之爪"] = {
203303,
203304,
222790,
},
["召喚詹德維克長船"] = {
203305,
},
["Infested Breath - Grid Test Trigger"] = {
203307,
},
["莫奇抓到魚"] = {
203308,
203309,
},
["召喚貪噬兔妖"] = {
203310,
},
["月落守護者"] = {
203314,
},
["正義怒火"] = {
336578,
},
["農作物突然冒出"] = {
203322,
},
["木棍碎擊"] = {
203323,
275882,
},
["召喚中…"] = {
203333,
247259,
},
["Grow And Taunt 1"] = {
203334,
},
["鑽石寒冰"] = {
203340,
},
["抓住跳躍的農作物"] = {
203344,
},
["Jandvik Boat: End of Enter Spline"] = {
203345,
},
["惡意咆哮"] = {
203348,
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
["召喚暗影之焰"] = {
203352,
203353,
},
["守護者印記"] = {
203363,
203390,
},
["召喚懷惡族母"] = {
203369,
},
["光環偵測"] = {
203370,
},
["抓起一棵樹"] = {
203371,
},
["追隨者：艾瑪芮爾‧影衛"] = {
203376,
},
["回到地面"] = {
203379,
},
["Well of Souls FX"] = {
203380,
},
["Chen Holding Keg"] = {
203383,
},
["暗影影像"] = {
203384,
203385,
203514,
217468,
310662,
310762,
},
["Chen Holding a Staff"] = {
203386,
},
["接觸徽印"] = {
203389,
},
["活性樹脂"] = {
203399,
203407,
409785,
468146,
},
["投擲樹木"] = {
203400,
1276505,
},
["飛鷹怒火"] = {
203413,
203415,
},
["Cosmetic - Fel Meteor（KMS）"] = {
203425,
},
["風暴烈酒大娘"] = {
203427,
},
["釀啤師老姜"] = {
203428,
},
["彭舒"] = {
203430,
},
["迷陣"] = {
203433,
203599,
},
["Choke Meryl"] = {
203440,
},
["烈卓格巴酒"] = {
203575,
},
["傳送門維護"] = {
203448,
},
["強化樹皮"] = {
203453,
203454,
},
["Congealed Blood Trigger"] = {
203456,
},
["驅散印記"] = {
203458,
203461,
},
["煉獄意志"] = {
203463,
},
["Spell Seeker Portal Area Trigger Summon"] = {
203464,
},
["無盡追擊"] = {
203467,
},
["瞬目"] = {
203468,
354489,
354610,
},
["Congealed Blood Destruct Trigger"] = {
203469,
},
["Congealed Blood Destruct Effect"] = {
203471,
},
["Summon Portal Bunny"] = {
203473,
},
["麥迪爾"] = {
203474,
},
["Ash'alah Kill Credit"] = {
203476,
},
["召喚泰蘭妲"] = {
203477,
},
["召喚鑰石"] = {
203481,
},
["Mission Control FX"] = {
203483,
},
["強化海巨人"] = {
203492,
},
["Kill Credit: Primal Payback"] = {
203496,
},
["Ping Communication Orb"] = {
203502,
203503,
},
["召喚艾綺菈"] = {
203504,
},
["切換衝擊"] = {
203506,
},
["發酸的風暴蜜酒"] = {
203507,
},
["烈火風暴蜜酒"] = {
203510,
},
["被結實所驅策"] = {
203511,
},
["品嚐烈火風暴蜜酒"] = {
203517,
},
["品嚐淡薄的風暴蜜酒"] = {
203521,
},
["品嚐發酸的風暴蜜酒"] = {
203522,
},
["奈薩里奧之怒"] = {
203524,
1223268,
},
["魔化腐質"] = {
232128,
232129,
232130,
247267,
},
["重覆使用玩具轉化"] = {
203531,
203532,
},
["夢魘領域"] = {
203540,
},
["狂烈魔爆術"] = {
203542,
},
["Champions: Summon Vehicle（Survival Hunter）"] = {
203544,
},
["Champions: Summon Vehicle（Shaman）"] = {
203547,
},
["目盲之怒"] = {
203550,
},
["嚴陣以待"] = {
203551,
203650,
},
["蟲群之心"] = {
203635,
203636,
203647,
204545,
},
["集中生長"] = {
203553,
203554,
347621,
351236,
},
["惡魔之刃"] = {
203555,
},
["戰刃大師"] = {
203556,
213405,
389763,
},
["銳利尖牙"] = {
203566,
210570,
270836,
1236566,
1264774,
1264775,
},
["大地守護者之鱗"] = {
203567,
203568,
205340,
208562,
},
["Cosmetic - Frosty Circle（Small）"] = {
203570,
},
["龍鱗"] = {
203576,
203581,
},
["我最愛的怪物"] = {
203577,
},
["Champions: Summon Vehicle（Skyhorn Air）"] = {
203598,
},
["Credit - Speak to Meryl"] = {
203604,
},
["擊劍"] = {
203605,
},
["Conversation - Formation Intro"] = {
203606,
204503,
},
["Cosmetic - Fel Explosion"] = {
203612,
240894,
},
["劫福斯泡泡"] = {
203614,
},
["召喚絲瑟諾女士"] = {
203616,
},
["混沌能量"] = {
214831,
221460,
221464,
221465,
239339,
239340,
324989,
324990,
},
["純熟順劈斬"] = {
203621,
},
["早春"] = {
203624,
},
["Shaman Puzzle Level 01 Complete"] = {
203627,
},
["Shaman Puzzle Level 02 Complete"] = {
203628,
},
["Shaman Puzzle Level 03 Complete"] = {
203629,
},
["Shaman Puzzle Level 04 Complete"] = {
203630,
},
["Shaman Puzzle Level 05 Complete"] = {
203631,
},
["僕從：絲瑟諾女士"] = {
203633,
203663,
},
["猛禽戰嘯"] = {
203638,
203640,
},
["秘法"] = {
203642,
219834,
226028,
226029,
226030,
1239154,
},
["Champions: Summon Vehicle（Warrior）"] = {
203658,
},
["開始審問場景"] = {
203660,
},
["引誘夜裔"] = {
203662,
},
["拉扯撕碎"] = {
203666,
215920,
},
["夢魘之花"] = {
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
["寶貝，上啊"] = {
203669,
},
["爆炸威力"] = {
203670,
},
["木棍猛擊"] = {
203671,
},
["地獄橫劈"] = {
203673,
},
["Senegos Scene"] = {
203674,
214276,
},
["召喚戰鬥領主蓋爾道恩"] = {
203676,
203721,
},
["魔火強化"] = {
203682,
},
["Cosmetic - Shine Bright"] = {
203692,
},
["扔擲石板"] = {
203694,
203695,
},
["熊掌狀態"] = {
203696,
},
["交朋友"] = {
203703,
203705,
336657,
},
["角狀態"] = {
203708,
},
["野性賜福"] = {
203709,
},
["火箭噴射"] = {
287586,
390366,
390377,
},
["Level 01 Victory"] = {
203714,
},
["Level 02 Victory"] = {
203715,
},
["Level 03 Victory"] = {
203716,
},
["Level 04 Victory"] = {
203717,
},
["Level 05 Victory"] = {
203718,
},
["惡魔尖刺"] = {
203720,
203819,
321028,
391159,
},
["獵人職業大廳"] = {
203722,
},
["召喚灰舌戰士"] = {
203725,
203726,
},
["召喚美猴王"] = {
203730,
217304,
},
["在飲料中吐口水"] = {
203739,
},
["艾維娜的祝福"] = {
203740,
203741,
},
["召喚光環"] = {
203742,
420498,
},
["翡翠光環"] = {
203743,
203744,
},
["精通：魔化之血"] = {
203747,
321299,
},
["折翼"] = {
203748,
215094,
350748,
},
["獵人的獎賞"] = {
203749,
},
["驅散幻象"] = {
312596,
312616,
312701,
312716,
321213,
321435,
344490,
357425,
},
["陷阱高手"] = {
203751,
},
["獵人狡詐"] = {
203752,
},
["接戰守則"] = {
203754,
265895,
265896,
265898,
},
["傲天者守護"] = {
203755,
203927,
},
["背後襲擊"] = {
203756,
},
["神鷹之咬"] = {
203757,
},
["偵測感知"] = {
203761,
},
["Reverse Cast Ride Jandvik Boat"] = {
203763,
},
["被玷污的靈魂"] = {
203768,
203772,
},
["Kill Credit: Attack and Assail"] = {
203773,
},
["復仇先行者"] = {
203776,
327225,
},
["凝視中"] = {
203790,
203802,
203803,
203804,
205274,
220442,
255985,
255986,
},
["最後防禦者"] = {
203791,
},
["Talonclaw Marker"] = {
203807,
},
["榮耀錦旗"] = {
203812,
203814,
},
["夢境腐化"] = {
204008,
204009,
204010,
205528,
},
["帽子戲法"] = {
203811,
203818,
239529,
239540,
239561,
},
["腐化爆發"] = {
219800,
219804,
1298859,
},
["雅里亞抵達"] = {
203821,
},
["林地逐客令"] = {
203822,
},
["Chrono Shard Spawn Visual"] = {
203823,
},
["阿卡贊札拉克的帽子"] = {
203826,
239526,
},
["兩袖清風"] = {
203830,
},
["Chrono Shard Pulse Visual"] = {
203835,
203878,
},
["威望錦旗"] = {
203846,
203849,
},
["菁英錦旗"] = {
203847,
203850,
},
["尊崇錦旗"] = {
203848,
203852,
},
["冒險者的小精靈龍"] = {
203853,
},
["永遠不要相信法師"] = {
203857,
203863,
},
["Combined Effort"] = {
203860,
},
["石像化"] = {
203862,
},
["熊貓人氣球"] = {
203866,
},
["紹昊的祝福"] = {
203870,
},
["Valtrois Talking Head 01"] = {
203873,
},
["僕從：凱恩‧日怒"] = {
203874,
},
["僕從：『受難者』奧翠司"] = {
203875,
},
["召喚氣球"] = {
203877,
},
["時光放逐"] = {
203882,
203883,
203922,
203941,
215627,
},
["Cancel Cat Form"] = {
203885,
},
["秘法感知"] = {
203886,
},
["Summon Jandvik Citizen 01"] = {
203889,
},
["Summon Underbelly Guard"] = {
203892,
},
["側擊撕碎"] = {
203898,
294335,
},
["Summon Jandvik Citizen 02"] = {
203899,
},
["Summon Jandvik Citizen 03"] = {
203900,
},
["Summon Jandvik Citizen 04"] = {
203901,
},
["Summon Jandvik Citizen 05"] = {
203902,
},
["Summon Jandvik Citizen 06"] = {
203903,
},
["Summon Jandvik Citizen 07"] = {
203904,
},
["Summon Jandvik Citizen 08"] = {
203905,
},
["Summon Jandvik Citizen 09"] = {
203906,
},
["Summon Jandvik Citizen 10"] = {
203907,
},
["Shield & Helm"] = {
203910,
},
["原型F號"] = {
203912,
},
["原型D號"] = {
203913,
},
["在時光中放逐"] = {
203914,
},
["Thar She Blows Marker"] = {
203915,
},
["Jump to Arms Scenario"] = {
203920,
203921,
},
["奪取力量"] = {
203925,
210093,
210105,
210453,
210467,
210485,
210489,
210499,
210502,
1259230,
},
["鏡片生成法術"] = {
203926,
},
["Summon Jandvik Warrior 01"] = {
203929,
},
["Summon Jandvik Warrior 02"] = {
203930,
},
["Summon Jandvik Warrior 03"] = {
203931,
},
["Summon Jandvik Warrior 04"] = {
203932,
},
["Summon Jandvik Warrior 05"] = {
203933,
},
["Summon Jandvik Warrior 06"] = {
203936,
},
["Summon Jandvik Warrior 07"] = {
203937,
},
["Summon Jandvik Warrior 08"] = {
203938,
},
["Summon Jandvik Warrior 09"] = {
203939,
},
["Summon Jandvik Warrior 10"] = {
203940,
},
["回好回滿"] = {
203942,
203943,
},
["清除偽裝"] = {
203944,
},
["刺藤"] = {
203953,
1285733,
1330193,
},
["碎地斬"] = {
203956,
278720,
},
["隱匿行蹤"] = {
203959,
},
["Valtrois Talking Head 02"] = {
203960,
},
["星河守護者"] = {
203964,
213708,
},
["夢魘聯結"] = {
203966,
203969,
},
["點燃索隆迪爾的火葬柴堆"] = {
203967,
},
["自訂A.I."] = {
203970,
208726,
},
["Valtrois Talking Head 03"] = {
203973,
},
["大地看守者"] = {
203974,
203975,
472929,
},
["取消旅行形態"] = {
203979,
255543,
287120,
},
["會見黎沙莉"] = {
203984,
},
["從燃燒軍團船艦傳送"] = {
203985,
},
["傳送到燃燒軍團船艦"] = {
203986,
217014,
},
["Abandon Call of the Wilds"] = {
203987,
},
["魔法粉末"] = {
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
["加入暗碎水晶"] = {
203993,
},
["加入啤酒花"] = {
203994,
204392,
1235528,
1235547,
1240483,
1240488,
},
["加入黑苔菇"] = {
203995,
},
["完美的風暴蜜酒"] = {
203997,
},
["追隨者：老陳‧風暴烈酒"] = {
203998,
},
["放下袋子"] = {
203999,
},
["HMC TEST - KURT"] = {
204000,
},
["Outro Conversation"] = {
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
245643,
245897,
249021,
251017,
251425,
251427,
251429,
251431,
251433,
251435,
251437,
251439,
251441,
253016,
257081,
258895,
258937,
259119,
263493,
263531,
263805,
263880,
263890,
264044,
264183,
264843,
267131,
267285,
267393,
267439,
267506,
269189,
269210,
269212,
270247,
270254,
270256,
270941,
270942,
270945,
270946,
270950,
270951,
271061,
271064,
271066,
271152,
271154,
271156,
271158,
271160,
271162,
272161,
272162,
272163,
273160,
273165,
273188,
273206,
273208,
273211,
273213,
273400,
273410,
273426,
273576,
273580,
273639,
273793,
273802,
273966,
274029,
274037,
274423,
274953,
274967,
275088,
275115,
275286,
275290,
275627,
275645,
276270,
276273,
276285,
276287,
277369,
277371,
277642,
281347,
306967,
306994,
306999,
324712,
326852,
326861,
327538,
327970,
327972,
328811,
329057,
329180,
329357,
329899,
330950,
331361,
331374,
331467,
331626,
332139,
332220,
332349,
332589,
333823,
334426,
335667,
336019,
},
["粗啞咆哮"] = {
204012,
},
["救贖祝福"] = {
204015,
},
["King Mrgl Mrgl Intro Convo"] = {
204014,
204671,
},
["看見魚"] = {
204016,
},
["King Mrgl Mrgl Outro Convo"] = {
204017,
204678,
},
["祝福之錘"] = {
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
["熾炎烙印"] = {
204022,
209247,
320962,
343010,
},
["十字軍的審判"] = {
204023,
},
["Summon Test Vehicle"] = {
204026,
},
["Summon Moose"] = {
204027,
},
["挨餓"] = {
204029,
252322,
313662,
338351,
},
["魔眼炸彈"] = {
204118,
204121,
},
["Farmer Vehicle: Maintain"] = {
204033,
204047,
204049,
},
["Farmer Vehicle: Summon"] = {
204034,
204037,
},
["鬼影閃爍"] = {
204063,
204064,
1270630,
},
["靈魂尖刺強化"] = {
204072,
204091,
},
["公正守衛者"] = {
204074,
},
["Reward Chest FX"] = {
204076,
},
["屹立不搖"] = {
204077,
278804,
406984,
},
["死亡之寒"] = {
204080,
1252813,
},
["緊追不捨"] = {
204081,
},
["百步穿楊"] = {
204089,
204090,
},
["泰拉爾之影"] = {
204100,
204109,
204110,
},
["Galarthus and NB Ping"] = {
204102,
},
["裝黏炸藥"] = {
204120,
},
["暗影折磨"] = {
204125,
},
["召喚誘餌"] = {
204126,
373811,
},
["Dungeon Tank Healing"] = {
204127,
},
["aedm2"] = {
204128,
},
["凍原潛獵者"] = {
204132,
279941,
},
["Conversation - Thoradin Torture"] = {
204134,
},
["急凍核心"] = {
204135,
232520,
},
["生成幼蟲"] = {
204137,
},
["強化法力護盾"] = {
204138,
},
["聖殿騎兵"] = {
204139,
},
["跳躍烈焰"] = {
204142,
389213,
},
["自訂AI關閉"] = {
204145,
},
["Summon Reward Chest FX"] = {
204146,
},
["快速步行"] = {
204149,
401013,
},
["聖光禦盾"] = {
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
["召喚希法娜"] = {
204152,
},
["Spotlight（Blue - World）"] = {
204158,
},
["寒冰凍能"] = {
204165,
204199,
426666,
427272,
},
["布署誘餌"] = {
204162,
},
["強化薇兒塔"] = {
204176,
},
["餵食薇兒塔"] = {
204182,
204184,
},
["薇兒塔飢餓狀態"] = {
204185,
},
["Decoy Taunt"] = {
204186,
},
["狂野守護獸"] = {
204190,
204205,
204358,
},
["召喚陷阱符文"] = {
227722,
229048,
},
["驅淨邪惡"] = {
1307453,
1307454,
1320475,
},
["背襲！"] = {
204216,
},
["風行者印記"] = {
204219,
},
["激進狂亂"] = {
204222,
204223,
322930,
322931,
323640,
323641,
},
["薩格拉斯之怒"] = {
204225,
207417,
},
["染血之刃"] = {
204227,
241093,
260401,
458753,
460499,
460500,
1251081,
1251122,
},
["納拉雷克斯的氣味"] = {
204228,
},
["啟用門"] = {
204229,
},
["納拉雷克斯的營地"] = {
204230,
},
["追蹤氣味"] = {
204231,
204233,
204234,
},
["召喚羅克納許鰻魚"] = {
204232,
},
["折磨之眼"] = {
234428,
234810,
234811,
240548,
},
["Summon Rok'nash Eel（Instant）"] = {
204244,
},
["折磨恐懼"] = {
204246,
},
["取消追蹤氣味"] = {
204250,
},
["弗洛山睡覺"] = {
204253,
},
["Eye On the Prize: Taking Power 02"] = {
204265,
},
["巫毒精通"] = {
204268,
},
["水波盪漾"] = {
204269,
},
["World - Send General Trigger 1 To Self - 120s - 50% fail - Spawn"] = {
204272,
233476,
233477,
233478,
233479,
},
["複製體歡呼"] = {
204274,
},
["野性之怒"] = {
204276,
243818,
244812,
272678,
275200,
288267,
288269,
},
["特斯拉砲"] = {
204280,
},
["黑暗陷阱"] = {
204282,
},
["破損裂片"] = {
204284,
},
["LOS Blocker"] = {
204289,
204291,
209972,
209974,
},
["結晶碎片"] = {
204306,
204509,
209696,
209958,
},
["Serpent Queen Spawn Conversation"] = {
204299,
},
["Conversation - Tomb Intro"] = {
204318,
},
["錢包打擊"] = {
204334,
},
["狂暴撕咬"] = {
359668,
1285499,
1286034,
},
["哈爾克斯點心"] = {
204340,
},
["Conversation: Valtrois and Leylines（\"Feeding Shal'Aran\"）"] = {
204346,
},
["Conversation: Quest Accept（\"Feeding Shal'Aran\"）"] = {
204347,
},
["雷霆之狼"] = {
204352,
},
["Cancel Auras"] = {
204353,
300352,
305604,
347989,
387891,
},
["目標完成"] = {
204355,
350493,
},
["Cosmetic - Big Shadow Explosion"] = {
204356,
},
["馭電奔馳"] = {
204357,
289874,
390397,
427337,
1257319,
},
["Cosmetic - Soulgorged"] = {
204360,
},
["Conversation - Tomb Corruption"] = {
204363,
},
["Conversation - Miniboss Emerges"] = {
204364,
},
["部族領袖"] = {
204365,
},
["灰石囚犯"] = {
204367,
204368,
207243,
207245,
},
["啃石竊案"] = {
204369,
204370,
},
["蠍子的召喚"] = {
204371,
204372,
210080,
210172,
},
["秘法束鏈"] = {
204373,
204378,
470216,
},
["縛石者賞金"] = {
204374,
204375,
},
["蠍子尾巴"] = {
204376,
209787,
209791,
441604,
441607,
},
["酸液碎片"] = {
204381,
214651,
214652,
214657,
},
["元素調諧"] = {
204385,
1263288,
},
["冰與火"] = {
204389,
247526,
382886,
},
["Cosmetic - Miniboss Reveal"] = {
204394,
},
["召喚老陳的船"] = {
204396,
},
["大地震怒"] = {
204398,
204399,
429052,
429054,
},
["風暴游移"] = {
204403,
},
["Chen Holding Sack"] = {
204404,
},
["惡魔詭計：靈魂漩渦"] = {
204405,
227056,
},
["Aegira Talking Head 1"] = {
204438,
},
["Chen Talking Head 2"] = {
204439,
},
["相位位移"] = {
204441,
204442,
},
["聖水池"] = {
204445,
},
["幾丁質外骨骼"] = {
204448,
204975,
206947,
},
["阿卡贊札拉克的傳送門"] = {
204454,
},
["啟動勇士回歸"] = {
204458,
},
["外骨骼弱點"] = {
204459,
},
["Safari Hat Test"] = {
204467,
},
["噴灑瘟疫"] = {
204469,
},
["冰冷黑暗"] = {
426365,
},
["打斷召喚師"] = {
204474,
},
["繚霧風怒"] = {
204496,
204505,
},
["給小費"] = {
204510,
},
["艾薩拉的意志"] = {
204515,
},
["靈魂耗弱"] = {
348434,
348978,
348983,
355376,
1300235,
},
["組成德魯伊議會"] = {
204538,
},
["淨化凝視"] = {
204539,
220640,
336559,
336561,
},
["自然之力匯聚2"] = {
204541,
},
["指定德魯伊法術條"] = {
204543,
},
["納迦魚叉"] = {
204579,
204580,
204586,
204587,
},
["啟用反制系統"] = {
204588,
},
["被納迦三叉戟刺穿"] = {
204589,
},
["爆碎裂片"] = {
204592,
204602,
204603,
},
["被維酷斧刺穿"] = {
204594,
},
["Conversation - Madness Conversation"] = {
204595,
},
["卡德加之盾"] = {
204601,
},
["Fel Prison Summon Trigger"] = {
204606,
},
["偽暗影死亡之握"] = {
204612,
204615,
204620,
},
["Fel Prison Instakill"] = {
204618,
},
["引導秘法"] = {
204625,
366750,
},
["Ping Captured Vrykul Aura"] = {
204634,
},
["Ping Captured Vrykul"] = {
204639,
},
["大壁壘"] = {
204640,
},
["電擊大地"] = {
204647,
},
["小壁壘"] = {
204648,
},
["鮮血收割"] = {
204659,
204660,
},
["符文圖騰再見"] = {
204662,
},
["符文圖騰飛行"] = {
204663,
},
["符文圖騰飛行移除"] = {
204664,
},
["Naga Intro Convo"] = {
204679,
},
["自然復蘇"] = {
204680,
267277,
},
["Naga Outro Convo"] = {
204681,
},
["開始任務完成"] = {
204687,
204826,
},
["呼喚石頭"] = {
204693,
},
["蠍子成群"] = {
204697,
204698,
},
["為米茲召喚加拉薩斯"] = {
204699,
},
["Summon NPC"] = {
204701,
209283,
210441,
210620,
212664,
217285,
291279,
294053,
299503,
299897,
300115,
334461,
},
["生鏽的鉤子"] = {
204702,
},
["Iceblock 1.5"] = {
204704,
},
["Warrior Vehicle: Maintain"] = {
204705,
},
["Champion Vehicle: Teleport"] = {
204706,
211273,
},
["颶風漩渦"] = {
204713,
204851,
247049,
247051,
},
["Dwarf Female Carrying Sack"] = {
204716,
},
["Dummy Ping"] = {
258849,
263451,
},
["恐懼之損"] = {
204731,
},
["鳳凰之箭"] = {
204734,
247048,
},
["魔化火焰之雨"] = {
344546,
1294884,
1294896,
},
["Boss Reveal Scene: Arms Warrior"] = {
204743,
},
["Cancel/Complete Scene - Arms Warrior Boss Reveal"] = {
204746,
},
["正在安置詹德維克旗幟"] = {
204753,
204803,
204804,
204805,
204806,
204807,
205732,
},
["Allow Rot Cast"] = {
204755,
},
["Permanent Feign Death (NO Stun, Untrackable, Immune) var2"] = {
204758,
},
["伊露恩的詛咒"] = {
204764,
},
["接下巨劍"] = {
204771,
206357,
206360,
},
["Maelstrom Fly In Intro Scene"] = {
204772,
},
["無我無常"] = {
204776,
},
["與米爾拉一同前往大漩渦"] = {
204780,
210079,
},
["Abandon Quest - Warrior Order Formation"] = {
204781,
205548,
},
["Abandon Quest - Prot Warrior"] = {
204782,
204783,
},
["Abandon Quest - Fury Warrior"] = {
204784,
204785,
},
["Abandon Quest - Shadow Priest"] = {
204786,
204787,
},
["Abandon Quest - Survival Hunter"] = {
204788,
204789,
},
["Summon Test Burd DNT"] = {
204812,
},
["Warm Up Ulthalesh Scenario"] = {
204816,
},
["取消隱入黑暗"] = {
204818,
},
["Reverse Cast Ride Sea Giant Vehicle"] = {
204823,
},
["Summon Sea Giant Vehicle"] = {
204824,
},
["魔化泥漿怪"] = {
209020,
},
["召喚雷姆洛斯"] = {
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
["魔化結合"] = {
204845,
204846,
204847,
228665,
228666,
228667,
},
["根鬚甦醒"] = {
204852,
},
["傳送至河彎"] = {
204855,
},
["強力泥漿怪"] = {
204856,
},
["瑞斯亭的傳送門"] = {
204857,
231030,
},
["召喚瑞斯亭的傳送門"] = {
204858,
},
["召喚瑞斯亭"] = {
204860,
},
["Ping Risstyn - Exit Portal"] = {
204861,
},
["銳齒蜥之母的咆哮"] = {
204869,
204907,
},
["啟動秘法結界"] = {
204867,
},
["秘法結界"] = {
204868,
204887,
216836,
383092,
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
["梟羽幼獸周邊"] = {
204871,
},
["梟羽幼獸恐懼"] = {
204872,
},
["冰凍之膚"] = {
204875,
},
["Arcane Ward Visual"] = {
204889,
},
["Cosmetic - Shadow Wall Flame"] = {
204891,
},
["磨骨猛咬"] = {
204892,
204903,
},
["母礦"] = {
204931,
},
["變形臭蟲"] = {
204894,
220976,
},
["律法使者"] = {
204898,
246806,
},
["Champions: Summon Vehicle（Miner）"] = {
204900,
227017,
},
["神性懲戒者"] = {
204914,
216762,
},
["Sashj'tar Brainsucker Ping"] = {
204916,
},
["Mining Trap - Enormous Leystone Seam"] = {
204918,
},
["審判裁決"] = {
204920,
},
["六翼天使的祝福"] = {
204927,
210532,
213646,
225057,
225120,
248878,
290788,
290789,
},
["眼鏡蛇毒液"] = {
204928,
},
["律法與秩序"] = {
204934,
},
["秘法狂怒"] = {
212004,
242903,
389686,
},
["驚懼印記"] = {
204936,
},
["召喚納拉雷克斯"] = {
204938,
205869,
219470,
},
["厄運印記"] = {
204943,
204944,
},
["末日之風"] = {
204945,
335903,
335904,
384352,
466772,
469270,
},
["幻夢之林光環"] = {
204949,
},
["沉睡之塵"] = {
204952,
204953,
204955,
204958,
},
["鉤刺噬咬"] = {
204967,
},
["出血倒鉤"] = {
204968,
},
["海巨人火砲射擊"] = {
204977,
},
["海巨人火砲衝擊"] = {
204978,
},
["制裁權限"] = {
204979,
204980,
402971,
},
["Mining Trap - Massive Leystone Deposit"] = {
204981,
},
["Cosmetic - Oozeling"] = {
204985,
},
["豐富礦脈"] = {
204993,
204994,
},
["雷電風暴"] = {
205002,
266009,
266012,
266019,
266021,
266054,
266055,
},
["Mining Trap - Leystone Outcropping"] = {
205009,
},
["牆壁搥擊"] = {
205017,
},
["Infested Corruptor Visuals"] = {
205018,
},
["縱火狂"] = {
425153,
},
["燃燒吧"] = {
1275858,
},
["烈焰之地"] = {
294441,
294444,
315212,
315238,
315242,
445212,
},
["侵蝕"] = {
210154,
215702,
},
["達拉然傳送石"] = {
205040,
},
["Cosmetic Empowering Aura"] = {
205052,
},
["硫磺毀滅者核心"] = {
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
["照明狀態"] = {
205056,
},
["隱藏的力量"] = {
205057,
216864,
},
["Mining Trap - Brimstone Destroyer Core"] = {
205060,
},
["聯盟陣營調換"] = {
205062,
},
["部落陣營調換"] = {
205063,
},
["虛無洪流"] = {
1214665,
1215010,
1215786,
1270344,
},
["探索中"] = {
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
["驚懼無面者"] = {
205084,
},
["魔化盲目"] = {
205097,
},
["Down to Azsuna: Unlearned Taxi Dalaran --> Azsuna - Alliance"] = {
205098,
},
["Down to Azsuna: Zone Title Client-Side Scene"] = {
205104,
},
["刃織"] = {
205106,
},
["獵食襲擊"] = {
205107,
205108,
},
["毀滅性旋風斬"] = {
205115,
205116,
226386,
226389,
},
["召喚獵人嚮導"] = {
205137,
},
["草藥學陷阱 - 繁茂的狐花"] = {
205139,
},
["惡魔呼喚"] = {
205145,
1276947,
},
["奇特酵母"] = {
205147,
243943,
},
["強制裝備"] = {
205152,
208779,
211764,
214715,
447467,
1246071,
},
["精靈之禍攻擊建築"] = {
205153,
},
["Green Slime Cosmetics"] = {
205156,
},
["看守者"] = {
205158,
205162,
241927,
241929,
241930,
},
["鼓舞怒吼"] = {
205163,
},
["魔草光束"] = {
205166,
},
["TEST Sea Giant Cannon Scatter Shot"] = {
205167,
},
["TEST Sea Giant Cannon Scatter Shot Controller"] = {
205168,
},
["雙頭巨人自訂行走"] = {
205174,
},
["叢生狐花"] = {
205177,
},
["Down to Azsuna: Teleport at End of Client-Side Scene"] = {
205182,
},
["咆哮之炎"] = {
205184,
429360,
1244310,
},
["反抗"] = {
205186,
205197,
351773,
},
["恐懼噬咬"] = {
1213884,
},
["Down to Azsuna: Unlearned Taxi Dalaran --> Azsuna - Horde"] = {
205203,
},
["Down to Azsuna: Summon Khadgar in Raven Form"] = {
205204,
},
["Down to Azsuna: Naga Invasion Client-Side Scene"] = {
205206,
},
["墓地之寒"] = {
205209,
},
["Secret Door Channel - Staellis Left"] = {
205210,
},
["Secret Door Channel - Lady V Mid"] = {
205211,
},
["Secret Door Channel - Lord E Right"] = {
205212,
},
["強化球體"] = {
205213,
362323,
},
["強化球體飛彈"] = {
205214,
},
["強化球體飛彈02"] = {
205215,
},
["強化球體召喚"] = {
205216,
},
["靜止水晶"] = {
205225,
205226,
205230,
},
["打破水晶"] = {
205227,
},
["Water Spout Spawn Aura"] = {
205229,
},
["魔皮巨獸死亡"] = {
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
["削木"] = {
205243,
},
["TEST Sea Giant Charge"] = {
205249,
205262,
},
["取消儀式法術條"] = {
205263,
},
["Reverse Cast: Powder Keg"] = {
205269,
},
["Boss 3 Defeated Convo"] = {
205271,
},
["Boss 4 Intro Convo"] = {
205275,
},
["Energize（Long, DNT）"] = {
205281,
},
["Energize（Short, DNT）"] = {
205282,
},
["Energize（+Energy, DNT）"] = {
205284,
},
["Skinning Trap - Felhide Gargantuan"] = {
205285,
},
["引爆火藥桶"] = {
205286,
206202,
},
["Worm Safe Fall"] = {
205288,
},
["蠍子恩澤"] = {
205289,
},
["埃辛諾斯火焰"] = {
205312,
},
["魔化長矛"] = {
205313,
205315,
233810,
233821,
},
["Black Rook Hold Sun Test"] = {
205314,
},
["馭風打擊"] = {
205320,
205414,
222029,
392983,
395519,
395521,
},
["Set Health（Random 15%-55%）"] = {
205322,
},
["法術失敗"] = {
205323,
},
["7.0 Artifacts - Druid"] = {
205324,
},
["Sylvanas Guardian Aura"] = {
205325,
},
["鼓舞之吼"] = {
205326,
205327,
},
["沉鬱"] = {
206758,
222876,
},
["Ping Jale"] = {
205333,
},
["飛到船骸灣"] = {
205336,
},
["樹脂泥漿怪"] = {
205338,
},
["Stasis Crystal"] = {
205346,
},
["Phase Nixxer Tracking Flag"] = {
205349,
},
["惡魔獵人"] = {
205356,
212611,
217311,
462065,
},
["縛錘射擊"] = {
205365,
},
["飛往神獵廳"] = {
216213,
216216,
},
["主導意志"] = {
205367,
},
["駕駛中"] = {
205375,
288065,
},
["傳送：英靈殿"] = {
213529,
228931,
232624,
},
["Despawn Luron"] = {
205382,
},
["漂浮的沙許塔爾罐子"] = {
205388,
},
["Luron - Assign Kill Credit"] = {
205389,
},
["Clone Kitten"] = {
205396,
},
["Spearfishing Credit"] = {
205401,
},
["Luron - Summoned Aura"] = {
205402,
},
["矛槍刺魚"] = {
205405,
},
["殊死直覺"] = {
205411,
205478,
358528,
},
["Hunter Melee"] = {
205413,
},
["Smash Aura"] = {
205416,
},
["建構中"] = {
205419,
},
["悲鳴箭"] = {
348064,
355839,
459805,
459806,
459808,
},
["Globe of Azeroth Visual"] = {
205422,
},
["與黑爾雅溝通"] = {
205424,
},
["鐮刀暖身事件"] = {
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
["標記射擊"] = {
205441,
},
["Hunter Ranged"] = {
205442,
},
["勇氣戰劍"] = {
208578,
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
["噴射溜冰釣魚"] = {
205466,
222262,
},
["本我"] = {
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
["看到達古爾之怒的屍體"] = {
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
["Nathanos Talking Head: Step 4 Part 2"] = {
205519,
},
["戰地急救包"] = {
236262,
1271926,
},
["1H Weapon Equipped Passive - Dagger"] = {
205524,
},
["迷霧閃電"] = {
205534,
},
["漩渦之柱充能"] = {
205538,
},
["Abandon Quest - Marks"] = {
205540,
},
["High Chieftains - Clean Up"] = {
205542,
},
["歐丁之怒"] = {
205545,
210935,
211393,
228902,
354128,
385059,
385060,
385062,
1223155,
1223156,
},
["召喚龍圖士"] = {
205550,
},
["星環噴發"] = {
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
["星環噴發視覺效果"] = {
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
["The Dead and the Damned - Abandon"] = {
205576,
205577,
},
["看著我"] = {
205578,
},
["大顯身手"] = {
205579,
331654,
426423,
426479,
449231,
},
["不要再盯著我"] = {
205583,
},
["夢魘呼喚"] = {
205588,
223117,
223120,
},
["猛禽之爪"] = {
205589,
208601,
},
["Maelstrom Pillar Empowerment FX"] = {
205591,
},
["華爾琪拉的殘響"] = {
205592,
205593,
},
["PH - No Charge CD During Battle Cry/Berserker Rage"] = {
205597,
205620,
},
["心魔覺醒"] = {
205598,
207128,
},
["急速猛跳"] = {
205601,
},
["混沌飛躍"] = {
205602,
207532,
211495,
},
["反彈魔法"] = {
205604,
},
["已提升"] = {
205607,
},
["Spawn Aura - Wyrmy Tunkins"] = {
205608,
},
["瘴氣"] = {
272540,
341457,
358624,
358633,
377582,
1290231,
},
["黑化"] = {
205612,
},
["Summon Sea Turtle Vehicle"] = {
205615,
},
["Ride Sea Turtle Vehicle"] = {
205617,
},
["Reverse Cast Ride Sea Turtle Vehicle"] = {
205618,
},
["烈焰淨化"] = {
205625,
208770,
},
["永恆狩獵"] = {
205626,
208769,
1270898,
1270900,
1270901,
1271092,
},
["伊利丹之握"] = {
208175,
1233409,
1233417,
1233418,
1233579,
1233589,
},
["刺客信號槍"] = {
205635,
},
["魔魂順劈斬"] = {
205646,
239352,
},
["時光流逝"] = {
205653,
206819,
206828,
208640,
},
["拓拉梵的寒霜厲雪束腕"] = {
205659,
},
["野蠻衝勁"] = {
205673,
},
["時光異象"] = {
205674,
},
["艾黎瑟絲的火術"] = {
205675,
},
["叢生紫地根草"] = {
205685,
},
["幻夢草叢"] = {
205686,
},
["叢生鬼燈果"] = {
205687,
},
["叢生星輝玫瑰"] = {
205688,
},
["凶暴野獸：石化蜥蜴"] = {
205691,
209967,
1218223,
},
["凶暴野獸：猩猩"] = {
205694,
208548,
},
["草藥學陷阱 - 繁茂的紫地根草"] = {
205695,
},
["提示漩渦之柱充能與毀滅之道"] = {
205696,
},
["放置發光燈籠"] = {
205703,
},
["熾熱靈魂"] = {
391144,
},
["時光球體"] = {
216030,
376329,
},
["草藥學陷阱 - 繁茂的幻夢草"] = {
205712,
},
["草藥學陷阱 - 繁茂的鬼燈果"] = {
205713,
},
["草藥學陷阱 - 繁茂的星輝玫瑰"] = {
205714,
},
["Abandon: To The Dreamgrove"] = {
205717,
205722,
},
["安格斯‧烈酒"] = {
205719,
},
["Warrior Fake Death and Summon"] = {
205720,
},
["腥紅飢渴"] = {
205723,
},
["召喚贗品文物"] = {
205724,
},
["PH - Can Attack During Aspect of the Turtle"] = {
205730,
},
["Spawn Inconceivable"] = {
205739,
},
["潛伏爆發"] = {
208237,
208322,
341547,
342498,
},
["莫格拉許之禦"] = {
205742,
205776,
},
["戰士天躍 - 完成跳躍"] = {
205744,
},
["Arcane Barrier Post Visual"] = {
205764,
},
["巨龜守護 - 平靜效果"] = {
205769,
},
["痛苦凝視"] = {
205770,
205771,
},
["冷卻模具"] = {
205778,
},
["熔煉金屬錠"] = {
205779,
},
["折磨引爆"] = {
205780,
205794,
},
["製造金屬錠"] = {
205781,
},
["元素"] = {
205787,
223054,
},
["克達納茲的筆記 09-10"] = {
205789,
},
["玩家選擇 - 清除"] = {
205793,
227834,
},
["制霸"] = {
205800,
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
["攜帶源質礦"] = {
205810,
},
["使用天躍前往高嶺"] = {
205813,
205814,
},
["Tracking Quest - Highmountain Teleport"] = {
205815,
},
["血骨傀儡骨腿鎧"] = {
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
["Tame Beast（Mechanical） Visual"] = {
205835,
},
["修理弩砲"] = {
205836,
},
["弩砲受損"] = {
205839,
},
["擊掌阿駝"] = {
205840,
},
["Ballista Spawn Effect"] = {
205841,
},
["夢境之中"] = {
205843,
206000,
206001,
206243,
327113,
},
["Cast - Plant Explosives"] = {
205846,
},
["戰艦出航"] = {
205847,
205966,
},
["聯盟戰艦"] = {
205860,
},
["TEST Ride Ballista"] = {
205864,
},
["TEST Ballista Vehicle Missile"] = {
205867,
},
["召喚玄鴉堡鑰匙"] = {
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
["滴水不漏"] = {
209714,
},
["全速前進"] = {
205909,
288279,
309018,
},
["低音鏗鏗"] = {
205911,
},
["中音鏗鏗"] = {
205914,
},
["高音鏗鏗"] = {
205915,
},
["Cast Artifact Summons"] = {
205920,
},
["右舷火砲"] = {
205921,
},
["傳送至冰封王座"] = {
236244,
},
["哈得羅格的穿著"] = {
205925,
},
["燃燒軍團免疫力"] = {
205940,
},
["大德魯伊的印記"] = {
205944,
},
["高音碰碰"] = {
205949,
},
["中音碰碰"] = {
205950,
},
["低音碰碰"] = {
205951,
},
["敏捷火砲"] = {
205959,
206163,
},
["灼熱空氣"] = {
205960,
},
["左舷火砲"] = {
205961,
},
["釋放氣體"] = {
205962,
},
["低音叮叮"] = {
205973,
},
["中音叮叮"] = {
205974,
},
["高音叮叮"] = {
205975,
},
["部落戰艦"] = {
205977,
},
["賣"] = {
205997,
},
["夢境之中的玩家外表"] = {
206002,
},
["夢境傀儡"] = {
206005,
},
["鏗普魯的穿著"] = {
206007,
},
["無力甦醒"] = {
206008,
},
["碰普魯的穿著"] = {
206009,
},
["叮克魯的穿著"] = {
206010,
},
["Cancel/Complete Scene - Druid Cheers"] = {
206018,
},
["在船艦上"] = {
206024,
},
["召喚提克貝爾"] = {
206026,
},
["紀念閃閃"] = {
206028,
},
["碰拳打招呼"] = {
206029,
},
["船艦被毀"] = {
206048,
209429,
},
["長弓突刺"] = {
206051,
},
["弓箭穿刺"] = {
206061,
},
["Nightmare Set"] = {
206068,
},
["啟航"] = {
206077,
206084,
},
["從夢魘中甦醒"] = {
206101,
206103,
206109,
},
["挑戰者之力"] = {
206150,
},
["挑戰者的重擔"] = {
206151,
},
["大力擊鼓"] = {
206155,
206159,
},
["正常擊鼓"] = {
206156,
},
["運送沉重的岩石"] = {
206157,
206158,
},
["舉起"] = {
206182,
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
1233793,
1311785,
},
["傳送到郵務大師的辦公室"] = {
206185,
260816,
260819,
},
["解除中"] = {
206190,
},
["TURTLE 02 Bomb Create Bomb Creature"] = {
206199,
},
["TURTLE 06 Bomb Time Cast at Bunny"] = {
206203,
},
["液態地獄火"] = {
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
["強化惡魔束縛"] = {
206366,
209029,
209086,
},
["燃燒焰火"] = {
247912,
288494,
427247,
},
["夜井形體"] = {
206225,
206255,
},
["古爾丹之眼"] = {
206226,
207718,
209324,
209463,
1250208,
},
["時間停止領域"] = {
208917,
},
["回到海龜處"] = {
206240,
},
["催眠恐懼症"] = {
206242,
},
["Cast Chest Summons"] = {
206244,
},
["瘟疫天體盒"] = {
206253,
},
["Encounter Bounds Aura（Intact Room）"] = {
206261,
},
["大德魯伊"] = {
206300,
},
["Toogus Spawn Aura"] = {
206301,
},
["Toogus Vehicle Spawn Aura"] = {
206302,
},
["顯露埃辛諾斯"] = {
206305,
221148,
221149,
221151,
226932,
227264,
227277,
227281,
},
["腐化隕石"] = {
206308,
},
["幻象之夜"] = {
206385,
206391,
467378,
},
["Summon Creep"] = {
206314,
206489,
206550,
206551,
206643,
206644,
206646,
208695,
208784,
},
["卑劣優勢"] = {
206317,
209417,
},
["腐化荒寂"] = {
206323,
},
["索雷恩之鍊"] = {
281573,
},
["魔化爆發"] = {
206620,
206627,
},
["瑪法里恩的印記"] = {
206353,
},
["召喚文物碎片"] = {
206359,
},
["傳送門生成"] = {
206368,
234803,
},
["Cosmetic - Spawn Legion Structure"] = {
206375,
},
["文物碎片飛彈"] = {
206379,
},
["Trigger Artifact Explosion"] = {
206381,
},
["偷取光明"] = {
206387,
216944,
},
["PH - Healing Touch/Regrowth Reduce Swiftmend CD"] = {
206389,
},
["Conversation - Boss Fight Start Conversation"] = {
206394,
},
["產生球體"] = {
206395,
},
["爆爆誘餌"] = {
206396,
226650,
},
["Summon Guardian - Brann Bronzebeard"] = {
206404,
},
["Maintained Summon Guardian - Brann Bronzebeard"] = {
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
["魚類炸彈"] = {
206417,
206419,
206421,
206422,
206423,
206425,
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
["破戰巨劍"] = {
206436,
206439,
},
["Shadowy Ghost Cosmetic Spawn Spell Green"] = {
206435,
},
["Abandon Quest - Arms Warrior"] = {
206441,
206445,
},
["招呼光環"] = {
206443,
206449,
206450,
},
["落淚"] = {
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
["Boost 2.0 - Wait For Player - Cover"] = {
206454,
},
["斬殺！"] = {
206455,
206456,
},
["Boost 2.0 - Wait For Player"] = {
206457,
},
["被撕裂的靈魂"] = {
227042,
},
["召喚海斯‧高嶺"] = {
206461,
},
["大地猛襲"] = {
206463,
207727,
},
["Dark Secrets - Kill Credit A"] = {
206465,
},
["枯竭的扎卡茲"] = {
206467,
},
["Kill Credit: Test Location"] = {
206468,
},
["消滅苦痛破志者"] = {
206469,
},
["天賦名稱"] = {
206471,
},
["混沌順劈"] = {
206475,
},
["能量全開"] = {
206476,
208628,
},
["力量綻放"] = {
206477,
229511,
232697,
},
["惡魔饗宴"] = {
206478,
210041,
},
["秘法滲流 "] = {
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
["共鳴屏障"] = {
206497,
},
["薩格拉斯之焰"] = {
238074,
},
["魔能流瀉"] = {
206513,
206525,
216952,
216953,
},
["Despawn Creep"] = {
206542,
212833,
},
["飲用"] = {
207588,
210004,
210305,
210307,
223998,
350947,
},
["翡翠夢境"] = {
206556,
206812,
370368,
371268,
371269,
373032,
375232,
},
["照料者"] = {
206559,
208095,
208098,
},
["清潔工"] = {
206560,
1218466,
},
["冰冷凝視"] = {
223411,
},
["被偷之光"] = {
206567,
},
["清掃員"] = {
206570,
},
["巨龍衝鋒"] = {
206572,
206579,
1217487,
},
["共鳴斬擊"] = {
257703,
},
["往傳送門的光束"] = {
206576,
1271107,
},
["彗星衝擊"] = {
206577,
206628,
},
["加速時光流逝"] = {
206578,
},
["延緩時光流逝"] = {
206587,
},
["正在扶正貨車…"] = {
206605,
209013,
},
["定時釋放"] = {
219964,
219965,
219966,
},
["夢魘根鬚"] = {
206625,
},
["Kill Credit- Wagon Bunny"] = {
206626,
},
["Kill Credit- Barrel Bunny"] = {
206630,
},
["正在收集榖物…"] = {
206631,
209039,
},
["整理木箱中…"] = {
206632,
209040,
},
["Kill Credit- Crate Bunny"] = {
206633,
},
["正在擺正長椅…"] = {
206634,
209038,
},
["Kill Credit- Bench Bunny"] = {
206635,
},
["暗蝕靈魂"] = {
222209,
222222,
440042,
},
["夢魘之刃"] = {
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
["啃石市集"] = {
206659,
206660,
},
["抹消經驗值"] = {
206662,
306600,
306715,
348443,
},
["Border Reinforcements"] = {
206666,
206667,
},
["Despawn Kitten Ping 2"] = {
206669,
},
["啃食岩石"] = {
206671,
},
["擊碎本質"] = {
212519,
445466,
1235731,
},
["灼燒烙印"] = {
211633,
214341,
1235582,
},
["自然淨化"] = {
206681,
},
["夜井共鳴"] = {
206682,
},
["時間劇增"] = {
206683,
},
["時間弱減"] = {
206684,
},
["Boost 2.0 [Rogue|Sub] - Event - On Eviscerate With 5 Combo Points"] = {
206686,
},
["窒息濃霧"] = {
272004,
272005,
272006,
},
["首領烈焰"] = {
206705,
},
["Skyhorn Vehicle: Maintain"] = {
206714,
},
["Survival Hunter Vehicle: Maintain"] = {
206715,
},
["Shaman Vehicle: Maintain"] = {
206716,
},
["Summon Random Vehicle"] = {
206718,
211271,
},
["從先祖之戰傳送（高嶺）"] = {
206720,
234251,
234252,
234253,
},
["Miner Vehicle: Maintain"] = {
206721,
},
["圍攻勾爪"] = {
206724,
206726,
},
["Player Cast Scene Summon"] = {
206734,
208443,
},
["神聖烈焰"] = {
206735,
207036,
406545,
},
["魔能石碑"] = {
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
["Zap2"] = {
206754,
},
["Random Vehicle Pre（Zone Aura）"] = {
206759,
211272,
},
["淨化恢復"] = {
206761,
},
["駭人尖嘯"] = {
206762,
},
["破壞神像"] = {
206766,
},
["腐化滲液"] = {
206774,
206846,
208355,
208362,
208363,
208386,
208387,
212124,
},
["夢魘虛無"] = {
206776,
},
["暗影罩氅"] = {
1233735,
},
["Cancel Ride Azuregale Paddlefoot"] = {
206781,
},
["毒蛋糕"] = {
206788,
206789,
206796,
215062,
},
["Brytag Quests Complete"] = {
206790,
},
["競技場邊界"] = {
206797,
},
["釋放布萊塔格"] = {
206800,
},
["從天而降"] = {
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
1264688,
},
["清掃之怒"] = {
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
["維希茲的目光"] = {
207627,
208533,
},
["Send Event - Orestes Death RP"] = {
206842,
},
["虛無幻刃"] = {
206845,
},
["根深柢固"] = {
206852,
233755,
287610,
},
["拾取腐化的格哈尼爾"] = {
206858,
},
["厄索爾現身"] = {
206862,
},
["守護者覺醒"] = {
206863,
},
["回到現實世界"] = {
206872,
},
["腐化：不可測的現實"] = {
206876,
206878,
207160,
},
["褻瀆之水"] = {
206890,
},
["釋放野獸"] = {
206910,
271883,
1285794,
},
["召喚卡雷克的影像"] = {
206916,
},
["PH - Serendipity Has Chance To Fully Reset CD"] = {
206924,
},
["秘法護甲"] = {
206932,
},
["PH Holy Words Trigger Serendipity On Other Holy Words"] = {
206950,
},
["壯壯河豚"] = {
206955,
206956,
},
["亡城意志"] = {
206967,
},
["外殼撕裂"] = {
206972,
},
["召喚格哈尼爾守護者"] = {
206979,
206981,
206982,
},
["襲擊雷霆圖騰"] = {
206992,
206993,
224824,
224827,
},
["閃電雷擊"] = {
207001,
},
["烏蘇爾"] = {
207007,
},
["挑戰首領"] = {
207017,
},
["謀殺意念"] = {
207018,
252191,
},
["訓戒"] = {
207025,
},
["酷虐"] = {
207029,
240798,
},
["觸鬚鞭笞"] = {
207041,
},
["Sashj'tar Cannon Aura"] = {
207050,
},
["Sashj'tar Cannon Aura Dead"] = {
207054,
},
["沙許塔爾魚叉"] = {
207059,
},
["冰封之霧"] = {
207060,
239891,
},
["致命效能"] = {
207061,
},
["沙許塔爾爆炸"] = {
207064,
},
["不穩定的神聖能量"] = {
207066,
},
["泰坦雷擊"] = {
207068,
207081,
207094,
},
["神聖憤怒小幅填滿"] = {
207070,
223673,
223675,
},
["吃大餐"] = {
207073,
},
["於生命力剩餘34%時觸發"] = {
207075,
},
["於生命力剩餘99%時觸發"] = {
207077,
207107,
207534,
209379,
209380,
},
["生命力剩餘99%"] = {
207078,
207109,
207535,
},
["生命力剩餘34%"] = {
207080,
},
["召喚：瑟倫護衛"] = {
207082,
},
["Maintain Summon: Theryn"] = {
207083,
},
["神聖憤怒燃燒"] = {
207086,
},
["浪潮鎖鏈"] = {
207088,
},
["_JKL - No Agro"] = {
207089,
},
["狂暴之潮"] = {
207092,
},
["魔焰之手"] = {
207098,
},
["惡魔之手"] = {
207101,
218209,
},
["倒騎劫福斯"] = {
207102,
224977,
},
["騎乘劫福斯"] = {
207103,
},
["符能散射"] = {
207104,
221322,
},
["生命力剩餘16%"] = {
207105,
},
["於生命力剩餘16%時觸發"] = {
207106,
},
["衰落"] = {
323488,
},
["一疊繃帶"] = {
207115,
},
["深淵之慟"] = {
207117,
208483,
},
["海潮引力"] = {
207118,
210029,
210030,
210031,
210032,
210033,
},
["在達拉然召喚米爾拉"] = {
207124,
},
["在達拉然召喚風喙"] = {
207125,
},
["極地冰帽"] = {
207126,
},
["飢狂符文武器"] = {
207127,
},
["隨機能量強化變化"] = {
207138,
},
["清掃與毀滅"] = {
207327,
},
["追擊獵殺"] = {
207144,
207149,
},
["Conversation: Valtrois Arrival"] = {
207152,
},
["Mists Take You"] = {
207154,
207155,
},
["Gunksnout Infestation"] = {
207156,
207157,
},
["給予"] = {
207158,
},
["狗頭人秘密突擊"] = {
207159,
},
["兇惡之力"] = {
207161,
207165,
211831,
},
["凜冬將至"] = {
207170,
207171,
391805,
},
["摧毀神兵武器：暴徒盜賊"] = {
207176,
},
["摧毀神兵武器：懲戒聖騎士"] = {
207177,
},
["摧毀神兵武器：恢復德魯伊"] = {
207178,
},
["摧毀神兵武器：復仇惡魔獵人"] = {
207179,
},
["Mirror Image Spawn Cosmetic"] = {
207180,
},
["摧毀神兵武器：災虐惡魔獵人"] = {
207181,
},
["Mirror Image Death Cosmetic"] = {
207182,
},
["奪回天角"] = {
207183,
207184,
},
["爆寒護罩"] = {
207188,
},
["Ping Tyrande 1"] = {
207189,
},
["追隨者：塔蘭‧祝"] = {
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
["凱爾任務：接受"] = {
207198,
},
["死亡之翼的武器"] = {
207201,
207202,
207204,
207205,
},
["冰霜護盾"] = {
440857,
},
["破浪"] = {
207206,
257884,
259232,
277216,
395168,
426762,
},
["Ping Tyrande 0"] = {
207208,
225112,
},
["摧毀神兵武器：薩斯朵拉"] = {
207216,
},
["摧毀神兵武器：泰坦之擊"] = {
207218,
},
["追隨者：美猴王"] = {
207219,
},
["追隨者：安格斯‧鐵拳"] = {
207220,
},
["追隨者：鷹雄"] = {
207222,
},
["追隨者：席拉蕾‧鋼曲"] = {
207223,
},
["追隨者：艾綺菈"] = {
207225,
},
["建造弩砲"] = {
207227,
},
["粗製魚叉"] = {
207231,
},
["追隨者：風暴召喚者米爾拉"] = {
207232,
211710,
},
["追隨者：海達克西斯領主"] = {
207233,
},
["追隨者：賽勒斯多"] = {
207235,
},
["追隨者：諾柏多"] = {
207236,
},
["追隨者：雷加‧地怒"] = {
207237,
},
["追隨者：斯卡迪奧"] = {
207238,
},
["追隨者：阿瓦蘭奇奧"] = {
207239,
},
["追隨者：穆倫‧地怒"] = {
207240,
},
["追隨者：卡萊德斯"] = {
207247,
},
["追隨者：裘貝卡‧破影者"] = {
207248,
},
["追隨者：琪拉‧怒魂"] = {
207250,
},
["追隨者：馨菲‧疫誓"] = {
207251,
},
["追隨者：辛尼‧斯麥瑟"] = {
207252,
},
["追隨者：埃雷達爾雙子"] = {
207254,
},
["強化雨滴"] = {
207255,
},
["抹滅"] = {
207256,
231255,
254353,
281238,
281327,
350733,
355352,
356292,
358965,
358966,
358982,
},
["蝙蝠生成者"] = {
207257,
},
["玩家召喚凡妮莎"] = {
207259,
207270,
},
["於生命力剩餘5%時觸發"] = {
207262,
},
["生命力剩餘5%"] = {
207263,
},
["翡翠之靈"] = {
207266,
},
["亡衛"] = {
207273,
},
["代斯特麥斯現身"] = {
207276,
},
["Boost 2.0 - Drop Combat"] = {
207279,
},
["七獅群嘯"] = {
207318,
},
["女王復甦"] = {
207285,
207288,
},
["蘇拉瑪爾"] = {
207286,
455253,
},
["Set Self to Deathwarder Phase"] = {
207287,
},
["追擊瞪視"] = {
207293,
},
["摧毀神兵武器：血魄死亡騎士"] = {
207303,
},
["摧毀神兵武器：冰霜死亡騎士"] = {
207306,
},
["摧毀神兵武器：穢邪死亡騎士"] = {
207307,
},
["摧毀神兵武器：平衡德魯伊"] = {
207308,
},
["摧毀神兵武器：野性戰鬥德魯伊"] = {
207309,
},
["摧毀神兵武器：守護者德魯伊"] = {
207310,
},
["Conversation: Saurfang"] = {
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
["淤泥噴射者"] = {
212027,
},
["摧毀神兵武器：猛禽之爪"] = {
207314,
231089,
},
["千魂折磨"] = {
207320,
},
["Tyrande and Elothir 1"] = {
207322,
},
["摧毀神兵武器：秘法法師"] = {
207329,
},
["摧毀神兵武器：火焰法師"] = {
207330,
},
["摧毀神兵武器：冰霜法師"] = {
207331,
},
["摧毀神兵武器：釀酒武僧"] = {
207332,
},
["摧毀神兵武器：織霧武僧"] = {
207334,
},
["摧毀神兵武器：御風武僧"] = {
207335,
},
["摧毀神兵武器：神聖聖騎士"] = {
207336,
},
["摧毀神兵武器：防護聖騎士"] = {
207337,
},
["摧毀神兵武器：戒律牧師"] = {
207338,
},
["摧毀神兵武器：神聖牧師"] = {
207339,
210423,
},
["摧毀神兵武器：暗影牧師"] = {
207340,
},
["賽佛路斯之靈"] = {
207341,
},
["奧達奇設計"] = {
207343,
391409,
},
["失竊的精華"] = {
1244626,
},
["霧中鬼魂"] = {
207351,
207524,
207527,
},
["磨利的戰刃"] = {
207352,
},
["潮母之撫"] = {
207354,
209950,
},
["危機意識"] = {
207355,
208416,
1267220,
},
["清淨水流"] = {
207356,
},
["浪潮之池"] = {
207358,
},
["女王敕令"] = {
207360,
302161,
302266,
302267,
},
["摧毀神兵武器：墮落王子之刃"] = {
207361,
},
["摧毀神兵武器：遭譴者之顎"] = {
207363,
},
["浪潮之力"] = {
207364,
209843,
},
["摧毀神兵武器：費羅米隆"] = {
207365,
},
["Teleport Violet Citadel Spire Up - Broken Isles"] = {
207368,
},
["摧毀神兵武器：蒼天之拳"] = {
207369,
},
["Teleport Violet Citadel Spire Down - Broken Isles"] = {
207370,
},
["Boost 2.0 [Rogue|Assn] - Advanced Combat A - Watcher"] = {
207372,
},
["魔化天空"] = {
207373,
225515,
},
["摧毀神兵武器：天啟"] = {
207377,
},
["摧毀神兵武器：逆風收割者"] = {
207378,
},
["摧毀神兵武器：伊露恩之鐮"] = {
207379,
},
["豐足"] = {
207383,
1220518,
1248190,
1251294,
},
["春暖花開"] = {
207385,
},
["痛苦使者"] = {
351931,
358270,
},
["摧毀神兵武器：刺殺盜賊"] = {
207388,
},
["摧毀神兵武器：敏銳盜賊"] = {
207389,
},
["摧毀神兵武器：元素薩滿"] = {
207390,
},
["摧毀神兵武器：增強薩滿"] = {
207391,
},
["摧毀神兵武器：恢復薩滿"] = {
207392,
},
["摧毀神兵武器：痛苦術士"] = {
207393,
},
["摧毀神兵武器：惡魔學識術士"] = {
207394,
},
["摧毀神兵武器：毀滅術士"] = {
207395,
},
["摧毀神兵武器：武器戰士"] = {
207396,
},
["摧毀神兵武器：狂怒戰士"] = {
207397,
},
["摧毀神兵武器：防護戰士"] = {
207398,
},
["先祖活力"] = {
207401,
},
["克達納茲的法術石"] = {
207402,
223622,
223768,
},
["Withered Guardian Aura Timer"] = {
207403,
},
["摧毀所有神兵"] = {
207405,
},
["靈魂屠夫"] = {
216218,
},
["扎卡茲階段2控制器"] = {
207414,
},
["夢魘印記"] = {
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
["薩瓦里克代表作"] = {
207472,
},
["被迷惑的凋萎者"] = {
207429,
},
["能量100%"] = {
207430,
285891,
},
["裝備腐化的格哈尼爾"] = {
207431,
},
["製造腐化的格哈尼爾備用品"] = {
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
["阿格拉瑪的步伐"] = {
226974,
1221408,
},
["Credit - Breach Absorbed"] = {
207449,
211693,
},
["神聖裂隙"] = {
207452,
},
["造型消散"] = {
207454,
},
["生成夢魘種子"] = {
207455,
},
["河彎靈魂之旅"] = {
207457,
},
["Hunting Wager"] = {
207461,
207473,
},
["神聖憤怒大幅填滿"] = {
207477,
},
["生命力剩餘35%"] = {
207479,
},
["於生命力剩餘35%時觸發"] = {
207480,
},
["從靈魂之旅中傳送"] = {
207483,
},
["Cancel Bear Form"] = {
207484,
},
["取消放棄光環"] = {
207485,
225350,
},
["Hunting Challenge Complete"] = {
207489,
},
["匯聚的虛無"] = {
207492,
244817,
244823,
244828,
244859,
244861,
},
["驅散能量"] = {
207493,
400852,
400853,
},
["Credit - Energy Expelled"] = {
207494,
},
["超載匯聚的虛無"] = {
207496,
},
["進入砲台"] = {
207497,
},
["魚叉衝擊"] = {
207499,
207504,
455431,
1253047,
1293624,
1293638,
1293640,
1293643,
1293647,
},
["魔能擴散水晶爆炸"] = {
207508,
},
["收拾"] = {
207513,
207531,
},
["於生命力剩餘65%時觸發"] = {
207515,
},
["生命力剩餘65%"] = {
207517,
},
["於生命力剩餘90%時觸發"] = {
207518,
},
["生命力剩餘90%"] = {
207519,
},
["無盡憎恨"] = {
207528,
213479,
213480,
},
["Credit - Any Needle Destroyed"] = {
207529,
},
["PH - Penance Mana Cost Reduction"] = {
207538,
},
["光線"] = {
207544,
337710,
},
["忍受痛苦"] = {
207549,
},
["傳送 - 奧核寶庫"] = {
207551,
207901,
208013,
211719,
},
["圖騰復甦"] = {
255234,
},
["格哈尼爾"] = {
207561,
207562,
207563,
},
["尖嘯峭壁"] = {
207571,
207572,
},
["搜索遺體"] = {
207577,
207590,
},
["始祖之樹的召喚"] = {
207582,
},
["提高神兵知識"] = {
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
["製造妖術神像"] = {
207596,
},
["更新玩家區域光環"] = {
207597,
},
["灰燼使者之光"] = {
207604,
},
["Kill Credit: \"Apex Predator\""] = {
207605,
},
["黃金華爾琪之賜"] = {
378279,
},
["Todd Borden Tribute - Spell Visual"] = {
207632,
},
["從夢中甦醒"] = {
207634,
},
["從夢境中甦醒"] = {
207636,
207814,
},
["召喚凶狠的幼獸"] = {
207638,
},
["Summon Tak-Tak's Kite（TO Jade Forest 1）"] = {
207641,
},
["Summon Tak-Tak's Kite（TO Jade Forest 2）"] = {
207651,
},
["Summon Courier after Scenario"] = {
207653,
},
["夢魘之視"] = {
207663,
},
["符印專注"] = {
207666,
},
["龍巡者"] = {
207670,
207671,
},
["守護者的風采"] = {
207672,
},
["能量追蹤者"] = {
207677,
},
["前往海潮王座"] = {
207683,
},
["兵營"] = {
207688,
218416,
227295,
282317,
285158,
},
["消逝"] = {
207689,
1265530,
1286858,
},
["召喚厄索爾"] = {
207691,
},
["共生攻擊"] = {
207694,
},
["晦暗"] = {
207702,
},
["消去朦朧"] = {
207703,
},
["疾速魔"] = {
207704,
},
["生成狼群"] = {
207708,
},
["ChannelCastDirected"] = {
207710,
},
["提高物品等級"] = {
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
["取消召喚"] = {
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
455030,
470536,
1215860,
1225124,
1226346,
1269362,
1282646,
1288456,
},
["旅人的背包"] = {
207725,
},
["Kill Credit: Kira Iresoul"] = {
207726,
209987,
},
["敬酒儀式"] = {
207733,
},
["Cosmetic - Combat Attack 2HL - With Impact"] = {
207735,
},
["暗影決鬥"] = {
207736,
207756,
210558,
},
["晦暗末日"] = {
207737,
},
["烈焰活焚"] = {
207760,
},
["Event - Azuregos Freed"] = {
207746,
},
["Ping Storm Drake"] = {
207749,
207751,
},
["Event - Azuregos Healed"] = {
207750,
},
["艾索雷苟斯變形"] = {
207752,
207763,
207897,
},
["召喚艾索雷苟斯"] = {
207754,
207755,
207838,
211724,
211725,
},
["Conversation - Azuregos Greeting"] = {
207758,
},
["血石控制"] = {
207761,
209985,
},
["灰選者的釋放"] = {
207774,
207828,
},
["藤枝之怒"] = {
207776,
},
["湧泉治療"] = {
462486,
462488,
1252978,
},
["先亞怒火"] = {
207780,
},
["風之儀式"] = {
268195,
274440,
297981,
298006,
},
["Conversation - Azuregos Trapped"] = {
207782,
207783,
207784,
207785,
207786,
},
["Conversation - Azuregos Freed"] = {
207787,
207788,
207789,
207790,
211721,
211726,
},
["Ping Azuregos - Run to Librarium"] = {
207793,
208029,
},
["召喚『噬魂者』艾萊莉"] = {
207795,
},
["召喚試煉對手"] = {
207796,
207823,
207829,
},
["Event - Energy Boss Pre-Spawn"] = {
207797,
},
["Event - Energy Boss Spawn"] = {
207798,
},
["神性審判生成"] = {
207799,
},
["被黑暗控制"] = {
207801,
},
["通知哨站"] = {
207806,
},
["Trigger at Health 40"] = {
207808,
},
["React - Health Over 40"] = {
207809,
},
["莊嚴之夜藥劑"] = {
207815,
208182,
210385,
},
["Pistol Aura"] = {
207817,
},
["Boost 2.0 - Temp - Damage Compensation"] = {
207822,
},
["Ping Azuregos - Run to Rift"] = {
207836,
},
["Conversation - Rift"] = {
207837,
211763,
},
["Event - Rift Reached"] = {
207839,
},
["Ping Azuregos - Post-Librarium RP"] = {
207840,
},
["卡顧山的雷鱗護手"] = {
207844,
},
["卡加斯的斷手"] = {
207845,
207846,
},
["內心的野獸"] = {
207852,
207854,
207855,
},
["第二道試煉"] = {
207858,
},
["拋棄"] = {
207860,
208172,
210060,
244753,
1280594,
1280599,
1280623,
1280653,
1280654,
},
["風暴光環"] = {
207864,
207869,
207875,
},
["震骨嚎叫"] = {
207865,
},
["颯風"] = {
207867,
},
["蠻野"] = {
207872,
},
["Adam's Hunter's Mark Aura Player Name"] = {
207874,
},
["PH - Blocks Generate Rage"] = {
207877,
},
["PH - Blocks Generate Rage - Energize"] = {
207878,
},
["取得容器"] = {
207882,
208364,
},
["亡魂變形"] = {
207884,
},
["伊魯納克與莫奇相會"] = {
207894,
},
["Ping Azuregos - Nexus Portal RP"] = {
207896,
},
["Create Shipment - Troop - Monk - Niuzao - Ox Initiate"] = {
207899,
},
["打造部隊 - 怒兆學徒 - 玄牛學徒"] = {
207900,
},
["召喚防守目標"] = {
207902,
},
["破冰熔岩爆發"] = {
207904,
},
["莉雅成為隊友"] = {
207905,
208528,
},
["強烈燃燒"] = {
215816,
},
["Aft Rope Beam Beam"] = {
207910,
},
["雲落演說"] = {
207911,
},
["生成彼列爾"] = {
207916,
},
["Ping Tyrande 7"] = {
207921,
},
["Fore Rope Beam Beam"] = {
207922,
},
["Summon Tak-Tak's Kite（TO Wandering Isle 1）"] = {
207924,
},
["Summon Tak-Tak's Kite（TO Wandering Isle 2）"] = {
207928,
},
["小鬼傳遞情勢"] = {
207929,
},
["Spellbar Aura: Metal Bar"] = {
207931,
},
["Boost 2.0 [Rogue|Assn] - Advanced Combat B - Watcher"] = {
207933,
},
["倒出熔渣"] = {
207934,
},
["Spellbar Aura: Molten Slag"] = {
207935,
},
["Spellbar Aura: Mold"] = {
207936,
},
["厄索爾"] = {
207937,
},
["聖光之怒預設"] = {
207945,
},
["控制中"] = {
207949,
211759,
251387,
251566,
255574,
321675,
442390,
},
["莎珂蕾希的黑暗打擊"] = {
386986,
},
["Kill Credit: The Grey One"] = {
207962,
},
["憤怒火花"] = {
207966,
},
["集中怒氣"] = {
207982,
},
["Criteria: Barracks #1"] = {
207989,
},
["Cancel Aura: Barracks #1"] = {
207990,
},
["Mayla Highmountain is Near"] = {
207992,
},
["聖光之怒受到控制"] = {
207993,
207996,
},
["扭曲虛空之焰"] = {
207995,
},
["冰結之鏈"] = {
207997,
208003,
232730,
},
["扭曲虛空之寒"] = {
207998,
},
["扭曲虛空之雷"] = {
207999,
},
["開始試煉"] = {
208000,
228814,
},
["一軀之力"] = {
208002,
246978,
},
["Create Shipment - Troop - Monk - Xuen - Tiger Initiate"] = {
208016,
},
["打造部隊 - 雪怒學徒 - 白虎學徒"] = {
208017,
},
["Create Shipment - Troop - Monk - Chi-Ji - Crane Initiate"] = {
208018,
},
["打造部隊 - 赤吉學徒 - 紅鶴學徒"] = {
208019,
},
["Ping Tyrande 6.5"] = {
208020,
},
["Kill Credit: Ritssyn Flamescowl"] = {
208021,
},
["召喚梅拉"] = {
208022,
208023,
},
["召喚灰空"] = {
208024,
208025,
},
["虛空之縛"] = {
208026,
},
["賽弗斯的秘密"] = {
208052,
226262,
228005,
236763,
},
["召喚卡爾"] = {
208053,
},
["召喚動物"] = {
208062,
},
["召喚安格斯‧鐵拳"] = {
208063,
208417,
},
["摧毀神兵武器：聖光之怒"] = {
208067,
},
["Cancel Summon Bear"] = {
208070,
208074,
208077,
},
["召喚大鵬"] = {
208073,
},
["召喚獵豹"] = {
208076,
329850,
329851,
329885,
329888,
423802,
},
["寄生影魔"] = {
208079,
210425,
221087,
221089,
},
["召喚席拉蕾‧影心"] = {
208084,
},
["Credit - Portal Taken"] = {
208087,
},
["Kill Credit: Shinfel Blightsworn"] = {
208092,
},
["愛德麗與伊魯納克談話"] = {
208096,
},
["Enter Combat Conversation"] = {
208104,
243034,
},
["Near Start Conversation"] = {
208105,
},
["Middle Conversation"] = {
208106,
},
["Near End Conversation"] = {
208107,
},
["Ysera Death Conversation"] = {
208108,
},
["Conversation - Nexus-Prince"] = {
208110,
208111,
208112,
208113,
},
["發火"] = {
208115,
},
["壓碎"] = {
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
289132,
299041,
299308,
1239360,
},
["非常火大"] = {
208117,
},
["你只是讓事情更糟！"] = {
208122,
},
["取消追蹤光環"] = {
208124,
228351,
232891,
241335,
},
["Shared Legion Invasion Complete/Abandon Spell"] = {
208129,
},
["召喚衰減水晶"] = {
208136,
},
["Shared Legion Invasion Complete/Abandon Spell 2"] = {
208138,
},
["白骨打擊"] = {
208139,
},
["點火"] = {
208143,
256927,
256931,
256932,
256963,
256978,
257076,
443594,
1275548,
},
["開始"] = {
208144,
211066,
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
1217943,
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
["試煉開始"] = {
208145,
228476,
},
["靈魂之旅淡入"] = {
208150,
},
["取消第一道試煉的追蹤光環"] = {
208152,
},
["Kill Credit: Ernest Carlisle"] = {
208153,
},
["戰爭塗裝"] = {
208154,
},
["Cancel Summon Attenuating Crystal"] = {
208155,
},
["傳送至台地"] = {
208156,
},
["靈魂之旅迷霧"] = {
208160,
},
["復生者，永恆君王束腰"] = {
224166,
},
["傳送至天之墳塚"] = {
208162,
},
["風暴蜜酒"] = {
208169,
208187,
218569,
218574,
233192,
},
["釋放容器"] = {
208164,
},
["凋萎靈魂"] = {
1253842,
1293781,
},
["解除束縛"] = {
208171,
},
["套繩"] = {
208176,
247028,
248882,
250704,
252051,
254942,
254949,
254950,
254951,
254954,
254955,
255794,
259499,
285021,
285029,
285031,
301627,
301633,
421490,
421492,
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
["黑暗存在"] = {
208186,
216264,
},
["TEMPLATE - Hearth Return Tech"] = {
208188,
},
["霰彈火槍"] = {
208193,
},
["孤獨怒火"] = {
208194,
208201,
208203,
208211,
},
["繫住的山羊"] = {
208198,
},
["移除繩索"] = {
208204,
},
["靈貓突襲"] = {
226014,
},
["Save Hiro Event"] = {
208212,
208233,
208234,
208235,
208236,
},
["諾甘農的遠見"] = {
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
["史蓋瑟克的堅定"] = {
208218,
},
["阿曼蘇爾的智慧"] = {
208221,
214062,
},
["刀劍斬擊"] = {
208222,
208223,
224807,
257616,
294741,
1233918,
},
["火槍彈幕"] = {
208226,
208227,
},
["對話：提供藥劑"] = {
208231,
},
["召喚鷹雄：召喚"] = {
208238,
},
["召喚鷹雄"] = {
208239,
208421,
},
["Kanthor Talking Head"] = {
208249,
},
["靈體形態"] = {
208258,
236067,
},
["Arcane Power Conduit"] = {
208274,
},
["夢魘形態"] = {
208288,
208289,
},
["夢魘之塵"] = {
208290,
},
["鏡像負面體"] = {
208293,
},
["鏡像負面體騎乘"] = {
208296,
208297,
},
["Death Aura: Rescue Site #1"] = {
208298,
},
["奧達奇戰刃"] = {
208299,
208300,
208301,
208302,
208325,
},
["Possessed Murloc Conversation"] = {
208309,
},
["Barrens - Portal #1"] = {
208313,
208314,
},
["托瑞納爾的防禦"] = {
208323,
},
["取回戒指"] = {
208327,
},
["受到心靈控制"] = {
208330,
},
["加入毒藥"] = {
208331,
208333,
},
["汲取中…"] = {
208334,
208335,
234072,
234073,
},
["聯盟英雄"] = {
208359,
},
["安置炸藥"] = {
208365,
208366,
219666,
1264533,
1264627,
},
["超載中"] = {
208367,
208368,
283390,
293932,
328685,
328719,
412253,
1242835,
1270573,
},
["虛無回音"] = {
208369,
208413,
215669,
215875,
215879,
215918,
216295,
1239409,
},
["Stage 3 Intro Conversation"] = {
208377,
224967,
},
["End of Stage Conversation"] = {
208379,
224951,
},
["不撓意志"] = {
208380,
300573,
300575,
300576,
300577,
308443,
312927,
312928,
323775,
324650,
324928,
},
["於生命力剩餘49%時觸發"] = {
208381,
},
["冥闇黑暗"] = {
208392,
250243,
},
["召喚莉莉‧風暴烈酒"] = {
208397,
},
["瓦麗拉的意志"] = {
208403,
},
["暴躁的影冰"] = {
208406,
},
["箭頭"] = {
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
["召喚席拉蕾"] = {
208419,
},
["圓盤坐騎效果"] = {
208423,
},
["夢魘罩氅"] = {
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
["腐化：墜入瘋狂"] = {
208431,
},
["暗影薩特之行"] = {
208440,
224914,
},
["Val'sharah - Tyrande's Choice Scene - JSB"] = {
208444,
},
["暗影塑像"] = {
208462,
},
["亡域痛擊"] = {
208470,
},
["引起猜疑"] = {
208478,
248709,
254335,
276677,
307006,
333669,
351415,
442045,
},
["召喚議會"] = {
208479,
},
["The Necrodark - Wrap Up"] = {
208487,
},
["部落英雄"] = {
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
["克羅索斯現身"] = {
208495,
},
["Power in a Vessel - Convesration Trigger"] = {
208497,
},
["Earthquake Camera Shake 3s"] = {
208509,
223751,
},
["靈魂結晶"] = {
208510,
},
["軍團再會"] = {
208511,
},
["Stage 4 Krosus Conversation"] = {
208512,
},
["Broken Shore Complete"] = {
208513,
208516,
},
["Generic - Register with Target as Health Listener"] = {
208518,
},
["Generic - Unregister with Target as Health Listener"] = {
208519,
},
["召喚莉雅"] = {
208521,
},
["取消莉雅光環"] = {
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
["猛衝保衛者"] = {
208534,
},
["翡翠步行"] = {
208538,
},
["Hemet Nesingwary - No Pants"] = {
208543,
},
["Bubble FX"] = {
208553,
},
["Ping Tyrande 1（Horde）"] = {
208555,
},
["Ping Tyrande 2（Horde）"] = {
208556,
},
["Ping Tyrande 3（Horde）"] = {
208557,
},
["Ping Tyrande 4（Horde）"] = {
208558,
},
["Summon Elevator Vehicle"] = {
208560,
},
["Ping Tyrande 5（horde）"] = {
208563,
},
["Ping Tyrande 6.5（Horde）"] = {
208564,
},
["離開升降梯"] = {
208565,
272524,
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
["死敵"] = {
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
["Elevator Camera"] = {
208580,
},
["進食中…"] = {
208584,
208585,
},
["扭曲力量"] = {
352047,
352049,
363241,
},
["Ursoc's Lair: Reached Ursoc Conversation"] = {
208623,
},
["沉睡之息"] = {
208627,
},
["沉睡煙霧"] = {
208629,
},
["召喚船隻"] = {
208631,
262443,
270682,
271790,
287708,
},
["稀有生成字綴選擇器"] = {
208636,
},
["卡雷克的水晶替代品"] = {
208638,
},
["飛鷹哨兵"] = {
208643,
},
["_JKL - Absorb Proc Test"] = {
208644,
},
["飛鷹驅逐"] = {
208649,
},
["因飛行而頭昏眼花"] = {
208651,
},
["凶暴野獸：獵鷹"] = {
208652,
208679,
208819,
240698,
},
["召喚旁白"] = {
208676,
215170,
},
["Test Grip"] = {
208680,
},
["學習鬥士勳章"] = {
208682,
},
["鬥士勳章"] = {
208683,
},
["破裂咆哮"] = {
208685,
},
["公式列表：披風附魔"] = {
208686,
},
["Dungeon Intro Convo"] = {
208687,
240707,
},
["Boss 03 Defeated Convo"] = {
208691,
},
["驚懼領主的詐欺"] = {
208693,
228224,
},
["Nightmare Spawn Cosmetics"] = {
208694,
},
["配方：地脈震盪者"] = {
208698,
},
["召喚林精與樹人"] = {
208700,
},
["離開船"] = {
208702,
208703,
258828,
259019,
},
["Moonbeam State World（3x）"] = {
208704,
},
["蜜露恩隊伍成員"] = {
208708,
},
["Doomhammer Off-hand Appearance Aura"] = {
208715,
},
["看守者隊伍成員"] = {
208716,
},
["末日錘副手啟動"] = {
208717,
},
["公式列表：戒指附魔"] = {
208718,
},
["大崩裂的回音"] = {
336217,
384087,
384088,
},
["碾碎痛擊"] = {
208724,
},
["痛苦觸鬚"] = {
208727,
},
["末日錘副手消散"] = {
208729,
},
["Custom AI"] = {
208740,
211407,
211492,
},
["腐化：暗影魄力"] = {
208748,
208860,
},
["Ping Player Health"] = {
208752,
208753,
},
["槌擊者"] = {
208762,
},
["Update Phase Shift and Despawn Summons（Demon Creator）"] = {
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
["麋鹿守護者光環"] = {
208781,
},
["寇爾提拉的新生意志"] = {
208783,
},
["厄伐尼莫，醜惡之戒"] = {
208800,
},
["附魔的派對面具"] = {
208791,
},
["Destroy Artifact: Claws of Ursoc"] = {
208792,
},
["When Dreams Become Nightmares - Abandon"] = {
208797,
208798,
208799,
},
["靈魂腐敗"] = {
470218,
},
["符石"] = {
208811,
268500,
277867,
},
["啟動符石"] = {
208815,
208816,
216204,
},
["臨時鞍具"] = {
208817,
208820,
},
["Quest Credit for Speaking to Tyrande at Shala'nir"] = {
208818,
},
["史崔坦的瘋狂"] = {
208822,
},
["巨人之怒"] = {
208828,
},
["獄卒"] = {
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
["公式：軍團剝皮"] = {
208836,
},
["老普林尼的帝國佳釀"] = {
208840,
383700,
383701,
},
["流洩猛擊"] = {
333939,
},
["夜之球"] = {
208862,
},
["Apply Phase"] = {
208864,
283273,
283533,
284299,
284461,
290887,
293978,
293979,
293981,
336454,
342365,
356700,
},
["辛多雷惡念"] = {
208871,
242690,
},
["強化感官"] = {
208874,
},
["符文束縛"] = {
208876,
350212,
350213,
},
["明察秋毫"] = {
387035,
},
["暗影獵手的恢復"] = {
208888,
},
["Kill Credit: Crossroads Portal #3"] = {
208894,
},
["曦風的附魔"] = {
208896,
},
["埃林布萊茲的附魔"] = {
208897,
},
["德蕾安娜的附魔"] = {
208898,
},
["豎琴"] = {
208900,
},
["重生之怒"] = {
208909,
},
["弧光連結"] = {
208910,
208915,
208924,
208930,
209023,
},
["哨兵視域"] = {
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
["挑戰者的儀式"] = {
208934,
},
["夜井"] = {
208936,
},
["浴火誕生"] = {
208938,
},
["星術師天體盒1"] = {
208952,
},
["星術師天體盒2"] = {
208955,
},
["Boost 2.0 [All] - Begin Scenario"] = {
208956,
},
["星術師天體盒3"] = {
208957,
},
["顯形烈焰"] = {
208958,
208959,
208960,
208961,
208962,
},
["顯形暴風雪"] = {
208965,
208966,
208967,
208968,
208969,
},
["交出"] = {
208973,
208974,
227067,
},
["強化餘燼"] = {
208978,
208979,
211111,
},
["夏達希爾根部"] = {
208980,
},
["夏達希爾養分"] = {
208981,
},
["召喚瓦麗拉"] = {
209003,
},
["Conversation 1: Mayruna"] = {
209004,
},
["公式列表：進階披風附魔"] = {
209009,
},
["Kill Credit: Crossroads Portal #4"] = {
209010,
},
["公式列表：附魔夥伴"] = {
209012,
},
["公式列表：進階戒指附魔"] = {
209015,
},
["鎮壓猛襲"] = {
355637,
355638,
},
["恐懼束縛"] = {
209032,
210449,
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
["梟羽幼獸周邊（生成）"] = {
209048,
},
["Kill Credit: Crossroads Portal #5"] = {
209049,
},
["[DND] Start"] = {
209050,
},
["扭曲的傳送門"] = {
209056,
209065,
},
["艾維娜的詠嘆"] = {
209057,
},
["你不該在這裡"] = {
209059,
281719,
},
["召喚瓦爾祖"] = {
209060,
209830,
},
["PH - Marked Shot Always Hits Current Target"] = {
209061,
},
["海加爾之風"] = {
209062,
209430,
},
["艾維娜閒聊"] = {
209064,
227139,
},
["傳送至影血城塞"] = {
209066,
},
["夢魘罩氅可容許中斷"] = {
209079,
},
["Kill Credit: Crossroads Portal #6"] = {
209081,
},
["秘法干擾"] = {
463547,
},
["Ping Echeyakee"] = {
209096,
},
["Kill Credit: Rescue Echeyakee"] = {
209100,
},
["Trigger Test"] = {
209108,
},
["夢魘裂片"] = {
209115,
},
["Kill Credit: Rescue Regthar Deathgate"] = {
209119,
},
["驚懼領主"] = {
209142,
209148,
364120,
364123,
},
["喪失勇氣"] = {
209128,
456865,
457018,
},
["地獄之門"] = {
209129,
211325,
211326,
},
["Comet Test"] = {
209131,
},
["浪潮效果"] = {
209132,
},
["Summon Wave（Center）"] = {
209133,
},
["Cosmetic - Layline A"] = {
209137,
},
["噗浪"] = {
209138,
},
["彗星"] = {
209141,
},
["滅寂猛攻"] = {
209149,
},
["伊利達瑞陣地：捷斯傳送到惡魔結界"] = {
209151,
},
["Summon Wave（Left）"] = {
209155,
},
["Summon Wave（Right）"] = {
209156,
},
["Scene: Enter Smolderon Throne"] = {
209159,
},
["蛟龍氣息"] = {
209162,
},
["時光遲緩"] = {
209165,
240479,
306431,
361427,
},
["時光加快"] = {
209166,
},
["看守者的反擊"] = {
209173,
211984,
},
["派對天頂裝束"] = {
209175,
},
["Kill Credit: Crossroads Portal #7"] = {
209176,
},
["石柱噴濺"] = {
209184,
},
["Kill Credit: Rescue Tinkerer Sniggles"] = {
209185,
},
["魔化詛咒傷口"] = {
209190,
},
["Flag Daily Cooldown Tracking Quest"] = {
209197,
},
["派對蛾裝束"] = {
209213,
},
["派對角斑馬裝束"] = {
209214,
},
["退燒"] = {
209215,
211353,
221988,
},
["真理堡壘"] = {
209216,
},
["嚴厲審判"] = {
209217,
},
["烈焰奉獻"] = {
209218,
379022,
},
["無懼防衛者"] = {
209220,
270531,
270532,
},
["PH Dodging An Attack Generates Energy"] = {
209221,
209222,
},
["驅散暗影"] = {
209223,
},
["真理決心"] = {
209224,
278076,
},
["信念之甲"] = {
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
["正義十字軍"] = {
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
["布林道爾的鐐銬"] = {
209232,
},
["鐵錘正義"] = {
209229,
},
["達拉然內部蟲洞"] = {
209230,
},
["走出陰影"] = {
209240,
},
["滅時光束"] = {
423746,
423771,
},
["Kill Credit: Defend Gold Road Tower"] = {
209243,
},
["浴火光環"] = {
209250,
},
["Kill Credit: Rescue Erk"] = {
209253,
},
["角杯掩護"] = {
391370,
},
["魔能失控"] = {
209261,
},
["符印加速"] = {
209281,
},
["剛正犧牲"] = {
209285,
384820,
},
["Dungeon Workers Intro Rope"] = {
209286,
},
["先知諾柏多"] = {
209289,
},
["時間迴響"] = {
209292,
281328,
},
["派對鳳凰裝束"] = {
209303,
},
["冰層"] = {
209304,
},
["End Conversation"] = {
209310,
279115,
279117,
},
["Wave Event Intro Conversation"] = {
209312,
},
["Dungeon Workers Break Rope"] = {
209313,
209314,
},
["虛無吞噬"] = {
243212,
250790,
339971,
1227351,
1236610,
},
["痛楚真相"] = {
209332,
209341,
},
["Boost 2.0 [Paladin|Ret] - Advanced Combat B - Watcher"] = {
209335,
},
["Boost 2.0 [Paladin|Ret] - Advanced Combat A - Watcher"] = {
209337,
},
["Fel Orb Cosmetic"] = {
209344,
},
["魔化火球引導"] = {
209346,
},
["Worker Intro Convo"] = {
209347,
},
["擊殺獎勵：保衛棘齒城"] = {
209348,
},
["Boost 2.0 [Paladin+Priest] - Watch for Shield"] = {
209352,
},
["Boost 2.0 [Paladin+Priest] - On Shield"] = {
209353,
},
["一大片藍色光環與風怒基底"] = {
209355,
226903,
},
["簡介片段觸發器"] = {
209363,
},
["呼喚華爾琪"] = {
209375,
417303,
417333,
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
["踉蹌攻擊"] = {
209370,
356234,
},
["Kill Credit: Rescue Wenikee Boltbucket"] = {
209373,
},
["Boss 01 Intro Convo"] = {
209374,
},
["自律信念"] = {
209376,
},
["暗影鬼魅視覺效果"] = {
209381,
211179,
213677,
226366,
231201,
250638,
251383,
259678,
312531,
312534,
},
["秩序壁壘"] = {
209389,
},
["Boss 01 Intro Ularogg Cast"] = {
209390,
},
["擊殺獎勵：十字路口傳送門 #8"] = {
209391,
},
["束縛符印"] = {
209393,
319743,
327409,
},
["Boss 01 Intro Emerge"] = {
209394,
},
["Ping Yowlon - Pushing the Boundaries"] = {
209401,
},
["擊殺獎勵：保衛鑽油塔"] = {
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
["希娃女妖引導"] = {
209419,
},
["綠皮的浸濕手銬"] = {
209423,
},
["希娃女妖引導飛彈"] = {
209421,
},
["召喚銀牙"] = {
209422,
},
["Dummy Ping Solendra and Mythandros"] = {
209424,
},
["製造研缽和搗杵"] = {
209425,
},
["鬼船出航"] = {
209428,
},
["火焰之手"] = {
209435,
},
["血腥颶風"] = {
209436,
},
["煙火發射器動態開關"] = {
209437,
},
["秘法之手"] = {
209438,
},
["血滴"] = {
209439,
209440,
209446,
},
["文字冷卻時間"] = {
209442,
},
["夢魘注入"] = {
209443,
209444,
},
["魔化火焰引導"] = {
209448,
},
["奪頭"] = {
209449,
260065,
},
["凱爾薩斯的終極能力"] = {
209455,
},
["dummy string ID"] = {
209458,
},
["無盡之怒"] = {
209459,
278130,
278134,
},
["Worker Regrets Dropping Rope"] = {
209461,
},
["以一擋百"] = {
209462,
429637,
450988,
},
["生成觸手"] = {
209464,
},
["易變的鮮血"] = {
209466,
},
["不穩定的魔眼"] = {
209491,
},
["提爾執法者"] = {
209474,
378285,
},
["水之貴賓室"] = {
209479,
},
["索拉丁之力"] = {
209480,
},
["華爾拉亞魚叉"] = {
209482,
209488,
},
["戰術先鋒"] = {
209483,
209484,
327832,
328334,
330961,
346528,
},
["強化古爾丹之眼"] = {
211107,
},
["暴露破綻"] = {
209494,
383162,
},
["Worm Eating Corpse"] = {
209513,
},
["Navarogg Blocks Passage"] = {
209517,
},
["燈籠"] = {
209519,
},
["古式織霧"] = {
209520,
233502,
},
["[DNT] Cup Throw Missile"] = {
209521,
},
["[DNT] Cup Throw Summon"] = {
209522,
},
["正在發送信號…"] = {
209523,
209524,
258830,
258831,
},
["生命判決"] = {
209526,
},
["混戰"] = {
209527,
},
["泰坦之光"] = {
209528,
209539,
378405,
},
["召喚魔腐血液"] = {
209529,
},
["Lookout Callout Convo"] = {
209531,
},
["Market Intro Convo"] = {
209536,
},
["信號船"] = {
209537,
},
["耐心"] = {
209538,
},
["扎卡茲之觸"] = {
209541,
},
["Boost 2.0 [Hunter|Beast] - Advanced Combat A - Watcher"] = {
209542,
},
["Boost 2.0 [Hunter|Beast] - Advanced Combat B - Watcher"] = {
209543,
},
["強化獻祭"] = {
387093,
},
["首位君王的意志"] = {
209548,
209553,
},
["首領死亡對話"] = {
209552,
},
["戰鬥專注"] = {
209554,
},
["觸發波羅斯"] = {
209555,
},
["對話：格里安‧斯托曼"] = {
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
["防禦手段"] = {
209559,
},
["灌注祝福"] = {
209883,
},
["惡魔鋼鐙索"] = {
233043,
},
["扎卡茲的腐化之血"] = {
209566,
209567,
},
["製造塔胡之石"] = {
209570,
},
["虛無順劈斬"] = {
209573,
1280928,
},
["Emote To Player Failure"] = {
209575,
227053,
},
["使用 - 正確的墳墓"] = {
209576,
},
["破戰制霸"] = {
262161,
404529,
405698,
1223103,
1223108,
1223110,
},
["斯托姆卡領域"] = {
209579,
209732,
},
["Debug Speed Boost"] = {
209581,
},
["Worm Approach Convo"] = {
209582,
},
["聚禪茶"] = {
209584,
468430,
},
["擊殺獎勵：「高級珠寶：上好的迷人之物」"] = {
209585,
},
["惡魔領主"] = {
209600,
209601,
212292,
},
["奔騰劍擊"] = {
209602,
209613,
209667,
211335,
211337,
},
["風之影像"] = {
209614,
},
["護甲碎裂"] = {
209619,
346986,
374642,
},
["夢魘錯亂"] = {
209622,
},
["Boss 03 Intro Mystic Cast"] = {
209625,
},
["艾可莉現身"] = {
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
["勁風刺擊"] = {
209628,
209630,
209671,
209675,
210534,
},
["Boss 03 Intro Convo"] = {
209629,
},
["前往達拉然"] = {
209633,
209634,
},
["審判官"] = {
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
["Summon Orik 1"] = {
209652,
},
["Summon Orik 2"] = {
209653,
},
["Summon Orik 3"] = {
209654,
},
["Summon Tahu 1"] = {
209655,
},
["Summon Tahu 2"] = {
209656,
},
["Summon Tahu 3"] = {
209657,
},
["大量研磨紫地根草"] = {
209658,
},
["大量研磨幻夢草"] = {
209659,
},
["大量研磨狐花"] = {
209660,
},
["大量研磨鬼燈果"] = {
209661,
},
["大量研磨星輝玫瑰"] = {
209662,
},
["Summon Gorvold 1"] = {
209663,
},
["大量研磨魔草"] = {
209664,
},
["Summon Gorvold 2"] = {
209665,
},
["Summon Gorvold 3"] = {
209666,
},
["我是薩拉達爾，海潮權杖"] = {
209668,
},
["Mending the Filter - Take Draughts and Cloth"] = {
209669,
},
["擊殺獎勵：「高級珠寶：吹牛者的胸針」"] = {
209673,
},
["漩渦削擊"] = {
209676,
209678,
209741,
209742,
214985,
},
["Conversation - Ghost Vrykul Ritual"] = {
209680,
},
["Navarogg Jumps Down Hole"] = {
209682,
},
["薩拉達爾，海潮權杖"] = {
209685,
},
["Kill Credit: Galius Miremoore"] = {
209686,
},
["DH_Template_Basic"] = {
209688,
},
["利爪德魯伊"] = {
209690,
215200,
215202,
215203,
439460,
},
["彩色外骨骼"] = {
209691,
},
["暴怒！"] = {
209694,
209697,
210972,
263571,
1251429,
},
["逼迫認罪"] = {
209695,
},
["Boss 04 Intro Convo"] = {
209698,
},
["Boss 04 Defeated Convo"] = {
209702,
},
["維酷人鬼魂場景"] = {
209705,
},
["召喚夢魘松鼠"] = {
209724,
},
["Complete Scene - Vrykul Ghost Scene"] = {
209726,
},
["林地保護者"] = {
209730,
209731,
},
["召喚波羅斯"] = {
209737,
209845,
217789,
},
["Akaari Empowerment FX"] = {
209739,
},
["梟獸光環"] = {
209740,
},
["Portal Home Conversation"] = {
209743,
},
["魔典"] = {
209756,
211082,
431439,
},
["淨化中…"] = {
209765,
209767,
234079,
234080,
},
["破喉之咬"] = {
209782,
426591,
426593,
1309274,
},
["黃色炸藥"] = {
209793,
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
["Arcane Shield State（Pink）"] = {
209811,
},
["Ping Azuregos"] = {
209821,
},
["踐踏小蜘蛛"] = {
246449,
311575,
},
["秘法蛛網光束（首領）"] = {
209833,
},
["秘法蛛網光束（小兵）"] = {
209834,
},
["艾可莉的靈魂"] = {
209835,
209836,
209837,
212204,
},
["波羅斯抵達"] = {
209844,
},
["冰柱彈幕"] = {
209846,
210996,
},
["取消波羅斯"] = {
209850,
},
["亡域傷口"] = {
209858,
356520,
357610,
},
["火山煙流"] = {
209860,
209861,
371789,
},
["萬有引力"] = {
209863,
209864,
209865,
209866,
},
["Boss Emote"] = {
209873,
216346,
250485,
},
["礦坑推車水晶"] = {
209876,
},
["Doug Test - Teleport"] = {
209877,
},
["Custom AI - Player Aura"] = {
209878,
},
["製造卡德加的頭髮"] = {
209886,
},
["Serving Platter Male"] = {
209887,
216452,
},
["Entrance Run"] = {
209888,
},
["Abandon Quest - Prot Paladin"] = {
209890,
209891,
},
["Summon Active Vessel"] = {
209894,
},
["Force Cast Summon Vessel"] = {
209896,
},
["侍從面具"] = {
209898,
},
["侍從用淺盤女性"] = {
209901,
},
["狂熱者的犧牲"] = {
209902,
209906,
},
["鎖定格拉許"] = {
209903,
},
["消除夢魘"] = {
209909,
},
["岩漿震裂"] = {
209920,
209926,
209930,
216368,
},
["夢魘引導中"] = {
209925,
225565,
},
["水珠特效"] = {
209927,
},
["蔓延夢魘"] = {
209928,
210280,
},
["水珠"] = {
228975,
228977,
},
["夢魘之握"] = {
209941,
212240,
},
["將盟友移出水珠"] = {
209942,
},
["Scenario - Summon Orik 1"] = {
209943,
},
["召喚萊斯賓"] = {
209944,
},
["Scenario - Summon Orik 2"] = {
209945,
},
["Scenario - Summon Orik 3"] = {
209946,
},
["菈娜的挑戰"] = {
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
["召喚萊斯賓奴僕1"] = {
209955,
},
["召喚萊斯賓奴僕2"] = {
209956,
},
["旅行形態：雄鹿"] = {
209959,
},
["解救賽琳卓"] = {
209962,
},
["水晶之壁碰撞"] = {
209963,
209964,
},
["生成鮮血"] = {
209965,
209966,
},
["握住葡萄酒杯"] = {
209976,
},
["檢查瑪洛尼祭壇"] = {
209977,
},
["召喚布洛‧熊皮"] = {
209978,
210183,
212687,
},
["準備好的法力之塵"] = {
209988,
},
["真言術：贖"] = {
209990,
},
["離開電梯（取消場景）"] = {
209992,
},
["取消執行條"] = {
209996,
},
["叫醒"] = {
210000,
},
["坐在椅子上"] = {
210001,
210518,
271243,
279054,
},
["鋒銳尖刺"] = {
210003,
},
["General Trigger 46 to Hunter NPCs"] = {
210006,
},
["強化的地脈藥劑"] = {
210007,
},
["General Trigger 98 to Boss"] = {
210009,
},
["維持波羅斯"] = {
210010,
},
["啟用波羅斯"] = {
210011,
},
["從高處傳來救贖之音"] = {
210016,
},
["甦醒中"] = {
210035,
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
["強效保護祝福"] = {
210054,
210059,
},
["將自身設為沉睡夢魘階段"] = {
210058,
},
["NPCs Jumps Down Hole of Dungeon Intro"] = {
210061,
},
["取得新徽記"] = {
210062,
},
["玩家放行"] = {
210063,
212420,
},
["進入潛影之廳"] = {
210064,
212422,
},
["Manawraith Cosmetic Channel"] = {
210069,
},
["略過飛進傳送"] = {
210076,
},
["移除伊索德雷的徽印"] = {
210078,
},
["已召喚喬拉齊"] = {
210082,
},
["老奶奶的照明彈"] = {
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
["貨物"] = {
210106,
211129,
1256924,
1256925,
},
["Hidden No More: Taking Power 02"] = {
210107,
},
["General Trigger 16 to Allies"] = {
210111,
},
["追捕"] = {
210112,
210113,
},
["Emperor's Gift - Abandon"] = {
210114,
},
["Emperor's Gift - Abandon Teleport"] = {
210115,
},
["大量研磨伊瑟拉種子"] = {
210116,
},
["Shadowy Ghost Visual V2"] = {
210118,
},
["冰錐術假人"] = {
210120,
},
["查看中"] = {
210122,
301196,
310825,
315877,
318049,
},
["檢視線索2"] = {
210123,
},
["寒冰箭假人"] = {
210127,
},
["發光燈籠"] = {
210129,
211095,
},
["復生亡骸"] = {
210130,
210158,
228104,
234199,
323753,
323892,
328977,
346631,
1257729,
},
["踐踏衝鋒"] = {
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
["真理之盾"] = {
210133,
1268904,
},
["風之手"] = {
210140,
},
["薩維斯忍住淚水"] = {
210142,
},
["足跡：隱形。"] = {
210149,
},
["污穢毒液"] = {
210159,
210164,
217828,
224719,
},
["死亡掃擊"] = {
210152,
210153,
210155,
334107,
393054,
393055,
},
["足跡：看見光環"] = {
210163,
},
["製造路納斯特飲料"] = {
210169,
},
["Kill Credit: Choose a Sixth"] = {
210174,
210175,
},
["離開潛影之廳"] = {
210176,
212425,
},
["尖刺盾牌"] = {
210177,
213512,
277505,
},
["重組議會"] = {
210181,
},
["藍焰特技"] = {
210182,
},
["召喚菈娜‧巨蹄"] = {
210185,
210186,
},
["放棄選擇"] = {
210188,
},
["軍團之翼"] = {
210189,
},
["Voidform 4"] = {
210196,
},
["Voidform 3"] = {
210197,
},
["Voidform 2"] = {
210198,
},
["Voidform 1"] = {
210199,
},
["Insanity Level 1"] = {
210203,
},
["Insanity Level 2"] = {
210204,
},
["Infested Mind - Immunity Aura"] = {
210207,
},
["召喚守夜者"] = {
210208,
210209,
210210,
210211,
},
["Cosmetic - Tahu Spirit Channeling"] = {
210218,
},
["對話：雷特辛的演說"] = {
210221,
},
["加油"] = {
210224,
216474,
},
["General Trigger 15 to Allies"] = {
210225,
},
["滴毒尖牙"] = {
210229,
1280935,
},
["痛苦蛛網"] = {
210242,
210245,
210254,
215303,
218656,
},
["Conversation: Golarb's Speech"] = {
210244,
},
["抱住卡雅。"] = {
210246,
},
["取消所有追隨者"] = {
210247,
},
["停用信標"] = {
210253,
},
["停用"] = {
210257,
332145,
350270,
397498,
397723,
397891,
397895,
},
["General Trigger 20 to Allies"] = {
210259,
},
["秘法成長"] = {
210260,
},
["警鈴"] = {
210261,
441287,
441288,
444298,
},
["夢魘之死"] = {
210262,
},
["首領現身場景：防護聖騎士"] = {
210269,
},
["浸水的卷軸"] = {
210270,
},
["取消/完成場景 - 防護系聖騎士首領現身"] = {
210271,
},
["先祖守護"] = {
210272,
226021,
227115,
227116,
302664,
},
["鎖肢粉末"] = {
210381,
},
["夢魘之穹"] = {
210278,
},
["蜘蛛開始"] = {
210284,
},
["召喚夢魘恐獸"] = {
210289,
},
["夢魘刺藤"] = {
210311,
210312,
210316,
210331,
},
["蜘蛛變形"] = {
210292,
226055,
228523,
},
["飛鳥變形"] = {
210293,
226039,
228513,
},
["神恩術"] = {
210294,
210303,
460422,
1270916,
},
["Cycle Insanity"] = {
210297,
},
["Boost 2.0 [Hunter|Beast] - Set CD for BW for practice"] = {
210298,
},
["Voidform Base"] = {
210299,
},
["A Ring Unbroken - Abandon Teleport"] = {
210300,
},
["A Ring Unbroken - Abandon"] = {
210301,
},
["蔓延的刺藤"] = {
210302,
},
["背負傷者"] = {
210304,
},
["超強冰霜引導中"] = {
210306,
},
["暗翼形態"] = {
210308,
},
["變形消散"] = {
210309,
},
["Golden Ghost Visual V2"] = {
210310,
},
["暮光沉思"] = {
210313,
},
["已殺死海潮巨獸"] = {
210325,
},
["蛛網爬行者"] = {
210327,
224833,
},
["外貌破壞中"] = {
210329,
210330,
},
["野性變色龍雕紋"] = {
210333,
},
["恐懼荊棘"] = {
210340,
210601,
},
["配方：劈啪火焰雕紋"] = {
210344,
},
["召喚法力小貓"] = {
210348,
},
["追隨者：贊塔布拉"] = {
210349,
},
["追隨者：納拉雷克斯"] = {
210350,
},
["追隨者：布洛‧熊皮"] = {
210351,
},
["追隨者：賽琳卓‧林歌"] = {
210352,
},
["加入隊伍 - 捷斯"] = {
210353,
212211,
},
["追隨者：亮翼"] = {
210354,
},
["追隨者：蜜露恩"] = {
210355,
},
["追隨者：哈繆爾‧符文圖騰"] = {
210356,
},
["追隨者：雷姆洛斯"] = {
210357,
},
["回到達拉然"] = {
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
["隱形？"] = {
210365,
},
["飛鳥變形施放初始"] = {
210366,
},
["擒握小蜘蛛"] = {
210367,
},
["黎明前的黑暗"] = {
210378,
210391,
},
["聖光突襲"] = {
210379,
},
["恆增折磨"] = {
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
["跟我來，可愛的小傢伙"] = {
210389,
},
["召喚凋萎者俘虜"] = {
210392,
},
["召喚精靈龍"] = {
210393,
219201,
},
["下了毒的瓶子"] = {
210397,
},
["拔箭…"] = {
210402,
},
["薩蕾克希亞變身"] = {
210403,
},
["聖光回歸 - 放棄傳送"] = {
210419,
},
["召喚艾納利斯女性演員"] = {
210420,
},
["聖光回歸 - 放棄"] = {
210424,
},
["傳送：暮光王座"] = {
210431,
},
["召喚艾納利斯男性演員"] = {
210432,
},
["傳送：暮光深淵"] = {
210434,
},
["呼叫果斷的守夜者"] = {
210435,
},
["呼叫笨拙的守夜者"] = {
210436,
},
["Stop Gul'dan!: Crusher Dies 01"] = {
210439,
},
["穆倫‧地怒"] = {
210443,
},
["End of Phase 2"] = {
210457,
},
["阻止古爾丹！：奪取力量02"] = {
210461,
},
["秘法能量導體"] = {
210466,
},
["幫助捷斯"] = {
210468,
},
["啟動水晶"] = {
210469,
},
["治療10"] = {
210470,
},
["Objective 2 Complete"] = {
210474,
},
["Start Phase 3"] = {
210475,
},
["脫逃大師"] = {
210476,
},
["Join the Party - Boja"] = {
210481,
212214,
},
["烈火鍛鑄：伊姆婪斯死亡01"] = {
210483,
},
["烈火鍛鑄：奪取力量02"] = {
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
["惡魔之力"] = {
210508,
219153,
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
["召喚月之守衛俘虜"] = {
210513,
},
["啟動魔化物品"] = {
210514,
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
["可以舉杯"] = {
210531,
},
["鼓舞守夜者"] = {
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
["荒野之習"] = {
210552,
},
["熟練本能"] = {
210557,
},
["Create Shipment - Troop - Warlock - Acolyte - Black Harvest Initiate"] = {
210560,
},
["打造部隊 - 術士 A - 黑穫侍僧"] = {
210562,
},
["Create Shipment - Troop - Warlock - Imp - Imp"] = {
210565,
},
["打造部隊 - 小鬼 - 小鬼"] = {
210566,
},
["打造部隊 - 惡魔守衛"] = {
210567,
},
["Create Shipment - Troop - Warlock - Felguard Demons"] = {
210568,
239376,
},
["野性蠻力"] = {
210571,
},
["亞夏曼之力"] = {
210579,
210583,
},
["Ping for Anarys Female"] = {
210587,
},
["艾納利斯守護者光環"] = {
210596,
},
["春季大掃除"] = {
210598,
},
["Click Me Cosmetic"] = {
210599,
},
["提高警覺"] = {
210600,
},
["橫掃庭院"] = {
210605,
},
["法力飢渴"] = {
210615,
},
["毀滅夢魘"] = {
210617,
},
["翡翠之門"] = {
210625,
},
["錘尾重擊"] = {
210635,
},
["硬化根鬚"] = {
210638,
},
["瑪洛尼的演說"] = {
210647,
},
["風暴編織"] = {
210648,
},
["亞夏曼守護"] = {
210650,
210655,
213557,
214274,
},
["幻影痛擊"] = {
210676,
210686,
},
["鎖定隨機目標"] = {
210685,
210744,
210746,
},
["豔紫幼蛛"] = {
210692,
},
["豔黃幼蛛"] = {
210693,
},
["亞夏曼撕咬"] = {
210702,
},
["暗影絞殺"] = {
210703,
},
["Ping Shae"] = {
210708,
},
["神聖審判"] = {
210715,
210718,
246973,
253806,
},
["亞夏曼之狂"] = {
210722,
210723,
217363,
217364,
},
["解縛儀式"] = {
210724,
210763,
210768,
},
["魔導師之觸"] = {
210725,
343215,
},
["亞魯涅斯印記"] = {
210726,
},
["慢慢來"] = {
210730,
210732,
},
["杜爾"] = {
210734,
},
["Phase 2 - Crystal Destroyed"] = {
210735,
},
["Boost 2.0 [Shaman|Ele] - Advanced Combat A - Watcher"] = {
210736,
},
["Boost 2.0 [Shaman|Ele] - Advanced Combat B - Watcher"] = {
210737,
},
["介紹"] = {
210739,
},
["Epilogue"] = {
210742,
},
["靜滯風暴"] = {
210747,
},
["獵狐守護"] = {
210751,
1219162,
1223907,
},
["龍鷹守護"] = {
210752,
},
["猴子守護"] = {
210753,
},
["響尾蛇守護"] = {
210754,
},
["鐵鷹守護"] = {
210759,
},
["烏龜守護"] = {
210761,
},
["符文打擊"] = {
210764,
274773,
316239,
},
["Warm Up For Holy Paladin Acquisition Scenario"] = {
210769,
},
["海潮儀式"] = {
210773,
210876,
},
["Abandon Quest - Holy Paladin"] = {
210779,
210784,
},
["至暗夢魘"] = {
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
["破空雷擊"] = {
210804,
},
["流水光環"] = {
210809,
},
["配方：大量研磨伊瑟拉種子"] = {
210810,
},
["配方：大量研磨紫地根草"] = {
210811,
},
["配方：大量研磨幻夢草"] = {
210812,
},
["配方：大量研磨狐花"] = {
210813,
},
["配方：大量研磨鬼燈果"] = {
210814,
},
["配方：大量研磨星輝玫瑰"] = {
210815,
},
["配方：大量研磨魔草"] = {
210816,
},
["召喚梯子"] = {
210821,
},
["海潮儀式地震"] = {
210823,
},
["Final Boss Defeated Convo"] = {
210828,
},
["軍團釣魚"] = {
210829,
271672,
271673,
},
["Final Boss Convo Complete"] = {
210834,
214499,
},
["立足其上"] = {
210837,
},
["一般性單人體驗確認對話"] = {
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
["Create Shipment - Troop - Mage - Apprentice"] = {
210851,
},
["亞榭洛披氅"] = {
210862,
},
["元素之擊"] = {
210853,
},
["毒蛇結界目標"] = {
210855,
247571,
},
["魔化傷口"] = {
210860,
},
["萌芽中"] = {
210861,
},
["施法時的文字"] = {
210871,
210872,
},
["打造部隊 - 法師水元素"] = {
210878,
},
["打造部隊 - 法師學徒"] = {
210881,
},
["打造部隊 - 法師 C"] = {
210882,
},
["打造部隊 - 死亡騎士 - 食屍鬼"] = {
210883,
},
["尖利懼齒"] = {
211123,
215111,
},
["打造部隊 - 死亡騎士 - 黯刃騎士"] = {
210884,
},
["打造部隊 - 死亡騎士 C"] = {
210885,
},
["打造部隊 - 惡魔獵人 - 灰舌戰士"] = {
210886,
},
["打造部隊 - 惡魔獵人 - 伊利達瑞精兵"] = {
210887,
},
["打造部隊 - 惡魔獵人 C"] = {
210888,
},
["打造部隊 - 德魯伊林精"] = {
210889,
},
["打造部隊 - 利爪德魯伊"] = {
210890,
},
["潔爾的號角"] = {
210983,
},
["打造部隊 - 德魯伊林地看守者"] = {
210892,
},
["打造部隊 - 獵人弓箭手"] = {
210893,
},
["打造部隊 - 獵人追蹤者"] = {
210894,
},
["打造部隊 - 獵人 C"] = {
210895,
},
["打造部隊 - 聖騎士白銀之手侍從"] = {
210898,
},
["打造部隊 - 聖騎士 - 白銀之手騎士"] = {
210899,
},
["打造部隊 - 聖騎士 C"] = {
210900,
},
["打造部隊 - 牧師 - 侍僧"] = {
210901,
},
["打造部隊 - 牧師 - 狂熱者"] = {
210902,
},
["打造部隊 - 牧師 C"] = {
210903,
},
["打造部隊 - 盜賊 - 強盜教學"] = {
210904,
},
["打造部隊 - 盜賊 - 海盜"] = {
210905,
},
["打造部隊 - 盜賊 C"] = {
210906,
},
["打造部隊 - 薩滿 A - 喚地者"] = {
210907,
},
["建造要塞並確認個人體驗包"] = {
210908,
},
["打造部隊 - 薩滿 - 次級元素"] = {
210909,
},
["打造部隊 - 薩滿 C - 卓越者"] = {
210910,
},
["打造部隊 - 戰士 - 華爾拉亞志士"] = {
210911,
},
["打造部隊 - 戰士 - 女盾侍"] = {
210912,
},
["打造部隊 - 戰士 C"] = {
210914,
},
["Create Shipment - Troop - Mage - Water Elementals"] = {
210915,
},
["繫命樹根"] = {
210946,
},
["包紮中"] = {
210925,
210926,
381536,
},
["潛行攻擊"] = {
210929,
212428,
},
["幸運釀酒人"] = {
210930,
},
["暗影之心"] = {
210932,
212352,
212458,
455131,
},
["Create Shipment - Troop - Mage - C"] = {
210936,
},
["Create Shipment - Troop - Death Knight - Ghouls"] = {
210938,
},
["Create Shipment - Troop - Death Knight - Ebon Knights"] = {
210939,
},
["Create Shipment - Troop - Death Knight - C"] = {
210940,
},
["Create Shipment - Troop - Demon Hunter - Ashtongue Warriors"] = {
210941,
},
["Create Shipment - Troop - Demon Hunter - Illidari Adept"] = {
210943,
},
["Create Shipment - Troop - Demon Hunter - C"] = {
210944,
},
["Create Shipment - Troop - Druid - Dryads"] = {
210945,
},
["樹苗視覺效果"] = {
210947,
},
["黑暗風暴"] = {
211033,
211038,
211049,
211124,
252861,
},
["Create Shipment - Troop - Druid - Druid of the Claw"] = {
210949,
},
["Create Shipment - Troop - Druid - Keepers of the Grove"] = {
210950,
},
["Create Shipment - Troop - Hunter - Archers"] = {
210951,
},
["Create Shipment - Troop - Hunter - Trackers"] = {
210952,
},
["Create Shipment - Troop - Hunter - C"] = {
210953,
},
["Create Shipment - Troop - Paladin - Silver Hand Squires"] = {
210954,
},
["Create Shipment - Troop - Paladin - Silver Hand Knights"] = {
210955,
},
["Create Shipment - Troop - Paladin - C"] = {
210956,
},
["Create Shipment - Troop - Priest - Acolytes"] = {
210957,
},
["Create Shipment - Troop - Priest - Zealots"] = {
210958,
},
["Create Shipment - Troop - Priest - C"] = {
210959,
},
["Create Shipment - Troop - Rogue - Bandits"] = {
210960,
},
["Create Shipment - Troop - Rogue - Pirates"] = {
210961,
},
["Create Shipment - Troop - Rogue - C"] = {
210962,
},
["Create Shipment - Troop - Shaman - A - Earthcallers"] = {
210963,
},
["Create Shipment - Troop - Shaman - Lesser Elementals"] = {
210964,
},
["Create Shipment - Troop - Shaman - Ascendants"] = {
210965,
},
["Create Shipment - Troop - Warrior - Valajar Aspirant"] = {
210966,
},
["Create Shipment - Troop - Warrior - Shieldmaidens"] = {
210967,
},
["Create Shipment - Troop - Warrior - C"] = {
210968,
},
["Dark Whispers - Abandon - Teleport"] = {
210981,
},
["Dark Whispers - Abandon"] = {
210982,
},
["消散淨化進入"] = {
210988,
},
["擊落"] = {
210991,
234105,
},
["雷焰屏障"] = {
210993,
},
["Ping Elder 2"] = {
210997,
},
["Ping Elder 3"] = {
210998,
},
["潛能增效"] = {
211005,
},
["原力箭"] = {
233696,
},
["意志潰散"] = {
211020,
},
["無視陣營"] = {
211021,
223228,
337140,
387019,
},
["瞬間更新互動"] = {
211024,
},
["暗影之魂"] = {
211026,
},
["Ping Elder Reverse Cast 2"] = {
211030,
},
["Ping Elder Reverse Cast 3"] = {
211031,
},
["測試驚懼領主"] = {
211035,
},
["Item - Death Knight T19 Blood 2P Bonus"] = {
211039,
},
["Item - Death Knight T19 Blood 4P Bonus"] = {
211041,
},
["Item - Death Knight T19 Frost 2P Bonus"] = {
211042,
},
["取消搭乘載具"] = {
211044,
211072,
234101,
},
["Item - Death Knight T19 Frost 4P Bonus"] = {
211045,
},
["Item - Death Knight T19 Unholy 2P Bonus"] = {
211047,
},
["Item - Death Knight T19 Unholy 4P Bonus"] = {
211050,
},
["Item - Demon Hunter T19 Havoc 2P Bonus"] = {
211054,
},
["狀況視覺效果臭蟲"] = {
211055,
},
["亞當的所有東西加上獵人印記"] = {
211059,
},
["瑪洛尼來臨"] = {
211069,
},
["開始引導"] = {
211070,
237909,
},
["脫水踐踏"] = {
226816,
},
["Item - Demon Hunter T19 Havoc 4P Bonus"] = {
211074,
},
["Item - Demon Hunter T19 Vengeance 2P Bonus"] = {
211075,
},
["Item - Demon Hunter T19 Vengeance 4P Bonus"] = {
211077,
},
["浸濕的卷軸"] = {
211087,
},
["Item - Druid T19 Balance 2P Bonus"] = {
211092,
},
["黑暗防護"] = {
211096,
},
["暗影吞噬"] = {
211099,
},
["Item - Druid T19 Balance 4P Bonus"] = {
211104,
},
["汙穢之手"] = {
211105,
},
["艾澤拉斯末日"] = {
211106,
},
["召喚本領"] = {
211108,
},
["Create Shipment - Troop - Monk - Celestials"] = {
211114,
},
["打造部隊 - 天尊"] = {
211116,
},
["連結中斷"] = {
294366,
294369,
294373,
345902,
1219550,
1219551,
1219554,
},
["煉獄熔爐"] = {
211119,
},
["燃燒軍團之怒"] = {
211126,
},
["暴風眼"] = {
211127,
},
["玄鴉格鬥大賽"] = {
211128,
211197,
211570,
220098,
},
["堅忍決心"] = {
211131,
},
["精靈之塵"] = {
211134,
211364,
},
["腐惡之風"] = {
264572,
355127,
355128,
},
["Item - Druid T19 Feral 2P Bonus"] = {
211140,
},
["Item - Druid T19 Feral 4P Bonus"] = {
211142,
},
["召喚醉法師"] = {
211143,
},
["全面鏈結"] = {
211144,
},
["Item - Druid T19 Guardian 2P Bonus"] = {
211149,
},
["Item - Druid T19 Guardian 4P Bonus"] = {
211150,
},
["刺穿了！"] = {
211153,
},
["維持生命"] = {
211155,
211696,
221990,
},
["呼喚鱗衛"] = {
211157,
211159,
211163,
211164,
211166,
211167,
211175,
211281,
},
["小鬼大將軍"] = {
211158,
416230,
},
["自然防禦"] = {
1233585,
},
["Item - Druid T19 Restoration 2P Bonus"] = {
211165,
},
["製造一瓶半滿的秘能酒"] = {
211168,
},
["Item - Druid T19 Restoration 4P Bonus"] = {
211170,
232469,
},
["Item - Hunter T19 Beast Mastery 2P Bonus"] = {
211172,
},
["夢魘打擊"] = {
211180,
211182,
},
["Item - Hunter T19 Beast Mastery 4P Bonus"] = {
211181,
},
["尋魔者"] = {
211184,
},
["時光凍結"] = {
211187,
424924,
},
["秘法裂隙"] = {
211200,
388902,
1279418,
},
["Arcane Energy Big Fill"] = {
211201,
},
["秘法分割刃"] = {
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
["5P-2x3D展開攻擊"] = {
211207,
},
["強迫切換專精"] = {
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
["斯鐸海姆之王"] = {
211212,
211213,
},
["棄魔之力"] = {
211218,
211219,
228906,
387601,
},
["正在下載"] = {
211257,
},
["Furbolg Vehicle: Maintain"] = {
211270,
},
["Champions: Summon Vehicle（Furbolg）"] = {
211276,
},
["Boost 2.0 [Warrior|Arms] - Advanced Combat A - Watcher"] = {
211277,
},
["從先祖之戰傳送（維爾薩拉）"] = {
211278,
234248,
234249,
234250,
},
["Boost 2.0 [Warrior|Arms] - Advanced Combat B - Watcher"] = {
211279,
},
["獲得血液樣本"] = {
211284,
211467,
},
["Kill Credit: Speak to Empyrean Society"] = {
211287,
},
["Nalthanis - Cosmetic Enchanting"] = {
211288,
},
["熊爪"] = {
211290,
211292,
},
["抽血"] = {
211291,
},
["亞克薩拉斯姿勢"] = {
211294,
},
["Night Elf Vehicle: Maintain"] = {
211301,
},
["Champions: Summon Vehicle（Night Elf）"] = {
211302,
},
["人造耐力"] = {
211309,
},
["Q:42128 Abandon"] = {
211312,
},
["莎拉測試"] = {
211318,
237549,
},
["抵償"] = {
391124,
},
["Debug - Clear Hati Debuff"] = {
211320,
},
["Item - Hunter T19 Marksmanship 4P Bonus"] = {
211322,
},
["昏迷。"] = {
211328,
262964,
265396,
280372,
},
["Item - Hunter T19 Marksmanship 2P Bonus"] = {
211331,
},
["Sarah Test 2"] = {
211334,
},
["狂亂襲擊"] = {
211338,
211339,
},
["Item - Hunter T19 Survival 2P Bonus"] = {
211340,
},
["Troubled Air Visual"] = {
211341,
},
["融能加壓器"] = {
211343,
},
["Empyrean Arcane Beam（Cosmetic）"] = {
211350,
},
["自個看"] = {
211366,
},
["釘錘鬼魅視覺效果"] = {
211367,
},
["扭曲的生命之觸"] = {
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
["Item - Mage T19 Arcane 2P Bonus"] = {
211379,
},
["卡琳卓絲的影像"] = {
211380,
},
["Maniac Ability Callout 01"] = {
211381,
},
["Item - Mage T19 Arcane 4P Bonus"] = {
211386,
},
["戰鬥盟友"] = {
211390,
},
["沉重的石頭"] = {
211392,
211413,
211465,
},
["Item - Mage T19 Fire 2P Bonus"] = {
211394,
},
["Item - Mage T19 Fire 4P Bonus"] = {
211395,
},
["召喚蘇拉瑪爾流放者"] = {
211396,
},
["Champions: Summon Vehicle（Dryad）"] = {
211397,
},
["Dryad Vehicle: Maintain"] = {
211398,
},
["Item - Mage T19 Frost 4P Bonus"] = {
211404,
},
["Item - Mage T19 Frost 2P Bonus"] = {
211411,
},
["欺詐撤離"] = {
211414,
211416,
},
["Item - Monk T19 Brewmaster 2P Bonus"] = {
211415,
},
["Item - Monk T19 Brewmaster 4P Bonus"] = {
211417,
},
["Item - Monk T19 Mistweaver 2P Bonus"] = {
211418,
},
["舒展狂風"] = {
211419,
},
["白銀之手騎士團"] = {
211422,
},
["Item - Monk T19 Mistweaver 4P Bonus"] = {
211423,
},
["Item - Monk T19 Windwalker 2P Bonus"] = {
211427,
},
["Item - Monk T19 Windwalker 4P Bonus"] = {
211430,
},
["呼喚雪羽"] = {
211431,
},
["連擊專家"] = {
211432,
401299,
401301,
},
["Item - Paladin T19 Holy 2P Bonus"] = {
211436,
},
["Item - Paladin T19 Holy 4P Bonus"] = {
211438,
},
["放下石頭"] = {
211441,
},
["Item - Paladin T19 Retribution 2P Bonus"] = {
211444,
},
["召喚瑪洛尼"] = {
211445,
},
["與林地合一"] = {
211446,
211447,
211580,
},
["Item - Paladin T19 Retribution 4P Bonus"] = {
211448,
},
["掉落的岩塊"] = {
211458,
211460,
},
["生物進食中"] = {
211459,
},
["指示旋風移動"] = {
211468,
},
["在此放下"] = {
211469,
1276274,
},
["鄙惡之觸"] = {
211487,
},
["維爾薩拉先祖之戰光環"] = {
211474,
},
["Tree Vehicle: Maintain"] = {
211479,
},
["高嶺先祖之戰光環"] = {
211481,
},
["瑟文遭遇轉換自身"] = {
211482,
},
["Champions: Summon Vehicle（Tree）"] = {
211483,
},
["雷霆射擊"] = {
211484,
211486,
},
["嚴重機能故障"] = {
211485,
},
["符印精通"] = {
211489,
},
["Victory Condition Area Aura"] = {
211490,
},
["衝刺削斬"] = {
211494,
},
["白滾滾的雲朵變形"] = {
211500,
},
["神聖球體發光"] = {
211502,
},
["桃樂絲"] = {
211506,
},
["Black Rook Rumble - Teleport"] = {
211514,
211576,
218880,
},
["電力點心"] = {
211515,
211516,
},
["Troubled Air Victory Reward（Shrine 01）"] = {
211517,
},
["機器人"] = {
211519,
466053,
},
["老巫婆"] = {
211523,
},
["羅慕歐"] = {
211524,
},
["茱麗葉"] = {
211525,
},
["歌劇院戲服"] = {
211527,
},
["公式：應變之言"] = {
211528,
},
["伊露恩的白日夢"] = {
211531,
},
["秘法師戰衣"] = {
211534,
},
["力量戰裝"] = {
211535,
},
["惡魔之心套裝"] = {
211536,
223544,
},
["巨人巡者護甲"] = {
211537,
},
["秩序之源護甲"] = {
211538,
},
["塞納里奧套裝"] = {
211539,
222759,
},
["黑夜殺手護甲"] = {
211540,
},
["預言套裝"] = {
211542,
223436,
},
["級別1服裝"] = {
211544,
},
["達拉然市民"] = {
211548,
},
["奪回莫爾海姆"] = {
211549,
211550,
},
["震擊吸收者"] = {
211551,
211552,
},
["Item - Paladin T19 Protection 2P Bonus"] = {
211553,
},
["Item - Paladin T19 Protection 4P Bonus"] = {
211554,
},
["穩定光束"] = {
211555,
292595,
452989,
},
["Item - Priest T19 Discipline 2P Bonus"] = {
211556,
},
["魔化凍結（外觀）"] = {
211559,
},
["Item - Priest T19 Discipline 4P Bonus"] = {
211563,
},
["Pump it Up Again"] = {
211568,
211569,
},
["召喚伊薩菈‧薇莉絲"] = {
211572,
},
["伊薩菈‧薇琳德在附近"] = {
211573,
},
["水晶啃咬"] = {
211574,
},
["強化武器視覺效果"] = {
211577,
},
["開戰！"] = {
211585,
211586,
1233817,
},
["借用神兵武器"] = {
211587,
},
["Generic - Criteria - Complete"] = {
211590,
},
["借用神兵"] = {
211594,
},
["Borrow Artifact Cancel"] = {
211600,
},
["完成：調查顯示…"] = {
211602,
},
["目標完成：調查顯示…"] = {
211603,
},
["Consumed Holy Glow"] = {
211605,
},
["登船"] = {
211607,
250455,
250458,
399780,
1263246,
},
["脈能蟲隧道"] = {
211611,
},
["治癒樹根"] = {
211612,
},
["已附魔的鞭炮"] = {
211814,
211817,
},
["Sequence Conversation"] = {
211621,
},
["飛到風暴神殿"] = {
211623,
211624,
211655,
},
["夢魘無視移動力量"] = {
211627,
},
["Conversation Force Cast"] = {
211630,
},
["軍團烙印"] = {
1231981,
1234402,
1234403,
1234404,
1234405,
1234406,
},
["Item - Priest T19 Holy 2P Bonus"] = {
211638,
},
["施放助益法術"] = {
211639,
},
["Item - Priest T19 Holy 4P Bonus"] = {
211640,
},
["召喚時光之痕的惡魔"] = {
211641,
},
["召喚量子吞噬者"] = {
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
263948,
263949,
263950,
342657,
},
["擊殺獎勵：瑞特辛‧焰慍"] = {
211645,
},
["Item - Priest T19 Shadow 2P Bonus"] = {
211646,
},
["Owlkitten Perimeter（Spawn） Tutorial"] = {
211648,
},
["推出職業大廳科技樹"] = {
211650,
},
["Item - Priest T19 Shadow 4P Bonus"] = {
211654,
},
["屍臭爆發"] = {
242540,
},
["機能故障"] = {
211658,
233739,
241019,
364684,
},
["對話：埃雷達爾雙子"] = {
211660,
},
["Item - Rogue T19 Subtlety 2P Bonus"] = {
211661,
},
["鮮血符印"] = {
211662,
},
["Item - Rogue T19 Subtlety 4P Bonus"] = {
211663,
},
["Item - Rogue T19 Outlaw 2P Bonus"] = {
211667,
},
["Item - Rogue T19 Outlaw 4P Bonus"] = {
211668,
},
["超群劍術"] = {
211669,
},
["宿命束縛"] = {
211683,
},
["Item - Rogue T19 Assassination 2P Bonus"] = {
211671,
},
["血肉橫飛"] = {
211672,
340431,
381672,
394021,
},
["Item - Rogue T19 Assassination 4P Bonus"] = {
211673,
},
["被奴役"] = {
211680,
222424,
268192,
299156,
303622,
323961,
},
["燃燒軍團鎖鏈"] = {
211684,
211686,
211689,
},
["奪回武器…"] = {
211687,
},
["不穩定的秘法能量"] = {
211691,
211748,
211755,
},
["虛無束縛"] = {
247835,
},
["Boss 1 Trigger"] = {
211700,
},
["追隨者：海達克西斯公爵"] = {
211707,
},
["Follower: Duke Hydraxis - Added"] = {
211708,
},
["親密撲跳"] = {
211709,
},
["Follower: Stormcaller Mylra - Added"] = {
211711,
},
["指派術士法術條"] = {
211718,
},
["薩奇爾之亂"] = {
211720,
211729,
},
["秘法火花"] = {
211737,
304808,
304809,
386492,
1270170,
},
["泰坦神力"] = {
211739,
},
["畫面大震動"] = {
211741,
},
["Skull of the Eredar - Summon"] = {
211743,
},
["Cosmetic Arcane Energy 1"] = {
211746,
236252,
},
["Cosmetic Arcane Energy 2"] = {
211747,
},
["望向黑暗"] = {
211749,
},
["不穩定的地面"] = {
344503,
403207,
403212,
},
["傳送門：阿古斯"] = {
211758,
},
["亞魯涅斯預設狀態"] = {
211760,
},
["魔化漸入"] = {
211762,
232302,
235664,
237765,
256583,
1242137,
1245632,
},
["亞魯涅斯的回響生成"] = {
211768,
},
["亞魯涅斯受到控制"] = {
211770,
211772,
},
["比斯巨獸之眼"] = {
211774,
},
["流水儀式"] = {
274341,
274343,
287795,
287813,
430686,
},
["奇特秘典"] = {
211791,
},
["小貓頭鷹周邊"] = {
211795,
},
["神奇成長"] = {
211798,
},
["爆裂碎片"] = {
214660,
214661,
214663,
226279,
},
["納迦寶箱"] = {
211803,
},
["爆發與顯露"] = {
211804,
},
["Summon Creep Area Trigger Periodic, Spawn"] = {
211807,
},
["投擲納迦寶箱"] = {
211809,
},
["燒成灰燼"] = {
211812,
227108,
446663,
1314283,
},
["對話：控制姊妹"] = {
211815,
},
["啟動教學麵包屑"] = {
211818,
215140,
216957,
218673,
218675,
218697,
218698,
},
["Launch Tutorial Breadcrumb"] = {
211819,
212806,
213938,
214327,
214356,
214361,
},
["Cosmetic - Cataclysm Cast State"] = {
211821,
},
["檢視奇特書籍"] = {
211822,
},
["General Trigger 10 to Target"] = {
211825,
},
["熾火救星雕紋"] = {
211829,
},
["白銀之手"] = {
211842,
},
["放血突擊"] = {
211845,
211846,
},
["The Wrath of Azshara: Tidestone of Golganneth Scale & State Visual"] = {
211850,
},
["恐怖守衛"] = {
211861,
211864,
},
["破壞提爾之墓"] = {
211862,
211867,
},
["Cosmetic - Falling Rocks"] = {
211871,
},
["扭曲裂隙視覺效果"] = {
211880,
},
["關閉扭曲裂隙"] = {
211883,
},
["巨鉤"] = {
211885,
},
["惡魔學識骷髏視覺效果"] = {
211888,
},
["洗滌中"] = {
211897,
211907,
211948,
271691,
272097,
288850,
},
["審判官之眼雕紋"] = {
211899,
},
["對話：使用血石"] = {
211902,
},
["召喚瑟拉斯"] = {
211908,
},
["惡魔之眼雕紋"] = {
211910,
},
["召喚扭曲傳送火花"] = {
211923,
},
["逆轉施展召喚扭曲傳送火花"] = {
211924,
},
["加分擊殺獎勵獎勵：調查顯示…"] = {
211925,
},
["量子吞噬者視覺效果"] = {
211929,
},
["量子吞噬者"] = {
211930,
},
["大腳"] = {
211931,
},
["先祖夢境"] = {
211935,
216512,
},
["丟擲物質初階投擲"] = {
211950,
},
["Item - Shaman T19 Elemental 2P Bonus"] = {
211951,
},
["丟書"] = {
211958,
233489,
316716,
473512,
},
["Item - Shaman T19 Elemental 4P Bonus"] = {
211963,
},
["Conversation - Sisters"] = {
211966,
},
["攜帶戰利品"] = {
211968,
237290,
271613,
},
["PH - Rampage Fury Generation On Hit"] = {
211969,
211971,
},
["解縛之觸"] = {
211976,
},
["提供種子"] = {
211977,
},
["Azuregos Elf Form Prevention Aura"] = {
211978,
},
["Cancel Azuregos Elf Form Prevention Aura"] = {
211979,
},
["連結"] = {
211982,
211983,
321413,
326568,
327245,
1237007,
},
["雷霆之絆"] = {
211985,
},
["Item - Shaman T19 Enhancement 2P Bonus"] = {
211987,
},
["Item - Shaman T19 Restoration 2P Bonus"] = {
211992,
},
["Item - Shaman T19 Restoration 4P Bonus"] = {
211993,
},
["丟毯子"] = {
211995,
},
["Conversation - TH - Stage 4"] = {
211998,
},
["丟蛋糕"] = {
211999,
},
["丟雷霆之怒，逐風者的祝福之刃"] = {
212001,
},
["Item - Warlock T19 Affliction 2P Bonus"] = {
212002,
},
["Item - Warlock T19 Affliction 4P Bonus"] = {
212003,
},
["Item - Warlock T19 Demonology 2P Bonus"] = {
212005,
},
["丟埃辛諾斯戰刃"] = {
212006,
},
["Item - Warlock T19 Demonology 4P Bonus"] = {
212007,
},
["丟靴子"] = {
212008,
261017,
},
["泰坦之擊"] = {
212010,
212011,
212012,
212013,
},
["Item - Warlock T19 Destruction 4P Bonus"] = {
212017,
},
["Item - Warlock T19 Destruction 2P Bonus"] = {
212018,
},
["混沌之擁"] = {
212019,
},
["充能光彈"] = {
342204,
},
["大膽猛襲"] = {
212033,
},
["下流伎倆"] = {
212035,
212150,
213995,
},
["Decal Test"] = {
212038,
247241,
247244,
},
["治療聯盟隊友"] = {
212041,
},
["酒桶變形"] = {
212042,
218902,
},
["治療部落隊友"] = {
212043,
},
["亞魯涅斯狂飲"] = {
212044,
212220,
228421,
},
["先祖之視"] = {
1309117,
},
["Empyrean Door Conversation"] = {
212052,
},
["Empyrean Rotunda Conversation"] = {
212055,
},
["The New Blood - Abandon"] = {
212062,
},
["儀式效果"] = {
212066,
},
["治療灼傷"] = {
212067,
212068,
221989,
},
["時光活化"] = {
212074,
},
["轟隆炸彈"] = {
212075,
212122,
},
["劫持的靈魂"] = {
212078,
212120,
},
["Storm Channel w/ Lightning - Cosmetic"] = {
212079,
},
["Enter Building Conversation"] = {
212080,
},
["竊賊交易"] = {
212081,
213985,
354825,
354827,
},
["魔化破滅"] = {
320639,
1227117,
},
["激勵咆哮"] = {
212089,
},
["法隆迪斯獎勵"] = {
212092,
},
["艾麗瑟獎勵"] = {
212093,
},
["賈魯霍獎勵"] = {
212094,
},
["時光強化"] = {
357229,
},
["秘法泉源區域光環"] = {
212102,
212221,
212248,
228419,
},
["時光潰擊"] = {
212109,
212115,
222283,
},
["公式：拾荒者恩澤"] = {
212114,
},
["脫離戰鬥後消除"] = {
212121,
},
["World Quest - Achievement Cast"] = {
212128,
},
["公式：眷顧恩澤"] = {
212139,
},
["物品 - 戰士T19武器2P獎勵"] = {
212149,
},
["物品 - 戰士T19武器4P獎勵"] = {
212156,
},
["物品 - 戰士T19狂怒2P獎勵"] = {
212157,
},
["物品 - 戰士T19狂怒4P獎勵"] = {
212158,
},
["潮汐怒靈"] = {
212186,
260599,
260691,
265235,
272960,
388532,
},
["淨化地面"] = {
212170,
212639,
212681,
212724,
214249,
295959,
},
["更新互動、相位變換和區域光環"] = {
212176,
},
["Neuxs Vault Final Completion"] = {
212180,
},
["Mage Order Return Launch"] = {
212181,
},
["夜眼獎勵觸發點"] = {
212189,
},
["埃吉爾長矛"] = {
212196,
212969,
},
["Empyrean Door Conversation - Guard"] = {
212202,
},
["製造：赤紅藥瓶"] = {
212205,
},
["Cosmetic - Greater Holy Channeling"] = {
212206,
},
["痛擊猛爪"] = {
212207,
238048,
256619,
256620,
270120,
275085,
288517,
},
["神聖球體啟動"] = {
212208,
},
["Arcane Font FX - Small"] = {
212209,
},
["Join the Party - Boros"] = {
212212,
},
["Cosmetic - Big Holy Explosion"] = {
212213,
258781,
},
["控制至上"] = {
212217,
354406,
354420,
},
["Arcane Font FX - Large"] = {
212222,
},
["公式：採集者恩澤"] = {
212226,
},
["魔化火焰光束"] = {
212228,
},
["孵化中"] = {
212231,
323618,
},
["物品 - 戰士T19防護2P獎勵"] = {
212237,
},
["召喚林精"] = {
212242,
212243,
},
["物品 - 戰士T19防護4P獎勵"] = {
212244,
},
["極效格擋"] = {
212245,
},
["崩壞石像"] = {
212246,
},
["懾人金睛"] = {
212247,
},
["邪惡男管家變形呼喊03"] = {
212259,
},
["邪惡男管家變形呼喊04"] = {
212260,
},
["邪惡男管家變形呼喊05"] = {
212261,
},
["癲狂變形呼喊02"] = {
212263,
},
["癲狂變形呼喊03"] = {
212264,
},
["癲狂變形呼喊04"] = {
212265,
},
["癲狂變形呼喊05"] = {
212266,
},
["鬥毆者的衝力"] = {
212270,
},
["摩多斯虛無型態"] = {
212271,
},
["靈光武器"] = {
212272,
},
["恆久守望"] = {
212273,
},
["Create Shipment - Troop - Monk - Niuzao - Ox Adept"] = {
212279,
},
["Cosmetic - Void Lightning 2"] = {
212280,
},
["打造部隊 - 怒兆學徒 - 玄牛高手"] = {
212281,
},
["火葬儀式"] = {
212282,
},
["死亡徵兆"] = {
212283,
227151,
247895,
319063,
328077,
},
["Force Therazane Reaction"] = {
212285,
},
["可點擊的箱子"] = {
212286,
279597,
},
["自私"] = {
212287,
},
["燃燒軍團"] = {
212291,
},
["時光易變"] = {
212297,
212320,
},
["Cosmetic - Void Lightning 1"] = {
212300,
},
["POI Intro Conversation"] = {
212301,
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
["附魔休眠的魔典"] = {
212315,
212360,
},
["居合斬"] = {
212326,
},
["Rotunda Mini Boss Completion Phase"] = {
212330,
},
["劈斬攻擊"] = {
212333,
212335,
},
["三叉戟雕紋"] = {
212339,
},
["附魔後的物品光環"] = {
212340,
},
["繩鉤雕紋"] = {
212354,
},
["獵頭者雕紋"] = {
212358,
},
["獵頭者"] = {
212359,
411929,
411930,
},
["引導魔化火焰"] = {
212361,
},
["檢查腐質"] = {
212362,
},
["附魔休眠的箱子"] = {
212363,
212372,
212374,
},
["消除腐質堆疊"] = {
212369,
},
["腐敗衰亡"] = {
212371,
},
["Artifact Respec Visual Effect"] = {
212377,
},
["護體膽汁"] = {
212384,
212385,
},
["曼那瑞虹吸"] = {
212391,
},
["附魔休眠的筆"] = {
212392,
},
["Create Shipment - Troop - Monk - Xuen - Tiger Adept"] = {
212394,
},
["打造部隊 - 雪怒學徒 - 白虎高手"] = {
212395,
},
["公式：魔法筆"] = {
212398,
},
["治療者鷹雄"] = {
212399,
213473,
},
["鷹雄的佳釀"] = {
212401,
},
["召喚林精視覺效果飛彈"] = {
212402,
212409,
212432,
212433,
213025,
},
["變形煉獄火"] = {
212405,
},
["蜘蛛恐懼症雕紋"] = {
212407,
},
["蜘蛛恐懼症"] = {
1301593,
1301594,
},
["奈辛瓦里的死敵雕紋"] = {
212410,
},
["亞當的全面清除"] = {
212413,
},
["符文之斧勇士"] = {
212415,
},
["風暴之境崖行羊坐騎"] = {
212421,
},
["潛藏者射擊"] = {
212423,
248856,
},
["影潘打擊"] = {
212435,
},
["召喚元素怪物"] = {
212450,
},
["哥布林反重力照明彈雕紋"] = {
212451,
},
["召喚惡魔領主"] = {
1220773,
},
["夢魘漸入"] = {
212461,
},
["召喚幽光視覺效果"] = {
212466,
212467,
},
["血肉魔鉤"] = {
212470,
212528,
212540,
},
["呼叫血蛆蟲"] = {
212473,
212475,
212476,
},
["投射影像"] = {
212474,
},
["哨站附近"] = {
212479,
212480,
},
["Ravandwyr - Esara - Intro Conversation"] = {
212484,
},
["公式：軍團草藥學"] = {
212485,
},
["公式：軍團勘察"] = {
212487,
},
["公式：軍團採礦"] = {
212488,
},
["搭乘坐騎施法"] = {
212493,
},
["海難水手：啟動聯盟版本任務"] = {
212516,
},
["海難水手：啟動部落版本任務"] = {
212517,
},
["碎冰雕紋"] = {
212524,
},
["乾冰雕紋"] = {
212526,
},
["艾斯托里的傳送器"] = {
212534,
},
["鬼爪的腐化"] = {
212536,
},
["製造走私區域觸發點"] = {
212538,
},
["滅絕球體"] = {
212542,
},
["Boost 2.0 - Unkillable Target Dummy"] = {
212543,
},
["BUG - Hide Damage Absorb UI"] = {
212545,
},
["甦醒之喚"] = {
212546,
213689,
233141,
},
["神聖飛彈"] = {
212548,
243555,
},
["Conversation - TH - Stage 5"] = {
212550,
},
["闇境靈行"] = {
212552,
212654,
218999,
219006,
219014,
223804,
},
["猛撞衝鋒"] = {
212554,
212555,
212556,
212557,
},
["召喚魔化之怒"] = {
212558,
},
["Boost 2.0 - Unkillable Target Dummy - Death Effect"] = {
212560,
},
["淨化消散脫離"] = {
212562,
},
["夢魘消散脫離"] = {
212563,
},
["好奇凝視"] = {
212564,
212565,
214957,
234425,
234426,
234427,
},
["召喚折磨球體"] = {
212567,
212569,
214970,
216934,
216935,
216936,
},
["石血擁抱"] = {
212572,
},
["奈辛瓦里的困陷足靴"] = {
212575,
},
["大桶"] = {
212578,
},
["放下桶子"] = {
212582,
289034,
},
["Esara Summon Conversation"] = {
212584,
},
["競技場邊界等級A"] = {
212585,
},
["風暴之翼猛襲"] = {
212586,
},
["競技場邊界等級B"] = {
212588,
},
["競技場邊界等級C"] = {
212589,
},
["競技場邊界等級D"] = {
212590,
},
["競技場邊界等級E"] = {
212591,
},
["傳奇難度瘋狂等級A"] = {
212592,
},
["傳奇難度瘋狂等級B"] = {
212593,
},
["傳奇難度瘋狂等級C"] = {
212594,
},
["傳奇難度瘋狂等級D"] = {
212595,
},
["放下桶子（葡萄酒商）"] = {
212596,
},
["傳奇難度瘋狂等級E"] = {
212597,
},
["正在攜帶法力酒"] = {
212598,
},
["Flashwyrm Scene"] = {
212602,
},
["災虐惡魔獵人"] = {
212612,
462066,
1256955,
},
["復仇惡魔獵人"] = {
212613,
462067,
1256959,
},
["啟用微風天體盒"] = {
212614,
},
["啟用颶風天體盒"] = {
212615,
},
["Empyrean Fel Frost Beam（Cosmetic）"] = {
212616,
},
["喲嗬"] = {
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
["狂喜劇痛"] = {
212618,
},
["老兄追蹤器"] = {
212622,
212624,
226953,
226954,
},
["小石塊"] = {
228353,
},
["小石塊雕紋"] = {
212635,
},
["閃爍火光雕紋"] = {
212636,
},
["閃爍火光"] = {
228355,
},
["陷捕獵網"] = {
212638,
361127,
},
["癒合繃帶"] = {
212640,
},
["冰霜咬噬"] = {
1248825,
1265402,
},
["蝸牛賽跑參加成就獎勵"] = {
212657,
},
["連續狩獵"] = {
212658,
},
["Cosmetic - Wyrmtongue Carrying Whelps"] = {
212659,
},
["達拉然光輝"] = {
292848,
},
["無畏猛襲"] = {
212661,
212671,
212672,
},
["Empyrean Fel Aura（Cosmetic）"] = {
212662,
},
["斯卡迪奧男爵"] = {
212665,
},
["Aura: Guardian Removal"] = {
212666,
213965,
234658,
236227,
},
["穿喉命令"] = {
212670,
459550,
},
["餵食瑟倫"] = {
212674,
},
["Summon Inactive Vessel"] = {
212675,
},
["極速蝸蝸！"] = {
212677,
},
["Cosmetic - SitChairMed and Read Scroll Breakable"] = {
212682,
},
["古老的盟友：背棄"] = {
212684,
},
["燼網蛛絲"] = {
212685,
},
["召喚賽琳卓‧林歌"] = {
212689,
},
["召喚蜜露恩"] = {
212693,
219164,
},
["爆卜魯的穿著"] = {
212695,
},
["製造秘能酒"] = {
212703,
},
["製造秘能酒桶"] = {
212705,
},
["移開桶子"] = {
212706,
},
["聚集雲霧"] = {
212707,
212708,
212709,
212710,
212711,
212712,
436201,
},
["伊薇琳之怒"] = {
212713,
212714,
215416,
215420,
},
["力量旌旗"] = {
212719,
},
["靈魂之火飛彈"] = {
212725,
},
["夢魘部隊"] = {
212976,
212978,
},
["煉獄火鷹"] = {
212737,
},
["黑暗衝鋒"] = {
212740,
212741,
},
["Vault Door Knockback W"] = {
212745,
},
["World Quest - Achievement Cast - Force Cast Wrapper"] = {
212759,
212761,
},
["對話：托洛卡嘲諷"] = {
212760,
212762,
},
["死亡之書"] = {
212766,
},
["風暴飛龍進食中"] = {
212768,
},
["傳送到指揮塔"] = {
212769,
},
["惡魔引導"] = {
212774,
236660,
249060,
},
["統領號令"] = {
212775,
},
["裝滿秘能酒囊"] = {
212779,
},
["魔杖練習"] = {
212782,
},
["製造飽滿的秘能酒囊"] = {
212783,
},
["風暴之眼"] = {
212790,
263795,
387620,
},
["Boost 2.0 [Warrior|Arms] - Set CD for CS for practice"] = {
212789,
},
["阿古斯烙印"] = {
213740,
215413,
220109,
},
["陷滯海水"] = {
212798,
212844,
},
["書頁之間"] = {
212804,
212949,
212956,
212957,
229726,
229731,
229735,
371003,
},
["Boost 2.0 - On Step Start Delay"] = {
212805,
},
["啟動教學麵包屑大師"] = {
212807,
},
["夾住！"] = {
212808,
},
["Driftwood Kill Credit"] = {
212809,
},
["獎勵珍珠"] = {
212810,
},
["海草惡臭"] = {
212811,
},
["???"] = {
212812,
459549,
},
["冰霜新星狀態"] = {
212815,
},
["沉醉痛苦"] = {
212816,
},
["熾炎焚身"] = {
212817,
389220,
},
["伊利達瑞意志"] = {
212819,
389695,
},
["進入範圍內"] = {
212823,
1290064,
},
["Range Checker - Far"] = {
212824,
228414,
},
["太近"] = {
212825,
},
["全面警戒"] = {
212826,
},
["擊碎靈魂"] = {
212827,
},
["薇兒塔轉換守護者光環"] = {
212828,
},
["護身尖刺"] = {
212829,
212871,
},
["召喚蠕行"] = {
212832,
212876,
},
["降低偵測範圍"] = {
212843,
},
["議會智慧"] = {
212846,
},
["施放冰霜魔法"] = {
212848,
},
["魔炎傳送門階段"] = {
212865,
},
["衝擊之吼"] = {
212868,
},
["傳授智慧"] = {
212869,
212923,
},
["紅炎撕抓者"] = {
236757,
},
["魚肚猛擊"] = {
212878,
},
["7.0 Pet Battles - Pet Supplies"] = {
212883,
},
["神秘對話"] = {
212890,
212891,
212892,
},
["佐斯的目光"] = {
212893,
},
["惡魔烈焰"] = {
212894,
},
["閃爍力場效果"] = {
212896,
},
["黑爾雅對話"] = {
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
},
["購書點數01"] = {
212912,
},
["Book Credit 02"] = {
212913,
},
["Book Credit 03"] = {
212914,
},
["Static Orb Spawn Cosmetics"] = {
212915,
},
["閃爍力場潛行"] = {
212922,
},
["苦痛符印"] = {
212931,
212932,
212934,
},
["防護贈禮"] = {
212929,
},
["沙薩拉畢恩之力"] = {
383697,
},
["保護旌旗"] = {
212936,
},
["召喚洛琳"] = {
212938,
},
["召喚希蕾莎"] = {
212939,
},
["召喚希若"] = {
212941,
},
["重新吸收"] = {
382820,
},
["回春贈禮"] = {
212953,
212954,
},
["召喚刺客三人組"] = {
212955,
},
["互動延遲"] = {
212958,
},
["召喚治療三人組"] = {
212959,
},
["召喚傷害三人組"] = {
212960,
},
["Meryl Very Sick Conversation"] = {
212961,
},
["液態腐蝕"] = {
212963,
},
["回春旌旗"] = {
212964,
},
["奴役之網"] = {
212968,
},
["誘餌陷阱"] = {
212970,
213002,
},
["菈娜薩爾的輓歌"] = {
212975,
},
["猛撞定身"] = {
212977,
},
["閃現閃現"] = {
212979,
212982,
212983,
},
["衝撞擊退"] = {
212980,
327099,
},
["藏在一個籃子中"] = {
212984,
213204,
},
["結束隱形"] = {
212985,
213206,
},
["幻光羽毛"] = {
212986,
212992,
212993,
213064,
221913,
221993,
221994,
222004,
},
["召喚籃子"] = {
212990,
},
["取得亞夏曼之牙"] = {
214714,
},
["Ping Basket"] = {
212995,
},
["Conversation - Lanigosa Arrives at Chasm"] = {
212996,
},
["放下所有乘客並消失"] = {
213007,
},
["艾德拉苟莎不情願的智慧"] = {
213008,
},
["Conversation - Jotun Defeated"] = {
213009,
},
["焦灼戰刃"] = {
213010,
},
["瓦羅森的自制"] = {
213019,
},
["種子盾牌視覺效果"] = {
213016,
},
["痛苦之力"] = {
213017,
},
["Conversation - Lanigosa Begins Fight"] = {
213018,
},
["Kill Credit: Jotun Defeated"] = {
213020,
},
["Conversation - Lanigosa After Fight"] = {
213021,
},
["蛛網視覺效果"] = {
213023,
},
["Stop the Bombardment: Demon Ward Defense Missile 02"] = {
213024,
},
["蜘蛛動畫置換"] = {
213027,
},
["秘密被動效果"] = {
213028,
},
["秘密"] = {
213030,
},
["大野狼"] = {
213034,
},
["垂降"] = {
213041,
228841,
233523,
263705,
},
["擊退/擊飛"] = {
213042,
},
["能量噴射推進器"] = {
213043,
},
["蒸汽清理"] = {
213045,
248782,
},
["蒸汽爆破"] = {
213046,
248781,
},
["後勁勢猛"] = {
213047,
},
["大力破罈"] = {
213050,
},
["摧枯拉朽手"] = {
213051,
},
["菲歐拉的符文充能"] = {
213053,
},
["醉拳身法"] = {
213055,
},
["彈力索取消"] = {
213065,
},
["傳送門效果：大法師瓦戈斯居所"] = {
213077,
},
["石塊投擲車"] = {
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
["裝束指定者"] = {
213081,
213091,
225472,
},
["投擲石頭"] = {
213086,
282893,
369055,
394948,
1214711,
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
["石塊衝擊"] = {
213110,
252131,
372067,
387312,
387739,
440400,
},
["隱居宗師的禁術"] = {
213114,
},
["虎威掌"] = {
213116,
227679,
337569,
360726,
389942,
389943,
},
["盤恨火砲光環"] = {
213117,
},
["傳送至大法師瓦戈斯居所"] = {
213119,
},
["傳送離開大法師瓦戈斯居所"] = {
213120,
},
["召喚眼球"] = {
213122,
},
["毒液之池"] = {
213123,
213781,
213789,
215492,
222925,
223065,
225046,
225519,
},
["費瑪夫的法杖"] = {
213128,
},
["彈跳對話"] = {
213129,
},
["食慾旺盛"] = {
213133,
},
["一大塊惡臭的肉"] = {
213135,
},
["得意門徒"] = {
213136,
227678,
},
["渾身肉味"] = {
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
["餵養時間"] = {
213143,
214311,
},
["壓爛他們"] = {
213144,
},
["黑暗凝視"] = {
308670,
},
["風暴之境座狼坐騎"] = {
213147,
},
["猛撲攻擊"] = {
213151,
},
["黑爾布萊印記"] = {
213156,
},
["平衡雲手"] = {
213160,
},
["行雲流水"] = {
213161,
213177,
336526,
404915,
1263345,
1263346,
},
["釋放寇拉"] = {
213169,
},
["控制列"] = {
213170,
260534,
344857,
},
["Conversation: Arcane Communion Quest Accept"] = {
213171,
},
["移情連結"] = {
213172,
},
["溢流"] = {
213180,
221772,
224320,
224354,
224356,
295346,
299704,
299713,
422820,
1262281,
},
["龍火絕釀"] = {
213183,
383994,
},
["Taming Dummy Aura 5"] = {
213199,
},
["獸群自由"] = {
213200,
},
["噴吐閃電"] = {
213202,
},
["召喚個人監看籃"] = {
213203,
},
["狂敲猛砸"] = {
213208,
},
["召喚小松果"] = {
213211,
},
["召喚埃亞卓斯"] = {
213215,
},
["時光倒流"] = {
404070,
415562,
},
["審判凝視"] = {
213223,
221742,
226912,
314650,
},
["暮色百合印記"] = {
213225,
},
["夜裔偽裝"] = {
213228,
},
["召喚赫魯克斯"] = {
213230,
},
["召喚佐拉克斯"] = {
213231,
},
["不請自來的賓客"] = {
213233,
213235,
},
["聖物之盾"] = {
213234,
},
["看見聖物"] = {
213246,
},
["Ishpip with Master Conversation"] = {
213247,
},
["轉化：礦轉布料"] = {
213248,
213259,
251310,
},
["轉化：布轉皮革"] = {
213249,
213260,
251314,
},
["轉化：皮轉礦物"] = {
213250,
213261,
},
["轉化：礦轉草藥"] = {
213251,
213262,
251309,
},
["轉化：布轉草藥"] = {
213252,
213263,
},
["轉化：皮轉草藥"] = {
213253,
213264,
},
["轉化：魚轉寶石"] = {
213254,
213266,
251822,
},
["轉化：肉轉褲子"] = {
213255,
213267,
},
["轉化：肉轉寵物"] = {
213256,
213268,
251808,
},
["轉化：薩格拉斯之血"] = {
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
["埃亞卓斯測試 - 談笑自身"] = {
213272,
},
["線索指派員"] = {
213280,
213285,
225474,
},
["魔焰散射"] = {
213292,
},
["為榮耀而戰！"] = {
213289,
},
["製造火花"] = {
213293,
219297,
},
["Commander Area Trigger"] = {
213295,
},
["Cancel Commander Ping Aura"] = {
213296,
},
["烤肉"] = {
213297,
262246,
},
["砍樹"] = {
213301,
219181,
289638,
},
["正義的憤慨"] = {
213304,
},
["狡詭之眼"] = {
213305,
},
["豐盛的排餐"] = {
213308,
},
["飛往亞夏曼之殞"] = {
213310,
213317,
213321,
213322,
},
["Iadreth Ping - Escort Complete"] = {
213311,
},
["獸后咆哮"] = {
213312,
},
["測試熊鴉"] = {
213315,
},
["幻夢之林角鷹獸"] = {
213318,
213319,
213330,
213332,
},
["生存失敗"] = {
213323,
},
["引爆：秘法光球"] = {
213390,
},
["飛往幻夢之林"] = {
213335,
213336,
225016,
},
["封鎖"] = {
213343,
259711,
302004,
355153,
1217192,
1217196,
1217197,
1218099,
1218100,
1218101,
1271771,
1271774,
1272150,
1272151,
1286085,
1293179,
1308090,
},
["腐化之懼出生"] = {
213345,
},
["Suramar Demon Reaction Ping - Citizen"] = {
213348,
},
["熊鴉儀式"] = {
213351,
},
["回憶演員視覺效果"] = {
213352,
},
["撼地猛擊"] = {
213354,
213355,
213356,
},
["求生專家"] = {
213362,
},
["夢境傳奇難度計時器"] = {
213364,
},
["變更舞步"] = {
213365,
},
["攔路的啃石卓格巴視覺效果"] = {
213366,
},
["停止跳舞"] = {
213367,
},
["野性戰鬥德魯伊對話"] = {
213368,
},
["鶴癒"] = {
213370,
213373,
},
["取消跳舞"] = {
213371,
},
["解散回憶"] = {
213372,
},
["回憶互動光環波數1"] = {
213374,
},
["給我滾過來"] = {
213375,
},
["雷鳴射擊"] = {
213379,
},
["儀式失敗"] = {
213383,
235036,
311898,
},
["製造混濁烈酒"] = {
213388,
},
["散落陷阱"] = {
213396,
213401,
213402,
213406,
213412,
},
["遊蕩的靈魂"] = {
259485,
259616,
269834,
269840,
273825,
280204,
326404,
340516,
},
["混濁烈酒"] = {
213408,
},
["魔體轉化"] = {
213410,
321453,
},
["納拉雷克斯的成果"] = {
213419,
},
["觸手重擊"] = {
213420,
},
["靈魂精華"] = {
450595,
450596,
1233447,
1284646,
1293072,
1293091,
},
["奈辛瓦里營地反應"] = {
213425,
},
["掃擊爆破"] = {
213426,
360076,
360161,
360165,
360206,
360209,
367747,
},
["人造傷害"] = {
213428,
219655,
226829,
},
["移除物品"] = {
213429,
},
["啃食之鷹"] = {
213431,
},
["戰鬥蟲2（天角）"] = {
213433,
},
["戰鬥蟲1（河鬃）"] = {
213439,
},
["戰鬥蟲3（石暗）"] = {
213440,
},
["佐奇克向下跳"] = {
213446,
},
["Imp Despawn Timer"] = {
213452,
},
["回憶光環"] = {
213454,
1225806,
1225807,
},
["Ping Thalyssra（Scenes from a Memory）"] = {
213455,
},
["Memory Interact Aura Wave 2"] = {
213459,
},
["Memory Interact Aura Wave 3"] = {
213461,
},
["移除偽裝"] = {
232769,
},
["天角砲轟行動"] = {
213467,
213474,
241897,
},
["Memory Interact Aura Wave 4"] = {
213468,
},
["老陳的防禦"] = {
213471,
},
["耍猴戲"] = {
213472,
},
["製作鑽石"] = {
213482,
},
["惡魔之視"] = {
213486,
},
["摧毀惡魔"] = {
213488,
},
["熊鴉死亡"] = {
213489,
},
["酒沫鬍鬚"] = {
213494,
213495,
214372,
214373,
},
["搭船"] = {
213507,
257788,
257789,
258957,
262440,
287703,
287709,
287749,
287750,
},
["受詛咒的船員"] = {
213522,
213523,
213530,
249930,
},
["治療勇戰者"] = {
213524,
},
["粉碎船員"] = {
213533,
},
["龍死光環"] = {
213536,
},
["血腥釘刺"] = {
213537,
},
["取回摩那斯的鑰匙"] = {
213558,
},
["劇毒迴旋"] = {
1316351,
1316352,
1316353,
1316811,
},
["Drake Dead Aura Effect（2）"] = {
213561,
},
["Kill Credit: \"Estate Jewelery: Haute Claw-ture\""] = {
213562,
},
["Kill Credit: Murloc Finale"] = {
213563,
},
["秘法末日"] = {
213569,
},
["海狗急奔"] = {
213580,
213581,
213584,
213588,
213590,
},
["尖嘯衝擊"] = {
213582,
238590,
},
["腐化轟炸"] = {
213585,
213586,
213591,
213592,
},
["召喚創世之柱"] = {
213589,
},
["面具"] = {
213601,
1231362,
},
["Kill Credit: Arrexis Note Found"] = {
213603,
},
["暗影召集"] = {
213637,
213639,
},
["復活騎士"] = {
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
["引爆樹苗"] = {
213615,
},
["神殿危機"] = {
213616,
213675,
228497,
},
["Despawn Door"] = {
213618,
214818,
},
["殘忍切割"] = {
213620,
},
["玄牛門生"] = {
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
["洗淨靈魂"] = {
213654,
},
["製造：靈動絕釀"] = {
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
["窒息織網"] = {
373027,
373048,
373085,
395306,
},
["靈動絕釀"] = {
354540,
},
["現身"] = {
213668,
213683,
243010,
285810,
323871,
355701,
355845,
355906,
1220772,
1264221,
},
["傳送：艾洛岱的保險庫"] = {
213681,
},
["日盲術"] = {
213682,
},
["召喚幼蛛"] = {
241494,
265613,
265616,
420028,
},
["Millhouse Intro Conversation"] = {
213695,
},
["Cosmetic Arcane Lightning"] = {
213696,
},
["群獸之吼"] = {
213697,
213698,
214996,
214998,
},
["Wave 4 Timeout Aura"] = {
213700,
},
["提供召喚的餐點"] = {
213704,
225715,
225722,
},
["End Arcane Communion"] = {
213705,
},
["Kill Credit:Ly'leth Lunastre"] = {
213706,
},
["Despawn All Memories"] = {
213707,
},
["裝備綠色海綿劍"] = {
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
["天命和機運飲血光環"] = {
213721,
},
["幼蛛毒液"] = {
213741,
},
["鐵鱗"] = {
213742,
},
["顫動狂沙"] = {
213743,
},
["Mana Wine Kill Credit"] = {
213751,
},
["白虎門生"] = {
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
["燃逝"] = {
450148,
},
["爬行混合體"] = {
213766,
},
["紅鶴門生"] = {
213767,
213774,
213775,
},
["Spawn Creeping Horror"] = {
213773,
213776,
},
["召喚元素生物"] = {
213783,
403268,
},
["暴飲暴食"] = {
213787,
273803,
},
["冒泡的水"] = {
213794,
240480,
},
["手槍"] = {
213819,
391046,
391819,
},
["奇怪的充能戒指"] = {
213821,
},
["強力尖嘯"] = {
213822,
241876,
},
["吞噬之顎"] = {
213823,
},
["撕肉躍襲"] = {
213824,
},
["帶著包包"] = {
213834,
},
["微弱儀式法陣"] = {
213837,
},
["幽光的恩典"] = {
213838,
},
["耀眼烈焰"] = {
213840,
},
["舉起手槍"] = {
213845,
},
["開槍"] = {
213848,
},
["幽光保衛者"] = {
213849,
},
["磨齒啃咬"] = {
213851,
213856,
},
["酣戰忘我"] = {
213857,
213858,
280748,
342139,
1262232,
1262233,
1279777,
},
["Kill Credit: Focus Taken"] = {
213880,
},
["Kyrtos Finale Cosmetic Phase"] = {
213881,
},
["測試火球"] = {
213892,
},
["歡迎光臨亞夏曼之殞"] = {
213906,
},
["頑固意志"] = {
213907,
213908,
214374,
214376,
216424,
},
["召喚怨靈/女妖"] = {
213912,
},
["法術反彈"] = {
213915,
},
["Memories Apply Interact Shader"] = {
213917,
},
["Raise Horseman Frost Aura"] = {
213919,
213920,
},
["The Shrine in Peril - Abandon"] = {
213922,
},
["Immortal Soul: Illidan Client-Side Scene - Altruis"] = {
213923,
},
["Fangs of the Devourer Demon React Aura"] = {
213925,
},
["Raise Horseman - Aura"] = {
213932,
215201,
217693,
220847,
},
["魚叉揮擊"] = {
213933,
},
["召喚蘿絲‧智水"] = {
213937,
214307,
},
["和黯牙同行"] = {
213939,
213940,
213968,
214609,
},
["Talking Head Intro（What Lies in Moonfall）"] = {
213941,
},
["蘿絲‧智水召喚中止光環"] = {
213943,
226404,
},
["前往法拉納爾"] = {
213944,
213945,
},
["召喚可琳"] = {
213948,
},
["General Trigger 20"] = {
213949,
},
["Corine Tracker"] = {
213950,
},
["General Trigger 21"] = {
213952,
},
["Remove Corine Tracker"] = {
213953,
},
["端盤子"] = {
213954,
},
["Q:42430開始"] = {
213957,
},
["呼叫坐騎"] = {
213960,
270237,
270239,
1220959,
},
["座狼進食"] = {
213961,
},
["Millhouse Summon Conversation"] = {
213964,
},
["召喚米歐浩斯‧曼納斯頓"] = {
213966,
},
["米歐浩斯‧曼納斯頓在附近"] = {
213967,
},
["幻影刺客"] = {
213986,
216883,
},
["跛行突襲"] = {
213988,
},
["遭破壞的開關"] = {
213989,
213996,
},
["穿鑿裂片"] = {
213990,
},
["重擊大門"] = {
213997,
291852,
},
["烏鴉俯衝"] = {
214001,
214002,
},
["詭異之夜"] = {
214023,
214024,
},
["氣味路徑"] = {
214025,
214026,
},
["沉迷"] = {
214029,
},
["微弱魔法"] = {
214030,
},
["Let it Go v2"] = {
214031,
},
["Kill Credit: Daio Challenge Won"] = {
214059,
},
["夢魘出生"] = {
214065,
},
["亞魯涅斯衝鋒低語半小時計時器"] = {
214074,
},
["Arcane Energy Barrier Aura"] = {
214075,
},
["亞魯涅斯衝鋒低語"] = {
214077,
},
["Kill Credit: Seal A"] = {
214084,
},
["Kill Credit: Seal B"] = {
214085,
},
["Kill Credit: Seal C"] = {
214086,
},
["Scene: Moonfall Intro"] = {
214097,
},
["召喚亞魯涅斯衝鋒兔子"] = {
214098,
},
["前往法隆納"] = {
214099,
},
["Grapple Gun Visual"] = {
214101,
},
["Warm Up For Frost Mage Acquisition Scenario"] = {
214106,
},
["Abandon Quest - Frost Mage"] = {
214107,
214108,
},
["能力掩護"] = {
214111,
},
["Millhouse Artifact Vault Conversation"] = {
214113,
},
["全身浸酒"] = {
214118,
},
["Millhouse Artifact Vault Conversation 2"] = {
214132,
},
["扛著酒桶"] = {
214133,
},
["漩渦炸彈"] = {
214145,
},
["鬃牛群"] = {
214146,
},
["Boost 2.0 [Warrior] - Full Rage"] = {
214148,
},
["Push Quest: Moonfall Holdout"] = {
214172,
214174,
},
["幽魂視野"] = {
214175,
},
["帶領鬃牛"] = {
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
1214180,
},
["Dummy Test Spell"] = {
214192,
},
["Valewalker Transition Guardian Aura"] = {
214193,
},
["暗影圓環"] = {
314536,
314569,
},
["依法而治"] = {
1249271,
1327766,
},
["三位一體"] = {
214205,
},
["艾瑟‧智水閒置循環"] = {
214207,
},
["艾瑟‧智水移動循環"] = {
214211,
225676,
},
["Summon Tormentor 01（Imp Minion）"] = {
214214,
},
["Summon Tormentor 02（Imp Minion）"] = {
214215,
},
["Summon Tormentor 03（Imp Minion）"] = {
214217,
},
["Summon Tormentor 04（Imp Minion）"] = {
214218,
},
["Summon Tormentor（Satyr Boss）"] = {
214219,
},
["夜井守護"] = {
214221,
},
["弧光刃"] = {
262907,
262926,
},
["VO Trigger"] = {
214234,
},
["水桶幻象"] = {
214242,
},
["Immortal Soul: Illidan Client-Side Scene - Kayn"] = {
214243,
},
["巨大儀式結界"] = {
214246,
},
["抑魔結界啟動"] = {
214247,
},
["Alha'ara Summoning Conversation"] = {
214250,
},
["Alha'ara Triggers Spirits"] = {
214258,
},
["耗盡靈魂"] = {
214261,
},
["惡魔處決"] = {
214270,
},
["惡魔誘惑"] = {
214271,
},
["牧西吉格舞"] = {
214272,
},
["施法中"] = {
214277,
214283,
221485,
355066,
355080,
355082,
},
["一小攤油漬"] = {
214280,
214281,
},
["伊利達瑞的領袖：伊利達瑞敬禮"] = {
214282,
},
["艾瑟‧智水站立循環"] = {
214285,
},
["Conversation: Signal Flare"] = {
214287,
},
["裝備打撈的武器"] = {
214290,
},
["Alha'ara Raises Brinebeard"] = {
214291,
},
["祖母在此"] = {
214293,
},
["Millhouse Random Conversation Trigger"] = {
214306,
},
["取消艾瑟召喚"] = {
214309,
},
["Conversation - TH - Entrance"] = {
214314,
},
["Kill Credit: Emmarel Shadewarden"] = {
214317,
},
["Conversation - TH - Withered Stage 2"] = {
214318,
},
["Restless Sea Victory Reward（Shrine 02）"] = {
214319,
},
["Conversation - TH - One Switch Stage 2"] = {
214321,
},
["穿梭時光"] = {
214324,
},
["暗邪伏擊"] = {
214328,
214339,
214346,
214348,
215215,
215219,
215253,
},
["Ping Snaggle"] = {
214329,
},
["Scepter of Tides AFK Aura"] = {
214330,
},
["Hunter - Mech Pet Chat"] = {
214331,
},
["惡魔傳送門施放"] = {
214332,
},
["Moose Round-Up Area Trigger Entered"] = {
214333,
214347,
231608,
231609,
},
["關注浪潮"] = {
214334,
},
["Hunter - Treble Arrives"] = {
214343,
},
["Ping Guardians"] = {
214344,
307843,
312028,
312075,
314887,
},
["追隨者：拉格瓦德‧龍裔"] = {
214353,
},
["追隨者：芬娜‧比昂多特"] = {
214354,
},
["射出縛錘彈"] = {
214357,
214542,
214544,
220419,
},
["惡魔上鉤拳"] = {
214358,
},
["魔霜之戒"] = {
214359,
214364,
},
["Bolas Launcher Test"] = {
214360,
},
["Orathis Holding Seed Visual"] = {
214362,
},
["Warm Up Assassination Rogue Acquisition Scenario"] = {
214363,
228927,
},
["刺客之刃"] = {
214368,
},
["秘法之道魔典"] = {
214370,
},
["唯我獨行：惡魔傳送門"] = {
214378,
},
["查看木箱"] = {
214379,
},
["追隨者：斯維根‧暗氅"] = {
214381,
},
["追隨者：海姆達爾"] = {
214382,
},
["追隨者：鐵矮人"] = {
214383,
},
["追隨者：依米倫王"] = {
214384,
},
["追隨者：索林姆"] = {
214385,
},
["追隨者：霍迪爾"] = {
214386,
},
["埃雷達爾傳送離開"] = {
214390,
},
["混入其中"] = {
214391,
345716,
},
["催眠凝視"] = {
214401,
},
["谷行守護者光環"] = {
214393,
},
["鹽鬍子復活"] = {
214395,
},
["Conversation - TH - Ruin Entrance"] = {
214398,
},
["瓦戈斯傳送出外"] = {
214400,
},
["Stellagosa Guardian + Scene Aura"] = {
214402,
},
["瑪瑟里頓之力"] = {
214404,
},
["Conversation - TH - Jump End"] = {
214405,
},
["召喚谷行守護者"] = {
214406,
},
["維持召喚：谷行守護者"] = {
214407,
},
["雷霆躍擊"] = {
214408,
214409,
},
["酒罈滿溢"] = {
214428,
},
["Conversation - Arrived at Meryl"] = {
214432,
},
["風暴守衛者"] = {
214440,
},
["惡魔傳送門召喚"] = {
214442,
},
["Conversation - TH - Door Instructions Stage 2"] = {
214446,
},
["犄角痛擊"] = {
214448,
214453,
},
["蛛群"] = {
214450,
},
["心碎哭嚎"] = {
214461,
},
["Conversation - Alodi Talk - Dogs - JMC"] = {
214465,
},
["Conversation - Alodi Talk - Upper Area - JMC"] = {
214466,
},
["Conversation - Alodi Talk - Cliff - JMC"] = {
214467,
},
["踏上風裂小徑"] = {
214468,
},
["Ping Raging Tempests"] = {
214470,
},
["重力踐踏"] = {
214472,
},
["Conversation - TH - Enter Arachnid Section Stage 5"] = {
214474,
},
["燃焰縛錘彈"] = {
214476,
220467,
},
["Energize（Longer, DNT）"] = {
214487,
},
["啃食夢魘"] = {
214488,
214490,
},
["夢魘靈魂"] = {
214497,
},
["Conversation - Boss Defeated"] = {
214498,
},
["Kill Credit: Unseen Protection"] = {
214504,
},
["繁星回音"] = {
214508,
214519,
},
["Ping Ebonhorn"] = {
214509,
},
["隱身惡魔"] = {
214510,
},
["移除屏障"] = {
214512,
220011,
334801,
1218640,
1235643,
1235644,
},
["腥紅之月"] = {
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
["智慧迷霧"] = {
214516,
},
["芬利的衣著"] = {
214517,
},
["夢魘長矛"] = {
214529,
},
["狼魂遠行"] = {
214530,
},
["唯我獨行：木箱爆炸摩"] = {
214531,
},
["Confrontation at the Black Temple: Teleport to the Black Temple Scenario - Altruis Version"] = {
214536,
},
["召喚縛錘彈發射器"] = {
214537,
214538,
219123,
},
["Conversation - Alodi Talk - Flying To Scenario - JMC"] = {
214546,
},
["翻地"] = {
214552,
},
["Abandon Bolas Quest"] = {
214554,
},
["召喚男爵"] = {
214555,
},
["男爵就在附近"] = {
214556,
},
["Corine Escort Combat Ping"] = {
214558,
},
["Cancel Summon Aura"] = {
214562,
},
["Hunter - Rush Arrives"] = {
214563,
},
["Despawn Corine"] = {
214568,
},
["激怒符角牛"] = {
214580,
214590,
},
["抓住佛史托克"] = {
214585,
},
["Cancel/Complete Scene - Verstok's Capture"] = {
214586,
},
["嚴寒護甲"] = {
289400,
},
["Arcane Channeling - Credit Scenario"] = {
214592,
},
["Ritual Level 1"] = {
214595,
},
["衛地衝鋒"] = {
214596,
214597,
},
["投擲炸魚桶"] = {
214598,
},
["Ritual Level 2"] = {
214600,
},
["Ritual Level 3"] = {
214602,
},
["乾草叉"] = {
214603,
},
["虛空賦能"] = {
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
["巨大儀式法術條"] = {
214607,
},
["預先破碎海岸天體盒"] = {
214608,
226036,
},
["火大！"] = {
214613,
275370,
455062,
},
["秘法能量陷阱"] = {
214615,
254084,
},
["夢境精華"] = {
214616,
214623,
424666,
},
["追蹤者沉睡"] = {
214617,
},
["潰爛腐化"] = {
214618,
383599,
383602,
383603,
383766,
383768,
},
["秘法能量陷阱符文"] = {
214619,
},
["酋長的堅韌"] = {
214624,
},
["暗焰爆發"] = {
1257799,
},
["粉碎箭"] = {
214629,
},
["Arcane Energy Trap Aura"] = {
214630,
},
["Decal Bug"] = {
214635,
},
["紅霧"] = {
214638,
},
["縛錘彈發射器座位"] = {
214639,
},
["Despawn Iadreth"] = {
214640,
},
["召喚前往黑暗神廟的傳送門。"] = {
214642,
},
["酋長的疲勞"] = {
214648,
},
["男爵守護者"] = {
214650,
},
["九重冰"] = {
214664,
},
["突擊"] = {
219588,
226069,
262588,
262783,
341435,
341436,
355834,
368644,
368646,
378934,
},
["祝福"] = {
214667,
223220,
227727,
227728,
278680,
333946,
340421,
455059,
},
["木樁穿刺"] = {
214669,
},
["小鼓"] = {
214674,
},
["鋒銳利牙"] = {
214675,
214676,
258798,
},
["顯示真面目"] = {
214677,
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
["煙霧掩護"] = {
214682,
},
["卡德加守護者"] = {
214684,
},
["脆弱鱗甲"] = {
214691,
},
["共鳴鱗甲"] = {
214693,
214698,
},
["惡魔伏擊傳送門"] = {
214695,
},
["秘法鑰匙"] = {
214696,
},
["惡魔傳送門抵達爆炸"] = {
214699,
},
["惡魔傳送門爆炸"] = {
214701,
},
["掉落鑰匙"] = {
214702,
326839,
326841,
326842,
326843,
326844,
326845,
329250,
329251,
},
["夢魘衝擊救助者"] = {
214706,
},
["遠古種子"] = {
214708,
1257875,
1257906,
1276152,
},
["Vandros Cosmetic Channel"] = {
214709,
},
["魔化之握與傳送"] = {
214730,
214751,
},
["The Fangs of Ashamane - Abandon"] = {
214722,
214724,
214727,
},
["摧毀神器：亞夏曼之牙"] = {
214725,
},
["登艦"] = {
214728,
268925,
271618,
},
["Conversation - Fel Ambush"] = {
214729,
},
["黯翼幻象"] = {
214733,
},
["撕碎者之牙"] = {
214736,
},
["找到法師"] = {
214741,
},
["黑爾布萊無限標記"] = {
214742,
},
["星昇術"] = {
388849,
},
["頭目現身場景：冰霜法師"] = {
214758,
},
["召喚鼓"] = {
214759,
},
["將自身設為擊鼓階段"] = {
214760,
},
["Cancel/Complete Scene - Frost Mage Boss Reveal"] = {
214762,
},
["製造一疊秘典"] = {
214763,
},
["製造精美的餐具"] = {
214764,
},
["製造薩莉瑟拉的長袍"] = {
214765,
},
["收集中"] = {
214766,
221238,
221250,
233060,
233885,
258249,
258250,
258252,
258288,
258290,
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
292180,
296433,
298960,
301108,
301658,
311162,
315433,
333938,
333989,
335400,
335798,
346449,
374608,
387540,
388727,
389150,
389899,
391134,
394442,
396468,
399000,
399001,
399015,
400125,
406306,
407417,
407741,
408064,
409086,
410726,
410809,
411785,
452698,
1283568,
1283683,
1283698,
1286607,
1286668,
1286671,
1289501,
1290282,
1294043,
1294625,
1300039,
1303020,
1306080,
1306085,
1306088,
1306089,
1306374,
1306701,
1307416,
1307770,
1308133,
1310407,
1310788,
1310823,
1311631,
1312747,
},
["收集到的卷軸"] = {
214767,
},
["鏡相：「遠古秘密」標準完成"] = {
214768,
},
["米歐浩斯守護者移除"] = {
214770,
},
["擊鼓召喚到威脅值名單"] = {
214772,
},
["Conversation - Lose the Staff"] = {
214773,
},
["哈卡爾現身"] = {
214774,
},
["傳送：離開埃雷達爾界域"] = {
214778,
},
["Conversation - Get Out of Eredar Realm"] = {
214780,
},
["孵化蜘蛛卵"] = {
214781,
266139,
},
["取消暫時光環"] = {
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
["孵化幼蛛"] = {
214787,
214792,
},
["Scrolls Conversation"] = {
214788,
},
["警覺"] = {
214793,
},
["彎劍斬擊"] = {
214794,
269996,
274957,
277300,
},
["混沌戰刃"] = {
214795,
},
["血腥刃擊"] = {
214797,
214801,
214967,
},
["因格瓦嚎叫"] = {
214802,
},
["絲瓦拉的慟哭"] = {
214803,
},
["啟動菲阿多拉信標"] = {
214805,
},
["安格博妲輓歌"] = {
214807,
},
["特大號閃亮小馬"] = {
214813,
},
["蹲下使用引導"] = {
214819,
},
["Complete Conversation"] = {
214822,
217774,
227830,
227836,
242827,
245541,
250343,
},
["冥獄越移"] = {
214824,
},
["蟲苔"] = {
214825,
214827,
},
["Jeremy's Test Area Trigger"] = {
214833,
},
["Confrontation at the Black Temple: Step 01 Completed Conversation - Part 1"] = {
214835,
},
["燃燒束縛"] = {
214873,
},
["夢魘野獸"] = {
214876,
},
["緊纏迷霧"] = {
214878,
225797,
},
["人格轉移"] = {
214880,
215065,
},
["未啟動的傀儡"] = {
214881,
},
["雙重人格"] = {
214882,
215066,
},
["Confrontation at the Black Temple: Malevolence's Door Beam"] = {
214885,
},
["黑暗神廟的對峙：魔眼光束 [馬爾]"] = {
214886,
},
["黑暗神廟的對峙：阿卡瑪捉往了伊利達瑞"] = {
214888,
},
["閃電圈套"] = {
214889,
},
["召喚通往魔錘號的傳送門。"] = {
214890,
},
["黑暗神廟的對峙：傳送到魔錘號。"] = {
214891,
},
["Thal'kiel's Chatter - Dreadstalker"] = {
214902,
228747,
},
["飢狂巨顎"] = {
214903,
},
["嚙魂者"] = {
214904,
},
["血肉焦炙者"] = {
214906,
},
["Thal'kiel's Chatter - Dreadstalker BLOCKER"] = {
214908,
228746,
},
["噬魂者"] = {
214909,
340348,
363324,
363331,
368566,
415010,
},
["戈德林之怒"] = {
214910,
},
["始祖之牙"] = {
214911,
},
["厄索克之繫"] = {
214912,
},
["格哈尼爾之華"] = {
214913,
},
["風行矢"] = {
214915,
},
["荒野神靈之語"] = {
214916,
},
["強力法刃"] = {
214918,
},
["由法而生"] = {
214919,
},
["漫行者之韌"] = {
214920,
},
["烈風痛擊"] = {
214922,
},
["白銀之觸"] = {
214923,
},
["聖光不撓"] = {
214924,
},
["禁咒之火"] = {
214925,
},
["晦暗低語"] = {
214927,
},
["殺手絕不失手"] = {
214928,
},
["軍團之刃"] = {
214930,
},
["風暴守護者之力"] = {
214931,
},
["海潮之流"] = {
214933,
382039,
},
["薩奇爾的餘力"] = {
214935,
},
["九煉成鋼"] = {
214937,
},
["堅定禦壁"] = {
214939,
},
["煉獄火之握"] = {
214940,
},
["Thal'kiel's Chatter - Dreadstalker Summon"] = {
214941,
228745,
},
["梅里斯現身"] = {
214942,
},
["Thal'kiel's Chatter - Enslave Demon"] = {
214944,
},
["Thal'kiel's Chatter - Enslave Demon BLOCKER"] = {
214945,
},
["Thal'kiel's Chatter - Enslave Demon Summon"] = {
214946,
},
["Thal'kiel's Chatter - Eye of Kilrogg"] = {
214947,
},
["Thal'kiel's Chatter - Eye of Kilrogg BLOCKER"] = {
214948,
},
["Thal'kiel's Chatter - Eye of Kilrogg Summon"] = {
214949,
},
["Thal'kiel's Chatter - Demonic Gateway BLOCKER"] = {
214950,
},
["Thal'kiel's Chatter - Demonic Gateway"] = {
214951,
},
["Thal'kiel's Chatter - Demonic Gateway Summon"] = {
214952,
},
["斯維根之怒"] = {
214954,
},
["戰鬥追蹤"] = {
214955,
},
["敵對守衛"] = {
214959,
},
["Kill Credit: Ebyssian Flashback"] = {
214960,
},
["Invisible Damage Reduction"] = {
214963,
},
["DK暗影引導"] = {
214973,
},
["Death Knight beam"] = {
214978,
227814,
},
["追隨者：大法師卡雷克"] = {
214986,
},
["取消偽裝"] = {
214987,
392120,
},
["吞食生者"] = {
214999,
215000,
215018,
},
["看守者之鴞"] = {
214994,
},
["勇士：阿卡瑪"] = {
215001,
},
["Thal'kiel's Chatter - Ritual of Summoning  BLOCKER"] = {
215002,
},
["Thal'kiel's Chatter - Ritual of Summoning Summon"] = {
215003,
},
["Thal'kiel's Chatter - Ritual of Summoning"] = {
215004,
},
["Conversation - Vrykul Missing"] = {
215006,
},
["陷捕惡魔犬"] = {
215007,
215010,
},
["追隨者：大法師莫德菈"] = {
215009,
},
["轉向中"] = {
215012,
452007,
},
["冰霜法師任務完成"] = {
215019,
215095,
215520,
},
["削肉"] = {
215025,
449567,
},
["Demon Illusion Spawn Cosmetic"] = {
215026,
},
["Deactivated Construct Cosmetic Freeze"] = {
215039,
},
["飢餓不止"] = {
215041,
215059,
215063,
},
["假人肉施法"] = {
215044,
},
["頑強的電路"] = {
215045,
},
["秘法施展全面"] = {
215046,
},
["能量光環狀態01"] = {
215048,
},
["撕裂掃擊"] = {
215056,
},
["扛著石頭"] = {
215060,
322718,
},
["鐵爪"] = {
215061,
},
["召喚肉塊"] = {
215067,
298804,
298809,
298817,
},
["柴克泰瑞特里克斯的號令"] = {
215069,
},
["Entrance - Scent Trail"] = {
215071,
},
["Second Half - Scent Trail"] = {
215080,
},
["假人衝鋒"] = {
215082,
},
["避戰後躍"] = {
215084,
},
["對話：諾格弗格"] = {
215085,
215086,
},
["扛著雌鹿"] = {
215087,
},
["吃肉塊"] = {
215088,
},
["命運駕馭者"] = {
215157,
},
["實驗"] = {
215093,
},
["納珍塔斯的脊椎"] = {
227201,
227203,
},
["傳送：離開艾洛岱的保險庫"] = {
215097,
},
["任務完成：谷行守護者的重擔"] = {
215108,
},
["弒君之刃"] = {
215113,
215114,
215115,
},
["勇士：暗影阿卡瑪"] = {
215116,
},
["勇士：懷惡族母"] = {
215117,
},
["Conversation: Noggenfogger"] = {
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
["勇士：『受難者』奧翠司"] = {
215129,
},
["勇士：凱恩‧日怒"] = {
215133,
},
["[DNT]Holding Pearl"] = {
215135,
},
["提供細砂"] = {
215136,
},
["勇士：雅夏‧鴉曲"] = {
215138,
},
["Long Channel"] = {
215141,
},
["前往新達拉然"] = {
215144,
},
["Cosmetic - Kneel and Read"] = {
215145,
},
["穩定中"] = {
215146,
215147,
233342,
284298,
284739,
284742,
284975,
360173,
1217320,
1219667,
},
["勇士：珂娃絲‧血棘"] = {
215148,
},
["坐著喝"] = {
215150,
},
["追隨者：米歐浩斯‧曼納斯頓"] = {
215152,
},
["Arrive in Hub With Seed"] = {
215153,
},
["脈能蟲誘餌"] = {
215154,
},
["投擲魚人"] = {
215156,
215161,
295723,
388563,
388572,
},
["追隨者：秘法元素"] = {
215164,
},
["分塊打"] = {
215166,
},
["肉塊髒亂血池"] = {
215167,
},
["追隨者：羅樊德威"] = {
215168,
},
["追隨者：伊薩菈‧薇莉絲"] = {
215171,
},
["Jeremy's Test Decal"] = {
215180,
},
["長矛挑射"] = {
215185,
259603,
259608,
},
["咕呱啦呣呱啦！"] = {
215186,
223412,
},
["Gut Fish - Visual"] = {
215190,
},
["奇怪的寶石"] = {
227164,
},
["鏡相蜘蛛網"] = {
215197,
215198,
},
["冰霜符文卷軸"] = {
215199,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
