local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["迅速的琥珀"] = {
434538,
},
["精湛的琥珀"] = {
434539,
},
["多用途的琥珀"] = {
434540,
},
["致命的翡翠"] = {
434541,
},
["迅速的翡翠"] = {
434542,
},
["精湛的翡翠"] = {
434543,
},
["多用途的翡翠"] = {
434544,
},
["致命的瑪瑙"] = {
434545,
},
["迅速的瑪瑙"] = {
434546,
},
["精湛的瑪瑙"] = {
434547,
},
["多用途的瑪瑙"] = {
434548,
},
["致命的紅寶石"] = {
434549,
},
["迅速的紅寶石"] = {
434550,
},
["精湛的紅寶石"] = {
434551,
},
["多用途的紅寶石"] = {
434552,
},
["致命的藍寶石"] = {
434553,
},
["迅速的藍寶石"] = {
434554,
},
["精湛的藍寶石"] = {
434555,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 3 (RPS)"] = {
434556,
},
["[DNT] RP Chat Bubble on Kalecgos"] = {
434557,
},
["爬行者的蛋"] = {
434558,
},
["多用途的藍寶石"] = {
434563,
},
["[DNT] Spider Vehicle"] = {
434564,
},
["發射蛛網"] = {
434571,
1232646,
},
["Adjust Credit [DNT]"] = {
434572,
},
["推動空的推車"] = {
434575,
},
["Reset Credit [DNT]"] = {
434580,
},
["礦池"] = {
434581,
448314,
},
["Cancel Defense Scene [DNT]"] = {
434585,
},
["[DNT] Spiderling Summon"] = {
434590,
434591,
434592,
},
["[DNT] RP Chat Bubble on Shaw"] = {
434594,
},
["[DNT] Self Web Spinning"] = {
434596,
},
["Defense Blocker [DNT]"] = {
434597,
},
["[DNT] RP Chat Bubble on Emberthal"] = {
434601,
},
["[DNT] Summon Vehicle"] = {
434605,
436212,
},
["Teleport Down [DNT]"] = {
434616,
},
["風暴禿鼻鴉羽毛"] = {
434625,
},
["[DNT] Mask Carved"] = {
434626,
454569,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 5 (RPS)"] = {
434629,
},
["Event if Ch3 Q02a/b Both Accepted [DNT]"] = {
434641,
435225,
},
["礦泉水浴"] = {
434646,
434647,
434648,
},
["[DNT] Summon Nerubian"] = {
434658,
},
["Jump to Random Location [DNT]"] = {
434660,
},
["Cosmetic Blue Aura [DNT]"] = {
434663,
},
["View Telescope [DNT]"] = {
434665,
},
["死靈飛鏢"] = {
434673,
},
["[DNT] Drink Tray"] = {
434685,
},
["偵察兵之懼"] = {
434686,
},
["偵察兵之勇"] = {
434687,
},
["砸落蜜酒"] = {
434692,
},
["風暴禿鼻鴉眷顧"] = {
461868,
},
["野蠻碎擊"] = {
434697,
434702,
},
["帶著土靈"] = {
434699,
434719,
434720,
},
["Cancel Carry Earthen [DNT]"] = {
434716,
},
["澤克維爾"] = {
434718,
463425,
464114,
470782,
},
["(DNT) Swirling Debris"] = {
434729,
},
["[DNT] Summon Rock Elementals"] = {
434730,
},
["阿茲-卡罕特費洛蒙"] = {
434733,
434977,
434978,
434980,
434981,
434982,
434983,
443240,
443248,
443295,
},
["感官敏銳"] = {
434734,
440798,
441951,
},
["P2 Health Trigger"] = {
434735,
434976,
},
["大廚的讚美"] = {
434743,
434745,
},
["投擲椅子"] = {
434756,
434758,
},
["[DNT] Summon Elemental Visual"] = {
434759,
},
["[DNT] Aggro Ping"] = {
434760,
434810,
434811,
434812,
},
["天啟演說"] = {
434769,
434770,
},
["窮凶惡極"] = {
434773,
},
["肉食比賽"] = {
449268,
458129,
458458,
470667,
},
["摧毀蛛網"] = {
434781,
434783,
434785,
442227,
442243,
},
["爆炸花粉"] = {
434784,
},
["Ground Credit [DNT]"] = {
434787,
},
["Large Credit [DNT]"] = {
434788,
},
["Play ATU Client Scene"] = {
434789,
434809,
474185,
},
["Flying Credit [DNT]"] = {
434790,
},
["Play ATU ARTC part 2"] = {
434791,
},
["共鳴彈幕"] = {
439347,
},
["探險者協會套繩"] = {
434794,
443458,
444733,
444734,
444738,
444739,
446021,
459223,
1217163,
1220720,
1220722,
1247736,
},
["[DNT] Cancel Minigame"] = {
434795,
446037,
},
["蟲刺反彈"] = {
434798,
446036,
},
["[DNT] Passenger Ping"] = {
434820,
434823,
},
["Attack Blocker [DNT]"] = {
434825,
},
["Cancel Attack Blocker [DNT]"] = {
434826,
},
["10.2.5 HSAnn - HS Spell  - Wounded"] = {
434836,
},
["10.2.5 HSAnn - HS Minion  - Transform - Charged Devilsaur"] = {
434840,
},
["[DNT] 11.0 Z1 - Max Level - 01B - Phasing Undo"] = {
434845,
},
["Generic - WAHammer"] = {
434847,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Triage Conversation"] = {
434850,
},
["[DNT] 11.0 Z1 - Max Level - Triage Conversation Ends"] = {
434853,
},
["[DNT] Void Zone - Teleport - Game - With Fall"] = {
434861,
},
["[DNT] Void Zone - Teleport - Game - With Glide"] = {
434862,
},
["緊急登陸！"] = {
434863,
},
["[DNT] Fall - Land- Explosion"] = {
434866,
},
["[DNT] 11.0 Z1 - Max Level - Lufsela Cornered"] = {
434870,
},
["[DNT] Void Zone - Ride Squad Leader Vehicle"] = {
434872,
},
["[DNT] Webbed Up Visual"] = {
434873,
},
["[DNT] 11.0 Z1 - Max Level - Lufsela Recruitment Conversation Ends"] = {
434874,
},
["工作引導搭配鎬"] = {
434875,
},
["[DNT] Player Vehicle Aura - Barrel"] = {
434878,
},
["[DNT] Ride Party Leader"] = {
434879,
},
["星辰炸彈"] = {
434894,
434908,
434972,
434975,
1215075,
1215085,
},
["[DNT] Teleport to Party Leader"] = {
434885,
},
["測試物品B"] = {
434895,
434897,
434899,
},
["[DNT] Barrel Glider"] = {
434902,
},
["DNT In the game!"] = {
434911,
},
["Zirix Credit [DNT]"] = {
434917,
},
["終結吉里克斯！"] = {
434918,
},
["未校準電擊"] = {
434921,
435516,
},
["最近電擊過"] = {
434925,
},
["Void Swirl Visual [DNT]"] = {
434952,
},
["[DNT] Lufsela Guardian"] = {
434955,
},
["[DNT] Lufsela Guardian Aura"] = {
434956,
},
["[DNT] 11.0 Z1 - Max Level - 01C - Phasing Undo"] = {
434958,
},
["不動如山"] = {
434970,
437152,
456303,
},
["P3 Health Trigger"] = {
434984,
434985,
},
["嗅聞松露"] = {
434989,
},
["[DNT] 11.0 Z1 - Max Level - 01D - Phasing Undo"] = {
434991,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Phasing Undo"] = {
434992,
},
["[DNT]Generic One-off Heart Visual"] = {
434997,
},
["高級肉排"] = {
434998,
434999,
435000,
435003,
435004,
},
["[DNT] Hold"] = {
435019,
1216187,
1216857,
1217007,
1217319,
},
["[DNT] Absorb Time"] = {
435026,
},
["Event if Ch3 Q08a/b Both Completed or ready to hand in [DNT]"] = {
435089,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Fly and Talk Conversation"] = {
435090,
},
["[DNT] 11.0 Z1 - Shraubendre Corkscrew (RPS)"] = {
435092,
},
["(DNT) dont use"] = {
435094,
},
["碾碎黏土磚"] = {
435096,
},
["無擁有者"] = {
435114,
},
["[DNT]Feral Beetle Dig Visual"] = {
435121,
},
["主廚特調香料"] = {
435129,
435311,
},
["好吃"] = {
435135,
},
["深入機器 - 放棄"] = {
435140,
},
["深入機器 - 放棄 - 傳送"] = {
435142,
},
["[DNT] Bronze Hands"] = {
435170,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Phasing Undo"] = {
435171,
435554,
},
["[DNT] Spark"] = {
435172,
},
["[DNT] Growing"] = {
435174,
},
["[DNT] Timerunning Spawn"] = {
435176,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Despawn Clones"] = {
435181,
},
["[DNT] Champion of Eternus"] = {
435182,
},
["[DNT] Summon Eternus"] = {
435183,
},
["[DNT]Niffen Researcher"] = {
435184,
},
["Shadow Whirl Visual"] = {
435194,
},
["[DNT] Fall - Land - Explosion - Damage"] = {
435202,
},
["Waterworks - Wax Left Destruction Credit [DNT]"] = {
435207,
},
["[DNT] Unwind Injury - Cover"] = {
435209,
},
["[DNT] Void Zone - Teleport with Facing Script Effect"] = {
435216,
},
["Sloshmuck Wet Impact Dummy"] = {
435220,
},
["[DNT] Helm Credit - Dragonkin"] = {
435229,
},
["洞察的褻瀆石"] = {
435488,
},
["召喚ZZ-01-47"] = {
435231,
435236,
441581,
441582,
441753,
441754,
},
["破懼錘"] = {
435238,
435240,
435242,
},
["腐爛狂亂"] = {
435239,
},
["達格蘭投影啟動"] = {
435264,
},
["11.0 Z2 - CH3 - Q8 - 達格蘭投影製造"] = {
435266,
},
["Cosmetic Swirl"] = {
435267,
},
["暴力上鎖"] = {
435274,
1254729,
},
["Carrying Plank [DNT]"] = {
435277,
},
["Carrying Plank B [DNT]"] = {
435281,
},
["Shadowvein Power Substation Activation Credit [DNT]"] = {
435284,
},
["坦克調整器"] = {
435285,
1266066,
1266073,
},
["Kill Credit and Summon"] = {
435303,
},
["擴散暗影"] = {
435304,
435309,
},
["Eternal Flame Corrupted [DNT]"] = {
435306,
},
["聖光突進"] = {
435308,
441804,
453563,
1248158,
1263800,
1263801,
1263802,
1263804,
},
["Speech Client Scene"] = {
435315,
},
["[DNT] Speech Client Scene - Unit Kill Credit"] = {
435316,
},
["極致的褻瀆石"] = {
435500,
},
["飄渺的褻瀆石"] = {
435501,
},
["耐久的血石"] = {
435550,
435551,
},
["鍍金的瓶子"] = {
435323,
},
["紋刻寶石切割器"] = {
435324,
},
["裝飾用鏡片"] = {
435325,
},
["大理石"] = {
435326,
},
["顛倒稜鏡"] = {
435327,
},
["怪力撞擊"] = {
435341,
445123,
445290,
},
["元素聚焦鏡片"] = {
461180,
},
["稜彩空無石"] = {
436023,
},
["捕獲的星輝"] = {
460527,
460529,
},
["阿爾加琥珀稜石"] = {
435337,
},
["阿爾加翡翠稜石"] = {
435338,
},
["阿爾加紅寶石稜石"] = {
435339,
},
["[DNT] Play Faerin Rallying Speech RTC"] = {
435340,
},
["混合蜂蜜和黏土"] = {
435347,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Totem Backpack (RPS)"] = {
435364,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Remove Totem (RPS)"] = {
435365,
},
["時間風暴"] = {
435366,
438549,
},
["與迫擊砲互動"] = {
435368,
},
["阿爾加瑪瑙稜石"] = {
435369,
},
["阿爾加藍寶石稜石"] = {
435370,
},
["輝光放大鏡"] = {
435371,
},
["咒法裂片"] = {
435373,
},
["右手放大鏡"] = {
435375,
},
["說書人眼鏡"] = {
435377,
},
["延展指環"] = {
435379,
},
["延展墜飾"] = {
435380,
},
["土靈工藝戒指"] = {
435384,
},
["土靈工藝護符"] = {
435385,
},
["立方體之瀆"] = {
438874,
},
["無星之夜"] = {
435405,
435411,
435413,
435414,
436705,
438113,
440709,
},
["抓住敵人"] = {
435412,
},
["壓力上升中…"] = {
435416,
},
["上升中…"] = {
435421,
},
["藍色選項"] = {
435422,
},
["Fuse Warning [DNT]"] = {
435424,
},
["[DNT] Override Honey In Hands"] = {
435429,
},
["[TCC]"] = {
435433,
},
["水晶變更"] = {
435434,
},
["[DNT] 11.0 Z1 - Max Level - 04B - Pilgrim Saved (RPS)"] = {
435435,
},
["Battery Ping [DNT]"] = {
435436,
435497,
435498,
},
["生成假死（爬滿昆蟲）"] = {
435438,
},
["Battery Visible [DNT]"] = {
435441,
},
["放下火焰蜂蜜"] = {
435456,
},
["燼釀蜜酒桶"] = {
435458,
},
["最佳拍檔"] = {
435460,
1257559,
},
["(DNT) Cancel Aura - Cinderbrew Keg"] = {
435464,
},
["(DNT) Nerubian Burrow Explosion"] = {
435480,
},
["絲鍊編織者"] = {
439897,
},
["[DNT] Area Target Aura"] = {
435483,
},
["鐵熔炸彈"] = {
435485,
},
["王室之血"] = {
435486,
435534,
436606,
436663,
436664,
436665,
436666,
436671,
436677,
440676,
},
["胡蓓塔的哨子"] = {
435490,
},
["祝你好運！"] = {
435494,
436686,
},
["書籍裝訂"] = {
435503,
},
["一瓶燼釀蜜酒"] = {
435504,
435505,
451970,
},
["Apply Override Button (DNT)"] = {
435507,
},
["[DNT] NPC Credit"] = {
435508,
},
["Exclamation>Talk [DNT]"] = {
435517,
},
["Conversation Aura: Talk/Laugh/Exclaim [DNT]"] = {
435518,
},
["引導：烹飪（阿拉希平底鍋）"] = {
435519,
},
["Random Picker [DNT]"] = {
435521,
465280,
},
["塗抹蜂蜜藥膏"] = {
435528,
},
["靈猴守護"] = {
435533,
},
["[DNT] 11.0 Z1 - Max Level - 03 Phasing"] = {
435553,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Undo All (RPS)"] = {
435555,
},
["看到裂湖的降落區域"] = {
435559,
},
["散播愛！"] = {
435560,
435566,
435567,
439517,
452705,
},
["巨顎啃噬"] = {
435568,
},
["[DNT] Cinderbrew Bomb"] = {
435588,
},
["歡呼吧！"] = {
435622,
436958,
442482,
442483,
},
["真菌緊束"] = {
435633,
},
["[DNT] Blow Up!"] = {
435639,
},
["[DNT] Shoot Bomb"] = {
435640,
},
["燼火爆炸！"] = {
435797,
435804,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Phasing Undo"] = {
435738,
},
["對話 - 備戰第1部"] = {
435787,
},
["對話 - 備戰第2部"] = {
435790,
},
["持續對話"] = {
435795,
},
["取消持續對話光環"] = {
435796,
},
["取消所有對話與光環"] = {
435798,
},
["神聖火焰轟炸"] = {
435799,
},
["對話 - 備戰第3部"] = {
435805,
},
["權宜之計"] = {
435807,
1285691,
},
["頭罩 - 備戰第3部"] = {
435808,
},
["頭罩 - 備戰第2部"] = {
435809,
},
["頭罩 - 備戰第1部"] = {
435810,
},
["茂盛真菌花"] = {
435812,
},
["頭罩 - 法林家族"] = {
435814,
},
["對話 - 法林家族"] = {
435815,
},
["毀滅事件"] = {
435817,
},
["誘滴草"] = {
435821,
},
["錐頭草"] = {
435822,
},
["祝綻花"] = {
435823,
},
["對話 - 法林帝國"] = {
435824,
},
["頭罩 - 法林帝國"] = {
435825,
},
["阿拉索之矛"] = {
435826,
},
["茂盛誘滴草"] = {
435829,
},
["茂盛錐頭草"] = {
435830,
},
["茂盛祝綻花"] = {
435834,
},
["茂盛阿拉索之矛"] = {
435836,
},
["結晶真菌花"] = {
435838,
},
["變異真菌花"] = {
435840,
},
["輻射真菌花"] = {
435843,
},
["對話 - 安杜因桌遊"] = {
435845,
},
["頭罩 - 安杜因桌遊"] = {
435846,
},
["含孢真菌花"] = {
435850,
},
["偽裝真菌花"] = {
435851,
},
["對話 - 安杜因桌遊第2部"] = {
435852,
},
["頭罩 - 安杜因桌遊第2部"] = {
435853,
},
["對話 - 安杜因桌遊第3部"] = {
435855,
},
["頭罩 - 安杜因桌遊第3部"] = {
435856,
},
["結晶誘滴草"] = {
435857,
},
["變異誘滴草"] = {
435858,
},
["輻射誘滴草"] = {
435859,
},
["偽裝誘滴草"] = {
435860,
},
["含孢誘滴草"] = {
435861,
},
["結晶錐頭草"] = {
435862,
},
["跳傘降落"] = {
435863,
},
["變異錐頭草"] = {
435864,
},
["輻射錐頭草"] = {
435865,
},
["偽裝錐頭草"] = {
435866,
},
["含孢錐頭草"] = {
435867,
},
["結晶祝綻花"] = {
435870,
},
["輻射祝綻花"] = {
435871,
},
["偽裝祝綻花"] = {
435872,
},
["含孢祝綻花"] = {
435873,
},
["對話 - 安杜因暴風城"] = {
435875,
},
["頭罩 - 安杜因暴風城"] = {
435876,
},
["結晶阿拉索之矛"] = {
435877,
},
["輻射阿拉索之矛"] = {
435878,
},
["偽裝阿拉索之矛"] = {
435879,
},
["含孢阿拉索之矛"] = {
435880,
},
["燃燒薰香"] = {
435883,
1271538,
1271548,
},
["對話 - 安杜因怒西昂"] = {
435887,
},
["頭罩 - 安杜因怒西昂"] = {
435888,
},
["耗費時間"] = {
435987,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall CDI Swap (RPS)"] = {
435988,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig CDI Swap (RPS)"] = {
435989,
},
["Parasitic Infestation Jump Dummy"] = {
435990,
},
["經驗老到的水兵"] = {
436005,
},
["[DNT] Conversation Begin"] = {
436010,
},
["天啊！"] = {
436012,
},
["[DNT] Conversation Finish"] = {
436015,
},
["[DNT] PvP Pit Recovery Stun Aura"] = {
436016,
},
["聖光險棋"] = {
436019,
448612,
457033,
457040,
457332,
},
["[DNT] Anvil Spark"] = {
436021,
436022,
},
["獵人之鍊"] = {
436029,
436049,
436052,
436062,
436173,
436174,
436213,
436215,
436223,
436224,
436231,
436232,
436233,
436234,
436241,
436242,
436243,
436244,
443253,
443778,
443780,
443782,
443789,
},
["召喚遊戲棋子0"] = {
436034,
},
["偵察兵維夏姆 - 生成光環"] = {
436038,
},
["召喚敵方棋子1"] = {
436040,
457035,
457335,
},
["宣傳「除蟲帽」"] = {
436045,
},
["聖爆術"] = {
436051,
448427,
},
["神聖襲擊"] = {
436054,
436056,
436057,
436060,
449190,
},
["[DNT] Keg Leg Pose"] = {
436055,
},
["Arcane Debuff [DNT]"] = {
436058,
},
["獵人進擊"] = {
436061,
436063,
436144,
436225,
436226,
436227,
436235,
436236,
436237,
436245,
436247,
436248,
},
["TalkNoSheathe>TalkNoSheathe [DNT]"] = {
436066,
},
["Conversation Aura: TalkNoSheathe/Exclamation [DNT]"] = {
436067,
},
["[DNT] Salty Sima Pose"] = {
436071,
},
["生成弩砲箭矢"] = {
436077,
440713,
},
["[DNT] Pincushion Pose"] = {
436079,
},
["建立羈絆之縛"] = {
436088,
436089,
},
["鮑布萊茲的守護者"] = {
436086,
436092,
},
["[DNT] Jib Pirate Pose"] = {
436087,
},
["解除羈絆之縛"] = {
436090,
},
["[DNT] Gretchen Pose"] = {
436093,
},
["留下遊戲棋子"] = {
436095,
448594,
448767,
},
["已放置神聖之火"] = {
436099,
},
["Holding Healthstone [DNT]"] = {
436101,
},
["Fel Cosmetic [DNT]"] = {
436102,
},
["Burrow Spawn [DNT]"] = {
436105,
463265,
},
["Generic Beam [DNT]"] = {
436109,
1282569,
},
["冒泡的水波砲"] = {
436110,
},
["Sandstorm Beam [DNT]"] = {
436111,
461619,
},
["[DNT] Cosmetic Lightning Beam"] = {
436113,
},
["莫名碎化"] = {
436118,
436121,
436125,
436839,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall Rename (RPS)"] = {
436119,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig Rename (RPS)"] = {
436120,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall Axe Swap (RPS)"] = {
436123,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig Hammer Swap (RPS)"] = {
436126,
},
["煙霧照明彈"] = {
436127,
},
["羈絆恩澤"] = {
436159,
},
["破土鎬"] = {
436134,
436151,
},
["Arcane Missile [DNT]"] = {
436140,
},
["大地湧流"] = {
436148,
},
["索林姆之力"] = {
436152,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Weapon Swaps (RPS)"] = {
436154,
},
["敵方行動"] = {
436155,
457070,
457391,
},
["比手畫腳…"] = {
436160,
},
["Jaina Teleport [DNT]"] = {
436163,
449029,
},
["Screen Shake [DNT]"] = {
436169,
},
["坑道鑽孔機"] = {
436170,
},
["籠罩於暴怒費洛蒙"] = {
436175,
441623,
},
["一瓶暴怒費洛蒙"] = {
441670,
456629,
},
["[DNT] Barrel Glider - Gravity Force"] = {
436184,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Post RTC (RPS)"] = {
436185,
},
["Very Dead [DNT]"] = {
436187,
},
["[DNT] Trigger RTC"] = {
436196,
},
["[DNT] RP Spawn Trigger"] = {
436199,
},
["凶狠踐踏"] = {
436246,
459230,
1238091,
},
["[DNT] Spawn Jump"] = {
436206,
439065,
1217329,
1217363,
},
["[DNT] Vehicle Anim"] = {
436210,
},
["Vehicle Power Bar [DNT]"] = {
436218,
436221,
436259,
},
["施放佇列：鐵爐堡禦護"] = {
436219,
},
["切換棋子"] = {
436222,
},
["[DNT[ Vomit"] = {
436253,
},
["劇毒鯖魚"] = {
443991,
443994,
443996,
443997,
},
["雷尼拉什之窺"] = {
436260,
},
["暗黑烈焰"] = {
436265,
436267,
},
["你獲勝了！"] = {
436266,
},
["你輸了嗎？"] = {
436268,
448539,
458005,
},
["你輸了！"] = {
436270,
457582,
457583,
},
["轟隆甦醒"] = {
436275,
},
["Transform: Visage -> Dragon (Eternus, Infinite) [DNT]"] = {
436290,
},
["[DNT] Infinite Breath"] = {
436291,
},
["水面張力"] = {
436294,
},
["[DNT] Kobold Carry"] = {
436296,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Summoning Conversation Triggers (RPS)"] = {
436297,
},
["[DNT] Alt Skip - Teleport"] = {
436299,
},
["塗抹元素藥膏"] = {
436302,
436845,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Remove Summoning Conversation Triggers (RPS)"] = {
436303,
},
["聖光推進"] = {
436305,
455669,
},
["聖光靴子"] = {
436313,
436317,
436318,
},
["聖光衝鋒"] = {
436314,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Rook Ritual Approach Convo (RPS)"] = {
436315,
},
["重新施加聖光強化"] = {
436319,
},
["[DNT] Da'kash Idle Pose"] = {
436320,
},
["[DNT] Time Anomaly"] = {
436328,
},
["[DNT]Summon"] = {
436331,
1246967,
},
["[DNT] Trigger RP"] = {
436337,
},
["極致產能"] = {
436339,
},
["泰坦鑄造框架"] = {
436340,
},
["吞食礦物"] = {
436341,
460840,
},
["艾澤萊晶岩激盪"] = {
436344,
452128,
},
["Kill Credit - XSmall [DNT]"] = {
436350,
},
["遺忘已久的記憶寶石"] = {
436352,
},
["見證最後一刻"] = {
436354,
},
["Memory Gem Visual"] = {
436357,
},
["指示陷阱帽菇"] = {
436361,
},
["[DNT]Summon Bloodfeasters"] = {
436362,
},
["[DNT] Void Zone Tutorial Proc Aura"] = {
436363,
},
["[DNT] Void Zone Tutorial - Use Item Kill Credit"] = {
436369,
},
["[DNT] Abandon Q6"] = {
436384,
},
["[DNT] 11.0 Z1 - Max Level - 06A - Trigger Sparring (RPS)"] = {
436388,
},
["[DNT] Void Zone Tutorial Complete"] = {
436389,
},
["[DNT] Alliance Movie + Port"] = {
436396,
},
["[DNT] 11.0 Z1 - Max Level - 07A - Trainee Rename (RPS)"] = {
436397,
},
["啊！"] = {
436401,
},
["[DNT] Detection Aura"] = {
436402,
458897,
},
["[DNT] Summon Ghost"] = {
436406,
442544,
},
["Summon Spiders on Egg Trap [DNT]"] = {
436407,
},
["[DNT] Ghost Spawn Spell"] = {
436409,
},
["[DNT] 11.0 Z1 - Max Level - Fight Circle Chosen (RPS)"] = {
436410,
},
["[DNT] Kobold Back Dynamite"] = {
436411,
},
["[DNT] Ghost Copy Appearance"] = {
436415,
},
["偽裝費洛蒙"] = {
436416,
},
["Kobyss Killed [DNT]"] = {
436417,
436418,
},
["Bowblayze Armaments [DNT]"] = {
436423,
439063,
1250977,
},
["[DNT] Revived Spell"] = {
436424,
},
["抽取寶石覆寫"] = {
436522,
},
["崩解之沙覆寫"] = {
436525,
},
["復仇之憶"] = {
436584,
},
["金錢大砲"] = {
436592,
436598,
436599,
436600,
436624,
436977,
436978,
436989,
},
["[DNT] Damage Proc Value Print"] = {
436593,
},
["[DNT] Coin Ricochet"] = {
436594,
},
["哥布林膠水火箭"] = {
436601,
436602,
436604,
},
["[DNT] Captain Hozen Idle"] = {
436607,
},
["[DNT] Big Jim Idle"] = {
436613,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL1 (RPS)"] = {
436615,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL2 (RPS)"] = {
436616,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL3 (RPS)"] = {
436617,
},
["(DNT) Kill Credit: Burrow Collapsed"] = {
436618,
},
["草叢偽裝"] = {
436625,
436632,
436648,
436744,
436747,
436754,
436798,
443073,
443074,
},
["[DNT]Wayward Niffen Kill Creddit"] = {
436628,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B1 (RPS)"] = {
436629,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B2 (RPS)"] = {
436630,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B3 (RPS)"] = {
436631,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B0 (RPS)"] = {
436633,
},
["[DNT] Starter Pirate Gear - Offhand"] = {
436635,
},
["教學導覽對話"] = {
436636,
436638,
},
["燃燒彈射"] = {
436637,
436646,
436647,
436662,
437857,
},
["[DNT] Wargame Tutorial pt 1 kill credit"] = {
436639,
},
["(DNT) Wargame: Knight Spell Override"] = {
436649,
},
["[DNT]Ping Niffen to Talk"] = {
436650,
},
["射擊硬幣"] = {
436654,
},
["撤退任務持續時間"] = {
436656,
},
["[DNT] Learn Timerunning Utility Spells"] = {
436658,
},
["(DNT) Wargame: Cleric Spell Override"] = {
436659,
},
["(DNT) Wargame: Castle Spell Override"] = {
436660,
},
["呆滯飄然"] = {
436661,
},
["投擲火焰蜂蜜"] = {
436681,
},
["告訴敵人開始行動"] = {
436682,
},
["Nav Aura [DNT]"] = {
436683,
},
["[DNT] Invis Transform"] = {
436684,
},
["肆虐尖刺"] = {
436697,
436698,
436745,
436746,
436769,
},
["兇惡的珠寶匠底座 - 升級"] = {
436701,
436702,
436725,
436726,
436727,
1280773,
1280775,
1280776,
},
["兇惡的珠寶匠底座 - 不再升級"] = {
436703,
},
["吉吉掃描"] = {
436721,
},
["達格蘭投影 - 影脈動力站"] = {
436729,
},
["[DNT] Cosmetic Bite"] = {
436733,
},
["[DNT] Cosmetic Bite (Jump)"] = {
436734,
},
["[DNT] RP Detection Aura"] = {
436738,
1238032,
},
["法力精華"] = {
436740,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Shield (RPS)"] = {
436752,
},
["死無對證"] = {
436753,
},
["<DNT> Teleport"] = {
436756,
439607,
440200,
440284,
440302,
445008,
445009,
445010,
445011,
447493,
449041,
451057,
463308,
1223508,
1228300,
1228307,
1240261,
1270978,
1270984,
1270986,
1270987,
1300070,
1300498,
1311617,
1311621,
1311623,
1311625,
},
["[DNT] Sonic Channel RP"] = {
436760,
436761,
436767,
},
["On Quest Accept - Korgran"] = {
436765,
},
["[DNT]Taking it to go"] = {
436772,
},
["[DNT] Maintain Stasis"] = {
436773,
},
["[DNT]Wrapping it up"] = {
436774,
},
["蜘蛛腿"] = {
436775,
},
["奇襲"] = {
436776,
436786,
441273,
},
["Void Crystal [DNT]"] = {
436780,
1218397,
},
["感染蟲群"] = {
436781,
436782,
436783,
},
["[DNT] Cosmetic Explosion"] = {
436788,
},
["Holding Bottle [DNT]"] = {
436790,
},
["Holding Mead Mug [DNT]"] = {
436791,
439015,
442720,
457734,
},
["On Quest Accept - Urtago"] = {
436797,
},
["Liquefy"] = {
440883,
},
["[DNT] Override Button 2"] = {
436803,
},
["大聲歡呼"] = {
436808,
},
["Infusing Honey [DNT]"] = {
436809,
},
["Carrying Keg [DNT]"] = {
436810,
},
["[DNT] Harmot Elemental Channel"] = {
436811,
},
["貢獻破碎的殘骸"] = {
436814,
436815,
},
["[DNT] Hold Earth Magic"] = {
436832,
464183,
464185,
},
["[DNT] Summon Elemental"] = {
436838,
465313,
1285463,
1285464,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Rifle (RPS)"] = {
436840,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Ranged - Fire (RPS)"] = {
436842,
},
["Vignette Jump Aura [DNT]"] = {
436843,
},
["Vignette Send Event Spawn [DNT]"] = {
436847,
},
["切換飛行風格"] = {
436854,
459987,
459988,
460002,
460003,
},
["腐朽引導注意"] = {
436857,
},
["Raining Gold Visual (DNT)"] = {
436860,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Rifle (RPS)"] = {
436871,
},
["休眠的寶石"] = {
436875,
},
["強力翡翠"] = {
436878,
},
["強化瑪瑙"] = {
436879,
},
["強化紅寶石"] = {
436880,
},
["強化藍寶石"] = {
436881,
},
["奇怪的轟隆聲"] = {
436883,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Shield (RPS)"] = {
436884,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Sword (RPS)"] = {
436885,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Axe (RPS)"] = {
436886,
},
["Accept Ping [DNT]"] = {
436887,
439635,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Sword (RPS)"] = {
436888,
},
["Vignette Boss Rumble [DNT]"] = {
436894,
},
["Play Convo [DNT]"] = {
436898,
},
["攫苦絲線"] = {
436905,
436911,
436921,
},
["坑道入口"] = {
436913,
436983,
451993,
},
["Strange Rumbling Visual [DNT]"] = {
436918,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Axe (RPS)"] = {
436924,
},
["交織"] = {
436925,
},
["過場首領存活檢查[HCR]"] = {
436947,
},
["On Quest Accept - Fallside Outpost -  Q11"] = {
436948,
},
["Warband Bank Summon CD Reduction 1 (DNT)"] = {
436955,
},
["[DNT] Award Approval"] = {
436962,
437453,
},
["[DNT] Bullet Ricochet"] = {
436965,
},
["挖掘綠皮菇朋友"] = {
436967,
},
["Strange Rumble Periodic Aura [DNT]"] = {
436974,
},
["Warband Bank Summon CD Reduction 2 (DNT)"] = {
436976,
},
["阿拉希工具"] = {
436988,
},
["蘇芮基戰旗"] = {
436991,
436994,
436995,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Crate 01"] = {
436992,
},
["[DEPRECATED][DNT] Random Summon Cover"] = {
437000,
},
["[DNT] Ushering"] = {
437006,
},
["螃蟹籠子"] = {
437012,
437015,
},
["逮到了！"] = {
437013,
},
["卡罕提戰旗"] = {
437019,
437020,
437021,
},
["Nerubian Swarmer - Carry Mine [DNT]"] = {
437022,
},
["Temp Explosion [DNT]"] = {
437026,
},
["[DNT] Portal to Paw'don Village"] = {
437036,
},
["[DNT] 11.0 Z1 - Max Level - 06A - Go Away Aura (RPS)"] = {
437037,
},
["[DNT] Acquire Renewed Proto-Drake"] = {
437039,
},
["[DNT] Acquire Windborne Velocidrake"] = {
437040,
},
["[DNT] Acquire Highland Drake"] = {
437041,
},
["[DNT] Acquire Cliffside Wylderdrake"] = {
437042,
},
["溺水生命"] = {
437044,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Chosen (RPS)"] = {
437045,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Rifle (RPS)"] = {
437047,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by 2H (RPS)"] = {
437048,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by S&B (RPS)"] = {
437049,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Unarmed (RPS)"] = {
437050,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Fight Circle (RPS)"] = {
437051,
},
["燭光！"] = {
437052,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Ranged - Load (RPS)"] = {
437056,
},
["阿拉希兒童"] = {
437060,
437080,
1303863,
},
["[DNT] Dragonriding Tutorial 1"] = {
437061,
},
["黏滑再生"] = {
437062,
},
["[DNT] Containment - Cover - Gliding"] = {
437066,
},
["山脈之力"] = {
437068,
},
["綠皮菇朋友"] = {
437069,
437196,
},
["閱讀設計圖"] = {
437076,
437085,
},
["天光一閃"] = {
437079,
},
["[DNT] Containment - Aura"] = {
437081,
},
["[DNT] Dragonriding Tutorial 2"] = {
437082,
},
["[DNT] Containment - Gliding Force"] = {
437083,
},
["[DNT] Dragonriding Tutorial 3"] = {
437088,
},
["Cosmetic Channel - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
437091,
},
["[DNT] Dragonriding Tutorial 4"] = {
437094,
},
["投擲膠水"] = {
437096,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 01 (RPS)"] = {
437098,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 02 (RPS)"] = {
437099,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 03 (RPS)"] = {
437100,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 04 (RPS)"] = {
437101,
},
["奧姆里克的角色扮演對話泡泡"] = {
437109,
},
["桶腿的砲擊"] = {
437112,
437113,
437117,
437126,
437128,
437133,
437135,
437136,
},
["華爾拉亞修練"] = {
437111,
},
["暗域行者的角色扮演對話泡泡"] = {
437115,
},
["力量爆發"] = {
437118,
437121,
},
["[DNT] Dragonriding Alt Skip"] = {
437119,
},
["卡德加的角色扮演對話泡泡"] = {
437120,
},
["死亡信使"] = {
440422,
441511,
},
["渴望"] = {
437124,
437153,
},
["Hates nerubians [DNT]"] = {
437130,
},
["Hates kobyss [DNT]"] = {
437131,
},
["朝玩家揮手"] = {
437137,
1239781,
},
["挖掘藍皮菇朋友"] = {
437139,
},
["挖掘紅皮菇朋友"] = {
437140,
},
["藍皮菇朋友"] = {
437141,
438702,
},
["紅皮菇朋友"] = {
437142,
438800,
453024,
},
["[DNT] Korgran Lantern"] = {
437145,
},
["[DNT] Keg Leg's Cannonade Exclusion Aura"] = {
437150,
},
["[DNT] Beat Up"] = {
437154,
469607,
},
["校正控制臺！"] = {
437155,
437973,
},
["鎖緊管路！"] = {
437156,
437947,
},
["[DNT] Korgran Horn"] = {
437157,
},
["查看讀數！"] = {
437158,
437975,
},
["釋放壓力！"] = {
437159,
437977,
},
["修理完成"] = {
437160,
},
["學習法術：波利‧羅傑"] = {
437164,
},
["[DNT] Korgran Shutdown"] = {
437166,
},
["Conversation: NPCs Move"] = {
437178,
443366,
},
["[DNT] Spotlight On Me"] = {
437208,
},
["群情雞憤"] = {
437273,
437274,
437279,
437282,
437290,
441225,
441226,
},
["[DNT] Horde Movie + Port"] = {
437288,
},
["[DNT] Portal to Honeydew Village"] = {
437297,
},
["[DNT] Client - Harvestbot - Rush"] = {
437298,
437408,
},
["Summary Text [DNT]"] = {
437308,
},
["抽取毒腺"] = {
437318,
},
["女王之禍"] = {
437343,
463273,
463276,
470503,
},
["虛空魅影"] = {
1235278,
1235279,
},
["迅捷彈藥包"] = {
437373,
},
["[DNT] Jetpack"] = {
437414,
461893,
461999,
1219056,
},
["[DNT] Rigged Chest Stalker"] = {
437422,
},
["蛛網擺盪"] = {
437447,
437448,
},
["點心袋"] = {
437460,
437591,
},
["[DNT] Cleaning Mug"] = {
437466,
444817,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Complete - Horde (RPS)"] = {
437484,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Complete - Alliance (RPS)"] = {
437485,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Started - Horde (RPS)"] = {
437486,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Started - Alliance (RPS)"] = {
437488,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Conversations - Start (RPS)"] = {
437492,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Conversations - End (RPS)"] = {
437493,
},
["達格蘭投影 - 任務接受 - 影脈動力站"] = {
437494,
},
["變形元素"] = {
437655,
437727,
437750,
437979,
438390,
438484,
},
["掠奪的標幣袋"] = {
437507,
},
["掠奪的標幣箱"] = {
437510,
},
["學習法術：銀色潮汐戰馬"] = {
437516,
},
["學習法術：皇家海羽鸚鵡"] = {
437517,
},
["活性劇毒"] = {
452278,
454044,
},
["可捕捉"] = {
437578,
},
["[DNT] Duck Boss Summon"] = {
437599,
},
["格蘭洛克"] = {
439955,
},
["劫掠模範生"] = {
437606,
},
["[DNT] 11.0 Z1 - Max Level - 07 - Stray Kill Credit (RPS)"] = {
437608,
},
["清除瓦礫"] = {
437612,
},
["Pulling Overgrowth KC [DNT]"] = {
437623,
},
["拔除蔓生植物"] = {
437624,
437626,
},
["聖落之地信號煙火"] = {
437643,
},
["無懼號信號煙火"] = {
437636,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Small"] = {
437675,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Medium"] = {
437676,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Large"] = {
437678,
},
["[PH] Explosive"] = {
437687,
},
["震顫猛擊"] = {
438512,
438515,
447273,
447275,
},
["戰鬥寶箱"] = {
437771,
437772,
},
["氣態哀愁"] = {
437777,
437798,
438814,
438815,
438816,
438817,
438818,
438819,
},
["(DNT) Kill Credit: Log Entry Found"] = {
437782,
},
["微粒化"] = {
1221110,
1225444,
1226334,
1231092,
1246120,
},
["聖光連環火網"] = {
437815,
},
["[DNT] Client - Airship Bombardment"] = {
437816,
437946,
},
["0.6秒時達到0%"] = {
437826,
},
["[DNT] Containment Knockback - Cover"] = {
437827,
},
["[DNT] Containment Knockback - Knockback"] = {
437828,
},
["11.0 Z2 - 最高等級 - CH3 - Q3 - 吉吉的除汙裝置"] = {
437836,
441586,
},
["除汙光束"] = {
437842,
},
["Timer [DNT]"] = {
437895,
1252182,
},
["Get New Job [DNT]"] = {
437940,
},
["Fail Job [DNT]"] = {
437941,
},
["[DNT] Teleport - Distract - Face Center of Map"] = {
437942,
},
["[DNT] Break My Leg"] = {
437945,
},
["電弧發射器"] = {
437962,
},
["[DNT] Player Spawn Mount - Cancel Aura"] = {
437966,
},
["水兵"] = {
438007,
},
["飢饞嚎叫"] = {
438012,
458073,
},
["聖光之殤"] = {
438015,
},
["點心時間"] = {
438025,
438593,
438651,
1227444,
1227695,
},
["大副"] = {
438029,
},
["水手"] = {
438037,
},
["Rannan and the party are heading to the island [DNT]"] = {
438067,
},
["暮光殘殺"] = {
438139,
438141,
438153,
438245,
440685,
1237106,
1237107,
1237108,
},
["召喚啃燭者"] = {
438174,
},
["[DNT] Timerunning Safe Zone"] = {
438209,
},
["Shadowvein - Rubble Cleared Credit [DNT]"] = {
438213,
},
["礦坑推車指示"] = {
438242,
},
["蟲群之王"] = {
438247,
},
["[DNT]Peaceful Beetle"] = {
438251,
},
["強化掌旗者"] = {
438253,
440978,
},
["派對繼續嗨下去！"] = {
438264,
},
["[DNT] On Fire!"] = {
438265,
446266,
},
["[DNT] Fire Trail"] = {
438278,
},
["召喚毛球"] = {
438281,
438284,
},
["Ping Orb [DNT] (reuse)"] = {
438311,
},
["[DNT]Niffen Kill Credit Spell"] = {
438315,
},
["災變無序"] = {
460629,
},
["[PH] Antitoxin"] = {
438359,
},
["[DNT] Out of Bounds!"] = {
438373,
443719,
452667,
},
["傳送門：銀月城"] = {
438381,
1224058,
},
["生命佳釀"] = {
439354,
439399,
},
["[DNT] Match Quest Started"] = {
438411,
},
["[DNT] Match Quest Ended"] = {
438412,
},
["[DNT] Daily Bonus Quest Started"] = {
438417,
},
["[DNT] Daily Bonus Quest Ended"] = {
438418,
},
["煉獄噴焰器計時光環"] = {
438444,
438500,
},
["煉獄噴焰器砲塔"] = {
438445,
},
["逆轉施法騎乘座位1"] = {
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
1303444,
},
["饑渴撕咬"] = {
438471,
438945,
438949,
438950,
439200,
},
["遊絲猛襲"] = {
438473,
438954,
438958,
438959,
},
["警戒厲嚎"] = {
438476,
438494,
438495,
439040,
439046,
439059,
},
["煉獄噴焰器"] = {
438483,
},
["桶腿的船員戰利品名望"] = {
438485,
},
["震顫感應"] = {
438486,
},
["對戰中"] = {
438492,
449843,
449844,
450207,
450208,
450209,
450210,
462978,
462979,
462981,
463060,
465179,
465180,
1232997,
1232998,
1232999,
1233000,
1233001,
1233002,
1254065,
1254072,
1262399,
1263844,
1264641,
1301573,
},
["湖中女士"] = {
438496,
},
["厚切內臟"] = {
438504,
438632,
438657,
456764,
},
["瑞南和圖貝洛斯對泰坦寶珠興致勃勃。"] = {
438509,
},
["寶珠互動失敗"] = {
438510,
},
["寶珠互動成功"] = {
438511,
},
["[PH] Pheromones"] = {
438518,
438616,
},
["暴力費洛蒙"] = {
438519,
},
["樂樂"] = {
439953,
},
["Rainstorm [DNT]"] = {
438559,
468770,
},
["時光奔走者之握"] = {
438566,
},
["飛行訓練"] = {
438573,
},
["飛彈目標"] = {
438577,
},
["石中鏟"] = {
438578,
},
["發信號給珂蕾絲特菈"] = {
438580,
},
["顫音"] = {
438582,
},
["[DNT] Honey Barrel Spawn Cosmetics/Trigger"] = {
438585,
},
["腳踏實地"] = {
438590,
438591,
},
["烈火滿溢"] = {
438595,
438624,
},
["流血戳刺"] = {
438599,
1242153,
},
["[DNT] Flight Aura Removals"] = {
438610,
470273,
470513,
},
["Itchy Waters Warning Visual"] = {
438613,
},
["[DNT] Sessile"] = {
438614,
},
["[DNT]Niffen Ride Vehicle"] = {
438617,
},
["可抵禦風暴的帆船"] = {
438791,
438836,
},
["[DNT]Niffen Exit Spell"] = {
438621,
},
["增幅！"] = {
438622,
464119,
466364,
473555,
473641,
473748,
1216111,
1216122,
1216230,
1216262,
},
["劇毒割裂"] = {
438675,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Spawn Aura"] = {
438627,
},
["示好之觸"] = {
438630,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Spawn Spell"] = {
438631,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shed Treasure"] = {
438655,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shrink Aura"] = {
438661,
},
["[DNT] Summon Bees Passive"] = {
438663,
438665,
},
["NPC Teleport [DNT]"] = {
438666,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shrink and Damage"] = {
438668,
},
["Abort Conversation + Reset Choice [DNT]"] = {
438670,
1248673,
},
["黑色敗血症"] = {
438679,
438682,
445582,
},
["痛苦即為寶藏"] = {
438681,
438705,
438712,
},
["關心之觸"] = {
438684,
},
["打鬧"] = {
453022,
},
["[DNT] Client Scene: Meeting The High Speaker"] = {
438686,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Attack - Treasure Missile 2a Items"] = {
438703,
},
["[DNT] Client - Gate B"] = {
438707,
},
["[PH] Pheromone Ping"] = {
438709,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Attack - Treasure Missile 2b Spells"] = {
438711,
},
["Create Conversation, conditioned [DNT]"] = {
438729,
},
["[DNT] Lufsela Supercharges Rooks"] = {
438736,
},
["華麗的珠寶匠底座 - 升級"] = {
438738,
438739,
438741,
438742,
438743,
},
["華麗的珠寶匠底座 - 不再升級"] = {
438740,
},
["搭乘乘用蜂"] = {
438745,
},
["甲蟲凝視"] = {
438749,
465172,
},
["Web Channel [DNT]"] = {
438750,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Self Damage"] = {
438752,
},
["[DNT]George Beetle Summon"] = {
438754,
},
["與赫利奧賽洛斯挖掘松露"] = {
438755,
},
["[DNT]Paul Beetle Summon"] = {
438756,
},
["與瑞弗錫恩挖掘松露"] = {
438757,
},
["[DNT]John Beetle Summon"] = {
438758,
},
["與泰坦尼倫挖掘松露"] = {
438759,
},
["[DNT]Ringo Beetle Summon"] = {
438760,
},
["與布爾伯菲爾挖掘松露"] = {
438761,
},
["[DNT]Stuart Beetle Summon"] = {
438762,
},
["衝蜂！"] = {
438763,
438797,
438813,
439418,
},
["與杜拉尼亞挖掘松露"] = {
438764,
},
["[DNT]Yoko Beetle Summon"] = {
438765,
},
["與斯特沛利亞挖掘松露"] = {
438766,
},
["[DNT] Client - Gate C"] = {
438774,
},
["[DNT] Maintain Summons 01"] = {
438776,
470441,
},
["[DNT] Summon - 01"] = {
438777,
470442,
},
["[DNT]Change Soil to Mushroom"] = {
438778,
},
["10.2.0 Mount Unlock - Flag Tracking Quest 77759"] = {
438779,
},
["Hold Opal Tongs [DNT]"] = {
438780,
},
["[DNT] DEBUG - Repel - AC"] = {
438782,
},
["雙重爆破"] = {
438783,
},
["Despawn Grubtender [DNT]"] = {
438785,
},
["[DNT] 11.0 Z1 - Max Level - 10 - Teleport to Start"] = {
438786,
},
["[DNT] Client - Gate D"] = {
438788,
},
["[DNT] Wearing Quiver"] = {
438790,
},
["費洛蒙印記"] = {
438792,
},
["[DNT] Emote Salute"] = {
438793,
},
["Ignite Hot Spring [DNT]"] = {
438796,
},
["[DNT] Candle King Ambushes Player at Dungeon"] = {
438798,
445589,
459241,
460018,
},
["[DNT] Magical Weapons"] = {
438799,
},
["腐化的軌跡"] = {
438803,
438984,
1214853,
1232105,
},
["Cosmetic - WASit02 (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
438805,
},
["[DNT]Ping Eels"] = {
438806,
},
["必要之光"] = {
438808,
438809,
438810,
},
["[DNT]Cancel Bug Auras"] = {
438820,
},
["進攻資金"] = {
438821,
},
["滲液黑暗"] = {
438839,
1214371,
1214372,
},
["Toss Dice [DNT]"] = {
438840,
1220507,
1249167,
1253097,
1253100,
},
["Lots of Box on board [DNT]"] = {
438843,
},
["反應泡沫"] = {
452277,
454305,
454308,
455954,
},
["消除綠皮菇朋友"] = {
438851,
},
["晦影之織"] = {
439323,
459877,
459881,
},
["[DNT] Target Emote Salute"] = {
438867,
},
["[DNT] Flavor Conversation"] = {
438869,
438876,
},
["[DNT] Conversation and Prevention Aura"] = {
438870,
},
["肩上老鼠"] = {
438887,
},
["棘手狀況"] = {
438932,
},
["Push Loot - Nebb's Improved Poultice [DNT]"] = {
438936,
},
["Fog Wither Runaway Ping [DNT]"] = {
438939,
},
["Apply Poultice Healing Splash [DNT]"] = {
438943,
},
["超載結晶草藥"] = {
438952,
},
["超載變異草藥"] = {
438953,
},
["超載輻射草藥"] = {
438955,
},
["超載含孢草藥"] = {
438961,
},
["秒殺（本身）"] = {
438964,
},
["濫用引導"] = {
438967,
},
["撕裂釘刺"] = {
438971,
438975,
441410,
441413,
},
["顧客C"] = {
438972,
},
["Kobold Insta-Gib Name Change [DNT]"] = {
438977,
},
["釀造中…"] = {
438979,
},
["顧客B"] = {
438981,
},
["顧客D"] = {
438982,
},
["遊俠隊長之弓"] = {
438985,
},
["[DNT] Talk to Momentus"] = {
438991,
},
["Box on board [DNT]"] = {
438992,
441819,
450067,
1277433,
},
["蜷伏Ch01->Ch02"] = {
439004,
},
["被馴服"] = {
439006,
},
["[DNT] Flight Course Complete"] = {
439007,
},
["Alyza Ping (DNT)"] = {
439008,
},
["[DNT] Missile Range Complete"] = {
439013,
},
["[DNT] Bombing Run Complete"] = {
439014,
},
["接受缺席的代言者"] = {
439018,
},
["斯卡汀虛無引導"] = {
439019,
},
["苦痛渡船"] = {
439020,
439033,
},
["[DNT] Summon - 02"] = {
439022,
449653,
},
["[DNT] Maintain Summons 02"] = {
439023,
449654,
},
["[DNT] Summon - 03"] = {
439025,
},
["[DNT] Maintain Summons 03"] = {
439026,
},
["[DNT] Spawn Eggs"] = {
439027,
439034,
439039,
453216,
453222,
453224,
},
["Run From Fog Drogher Ping [DNT]"] = {
439030,
},
["乾杯上鉤拳"] = {
439031,
},
["[DNT] Screenshake"] = {
439035,
1217866,
1242569,
1266600,
1271395,
1275966,
1278153,
},
["開膛破腹"] = {
439037,
},
["艾澤拉斯同調"] = {
439038,
441369,
},
["結晶傳送門"] = {
439043,
439055,
441371,
441373,
},
["土靈 - 雕刻"] = {
439049,
},
["變換寶石"] = {
439052,
},
["榫輪寶石"] = {
439053,
},
["[DNT] Bomb Target Strike"] = {
439057,
},
["Polishing [DNT]"] = {
439062,
},
["啟動魔像"] = {
439064,
},
["Jump to box [DNT]"] = {
439071,
457037,
457074,
461864,
},
["召喚維持"] = {
439074,
},
["一點都不可疑的木箱"] = {
439075,
457038,
457358,
},
["[DNT] Summon Vignette"] = {
439076,
},
["召集部隊"] = {
439611,
439612,
439613,
439614,
},
["秘法影響"] = {
439139,
439169,
439185,
439186,
},
["土靈 - 鍛造"] = {
439142,
449183,
},
["土靈 - 鏟子"] = {
439144,
},
["土靈 - 採礦"] = {
439146,
},
["[DNT] Stormrook Overloaded Override - Wider Cone"] = {
439150,
},
["泡泡！"] = {
439152,
},
["打扮"] = {
439153,
},
["[DNT] Summon T3 Skardyn"] = {
439160,
},
["[DNT] Bronze Doorway"] = {
439161,
},
["召喚茸茸"] = {
439162,
439163,
},
["拿著這個！"] = {
439167,
},
["[DNT] Summon arcane visual"] = {
439168,
},
["釀造中"] = {
439170,
1246767,
1249576,
},
["突變物質超載"] = {
439172,
441538,
},
["全身都是塵土"] = {
439174,
439213,
},
["Covered in Dirt"] = {
439175,
439212,
},
["拉扯絲線"] = {
439178,
439180,
439184,
439206,
},
["[DNT] Cooking Pot"] = {
439179,
},
["鼴鼠衝鋒擊退"] = {
439181,
},
["鼴鼠衝鋒"] = {
439182,
},
["Gear Palanquin Cosmetic"] = {
439187,
},
["秘法複製 - 真菌花"] = {
439192,
},
["秘法複製 - 錐頭草"] = {
439194,
},
["秘法複製 - 誘滴草"] = {
439195,
},
["秘法複製 - 祝綻花"] = {
439196,
},
["秘法複製 - 阿拉索之矛"] = {
439197,
},
["絲線"] = {
439201,
443159,
},
["燃燒發酵"] = {
439330,
},
["[DNT] Lobby Pirate Weapon Visual Swap"] = {
439204,
},
["[DNT] Lobby Pirate Weapon Idle"] = {
439207,
},
["絲線纏繞"] = {
439208,
},
["剛晉升過"] = {
439211,
},
["[DNT] Fog Beast Red Visual"] = {
439225,
440039,
},
["[DNT] Fog Beast Black Visual"] = {
439227,
},
["大地之母塑像"] = {
439237,
439668,
439818,
458917,
458918,
458919,
458922,
458923,
458924,
458926,
458927,
458928,
},
["[DNT] Lobby Pirate Weapon Disarm Ranged"] = {
439240,
},
["[DNT] Lobby Pirate Weapon Disarm Melee"] = {
439242,
},
["[DNT] Player Appearance Aura - Tier 1"] = {
439255,
},
["[DNT] Player Appearance Aura - Tier 2"] = {
439259,
},
["[DNT] Player Appearance Aura - Tier 3"] = {
439264,
},
["蠟燭之冠"] = {
439279,
439322,
439346,
439351,
},
["[DNT] Underwater Mount Rope Beam"] = {
439326,
},
["聖光之觸塑像"] = {
439327,
439674,
458967,
458968,
458970,
458971,
458973,
458974,
},
["Combat Ping [DNT]"] = {
439340,
},
["[DNT] Combat Protection"] = {
439344,
439345,
},
["狩獵瞄準鏡"] = {
439348,
439352,
439353,
439374,
445598,
459025,
459026,
459027,
459030,
459031,
459032,
459035,
459036,
459037,
},
["學習塑形：強襲之王頭盔"] = {
439355,
},
["Periodic Bow Shoot [DNT]"] = {
439356,
439357,
},
["10.2.5 HSAnn - HS Table - Stool - Mirror Name"] = {
439358,
},
["我現在叫做吉吉！"] = {
439361,
},
["Periodic Smite [DNT]"] = {
439362,
439363,
},
["Ready Bow [DNT]"] = {
439364,
},
["噴湧啤酒"] = {
439988,
442042,
},
["重整部隊！"] = {
439366,
439367,
},
["學習塑形：強襲之王長袍"] = {
439370,
},
["學習塑形：強襲之王腳部"] = {
439372,
},
["學習塑形：強襲之王腰部"] = {
439373,
},
["學習塑形：強襲之王腕部"] = {
439375,
},
["學習塑形：強襲之王手部"] = {
439377,
},
["學習塑形：強襲之王腿部"] = {
439378,
},
["學習塑形：強襲之王披風"] = {
439379,
},
["學習塑形：強襲之王護肩"] = {
439380,
},
["學習塑形：強襲之王法杖"] = {
439382,
},
["學習塑形：強襲之王長劍1"] = {
439383,
},
["學習塑形：強襲之王長劍2"] = {
439384,
},
["學習塑形：強襲之王斧頭"] = {
439386,
},
["學習塑形：強襲之王槍械"] = {
439388,
},
["學習塑形：匕首"] = {
439389,
},
["學習塑形：長劍1"] = {
439390,
},
["學習塑形：長劍2"] = {
439391,
},
["學習塑形：斧頭"] = {
439392,
},
["學習塑形：槍械1"] = {
439393,
},
["學習塑形：槍械2"] = {
439394,
},
["召喚吉吉作為載具"] = {
439400,
},
["幻化異象"] = {
439415,
439486,
439501,
439513,
},
["[DNT] Assent Bloke"] = {
439404,
},
["[DNT] Agree Gentleman"] = {
439405,
},
["[DNT] Concur Sir"] = {
439406,
},
["黑暗內臟"] = {
439409,
1232116,
},
["硬化之網"] = {
439412,
},
["呼叫風暴飛騎"] = {
439425,
},
["Ring Visual [DNT]"] = {
439421,
1225674,
1226789,
1227273,
},
["Ring Credit [DNT]"] = {
439422,
453117,
1223738,
},
["Lightning Trail [DNT]"] = {
439424,
},
["Turbo Boost Cosmetic"] = {
439442,
},
["學習塑形：頭盔1"] = {
439445,
},
["學習塑形：頭盔2"] = {
439446,
},
["學習塑形：腳部1"] = {
439448,
},
["學習塑形：腳部2"] = {
439450,
},
["學習塑形：腿部1"] = {
439451,
},
["學習塑形：腿部2"] = {
439452,
},
["學習塑形：胸部"] = {
439453,
},
["學習塑形：襯衣"] = {
439454,
},
["學習塑形：披風1"] = {
439455,
},
["學習塑形：披風2"] = {
439456,
},
["學習塑形：手套1"] = {
439457,
},
["學習塑形：手套2"] = {
439458,
},
["沉降趨勢"] = {
439467,
439468,
439474,
},
["往昔追尋者聖物"] = {
439470,
439690,
459086,
459087,
459088,
459089,
459090,
459091,
},
["學習法術：樂樂"] = {
439475,
},
["學習法術：泡泡"] = {
439477,
},
["學習法術：格蘭洛克"] = {
439478,
},
["[DNT] Failsafe Match Teleport (OJF)"] = {
439487,
},
["Void Beam - Cosmetic [DNT]"] = {
439489,
443690,
444512,
},
["學習玩具：警告標誌"] = {
439490,
},
["聖火彈幕"] = {
439496,
439549,
1312201,
},
["[DNT] Maintain Teleport and Ride Aura"] = {
439499,
},
["Interact Blocker [DNT]"] = {
439508,
453354,
},
["隊長亂舞"] = {
439511,
},
["[DNT] Cancel Pandaria Event Shard"] = {
439514,
},
["召喚暗影軌跡"] = {
439515,
439516,
443460,
1240990,
},
["雙生之牙"] = {
439518,
439520,
},
["[DN]跳到地上"] = {
439519,
439533,
441308,
441310,
},
["協調步法"] = {
439522,
439534,
439983,
439985,
439989,
440049,
440153,
441381,
441384,
},
["振翅之翼"] = {
439524,
},
["蓬勃生長"] = {
439528,
},
["覓血藤蔓"] = {
439531,
},
["Update Interactions [DNT]"] = {
439532,
440454,
},
["[DNT] Fog Beast Green Visual"] = {
439537,
},
["主動掃描"] = {
439538,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - 1. Ping Area Trigger Creator"] = {
439541,
},
["暴動！"] = {
439544,
471590,
},
["Reverse Cast Ride Seat 1（DEMON CREATOR） - Unique"] = {
439551,
},
["強襲之王"] = {
439552,
},
["責任感"] = {
439556,
},
["11.0 Z2 - 最高等級 - CH3 - Q2 - 哥布林偵測腳踢"] = {
439557,
},
["Pit Lord - Cosmetic - Portal"] = {
439562,
441337,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - INSIDE POI 2. PING BACK TO VEHICLE"] = {
439563,
},
["Periodic duck despawn [DNT]"] = {
439564,
},
["熱騰騰！"] = {
439565,
},
["符文熔爐"] = {
439568,
},
["吞噬殘渣"] = {
1252065,
},
["哨兵信號彈發射器"] = {
439573,
},
["奧核匕首"] = {
439576,
440197,
1245219,
1245240,
1245241,
1245291,
1250849,
1250850,
1250853,
1250854,
},
["沉默代言者"] = {
439577,
},
["緋紅霧獸"] = {
439579,
440063,
},
["Wild Magic [DNT]"] = {
439580,
},
["週期性吸取能量"] = {
439582,
},
["[DNT] Can Start Q01/02 Conversation"] = {
439583,
},
["呼叫魔像"] = {
439584,
},
["[DNT] Start Q01/02 Conversation"] = {
439585,
},
["授粉，獻祭"] = {
439592,
},
["[DNT] Flamethrower Trigger"] = {
439593,
},
["撿起火焰噴射器"] = {
439596,
},
["蜜蜂之友"] = {
439597,
},
["指派"] = {
439602,
},
["[DNT] Flamethrower Visual"] = {
439603,
},
["綠霧"] = {
439604,
},
["黑霧"] = {
439605,
},
["Flower Cosmetic"] = {
439609,
450701,
450702,
450703,
450704,
450705,
},
["佈署費洛蒙"] = {
439610,
},
["[DNT]Valdrakken Citizen Kill Credit Spell"] = {
439615,
},
["火箭彈幕（直線）"] = {
439617,
},
["搶來的記憶寶石"] = {
439619,
439849,
},
["[DNT] Hit Reaction - VFX - Damage"] = {
439620,
},
["爪鉤點"] = {
439625,
441728,
1239130,
},
["蛛網吊索"] = {
439628,
440695,
},
["[DNT] Hit Confirmation - VFX - Damage"] = {
439631,
},
["[DNT] Hit Reaction - VFX - Poison"] = {
439633,
},
["[DNT] Hit Reaction - VFX - Knockback"] = {
439636,
},
["回音之影"] = {
439637,
439647,
439752,
447254,
},
["[DNT] Hit Reaction - VFX - Stun"] = {
439638,
},
["[DNT] Hit Reaction - VFX - Pull"] = {
439639,
},
["[DNT] Hit Reaction - VFX - Slow"] = {
439641,
},
["[DNT] Hit Reaction - VFX - Silence"] = {
439642,
},
["排除法"] = {
439644,
439764,
},
["Thrall Leap [DNT]"] = {
439653,
439656,
},
["Summon Lilian [DNT]"] = {
439662,
},
["Summon Y'tekhi [DNT]"] = {
439664,
},
["Maintain Lilian + Y'tekhi Guardians [DNT]"] = {
439665,
},
["Stormrook Takeoff [DNT]"] = {
439666,
},
["不滅的鋼鐵塑像"] = {
439669,
439837,
439883,
440997,
452727,
458046,
458939,
458940,
458941,
458942,
458943,
458945,
458946,
458947,
458948,
458949,
458951,
458952,
458953,
458954,
458955,
},
["召喚毛毛手殺人魔咪洛"] = {
439675,
439676,
},
["[DNT] Timerunning Test Spell"] = {
439677,
},
["[DNT] Summon Test Aura 2"] = {
439678,
},
["[DNT] Return to Dragonriding Tutorial"] = {
439679,
},
["暮色使者"] = {
439692,
},
["[DNT] Hit Reaction - Camera Shake - Extra Small"] = {
439699,
},
["[DNT] Hit Reaction - Camera Shake - Small"] = {
439700,
},
["[DNT] Catch"] = {
439701,
},
["鉍礦"] = {
439705,
},
["亞基岩"] = {
439707,
},
["鐵爪礦"] = {
439708,
},
["豐沃鉍礦"] = {
439709,
},
["豐沃亞基岩"] = {
439710,
},
["豐沃鐵爪礦"] = {
439711,
},
["鉍礦礦層"] = {
439712,
},
["亞基岩礦層"] = {
439713,
},
["鐵爪礦層"] = {
439714,
},
["結晶鉍礦"] = {
439715,
},
["結晶亞基岩"] = {
439716,
},
["結晶鐵爪礦"] = {
439717,
},
["哀泣鉍礦"] = {
439718,
},
["哀泣亞基岩"] = {
439719,
},
["哀泣鐵爪礦"] = {
439720,
},
["簡易雷鉍礦"] = {
439721,
},
["簡易雷亞基岩"] = {
439722,
},
["簡易雷鐵爪礦"] = {
439723,
},
["偽裝鉍礦"] = {
439724,
},
["偽裝亞基岩"] = {
439725,
},
["偽裝鐵爪礦"] = {
439726,
},
["纏網鉍礦"] = {
439727,
},
["纏網亞基岩"] = {
439728,
},
["纏網鐵爪礦"] = {
439729,
},
["豐沃主題"] = {
439735,
},
["礦層主題"] = {
439736,
},
["結晶主題"] = {
439737,
},
["哀泣主題"] = {
439738,
},
["簡易雷主題"] = {
439739,
},
["偽裝主題"] = {
439740,
},
["纏網主題"] = {
439741,
},
["超載結晶"] = {
439742,
},
["超載哀泣"] = {
439743,
},
["超載炸藥"] = {
439744,
},
["超載纏網礦床"] = {
439747,
},
["取消裝備"] = {
439772,
},
["緩慢掉落"] = {
439802,
},
["[DNT] Celormu Up"] = {
439803,
},
["[DNT] Celormu Down"] = {
439804,
},
["[DNT] Restart Tutorial"] = {
439806,
},
["[DNT] Restart Tutorial No Breadcrumb"] = {
439807,
},
["[DNT] Archaios is Alive"] = {
439810,
},
["感染的幼蛛"] = {
455284,
},
["揮舞火炬"] = {
439816,
},
["[DNT] Push Essence Tutorial"] = {
439828,
},
["血液瘴氣"] = {
1305735,
1305769,
1305778,
},
["寒冷反擊"] = {
439834,
439836,
},
["[DNT] Storm Sudden Death Aura - Intensity One"] = {
439850,
439936,
},
["[DNT] Storm Sudden Death Aura"] = {
439853,
439909,
439937,
439938,
},
["猛烈閃電"] = {
439856,
},
["黑暗布道"] = {
1301145,
1301155,
},
["[DNT] Push Thread Tutorial"] = {
439863,
},
["[DNT] Scare Spiderlings"] = {
439864,
},
["憤怒元素"] = {
439866,
},
["開闊狩獵"] = {
439868,
},
["野地潛獵者之毅"] = {
439874,
},
["KC: Tab News Delivered [DNT]"] = {
439876,
},
["KC: Bosh [DNT]"] = {
439877,
},
["KC: Tab Cleared [DNT]"] = {
439878,
},
["KC: Innkeeper [DNT]"] = {
439879,
},
["強韌繁盛"] = {
439880,
},
["[DNT] Reverse Cast Mirror Image"] = {
439881,
},
["盤根錯節"] = {
439882,
439887,
439888,
},
["戰略融合"] = {
439890,
439891,
},
["Bombing Credits [DNT]"] = {
439892,
},
["糾纏漩渦"] = {
439895,
},
["[DNT] Client Scene: Brinthe Becomes High Speaker"] = {
439896,
465025,
},
["蟲之門"] = {
439899,
439900,
},
["靈花微步"] = {
439901,
},
["KC: Shalea [DNT]"] = {
439906,
},
["KC: Valyka [DNT]"] = {
439907,
},
["KC: Svart [DNT]"] = {
439908,
},
["KC: Coal Delivered [DNT]"] = {
439910,
},
["KC: Tools Delivered [DNT]"] = {
439911,
},
["[DNT] Storm Sudden Death Aura - Intensity Two"] = {
439912,
},
["[DNT] Storm Sudden Death Aura - Intensity Three"] = {
439913,
},
["騎乘蟲子"] = {
439914,
439916,
439923,
439925,
},
["[DNT] Storm Sudden Death Aura - Intensity Four"] = {
439915,
},
["致命匕首"] = {
439919,
},
["預設武器"] = {
439921,
},
["血腥鐵製斬斧"] = {
439922,
},
["鈣化巨刃劍"] = {
439924,
},
["野地潛獵者之力"] = {
439926,
},
["黑鋼軍刀"] = {
439927,
},
["強襲之王鑲金符印"] = {
439928,
},
["自然連結"] = {
439929,
},
["強襲之王精緻細劍"] = {
439930,
},
["強襲之王銀彎劍"] = {
439931,
},
["強襲之王斷頭斧"] = {
439933,
},
["暗影步法"] = {
439940,
439941,
440417,
440418,
},
["強襲之王手持火砲"] = {
439949,
},
["銅火炮"] = {
439950,
},
["神奇霰彈槍"] = {
439951,
},
["預設槍械"] = {
439952,
},
["Decoy_OLD [DNT]"] = {
439957,
},
["[DNT] Niffen Clone"] = {
439962,
443289,
455579,
},
["每日任務：雄獅灘"] = {
439963,
439965,
},
["每日任務：制霸岬"] = {
439964,
439966,
},
["每日任務：卡拉西"] = {
439967,
439969,
},
["[DNT] Reverse Cast Copy Brann"] = {
439968,
},
["[DNT] Undead Clone Shimmer"] = {
439970,
},
["每日任務：雲蛟衛"] = {
439972,
439973,
},
["每日任務：永恆之島"] = {
439974,
439975,
},
["每日任務：雷王島"] = {
439976,
439977,
439978,
439979,
},
["燃焰之雨"] = {
439986,
},
["[DNT] Free Priest"] = {
439993,
},
["召喚小淵"] = {
439999,
},
["束縛蛛網"] = {
440001,
464748,
},
["土靈之雨"] = {
440101,
},
["窺探平和"] = {
440008,
},
["Blood Burst [DNT]"] = {
440011,
},
["[DNT] Priest Follow"] = {
440017,
},
["蛛網移除器"] = {
440018,
},
["Beguiling Lure Aura [DNT]"] = {
440024,
},
["[DNT] Barrel Explosion - Cancel"] = {
440029,
},
["Reduced Wild Wallop Damage [DNT]"] = {
440038,
},
["薩蘭的殘酷"] = {
440040,
},
["黑化靈魂"] = {
440043,
},
["薩蘭的殘暴"] = {
440044,
},
["佩洛薩恩印記"] = {
440045,
},
["薩維斯印記"] = {
440046,
},
["每週覺醒活動"] = {
440047,
},
["怨怒儀式"] = {
440048,
},
["冷心戰術"] = {
440051,
},
["消亡種子"] = {
440055,
},
["薩特詛咒"] = {
440057,
},
["瑟雷姆的韌性"] = {
440065,
},
["疫蹄之計"] = {
440070,
},
["Remove Validation [DNT]"] = {
440075,
},
["[DNT] Pet Test"] = {
440076,
},
["頁岩步法"] = {
440099,
440100,
},
["裝滿吧"] = {
440104,
440147,
},
["Flight Aura [DNT]"] = {
440115,
460471,
1215271,
1256804,
},
["和諧體質"] = {
440116,
},
["雙生幼苗"] = {
440117,
},
["活力攀蔓"] = {
440119,
},
["爆炸生長"] = {
440120,
440122,
},
["[DNT] Desecrated Ground"] = {
440125,
},
["[DNT] Command Priest Override Aura"] = {
440127,
},
["[DNT] Consecrate Ground"] = {
440128,
},
["冰鐮"] = {
440129,
440132,
440136,
440145,
440218,
440234,
},
["[DNT] Call Priest"] = {
440133,
},
["蜂蜜醃漬"] = {
440134,
440140,
},
["[DNT] Fire Impact Visual"] = {
440146,
},
["[DNT] Parrot Glider"] = {
440155,
},
["[DNT] Fall - Land- Explosion - Parrot"] = {
440157,
},
["奈幽蟲族血池"] = {
440165,
},
["靈脈踐踏雕紋"] = {
440170,
},
["孢子收集器"] = {
440173,
440174,
},
["結晶強化"] = {
440183,
},
["擊掌！"] = {
440186,
440198,
440199,
447014,
447015,
447459,
447463,
447534,
458653,
},
["[DNT] Player Vehicle Aura - Parrot"] = {
440190,
},
["[DNT] Ping Portal"] = {
440201,
},
["火線轟炸"] = {
440203,
},
["Notes Event Started Ping [DNT]"] = {
440209,
},
["[DNT] Summon Lava Slug"] = {
440211,
},
["腐蝕絲網"] = {
440214,
},
["假死（無動畫，本身）"] = {
440216,
},
["[DNT] Juiced Up"] = {
440223,
440536,
},
["[DNT] Nature Beam"] = {
440228,
445267,
},
["[DNT] Air Root Then Boost"] = {
440237,
},
["爬滿蜘蛛"] = {
440239,
},
["從網中救出"] = {
440240,
},
["[DNT]Survey the Surveyors Kill Credit"] = {
440241,
},
["Event Ended Ping [DNT]"] = {
440242,
},
["<DNT> Despawn"] = {
440243,
1245460,
1287695,
},
["狗頭人網子"] = {
440248,
445925,
},
["昇靈堡之矛雕紋"] = {
440250,
},
["獵殺追擊雕紋"] = {
440251,
},
["引導暗影"] = {
440253,
},
["烈焰之秣雕紋"] = {
440255,
},
["樂土敕令雕紋"] = {
440256,
},
["玩弄心智雕紋"] = {
440257,
},
["憎惡體外肢雕紋"] = {
440258,
},
["死亡戰輪雕紋"] = {
440261,
},
["法能移轉雕紋"] = {
440262,
},
["璀璨星火雕紋"] = {
440264,
},
["秩序武裝雕紋"] = {
440265,
},
["神聖鳴響雕紋"] = {
440267,
},
["四季祝福雕紋"] = {
440268,
},
["無盡責罰雕紋"] = {
440270,
},
["敗血症雕紋"] = {
440272,
},
["靈魄鞭笞雕紋"] = {
440275,
},
["原初震波雕紋"] = {
440276,
},
["強勢狂怒"] = {
440277,
},
["靈魂腐爛雕紋"] = {
440278,
},
["開啟柵欄"] = {
440280,
},
["紋雕護甲"] = {
440282,
440289,
440290,
},
["召集魂靈雕紋"] = {
440286,
},
["適應蟲群雕紋"] = {
440287,
},
["強化嚎叫"] = {
440288,
},
["Peculiar Fungi"] = {
440294,
},
["奇特的真菌 - 觀察"] = {
440298,
},
["Alchemy Event Started Ping [DNT]"] = {
440303,
},
["潛出"] = {
440320,
},
["召喚毒素裝置01"] = {
440322,
440323,
440325,
},
["薩拉塔斯之賜"] = {
440328,
},
["[DNT] Tank"] = {
440356,
},
["[DNT] Assist"] = {
440358,
},
["大廢渣烏坎的香蕉火炮"] = {
440369,
440374,
},
["含孢視野"] = {
440379,
},
["虛無切裂"] = {
440377,
440403,
440407,
440413,
440566,
453683,
},
["粉紅伊萊克：載具"] = {
440382,
},
["身上灑滿鞭菇粉塵"] = {
440383,
},
["覆蓋在鞭菇粉塵之中"] = {
440385,
},
["負極充能"] = {
440390,
440391,
},
["[DNT] Storm Sudden Death Aura - V2"] = {
440392,
},
["時光奔走者的優勢"] = {
440393,
},
["粉紅伊萊克衝鋒"] = {
440394,
},
["[DNT] Negatively Charged"] = {
440410,
},
["騎乘粉紅伊萊克"] = {
440415,
440423,
},
["暗影瞬步"] = {
440419,
440425,
440434,
},
["黑暗偏執"] = {
440420,
441285,
},
["[DNT]Red Flower Kill Credit Spell"] = {
440428,
},
["正確打扮"] = {
440429,
443348,
},
["[DNT]Blue Flower Kill Credit Spell"] = {
440430,
},
["[DNT]Green Flower Kill Credit Spell"] = {
440431,
},
["[DNT]Bronze Flower Kill Credit Spell"] = {
440432,
},
["[DNT]Black Flower Kill Credit Spell"] = {
440433,
},
["躲貓貓"] = {
440436,
440542,
448524,
448753,
448796,
1303800,
1303814,
1305377,
},
["Force Cast Ceaseless Flame [DNT]"] = {
440441,
},
["強迫施放爆焰重擊"] = {
440443,
},
["土靈解鎖"] = {
440450,
440463,
},
["Evidence Credit [DNT]"] = {
440455,
},
["Kobold Mini-boss Jump Charge Approach [DNT]"] = {
440457,
},
["[PH] Rescuing"] = {
440461,
},
["Web Beam - Left Hand [DNT]"] = {
440464,
},
["Hide and Seek Ping (DNT)"] = {
440465,
448535,
468333,
468334,
468335,
1303782,
1305355,
},
["凝霜匕首"] = {
440468,
441295,
},
["Web Beam - Right Hand [DNT]"] = {
440475,
},
["[DNT] Kill Credit - Provide Rations"] = {
440478,
},
["[DNT] Investigate Override Aura"] = {
440480,
},
["Teleport + Kill Credit [DNT]"] = {
440482,
},
["召喚1x奈幽甲蟲"] = {
440485,
},
["[DNT] Investigate Fail Ping"] = {
440500,
456315,
},
["穿刺爆發"] = {
440503,
},
["<DNT> Start Conversation>"] = {
440515,
},
["氣穴"] = {
440516,
},
["[DNT] Air Pocket Visuals"] = {
440517,
},
["<DNT> Play Scene"] = {
440518,
441593,
442155,
444955,
446026,
446855,
446875,
448196,
},
["引爆詭雷"] = {
440519,
},
["找到你了！"] = {
440525,
448799,
1303808,
},
["<DNT> Phase Shift"] = {
440530,
1226958,
},
["覺醒鱗片"] = {
440532,
440573,
},
["Fire Blink Visual [DNT]"] = {
440534,
440540,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Ingress - Teleport Version [DNT]"] = {
440539,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Ingress - Teleport Version [DNT]"] = {
440541,
},
["火焰蜂"] = {
440544,
440546,
440548,
440565,
440568,
},
["PvP空投補給開啟 - 聯盟獲勝"] = {
440545,
},
["PvP空投補給開啟 - 部落獲勝"] = {
440547,
},
["拿著物資"] = {
440550,
},
["Kobold Lt Death Ping [DNT]"] = {
440554,
},
["召喚寇拜斯誘餌"] = {
440555,
},
["<DNT> Anduin Follow"] = {
440556,
440559,
},
["<DNT> Send Anduin to Turn in Spot"] = {
440570,
},
["奈幽飛行者"] = {
440571,
},
["巫妖王之怒寵物解鎖"] = {
440575,
},
["劈砍裂傷"] = {
440576,
},
["巫妖王之怒坐騎解鎖"] = {
440578,
},
["Towing Egg Movement Check [DNT]"] = {
440582,
443462,
},
["[DNT] Positively Charged"] = {
440611,
},
["Cauldron as Spell Focus (DNT)"] = {
440612,
},
["[DNT]Intel Report Kill Credit Spell"] = {
440614,
},
["蛛網飛彈"] = {
440619,
},
["光之塔"] = {
440621,
},
["燈光"] = {
444346,
444419,
},
["召喚黑血"] = {
440644,
},
["試驗與錯誤"] = {
440647,
},
["下達命令"] = {
440649,
},
["強化！"] = {
440655,
},
["預防手段"] = {
440662,
},
["轉危為安"] = {
440669,
},
["先制護理"] = {
440671,
},
["分秒必爭"] = {
440681,
},
["[DNT] Holding Mug"] = {
440682,
},
["[DNT]Emberthal Turn-in Conversation Aura"] = {
440688,
},
["永夜無光"] = {
440689,
442275,
442276,
442277,
442278,
442584,
1310752,
1313534,
},
["鍊金轟炸"] = {
440691,
440694,
},
["Arcane Spell Visual"] = {
440706,
},
["Arcane Spell Visual 2"] = {
440708,
},
["弩砲"] = {
440714,
1244182,
1244213,
1244615,
1254395,
1254396,
},
["調整魔杖"] = {
440716,
445550,
},
["附近結界"] = {
440717,
},
["[DNT] Node Kill Credit"] = {
440718,
1232053,
},
["Brinthe Takeoff [DNT]"] = {
440719,
},
["校準節點"] = {
440723,
440736,
440737,
},
["固定架子"] = {
440732,
},
["鬆動架子"] = {
440733,
},
["提高外觀調整器"] = {
440735,
},
["神機妙算"] = {
440738,
},
["[DNT] Cancel Beckon Conversation"] = {
440740,
},
["雙重視野"] = {
440742,
},
["轉命者"] = {
440743,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Decoy Detected - 1. Ping Area Trigger Creator"] = {
440750,
},
["[DNT] Void Zone - Grant Experience - Pirate Loot"] = {
440758,
},
["傳送至某處"] = {
440765,
446148,
},
["確保安全"] = {
440766,
},
["拖到安全地點"] = {
440767,
440770,
},
["阿萊克的返家號"] = {
440787,
},
["武器庫：虛無之觸武器"] = {
440797,
},
["[DNT] Wenren Helped Kill Credit"] = {
440799,
},
["黑暗衰弱"] = {
440800,
454762,
458117,
458183,
},
["暗隙潰擊"] = {
440807,
458850,
},
["卷軸搬運者"] = {
440814,
},
["No NPC Damage Below 100%"] = {
440816,
},
["赤吉之善"] = {
440834,
},
["[DNT] Unlearn Timerunning Utility Spells"] = {
440850,
},
["Pipe Cap [DNT]"] = {
440863,
},
["符文鎖生成"] = {
440866,
},
["奈幽巴前門"] = {
440867,
},
["彈幕光環"] = {
440871,
440894,
},
["Put Me in the Water Aura [DNT]"] = {
440872,
440979,
},
["奈幽巴聖所"] = {
440875,
},
["蜂蜜雨"] = {
440876,
440880,
440881,
},
["Kill Trigger"] = {
440877,
},
["奈幽巴兵營"] = {
440878,
},
["奈幽巴橋樑"] = {
440879,
},
["騎到地洞區"] = {
440889,
440890,
440893,
440960,
},
["[DNT] Mount Up Kill Credit"] = {
440901,
},
["[DNT] Advance Objective and Start Client Scene"] = {
440902,
},
["把我放入水中"] = {
440980,
},
["[DNT] Fearbreaker Aura"] = {
440907,
443627,
},
["奈幽巴進化室"] = {
440908,
},
["Phase: Murmuring Guards [DNT]"] = {
440909,
},
["奈幽巴豐饒大廳"] = {
440910,
},
["奈幽巴血池"] = {
440911,
},
["永恆混沌"] = {
440916,
},
["Fist Weapons [DNT]"] = {
440918,
},
["永恆之觸"] = {
440920,
},
["淨化暴力"] = {
440940,
},
["精煉甲殼 - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
440942,
},
["精煉甲殼 - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
440943,
},
["把我撿起來"] = {
440976,
},
["磨利你的小刀"] = {
440977,
1223388,
},
["Destroy Fish On Abandon [DNT]"] = {
440982,
},
["黑夜教團擊退"] = {
440984,
440985,
440986,
},
["Cosmetic - EmoteWave Sitting"] = {
440988,
},
["打開封住的門"] = {
440990,
440994,
},
["震地襲"] = {
440992,
},
["精兵活力"] = {
440993,
},
["強化視力"] = {
441000,
},
["看我！"] = {
441002,
1260813,
},
["攜帶披風"] = {
441006,
},
["攜帶手套"] = {
441007,
},
["攜帶泰坦裝置"] = {
441009,
},
["Holding Weapons [DNT]"] = {
441013,
},
["強化費洛蒙"] = {
1227511,
},
["狂戰士費洛蒙"] = {
441016,
},
["燈火者"] = {
441022,
464575,
},
["奈幽蟲族費洛蒙"] = {
441428,
441430,
441507,
441508,
441690,
441696,
441700,
},
["Dressing [DNT]"] = {
441025,
},
["交出披風"] = {
441026,
},
["交出手套"] = {
441027,
},
["交出武器"] = {
441028,
},
["交出泰坦裝置"] = {
441029,
441854,
},
["Deliver Cinderbrew KC [DNT]"] = {
441034,
},
["[DNT] Create Cinderbrew Sampler"] = {
441036,
},
["不穩定的費洛蒙"] = {
441037,
441038,
441039,
441040,
},
["淨化憎恨"] = {
441046,
},
["淨化傲慢"] = {
441048,
},
["淨化憤怒"] = {
441050,
},
["符文烙印外套"] = {
441051,
},
["符文烙印蹬靴"] = {
441052,
},
["符文烙印之握"] = {
441053,
},
["符文烙印兜帽"] = {
441054,
},
["符文烙印裹腿"] = {
441055,
},
["符文烙印披肩"] = {
441056,
},
["符文烙印腰環"] = {
441057,
},
["符文烙印臂環"] = {
441058,
},
["雕紋蝕刻胸甲"] = {
441059,
},
["雕紋蝕刻踏靴"] = {
441060,
},
["雕紋蝕刻護手"] = {
441061,
},
["雕紋蝕刻面罩"] = {
441062,
},
["雕紋蝕刻大腿甲"] = {
441063,
},
["雕紋蝕刻肩冑"] = {
441064,
},
["雕紋蝕刻束帶"] = {
441065,
},
["雕紋蝕刻護臂"] = {
441066,
},
["[DNT] Cancel Stealth"] = {
441071,
},
["記憶磁鐵"] = {
441075,
441078,
441095,
},
["取回寶石"] = {
441085,
441086,
453472,
453473,
},
["磁能爆發"] = {
441105,
},
["Lances Visual"] = {
441107,
},
["遠古策略"] = {
441111,
},
["火蜂炮"] = {
441119,
441123,
},
["在臉上召喚蜘蛛"] = {
441121,
},
["[DNT] Combat Section 1!"] = {
441122,
447530,
},
["滿意幼蛛的顫音"] = {
441131,
460613,
},
["小蛋"] = {
441138,
444332,
452661,
453962,
457547,
},
["Weapon Visual [DNT]"] = {
441139,
},
["叮痕"] = {
441141,
},
["中型卵"] = {
441142,
442723,
446400,
452664,
453968,
458956,
},
["隱刃"] = {
441144,
441146,
459485,
},
["ZZ-01-47回覆正常"] = {
441156,
},
["ZZ-01-47回覆直率"] = {
441158,
},
["吉吉ZZ-01-47 - 回應嗶啵聲"] = {
441159,
},
["千古智慧"] = {
441167,
},
["大型卵"] = {
441174,
442691,
452665,
453969,
},
["斯卡汀誘餌"] = {
441178,
441218,
441220,
},
["潑灑飲料"] = {
441214,
},
["脈動光環"] = {
441217,
},
["Study the Altar [DNT]"] = {
441223,
441349,
441350,
},
["慌張"] = {
441224,
},
["織絲者之友"] = {
441227,
465376,
465720,
465721,
},
["Cosmetic - EmoteTalk Upper"] = {
441232,
441234,
},
["召喚的礦工"] = {
441233,
},
["暗語：致命一擊"] = {
441236,
},
["暗語：加速"] = {
441237,
},
["暗語：精通"] = {
441238,
},
["暗語：臨機應變"] = {
441239,
},
["Reset Combat [DNT]"] = {
441249,
},
["鏡面"] = {
441250,
},
["修理包"] = {
446113,
},
["活力蜂蜜"] = {
441311,
441627,
441646,
},
["Kill Ping [DNT]"] = {
441258,
},
["Boss Ping [DNT]"] = {
441262,
},
["狡猾干擾"] = {
441263,
},
["巨人狂暴"] = {
441264,
},
["洞穴生物"] = {
441267,
},
["靜電籠罩"] = {
441269,
},
["Zap [DNT]"] = {
441271,
463861,
},
["隱藏的狗頭人"] = {
441278,
},
["召喚的狗頭人"] = {
441279,
},
["召喚的斯卡汀"] = {
441280,
},
["[DNT] Burning Flames"] = {
441292,
441393,
},
["11.0 Z2 - 最高等級 - Ch 3 - Q02 - 偵測喘息時間"] = {
441309,
},
["割裂傷"] = {
441314,
},
["鋒銳之爪"] = {
441315,
},
["Extraction [DNT]"] = {
441317,
},
["無瑕態勢"] = {
441321,
441326,
},
["[DNT] Investigation Success"] = {
441322,
},
["[DNT] Vehicle Test Spell"] = {
441323,
},
["旅店椅子載具"] = {
441328,
},
["Spawn Sound [DNT]"] = {
441331,
},
["[DNT] Attack2HL>CombatWound"] = {
441332,
},
["爆炸喚醒"] = {
441334,
},
["[DNT] Zarein Zaps Victims"] = {
441338,
},
["蜂之憤怒"] = {
441351,
441353,
},
["[DNT] Time Bubble"] = {
441356,
1241140,
},
["聆聽他們的歌"] = {
441358,
},
["閃現一擊"] = {
441359,
},
["[DNT] Mechanohog Water Check"] = {
441361,
},
["Waterworks - Left Waterwheel Credit [DNT]"] = {
441363,
},
["Waterworks - Right Waterwheel Credit [DNT]"] = {
441364,
},
["Waterworks - Wax Right Destruction Credit [DNT]"] = {
441365,
},
["靈巧亂舞"] = {
441367,
459497,
},
["孢子昏迷"] = {
441374,
},
["[DNT] 11.0 Z1 - Max Level - 10 - Post RTC (RPS)"] = {
441386,
441411,
},
["畏懼黑暗"] = {
441390,
441633,
},
["濃縮之寒"] = {
441396,
441400,
},
["毫無顧忌"] = {
441398,
},
["影癲"] = {
441405,
},
["[DNT] Countdown Aura"] = {
441407,
},
["別懷疑"] = {
441415,
},
["階段轉換"] = {
441425,
},
["Phase Transition P2 -> P1"] = {
441427,
},
["濃煙遮掩"] = {
441429,
441587,
},
["失敗的批次"] = {
441434,
441496,
441501,
441505,
},
["聖光長槍"] = {
441435,
448053,
},
["機語者地下酒吧"] = {
441438,
},
["Spawn Machine Speaker [DNT]"] = {
441440,
},
["聖光禮賜"] = {
441442,
},
["Phase Transition P1 -> P2"] = {
441445,
1230231,
},
["祝福武器握柄"] = {
441460,
},
["扭動護甲飾環"] = {
441461,
},
["[DNT] Infinites Disguise"] = {
441463,
441468,
},
["[DNT] Cosmetic Black Shadow Edge Glow"] = {
441473,
},
["Important Location [DNT]"] = {
441474,
},
["Start Conversation if conditions are true[DNT]"] = {
441484,
453330,
453449,
461813,
466942,
1225920,
},
["Winter Veil Suit [DNT]"] = {
441486,
},
["真空吸取器"] = {
441488,
},
["故事結束！"] = {
441494,
446746,
},
["真空化"] = {
441495,
441500,
441516,
441603,
},
["科特里"] = {
441521,
},
["召喚科特里"] = {
441523,
441524,
441528,
},
["Web Beam - Between Bombs [DNT]"] = {
441525,
},
["[DNT] Spellvis for Clogged Delve Drain"] = {
441526,
},
["[DNT] Move to Shooting Vehicle"] = {
441533,
1216658,
},
["Noblegarden Suit [DNT]"] = {
441535,
},
["[DNT]Summon Husband"] = {
441536,
},
["[DNT]Husband Maintain Summons"] = {
441537,
},
["套裝：暗矛的忠誠"] = {
441539,
},
["大法師的視界"] = {
441541,
},
["疏通抽取"] = {
441542,
441550,
},
["移除鎖鏈"] = {
441544,
},
["蛛網拉扯"] = {
441546,
441547,
450900,
},
["抽拔完成"] = {
441549,
},
["Drain Area Trigger [DNT]"] = {
441552,
},
["召喚海藻首領"] = {
441555,
},
["超載暗語"] = {
441573,
},
["蘇芮基打擊"] = {
441611,
441621,
},
["風力真空吸取器"] = {
441580,
},
["<DNT> KC"] = {
441592,
457131,
457499,
460844,
},
["蛛網漩渦"] = {
441644,
441788,
457327,
},
["Motherlode Accept - Ping ZZ"] = {
441629,
},
["達格蘭投影 - 母礦任務接受"] = {
441632,
},
["[DNT]Ping Wife to Eat Husband"] = {
441637,
},
["異常嗜血"] = {
441645,
},
["[DNT]Kill and Eat Husband"] = {
441648,
},
["KC: Shinies Collected [DNT]"] = {
441649,
},
["故事開始"] = {
441651,
442246,
442546,
442978,
443072,
462299,
462302,
462323,
462324,
462325,
},
["惡劣煙霧"] = {
441653,
},
["Shadowvein Mine Final Lever Activation Credit [DNT]"] = {
441655,
},
["延遲的自我畫面晃動"] = {
441658,
},
["麥格尼？"] = {
441660,
},
["被網住的蠟燭"] = {
441664,
},
["『大水桶』巴尼"] = {
441665,
},
["力量泉源"] = {
441675,
},
["伊萊克跳躍平台"] = {
441677,
},
["獸態精通"] = {
441678,
441685,
441686,
},
["強化變身"] = {
441689,
},
["野性狂暴"] = {
441691,
441704,
442562,
},
["沉重虛無"] = {
1226952,
},
["Motherlode Complete - Ping ZZ"] = {
441694,
},
["熊族潛能"] = {
441695,
441698,
},
["達格蘭投影 - 母礦任務完成"] = {
441697,
},
["靈貓潛能"] = {
441701,
441702,
},
["奇怪的圖像"] = {
441707,
441710,
},
["取消麥格尼"] = {
441708,
},
["停止控制"] = {
441709,
},
["召喚的遠征隊成員"] = {
441713,
},
["勝者步調"] = {
441714,
},
["織網掉落"] = {
441715,
},
["[DNT] Q6 Client Scene"] = {
441718,
},
["伏擊被引誘者"] = {
441720,
},
["[DNT] Shraubendre Supercharge"] = {
441723,
},
["蛛網之鍊"] = {
441724,
},
["[DNT] Robot Attack Complete"] = {
441729,
},
["晦暗箭"] = {
441730,
},
["[DNT] 11.0 Z1 - Max Level - 15 - Teleport to Start"] = {
441734,
},
["簡易雷炸藥"] = {
441736,
441737,
441750,
441901,
441902,
},
["[DNT] Damage Titan Construct"] = {
441743,
470509,
},
["靜石蛙陷阱"] = {
441761,
},
["[DNT] Pass Damage"] = {
441758,
470510,
},
["設置中"] = {
441766,
1287235,
1294841,
},
["維護光束"] = {
441770,
441864,
442748,
},
["捕蛙陷阱"] = {
441771,
},
["混亂彈幕"] = {
460599,
},
["[DNT] \"Go Loud\" Explosion Timeline Scene"] = {
441778,
},
["被岩石包圍"] = {
441779,
},
["現實絲縷"] = {
441780,
},
["增幅之刃"] = {
441786,
},
["鑽地爆發"] = {
441791,
1223006,
1226289,
1227777,
1227779,
},
["費洛蒙面紗"] = {
441795,
442178,
442185,
},
["現形！"] = {
441796,
441932,
448309,
1231279,
},
["岩石掉落"] = {
441798,
441799,
},
["暗影炸藥"] = {
441803,
},
["暗影聖物"] = {
441805,
},
["致命重傷"] = {
441809,
441812,
451177,
},
["無情侵略"] = {
441814,
441817,
},
["光之槍"] = {
441815,
441816,
441818,
},
["暗影圍欄"] = {
441820,
},
["索命打擊"] = {
441824,
441825,
441827,
},
["Play Conversation [DNT]"] = {
441826,
},
["惡化傷勢"] = {
441829,
},
["Send Event, conditioned [DNT]"] = {
441830,
459823,
459824,
464822,
1223920,
1238312,
1238314,
1251103,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G3 Ping to ZZ Interact"] = {
441833,
},
["利爪狂擊"] = {
441835,
},
["野獸蠻力"] = {
441841,
},
["獸群耐力"] = {
441844,
},
["直擊心臟"] = {
441845,
},
["擊倒強者"] = {
441846,
},
["塑造"] = {
441849,
},
["[DNT] Finich combat section 1"] = {
441858,
},
["指示吉吉電池"] = {
441863,
},
["[DNT] Finish combat either section"] = {
441866,
442121,
442148,
447525,
},
["人偶"] = {
441879,
},
["Carrying Y'tekhi[DNT]"] = {
441886,
},
["Fire - cosmetic [DNT]"] = {
441888,
},
["指示電池引爆"] = {
441889,
},
["電池爆炸"] = {
441890,
},
["奈幽蟲族蛛網地雷懸掛長"] = {
441892,
},
["[DNT] Whiskerlash Skull Hat"] = {
441898,
},
["燼釀蜜酒炸彈"] = {
442053,
},
["被岩石碾碎"] = {
441926,
},
["免費食物"] = {
441950,
},
["無形偽裝"] = {
441952,
},
["捉蝴蝶"] = {
441953,
},
["嬉鬧蝴蝶"] = {
441954,
},
["<DNT> Play Conversation"] = {
441956,
442189,
451182,
451184,
451186,
451192,
1226750,
1238146,
1272117,
1272386,
1272963,
1276297,
1276955,
},
["秘法異象"] = {
441959,
452865,
1225561,
1227776,
},
["火花蟲罐子"] = {
441962,
442094,
442099,
442101,
},
["合約技能"] = {
441963,
},
["遠古技藝"] = {
441965,
},
["遠古兇蠻"] = {
441967,
},
["遠古迅捷"] = {
441968,
},
["遠古飢渴"] = {
441977,
1233463,
1233466,
},
["遠古機動"] = {
441981,
},
["套裝：盧考的面具"] = {
441987,
},
["套裝：凱弗亞西帝的面具"] = {
441988,
},
["[DNT] Drain Cosmetic Phase"] = {
441989,
},
["黑暗中的聖光"] = {
441991,
},
["出入實驗室"] = {
441992,
},
["Maintain Pheromone Aura [DNT]"] = {
441993,
},
["[DNT] Combat Section 2!"] = {
442000,
},
["[DNT] Finish combat section 2"] = {
442035,
},
["偵測幻象"] = {
442036,
},
["織繭"] = {
442039,
442040,
442303,
442323,
},
["不穩定化合物：沉睡"] = {
442044,
},
["[DNT] Splash Visual"] = {
442051,
},
["破甲鐵斬"] = {
442052,
},
["上酒了"] = {
442079,
},
["生成礦石塊"] = {
442086,
442087,
442088,
442089,
442090,
442091,
},
["[DNT] Summon Parrot"] = {
442109,
},
["Web Beam - Left Leg [DNT]"] = {
442110,
},
["Web Beam - Right Leg [DNT]"] = {
442112,
},
["[DNT] Summon Parrot - Only Summoner"] = {
442113,
},
["暗影擊殺"] = {
442114,
442115,
},
["泡沫"] = {
442117,
442122,
},
["挖得太高"] = {
442118,
442165,
},
["[DNT] Awakening The Machine End/Teleport/Failstate"] = {
442120,
},
["報到"] = {
442123,
},
["First Ascended Name Override [DNT]"] = {
442127,
},
["不穩定化合物：回春"] = {
442130,
},
["不穩定化合物：受難"] = {
442131,
},
["不穩定化合物：不撓"] = {
442132,
},
["不穩定化合物：貪婪"] = {
442133,
},
["<DNT> Placeholder Text"] = {
472799,
473884,
1220652,
1223369,
1227871,
1235680,
1262285,
},
["<DNT> Send Event"] = {
442152,
},
["黑暗蒙蔽"] = {
442169,
},
["致敬靜止的土靈"] = {
442170,
},
["光之目盲"] = {
442172,
442173,
},
["沙之抽取"] = {
442174,
},
["藻之抽取"] = {
442175,
},
["水之抽取"] = {
442176,
},
["危險天際"] = {
442187,
},
["[DNT]Cancel Husband Nerubian Summon"] = {
442195,
},
["危機解除！"] = {
442196,
},
["幫助克拉斯金"] = {
442198,
},
["Channel: Dark Water Magic to Target and cosmetic stun"] = {
442199,
},
["Summon Webslinger [DNT]"] = {
442200,
461340,
},
["[DNT] Player Mounts Shraubendre - 12"] = {
442220,
},
["Small Distraction - Credit"] = {
442245,
},
["呼叫蟲網法師"] = {
442249,
},
["[DNT] Cosmetic Spawn State Emerge Freeze"] = {
442252,
},
["[DNT]Hailing Klaskin"] = {
442256,
},
["[DNT] Clothing Shifter"] = {
442258,
},
["[DNT]Cancel Hail Klaskin Root Aura"] = {
442260,
},
["生成寄生蟲"] = {
442261,
},
["能量達到100"] = {
442262,
1311506,
},
["Despawn Me (DNT)"] = {
442265,
},
["礦菇爆發"] = {
442266,
442279,
},
["[DNT]Player Aura for Combat Tracking"] = {
442281,
},
["[DNT]Husband Aura for Combat Tracking"] = {
442282,
},
["[DNT]Cancel Combat Tracking Aura on Husband"] = {
442283,
},
["[DNT]Coast is Clear Kill Credit"] = {
442286,
},
["飛升亂舞"] = {
442287,
},
["測試武器入鞘"] = {
442288,
},
["血腥結局"] = {
442289,
},
["戰刃技藝"] = {
442290,
444661,
444810,
},
["斬掠戰刃"] = {
442294,
444686,
444764,
1283344,
},
["[DNT]Returned Husband Kill Credit Spell"] = {
442298,
},
["[DNT] Cosmetic Spell"] = {
442302,
},
["偵察晦影市集"] = {
442308,
442310,
},
["偵察抽搐峽谷"] = {
442312,
},
["[DNT] Haimaz Flower Hat"] = {
442314,
},
["召喚的河流"] = {
455493,
},
["[DNT] 11.0 Z1 - Max Level - Stormriders Assessed"] = {
442317,
},
["純屬虛構"] = {
442318,
442322,
},
["[DNT] Healer Threat Reduction"] = {
442320,
},
["[DNT] Trigger Shraubendre"] = {
442325,
},
["精煉鉍礦|A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442328,
},
["精煉鉍礦|A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442329,
},
["精煉亞基岩|A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442330,
},
["精煉亞基岩|A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442331,
},
["精煉鐵爪礦石|A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442332,
},
["精煉鐵爪礦石|A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442333,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Egress - Teleport Version [DNT]"] = {
442335,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Egress - Teleport Version [DNT]"] = {
442336,
},
["啟動巨龍群島"] = {
442340,
},
["[DNT]Ping Guardian Klaskin to Despawn"] = {
442341,
},
["啟動扎拉萊克洞窟與時間裂隙"] = {
442342,
},
["啟動翡翠夢境"] = {
442343,
},
["[DNT]Ping Snack Klaskin to Teleport"] = {
442344,
},
["[DNT] Hearing Whispers"] = {
442346,
},
["發射火炮"] = {
442347,
},
["Dummy Interact with Point Anim"] = {
442349,
},
["[DNT]Cancel Maintain Aura Klaskin"] = {
442350,
},
["Gossip NPC Appearance - Noblegarden"] = {
442352,
},
["Gossip NPC Appearance - Love is in the Air [DNT]"] = {
442353,
},
["[DNT]Ping Husband and Wife to Clone for RP"] = {
442356,
},
["[DNT] Talk and Fly Delay"] = {
442357,
},
["[DNT]Aura for Player to see Snack Husband"] = {
442359,
},
["[DNT]Cancel Snack Husband Aura"] = {
442360,
},
["[DNT] Despawn Personal Clones"] = {
442365,
471708,
1265503,
1265946,
1278015,
},
["召喚艾爾莫‧種心"] = {
442368,
442370,
},
["閃電壁壘"] = {
443239,
},
["Water - Cosmetic - 0d rotation"] = {
442374,
},
["Water - Cosmetic - 0d rotation - Red 1"] = {
442375,
},
["Water - Cosmetic - 0d rotation - Yellow 2"] = {
442376,
},
["Water - Cosmetic - 0d rotation - Blue 3"] = {
442377,
},
["<DNT> Choice"] = {
442383,
1261392,
1296066,
1301559,
1310051,
1310070,
},
["[DNT]Feign Death"] = {
442386,
},
["投擲星星微光蟲"] = {
442388,
},
["星星微光蟲"] = {
442389,
},
["<DNT> Delay Test"] = {
442394,
},
["Burrow Effect [DNT]"] = {
442398,
},
["翻過的土"] = {
442412,
},
["蹦跳！"] = {
442414,
442415,
1281715,
},
["鐵織長槍"] = {
442418,
},
["[DNT] Player Tracker - Teammate In Storm"] = {
442420,
},
["冷靜！"] = {
442427,
},
["冬幕節碎裂者"] = {
442433,
},
["風暴統御者"] = {
442485,
442494,
442550,
442552,
442575,
442594,
442597,
442598,
442600,
442820,
442823,
442824,
442826,
442827,
442828,
442830,
442832,
442833,
442835,
442836,
442838,
442842,
442844,
442845,
442846,
442855,
442857,
442858,
442860,
442865,
442867,
442868,
442869,
},
["戰刃亂舞"] = {
442435,
},
["探究夥伴"] = {
442446,
},
["KC: Helped Small [DNT]"] = {
442447,
},
["獰織牢籠"] = {
450754,
},
["白銀之手石角"] = {
442454,
},
["[DNT] Lightning Absorb"] = {
442458,
},
["黑血力量"] = {
442464,
},
["[DNT] Die Already"] = {
442467,
},
["[DNT] Summon Reward"] = {
442468,
457952,
457954,
458231,
458232,
458234,
458236,
458237,
458239,
458240,
458241,
458242,
},
["KC: Helped Large [DNT]"] = {
442481,
},
["敏銳交戰"] = {
442497,
},
["Cruel [DNT]"] = {
442499,
442500,
},
["戰刃之飢"] = {
442502,
442503,
442507,
463765,
},
["清潔生苔的土靈"] = {
442513,
},
["粗暴"] = {
442517,
453038,
},
["優惠時段"] = {
442525,
442542,
442545,
},
["微光照明"] = {
442529,
},
["[DNT] Summon Sweets-smelling mole"] = {
442537,
},
["Cosmetic Piece"] = {
442538,
442554,
442555,
442556,
442557,
1248618,
1248634,
1248635,
1248654,
1248656,
1248778,
},
["[DNT] Batzvara - Terrace Randoms - START PING"] = {
442541,
},
["[DNT] Push Actionset"] = {
442547,
},
["微光閃爍"] = {
442564,
},
["幽影甲殼"] = {
442566,
},
["風暴充能皮革"] = {
442567,
},
["Convo Launcher - Midpoint [DNT]"] = {
442568,
},
["無日甲殼"] = {
442569,
},
["Maintain Summon - Batzvara [DNT]"] = {
442570,
442571,
},
["雷霆毛皮"] = {
442572,
},
["[DNT] Time Boss Non Interactable"] = {
442576,
},
["假死（坐姿+拿出武器）"] = {
442588,
},
["Storm Energy [DNT]"] = {
442590,
442591,
},
["漠視"] = {
442611,
},
["提升感官"] = {
442614,
},
["斬掠印記"] = {
442624,
442679,
},
["純熟磨刀者"] = {
442626,
1226060,
},
["大師級磨刀者"] = {
442630,
1226061,
},
["噴吐出血"] = {
442631,
442635,
442656,
445936,
454848,
464223,
},
["純熟切肉者"] = {
442637,
},
["高級切肉者"] = {
442639,
},
["大師級切肉者"] = {
442640,
},
["群聚驚喜"] = {
442641,
442995,
},
["那是什麼？"] = {
442642,
442653,
},
["鏡面彩虹魚誘餌"] = {
442644,
},
["靜河鱸誘餌"] = {
442645,
},
["多恩狗魚誘餌"] = {
442646,
},
["阿拉索錘頭魚誘餌"] = {
442647,
},
["咆哮釣手尋覓魚誘餌"] = {
442648,
},
["灌注：水晶"] = {
442649,
},
["灌注：孢子"] = {
442650,
},
["灌注：扭動"] = {
442651,
},
["誘獸香氣"] = {
442654,
},
["極效野獸誘餌"] = {
442655,
},
["Delve Key Pickup Credit"] = {
442658,
},
["加入「突破城牆！」的佇列"] = {
442667,
442668,
},
["加入狂濤港的佇列"] = {
442669,
},
["加入襲擊韶嘛喇的佇列"] = {
442670,
},
["加入襲擊札布圖拉的佇列"] = {
442671,
},
["加入「飛上天吧！」的佇列"] = {
442672,
442673,
},
["加入衫布敗亡的佇列"] = {
442674,
442675,
},
["加入雷王的珍寶的佇列"] = {
442676,
},
["Mole Target [DNT]"] = {
442677,
},
["Marker Guide [DNT]"] = {
442681,
},
["奧達奇戰術"] = {
442683,
},
["戰鬥快感"] = {
442686,
442688,
442695,
1227062,
},
["雪怒導引"] = {
442687,
},
["Alleria Timeline [DNT]"] = {
442692,
},
["巨型蜘蛛誕生"] = {
442697,
},
["AlleriaRemovedVoidBubble [ DNT]"] = {
442698,
443187,
},
["多汁的幼蟲"] = {
442700,
},
["復仇火靈"] = {
443100,
},
["虛無艾蘭里亞"] = {
442707,
},
["沒有訪客！"] = {
442709,
},
["11.0 Z2 - 最高等級 - Ch 3 - Q11 - 沒有訪客踢回"] = {
442712,
},
["Q06 Cancel [DNT]"] = {
442713,
},
["加入找出神秘食材的佇列"] = {
442716,
},
["加入湯麵時刻的佇列"] = {
442717,
},
["奧達奇之怒"] = {
442718,
444806,
},
["飢饞之蟲誕生"] = {
442722,
},
["鮮血寄生蟲"] = {
442728,
},
["[DNT] Cosmetic Dust Visual Attack No Target"] = {
442729,
},
["不可腐化之魂"] = {
442736,
442788,
},
["蛋籃狂暴"] = {
442741,
},
["寺院訓練"] = {
442743,
},
["力量點心！"] = {
442746,
442751,
},
["怒兆之護"] = {
442747,
442749,
},
["11.0 Z2 - Ch 3 - Q11 - 首領 - 2. 要塞"] = {
442791,
},
["血紅溢流"] = {
463067,
463096,
463295,
463318,
},
["[DNT] Summon Guidebian"] = {
442797,
},
["Quest Accept Timeline [DNT]"] = {
442798,
},
["11.0 Z2 - Ch 3 - Q11 - 首領 - 1. 要塞"] = {
442805,
},
["重傷追獵"] = {
442806,
474339,
},
["[DNT] War Golems Awaken [WGA]"] = {
442815,
},
["聖獸統御"] = {
442818,
442850,
},
["[DNT] Ping Beast Captive"] = {
442899,
},
["Keep Ending Scene Active [DNT]"] = {
442907,
},
["Cleave Trigger"] = {
442916,
},
["[DNT] The Water Flows"] = {
442920,
},
["[DNT] Robot Attack Conversation 04"] = {
442954,
},
["[DNT] Robot Attack Conversation 05"] = {
442955,
},
["[DNT] Robot Attack Conversation 06"] = {
442956,
},
["[DNT] Robot Attack Conversation 07"] = {
442957,
},
["[DNT] Robot Attack Conversation 08"] = {
442958,
},
["[DNT] Giant Robot Health Thresholds"] = {
442959,
},
["巡邏火炬"] = {
442963,
},
["[DNT] Ludwin VFX"] = {
442964,
},
["[DNT] Camera flash"] = {
442965,
1217569,
},
["[DNT] Fog 1"] = {
442966,
},
["[DNT] 11.0 Z1 - Max Level - 11 - Lufsela Rename (RPS)"] = {
442967,
},
["織絲者的指導"] = {
442981,
},
["將軍的方陣"] = {
442982,
442999,
443026,
},
["輔臣的機智"] = {
442983,
},
["魔法堆肥"] = {
442988,
1221179,
},
["灌能堆肥"] = {
442989,
1221180,
},
["強化堆肥"] = {
442990,
1221181,
},
["釋放蟲群"] = {
442994,
443064,
},
["Faerin Combat Name Override [DNT]"] = {
443008,
},
["Faerin Override Force Reaction (DNT)"] = {
443009,
},
["時光穩定"] = {
443010,
443096,
1241269,
},
["線"] = {
443011,
},
["永恆同享"] = {
443013,
443025,
},
["燃燒真菌孢子莢"] = {
443018,
},
["鐵織龍捲風"] = {
443027,
443036,
},
["天尊導體"] = {
448380,
1248989,
1248992,
},
["[DNT] Weaver - Level 1 Unlock"] = {
443033,
},
["(DNT) Kill Credit: Horde Banner Placed"] = {
443035,
},
["[DNT] Weaver Minus 1500"] = {
443045,
},
["高級超載者"] = {
443047,
449025,
1223016,
1225600,
},
["蹦跳"] = {
443051,
},
["扭曲猛擊"] = {
443052,
},
["捕獵者猛擊"] = {
443054,
443057,
},
["[DNT] Invisible"] = {
443055,
1266671,
1290623,
1314304,
},
["翠玉聖所"] = {
443059,
448508,
},
["收集法杖"] = {
443062,
},
["踹飛助手"] = {
443067,
},
["尖刺爆發"] = {
443071,
443089,
443091,
},
["白虎之勇"] = {
443087,
443088,
457917,
460127,
},
["[DNT] End Q03/04 Conversation"] = {
443094,
},
["[DNT] Can Start Q03/04 Conversation"] = {
443095,
},
["[DNT] Ausgazur - Wax Gossip - START PING"] = {
443098,
},
["拉動金蛋"] = {
443101,
443103,
443307,
},
["[DNT] Brewery Cosmetic RP - Feed Bees"] = {
443108,
},
["輻光扭曲菌絲"] = {
443109,
},
["公羊衝鋒"] = {
443114,
443185,
},
["Ram Charge"] = {
443115,
},
["麋鹿衝鋒"] = {
443116,
443146,
},
["Moose Charge"] = {
443117,
},
["[DNT]冬幕節拉炮 - 推戰利品"] = {
443121,
},
["「戰敗」道具"] = {
443129,
},
["無鑰炎"] = {
443131,
},
["[DNT] See Bonus Objective"] = {
443132,
},
["自動槍械"] = {
443133,
},
["自動火箭"] = {
443134,
443135,
},
["[RP]首領生成"] = {
443261,
},
["掩蔽脈衝"] = {
443138,
443172,
},
["[DNT] Remove Threat"] = {
443152,
},
["[DNT] Player Appearance Aura - Force Worgen Form"] = {
443155,
},
["Interact Dummy"] = {
443158,
1259454,
},
["[DNT] World State Script - Public Event - Skardyn Swarm Kill Increment"] = {
443160,
},
["驅散形態"] = {
443166,
},
["逃脫絲線"] = {
443167,
},
["黑暗吞噬"] = {
443175,
},
["Grant Kill Credit: Fog sample collected - ANY [DNT]"] = {
443173,
},
["褻瀆之刃"] = {
443179,
443182,
},
["(DNT) Kill Credit: Horde Decorations Placed"] = {
443180,
},
["回頭"] = {
443183,
},
["SMAAAAASH! (Creature) [DNT]"] = {
443186,
},
["費洛蒙失效"] = {
443190,
444905,
},
["Anub'zekt Insect RP [DNT]"] = {
443191,
},
["赤紅之雨"] = {
443203,
443305,
459953,
459955,
459956,
459969,
},
["調整裝備"] = {
443219,
},
["向烈焰喝采！"] = {
443231,
},
["凝膠軟膏"] = {
443269,
443310,
},
["翻騰藥劑"] = {
443268,
443271,
},
["惡臭媚藥"] = {
443270,
},
["脆弱的薄膜"] = {
443245,
443298,
446003,
446016,
},
["褻瀆打擊"] = {
443246,
443247,
},
["Prepare and Port"] = {
443249,
443251,
},
["準備並轉移"] = {
443250,
443252,
445903,
454035,
454036,
454038,
454039,
454520,
},
["紅鶴翔舞"] = {
443255,
443263,
443272,
443611,
443614,
457459,
},
["[DND] Neutral Firework"] = {
443267,
},
["失去握力"] = {
443277,
443306,
452994,
},
["召喚丹德"] = {
443280,
443281,
},
["[DNT] Ping POI blob bunny"] = {
443283,
1224483,
},
["玉蛟之心"] = {
443294,
},
["眠行"] = {
443301,
457026,
},
["Skardyn Jump [DNT]"] = {
443313,
454664,
},
["攀爬者的危機"] = {
443314,
443477,
},
["[DNT] Timerunning - Set Bind to Hub 1"] = {
443317,
},
["[DNT] Tell Seagulls to Move"] = {
443318,
},
["SMAAAAASH! (Quest Object) [DNT]"] = {
443319,
},
["[DNT] Tell Seagulls to Disembark"] = {
443321,
},
["[DNT] Tell Seagulls to Board"] = {
443322,
},
["SMAAAAASH! (Helpful Spell-Giving Object) [DNT]"] = {
443323,
},
["飛船彈藥"] = {
443326,
},
["投擲彈藥"] = {
443327,
},
["[DNT] Cancel Sleep"] = {
443332,
},
["Teleport Outside (DNT)"] = {
443335,
},
["斯卡汀群 - 跳躍衝鋒落地"] = {
443341,
},
["風元素戲服"] = {
443343,
},
["Map Icon Debug"] = {
443349,
},
["放置集霧者"] = {
443370,
},
["Faerin Vertex Alpha 0 [DNT]"] = {
443373,
},
["學習塑形：強襲之王外袍"] = {
443375,
},
["學習塑形：強襲之王眼罩"] = {
443376,
},
["阿爾加盟誓符印"] = {
452310,
452325,
452457,
452459,
452496,
452498,
},
["[DNT] Fog Collector summon"] = {
443379,
},
["混亂斯卡汀核心"] = {
449259,
449267,
},
["燼釀蜜酒杯"] = {
443381,
446866,
450493,
450502,
450610,
},
["饞蜜蜂鳴器"] = {
443387,
448903,
450038,
469579,
},
["合成造酒器"] = {
449376,
449381,
449490,
},
["黑塔動畫"] = {
443400,
443406,
471096,
},
["斯卡莫拉克裂片"] = {
449799,
},
["齒輪環發射器"] = {
449842,
},
["廢詠者的和聲"] = {
450002,
},
["至高代言者之凝"] = {
450922,
451247,
},
["元素殘響"] = {
443418,
},
["攜帶蛛網線捲"] = {
443419,
},
["先祖之誼"] = {
443423,
},
["靈行者氣勢"] = {
443425,
},
["大地共融"] = {
443441,
},
["儀式共融"] = {
443445,
},
["最終意志"] = {
443446,
1215748,
},
["元能至尊"] = {
443447,
},
["原初巔峰"] = {
443448,
},
["潛藏智慧"] = {
443449,
},
["天降祭禮"] = {
443451,
},
["先祖迅捷"] = {
448861,
448866,
},
["旋翼機高亮"] = {
443466,
},
["[DNT] Oil well go dark"] = {
443470,
},
["[DNT] Korgran CDI change"] = {
443476,
},
["永久假死（血池 + 箭頭）"] = {
443479,
},
["慢性自殺"] = {
443480,
443481,
},
["[DNT] Summon - South"] = {
443484,
},
["[DNT] Maintain Summons - South"] = {
443485,
},
["死亡循環"] = {
1290864,
},
["[DNT] Safety Teleport"] = {
443489,
},
["[DNT] Q01 - Accept Cover Spell"] = {
443490,
},
["[DNT] Giant Robot Calls Sundraskeld"] = {
443496,
},
["[DNT] Beehive Stalker Aura"] = {
443504,
},
["[DNT] Beehive"] = {
443505,
448243,
448254,
},
["狂濤水域"] = {
443508,
},
["[DNT] Mount Up on Supercharged Rook - North"] = {
443517,
},
["[DNT] Giant Robot Calls Austraskeld"] = {
443521,
},
["[DNT] Giant Robot Calls Nurdraskeld"] = {
443522,
},
["蠟燭領導者的哨子"] = {
450416,
450458,
450459,
450460,
},
["蠟燭大王的雕刻刀"] = {
451808,
451856,
},
["黑暗殘骸"] = {
451602,
},
["聖光奉獻之書"] = {
450674,
},
["爆發聖光裂片"] = {
450930,
},
["米雷達爾的鳴鐘"] = {
450551,
},
["[DNT] Summon - East"] = {
443542,
},
["[DNT] Maintain Summons - East"] = {
443543,
},
["折射突擊模組"] = {
451779,
},
["[DNT] Summon - North"] = {
443547,
},
["[DNT] Maintain Summons - North"] = {
443548,
},
["麋鹿衝鋒擊退"] = {
443553,
},
["雙牙器具"] = {
450157,
450204,
},
["卷鬚混合物"] = {
452368,
452371,
},
["攜帶可疑的注射器"] = {
443561,
},
["攜帶編織剪"] = {
443562,
},
["釋放鏽蜱"] = {
443563,
},
["赤吉迅捷"] = {
443566,
443569,
},
["內在導引"] = {
443571,
},
["祥鶴式"] = {
443572,
},
["玄牛式"] = {
443574,
455068,
455071,
},
["靈蛟式"] = {
443576,
},
["交織命運"] = {
443578,
443579,
443580,
443581,
443582,
454360,
454363,
454398,
454399,
454400,
454401,
},
["倒下劇毒"] = {
443583,
},
["內在統一"] = {
443589,
443591,
443592,
},
["水元素戲服"] = {
443597,
},
["失控暴怒"] = {
443598,
},
["投擲麻痺藥水"] = {
443599,
443600,
443601,
},
["Swimmer Aura [DNT]"] = {
443607,
},
["[DNT] Ping Celle"] = {
443610,
},
["悚然嘔吐"] = {
459801,
463968,
},
["Dornogal Portal Cosmetic [DNT]"] = {
443618,
},
["部隊蠻兵戲服"] = {
443619,
461974,
},
["多恩諾加平民戲服"] = {
443624,
461975,
},
["玉龍智慧"] = {
443625,
},
["[DNT] Fog Collector Override Aura"] = {
443633,
},
["近期打過招呼"] = {
443642,
},
["泰坦高射砲"] = {
443644,
444899,
},
["泰坦高射砲 - 開啟"] = {
443645,
},
["[DNT] Giant Robot Cosmetic Cannon"] = {
443648,
},
["[DNT] Homing Missile Aura"] = {
443651,
},
["[DNT] Shield"] = {
443652,
1253693,
},
["輝煌勝利"] = {
443669,
443671,
},
["[DNT] Weaver - Level 2 Unlock"] = {
443674,
},
["[DNT] Weaver - Level 3 Unlock"] = {
443675,
},
["[DNT] Weaver - Level 4 Unlock"] = {
443676,
},
["[DNT] General - Level 1 Unlock"] = {
443677,
},
["[DNT] General - Level 2 Unlock"] = {
443679,
},
["[DNT] General - Level 3 Unlock"] = {
443680,
},
["[DNT] General - Level 4 Unlock"] = {
443681,
},
["[DNT] Vizier - Level 1 Unlock"] = {
443682,
},
["[DNT] Vizier - Level 2 Unlock"] = {
443683,
},
["[DNT] Vizier - Level 3 Unlock"] = {
443684,
},
["[DNT] Vizier - Level 4 Unlock"] = {
443686,
},
["龍骨荒野 - 司瑟拉圖斯事件光環"] = {
443687,
},
["劇毒勝利"] = {
443711,
},
["探勘者皮上衣"] = {
443695,
},
["探勘者皮薄靴"] = {
443696,
},
["探勘者熟稔長手套"] = {
443697,
},
["探勘者熟稔帽子"] = {
443698,
},
["探勘者熟稔馬褲"] = {
443699,
},
["探勘者熟稔護肩"] = {
443700,
},
["探勘者熟稔束帶"] = {
443701,
},
["探勘者皮手環"] = {
443702,
},
["追蹤者甲殼鍊衫"] = {
443703,
},
["追蹤者甲殼高筒靴"] = {
443704,
},
["追蹤者韌化手甲"] = {
443705,
},
["追蹤者韌化頭盔"] = {
443706,
},
["追蹤者韌化鍊環"] = {
443707,
},
["追蹤者韌化肩衛"] = {
443708,
},
["追蹤者韌化束腰"] = {
443709,
},
["追蹤者甲殼腕輪"] = {
443710,
},
["Glamrok Pet Unlock <DNT>"] = {
443712,
},
["Title Unlock <DNT>"] = {
443713,
},
["Pepe Unlock <DNT>"] = {
443714,
},
["Toy Unlock <DNT>"] = {
443715,
},
["Quest Unlock <DNT>"] = {
443716,
},
["秘密寶藏"] = {
443732,
},
["儀式之火"] = {
1218411,
1218431,
},
["11.0 搬運箱子 - 阿拉希"] = {
443738,
},
["分裂魔法"] = {
443739,
},
["司瑟拉圖斯的保護"] = {
443741,
443746,
},
["[DNT] Play Fight"] = {
443744,
},
["Ping Stormguard Death [DNT]"] = {
443756,
},
["On Quest Accept - Urtago to Outpost"] = {
443757,
},
["[DNT] Scorpion Boss Summon"] = {
443765,
},
["Glow Visual [DNT]"] = {
443767,
},
["剛達加茲平民戲服"] = {
443769,
461972,
},
["收集祝福"] = {
443791,
},
["未完成"] = {
443792,
},
["控制臺故障"] = {
443799,
443800,
443802,
},
["投擲木頭"] = {
443803,
443804,
},
["[DNT] Summon Niffen"] = {
443805,
},
["記憶扼殺"] = {
443810,
443811,
445955,
445957,
},
["[DNT] 11.0 Z1 - Ultra Rare Robot Attack - On Quest (RPS)"] = {
443815,
},
["[DNT] Cosmetic - Sleeping Giants"] = {
443817,
443821,
},
["[DNT] Giant Robot Fight Aura Removals"] = {
443818,
470512,
},
["[DNT] ARTC - ALW"] = {
443820,
},
["加滿燃料"] = {
443823,
456429,
456430,
},
["黑暗吞沒"] = {
451409,
451411,
},
["無光交流"] = {
443832,
450051,
450054,
461078,
461218,
},
["荒寂奔湧"] = {
443840,
},
["空氣淨化機消散"] = {
443844,
},
["Gleaming [DNT]"] = {
443845,
},
["剛受到滋養"] = {
443857,
},
["Dragonblight - Purge Corpses - Scenario Aura [DNT]"] = {
443859,
},
["淨化空氣"] = {
443862,
1217812,
},
["攜帶火焰微粒"] = {
443865,
},
["投擲燃料"] = {
443867,
},
["製造圖騰"] = {
443874,
443875,
1217842,
1217860,
},
["什麼東西打我？"] = {
443876,
},
["[DNT] Remove Giant Auras"] = {
443883,
443884,
443885,
},
["Scourge Package Visual"] = {
443887,
},
["深淵注入"] = {
454037,
454040,
},
["[DNT] Slow"] = {
443890,
},
["[DNT] Death Board Conversation"] = {
443894,
},
["Portalkeeper Visual [DNT]"] = {
443904,
1218711,
1238025,
},
["[DNT] Cover Spell Nourishment"] = {
443912,
},
["金屬破片"] = {
443913,
},
["鐵織絞喉"] = {
443924,
443926,
},
["[DNT] Disable Player Auto Attack"] = {
443927,
},
["[DNT] Player Idle Anim Replacement"] = {
443928,
},
["追擊甲蟲"] = {
443929,
443943,
450364,
450365,
},
["[DNT] Deviate Fish Scenario Marker"] = {
443932,
},
["Spirit Transform [DNT]"] = {
443946,
443989,
444003,
444012,
},
["Spirit Visual [DNT]"] = {
443947,
},
["陳舊的風暴之緣外衣"] = {
443951,
},
["Soul Burst [DNT]"] = {
443955,
},
["悶燃花粉鍊衫"] = {
443961,
},
["Guardians: Baron (DNT)"] = {
443966,
},
["[DNT] Deviate Fish Buff Randomizer"] = {
443967,
},
["迷霧追蹤器"] = {
443970,
},
["血寒劇毒"] = {
443978,
},
["飽食蜂蜜"] = {
443983,
},
["Summon: Disc [DNT]"] = {
443987,
},
["輕絲之織"] = {
443998,
444029,
},
["[DNT] Talk To Me"] = {
444004,
1215607,
1224470,
1261314,
1265796,
1273012,
1280619,
},
["騎士冠軍"] = {
444005,
},
["Teleport to HIllside (2s Delay) [DNT]"] = {
444007,
},
["骸馬奔馳"] = {
444008,
444932,
448936,
},
["死亡戰騎"] = {
444010,
461461,
},
["[DNT] Normal Phase"] = {
444013,
444014,
},
["Chest Blocker [DNT]"] = {
444015,
},
["施打抗麻痺藥劑"] = {
444021,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - South"] = {
444026,
},
["雲霧農場"] = {
444027,
},
["[DNT] Cloud Farming Credit"] = {
444028,
},
["邪惡烈焰"] = {
444031,
},
["[DNT] Aggro Puppets"] = {
444032,
},
["懷特邁恩之飢"] = {
444033,
},
["飢渴之噬"] = {
444037,
},
["啟示錄"] = {
444040,
444244,
},
["莫格萊尼的力量"] = {
444047,
},
["納茲格寧姆之征"] = {
444052,
},
["Kill Credit: Drills Powered [DNT]"] = {
444053,
},
["[DNT] Shadowy Fog Beast"] = {
444058,
449478,
},
["[DNT] Giant Robot Fight Accessibility Aura Removals"] = {
444060,
},
["揮手告別"] = {
444061,
444062,
},
["Despawn Shadeling [DNT]"] = {
444064,
},
["[DNT]Fireworks Celebration"] = {
444065,
},
["騎士之援"] = {
444074,
},
["甲殼襯墊毛皮"] = {
444075,
},
["水晶融合毛皮"] = {
444076,
},
["扭動毛皮"] = {
444077,
},
["孢子包覆毛皮"] = {
444078,
},
["脈能融合毛皮"] = {
444079,
},
["[DNT] King Mosh Scenario Marker"] = {
444080,
},
["天啟之約"] = {
444083,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - East"] = {
444084,
},
["甲殼護甲飾環"] = {
444086,
},
["風觸武器裹布"] = {
444087,
},
["Dragonblight - Rescue Tadpoles - Scenario Aura [DNT]"] = {
444092,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - North"] = {
444093,
},
["托爾貝恩之冰怒"] = {
444097,
},
["淵誓威脅"] = {
444099,
},
["真菌掌控"] = {
444100,
},
["雙層護甲片"] = {
444104,
},
["藥劑師的軟帽"] = {
444105,
},
["鋼板圍裙"] = {
444107,
},
["廢料工匠手套"] = {
444110,
},
["園丁的籃子"] = {
444112,
},
["寶石切割圍裙"] = {
444114,
},
["塑皮者罩篷"] = {
444116,
},
["尋皮者背包"] = {
444118,
},
["尋皮者帽子"] = {
444120,
},
["震雷皮鼓"] = {
444122,
},
["[DNT] Summon Guardian: Noli Marlen"] = {
444125,
444126,
},
["[DNT] Fog Tracer Override Aura"] = {
444129,
},
["Water Heal [DNT]"] = {
444130,
444133,
},
["[DNT] King Gordok Scenario Marker"] = {
444138,
},
["競速時間：多恩諾加甩尾賽道"] = {
444141,
},
["競速時間：風暴崗勘察賽道"] = {
444142,
},
["競速時間：盆地旁路賽道"] = {
444143,
},
["競速時間：林野賽道"] = {
444144,
},
["失控自爆"] = {
444145,
444175,
},
["競速時間：雷首追跡賽道"] = {
444146,
},
["競速時間：礦石場急彎賽道"] = {
444147,
},
["競速時間：土靈工作場迂迴賽道"] = {
444148,
},
["競速時間：鳴響深淵休閒賽道"] = {
444149,
},
["競速時間：蟲鳴遊行賽道"] = {
444150,
},
["競速時間：激瀑河巡航賽道"] = {
444151,
},
["競速時間：泰洛科彎曲賽道"] = {
444152,
},
["荒疫風暴"] = {
444174,
444180,
},
["競速時間：機會營地漫步賽道"] = {
444154,
},
["競速時間：頓內爾繞行賽道"] = {
444155,
},
["競速時間：忒尼爾穿越賽道"] = {
444156,
},
["競速時間：聖光壁壘陡降賽道"] = {
444157,
},
["競速時間：靜石彎道"] = {
444158,
},
["競速時間：米雷達爾曲折賽道"] = {
444159,
},
["競速時間：瓦爾罕冒險賽道"] = {
444161,
},
["競速時間：蛛絲城彎曲賽道"] = {
444162,
},
["競速時間：狂暴汙淵沉降賽道"] = {
444163,
},
["競速時間：織絲者之翼賽道"] = {
444164,
},
["奇維扎的殘酷刑具"] = {
444166,
},
["競速時間：拉克-阿哈特急速賽道"] = {
444167,
},
["競速時間：地穴急降賽道"] = {
444168,
},
["競速時間：攻城堡急奔賽道"] = {
444169,
},
["饑饞的鹿殼蟲生成"] = {
444170,
444179,
},
["傳導烈焰"] = {
471953,
471957,
471992,
},
["卡茲阿爾加研磨"] = {
444181,
},
["阿爾加草藥學概論"] = {
444182,
},
["阿爾加採礦概論"] = {
444183,
},
["阿爾加鍛造概論"] = {
444184,
},
["阿爾加製皮概論"] = {
444185,
},
["阿爾加裁縫概論"] = {
444186,
},
["阿爾加鍊金術概論"] = {
444187,
},
["阿爾加附魔概論"] = {
444188,
},
["阿爾加珠寶設計概論"] = {
444189,
},
["編典綠木"] = {
444190,
},
["無盡密文"] = {
444191,
},
["暗月符印：晉升"] = {
444192,
},
["暗月符印：烈光"] = {
444193,
},
["暗月符印：共生"] = {
444194,
},
["暗月符印：生機"] = {
444195,
},
["審判官火炬"] = {
444196,
},
["遊民的火炬"] = {
444197,
},
["遊民的精緻拐杖"] = {
444198,
},
["遊民的彈跳短棒"] = {
444199,
},
["審判官拐杖"] = {
444200,
},
["審判官短棒"] = {
444201,
},
["梵陀符文：奈幽巴宮殿"] = {
444203,
457609,
458667,
458668,
},
["雕銘師的輕量羽毛筆"] = {
444204,
},
["雄辯羽毛筆"] = {
444205,
},
["高速鍊金師的混合節杖"] = {
444206,
},
["燒焦的桿麵棍"] = {
444208,
},
["阿爾加極光書狀"] = {
444210,
},
["阿爾加閃焰書狀"] = {
444211,
},
["阿爾加炎光書狀"] = {
444212,
},
["阿爾加和諧書狀"] = {
444213,
},
["阿爾加無雙書狀"] = {
444214,
},
["阿爾加速刃書狀"] = {
444215,
},
["暗影墨水"] = {
444221,
},
["日沐墨水"] = {
444222,
},
["阿爾加工程學概論"] = {
444223,
},
["抄寫：晉升"] = {
444224,
},
["抄寫：生機"] = {
444225,
},
["抄寫：共生"] = {
444226,
},
["抄寫：烈光"] = {
444227,
},
["阿爾加剝皮概論"] = {
444236,
},
["[DNT] Gahz'rilla Scenario Marker"] = {
444237,
},
["Ingredient A Visuals"] = {
444239,
1246523,
},
["Ingredient B Visuals"] = {
444240,
1246525,
},
["Ingredient C Visuals"] = {
444241,
1246526,
},
["分裂球體"] = {
444256,
},
["[DNT] Spider Eyes Scenario Marker"] = {
444262,
},
["銅鬚家族羅盤"] = {
444312,
},
["[DNT] Desk Jump"] = {
444267,
444268,
},
["艾澤拉斯之聲"] = {
444270,
},
["Ping: First fog trace hit [DNT]"] = {
444272,
},
["[DNT] Spider Eyes Credit Normal"] = {
444279,
444300,
},
["Kobold Carry Scrap [DNT]"] = {
444281,
},
["機器人傳送"] = {
444283,
463322,
},
["封存記憶"] = {
444287,
},
["指示目標"] = {
444293,
},
["操偶大師之弦"] = {
444294,
452778,
},
["PushActionset Spawn Kobold Scrounger [DNT]"] = {
444295,
},
["Offers Sargerite [DNT]"] = {
444299,
},
["離開絲線"] = {
444305,
},
["[DNT] Cancel Beckon Conversation + Despawn Clones + Send Event"] = {
444315,
},
["[DNT] Rummaging"] = {
444320,
},
["[DNT] Become Active"] = {
444321,
},
["生命之灰"] = {
444322,
},
["風暴之心"] = {
444325,
444326,
},
["[DNT] Cloud Farming Time"] = {
444334,
},
["[DNT] Check for Mount"] = {
444335,
},
["[DNT] Spawn Shadeling Event"] = {
444339,
},
["[DNT] Summon Shadeling Periodic Aura"] = {
444340,
},
["[DNT] Spider Eyes Credit Large"] = {
444342,
444343,
},
["[DNT] Spider Eyes Credit Small"] = {
444344,
444345,
},
["引爆燃料水晶"] = {
444348,
},
["死亡時觸發效果"] = {
444350,
},
["Need Sparks of War [DNT]"] = {
444352,
1305834,
},
["戰爭火花"] = {
444353,
1305835,
},
["(DNT) Zen Pilgrimage"] = {
444357,
},
["預言者之光"] = {
444358,
444361,
},
["[DNT] Unkillable"] = {
444359,
},
["克庫之力"] = {
444360,
444362,
},
["[DNT] Apply Volatile Fuel Periodic"] = {
444365,
},
["(DNT) Ride Earthen Power Suit"] = {
444367,
444371,
},
["[DNT] Volatile Fuel Dummy"] = {
444369,
},
["黑暗守夜"] = {
444374,
},
["[DNT] Cosmetic - Black Cloud, Desaturate, Vertex (HCR)"] = {
444375,
449814,
},
["嘔血"] = {
444376,
},
["[DNT] Alleria Defend Dive"] = {
444384,
},
["代言者之怒"] = {
444442,
444451,
},
["Grant Kill Credit: Photo taken [DNT]"] = {
444412,
},
["威猛衝鋒"] = {
444415,
444421,
444422,
1214529,
},
["Open Lock, Trigger Rummaging [DNT]"] = {
444417,
},
["受眷顧的平民"] = {
444428,
},
["DNT Flag tracker"] = {
444437,
457755,
457812,
457823,
457824,
457825,
457826,
1279795,
1280735,
1280744,
1285663,
},
["[DNT] Event"] = {
444440,
1223233,
1223237,
1230107,
1244598,
1246373,
1300075,
},
["[DNT] Say"] = {
444441,
463524,
1266963,
},
["[DNT] Pause Idle Animation"] = {
444443,
},
["(DNT) Cancel Summons"] = {
444450,
1224103,
1231359,
1232476,
},
["Dragonblight - Champion's Call - Scenario Aura [DNT]"] = {
444459,
},
["Wave Spawn Blocker [DNT]"] = {
444472,
},
["失神尖嘯"] = {
444473,
},
["[DNT] Fog teleport"] = {
444475,
},
["倒下"] = {
444477,
444478,
444484,
},
["掌控本能"] = {
444483,
},
["[DNT] Quilboar Scenario Marker"] = {
444485,
},
["蜜蜂吸塵器"] = {
444657,
444729,
444730,
444745,
444753,
},
["起沫暴食"] = {
445946,
},
["NPC加入玩家隊伍"] = {
444493,
},
["阿拉希山貓"] = {
444498,
444499,
},
["閱讀輔臣的邀請函"] = {
444500,
444501,
},
["煉火渦輪增壓"] = {
444503,
},
["散播費洛蒙"] = {
444514,
},
["Stay a While [DNT]"] = {
444516,
},
["Delayed Update Zone Auras and Phase Shift and Start Convo"] = {
444560,
444562,
444564,
},
["阿拉希攜帶火炬"] = {
444572,
444630,
},
["永恆火焰溫暖"] = {
444614,
},
["[DNT] Science Magic"] = {
444615,
},
["強化淨化聖光"] = {
444619,
},
["泰坦高射砲 - 飛彈"] = {
444620,
},
["Symbiosis: Dummy Spell"] = {
444623,
},
["Vivacity: Dummy Spell"] = {
444627,
},
["Evolution: Dummy Spell"] = {
444629,
},
["Shine: Dummy Spell"] = {
444632,
},
["Aura - PushActionset Spawn Kobold Scrounger [DNT]"] = {
444635,
},
["泰坦電漿箭"] = {
444638,
},
["Trigger aggro {DNT}"] = {
444639,
},
["山貓草"] = {
444650,
},
["Discard Junk [DNT]"] = {
444660,
},
["移轉裂片"] = {
444675,
},
["石皮"] = {
444683,
1214697,
},
["亢奮加速"] = {
444685,
1217500,
},
["裂地跳躍"] = {
444688,
444692,
},
["[DNT] Cave Escaped Credit"] = {
444689,
},
["蠻荒致傷"] = {
444697,
444702,
458067,
},
["[DNT] Summon Rare"] = {
444699,
},
["召喚泰坦寶珠"] = {
444708,
444811,
},
["球體電擊"] = {
444709,
444710,
444714,
},
["帶著火焰蜂蜜"] = {
444711,
},
["移動多恩"] = {
444718,
},
["拖曳多恩"] = {
444721,
444725,
},
["[DNT] Cave Escort ongoing"] = {
444723,
444724,
},
["Objective Completed [DNT]"] = {
444742,
444744,
444748,
444750,
},
["摯愛之失"] = {
444746,
},
["[PH] Summoning Eligibility"] = {
444749,
},
["滑溜拋法"] = {
444752,
444754,
},
["障眼法"] = {
444756,
},
["殺戮者之威"] = {
444767,
},
["死亡將至"] = {
444769,
445606,
},
["死亡驅使"] = {
444770,
445630,
},
["毫不留情"] = {
444771,
1265385,
1265386,
1265387,
1298870,
},
["強勢劍刃"] = {
444772,
},
["猛烈堅持"] = {
444773,
458689,
},
["收割風暴"] = {
444775,
446005,
},
["兇惡敏捷"] = {
444777,
},
["屠戮颶風"] = {
444778,
},
["殺戮者之怨"] = {
444779,
},
["Idle .5 sec - Explode [DNT]"] = {
444782,
1257686,
},
["幻像"] = {
444784,
},
["血紅鱸魚"] = {
444785,
},
["晶化鱘"] = {
444786,
},
["苦鉍魚"] = {
444787,
},
["啃咬小鯉"] = {
444788,
},
["低語凝星魚"] = {
444789,
},
["金鰓鱒魚"] = {
444790,
},
["鏡面彩虹魚"] = {
444791,
},
["躊躇雅羅魚"] = {
444792,
},
["多恩狗魚"] = {
444793,
},
["咆哮釣手尋覓魚"] = {
444794,
},
["阿拉索錘頭魚"] = {
444795,
456585,
},
["莊嚴點背魚"] = {
444796,
},
["卡罕提髒鯊"] = {
444797,
},
["蒼白硬皮魚"] = {
444798,
},
["血紅狗鯊"] = {
444799,
},
["尖刺鮟鱇魚"] = {
444800,
},
["女王誘餌魚"] = {
444801,
},
["詛咒食屍魚"] = {
444802,
},
["甦醒的腔棘魚"] = {
444803,
},
["[DNT] Cancel All Convos + Update Phase + Zone Auras"] = {
444818,
},
["Arathi Carry Crate (DEPRECATED)"] = {
444819,
},
["黑暗遊俠的陷阱"] = {
444820,
1228135,
},
["[DNT] Power Crystals Scenario Marker"] = {
444821,
},
["土靈罐頭歡呼聲"] = {
444822,
},
["記錄記憶"] = {
444823,
445897,
445898,
449632,
},
["反應護盾"] = {
444827,
},
["召喚失落的看守者"] = {
444830,
},
["召喚被遺忘的先驅者"] = {
444835,
},
["[DNT] Abandon Lamplighter's Duty"] = {
444837,
444838,
465149,
},
["[DNT] Abandon 2A or 2B"] = {
444839,
},
["火焰導體"] = {
444843,
},
["擴張肺活量"] = {
444845,
},
["Demon Visual [DNT]"] = {
444847,
},
["Flame Visual [DNT]"] = {
444848,
},
["[DNT] Lightning Bolt - Target Lock - Cone - A1"] = {
444897,
},
["[DNT] Lightning Bolt - Target Lock - Aura"] = {
444898,
},
["[DNT] Flak Bunny Aura"] = {
444900,
},
["<DNT> Cover"] = {
444902,
445519,
1300062,
1300499,
1311618,
1311622,
1311624,
1311626,
},
["水晶塔能量"] = {
444924,
},
["閃避動作"] = {
444926,
444929,
},
["Dragonblight - Jaraxxus - Scenario Aura [DNT]"] = {
444930,
},
["無阻襲擊"] = {
444931,
},
["完美蟲蟲偽裝"] = {
444933,
},
["[DNT] Isle of Dorn - Sound Squisher - Zone Tone -12db"] = {
444934,
},
["設置旗幟"] = {
444937,
},
["專精藥瓶"] = {
444939,
},
["[DNT] Bug Disguise - Flappy"] = {
444942,
},
["利爪撕碎"] = {
444944,
470383,
1216056,
1295274,
},
["[DNT] Bug Disguise - Sturdy"] = {
444948,
},
["完美精通"] = {
444974,
444976,
444981,
},
["[DNT] Pheromone Cloud"] = {
444984,
444989,
444990,
},
["法霜智慧"] = {
444986,
458411,
460568,
471742,
},
["[DNT] Web Rim Ring"] = {
444993,
},
["Priory Chest Spawn Ping [DNT]"] = {
444994,
},
["翻湧圖騰"] = {
455593,
458600,
1221347,
1221348,
},
["劇毒外骨骼"] = {
444998,
},
["<DNT> In Aegwynn's Chamber"] = {
444999,
},
["深邃黑暗勝利"] = {
445002,
445003,
},
["<DNT> Start Conversation"] = {
445004,
445520,
445873,
471840,
},
["PvP War Mode Event Chest [DNT]"] = {
445007,
},
["[DNT] Run Script"] = {
445012,
463430,
},
["鬼靈猛擊"] = {
445016,
},
["記憶中的棍棒"] = {
445018,
445057,
445058,
},
["饑渴吞噬"] = {
445019,
445132,
},
["真菌勝利"] = {
445020,
445139,
445156,
},
["元素環繞"] = {
445024,
453399,
453400,
453403,
453404,
},
["圖騰反彈"] = {
445025,
},
["巨型圖騰"] = {
445026,
458016,
},
["迅捷回溯"] = {
445027,
457676,
457678,
457679,
457680,
},
["灌注精通"] = {
445028,
},
["增幅核心"] = {
445029,
456369,
},
["風之屏障"] = {
445031,
},
["脈衝電容"] = {
445032,
},
["輔助灌注"] = {
445033,
},
["活力圖騰"] = {
445034,
458101,
458221,
461242,
467306,
},
["分流"] = {
445035,
},
["圖騰協作"] = {
445036,
},
["Lean Anim [DNT]"] = {
445044,
},
["[DNT] Lazy Peons Scenario Marker"] = {
445056,
},
["召喚神秘的孩童"] = {
445059,
445061,
},
["移除廢料"] = {
445060,
},
["[DNT] Waxy Goo Aura"] = {
445062,
},
["Fighter Ping [DNT]"] = {
445063,
450775,
450970,
450996,
451013,
},
["龍骨荒野 - 索林姆事件光環"] = {
445064,
},
["引導絲網"] = {
445067,
},
["Wax-coated [DNT]"] = {
445072,
},
["烈焰形塑"] = {
445074,
},
["串烤肉片"] = {
445082,
},
["簡單的燉肉"] = {
445083,
},
["未調味的野味肉排"] = {
445084,
},
["炙烤真菌花"] = {
445085,
},
["鍋烙真菌花"] = {
445086,
},
["聖落之地辣醬"] = {
445087,
},
["地心通途肉串"] = {
445088,
},
["閃焰肉片"] = {
445089,
},
["肉塊和馬鈴薯"] = {
445090,
},
["黏黏肋排"] = {
445091,
},
["酸甜肉丸"] = {
445092,
},
["軟嫩暮光肉乾"] = {
445093,
},
["香辣魚肉串"] = {
445094,
},
["火熱鮮魚棒"] = {
445095,
},
["薑汁魚排"] = {
445096,
},
["鹹狗鯊派"] = {
445097,
},
["深鰭肉餅"] = {
445098,
},
["甜辣湯"] = {
445099,
},
["特級壽司"] = {
445100,
},
["炸魚薯條"] = {
445101,
},
["鹽焗海鮮"] = {
445102,
},
["醃製嫩腰肉"] = {
445103,
},
["滋滋作響的蜜汁烤肉"] = {
445104,
},
["真菌花燉飯"] = {
445105,
},
["包餡洞穴青椒"] = {
445106,
},
["釣手的點心"] = {
445107,
},
["炸魚餐"] = {
445116,
},
["切片真菌花"] = {
445117,
},
["分裝肉排"] = {
445118,
},
["醃肉存貨"] = {
445119,
},
["澎湃食物"] = {
445120,
1226167,
},
["熔火長槍"] = {
445122,
},
["新鮮魚片"] = {
445127,
},
["熾炎外骨骼"] = {
445130,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile - 1 (RPS)"] = {
445137,
},
["(DNT) Rubble Explosion"] = {
445140,
},
["Kill Credit: Sturdy Disguise Chosen [DNT]"] = {
445141,
},
["Kill Credit: Spiky Disguise Chosen [DNT]"] = {
445142,
},
["Kill Credit: Flappy Disguise Chosen [DNT]"] = {
445143,
},
["[DNT] Clear Disguise Tracking Quests"] = {
445144,
},
["阿拉希爆破炸藥"] = {
446015,
},
["噴灑費洛蒙"] = {
445146,
},
["[DNT] EAB Spot"] = {
445147,
},
["[DNT] Crawling Brawl"] = {
445150,
445224,
445225,
},
["[DNT] Credit Timer"] = {
445157,
448407,
459333,
463966,
1248189,
1264963,
},
["[DNT]4.0 Dungeon - Grim Batol - General Umbriss Cosmetic Visual - ML"] = {
445160,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile FX"] = {
445166,
},
["[DNT] Cute Animals Scenario Marker"] = {
445167,
},
["燭光勝利"] = {
445169,
445179,
},
["[DNT] Kill Credit: Speak to Nebb"] = {
445172,
},
["恐懼現身"] = {
445174,
445197,
},
["[DNT] Bug Disguise Area Aura"] = {
445175,
},
["星界穿行"] = {
445176,
},
["移行鬥毆"] = {
445180,
454488,
454489,
},
["火焰生成"] = {
445186,
},
["[DNT] Maintain Scrit Summon"] = {
445196,
},
["熔火螫刺"] = {
445205,
},
["被鎖定！"] = {
445215,
},
["灼燒釘刺"] = {
445217,
},
["(DNT) Kill Credit: Rubble Destroyed"] = {
445219,
},
["[DNT]Boss spawn Fire ball"] = {
445226,
},
["[DNT] Teleport VFX"] = {
445229,
448016,
},
["Chest Spawn Ping [DNT]"] = {
445231,
445232,
445233,
},
["[DNT] Summon Brawl"] = {
445234,
445241,
445243,
},
["迴盪猛襲"] = {
445237,
445238,
445239,
},
["鏟起煤塊"] = {
445240,
},
["魔錐果彈幕"] = {
445254,
445258,
},
["公羊坐騎"] = {
445246,
},
["分裂撕咬"] = {
445251,
1270873,
1281713,
},
["世界之魂記憶"] = {
445256,
461913,
461941,
},
["陶瓷箭頭塑像"] = {
445259,
445260,
446839,
458441,
458442,
458443,
458445,
458446,
458447,
458448,
458449,
458450,
},
["[DNT]Flag Pixy Defeated"] = {
445274,
},
["製造"] = {
445276,
},
["[DNT] Open Web Barrier"] = {
445277,
},
["[DNT] Cancel All Conversations"] = {
445294,
464253,
},
["[DNT] Screen Smoke and Fire"] = {
445295,
},
["[DNT] Marker Aura - Dustwallow Marsh"] = {
445300,
},
["引火盒光環"] = {
445301,
},
["[DNT] Candle Credit"] = {
445302,
},
["兇惡衝擊波"] = {
445304,
445305,
},
["螯鉗削切"] = {
445311,
},
["(DNT) Autopilot Return"] = {
445316,
},
["風暴飛騎之怒"] = {
449095,
449096,
449097,
449099,
},
["巴雷達爾恩典之油"] = {
445318,
},
["歡愉魅力 - 獸人"] = {
445319,
1236477,
},
["議會智力"] = {
449436,
449437,
449438,
},
["附魔矛木魔杖"] = {
445324,
},
["歡愉魅力 - 食人妖"] = {
445326,
1236480,
},
["幻影裝飾：水晶"] = {
463679,
},
["歡愉魅力 - 狐狸人"] = {
445329,
1236483,
},
["風之權威"] = {
448830,
448831,
448832,
448833,
},
["歡愉魅力 - 哥布林"] = {
445332,
1236468,
},
["騎兵行軍"] = {
449433,
449434,
449435,
},
["風暴權威"] = {
449018,
449019,
449020,
449022,
449023,
},
["幻影裝飾：暗影"] = {
463678,
},
["阿爾加法力之油"] = {
445338,
},
["聖輝力量權威"] = {
448623,
448710,
448714,
448716,
},
["深淵權威"] = {
449218,
},
["歡愉魅力 - 庫爾提拉斯人"] = {
445342,
1236471,
},
["歡愉魅力 - 光鑄德萊尼"] = {
445343,
1236472,
},
["歡愉魅力 - 贊達拉食人妖"] = {
445345,
1236485,
},
["歡愉魅力 - 不死族"] = {
445350,
1236481,
},
["誓語者的堅毅"] = {
449116,
449117,
449118,
449120,
},
["歡愉魅力 - 人類"] = {
445352,
1236470,
},
["聖輝魔法權杖"] = {
445355,
},
["歡愉魅力 - 虛無精靈"] = {
445356,
1236482,
},
["歡愉魅力 - 機械地精"] = {
445357,
1236474,
},
["幻影裝飾：符文"] = {
463677,
},
["符文鉍礦節杖"] = {
445361,
},
["歡愉魅力 - 地精"] = {
445362,
1236467,
},
["歡愉魅力 - 夜精靈"] = {
445363,
1236475,
},
["歡愉魅力 - 熊貓人"] = {
445365,
1236478,
},
["歡愉魅力 - 牛頭人"] = {
445366,
1236479,
},
["歡愉魅力 - 血精靈"] = {
445367,
1236461,
},
["攻擊塔尼斯"] = {
445369,
},
["歡愉魅力 - 瑪格哈獸人"] = {
445370,
1236473,
},
["鏡像粉末"] = {
445371,
},
["符文鐵爪節杖"] = {
445372,
},
["歡愉魅力 - 高嶺牛頭人"] = {
445377,
1236469,
},
["議會之詐"] = {
449055,
449056,
449059,
449088,
},
["歡愉魅力 - 土靈"] = {
1236594,
},
["石縛技藝"] = {
449111,
449112,
449113,
449114,
},
["羽翼恩典之頌"] = {
449735,
449736,
449737,
},
["鑽地疾速之頌"] = {
449743,
449744,
449752,
},
["歡愉魅力 - 夜裔"] = {
445390,
1236476,
},
["歡愉魅力 - 德萊尼"] = {
445391,
1236465,
},
["汲取尖牙之頌"] = {
449739,
449740,
449741,
},
["專注濃縮物"] = {
445395,
},
["歡愉魅力 - 狼人"] = {
445397,
1236484,
},
["歡愉魅力 - 黑鐵矮人"] = {
445400,
1236463,
},
["幻影裝飾：光輝"] = {
463680,
},
["歡愉魅力 - 矮人"] = {
445402,
1236466,
},
["熾熱決心權威"] = {
449210,
449211,
449212,
449213,
},
["呼叫慄翼蟲"] = {
445421,
445425,
445524,
445583,
},
["艾蘭里亞的飢饞虛無"] = {
445423,
},
["[DNT] Dread in the Den - Escape Aura"] = {
445427,
},
["測試附魔 - MM"] = {
445445,
},
["甲殼鑽地者"] = {
445450,
},
["[DNT] Berrund Summon Maintain"] = {
445469,
},
["懸吊蛛網"] = {
445470,
445865,
459512,
464917,
},
["[DNT] Summon: Berrund"] = {
445471,
},
["Throw Rubble [DNT]"] = {
445473,
},
["[DNT] Stop Berrund"] = {
445476,
},
["提神咖啡"] = {
462148,
},
["崩岩奶昔"] = {
462176,
},
["[DNT] Start Berrund"] = {
445485,
},
["蛛網小蜘蛛"] = {
445486,
},
["奈幽小絲蛛"] = {
445487,
},
["[DNT] Crawling Brawl Protection"] = {
445500,
},
["[DNT] Maintain Summon - Lisky"] = {
445502,
},
["Maintain Summon - Lisky [DNT]"] = {
445503,
},
["龍骨荒野 - 青蛙事件光環"] = {
445512,
},
["[DNT] Despawn Summons"] = {
445515,
},
["Generic Cart Explode Despawn [DNT]"] = {
445521,
445562,
445568,
},
["[DNT] Finale Client Scene - Alleria Ability Kill Credit"] = {
445526,
},
["[DNT] Quest Accept Bundle"] = {
445529,
},
["Ping Zirix [DNT]"] = {
445533,
},
["Swarm Visuals [DNT]"] = {
445536,
},
["取消所有高亮"] = {
445546,
},
["Shake [DNT]"] = {
445547,
},
["Delayed Shake [DNT]"] = {
445564,
},
["非表象荒疫"] = {
445570,
},
["終末之錘"] = {
445576,
},
["發狂蟲群"] = {
445577,
},
["殺戮者打擊"] = {
445579,
},
["[DNT] Void Arrow Patch"] = {
445580,
},
["垃圾處理"] = {
445586,
445590,
445596,
445604,
445612,
446290,
446302,
446323,
465612,
},
["[DNT] Carrying Keg"] = {
445587,
},
["[DNT] Play Scene ZKR"] = {
445588,
},
["異常的法術熔爐"] = {
452030,
452037,
452057,
452059,
452060,
452061,
452062,
452063,
452064,
452065,
452066,
452067,
452068,
452069,
452070,
452071,
452072,
452073,
},
["[DNT] Webbed"] = {
445599,
},
["Light Maintain Aura - Nisa Cindersteel"] = {
445600,
1223719,
},
["掙脫！"] = {
445601,
445602,
453357,
453358,
462624,
462633,
},
["更新披風外觀"] = {
445605,
445607,
445608,
445609,
445610,
445611,
445613,
445614,
445615,
445617,
445618,
445620,
445634,
445635,
445636,
445637,
445638,
445639,
445640,
445641,
445642,
445643,
445644,
445645,
445646,
445647,
445648,
445649,
445650,
445651,
445652,
445653,
445654,
445655,
445656,
445657,
445658,
445659,
445660,
445661,
445662,
445663,
445664,
445665,
445666,
445667,
445668,
445670,
445671,
445672,
445673,
445674,
445675,
445676,
445677,
445678,
},
["[DNT] Clear Auras"] = {
445616,
1330881,
},
["泰坦精準"] = {
445625,
},
["[DNT] Despawn Nebb Guardian"] = {
445626,
},
["[DNT] Cleanup Auras"] = {
445627,
},
["治療者調整器"] = {
445633,
1266070,
},
["[DNT] Alpha Complete"] = {
445679,
},
["Oblivion Wave - (Reuse)"] = {
445680,
445681,
445682,
},
["Sparring Aura: AttackUnarmed/CombatWound [DNT]"] = {
445692,
},
["[DNT] Throwing Junk Aura"] = {
445694,
},
["Summon Effect [DNT]"] = {
445697,
},
["<DNT> Area Trigger"] = {
445709,
445712,
445713,
},
["鬆開"] = {
445711,
},
["璀璨之弦5x鑰匙"] = {
445726,
},
["璀璨之弦挑戰"] = {
445727,
},
["[DNT] Spider Guardian Summon"] = {
445733,
},
["[DNT] Spider Guardian Summon Maintain"] = {
445734,
},
["潛獵者光環"] = {
445767,
},
["泡沫奔騰"] = {
445771,
},
["痛擊狂亂"] = {
445774,
},
["大膽之吻"] = {
445784,
},
["[DNT] Hallowfall - Hidden Sound Aura"] = {
445786,
},
["[DNT] Caught by Candlefly"] = {
445787,
},
["[DNT] Scenario Reset Auras"] = {
445789,
},
["Despawn Trapper [DNT]"] = {
445792,
},
["粉碎精華"] = {
462700,
},
["阿拉希雞"] = {
445803,
},
["尖牙之躍"] = {
445804,
445808,
445810,
445829,
451792,
451793,
},
["黏液打擊"] = {
445806,
},
["召喚闢地者韌拳"] = {
445814,
},
["綠地雞"] = {
445815,
},
["塵雲衝擊（巨型）"] = {
445825,
},
["龍骨荒野 - 地點施放表情"] = {
445827,
},
["[DNT] Send Event + Despawn"] = {
445831,
469287,
},
["鍊金積蓄"] = {
445833,
445844,
},
["溺水幻象"] = {
445834,
445840,
445851,
445854,
445860,
},
["鍊金結果"] = {
445835,
},
["強勢壓制"] = {
445836,
1240101,
},
["隱形人變形"] = {
445839,
},
["召喚闢地者韌背"] = {
445842,
},
["召喚闢地者賢者"] = {
445843,
},
["[DNT] Start Convo 1"] = {
445845,
},
["[DNT] Start Convo 2 Faerin"] = {
445847,
},
["[DNT] Start Convo 3 Alleria"] = {
445848,
},
["[DNT] Start Convo 4 End"] = {
445849,
},
["離開清算號"] = {
445855,
},
["Summon Spider [DNT]"] = {
445856,
},
["蟲群大將的交響曲"] = {
445858,
},
["[DNT]Stomp Barrage"] = {
445863,
},
["黑暗和諧"] = {
445866,
},
["[DNT]Beam"] = {
445869,
},
["黑暗代價"] = {
445878,
},
["破破的煙霧幫浦"] = {
445884,
445893,
450865,
},
["召喚闢地者隊長"] = {
445887,
},
["脊柱齊射"] = {
445904,
445917,
},
["召喚指揮官亞特魯德"] = {
445899,
},
["<DNT> Fog Test"] = {
445900,
},
["小刀掉落"] = {
445906,
},
["虛無伏擊"] = {
445932,
445933,
446041,
446043,
1234018,
},
["連殺"] = {
445943,
462139,
},
["龍族直覺"] = {
445958,
445959,
},
["加速孕育"] = {
445962,
445963,
446641,
},
["蜱蟲蟲害"] = {
445973,
446111,
},
["煙霧幫浦"] = {
445977,
445978,
445979,
450624,
450673,
454602,
},
["漸弱火炬"] = {
445982,
},
["Conversation Aura - Sitting: Talk Only [DNT]"] = {
445986,
},
["Forgotten Shadecaster"] = {
445989,
445997,
446014,
},
["[DNT] Scrit Returns to Camp"] = {
446007,
},
["[DNT] Phase Transition Effect"] = {
446010,
1224844,
},
["[DNT] Isle of Dorn - Sound Squisher - Zone Tone - Inverse Crusher"] = {
446011,
},
["燼蜜干擾"] = {
446020,
446028,
},
["波普"] = {
449347,
},
["[DNT] Q06 Accept Conversation"] = {
446025,
},
["茄紫斯考特蛸"] = {
446030,
},
["拿著風暴戰錘"] = {
446063,
},
["哥布林迷你冰箱"] = {
450189,
},
["翠綠斯考特蛸"] = {
446050,
},
["探究者飛船"] = {
455563,
},
["腐蝕小軟泥怪"] = {
446055,
},
["暗影小軟泥怪"] = {
446057,
},
["虛無之靈軟泥"] = {
446058,
},
["[DNT] Attack Me Aura"] = {
446061,
446062,
446116,
446118,
},
["[DNT] Skitterling Sitting & Eating Leech"] = {
446082,
},
["[DNT] Play Scene and timer"] = {
446083,
472978,
},
["有毒氣體"] = {
1218341,
1285210,
1285751,
},
["蠻橫終結"] = {
446085,
446918,
},
["[DNT] Awaken Golem"] = {
446110,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Trigger Stay a While (RPS)"] = {
446112,
},
["<DNT> Citizen of Dalaran"] = {
446114,
},
["兇惡血蜱"] = {
446115,
},
["[DNT]Cancel Husband Nerubian Summon - DEMON CREATOR"] = {
446149,
},
["[DNT] Wenren Helped 2 Kill Credit"] = {
446152,
},
["銳齒撕碎"] = {
446154,
},
["(DNT) Nerubian Taxi to Dornogal"] = {
446161,
},
["[DNT]Cast Klaskin Summons Aura and Helping Klaskin"] = {
446175,
},
["級別7"] = {
446178,
448929,
1260960,
1260961,
},
["級別8"] = {
446180,
448930,
1260963,
1260965,
},
["級別9"] = {
446181,
448931,
1260967,
1260968,
},
["級別10"] = {
446182,
448932,
1260970,
1260971,
},
["破碎之絲"] = {
446184,
},
["[DNT] Threat Ping"] = {
446206,
1260601,
},
["異象偵測"] = {
446208,
},
["Course Debug"] = {
446211,
},
["[DNT] Kill Credit: Readying Interact"] = {
446216,
},
["[DNT] Bubbles"] = {
446218,
},
["路遙眼迷"] = {
446223,
},
["(DNT) Teleport to Dornogal"] = {
446225,
},
["(DNT) Nerubian Taxi to Dornogal (MA)"] = {
446227,
},
["驅離衝擊"] = {
446254,
},
["食腐者干擾物"] = {
446235,
},
["[DNT] Test Deadmines"] = {
446241,
},
["節約能量"] = {
446245,
},
["青苔蝸牛"] = {
446247,
446248,
},
["大肆吞噬"] = {
446249,
446251,
446329,
},
["青苔海蝸牛"] = {
446250,
},
["凝固"] = {
446255,
},
["巴雷達爾的影響力"] = {
446257,
452529,
},
["First Aid, Healing [DNT]"] = {
446259,
1315661,
},
["Arachnophobia Face Hider [DNT]"] = {
446262,
},
["[DNT] Berrund Stopped"] = {
446276,
},
["[DNT] Throw Glow Dust"] = {
446279,
},
["級別11"] = {
446280,
448933,
472931,
1226371,
1260973,
1260975,
1313197,
},
["Galan's Edict"] = {
446283,
},
["10FX - Weapon Enchant - Sha - All Weapons"] = {
446284,
},
["土靈服務機器人"] = {
446291,
},
["深海珊瑚蟲"] = {
446306,
446307,
446309,
},
["[DNT] Player Control - Aura - Disable Auto Attack"] = {
446318,
},
["[DNT] Player Control - Aura - Set Stats"] = {
446320,
},
["Titan Console"] = {
446324,
},
["羽毛風暴"] = {
1216059,
1216087,
},
["Turn In Convo [DNT]"] = {
446330,
},
["[DNT] Flyer Carrying Box"] = {
446331,
},
["Scrit Follower Summon 2 [DNT]"] = {
446333,
},
["Stone of The Unbound"] = {
446337,
},
["North Watcher"] = {
446340,
},
["[DNT] Light Nova Cosmetic"] = {
446341,
},
["South Watcher"] = {
446343,
},
["深層明晰"] = {
446345,
},
["一袋雕刻先驅者紋章"] = {
446407,
},
["告示牌上的骷髏"] = {
446350,
},
["Collapsed Tunnel"] = {
446353,
},
["犧牲柴堆"] = {
446359,
446368,
446379,
1225788,
1225816,
},
["[DNT] Camp Area Aura"] = {
446370,
},
["Submerged Sign"] = {
446371,
},
["Wax-Drenched Sign"] = {
446377,
},
["Worn-Down Sign"] = {
446380,
},
["[DNT] Toxic Fumes Proximity Warning"] = {
446381,
},
["[DNT] Kill cred for profession talk"] = {
446399,
},
["防火牆協定"] = {
446401,
},
["<DNT> Dust"] = {
446411,
1295181,
},
["Dummy Area Aura"] = {
446412,
},
["燭光蟲螢光粉"] = {
446413,
},
["<DNT> Impact"] = {
446414,
1295183,
},
["蜜糖分泌物"] = {
446418,
446453,
},
["Destructible Explode (DNT)"] = {
446417,
},
["[DNT] Attack Ping"] = {
446421,
446443,
460784,
},
["流涎之握"] = {
446422,
446425,
446760,
446765,
},
["Last Flight of The Soundness"] = {
446423,
},
["寄生抓附蟲幼體"] = {
446426,
446432,
446433,
},
["[DNT] Lisky Whistle 01 - Button"] = {
446428,
446600,
},
["Worn-Down Journal"] = {
446429,
},
["召回利斯奇"] = {
446431,
},
["<DNT> Abandon"] = {
446437,
446441,
446442,
},
["A Weathered Tome"] = {
446439,
},
["挑釁嘲弄"] = {
446447,
},
["扔出去"] = {
446449,
},
["[DNT] Cancel Button"] = {
446455,
446602,
},
["A Tattered Letter"] = {
446457,
},
["擺擺"] = {
1251806,
},
["分裂軟泥"] = {
446469,
446476,
446479,
446480,
},
["A Scout's Journal"] = {
446471,
},
["軟泥增援"] = {
446474,
446484,
446485,
446488,
},
["精湛迴斬"] = {
446478,
},
["忠誠防護"] = {
446481,
446482,
448565,
},
["黯黑耕地蟲"] = {
446490,
},
["卡罕提雄蟲"] = {
446491,
},
["普通耕地蟲"] = {
446492,
},
["小孢子"] = {
446496,
446497,
446499,
446502,
},
["血孢子"] = {
446500,
},
["Flawless Bug Disguise Instant [DNT]"] = {
446505,
},
["Mad Nerubian"] = {
446507,
},
["帶翅蜘蛛"] = {
446510,
},
["奔竄怒吼"] = {
446519,
},
["[DNT] Conduit Clues Kill Credit 01"] = {
446520,
},
["[DNT] Conduit Clues Kill Credit 02"] = {
446521,
},
["[DNT] Conduit Clues Kill Credit 03"] = {
446522,
},
["[DNT] Conduit Clues Kill Credit 04"] = {
446523,
},
["[DNT] Conduit Clues Kill Credit 05"] = {
446524,
},
["[DNT] Conduit Clues Kill Credit 06"] = {
446526,
},
["[DNT] Conduit Clues Kill Credit 07"] = {
446527,
},
["[DNT] Conduit Clues Kill Credit 08"] = {
446529,
},
["[DNT] Conduit Clues Kill Credit 09"] = {
446530,
},
["發黴的襯墊"] = {
446532,
},
["Azjol-Nerub Survivor"] = {
446539,
},
["傳送門效果：多恩諾加"] = {
446542,
1286852,
},
["[DNT] Player Control - Cast - Cancel All Helpful and Passive Auras"] = {
446544,
},
["海梅茲的桶子"] = {
446547,
},
["[DNT] Player Control - Aura - Disable and Clear Rest XP"] = {
446551,
},
["傳送至多恩諾加"] = {
446554,
446557,
1213558,
1218710,
1295614,
},
["[DNT] Player Control - Aura - Mod Speed"] = {
446561,
},
["[DNT] Player Control - Aura - Mod Health Regen"] = {
446568,
},
["[DNT] Player Control - Cast - Cancel All Non Control Auras"] = {
446569,
},
["[DNT] Vomit"] = {
446574,
},
["休火微光螢"] = {
446583,
},
["碧藍閃爍螢"] = {
446584,
},
["First Sabotage [DNT]"] = {
446588,
},
["Second Sabotage [DNT]"] = {
446589,
},
["[DNT] Ride Bunny"] = {
446599,
},
["呼喚利斯奇"] = {
446608,
},
["Shadecaster: Nefferess"] = {
446614,
446647,
},
["[DNT] Character Control - Aura - Post Spell Recovery Stun"] = {
446616,
},
["[DNT] Character Control - Cast - Post Spell Recovery Stun - Cover"] = {
446617,
},
["[DNT] Aura Cleanup"] = {
446619,
},
["Worldbreaker Rampage [DNT]"] = {
446634,
},
["稜彩寶典"] = {
446635,
446651,
449800,
454537,
462478,
1215222,
},
["群體傳送"] = {
446636,
},
["Shadecaster: Anub'arak"] = {
446638,
},
["[DNT] Player Control - Aura - Jump Override"] = {
446642,
},
["[DNT] Player Control - Cast - Jump Override - Lock Jump"] = {
446643,
},
["[DNT] Player Control - Cast - Cancel All Control Auras"] = {
446644,
},
["雙重衝擊"] = {
446646,
446664,
},
["投擲火炬（落地）2.0"] = {
446652,
},
["命中火盆2.0"] = {
446654,
},
["<DNT> Invisible"] = {
446656,
467060,
},
["DUMMY - You're in Void! [DNT]"] = {
446659,
},
["<DNT> Summon Bomb"] = {
446680,
446781,
446808,
1232753,
},
["狂亂費洛蒙"] = {
446693,
459256,
},
["[DNT] Clear Clues"] = {
446735,
},
["[DNT] Pilgrim Clue 01"] = {
446736,
},
["[DNT] Pilgrim Clue 02"] = {
446737,
},
["[DNT] Pilgrim Clue 03"] = {
446738,
},
["[DNT] Pilgrim Clue 03 Credit"] = {
446739,
},
["[DNT] Pilgrim Clue 02 Credit"] = {
446740,
},
["[DNT] Pilgrim Clue 01 Credit"] = {
446741,
},
["熔殼爬行者"] = {
446744,
},
["疾速蘑菇"] = {
446747,
},
["[DNT] Chest Opening"] = {
446748,
},
["Shimmering Crystal Summon (DNT)"] = {
446751,
1214429,
},
["On Death Proc (DNT)"] = {
446752,
465884,
465885,
465909,
},
["Knockdown and Quake [DNT]"] = {
446756,
},
["[DNT] Chest Closing"] = {
446757,
},
["Puntable Toy Summon CD [DNT]"] = {
446766,
},
["地底標蛙格"] = {
446767,
},
["Carrying Bench [DNT]"] = {
446770,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - Cover"] = {
446774,
},
["吉吉名稱覆寫"] = {
446775,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - OnHit"] = {
446777,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Spawn AreaTrigger"] = {
446778,
},
["壓迫演說者的喉頭"] = {
446822,
},
["芬芳石羊"] = {
446796,
},
["砂岩苔毛羊"] = {
446797,
},
["鈷藍苔毛羊"] = {
446799,
},
["頁岩苔毛羊"] = {
446800,
},
["齒輪環鋸齒"] = {
446811,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 01 (RPS)"] = {
446812,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 02 (RPS)"] = {
446813,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 03 (RPS)"] = {
446814,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 04 (RPS)"] = {
446815,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 05 (RPS)"] = {
446816,
},
["[DNT] Hold Lantern"] = {
446818,
},
["[DNT] Brennok Summon"] = {
446825,
},
["[DNT] Maintain Brennok Summon"] = {
446826,
},
["Inky Blackness [DNT]"] = {
446827,
},
["Coreway Speed-Up FX"] = {
446828,
},
["[DNT] Cancel Inky Black"] = {
446829,
},
["(DNT) Jaina and Thrall arrive in Dornogal"] = {
446830,
},
["感染膽汁"] = {
446831,
446844,
446845,
},
["無定形聖物"] = {
446835,
456620,
459051,
459052,
459055,
459056,
459060,
459061,
472195,
},
["[DNT] Stranded Pilgrim Aura"] = {
446840,
},
["[DNT] 11.0 Z1 - Max Level - 04B - Pilgrim Buddy (RPS)"] = {
446854,
},
["[DNT] Ping Rescuer"] = {
446856,
},
["召喚風暴禿鼻鴉"] = {
446857,
460615,
462790,
},
["迴旋橫掃"] = {
446862,
446863,
446872,
},
["飛蛾棲木"] = {
446864,
},
["無縛者戰利品開啟"] = {
446869,
},
["Detection (DNT)"] = {
446871,
},
["GENERIC - Cosmetic Use Standing Loop"] = {
446873,
},
["<DNT> Tracking"] = {
446874,
1299479,
},
["Alyza Ping - Go Home (DNT)"] = {
446876,
},
["『收割者』祈卡托"] = {
446878,
},
["獵人印記光環"] = {
446883,
},
["Elemental Pearl"] = {
446892,
},
["Carrying [DNT]"] = {
446895,
},
["Fungarian Chest (DNT)"] = {
446900,
},
["[DNT] Stranded Pilgrim Fade"] = {
446903,
},
["[DNT] Stranded Pilgrim Trigger Fade"] = {
446904,
},
["Alyza Can go on adventures (DNT)"] = {
446905,
},
["Alyza Ping - Quest Complete (DNT)"] = {
446907,
},
["[DNT] Council of Dornogal Renown Unlock"] = {
446910,
},
["扛起魔鼠鼬"] = {
446911,
},
["交出元素珍珠"] = {
446914,
},
["Start Conversation: Noblegarden - Spring Collector - Talking Heads [DNT]"] = {
446922,
447217,
},
["暮織布卷"] = {
446927,
},
["晨織布卷"] = {
446928,
},
["織者布匹"] = {
446929,
},
["織晨之握"] = {
446930,
},
["織晨足靴"] = {
446931,
},
["織暮手套"] = {
446932,
},
["織暮軟靴"] = {
446933,
},
["溫暖日升護腕"] = {
446934,
},
["涼爽日落護腕"] = {
446935,
},
["聖化軟靴"] = {
446937,
},
["聖化腕輪"] = {
446938,
},
["聖化之索"] = {
446939,
},
["聖化披風"] = {
446940,
},
["聖化兜帽"] = {
446941,
},
["聖化長袍"] = {
446942,
},
["聖化護腿"] = {
446943,
},
["聖化披肩"] = {
446944,
},
["聖化手套"] = {
446945,
},
["先鋒布甲軟靴"] = {
446955,
},
["先鋒布甲腕輪"] = {
446956,
},
["先鋒完美之索"] = {
446957,
},
["先鋒完美披風"] = {
446958,
},
["先鋒完美兜帽"] = {
446959,
},
["先鋒布甲長袍"] = {
446960,
},
["先鋒完美護腿"] = {
446961,
},
["先鋒完美披肩"] = {
446962,
},
["先鋒完美手套"] = {
446963,
},
["織者布園藝帽"] = {
446964,
},
["織者布釣魚帽"] = {
446965,
},
["織者布附魔師帽"] = {
446966,
},
["織者布裁縫師外套"] = {
446967,
},
["織者布鍊金師長袍"] = {
446968,
},
["織者布主廚之帽"] = {
446969,
},
["專家級裁縫師外套"] = {
446975,
},
["織者布背包"] = {
446976,
},
["晨織材料袋"] = {
446977,
},
["織者布材料袋"] = {
446978,
},
["暮織包"] = {
446979,
},
["暗月旅行包"] = {
464590,
},
["晨絲布內襯"] = {
457666,
457667,
457669,
},
["暮絲布內襯"] = {
457674,
457675,
457681,
},
["保存繡線"] = {
446995,
},
["明亮打磨布"] = {
446996,
},
["織者布繡線"] = {
446997,
},
["粗糙打磨布"] = {
446998,
},
["織者布法術絲線"] = {
446999,
},
["日落法術絲線"] = {
447000,
},
["破曉法術絲線"] = {
447001,
457615,
457616,
457617,
},
["織者布繃帶"] = {
447002,
},
["[DNT] Ausgazur Holding Gems"] = {
447004,
},
["Reins [DNT]"] = {
447006,
},
["溫順血笞菇"] = {
447008,
},
["兇惡鬼靈菇"] = {
447010,
},
["Junk [DNT]"] = {
447013,
},
["[DNT] Advance Waiting Miner"] = {
447017,
},
["破損的下顎"] = {
447018,
},
["被咬住的釣手"] = {
447020,
},
["[DNT] Miner Wait"] = {
447021,
},
["[DNT] Stop Waiting Miner"] = {
447022,
},
["Kobyss Chest (DNT)"] = {
447026,
},
["強迫召喚者騎乘風暴禿鼻鴉"] = {
447038,
453075,
462800,
},
["[DNT] Thunder Elemental Alpha"] = {
447039,
},
["[DNT]Lit up Candle"] = {
447048,
},
["秘密原料"] = {
447046,
447056,
447060,
447135,
447136,
447167,
447182,
447183,
},
["<DNT> Test"] = {
453293,
453295,
453297,
454580,
1245111,
},
["超巨大蠟燭"] = {
447055,
},
["碎血劇毒"] = {
447071,
},
["開始決鬥"] = {
447063,
447065,
464146,
464147,
},
["(DNT) Horde Embassy Movers"] = {
447064,
},
["發酒瘋！"] = {
447072,
458830,
},
["裝備土靈護甲"] = {
447073,
447080,
447084,
447089,
447090,
447116,
447117,
447121,
447122,
447123,
447124,
447125,
447126,
},
["碎岩塊"] = {
447074,
447078,
},
["Start Conversation if Both Quests Accepted [DNT]"] = {
447079,
},
["叢根傘菇"] = {
447086,
},
["KCtP: Burial Stones Placed [DNT]"] = {
447087,
},
["飢餓甲蟲"] = {
447093,
},
["間諜相機"] = {
447094,
449642,
449643,
},
["Abandon Vehicle [DNT]"] = {
447096,
447209,
448074,
1255173,
},
["KCtP: Barrowstone 1 Collected [DNT]"] = {
447098,
},
["KCtP: Barrowstone 2 Collected [DNT]"] = {
447100,
},
["KCtP: Barrowstone 3 Collected [DNT]"] = {
447101,
},
["KCtP: Barrowstone 4 Collected [DNT]"] = {
447102,
},
["協調步法（堆疊）"] = {
447114,
},
["協調步法（調幅光環）"] = {
447115,
},
["協調步法（調幅）"] = {
447118,
},
["欣欣向榮"] = {
447131,
},
["戰爭費洛蒙"] = {
447137,
},
["粉碎猛撲"] = {
447139,
447141,
},
["亮色節肢力量藥水"] = {
447168,
},
["死亡面具"] = {
448364,
},
["決鬥！"] = {
447171,
},
["[DNT] Recitation Active"] = {
447179,
},
["窒息絲縷"] = {
447180,
},
["<DNT> Citizen"] = {
447186,
447191,
447196,
447197,
447199,
},
["[DNT] Cancel Recitation Auras - Demon"] = {
447192,
},
["[DNT] Cancel Recitation Auras"] = {
447193,
},
["[DNT] Test Stratholme Live-Side (Main Gate)"] = {
447198,
},
["Cosmetic Aura: Crab on Head [DNT]"] = {
447200,
},
["<DNT> Ping"] = {
447201,
1229366,
1237580,
1270922,
},
["Pheromone Aura - Visuals [DNT]"] = {
447212,
},
["首領召喚儀式"] = {
447218,
447220,
},
["In the Clear [DNT]"] = {
447219,
},
["繼續聆聽"] = {
447221,
},
["Start Conversation: Noblegarden - Spring Gatherer - Talking Heads [DNT]"] = {
447222,
},
["[DNT] Recitation Override"] = {
447225,
},
["See Treasures (DNT)"] = {
447229,
},
["斯卡登生成RP"] = {
447230,
451728,
},
["[DNT] Pause Recitation"] = {
447234,
},
["Lost Mosswool"] = {
447235,
447410,
447428,
448292,
},
["Hold Torch [DNT]"] = {
447248,
1304436,
},
["[DNT] Summon Orweyna Q07b"] = {
447251,
447253,
},
["RP Chat Bubble [DNT]"] = {
447276,
470112,
470120,
470123,
},
["[DNT] Barrel Hat"] = {
447277,
},
["Creature Chest (DNT)"] = {
447305,
},
["Kobold Chest (DNT)"] = {
447306,
},
["Nerubian Chest (DNT)"] = {
447307,
},
["Arathor Chest (DNT)"] = {
447308,
},
["搜刮廢料"] = {
447310,
},
["偷竊零件"] = {
447311,
},
["發明"] = {
447312,
},
["拆解發明"] = {
447313,
},
["好學的才華激發器"] = {
447314,
},
["超頻的點子產生器"] = {
447315,
},
["超級充能的思想增幅器"] = {
447316,
},
["危險的雜念抑制器"] = {
447317,
},
["衝擊護腕"] = {
447318,
},
["排氣護臂"] = {
447319,
},
["呼嘯裹腕"] = {
447320,
},
["鏗鏘腕輪"] = {
447321,
},
["彈簧式鉍礦裁剪刀"] = {
447322,
},
["彈簧式亞基岩裁剪刀"] = {
447323,
},
["鉍礦腦波投射器"] = {
447324,
},
["亞基岩腦波投射器"] = {
447325,
},
["鉍礦漁夫夥伴"] = {
447326,
},
["亞基岩漁夫夥伴"] = {
447327,
},
["寶石匠的鉍礦鉗"] = {
447328,
},
["寶石匠的亞基岩鉗"] = {
447329,
},
["鉍礦礦工頭盔"] = {
447330,
},
["亞基岩礦工頭盔"] = {
447331,
},
["鉍礦灌注的主動式負載平衡器"] = {
447332,
},
["亞基岩灌注的主動式負載平衡器"] = {
447333,
},
["礦工鉍礦收藏箱"] = {
447334,
},
["礦工亞基岩收藏箱"] = {
447335,
},
["一把鉍礦螺栓"] = {
447336,
},
["古怪接線"] = {
447337,
},
["迴旋齒輪"] = {
447338,
},
["安全開關"] = {
447339,
},
["混沌迴路"] = {
447340,
},
["無序強化器"] = {
447341,
},
["速度藥水炸彈"] = {
447342,
453051,
},
["恢復藥水炸彈"] = {
447343,
453166,
},
["能量藥水炸彈"] = {
447344,
453245,
},
["技工裝置：土靈運輸鑽土機"] = {
447350,
},
["技工裝置：覓心生命注射器"] = {
447351,
},
["P.0.W. x2"] = {
447352,
},
["鋸齒榫輪"] = {
447353,
},
["超頻榫輪"] = {
447354,
},
["完美榫輪"] = {
447355,
1229856,
},
["調整式榫輪"] = {
447356,
},
["重新校準的安全開關"] = {
447357,
},
["過失重導裝置"] = {
447358,
454454,
},
["複雜保險絲盒"] = {
447360,
},
["一袋口袋榴彈"] = {
447361,
453508,
},
["隱匿混沌模組"] = {
447362,
},
["能量重導信標"] = {
447363,
455157,
},
["誘人的紅色按鈕"] = {
447364,
453959,
453964,
},
["暫停裝置"] = {
447365,
453003,
},
["阿爾加修理機器人11O"] = {
447367,
},
["可攜式專業技能可能性投射器"] = {
447368,
},
["有瑕疵的逃生艙"] = {
447370,
},
["沒有底片的相機"] = {
447371,
},
["蟲洞產生器：卡茲阿爾加"] = {
447372,
},
["群體打擊者2-30"] = {
447373,
},
["侍僧護目鏡"] = {
447375,
},
["探勘者護目鏡"] = {
447376,
},
["追蹤者護目鏡"] = {
447377,
},
["挖掘者護目鏡"] = {
447378,
},
["自動瞄準槍"] = {
447379,
},
["致命夢魘"] = {
447380,
447381,
447382,
447383,
462434,
462435,
},
["[DNT] Resting Miner Kill Credit"] = {
447384,
},
["Summon Goblin (DNT)"] = {
447387,
},
["Goblin Vignette Chest (DNT)"] = {
447388,
},
["幸運7骰子"] = {
447389,
},
["[DNT] Cosmetic - Excavate Mind"] = {
447394,
},
["(DNT) Kill Credit: Alliance  Banner Placed"] = {
447398,
},
["寄生之喉"] = {
447404,
},
["[DNT] Test Dire Maul East"] = {
447407,
},
["搶奪"] = {
452096,
452100,
},
["[DNT] Cosmetic - Grimweave Cage"] = {
447414,
},
["附著軟泥"] = {
447417,
},
["診斷掃描"] = {
447418,
},
["Scan Visual Test"] = {
447420,
},
["召喚水池 - 個人首領"] = {
447421,
},
["召喚水池 - 近戰"] = {
447422,
},
["召喚水池 - 遠程"] = {
447423,
},
["召喚水池 - 施法者"] = {
447424,
},
["[DNT] Remove Item - Broken Venom Flask"] = {
447437,
},
["[DNT] Remove Item - Pheromones"] = {
447438,
},
["(DNT) Kill Credit: Alliance  Decorations Placed"] = {
447442,
},
["混亂裂隙"] = {
447444,
450193,
459314,
},
["[DNT] Cosmetic - Nerubian - Channel Webbing Effect - ChannelDirected from Flyer"] = {
447453,
},
["育母之嘯"] = {
447458,
},
["[DNT]Strength Potion Override"] = {
447470,
},
["認知掃描"] = {
447473,
},
["隔離程式"] = {
447474,
},
["(DNT) Alliance Embassy Movers"] = {
447476,
},
["與深淵同調"] = {
447489,
},
["[DNT] Containment Knockback - Cancel Vehicles"] = {
447481,
},
["[DNT] Play Scene 01"] = {
447484,
},
["[DNT] Cancel Play Scene 01"] = {
447488,
448523,
472979,
1217018,
},
["<DNT> Fade to Black"] = {
447494,
1300210,
1300331,
},
["甦醒掃描"] = {
447497,
},
["危險天空"] = {
447498,
456486,
},
["鈷藍大岩羊"] = {
447499,
},
["死靈之燃"] = {
447500,
1277777,
},
["花崗大岩羊"] = {
447501,
},
["雪岩巨石戰騎"] = {
447502,
},
["岩床巨石戰騎"] = {
447503,
},
["攜帶六分儀"] = {
447512,
},
["Dummy Area Aura 2"] = {
447514,
},
["[DNT] Summon: Haimaz"] = {
447515,
},
["[DNT] Maintain Summon: Haimaz"] = {
447516,
},
["召喚濱岸 - 近戰"] = {
447517,
},
["[DNT] Grimlurk Slain Ping"] = {
447520,
},
["不諧之歌"] = {
447521,
},
["召喚濱岸 - 遠程"] = {
447522,
},
["召喚濱岸 - 施法者"] = {
447523,
},
["召喚濱岸 - 個人首領"] = {
447526,
},
["[DNT] Unseeming Shift - 5 Stacks"] = {
447541,
447543,
457268,
},
["[DNT] Destroy Extractor"] = {
447542,
},
["[DNT] Name Override: Haimaz"] = {
447552,
},
["Healing"] = {
447574,
},
["Spotlight for Memory RP [DNT]"] = {
447575,
469015,
},
["Cancel RP and everything [DNT]"] = {
447576,
},
["玄牛壁壘"] = {
447593,
447595,
447596,
447597,
447598,
447599,
},
["『深淵之王』卡哈"] = {
447867,
},
["阿爾加銘文學概論"] = {
447868,
},
["秘密醬汁"] = {
447873,
},
["NYI NAME NEEDED"] = {
447877,
447879,
447880,
447881,
447882,
447883,
447884,
447885,
447886,
447887,
},
["暗影灌注燴肉"] = {
447878,
},
["[DNT] Rescued Lisky Teleport in"] = {
447897,
},
["晦影聚合體"] = {
447903,
},
["[DNT] Recitation Complete - Demon"] = {
447905,
},
["熔火迫擊砲"] = {
447909,
449153,
453059,
},
["[DNT] Ping Miners"] = {
447919,
},
["[DNT] Queue String 01"] = {
447936,
},
["[DNT] Queue String 02"] = {
447939,
},
["[DNT] Queue String 03"] = {
447940,
},
["[DNT] Queue String 04"] = {
447941,
},
["[DNT] Queue String 05"] = {
447942,
},
["[DNT] Queue String 06"] = {
447943,
},
["[DNT] Queue String 07"] = {
447944,
},
["[DNT] Queue String 08"] = {
447945,
},
["[DNT] Queue String 09"] = {
447946,
},
["[DNT] Queue String 10"] = {
447948,
},
["Weak Lionfish"] = {
447951,
},
["共乘 - 已啟用"] = {
447959,
},
["共乘 - 未啟用"] = {
447960,
},
["姿態 - 蘇芮基興旺"] = {
447962,
},
["[DNT] Queue Advance"] = {
447964,
},
["幽影之觸"] = {
464055,
},
["一統烈焰"] = {
447968,
},
["[DNT] Gems Vendor Spawn Spell - Init"] = {
447971,
},
["[DNT]Speed Potion Override"] = {
447973,
},
["Name Change [DNT]"] = {
447974,
1241354,
1241471,
1241472,
1241473,
1241474,
1241475,
1241476,
1241477,
1241478,
1241479,
1241480,
1241481,
1241482,
1241483,
1241484,
1241485,
1241486,
1241487,
1241488,
1241489,
1241490,
1241491,
1241492,
1241493,
1241494,
1241495,
1241496,
1241497,
1241498,
1241499,
1254356,
},
["亮色飛掠速度藥水"] = {
447975,
},
["亮色蟲殼防禦藥水"] = {
447976,
},
["[DNT]Defense Potion Override"] = {
447977,
},
["姿態 - 蘇芮基屠殺"] = {
447978,
},
["內在之歌"] = {
447989,
},
["異象淨化協定"] = {
447992,
},
["深層睡眠 - 剝石怪替代"] = {
447994,
},
["Cosmetic - Submerged (Emerge on Cancel)"] = {
448003,
},
["跨桌子"] = {
448004,
},
["[DNT] Test Zul'Farrak"] = {
448007,
},
["Arrow Visual"] = {
448008,
458426,
458428,
},
["鍊金臟器袋"] = {
448009,
462572,
},
["叫喚"] = {
448010,
},
["[DNT] Conditional Send Event"] = {
448011,
},
["[DNT] Ping Miners - Demon"] = {
448019,
},
["虛弱的獅子魚"] = {
448022,
},
["幽影爆發"] = {
448848,
457146,
457338,
457400,
},
["姿態 - 蘇芮基彈幕"] = {
448036,
},
["tobedeleted (DNT)"] = {
448039,
},
["賦予聖光"] = {
448040,
448088,
},
["[DNT] \"Here's the Plan\" - Bag of Betelsnax kill credit + conversation"] = {
448043,
},
["Delayed Credit [DNT]"] = {
448044,
448045,
},
["無自動攻擊"] = {
448051,
},
["Cosmetic Aura: On Fire, No Smoke [DNT]"] = {
448052,
},
["憎惡妖術"] = {
448099,
448100,
},
["指示小艇 - 目標完成"] = {
448061,
},
["Clone Despawn [DNT]"] = {
448063,
},
["蜂蜜噴吐"] = {
448067,
},
["虛弱的獅子魚 - 寶藏追蹤"] = {
448073,
},
["[DNT] Haimaz Visible Aura"] = {
448079,
},
["玩家經驗值"] = {
448400,
1247234,
1260881,
},
["[DNT] Throw Hammer and Shield - 1"] = {
448108,
},
["[DNT] Throw Hammer and Shield - 2"] = {
448110,
},
["絲質陷阱"] = {
448111,
448250,
},
["[DNT] Throw Axe - 1"] = {
448112,
},
["[DNT] Throw Axe - 2"] = {
448113,
},
["[DNT] Throw Spear - 1"] = {
448114,
458156,
},
["[DNT] Throw Spear - 2"] = {
448115,
},
["[DNT] Throw Crossbow- 1"] = {
448117,
},
["[DNT] Throw Crossbow - 2"] = {
448118,
},
["吸取黑血"] = {
448125,
},
["多恩島傳送門"] = {
448128,
},
["鳴響深淵傳送門"] = {
448129,
},
["聖落之地傳送門"] = {
448130,
},
["阿茲-卡罕特傳送門"] = {
448131,
},
["幽坑城傳送門"] = {
448132,
1222984,
},
["蟲洞產生器傳送"] = {
448133,
},
["消退指示"] = {
448153,
},
["衝擊波震顫"] = {
448155,
},
["[DNT] Liadrin at End"] = {
448163,
},
["[DNT] Arathi's End - Q03 - Area - Summon Faerin Lothar"] = {
448164,
},
["[DNT] Shadow Dissolve In"] = {
448168,
},
["花飾"] = {
448169,
},
["堅實絲網"] = {
448174,
},
["[DNT] Trollbane at End"] = {
448182,
},
["[DNT] Teleport to Boss Room"] = {
448183,
},
["[DNT] Teleport Out Of Boss Room"] = {
448187,
464308,
},
["[DNT] Front of the Line"] = {
448189,
},
["Kill Credit: Priest Potion"] = {
448191,
},
["Kill Credit: Teacher Potion"] = {
448192,
},
["Kill Credit: Worker Potion"] = {
448193,
},
["宇宙飛彈"] = {
1255879,
},
["[DNT] Axe Aura"] = {
448201,
},
["[DNT] Spear Aura"] = {
448202,
},
["[DNT] Crossbow Aura"] = {
448203,
},
["[DNT] Hammer and Shield Aura"] = {
448204,
},
["裝備土靈武器"] = {
448205,
459397,
},
["滅寂原型"] = {
448206,
},
["Drill Activate Explosion [DNT]"] = {
448209,
},
["殼中避難"] = {
448212,
},
["裝備土靈背包"] = {
448221,
448222,
},
["Friendly Thak"] = {
448236,
},
["呼叫幫助"] = {
448251,
},
["Spear Stalker Visual (Impact)"] = {
448252,
},
["[ASC]飛船卡死過場動畫"] = {
448256,
},
["[DNT] Stop Earthen Trainee Duel"] = {
448258,
},
["[DNT] Arathi's End - Q03 - Area - Summon Monte Gazlowe"] = {
448264,
},
["友善的薩克 - 寶藏追蹤"] = {
448266,
},
["[DNT] Arathi's End - Q03 - Faerin Lothar Guardian Aura"] = {
448267,
},
["[DNT] Arathi's End - Monte Gazlowe Guardian Aura"] = {
448268,
},
["指示法林"] = {
448273,
460266,
463144,
463424,
},
["聖光冷卻"] = {
448275,
},
["萬念俱灰"] = {
448278,
},
["懸掛"] = {
448284,
},
["探險者的醫療日誌"] = {
448286,
454578,
},
["探險者的彈藥日誌"] = {
448287,
454579,
},
["[DNT] Ready to Sabotage"] = {
448290,
},
["[DNT] Sabotage"] = {
448291,
448296,
448299,
},
["2 Aura Periodic Talk>Laugh (STRINGID target) [DNT]"] = {
448293,
},
["2 [DNT] Conversation Ping"] = {
448294,
},
["[DNT] Bombing Run Lockout Aura"] = {
448298,
},
["Lost Mosswool - Treasure Tracking"] = {
448301,
},
["[DNT] Sabotaged"] = {
448302,
},
["Water Elementall - Treasure Tracking"] = {
448304,
},
["Ping Mount [DNT]"] = {
448316,
},
["[DNT] Teleport In - .5 sec In/Out Fade Black"] = {
448317,
},
["[DNT] Teleport Out - .5 sec In/Out Fade Black"] = {
448318,
464305,
},
["Mushroom Cap - Treasure Tracking"] = {
448319,
},
["飛船快速移動"] = {
448322,
465200,
1230352,
},
["[DNT] Slagshell Aggro Ping"] = {
448330,
},
["強擊！"] = {
448341,
473149,
473209,
1217638,
},
["放置蟲子點心"] = {
448342,
},
["\"BOOM Treats!\" - Summon Bomb Beetle"] = {
448344,
},
["引導：黑水魔法，雙手預先施放，本身"] = {
448345,
},
["燃燒推車"] = {
448348,
448353,
448374,
448375,
448376,
448377,
448410,
448411,
448417,
448421,
},
["Start Ch1 [DNT]"] = {
448349,
},
["Guardians: Theleon (DNT)"] = {
448356,
},
["[DNT] Test Stratholme Dead-Side (Service Entrance)"] = {
448357,
},
["藍莓卡碰"] = {
448360,
},
["Combo Tracker [DNT]"] = {
448361,
},
["Combo Tracker Cancel [DNT]"] = {
448363,
},
["芒戈洛樂子"] = {
448367,
},
["橘色加爆"] = {
448368,
},
["牡蠣可不可"] = {
448369,
},
["駭人怪物"] = {
448371,
448453,
},
["至高代言者布琳瑟 - 促銷活動 - 標題覆寫"] = {
448373,
},
["命運束縛"] = {
448378,
448379,
448383,
448385,
462852,
462855,
},
["[DNT] Storm Circle Screen Effect"] = {
448386,
},
["Face Bunny"] = {
448387,
},
["聲望"] = {
448388,
},
["夥伴經驗值"] = {
1260883,
1270604,
1279348,
1286055,
},
["[DNT] Player In Combat"] = {
448413,
},
["Vehicle Preview [DNT]"] = {
448419,
},
["Teleport to Starting Loc (2s Delay) [DNT]"] = {
448422,
1248295,
},
["[DNT] \"BOOM Treats!\" - Nerurbian Bomb Beetle - Visual - Bomb on Back"] = {
448425,
},
["購買價格"] = {
448426,
},
["超能轟炸"] = {
448428,
},
["[DNT] 10FX Void Beam, Impact"] = {
448432,
},
["蘇芮基之賜"] = {
448433,
448436,
},
["[DNT] Leash Credit"] = {
448437,
},
["傳送出去"] = {
448440,
},
["駭人咆哮"] = {
448449,
448452,
},
["[DNT] Scrit Combat Bark Ping"] = {
448454,
},
["[DNT] Player In Combat Periodic"] = {
448455,
},
["嘲諷賣弄"] = {
448463,
448470,
},
["投影光束"] = {
448466,
},
["死亡尖嘯"] = {
448468,
448469,
},
["怪獸猛咬"] = {
448474,
448477,
},
["ForceCast to Taplist (DNT)"] = {
448475,
448478,
452004,
452005,
},
["害怕的怪物！"] = {
448479,
448481,
},
["取消 - 假死"] = {
448490,
},
["[DNT]Guard Captain Suleyman Energy"] = {
448493,
},
["[DNT]High Priest Aemya Energy"] = {
448495,
},
["[DNT]Generic - Clear Energy"] = {
448497,
},
["[DNT] Cosmetic"] = {
448498,
449916,
452174,
464150,
1219302,
1221284,
1223427,
1223442,
1257985,
1297692,
1307580,
},
["[DNT]Generic Full Energy (15 sec)"] = {
448499,
},
["[DNT]Generic Full Energy (20 sec)"] = {
448500,
},
["[DNT]Generic Full Energy (25 sec)"] = {
448501,
},
["[DNT]Generic Full Energy (30 sec)"] = {
448502,
},
["[DNT]Generic Power Bar Color - Red/Rage"] = {
448503,
},
["[DNT]Generic Power Bar Color - Yellow/Energy"] = {
448504,
},
["[DNT]Generic Power Bar Color - Blue/Mana"] = {
448507,
},
["Skip Credit [DNT]"] = {
448513,
},
["聖光鼓舞之書"] = {
448521,
448527,
},
["Storm Elemental Spawn VFX [DNT]"] = {
448525,
},
["DEPRECATED Switch Piece"] = {
448544,
},
["Arrow 1 [DNT]"] = {
448550,
},
["Arrow 2 [DNT]"] = {
448551,
},
["Arrow 3 [DNT]"] = {
448552,
},
["Arrow 4 [DNT]"] = {
448553,
},
["Arrow Marker 2 [DNT]"] = {
448556,
},
["Arrow Marker 1 [DNT]"] = {
448557,
},
["Arrow Marker 3 [DNT]"] = {
448558,
},
["Arrow Marker 4 [DNT]"] = {
448559,
},
["Lane Beam [DNT]"] = {
448563,
},
["脈動軟泥怪"] = {
448568,
448628,
},
["[DNT] Kill Cred for Bros"] = {
448578,
469163,
},
["虛無岩石"] = {
452379,
},
["地板是深海"] = {
448587,
448605,
448611,
448801,
448804,
},
["[DNT] Heal Proc Value Print"] = {
448589,
},
["[DNT] Advance Waiting Trainee"] = {
448590,
},
["[DNT] Trainee Wait"] = {
448592,
},
["[DNT] Stop Waiting Trainee"] = {
448593,
},
["遊玩聖光險棋"] = {
448597,
},
["[DNT] Trigger Phase Transition Cover"] = {
448598,
1224843,
},
["魔焰球體"] = {
448601,
448604,
449849,
452321,
452323,
452326,
452328,
452331,
},
["[DNT] Dynamite"] = {
448606,
},
["煽動低語"] = {
448607,
},
["魯莽遞送"] = {
448619,
448920,
448935,
448983,
448987,
449090,
453827,
},
["[RP]點蠟燭"] = {
448620,
},
["引導：黑水魔法至目標，目標受到強化"] = {
448626,
},
["敵方位置"] = {
448631,
},
["持盾奔竄"] = {
448635,
448639,
448640,
448962,
448975,
464896,
},
["[DNT] Drill Explosion Delay"] = {
448636,
},
["鑽地戰慄"] = {
448644,
448650,
},
["我成功了！"] = {
448645,
},
["Floor is Lava Finished [dnt]"] = {
448646,
448844,
},
["[DNT] Correct Answer"] = {
448652,
},
["[DNT] The Assembly of the Deeps Renown Unlock"] = {
448654,
},
["斯卡汀詛咒"] = {
448655,
448690,
448713,
448715,
448780,
},
["[DNT] Remove Correct Answer Aura"] = {
448656,
},
["[DNT] Hallowfall Arathi Renown Unlock"] = {
448657,
},
["祈願：秘法鳳凰"] = {
448658,
},
["[DNT] Cosmetic Hearts"] = {
448661,
},
["加熱背包"] = {
448662,
},
["寇拜斯籠子"] = {
448664,
},
["毀壞！"] = {
448666,
448681,
},
["連擊亂舞"] = {
448667,
448668,
448670,
},
["[DNT] Hammer and Shield"] = {
448671,
},
["[DNT] Spears"] = {
448676,
},
["[DNT] The Severed Threads Renown Unlock"] = {
448677,
},
["[DNT] Axes"] = {
448683,
},
["[DNT] Summon Chair"] = {
448719,
448720,
448721,
1252027,
1264960,
},
["Delayed Kill Credit [DNT]"] = {
448738,
448743,
},
["Mimic Treasure Chest (DNT)"] = {
448762,
},
["[DNT] Black Blood Burst"] = {
448778,
},
["[DNT] Swabbies Slain"] = {
448783,
},
["土靈古文"] = {
448788,
},
["[DNT] Dakash Knockback Prevention"] = {
448789,
},
["破舊的戰鬥指南"] = {
448795,
},
["保存的藥水"] = {
448797,
},
["GUR Port (DNT)"] = {
448800,
},
["Bloodlust Proc Aura [DNT]"] = {
448803,
448805,
453582,
},
["排水溝強化"] = {
448810,
},
["發臭的鞋子"] = {
448821,
448822,
450757,
},
["鼴鼠籠"] = {
448825,
448826,
448827,
448829,
},
["史琦德"] = {
448836,
448838,
},
["引導：黑水魔法，雙手預先施放，身高，本身"] = {
448839,
},
["隊伍搜尋器"] = {
448840,
},
["<DNT> Missile"] = {
448841,
1244530,
1245542,
},
["阿拉希兒童 - 困難模式"] = {
448842,
},
["[DNT] Range Circles 10,15,30"] = {
448853,
},
["天降快遞"] = {
448855,
},
["酒氣狂怒"] = {
448859,
450777,
},
["誓語之令"] = {
448867,
},
["幸運的詛咒藥水"] = {
448868,
459271,
},
["奇怪費洛蒙"] = {
448869,
},
["召喚遠古瀑布 - 施法者"] = {
448871,
},
["召喚遠古瀑布 - 遠程"] = {
448872,
},
["召喚遠古瀑布 - 近戰"] = {
448874,
},
["召喚蠟燭堆礦場 - 施法者"] = {
448875,
},
["真菌薄靴"] = {
448876,
448879,
448881,
},
["召喚蠟燭堆礦場 - 近戰"] = {
448878,
},
["召喚蠟燭堆礦場 - 遠程"] = {
448880,
},
["召喚遠古瀑布 - 個人首領"] = {
448883,
},
["召喚蠟燭堆礦場 - 個人首領"] = {
448884,
},
["[DNT] Kick Hopper 1"] = {
448890,
},
["[DNT] Kick Hopper 2"] = {
448894,
},
["[DNT] Test Dire Maul West"] = {
448895,
},
["[DNT] Learn Evoker Quest Spells"] = {
448896,
},
["怯懦推撞"] = {
448897,
},
["[DNT] Drop memory gem"] = {
448899,
},
["[DNT] Unseeming Shift Cosmetic - 20"] = {
448917,
},
["大開眼界"] = {
448924,
},
["催化器"] = {
448928,
1266521,
1295818,
},
["信任之帽"] = {
448937,
454301,
},
["搬運燼釀蜜酒桶"] = {
448943,
},
["震動的大地"] = {
448948,
448953,
},
["Smoke Visual [DNT]"] = {
448954,
},
["Recording Data [DNT]"] = {
448958,
},
["Table Work [DNT]"] = {
448968,
},
["天空騎術雕紋共鳴"] = {
448988,
},
["Shoveling [DNT]"] = {
448992,
1233777,
},
["Tending to Souls [DNT]"] = {
448993,
},
["[DNT] Unseeming Shift - 10 Stacks"] = {
448996,
448997,
457269,
},
["[DNT] Destroy Storage Rack"] = {
448998,
},
["[DNT] Near Boss"] = {
449000,
},
["消失淨化"] = {
449002,
},
["<DNT> Channel Shield"] = {
449028,
},
["[DNT] Wax Giant Cosmetics"] = {
449030,
},
["[DNT] Jaina Ice Beam"] = {
449035,
},
["[DNT] Waxy Goo Aura Big"] = {
449052,
},
["召喚獻祭坑 - 施法者"] = {
449054,
},
["召喚獻祭坑 - 遠程"] = {
449057,
},
["召喚獻祭坑 - 近戰"] = {
449058,
},
["召喚獻祭坑 - 個人首領"] = {
449060,
},
["[DNT] Cosmetic - Thick Chains - Left Hand"] = {
449063,
},
["[DNT] Cosmetic - Thick Chains - Right Hand"] = {
449067,
},
["熾炎燭芯"] = {
449071,
450616,
},
["[DNT] Iceberg Aura (RPS)"] = {
449075,
},
["[DNT]Cosmetic - Invisible Channel Beam (No Interrupts)"] = {
449076,
},
["Ride Vehicle (DNT)"] = {
1236670,
},
["Conversation Aura: Talk/Point/Roarr to PET [DNT]"] = {
449082,
},
["發射弩砲！"] = {
449087,
449105,
},
["靜止推移"] = {
449101,
},
["精緻酒桶"] = {
449106,
},
["武器箱猛擊"] = {
449110,
},
["[DNT] Giant Robot Coming Through (RPS)"] = {
449119,
},
["心煩意亂"] = {
449125,
449204,
},
["桶子破壞"] = {
449127,
},
["[DNT] Nerubian - Carry Empty Extractor Bulb"] = {
449134,
},
["絕憫鞭笞"] = {
449135,
449136,
449139,
},
["奈幽弩砲"] = {
449144,
462034,
462523,
},
["[DNT] Ride Candlefly Dangling"] = {
449146,
},
["[DNT] Despawn Candlefly Mount"] = {
449151,
},
["終結協定"] = {
449155,
449157,
},
["闡明"] = {
453521,
453527,
453534,
453539,
453543,
453550,
453802,
453803,
466963,
466965,
466967,
466969,
466971,
1248425,
},
["Ping guardian (DNT)"] = {
449159,
},
["艾澤拉斯的記憶"] = {
449161,
},
["五倍獎勵"] = {
449164,
},
["傳奇挑戰"] = {
449166,
},
["參與課程"] = {
449170,
},
["[DNT] Spawn Cosmetic"] = {
449172,
456053,
1268854,
1295937,
},
["厄索克之魂"] = {
449182,
},
["利爪本能"] = {
449184,
},
["林地知識"] = {
449185,
},
["多恩島 - 施法者"] = {
449186,
},
["多恩島 - 近戰"] = {
449187,
},
["多恩島 - 遠程"] = {
449188,
},
["橡木皮"] = {
449191,
},
["香甜孢子"] = {
449192,
},
["形態流轉"] = {
449193,
},
["召喚多恩島 - 個人首領"] = {
449194,
},
["珍貴的泡泡"] = {
449196,
},
["Arachnophobia Cancel [DNT]"] = {
449199,
},
["[DNT] \"Making of a Monster\" - Approach Queen Screen Shake & Kill Credit"] = {
449205,
},
["Skitterling - Carry Empty Extractor Bulb [DNT]"] = {
449206,
},
["Flight: Ground Mount Only [DNT]"] = {
449207,
},
["Flight: Ground + Flying Mount [DNT]"] = {
449208,
},
["[DNT] Ping Jaina"] = {
449214,
},
["[DNT] Signal Icebergs"] = {
449220,
},
["[DNT] Signal Bunny"] = {
449224,
},
["[DNT] finish Investigating pt. 3"] = {
449226,
},
["[DNT] Waves"] = {
449227,
},
["[DNT] Backflip Override Aura"] = {
449232,
},
["[DNT] Backflip Override Aura Cancel"] = {
449237,
},
["卡茲阿爾加轉化精通"] = {
449238,
449949,
449950,
},
["烈焰暴風"] = {
449249,
449252,
449255,
449263,
},
["啟用物件 - 已開啟"] = {
449244,
449338,
449360,
462870,
},
["劇毒繁茂"] = {
449245,
},
["[DNT]Spiderling Ping Spell"] = {
449247,
},
["Arathi Captive Name Override [DNT]"] = {
449253,
},
["聯盟召喚"] = {
449256,
},
["毒性塗層"] = {
449273,
1307809,
},
["Fire Wall Visual [DNT]"] = {
449274,
},
["初生強化"] = {
449275,
},
["法力傾瀉"] = {
449293,
449314,
449322,
},
["攜帶補給品：氮化拉克-亞緒泥土"] = {
449294,
},
["[DNT] Carrying Supplies, Interrupted"] = {
449296,
449548,
449552,
},
["Thaumaturgy Decision Aura (DNT)"] = {
449301,
449302,
449303,
449304,
449305,
449306,
449307,
449309,
449310,
449311,
449312,
449313,
449391,
449392,
449393,
},
["[DNT] Player Control - Aura - Force Altered Form - Worgen"] = {
449315,
},
["[DNT] Player Control - Cast - Force Secondary  Form - Cover"] = {
449316,
},
["[DNT]Toxic Egg Sac"] = {
449320,
},
["化學爆炸"] = {
449323,
},
["[DNT] Player Control - Aura - Force Visage Form - Dracthyr"] = {
449328,
},
["愈挫愈勇"] = {
449330,
449336,
1234791,
1246023,
},
["[DNT] Thread - Stat Upgrade - Visual"] = {
449345,
452255,
},
["機具恩典 - 衝擊傷害"] = {
449348,
},
["日怒處決"] = {
449349,
},
["虛無傳送門跳躍"] = {
449351,
449353,
},
["[DNT] Carrying Supplies, Delivery"] = {
449352,
449361,
449549,
449551,
449553,
449554,
},
["[DNT] Carrying Supplies, Delivery Aura"] = {
449357,
456282,
},
["On Quest Accept - Fallside Outpost -  Q1"] = {
449363,
},
["索爾裝束"] = {
449364,
},
["淨空甲板！"] = {
449365,
},
["鮮血與雷霆！"] = {
449370,
},
["PH.Jump"] = {
449372,
},
["Ping Adds [DNT]"] = {
449373,
},
["Mushroom Bounce Enabled (DNT)"] = {
449375,
},
["逐日者寶典"] = {
449382,
},
["Ascended Add Name Override [DNT]"] = {
449384,
},
["投放網子！"] = {
449385,
449387,
449388,
},
["[DNT] Name Override: Berrund"] = {
449389,
},
["光榮白熾"] = {
449394,
451073,
451223,
},
["伊利丹裝束"] = {
449395,
1253947,
},
["你們還沒準備好"] = {
449396,
},
["[DNT] Stormriders Despawn"] = {
449401,
},
["[DNT] Stormriders Fade"] = {
449402,
},
["寵物徘迴者"] = {
449403,
},
["[DNT] Stormriders Trigger Fade"] = {
449404,
},
["Vignette Chest Spawn (DNT)"] = {
449405,
},
["部落召喚"] = {
449407,
},
["地底野獸符咒"] = {
449710,
},
["把握當下"] = {
449412,
},
["[DND] Generic Trading Post Quest Suppression"] = {
449423,
1232814,
},
["傳送至通靈學院"] = {
449424,
},
["傳送至血色修道院"] = {
449428,
},
["[DNT] Player Mounts Shraubendre - 10"] = {
449442,
},
["熔火亂舞"] = {
449444,
449446,
449449,
449470,
449471,
},
["[DNT] \"Here's the Plan\" - Faerin Wearing Shield"] = {
449445,
},
["[DNT] Boss Cave Effect Aura"] = {
449450,
},
["取愛者"] = {
449452,
449453,
449459,
},
["被偷走的心"] = {
449454,
},
["[DNT] Missing Object Gold Aura"] = {
449458,
},
["[DNT] Investigation Prompt"] = {
449460,
},
["[DNT] Isle of Dorn - Sound Squisher - Game Object"] = {
449462,
},
["Cosmetic - Reading Book [DNT]"] = {
449464,
},
["破碎之心"] = {
449469,
449476,
},
["膽小鼴鼠"] = {
449472,
},
["愛我…"] = {
449480,
},
["別愛我…"] = {
449481,
},
["[DNT] Boss Room Area Aura"] = {
449482,
},
["熔火火花池"] = {
449483,
},
["(DNT) Kill Credit: Nerubian Flyer Taken (MA)"] = {
449491,
},
["攜帶補給品：殺手生物餅乾"] = {
449493,
},
["攜帶補給品：未細心保存的勘察地圖"] = {
449500,
},
["蘑菇人秘法師的蕈叢"] = {
449753,
449856,
},
["[DNT] Summon Adventurer"] = {
449506,
},
["[DNT] Image"] = {
449507,
},
["諾斯溫的歸還服務"] = {
449508,
449510,
1225968,
1225969,
},
["[DNT] Remove Mirror"] = {
449512,
},
["傳送至知識之座"] = {
449526,
},
["[DNT]Cosmetic Flavor"] = {
449529,
},
["[DNT] Fuel Loot Credit"] = {
449533,
},
["[DNT] 11.0 Z1 - Max Level - 11 - Teleport to Start"] = {
449534,
},
["蓄勢出擊"] = {
449537,
},
["[DNT]Ping Nearby Worms"] = {
449539,
},
["深淵獵人的血鉤"] = {
449877,
449885,
449886,
},
["[DNT] Player Detection Aura"] = {
449544,
},
["攜帶補給品：鹽醃寇拜斯肉塊"] = {
449547,
},
["[DNT] Cosmetic Bottle Throw"] = {
449557,
1227674,
},
["點燃未來"] = {
449558,
},
["修復烈焰"] = {
449564,
},
["易變草藥"] = {
449571,
},
["惡兆草藥"] = {
449572,
},
["易變聚合"] = {
449573,
},
["惡兆聚合"] = {
449574,
},
["烈性聚合"] = {
449575,
},
["攜帶補給品：幼蟲日誌"] = {
449576,
},
["套裝：無葬志士披風架"] = {
449755,
449773,
},
["蓄意孵化"] = {
449578,
},
["英雄天賦"] = {
449579,
},
["攜帶補給品：走私戰絲"] = {
449580,
},
["魯莽孵化"] = {
449581,
449593,
449594,
449595,
},
["身輕如燕"] = {
449582,
449586,
449590,
449609,
},
["攜帶補給品：不實威脅素材"] = {
449583,
},
["深度切割"] = {
449584,
449585,
},
["攜帶補給品：十月莓營養粉"] = {
449589,
},
["攜帶補給品：模組化蟲殼附件"] = {
449591,
},
["Web State VFX [DNT]"] = {
449592,
449652,
449656,
},
["球體召喚術"] = {
449596,
},
["開腸切肉"] = {
449604,
},
["攜帶補給品：多面機會生成器"] = {
449605,
},
["攜帶補給品：「陶土零件」（可燃）"] = {
449607,
},
["攜帶補給品：帶有註記的旅店登記簿"] = {
449608,
},
["攜帶補給品：活體吸血蛞蝓"] = {
449611,
},
["攜帶補給品：雷龍韁繩"] = {
449612,
},
["[DNT] Cosmetic - Woven Cocoon State"] = {
449618,
1232648,
},
["歐爾的記憶"] = {
449619,
},
["通靈師教義"] = {
449620,
450563,
},
["靈魂咒逐"] = {
449624,
},
["衰弱訓誨"] = {
449627,
},
["惡魔狂熱"] = {
449629,
},
["莎泰爾的決斷"] = {
449637,
},
["Swarm Area Trigger Visual [DNT]"] = {
449641,
},
["野蠻暴怒"] = {
449645,
449646,
},
["攻城火炸彈"] = {
449655,
449662,
},
["[DNT] Boss Defeat"] = {
449659,
},
["[DNT] Client Scene Start"] = {
449660,
},
["虛無破擊"] = {
449664,
},
["[DNT] Hold + Repair Titan Projector"] = {
449665,
},
["上古武器之油"] = {
449666,
451302,
463198,
},
["Spider wearing Bucket Hat [DNT]"] = {
449683,
},
["熔火之錘"] = {
449687,
457539,
},
["熔火甦醒"] = {
449689,
},
["雙刃打擊"] = {
449690,
},
["[DNT] Summon - 03 - Done"] = {
449691,
},
["[DNT] Maintain Summons 03 - Done"] = {
449692,
},
["[DNT] Summon - Done"] = {
449694,
},
["[DNT] Maintain Summons - Done"] = {
449695,
},
["壞滅懼波"] = {
449774,
},
["灌注之刃"] = {
449697,
},
["黑暗中的朋友"] = {
449703,
},
["永恆奴役"] = {
449707,
},
["蟲群信標"] = {
449711,
449713,
449716,
},
["挾持者之網"] = {
449712,
},
["餵食幼蟲"] = {
449714,
449717,
449728,
},
["風暴守衛的守護"] = {
449721,
},
["[DNT] Hitsquad Summon"] = {
449723,
449725,
449727,
449760,
},
["摧毀絲繭"] = {
449730,
449745,
449746,
449748,
449749,
},
["飢餓之苦"] = {
449751,
449754,
449757,
},
["管線疏通"] = {
449761,
},
["蟲膽汁"] = {
449765,
},
["Radiant Fuel Crystal [DNT]"] = {
449766,
459712,
},
["[DNT] Radiant Fuel Crystal Summon Visual"] = {
449775,
},
["(DNT) Elemental Aura"] = {
449779,
},
["[DNT]Summon Worm"] = {
449787,
},
["蟲子訓練營"] = {
449789,
},
["結晶聚合"] = {
449792,
},
["Glintwick Candle Gems [DNT]"] = {
449794,
},
["青綠鹿殼蟲"] = {
449809,
},
["棕褐鹿殼蟲"] = {
449810,
},
["向烈焰祈禱"] = {
449812,
449845,
},
["救難呼叫"] = {
449817,
449818,
449829,
449831,
},
["[DNT] Shadow Power Suit Death"] = {
449819,
},
["驚人怪力"] = {
449821,
},
["[DNT] Volatile Fuel Barrel Smoke"] = {
449841,
},
["聊天"] = {
449846,
449870,
449872,
449972,
1250558,
},
["地下酒吧通行符"] = {
449854,
},
["兩個目標都完成時的事件"] = {
449855,
},
["開始世界任務 + 名望"] = {
449863,
},
["攜帶阿拉希炸彈"] = {
449868,
},
["[DNT] 11.0 Z1 - Max Level - 12 - Teleport to Start"] = {
449875,
},
["碧玉充能閃電"] = {
449878,
},
["Pheromone Cast [DNT]"] = {
449897,
},
["[DNT] Shooting Over"] = {
449906,
449917,
},
["[DNT] Rear Ouchpatcher Anim Aura"] = {
449909,
},
["Detonate Fuel Crystals Timer [DNT]"] = {
449910,
},
["黑暗地平線"] = {
449912,
},
["[DNT] Cosmetic - Black Cloud, Desaturate, Vertex - Geode (HCR)"] = {
449918,
},
["狼王之嚎"] = {
449937,
},
["閃爍混沌"] = {
449938,
},
["重新校準奧核異同"] = {
449947,
},
["(DNT) Arcane Puzzle Solved"] = {
449951,
},
["法力熔爐失常放射"] = {
462341,
},
["秘法水晶"] = {
449953,
},
["Discussion - Available to Talk (DNT)"] = {
449955,
},
["Set Partner Var (DNT)"] = {
449956,
},
["新鮮切割"] = {
449960,
},
["強化惡魔戰術"] = {
453800,
},
["[DNT] Ride Trap Vehicle"] = {
449963,
},
["救生繩索"] = {
449968,
450300,
1289675,
},
["[DNT] Sinking Guard Rescued"] = {
449969,
},
["[DNT]Nexus Priestess Conversation"] = {
449971,
},
["[DNT] Rescue Guard Area Trigger Aura"] = {
449977,
},
["阿努巴拉許充能"] = {
449981,
},
["[DNT] PING"] = {
449984,
452824,
457789,
1217186,
1226881,
1245327,
1263432,
},
["Flag Blocker Quest [DNT]"] = {
449988,
},
["重置裂片追蹤器光環"] = {
449989,
},
["[DNT]Raid Boss Conversation"] = {
449991,
},
["腐化面具"] = {
449992,
},
["紡紗者塔卡茲充能"] = {
450008,
},
["召喚狂暴汙淵 - 遠程"] = {
450016,
},
["召喚狂暴汙淵 - 近戰"] = {
450017,
},
["召喚狂暴汙淵 - 施法者"] = {
450018,
},
["召喚狂暴汙淵 - 個人首領"] = {
450019,
},
["飛掠之躍"] = {
450039,
450045,
450061,
},
["開始探索多恩島"] = {
450056,
},
["[DNT] Clear Webs"] = {
450057,
464579,
},
["開始探索鳴響深淵"] = {
450058,
},
["開始探索聖落之地"] = {
450059,
},
["開始探索阿茲-卡罕特"] = {
450060,
},
["開始劇場"] = {
450062,
},
["開始嗅聞"] = {
450063,
},
["啟動散布光芒"] = {
450064,
},
["惡名值"] = {
450065,
},
["[DNT] Backup Guardian"] = {
450068,
450069,
},
["Spawn Impact [DNT]"] = {
450070,
},
["Cancel Backup [DNT]"] = {
450071,
},
["困在蛛網中"] = {
450075,
450076,
450808,
},
["[DNT] AFK Aura"] = {
450112,
},
["Cosmetic - Loot Sparkles (2.00)"] = {
450113,
1304234,
},
["[DNT] Summon Fog Creature"] = {
450117,
},
["[DNT] Summon Loader"] = {
450120,
},
["[DNT] Player Mounts Shraubendre - 15"] = {
450123,
},
["劇毒亂舞"] = {
450125,
450126,
450127,
},
["嚴寒亂舞"] = {
450134,
450135,
450136,
},
["慣性程序"] = {
450139,
},
["巴格邁爾衝鋒"] = {
450153,
450178,
},
["疾速反應"] = {
450154,
450156,
},
["[DNT] Blocking Aura"] = {
450160,
},
["清除ZZ-01-47拋棄名稱覆寫"] = {
450164,
},
["[DNT]Generic Power Bar Color - Rage"] = {
450167,
450168,
},
["世界之魂共鳴"] = {
450173,
},
["[DNT] Generic Power Bar Color - Rage"] = {
450181,
},
["冒泡之躍"] = {
450182,
450186,
468003,
},
["強效連線"] = {
450184,
},
["利爪突襲"] = {
450196,
450200,
450205,
},
["虛空彈藥"] = {
450206,
454004,
},
["星之增幅"] = {
450212,
450214,
},
["核心合金"] = {
450216,
},
["充能合金"] = {
450217,
},
["沐聖合金"] = {
450218,
},
["鐵爪礦合金"] = {
450219,
},
["永鑄脛甲"] = {
450220,
},
["永鑄胸甲"] = {
450221,
},
["永鑄巨腰帶"] = {
450222,
},
["永鑄防衛者"] = {
450223,
},
["永鑄頭盔"] = {
450224,
},
["永鑄腿鎧"] = {
450225,
},
["永鑄護臂"] = {
450226,
},
["永鑄肩鎧"] = {
450227,
},
["永鑄護手"] = {
450228,
},
["永鑄背刺匕首"] = {
450229,
},
["永鑄匕首"] = {
450230,
},
["永鑄長劍"] = {
450231,
},
["永鑄戰刃"] = {
450232,
},
["永鑄釘錘"] = {
450233,
},
["永鑄巨斧"] = {
450234,
},
["沐聖步履"] = {
455212,
},
["鐵爪窄匕"] = {
450251,
},
["鐵爪短匕"] = {
450252,
},
["鐵爪之劍"] = {
450253,
},
["鐵爪指虎"] = {
450254,
},
["鐵爪大釘錘"] = {
450255,
},
["鐵爪之斧"] = {
450256,
},
["鐵爪巨斧"] = {
450257,
},
["挖掘者鎧甲脛甲"] = {
450258,
},
["挖掘者鎧甲胸甲"] = {
450259,
},
["挖掘者先進巨腰帶"] = {
450260,
},
["挖掘者先進防衛者"] = {
450261,
},
["挖掘者先進頭盔"] = {
450262,
},
["挖掘者先進腿鎧"] = {
450263,
},
["挖掘者鎧甲護臂"] = {
450264,
},
["挖掘者先進肩鎧"] = {
450265,
},
["挖掘者先進護手"] = {
450266,
},
["精熟鐮刀"] = {
450267,
},
["精熟鎬"] = {
450268,
},
["精熟剝皮小刀"] = {
450269,
},
["精熟針線組"] = {
450270,
},
["精熟製皮師小刀"] = {
450271,
},
["精熟製皮師工具組"] = {
450272,
},
["精熟鐵匠之錘"] = {
450273,
},
["精熟鐵匠工具箱"] = {
450274,
},
["工匠鐵匠之錘"] = {
450281,
},
["工匠鐵匠工具箱"] = {
450282,
},
["土靈大師之錘"] = {
450283,
},
["鍛造框架"] = {
450284,
},
["鐵爪磨石"] = {
450285,
},
["鐵爪磨刃石"] = {
450286,
},
["鐵爪平衡石"] = {
450287,
},
["可調式框架"] = {
450288,
},
["淬鍛框架"] = {
450289,
},
["核鑄修復錘"] = {
450291,
},
["培育所"] = {
450294,
450305,
450315,
},
["修道院"] = {
450295,
450306,
450316,
},
["狗頭人"] = {
450296,
450307,
450317,
},
["鑄造場"] = {
450297,
450308,
450318,
},
["[DNT] Rescue Rope Ping"] = {
450298,
1289677,
},
["[DNT] Rescue Rope Beam"] = {
450299,
1289725,
},
["蛛絲城"] = {
450301,
450309,
450320,
},
["燼釀酒莊"] = {
450302,
450310,
450321,
},
["厄拉卡拉"] = {
450303,
450311,
450322,
},
["破曉者號"] = {
450304,
450312,
450323,
},
["甦醒機械"] = {
450314,
},
["世界首領 + 稀有怪"] = {
450326,
},
["團隊副本(普通)"] = {
450328,
},
["團隊副本(英雄)"] = {
450329,
},
["粉碎動能"] = {
450334,
450335,
450342,
},
["皇家織絲"] = {
450337,
450341,
},
["[DNT] RP Chat Bubble on Merrix"] = {
450351,
},
["[DNT] End Conversation"] = {
450363,
450371,
471290,
471291,
},
["[DNT] RP Chat Bubble on Lufsela"] = {
450370,
},
["永不回頭"] = {
450373,
},
["預判射擊"] = {
450374,
},
["哨兵精準"] = {
450375,
},
["點放射擊"] = {
450376,
},
["旁門左道"] = {
450378,
},
["活力脈衝"] = {
450379,
451173,
},
["閉上雙眼"] = {
450381,
},
["交響兵器"] = {
450383,
},
["Wounded Militia Despawn Timer [DNT]"] = {
450396,
},
["絕憫之刃"] = {
450400,
},
["+20點卡茲阿爾加釣魚"] = {
450401,
},
["[DND] Talk"] = {
450413,
},
["Kill Credit: Warding Shadelings [DNT]"] = {
450415,
},
["晦影鼓舞"] = {
450418,
},
["[DNT] Puzzle Indicator Light Aura"] = {
450420,
450422,
450423,
},
["黏液滴落"] = {
450425,
},
["真氣精通"] = {
450426,
},
["武術本能"] = {
450427,
},
["蠟燭領導者的碰撞"] = {
450429,
},
["最終晉升"] = {
450435,
450436,
1292778,
1292779,
1297075,
1297372,
1297380,
1298400,
},
["Percussive Maintanence [DNT]"] = {
450438,
},
["Spear Stalker Visual (Area Trigger)"] = {
450444,
},
["[DNT] Haywire Bot Knockback"] = {
450445,
},
["[DNT] Periodic Knockback Aura"] = {
450446,
},
["和平富饒"] = {
450448,
},
["狂野突進"] = {
450450,
},
["利爪潰擊"] = {
450451,
455305,
},
["地動咆哮"] = {
450454,
450473,
},
["[DNT] Open Present"] = {
450455,
},
["[DNT] Present Selector"] = {
450456,
},
["[DNT] Present Visuals - Unopened"] = {
450465,
},
["溫暖冬幕毛衣"] = {
450467,
450525,
450649,
},
["暴力粉碎團員"] = {
450468,
450549,
450555,
450556,
450557,
450562,
450768,
},
["冬天爺爺的武器組"] = {
450470,
450679,
450771,
},
["疾速火車組"] = {
450471,
450782,
450803,
},
["咩！"] = {
450488,
450490,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Raise Fist and Kneel (Hufton)"] = {
450489,
},
["舉起岩石"] = {
450491,
},
["Channel: LootHold [DNT]"] = {
450494,
},
["[DNT] Rock Jump Knockback"] = {
450498,
},
["迅疾步法"] = {
450503,
},
["和諧守護"] = {
450508,
450521,
450526,
450531,
450567,
450711,
},
["風之觸"] = {
450514,
},
["釣手的漁網"] = {
450524,
450537,
450682,
450685,
450691,
450693,
450725,
450727,
450735,
450758,
450773,
457887,
457921,
460661,
},
["撕碎現實"] = {
450530,
450543,
450582,
450822,
472704,
472854,
472860,
472864,
},
["[DNT] Push Quest"] = {
450533,
451134,
451135,
451136,
451138,
451139,
451140,
451141,
451142,
451143,
451144,
451145,
451146,
451147,
451148,
451149,
451150,
451151,
451152,
451153,
451154,
451155,
451156,
451157,
451158,
451159,
451161,
451162,
451163,
451164,
451165,
451166,
451167,
451168,
451170,
451171,
451172,
1246445,
},
["[DNT] Lure Credit"] = {
450539,
},
["羅網禦盾"] = {
450546,
},
["On Quest Accept - Freywold - on accept -  Q2"] = {
450547,
},
["玉步"] = {
450552,
450553,
},
["天之和諧"] = {
450558,
},
["弗萊米衝擊"] = {
450565,
452712,
452713,
},
["呼喚蛛網恐懼"] = {
450568,
457949,
472002,
472158,
472159,
},
["真氣流轉"] = {
450569,
450571,
450572,
450574,
450581,
450584,
450586,
},
["蛛網恐懼"] = {
450573,
450575,
450578,
450592,
457943,
465878,
},
["凱諾砲彈"] = {
450611,
452707,
452708,
},
["連拳打擊"] = {
450617,
450620,
},
["罐罐火箭"] = {
450621,
452718,
452719,
},
["迅捷之技"] = {
450622,
450627,
},
["完成劇目"] = {
450623,
},
["天尊的決心"] = {
450638,
},
["分裂符文"] = {
450677,
450861,
450862,
},
["鋸齒倒鉤"] = {
450681,
450710,
450712,
450714,
},
["使用礦石桶"] = {
450683,
},
["Attack Duel [DNT]"] = {
450694,
},
["KCtP: Citizen Interviewed Tally [DNT]"] = {
450695,
},
["「50段韌性詩句」"] = {
450696,
},
["「50段光輝詩句」"] = {
450699,
},
["聚焦憤怒"] = {
450707,
},
["火成岩石"] = {
450730,
},
["[DNT] Baelgrim's Fall Phase"] = {
450732,
},
["[DNT] Level 60 XP Amp"] = {
450740,
},
["[DNT] Kill Credit: Readying"] = {
450765,
},
["探究系統 - 搶來的寶藏"] = {
450776,
},
["[DNT] Haimaz Dismount Ladder"] = {
450778,
},
["Cheer [DNT]"] = {
450780,
},
["鐵鏟揮擊"] = {
450781,
},
["香水投擲"] = {
450791,
},
["[DNT] Ore stack cast visuals"] = {
450787,
},
["無序箭"] = {
450790,
450792,
},
["迅炎"] = {
450807,
},
["紅色騎兵火箭步槍"] = {
450809,
450815,
450829,
},
["灰燼之羽"] = {
450813,
},
["刺穿地雷"] = {
450817,
},
["燭光雨"] = {
450823,
},
["輔臣的偵察投影儀"] = {
450825,
},
["火焰之怒"] = {
450831,
453385,
},
["Hold Broom [DNT]"] = {
450833,
459530,
},
["將軍的偵察投影儀"] = {
450837,
},
["織絲者的偵察投影儀"] = {
450844,
},
["[DNT] Robot Approach Convo"] = {
450868,
},
["[DNT] Robot Takeoff Convo"] = {
450869,
},
["和諧策略"] = {
450870,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
450871,
},
["無盡脊刺"] = {
450872,
450873,
450886,
450887,
},
["橫越暗影"] = {
450878,
450879,
},
["See Chest (DNT)"] = {
450880,
},
["受到聖光的強化"] = {
450882,
},
["[DNT] Trigger Convos"] = {
450888,
450894,
},
["運籌帷幄"] = {
450889,
451514,
},
["乳酪衝擊"] = {
450890,
},
["投擲乳酪"] = {
450891,
},
["無盡湯藥"] = {
450892,
},
["乳酪投擲載具"] = {
450893,
},
["[DNT] Conversation Auras"] = {
450896,
},
["呼叫蜂巢"] = {
450899,
},
["[DNT] Flap Upward Hint"] = {
450911,
},
["復甦之道"] = {
450912,
451084,
},
["新鮮氣味"] = {
450918,
1217574,
},
["11.0 Delves - Nerubian - NPCs Interact - Ad on Aura - OmniCast and Cower (Hufton)"] = {
450919,
},
["山脈之握"] = {
450924,
450929,
451696,
},
["幼蛛大爆發"] = {
450927,
},
["Spore Proc (DNT)"] = {
450932,
},
["迫害響鐘"] = {
450939,
},
["燼火衝鋒"] = {
450941,
450946,
450948,
450955,
},
["[DNT] Drop 1 ore"] = {
450963,
},
["千錘百鍊"] = {
450965,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - OUTSIDE POI 2. PING BACK TO VEHICLE"] = {
450966,
},
["11.0 Z2 - Max Level - CH3 - Q2 - OUTSIDE POI - Goblin Detect Kick"] = {
450967,
},
["暴力粉碎跑車"] = {
450968,
450971,
450977,
451012,
},
["Smash Crate [DNT]"] = {
450972,
},
["Old God Aura to Boss"] = {
450976,
},
["潘達利亞之傲"] = {
450979,
},
["粉碎存在"] = {
450980,
451080,
},
["盡忠保護"] = {
450984,
},
["力挽狂瀾"] = {
450986,
451061,
},
["精兵之眼"] = {
450987,
},
["強效訓練"] = {
450989,
},
["招招致命"] = {
450990,
},
["預知訓練"] = {
450992,
451230,
},
["機警守衛"] = {
450993,
451233,
},
["長城智慧"] = {
450994,
451242,
452684,
452685,
452688,
1250493,
1250530,
1250961,
1272821,
},
["碎裂的預兆火花"] = {
450997,
},
["Blazing Oil Summon [DNT]"] = {
450999,
},
["與鐵擊家族一起烹飪"] = {
451000,
451187,
452293,
},
["熾烈之油"] = {
451002,
},
["[DNT] Player Mounts Shraubendre - 11"] = {
451007,
},
["使命清晰"] = {
451017,
451181,
},
["[DNT] Kill Credit  - To Bridge Earth and Sky"] = {
451022,
},
["壓倒性力量"] = {
451024,
452225,
452333,
},
["[DNT] WQ Summon Skardyn T0"] = {
451025,
},
["[DNT] Ping Haimaz"] = {
451028,
},
["堅毅禱文"] = {
451029,
},
["怒氣飆升"] = {
451033,
},
["純潔禱文"] = {
451036,
451253,
},
["秘法靈魂"] = {
451038,
453413,
1223522,
},
["虎之活力"] = {
451041,
},
["天吼功"] = {
451043,
452701,
},
["[DNT] Ore Timer Visual"] = {
451045,
},
["贈予的禮物"] = {
451046,
451051,
451054,
451056,
},
["生命汲取"] = {
451047,
465568,
},
["[DNT] Dropped Ore Picked Up"] = {
451048,
},
["澆水載具"] = {
451053,
},
["Is Moving (DNT)"] = {
451059,
},
["Moving Check (DNT)"] = {
451062,
},
["蜂蜜夥伴"] = {
451064,
451065,
},
["<DNT> Push Loot"] = {
451066,
451068,
463137,
463139,
463159,
463160,
},
["蘇芮基裁決錘"] = {
451069,
451072,
451422,
451908,
},
["團隊副本(隨機團隊)"] = {
451081,
},
["Delve Callout (DNT)"] = {
451087,
451088,
},
["引爆阿拉希炸彈"] = {
451094,
},
["戰術大師之怒"] = {
451112,
},
["丟棄廢物"] = {
451130,
451131,
451702,
},
["[DNT] Shadowvein Point Inn Area"] = {
451175,
},
["混亂反噬"] = {
451176,
},
["穩定度"] = {
451179,
},
["39.5噸潰擊"] = {
451183,
451185,
451188,
451202,
451216,
451217,
451219,
451220,
},
["[DNT] Light Stumble Periodic"] = {
451189,
},
["召喚火焰1"] = {
451191,
},
["消除火焰"] = {
451195,
},
["[DNT] Medium Stumble Periodic"] = {
451196,
},
["無火焰"] = {
451197,
},
["[DNT] Heavy Stumble Periodic"] = {
451198,
},
["間諜大師的報告"] = {
451199,
},
["Vine Cosmetic [DNT]"] = {
451200,
},
["[DNT] No Stumble dummy"] = {
451201,
},
["Fly Desync [DNT]"] = {
451205,
451206,
},
["[DNT] Cosmetic - Web Beam Channel --> Left Hand"] = {
451208,
},
["[DNT] Cosmetic - Web Beam Channel --> Right Hand"] = {
451209,
},
["星光導體"] = {
451211,
},
["[DNT] Remove all stumbles"] = {
451212,
},
["虛無疾衝"] = {
451218,
451221,
451222,
451252,
460051,
1229175,
1232619,
1232622,
1232628,
1235308,
},
["reuse"] = {
451225,
},
["[DNT] Cosmetic - Web Beam Channel --> Special 1"] = {
451226,
},
["[DNT] Grant Kill Credit"] = {
451228,
458649,
460522,
460533,
460534,
460535,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Special 1"] = {
451229,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Right Hand"] = {
451231,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Left Hand"] = {
451232,
},
["Delves - Check Object (DNT)"] = {
451236,
},
["Cosmetic - Holding Light Orb [DNT]"] = {
451237,
},
["禮物大混亂"] = {
451249,
451251,
451254,
451455,
451465,
451467,
451469,
451470,
451476,
451477,
451478,
451480,
451481,
451493,
451494,
451503,
451506,
451509,
451521,
},
["惡魔湧動"] = {
452402,
452435,
452443,
452489,
1245496,
},
["靴子"] = {
451265,
},
["[DNT] Apply pickup trigger to dropped ore"] = {
451267,
},
["尖刺風暴"] = {
451273,
451277,
},
["蘇芮基武器"] = {
451279,
451283,
452055,
452056,
},
["腐爛衝鋒"] = {
451280,
451284,
451291,
},
["黑色壁壘"] = {
451288,
451310,
459186,
},
["星能慣性"] = {
451289,
},
["<DNT> Remembered"] = {
451290,
},
["<DNT> Name Override"] = {
451293,
1227201,
},
["動能加速"] = {
451294,
451297,
451298,
},
["Visibility Aura 1"] = {
451300,
},
["Visibility Aura 2"] = {
451301,
},
["Order of Night Invisible [DNT]"] = {
451307,
},
["女王之眼"] = {
451309,
},
["召喚幽影"] = {
451314,
451700,
451860,
451861,
451862,
451864,
451865,
},
["Kicked [DNT]"] = {
451316,
},
["熔火引擎"] = {
451317,
},
["Knockdown Dust [DNT]"] = {
451318,
},
["Stolen Loader (DNT)"] = {
451322,
},
["傳送至目標後方5碼位置"] = {
451323,
},
["Kick [DNT]"] = {
451325,
},
["Generic Timer [DNT]"] = {
451326,
},
["虛無之旅"] = {
451332,
451333,
451335,
451510,
},
["竭盡全力"] = {
451334,
},
["轉化觸手帽"] = {
451336,
},
["轉化魚之帽"] = {
451337,
},
["轉化納特的喝酒帽"] = {
451338,
},
["轉化海灣長靴"] = {
451339,
},
["轉化好運漁帽"] = {
451340,
},
["轉化納特‧帕格的極限釣魚靴"] = {
451341,
},
["轉化抗惡劣天候釣魚帽"] = {
451342,
},
["轉化納特之帽"] = {
451343,
},
["轉化暗月釣魚帽"] = {
451344,
},
["轉化釣技踏靴"] = {
451345,
},
["轉化釣技涉水長靴"] = {
451346,
},
["轉化釣技足靴"] = {
451347,
},
["轉化釣技便鞋"] = {
451348,
},
["水力發電壩恢復對話"] = {
451363,
},
["蠟燭慰藉"] = {
451367,
451368,
},
["強化黑暗"] = {
451369,
1238182,
1246912,
},
["[DNT] Stability new application"] = {
451370,
},
["[DNT] Remove Stability"] = {
451371,
},
["穩定！"] = {
451372,
451373,
451374,
451375,
},
["完美平衡！"] = {
451376,
},
["[DNT] Stabilize! Override"] = {
451377,
},
["魯莽戰術"] = {
451379,
},
["[DNT] Big Stumble"] = {
451388,
},
["[DNT] Lose Stability (minor)"] = {
451390,
},
["[DNT] Lose Stability (medium)"] = {
451399,
},
["[DNT] Lose Stability (major)"] = {
451400,
},
["[DNT] WQ Summon Skardyn T2"] = {
451401,
},
["Invasive Sporecap (DNT)"] = {
451404,
},
["Blocker Aura 3 [DNT]"] = {
451416,
},
["簽名戰略手冊"] = {
451418,
},
["只是一袋蠟"] = {
451419,
},
["輕絲彈幕"] = {
451423,
451427,
451428,
451429,
},
["大功告成"] = {
451424,
},
["11.0 Delves - Fungarian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
451431,
},
["喝彩"] = {
451432,
451433,
},
["鳳凰的威嚴"] = {
451440,
453329,
},
["[DNT] Depositing Aura"] = {
451444,
},
["[DNT] Ore Deposited"] = {
451446,
},
["[DNT] Ore Deposit Visual"] = {
451449,
},
["集百家之長"] = {
451454,
451457,
},
["五行相生"] = {
451462,
451463,
451754,
},
["一般防禦被動 - 布甲"] = {
451472,
456228,
},
["Beetle Breach [DNT]"] = {
451482,
451537,
},
["突破坑道"] = {
451483,
},
["好勇鬥狠"] = {
451485,
},
["勇往直前"] = {
451495,
},
["空無猛擊"] = {
451496,
451532,
451533,
},
["浮現…"] = {
451497,
},
["咘嗄竊盜！"] = {
451501,
},
["循序打擊"] = {
451515,
},
["[DNT] REMOVE Carrying Ore"] = {
451518,
},
["[DNT] Leper Gnome Setup"] = {
451520,
},
["旋轉之風"] = {
451524,
},
["振虎會的知識"] = {
451529,
451859,
},
["新月之刀"] = {
451530,
451531,
},
["[DNT] Ride Floating Vehicle"] = {
451535,
},
["淘氣的泡泡"] = {
451538,
},
["召喚難捉的迅蹄岩角獸"] = {
451541,
},
["召喚難捉的鑽穴蟲"] = {
451542,
},
["召喚難捉的卡罕提鑽地甲蟲"] = {
451547,
},
["召喚難捉的風暴鴉"] = {
451548,
},
["召喚難捉的卡罕提爬行蛛"] = {
451549,
},
["召喚難捉的悶燃燼蜂"] = {
451550,
},
["召喚難捉的卡罕提地底爬蛛"] = {
451551,
},
["召喚難捉的岩角獸"] = {
451552,
},
["召喚難捉的風暴深淵蟲"] = {
451553,
},
["召喚難捉的葉殼蟲"] = {
451554,
},
["召喚難捉的風暴狼"] = {
451555,
},
["召喚難捉的潛伏者"] = {
451556,
},
["召喚難捉的卡罕提穿石甲蟲"] = {
451557,
},
["召喚難捉的風暴禿鼻鴉"] = {
451558,
},
["召喚難捉的鐵爪蟲"] = {
451559,
},
["召喚難捉的刃牙葉殼蟲"] = {
451560,
},
["召喚難捉的漩渦狼"] = {
451561,
},
["召喚難捉的燼蜂"] = {
451562,
},
["Loot Enabler [DNT]"] = {
451563,
},
["蛛網球"] = {
451567,
},
["折射抗性"] = {
451568,
},
["防護風罩"] = {
451570,
},
["獨具碧心"] = {
451573,
},
["在戰鬥中受傷"] = {
451575,
},
["[DNT] Aggro Pull"] = {
451578,
},
["投擲爍鹽"] = {
451586,
},
["Hold Book [DNT]"] = {
451587,
1250404,
1253167,
1258328,
1258412,
},
["Surveying [DNT]"] = {
451588,
},
["光癒泉"] = {
451595,
},
["驅逐光束"] = {
468326,
},
["Cosmetic - Smoke / Spark - Base Attachment"] = {
451603,
},
["織網炸彈目標"] = {
451611,
},
["暮光餘燼"] = {
451616,
},
["[DNT] Ausgazur Covered in Wax"] = {
451697,
},
["E.D.N.A.充能"] = {
451705,
},
["寵物偽裝"] = {
451707,
},
["[DNT] Set Visual"] = {
451731,
},
["警報！"] = {
451732,
},
["召喚難捉的鐵革漩渦狼"] = {
451733,
},
["黏稠薄膜"] = {
451734,
},
["成功中斷"] = {
451735,
},
["[DNT] Fog Effect"] = {
451737,
},
["[DNT] Void area hazard visual"] = {
451739,
},
["風暴飛騎飛行徽章"] = {
451748,
},
["土靈外袍"] = {
451744,
451745,
451746,
451747,
451749,
},
["Ping Pet Feeder [DNT]"] = {
451756,
},
["火山口製造者"] = {
451757,
},
["精妙爆發"] = {
451760,
},
["Food Toss [DNT]"] = {
451762,
},
["聖輝烈焰"] = {
1254661,
1254663,
},
["[DNT]Blue Dragon Teleport In Cosmetic"] = {
451765,
},
["[DNT] Reset Gnomes"] = {
451772,
},
["Shadowvein Power Substation INVESTIGATION Credit [DNT]"] = {
451780,
},
["無限恐懼"] = {
451791,
451794,
451795,
451796,
451801,
},
["黯淡儀式"] = {
451784,
451785,
451788,
451789,
},
["摧毀瓦礫"] = {
451786,
},
["[DNT]Braunpyke Res Cosmetic"] = {
451787,
},
["轉化荒紋布帽子"] = {
451797,
},
["轉化大師級荒紋布帽子"] = {
451798,
},
["砒霜綠"] = {
451813,
},
["膨脹爆裂"] = {
451814,
451815,
},
["[DNT] hazard stop ping"] = {
451819,
},
["黏稠風暴"] = {
451820,
451834,
},
["雙重威脅"] = {
451823,
451835,
451839,
},
["復原的寶庫鑰匙"] = {
453185,
1219467,
1239571,
1280013,
},
["吞噬物質"] = {
451840,
},
["洞頂火箭"] = {
451842,
451852,
},
["礦運深谷任務"] = {
451844,
},
["皇家紫"] = {
451851,
},
["鶴頂紅"] = {
451853,
451863,
},
["[DNT]Holy Cosmetic Missiles"] = {
451855,
451858,
},
["[DNT] Aemyra Gossip Script"] = {
451857,
},
["[DNT] Wagon Event Wave 1"] = {
451867,
451870,
},
["自發燃灼"] = {
451875,
},
["藍色閃電"] = {
451885,
},
["水中誘餌"] = {
451878,
},
["[DNT] Wagon Event Active"] = {
451879,
},
["黃色赭石"] = {
451891,
},
["獰織寶珠"] = {
451893,
451913,
451936,
452045,
},
["[DNT]Grand Gluttony Energy"] = {
451899,
},
["火花箭"] = {
451900,
},
["Surekian Gavel (ground visual)"] = {
451907,
},
["蠟之結界"] = {
451924,
},
["釣魚日誌 - 學習 - 躊躇雅羅魚"] = {
451935,
},
["晦影之風"] = {
456539,
},
["[DNT] Wagon Event Credit"] = {
451941,
},
["玉之迅捷"] = {
451943,
},
["釣魚日誌 - 學習 - 血紅鱸魚"] = {
451944,
},
["釣魚日誌 - 學習 - 晶化鱘"] = {
451945,
},
["釣魚日誌 - 學習 - 苦鉍魚"] = {
451946,
},
["釣魚日誌 - 學習 - 多恩狗魚"] = {
451947,
},
["釣魚日誌 - 學習 - 靜河鱸"] = {
451948,
},
["釣魚日誌 - 學習 - 阿拉索錘頭魚"] = {
451949,
},
["釣魚日誌 - 學習 - 阿茲-卡罕特髒鯊"] = {
451950,
},
["釣魚日誌 - 學習 - 金鰓鱒魚"] = {
451951,
},
["釣魚日誌 - 學習 - 啃咬小鯉"] = {
451952,
},
["釣魚日誌 - 學習 - 蒼白硬皮魚"] = {
451953,
},
["釣魚日誌 - 學習 - 莊嚴點背魚"] = {
451954,
},
["釣魚日誌 - 學習 - 咆哮釣手尋覓魚"] = {
451955,
},
["釣魚日誌 - 學習 - 鏡面彩虹魚"] = {
451956,
},
["釣魚日誌 - 學習 - 低語凝星魚"] = {
451957,
},
["釣魚日誌 - 學習 - 血紅狗鯊"] = {
451958,
451967,
},
["釣魚日誌 - 學習 - 尖刺鮟鱇魚"] = {
451959,
},
["釣魚日誌 - 學習 - 女王誘餌魚"] = {
451960,
},
["釣魚日誌 - 學習 - 詛咒食屍魚"] = {
451961,
},
["釣魚日誌 - 學習 - 『深淵之王』卡哈"] = {
451962,
},
["取消厚切內臟"] = {
451973,
},
["召喚寇拜斯怪物"] = {
451979,
},
["練習劫毀旋刃"] = {
451987,
451988,
},
["[DNT] Courier Hazard Knockdown"] = {
451986,
},
["[DNT] Apply knockdown area trigger"] = {
451990,
},
["Random Mount - Periodic [DNT]"] = {
451995,
},
["鍛造斧頭"] = {
452017,
},
["黏液溢流"] = {
451997,
},
["[DNT] Ride River Raft"] = {
451998,
},
["聖光碎片"] = {
453956,
},
["[DNT] Summon River Raft"] = {
452000,
},
["鼓勵！"] = {
452002,
},
["重置管線謎題"] = {
452006,
},
["[DNT] Shadowy Effect"] = {
452011,
},
["最近曾被鼓勵"] = {
452015,
},
["[DNT] Push Kobyss Loot"] = {
452020,
},
["Arcane Phoenix - Dissolve Spell - In"] = {
452021,
},
["Play Failure Sound - Sad or Annoyed"] = {
452022,
},
["Play Success Sound - Happy"] = {
452026,
},
["套裝：土靈銅質戰衣"] = {
452029,
},
["風暴突襲"] = {
452031,
452033,
452035,
},
["[DNT]Large Egg Collision"] = {
452038,
452856,
},
["收割內臟"] = {
452040,
},
["Arcane Phoenix - Dissolve Spell - State Out"] = {
452042,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT] Longer Delay"] = {
452046,
},
["[DNT] Conversation Ping - Longer Delay"] = {
452047,
},
["[DNT] Bungee Jump 01"] = {
452051,
},
["[DNT] Bungee Jump 02"] = {
452052,
},
["[DNT] Bungee Jump"] = {
452053,
},
["[DNT] Raft Motor Cosmetic"] = {
452074,
},
["蘇芮基斬首者"] = {
452084,
452085,
452090,
452167,
},
["[DNT]Twilight Drake RP"] = {
452087,
},
["黏液操縱"] = {
452091,
},
["[DNT] Lisky is with Player"] = {
452092,
},
["[DNT] Cancel Lisky is with player aura"] = {
452093,
},
["[DNT] Drake Trap Area Trigger"] = {
452095,
},
["[DNT] Jump In Place"] = {
452097,
452102,
},
["Steam Summon [DNT]"] = {
452106,
452110,
},
["艾澤拉斯時光漫遊標記"] = {
452107,
472070,
},
["受到防禦"] = {
452111,
},
["恐怖毒牙"] = {
452118,
},
["[DNT] \"Special Assignment: A Pound of Cure\" - Stalactite Rockets 03 - Stalactite Falls"] = {
452120,
},
["隨機選擇精英鰻魚"] = {
452122,
},
["[DNT] Trigger Conversation"] = {
452123,
},
["隨機選擇精英軟泥骷髏"] = {
452124,
},
["隨機選擇精英螃蟹"] = {
452125,
},
["[DNT]I'm Listening"] = {
452126,
},
["[DNT]Get outta here!"] = {
452129,
},
["隨機選擇精英龍蝦人"] = {
452131,
},
["隨機選擇精英薩曼瑟螈"] = {
452132,
},
["[DNT] Carrying Gear Aura"] = {
452138,
},
["賞他們一腳！"] = {
452142,
},
["[DNT]Stop Yapping"] = {
452147,
},
["嚴密戳刺"] = {
452151,
},
["太輕鬆了！"] = {
452152,
},
["狂怒草叉"] = {
452158,
},
["化學噴濺"] = {
452160,
},
["Surekian Decapitator (ground visual)"] = {
452163,
},
["末日輓歌"] = {
452164,
},
["震耳尖叫"] = {
452169,
452176,
},
["[DNT] Placeholder Derby Aura"] = {
452175,
},
["狂熱衝鋒"] = {
452177,
452178,
},
["10.2.7 - Troll - Heritage - Northern Stranglethorn - Ward of Laze (ZCS)"] = {
452179,
},
["[DNT] Bubble Illusion"] = {
452180,
452181,
},
["殫精竭慮"] = {
452183,
},
["地脈觀察"] = {
452187,
},
["一袋憤怒的蘑菇"] = {
452197,
452199,
452200,
},
["光芒爆發"] = {
452203,
},
["聖光爆裂"] = {
452206,
},
["[DNT]Black Blood Nozzle On"] = {
452211,
},
["選取的巨龍軍團"] = {
452212,
452213,
},
["異象掃描"] = {
452214,
},
["[DNT] Player Can See Ausgazur's Gems - Aura"] = {
452216,
},
["[DNT] AFK Aura - Checking"] = {
452217,
},
["Cosmetic - Reading Book - All Races [DNT]"] = {
452224,
454034,
},
["蜘蛛丟擲"] = {
452227,
},
["[DNT]Medium Egg Collision"] = {
452234,
452853,
},
["尋獵者的尖叫"] = {
452235,
},
["[DNT] Spawn Fog Ambusher"] = {
452236,
},
["[DNT] REMOVE courier auras"] = {
452238,
},
["[DNT] Spooked Cow -  Ping Spell"] = {
452240,
},
["[DNT] Roaming Mongrel -  Ping Spell"] = {
452241,
456316,
},
["Build Stall [DNT]"] = {
452246,
460232,
},
["接近RP"] = {
452249,
},
["生物食用/切碎"] = {
452264,
453001,
453004,
},
["Cancel all Auras [DNT]"] = {
452265,
},
["級別？？"] = {
452267,
1260977,
},
["[DNT]Personal Tabard Kill Credit Spell"] = {
452268,
},
["暗叢玫瑰"] = {
452269,
},
["快速變裝表演者"] = {
452271,
},
["11.0 Delves - Kobyss - NPCs Interact - Ad on Aura - Talk and Talk"] = {
452273,
},
["[DNT] Theater Area Trigger"] = {
452281,
},
["Titan Containment [DNT]"] = {
452282,
},
["[DNT] Sit + Eat Meat"] = {
452283,
1294730,
},
["領主絲線"] = {
452288,
},
["奴役大地"] = {
452294,
},
["[DNT] Z'kaxt Area Trigger"] = {
452295,
},
["[DNT] Tox Area Trigger"] = {
452296,
},
["[DNT] Van'atka Area Trigger"] = {
452297,
},
["[DNT] Kahtex Area Trigger"] = {
452298,
},
["坐騎配對"] = {
452302,
},
["Cosmetic - Sleep Zzz - Break on Combat"] = {
452303,
},
["土靈的傳承"] = {
452304,
},
["祝福劍擊"] = {
452306,
452308,
},
["過往印記"] = {
452307,
},
["[DNT] Dummy Aura - Ribbon obtained"] = {
452322,
},
["坐騎輔助"] = {
452324,
452327,
},
["[DNT] Flap"] = {
452329,
},
["箭矢之雨"] = {
1216449,
1216450,
1216451,
1216454,
1279950,
1279967,
1280012,
1297810,
1297811,
1297812,
},
["晉升者絲線"] = {
452337,
},
["[DNT] Kobyss Pause Animation"] = {
452338,
},
["[DNT] Arathi Pause Animation"] = {
452342,
},
["[DNT] Eyes Aura"] = {
452344,
},
["[DNT] Earthen Pause Animation"] = {
452345,
},
["Eyes Aura [DNT]"] = {
452346,
},
["它們正在看…"] = {
452347,
},
["[DNT] Nerubian Pause Animation"] = {
452348,
},
["[DNT] Human Pause Animation"] = {
452352,
},
["[DNT] Goblin Pause Animation"] = {
452353,
},
["[DNT] Orc Pause Animation"] = {
452354,
},
["[DNT] Player Control - Aura - Disable Health Regen"] = {
452355,
},
["[DNT] Draenei Pause Animation"] = {
452357,
},
["[DNT]Flag Personal Tabard Tracking Quest"] = {
452358,
},
["女王絲線"] = {
452360,
},
["斬裂者絲線"] = {
452361,
452365,
452366,
},
["召喚兇蠻爪龍"] = {
452362,
},
["[DNT] DEPRECATED"] = {
452364,
},
["賢者絲線"] = {
452367,
},
["Not Attacking Aura [DNT]"] = {
452373,
},
["僵硬打擊"] = {
452378,
},
["[DNT]Void Rock smoke"] = {
452383,
},
["Stomp Beetles - Damage Spell [DNT]"] = {
452386,
},
["天啟騎士 - 消散法術 - 入 - 冰霜"] = {
452387,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Special Egg"] = {
452388,
},
["天啟騎士 - 消散法術 - 出 - 冰霜"] = {
452390,
},
["天啟騎士 - 消散法術 - 入 - 血魄"] = {
452391,
},
["天啟騎士 - 消散法術 - 出 - 血魄"] = {
452393,
},
["天啟騎士 - 消散法術 - 入 - 凋零"] = {
452394,
},
["[DNT] Wagon Event Wave 2"] = {
452396,
452397,
},
["[DNT] Wagon Event Wave 3"] = {
452398,
452399,
},
["[DNT] Create Gales"] = {
452400,
},
["衰弱浪潮"] = {
452403,
453263,
},
["憤怒追擊"] = {
452404,
},
["聚焦憎恨"] = {
452405,
},
["點燃痛苦"] = {
452406,
},
["強化裂魂"] = {
452407,
},
["暴力變形"] = {
452409,
},
["持久折磨"] = {
452410,
453314,
},
["無縛之怒"] = {
452411,
},
["苦難學徒"] = {
452412,
453236,
453239,
},
["魔念高漲"] = {
452414,
452550,
},
["惡魔激化"] = {
452415,
},
["蠍子爆炸"] = {
452417,
},
["[DNT] Dynamite Summon"] = {
452420,
},
["土靈炸藥"] = {
452421,
},
["11.0 Delves - Kobyss - NPCs Interact - Ad on Aura - Roar and Cower (Hufton)"] = {
452431,
},
["小織蛛寶箱"] = {
452446,
},
["寶藏：小織蛛寶箱"] = {
452447,
463346,
},
["天啟騎士 - 消散法術 - 出 - 凋零"] = {
452453,
},
["天啟騎士 - 消散法術 - 入 - 穢邪"] = {
452455,
},
["植入蟲子"] = {
452465,
452510,
},
["天啟騎士 - 消散法術 - 出 - 穢邪"] = {
452467,
},
["恢復大地"] = {
452468,
},
["癒合裂痕"] = {
452469,
},
["一籃龍族鮮花"] = {
452473,
},
["[DNT] Ward Stone Aura 01"] = {
452477,
},
["[DNT] Ward Stone Aura 02"] = {
452478,
},
["[DNT] Ward Stone Aura 03"] = {
452479,
},
["末日符印"] = {
452490,
469991,
},
["擊穿烈焰"] = {
452494,
},
["[DNT] Caught That Kills You"] = {
452500,
},
["致命追捕"] = {
452501,
},
["介面指派"] = {
452504,
464242,
464243,
464244,
464245,
464246,
464247,
},
["織絲者的包裹"] = {
452505,
},
["將軍的戰箱"] = {
452507,
},
["英雄紀念碑"] = {
452508,
},
["賞金與紀念碑"] = {
452509,
},
["[DNT] Shalewing"] = {
452512,
},
["[DNT] Greench Died"] = {
452517,
},
["發明家之詐"] = {
452519,
},
["召喚石源魔巨像"] = {
452520,
},
["召喚女王執法者"] = {
452521,
},
["輔臣的寶庫"] = {
452522,
},
["外交交易"] = {
452523,
},
["擾亂與發掘"] = {
452525,
},
["Cocooned - TESTING [DNT]"] = {
452527,
},
["召喚古樹T3"] = {
452531,
},
["召喚遠古看守者"] = {
452534,
},
["天命之手"] = {
452536,
},
["旗幟計時器"] = {
452551,
},
["召喚腐化的靈魂"] = {
452553,
},
["召喚黑暗哨兵"] = {
452564,
},
["Eligibility Aura [DNT]"] = {
452569,
1312040,
},
["Start Event for Linked Quests [DNT]"] = {
452572,
454457,
467495,
468217,
469157,
474458,
1213953,
1216899,
1219106,
1269177,
1269344,
1270106,
},
["[DNT]Grim Batol Elementalist RP Channel"] = {
452577,
},
["Lumberjack Freed [DNT]"] = {
452579,
},
["[DNT]Rain of Fire RP"] = {
452580,
452581,
},
["[DNT] grant item: mangled taro"] = {
452582,
},
["拿取芋頭"] = {
452585,
452587,
},
["[DNT] grant item: pristine taro"] = {
452586,
},
["[DNT]Lava Burst"] = {
452588,
452589,
452628,
452629,
452630,
452631,
},
["Grant Kill Credit + item: garlic collected [DNT]"] = {
452590,
},
["永恆絲線捲"] = {
452591,
457989,
457992,
457994,
457995,
457996,
},
["[DNT]Lava Hand Visual"] = {
452627,
},
["Grant Kill Credit: Sous progress [DNT]"] = {
452632,
},
["剝大蒜"] = {
452633,
},
["芋頭切塊"] = {
452634,
},
["切碎草藥"] = {
452635,
},
["切唐萵苣"] = {
452636,
},
["詢問問題：洞穴？"] = {
452637,
},
["詢問問題：食譜？"] = {
452638,
},
["詢問問題：蔬菜？"] = {
452639,
},
["[DNT] Sous override"] = {
452640,
},
["Grant Kill Credit: Question asked [any] [DNT]"] = {
452641,
},
["Area Trigger visual (Circle + Arrow) [DNT]"] = {
452644,
},
["[DNT] \"Here's the Plan\" - Listen to Faerin - Gossip Controller Aura"] = {
452646,
},
["KC: Helped Small - House [DNT]"] = {
452648,
},
["[DNT] Credit: Fog Dispersed"] = {
452652,
},
["鍊金師的實驗臺"] = {
452655,
},
["除霧務盡"] = {
452657,
},
["呼叫克蘭珂！"] = {
452658,
452659,
},
["回憶出現"] = {
452660,
452663,
},
["騎乘克蘭珂"] = {
452662,
},
["[DNT] cooking done ping"] = {
452669,
},
["[DNT]Cosmetic Black Blood Missile"] = {
452670,
},
["鐵匠的熔爐"] = {
452673,
},
["附魔師的講臺"] = {
452674,
},
["技工的工作臺"] = {
452675,
},
["雕銘師的繪圖桌"] = {
452676,
},
["珠寶師的工作臺"] = {
452677,
},
["製皮師的工具臺"] = {
452678,
},
["裁縫師的工作桌"] = {
452679,
},
["[DNT] Credit: Start Maintenance"] = {
452680,
},
["[DNT] Danagh Summon"] = {
452682,
},
["[DNT] Maintain Danagh Summon"] = {
452683,
},
["Event if Ch3 Q06.5 Both Completed [DNT]"] = {
452690,
},
["[DNT] Spawn Ooze Send Event"] = {
452695,
},
["[DNT] Cancel Maintenance Auras"] = {
452696,
},
["烹飪用火危險"] = {
452697,
},
["[DNT] Volatile Barrel"] = {
452700,
},
["Cover Pulse (DNT)"] = {
452703,
452704,
},
["[DNT] Summon Guardian: Cave Chef"] = {
452709,
452710,
},
["Arcane Phoenix - Dissolve Delay and Transport"] = {
452714,
},
["龍骨荒野 - 被網住的十字軍事件光環"] = {
452717,
},
["11.0 Delves - Kobyss - Slippery Syphoner - Submerge and Emerge (Hufton)"] = {
452726,
},
["[DNT] Player In Cave"] = {
452728,
},
["囂張穿刺"] = {
452730,
},
["被網住的十字軍死亡 - 召喚獲釋的十字軍"] = {
452731,
},
["[DNT] Shortcut 01"] = {
452732,
},
["被網住的十字軍死亡 - 召喚伏擊者"] = {
452734,
},
["[DNT] first taro pull ping"] = {
452744,
},
["Fake Bubble (DNT)"] = {
452747,
},
["召喚難捉的巨型雷鱗"] = {
452749,
},
["Transform (DNT)"] = {
452756,
},
["Air Sanctuary (DNT)"] = {
452758,
453195,
},
["[DNT] Cosmetic - AI Face Target"] = {
452759,
},
["[DNT]Shadow Channel Beam (Sparring)"] = {
452770,
},
["[DNT] Cancel Gear Carry"] = {
452771,
},
["召喚難捉的暗刺蜂"] = {
452773,
},
["Test Slot"] = {
452775,
452783,
},
["召喚難捉的恐翼毒刺蜂"] = {
452776,
},
["異界之怒"] = {
452785,
},
["召喚難捉的卡罕提戰甲蟲"] = {
452787,
},
["[DNT] Bountiful"] = {
452796,
463584,
463585,
463586,
463587,
463588,
463589,
463590,
463591,
463592,
463593,
463594,
466981,
469986,
1226982,
1240040,
},
["催化突變"] = {
452802,
453960,
},
["[DNT] Sparring Shadow Periodic Aura"] = {
452805,
},
["[DNT] Pause Wave Aura"] = {
452807,
},
["[DNT] Creator Pause Ping"] = {
452808,
},
["[DNT] Creator Start Ping"] = {
452809,
},
["移動甲殼"] = {
452812,
452813,
},
["跳向定點"] = {
452811,
},
["[DNT] machine despawn ping"] = {
452814,
},
["腐蝕水珠"] = {
452818,
},
["遠古武器的回憶"] = {
452819,
452859,
453554,
},
["Memory VFX"] = {
452821,
},
["Z2 - World Boss Area Trigger Aura"] = {
452825,
},
["Emptiness of the Void Targeting [DNT]"] = {
452826,
},
["[DNT] DONATE 5 Carrying Ore"] = {
452827,
},
["Emptiness of the Void visual  [DNT]"] = {
452829,
},
["Showoff (Spark/Machine Speaker)>Applaud [DNT]"] = {
452836,
},
["AMP Unit Condition Test Spell [DNT]"] = {
452838,
},
["與山貓交朋友"] = {
452841,
},
["分發傳單"] = {
452849,
1306980,
},
["[DNT]Small Egg Collision"] = {
452854,
452855,
},
["腦袋放空"] = {
452858,
452875,
452877,
},
["Corpse Catcher [DNT]"] = {
452861,
452864,
},
["技工裝置"] = {
452863,
},
["[DNT] Honey Barrel Spawn Conditional Visuals"] = {
452866,
},
["土靈運輸鑽土機"] = {
452944,
452948,
452949,
},
["[DNT] Workshop Area Trigger"] = {
452873,
},
["[DNT] Machine Console Explosion"] = {
452874,
},
["[DNT] World State Script - Public Event - Skardyn Swarm Absorb Increment"] = {
452876,
},
["[DNT] Dead Dragon Visual"] = {
452879,
},
["[DNT] Puppet"] = {
452885,
},
["[DNT] murroch inkeeper movekit replacement"] = {
452889,
},
["[DNT] Puppet Strings"] = {
452892,
452908,
455442,
},
["[DNT] Cosmetic - Nerubian Carriage Reins to Beetle"] = {
452893,
},
["惡魔戰術"] = {
452894,
},
["[DNT] Player Vehicle for Mole"] = {
452899,
},
["Complete Objectives [DNT]"] = {
452901,
1303867,
},
["迅捷詭計"] = {
452902,
},
["[DNT]Bugs Be Upon Ye"] = {
452906,
},
["碾碎噬咬"] = {
452910,
},
["深情"] = {
452911,
452931,
},
["燈火者之護"] = {
452915,
452918,
},
["[DNT] Cosmetic - Purple Web Beam"] = {
452925,
},
["[DNT]Achievement Tracker"] = {
452935,
1246717,
1272859,
},
["三角測量矩陣"] = {
452940,
},
["11.0 Delves - Kobold - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
452942,
},
["11.0 Delves - Kobold - NPCs Interact - Ad on Aura - Roar and Cower (Hufton)"] = {
452950,
},
["[DNT] Boss Golem Cosmetic"] = {
452951,
},
["[DNT] Murroch inkeeper ping"] = {
452952,
},
["Webbing [DNT]"] = {
452964,
},
["[DNT] Ogre Warlock Channel"] = {
452973,
},
["[DNT] AOE Cower"] = {
452974,
452975,
},
["樹根之怒"] = {
452977,
452983,
453031,
453106,
453368,
453415,
},
["[DNT] Corrupted Egg Periodic Aura"] = {
452979,
},
["[DNT] Lisky and Skorthuz walk off (SRO)"] = {
452984,
},
["[DNT]Void Beam Channel"] = {
452991,
},
["召喚阿機米德！"] = {
452995,
},
["[DNT] Web Orb"] = {
452996,
},
["充能魔寵"] = {
452997,
},
["[DNT] Lihtgat Eating"] = {
453006,
},
["Nerubian Swarmer - Carry Spool [DNT]"] = {
453008,
},
["[DNT] Murroch repair dialogue 1"] = {
453011,
},
["[DNT] Energy Reading Override"] = {
453023,
},
["[DNT]  Energy Reading Area Trigger Aura"] = {
453026,
},
["纏縛之怒"] = {
453027,
},
["爆燃痛苦"] = {
453034,
},
["導電追擊"] = {
453041,
},
["清理中…"] = {
453047,
},
["[DNT] Mist Channel"] = {
453058,
},
["[DNT] Summon Cogwalker"] = {
453060,
},
["[DNT] Maintain Cogwalker Summon"] = {
453061,
},
["沾染虛無的猛擊"] = {
453062,
},
["Bandana [DNT]"] = {
453065,
},
["強化痛苦動盪"] = {
453070,
453077,
},
["Knockback + 3 sec stun [DNT]"] = {
453078,
},
["強化暗影箭"] = {
453080,
},
["棄捨"] = {
453083,
},
["排放軟泥"] = {
453084,
},
["Summon Balloon [DNT]"] = {
453089,
453111,
453312,
460186,
460188,
460189,
},
["[DNT] Cosmetic - Ascended Nerubian Eating Leech"] = {
453104,
},
["召喚者之擁"] = {
453105,
},
["[DNT] Puppetmaster Web Beam"] = {
453127,
},
["Kobyss Puzzle (DNT)"] = {
453128,
},
["拋投黏液球"] = {
453129,
453130,
473918,
473921,
473923,
473933,
},
["無獎勵"] = {
453132,
},
["[DNT] Fury of N'Zoth"] = {
453133,
453186,
},
["[DNT] Q03 Draenei Conversation"] = {
453134,
},
["纏絲線軸"] = {
453135,
1232286,
},
["[DNT] Q03 Goblin Conversation"] = {
453136,
},
["[DNT] Q03 Human Conversation"] = {
453137,
},
["[DNT] Q03 Orc Conversation"] = {
453138,
},
["Cancel Puzzle (DNT)"] = {
453139,
462932,
1216663,
},
["[DNT] murroch saurolisk ping area"] = {
453143,
},
["[DNT] Cogwalker Anim Replacement"] = {
453148,
},
["輕絲之網"] = {
453149,
},
["[DNT] Cogwalker Mount Anim Replacement"] = {
453150,
},
["[DNT] Cogwalker Anim Replacement Auras"] = {
453151,
},
["拉風眼鏡"] = {
453155,
},
["狡詐殘忍"] = {
453172,
},
["跳躍防禦點"] = {
453178,
},
["貢獻蠟"] = {
453180,
},
["[DNT]Smokey Soil"] = {
453181,
},
["裂地峭壁"] = {
453187,
453188,
453190,
453192,
},
["Necro Warning (DNT)"] = {
453197,
},
["[DNT] Q04 Beckon Conversation"] = {
453201,
},
["擊碎氣管"] = {
453202,
453203,
453262,
},
["[DNT] Cindering Wounds"] = {
453204,
},
["[DNT] Player Can Move Through Cave Door"] = {
453238,
},
["根部復原"] = {
453242,
453252,
},
["Ride [DNT]"] = {
453256,
459719,
},
["[DNT] Fog Beast Effect"] = {
453269,
},
["特朗格爾孢子炸彈"] = {
453291,
},
["Personal Phase Aura [DNT]"] = {
453276,
},
["阿拉索信差背袋"] = {
453281,
},
["蘇芮基隊長"] = {
453287,
453288,
},
["[DNT] Wicklighter Stand anim change"] = {
453296,
},
["正在啟動回歸協定"] = {
453299,
},
["召喚齒輪行者"] = {
453300,
453301,
},
["Tied Up (DNT)"] = {
453308,
},
["絲線射擊"] = {
453309,
},
["豐收！"] = {
453315,
},
["從城市彈射"] = {
453316,
453351,
453819,
459043,
459044,
},
["蛛網著裝"] = {
453317,
453318,
453349,
453818,
459041,
},
["Nerubian Swarmer - Carry Scroll [DNT]"] = {
453322,
},
["捨棄的戰利品"] = {
453325,
},
["[DNT] Arbauch's Ward Visual"] = {
453347,
},
["Web Visuals Despawn [DNT]"] = {
453361,
},
["Clear Web Cocoon [DNT]"] = {
453363,
},
["Clear Web Visuals [DNT]"] = {
453364,
},
["Web Eject [DNT]"] = {
453365,
},
["成就聆聽者"] = {
453370,
},
["Shut Down Personal Phase [DNT]"] = {
453379,
},
["侵蝕拋光的石板"] = {
453381,
},
["荊棘的回憶"] = {
453386,
453559,
},
["[DNT] Ping Cogwalker - Walkoff"] = {
453389,
},
["根除者印記"] = {
453391,
454666,
},
["[DNT] Tending the Bar"] = {
453397,
},
["狂暴戰鬥的回憶"] = {
453401,
453410,
453552,
},
["[DNT] Final Vanishing Stalker Slain"] = {
453402,
},
["環繞之火"] = {
453405,
},
["環繞之土"] = {
453406,
},
["環繞之水"] = {
453407,
465843,
},
["環繞之風"] = {
453409,
},
["Launch Quest - The Dragon Isles Await [DNT]"] = {
453412,
453519,
465294,
465296,
},
["Finalize Dish [DNT]"] = {
453414,
},
["拔草中…"] = {
453417,
},
["Shut Down set Ping Aura [DNT]"] = {
453421,
},
["Check for Players [DNT]"] = {
453422,
},
["[DNT] Scenario - Send Event - Progress Increment 3"] = {
453423,
},
["感受副作用"] = {
453425,
453427,
},
["惡意連擲"] = {
453428,
},
["暴躁軟泥怪"] = {
453429,
453431,
},
["Nerubian Priest - Hold Scroll [DNT]"] = {
453434,
},
["哥布林寒冰地雷"] = {
453436,
453438,
},
["不穩定的存在"] = {
453439,
},
["[DNT]Dummy Test"] = {
453446,
},
["正義先鋒"] = {
453451,
},
["邊緣情況"] = {
453457,
},
["最近被懲罰過"] = {
453463,
},
["Summon Rook [DNT]"] = {
453470,
},
["Speak to Shipwright [DNT]"] = {
453476,
},
["Remove Cocoon [DNT]"] = {
453479,
},
["[DNT] Summon Mineral Elemental"] = {
453480,
},
["隨風而逝"] = {
453481,
},
["11.0 Delves - Nerubian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
453483,
},
["永續生命的回憶"] = {
453485,
453486,
453557,
},
["假死的回憶"] = {
453555,
},
["車用電話"] = {
453491,
},
["亡靈哨兵"] = {
453494,
},
["[DNT] Questline Complete Send Event"] = {
453500,
},
["Shroom Destroyed (DNT)"] = {
453502,
},
["11.0 Delves - Nerubian - Submerge and Emerge (Hufton)"] = {
453504,
},
["蘇芮基衝擊波"] = {
453507,
453509,
},
["腐朽漩渦"] = {
453511,
453514,
},
["[DNT] Summon Alternative Vignette Stalker"] = {
453515,
},
["[DNT] Start Scenario - Silithus"] = {
453516,
},
["璀璨之弦玩具"] = {
453517,
},
["暗影施法者"] = {
453518,
},
["[DNT] Scenario - Send Event - Mid Boss Kill Credit"] = {
453520,
},
["放血撕裂"] = {
453551,
},
["染上皇家紫"] = {
453558,
},
["染上鶴頂紅"] = {
453561,
},
["染上砒霜綠"] = {
453566,
},
["埃雷魯因契約"] = {
453568,
},
["[PH] Erupting Protection Seal"] = {
453569,
},
["[PH] Arathor Armor Patch"] = {
453570,
},
["[PH] Crystal Gazer's Gauntlets"] = {
453571,
},
["巴雷達爾的祝福"] = {
453572,
466608,
466612,
},
["[PH] Avoiding Grasp"] = {
453574,
},
["[PH] Entangled Claymore"] = {
453576,
},
["[DNT] Get POI Bunnies"] = {
453578,
},
["刮落"] = {
453580,
},
["血腥隨行"] = {
453595,
},
["[DNT] The Black Blood Power Bar Color"] = {
453596,
},
["畫圖！"] = {
453597,
},
["秘法衰弱"] = {
453598,
},
["蒼穹同調"] = {
453600,
453602,
1243307,
},
["Ping Victory (DNT)"] = {
453603,
},
["零食"] = {
453604,
},
["滅絕協定"] = {
453611,
453612,
},
["武僧御風11.0職業套裝4件"] = {
454505,
},
["[DNT] Shortcut 1 Progress"] = {
453661,
},
["喚能師強化11.0職業套裝4件"] = {
456220,
456221,
},
["[DNT] Accepting Donations"] = {
453686,
},
["絕對謀殺"] = {
453687,
453693,
},
["法爾格的凶暴"] = {
453704,
},
["惡魔獵人災虐11.0職業套裝2件"] = {
453711,
},
["惡魔獵人災虐11.0職業套裝4件"] = {
453712,
},
["[DNT] Bombing Run Drake Guard Tracking Aura"] = {
453725,
},
["永燃點火"] = {
453727,
453762,
453764,
453765,
453796,
453797,
453836,
453837,
453838,
453839,
},
["璀璨之歌"] = {
453731,
},
["海藻爆炸"] = {
453745,
453749,
458788,
},
["踢鹽巴"] = {
453739,
},
["空中防禦之球"] = {
453742,
453743,
453750,
453756,
},
["迅芯速燃蠟燭組"] = {
453753,
},
["Kill Credit: Kick Salt"] = {
453775,
},
["[DNT] Nerubian Carry Food Tray 01"] = {
453794,
},
["採集工具"] = {
453812,
463323,
},
["隱匿混沌元件"] = {
453817,
455326,
},
["[DNT] Cruisin' for a Bruisin'"] = {
453815,
453816,
453831,
},
["皇家絲線"] = {
453825,
},
["隱匿混沌冷卻"] = {
453823,
},
["甦醒呼喚"] = {
453840,
453841,
},
["Abort Conversations [DNT]"] = {
453842,
469374,
},
["Periodic Webbing Aura [DNT]"] = {
453853,
},
["山脈之躍"] = {
453854,
453855,
},
["海之清算"] = {
453863,
},
["[DNT] Donating Aura"] = {
453866,
},
["交易審查員"] = {
453873,
},
["反芻靈魂"] = {
453875,
453882,
453892,
453965,
},
["武鬥綠"] = {
453878,
453879,
},
["儲備燼釀"] = {
453877,
453971,
},
["[DNT] Alhainr Flower Aura"] = {
453881,
454604,
},
["Cancel Ribbon Spell Override Aura [DNT]"] = {
453886,
},
["[DNT] Alhainr Ghost Effect"] = {
453890,
},
["通知"] = {
453893,
},
["午夜紫"] = {
453894,
},
["[DNT] REMOVE Donating Aura"] = {
453895,
},
["哈拉尼爾變形"] = {
453896,
456427,
468982,
474041,
},
["孢子之歌"] = {
453897,
453945,
453946,
454417,
454597,
1222734,
1222738,
},
["See Harronir Transformed Phase"] = {
453903,
},
["[DNT] Tornado"] = {
453904,
},
["巨腳一踢"] = {
453906,
},
["魔性殘暴"] = {
453908,
},
["Port to Zandalar [DNT]"] = {
453914,
462349,
},
["Port to Depot [DNT]"] = {
453915,
462345,
},
["星宙注入"] = {
453920,
1234571,
},
["尊貴華服寶箱"] = {
455871,
},
["[DNT] Shortcut 1 Activation"] = {
453928,
},
["冒險者的戰隊綁定戰裝掉落"] = {
453929,
},
["超級明星"] = {
453932,
},
["可購買的復原的寶庫鑰匙"] = {
453933,
467093,
1224304,
},
["特價的復原的寶庫鑰匙"] = {
453934,
467087,
},
["孵化…"] = {
453937,
},
["蛛網禁錮"] = {
453941,
},
["共鳴水晶堆"] = {
453963,
467198,
},
["戰母之嚎"] = {
453967,
},
["血紅憤怒"] = {
453972,
},
["[DNT]Shadow Visual"] = {
453973,
},
["Web Beam - Guard to Prisoners[DNT]"] = {
453974,
},
["Bubble Visual [DNT]"] = {
453975,
},
["召喚D.O.G.G.O."] = {
453977,
},
["D.O.G.G.O."] = {
453978,
453979,
453988,
},
["大量召喚卡多斯"] = {
453980,
},
["[DNT] Alhainr Nature Dissolve"] = {
453982,
},
["[DNT] Stomp Slime"] = {
453991,
},
["[DNT] Despawn Summoned Spores"] = {
453992,
},
["最近服用過"] = {
453996,
},
["阿海納之握"] = {
453998,
},
["想睡的D.O.G.G.O."] = {
454005,
},
["[DNT] Faerin Sheathe"] = {
454018,
},
["[DNT] Nature Dissolve Out + Transform Invis Stalker"] = {
454031,
},
["解鎖特殊任務"] = {
454041,
1240182,
1258416,
1271554,
1277255,
1278022,
1289808,
},
["Barrel Collected [DNT]"] = {
454045,
},
["Tunnel Collapsed [DNT]"] = {
454046,
},
["Generic Ride Aura Seat 1 (DNT)"] = {
454048,
},
["Luch Convo (DNT)"] = {
454054,
},
["澎湃餐點"] = {
454094,
454096,
462660,
1233769,
1233770,
1305159,
},
["澎湃充分進食"] = {
454188,
462180,
462181,
462182,
462183,
462184,
462185,
462186,
462187,
462188,
462189,
462190,
462191,
462192,
462193,
462194,
462195,
462196,
462197,
462198,
462199,
462200,
462201,
462202,
462203,
462204,
462205,
462206,
462207,
462208,
462209,
462210,
1232076,
1232078,
1232080,
1232082,
1233703,
1233704,
1233705,
1233706,
1233707,
1233708,
1233709,
1233710,
1233711,
1233712,
1233713,
1233714,
1233715,
1233716,
1233717,
1233718,
1233719,
1233720,
1233721,
1233722,
1233723,
1233724,
1233725,
1233726,
1233727,
1233728,
1233729,
1233730,
1233731,
1233732,
1233733,
1284641,
1284642,
1284643,
1284644,
1284647,
1284648,
1284649,
1284650,
1285644,
1305150,
1305153,
1305155,
1305157,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Force Choke and Strangle (Hufton)"] = {
454190,
},
["淤泥衝鋒"] = {
454198,
454201,
454205,
454206,
454212,
454213,
454304,
},
["Cosmetic - Frozen Anim Book Read"] = {
454218,
},
["Teach Engineering Schematic (DNT)"] = {
454222,
454223,
454224,
454225,
454226,
454227,
454228,
454229,
454230,
454231,
454232,
454233,
454234,
454235,
454236,
454237,
454238,
454239,
454240,
454241,
454242,
454243,
454244,
454245,
454246,
454247,
454248,
454249,
454250,
454251,
454252,
454253,
454254,
454255,
454256,
454257,
454258,
454259,
454260,
454261,
454262,
454263,
454264,
454265,
454266,
454267,
454268,
454269,
454270,
454271,
454272,
454273,
454274,
454275,
454276,
454277,
454278,
454279,
454280,
454281,
459300,
461726,
},
["魅惑命運"] = {
454286,
},
["[DNT] Cosmetic - Desaturate, Vertex (HCR)"] = {
454302,
},
["[DNT] Force Summoner to Cast Radiant Crystal"] = {
454303,
},
["[DNT] Clear"] = {
454306,
},
["[DNT]Check Aura"] = {
454307,
},
["拿著箱子"] = {
454309,
},
["鉤刺蛛網"] = {
454311,
},
["[DNT] Thunderstorm Allowance"] = {
454313,
},
["Standing on the Tracks [DNT]"] = {
454315,
},
["大貓哨子"] = {
454490,
},
["泥沼陷阱"] = {
454340,
454742,
},
["[PH]Aura >=75"] = {
454346,
},
["[PH]75>Aura >=50"] = {
454347,
},
["[PH]50>Aura >=25"] = {
454348,
},
["聖輝榮耀"] = {
454353,
458359,
462048,
},
["灼熱淤泥"] = {
454374,
},
["強化邪惡狂喜"] = {
454378,
},
["雷霆撞擊"] = {
454383,
454384,
454386,
},
["精緻織者布卷"] = {
454397,
},
["仰加"] = {
454403,
454415,
454420,
454458,
},
["點擊蛛絲幼蟲"] = {
454406,
},
["[DNT] 11.0 Z5 - Cosmetic - 11GFX_Web_BuffChest_State"] = {
454407,
},
["製造手部裝備"] = {
454409,
},
["製造頭部裝備"] = {
454410,
},
["製作腰部裝備"] = {
454413,
},
["製作腕部裝備"] = {
454414,
},
["Grub fear aura [DNT]"] = {
454416,
454418,
},
["賦予命運"] = {
454419,
454421,
},
["斷裂背袋"] = {
454431,
},
["無情行軍"] = {
454432,
},
["死亡到來"] = {
454433,
457333,
457343,
},
["必然結果"] = {
454434,
},
["定義命運"] = {
454435,
},
["成為阿爾加釣手"] = {
454441,
},
["釣魚技能與你"] = {
454442,
},
["靜河鱸"] = {
454443,
},
["[DNT] WTF Storm"] = {
454444,
},
["[DNT] Droghun Cosmetic Cast"] = {
454449,
},
["[DNT] Highlight"] = {
454452,
1297325,
},
["[DNT] Clear the Bar"] = {
454456,
454459,
},
["[DNT] Gather Fuel Complete Credit"] = {
454460,
},
["Complete Event for Linked Quests [DNT]"] = {
454461,
469203,
},
["Flight Master (DNT)"] = {
454470,
},
["飛船：機翼05 - 燈籠機翼"] = {
454473,
},
["飛船：後方02 - 多重排氣管"] = {
454474,
},
["飛船：前方05 - 燈籠"] = {
454475,
},
["飛船：上方03 - 飛艇"] = {
454476,
},
["Skardyn Jump - Rear Chasm 01 [DNT]"] = {
454477,
},
["飛船：船身顏色01 - 棕色"] = {
454478,
},
["Skardyn Jump - Rear Chasm 02 [DNT]"] = {
454479,
},
["十字軍之雨"] = {
454481,
454486,
454487,
},
["[DNT] Wardstone Death"] = {
454482,
},
["與風為伍"] = {
454484,
},
["猛虎打擊"] = {
454485,
},
["暮光香料石斑魚"] = {
454497,
455542,
},
["虎之殘暴"] = {
454502,
454508,
},
["異變碎裂"] = {
454521,
},
["[DNT] Skardyn Kill Counter"] = {
454532,
456837,
},
["Theater Troupe: CANCEL OPT-IN Aura [DNT]"] = {
454538,
},
["Pile of Barrels VFX [DNT]"] = {
454540,
},
["Rubble Spawned [DNT]"] = {
454545,
},
["強化密文"] = {
454547,
},
["強化研磨"] = {
454548,
},
["強化墨水"] = {
454549,
},
["強化合約"] = {
454550,
},
["強化書狀"] = {
454551,
},
["強化梵陀符文"] = {
454552,
},
["業餘演員箱子"] = {
454553,
},
["新手演員箱子"] = {
454554,
},
["專家演員箱子"] = {
454555,
},
["親吻"] = {
454567,
},
["投擲酒杯"] = {
454572,
454573,
},
["投擲掛毯"] = {
454574,
454575,
},
["Waxbeard Charge No Provoke [DNT]"] = {
454581,
},
["小艇飛行"] = {
454582,
},
["[DNT] Choice Complete Credit"] = {
454590,
463432,
},
["吞噬追擊"] = {
454596,
454598,
454599,
},
["搬運油桶"] = {
454601,
},
["Template Aura Fixer"] = {
454603,
},
["Kill Passenger [DNT]"] = {
454607,
},
["[DNT] Dead Shredder Flower Cosmetc"] = {
454608,
454623,
454624,
},
["機械故障"] = {
454614,
454644,
},
["劍刃狂想曲"] = {
454628,
454665,
},
["切換廢料磁鐵"] = {
454631,
},
["Flag Tracking  Quest [DNT]"] = {
454635,
},
["正午"] = {
454637,
},
["噬靈共鳴"] = {
454638,
},
["[DNT] Dead Shredder Flower Cosmetic"] = {
454640,
},
["[DNT] Question 1 Icon Highlight"] = {
454641,
},
["[DNT] Question 2 Icon Highlight"] = {
454642,
},
["[DNT] Question 3 Icon Highlight"] = {
454645,
},
["VFX - Pile of Barrels Explosion [DNT]"] = {
454646,
},
["[DNT] remove highlight auras"] = {
454648,
},
["VFX - Rocks Falling [DNT]"] = {
454651,
},
["Barrel Explosion [DNT]"] = {
454652,
},
["顯示爆炸範圍"] = {
454654,
1232886,
1263829,
},
["[DNT] Alpha 12 Percent"] = {
454655,
},
["[DNT] Alpha 24 Percent"] = {
454656,
},
["[DNT] Alpha 36 Percent"] = {
454657,
},
["[DNT] Alpha 48 Percent"] = {
454658,
},
["[DNT] Alpha 60 Percent"] = {
454659,
},
["[DNT] Alpha 72 Percent"] = {
454660,
},
["[DNT] Alpha 84 Percent"] = {
454661,
},
["[DNT] Alpha 96 Percent"] = {
454662,
},
["[DNT] Summon Alhainr Ghost on Loot"] = {
454672,
},
["Skardyn Jump - Through Camp 02 [DNT]"] = {
454674,
},
["Skardyn Jump - Through Camp 01 [DNT]"] = {
454676,
},
["<DNT> Arrow"] = {
454681,
455475,
},
["教誨"] = {
454689,
},
["Teleport to Ground Floor [DNT]"] = {
454692,
},
["灰燼重生"] = {
454693,
},
["[DNT] Alpha 0 Percent"] = {
454695,
},
["[DNT] Ping Spawngroup"] = {
454696,
1256511,
1290356,
},
["紡織蛛網"] = {
454700,
454722,
454751,
},
["[DNT] Idle Check"] = {
454712,
456978,
457009,
},
["[DNT] Kill Me Ping"] = {
454723,
},
["山貓手持肉塊"] = {
454727,
},
["[DNT] Cosmetic - Nerubian Carry Food Tray 04"] = {
454739,
},
["友好體型"] = {
454740,
},
["分發票券"] = {
454743,
},
["[DNT] Cosmetic - Nerubian Carry Food Cocktails"] = {
454745,
},
["無傷撕咬"] = {
454764,
},
["傳送至文庫（MA）"] = {
454773,
},
["靈魂融合"] = {
454774,
},
["傳送回多恩諾加（MA）"] = {
454775,
},
["[DNT] Cosmetic - Nerubian Mechanic - Suspension Web - Beam - 30' Range"] = {
454777,
},
["[DNT] Hallowfall Crystal Inverse Sound Squisher"] = {
454779,
},
["Powered Up (DNT)"] = {
454781,
1217854,
},
["Stomping Shoes (DNT)"] = {
454784,
},
["閃電護罩"] = {
454792,
},
["Free Lamplighter from Webs [DNT]"] = {
454797,
},
["閃曳烈焰燭臺"] = {
454954,
454961,
},
["[DNT] Alhainr Summon Flowers"] = {
454805,
},
["[DNT] Alhainr Flower Aura - Targeting"] = {
454806,
},
["[DNT] Throw Mole"] = {
454811,
},
["[DNT] Mole Bite Cosmetic"] = {
454812,
},
["Vine Beam [DNT]"] = {
454814,
},
["投機之錘"] = {
454817,
454849,
454850,
454852,
},
["Stone Beam [DNT]"] = {
454819,
},
["[DNT] Mole Rides Player"] = {
454820,
},
["鎮壓之握"] = {
454822,
454824,
},
["兇惡啃咬"] = {
454825,
},
["[DNT] Kick Out Blocker Aura"] = {
454827,
},
["[DNT] Ping Mole Trap"] = {
454828,
},
["[DNT] Mole Trap Area Trigger"] = {
454829,
},
["布朗派克男爵起始能量"] = {
454834,
},
["[DNT] Mole Rider Count"] = {
454836,
},
["空無魔法"] = {
454842,
},
["[DNT] Decrement Mole Count on Creator"] = {
454846,
},
["殘留護罩"] = {
454851,
},
["[DNT] Beekeeper Room Audio Aura"] = {
454853,
},
["Title Card [DNT]"] = {
454855,
},
["[DNT] Cancel Vicious Nibbling"] = {
454856,
},
["生機"] = {
454859,
},
["灼燒光束"] = {
454861,
},
["烈火生機"] = {
454862,
},
["土靈串刺"] = {
454864,
454870,
},
["Create Key [DNT]"] = {
454869,
},
["<DNT> Cancel Arrow 1"] = {
454874,
},
["戰術絲網"] = {
454876,
},
["刺擊雕紋"] = {
454885,
468603,
},
["戰術斬擊"] = {
454888,
},
["舉手"] = {
454895,
454896,
454898,
},
["特斯拉高塔"] = {
454899,
},
["碎裂之怒"] = {
454902,
454903,
454904,
454906,
},
["攜帶特斯拉線圈"] = {
454908,
},
["佈署特斯拉線圈"] = {
454909,
},
["[DNT] Mole Nibble Effect"] = {
454913,
},
["[DNT] Remove Items 01"] = {
454914,
},
["[DNT] Remove Items 02"] = {
454915,
},
["[DNT] Remove Items 03"] = {
454916,
},
["[DNT] Low Harmony"] = {
454918,
},
["猛虎之力"] = {
454943,
},
["絲網破壞蟲的紡車"] = {
454956,
},
["串刺血肉"] = {
454951,
},
["Kill Credit: Tap List [DNT]"] = {
454952,
},
["震動 - 聲音"] = {
454955,
},
["打倒獵物"] = {
454957,
},
["Spawn Shadow Reward [DNT]"] = {
454958,
454959,
},
["Rumble - Sound + Visual"] = {
454960,
},
["和諧音符"] = {
454963,
454966,
458031,
458063,
458064,
},
["強效和諧音符"] = {
454964,
454971,
},
["土靈獨角戲"] = {
454967,
},
["舞台中央"] = {
454968,
},
["僧院的記憶"] = {
454969,
454970,
},
["[DNT] Lightspark Report Choice"] = {
454972,
},
["Spoken to (DNT)"] = {
454973,
},
["Mushroom (DNT)"] = {
454974,
},
["暗影生機"] = {
454975,
},
["自然生機"] = {
454976,
},
["冰霜生機"] = {
454977,
},
["聖光生機"] = {
454978,
},
["秘法生機"] = {
454979,
},
["力量生機"] = {
454980,
},
["馬戲團的生機"] = {
454982,
},
["秘法之境"] = {
454983,
},
["Summon Derill [DNT]"] = {
454984,
},
["Maintain Summon: Derill [DNT]"] = {
454985,
},
["[DNT] 11.0 Z1 - Giant Robot - Scorching Beam - 1 (RPS)"] = {
454992,
},
["[DNT] Surge Forward Hint"] = {
454993,
},
["[DNT] Whirling Surge Hint"] = {
454996,
},
["守護者的堅毅"] = {
455011,
},
["<DNT> Marker"] = {
455014,
},
["[DNT] Scorching Beam Aura"] = {
455015,
},
["邪惡俯衝"] = {
455016,
455027,
463272,
463274,
1309655,
1309701,
1309704,
},
["根據標籤取消光環"] = {
455017,
},
["[DNT] Force Cast Auras"] = {
455018,
},
["魔獸世界週年慶"] = {
455020,
},
["[DNT] Q03a/b/c - Quest Accept Conversation"] = {
455024,
},
["誘捕之網"] = {
455026,
455032,
},
["光之黑暗"] = {
455033,
},
["召喚刺刺"] = {
455035,
455036,
},
["召喚阿毛"] = {
455037,
455038,
},
["召喚阿耀"] = {
455039,
455040,
},
["召喚古斯塔弗"] = {
455041,
455042,
},
["破曉出擊"] = {
455043,
},
["拾取旗幟"] = {
455045,
},
["Eat Grub Achievement Aura [DNT]"] = {
455063,
},
["滔滔不絕"] = {
455065,
},
["Ping Caterpillar [DNT]"] = {
455067,
},
["森林之力"] = {
455070,
},
["急速注射"] = {
455072,
},
["被孢子寄生"] = {
455073,
},
["Festerbloom Call [DNT]"] = {
455074,
},
["Free Pets [DNT]"] = {
455076,
},
["聖甲蟲領主的恆心"] = {
455080,
},
["玄牛精兵"] = {
455079,
},
["高度戒備"] = {
455081,
},
["[DNT] Fog collector canceled warning"] = {
455082,
},
["碎殼甲蟲充能"] = {
455083,
},
["Portal NPC appearance - BC"] = {
455087,
455106,
},
["[DNT] Golf Ball + Arrows"] = {
455095,
},
["光之輝環"] = {
455100,
},
["Portal NPC appearance - DF"] = {
455103,
},
["Portal NPC appearance - WoD"] = {
455105,
},
["能量微粒"] = {
455107,
},
["[DNT] Goblin Mole Cosmetic"] = {
455109,
},
["Portal NPC appearance - MoP"] = {
455112,
},
["Portal NPC appearance - Legion"] = {
455113,
},
["Portal NPC appearance - BFA"] = {
455114,
},
["Portal NPC appearance - SL"] = {
455115,
},
["[DNT] Goblin Summon Mole Passenger"] = {
455118,
},
["永凍長矛"] = {
460590,
},
["兇惡魔導師"] = {
455135,
},
["[DNT]Truffle Scented"] = {
455142,
},
["[DNT] Collect Page"] = {
455145,
},
["領養石心大岩羊"] = {
455146,
},
["重新啟動控制臺"] = {
455149,
},
["(DNT) Puzzle Solved, Credit"] = {
455150,
},
["兇惡啃噬"] = {
455153,
},
["[DNT]Energize Purple"] = {
455154,
},
["呼叫子嗣"] = {
455158,
455164,
},
["夜晚薄霧"] = {
455159,
},
["[DNT] Page Visual"] = {
455160,
},
["[DNT]Energize"] = {
455161,
460175,
1216506,
1216984,
1263535,
1283128,
},
["[DNT] EPE RTC"] = {
455165,
},
["幽界嚮導"] = {
455171,
455172,
},
["[DNT]Energize Start"] = {
455173,
460179,
1216507,
1216983,
},
["殲滅彈幕"] = {
455188,
455196,
},
["[DNT] Necropolis Visuals"] = {
455189,
456857,
},
["死亡之芽"] = {
455190,
455192,
455230,
455231,
},
["[DNT] Thick Fog Aura"] = {
455193,
},
["Look At Me! (DNT)"] = {
455194,
},
["心靈之啜"] = {
455197,
455283,
},
["[DNT] Antifogmatic Override Aura"] = {
455200,
},
["礦坑碾碎"] = {
455202,
455203,
},
["注意跟隨"] = {
455205,
},
["擊落猛衝"] = {
455207,
},
["Poison Trap (DNT)"] = {
455210,
},
["餵食點心"] = {
455215,
},
["[DNT] Tidal Guardian Lightning Cosmetic"] = {
455224,
},
["[DNT] Suspicious Rock Rumble"] = {
455240,
},
["Dragonblight - Lumber - Scenario Aura [DNT]"] = {
455243,
},
["模組速度500%"] = {
455244,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Dyed Silk Spool - Random Color"] = {
455246,
},
["搬運異常輕盈的木材"] = {
455247,
},
["木材揮擊"] = {
455248,
},
["[DNT] Big Arrows"] = {
455254,
},
["斯鐸海姆"] = {
455257,
},
["維爾薩拉"] = {
455258,
},
["提拉加德海灣"] = {
455259,
472122,
},
["孢子之原"] = {
455260,
455278,
455298,
},
["佐司瓦"] = {
455261,
1262217,
},
["斯陀頌恩谷地"] = {
455262,
},
["瑞文崔斯"] = {
455264,
},
["亞登曠野"] = {
455265,
},
["澤瑞斯莫提斯"] = {
455266,
},
["[DNT] Cask-cruncher Landing Knockback"] = {
455270,
},
["雍亞拉平原"] = {
455271,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Spool04"] = {
455276,
},
["[DNT] Spook Eagles - Ping Spell"] = {
455280,
},
["[DNT] Cask-cruncher Leap"] = {
455282,
},
["[DNT] High Jump"] = {
455285,
455286,
1217543,
},
["甜美日蝕"] = {
455290,
455297,
455541,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Crate 02"] = {
455292,
},
["造成的總治療量"] = {
455294,
},
["儲放…"] = {
455295,
455303,
},
["造成的總傷害量"] = {
455296,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn06"] = {
455299,
},
["[DNT]Remove Potion Overrides"] = {
455300,
},
["個人對伊卡路斯造成的治療量"] = {
455306,
},
["[DNT] Cogwalker Projection pt 2"] = {
455309,
},
["[DNT] Q01 - Abandon Cover Spell"] = {
455311,
},
["個人對伊卡路斯造成的傷害"] = {
455312,
},
["恢復之毒"] = {
455313,
},
["[DNT] Cogwalker Projection pt 1"] = {
455319,
},
["直到取消超猛持續性傷害"] = {
455320,
},
["木材出擊"] = {
455321,
},
["自我瞬殺"] = {
455323,
1253906,
1255709,
},
["[DNT] Q03a/b - Accept Spell"] = {
455324,
},
["暗莖燉肉"] = {
455325,
455331,
},
["發現的混沌礦坑"] = {
455327,
},
["探究者的決心"] = {
455329,
1249691,
},
["銀溪詛咒"] = {
455330,
},
["一穿而過！"] = {
455333,
},
["跳跳！"] = {
455336,
455342,
455343,
},
["偷竊：冒泡蠟"] = {
455337,
},
["Interact 2 [DNT]"] = {
455341,
},
["對伊卡路斯造成的總治療量"] = {
455347,
},
["對伊卡路斯造成的總傷害量"] = {
455348,
},
["Interact 1 [DNT]"] = {
455349,
},
["召喚難捉的刃嘴鐵皮蟲"] = {
455353,
},
["[DNT] Holding Bell"] = {
455356,
},
["倪克斯之影"] = {
455361,
455364,
},
["女王的宣言"] = {
455363,
},
["[DNT] Time Extra Action"] = {
455379,
455381,
455382,
},
["扣鏈拳"] = {
455380,
},
["厄運邀約"] = {
455386,
},
["共生"] = {
455534,
455535,
},
["腐惡感染"] = {
455396,
},
["膿瘡鐮刀"] = {
455397,
458123,
459238,
1235165,
},
["[DNT] Generic - RP - General Trigger: 32 - Area Trigger (ELM)"] = {
455405,
},
["11.0 Delves - Evolved Nerubian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
455407,
},
["土靈旗幟"] = {
455409,
},
["Blocker Aura 2 [DNT]"] = {
455410,
},
["Blocker Aura 1 [DNT]"] = {
455411,
1243377,
},
["Crystal Visual"] = {
455412,
},
["萎縮降格"] = {
455598,
},
["[DNT] Tadpole Freed Counter"] = {
455418,
},
["療癒…"] = {
455421,
},
["[DNT] Test Mana-Tombs"] = {
455423,
},
["召喚蝌蚪"] = {
455425,
},
["屏障擴散"] = {
455428,
},
["魚叉打擊"] = {
455430,
},
["蠟燭知己"] = {
455445,
455448,
455453,
},
["不穩定的動力機甲核心"] = {
455441,
455454,
455455,
455456,
},
["沙圖格印記"] = {
455449,
},
["法爾格印記"] = {
455450,
},
["致命守護"] = {
455461,
455466,
},
["吸取聖光"] = {
455468,
},
["[DNT] Pause Anim"] = {
455473,
455492,
},
["<DNT> Cancel Arrow 2"] = {
455477,
},
["<DNT> Cancel All Arrows"] = {
455478,
460837,
1233032,
},
["壓制之力"] = {
455483,
},
["致命痛擊"] = {
455485,
},
["幽影斬擊"] = {
455489,
},
["極度飢渴"] = {
455495,
},
["Delay Credit Trigger [DNT]"] = {
455497,
455498,
},
["軍事高手"] = {
455499,
},
["殘暴追擊"] = {
455501,
},
["[DNT] Summon Wasp"] = {
455505,
},
["Dummy Ping Gossip [DNT]"] = {
455510,
},
["寂滅死靈聖物"] = {
455511,
455512,
455514,
455516,
456699,
458279,
459092,
459093,
459094,
459095,
459096,
459097,
459098,
459099,
459100,
459101,
459102,
459103,
459104,
459105,
459106,
},
["織晨"] = {
455521,
455522,
457627,
},
["織暮"] = {
455523,
457628,
457630,
457655,
},
["晨織"] = {
455526,
455527,
},
["暮織"] = {
455529,
455530,
},
["[DNT] Test Underbog"] = {
455540,
},
["綻放的喜悅"] = {
455544,
},
["[DNT] Shurrai Weapon"] = {
455547,
},
["[DNT] Shredder Launch"] = {
455550,
},
["[DNT] Ride Shredder"] = {
455556,
},
["[DNT] Ride Shredder - Aura"] = {
455557,
},
["風之柱"] = {
455558,
},
["極易爆"] = {
455559,
455562,
455565,
455567,
470033,
},
["地怒"] = {
455564,
},
["魔性奉獻"] = {
455569,
},
["馴犬者的險招"] = {
455572,
455611,
},
["鮮血祈願"] = {
455576,
},
["[DNT] Catch a Ride - Ping Prospera"] = {
455582,
},
["末日永恆"] = {
455585,
},
["阿海納的頭顱"] = {
455591,
},
["時光佚失聖物"] = {
455597,
456659,
459067,
459068,
459071,
459072,
459075,
459076,
},
["[DNT] Scenario: Codex of Chromie Queue"] = {
455600,
},
["澤克維爾的遺血"] = {
455601,
456682,
456684,
456685,
456686,
459134,
459135,
459136,
459137,
459138,
459140,
459141,
459142,
459143,
459144,
459146,
459147,
459148,
459149,
459150,
},
["感知聖物"] = {
455602,
456708,
459108,
459109,
459112,
459113,
459116,
459117,
},
["鼴鼠人的援助"] = {
455606,
455612,
1242351,
1242354,
},
["[DNT] Shurrai Energy"] = {
455608,
},
["機軸襲擊"] = {
455613,
455644,
},
["Call Niffen (DNT)"] = {
455614,
},
["[DNT] Cosmetic - 11GFX Web Root State - Base"] = {
455616,
},
["基澤‧巨電"] = {
455618,
},
["[DNT] Triangulating VFX Small"] = {
455623,
},
["[DNT] Q01ab Accept Event"] = {
455624,
},
["[DNT] Triangulating VFX Large"] = {
455625,
},
["Show Cinderhoney [DNT]"] = {
455627,
},
["[DNT] Q06ab Accept Conversation"] = {
455628,
},
["[DNT] Q07ab Accept Conversation"] = {
455629,
},
["狂暴之風"] = {
455631,
},
["[DNT] Summon Triangulation Matrix"] = {
455633,
},
["[DNT] Triangulation Enemies Ping"] = {
455637,
},
["[DNT] Triangulation Enemies Aura"] = {
455638,
},
["溺水者罩氅"] = {
455639,
455642,
},
["[DNT] Widget Controller"] = {
455645,
},
["不受打擾、充滿水氣"] = {
455646,
},
["強力軍團打擊"] = {
455647,
},
["搭上失竊的小艇"] = {
455648,
455652,
},
["[DNT] Clean Up Q80566"] = {
455658,
},
["搭乘失竊的小艇"] = {
455659,
},
["歷史搜尋器"] = {
455665,
},
["[DNT] Cogwalker Close to Rubble Ping"] = {
455668,
},
["[DNT] Force Summoner to Ping Energy Reading Bunny"] = {
455672,
},
["[DNT] Ping Energy Reading Bunny + Cogwalker"] = {
455673,
},
["Scaling Skill Test (DNT)"] = {
455675,
},
["地底襲擊"] = {
455676,
455682,
},
["古董"] = {
455680,
456522,
456525,
},
["直覺"] = {
455681,
455683,
1223797,
1223798,
1223799,
},
["[DNT] Name Override: Dormant Golem"] = {
455685,
},
["Grant Kill Credit: History found (any) [DNT]"] = {
455687,
},
["Prof Gear Skill Bonus (DNT)"] = {
455704,
455705,
455717,
455755,
455758,
455761,
455765,
455774,
455777,
455788,
455790,
},
["Voidfield (DNT)"] = {
455792,
1218001,
},
["掩蔽黑暗"] = {
455793,
},
["絲綢宮廷的低語"] = {
455794,
455796,
455798,
455807,
455811,
},
["[DNT] Void Dissolve + Transform Invis Stalker"] = {
455795,
},
["塞納留斯的力量"] = {
455797,
455801,
},
["呼喚裂隙"] = {
455809,
},
["打爛捲心菜"] = {
455812,
},
["Hold Bag [DNT]"] = {
455813,
1219444,
1253291,
},
["收割捲心菜"] = {
455815,
},
["優秀寶藏"] = {
455820,
455840,
},
["精良寶藏"] = {
455826,
},
["史詩寶藏"] = {
455827,
},
["阿爾加織絲釣線"] = {
455830,
455832,
456706,
},
["Give Severed Threads Rep [DNT]"] = {
455833,
},
["[DNT]Summon Neurbians"] = {
455834,
},
["Give Assembly of the Deeps Rep [DNT]"] = {
455835,
},
["Give Council of Dornogal Rep [DNT]"] = {
455836,
},
["Give Hallowfall Arathi Rep [DNT]"] = {
455837,
},
["[DNT]Unnamed Beetle Summon"] = {
455844,
},
["與鹿殼蟲挖掘松露"] = {
455845,
},
["偏執印記"] = {
455849,
},
["憤怒印記"] = {
455850,
},
["不穩定結構體"] = {
455854,
455856,
},
["迷你形態"] = {
455874,
},
["找到寶箱"] = {
455882,
455982,
456056,
456063,
456066,
456071,
456075,
456080,
456085,
456093,
456096,
456099,
456104,
463929,
463933,
},
["[DNT] Weave-Rat Control - Resume Ping"] = {
455886,
},
["電流風暴召喚者"] = {
455888,
},
["[DNT] Weave-Rat Control - Area Trigger"] = {
455889,
463996,
},
["[DNT] Weave-Rat Control - Summon"] = {
455890,
456055,
456062,
456065,
456070,
456074,
456079,
456084,
456092,
456095,
456098,
456103,
463993,
464012,
464013,
464014,
464015,
464016,
464018,
464019,
464020,
464021,
464022,
464023,
},
["印記檢查器"] = {
455897,
455898,
},
["內臟戳擊"] = {
455901,
1283406,
},
["滲洩黏糊"] = {
455904,
},
["電流風暴打擊"] = {
455910,
},
["[DNT] Weave-Rat Control - Stop Ping"] = {
455911,
},
["凝結黏糊"] = {
455914,
},
["[DNT] Weave-Rat Control - Summon Object"] = {
455919,
456054,
456060,
456064,
456067,
456073,
456077,
456082,
456090,
456094,
456097,
456102,
},
["精準穿刺"] = {
455923,
455925,
455926,
455930,
},
["返回巢穴"] = {
455927,
455929,
459289,
},
["指揮官的甲殼"] = {
455939,
456119,
},
["[DNT] Steam Aura"] = {
455942,
},
["修補"] = {
455944,
469296,
1289298,
},
["絕對平靜"] = {
455945,
456499,
},
["[DNT] Patching SFX Aura"] = {
455947,
},
["[DNT] Patching SFX Periodic"] = {
455948,
},
["一瓶侵略費洛蒙"] = {
455949,
},
["被偷的裂光彈"] = {
455957,
455958,
},
["[DNT] Test Blood Furnace"] = {
455963,
},
["[DNT] Boss Cave Area Aura"] = {
455968,
},
["破碎石頭"] = {
455971,
},
["[DNT] Danagh Holding Mem Gem"] = {
455973,
},
["[DNT] Console Sparks"] = {
455980,
1221056,
},
["修復控制臺"] = {
455981,
456001,
456002,
456004,
456005,
456006,
},
["裂片之雨"] = {
455984,
455985,
455986,
},
["[DNT] Ping Chive: Dig Spot A"] = {
455988,
},
["時光禁錮"] = {
455995,
},
["阿努巴拉許起始能量"] = {
455997,
},
["[DNT] Q05a+b Complete Ping"] = {
456000,
},
["[DNT] Smoke and Sparks on Console"] = {
456007,
456029,
456030,
456031,
456032,
456033,
},
["修復可能性投射器"] = {
456017,
},
["翱翔天際 - 開始"] = {
456020,
},
["[DNT] summon Chive"] = {
456022,
},
["[DNT] maintain summon Chive"] = {
456023,
},
["大賽突進者"] = {
456024,
},
["[DNT] Set Pact Levels, All"] = {
456025,
},
["[DNT] Weave-Rat Control - Aura Cancel"] = {
456026,
},
["火箭靴"] = {
457424,
},
["釣魚戰利品"] = {
456034,
},
["急速安全滑翔翼"] = {
456035,
},
["急速增壓包"] = {
456036,
456041,
},
["澤克維爾的影響"] = {
456037,
464346,
},
["急速俯衝"] = {
456039,
456040,
},
["翱翔天際 - 舒適高飛"] = {
456042,
},
["翱翔天際 - 超越無限"] = {
456043,
},
["[DNT] Test The Botanica"] = {
456050,
},
["解鎖拉克-亞緒鹿殼蟲世界任務"] = {
456051,
},
["[DNT] Spawn Reverse Cast"] = {
456059,
},
["[DNT] Summoner Cosmetic Channel"] = {
456061,
},
["投放香料"] = {
456129,
},
["Remove Electrifying [DNT]"] = {
456134,
},
["火山湧潮"] = {
456142,
},
["什麼是阿爾加織絲釣線？"] = {
456150,
},
["釣魚日誌 - 學習 - 什麼是阿爾加織絲釣線？"] = {
456151,
},
["追尋者絲線"] = {
456152,
},
["釣魚日誌 - 學習 - 追尋者絲線"] = {
456153,
},
["釣手絲線"] = {
456154,
},
["釣魚日誌 - 學習 - 釣手絲線"] = {
456155,
},
["[DNT] Summon History Holder"] = {
456160,
},
["傳送一半"] = {
456163,
},
["[DNT] History attachment: brick"] = {
456165,
},
["Local - Routine Maintenance - Feign Death (Sitting) [DNT]"] = {
456166,
},
["[DNT] poof"] = {
456167,
},
["[DNT] Arbauch Holo Effect"] = {
456168,
},
["掃描異象"] = {
456173,
},
["[DNT]Grim Batol Death Plane Teleport"] = {
456175,
456196,
},
["失序傳送"] = {
456176,
},
["[DNT] history de-summon ping"] = {
456178,
},
["米雷達爾釣魚大賽"] = {
456180,
},
["釣魚日誌 - 學習 - 米雷達爾釣魚大賽"] = {
456181,
},
["推戰利品 + 完成任務"] = {
456185,
},
["[DNT] Golem Holding Memory Gem"] = {
456191,
},
["Vaelisia Ping (DNT)"] = {
456192,
},
["[DNT] Generic - Knockback (Points: 50, Horizontal Speed: 150) with Knockdown Visual"] = {
456199,
},
["多恩島"] = {
456200,
456588,
459835,
},
["鳴響深淵"] = {
456201,
456589,
459814,
},
["聖落之地"] = {
456202,
456590,
},
["阿茲-卡罕特"] = {
456203,
456591,
},
["雙重蠍鉗"] = {
456211,
},
["[DNT] Arbauch Cogwalker Interact"] = {
456217,
},
["[DNT]Very Hungry Ploughworm"] = {
456218,
},
["啟動重組轉化原"] = {
456225,
},
["一般防禦被動 - 皮甲"] = {
456226,
},
["一般防禦被動 - 鎖甲"] = {
456227,
},
["攀爬計數器"] = {
456234,
},
["叮咬狂亂"] = {
456235,
456245,
},
["極凍空間"] = {
456237,
456370,
},
["[DNT] kobold rummaging visual"] = {
456239,
},
["漫長冬季"] = {
456240,
},
["受擾"] = {
456247,
1216627,
},
["Despawn Clones, Cancel Conversations, Update Phases"] = {
456248,
},
["傳送器意外"] = {
456251,
456260,
},
["利爪碎擊"] = {
456257,
456258,
},
["螢火蟲信標"] = {
456259,
462638,
462639,
},
["[DNT] Final Sting"] = {
456264,
},
["斷魂痛擊"] = {
456265,
},
["攀爬成功"] = {
456266,
},
["快點、快點！"] = {
456267,
},
["攀爬檢查器"] = {
456268,
},
["誘發猛咬"] = {
456270,
},
["英雄斬擊"] = {
456284,
},
["完成決鬥劇目"] = {
456285,
},
["完成奧德賽劇目"] = {
456287,
},
["完成喜劇劇目"] = {
456288,
},
["完成通俗劇劇目"] = {
456289,
},
["完成悲劇劇目"] = {
456290,
},
["監督者箭雨"] = {
456292,
},
["超載纏網礦石礦床"] = {
456294,
},
["召喚紡錘蜘蛛"] = {
456296,
},
["[DNT] Summon Superfan"] = {
456299,
},
["[DNT] Speed - Spawn Spell"] = {
456300,
},
["[DNT] Superfan Waiting"] = {
456304,
},
["[DNT]Despawn Ping"] = {
456305,
},
["紡錘蜘蛛"] = {
456307,
},
["「歷史探測器」"] = {
456313,
},
["[DNT] History Finder override aura"] = {
456314,
},
["[DNT] Evil Goat Trigger Aura"] = {
456318,
},
["凝蠟"] = {
456331,
},
["[DNT] Say Chive found something"] = {
456334,
},
["[DNT] It's a...."] = {
456335,
},
["[DNT] Rock!"] = {
456336,
},
["[DNT] Debuff Kill Credit"] = {
456345,
},
["Delve Seaon Credit (DNT)"] = {
456353,
},
["[DNT] Achievement Credit: Wave 10"] = {
456354,
},
["[DNT] Q06b Kill Credit"] = {
456355,
},
["Cancel Scene (DNT)"] = {
456365,
467581,
},
["製造蠟團"] = {
456367,
},
["標準化"] = {
456390,
456392,
},
["[DNT] Cave Aura"] = {
456391,
},
["謹慎的釣手"] = {
456407,
},
["[DNT] Ping Chive: Dig Spot B"] = {
456415,
},
["[DNT] Ping Chive: Dig Spot C"] = {
456416,
},
["[DNT] Ping Chive: Dig Spot D"] = {
456417,
},
["[DNT] Ping Chive: Dig Spot E"] = {
456418,
},
["[DNT] Ping Chive: Dig Spot F"] = {
456419,
},
["粉碎橫掃"] = {
458295,
464442,
},
["遠古困境"] = {
456421,
456422,
456423,
},
["[DNT] Titan Aura"] = {
456424,
},
["卡罕提膽汁的汙瓶"] = {
456442,
},
["[DNT] Old shell!"] = {
456432,
},
["[DNT] Clay pot!"] = {
456433,
},
["[DNT] Bit of wood!"] = {
456434,
},
["[DNT] Land mine!"] = {
456435,
},
["[DNT] Ping Fuel Bunny 01 for Credit"] = {
456436,
},
["[DNT] Rope?"] = {
456437,
},
["[DNT] Ping Fuel Bunny 02 for Credit"] = {
456439,
},
["[DNT] Ping Fuel Bunny 03 for Credit"] = {
456440,
},
["拔蠟"] = {
456441,
},
["汙瓶的膽汁"] = {
456444,
},
["RedBerry Credit [DNT]"] = {
456446,
},
["[DNT] History attachment: shells"] = {
456448,
},
["秘法護罩"] = {
456450,
1304372,
},
["[DNT] History attachment: clay pot"] = {
456454,
},
["[DNT] History attachment: wood"] = {
456455,
},
["[DNT] History attachment: land mine"] = {
456456,
},
["[DNT] History attachment: rope"] = {
456457,
},
["離開區域警告"] = {
456460,
},
["柑橘提味"] = {
456464,
},
["Nicky Wave Start Ping [DNT]"] = {
456465,
},
["推車耗損"] = {
456466,
},
["Channel (DNT)"] = {
456467,
456500,
456527,
456528,
462900,
},
["鐵擊 - 生成光環"] = {
456469,
},
["[DNT] Clive tosses landmine"] = {
456475,
},
["霜火精華"] = {
456476,
456534,
},
["[DNT] Cosmetic - Fire Wings"] = {
456490,
},
["Elemental (DNT)"] = {
456495,
},
["蠻橫之力塑像"] = {
456497,
456498,
456517,
456520,
457967,
458460,
458461,
458462,
458463,
458464,
458465,
458466,
458467,
458468,
458469,
458470,
458471,
458472,
458473,
458474,
459528,
},
["[DNT] delayed kill credit: history found"] = {
456507,
},
["[DNT] Cosmetic - Body All Blue"] = {
456508,
},
["[DNT] Ping Chive: Dig Spot MONSTER"] = {
456510,
},
["KC：召喚邪惡分身援軍"] = {
456512,
},
["易碎牢獄"] = {
456518,
},
["戰鬥珍品"] = {
456542,
},
["通用珍品"] = {
456543,
},
["美味口袋餡餅"] = {
456573,
},
["緩速！"] = {
456593,
},
["被緩速"] = {
456594,
},
["收集黯淡寶石"] = {
456597,
},
["[DNT] Enemy Wave Alive Aura"] = {
456599,
},
["[DNT] Enemy Wave Alive Area Trigger"] = {
456600,
},
["[DNT] Question"] = {
456602,
},
["Grant Kill Credit: Gem treated [DNT]"] = {
456603,
},
["[DNT] Gem treatment override aura"] = {
456604,
},
["加熱處理"] = {
456605,
},
["連結迴路"] = {
456606,
456607,
},
["[DNT] gem summon"] = {
456608,
},
["熱處理寶石"] = {
456610,
},
["為了安蘇芮克女王排隊"] = {
456613,
},
["[DNT] Gem Jump"] = {
456616,
},
["Winner Announcement [DNT]"] = {
456618,
},
["[DNT] Fouled Coolant Spawn"] = {
456621,
},
["[DNT] Memory Leak Spawn"] = {
456622,
},
["放置矩陣"] = {
456624,
456631,
456633,
},
["騎乘打擊者"] = {
456625,
460112,
},
["大量子彈"] = {
456630,
456634,
456689,
},
["[DNT] Ping Gem: Aura expired"] = {
456628,
},
["不准進入！"] = {
456632,
456650,
},
["[DNT] Cosmetic - Submerge Emerge (Cave Borer)"] = {
456644,
},
["[DNT] Lava Summon"] = {
456645,
},
["小型"] = {
456651,
459049,
459053,
459058,
472184,
},
["一袋實用物品"] = {
456660,
},
["[DNT] Root Mount"] = {
456661,
},
["引導泡泡"] = {
456667,
},
["[DNT] Rallying Cry"] = {
456669,
},
["[DNT] Serrated Axe"] = {
456670,
},
["[DNT] Test Magisters' Terrace"] = {
456674,
},
["[DNT] Flag Intro Quests"] = {
456687,
},
["染血祝福"] = {
456688,
459133,
459139,
459145,
},
["[DNT] Gem pickup summon"] = {
456693,
},
["黑曜踐踏"] = {
456696,
456697,
456701,
},
["高漲之怒"] = {
456700,
},
["[DNT] Codex Appearance"] = {
456705,
},
["狂怒猛擊"] = {
456714,
},
["相位之行"] = {
456717,
},
["[DNT] Fire the Missiles"] = {
456724,
463317,
},
["友誼之力！"] = {
456726,
456923,
456924,
456925,
456926,
456928,
},
["絆倒！"] = {
456727,
},
["戰爭獵犬！"] = {
456731,
456732,
},
["[DNT] \"Here's the Plan\" - Faerin's Shield Worn by Invisible Stalker"] = {
456733,
},
["[DNT] Taxi Nodes Unlock"] = {
456738,
},
["[DNT] Achievement Credit: Wave 20"] = {
456741,
},
["[DNT] Achievement Credit: Wave 30"] = {
456742,
},
["[DNT] Achievement Credit: Wave 40"] = {
456743,
},
["[DNT] Achievement Credit: Wave 50"] = {
456744,
},
["Looted [DNT]"] = {
456749,
},
["回歸烈焰"] = {
456750,
},
["戰鬥咆哮！"] = {
456755,
},
["攫握內臟"] = {
456757,
},
["沖天之怒"] = {
456759,
},
["[DNT] Zone Selected"] = {
456761,
},
["圖騰之怒！"] = {
456763,
},
["暮光之風"] = {
456765,
456769,
},
["[DNT] Zone 1 Selected"] = {
456768,
},
["攜帶法林的盾牌"] = {
456771,
},
["[DNT] Zone 2 Selected"] = {
456774,
},
["[DNT] Zone 3 Selected"] = {
456775,
},
["[DNT] Zone 5 Selected"] = {
456776,
},
["聖光險棋當地劇情版本"] = {
456785,
},
["[DNT] Flag Intro + TP to Dornogal"] = {
456787,
},
["[DNT] Cosmetic Channel - Chromie Channels at Codex"] = {
456802,
},
["爍光蛾採集者"] = {
456805,
},
["火箭飛躍包"] = {
456807,
456809,
},
["圖騰之力！"] = {
456808,
},
["E.D.N.A起始能量"] = {
456814,
},
["震拳連打"] = {
456817,
},
["[DNT] Conversation: Codex Unstable"] = {
456819,
},
["Waxbeard RP Intro [DNT]"] = {
456822,
},
["歐薇娜之翼"] = {
456824,
456922,
460596,
460598,
461167,
},
["[DNT] Conversation: Codex Break Knockback"] = {
456825,
},
["Paint the Town [DNT]"] = {
456826,
},
["[DNT] Conversation: Cancel Chromie Cast at Codex"] = {
456827,
},
["[DNT] Conversation: Cancel Codex Unstable Cosmetic"] = {
456828,
},
["[DNT] TP to Dornogal Delver's Headquarters"] = {
456832,
},
["泡泡治療！"] = {
456833,
},
["為小鎮染色"] = {
456834,
},
["[DNT] Glimmer Moth Despawn"] = {
456846,
},
["巨集飛彈大屠殺"] = {
456856,
456935,
456944,
457138,
457141,
},
["[DNT] Hannan's Scythe"] = {
456860,
},
["落地蛛網"] = {
456867,
},
["艾澤拉斯之痛"] = {
456872,
456887,
460807,
},
["Hidden Fear Aura [DNT]"] = {
456876,
},
["2投機之錘"] = {
456878,
},
["嗯呣咯！"] = {
456883,
1257926,
},
["皇家絲翼"] = {
456885,
},
["[DNT]Ping Swarms"] = {
456886,
},
["次元轉移"] = {
456894,
},
["鍛造釘錘"] = {
456901,
},
["鍛造劍"] = {
456904,
},
["頭錘掃擊"] = {
456905,
1218051,
},
["Necklace Visual [DNT]"] = {
456906,
},
["[DNT] Q07b Kill Credits"] = {
456908,
},
["摧毀狗頭人坑道"] = {
456909,
457047,
},
["Kalec Anim [DNT]"] = {
456911,
},
["被潑濺"] = {
456912,
},
["[DNT] Clean Up Q82143"] = {
456914,
},
["[DNT] Q80566 On Accept"] = {
456915,
},
["[DNT] Sparkles and Glow (SRO)"] = {
456916,
1226087,
},
["偵察任務"] = {
456918,
},
["[DNT] Scout Mission Time"] = {
456919,
},
["[DNT] Zone 2 Bread Crumb Completed Organically"] = {
456929,
},
["[DNT] Zone 3 Bread Crumb Completed Organically"] = {
456930,
},
["[DNT] Scouting Map Zone 2 Abandon"] = {
456931,
},
["[DNT] Scouting Map Zone 3 Abandon"] = {
456932,
},
["灼蝕衰減"] = {
456939,
},
["殘酷魔性"] = {
456943,
1245633,
},
["魔火精通"] = {
456946,
},
["[DNT] Scouting Map Zone 1 Abandon"] = {
456953,
},
["太陽王的贈禮"] = {
456954,
},
["[DNT] Zone 1 Bread Crumb Completed Organically"] = {
456955,
},
["獲得充分進食"] = {
456961,
1219179,
},
["Teleport to Pocket Dimension (DNT)"] = {
456964,
},
["Screen Effect (DNT)"] = {
456974,
},
["[DNT] Nerubian Sage - Cosmetic - Read"] = {
457000,
},
["[DNT] Moth Killcredit"] = {
457011,
},
["[DNT] Complete Easy Tracking Quest"] = {
457014,
},
["[DNT] Complete Medium Tracking Quest"] = {
457015,
},
["[DNT] Complete Hard Tracking Quest"] = {
457016,
},
["島嶼事件選擇"] = {
457024,
459846,
},
["偷樑換柱"] = {
457034,
},
["Cancel Ribbon votes aura [DNT]"] = {
457045,
},
["[DNT] Scenario - Send Event - Progress Increment 5"] = {
457050,
},
["[DNT] Scenario - Send Event - Progress Increment 10"] = {
457051,
},
["亡靈哨兵印記"] = {
457052,
457129,
},
["全面獵殺"] = {
457054,
},
["一心一意"] = {
457055,
},
["深沉暗夜"] = {
457058,
457280,
469637,
},
["Flame Rift [NYI]"] = {
457059,
},
["Lessons of Space-Time [NYI]"] = {
457060,
},
["Waxbeard Carts/Adds VO [DNT]"] = {
457061,
},
["黑夜罩氅"] = {
457063,
},
["你贏了嗎？"] = {
457065,
},
["絕處逢生"] = {
457067,
457115,
},
["見血心喜"] = {
457068,
},
["Towel in Hand [DNT]"] = {
457069,
},
["協同"] = {
457072,
457101,
1245447,
1245926,
},
["肩扛武器"] = {
457084,
1304363,
},
["<DNT> Arrow to Destination"] = {
457086,
457092,
457098,
460811,
460836,
463664,
464081,
464101,
470378,
470386,
470716,
470886,
470917,
470982,
471134,
471252,
471324,
471371,
471493,
471601,
472031,
473590,
473600,
473603,
473604,
473605,
473606,
473607,
473608,
473609,
473610,
473611,
474263,
474426,
474454,
474509,
1222339,
1222856,
},
["[DNT] Nerubian Sage - Cosmetic - Scrolls"] = {
457087,
},
["Waxbeard Shut Up Aura [DNT]"] = {
457089,
},
["初生熔岩"] = {
457260,
},
["<DNT> Cancel Arrow to Destination"] = {
457095,
457099,
457100,
463665,
464084,
464102,
470380,
470389,
470717,
470891,
470919,
470983,
471135,
471253,
471325,
471372,
471494,
471602,
472032,
473591,
473601,
473612,
473613,
473614,
473615,
473616,
473617,
473618,
473619,
473620,
1222342,
1225206,
1233033,
1233034,
1233035,
1233036,
1233043,
1233045,
1233046,
1233047,
1233048,
1233052,
1233053,
1233054,
1233056,
1233057,
1233058,
1233059,
1233060,
1233061,
1233062,
1233064,
1233065,
},
["[DNT] Push Guard Signpost Bark"] = {
457109,
},
["Death Anim Waxbeard [DNT]"] = {
457113,
},
["無差別烈焰"] = {
457114,
},
["動態目標"] = {
457116,
474293,
474296,
},
["<DNT> Aura"] = {
457121,
},
["[DNT] Shurrai Jump"] = {
457139,
},
["黑水火炮"] = {
457140,
1213602,
},
["[DNT] Nerubian Sage - Cosmetic - Spools"] = {
457142,
},
["[DNT] Wagon Beckon Ping"] = {
457147,
},
["黑水衝擊"] = {
457148,
},
["[DNT] Book Beetle - Cosmetic - Books"] = {
457182,
},
["[DNT] Summon Skitterlings Master"] = {
457184,
},
["[DNT] Summon Nerubians Master"] = {
457185,
},
["[DNT]Thread Beetle - Cosmetic - Spools"] = {
457188,
},
["[DNT] Collect Fragment"] = {
457190,
464145,
464148,
464169,
464170,
464171,
464172,
464173,
464174,
464175,
},
["[DNT] Clean Up Q80565"] = {
457194,
},
["[DNT] Q80565 On Accept"] = {
457195,
},
["[DNT] Scroll Beetle - Cosmetic - Spools"] = {
457196,
},
["戰鬥之流"] = {
457257,
457271,
},
["[DNT] Cancel Unseeming Enemy Aura"] = {
457262,
},
["艾澤拉斯之怒"] = {
457265,
457275,
},
["[DNT] Fragment Visual"] = {
457270,
1213184,
},
["Anub'zekt Insect RP 2 [DNT]"] = {
457274,
},
["強化一下！"] = {
457276,
464168,
},
["[DNT] Fragment Event Dome Visuals"] = {
457278,
},
["鋸齒鯊魚牙齒"] = {
457304,
},
["[DNT] send boss spawn event on fail"] = {
457318,
},
["[DNT] Shurrai Land"] = {
457320,
},
["[DNT] Shurrai Spawn Cleanup"] = {
457330,
},
["[DNT] Test The Nexus"] = {
457340,
},
["烈焰之子"] = {
457341,
},
["[DNT] Summon Hot Rod 1"] = {
457346,
},
["收割標記"] = {
457354,
457357,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn05"] = {
457356,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn04"] = {
457360,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn03"] = {
457392,
},
["套裝：土靈冒險者的銅質披氅"] = {
457395,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn02"] = {
457396,
},
["反芻蜂蜜"] = {
457398,
},
["警惕"] = {
457399,
},
["澤克維爾的腐化"] = {
457421,
},
["Grant Kill Credit: Earthen Tool [DNT]"] = {
457422,
},
["召喚沙塵風暴"] = {
457423,
},
["無定低語"] = {
457426,
},
["召喚戰利品"] = {
1240118,
},
["[DNT]Can Ride Hotrod"] = {
457433,
},
["[DNT] Hotrod Disable"] = {
457439,
},
["黏液彈射"] = {
457451,
},
["征服武器：控制者"] = {
457453,
},
["Weapons of Conquest: On Aura Removed Start Quest"] = {
457454,
},
["澤克維爾之握"] = {
457457,
},
["[DNT] Ride Recitation Seat Vehicle"] = {
457463,
},
["[DNT] Nerubian Sage - Cosmetic - Read - T3"] = {
457466,
},
["晦影噴泉"] = {
457470,
457498,
},
["從安蘇芮克女王那裡返回"] = {
457471,
},
["金剛不壞"] = {
457473,
},
["Summon Ping [DNT]"] = {
457474,
457477,
},
["[DNT] Maintain Stool Summon"] = {
457483,
},
["[DNT] Recitation Stool Summon"] = {
457486,
},
["[DNT] Create Conversation + Give Item"] = {
457492,
},
["分解絲線"] = {
457497,
457500,
457634,
},
["垂直落下"] = {
457506,
},
["[DNT] Cosmetic Elemental Shrink"] = {
457508,
457556,
},
["血紅計謀"] = {
457512,
},
["澤克維爾的蟲害"] = {
457516,
457519,
},
["Hold Teacup [DNT]"] = {
457527,
},
["艾蘭里亞的協助"] = {
457543,
457545,
},
["[DNT] Artifact Dig Treasure"] = {
457554,
457760,
457762,
457764,
457766,
457770,
457774,
457776,
457778,
457780,
457783,
457785,
},
["召喚水球"] = {
457557,
},
["黑暗蛛網連結"] = {
457564,
},
["Teleport Back (DNT)"] = {
457568,
},
["遠古啟示"] = {
457579,
457580,
},
["[DNT] Cosmetic - Nerubian Skitterling Eating Leech"] = {
457581,
},
["你贏了！"] = {
457584,
457585,
},
["秘紋詞典"] = {
457587,
},
["啟動防禦系統"] = {
457588,
},
["籠罩聖光"] = {
457589,
457590,
457662,
462637,
462643,
463438,
463439,
463440,
463442,
},
["沾滿膽汁的內臟"] = {
457597,
},
["梵陀符文：『吞噬者』烏格拉斯"] = {
457610,
457611,
},
["女王召喚 - 僅聲音"] = {
457631,
},
["雲鴉獸上升氣流"] = {
457636,
457637,
},
["[DNT] In Recitation Seat"] = {
457638,
},
["[DNT] Cancel: In Recitation Seat"] = {
457639,
},
["[DNT] Ping Creator for In Seat Aura"] = {
457640,
},
["[DNT] Recitation Seat Sparkle"] = {
457644,
},
["聖光險棋鏡頭"] = {
457653,
},
["[DNT] Excavating - Ping"] = {
457670,
470720,
},
["[DNT]Valion Charge To Ground"] = {
457671,
},
["[DNT] Steam and Fire Elemental Battle - Ping Spell"] = {
457672,
},
["[DNT] Excavating Treasure"] = {
457682,
457759,
457761,
457763,
457765,
457769,
457773,
457775,
457777,
457779,
457782,
457784,
},
["蘇芮基狂熱者之誓"] = {
457684,
457686,
},
["污水勇氣"] = {
457685,
457687,
},
["新生雲鴉獸特效"] = {
457691,
},
["(DNT) Kill Credit: Portal Stabilized"] = {
457701,
},
["(DNT) Kill Credit: Portal 02 Stabilized"] = {
457702,
},
["(DNT) Kill Credit: Portal 03 Stabilized"] = {
457703,
},
["Other You [DNT]"] = {
457714,
1253073,
},
["元能奔騰"] = {
457727,
},
["脈焰燼火"] = {
457728,
},
["成功之旅"] = {
457731,
},
["搖曳火光"] = {
457735,
},
["蠕動幼蟲卵囊"] = {
457740,
},
["[DNT] Excavating"] = {
457743,
},
["離開這個地方"] = {
457758,
},
["Showoff (Arcane)>Applaud [DNT]"] = {
457772,
},
["大聲唸出"] = {
457786,
},
["失竊的小艇"] = {
457790,
457798,
},
["Kill Credit: Bombing Run"] = {
457791,
},
["召喚發狂的機器人群"] = {
457793,
},
["召喚戰略機器人群"] = {
457794,
},
["召喚通用小機器人"] = {
457795,
},
["兇猛攻擊"] = {
457796,
},
["可攜式戰鬥補給"] = {
458829,
},
["[DNT] Unseeming Shift - Check"] = {
457807,
},
["馭風尖塔"] = {
457808,
},
["[DNT] Nerubian - Carry Full Extractor Bulb"] = {
457809,
},
["Skitterling - Carry Full Extractor Bulb [DNT]"] = {
457810,
},
["[DNT] Cosmetic - Nerubian Beetle - Carry 11NB_Nerubian_Special_ExtractorMachine01_Bulb01"] = {
457811,
},
["Cosmetic - Reading"] = {
457822,
},
["攜帶哥布之手信標"] = {
457837,
},
["部署哥布之手"] = {
457838,
},
["哥布之手"] = {
457839,
457840,
},
["Beacon Laser - Cosmetic"] = {
457842,
},
["煽動工人"] = {
457853,
},
["潛伏穿刺"] = {
457858,
457867,
457868,
},
["停！"] = {
457875,
},
["[DNT] Q07 Accept Event"] = {
457879,
},
["卡罕提紀念碑"] = {
457888,
457889,
457890,
457891,
457892,
457893,
457894,
457895,
457896,
457897,
457898,
457899,
},
["[DNT] 11.0 Z3 Hallowfall - Wasp/Bear Fighting Trigger Spell"] = {
457903,
457905,
},
["[DNT] Have Played Light's Gambit"] = {
457904,
},
["順風而行"] = {
457913,
},
["[DNT]Empowered Blood Parasites"] = {
457923,
},
["煥然一新"] = {
457924,
},
["劇毒潛能"] = {
457925,
},
["復原桶"] = {
457929,
},
["[DNT] Give Access Aura to Threat List"] = {
457930,
},
["[DNT] Access Aura"] = {
457931,
},
["[DNT] Force Summon Reward to Threat List"] = {
457940,
},
["[DNT] Delay Reward Summon"] = {
457944,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_BookStack01"] = {
457946,
},
["碎肢龍捲風"] = {
457947,
457948,
},
["澤克維爾的警戒凝視"] = {
457955,
457962,
},
["Jaina Portal [DNT]"] = {
457953,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_ScrollStack01"] = {
457957,
},
["[DNT] World State Script - Skardyn Swarm - Breaker Complete Tally"] = {
457963,
},
["[DNT]Egg Glow"] = {
457964,
},
["[DNT] Summon Grimla"] = {
457970,
},
["澤克維爾之怒"] = {
457971,
},
["[DNT] Decrease Unseeming Enemy Aura"] = {
457976,
},
["召喚重裝大砲"] = {
457980,
458851,
},
["貪食激變"] = {
457990,
457993,
458001,
458002,
1236576,
1236579,
1236580,
1236581,
1236582,
},
["[DNT] On Aura Removed Start Quest"] = {
457999,
},
["心靈爪擊"] = {
458004,
},
["[DNT] Cosmetic Spawn"] = {
458009,
458026,
},
["破盾者光束"] = {
458012,
},
["[DNT] Seeping Fragment"] = {
458014,
458159,
},
["Call adventurers [DNT]"] = {
458020,
},
["Call Liadrin [DNT]"] = {
458022,
},
["Guard Technique [DNT]"] = {
458023,
},
["Blade Technique [DNT]"] = {
458025,
},
["邪惡之觸"] = {
458029,
},
["Call Dezco [DNT]"] = {
458030,
},
["Call Kyron [DNT]"] = {
458032,
},
["Circle Visual"] = {
458033,
458042,
},
["強化蝕魂術"] = {
458034,
},
["惡毒預兆"] = {
458041,
},
["[DNT] Spook Beetles - Ping Spell"] = {
458047,
},
["略顯豪華的諾格弗格藥劑"] = {
458052,
458484,
458485,
458486,
464297,
464299,
464300,
},
["Teleport to Azj-Kahet (DNT)"] = {
458051,
},
["水之粉碎"] = {
458057,
458059,
458060,
458061,
},
["[DNT] 11.0 Z1 - Opalcreg - Opalcreg Worker Saved (DRM)"] = {
458062,
},
["[DNT] 11.0 Z1 - Opalcreg - Q05 - Opalcreg Worker (DRM)"] = {
458065,
},
["海怒暴風"] = {
458069,
460072,
470516,
},
["地殼爆發"] = {
458077,
458084,
458085,
458108,
},
["風暴飛騎充能"] = {
458089,
458254,
},
["彈跳猛擊"] = {
458080,
458086,
},
["[DNT] Bile-Soaked Viscera"] = {
458081,
},
["[DNT]Critter Despawn Aura"] = {
458100,
},
["剩餘生命數"] = {
458103,
},
["[DNT] NPC Ride Hotrod"] = {
458105,
},
["Remote Warband Bank Summon CD Reduction 1 (DNT)"] = {
458109,
},
["Remote Warband Bank Summon CD Reduction 2 (DNT)"] = {
458110,
},
["[DNT] Wait a Minute Ping"] = {
458111,
},
["[DNT] Wait a Minute Distract"] = {
458114,
},
["踹東西"] = {
458118,
458121,
},
["獵人的步法"] = {
458124,
458126,
},
["[DNT] Summon Convoy Treasure"] = {
458127,
},
["[DNT] Test Sky"] = {
458134,
1284542,
},
["Ping Catnapper [DNT]"] = {
458135,
},
["[DNT] Pheromone SFX Aura"] = {
458137,
},
["費洛逃"] = {
458142,
458144,
},
["[DNT] Ping Waiting Miner Queue"] = {
458143,
},
["流洩噴泉"] = {
458149,
458165,
458181,
458185,
},
["變形膏藥"] = {
458162,
},
["宏偉堡壘"] = {
458167,
},
["受眷顧的居民"] = {
458170,
},
["Call CFP [DNT]"] = {
458172,
},
["[DNT] Convoy Treasure - Dummy to PC"] = {
458177,
},
["女王的費洛蒙"] = {
459199,
},
["殼衛"] = {
458192,
458215,
458216,
},
["潮汐暴走"] = {
458193,
},
["塔拉的虛無之殼"] = {
458198,
},
["[DNT] Ouchpatcher Hock Hat Visual"] = {
458203,
},
["[DNT] Drendar Cosmetic Aura"] = {
458208,
},
["超載雷射"] = {
458209,
458217,
458695,
},
["Bed [DNT]"] = {
458210,
},
["皇家絲翼巢穴"] = {
458229,
458230,
},
["Call Fareeya [DNT]"] = {
458251,
},
["Frost Channeling (DNT)"] = {
458255,
},
["從現實剝離"] = {
458265,
460675,
},
["寰宇幻影"] = {
458272,
460452,
460453,
},
["未校準火花"] = {
458288,
},
["暗隙爆炸"] = {
458293,
},
["<DNT> Stage 1"] = {
458294,
458330,
458334,
},
["Call Stelin [DNT]"] = {
458296,
},
["<DNT> Stage 2"] = {
458297,
458331,
458336,
},
["<DNT> Stage 3"] = {
458298,
458332,
458337,
},
["<DNT> Stage 4"] = {
458299,
458333,
458338,
},
["Ping Ball [DNT]"] = {
458300,
},
["蓋瑞克船長"] = {
458306,
},
["[DNT] Venomous Crunch"] = {
458307,
},
["挖蚌"] = {
458308,
},
["督軍布瑞卡‧嚴斧"] = {
458309,
},
["『大地之女』克蘭娜"] = {
458313,
},
["亨利‧蓋瑞克"] = {
458314,
},
["隨機"] = {
458315,
458317,
458341,
458379,
458380,
},
["Ball Roll [DNT]"] = {
458316,
},
["泰坦衝擊"] = {
458320,
458327,
458329,
},
["追隨者"] = {
458324,
},
["閃避之舞"] = {
458325,
},
["<DNT> Dummy"] = {
458326,
459324,
},
["[DNT] Summon Renzik"] = {
458328,
},
["[DNT] Summon Gazlowe"] = {
458339,
},
["美芮迪‧漢茲威爾"] = {
458342,
},
["秀嘉‧嚴斧"] = {
458346,
},
["奧斯汀‧哈克斯沃"] = {
458348,
},
["凱貝爾"] = {
458349,
},
["Attack NPC [DNT]"] = {
458360,
},
["召喚改裝車，重置1"] = {
458363,
},
["[DNT] \"Here's the Plan\" - Backup \"Listen to Faerin\" Conversation"] = {
458367,
},
["荊棘"] = {
458372,
458376,
458483,
459154,
1329363,
},
["騎乘防禦"] = {
458374,
},
["[DNT] Female Earthen/Dwarf Taking Notes"] = {
458385,
463562,
},
["人力終有窮"] = {
458386,
},
["Despawn Clones, Cancel Conversations, Update Phases, Leave Vehicles"] = {
458420,
},
["行賄"] = {
458422,
},
["蓮花注入"] = {
458431,
},
["奈幽巴空中運輸控制"] = {
458440,
},
["[DNT] Awakening The Machine - Wave Reward"] = {
458453,
},
["Hobgoblin Crate Hold [DNT]"] = {
458457,
},
["暗邪酊劑"] = {
458475,
},
["血栓酊劑"] = {
458476,
},
["覆蓋法力條顏色 - 紅色"] = {
458490,
},
["毒液之刃"] = {
458504,
},
["[DNT] 11.0 Z1 - Max Level - 05 - Lufsela Totem Backpack (RPS)"] = {
458506,
},
["宇宙撕裂"] = {
458509,
},
["[DNT] Generic - Creature - Alpha Fade Out (1 sec) - Immune + Uninteractible - Combat/Move Interrupts"] = {
458511,
},
["[DNT] Faction Change Cleanup"] = {
458515,
},
["搭乘飛掠拉車"] = {
458518,
458546,
},
["[DNT] World State Script - Skardyn Swarm - Breaker EAST Complete"] = {
458519,
},
["[DNT] Faction Change Timeline Fix"] = {
458520,
},
["[DNT] World State Script - Skardyn Swarm - Breaker CENTER Complete"] = {
458521,
},
["[DNT] World State Script - Skardyn Swarm - Breaker WEST Complete"] = {
458522,
},
["Breaker ANY Complete Credit"] = {
458543,
},
["阿努巴拉許玩偶"] = {
458562,
458622,
},
["塔卡茲最愛的糖果"] = {
458596,
458779,
},
["束縛之歌"] = {
458602,
458766,
},
["抵抗歌聲"] = {
458607,
},
["玩偶額外快捷鍵"] = {
458609,
},
["探究者的勇氣石袋"] = {
458611,
},
["投擲玩偶"] = {
458615,
},
["回家最好"] = {
458619,
},
["兇猛"] = {
458623,
},
["看他表演"] = {
458627,
},
["Frying Pan Spawn [DNT]"] = {
458640,
458647,
},
["[DNT] Party Test Spell"] = {
458641,
},
["燙，燙，燙！"] = {
458644,
},
["音波干擾器"] = {
458655,
458772,
},
["向日葵 - 生成光環"] = {
458652,
},
["奧拉麗亞 - 生成光環"] = {
458658,
},
["阿波"] = {
458660,
},
["木柄掃擊"] = {
458661,
},
["被俘虜的阿拉希"] = {
458663,
},
["被俘虜的蠟尾"] = {
458664,
},
["被俘虜的誓語者"] = {
458665,
},
["秘法雷射"] = {
458686,
458693,
458700,
458716,
458787,
458794,
459235,
},
["Call Auralia [DNT]"] = {
458691,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 02 - Success --> Seat 3"] = {
458696,
},
["梵陀符文：血縛之懼"] = {
458701,
458709,
},
["梵陀符文：蘇芮基隊長錫克朗"] = {
458702,
458710,
},
["梵陀符文：菈夏南"] = {
458703,
458711,
},
["梵陀符文：幼蛛扭曲者歐維納斯"] = {
458704,
458712,
},
["梵陀符文：奈薩斯公主奇維扎"] = {
458705,
458713,
},
["梵陀符文：絲綢宮廷"] = {
458706,
458714,
},
["梵陀符文：安蘇芮克女王"] = {
458707,
458715,
},
["Call Sunflower [DNT]"] = {
458708,
},
["Call Skitter [DNT]"] = {
458723,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 01 - Periodic Dummy --> Seat 3"] = {
458727,
},
["級別？"] = {
458732,
1260976,
},
["Call Rannan  [DNT]"] = {
458736,
},
["骨化硫酸"] = {
458744,
458745,
},
["[DNT] Elemental Channel"] = {
458751,
},
["糖果額外快捷鍵"] = {
458773,
},
["愛情偵測光環"] = {
458789,
},
["呼叫小劫毀者"] = {
458792,
458795,
},
["取消友誼羈絆"] = {
458797,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 01 - Periodic Dummy --> Seat 4"] = {
458801,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 02 - Success --> Seat 4"] = {
458802,
},
["[DNT] 11.0 Z1 - Earthen Shoveling (RPS)"] = {
458803,
},
["Interviewee Name Change [DNT]"] = {
458815,
},
["[DNT] Trigger Laugh"] = {
458817,
458892,
458893,
458895,
},
["頭銜：祈倫托見證者"] = {
458818,
},
["Reverse Ping Test [DNT]"] = {
458823,
458824,
},
["Visual: Unsheathe + Ready 2h"] = {
458825,
},
["Reverse Ping [DNT]"] = {
458827,
458828,
458847,
463595,
463596,
472665,
472666,
1229281,
1229282,
1249159,
1249160,
1255436,
1255437,
},
["鎮壓爆發"] = {
458838,
458844,
458845,
},
["[DNT] 11.0 Z5 - Arathi's End - Cosmetic Void Channeling"] = {
458839,
},
["Administering Test"] = {
458852,
},
["Throw Weapon [DNT]"] = {
458858,
},
["忽略AI大腦"] = {
458861,
},
["潛伏呼喚"] = {
458866,
458867,
458869,
},
["充能自由"] = {
458887,
},
["[DNT] Spawn Ravageling Visual"] = {
458889,
},
["肆虐狂亂"] = {
458891,
},
["[DNT] Trigger Alliance Laughter"] = {
458894,
},
["[DNT] Trigger Horde Laughter"] = {
458896,
},
["[DNT] Ping Gem: Aura interrupted"] = {
458899,
},
["<Candles> [DNT]"] = {
458900,
},
["[DNT] gem treatment fail"] = {
458901,
},
["[DNT] Gem Jump to slime"] = {
458903,
},
["[DNT] slime gem attachment"] = {
458908,
},
["Abandon Blocker Aura [DNT]"] = {
458914,
},
["[DNT] Stormrook Overloaded Override - Narrow Cone"] = {
458957,
},
["幻影消散"] = {
458977,
},
["[DNT] Test Gundrak"] = {
458995,
},
["[DNT] Slime drops gem visual"] = {
458997,
},
["自由疾衝"] = {
459001,
},
["蛛網 - 擴大和縮小"] = {
459014,
},
["開箱即用噴射背包"] = {
459017,
463760,
},
["聯盟歡呼"] = {
459018,
459019,
459020,
},
["莊嚴露臺"] = {
459023,
},
["Websplode (DNT)"] = {
459040,
},
["擊殺軟泥怪"] = {
459042,
},
["推動礦車"] = {
459047,
459048,
},
["召喚礦車"] = {
459057,
459062,
},
["Backup Credit [DNT]"] = {
459077,
1255895,
},
["部落咆哮"] = {
459078,
459079,
459080,
},
["Clear All Shapeshifts, Transforms and Mirror Images - Self [DNT]"] = {
459084,
},
["[DNT] Wagon Bot Aura"] = {
459167,
},
["[DNT] Parachute Failsafe"] = {
459169,
},
["華爾琪殘殺"] = {
459171,
459493,
},
["[DNT] Earthen Laborer Carry Cosmetic"] = {
459180,
},
["[DNT] Wagon Hauler Summon"] = {
459181,
},
["[DNT] Wagon Maintain Hauler Summon"] = {
459182,
},
["[DNT] Summon Hot Rod 2"] = {
459201,
},
["[DNT]Summon Hot Rod 2"] = {
459202,
},
["[DNT] Summon Grimla 2"] = {
459203,
},
["[DNT] Summon Renzik 2"] = {
459204,
},
["[DNT] Summon Gazlowe 2"] = {
459205,
},
["[DNT] Wagon Test Aura"] = {
459212,
},
["[DNT] Ride Bot Hauler Wagon"] = {
459213,
},
["[DNT] Attack Players"] = {
459219,
459225,
},
["動能卷軸"] = {
459227,
},
["積蓄動能"] = {
459224,
},
["動能全開"] = {
459228,
},
["[DNT] RP Chat Bubble on Alleria"] = {
459237,
460447,
},
["[DNT] Rappelling Cosmetic"] = {
459243,
},
["殺死 - 輸送隊守衛"] = {
459249,
},
["[DNT] Radlock End Battle Knockback 1. Target Discovery"] = {
459252,
},
["首領結束戰鬥擊退2.擊退"] = {
459253,
464208,
},
["裝填器訊號"] = {
459254,
459263,
},
["[DNT] Pause Aura"] = {
459257,
},
["[DNT] Ping Spawngroup 02"] = {
459259,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Alchemy_Glass01_Full01"] = {
459260,
},
["殺死 - 飛掠者"] = {
459262,
},
["Kobold Carry Goods [DNT]"] = {
459265,
},
["Say Ping [DNT]"] = {
459268,
459270,
},
["強化聚合"] = {
459281,
},
["進入鳴響深淵"] = {
459287,
},
["[DNT] Ritual Preparation Visuals"] = {
459294,
},
["[DNT] Test Halls of Lightning"] = {
459297,
},
["瓶裝光輝"] = {
459299,
},
["[DNT] Teleport Out of Scenario Anytime"] = {
459304,
},
["KC: Candle Crown [DNT]"] = {
459306,
},
["蛛網擴散者"] = {
459307,
1224766,
},
["晉升之境"] = {
459311,
},
["召喚改裝車，重置2"] = {
459317,
},
["[DNT] Pressure Plate Active VFX"] = {
459319,
},
["[DNT] Cancel Channel"] = {
459323,
},
["基利札爾競技場"] = {
459325,
},
["[DNT] Spawn Bubble"] = {
459326,
},
["[DNT] Summon Hot Rod 3"] = {
459327,
},
["[DNT] Bubble Aura"] = {
459328,
},
["[DNT]Summon Hot Rod 3"] = {
459329,
},
["[DNT] Summon Grimla 3"] = {
459330,
},
["[DNT] Summon Renzik 3"] = {
459331,
},
["[DNT] Summon Gazlowe 3"] = {
459332,
},
["[DNT] Despawn Bubble"] = {
459336,
},
["時光奔走者精通"] = {
459337,
},
["[DNT] Summoner Missile"] = {
459339,
},
["[DNT]Rappeling Rope Channel (current target, Spell Hand Left caster, Chest target)"] = {
459346,
},
["[DNT] Timeline Scene: Stay a While - Magni & Dagran"] = {
459351,
},
["泰坦消除"] = {
459353,
},
["Kordac Combat Start RP [DNT]"] = {
459356,
},
["啟動投影儀"] = {
459363,
459364,
459366,
},
["[DNT] Acid Spit"] = {
459368,
},
["血塊"] = {
1300981,
},
["狀況危急"] = {
459404,
},
["飢饞痛苦"] = {
459440,
},
["騎乘機車"] = {
459445,
},
["監督者的桌子"] = {
459446,
459447,
},
["<DNT> Burst of Experience"] = {
459451,
},
["[DNT] Shortcut 02"] = {
459454,
},
["[DNT] Shortcut 2 Progress"] = {
459458,
},
["[DNT] Shortcut 2 Activation"] = {
459459,
},
["Wild Magic Visual [DNT]"] = {
459476,
1304356,
},
["[DNT] Web Visual"] = {
459477,
},
["[DNT] Award Participation - 150"] = {
459480,
},
["[DNT] Quest Abandon"] = {
459482,
462605,
462977,
464573,
465793,
1239092,
1266138,
1266141,
1266416,
1266636,
1267109,
1277541,
1280080,
},
["[DNT] Mount Up on Supercharged Rook - South"] = {
459483,
470683,
},
["[DNT] Mount Up on Supercharged Rook - East"] = {
459484,
},
["把握良機"] = {
1267208,
},
["[DNT] Ping Robot"] = {
459491,
},
["[DNT] Cancel Ping"] = {
459492,
},
["腐蝕炸彈"] = {
459505,
459510,
459516,
},
["衛地本能"] = {
462153,
},
["[DNT] Summon Infiltrator"] = {
459511,
},
["[DNT] Dueling Enemies"] = {
459513,
459514,
},
["Dismount Rider [DNT]"] = {
459518,
},
["跳躍衝鋒到附近"] = {
459519,
},
["[DNT] Lower Stability by 2"] = {
459520,
},
["織絲者的織機"] = {
459523,
},
["致命箭矢"] = {
459524,
459772,
459773,
},
["[DNT] Test Shattered Halls"] = {
459536,
},
["[DNT] Test Forge of Souls"] = {
459540,
},
["[DNT] Test Utgarde Keep"] = {
459543,
},
["[DNT] Test Azjol-Nerub"] = {
459544,
},
["[DNT] Wold Shutdown"] = {
459548,
},
["[DNT] Explosion Cosmetic"] = {
459551,
459553,
1304355,
},
["[DNT] Gazlowe Throws Toolbox"] = {
459557,
459558,
},
["幻象之觸"] = {
459559,
},
["尋找工具"] = {
459563,
1224323,
1224326,
},
["超級維生器21改良版"] = {
459568,
},
["[DNT]Rappeling Rope Channel (current target, Chest caster, Chest target)"] = {
459570,
},
["[DNT] Hail Wagon"] = {
459573,
},
["污水企業自動鉤握"] = {
463907,
},
["[DNT] Cosmetic - Balloon String - Base --> Chest Blood Back"] = {
459578,
},
["[DNT] Summon Stationary Murloc Balloon (ELM)"] = {
459579,
},
["[DNT] Deed Thrown"] = {
459580,
459581,
468220,
},
["取得加樂宮權證"] = {
459582,
},
["[DNT] Acquire Deed"] = {
459583,
},
["超級維生器21完整版"] = {
459588,
1224351,
},
["閒話家常"] = {
459629,
459630,
462598,
462599,
1227046,
1227047,
},
["奈幽鐵砧"] = {
459631,
459633,
},
["Holding Arathi Mug [DNT]"] = {
459634,
},
["甲殼裝甲"] = {
459637,
459638,
},
["[DNT] Wounded"] = {
459639,
1231787,
},
["[DNT] Notoriety Treasures - Trading Post Hook"] = {
459641,
},
["[DNT] Notoriety Rumor Task - Trading Post Hook"] = {
459642,
},
["[DNT] Notoriety Caravan - Trading Post Hook"] = {
459643,
},
["[DNT] Waterbending"] = {
459644,
},
["[DNT] Shortcut 03"] = {
459647,
},
["[DNT] Coreway Transition"] = {
459650,
1279942,
},
["[DNT] Zipline beam visual"] = {
459651,
},
["[DNT] Shortcut 3 Progress"] = {
459653,
},
["[DNT] Shortcut 3 Activation"] = {
459654,
},
["蘇芮基皇家珠寶"] = {
459655,
459664,
},
["[DNT] RP Chat Bubble on Anduin"] = {
459657,
},
["[DNT] Conversation: Start 01"] = {
459659,
},
["Mix Noggenfogger Deluxe Maintain [DNT]"] = {
459662,
},
["[DNT] Cancel Summon Veteran Slimediver"] = {
459663,
},
["[DNT] Broken Heart"] = {
459665,
},
["[DNT] cancel zipline aura"] = {
459675,
},
["相位牢籠"] = {
459677,
},
["[DNT] Map Purchase Check"] = {
459680,
},
["與真菌為伍"] = {
459707,
},
["爆裂毒液"] = {
459689,
},
["雷霆之蹄"] = {
459693,
},
["Kill Credit: Delivery Goblin 1"] = {
459696,
},
["Kill Credit: Delivery Goblin 2"] = {
459697,
},
["Kill Credit: Delivery Goblin 3"] = {
459698,
},
["[DNT]Klaskin Is Close Enough"] = {
459704,
},
["Guardians Aura [DNT]"] = {
459708,
},
["[DNT]Cancel Klaskin Close Enough"] = {
459711,
},
["Summon Gazlowe [DNT]"] = {
459715,
},
["Summon Renzik [DNT]"] = {
459716,
470506,
},
["死靈大鍋"] = {
459720,
},
["[DNT] Scatter Treasure"] = {
459721,
459723,
459763,
459764,
},
["重置管線"] = {
459724,
},
["神獵手的呼喚"] = {
459730,
459731,
},
["[DNT] Investigate"] = {
459732,
474674,
474675,
474676,
},
["召喚芬里爾"] = {
459733,
459735,
},
["召喚哈提"] = {
459738,
459739,
},
["Phase Trap [DNT]"] = {
459740,
},
["[DNT] Clear Paperwork"] = {
459742,
},
["黑血容器"] = {
459744,
},
["[DNT] Conversation: Start 02"] = {
459745,
},
["[DNT] Conversation: Start 03"] = {
459746,
},
["傳送至暴風港附近"] = {
459749,
459750,
459752,
},
["爆爾夫球"] = {
459754,
465219,
465557,
466225,
1219493,
1221380,
},
["傳送至薩魯法爾防線"] = {
459765,
459766,
459767,
},
["[DNT] Earthen Carry Cosmetic Random"] = {
459770,
463612,
},
["[DNT] Trigger Spell"] = {
459774,
},
["Pop [DNT]"] = {
459775,
1233275,
1233276,
},
["星宙殘餘"] = {
459782,
},
["Ash Pile [DNT]"] = {
459786,
1225799,
},
["[DNT] Horde Skiff Crates"] = {
459788,
},
["[DNT] Horde Carry"] = {
459795,
},
["急速射擊彈幕"] = {
459800,
},
["雜牌獵人"] = {
459802,
},
["[DNT] Quest Phase Interaction"] = {
459804,
},
["協助哥布林"] = {
459812,
459815,
459816,
459817,
},
["[DNT] Enter Coreway Hall"] = {
459813,
},
["斷裂絲縷"] = {
459819,
462513,
462517,
462875,
474748,
},
["Send Events [DNT]"] = {
459820,
1232139,
1232912,
},
["[DNT] Ballista fire"] = {
459825,
},
["[DNT] Ballista area trigger"] = {
459826,
},
["球體"] = {
459829,
1232134,
1303580,
1303583,
},
["吸收工程師"] = {
459833,
459836,
},
["疾行颶風"] = {
459839,
459841,
},
["賦予夥伴進度"] = {
459840,
1222901,
},
["強勁拳擊"] = {
459842,
},
["榴彈戲法"] = {
470488,
470492,
1253246,
},
["尖刺串插"] = {
459849,
459853,
470388,
470399,
470402,
},
["[DNT] Credit send batch 2"] = {
459855,
},
["[DNT] Credit send Batch 3"] = {
459856,
},
["添加書頁"] = {
459858,
},
["Teleport - Earthcrawl Mines (DNT)"] = {
459860,
},
["Teleport - Fungal Folly (DNT)"] = {
459863,
},
["Teleport - Kriegval's Rest (DNT)"] = {
459865,
},
["Teleport - Dread Pit - (DNT)"] = {
459866,
},
["Teleport - The Waterworks- (DNT)"] = {
459867,
},
["絕憫痛擊"] = {
459870,
1217375,
1243770,
1249859,
},
["Teleport - The Sinkhole - (DNT)"] = {
459869,
},
["Teleport - Mycomancer Cavern - (DNT)"] = {
459871,
},
["Teleport - Nightfall Sanctum - (DNT)"] = {
459872,
},
["Vendor Stalker [DNT]"] = {
459873,
},
["Teleport - Skittering Breach - (DNT)"] = {
459874,
},
["Teleport - Spiral Weave - (DNT)"] = {
459876,
},
["[DNT] High Hollows Proximity Convo"] = {
459879,
},
["Teleport - The Underkeep- (DNT)"] = {
459880,
},
["Teleport - Tak-Rethan Abyss - (DNT)"] = {
459882,
470816,
},
["[DNT] Block Out Of Bounds"] = {
459883,
},
["上吧，攻擊"] = {
461409,
},
["收割利爪"] = {
459925,
},
["[DNT] Clear Hint Credit"] = {
459927,
462410,
463741,
465105,
465258,
468696,
469126,
472092,
},
["搬運木板"] = {
459928,
},
["[DNT] Horde Mug"] = {
459929,
},
["GBBG掃描器"] = {
459930,
},
["篩檢淤泥"] = {
459935,
},
["呼叫車手"] = {
459943,
},
["[DNT] Summon Bikers"] = {
459945,
},
["噴射背包兜風"] = {
459946,
471596,
471597,
},
["[DNT] Update Phases and Zone Auras"] = {
459947,
},
["播放場景[MMD]"] = {
459951,
460128,
},
["Wrest"] = {
459957,
},
["變裝：狗頭人"] = {
459965,
},
["變裝：土靈將軍"] = {
459966,
},
["變裝：燈火者"] = {
459968,
},
["[DNT] Alliance Carry"] = {
459970,
},
["[DNT]Rappeling Rope Cosmetic (caster hand left to caster hand right)"] = {
459972,
1304343,
},
["[DNT] cancel Carrying Plank aura"] = {
459973,
},
["Winner BCT [DNT]"] = {
459979,
},
["Pre-mount BCT [DNT]"] = {
459980,
},
["[DNT] Ping Clone"] = {
459981,
},
["Kill Credit: Shipment Searched"] = {
459984,
},
["操縱"] = {
459985,
1262062,
},
["風火輪"] = {
466368,
},
["[DNT]Snail Drogbar 1"] = {
460000,
},
["[DNT] Boss Above Ground"] = {
460007,
},
["[DNT] Summon Skitterling 01"] = {
460009,
},
["[DNT] Summon Skitterling 02"] = {
460010,
},
["[DNT] Summon Skitterling 03"] = {
460011,
},
["[DNT]Snail Drogbar 2"] = {
460012,
},
["斷頸者G-99"] = {
1215279,
1215281,
1218373,
1218376,
1225618,
},
["[DNT] Clone Cleanup"] = {
460015,
},
["[DNT] Summon Nerubian 01"] = {
460016,
},
["[DNT] Summon Nerubian 02"] = {
460017,
},
["變裝：寇拜斯"] = {
460019,
},
["防備"] = {
460020,
1281377,
},
["變裝：土靈英雄"] = {
460025,
},
["變裝：斯卡汀"] = {
460029,
},
["Celebratory FX [DNT]"] = {
460030,
},
["(DNT) Kalecgos Arrives"] = {
460032,
},
["成群甲蟲"] = {
460034,
460048,
460050,
},
["詢問工作滿意度"] = {
460037,
460042,
},
["電擊維護"] = {
460044,
460046,
460061,
460454,
460489,
469428,
1215791,
1215792,
},
["Phase Shift [DNT]"] = {
460052,
},
["拾取鎬"] = {
460054,
},
["[DNT] Pickaxe Interact"] = {
460055,
460078,
},
["利爪重擊"] = {
460057,
},
["[DNT] Buried Object"] = {
460062,
460067,
460068,
460069,
460071,
},
["空中猛襲"] = {
460063,
460065,
},
["[DNT] Torch Activation"] = {
460066,
},
["角子機採礦"] = {
460077,
1224373,
},
["AMP Test Spell 3 [DNT]"] = {
460079,
},
["採礦角子機"] = {
460080,
},
["真實之物"] = {
460088,
460117,
},
["[DNT] AOE Snap"] = {
460089,
},
["[DNT] AOE Snapping"] = {
460090,
},
["檢查記分板"] = {
460091,
},
["[DNT] Check Leaderboard"] = {
460093,
},
["殺死所有會動的東西！"] = {
460096,
},
["沃金裝束"] = {
460097,
},
["[DNT] Ride Boat"] = {
460098,
},
["[DNT] Detective Transition"] = {
460101,
},
["燒掉海報"] = {
460104,
},
["不勝即亡！"] = {
460113,
460713,
},
["這是什麼魔法？"] = {
460114,
},
["滾吧"] = {
460115,
},
["微調"] = {
460116,
465953,
},
["給予債務印記"] = {
460131,
},
["爆炸寶藏"] = {
460132,
},
["交還債務印記"] = {
460137,
460139,
460141,
1221439,
1221440,
},
["爬行者地雷集群"] = {
460138,
},
["卡德加裝束"] = {
460147,
},
["我們合力奮戰！"] = {
460148,
},
["住手"] = {
460149,
},
["吉恩‧葛雷邁恩裝束"] = {
460151,
},
["這傢伙是我的！"] = {
460154,
},
["你逃不出我的手掌心！"] = {
460155,
},
["接電起動"] = {
460156,
462314,
469974,
1213591,
},
["E.M.P.迫擊砲"] = {
460159,
460165,
},
["加里維克斯裝束"] = {
460166,
},
["好好教訓你們一頓！"] = {
460167,
},
["整座城都是我的"] = {
460168,
},
["嚐嚐這小傢伙的厲害！"] = {
460169,
},
["翻找搜尋"] = {
460176,
468263,
},
["連線"] = {
460181,
460418,
460619,
460620,
460621,
460660,
460672,
460674,
460779,
467942,
469982,
471407,
471408,
471411,
471414,
471415,
1215351,
1215352,
1215353,
},
["播放場景[MMC]"] = {
460192,
},
["史前彗星"] = {
460196,
460202,
460206,
460224,
460225,
460226,
460227,
},
["[DNT] Time Dissolve In"] = {
460197,
},
["[DNT]Priory Entrance Conversation"] = {
460207,
},
["[DNT]Priory Entrance Conversation B"] = {
460208,
},
["[DNT]Priory Entrance Conversation C"] = {
460209,
460210,
},
["[DNT]Priory Dailcry LTs Defeated"] = {
460211,
},
["[DNT]Priory Dailcry Defeated"] = {
460212,
},
["[DNT]Priory Braunpyke Defeated"] = {
460214,
},
["[DNT]Priory Braunpyke Defeated B"] = {
460215,
},
["[DNT]Priory Braunpyke Resurrected"] = {
460216,
},
["[DNT]Priory Murrpray Defeated"] = {
460217,
},
["[DNT]Priory Murrpray Defeated B"] = {
460219,
},
["Important NPC [DNT]"] = {
460231,
},
["沖上海岸"] = {
460233,
460236,
},
["[DNT] Summon Pit Crew"] = {
460237,
460238,
473643,
},
["[DNT] Noggenfogger's Recommendation"] = {
460242,
460243,
468883,
},
["[DNT] Bungee Jump Summon"] = {
460244,
460274,
460384,
460441,
},
["[DNT] Bungee Jump Ride"] = {
460245,
},
["[DNT] Create Recommendation"] = {
460246,
},
["迷霧之幕"] = {
460250,
},
["砂礫風暴"] = {
460251,
},
["<DNT> Invisible then Fade In [Earth]"] = {
460252,
},
["[DNT] Gain Review Cards"] = {
460253,
},
["索取食客評論卡"] = {
460255,
},
["[DNT] Bungee Jump Beam"] = {
460256,
460270,
},
["[DNT] Create Diner Card"] = {
460257,
460260,
},
["取回評論卡"] = {
460259,
},
["無情怒火微粒"] = {
460261,
460263,
460272,
},
["[DNT] fog field visual"] = {
460264,
},
["<DNT> Invisible - Teleport FX on cast then Fade In [Earth]"] = {
460268,
},
["升龍掃"] = {
460276,
460280,
},
["[DNT] Aemyra Gossip Reply"] = {
460279,
460284,
460292,
460293,
460294,
460295,
460296,
460297,
460299,
460300,
460301,
460302,
},
["[DNT] Stealth field Progress"] = {
460283,
},
["探究者的獎賞"] = {
460285,
460823,
460824,
460825,
460826,
460829,
460830,
460831,
473218,
1246363,
},
["[DNT] Stealth field Activation"] = {
460287,
},
["投擲鐵錘"] = {
460298,
460303,
460304,
},
["[DNT] 11.0 Z1 - Max Level - Fight Circle Chosen - Kor (RPS)"] = {
460307,
},
["[DNT] Ride Abandoned Minecart"] = {
460317,
},
["[DNT] Despawn Bungee Target Summon"] = {
460326,
},
["[DNT] Orweyna Bat Form Transform"] = {
460334,
1234234,
1234240,
},
["Pick Vehicle Seat Checking Creator [DNT]"] = {
460337,
},
["劇毒滲流"] = {
460347,
460348,
},
["過度偏執微粒"] = {
460356,
460357,
463502,
},
["虛無衰退"] = {
460358,
},
["飛掠之躍迴避"] = {
460361,
},
["次元界限"] = {
460378,
},
["逆火反彈"] = {
460386,
},
["召喚歐薇娜"] = {
460397,
460398,
1264634,
},
["瓦里安‧烏瑞恩裝束"] = {
460404,
},
["[DNT] Bungee Jump Cooldown"] = {
460405,
},
["局勢已經改變了"] = {
460410,
},
["滾回你老家去！"] = {
460411,
},
["[DNT] Interrogation Aura"] = {
460412,
},
["[DNT] In cave Entrance"] = {
460414,
},
["[DNT] Abandon Bungee and Jump"] = {
460419,
},
["(DNT) Complete Objectives, Clear Props"] = {
460421,
},
["束縛蛛網邊緣"] = {
460425,
},
["機油"] = {
460429,
},
["碾碎！"] = {
460430,
},
["Dissolve (DNT)"] = {
460434,
},
["[DNT] Found Scrapes"] = {
460437,
},
["賭豪！"] = {
460444,
},
["[DNT] Red Exclamation"] = {
460451,
},
["啟動B.I.R.D."] = {
460463,
},
["關閉B.I.R.D."] = {
460467,
},
["挑釁之手"] = {
460468,
463161,
463164,
},
["千鈞擊"] = {
460472,
},
["(DNT) Complete Objectives, Clear Props 2"] = {
460479,
},
["(DNT) Complete Objectives, Clear Props 3"] = {
460483,
},
["投擲材料"] = {
460484,
460832,
460834,
1214692,
1214701,
},
["(DNT) Ingredients Credit"] = {
460488,
1214710,
},
["E.N.H.A.N.C.E."] = {
460491,
},
["武器安全規範掃描"] = {
460493,
},
["上傳資料"] = {
460495,
},
["系統完整性指標"] = {
460497,
},
["De-Energize [DNT]"] = {
460498,
460919,
},
["桶子護甲"] = {
460518,
460519,
},
["偽裝桶"] = {
460520,
},
["黑手裝束"] = {
460524,
},
["竊盜打擊"] = {
460525,
},
["熔爐會燒死你們！"] = {
460526,
},
["[DNT] Maintenance"] = {
460528,
460617,
1304336,
},
["你就這點能耐嗎？"] = {
460530,
},
["燒啊！全都給我燒吧！"] = {
460532,
},
["耗盡的星輝"] = {
460536,
},
["古爾丹裝束"] = {
460538,
},
["消滅這些害蟲！"] = {
460539,
},
["變裝：奈幽蟲族"] = {
460540,
},
["變裝：機語者"] = {
460541,
},
["讓末日開始吧！"] = {
460542,
},
["非法拋光"] = {
460544,
},
["費倫裝束"] = {
460546,
},
["攜帶扳手"] = {
460547,
},
["在聖光之中，我們合而為一"] = {
460548,
},
["馬上現身！"] = {
460549,
},
["杜洛坦裝束"] = {
460552,
},
["[DNT] RP Chat Bubble on Turalyon"] = {
460554,
},
["Lok-Narash！"] = {
460558,
},
["太魯莽了…"] = {
460559,
},
["凱爾薩斯裝束"] = {
460563,
},
["小孩子的把戲"] = {
460564,
},
["只是一時的挫敗"] = {
460565,
},
["阿薩斯裝束"] = {
460570,
},
["三倍燼釀"] = {
460571,
460579,
460606,
},
["感受霜之哀傷的飢渴…"] = {
460572,
},
["你還能支持多久？"] = {
460573,
},
["希望破滅…"] = {
460574,
},
["堅強的戰鬥山貓"] = {
460575,
},
["提里奧裝束"] = {
460578,
},
["你必須成為…灰燼使者…"] = {
460580,
},
["救…我…"] = {
460581,
},
["罪惡真菌"] = {
460584,
},
["普崔希德教授服裝"] = {
460586,
},
["大夥聽著，超級好消息！"] = {
460588,
},
["真出乎意料！"] = {
460589,
},
["機械瓦解"] = {
460603,
},
["無人看管的違禁品"] = {
460604,
},
["[DNT] Cosmetic - Drink In Chair"] = {
460611,
},
["卡爾洛斯‧地獄吼裝束"] = {
460626,
},
["我是無敵的"] = {
460627,
},
["我要你的命"] = {
460628,
},
["[DNT] Kill Tracker Visual"] = {
460634,
},
["老陳‧風暴烈酒裝束"] = {
460644,
},
["孩子們！冷靜一點！"] = {
460645,
},
["喔，已經到啦？"] = {
460646,
},
["要滾囉！"] = {
460647,
},
["蘭斯卡特船長"] = {
460655,
460678,
460679,
465886,
465894,
},
["[DNT] Cosmetic Aura"] = {
460662,
460667,
460924,
460929,
467781,
467853,
467858,
1224651,
1224652,
1224686,
1227651,
1263896,
1270401,
1270410,
1270415,
1270417,
1270433,
1275628,
1275629,
1277253,
1277254,
1287457,
1301086,
},
["凍爆投擲"] = {
460668,
1214847,
1223814,
1239307,
},
["超級大爆炸！"] = {
460669,
460781,
460854,
460867,
472664,
473524,
473526,
1221452,
1221454,
},
["要適可而止"] = {
460681,
},
["安杜因‧烏瑞恩裝束"] = {
460682,
},
["召喚管理員"] = {
460689,
},
["救命！"] = {
460691,
},
["這就是你的代價！"] = {
460695,
},
["寰宇幻影指示"] = {
460696,
},
["寰宇幻影指示（移動）"] = {
460702,
},
["這太過份了！"] = {
460704,
},
["貝恩‧血蹄裝束"] = {
460705,
},
["黯角裝束"] = {
460706,
},
["[DNT] Cover Summon Caretaker"] = {
460707,
},
["我們最好繼續移動"] = {
460708,
},
["我們會一起驅逐你的黑暗力量！"] = {
460709,
},
["薩魯法爾裝束"] = {
460710,
},
["我們才是卡林多真正的力量"] = {
460711,
},
["我年紀大了，沒空跟你胡鬧"] = {
460712,
},
["泰蘭妲裝束"] = {
460714,
},
["敵人會嚐到我們的怒火"] = {
460715,
},
["Elune-adore"] = {
460716,
},
["我們會殺光他們"] = {
460717,
},
["麥格尼裝束"] = {
460718,
},
["Send Event, trigger spell with delay [DNT]"] = {
460719,
460721,
},
["我需要我的錘子"] = {
460722,
},
["感覺不妙啊…"] = {
460723,
},
["為艾澤拉斯而戰"] = {
460729,
},
["有什麼消息？"] = {
460730,
},
["伯瓦爾裝束"] = {
460731,
},
["召喚石縛者"] = {
460732,
},
["[DNT] Cover Summon Stonebound"] = {
460733,
},
["召喚地下工人"] = {
460734,
},
["[DNT] Cover Summon Deeps Worker"] = {
460735,
},
["召喚保安官"] = {
460736,
},
["[DNT] Cover Summon Peacekeeper"] = {
460737,
},
["召喚工匠"] = {
460738,
},
["[DNT] Cover Summon Artisan"] = {
460739,
},
["召喚風暴飛騎"] = {
460740,
},
["[DNT] Cover Summon Stormrider"] = {
460741,
},
["召喚機語者"] = {
460743,
},
["[DNT] Cover Summon Machine Speaker"] = {
460744,
},
["召喚文物管理員"] = {
460745,
},
["[DNT] Cover Summon Archivist"] = {
460746,
},
["召喚芙誓者"] = {
460747,
},
["[DNT] Cover Summon Freysworn"] = {
460748,
},
["[DNT] Candle King Ambushes Player at Dungeon - Cancel"] = {
460775,
},
["[DNT] Summon Enzo"] = {
460777,
},
["[DNT] Maintain Summon: Enzo"] = {
460778,
},
["[DNT] Biker Wall Aura"] = {
460780,
},
["[DNT] Player Out of Bounds"] = {
460785,
},
["[DNT] Hologram On"] = {
460786,
1303003,
},
["[DNT] Delayed Torch Activation"] = {
460792,
},
["立體影像發射器"] = {
460796,
},
["Theater Troupe: CANCEL FALLBACK TIMER Aura [DNT]"] = {
460801,
},
["Update Zone Auras [DNT]"] = {
460810,
},
["[DNT] Skip Level Up Campaign"] = {
460816,
},
["歐薇娜的印記"] = {
460817,
},
["發現獎賞"] = {
460818,
},
["[DNT] Cosmetic Aura - Blood Smash"] = {
460828,
460833,
},
["造型之風"] = {
460841,
},
["[DNT] Skip Level Up Campaign + Launch Bread Crumb"] = {
460843,
},
["Cauldron Explosion (DNT)"] = {
460849,
},
["[DNT] Summon Sandworm"] = {
460853,
},
["[DNT] Rocket Shooter"] = {
460855,
1215472,
1215476,
},
["[DNT] Nerubian Cosmetic Aura"] = {
460857,
},
["Surveillance Target [DNT]"] = {
460861,
},
["Enhance Enable [DNT]"] = {
460870,
},
["Beach Trigger [DNT]"] = {
460874,
},
["Platform Trigger [DNT]"] = {
460875,
},
["Cave Trigger [DNT]"] = {
460876,
},
["[DNT] Match Minigame Visuals"] = {
460877,
},
["[DNT] Glow - All Classes"] = {
460882,
},
["[DNT] Heroes of Old Bronze Shader"] = {
460888,
},
["過熱線圈"] = {
472938,
},
["召喚惡魔獵犬（MA）"] = {
460897,
},
["戰隊銀行遠距抑制器"] = {
460905,
465226,
},
["<DNT> On Task"] = {
460908,
},
["<DNT> Start Job"] = {
460911,
460915,
},
["Learn Warband Bank Distance Inhibitor (DNT)"] = {
460917,
465207,
},
["不規則編織"] = {
460920,
},
["<DNT> Cancel Task"] = {
460921,
},
["[DNT] Cosmetic Blood Pool"] = {
460934,
1304333,
},
["與博學行者阿洲交談"] = {
460935,
474136,
1215622,
},
["退出故事漫遊"] = {
460937,
467538,
472432,
1271818,
1285819,
},
["[DNT] Data Bank"] = {
460943,
},
["艾澤萊晶岩脈"] = {
460944,
},
["開採艾澤萊晶岩"] = {
460945,
460946,
},
["[DNT] Data Brain"] = {
460947,
},
["[DNT] Check Paladins"] = {
460948,
},
["[DNT] Check Mages"] = {
460949,
},
["[DNT] Class Check Success"] = {
460950,
},
["[DNT] Check Warriors"] = {
460951,
},
["[DNT] Check Rogues"] = {
460952,
},
["[DNT] Check Hunters"] = {
460953,
},
["[DNT] Check Warlocks"] = {
460954,
},
["[DNT] Check Druids"] = {
460955,
},
["[DNT] Check Shamans"] = {
460956,
},
["[DNT] Check Priests"] = {
460957,
},
["[DNT] Boss Emote Passed Points 0 @ 300 yds"] = {
460958,
},
["[DNT] Spawn Warning"] = {
460959,
},
["升級戰役略過"] = {
460971,
1279190,
1291689,
},
["暗襯背心甲"] = {
460973,
460985,
},
["希奧塔裝束"] = {
460978,
},
["需不需要來點茶？"] = {
460979,
},
["真沒禮貌！"] = {
460980,
},
["戴納瑟斯裝束"] = {
460981,
},
["不祥笑聲"] = {
460982,
},
["哈哈，看看是誰來了？"] = {
460983,
},
["複製技能組"] = {
460986,
},
["(DNT) Water Elemental - Summon"] = {
460987,
},
["[DNT]Kill everything"] = {
460993,
},
["Jaina Summons Water Elemental [DNT]"] = {
460994,
},
["[DNT] Teleport to Zee-Zee Start Location"] = {
460995,
},
["怒西昂裝束"] = {
460996,
},
["好，我們就快點做個了結吧"] = {
460997,
},
["[DNT] Teleport + Fade to Black"] = {
460998,
468192,
468307,
},
["呃，泥巴跑進我的靴子了，好噁心！"] = {
460999,
},
["[DNT] Energy Override"] = {
461000,
},
["(DNT) Maintain Water Elemental"] = {
461001,
},
["諾茲多姆裝束"] = {
461002,
},
["找時間再說吧"] = {
461003,
},
["時間寶貴，勇士"] = {
461004,
},
["卡雷苟斯裝束"] = {
461007,
},
["想得美！"] = {
461009,
},
["晴空萬里，乘風翱翔"] = {
461010,
},
["爐石大作戰 - 接受"] = {
461011,
},
["Screen Effect - Abandon ZZ Vehicle and Return [DNT]"] = {
461012,
},
["Cosmetic - Reading - Upper Only [DNT]"] = {
461014,
},
["Dark Iron From Above - Abandon [DNT]"] = {
461015,
},
["控制水元素"] = {
461016,
},
["故事節點"] = {
461017,
},
["[DNT] Skip NO - Brann Response"] = {
461023,
},
["泡泡噴泉/聖物囤積者"] = {
461024,
},
["[DNT] Skip YES - Brann Response"] = {
461025,
},
["(DNT) Summon Raging Gemsplitter"] = {
461026,
},
["號召"] = {
461044,
},
["(DNT) Ping Elemental"] = {
461045,
},
["轉出勝利！"] = {
461060,
471720,
472102,
472180,
472181,
472182,
},
["安靜沉思"] = {
461063,
},
["操作員蠟燭"] = {
461066,
},
["偵測到騙子！"] = {
461068,
464776,
},
["獎勵：電擊和烈焰"] = {
461083,
464772,
},
["獎勵：電擊和炸彈"] = {
461091,
464801,
},
["珍娜裝束"] = {
461094,
},
["你們自找的"] = {
461095,
},
["泡泡噴泉"] = {
461096,
},
["獎勵：硬幣和電擊"] = {
461101,
464809,
},
["晃蕩大橋"] = {
461118,
461119,
467091,
},
["遺失恩賜"] = {
461122,
},
["Cone of Webs - Silken Chain Weaver copy [DNT]"] = {
461136,
},
["Alleria's Void Portal [DNT]"] = {
461149,
},
["[DNT] Eye VFX"] = {
461157,
},
["[DNT] Eye Gouge"] = {
461159,
461160,
461161,
461162,
},
["[DNT] Lufsela speaks in unison"] = {
461169,
},
["(DNT) Kill Credit Repair Refiners"] = {
461171,
},
["聖物囤積者"] = {
461175,
461182,
461184,
461186,
461204,
},
["獎勵：烈焰和炸彈"] = {
461176,
464804,
},
["第2階段開始法術"] = {
461194,
},
["第3階段開始法術"] = {
461195,
},
["阿努巴拉許充能P2"] = {
461198,
},
["[DNT]11.0 Battle Pet Items and Unlock"] = {
461199,
},
["紡紗者塔卡茲充能P2"] = {
461200,
},
["紡紗者塔卡茲充能P3第一迴圈"] = {
461201,
},
["[DNT] Cancel Glow"] = {
461210,
},
["[DNT] Pre-Event Cosmetic Visuals"] = {
461211,
464093,
},
["阿努巴拉許充能P3"] = {
461212,
},
["紡紗者塔卡茲充能P3第二迴圈"] = {
461213,
},
["[範本]UI事件敬酒"] = {
461222,
},
["Light (DNT)"] = {
461234,
},
["召喚湧現"] = {
461236,
},
["兇惡的小蜘蛛鑽出"] = {
461238,
},
["(DNT) Kill Credit: Memento Placed"] = {
461255,
},
["Summon Boats (DNT)"] = {
461259,
},
["腦力激盪"] = {
1215423,
1217227,
},
["真理必勝"] = {
461273,
},
["Low Power Aura [DNT]"] = {
461274,
},
["Explode [DNT]"] = {
461275,
473755,
},
["Carrying Towels [DNT]"] = {
461286,
1304326,
},
["自由解放"] = {
461287,
461471,
1256761,
},
["Emote Kneel Proto Ram [DNT]"] = {
461296,
},
["攜帶廢料"] = {
461310,
},
["廢料收集器"] = {
461311,
},
["丟擲廢料"] = {
461315,
474438,
},
["[DNT] Fighting"] = {
461319,
},
["[DNT] Scrap VFX"] = {
461320,
},
["拾取廢料"] = {
461321,
},
["Start Conversation: Khadgar and Jaina Summon Boats (DNT)"] = {
461331,
},
["(DNT) Kill Credit: Player Picked Items"] = {
461332,
},
["派瑞斯火炬"] = {
461356,
},
["Complete Tracking Quest"] = {
461360,
461363,
461364,
461405,
461406,
461426,
461484,
462392,
462393,
462403,
462674,
463352,
463353,
},
["Apply Phase [DNT]"] = {
461380,
},
["Cosmic Simulacrum Ping (Damage)"] = {
461385,
},
["獎勵：烈焰和硬幣"] = {
464806,
},
["暴風城"] = {
461393,
470994,
},
["獎勵：硬幣和炸彈"] = {
461395,
464810,
},
["[DNT][DNT] Sad Face Aura"] = {
461398,
},
["[DNT] UI Event Toast"] = {
461399,
461400,
461410,
461411,
461412,
461413,
461414,
461415,
461416,
1215264,
1215293,
1215294,
1215295,
1215296,
1215297,
1215298,
1215299,
1215300,
1215301,
1215302,
1215303,
},
["Campaign [DNT]"] = {
461417,
},
["[DNT] Bounty Rumor - Completion"] = {
461418,
},
["[DNT] Bounty Rumor - Accept"] = {
461419,
},
["[DNT] Espionage Rumor - Accept"] = {
461420,
},
["[DNT] Espionage Rumor - Completion"] = {
461421,
},
["[DNT] Disruption Rumor - Accept"] = {
461422,
},
["[DNT] Disruption Rumor - Completion"] = {
461423,
},
["Convoy Conversation Timer [DNT]"] = {
461427,
},
["Quest Convo Push [DNT]"] = {
461428,
},
["Stagshell Pheromones - Triggered [DNT]"] = {
461429,
},
["Flyer Pheromone - Triggered [DNT]"] = {
461430,
},
["(DNT) Items Placed Kill Credit"] = {
461435,
},
["KC：與諾博斯談話"] = {
461436,
},
["免費的蠟"] = {
461440,
},
["Debug Vehicle Power [DNT]"] = {
461441,
},
["多恩諾加傳送門"] = {
461443,
},
["正在閱讀小冊子"] = {
466422,
},
["(DNT) Toss Spanner Credit"] = {
461449,
},
["(DNT) Toss Bolts Credit"] = {
461450,
},
["紅寶石碎片"] = {
461451,
},
["(DNT) Carry Kaja Credit"] = {
461452,
},
["Speed Bonus [DNT]"] = {
461455,
},
["Conditioned Kneel [DNT]"] = {
461468,
},
["爆炸性逃脫"] = {
461472,
461473,
},
["滾動的垃圾"] = {
461479,
461536,
464733,
465344,
465434,
465621,
465622,
465623,
465624,
465625,
465742,
465744,
465745,
465746,
465840,
465842,
467736,
1217684,
1217686,
1218325,
1218326,
1218327,
},
["[DNT] Nola's Last Wish"] = {
461483,
},
["培育毒藥"] = {
461501,
461504,
461950,
},
["小菌帽孢子"] = {
461488,
},
["撿起炸彈"] = {
461494,
},
["撿起哥布之手信標"] = {
461495,
},
["撿起特斯拉"] = {
461497,
},
["拉動繩索"] = {
461503,
},
["Flame [DNT]"] = {
461509,
},
["Mushroom Visual [DNT]"] = {
461514,
},
["Water Visual [DNT]"] = {
461527,
},
["被看到了！"] = {
461539,
},
["垃圾堆"] = {
461545,
464850,
464853,
464856,
464859,
},
["解除武裝"] = {
461547,
},
["[DNT] Entry Sound"] = {
461548,
},
["更多垃圾"] = {
461549,
},
["[DNT][DNT] Detect Sad Face Aura"] = {
461550,
},
["雅立史卓莎裝束"] = {
461556,
},
["要心懷希望"] = {
461557,
},
["我的行為算是恐龍家長嗎？"] = {
461558,
},
["你好"] = {
461559,
},
["你看不出來嗎？"] = {
461560,
},
["希瓦娜斯裝束"] = {
461561,
},
["還真方便"] = {
461562,
},
["我們會讓聯盟跪地求饒"] = {
461563,
},
["Alyx Zone [DNT]"] = {
461568,
},
["[DNT] Achievement Dummy"] = {
461573,
},
["奈幽空中運輸控制"] = {
461583,
},
["地育恩澤"] = {
461584,
461589,
},
["Corpse Catcher Teleport [DNT]"] = {
461585,
},
["Corpse Catcher Trigger [DNT]"] = {
461586,
},
["啊，忠誠的英雄"] = {
461592,
},
["我箭無虛發"] = {
461593,
},
["Mix Noggenfogger Deluxe Convo [DNT]"] = {
461595,
},
["該跑的時候不跑"] = {
461597,
},
["我知道該做什麼"] = {
461599,
},
["編目員完成"] = {
461603,
461609,
461610,
461611,
465617,
465618,
465619,
465620,
},
["Kill Credit - Basalteous"] = {
461612,
},
["艱辛的戰鬥"] = {
461639,
},
["(DNT) Summon Jazz Mokkitz"] = {
461732,
},
["[DNT] Despawn Enzo"] = {
461745,
},
["加特林魔杖"] = {
461757,
461759,
},
["R.P.G.G."] = {
461780,
461790,
461792,
1216038,
1216039,
1216040,
},
["Jump! (DNT)"] = {
461786,
},
["[DNT][DNT] Fear Face Aura"] = {
461794,
},
["[DNT][DNT] Mad Face Aura"] = {
461795,
},
["恐懼雕紋"] = {
461799,
461831,
461846,
},
["縮小！"] = {
1249009,
},
["[DNT][DNT] Detect Mad Face Aura"] = {
461802,
},
["[DNT][DNT] Detect Fear Face Aura"] = {
461803,
},
["[DNT][DNT] Need Item Aura"] = {
461804,
},
["[DNT][DNT] Detect Need Item Aura"] = {
461806,
},
["(DNT) Instakill T0"] = {
461811,
},
["織網炸彈檢查器"] = {
461832,
},
["(DNT) De-Summon QG Jazz"] = {
461835,
},
["[DNT] Whispers of Xal'atath"] = {
461837,
},
["相位昏迷"] = {
461838,
464121,
},
["Trigger Stun [DNT]"] = {
461840,
},
["[DNT]Xal'atath Keystone Start"] = {
461847,
},
["每週活動"] = {
461848,
1239744,
},
["[DNT] Summon Ooze"] = {
461871,
},
["滲液注入"] = {
461876,
},
["斧擊"] = {
461882,
},
["發射箭矢！"] = {
461883,
461912,
},
["操縱弩砲"] = {
461887,
},
["遮蔽"] = {
461890,
461908,
469970,
1257880,
},
["締結合約"] = {
461898,
},
["Credit Validation [DNT]"] = {
461901,
462651,
},
["[DNT]Xal'atath Timer Failed"] = {
461909,
},
["已裝填"] = {
461911,
},
["呼叫腐蝕箭"] = {
461915,
},
["薩拉塔斯的交易：晉升者"] = {
461916,
461918,
461930,
461936,
1272893,
},
["[DNT]Xal'Atath Dissolve In"] = {
461952,
461987,
},
["呼叫霜片箭"] = {
461954,
},
["呼叫鋒銳箭"] = {
461955,
},
["腐蝕箭"] = {
461963,
462024,
462551,
471178,
},
["[DNT] 11.0 Raid - Sound Squisher"] = {
461965,
471295,
},
["精準打扮"] = {
461967,
},
["取消淡出 + 淡入（直到取消為止）"] = {
461969,
},
["[DNT]Xal'Atath Dissolve Out"] = {
461979,
461988,
},
["戰隊合約"] = {
461991,
},
["[DNT] Hardhead Mole Defeated Cosmetic"] = {
461995,
},
["[DNT][DNT] You've Got Mail Aura"] = {
461996,
},
["[DNT][DNT] Detect You've Got Mail Aura"] = {
461997,
},
["[DNT] Jetpack Flames"] = {
462000,
},
["霜片箭"] = {
462025,
462608,
471179,
},
["鋒銳箭"] = {
462018,
462026,
462607,
471180,
},
["(DNT) Weaken Enemy Spell Override"] = {
462019,
},
["阿茲-卡罕特的低語"] = {
462028,
462029,
},
["地城"] = {
462046,
1242420,
},
["Cosmetic Zaps [DNT]"] = {
462047,
},
["暗潮碎石"] = {
462051,
},
["Kill Credit: Queen Ansurek"] = {
462054,
},
["日火蠟燭"] = {
462057,
},
["冒泡的真菌花培養物"] = {
462121,
},
["花瓣粉末"] = {
462122,
},
["窒息之光"] = {
462129,
},
["跪地導引"] = {
462133,
},
["抹殺（憐憫之擊）"] = {
462140,
462239,
462240,
},
["能量衰退"] = {
462147,
},
["磨練動作"] = {
462152,
},
["Grant Healthstone [DNT]"] = {
462157,
},
["召喚神權"] = {
462170,
},
["[DNT] Cover Summon Ordained"] = {
462171,
},
["[DNT][DNT] Happy Face Aura"] = {
462217,
},
["[DNT][DNT] Detect Happy Face Aura"] = {
462218,
},
["剔骨（憐憫之擊）"] = {
462241,
462242,
462243,
},
["黑血釋放"] = {
462267,
463897,
464604,
464605,
464610,
464612,
464616,
},
["攜帶腐蝕箭"] = {
462269,
},
["攜帶霜片箭"] = {
462270,
},
["攜帶鋒銳箭"] = {
462271,
},
["[DNT] Gun"] = {
462284,
},
["Corpse Phase Viewer Aura [DNT]"] = {
462288,
},
["Corpse Phase Enabler Aura [DNT]"] = {
462290,
},
["[DNT][DNT] Needs Information Aura"] = {
462291,
},
["[DNT][DNT] Detect Needs Information Aura"] = {
462292,
},
["Trigger Phase Trap"] = {
462296,
462297,
462298,
462304,
},
["卡雷苟斯的鏡像"] = {
462300,
},
["[DNT]Place Retainer - Dog"] = {
462301,
},
["[DNT][DNT] 95.0 - Housing - Summon Dog Aura (RPS)"] = {
462303,
},
["非表象之境"] = {
462306,
},
["為倖存者占卜"] = {
462313,
},
["Arachnophobia Confirmation [DNT]"] = {
462315,
},
["小退潮"] = {
462336,
},
["小漲潮"] = {
462338,
},
["[DNT] Finale Client Scene - will watch cutscene kill credit"] = {
462339,
},
["賽斯的飾環"] = {
468666,
},
["Ambush! (DNT)"] = {
462343,
},
["活體岩漿"] = {
469764,
},
["炸彈與鎖鏈"] = {
462347,
462436,
462437,
462451,
},
["賦予晶鑄大鍋"] = {
462350,
},
["元素抗性"] = {
462368,
462568,
},
["相位陷阱"] = {
462382,
1246577,
},
["奈幽巴華服進度追趕"] = {
462389,
462390,
},
["[DNT] Kill Credit - Progress Bar"] = {
462406,
464959,
465103,
465257,
},
["[DNT]Q01 Proxy Convo"] = {
462421,
},
["[DNT]Q01 Accept Convo & Event Push"] = {
462427,
},
["[DNT] Gain Renown Rank"] = {
462431,
},
["Seahorn Credit [DNT]"] = {
462432,
462433,
},
["第一卓越者"] = {
462440,
},
["出類拔萃"] = {
462443,
},
["[DNT] Cancel Prismatic Codex"] = {
462444,
},
["[DNT]Despawn self"] = {
462447,
},
["RestartQuest [DNT]"] = {
462452,
},
["反應結界"] = {
462454,
462477,
462479,
},
["[DNT] Earthen Metal Bar Cosmetic Aura"] = {
462456,
},
["[DNT]Q04 Copters Destroyed"] = {
462458,
},
["企業家有限公司"] = {
462465,
464720,
},
["[DNT] General - Level 5 Unlock"] = {
462466,
},
["[DNT] General - Level 6 Unlock"] = {
462468,
},
["[DNT] General - Level 7 Unlock"] = {
462470,
},
["[DNT] General - Level 8 Unlock"] = {
462471,
},
["[DNT] Vizier - Level 5 Unlock"] = {
462473,
},
["[DNT] Vizier - Level 6 Unlock"] = {
462474,
},
["[DNT] Vizier - Level 7 Unlock"] = {
462475,
},
["[DNT] Vizier - Level 8 Unlock"] = {
462476,
},
["Benatauk Zone [DNT]"] = {
462483,
},
["Nerubian Flyers Scene Static (DNT)"] = {
462487,
},
["[DNT] Weaver - Level 5 Unlock"] = {
462490,
},
["[DNT] Weaver - Level 6 Unlock"] = {
462491,
},
["[DNT] Weaver - Level 7 Unlock"] = {
462492,
},
["[DNT] Weaver - Level 8 Unlock"] = {
462493,
},
["[DNT] Ready to Interact"] = {
462496,
},
["晶紅贈禮"] = {
462499,
},
["灌魔鐵的能量"] = {
462500,
},
["[DNT] Summon Inventor"] = {
462502,
},
["[DNT] Maintain Summon Inventor"] = {
462503,
},
["[DNT] Cancel Summon Inventor"] = {
462507,
},
["黑暗禱言"] = {
462640,
462663,
464291,
472235,
},
["[DNT][DNT] Hearts"] = {
462512,
},
["獸群狂嚎"] = {
462515,
},
["Cancel Rats Transform [DNT]"] = {
462524,
},
["海床巨神海蛇的黃水晶"] = {
462963,
},
["傳說跳越者的黃水晶"] = {
462962,
},
["宇宙破裂"] = {
462554,
},
["無戰鬥消除"] = {
462544,
},
["[DNT] Can Start Q05 Conversation"] = {
462550,
},
["[DNT] Start Q05 Conversation"] = {
462557,
},
["11.1 - LS03 - Ping Humphrey for Rat Transform Conv [DNT]"] = {
462559,
},
["[DNT] High Hollows NPC Convo Proximity"] = {
462571,
},
["暮光高地傳送門"] = {
462573,
1244524,
},
["11.1 - LS03 - Ping Alley Rat for Gossip Response [DNT]"] = {
462574,
},
["[DNT]Q06 Proxy Convo"] = {
462575,
},
["潔白之水"] = {
462587,
},
["模組大小80%"] = {
462591,
},
["模組大小60%"] = {
462592,
},
["預備專家金礦"] = {
462595,
},
["[DNT] In RP Combat"] = {
462597,
},
["Breakable WA2HIdle"] = {
462601,
},
["模組大小20%"] = {
462602,
},
["[DNT] Arena Leash Trigger"] = {
462604,
},
["11.1 - LS03 - Ping Objective Rat for Quest Complete [DNT]"] = {
462606,
},
["來啊，小魚！"] = {
462612,
},
["可裝填弩砲"] = {
462613,
},
["Signal Flare Cosmetic"] = {
462616,
},
["心醉神迷"] = {
462617,
},
["銀月城傳送門"] = {
462618,
1234255,
1258128,
1262778,
1286187,
},
["伸入傳送門"] = {
462625,
462731,
},
["Reduce Size - Cosmetic - Kevin Is Hungry"] = {
462626,
},
["茉艾拉的角色扮演對話泡泡（MMD）"] = {
462629,
},
["熱狗串"] = {
462641,
},
["籠罩黑暗"] = {
462642,
462646,
463441,
463443,
},
["[DNT] Arena Leash Cosmetics"] = {
462645,
},
["[DNT] Dummy Cosmetic Aura (KGR)"] = {
462648,
471261,
},
["[DNT]Shield"] = {
462662,
1279221,
},
["[DNT]Despawn Explosion"] = {
462669,
},
["薩拉塔斯的交易：虛無之縛"] = {
462670,
462671,
462828,
463409,
463410,
1263417,
1263419,
1263422,
},
["奪蠟"] = {
462672,
462676,
},
["Aqua Beam [DNT]"] = {
462680,
},
["滅絕水晶"] = {
462681,
463693,
463703,
463704,
463705,
463770,
464002,
465532,
474316,
474324,
},
["聯絡小維克"] = {
462682,
},
["Disoriented (DNT)"] = {
462688,
},
["自發爆炸"] = {
462690,
462706,
},
["與艾澤拉斯交流"] = {
462694,
462702,
463302,
},
["[DNT] Applying Honey Salve - Sound"] = {
462703,
},
["小維克退場"] = {
462705,
},
["豐沃的蠟脈"] = {
462732,
462738,
462749,
462751,
},
["注血打擊"] = {
462735,
},
["(DNT) Complete Objectives, Clear Portals"] = {
462740,
},
["斯卡汀群"] = {
462743,
},
["Alice Grillspark Name [DNT]"] = {
462745,
},
["頻率之怒"] = {
462747,
},
["岩石形體"] = {
462756,
462809,
},
["覆體凍寒"] = {
462762,
},
["極地暴風雪"] = {
462764,
462767,
},
["茉艾拉的角色扮演對話泡泡（MDH）"] = {
462766,
},
["燃燒之光試煉"] = {
462783,
},
["麥格尼的角色扮演對話泡泡（MDH）"] = {
462769,
},
["勘測光束"] = {
462770,
462771,
},
["故障的防禦砲塔"] = {
462772,
462794,
462795,
},
["Note Read Credit"] = {
462773,
},
["閱讀…"] = {
462774,
},
["Targeting Trigger (DNT)"] = {
462775,
462777,
462789,
1232063,
},
["強化灌魔"] = {
462796,
},
["Send Event (DNT)"] = {
462798,
1236997,
1240346,
},
["驅散變形術"] = {
462801,
},
["Create Kaja Can [DNT]"] = {
462805,
},
["輔臣的威儀"] = {
462806,
},
["織絲者的天才"] = {
462810,
},
["[DNT] Quiet Suicide"] = {
462812,
1232041,
},
["[DNT] Player Detection"] = {
462819,
1217757,
},
["將軍的壁壘"] = {
462821,
462823,
},
["粉碎甲殼"] = {
462822,
1279516,
1280275,
1318607,
1318613,
1318618,
},
["Breakable WAGuardStand 02"] = {
462825,
},
["0.x.x - Quest - Template - Uproot Interact (Copy Me) [DNT]"] = {
462829,
},
["炎魔的護盾"] = {
462836,
},
["Cosmetic - WABound02 (With Shackles) Breakable"] = {
462837,
},
["育母的屏障"] = {
462842,
},
["巫妖王的壁壘"] = {
462849,
},
["永恆元素"] = {
462867,
},
["女王的寶庫"] = {
462874,
},
["Abandon Titan Contaiment [DNT]"] = {
462876,
},
["召喚帥氣的克羅格"] = {
462878,
},
["帥氣的克羅格"] = {
462880,
},
["秘法糾纏"] = {
462884,
},
["Cemetery Override (DNT)"] = {
462886,
},
["[DNT] Arcane Dome"] = {
462888,
1273122,
},
["[DNT] Idol Active But Mounted"] = {
462889,
},
["建立要塞：神兵武器(聯盟)"] = {
462919,
},
["建立要塞：神兵武器(部落)"] = {
462920,
},
["[DNT] Medpack"] = {
462930,
},
["投擲治療包"] = {
462931,
},
["[DNT] Area Triggers"] = {
462945,
1267071,
},
["[DNT] Run Detection"] = {
462946,
},
["貝爾加的產物"] = {
462966,
},
["巨人打擊"] = {
462974,
466824,
},
["黑血灌注"] = {
462998,
},
["蠟母礦脈"] = {
463015,
463016,
463017,
463018,
463019,
463020,
463023,
},
["已獲得普通獎勵"] = {
463021,
},
["Kill Credit to Party [DNT]"] = {
463046,
},
["Kill Credit to Self [DNT]"] = {
463047,
},
["轟燃猛擊"] = {
463052,
},
["碎鋼榴彈"] = {
463055,
},
["嗜血笑聲"] = {
463058,
463061,
464996,
},
["混亂強化"] = {
463062,
},
["忠誠"] = {
463070,
1246099,
1247773,
},
["[DNT] You've done it now"] = {
463072,
},
["世界之魂微粒"] = {
463076,
463089,
},
["撼地衝鋒"] = {
463081,
463084,
463088,
463093,
463094,
463099,
},
["[DNT] Form Bounds Trigger"] = {
463091,
},
["[DNT] Applying Elemental Salve - Sound"] = {
463097,
},
["[DNT] Find Friend"] = {
463106,
463107,
},
["施放佇列：奧丹姆文物"] = {
463114,
},
["Meadery Transition [DNT]"] = {
463147,
},
["施放佇列：布萊恩的史詩蛋"] = {
463151,
},
["襲擊之鍊"] = {
463153,
},
["卡罕提挖掘場"] = {
463166,
},
["風之漩渦"] = {
463170,
},
["Mana Bomb Channel - Scroll  (DNT)"] = {
463172,
},
["[DNT] Artifact Fragments Found"] = {
463174,
},
["雄蟲翻轉"] = {
463176,
},
["(DNT) Mana Bomb Puzzle Solved"] = {
463180,
},
["集體轟炸"] = {
463184,
},
["[DNT] Attempt Dig"] = {
463187,
},
["[DNT] See"] = {
463188,
},
["[DNT] Dig"] = {
463189,
},
["施放佇列：上古武器之油"] = {
463197,
},
["迷霧保衛者"] = {
463208,
},
["遠征戰利品"] = {
463212,
463213,
},
["破壞殼體"] = {
463216,
463222,
},
["風之門"] = {
463225,
},
["Abandon Vehicle and Return [DNT]"] = {
463226,
},
["施放佇列：格里芬汀的作戰韁繩"] = {
463234,
},
["(DNT) Kill credit: Artifacts Destroyed"] = {
463235,
},
["迷霧結界"] = {
463256,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - INSIDE BAY 2. PING BACK TO VEHICLE"] = {
463237,
},
["Inside Bay - Teleport and Screen Effect [DNT]"] = {
463238,
},
["主要技能冷卻"] = {
463240,
463241,
},
["蒸汽加速"] = {
463243,
463246,
},
["協助歐薇娜"] = {
463259,
463279,
463282,
463284,
463421,
1219529,
},
["正在協助歐薇娜"] = {
463260,
463280,
463281,
463283,
},
["Play Video [DNT]"] = {
463263,
474079,
},
["[DNT] Reward Credit: Wave 5"] = {
463264,
},
["[DNT] Reward Credit: Wave 10"] = {
463266,
},
["[DNT] Reward Credit: Wave 15"] = {
463267,
},
["[DNT] Reward Credit: Wave 20"] = {
463268,
},
["解鎖合約"] = {
463271,
},
["Nature Cosmetic [DNT]"] = {
463277,
},
["[DNT] Terrors of Old Bronze Shader"] = {
463286,
},
["[DNT] Pre-Event Cosmetic Visuals (Boss)"] = {
463287,
},
["[DNT] Kel'Thuzad Spawn In"] = {
463288,
},
["[DNT] Chromie Cast Cosmetic"] = {
463289,
},
["[DNT] No Fall Damage"] = {
463290,
1237185,
},
["[DNT] Collect Projection"] = {
463291,
},
["[DNT] Player Choice"] = {
463296,
1225212,
},
["熱能"] = {
463297,
463298,
463300,
464310,
464313,
465710,
},
["[DNT] Complete Quest"] = {
463305,
463306,
463309,
},
["[DNT] Weave-Rat Cache Complete"] = {
463314,
},
["Shutdown Personal Phase"] = {
463319,
},
["Orweyna Roots Spell Maintain [DNT]"] = {
463321,
463337,
},
["歐薇娜儀式"] = {
463333,
463340,
},
["技能：織繭"] = {
463343,
},
["城市傳聞"] = {
463344,
463372,
463385,
},
["費洛蒙：貴族谷"] = {
463345,
463386,
},
["[DNT]Cancel Orweyna Summon Aura"] = {
463347,
},
["織絲者的要求"] = {
463348,
},
["惡名的回報"] = {
463349,
463378,
463390,
},
["發現AI目標"] = {
463350,
},
["世界增益效果：織絲者的天才"] = {
463354,
},
["織絲者的傳承"] = {
463355,
},
["坐騎：寡婦的地底爬蛛"] = {
463358,
},
["頭銜：絲詠者"] = {
463359,
},
["間諜大師的斷裂絲線"] = {
463360,
},
["世界增益效果：織絲者的指導"] = {
463361,
},
["[DNT] Create Trait Config"] = {
463363,
463566,
463567,
1278802,
1279717,
1279726,
1284177,
1291789,
},
["強烈情緒藥水"] = {
463364,
},
["真相藥水"] = {
463368,
},
["菈夏南"] = {
463369,
463398,
},
["測試標記"] = {
463370,
},
["技能：沉重火藥"] = {
463371,
},
["費洛蒙：絲軸"] = {
463374,
},
["寶藏：遺忘的紀念碑"] = {
463375,
},
["將軍的命令"] = {
463376,
},
["世界增益效果：將軍的方陣"] = {
463377,
},
["世界增益效果：將軍的壁壘"] = {
463379,
},
["將軍的信念"] = {
463380,
},
["坐騎：傳承地底爬蛛"] = {
463381,
},
["頭銜：阿努"] = {
463382,
},
["地穴領主的斷裂絲線"] = {
463383,
},
["技能：不穩定化合物"] = {
463384,
},
["寶藏：卡罕提挖掘場"] = {
463387,
},
["輔臣的懇求"] = {
463388,
},
["世界增益效果：輔臣的機智"] = {
463389,
},
["世界增益效果：輔臣的威儀"] = {
463391,
},
["輔臣的決心"] = {
463392,
},
["坐騎：宮廷地底爬蛛"] = {
463393,
},
["頭銜：輔臣之手"] = {
463394,
},
["執行官的斷裂絲線"] = {
463395,
},
["[DNT] Zone Aura: Data Clean Up"] = {
463401,
468567,
1217006,
},
["岩石復活裝置"] = {
463405,
474679,
},
["Cosmetic - Teleport - Bomb (Bigger)"] = {
463411,
},
["壞猴子"] = {
463427,
463431,
464124,
},
["[DNT] Confirmation"] = {
463450,
463451,
463452,
463453,
463454,
},
["Enrage Countdown Hidden Aura [DNT]"] = {
463456,
},
["11.1 - LS03 - Ping Alice the Rat for Non Rat Gossip Response [DNT]"] = {
463458,
},
["無序之巔"] = {
463459,
},
["Has Aura 01 - Crystal (DNT)"] = {
463460,
},
["混亂易傷"] = {
463461,
},
["Cancel Aura - 01 - Crystals (DNT)"] = {
463463,
},
["震地易傷"] = {
463464,
},
["[DNT] Flag quest"] = {
463467,
},
["[DNT] Fog Cave Teleport Safety"] = {
463468,
},
["[DNT] Dodge"] = {
463474,
},
["Has Aura 02 - Necklace (DNT)"] = {
463476,
},
["[DNT][DNT] Remove Beans from Inventory"] = {
463477,
},
["Has Aura 03 - Notes (DNT)"] = {
463478,
},
["Cancel Aura - 02 - Necklace (DNT)"] = {
463479,
},
["Cancel Aura - 03 - Notes (DNT)"] = {
463480,
},
["海員帽紀念品"] = {
463483,
},
["[DNT] Gray Exclamation"] = {
463485,
},
["Cancel Aura - All Props (DNT)"] = {
463494,
},
["[DNT] Button"] = {
463511,
},
["[DNT] Flavor - Holding Ingot"] = {
463521,
},
["稜彩祝福"] = {
463525,
},
["晶紅祝福"] = {
463526,
463528,
},
["[DNT] Earthen Pitchfork Shoveling"] = {
463527,
},
["[DNT] Flavor - Holding Gem"] = {
463530,
},
["Flex! [DNT]"] = {
463532,
},
["伸展！"] = {
463533,
},
["黑曜祝福"] = {
463534,
},
["[DNT] Inspect Gem"] = {
463535,
},
["[DNT] Incorrect"] = {
463538,
463727,
},
["[DNT] Alarm Visual"] = {
463540,
},
["翡翠祝福"] = {
463541,
463542,
},
["[DNT]Kordac Energy"] = {
463544,
},
["蒼藍祝福"] = {
463545,
},
["<DNT> Flag Tracking Quest"] = {
1243964,
1277864,
1277865,
1277866,
1277867,
},
["[DNT] Update Name"] = {
463575,
},
["顯示經驗值欄位"] = {
463583,
},
["Health Balancer [DNT]"] = {
463601,
},
["[DNT] UI Dummy Spell"] = {
463614,
},
["咖啡"] = {
463616,
},
["織絲者的珍寶"] = {
463619,
},
["召喚躁動的小石岩"] = {
463630,
},
["Delete Items (DNT)"] = {
463635,
463636,
},
["蒸汽免疫"] = {
463637,
},
["元素重生"] = {
463642,
},
["拉倒這尊奢華的雕像"] = {
463646,
1213781,
1224128,
},
["Void Stealth [DNT]"] = {
463647,
},
["Statue Kill Credit [DNT]"] = {
463648,
},
["Dummy Ping - Current Target [DNT]"] = {
463650,
1217465,
},
["AICast - Current Target [DNT]"] = {
463651,
1217466,
},
["[DNT] Coward Trigger"] = {
463653,
},
["Summon Hot Air Balloon [DNT]"] = {
463654,
1217467,
},
["Summon Aysa [DNT]"] = {
463655,
1217488,
},
["[DNT] Flag"] = {
463656,
464263,
464264,
464265,
464266,
1302814,
1302828,
1302855,
},
["[DNT] Unflag"] = {
463657,
1218065,
},
["察覺"] = {
463658,
},
["將軍的珍寶"] = {
463659,
},
["Reverse Cast Ride Vehicle, Seat 2 [DNT]"] = {
463660,
1217471,
},
["[DNT]Affix Version Picker"] = {
463662,
},
["[DNT] Silithus Skybox"] = {
463666,
},
["輔臣的珍寶"] = {
463668,
},
["Play Conversation (DNT)"] = {
463671,
},
["輸入序列"] = {
463672,
470840,
470841,
},
["把它拉倒！"] = {
463675,
},
["[DNT]Enemy Targeter"] = {
463687,
},
["Vehicle Ride - Dummy Ping [DNT]"] = {
463688,
1217468,
},
["Vehicle Ride - Teleport [DNT]"] = {
463689,
1217492,
},
["[DNT]Orb Summoner"] = {
463690,
},
["地雷偵測 - 浮現"] = {
463696,
},
["[DNT] Treasure Found"] = {
463702,
},
["9"] = {
463714,
463723,
},
["[DNT] Kill Drone"] = {
463729,
},
["凝結血塊"] = {
463730,
},
["(DNT) Jaina Summons Boats"] = {
463735,
},
["[DNT] RP Chat Bubble on Moira"] = {
463739,
},
["被激怒！"] = {
463742,
},
["Reverse Cast Ride Vehicle, Seat 3 [DNT]"] = {
463744,
1217472,
},
["Reverse Cast Ride Vehicle, Seat 4 [DNT]"] = {
463745,
1217477,
},
["[DNT] Profession Table"] = {
463747,
463783,
463788,
463791,
463792,
463793,
463794,
463795,
},
["[DNT] NPC Cast Cosmetic - Transform"] = {
463751,
},
["井噴"] = {
463753,
},
["Shrink Spark Missile Cover Targeting (DNT)"] = {
463759,
},
["Shrink Spark Missile Periodic Trigger (DNT)"] = {
463761,
},
["Accept Gazlowe Quests [DNT]"] = {
463763,
},
["Turn In Both Bilgewater Quests [DNT]"] = {
463764,
},
["執行套件"] = {
463769,
463899,
},
["薩拉塔斯的交易：湮滅"] = {
463774,
463927,
463928,
},
["Skiffrider Knockback Area [DNT]"] = {
463776,
},
["閃電重擊"] = {
463798,
1217918,
},
["(DNT) Spanner Carry Credit"] = {
463801,
},
["(DNT) Hold Down Ray Gun"] = {
463802,
},
["召喚躁動的岩石"] = {
463807,
},
["Arms Execute FX Test"] = {
463814,
463815,
},
["Fury Execute FX Test"] = {
463816,
463818,
},
["Fury Execute Off-Hand FX Test"] = {
463817,
},
["雷鼓齊射"] = {
463840,
463900,
463909,
463910,
463912,
463913,
466224,
},
["Bird Scanning [DNT]"] = {
463857,
},
["Summon Chen [DNT]"] = {
463862,
1217489,
},
["Summon Li Li [DNT]"] = {
463863,
1217490,
},
["[DNT] Construct Table"] = {
463878,
},
["[DNT] Numbers"] = {
463879,
},
["攜帶卡迦邁"] = {
463880,
},
["拿著射線槍"] = {
463882,
},
["[DNT] Anima Echo"] = {
463885,
},
["崩壞之頂"] = {
463891,
},
["[DNT] Summon Maru"] = {
463915,
},
["[DNT] Maintain Summon: Maru"] = {
463916,
},
["Ping Release [DNT]"] = {
463917,
465974,
},
["殘留電流"] = {
463919,
},
["Generic - Scale NPC by 50%"] = {
463920,
},
["Generic - Scale NPC by 20%"] = {
463921,
},
["測試鑽鑿"] = {
463922,
},
["故事漫遊選擇"] = {
463923,
},
["[DNT] Quest Start"] = {
463924,
469904,
469905,
469906,
469907,
469908,
469909,
469910,
469911,
469912,
469913,
469914,
},
["開始薩拉塔斯"] = {
463926,
463932,
467482,
467493,
472434,
472435,
1214051,
1285470,
1285737,
1285749,
1285850,
},
["回去找克羅米"] = {
463934,
463935,
463937,
463938,
472149,
},
["辛布爾的靈活費洛蒙"] = {
463940,
463954,
},
["[DNT] Teleport to Tirisfal"] = {
463941,
473061,
},
["故事漫遊"] = {
463943,
467444,
467445,
1216497,
},
["[DNT] Orweyna Transform to Bat"] = {
463953,
},
["Boss Emote [DNT]"] = {
463959,
463982,
463985,
463986,
464491,
1213861,
1222935,
1225628,
1225866,
1233031,
1237845,
1250560,
1269332,
1271236,
1271262,
},
["Hot Dog! [DNT]"] = {
463962,
},
["Periodic Emotes [DNT]"] = {
463963,
463964,
},
["[DNT] Orweyna Transform to Normal"] = {
463969,
},
["噓"] = {
463976,
463978,
463979,
},
["[DNT] Teleport to Nyalotha"] = {
463980,
473065,
},
["響應徵召"] = {
463984,
1232933,
1290448,
},
["[DNT] Scenario - On Added"] = {
463990,
},
["分散式否決"] = {
463992,
464030,
},
["掉落的封包"] = {
463994,
464712,
},
["Check for Player Distance (DNT)"] = {
463998,
},
["Trigger Play Scene Delay [DNT]"] = {
464017,
1225409,
1305915,
},
["Proc Test (DNT)"] = {
464026,
},
["B.I.R.D.監視中"] = {
464032,
464039,
},
["Fungal Footpads (DNT)"] = {
464033,
},
["掃描進行中"] = {
464034,
464042,
},
["破碎時間"] = {
464115,
},
["Goblin Crate Hold [DNT]"] = {
464048,
},
["Delayed Convo [DNT]"] = {
464053,
464054,
},
["[DNT] Trash Pile"] = {
464058,
464842,
},
["[DNT] Correct"] = {
464061,
1219426,
},
["魯賓斯坦之刺"] = {
464064,
},
["[DNT] Conveyor Weapon FX Test"] = {
464066,
464068,
464085,
},
["(DNT) Throw Spanner Dummy"] = {
464072,
},
["[DNT] Conveyor Weapon Cannon FX Test"] = {
464074,
464075,
464076,
},
["(DNT) Throw Spanner Collect"] = {
464078,
},
["(DNT) Throw Bolt Dummy"] = {
464079,
},
["(DNT) Throw Bolt Collect"] = {
464080,
},
["扔熱狗"] = {
464082,
},
["扔漢堡"] = {
464083,
},
["<DNT> teleport"] = {
464089,
},
["Wind Tunnel Visuals"] = {
464092,
464290,
464292,
464318,
464326,
464355,
1219306,
},
["(DNT) Replace Shrunk! with Partially Shrunk"] = {
464094,
},
["Knocked Out [DNT]"] = {
464095,
},
["[DNT]Q05 Cache Proxy Convo"] = {
464096,
},
["[DNT] Lorewalking Icon"] = {
464097,
},
["Carry Target Visual (Circle + Arrow) [DNT]"] = {
464098,
},
["Burger! [DNT]"] = {
464100,
},
["[DNT] Skyriding Treasure Test (DELETE ME WHEN DONE)"] = {
464103,
},
["幫忙喬爾‧熱炮"] = {
464104,
},
["幫忙柯爾‧熱炮"] = {
464105,
},
["<DNT> Cancel Auras"] = {
464107,
},
["力量之沙"] = {
464111,
464118,
},
["巨龍群島傳送門"] = {
464117,
464137,
},
["噪音汙染"] = {
464120,
465570,
465573,
465795,
1216986,
1221226,
1221236,
},
["下顎爆炸"] = {
464140,
469452,
},
["蛋白石礦場接受"] = {
464143,
},
["[DNT]Reinforced"] = {
464144,
},
["[DNT]Vicious Bite"] = {
464152,
},
["Maintain Summon - Aysa [DNT]"] = {
464160,
464161,
},
["Maintain Summons - Aysa and Ji [DNT]"] = {
464162,
464864,
},
["[DNT] Dissolve Test"] = {
464177,
},
["[DNT] Worldsoul Memory Score Aura"] = {
464178,
},
["[DNT] Add 3 Points to Worldsoul Memory Score"] = {
464184,
},
["Counter Block [DNT]"] = {
464186,
},
["[DNT] Add 5 Points to Worldsoul Memory Score"] = {
464190,
},
["[DNT] Add 10 Points to Worldsoul Memory Score"] = {
464193,
},
["[DNT] Targeting Functionality Test Pt1 (DELETE ME)"] = {
464195,
},
["[DNT] Worldsoul Memory Reward"] = {
464196,
},
["蘆瑟菈的重播對話泡泡"] = {
464197,
},
["[DNT] Add 1 Point to Worldsoul Memory Score"] = {
464201,
},
["一捆合約藏寶圖"] = {
464202,
464203,
464204,
},
["[DNT]Q013 Proxy Convo"] = {
464207,
},
["[DNT] RP Chat Bubble on Dagran in Vault of Mem"] = {
464211,
},
["[DNT] RP Chat Bubble on Merrix at Coreway"] = {
464213,
},
["Kill Credit and Push ActionSet [DNT]"] = {
464215,
},
["[DNT] Clean Up Worldsoul Memory Reward"] = {
464216,
},
["觸發相位陷阱"] = {
464217,
464221,
},
["Kaja Beam [DNT]"] = {
464237,
},
["Event + Convo [DNT]"] = {
464239,
},
["火熱垃圾"] = {
464249,
},
["[DNT] Stay Awhile"] = {
464252,
1224876,
1225770,
1250233,
},
["火箭鑽頭"] = {
464261,
},
["[DNT][DNT] Rep with Roasts and Boasts"] = {
464272,
},
["刺中槍靶"] = {
464273,
},
["KC: Joust Target [DNT]"] = {
464276,
},
["鼴鼠戰騎"] = {
464278,
464295,
464314,
},
["Season Widget (DNT)"] = {
464281,
1283626,
1283644,
1283675,
1283685,
},
["[DNT] No Placer Facing"] = {
464283,
},
["[DNT] Teleport to BfA"] = {
464284,
466484,
466485,
473062,
473063,
},
["軟泥猛擊"] = {
464285,
464336,
},
["[DNT] Weapons Stockpile Stalker"] = {
464293,
464303,
},
["[DNT] GO"] = {
464316,
},
["[DNT] RESET"] = {
464317,
},
["[DNT]Kneel and Use - 2s"] = {
464321,
},
["刺中軟泥"] = {
464322,
},
["[DNT]Carry Barrel"] = {
464323,
},
["Carry Barrel [DNT]"] = {
464324,
1253507,
},
["[DNT]Carry Torch"] = {
464325,
},
["[DNT] Jetpack Cosmetics"] = {
464328,
},
["無形"] = {
464749,
1219457,
1240080,
1259073,
1260502,
1302132,
},
["爆炸衝擊"] = {
464382,
1215025,
},
["熾炎破片"] = {
464392,
},
["電磁整頓"] = {
464399,
},
["[DNT] Durability Checker"] = {
464400,
},
["Highlight Aura (DNT)"] = {
464419,
},
["號令光環"] = {
464425,
464426,
},
["射擊火線"] = {
464431,
466658,
466663,
467419,
467423,
469940,
469943,
469944,
},
["Premonition (DNT)"] = {
464432,
},
["[DNT] High Durability"] = {
464433,
},
["[DNT] Medium Durability"] = {
464434,
},
["[DNT] Low Durability"] = {
464435,
},
["Cosmetic Sleep [DNT]"] = {
464440,
1223526,
},
["奧格瑪"] = {
464441,
470995,
},
["小型垃圾堆"] = {
464447,
},
["[DNT] Haulbot Helmet"] = {
464454,
},
["[DNT] Anima Echo - No Fade"] = {
464455,
},
["[DNT][DNT] Rep with Lillistrasza"] = {
464457,
},
["Feeding Insurance [DNT]"] = {
464458,
},
["[DNT] Light"] = {
464461,
464462,
464463,
464464,
464465,
1280938,
1318299,
},
["越界飛彈"] = {
464471,
1216288,
},
["[DNT] Anima Echo Area"] = {
464472,
},
["烈焰符號"] = {
464475,
472812,
},
["電擊符號"] = {
464476,
472813,
},
["號角齊鳴"] = {
464479,
468360,
},
["硬幣符號"] = {
464482,
472811,
},
["裝載輸送帶"] = {
464483,
},
["炸彈符號"] = {
464484,
472809,
},
["(DNT) Knockback Self"] = {
464490,
1216098,
},
["凝結倦怠"] = {
464510,
},
["[DNT] A Winner Is You"] = {
464511,
},
["KC: Mole-nure [DNT]"] = {
464519,
},
["[DNT] Has Rope"] = {
464520,
},
["[DNT] Statue Interact"] = {
464521,
},
["吸取唾沫"] = {
464526,
},
["KC: Polish Treasure [DNT]"] = {
464524,
},
["將軍的戰旗"] = {
464533,
},
["[DNT]Ping Lumberjack"] = {
464535,
},
["Catalyst Widget (DNT)"] = {
464537,
},
["搏擊挑戰"] = {
464539,
465131,
465134,
1214484,
1214496,
1230946,
1230947,
},
["機械岡島傳送門"] = {
464540,
},
["DNT Beledar's Blessing"] = {
464545,
},
["Shrink Spark Missile Cover (DNT)"] = {
464543,
},
["搏擊勝利"] = {
464544,
},
["瑪卓薩斯傳送門"] = {
464547,
1215143,
},
["否定符號"] = {
464549,
},
["Vehicle Ride - Fade to Black [DNT]"] = {
464550,
1217491,
},
["電擊消亡"] = {
464552,
},
["電擊圖示"] = {
464554,
472095,
},
["Open Delves Page (DNT)"] = {
464557,
1281718,
1281719,
1281720,
1284068,
1295047,
},
["刷毛"] = {
464561,
},
["[DNT] Clear Hint Credit - Day 2"] = {
464562,
},
["號令死者"] = {
464563,
464565,
464567,
464568,
},
["腳尖斬擊"] = {
464570,
},
["Dance Aura (DNT)"] = {
464578,
},
["Hobgoblin Kaja Hold [DNT]"] = {
464580,
},
["短槍轟擊"] = {
464581,
},
["不可靠的哥布林破浪者"] = {
464582,
},
["Spotlight [DNT]"] = {
464583,
},
["音雲"] = {
464584,
1213817,
},
["Spotlight Small [DNT]"] = {
464585,
},
["[DNT] Echoes Visible Aura"] = {
464596,
},
["[DNT] Cancel: Echoes Visible Aura"] = {
464598,
},
["[DNT]Complete Tracking Quest"] = {
464599,
},
["長槍衝鋒"] = {
464600,
},
["烈酒炸彈"] = {
464601,
},
["[DNT][DNT] Remove Sacks from Inventory"] = {
464602,
},
["[DNT] Take Ring"] = {
464603,
},
["[DNT] Surveying Override"] = {
464606,
465358,
},
["Cosmetic - Chef Hat [DNT]"] = {
464617,
},
["丟紙條"] = {
464632,
},
["丟小刀"] = {
464635,
},
["旋轉滾輪"] = {
464648,
464654,
464656,
464680,
464681,
464683,
464684,
464685,
464686,
464867,
465314,
465315,
465316,
465317,
465819,
465984,
473492,
1214554,
1214561,
1215918,
},
["等待生效"] = {
464649,
},
["繼續"] = {
464652,
},
["烈焰滾輪"] = {
464660,
},
["盛怒塑像"] = {
464661,
464662,
464664,
464665,
464693,
464694,
464695,
464777,
464778,
464781,
464782,
464783,
464784,
464785,
464786,
464787,
464788,
464789,
464790,
464791,
464792,
464793,
464794,
464795,
},
["11.1 - LS03 - Q05 Ping Humphrey Quest Complete [DNT]"] = {
464663,
},
["電擊滾輪"] = {
464668,
},
["硬幣滾輪"] = {
464670,
},
["炸彈滾輪"] = {
464671,
},
["挑戰尖叫"] = {
464672,
},
["否定滾輪"] = {
464674,
},
["Bakar Pup Summon [DNT]"] = {
464676,
469916,
},
["狂怒滾輪"] = {
464677,
},
["Channel: Carry Potion  [DNT]"] = {
464678,
},
["Alice Note Read Credit [DNT]"] = {
464687,
},
["Carry Dog Toy [DNT]"] = {
464688,
},
["護送清理"] = {
464691,
},
["金代幣"] = {
464698,
},
["魔像離線"] = {
464699,
},
["熱氣球"] = {
464704,
464706,
},
["黃金票券"] = {
464705,
},
["重置滾輪"] = {
464707,
},
["飛騰中隊"] = {
464708,
},
["野蠻頭錘"] = {
464710,
},
["[DNT]Ping Danath and Faerin"] = {
464713,
},
["[DNT]Danath Walk Kill Credit"] = {
464714,
},
["瑞普斯努多"] = {
464721,
},
["絲凱吉‧燼砰"] = {
464722,
},
["Ethereal Teleport Out [DNT]"] = {
464724,
},
["銳利脊刺"] = {
464739,
},
["[DNT] Crystal Fragment"] = {
464740,
},
["啟動滾輪"] = {
464742,
},
["清空滾輪"] = {
464745,
},
["拔出"] = {
464746,
468294,
468295,
1270894,
},
["拔出鏟子"] = {
464747,
468227,
468230,
},
["[DNT] Echo Trail Aura"] = {
464751,
},
["瑞普斯努多的緩落術"] = {
464752,
468262,
},
["召集船員"] = {
464753,
},
["中隊 - 停用"] = {
464754,
},
["中隊 - 啟用"] = {
464755,
},
["怨毒低鳴"] = {
464757,
},
["夥伴"] = {
464758,
464759,
},
["[DNT]Ping Danath"] = {
464760,
},
["[DNT]Aura to See Danath"] = {
464762,
},
["[DNT]Cancel Danath Aura"] = {
464763,
},
["[DNT]Ping Danath CLone"] = {
464770,
},
["[DNT]Ping Faerin"] = {
464774,
464832,
},
["接受死亡一擊"] = {
464807,
464813,
},
["施展死亡一擊"] = {
464811,
464952,
464979,
468504,
468596,
},
["金礦的逃脫輪車"] = {
464814,
464816,
465218,
465220,
471556,
473079,
},
["[DNT] Kill and Knockback from Dest"] = {
464815,
464818,
464823,
464828,
},
["戰利品雷達"] = {
464820,
},
["Target Ping [DNT]"] = {
464821,
},
["擊敗斯卡莫拉克"] = {
464824,
},
["大型垃圾堆"] = {
464826,
466006,
},
["擊敗E.D.N.A."] = {
464827,
},
["[DNT] Grant Quest from Gossip"] = {
464830,
},
["Root [DNT]"] = {
464838,
1239344,
1270519,
},
["暗融騎兵"] = {
464843,
464845,
1219508,
1219509,
},
["暗融追擊機甲"] = {
464844,
464846,
},
["往後看"] = {
464848,
},
["往前看"] = {
464849,
470961,
470962,
},
["[DNT] Doomsplosive"] = {
464857,
},
["棄置的末日炸藥"] = {
464858,
464863,
1217977,
},
["Maintain Summon - Ji [DNT]"] = {
464860,
464861,
},
["[DNT] Emote"] = {
464866,
1258373,
1258374,
1258375,
1258756,
1258758,
1258759,
1258760,
1258774,
1284951,
1286126,
1292329,
1292330,
1292331,
1298160,
1298162,
1298163,
1298169,
1298170,
1298171,
1298173,
1298174,
1298175,
1298178,
1298179,
1298180,
1298181,
1298186,
1298187,
1298188,
1298189,
1298190,
1298191,
1298192,
1298193,
1298194,
1298195,
1298196,
1298197,
1298198,
1298200,
1298201,
1298254,
1298255,
1298256,
1298259,
1298260,
1298275,
1298276,
1298283,
1298285,
1298286,
1298287,
1298310,
1298311,
1298316,
1298319,
1298320,
1298324,
1298342,
1298347,
1298350,
1298351,
1298352,
1298353,
1298354,
1298355,
1306442,
1306443,
1306444,
1306445,
1306446,
1315802,
1316090,
1316091,
1316095,
1316096,
1316282,
1316284,
1316285,
1316286,
1320884,
1320885,
1330342,
1330344,
1330347,
},
["注血穿心彈"] = {
464870,
464871,
},
["炸彈煙火"] = {
464875,
},
["Goblin Drink  KajaCola [DNT]"] = {
464878,
},
["蛛網之牆"] = {
464897,
},
["Goblin Sign hold [DNT]"] = {
464899,
},
["[DNT] Grip"] = {
464914,
},
["蘭莎‧暗裔"] = {
464927,
},
["強化之流"] = {
464934,
},
["可運作"] = {
464940,
},
["王威"] = {
464941,
464942,
},
["水晶位移"] = {
464953,
},
["[DNT] Complete Quest Nearby"] = {
464954,
},
["懇求幫忙"] = {
464955,
464956,
464957,
464964,
464965,
465002,
},
["Lucas TEST Spell [DNT]"] = {
464960,
},
["[DNT] Send Event - Q02a+b Completed"] = {
464962,
},
["Write Letter Sound [DNT]"] = {
464971,
},
["Disable (DNT)"] = {
464974,
},
["[DNT] Q03 Accept"] = {
464975,
},
["Goblin hold luggage [DNT]"] = {
464976,
},
["送出"] = {
464985,
464986,
},
["[DNT] Goblin Hold Broom + Sweep"] = {
464994,
},
["記錄"] = {
465001,
468209,
474054,
1221221,
1262502,
},
["記錄者相機"] = {
465004,
468058,
474055,
1221222,
},
["Conversation Aura: Exclaim>Laugh/Yes/No [DNT]"] = {
465008,
},
["爆炸性凝視"] = {
465009,
466491,
},
["Goblin hold luggage or sack [DNT]"] = {
465014,
},
["Goblin Hold Clipboard/notes/paper [DNT]"] = {
465020,
},
["Goblin Hold Clipboard/notes/paper + write [DNT]"] = {
465021,
},
["急切怒吼"] = {
465030,
465033,
},
["[DNT] Cleaning Rubble"] = {
465034,
},
["[DNT] Rat Tricks"] = {
465037,
465038,
465039,
465040,
},
["金雞母"] = {
465041,
},
["[DNT] Fortune Marker - 00 - Main"] = {
465044,
},
["[DNT] Fortune Marker - 01 - Suit: Air"] = {
465045,
},
["[DNT] Fortune Marker - 01 - Suit: Fire"] = {
465046,
},
["[DNT] Fortune Marker - 01 - Suit: Frost"] = {
465047,
},
["[DNT] Fortune Marker - 01 - Suit: Earth"] = {
465048,
},
["Aggro Radius [DNT]"] = {
465049,
},
["薩拉塔斯的交易：吞噬"] = {
465052,
465185,
465187,
},
["[DNT] Generic - Devourer Beam"] = {
465053,
},
["[DNT][DNT] Boss Emote at Self"] = {
465054,
},
["給他好看"] = {
465055,
465058,
},
["破甲重擊"] = {
465071,
465102,
},
["呼叫帝國守衛"] = {
465077,
465078,
465556,
465558,
},
["[DNT] AreaTrigger Visual"] = {
465104,
465227,
1287015,
1289988,
1294031,
1294520,
},
["[DNT] Skylance"] = {
465106,
465121,
},
["[DNT] Play Soundkit"] = {
465107,
1218251,
1224519,
1232217,
1242038,
1242077,
1291334,
},
["[DNT] War Tank Intro"] = {
465109,
},
["Ping Ringleader [DNT]"] = {
465113,
},
["HobGoblin KajaCola Hold [DNT]"] = {
465115,
},
["[DNT] Remove Reliquary Seal"] = {
465116,
},
["棍子上的老鼠"] = {
465125,
},
["土靈同盟種族"] = {
465129,
},
["熾炎波"] = {
465130,
465446,
465467,
470223,
470301,
471694,
1222312,
},
["長棍上的老鼠"] = {
465133,
},
["[DNT] Force Player Forward"] = {
465137,
},
["Eject Say [DNT]"] = {
465138,
},
["Dead Say [DNT]"] = {
465139,
},
["[DNT] Grilling"] = {
465142,
1224606,
},
["[DNT] Anima Echo v2"] = {
465143,
},
["[DNT] Conversation Ping - Longer Delay - Longer Range"] = {
465144,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT] Longer Delay -Longer Range"] = {
465145,
},
["正在放置誘餌…"] = {
465148,
},
["縮小裝置衝擊"] = {
465150,
470318,
1221353,
},
["11.1 - LS04 - Teleport Up from Sewer"] = {
465151,
},
["[DNT]Dummy Ping"] = {
465152,
},
["投擲縮小裝置"] = {
465153,
465154,
470319,
1221354,
},
["硬幣和炸彈"] = {
465156,
465158,
},
["烈焰和炸彈"] = {
465159,
465160,
},
["[DNT]Cave Stalker Trigger"] = {
465161,
},
["Warp (DNT)"] = {
465162,
465164,
},
["獨臂強盜"] = {
465163,
},
["盛大結局"] = {
465167,
},
["兇殘痛擊"] = {
465166,
465168,
465174,
465177,
465189,
465272,
1241058,
},
["[DNT]Drill Captain Say Random"] = {
465169,
},
["哥布林重力槍"] = {
465170,
465171,
},
["璀璨演出"] = {
469420,
},
["[DNT]Ingest Black Blood"] = {
465178,
},
["Goblin Push Cart [DNT]"] = {
465181,
},
["野豬突擊"] = {
465186,
465188,
},
["[DNT] Footprint Credit - South"] = {
465197,
},
["[DNT] Southern Trail Credit"] = {
465198,
},
["[DNT] Footprint Credit - North"] = {
465199,
},
["Convo Launcher [DNT]"] = {
465206,
468822,
},
["[DNT] Shahata Stealth"] = {
465208,
},
["Rescue Tenant [DNT]"] = {
465215,
},
["Goldmine's Totems [NYI]"] = {
465216,
465217,
},
["勇敢之賜"] = {
465222,
},
["鮮血之稅"] = {
465223,
1306199,
1306200,
1306305,
},
["音速轟爆"] = {
465232,
},
["[DNT]Accept Tour Kill Credit"] = {
465241,
},
["[DNT]Tour Credit 2"] = {
465242,
},
["[DNT]Ping Faerin Nials Danath and Brewston to Walk"] = {
465243,
},
["[DNT]Ping Brewston Faerin to Walk Tour 2"] = {
465244,
},
["重力倍化"] = {
465245,
465291,
465293,
},
["逆轉施法搭乘載具"] = {
465246,
},
["撕開腿部"] = {
465247,
},
["血紅回春"] = {
465249,
},
["Spell: 12.0 Housing - Prototype - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
465253,
},
["向蒙特‧加茲魯維回報"] = {
465254,
},
["向羅斯巴自我介紹"] = {
465255,
465409,
468194,
468202,
1223616,
},
["地基1 - 生成光環"] = {
465256,
},
["設定資料"] = {
467726,
467727,
467728,
467729,
469070,
469073,
469079,
469080,
469081,
469082,
472958,
472959,
472960,
472961,
472962,
473397,
474035,
474036,
474037,
474038,
474039,
474040,
474045,
474046,
474047,
474048,
474049,
474050,
474051,
1216578,
1216579,
1216580,
1216581,
1216582,
1216583,
1216584,
1216585,
1216586,
1216587,
1220454,
1220456,
1220457,
1220459,
1220460,
1220461,
1220462,
1220463,
1220464,
1220465,
1220466,
1220471,
1220473,
1220474,
1220475,
1220476,
1220477,
1220478,
1220479,
1220480,
1221118,
1221119,
1221120,
1221121,
1221122,
1221123,
1235989,
1253730,
1253737,
},
["血肉穿刺"] = {
465261,
465370,
},
["心臟射擊"] = {
465271,
},
["水壩之水"] = {
465279,
468261,
468975,
},
["搜尋違禁品"] = {
465282,
},
["[DNT] Summon Crab"] = {
465288,
},
["接住！"] = {
465297,
},
["[DNT] Summon Gnome"] = {
465299,
},
["[DNT] Clean-Up Bikes"] = {
465300,
},
["漏接球！"] = {
465302,
},
["展示布魯斯頓的徽印"] = {
465303,
},
["靠作弊獲勝！"] = {
465309,
},
["保鏢防護"] = {
465310,
},
["[DNT] Ping Bikers"] = {
465311,
},
["玩球"] = {
465312,
473391,
1217088,
},
["燒燙燙"] = {
465322,
465457,
},
["[DNT]Send Event - End of Tour Quest"] = {
465331,
},
["Maintain Summon - Mr. Crane [DNT]"] = {
465332,
465333,
},
["[DNT]Aura to See Brewston Leave"] = {
465334,
},
["[DNT]Cancel Brewston See Aura"] = {
465335,
},
["[DNT] Final Echoes Visible"] = {
465342,
},
["血腥劫難"] = {
465343,
},
["[DNT] Jump Up"] = {
465345,
},
["整頓"] = {
465346,
1218180,
},
["Maintain Summon - Jojo [DNT]"] = {
465348,
465349,
465350,
},
["在重生點內"] = {
465353,
},
["[DNT] Summon Earthen Barricade"] = {
465355,
},
["[DNT] Build Barricade"] = {
465356,
},
["每日預言"] = {
465357,
},
["[DNT] Attune Credit"] = {
465361,
},
["[DNT] Empower Credit"] = {
465364,
},
["蝗蟲詛咒"] = {
465369,
466166,
466181,
},
["閃擊手榴彈"] = {
465371,
465372,
465378,
},
["[ph] Tank Mechanic"] = {
465381,
465382,
465428,
465442,
465454,
465493,
},
["[DNT][DNT] Create Lawn Gnome"] = {
465383,
},
["瑞西緞帶"] = {
465386,
},
["集束飛彈"] = {
465387,
},
["[DNT] Ossirian Crystal"] = {
465390,
},
["[DNT] Jump Back 2 yd"] = {
465391,
},
["水晶虛弱"] = {
465392,
466087,
},
["[DNT]Cain Tubal Event"] = {
465393,
},
["[DNT]Sheryl Grantower Event"] = {
465394,
},
["[DNT]Jacob Davis Event"] = {
465395,
},
["[DNT]Lily Gilbreath Event"] = {
465396,
},
["[DNT]Luma Noss Event"] = {
465397,
},
["[DNT]Matthew Fernigold Event"] = {
465398,
},
["[DNT][DNT] Create Tea Set"] = {
465399,
},
["[DNT]Eleanor Furthson Event"] = {
465400,
},
["[DNT] Jump Forward 2 yd"] = {
465401,
},
["[DNT] Player in Boss Cave"] = {
465405,
},
["丟棄"] = {
1218638,
},
["快速建造"] = {
465407,
465408,
},
["Maintain G.O.L.E.M. [DNT]"] = {
465415,
465416,
},
["[DNT] Spawn Crystal"] = {
465419,
},
["高處優勢"] = {
465420,
1256574,
},
["[DNT] Summon Echo Surveyor"] = {
465422,
},
["[DNT] Attuning Credit"] = {
465423,
},
["[DNT] Attuning Force Demon Creator Cast"] = {
465425,
},
["投擲磚塊"] = {
465426,
},
["[DNT] World Quest Cooldown Aura"] = {
465427,
},
["朝我射擊"] = {
465429,
},
["[DNT] High Ground Cancel"] = {
465431,
1224904,
},
["連結機器"] = {
465432,
465482,
473182,
473186,
473187,
473195,
474667,
1215347,
1215348,
1223399,
1223402,
},
["[DNT] Pet Saver"] = {
465433,
1222084,
},
["[DNT][DNT] Added to Calendar"] = {
465435,
},
["[DNT] Jump to Chair"] = {
465436,
},
["[DNT] Q07a+b Complete Ping"] = {
465437,
},
["[DNT]Send Event - Faerin Tour Accept"] = {
465443,
},
["終極護甲二型"] = {
465444,
},
["[DNT]Faerin Tour Accept Phase Kill Credit"] = {
465445,
},
["[DNT]Pickpocket Pouch Kill Credit"] = {
465450,
},
["Summon Water and Earth Spirits [DNT]"] = {
465452,
},
["Shovel Proc Counter [DNT]"] = {
465458,
},
["鏟起垃圾"] = {
465460,
465465,
},
["廢棄開始"] = {
465473,
},
["歸還貴重品…"] = {
465475,
},
["[DNT]Cower Aura"] = {
465476,
467104,
},
["馴犬者之死"] = {
465477,
},
["[DNT]Ping Alveria to Fight"] = {
465479,
},
["[DNT] Riding the Bike"] = {
465480,
},
["[DNT] Bubbles Jump"] = {
465486,
},
["泡泡潰擊"] = {
465487,
},
["Dig through Trash [DNT]"] = {
465490,
465491,
},
["Fire Event [DNT]"] = {
465494,
465525,
465526,
},
["Energy Controller [DNT]"] = {
465498,
470046,
},
["狗仔隊攝影機"] = {
465500,
},
["記錄攝影機"] = {
465501,
1249945,
},
["[DNT]Faerin Caught Someone"] = {
465513,
},
["[DNT]Spar"] = {
465514,
},
["[DNT]Spar 1"] = {
465515,
},
["[DNT]Moving to Danath"] = {
465516,
},
["[DNT] Echo Surveyor Location Marker"] = {
465517,
},
["推桿"] = {
465519,
},
["Increment Objective [DNT]"] = {
465520,
1213283,
1213774,
1213801,
},
["準備推桿"] = {
465523,
},
["專心觀察"] = {
465524,
},
["球童木箱"] = {
465527,
},
["水晶讀數"] = {
465533,
466585,
466586,
},
["[DNT]Joseph Say Random"] = {
465535,
},
["<DNT> WoW Anniversary"] = {
465536,
},
["[DNT]Joseph Speak"] = {
465537,
},
["清理文書工作"] = {
465543,
},
["崩塌"] = {
465547,
},
["推球"] = {
465554,
},
["[DNT]Move Downstairs Kill Credit"] = {
465560,
},
["[DNT]Move Upstairs Kill Credit"] = {
465564,
},
["資助震顫窪地"] = {
465578,
},
["[DNT] Marty Throws Deed"] = {
465566,
},
["Goblin Eat Hot Dog [DNT]"] = {
465569,
},
["資助排水之地"] = {
465669,
},
["資助淹沒巢穴"] = {
465671,
},
["模組大小30%"] = {
465575,
},
["一桿進洞"] = {
465577,
465579,
},
["散落的報酬"] = {
465580,
465583,
473362,
473363,
473364,
473365,
473374,
473375,
},
["[DNT] Intro Quest Complete"] = {
465581,
},
["火爆大獎"] = {
465687,
465688,
465690,
},
["Goblin Drink Pineapple Tiki [DNT]"] = {
465598,
1214005,
1225304,
},
["電池放電"] = {
465599,
465602,
465603,
1216607,
1216610,
1216612,
},
["滾動！"] = {
465611,
},
["Destroy Item [DNT]"] = {
465613,
},
["誘捕射擊"] = {
465615,
1218635,
},
["[DNT]Throngus Unsheath"] = {
465632,
},
["<DNT> Daily Credit"] = {
465633,
465634,
465635,
465636,
465640,
470950,
470955,
470959,
1248217,
},
["[DNT] Dummy Cosmetic Aura - Mounted  (KGR)"] = {
465637,
},
["飄來飄去"] = {
465638,
},
["正在遊玩"] = {
465639,
},
["書"] = {
465654,
},
["播放場景[ETS]"] = {
465656,
},
["[DNT] Trash Delivery"] = {
465662,
465728,
465731,
465732,
},
["[DNT] Dump Trash"] = {
465665,
},
["[DNT] Ground Pick Up"] = {
465667,
},
["[DNT][DNT] Rep with Lillistrasza - No Hearts"] = {
465676,
},
["[DNT][DNT] Player Has Danced for Lilli"] = {
465677,
},
["[DNT][DNT] Gifted"] = {
465679,
},
["突襲檢查"] = {
465680,
465681,
},
["[DNT] Talk to Chromie"] = {
465689,
},
["挑戰模式 - 關閉週期性詞綴"] = {
465692,
},
["半龍人管理者 - 生成光環"] = {
465695,
},
["捕捉裝置"] = {
471229,
471338,
},
["半龍人影片"] = {
465698,
},
["食腐的呼喚"] = {
465705,
465707,
},
["AI Brain - Riding Vehicle (DNT)"] = {
465708,
1226335,
1226336,
1226337,
},
["Dracthyr Custodian - Spawn Aura - Alliance"] = {
465709,
},
["瓦特"] = {
465713,
},
["驚懼尖嘯"] = {
465718,
},
["水上行走祝福"] = {
465722,
},
["失諧之歌"] = {
465723,
},
["折磨之鍊"] = {
465724,
},
["堅定怒吼"] = {
465740,
465749,
},
["尖喙啄擊"] = {
465751,
},
["封印猛擊"] = {
465752,
},
["Stunner Cosmetic"] = {
465753,
},
["靜滯半龍人 - 生成光環"] = {
465756,
},
["甲殼結界"] = {
465758,
},
["Event if Still Upstairs [DNT]"] = {
465759,
},
["來陰的！"] = {
465761,
465769,
},
["[DNT]Fox Friends"] = {
465762,
},
["維護週期"] = {
465765,
},
["翻騰煤灰"] = {
465767,
},
["[DNT] Spawn Litterlings"] = {
465768,
},
["螃蟹之舞"] = {
465771,
},
["覆寫程序"] = {
465776,
465777,
467183,
},
["[DNT] Sniper Cosmetic"] = {
465778,
},
["擋鎖"] = {
465786,
465788,
465794,
},
["老虎機"] = {
465792,
466089,
466214,
466216,
466217,
466218,
},
["死咬不放"] = {
465796,
},
["完成返回目標"] = {
465800,
},
["毀滅魔法"] = {
465805,
},
["[PH] Hover Loop"] = {
465809,
},
["[PH] Hover Loop Cancel"] = {
465810,
},
["母性暴怒"] = {
465811,
},
["[DNT] Reset Factions"] = {
465812,
},
["鐮形順劈斬"] = {
465815,
},
["[DNT] Client - Dauntless Bombardment"] = {
465816,
},
["無懼發射"] = {
465817,
472311,
},
["Spawned (DNT)"] = {
465818,
},
["交火"] = {
465822,
465824,
465826,
},
["收線"] = {
465823,
465825,
},
["扭曲之血"] = {
465827,
467906,
467937,
},
["[DNT] Scenario - Generic Object Interact - Credit"] = {
465831,
},
["豬之堅毅"] = {
465832,
},
["巨力碰撞"] = {
465833,
465837,
465863,
465872,
465873,
468234,
469580,
469778,
469781,
469784,
469847,
470044,
473201,
473202,
1218441,
1219076,
1220626,
1220627,
1222074,
1222076,
},
["High Priest [DNT]"] = {
465834,
465987,
},
["Summon Ingredient Quest Giver [DNT]"] = {
465838,
},
["Maintain Ingredient Quest Giver [DNT]"] = {
465839,
},
["鬥蟹"] = {
465844,
465845,
},
["播放場景[ARS]"] = {
465846,
},
["彈殼"] = {
465847,
},
["[DNT] Temporal Distortion"] = {
465850,
467888,
1221671,
1235851,
},
["聚合血液"] = {
465862,
465866,
465867,
469088,
469092,
},
["[DNT] Start conversation"] = {
465868,
465892,
466057,
466257,
466321,
471277,
471278,
471279,
471280,
472425,
472426,
472807,
472879,
472945,
472969,
1218070,
1238280,
1262498,
1270387,
1272379,
1272449,
1286080,
1286259,
1286262,
1286412,
1286420,
1286979,
1287001,
1287052,
1287053,
1287308,
1287313,
1287340,
1287344,
1287346,
1287400,
1287467,
1291363,
1291364,
1292906,
1322752,
},
["阿拉希火砲"] = {
465869,
},
["Event if Player drops off before accepting quest [DNT]"] = {
465877,
},
["開始以太族"] = {
465880,
468532,
468534,
468535,
468536,
469036,
1214124,
},
["毀滅怒吼"] = {
465881,
},
["[DNT] Summon Beholder"] = {
465883,
},
["阿拉希雜耍之焰"] = {
465888,
466386,
1231504,
},
["[DNT][DNT] Roasts and Boasts Contribution"] = {
465890,
},
["[DNT] Check Death Knights"] = {
465895,
},
["[DNT] Check Monks"] = {
465896,
},
["[DNT] Check Demon Hunters"] = {
465897,
},
["[DNT] Check Evokers"] = {
465898,
},
["[DNT] - Destroy Item"] = {
465899,
465900,
466037,
466038,
},
["On Dance Proc (DNT)"] = {
465902,
465903,
},
["燃燒強風"] = {
465904,
466375,
467040,
467041,
469611,
472124,
1217795,
},
["[DNT] Despawn Oil and Smoke"] = {
465906,
},
["[DNT] Cosmic Void"] = {
465908,
},
["重力黏膠"] = {
465917,
},
["萬惡集束炸彈"] = {
466029,
466148,
467934,
1223862,
1223946,
1224115,
},
["重力之握"] = {
465942,
465950,
465951,
465955,
465958,
466048,
466051,
},
["燃燒上升氣流"] = {
466556,
},
["點燃的餘燼"] = {
467120,
472121,
},
["[DNT] Generic Large Creature Poof"] = {
465959,
},
["[DNT] Bronze Vertical Impact"] = {
465960,
},
["[DNT] Bronze Nova Low"] = {
465965,
},
["電池充能"] = {
465966,
},
["[DNT] Talking Head: Scenario"] = {
465970,
472129,
472131,
472132,
472134,
472135,
472136,
472137,
472138,
472139,
472140,
472141,
472142,
472143,
472144,
472145,
1215804,
1215805,
1215808,
1215811,
1215812,
},
["渦輪箭"] = {
465978,
465980,
466088,
466121,
1219724,
},
["幸運7滾輪"] = {
465983,
},
["環保"] = {
465989,
466763,
1214248,
1215326,
1223339,
},
["[DNT] Teleport to Netherstorm"] = {
465993,
},
["[DNT] Scrubbing"] = {
465995,
},
["[DNT] Fixate Enabled"] = {
465997,
},
["[DNT] Trigger Radius"] = {
466008,
},
["[DNT] Idol Disabled"] = {
466032,
},
["[DNT] Torch Disabled"] = {
466033,
},
["[DNT] Cap Disabled"] = {
466034,
},
["尊重劇場"] = {
466035,
},
["屍火"] = {
466045,
},
["集中怒濤"] = {
466050,
},
["布萊恩‧銅鬚"] = {
466052,
},
["Void Excursion [DNT]"] = {
466055,
},
["重力轉移"] = {
466056,
},
["召喚虛無之鏡"] = {
466059,
},
["超強勁火焰衝擊器"] = {
466068,
471703,
},
["召喚虛無裂片"] = {
466074,
},
["On Combat Proc (DNT)"] = {
466085,
466090,
466092,
1284750,
},
["Spell: 12.0 Housing - Prototype - NPCs Interact - Ad on Aura - Play with Dog (Hufton)"] = {
466099,
},
["鬃牛衝鋒"] = {
466101,
466102,
},
["紅色籌碼的防禦"] = {
466114,
466162,
466163,
466184,
466281,
466360,
466363,
466399,
466439,
466450,
466458,
466461,
466478,
},
["AI Brains - UseStanding Breakable (DNT)"] = {
466125,
},
["[DNT] Invisible Walls Visuals"] = {
466127,
},
["[DNT]Taskmaster Captain Say Random"] = {
466130,
},
["On Quest Accept - Outcast Hizfran"] = {
466131,
466318,
},
["[DNT] Summon Mishi"] = {
466135,
466267,
466268,
466274,
466275,
466510,
466512,
471376,
471561,
472871,
472872,
1213888,
1213889,
1222138,
1222139,
1222171,
1222172,
1238131,
1239771,
1239772,
1240186,
1240209,
1258272,
1258274,
1292881,
1292883,
1293409,
1293410,
},
["問博學行者阿洲一個問題"] = {
466138,
},
["盛大的炸彈轟炸"] = {
466151,
},
["[DNT] Spawn Crystal With Delay"] = {
466157,
},
["[DNT] Check Crystals"] = {
466159,
},
["殘餘水晶能量"] = {
466160,
},
["1500磅「爆彈」"] = {
466204,
466251,
468190,
468200,
},
["藍色籌碼的防禦"] = {
466167,
466168,
466174,
466205,
466284,
466285,
},
["金色籌碼的防禦"] = {
466170,
466171,
466176,
466209,
466238,
},
["紫色籌碼的防禦"] = {
466172,
466173,
466175,
466207,
466278,
466280,
},
["膿瘡詛咒"] = {
466182,
466186,
},
["雷霆拳擊"] = {
466189,
466190,
466197,
},
["AI Brains - Sit Breakable (DNT)"] = {
466194,
},
["Kill Credit - Priest Ritual"] = {
466198,
474705,
474707,
},
["AI Brains - Eat  Breakable (DNT)"] = {
466201,
},
["AI Brains - Kneel - Breakable (DNT)"] = {
466202,
},
["AI Brains - Talk - Breakable (DNT)"] = {
466206,
},
["AI Brains - Idle - Breakable (DNT)"] = {
466208,
1284803,
1284809,
},
["AI Brains - Kneel + UseStanding Breakable (DNT)"] = {
466210,
},
["AI Brains - WALean Breakable (DNT)"] = {
466213,
},
["AI Brains - Read Breakable (DNT)"] = {
466215,
},
["[DNT] Jump to hiding spot"] = {
466221,
},
["AI Brains - Fishing Breakable (DNT)"] = {
466222,
},
["Choice Menu [DNT]"] = {
466226,
},
["球洞旗幟"] = {
466231,
},
["Clear All [DNT]"] = {
466232,
1230199,
},
["電線傳輸"] = {
1218419,
},
["[DNT] Cast on Player - Jump and Hide"] = {
466237,
},
["收集垃圾"] = {
466239,
466244,
470445,
470446,
},
["灰色"] = {
466241,
},
["橘色"] = {
466242,
},
["變更名稱"] = {
466245,
466247,
466249,
},
["[DNT][DNT] Daily Hint Timeout"] = {
466250,
},
["[DNT][DNT] Daily Hint"] = {
466253,
},
["震退499"] = {
466260,
},
["[DNT][DNT] Rain"] = {
466271,
},
["[DNT] Teleport to Vol'dun"] = {
466287,
466289,
},
["暴推"] = {
466290,
},
["[DNT] Rollable Garbage"] = {
466295,
466300,
},
["[DNT] More Rubbish"] = {
466297,
},
["[DNT] Teleport to Crucible of Storms"] = {
466301,
473064,
},
["Learn Warband Map to Everywhere All At Once (DNT)"] = {
466302,
466304,
},
["[DNT] Avoidance Warning"] = {
466306,
},
["[DNT]Barrel of Tar Kill Credit"] = {
466309,
},
["Move Spot 01  (DNT)"] = {
466310,
},
["[DNT] Dormant"] = {
466315,
469698,
},
["[DNT] Show teleport option"] = {
466320,
},
["[DNT] Summon and sit in bench vehicle"] = {
466322,
466323,
1258858,
1258860,
},
["[DNT] Summon Bench"] = {
466324,
1239703,
1248059,
1289549,
},
["返回故事"] = {
466325,
},
["蓄電鎖頭"] = {
466327,
1222872,
1222876,
1222877,
1222878,
},
["碎爆罐"] = {
1213156,
},
["Line Is Open (DNT)"] = {
466346,
},
["[DNT][DNT] Cosmetic - Hold Drink"] = {
466347,
},
["Move Spot 02  (DNT)"] = {
466348,
},
["Move Spot 03  (DNT)"] = {
466349,
},
["Move Spot 04  (DNT)"] = {
466350,
},
["Move Spot 05  (DNT)"] = {
466351,
},
["輻光領域"] = {
466352,
},
["Ping Line Owner (DNT)"] = {
466353,
},
["(DNT) Talk to Jazz Kill Credit"] = {
466358,
},
["Rocket Line Trigger"] = {
466359,
},
["[DNT] Idle"] = {
466361,
},
["帶頭領袖"] = {
466376,
466679,
468927,
471055,
1215785,
1218994,
1221858,
1222407,
},
["接手出擊"] = {
466378,
},
["Arrived in Line (DNT)"] = {
466383,
},
["凱瑞西傳送門"] = {
466384,
471060,
471061,
471062,
},
["[DNT] Big Wind"] = {
466389,
},
["充分進食與受到激勵"] = {
466400,
},
["[DNT] Soul"] = {
466401,
},
["[DNT]Faerin Summon 1"] = {
466402,
},
["[DNT] Maw 1"] = {
466403,
},
["[DNT]Faerin Tour 1 Maintain Summons"] = {
466404,
},
["[DNT] Maw 2"] = {
466405,
},
["Move Spot 06  (DNT)"] = {
466406,
},
["[DNT]Cancel Faerin Summon 1"] = {
466407,
},
["Move Spot 07  (DNT)"] = {
466408,
},
["[DNT] Item"] = {
466409,
},
["Move Spot 08 (DNT)"] = {
466410,
},
["Move Spot 09 (DNT)"] = {
466412,
},
["Move Spot 10 (DNT)"] = {
466413,
},
["[DNT] Success"] = {
466414,
1266956,
1266958,
},
["[DNT] Spirit Satisfied"] = {
466415,
},
["元質靜滯"] = {
466417,
466466,
},
["Line Advertisement (DNT)"] = {
466418,
466426,
},
["不穩定的火箭"] = {
466423,
466481,
},
["Line Holder (DNT)"] = {
466424,
},
["Hotel Line Trigger"] = {
466425,
},
["[DNT] Clear Cooldowns"] = {
466428,
},
["惡臭煙霧"] = {
466429,
},
["黑血撕咬"] = {
466432,
},
["鎖頭線路重整"] = {
466441,
1222871,
1222873,
1222874,
1222875,
},
["帶頭領袖：瑪格"] = {
466459,
},
["帶頭領袖：吉"] = {
466460,
},
["[DNT] Xal'aport"] = {
466463,
466465,
},
["不穩定的火箭背包"] = {
466464,
},
["霜碎長靴"] = {
1223236,
},
["[DNT]Brewston Area Trigger Kill Credit"] = {
466474,
},
["[DNT]Ping Faerin when Meeting Brewston"] = {
466479,
},
["Ethereal Ghost Vis [DNT]"] = {
466482,
},
["[DNT]Bag of Parcels Spawntracking Credit"] = {
466483,
},
["[DNT] Cosmetic - Fire Wings, Small"] = {
466487,
466488,
},
["[Do not Use][DNT]Spinning Strike"] = {
466490,
466547,
466570,
466616,
468154,
},
["拿著炸彈"] = {
466496,
},
["電擊器"] = {
466506,
},
["風暴烈怒手指槍"] = {
466508,
466509,
467253,
1221302,
},
["風怒雲霧"] = {
466515,
466516,
468052,
471023,
471031,
},
["熔化黃金指虎"] = {
466518,
466519,
},
["[DNT] Teleport to Drustvar"] = {
466522,
466523,
1238159,
1238160,
},
["金屬片"] = {
466524,
},
["展示肌肉"] = {
466525,
},
["大家嗨起來"] = {
466527,
466534,
1218083,
},
["激勵勇士"] = {
466529,
},
["哥布林引導火箭"] = {
466532,
467379,
467380,
467418,
1216188,
},
["不穩定的爬行者地雷"] = {
466536,
466537,
466538,
466539,
466540,
466573,
466597,
469061,
472061,
472339,
472446,
472458,
},
["[DNT]Speak With Citizen"] = {
466543,
},
["Ping Golem - Deliver Crates [DNT]"] = {
466548,
},
["[DNT]Guardian Faerin Leaves"] = {
466551,
},
["AI Brains - Rude (DNT)"] = {
466553,
},
["我是地精"] = {
466554,
},
["Cleanup After Cutscene FWO [DNT]"] = {
466557,
},
["Ping Golem - Pick Up Crates [DNT]"] = {
466564,
},
["擺動手臂"] = {
466566,
},
["Ping Golem - Open Slime Valve [DNT]"] = {
466572,
},
["[DNT] Check for Tichs"] = {
466582,
},
["Reset Phase + Teleport out of Vault [DNT]"] = {
466584,
},
["[DNT][DNT] Cloudy"] = {
466587,
},
["爆炸軍事配置"] = {
466591,
},
["丟擲蛋"] = {
466593,
},
["[DNT] All Complete"] = {
466598,
},
["虛無雷射"] = {
466602,
},
["啟動中…"] = {
466614,
466894,
466912,
},
["防身板金"] = {
466615,
471500,
},
["[DNT]Ping Mage to Open Portal"] = {
466617,
},
["傳送至阿拉希高地"] = {
466618,
1260320,
},
["KCtP: Creating Portal [DNT]"] = {
466621,
},
["Worldsoul Memory Dismount [DNT]"] = {
466623,
},
["伐木機燃料"] = {
466628,
466644,
466649,
},
["[DNT][Do not use]Wreckless Leap"] = {
466633,
466664,
1216863,
1216864,
1216865,
1216866,
},
["[DNT] Ping Cho"] = {
466635,
468385,
468386,
472966,
},
["[DNT]Geyarah Wall Walk"] = {
466636,
},
["[DNT]Geyarah Walk Kill Credit"] = {
466637,
},
["[DNT]Faerin Summon 2"] = {
466641,
},
["[DNT]Faerin Tour 2 Maintain Summons"] = {
466642,
},
["[DNT]Cancel Faerin Summon 2"] = {
466643,
},
["阿拉希工匠的角色扮演對話泡泡"] = {
466648,
},
["傳送：塔納利斯"] = {
466651,
},
["燃料過少"] = {
466654,
},
["燃料用盡"] = {
466656,
},
["虛無火箭彈幕"] = {
466657,
466659,
466660,
},
["踹踢"] = {
466665,
1214096,
1214120,
1214122,
1218370,
1235283,
},
["[Do not Use][DNT]PH.Cone"] = {
466667,
466702,
466714,
467733,
469669,
},
["垃圾場漩渦"] = {
466673,
},
["斯陀頌恩谷地傳送門"] = {
466678,
},
["競速時間：衝天火箭奔馳賽道"] = {
466683,
},
["競速時間：垃圾場飛躍賽道"] = {
466684,
},
["競速時間：廢料工坊彈射賽道"] = {
466685,
},
["競速時間：發家致富疾衝賽道"] = {
466686,
},
["Slime Spout [DNT]"] = {
466694,
},
["Faceless One [DNT]"] = {
466696,
472211,
472212,
1215309,
},
["Ping Golem - Defend Gart[DNT]"] = {
466697,
},
["[DNT]Leaving Fight STRING ID"] = {
466698,
},
["Ping Golem - Follow [DNT]"] = {
466699,
},
["[DNT]Danath Start Conversation"] = {
466701,
},
["第二階段"] = {
466706,
1293480,
1293481,
},
["使用噴射背包前往異地市場"] = {
466707,
470853,
},
["[DNT]Ping Guardian Faerin"] = {
466708,
},
["[DNT] K'aresh Trust Renown Unlock"] = {
466720,
},
["爆裂！"] = {
466722,
468026,
470405,
1221231,
},
["垃圾桶挖寶"] = {
466725,
466737,
466742,
470986,
470988,
470989,
},
["Conversation send if Condition Met [DNT]"] = {
466727,
467398,
467515,
1216768,
1216903,
1220523,
1223609,
1224578,
},
["[DNT] Leave"] = {
466729,
},
["天選者之路"] = {
466732,
466734,
466735,
466736,
467321,
471455,
471456,
472234,
472259,
1233662,
1237819,
},
["[DNT]Thoradin's Wall Send Event"] = {
466741,
},
["[DNT]Danath Faerin Wall Tracker Kill Credit"] = {
466744,
},
["廢料場重擊"] = {
466750,
},
["粉碎洞穴入口"] = {
466755,
},
["Kill Credit: Cave Collapse DNT"] = {
466757,
},
["哥布林逃生"] = {
466758,
},
["貝塔啟動"] = {
466765,
},
["[ph] Intermission Start Push"] = {
466767,
466780,
1225050,
},
["紅色賭場籌碼"] = {
466768,
466770,
},
["維娜里的通訊器"] = {
466769,
466817,
467242,
467243,
},
["安格菈的角色扮演對話泡泡"] = {
466773,
},
["藍色賭場籌碼"] = {
466788,
466795,
},
["紫色賭場籌碼"] = {
466798,
466801,
},
["金色賭場籌碼"] = {
466803,
466805,
},
["[DNT]Phase Out Marrin Conversation"] = {
466813,
466816,
},
["[DNT]Phase Out Faerin Gives Chase"] = {
466814,
466818,
},
["[DNT]Start Marrin Conversation"] = {
466815,
},
["[DNT] Ping Guardian Earthen"] = {
466822,
472058,
},
["[DNT] Debug Active Bikers"] = {
466826,
},
["Ping Golem - Golem Breaks [DNT]"] = {
466831,
},
["Start Conversation + Ping Guardian [DNT]"] = {
466832,
},
["強力粉碎"] = {
466835,
472215,
},
["清理成員"] = {
466849,
},
["撲通落下"] = {
466852,
466856,
},
["我入團了！"] = {
466854,
},
["發光！"] = {
466855,
474164,
474173,
474177,
474178,
},
["超尖端"] = {
466860,
1215218,
1218318,
},
["[DNT]Cancel Combat Phase"] = {
466861,
},
["[ph] Beam Trigger"] = {
466862,
},
["Summon Invasive Worms [DNT]"] = {
466864,
},
["回音之頌"] = {
466866,
},
["飛鷹印記"] = {
471429,
},
["海上疾風"] = {
466878,
},
["[DNT] Floating Projections Bronze Effects"] = {
466884,
},
["黑血之流"] = {
466889,
},
["更多三角鐘"] = {
466897,
},
["救場演唱"] = {
466898,
},
["Spell Cast if Condition Met [DNT]"] = {
466899,
467244,
474043,
474202,
1225180,
1225184,
1225185,
},
["設備管理員行動"] = {
466900,
},
["鬆動現實之握"] = {
466905,
},
["興奮劑"] = {
466929,
},
["沒有安可"] = {
466911,
466915,
470469,
},
["符文使之眼"] = {
466916,
466917,
470857,
470864,
470865,
470892,
471858,
472051,
473750,
473751,
},
["[DNT] Floating Projections Area Trigger"] = {
466923,
467067,
},
["N.U.K.U.L.A.R裝置"] = {
466925,
467520,
},
["Kill credit [DNT]"] = {
466928,
1214242,
1219736,
1272184,
},
["[ph] Stop Belt Periodic"] = {
466933,
},
["重揮"] = {
466934,
},
["[Do not Use][DNT]Ferocious Groundbreaker"] = {
466935,
468196,
471730,
471748,
471848,
},
["播放場景[GTS]"] = {
466936,
},
["跳傘！"] = {
466949,
},
["[DNT]Update Phase Self"] = {
466952,
},
["[DNT]Phase out Faerin"] = {
466953,
},
["自我檢視"] = {
466956,
466958,
467011,
1223995,
1225926,
},
["[DNT] Maintain Phase"] = {
466962,
},
["黃金指虎"] = {
466976,
},
["哥布林工匠的角色扮演對話泡泡"] = {
466988,
},
["擊中"] = {
466992,
},
["[DNT]Ready 1H Breakable"] = {
466993,
},
["Accept Gazlowe Quest [DNT]"] = {
466995,
},
["[DNT]Flagging Loyalist"] = {
466998,
},
["[DNT]Frightened Citizen"] = {
466999,
},
["[DNT]Destroy Weapon Caches"] = {
467001,
},
["虛無湧動"] = {
467007,
},
["Ping Golem - Into Workshop[DNT]"] = {
467009,
},
["[DNT] Stone"] = {
467014,
},
["[DNT] Collect Legal Papers"] = {
467016,
},
["[DNT] Collect Legal Book"] = {
467017,
},
["[DNT] Collect Battle Plan"] = {
467018,
},
["[DNT] Moving Stone"] = {
467019,
},
["[DNT]Ambush Faerin Phase"] = {
467022,
},
["Generic - Alpha 0% [DNT]"] = {
467023,
},
["卡迦可樂搬運器"] = {
467024,
1214434,
1214698,
1214699,
1214700,
1214703,
1214705,
1214707,
1248402,
},
["哥布林磁力彈跳榴彈"] = {
467026,
1215588,
1215594,
1215598,
1215627,
1215659,
1215795,
1215796,
1215797,
1215798,
1215799,
1215800,
1219018,
},
["[DNT]Phase Out Ambush"] = {
467027,
},
["衝擊轉化矩陣"] = {
467029,
1215304,
1215308,
1215631,
1215861,
1215863,
1215864,
1215919,
1215921,
1215928,
},
["蛋襲"] = {
467032,
},
["戰利品RAID-R"] = {
467033,
468233,
473679,
1213486,
1213487,
1213488,
1213493,
1213494,
1213495,
1219068,
},
["逆向工程的哥布林死亡炸彈"] = {
467034,
1214930,
1214932,
1214972,
1214975,
1214994,
1215105,
1215106,
1215107,
1215108,
1215109,
1215110,
1215111,
1215112,
1215114,
1215115,
1215116,
1215117,
1215118,
1215119,
1215120,
},
["大到誇張的磁鐵"] = {
467035,
1215268,
1215273,
1215942,
1215946,
1215947,
1215948,
1215950,
1215951,
},
["生物燃料火箭裝備"] = {
467036,
1216676,
1216677,
1216678,
1216680,
1216681,
1216682,
},
["作響的增強碎片"] = {
467037,
1214502,
1214796,
1214802,
1214814,
1214827,
1214902,
1214903,
1214904,
1214905,
1214906,
1214907,
1227114,
},
["攜帶垃圾（哥布林）"] = {
467043,
},
["強效甲殼結界"] = {
467054,
},
["Modify Aura Stacks [DNT]"] = {
467062,
},
["檢視自我"] = {
467064,
1220835,
},
["暗礁之怒"] = {
467065,
},
["吸取水晶"] = {
467069,
},
["前往法庭"] = {
467071,
467072,
467074,
471039,
},
["哥布林飛船：船身顏色01 - 綠色"] = {
467076,
},
["維娜里包裹快遞"] = {
467078,
},
["哥布林飛船：上方01 - 氣球"] = {
467080,
},
["哥布林飛船：前方01 - 魚叉"] = {
467081,
},
["哥布林飛船：後方01 - 管線"] = {
467082,
},
["哥布林飛船：機翼01 - 火焰噴射器"] = {
467083,
},
["精兵的戰隊綁定戰裝掉落"] = {
467089,
1224320,
},
["戰隊營區 - 夜暮聖所"] = {
467092,
},
["殘留電壓"] = {
1216966,
1219022,
},
["修理水晶"] = {
467095,
},
["探究機器人7001型"] = {
467097,
},
["[DNT]Flagging Soldier Visual"] = {
467102,
},
["[DNT]Ready 1H Aura"] = {
467110,
},
["鑲嵌戒指"] = {
467111,
},
["Kill Credit: Socket Ring"] = {
467112,
},
["[DNT] Kill Credit: Unsocket Ring"] = {
467114,
},
["清空戒指"] = {
467115,
},
["超載運轉"] = {
467117,
468077,
468079,
469028,
1215551,
1215814,
1215816,
1215817,
1296105,
},
["愛蓮拉的守護者"] = {
467118,
467119,
},
["[DNT] Dead"] = {
467122,
1256365,
1271891,
},
["無面者"] = {
467134,
},
["After Supply Crate, Ping Nearby Creature [DNT]"] = {
467139,
},
["[DNT] Stink Smoke"] = {
467163,
},
["[DNT] Sparklesmoke"] = {
467164,
},
["[DNT] Aggro Enemy"] = {
467165,
471559,
1246255,
},
["骨頭猛擊彈幕"] = {
467168,
467169,
467170,
467171,
467172,
467173,
467175,
},
["覆寫失敗"] = {
467185,
},
["嘗試覆寫"] = {
467186,
},
["[DNT] Dramatic Failure"] = {
467187,
},
["一顆蛋？"] = {
467188,
},
["[DNT] Bird's Tail Complete"] = {
467196,
},
["[DNT] Show Complete"] = {
467197,
},
["Botanist Ping (DNT)"] = {
467200,
},
["熔火統御"] = {
467210,
467212,
467213,
},
["疾如狩"] = {
467222,
1215315,
1215316,
},
["放在罐中"] = {
467228,
},
["Queen in a Jar [DNT]"] = {
467229,
},
["骰子射擊"] = {
467231,
},
["Summon Queen [DNT]"] = {
467232,
},
["黑暗充斥"] = {
467234,
},
["[DNT]Healing Potion Kill Credit"] = {
467240,
},
["[DNT] Cosmetic - Sleep Zzz Breakable Death Anim"] = {
467245,
},
["殺手折扣"] = {
467246,
467247,
},
["提振先生"] = {
474753,
},
["被黏液覆蓋！"] = {
467252,
},
["[DNT] Cosmetic Fel Transform"] = {
467254,
},
["Sanity Decrease (DNT)"] = {
467256,
467257,
467258,
},
["取消鬆動現實之握"] = {
467261,
},
["降低瘋狂"] = {
467262,
},
["提神茶點"] = {
467270,
},
["爆炸性勝利"] = {
467292,
},
["實驗行動包"] = {
467294,
469806,
469807,
469809,
1216418,
},
["[DNT] Cyan Beam"] = {
467296,
},
["Protection (DNT)"] = {
467298,
},
["[DNT]Signet Ring Answer Kill Credit"] = {
467299,
},
["鬼靈召喚"] = {
467302,
467313,
1285971,
1286136,
},
["[DNT] FX - Hype Hustle!"] = {
467305,
},
["疾風踢"] = {
1250554,
1250566,
},
["Create Invention [DNT]"] = {
467308,
},
["[DNT]Refuge Joseph Say Random"] = {
467311,
},
["餵食女王蜂"] = {
467314,
},
["翠玉強化"] = {
467316,
467317,
},
["[DNT]Alveria STOP PLEASE"] = {
467322,
},
["[DNT]Alveria CALM YOURSELF"] = {
467323,
},
["鬼魅痛苦"] = {
467327,
467336,
467337,
467338,
467391,
},
["Ping Pitz - Golem Breaks [DNT]"] = {
467339,
},
["[DNT] Knife"] = {
467340,
},
["Ingredient B - Invention [DNT]"] = {
467342,
},
["[DNT] Lorewalking Teleport to Capital"] = {
467344,
1238290,
},
["[DNT] Forging Hammer"] = {
467377,
},
["放置虛無誘餌"] = {
467384,
},
["土靈工具箱"] = {
467392,
},
["虛無首領爆炸"] = {
467393,
},
["[DNT] Battlefield Creature LOD Cover Spell"] = {
467396,
},
["強制放逐"] = {
467397,
467433,
467434,
467517,
473681,
},
["[DNT] Demon"] = {
467402,
},
["回溯訊號"] = {
467408,
470518,
470519,
1218636,
1219648,
},
["[DNT] Enforce LOD 1 - Allow Dead"] = {
467416,
},
["[DNT] Enforce LOD 2 - Allow Dead"] = {
467417,
},
["被捕獲的潛獵者"] = {
467420,
},
["Creeper Lasso: Area Trigger Dummy"] = {
467421,
},
["潛伏者套索：互動法術"] = {
467429,
},
["[DNT] Abandoned"] = {
467435,
},
["另一次快樂的降落"] = {
467436,
467438,
467439,
467462,
},
["[DNT] Scenario Completed Aura"] = {
467440,
},
["水泥鞋"] = {
467441,
1219399,
1219400,
},
["沒有阿洲"] = {
467455,
},
["[DNT] Scenario - Show Player Score"] = {
467456,
},
["召喚探究機器人7001型"] = {
467465,
},
["跟蹤狂先生"] = {
1215637,
},
["好耶！"] = {
467481,
},
["阿拉希水晶箱"] = {
467490,
},
["動力清洗"] = {
467496,
467618,
1220433,
},
["大規模毀滅"] = {
467497,
1249423,
1249424,
1249425,
1249449,
1249453,
1251237,
},
["音波碎擊"] = {
467501,
467510,
467560,
467564,
467565,
},
["虛空守護"] = {
467521,
},
["巨響墜落"] = {
467537,
467580,
467583,
467584,
467991,
467992,
473260,
1217928,
},
["[DNT]Ping Faerin Soldier and Beggar (LAG)"] = {
467556,
},
["[DNT]Ping Faerin Sermon"] = {
467557,
},
["發動機"] = {
467558,
},
["[DNT] Anima Echo w/ Sparkles"] = {
467569,
},
["[DNT] Debug - Clear Mythic Shield"] = {
467573,
},
["致病雲霧"] = {
467574,
},
["11.0.7虛無區域 - 玩家控制 - 掌控局面"] = {
467579,
},
["不穩定的虛無裂片"] = {
467585,
467587,
},
["準備猛撲"] = {
467589,
467593,
},
["開始精靈"] = {
467590,
467591,
467592,
1214128,
1229053,
1285851,
},
["虛無裂片引爆"] = {
467594,
},
["殭屍踐踏"] = {
467596,
467597,
},
["影爐火炬"] = {
467601,
467607,
467622,
},
["音波火砲"] = {
467602,
467606,
467615,
469380,
},
["[DNT] Laser Temp Cosmetics"] = {
467610,
},
["[DNT] Spellvis for Scent Trail"] = {
467617,
},
["[DNT] End of Any Story"] = {
467625,
},
["準備撕扯"] = {
467626,
467628,
},
["[DNT] End of Story 01"] = {
467627,
},
["[DNT] End of Story 02"] = {
467629,
},
["[DNT] End of Story 03"] = {
467630,
},
["可怕嚎叫"] = {
467639,
},
["影爐火盆"] = {
467640,
467643,
467645,
467649,
469950,
},
["鐘聲響起"] = {
1232992,
},
["[Do not use][DNT]Whirlwind"] = {
467648,
467653,
467701,
468967,
471719,
471743,
},
["[DNT] Aggro Collector"] = {
467658,
},
["[DNT] Warning Collector"] = {
467660,
},
["擊退警告"] = {
467662,
},
["收藏家的警告"] = {
467664,
},
["機械裝甲ZX-11100型"] = {
467705,
},
["[DNT]Refuge Point Entrance Kill Credit"] = {
467707,
},
["東挖西挖"] = {
467709,
},
["[DNT]Aelthayste Walk Event"] = {
467710,
},
["拿走韁繩"] = {
467722,
467833,
467864,
},
["機甲蜥蜴產線"] = {
467734,
467744,
},
["封聖"] = {
467750,
},
["佈署鑽地機"] = {
467755,
467756,
467757,
467758,
469955,
471465,
},
["[DNT] Debug - Spawn TRAP (Zero Power)"] = {
467760,
},
["迷途維酷人的燈籠"] = {
472360,
},
["[DNT] Debug - Spawn TRAP (Half Power)"] = {
467770,
},
["新探究夥伴"] = {
467772,
},
["虔敬追擊"] = {
467773,
467779,
467780,
1224540,
1224541,
},
["弗雷倫多小隊"] = {
467775,
1221293,
},
["工作完成！"] = {
467776,
},
["托克小隊"] = {
467783,
1221300,
},
["超載水晶塔"] = {
467784,
1215531,
1215548,
1215556,
1215807,
1215819,
1215820,
1215822,
1215823,
1215824,
1222985,
1222986,
1222987,
},
["猩猩產線"] = {
467785,
},
["Summon Scene (DNT)"] = {
467786,
},
["[DNT] Debug - Spawn TRAP (Near MAX Power)"] = {
467791,
},
["[DNT] Lorewalking Teleport to Drustvar"] = {
467795,
},
["Incinerator"] = {
467802,
467811,
467817,
},
["召喚法力魟"] = {
467806,
},
["[DNT] Lorewalking Teleport to Freehold"] = {
467812,
},
["攔截衝鋒"] = {
467815,
1277785,
},
["[Do not Use][DNT]Chase"] = {
467816,
},
["[DNT] Lorewalking Teleport to Vol'dun"] = {
467825,
},
["11.0.7虛無區域 - 無法移動"] = {
467838,
},
["Summon Golem[DNT]"] = {
467842,
},
["[DNT] Echo Area Visual"] = {
467843,
},
["機油覆蓋"] = {
467848,
},
["[DNT] Summon Xal'atath"] = {
467850,
},
["拿著虛無炸彈"] = {
467851,
},
["Faction Override - Horde (DNT)"] = {
467855,
},
["[DNT] Void Sapperbot - Spawn Cosmetics"] = {
467856,
},
["重掌局面"] = {
467857,
467859,
},
["日出起泡物"] = {
467860,
467865,
467872,
467874,
467979,
467984,
},
["食物大戰"] = {
467862,
},
["搖擺舞"] = {
467867,
467977,
467980,
},
["荒地居民陷阱"] = {
467869,
},
["[DNT] Kill Guard"] = {
467878,
},
["[DNT] Arcane Shot Cosmetic - Impact"] = {
467881,
},
["不死之喚"] = {
467886,
468018,
468022,
},
["姆姆姆"] = {
467887,
},
["懺悔衝鋒"] = {
467890,
467915,
1300843,
1300849,
1301141,
},
["[DNT] Wind Dissolve + Transform Invis Stalker"] = {
467893,
},
["安托洛斯，燃燒王座"] = {
467894,
},
["反重力區域"] = {
467895,
467898,
},
["弗雷倫多的頭號粉絲"] = {
467901,
},
["托克的頭號粉絲"] = {
467903,
},
["陰蝕火藥"] = {
467912,
467913,
},
["改裝車箱子"] = {
467920,
},
["復燃之責"] = {
467921,
467932,
467933,
},
["塞得滿滿的"] = {
467925,
},
["活躍線路"] = {
472982,
472988,
472993,
473005,
473020,
},
["補給之水"] = {
467931,
},
["淨化風暴"] = {
467935,
},
["擊敗機甲蜥蜴"] = {
467940,
},
["s[DNT] chloe movement force test"] = {
467981,
},
["拯救法官藍德羅"] = {
467985,
467986,
468007,
468010,
1223583,
},
["[DNT] Codex Spawn Cosmetic Visual"] = {
467989,
},
["擊敗猩猩"] = {
467993,
},
["純然靈魂"] = {
467996,
},
["冒泡衝刺"] = {
468002,
},
["[DNT] Sonic Screen FX"] = {
468004,
470394,
},
["[UNUSE]擲斧"] = {
468005,
468024,
468032,
},
["[DNT] Codex Overloaded Cosmetic Visual"] = {
468011,
468014,
468015,
468020,
},
["<DNT> Trading Post Credit"] = {
468013,
},
["暗潮控浪師的寶珠"] = {
472336,
},
["受詛咒的海盜顱骨"] = {
472228,
},
["[DNT] Chromie Stabilize Codex"] = {
468036,
},
["Ping Bees (DNT)"] = {
468042,
},
["[DNT] Chromie Maintains Codex: Chromie"] = {
468043,
},
["[DNT] Trading Post Credit"] = {
468047,
1219007,
1288423,
1288435,
},
["Ping Bees Done (DNT)"] = {
468051,
},
["集結咆哮"] = {
468053,
468059,
468070,
468134,
468221,
469804,
469832,
470867,
472043,
472044,
472045,
472046,
1251211,
1251464,
1251472,
1283271,
},
["哥布林鉤爪"] = {
468064,
},
["且戰且走"] = {
468073,
},
["從飛艇跳下"] = {
468081,
},
["[DNT] Send Event - Q02 Accepted"] = {
468082,
},
["[DNT] Beckon"] = {
468083,
},
["問個問題"] = {
468124,
1215711,
1242675,
1263291,
1281995,
1295002,
1295242,
1295250,
1295326,
1322965,
},
["[DNT] Debug - Amplification Sequence"] = {
468132,
},
["[DNT] Tracking: Identified Rogue's Thistle"] = {
468137,
},
["[DNT] Tracking: Identified Banana Rum Berries"] = {
468138,
},
["[DNT] Tracking: Identified Fire Breathing Chili Sac"] = {
468139,
},
["[DNT] Tracking: Identified Koatin's OIl"] = {
468140,
},
["[DNT] Tracking: Identified Deadwind Catfish"] = {
468141,
},
["[DNT] Tracking: Identified Giant Growth Fish"] = {
468142,
},
["[DNT] Tracking: Identified Sholazar Nettles"] = {
468143,
},
["[DNT] Tracking: Identified Highland Crawdaddies"] = {
468144,
},
["輕微燒傷"] = {
468145,
},
["[DNT] Ping Duelist Boss"] = {
468150,
},
["一袋雕刻幽坑城紋章"] = {
474279,
},
["11.1 UM - LS03 - Q02 - Alley -> Vendor Full Path Version"] = {
468160,
},
["11.1 UM - LS03 - Q02 - CREDIT: Rat Underground Travel"] = {
468161,
},
["巨神海蛇之斧"] = {
468162,
473656,
},
["Generic - Alpha 0% - No Aggro (30s) [DNT]"] = {
468163,
},
["遞交加樂宮權證"] = {
468171,
470946,
},
["鉛彈衝擊"] = {
468173,
468176,
468933,
},
["切碎的肝臟"] = {
468180,
468182,
},
["Pulling"] = {
468185,
},
["11.1 UM - LS03 - Q02 - Alley -> Vendor Abbreviated Path Version"] = {
468188,
},
["Rat Burrow - Alpha 0% - No Aggro (30s) [DNT]"] = {
468189,
},
["[DNT] Teleport to Burrow Exit"] = {
468191,
},
["那個滴答聲是什麼？"] = {
468193,
},
["載具擊退"] = {
468203,
},
["燃夷之火"] = {
468207,
468214,
468486,
468487,
},
["偵測到弱點"] = {
468210,
1213370,
1213371,
1213372,
},
["[DNT]Zeppelin"] = {
468212,
},
["使用發明物"] = {
468213,
},
["殺價"] = {
468229,
},
["沉降巨浪"] = {
468231,
468232,
468250,
},
["[DNT]Switch Phase"] = {
468238,
},
["[Do not Use][DNT]Explosive Smash"] = {
468239,
},
["Throw Leftovers [DNT]"] = {
468241,
},
["尋找新蜂巢的位置"] = {
468251,
},
["[Do not Use][DNT]PH.Summon"] = {
468257,
},
["Throw Oil [DNT]"] = {
468259,
},
["Throw Wrench [DNT]"] = {
468265,
},
["水壩！"] = {
468276,
468608,
},
["翹腳休息！"] = {
468290,
},
["未打磨"] = {
468292,
},
["[DNT] Pillow"] = {
468296,
},
["艾澤拉斯的決心"] = {
468302,
},
["[DNT]Place Posters Kill Credit"] = {
468305,
},
["11.1 UM - LS03 - Q02 - Vendor -> Alley Abbreviated Path Version"] = {
468306,
},
["[DNT] Teleport to Burrow Entrance"] = {
468308,
},
["費雪肯的恩寵"] = {
468311,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Azerite Powder [DNT]"] = {
468313,
},
["優秀"] = {
468315,
},
["\"Applied Mixology\" - Use Azerite Powder Controller [DNT]"] = {
468319,
},
["翻找背包…"] = {
468340,
},
["[DNT] Hey Everyone"] = {
468346,
},
["\"Applied Mixology\" - Use Mana Cell Energy Controller [DNT]"] = {
468356,
},
["\"Applied Mixology\" - Use Void Essence Controller [DNT]"] = {
468357,
},
["騎乘椅子"] = {
468374,
1252023,
1264958,
},
["Conversation Aura: Talk/Question/Salute [DNT]"] = {
468384,
},
["[DNT]Ping Goblin HOA for Chance Say Random"] = {
468389,
},
["代言者場景"] = {
468390,
},
["[DNT] Subwoofer Visual State"] = {
468396,
},
["Queen's Guardian [DNT]"] = {
468402,
468403,
},
["殘暴穿刺"] = {
468405,
},
["女王蜂更新"] = {
468406,
468410,
},
["偵測女王蜂"] = {
468413,
},
["靶心風爆"] = {
1251788,
1251798,
1280001,
},
["一桶好東西"] = {
468432,
468437,
472292,
},
["翻騰之風"] = {
1279961,
},
["汪！"] = {
468449,
1238814,
1241247,
},
["墓地之外"] = {
468450,
1289360,
},
["統御聖所"] = {
468451,
},
["分憂解勞"] = {
468454,
},
["[DNT] Despawn Passengers"] = {
468470,
},
["[DNT] Anima Echo v3"] = {
468476,
},
["[DNT] Wayshrine Sparkle"] = {
468480,
},
["注入新的能量飲料"] = {
468496,
},
["[DNT] Floating Book Aura"] = {
468497,
},
["防斧"] = {
468501,
},
["[DNT] Soulbinder Boss Cosmetic"] = {
468502,
},
["Alleria Windrunner"] = {
468510,
468511,
},
["[DNT] Trading Post Tracking - Photo Booth"] = {
468514,
},
["[DNT] Trading Post Tracking - Vista Point Prop"] = {
468515,
},
["\"Applied Mixology\" - Azerite Powder Use Visual [DNT]"] = {
468516,
},
["[DNT] Aura Animkit - Open -> Stand Loop"] = {
468517,
},
["\"Applied Mixology\" - Mana Cell Energy Use Visual [DNT]"] = {
468519,
},
["漩渦風暴"] = {
468520,
468521,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Mana Cell Energy [DNT]"] = {
468522,
},
["[DNT] Echo Device Missile Cosmetic"] = {
468525,
},
["\"Applied Mixology\" - Void Essence Use Visual [DNT]"] = {
468527,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Void Essence [DNT]"] = {
468529,
},
["[DNT] Echo Device Trail Scene"] = {
468530,
},
["[DNT] Boost Bunny Aura"] = {
468542,
},
["ReverseCast: Challenge Alpha [DNT]"] = {
468547,
468548,
},
["[DNT] Trading Post Traker - Anniversary Title Obtained"] = {
468550,
},
["召喚暗域行者"] = {
468551,
},
["還沒死透"] = {
468565,
},
["鑄造希望"] = {
468566,
},
["週期性恢復自身全部生命力"] = {
468568,
},
["預謀災難"] = {
468575,
468802,
468818,
},
["Shattering Sweep [DNT]"] = {
468577,
},
["雙重潰擊"] = {
468579,
468580,
},
["[DNT] Quest End/Abandoned"] = {
468582,
},
["[DNT] Cone Slash"] = {
468583,
},
["強化鞭笞"] = {
468585,
},
["[DNT] Trading Post Tracker - HS Game Complete"] = {
468586,
},
["納迦詛咒"] = {
468589,
},
["[DNT] Darkfuse Demolitionist Cosmetic"] = {
468599,
},
["水壩碎石"] = {
468604,
468606,
},
["虎掌雕紋"] = {
468605,
},
["Playing Ball [DNT]"] = {
468607,
473392,
1217089,
},
["Glyph Dummy Aura"] = {
468609,
},
["Cleanup After Cutscene MCS [DNT]"] = {
468610,
},
["[DNT]In Chains"] = {
468612,
},
["跳躍火花"] = {
468613,
468616,
468618,
468619,
468648,
468841,
468844,
468845,
468846,
1218598,
},
["不屈咆哮"] = {
468617,
},
["強效撕裂"] = {
468623,
},
["強效撕扯"] = {
468624,
},
["碎地者"] = {
468626,
1213694,
1213695,
1215850,
1215852,
},
["[DNT] Water Cosmetic"] = {
468628,
},
["[DNT] Set World State"] = {
468629,
},
["KC: Civilian Rescued [DNT]"] = {
468634,
},
["[DNT] Tripwire"] = {
468636,
1242833,
1257118,
},
["[DNT] Tripwire Beam"] = {
468637,
},
["[DNT]Q01 Belx Proxy Convo"] = {
468641,
},
["[DNT] Ping Tripwire Creator"] = {
468642,
1257120,
},
["[DNT] Attune Fizzle"] = {
468645,
},
["[DNT] Attune Success"] = {
468646,
},
["解除引線"] = {
468650,
},
["黑血轟炸"] = {
468651,
470302,
},
["[DNT]Summon Keets"] = {
468657,
},
["元素大屠殺"] = {
468658,
472312,
},
["流水電擊"] = {
468661,
},
["[DNT]Keets Explsion"] = {
468662,
},
["[DNT]Keets Explosion Do Not Use"] = {
468664,
},
["[DNT]Explosion Effect"] = {
468669,
},
["黑石深淵（普通團隊副本）"] = {
468675,
468676,
},
["蟹爆"] = {
468679,
},
["[DNT] Attune Explode"] = {
468681,
},
["增幅水晶掃描器"] = {
468682,
471161,
},
["迴力扳手"] = {
468691,
},
["黑鐵炸藥"] = {
468692,
468795,
},
["毀滅失控"] = {
468694,
},
["蛇皮箭袋"] = {
468695,
},
["[DNT]Darkfuse Smuggler Attack"] = {
468699,
},
["盤蛇打擊"] = {
468701,
1282710,
},
["[DNT] Can See Renzik and Gazlowe End Loc 2"] = {
468702,
},
["盤蛇律動"] = {
468703,
},
["盤蛇祝福"] = {
468704,
},
["[DNT] Floating Projections Bronze Effects - Tanaris"] = {
468706,
},
["[DNT] Chromie Changes Codex CDI"] = {
468708,
},
["[DNT]Summon Glizza"] = {
468709,
},
["[DNT]Summon Razi"] = {
468711,
},
["[DNT] Pamsy's Crew"] = {
468712,
},
["[DNT] Chromie Changes Codex CDI - Passenger"] = {
468715,
},
["Balloon Burst (DNT)"] = {
474648,
},
["瑪格接手出擊"] = {
468728,
},
["黏稠猛擊"] = {
468730,
468734,
},
["[DNT] Summon Gold-Crazed Creatures"] = {
468731,
},
["[DNT] Ping Vrykul Area Trigger"] = {
468744,
},
["Bazooka Visual (DNT)"] = {
468752,
},
["[DNT] Crystalline Zap Visual"] = {
468753,
},
["晶化放電"] = {
468754,
},
["火箭筒衝擊"] = {
468755,
468756,
1225223,
},
["Bazooka Ping (DNT)"] = {
468760,
},
["濺泥踐踏"] = {
468765,
},
["Special Assignment Unlocked"] = {
468772,
},
["[DNT] Ping Inert Guard Area Trigger"] = {
468786,
},
["Vrykul Spawn [DNT]"] = {
468787,
},
["[DNT] Cosmetic - Rummage Dirt"] = {
468788,
},
["吉接手出擊"] = {
468794,
},
["綠色束帶"] = {
468797,
},
["作弊"] = {
468801,
},
["[DNT] Ride Mana Ray"] = {
468804,
470256,
},
["[DNT] Ping Duelists"] = {
468819,
},
["[DNT] Ping Duelists - On Death/Leave Combat"] = {
468821,
},
["[DNT] Kill Credit: Open Chest"] = {
468834,
},
["[DNT]Q02 Turn In Proxy Convo"] = {
468835,
},
["Cheer on Cast [DNT]"] = {
468847,
},
["蘇打汽水"] = {
468855,
468857,
},
["[DNT]Flag Tracking Quest - Cauldron"] = {
468856,
},
["[DNT]Flag Tracking Quest - Abandoned Toolbox"] = {
468858,
},
["[DNT]Flag Tracking Quest - Unsupervised Takeout"] = {
468859,
},
["[DNT]Flag Tracking Quest - Golf Club"] = {
468860,
},
["[DNT]Flag Tracking Quest - Cocktail"] = {
468861,
},
["[DNT]Flag Tracking Quest - Kaja Cooler"] = {
468864,
},
["[DNT]Flag Tracking Quest - Barbecue"] = {
468865,
},
["[DNT]Flag Tracking Quest - Cards"] = {
468866,
},
["豪華電梯"] = {
468868,
},
["[DNT] Use Spring Taxi"] = {
468870,
468871,
},
["紅色柏油"] = {
468872,
469794,
469829,
1263617,
},
["Summon Vrykul [DNT]"] = {
468876,
469366,
},
["雙重極惡射擊"] = {
468877,
469490,
469491,
469601,
1220398,
1220399,
1220447,
1223085,
},
["Xal'atath teleporting"] = {
468878,
},
["地震牽制"] = {
468886,
468907,
468920,
470656,
},
["\"Market Research\" - Hips Stand and Drink [DNT]"] = {
468905,
},
["記憶甦醒"] = {
468906,
1217307,
},
["[DNT]Summon 3 Minus Slimes"] = {
468910,
},
["[DNT]Summon Random Slimes"] = {
468911,
},
["裂耳"] = {
468915,
},
["[DNT] Stave Bunny - Maintain Summon"] = {
468916,
},
["[DNT] Stave Bunny - Summon"] = {
468917,
},
["[DNT] Start Heaps Arrival Conversation"] = {
468918,
},
["[DNT]Summon 2 Regular Slimes"] = {
468921,
},
["[DNT]Summon 1 Big Slime"] = {
468922,
},
["無情命令"] = {
468931,
468935,
},
["扳手重擊"] = {
468932,
},
["尋日者蘑菇"] = {
468936,
},
["[DNT] In Own Plot"] = {
468939,
},
["安靜！"] = {
468940,
},
["解封中"] = {
468941,
1223691,
1223692,
1265303,
},
["[DNT] Stave Bunny Target - Maintain Summon"] = {
468943,
},
["[DNT] Stave Bunny Target - Summon"] = {
468944,
},
["Vrykul Spawn Memory Test [DNT]"] = {
468950,
},
["[DNT] Teleport Random"] = {
468956,
},
["俯瞰"] = {
468957,
},
["奇幻球"] = {
468958,
468968,
468970,
470762,
473032,
473034,
},
["天文衝擊"] = {
468960,
},
["[Do not use][DNT]Ferocious Slam"] = {
468972,
},
["Berserk [DNT]"] = {
468973,
},
["尖叫分貝"] = {
468980,
470701,
},
["[DNT]Phase Joseph Kill Credit"] = {
468996,
},
["[DNT] Spawn Wave Bunnies"] = {
468998,
},
["刺耳哀號"] = {
469001,
469002,
},
["影衛火砲"] = {
469003,
},
["流星冰雹"] = {
469004,
},
["影衛小艇"] = {
469011,
},
["萊莉亞‧追夢者"] = {
469014,
},
["維持材料任務給予者"] = {
469017,
},
["[DNT] Mech Electric VFX"] = {
469022,
1217966,
},
["[DNT] Q07a - Echoes Visible"] = {
469027,
},
["[DNT] Echo Surveyor Blastoff"] = {
469040,
},
["痛苦折磨"] = {
469108,
469117,
},
["灼熱破片"] = {
469043,
472333,
},
["Apply Goblin Mask [DNT]"] = {
469044,
},
["[DNT] Board Game Cosmetic"] = {
469050,
},
["On Quest Accept - Alleria Windrunner"] = {
469071,
},
["[DNT] Battlefield Explosion - Trigger Random Explosion"] = {
469078,
},
["[DNT] Battlefield Explosion - 001"] = {
469089,
},
["夜光結界"] = {
469095,
},
["[DNT] Can Start Q07/08 Conversation"] = {
469096,
},
["[DNT] Start Q07/08 Conversation"] = {
469097,
},
["[DNT] Trigger on Missle"] = {
469100,
},
["[DNT] Battlefield Explosion - 002"] = {
469102,
},
["[DNT] Battlefield Explosion - 003"] = {
469103,
},
["[DNT] Battlefield Explosion - 004"] = {
469104,
},
["維酷符文"] = {
469109,
469111,
},
["[DNT] Battlefield Explosion - 005"] = {
469116,
},
["[DNT]Q09 Proxy Convo"] = {
469118,
},
["晶化消失"] = {
469120,
},
["[DNT] Chromie Transforms"] = {
469125,
},
["遊戲物體消除效果"] = {
469129,
470621,
},
["遊戲物體消除週期"] = {
469130,
470622,
},
["[DNT] Close to Durzan"] = {
469164,
},
["[DNT] Cancel Close to Durzan"] = {
469165,
},
["\"Market Research\" - Bakishroth Clone Name Change [DNT]"] = {
469171,
},
["[DNT] Tuning Stave Bunny Visual"] = {
469175,
},
["[DNT] Can Start Q010/011 Conversation"] = {
469176,
},
["[DNT] Start Q010/011 Conversation"] = {
469177,
},
["[DNT] Summon Stave"] = {
469178,
},
["[DNT] Maintain - Summon Stave"] = {
469179,
},
["\"An Eye for Trouble\" - Bakishroth the Empowered Flavor Beam [DNT]"] = {
469185,
},
["機械殘骸"] = {
469192,
},
["J-16破壞者火箭標記"] = {
469196,
},
["[DNT]Q013 Turn In Proxy Convo"] = {
469197,
},
["J-16破壞者火箭"] = {
469200,
469281,
469282,
},
["天降之物！"] = {
469205,
469408,
},
["[DNT]Chain Beam"] = {
469207,
},
["野蠻俱樂部"] = {
469213,
469214,
469215,
1219406,
1219419,
},
["[DNT] Visiting Neighbor Plot"] = {
469226,
},
["Cleanup After Cutscene FWT [DNT]"] = {
469240,
},
["Cleanup After Cutscene FID [DNT]"] = {
469241,
},
["樣品投擲"] = {
469243,
},
["[DNT] Summon Guard"] = {
469244,
},
["[DNT] Ping Big Kinook"] = {
469249,
},
["[DNT] Ping Lorewalker Cho"] = {
469250,
},
["[DNT] Ping Maru"] = {
469251,
},
["[DNT] Ping Reshad"] = {
469252,
},
["[DNT] Ping Jepetto"] = {
469253,
},
["信"] = {
469255,
},
["[DNT] Inert Area Trigger"] = {
469264,
469267,
469268,
469269,
},
["[DNT] Summon Companion"] = {
469275,
},
["可敬犧牲"] = {
469279,
469283,
},
["超能線圈"] = {
473164,
1219100,
},
["[DNT] Leaky Gasket Interact"] = {
469288,
469289,
},
["Summon Hyena - Sound Only"] = {
469291,
},
["Summon T0 Slime (3) [DNT]"] = {
469292,
},
["Summon T1 Slime (1) [DNT]"] = {
469294,
},
["Summon Corpse Bird - Sound Only"] = {
469298,
},
["自由戰馬"] = {
469304,
},
["攜帶煙火"] = {
469307,
},
["[DNT] Combat Role Unset"] = {
469310,
},
["[DNT] No Curio Selected"] = {
469315,
},
["邪不勝正"] = {
469317,
},
["淨化燃炎"] = {
469318,
469572,
},
["煙火載具"] = {
469319,
},
["公正守護"] = {
469321,
},
["聖光面容"] = {
469325,
},
["Ingredient A - Visuals"] = {
469336,
},
["灌能燼釀蜜酒"] = {
469338,
},
["纏網之斧"] = {
469339,
},
["粉碎殘響"] = {
469340,
},
["守墓者之斧"] = {
469341,
},
["蛋白石百合"] = {
469342,
},
["翠玉珍珠"] = {
469343,
},
["熔火雷霆"] = {
469344,
469346,
1220842,
},
["[DNT] Shadowcrown Suicide Spell"] = {
469354,
},
["超能炸彈"] = {
469359,
469361,
1218983,
1218984,
1226627,
},
["丟擲超能炸彈"] = {
471592,
1226597,
1226633,
1226634,
},
["[DNT] Trigger on Missile"] = {
469367,
},
["I'm Dead !(DNT)"] = {
469368,
},
["爆炸性貨物"] = {
469375,
469384,
470047,
470049,
470158,
},
["攜帶爆爾夫球！"] = {
469381,
469412,
},
["戳爆爾夫球"] = {
469383,
1225112,
1225119,
1225120,
1225121,
},
["穿孔傷"] = {
469391,
469393,
},
["重低音"] = {
469392,
},
["11.1 Undermine - WQ - Simple 07 - Bilgewater - Credit and Aura Remove [DNT]"] = {
469394,
},
["Return Boomball - COSMETIC"] = {
469398,
},
["即興迴盪"] = {
469399,
},
["[DNT] Wastelanders Dissolve Out"] = {
469401,
},
["[DNT] Sand Camera Effect"] = {
469402,
},
["[DNT] Sand Dissolve Long"] = {
469403,
},
["大喊！"] = {
469405,
},
["[DNT] Wastelanders Dissolve Out - No Anim"] = {
469406,
},
["[DNT] Moira Thaurissan"] = {
469407,
469418,
469437,
469448,
469450,
469501,
469502,
469503,
469504,
469505,
469506,
469507,
469508,
469509,
469510,
469511,
469512,
469513,
469514,
469515,
469516,
469517,
469518,
469519,
469520,
469522,
469523,
469524,
469525,
469526,
469527,
469528,
469529,
469530,
469531,
469532,
469533,
469534,
469535,
469536,
469538,
469539,
469540,
469541,
469542,
469543,
469544,
469545,
469546,
469547,
469549,
469550,
469551,
469552,
469553,
469554,
469555,
469556,
469557,
469558,
469559,
469560,
469561,
469562,
469563,
},
["神性馬刺"] = {
469409,
},
["公正獎勵"] = {
469411,
},
["執光者"] = {
469416,
},
["移除裝束"] = {
469424,
},
["共鳴浪潮"] = {
469425,
469426,
469427,
469429,
470964,
471221,
},
["賽斯的微風"] = {
470168,
},
["[DNT] Cosmetic - Emote Reading Book [5sec]"] = {
469432,
},
["[DNT] Force Kelsey Yance: Read a Book"] = {
469438,
},
["激勵守衛"] = {
469439,
},
["神聖緩刑"] = {
469445,
},
["絕對禦盾"] = {
469447,
},
["PH錐形範圍技能"] = {
469449,
},
["[DNT] In Area"] = {
469451,
},
["Ingredient B - Visuals"] = {
469453,
},
["Ingredient C - Visuals"] = {
469462,
},
["[DNT] Fortune Marker - 02 - Face: 01 Ace"] = {
469464,
},
["[DNT] Fortune Marker - 02 - Face: 02 Two"] = {
469465,
},
["[DNT] Fortune Marker - 02 - Face: 03 Three"] = {
469466,
},
["[DNT] Fortune Marker - 02 - Face: 04 Four"] = {
469467,
},
["Ingredient D - Visuals"] = {
469468,
},
["[DNT] Fortune Marker - 02 - Face: 05 Five"] = {
469469,
},
["[DNT] Fortune Marker - 02 - Face: 06 Six"] = {
469470,
},
["[DNT] Fortune Marker - 02 - Face: 07 Seven"] = {
469471,
},
["[DNT] Fortune Marker - 02 - Face: 08 Eight"] = {
469472,
},
["神聖之境"] = {
469476,
},
["[DNT] Low Breath Warning"] = {
469477,
},
["淤泥之爪"] = {
469478,
469479,
472878,
},
["[DNT][DNT] Earthen Female Spyglass"] = {
469482,
},
["[DNT] Wastelander Dissolve In"] = {
469483,
},
["[DNT] Crate"] = {
469485,
},
["[DNT] Writ-weaver Dissolve In"] = {
469488,
},
["[DNT] Summoner Reverse Cast"] = {
469494,
},
["[DNT] Ping Stave Bunnies"] = {
469495,
},
["洞穴光環"] = {
469498,
469500,
},
["公正斬擊"] = {
469564,
469568,
},
["[DNT] Hammering"] = {
469565,
469567,
1260350,
},
["聲音檢查"] = {
469573,
469631,
},
["[DNT][DNT] Random Teleport"] = {
469574,
},
["受詛咒的英海迪爾"] = {
469589,
469590,
},
["[DNT] Ale Spill"] = {
469591,
469603,
},
["[DNT] Wastelanders Dissolve Out 02"] = {
469596,
},
["[DNT] Wind Dissolve + Transform Invis Stalker - Fast"] = {
469598,
},
["[DNT] Mopping"] = {
469600,
},
["燃焰龍捲風"] = {
469608,
469621,
469633,
470175,
1251260,
1283558,
1283561,
1310119,
},
["Door VFX"] = {
469609,
},
["攜帶迷你增幅裝置"] = {
469639,
},
["放下迷你增幅裝置"] = {
469640,
469641,
},
["武器測試"] = {
469645,
},
["歐薇娜之怒"] = {
469747,
473911,
},
["太嗨了…"] = {
469650,
1218045,
},
["毀滅根鬚"] = {
469654,
},
["藥水進度"] = {
469655,
},
["Remove a Stack [DNT]"] = {
469656,
1270698,
1270777,
},
["回音扭曲"] = {
469671,
469705,
},
["[DNT] Brawl Aura"] = {
469693,
},
["投擲麥酒"] = {
469694,
469695,
},
["[DNT]Stomp Termite"] = {
469696,
},
["[DNT]Termite Aura"] = {
469697,
},
["戰火淬鍊"] = {
469701,
},
["爪鉤固定點"] = {
469702,
},
["[DNT] Invisible Vehicle"] = {
469720,
},
["逆流沖洗"] = {
469721,
469812,
},
["Cancel Arc Emitter [DNT]"] = {
469727,
},
["[DNT] Surveyor Destroy"] = {
469738,
},
["[DNT] Echo Surveyor Object Attachment"] = {
469745,
},
["[DNT] Balloon Aura - Trading Post - Light Blue"] = {
469748,
},
["拿著煙火"] = {
469749,
},
["收集材料！"] = {
469750,
},
["[DNT] Balloon Aura - Trading Post - Light Blue - Trading Post Credit"] = {
469751,
},
["[DNT] Balloon Aura - Trading Post - Dark Blue - Trading Post Credit"] = {
469752,
},
["[DNT] Balloon Aura - Trading Post - Bronze - Trading Post Credit"] = {
469755,
},
["[DNT] Balloon Aura - Trading Post - Gold - Trading Post Credit"] = {
469756,
},
["[DNT] Balloon Aura - Trading Post - Dark Blue"] = {
469757,
},
["[DNT] Balloon Aura - Trading Post - Bronze"] = {
469760,
},
["[DNT] Balloon Aura - Trading Post - Gold"] = {
469763,
},
["灼焚岩漿"] = {
469765,
},
["祝福之喚"] = {
469770,
},
["指揮進攻"] = {
469780,
},
["Cosmetic - Goo Spash (Green) [DNT]"] = {
469782,
},
["Cosmetic - Goo Spash (Purple) [DNT]"] = {
469783,
},
["Cosmetic - Goo Spash (Blue) [DNT]"] = {
469785,
},
["11.1 Undermine - Bilgewater - Simple 06 - Cancel Firework Aura"] = {
469786,
},
["Cosmetic - Goo Spash (Red) [DNT]"] = {
469787,
},
["[DNT] Dance Party"] = {
469790,
},
["[DNT]Gryphon Corruption Beam"] = {
469791,
},
["為了聯盟"] = {
469801,
472307,
},
["口袋之沙"] = {
469802,
},
["泡沫嗝"] = {
469816,
469818,
},
["抄錄科學資料"] = {
469827,
},
["故事登場 - 故事01"] = {
469830,
},
["超級熔岩彈幕"] = {
469835,
469842,
469851,
469864,
},
["著迷！"] = {
469834,
472298,
472299,
1218351,
},
["Anim Replacement - WAWalk over Walk"] = {
469836,
},
["故事登場 - 故事02"] = {
469837,
},
["故事登場 - 故事03"] = {
469838,
},
["[DNT]Gryphon Visual Spell"] = {
469839,
},
["Customspell02 > Customspell04 [DNT]"] = {
469844,
},
["哨兵 - 貓頭鷹 - 消散"] = {
469845,
},
["哨兵 - 貓頭鷹 - 排除"] = {
469846,
},
["[DNT] Debug"] = {
469852,
},
["|cffFFD200放置蠟燭"] = {
469853,
},
["|cffFFD200放置風之圖騰"] = {
469854,
},
["[DNT] Barge Visual"] = {
469856,
},
["[DNT] Ride Barge - Pt 3"] = {
469860,
},
["[DNT] Ride Barge - Pt 2"] = {
469861,
},
["[DNT] Ride Barge - Pt 0"] = {
469862,
},
["[DNT] Ride Barge - Pt 1"] = {
469863,
},
["黑石深淵（隨機團隊副本）"] = {
469866,
469867,
469868,
},
["迅捷穩速飛行"] = {
469875,
},
["鋒銳鱗片"] = {
469880,
},
["凱贊之眼"] = {
469889,
},
["將土整平"] = {
469894,
},
["[DNT] Crystalline Charge Visual"] = {
469896,
},
["晶化充能"] = {
469897,
},
["魔能飢渴"] = {
469898,
},
["廢料傾倒"] = {
469900,
469901,
},
["[DNT] FX"] = {
469902,
},
["轉動齒輪"] = {
469917,
},
["[DNT] Fireworks"] = {
469923,
},
["鬼魅伏擊"] = {
469924,
},
["受致命一擊引導"] = {
469937,
},
["受加速引導"] = {
469938,
},
["受精通引導"] = {
469941,
},
["受臨機應變引導"] = {
469942,
471531,
},
["滯留恩典"] = {
469945,
469946,
469947,
},
["[DNT] Barge Interact"] = {
469949,
},
["[DNT] General Angerforge"] = {
469953,
},
["[DNT]Teleport Void Fragment"] = {
469960,
469961,
},
["[DNT] Wounded Ray"] = {
469969,
},
["[DNT] Warp Stalker Emerge"] = {
469972,
},
["[DNT] Shahata - Summon"] = {
469975,
},
["[DNT] Shahata - Maintain Summon"] = {
469976,
},
["[DNT] Summon Shahata + Bunny"] = {
469978,
},
["[DNT] Spawn Warpstalker"] = {
469979,
},
["Holding Drink [DNT]"] = {
469980,
},
["殺戮格擋屏障"] = {
469981,
472481,
1214843,
1214850,
},
["[DNT]Rouse Worker"] = {
469983,
},
["韌化的風暴毛皮"] = {
469989,
},
["[DNT][DNT] Select Scenario Step"] = {
470000,
},
["砸落飲料"] = {
470006,
},
["英勇踢擊"] = {
470013,
},
["召喚低音喇叭"] = {
470019,
},
["專屬法術"] = {
470021,
},
["[DNT] Dawnbreaker Interior Player Remover"] = {
470023,
470030,
},
["回音踐踏"] = {
470025,
473689,
},
["剃絞藤蔓"] = {
470038,
470039,
470041,
470043,
472819,
472858,
473508,
},
["水晶猛擊"] = {
470040,
},
["Periodic Check (DNT)"] = {
470045,
},
["Energy to 0 [DNT]"] = {
470048,
},
["聚能之水"] = {
470076,
470077,
},
["[DNT] Crash - Fade to Black"] = {
470083,
},
["[DNT] Phase Transition Cover"] = {
470084,
},
["標記賓果卡片"] = {
470086,
},
["熔化黃金池"] = {
470088,
},
["失去搭檔"] = {
470090,
470091,
},
["[DNT] Reliquary Cosmetic Attachment"] = {
470093,
},
["不穩定的原型"] = {
470096,
470097,
470102,
470298,
470390,
470400,
473664,
473667,
474252,
1216404,
},
["[DNT] Cosmetic Channel Effect"] = {
470111,
},
["[DNT] Exit Mount Spell"] = {
470114,
1231026,
},
["[DNT] Disable Auto Attack"] = {
470115,
},
["忠貞打擊"] = {
470116,
},
["玩具劍與盾"] = {
470119,
},
["[DNT]Flag Tracking Quest - Unexploded Firework"] = {
470133,
},
["遞送報紙"] = {
470135,
470139,
},
["天降恩典"] = {
470137,
470138,
},
["Informed Citizen - Name Override [DNT]"] = {
470140,
},
["Cosmetic - Reading Scroll, Upper Only"] = {
470141,
},
["杯子"] = {
470142,
},
["小鋸刃"] = {
470143,
},
["Malinformed Citizen - Name Override [DNT]"] = {
470145,
},
["[DNT] Lightning Teleport Visual"] = {
470148,
},
["[DNT] Teleport to Ground"] = {
470155,
},
["駭人傷口"] = {
470159,
},
["海妖竊賊"] = {
470169,
471192,
},
["海妖之翼"] = {
470170,
},
["炸彈隊"] = {
470172,
473075,
473077,
473078,
},
["爪鉤地"] = {
470173,
1294161,
1295675,
},
["[DNT]Flag Tracking Quest - Inert Plunger Activated"] = {
470174,
},
["潮汐引導"] = {
470178,
},
["暴風翻湧"] = {
470183,
},
["[DNT] Test Black Rook Hold"] = {
470185,
},
["Act 1 - Q04a/b - Quest Accept Conversation [DNT]"] = {
470189,
},
["Bird Purchase Confirmed [DNT]"] = {
470192,
470193,
},
["Bird Purchase Maintain [DNT]"] = {
470195,
},
["Bird Summon [DNT]"] = {
470196,
},
["電擊繫鏈"] = {
470202,
},
["腐蝕熱能"] = {
470211,
},
["魔法飛彈"] = {
470215,
},
["悲痛之握"] = {
470217,
},
["低語瘋狂"] = {
470221,
},
["暗焰燃燒"] = {
470225,
},
["異端熔岩"] = {
470227,
},
["暗影熔岩引導"] = {
470229,
},
["神聖訊息"] = {
470231,
},
["Bird Purchase Event [DNT]"] = {
470232,
},
["黑水網子"] = {
470236,
},
["阿拉希飛船"] = {
470239,
},
["黑暗詛咒"] = {
470243,
},
["暴衝！"] = {
470248,
470251,
470252,
470254,
},
["[DNT] Empowering Visual"] = {
470249,
},
["狂亂之拳"] = {
470250,
},
["被幻覺折磨"] = {
470255,
},
["[DNT] Cosmetics"] = {
470268,
},
["[DNT] Teleport to Store Location"] = {
470275,
},
["[DNT] Q04a+b Complete Conv"] = {
470278,
},
["[DNT] Interact Condition Test Spell"] = {
470281,
},
["召喚海角"] = {
470282,
470283,
},
["[DNT] Interact Condition Test Interaction Spell"] = {
470285,
},
["淵喉之行"] = {
470291,
470292,
470293,
},
["[DNT] Intimidation"] = {
470299,
},
["蟲群旋轉"] = {
470303,
},
["[DNT] Trigger Aura"] = {
470304,
},
["強制吸血"] = {
470308,
470321,
},
["供應食物"] = {
470309,
470311,
},
["除蚤藥浴桶控制器"] = {
470313,
},
["除蚤藥浴桶使用計數器"] = {
470315,
},
["未解的紫晶符文鎖"] = {
470322,
},
["退後"] = {
470323,
470333,
471872,
471892,
471929,
1213798,
1213799,
},
["狂亂鑽地"] = {
470335,
470336,
470339,
470357,
},
["Cancel Serving Food [DNT]"] = {
470342,
},
["超級充能器"] = {
470347,
},
["霹靂之湧"] = {
470351,
1293210,
},
["加里維克斯"] = {
470365,
470444,
471584,
1214768,
1219113,
1219127,
1219128,
1219129,
1219130,
1219131,
1219132,
1219133,
1219134,
1219135,
1219136,
1219137,
1219138,
1219139,
1219140,
1219141,
1219142,
1219143,
1219144,
1219145,
1219146,
1219147,
1219148,
1219149,
1219151,
1219152,
1219282,
1222953,
1223659,
1241430,
},
["生成幼蛛"] = {
470366,
470368,
},
["垃圾堆重擊"] = {
470382,
470384,
470385,
470393,
470906,
},
["警報尖嘯"] = {
470397,
},
["按下按鍵！"] = {
470404,
},
["被釋放的居民"] = {
470407,
},
["Excavating [DNT]"] = {
470408,
470571,
},
["扮演繪畫模特兒"] = {
470410,
},
["Cosmetic - Explode, then Burn (Small) [DNT]"] = {
470413,
},
["Kill Credit: Posed for Painting [DNT]"] = {
470417,
},
["醒目標示元素"] = {
470418,
},
["閃電箭醒目標示"] = {
470419,
},
["閃電鏈醒目標示"] = {
470420,
},
["烈焰震擊醒目標示"] = {
470421,
},
["熔岩爆發醒目標示"] = {
470422,
},
["大地震擊醒目標示"] = {
470423,
},
["地震術醒目標示"] = {
470424,
},
["風暴守護者醒目標示"] = {
470425,
},
["風暴元素醒目標示"] = {
470426,
},
["卓越術醒目標示"] = {
470427,
},
["Blood Visual [DNT]"] = {
470428,
},
["探究旅程經驗值"] = {
470431,
1258137,
1309854,
},
["交談"] = {
470432,
},
["詭異之力"] = {
470433,
},
["最後一哩運送"] = {
470434,
},
["[DNT] Reliquary Cosmetic Attachment - No Bubble"] = {
470436,
},
["[DNT] Projection Cosmetic"] = {
470437,
},
["[DNT] Knowledge"] = {
470439,
},
["[DNT] Fennad Chain - Left"] = {
470440,
},
["[DNT] Fennad Chain - Right"] = {
470443,
},
["小型垃圾"] = {
470447,
471175,
471177,
471289,
},
["[DNT] Stay A While Aura"] = {
470448,
},
["<DNT> Launch Player Choice Menu"] = {
470450,
},
["Act 1 - Q04+ - Area - Oztan Isle - Summon Arator [DNT]"] = {
470452,
},
["Act 1 - Q04+ - Oztan Isle - Summoned Arator Guardian Aura [DNT]"] = {
470456,
},
["與狐狸一起狩獵"] = {
470461,
470463,
470482,
},
["拆解護甲"] = {
470464,
470465,
},
["重組護甲"] = {
470467,
},
["[DNT] Wind Effect"] = {
470470,
},
["聖火打擊"] = {
470471,
},
["灼燒懺悟"] = {
470472,
},
["蛛網打擊"] = {
470473,
},
["黏稠繫鏈"] = {
470474,
},
["[DNT] Cancel All Barge Auras"] = {
470476,
},
["酸性腐蝕"] = {
470477,
},
["[DNT] Trading Post Kill Credit"] = {
470485,
},
["散播小炸彈"] = {
470498,
470499,
470502,
},
["Guardian Aura [DNT]"] = {
470505,
470577,
},
["[DNT] Maw - Arator Guardian Aura"] = {
470507,
},
["[DNT] Area - The Maw - Summon Arator"] = {
470508,
},
["璀璨守護者"] = {
470511,
},
["離開風暴"] = {
470514,
470521,
471413,
1216157,
},
["蛛網緊縛"] = {
470515,
470561,
470563,
470565,
470567,
470569,
470576,
470583,
470584,
470585,
470586,
470708,
470711,
},
["對訊號進行三角測量"] = {
470520,
1219637,
1219638,
},
["風暴逼近"] = {
470523,
},
["Hunt Cancel [DNT]"] = {
470524,
},
["[DNT] Luke Geoset Change Test"] = {
470531,
},
["蘇琪‧拴鉗"] = {
470533,
},
["Channel: Earth Beam to Target [DNT]"] = {
470539,
},
["雙生綠葉"] = {
470540,
},
["Ping Renzik [DNT]"] = {
470544,
},
["強化迅癒"] = {
470549,
},
["Missile: Earth [DNT]"] = {
470550,
},
["Channel: Holy Beam to Target [DNT]"] = {
470551,
1225373,
1259354,
},
["Missile: Holy [DNT]"] = {
470552,
},
["Channel: Lava Beam to Target [DNT]"] = {
470553,
},
["Missile: Lava [DNT]"] = {
470554,
},
["Channel: Lightning Beam to Target [DNT]"] = {
470555,
},
["Missile: Lightning [DNT]"] = {
470557,
},
["12.0 Z2 - BESTIARY SPAWNS ACTIVE"] = {
470560,
},
["再生湧動"] = {
470562,
},
["Choking on Smoke [DNT]"] = {
470572,
470573,
},
["Summon Alleria [DNT]"] = {
470578,
},
["Inspected [DNT]"] = {
470589,
},
["強勢感應"] = {
470668,
},
["哥布林齒輪箱"] = {
470673,
},
["[DNT] Detective Vision Test"] = {
470681,
},
["[DNT] Detective Vision Target"] = {
470682,
},
["機甲暴衝"] = {
470686,
470691,
470693,
470695,
},
["召喚受縛的虛無爪牙"] = {
470689,
},
["虛無入侵"] = {
470697,
},
["[DNT] Winner Name Callout"] = {
470699,
470822,
},
["Ping Alleria [DNT]"] = {
470707,
1221567,
1221569,
},
["<DNT> Arrow to Destination - T07"] = {
470709,
},
["<DNT> Cancel Arrow to Destination - T07"] = {
470710,
1233037,
},
["Snuffling Weekly Tracker<DNT>"] = {
470714,
},
["Kill Credit: Fruit Jumped On (ERW)"] = {
470718,
},
["Jump on Fruit - Proc [DNT]"] = {
470721,
470767,
},
["Act 1 - Q04a - Combat Conversation Area Trigger [DNT]"] = {
470722,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Dance and Applaud (Hufton)"] = {
470725,
},
["閃爍粉碎"] = {
470726,
},
["氣體擴散器"] = {
470734,
470740,
},
["Jump on Fruit - Boss Emote [DNT]"] = {
470741,
},
["<DNT> Fear Nearby"] = {
470742,
},
["<DNT> Knockback"] = {
471446,
1272064,
},
["<DNT> Bounce Nearby"] = {
470752,
},
["Ping Targets [DNT]"] = {
470754,
1239515,
1266119,
1295758,
},
["燒蝕光束"] = {
470760,
470761,
},
["Cosmetic - BarPatronStand and Drink Breakable (Draenei Female, Bar Drink)"] = {
470768,
},
["[Do not Use][DNT]Earth Trap"] = {
470809,
470812,
470835,
472498,
},
["<DNT> Arrow to Destination - T08"] = {
470770,
},
["<DNT> Cancel Arrow to Destination - T08"] = {
470771,
1233038,
},
["<DNT> Arrow to Destination - T09/T16"] = {
470774,
},
["<DNT> Cancel Arrow to Destination - T09/T16"] = {
470775,
1233039,
1233044,
},
["枯燥話題"] = {
470776,
470801,
},
["校準水晶"] = {
470777,
470779,
},
["[DNT] Soul Sickness"] = {
470803,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
470805,
},
["<DNT> Cancel Gas Diffuser Aura"] = {
470811,
},
["<DNT> Cancel Arrow to Destination AND Cancel Aura"] = {
470813,
470887,
470924,
470992,
474266,
1233040,
1233042,
},
["[DNT] UIAction Test"] = {
470819,
},
["撬出歌唱黃水晶"] = {
470821,
},
["Spawn cast [DNT]"] = {
470838,
},
["唾液四射"] = {
470845,
470846,
},
["[Do not Use][DNT]Wild Bite"] = {
470851,
},
["Kill Credit: Crystal Aligned (ERW)"] = {
470852,
},
["Phase Lock"] = {
470862,
},
["移除人民的英雄"] = {
470863,
},
["AI Say To Player (Override Points) to Demon Creator"] = {
470869,
},
["Goblin Work [DNT]"] = {
470870,
},
["膿瘡上鉤拳"] = {
470873,
},
["RP Chat Bubble on Xal'atath [DNT]"] = {
470874,
1217182,
1235748,
},
["Xal'atath Broken Dome Stay Awhile Heard [DNT]"] = {
470875,
},
["華麗誘惑"] = {
470878,
1251293,
},
["瑞西披風"] = {
470879,
},
["Generic: Root Self for 10 Seconds (Hufton)"] = {
470880,
},
["引擎：普茲克標準"] = {
470881,
},
["引擎：GNZ空氣大師9000型"] = {
470882,
},
["引擎：G77C特級"] = {
470883,
},
["打開車庫"] = {
470884,
},
["Transition Start Spell [DNT]"] = {
470885,
},
["拿著額外煙火"] = {
470888,
},
["退出幻象"] = {
470890,
1235231,
1277447,
},
["[DNT] Forge Device"] = {
470893,
},
["<DNT> Area Trigger Visibility - O2a"] = {
470894,
},
["不受束縛"] = {
470895,
},
["<DNT> Area Trigger Visibility - O2b"] = {
470896,
},
["<DNT> Area Trigger Visibility - O2c"] = {
470897,
},
["<DNT> Cancel Arrow - O2a"] = {
470898,
},
["<DNT> Cancel Arrow - O2b"] = {
470899,
},
["<DNT> Cancel Arrow - O2c"] = {
470900,
},
["<DNT> Cancel All Auras and Channels - T11 - Party Time"] = {
470901,
1233041,
},
["魅影打擊"] = {
470902,
470903,
1239906,
1239907,
},
["[DNT] Placed Crystal Scanner"] = {
470904,
},
["分發煙火"] = {
470905,
},
["公證文件"] = {
470911,
},
["一捆報紙"] = {
470920,
},
["<DNT> Cancel Newspaper Delivery Aura"] = {
470921,
},
["紙張送達指示"] = {
470922,
},
["日常休息 - 斯賓荷斯"] = {
470927,
},
["車輪：比剛胎"] = {
470928,
},
["車輪：22H光頭胎"] = {
470929,
},
["車輪：GE86進階胎"] = {
470931,
},
["渦輪：狂野燃油0型"] = {
470932,
},
["收集公證權證"] = {
470933,
},
["渦輪：手搖曲柄"] = {
470934,
},
["渦輪：斯迪波爾"] = {
470935,
},
["基礎號角"] = {
470938,
},
["蜂鳴器"] = {
470939,
1223295,
},
["完整銅管樂團"] = {
470940,
1223299,
},
["老慢郎中"] = {
470941,
1223294,
},
["瘋狂旋律"] = {
470942,
1223296,
},
["[DNT] Costumed"] = {
470951,
},
["削斬之力"] = {
470952,
},
["[DNT] Ice Rink"] = {
470956,
},
["[DNT] Scarab Gong Cooldown"] = {
470958,
},
["巨龍踐踏"] = {
470967,
},
["秘法魔寵雕紋"] = {
470971,
},
["[DNT] Unbound Dissolve Out 2 sec"] = {
470972,
},
["<DNT> Learn Mount"] = {
470975,
},
["運輸管理局私掠者"] = {
470984,
},
["載具命中指示"] = {
470985,
},
["[DNT] Void Heart Cosmetic"] = {
470987,
471158,
},
["球體操作手冊"] = {
470990,
},
["<DNT> Cancel Vehicle Mod Aura"] = {
470991,
},
["撰魂師的允許"] = {
470996,
},
["[DNT] High Priest Cosmetic"] = {
470997,
},
["[DNT] High Priest Attach Cosmetic"] = {
470998,
},
["至暗之夜鍊金術"] = {
471003,
471016,
},
["至暗之夜鍛造"] = {
471004,
471017,
},
["至暗之夜烹飪"] = {
471005,
471018,
1257771,
},
["至暗之夜附魔"] = {
471006,
471019,
},
["至暗之夜工程學"] = {
471007,
471020,
},
["至暗之夜釣魚"] = {
471008,
471021,
1225340,
1257770,
},
["至暗之夜銘文學"] = {
471010,
471025,
},
["至暗之夜珠寶設計"] = {
471011,
471026,
},
["至暗之夜製皮"] = {
471012,
471027,
},
["至暗之夜採礦"] = {
471013,
471028,
},
["至暗之夜剝皮"] = {
471014,
471029,
},
["至暗之夜裁縫"] = {
471015,
471030,
},
["至暗之夜草藥學"] = {
471022,
},
["Act 2 - Q01 - K'aresh - Summoned Arator Guardian Aura [DNT]"] = {
471033,
},
["Act 2 - Q01 - Area - K'aresh - Summon Arator [DNT]"] = {
471035,
},
["公證權證"] = {
471049,
},
["跟隨歌聲"] = {
471053,
471054,
471474,
},
["Highlight Blocker [DNT]"] = {
471065,
1229284,
},
["傳統卓越術雕紋"] = {
471067,
},
["[DNT] Dig Override"] = {
471068,
},
["[DNT] Crystal Scanner Missile"] = {
471069,
},
["艾蘭里亞的虛無獵人陷阱"] = {
471079,
},
["失靈的顫音"] = {
471081,
471082,
},
["腳踝夾斷裝置"] = {
471088,
471467,
471470,
471477,
},
["裝備釣竿"] = {
471090,
},
["<DNT> Arrow to Destination - T14 - O1"] = {
471092,
},
["寵物1"] = {
471094,
},
["Binoculars [DNT]"] = {
471095,
1228099,
1258397,
},
["寵物2"] = {
471099,
},
["寵物3"] = {
471100,
},
["[DNT] Root Cosmetic"] = {
471101,
},
["<DNT> Cancel Arrow to Destination - T14 - 01"] = {
471104,
},
["取消寵物1"] = {
471105,
},
["取消寵物2"] = {
471106,
},
["取消寵物3"] = {
471107,
},
["<DNT> Arrow to Destination - T14 - O2a"] = {
471110,
},
["<DNT> Cancel Arrow to Destination - T14 - 02a"] = {
471111,
},
["<DNT> Arrow to Destination - T14 - O2b"] = {
471112,
},
["<DNT> Cancel Arrow to Destination - T14 - 02b"] = {
471113,
},
["<DNT> Arrow to Destination - T14 - O2c"] = {
471114,
},
["<DNT> Cancel Arrow to Destination - T14 - 02c"] = {
471115,
},
["<DNT> Cancel Arrow to Destination AND Cancel Auras"] = {
471116,
},
["[DNT] Push ActionSet O2a - Food Stall Vendor"] = {
471119,
},
["[DNT] Push ActionSet O2b - Cherry Garcia"] = {
471120,
},
["[DNT] Push ActionSet O2c - Skedgit Cinderbangs"] = {
471122,
},
["海妖使者"] = {
471123,
},
["角色清理行動"] = {
471129,
},
["[DNT] Waterwalk"] = {
471133,
},
["pscar test trinket 2"] = {
471140,
},
["[DND] Greench Pet Summon"] = {
471144,
},
["靈魂病"] = {
471159,
},
["Act 2 - Q03 - Group Stealth 01 - Alleria's Stealth Area Trigger [DNT]"] = {
471171,
},
["(DNT) Lightning Beam"] = {
471172,
},
["巴古斯崩塌洞穴"] = {
471173,
},
["[DNT] Rune VFX"] = {
471184,
},
["恐懼哀嚎"] = {
471187,
},
["修復電池"] = {
471191,
1223933,
},
["<DNT> Tutorial"] = {
471196,
},
["<DNT> Maintain Area Trigger"] = {
471201,
},
["Missile: Posion [DNT]"] = {
471202,
},
["Channel: Poison Beam to Target [DNT]"] = {
471203,
1270396,
1286540,
},
["Channel: Necromancy Beam To Target [DNT]"] = {
471204,
1223649,
},
["Missile: Nercromancy [DNT]"] = {
471205,
},
["Missile: Water [DNT]"] = {
471207,
},
["Channel: Water Beam to Target [DNT]"] = {
471208,
},
["[DNT] Ringing Deeps to Undermine"] = {
471209,
1213686,
},
["垃圾大師的超大磁鐵"] = {
1219661,
},
["[DNT] Reshii Cloak Bark"] = {
471215,
},
["小打小鬧"] = {
471218,
471219,
471714,
471716,
471721,
471723,
471724,
471725,
471756,
471757,
1215497,
1215869,
1215933,
1215938,
1215944,
1215945,
1215952,
1218235,
1218242,
1220991,
1220997,
1220999,
1221000,
1221006,
1221826,
},
["接受任務時 - 薩拉塔斯"] = {
471220,
},
["格林砲"] = {
471225,
1224669,
},
["[DNT] Capture Device - Impact"] = {
471230,
},
["[DNT] Capture Device - Channel, Self"] = {
471233,
},
["Act 2 - Q03 - Area - Fracture of Laacuna - Summon Arator [DNT]"] = {
471234,
},
["Act 2 - Q03 - Area - Fracture of Laacuna - Summon Alleria [DNT]"] = {
471235,
},
["Act 2 - Q03 - Fracture of Laacuna - Summoned Alleria Guardian Aura [DNT]"] = {
471237,
},
["[DNT] Capture Device - Dissolve"] = {
471238,
},
["Act 2 - Q03 - Fracture of Laacuna - Summoned Arator Guardian Aura [DNT]"] = {
471239,
},
["收割廢料"] = {
471243,
471254,
471255,
471260,
471292,
},
["Light Dash(DNT)"] = {
471244,
},
["[DNT] Flag Tracking Quest - Flame Gasket Closed"] = {
471248,
},
["[DNT] Flag Tracking Quest - Simple 05 - Treasure Looted"] = {
471249,
},
["[DNT]Flag Tracking Quest - Plunger Looted"] = {
471250,
},
["Hawker Cosmetic"] = {
471251,
},
["高爾夫球丟擲"] = {
471256,
},
["抬頭射擊"] = {
471257,
},
["虛無防空"] = {
471262,
},
["Act 2 - Q03 - Spy on Shadowlord Vesheen - Kill Credit to Player Only [DNT]"] = {
471281,
},
["Act 2 - Q03 - Alleria's Void Portal - Teleport to Quest Completion [DNT]"] = {
471284,
},
["閃電狂亂"] = {
471285,
},
["[DNT] Capture Device - Override Aura"] = {
471288,
},
["怪力重擊"] = {
471293,
1232794,
},
["[DNT] Spellvis for Fireworks Hat"] = {
471297,
},
["焦灼器二型"] = {
471299,
},
["[DNT] Zuldazar To Undermine"] = {
471300,
},
["虛無惡魔化身"] = {
1217605,
1217607,
1261907,
},
["Windy State [DNT]"] = {
471307,
},
["[DNT] Undermine to Zuldazar"] = {
471310,
1213698,
},
["拼命抓住"] = {
471312,
471328,
},
["[DNT] Undermine to Ringing Deeps"] = {
471314,
1213682,
},
["鋼鐵心智1"] = {
471317,
},
["鋼鐵心智2"] = {
471318,
},
["鋼鐵心智3"] = {
471320,
},
["鋼鐵心智4"] = {
471321,
},
["鋼鐵心智5"] = {
471322,
},
["Act 2 - Q03 - Devouring Seeker - Stealth Detection Circle [DNT]"] = {
471326,
},
["[DNT] Assist Crew - Wave Trigger Ping (REM)"] = {
471329,
},
["[DNT] Flag Tracking Quest - Simple 03 - Treasure Looted"] = {
471330,
},
["[DNT] Reverse Ping Player"] = {
471331,
},
["[DNT] Ping Importer"] = {
471332,
},
["PH擲斧"] = {
471334,
},
["快速草叢9000型"] = {
471336,
},
["Push Actionset - Suggest Names 01 [DNT]"] = {
471339,
},
["Push Actionset - Suggest Names 02 [DNT]"] = {
471340,
},
["Push Actionset - Suggest Names 03 [DNT]"] = {
471343,
},
["釣魚日誌 - 學習 - 「金」魚"] = {
471349,
},
["黑曜箭頭"] = {
471350,
},
["[DNT] Spellvis for Tub Fire"] = {
471353,
},
["學習塑形：水兵鏟子"] = {
471354,
},
["學習塑形：水兵船槳"] = {
471356,
471357,
},
["閃電之怒"] = {
471358,
},
["「金」魚"] = {
471359,
},
["No Winner BCT [DNT]"] = {
471362,
},
["幽坑城"] = {
471365,
},
["[DNT] Flag Tracking Quest - Simple 06 - Treasure Looted"] = {
471367,
},
["布蕾兒的「金」魚交易商"] = {
471368,
},
["精準引爆"] = {
474199,
},
["學習塑形：強襲之王風暴滿盈斷頭斧"] = {
471377,
},
["學習塑形：強襲之王風暴滿盈細劍"] = {
471378,
},
["學習塑形：強襲之王風暴滿盈彎劍"] = {
471379,
},
["學習塑形：強襲之王風暴滿盈符印"] = {
471380,
},
["學習塑形：強襲之王風暴滿盈手持火砲"] = {
471381,
},
["學習塑形：大副突進帽"] = {
471384,
},
["學習塑形：大副突進頭盔"] = {
471385,
},
["學習塑形：強襲之王風暴滿盈折邊帽"] = {
471386,
},
["學習塑形：強襲之王舊眼罩"] = {
471387,
},
["學習塑形：強襲之王舊帽子"] = {
471388,
},
["學習塑形：強襲之王風暴滿盈肩甲"] = {
471389,
},
["學習塑形：強襲之王風暴滿盈披氅"] = {
471390,
},
["學習塑形：強襲之王風暴滿盈馬甲"] = {
471391,
},
["學習塑形：強襲之王風暴滿盈腕輪"] = {
471392,
},
["學習塑形：強襲之王風暴滿盈神偷手套"] = {
471393,
},
["學習塑形：強襲之王風暴滿盈繫腰"] = {
471395,
},
["學習塑形：強襲之王風暴滿盈長褲"] = {
471396,
},
["學習塑形：強襲之王風暴滿盈刮泥靴"] = {
471397,
},
["召喚無人機"] = {
471398,
1216105,
},
["無情路怒"] = {
471403,
471506,
471507,
471509,
471510,
},
["黑水海盜"] = {
471404,
472090,
},
["[DNT] Stomp Dust"] = {
471405,
},
["[DNT] Roller Ball"] = {
471406,
},
["[DNT] Strange Storm"] = {
471409,
},
["風暴投擲"] = {
471412,
},
["灌能爪擊"] = {
471417,
},
["Act 2 - Q03 - Gloom Hunter Transform + Name [DNT]"] = {
471418,
},
["[DNT] Curious Cloud"] = {
471420,
},
["[DNT] Ping Cloud Bunny"] = {
471422,
},
["黑暗包覆"] = {
471423,
1216557,
},
["聚焦風暴"] = {
471425,
},
["專注彈幕"] = {
471426,
},
["強化射擊無阻"] = {
471427,
},
["數量彌補準度"] = {
471428,
},
["[DNT] Spellvis for Suspicious Book"] = {
471430,
},
["Channel: Broker Beam to Target [DNT]"] = {
471431,
1249241,
},
["Ride Vehicle Hardcoded"] = {
471444,
},
["[NYI] Nitro Boost"] = {
471448,
},
["Enter Riot Phase [DNT]"] = {
471451,
},
["Exit Riot Phase [DNT]"] = {
471452,
},
["<DNT> Test Bar"] = {
471457,
},
["拴鉗炙烤裝置"] = {
471459,
471460,
471486,
},
["Player Copy [DNT]"] = {
471469,
471471,
471472,
472685,
472687,
472689,
1231068,
1231069,
1231071,
1231177,
1231180,
},
["Using Controller [DNT]"] = {
471475,
},
["Missile: Cosmic Void [DNT]"] = {
471476,
},
["Channel: Cosmic Void Beam to Target [DNT]"] = {
471478,
1231209,
1240150,
1256248,
1259353,
1263864,
1269129,
1269131,
1269132,
1269133,
1269147,
1278122,
1286609,
},
["爍喀"] = {
473464,
},
["學習法術：爍喀"] = {
471488,
},
["[DNT]Cosmic spawn missile"] = {
471489,
472796,
472826,
},
["厄索爾結界"] = {
471492,
},
["Slime Bubble [DNT]"] = {
471496,
},
["不滅之言"] = {
471504,
},
["Act 2 - Q05a - Ancestral K'areshi Relic repossessed Kill Credit [DNT]"] = {
471515,
},
["<DNT> Energize"] = {
471519,
},
["<DNT> Energize Aura"] = {
471520,
},
["探險者之兆"] = {
471521,
},
["充滿能量的卓越術雕紋"] = {
471527,
},
["Act 2 - Q05a/b - Quest Accept Conversation [DNT]"] = {
471529,
},
["[DNT] Ambush Jump"] = {
471532,
471533,
},
["Cancel Beam [DNT]"] = {
471539,
},
["馬格的勇氣水壺"] = {
474376,
},
["閃爍的燈籠"] = {
471549,
},
["Summon: Void Spark [DNT]"] = {
471550,
},
["Enhance Zone [DNT]"] = {
471551,
471558,
},
["Channel: Necromancy Nova (Low) [DNT]"] = {
471552,
},
["Crates [DNT]"] = {
471553,
},
["相位深潛"] = {
471554,
474435,
1214374,
1220442,
1228066,
1230109,
1232742,
1236571,
1236777,
1237673,
1237674,
1237781,
1237787,
1240870,
1243380,
},
["兇殘之王"] = {
471557,
1220677,
1220733,
},
["Leash Area Trigger [DNT]"] = {
471560,
},
["Void Spark - Destroyed [DNT]"] = {
471569,
},
["[DNT]Player Ping"] = {
471581,
471582,
},
["出動機甲飛機"] = {
471585,
471593,
471595,
472036,
472038,
472103,
472109,
472110,
472349,
472862,
473386,
473839,
},
["Act 2 - Q07 - Alleria Throw Trap 01 - Throw [DNT]"] = {
471586,
},
["Act 2 - Q07 - Alleria Throw Trap 03 - Demon Creator Summon Personal Invis Trap [DNT]"] = {
471589,
},
["Enter Combat Phase [DNT]"] = {
471591,
},
["Cosmetic - Oily Smoke with Sparks (Chest)"] = {
471599,
},
["鐵爐堡特快車"] = {
471605,
473705,
1293516,
},
["[DNT] Xal'athat's Gaze"] = {
471607,
},
["傳送至鐵爐堡"] = {
471608,
},
["[DNT] Bee on Head"] = {
471612,
},
["[DNT] Despawn Clone"] = {
471613,
},
["[DNT] Freeze Tag - Vulpin Cosmetics"] = {
471615,
},
["競技場首領死亡追蹤器"] = {
471617,
},
["[DNT] Exhaust Vents Missiles"] = {
471618,
},
["風暴突擊"] = {
471620,
471622,
1221241,
1221242,
1221246,
1221247,
1221258,
},
["Dummy Aura - Disable Costume VOs [DNT]"] = {
471624,
},
["星穹彈幕"] = {
471636,
471644,
471680,
471682,
471752,
471753,
471754,
471844,
471861,
472353,
472391,
472392,
472393,
472394,
472395,
472397,
472398,
472399,
472400,
472401,
472407,
472408,
472409,
472410,
472417,
472424,
1214832,
},
["[DNT] Xal'atath's Gaze"] = {
471637,
471642,
},
["獄火衝擊器3000型"] = {
471647,
},
["Act 2 - Q07 - Combat Start Area Trigger [DNT]"] = {
471649,
},
["[DNT] Accept Conversation"] = {
471651,
1220505,
1221777,
1223734,
1224010,
1272857,
1284000,
1285062,
},
["廣播命令"] = {
471652,
471659,
1216413,
},
["攀爬之力"] = {
471654,
},
["開始巫妖王"] = {
471655,
471656,
471657,
471658,
1214132,
1285800,
},
["復生的守衛"] = {
471660,
},
["持久箭雨"] = {
471663,
471670,
471674,
471677,
471678,
},
["疾如夜"] = {
471664,
471672,
472224,
472226,
472227,
},
["深淵之握免疫"] = {
471676,
},
["維娜里的移動標記"] = {
471679,
1220617,
1224021,
},
["On Quest Accept - Flying Segment"] = {
471686,
},
["熱能電池"] = {
471687,
471688,
471749,
471856,
471869,
},
["動力工廠"] = {
471689,
471690,
},
["電磁盾3000型"] = {
471692,
},
["超頻！"] = {
471693,
},
["學習法術：鉤爪"] = {
471697,
},
["Act 2 - Q07 - Summon Shadowlord Vesheen [DNT]"] = {
471700,
},
["Act 2 - Q07 - Summon Arator [DNT]"] = {
471702,
},
["沉默火箭發射器"] = {
471704,
471705,
471709,
},
["[DNT] Force Cast Clone Despawn"] = {
471710,
},
["珊瑚再生"] = {
471732,
},
["療癒海藻"] = {
471733,
},
["投棄海藻"] = {
471736,
471738,
471739,
},
["[DNT] Test Sound Gold Channel Omni"] = {
471737,
},
["學習法術：強襲之王的午夜鱷魚"] = {
471747,
},
["帝王之恩"] = {
471761,
},
["帕利"] = {
473459,
},
["學習法術：帕利（寵物）"] = {
471799,
},
["競速時間：斷頸閃電賽道"] = {
471801,
},
["競速時間：廢料場遊覽賽道"] = {
471802,
},
["競速時間：賭場巡航賽道"] = {
471803,
},
["競速時間：沙地急奔賽道"] = {
471804,
},
["修復接線"] = {
471841,
471845,
},
["劇烈滲濾"] = {
471847,
471850,
471854,
471855,
471857,
},
["吸取記憶"] = {
471859,
},
["On Quest Accept - Ch2 - start"] = {
471866,
},
["RP場景0002對話"] = {
471871,
},
["[DNT] Inspect Crystal"] = {
471873,
},
["Emerge VFX"] = {
471874,
},
["獸群領袖狂嚎"] = {
471876,
471877,
471878,
472324,
472325,
1223786,
},
["RP場景無賭場對話"] = {
471880,
},
["蠍尾獅尖嘯"] = {
471881,
1222271,
},
["RP場景走錯路對話"] = {
471883,
471884,
471885,
471886,
471887,
471888,
},
["RP場景0003對話"] = {
471890,
},
["機敏鼠"] = {
471893,
},
["沁酸鼠"] = {
471896,
},
["幽坑蟑螂"] = {
471897,
},
["鍊金奔行者"] = {
471898,
1221526,
},
["Throw Junk [DNT]"] = {
471905,
},
["有潛力的垃圾"] = {
471906,
},
["冒險蟹"] = {
471908,
},
["彈殼蟹"] = {
471909,
1219588,
1219628,
},
["洞穴螃蟹"] = {
471910,
},
["卡迦蟹"] = {
471911,
},
["熱帶蛙"] = {
471912,
},
["只是垃圾"] = {
471913,
},
["白殼蟹"] = {
471917,
},
["探究者先生"] = {
1213429,
},
["滲流管線"] = {
471928,
473212,
},
["無賴馬克II號"] = {
471932,
},
["青檸機械咯咯雞"] = {
471934,
},
["超級跳蛙EX"] = {
471937,
},
["彈簧裝置蛙"] = {
471943,
},
["RP場景0004對話"] = {
471949,
},
["RP場景0005對話"] = {
471950,
},
["RP場景0006對話"] = {
471955,
},
["RP場景中途對話"] = {
471956,
},
["RP場景0007對話"] = {
471958,
471989,
},
["RP場景0008對話"] = {
471991,
},
["RP場景0009對話"] = {
471994,
},
["金牙撕咬"] = {
471996,
472069,
},
["光與影"] = {
471997,
472000,
},
["Global - Replace Stand With ReadyUnarmed (Spawn)"] = {
472003,
},
["Global - Replace Stand With Ready2H (Spawn)"] = {
472004,
},
["被箝制"] = {
472005,
},
["RP場景0010對話"] = {
472007,
},
["RP場景0011對話"] = {
472008,
},
["RP場景0012對話"] = {
472016,
},
["奮力暴食"] = {
472019,
},
["RP場景0013對話"] = {
472024,
},
["RP場景0014對話"] = {
472025,
},
["Void Spark - Complete [DNT]"] = {
472026,
},
["RP場景0015對話"] = {
472027,
},
["RP場景0016對話"] = {
472029,
},
["RP場景0017對話"] = {
472033,
},
["RP場景0018對話"] = {
472034,
},
["RP場景0019對話"] = {
472037,
},
["[DNT] Xal'aport on Player"] = {
472040,
},
["[Do not use][DNT]Intrepid Strike"] = {
472055,
},
["炙熱之亂"] = {
472056,
},
["歌唱符文"] = {
472065,
},
["燃燒的遠征時光漫遊標記"] = {
472067,
},
["巫妖王之怒時光漫遊標記"] = {
472068,
},
["鎖定：電擊"] = {
472075,
},
["鎖定：硬幣和炸彈"] = {
472076,
},
["不穩定加速"] = {
472077,
472085,
472086,
},
["鎖定：烈焰"] = {
472078,
},
["鎖定：硬幣"] = {
472079,
},
["鎖定：炸彈"] = {
472080,
},
["鎖定：硬幣和電擊"] = {
472082,
},
["鎖定：烈焰和炸彈"] = {
472083,
},
["鎖定：烈焰和硬幣"] = {
472087,
},
["鎖定：電擊和炸彈"] = {
472088,
},
["鎖定：電擊和烈焰"] = {
472089,
},
["[PH] Strengthen Cyrce's Circlet - REUSE"] = {
472099,
},
["哥布林首領"] = {
472100,
472101,
1216936,
},
["衰弱之擊"] = {
472111,
},
["未鎖定"] = {
472123,
},
["渦輪排氣管5000型"] = {
472350,
472580,
},
["單獨清潔專業知識3"] = {
472152,
},
["千鈞砲"] = {
472153,
472169,
1322569,
},
["Commanding Roar [PH]"] = {
472155,
},
["單獨清潔專業知識2"] = {
472160,
},
["遼闊心智2"] = {
472163,
},
["遼闊心智3"] = {
472164,
},
["[DNT] Ping Bargus"] = {
472168,
},
["[DNT] Awaken Construct"] = {
472176,
},
["瓦解維希恩的意志"] = {
472192,
},
["風暴施放"] = {
472199,
472207,
},
["[DNT] Guide Flame"] = {
472200,
},
["[DNT] Guide Flame - Visual"] = {
472201,
},
["[DNT][DNT] Kill Aura Credit Test - Desolace"] = {
472202,
},
["部署抬升機器人"] = {
472204,
472206,
472208,
},
["[DNT] Flag Tracking Quest 01"] = {
472209,
},
["再部署模組"] = {
1215463,
},
["金礦的簡陋水之圖騰"] = {
472221,
},
["金礦的全新大地圖騰"] = {
472230,
},
["爆燃咆哮火砲"] = {
472231,
472233,
472237,
474602,
1218505,
1220510,
},
["清晰視覺"] = {
472238,
472246,
472248,
},
["強化艾蘭里亞"] = {
472240,
472250,
},
["精英滅絕"] = {
472241,
1215782,
1215783,
},
["[DNT] - disable flying"] = {
472249,
},
["隔離汙染物"] = {
472251,
472252,
},
["金礦的修復火焰圖騰"] = {
472260,
},
["實驗失序"] = {
472261,
472263,
472264,
1215082,
},
["在虛無風暴中倖存！"] = {
472262,
},
["Act 2 - Q08 - Void storm survived 04 - Trigger Spell on Missile Impact [DNT]"] = {
472268,
1221323,
},
["Act 2 - Q08 - Void storm survived 06 - Kill Credit with Label to Player Only [DNT]"] = {
472272,
},
["攜帶去汙物"] = {
472275,
},
["投擲去汙物"] = {
472276,
},
["[DNT] Raz'ida CDI change"] = {
472278,
},
["Stomp Trigger [DNT]"] = {
472279,
472280,
},
["攜帶汙染物"] = {
472281,
},
["Pickup Trigger [DNT]"] = {
472282,
472283,
},
["Small Visual [DNT]"] = {
472285,
},
["Large Visual [DNT]"] = {
472286,
},
["薩拉塔斯的交易：滅絕"] = {
472287,
472288,
472300,
},
["火花衝擊之燃"] = {
472295,
472306,
},
["烈焰圖示"] = {
472308,
},
["硬幣圖示"] = {
472309,
},
["炸彈圖示"] = {
472310,
},
["[DNT] Clear Zaps"] = {
472313,
},
["Act 2 - Q08 - Area - Shan'dorah - Summon Arator [DNT]"] = {
472314,
},
["Act 2 - Q08 - Arator's Resist Vesheen's Power Area Trigger [DNT]"] = {
472316,
},
["協助阿拉特"] = {
472318,
},
["11.0探究 - 奈幽蟲族01 - 卡死哥布林激旋（Hufton）"] = {
472319,
},
["鐵爐堡精兵"] = {
472321,
472650,
473169,
473233,
473234,
473237,
473241,
473250,
1223582,
},
["[NYI] Lasso Ability"] = {
472322,
},
["抵抗維希恩的力量"] = {
472328,
472344,
},
["[DNT] Brother 01 Credit"] = {
472341,
},
["[DNT] Brother 02 Credit"] = {
472342,
},
["[DNT] Brother 03 Credit"] = {
472343,
},
["電擊和炸彈"] = {
472346,
472347,
473030,
473140,
473141,
},
["反戰機"] = {
473021,
473031,
473033,
473041,
473048,
473055,
1213551,
1215044,
1215045,
1215050,
1215052,
1215054,
1215240,
1215958,
1215959,
1215960,
1215962,
1215963,
1215964,
1215970,
1221255,
1221261,
1221264,
1221285,
1221286,
1232542,
1232684,
},
["緊急號召"] = {
472352,
},
["神性行列"] = {
472361,
},
["布萊恩的觀點"] = {
472362,
472422,
472964,
},
["[DNT] Unseeming Shift - +5 Stacks"] = {
472363,
},
["離開那裡！"] = {
472365,
},
["不要站在蛛網中"] = {
472366,
},
["Act 2 - Q08 - Arator Halfway to Shadowlord Vesheen 02 - Conversation [DNT]"] = {
472367,
},
["『棒透了』強尼"] = {
472369,
},
["巨石爆炸"] = {
472370,
},
["金礦過度使用的風之圖騰"] = {
472371,
},
["Oil Splash [DNT]"] = {
472372,
},
["Counter Check [DNT]"] = {
472373,
472377,
1215764,
1215765,
1215777,
1215778,
},
["Completion Event [DNT]"] = {
472375,
1215763,
1215780,
},
["Preload (DNT)"] = {
472376,
472379,
473167,
473174,
473175,
1286940,
},
["暫停故事"] = {
472380,
},
["Missile [DNT]"] = {
472382,
1215935,
1232340,
},
["[DNT] Unbound Dissolve Out 3 sec"] = {
472383,
},
["[DNT] Flickering Lantern - NPC"] = {
472385,
},
["[DNT] Treasure - Complex 01 Complete"] = {
472386,
},
["Holding Clothes [DNT]"] = {
472427,
},
["刺穿之力內爆"] = {
472428,
1244993,
},
["Holding Cards [DNT]"] = {
472429,
},
["Holding Pool Floaties [DNT]"] = {
472430,
},
["[DNT] Sahra Color"] = {
472436,
},
["[DNT] Ghost Blue"] = {
472437,
},
["[DNT] Ghost Purple"] = {
472438,
},
["蛛網繩鉤測試"] = {
472441,
472444,
},
["[DNT] Inner Sanctum Arcane Storm"] = {
472442,
},
["嘿，朋友！"] = {
472445,
},
["搬運昏迷的哥布林"] = {
472448,
},
["Cosmetic - Goblin - Sleep (Dead Anim+ZzZ)"] = {
472451,
},
["Bunny Arrow Visual"] = {
472455,
472473,
472494,
473588,
},
["舒適的帽子"] = {
472456,
1283801,
},
["納迦引導"] = {
472459,
},
["飛彈裝填器"] = {
472460,
},
["暗融重奪者"] = {
472461,
472462,
},
["爪鉤抓取器9000型"] = {
472464,
},
["戰錘投擲"] = {
472465,
},
["[DNT] Rage"] = {
472469,
},
["邪惡燃料"] = {
472474,
472510,
},
["熊族狂怒"] = {
472476,
472478,
},
["傷害輸出調整器"] = {
472483,
1266068,
1266075,
},
["[DNT]Radiant Light Cancel Flying Aura"] = {
472502,
},
["[DNT] Drain Reshii"] = {
472503,
},
["Energize 2/s"] = {
472515,
},
["梵陀符文：解放幽坑城"] = {
472517,
472534,
472535,
},
["[DNT] Lifeless"] = {
472520,
},
["梵陀符文：閃亮亮大王加里維克斯"] = {
472521,
472591,
},
["11.1探究 - 奈幽蟲族01 - V05 - 鉤吊射擊：第2部。跳躍衝鋒（Hufton）"] = {
472522,
},
["毒化之牙"] = {
472539,
},
["震地者監牢"] = {
472528,
472542,
472545,
472551,
472630,
},
["Act 2 - Q10 - Maw Gateway used 01 - Despawn Personal Invis Clones + AICast [DNT]"] = {
472529,
},
["[DNT] Crackling Activation"] = {
472530,
},
["奪命死光"] = {
472532,
1216151,
},
["梵陀符文：薇克希和齒輪幫"] = {
472541,
472604,
},
["玩家發射"] = {
472543,
},
["蠍尾獅之怒"] = {
472550,
472552,
},
["控制拆彈器"] = {
472557,
472646,
},
["清理垃圾"] = {
472565,
472657,
474166,
},
["猛砸黃色按鈕"] = {
472572,
},
["猛砸紅色按鈕"] = {
472573,
},
["猛砸綠色按鈕"] = {
472574,
},
["猛砸藍色按鈕"] = {
472575,
},
["Gazlowe Hold Clipboard/notes/paper + write [DNT]"] = {
472579,
},
["Green Visual [DNT]"] = {
472581,
},
["Blue Visual [DNT]"] = {
472582,
},
["Red Visual [DNT]"] = {
472583,
},
["Yellow Visual [DNT]"] = {
472584,
},
["Submerged [DNT]"] = {
472585,
1229742,
},
["拆彈程序"] = {
472587,
},
["梵陀符文：『保全領頭』瑪格吉"] = {
472592,
472598,
},
["梵陀符文：獨臂強盜"] = {
472593,
472599,
},
["梵陀符文：鏈販‧鎖貨"] = {
472594,
472600,
},
["梵陀符文：史提克‧破爛咖"] = {
472595,
472601,
},
["梵陀符文：里克‧李福伯"] = {
472596,
472602,
},
["梵陀符文：兇殘大鍋"] = {
472597,
472603,
},
["[DNT] Wounded Broker Effect"] = {
472605,
},
["Replacement Hat"] = {
472624,
},
["11.1 Delves - Nerubians01 - V05 - Squishy Grub (Hufton)"] = {
472638,
},
["野豬行者"] = {
472639,
472640,
},
["部署獲利最大化挖礦機器人9000型"] = {
472641,
472643,
472644,
472645,
472851,
},
["測試Hotfix錯誤10/2/24"] = {
472655,
},
["搖落"] = {
1224443,
},
["狂風打擊"] = {
472663,
},
["疾箭強風"] = {
1282886,
1282893,
1282895,
1283130,
},
["Holding Remote Control [DNT]"] = {
472680,
472698,
1215166,
},
["秀出自己"] = {
472693,
},
["晦影浪潮"] = {
472706,
474423,
1214608,
},
["龜殼掩護"] = {
472707,
472708,
472710,
},
["可重複事件 - 殘虐雙煞 - 道具 - 記分板"] = {
472711,
},
["加碼"] = {
472718,
472720,
472721,
},
["滑溜之鞋"] = {
472719,
},
["馬鬃栓繩"] = {
472729,
472731,
},
["S4F3-T檢閱"] = {
472748,
},
["拉動拉炮"] = {
472738,
},
["奔竄！"] = {
472741,
1258338,
},
["投擲哥布林箱子"] = {
472760,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Fast"] = {
472769,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Slow"] = {
472771,
},
["[DNT]嵌入的水晶"] = {
472774,
},
["Leak Visual [DNT]"] = {
472775,
},
["Spark Visual [DNT]"] = {
472778,
},
["Outline Validation [DNT]"] = {
472780,
},
["代幣：電擊"] = {
472783,
},
["[DNT] Firebud Pollen Collect"] = {
472788,
},
["Summon Flametouched Mana Ray [DNT]"] = {
472789,
},
["迅狂拉扯"] = {
472792,
472793,
472795,
472817,
472818,
472822,
472825,
472827,
472829,
472831,
472836,
472840,
474080,
474286,
474313,
1215845,
1219609,
1253305,
1269927,
1269932,
1270114,
1299667,
},
["COSMETIC - Flametouched Mana Ray [DNT]"] = {
472797,
},
["強力布萊恩猛擊"] = {
472803,
473634,
473645,
473646,
1213202,
},
["擊殺獎勵：石板"] = {
472804,
},
["長命虹吸"] = {
472808,
},
["[DNT] Unraveling Cosmetic"] = {
472810,
},
["獲利最大化挖礦機器人9000型"] = {
472814,
},
["Channel: Carry Sack [DNT]"] = {
472820,
},
["[DNT] Issam Cosmetic"] = {
472823,
},
["代幣：烈焰"] = {
472828,
},
["硬幣"] = {
472830,
},
["代幣：硬幣"] = {
472832,
},
["代幣：炸彈"] = {
472837,
},
["落空拉扯"] = {
472841,
},
["熟練套索"] = {
472848,
473716,
473721,
474076,
},
["投入炸彈代幣"] = {
472868,
},
["探險者的生存日誌"] = {
472873,
472874,
},
["近接充能"] = {
472875,
472884,
472887,
472890,
},
["清理所有生成"] = {
472876,
},
["投入電擊代幣"] = {
472882,
},
["Undermine Arena Reaction Trigger - Low Health"] = {
472883,
},
["Undermine Arena Reaction Trigger"] = {
472885,
},
["投入烈焰代幣"] = {
472886,
},
["骨鉤"] = {
472888,
474065,
},
["投入硬幣代幣"] = {
472889,
},
["Undermine Arena VO Cooldown Aura"] = {
472905,
},
["G.R.A.V.手套"] = {
472909,
472914,
473039,
473044,
473050,
},
["百分之80生命力"] = {
472911,
},
["Undermine Arena VO Cooldown Aura Player Death"] = {
472913,
},
["[DNT] Ping Ritual Site"] = {
472925,
},
["[DNT] Arcane Meltdown"] = {
472926,
},
["獵人 - 獸群領袖 - 召喚熊 - 消散"] = {
472934,
},
["[DNT] Ping Wastelanders for Barks"] = {
472936,
},
["電擊和烈焰"] = {
472944,
472948,
473139,
},
["[DNT] Arcane Explosion on Stave"] = {
472946,
},
["隨機秘法光束視覺效果"] = {
472950,
},
["死敵保險箱"] = {
472952,
1239535,
1270179,
},
["Cast Spell if Condition Met [DNT]"] = {
472963,
},
["載具操作桿 - 前進"] = {
472968,
},
["閂鎖"] = {
472970,
473006,
473007,
473008,
},
["Kill Credit Timer 01 [DNT]"] = {
472973,
},
["Kill Credit Timer 02 [DNT]"] = {
472976,
},
["[DNT] Boss Channeling Visual"] = {
472977,
},
["Reputation"] = {
472995,
1249784,
1260591,
},
["清除故事漫遊"] = {
472996,
472998,
473000,
473001,
473759,
1256716,
1258360,
1285044,
1285664,
1285926,
},
["姆瑪爾傳送門"] = {
472997,
},
["布滿炸藥的線圈"] = {
472999,
473027,
},
["特級電流線圈"] = {
473002,
},
["[DNT]機甲減益效果"] = {
473003,
},
["[DNT] Q02a+b Complete Ping"] = {
473004,
},
["爆炸破片"] = {
473009,
},
["特級電流"] = {
473017,
},
["硬幣和電擊"] = {
473029,
473142,
473143,
474664,
},
["統御敲擊"] = {
473035,
473037,
1216646,
},
["串插根鬚"] = {
473047,
},
["尋找餐點"] = {
473056,
},
["衛地"] = {
473066,
473096,
473110,
},
["喚醒沼澤"] = {
473070,
},
["真逗趣！"] = {
473073,
},
["[DNT] Blocker"] = {
473083,
473084,
1249082,
},
["[DNT] Distance Tracker"] = {
473085,
473367,
473368,
1229071,
},
["滲漏酸液"] = {
473086,
},
["築巢彈殼"] = {
473087,
},
["瘋狂紅鶴"] = {
473088,
},
["過期食物"] = {
473089,
},
["Cleanup A [DNT]"] = {
473094,
1218676,
1218677,
},
["Cleanup B [DNT]"] = {
473095,
1218678,
1218679,
},
["Cleanup C [DNT]"] = {
473097,
1218680,
1218681,
},
["Cleanup D [DNT]"] = {
473098,
1218682,
1218683,
},
["Cleanup E [DNT]"] = {
473099,
1218684,
1218685,
},
["Cleanup F [DNT]"] = {
473100,
1218686,
1218687,
},
["Cleanup G [DNT]"] = {
473101,
1218688,
1218689,
},
["Validation Aura - Credit [DNT]"] = {
473102,
},
["土石流"] = {
473112,
473114,
473116,
1217802,
},
["短引信"] = {
473115,
473117,
},
["水兵鏟子"] = {
473118,
},
["水兵船槳"] = {
473120,
},
["強襲之王風暴滿盈斷頭斧"] = {
473121,
},
["強襲之王風暴滿盈細劍"] = {
473122,
},
["強襲之王風暴滿盈彎劍"] = {
473123,
},
["強襲之王風暴滿盈符印"] = {
473124,
},
["強襲之王風暴滿盈手持火砲"] = {
473125,
},
["掠奪的鸚鵡"] = {
473128,
},
["[DNT] TP To Player"] = {
473129,
},
["[DNT] Arcane Meltdown - NPC"] = {
473130,
},
["炸彈堆"] = {
473132,
1214345,
},
["Aura [DNT]"] = {
473136,
},
["水晶矩陣校準"] = {
473145,
},
["Complete Siren Isle Puzzle [DNT]"] = {
473146,
},
["Explored (DNT)"] = {
473151,
},
["瓶中岩"] = {
473162,
},
["急速抽取"] = {
473168,
473176,
473177,
},
["油膩膩充分進食"] = {
473173,
473181,
473183,
473184,
},
["指節除塵器"] = {
473179,
},
["放置戰利品"] = {
473204,
1226254,
1226257,
1226258,
},
["詭奇領域"] = {
473206,
},
["符文粉碎"] = {
473207,
},
["Summon Slimes [DNT]"] = {
473208,
},
["啟動 - 符文粉碎"] = {
473210,
},
["火槍閃擊"] = {
473211,
},
["[DNT] Summon Void Creeper"] = {
473213,
473731,
},
["[DNT] Transform non party members"] = {
473225,
},
["最大輸出"] = {
473227,
},
["召喚改裝車，重置3"] = {
473231,
},
["[DNT] Summon Distressed Fox"] = {
473236,
},
["激勵支援"] = {
473239,
},
["頭條猛擊"] = {
473242,
473243,
473246,
},
["RP場景0001噴射背包"] = {
473247,
},
["[DNT] Spellguard Aura"] = {
473249,
},
["[DNT] Red Caution"] = {
473255,
},
["召喚被束縛的潛伏者"] = {
473272,
},
["召喚被束縛的觀察者"] = {
473274,
},
["啟動發明物！"] = {
473276,
1215199,
},
["銅鬚的棕熊"] = {
473280,
473281,
473521,
473703,
1222803,
1222804,
},
["浪潮干擾器2000型"] = {
473282,
},
["危險殘骸"] = {
473284,
},
["Walk and Talk [DNT]"] = {
473292,
},
["[DNT] Boss Aura"] = {
473296,
},
["旱鴨子"] = {
473303,
},
["[DNT] Reverse Cast Petting"] = {
473308,
},
["[DNT] Spellvis for Croc Trophy"] = {
473310,
},
["[DNT] Spellvis for Rat Trophy"] = {
473311,
},
["[DNT] Spellvis for Captain Trophy"] = {
473318,
},
["熊服裝"] = {
473326,
},
["Move Position [DNT]"] = {
473329,
},
["\"Applied Mixology\" - Arcane Swirly State Visual [DNT]"] = {
473334,
},
["Hide Feedback Effects (DNT)"] = {
473336,
},
["\"Applied Mixology\" - Azerite Swirly State Visual [DNT]"] = {
473337,
},
["\"Applied Mixology\" - Void Swirly State Visual [DNT]"] = {
473339,
},
["蠍尾獅服裝"] = {
473340,
},
["受重視的"] = {
473341,
},
["Set Bit [DNT]"] = {
473344,
},
["Voidstorm [DNT]"] = {
473345,
1223300,
},
["週期性黑血飛彈"] = {
473346,
},
["釋放鮮血"] = {
473347,
1270258,
},
["電氣碎擊"] = {
473838,
},
["[DNT] Container 1 Filled"] = {
473361,
},
["西部荒野傳送門"] = {
474319,
},
["鷹之精準"] = {
473369,
},
["[DNT] Artifact Ping"] = {
473371,
473372,
473373,
},
["子彈地獄"] = {
473378,
},
["獲取目標"] = {
473379,
},
["[DNT] Artifact Visible"] = {
473381,
},
["盲狙"] = {
473385,
},
["護禦虛無"] = {
473389,
},
["[DNT] Void Barrier"] = {
473393,
},
["作弊！"] = {
473402,
},
["調查水晶"] = {
473418,
},
["在攻擊期間召喚艾蘭里亞"] = {
473422,
},
["攻擊期間的艾蘭里亞"] = {
473423,
},
["跟隨深淵黑暗"] = {
473430,
},
["深淵黑暗"] = {
473435,
},
["Validation Aura - Recent [DNT]"] = {
473437,
},
["傳送 - 落陽關"] = {
473442,
473542,
},
["傳送 - 魔古山宮"] = {
473444,
473559,
},
["傳送 - 血色大廳"] = {
473445,
473560,
},
["傳送 - 血色修道院"] = {
473446,
473562,
},
["傳送 - 通靈學院"] = {
473447,
473563,
},
["傳送 - 影潘僧院"] = {
473452,
473564,
},
["傳送 - 圍攻怒兆寺"] = {
473455,
473565,
},
["傳送 - 風暴烈酒酒坊"] = {
473456,
473566,
},
["傳送 - 玉蛟寺"] = {
473457,
473567,
},
["傳送 - 魔古山寶庫"] = {
473458,
473569,
},
["傳送 - 恐懼之心"] = {
473460,
473571,
},
["Summon Wyvern - FX"] = {
473461,
},
["傳送 - 豐泉台"] = {
473462,
473572,
},
["傳送 - 雷霆王座"] = {
473463,
473573,
},
["傳送 - 圍攻奧格瑪"] = {
473465,
473575,
},
["11.2 K'aresh - LS06 - Q03 - Flamethrower Backpack (SMART)"] = {
473470,
},
["取消跟隨深淵黑暗"] = {
473471,
},
["刺鼻臭鰓魚"] = {
473474,
473475,
},
["Active Event [DNT]"] = {
473483,
},
["Wave Start Backup [DNT]"] = {
473484,
},
["Wave Start Backup Credit [DNT]"] = {
473485,
},
["Wave 1 Complete Ping [DNT]"] = {
473486,
},
["超載虹吸"] = {
473489,
},
["死亡會帶來新生"] = {
473491,
1221200,
},
["最近曾作弊"] = {
473497,
},
["騎乘穿天者"] = {
473502,
},
["Wave 2 Complete Ping [DNT]"] = {
473505,
},
["Wave 3 Complete Ping [DNT]"] = {
473509,
},
["Wave 4 Complete Ping [DNT]"] = {
473511,
},
["Kill Credit: Waves Complete [DNT]"] = {
473514,
473517,
473528,
},
["[DNT] Intro - Swap Amps"] = {
473515,
},
["噓！"] = {
1223557,
1270750,
1270762,
1270763,
},
["風行者箭袋"] = {
473523,
},
["空油箱"] = {
473531,
1214332,
},
["重拳亂舞"] = {
473539,
473541,
},
["黑暗之井"] = {
473576,
1235419,
},
["[DNT] Player Appearance Aura - Tier 4"] = {
473545,
},
["想睡的小劉"] = {
473547,
},
["空無炸彈"] = {
1215922,
1215929,
1215932,
1215937,
1215949,
1243600,
1243619,
1244594,
},
["B.B.B.F.G."] = {
473549,
473594,
473651,
1217652,
1217653,
1217743,
1217748,
1218403,
},
["[DNT] Unreliable Goblin Waveshredder"] = {
473578,
},
["[DNT] Unreliable Goblin Waveshredder Explosion"] = {
473580,
},
["電梯向下"] = {
473582,
},
["離開符文"] = {
473585,
},
["寶庫離開"] = {
473586,
},
["攜帶電池"] = {
473587,
473592,
473807,
1215775,
1294429,
},
["手持狙擊槍"] = {
473593,
},
["寶藏！"] = {
473597,
},
["被糾纏"] = {
473752,
473758,
473763,
1255334,
},
["Count Aura [DNT]"] = {
473599,
},
["Event Checker [DNT]"] = {
473623,
},
["Abandon To the Veiled Market [DNT]"] = {
473625,
},
["暗黑行者"] = {
473627,
},
["投擲充好電的電池"] = {
473628,
473711,
473712,
},
["Event Choice Debugger [DNT]"] = {
473635,
},
["高階維護"] = {
473636,
473638,
},
["凶狠斬擊"] = {
473640,
1277809,
},
["藥瓶投擲"] = {
1224411,
1224412,
1224548,
1226530,
},
["破碎的藥瓶"] = {
473648,
},
["熱潮來襲！"] = {
473655,
473797,
1218060,
},
["[DNT] Lorewalking Teleport to Stormwind"] = {
473665,
},
["稜彩圓盤"] = {
473675,
},
["熊之衝鋒"] = {
473677,
473678,
},
["熊之踐踏"] = {
473680,
473706,
474124,
},
["[DNT] Cosmetic Object"] = {
473682,
},
["齒輪風暴"] = {
473684,
473686,
},
["動能爆炸凝膠"] = {
473688,
473690,
},
["[DNT] Power Gain Lockout"] = {
473692,
},
["電氣充能器具"] = {
473707,
473708,
473709,
473710,
473720,
474082,
474357,
1215335,
},
["[DNT] Tool Rack Visual"] = {
473723,
473732,
473733,
473734,
473735,
},
["Hazard Counter [DNT]"] = {
473727,
},
["Hazard Counter - Remove [DNT]"] = {
473730,
},
["[DNT] Crash Explosion"] = {
473736,
473737,
},
["受損炸藥"] = {
473738,
},
["使用力量"] = {
473746,
},
["迅捷踢擊"] = {
473753,
},
["開始訓練"] = {
473760,
473761,
473762,
},
["與博學行者阿洲談話"] = {
473765,
},
["pause for chat [DNT]"] = {
473766,
473771,
1217662,
},
["逃脫 - 結局"] = {
473767,
},
["Kill Credit - Biome D-28"] = {
473768,
},
["踐踏之火"] = {
473770,
},
["順劈削切"] = {
473772,
},
["翻找垃圾袋"] = {
473773,
},
["[DNT] Abandon Teleport Pt 2 (JBO)"] = {
473774,
1214184,
},
["開啟控制臺"] = {
473775,
},
["救出貓！"] = {
473785,
},
["惡臭膽汁"] = {
473788,
},
["熱舞快步！"] = {
473791,
473793,
473796,
},
["Taplist Aura [DNT]"] = {
473792,
},
["Spawn Rare [DNT]"] = {
473798,
},
["廢棄結束"] = {
473799,
},
["Cleanup [DNT]"] = {
473800,
556605,
1231274,
1257082,
1264282,
},
["Hazard Starts [DNT]"] = {
473801,
},
["Hazard Ends [DNT]"] = {
473802,
},
["Enemies Spawn [DNT]"] = {
473803,
},
["One Minute Warning [DNT]"] = {
473804,
473805,
},
["放下電池"] = {
473808,
473809,
},
["狂熱光環"] = {
473812,
473814,
473818,
473822,
473826,
1214919,
1223890,
1223891,
1223893,
1223894,
},
["狂熱懲擊"] = {
1214911,
},
["召喚娜拉瑟"] = {
473833,
},
["娜拉瑟之護"] = {
473834,
1221590,
},
["左舷之風"] = {
473842,
},
["右舷之風"] = {
473843,
},
["影裂"] = {
473845,
473864,
473867,
473868,
473899,
473902,
473915,
473916,
1253800,
},
["Gold Counter [DNT]"] = {
473889,
473890,
473891,
473892,
473893,
},
["再聚合"] = {
473895,
473903,
473913,
1297306,
1297309,
1297310,
},
["黏球吸收護盾"] = {
473904,
1297307,
},
["魔化追獵"] = {
473969,
473987,
473988,
1218185,
1223665,
1223668,
1224285,
},
["Bot Shovel [DNT]"] = {
473929,
},
["Bot Activated [DNT]"] = {
473936,
},
["Channel: Cosmic Void Hands [DNT]"] = {
473938,
1251891,
},
["Channel: Cosmic Void Ball (With Pool) [DNT]"] = {
473939,
},
["Channel: Cosmic Void Beam From Target [DNT]"] = {
473940,
},
["Channel: Cosmic Void Ball [DNT]"] = {
473941,
1220606,
},
["部署烈焰雷射"] = {
473954,
473955,
},
["[DNT] Scene: Play Cinematic"] = {
473956,
},
["[DNT] Lorewalking Teleport to Orgrimmar"] = {
473971,
},
["狗頭人牧師之友"] = {
473974,
},
["多瓶裝的卡迦可樂"] = {
473981,
473985,
},
["翻找"] = {
473996,
473997,
},
["奧格瑪特快車"] = {
473999,
474000,
1293517,
},
["鑽刺震盪"] = {
474004,
},
["[DNT]Copy Appearance"] = {
474010,
474063,
},
["[DNT]Move to boss"] = {
474011,
},
["[DNT]Trigger"] = {
474012,
1219613,
1219614,
},
["[ph]Trigger effect"] = {
474014,
},
["投訴容器9000型"] = {
474020,
474058,
},
["超級巴氏殺菌肉替代品"] = {
474023,
474027,
1220579,
},
["坐在木箱上"] = {
474024,
474139,
1215460,
1223054,
1244066,
1244080,
1281675,
},
["阿拉希木箱"] = {
474025,
},
["顧客尋回魚叉"] = {
474029,
474030,
},
["希爾斯布萊德特快車"] = {
474066,
474077,
474078,
},
["施放佇列：銅鬚的棕熊"] = {
474067,
},
["施放佇列：閃電連結"] = {
474070,
},
["Bot Cleanup [DNT]"] = {
474071,
},
["傳送至希爾斯布萊德"] = {
474073,
},
["迅狂劈砍"] = {
474075,
},
["黑血收集器"] = {
474081,
474083,
474090,
474167,
474172,
474288,
474290,
},
["11.1 Delves - Nerubians01 - V05 - Stuck Goblin Web Shackles (Hufton)"] = {
474088,
},
["淨化蠟燭"] = {
474091,
474093,
474094,
},
["膿毒湧浪"] = {
474092,
474125,
},
["廢棄物管理證照"] = {
474096,
},
["垃圾擊退"] = {
474097,
},
["鮮血飛彈3"] = {
474101,
},
["呼喚飆羽"] = {
474372,
474603,
474644,
474645,
},
["Repeatable Event - Dastardly Duos - Score Placard - bunny"] = {
474128,
},
["錢幣飛彈3"] = {
474131,
474135,
},
["[DNT]Cosmic"] = {
474132,
},
["[DNT] Camp Assignment - Complete Spell"] = {
474137,
},
["11.1.7 Lorewalking - Elves - Kill Credit - Teldrassil Quests (NJS)"] = {
474138,
},
["放下聖落之地木箱"] = {
474144,
},
["投擲聖落之地木箱"] = {
474145,
},
["皇家黑藥水"] = {
1215125,
},
["Warbreaker FX TEST"] = {
474158,
},
["廢棄物"] = {
474165,
},
["放下黑血"] = {
474200,
474205,
},
["劇毒添加物"] = {
474203,
474209,
474211,
474212,
},
["製作抄錄的庫爾提拉斯人日記"] = {
474207,
},
["幾乎快要解體"] = {
474215,
474216,
},
["[DNT]Generic Power Bar Color - Purple/Shadow"] = {
474225,
},
["禁忌灌注"] = {
1216919,
1230557,
1230560,
},
["空胃袋"] = {
474251,
},
["[UNUSED] Innovation Volunteer"] = {
474255,
474258,
474259,
474261,
},
["Kirin Tor Campaign Countdown Widget (DNT)"] = {
474256,
},
["超載砲塔"] = {
474264,
},
["<DNT> Arrow to Destination 2"] = {
474265,
},
["<DNT> Cancel ALL Arrow to Destination AND Cancel Aura"] = {
474267,
474442,
474455,
474510,
1222858,
1233049,
1233050,
1233051,
},
["Pile of Barrels of Tar VFX [DNT]"] = {
474269,
},
["鑽鑿之擊"] = {
474271,
},
["Kill Credit: Door Rune"] = {
474281,
},
["不穩定的配方"] = {
474283,
},
["勇氣狂亂"] = {
474285,
},
["健康監控者"] = {
474287,
},
["飛輪"] = {
474289,
474291,
474301,
474302,
},
["放下焦油桶"] = {
474299,
},
["Cast Portal [DNT]"] = {
474303,
},
["心智喪失"] = {
474309,
},
["冥淵之握"] = {
474317,
474321,
474329,
},
["[DNT] Reset Camp Assignment Quest Spell"] = {
474323,
},
["ReverseCast: Challenge Matriarch [DNT]"] = {
474327,
474328,
},
["怒氣產生"] = {
474340,
},
["充能程序"] = {
474345,
},
["Kill Credit - Amirdrassil Quests (NJS)"] = {
474348,
},
["粉碎鋸刃"] = {
474350,
474351,
},
["閃電連結"] = {
474355,
1215128,
},
["部署無人機"] = {
474360,
474361,
474362,
},
["[DNT]Cosmetic Void Channel"] = {
474363,
},
["魔化癲狂"] = {
474365,
},
["喪失心智跟隨移轉"] = {
474368,
},
["推擠衝撞"] = {
474389,
},
["[DNT] Hold Device"] = {
474392,
},
["[DNT] Fishing Pole"] = {
474394,
},
["更新階段轉換區域光環"] = {
474395,
1245303,
1245706,
},
["齒輪粉碎者"] = {
474406,
},
["Optional Credit [DNT]"] = {
474411,
},
["灑骨灰"] = {
474413,
474433,
474443,
},
["能量吸收器"] = {
474415,
},
["可重複事件 - 殘虐雙煞 - 道具 - 棕櫚樹01"] = {
474427,
},
["Force Stand [DNT]"] = {
474428,
},
["可重複事件 - 殘虐雙煞 - 道具 - 摧毀"] = {
474434,
},
["Conversation Start if Condition Met [DNT]"] = {
474439,
1214249,
1214266,
1224127,
},
["羽步"] = {
474441,
},
["驅逐死敵入侵者"] = {
474446,
1255265,
},
["震地衝擊"] = {
474448,
},
["[DNT] Cast Around a Player"] = {
474450,
474452,
},
["百萬衝擊"] = {
474451,
},
["古爾丹之指"] = {
474462,
1218203,
},
["好時髦！"] = {
474460,
474468,
},
["冥淵之握免疫"] = {
474469,
},
["加樂宮暴徒"] = {
474471,
},
["精心打造的帶鎖箱"] = {
474472,
474474,
},
["啟動能量"] = {
474477,
1253889,
1253919,
},
["補給充能"] = {
474479,
},
["不穩定的機甲"] = {
474480,
},
["充能器"] = {
474488,
},
["剛用毛巾擦過"] = {
474491,
474493,
},
["Kill Credit - Thalyssra Quests (NJS)"] = {
474505,
},
["擰心毒藥"] = {
1223560,
1223607,
},
["潛水服裝"] = {
474520,
474533,
},
["怨握之手"] = {
474522,
474523,
474531,
},
["Kill Credit - Stellagosa (NJS)"] = {
474529,
},
["荒野之環"] = {
474530,
},
["超級飛行"] = {
474535,
1218205,
},
["可重複事件 - 殘虐雙煞 - 道具 - 被擊中"] = {
474538,
},
["天國之環"] = {
474541,
},
["連環謀殺"] = {
474545,
474635,
474714,
474737,
474740,
474763,
734276,
1218347,
1218348,
1222598,
1227012,
1323829,
},
["[DNT] Summon Boss"] = {
474547,
474549,
1294513,
1295549,
},
["搖晃大地"] = {
474551,
},
["可重複事件 - 殘虐雙煞 - 道具 - 盆栽01"] = {
474555,
},
["[DNT] Black Blood Crates Back Attached"] = {
474556,
},
["銀色滑行器"] = {
474560,
},
["失竊的滑行器"] = {
474566,
},
["[DNT] Noise Pollution"] = {
474569,
1213706,
},
["強效內爆"] = {
474575,
474647,
},
["可重複事件 - 殘虐雙煞 - 道具 - 棕櫚樹燈"] = {
474597,
},
["Send Event, 1A and 1B Accepted"] = {
474598,
},
["Kill Credit - Runas Quests (NJS)"] = {
474604,
},
["氣動長靴"] = {
474630,
},
["Blood Elves Teleport: Accept [DNT]"] = {
474632,
},
["Kill Credit - Lor'themar (NJS)"] = {
474636,
},
["[DNT] Blood of K'aresh Crust"] = {
474642,
},
["[DNT] Trigger Delay"] = {
474661,
474720,
},
["[DNT] Send Event + Blocker"] = {
474663,
},
["Kill Credit - Dentaria (NJS)"] = {
474689,
},
["Kill Credit - Auspicious Gathering"] = {
474692,
},
["[DNT] Test Sound Goblin Energy Channel Omni"] = {
474697,
},
["劇毒蝸牛"] = {
474700,
474702,
1217352,
},
["最佳的攻擊"] = {
474710,
},
["[DNT] Repeatable Quest Active Aura"] = {
474718,
},
["[DNT] Talking Head: Repeatable"] = {
474719,
474732,
474733,
474734,
474735,
},
["某人的影響"] = {
474726,
},
["惡魔光環"] = {
474741,
},
["英海迪爾的突進"] = {
474745,
},
["獨行夥伴"] = {
474746,
},
["0.x.x - Quest - Template - Placeholder Scrolling Text RTC (Copy Me) [DNT]"] = {
474752,
},
["電氣充能盾牌"] = {
474755,
},
["雷吉克和加茲魯維場景"] = {
474761,
},
["Delve Bountiful Debug (DNT)"] = {
474764,
},
["當日送達"] = {
474765,
474766,
556607,
},
["Summon Vehicle [DNT]"] = {
474770,
},
["魅魔焦點"] = {
734275,
1213827,
},
["閃耀啟示"] = {
936051,
1049296,
},
["灌魔貨物"] = {
1201553,
1219631,
},
["驚嚇崖緣蠍尾幼獅"] = {
1213135,
},
["驚慌的蠍尾獅寶寶光環"] = {
1213137,
},
["蓄電領域"] = {
1213153,
},
["Score [DNT]"] = {
1213158,
1213186,
},
["黃金報酬"] = {
1213162,
},
["魚叉穿刺"] = {
1213168,
},
["魚叉充能"] = {
1213179,
},
["再加壓魚叉"] = {
1213181,
},
["黃金光環"] = {
1213193,
},
["[DNT] Unstable Prototype Countdown"] = {
1213194,
},
["黃金傲慢"] = {
1213195,
1213197,
1213198,
1227600,
},
["Sniper Rifle Visual [DNT]"] = {
1213199,
},
["拿取碎片"] = {
1213203,
1213216,
1213217,
1213219,
},
["Spinning Blade (DNT)"] = {
1213206,
},
["附魔黃金"] = {
1213239,
},
["[DNT] Ping Nearby"] = {
1213249,
},
["鑽頭穿刺者"] = {
1213270,
},
["不穩定的挖掘"] = {
1213285,
},
["加壓槽"] = {
1213292,
},
["Override Test [DNT]"] = {
1213302,
},
["廢療醫生"] = {
1213423,
1213424,
1214057,
1214140,
1214908,
},
["經典探究詞語"] = {
1213330,
},
["附加"] = {
1213337,
1213508,
1215345,
1215597,
1215599,
},
["玻璃杯"] = {
1213338,
1217728,
1217729,
},
["手動關閉"] = {
1213345,
},
["探究者先生駕駛員"] = {
1213350,
1220967,
1220969,
},
["尖嘯之鋸"] = {
1213354,
},
["Kill Credit - Void Elf Quests (NJS)"] = {
1213359,
},
["初代設計"] = {
1213363,
},
["Faction Override - Alliance (DNT)"] = {
1213368,
1216062,
1216164,
},
["[DNT] Forge Gather"] = {
1213373,
},
["加茲魯維的角色扮演對話泡泡"] = {
1213378,
},
["[DNT] Book"] = {
1213382,
1214291,
},
["Destroyed (DNT)"] = {
1213389,
},
["Generating Electricity (DNT)"] = {
1213394,
},
["Ping Cranky Nan - Pick Up Crates [DNT]"] = {
1213399,
},
["Ping Pitz - Pick Up Crates [DNT]"] = {
1213404,
},
["魔化火焰寶珠"] = {
1220578,
1220580,
1263156,
},
["偵測人質"] = {
1213416,
},
["強眼"] = {
1213430,
},
["怪怪屋鏡片"] = {
1213433,
1213434,
},
["拿著剪貼簿與羽毛筆"] = {
1213435,
1217298,
1224427,
},
["《魔獸世界》混搭再造：軍臨天下"] = {
1213439,
},
["我心狂野"] = {
1213497,
1217971,
},
["暮光手槍射擊雕紋"] = {
1213567,
},
["鍍金手槍射擊雕紋"] = {
1213568,
},
["上將手槍射擊雕紋"] = {
1213569,
},
["艾胥凡手槍射擊雕紋"] = {
1213556,
},
["信仰之歌"] = {
1213528,
},
["傳送至幽坑城"] = {
1213535,
},
["[DNT] Can Travel Across Districts"] = {
1213542,
},
["賦能裂隙"] = {
1213543,
},
["長青雕紋範本"] = {
1213549,
},
["足球炸彈自動發射器"] = {
1213554,
1214572,
1214573,
1214581,
1214600,
1214624,
1214667,
1216123,
1216129,
1216130,
1216169,
1216176,
1216177,
1225791,
1234217,
1248362,
1248372,
},
["機甲龍簡便維護套組"] = {
1213555,
1215339,
1215365,
1215366,
1215367,
1215368,
1215369,
1215370,
1215574,
1215580,
1215581,
},
["神聖觀察"] = {
1213557,
},
["血帆手槍射擊雕紋"] = {
1213570,
},
["Vehicle Ride - Create Conversation [DNT]"] = {
1213590,
1217478,
},
["千錘本能"] = {
1213597,
},
["電能釋放"] = {
1213614,
},
["潛行爆破"] = {
1213615,
1213703,
1284123,
},
["探究者的驚奇造型包"] = {
1298426,
},
["噬滅惡魔獵人"] = {
1213636,
1256964,
1256968,
},
["不滿的顧客"] = {
1213658,
},
["喧鬧魂之逐"] = {
1213672,
1213677,
1213849,
1213855,
1213872,
},
["[DNT] Stealth Walk Anim Replacement"] = {
1213685,
},
["[DNT] Zuldazar to Undermine"] = {
1213687,
},
["[DNT] Zeppelin Targeting Trigger"] = {
1213693,
},
["無回應的呼叫"] = {
1213700,
1213838,
1289686,
1289687,
1289704,
},
["飛艇彈幕"] = {
1213704,
1213772,
},
["拉倒"] = {
1213707,
1213785,
1289689,
},
["聖焰師羅盤"] = {
1213753,
},
["核心回收單元"] = {
1213758,
},
["緊急治療機器人"] = {
1213764,
},
["AI Brains - Talk, Question, Yes, No - Pt 02  [DNT]"] = {
1213765,
1282473,
},
["AI Brains - Talk, Question, Yes, No - Pt 01 - Breakable [DNT]"] = {
1213766,
1284816,
},
["文物管理員觀察"] = {
1213767,
},
["KC: Bilgewater Boss Spawn [DNT]"] = {
1213769,
},
["KC: Steamwheedle Boss Spawn [DNT]"] = {
1213770,
},
["Bark Trigger [DNT]"] = {
1213777,
},
["Cancel Quest (DNT)"] = {
1213782,
},
["高塔"] = {
1213783,
},
["Throw Goods [DNT]"] = {
1213784,
},
["[DNT] Unstable Prototype Ground State"] = {
1213786,
},
["Conversation Post Teleport [DNT]"] = {
1213788,
1215650,
1215653,
1215656,
1215662,
1215665,
1215668,
},
["染上綠色"] = {
1213794,
1214330,
},
["染上紫色"] = {
1213796,
1214333,
},
["釘槍"] = {
1213805,
},
["AI Brains - WALean01 Breakable (DNT)"] = {
1213811,
},
["Siphon - COSMETIC [DNT]"] = {
1213812,
},
["[DNT] Broker Read Scroll"] = {
1213819,
1213979,
},
["染色"] = {
1213823,
1213824,
1213825,
},
["Kill Credit - Magic Message (NJS)"] = {
1213835,
},
["可重複事件 - 殘虐雙煞 - 小怪 - 醒目標示"] = {
1213836,
},
["能量鎖"] = {
1213837,
1213847,
1213856,
1252116,
1252137,
},
["FF - Devourer Attack - 3 - Boss Spawn - COSMETIC"] = {
1213846,
},
["郵件滿溢"] = {
1213857,
},
["11.2 K'aresh - Tazavesh - Treasure - Complex 03 - Area Trigger Visual [DNT]"] = {
1213876,
},
["[DNT]Flamethower Stalker Fixate"] = {
1213877,
1213878,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213882,
},
["分發郵件"] = {
1213883,
1213911,
1213920,
1213942,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213887,
},
["[DNT] Hold Luggage"] = {
1213899,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213905,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213913,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213919,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213921,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213940,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213943,
},
["驅散群眾"] = {
1213950,
},
["騎乘不可靠的哥布林破浪者"] = {
1213954,
},
["熔火火炮"] = {
1213969,
1214043,
},
["黑血火炮"] = {
1214025,
},
["文庫協議"] = {
1213973,
},
["[DNT] The Cartels of Undermine Renown Unlock"] = {
1213980,
},
["暗融爆裂物"] = {
1213981,
},
["[DNT] Market Inspector Cosmetic"] = {
1213983,
},
["[DNT] Inspector Read Scroll"] = {
1213984,
},
["[DNT] Gazlowe Tinkering"] = {
1213985,
},
["[DNT] Panic Portal"] = {
1213989,
},
["電流幻象"] = {
1213991,
1213992,
1213993,
1213994,
1214009,
1218613,
},
["[DNT] Shady Deal Interrupt"] = {
1213995,
},
["電能護盾"] = {
1214000,
},
["Goblin Eat Hot Dog, Sit Chair [DNT]"] = {
1214014,
},
["11.2 - FF - Devourer Attack - COSMETIC - Shadow Impact"] = {
1214018,
},
["脫鉤"] = {
1214023,
},
["摧毀攻擊目標"] = {
1214030,
1214031,
},
["以太鐐銬"] = {
1214034,
},
["連接電源"] = {
1214044,
},
["Generic - Despawn if Aura Expired [DNT]"] = {
1214047,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214054,
},
["布魯斯頓的代理人"] = {
1214056,
},
["Goblin Hold KajaCola and Talk [DNT]"] = {
1214062,
},
["[DNT] Take Meat"] = {
1214064,
},
["[DNT] Ping Gazlowe"] = {
1214065,
},
["從安蘇芮克女王回歸"] = {
1214080,
},
["衛地尖嘯"] = {
1214099,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214103,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214104,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214105,
},
["幽坑城 - 卡迦邁 - 施法者"] = {
1214106,
},
["幽坑城 - 卡迦邁 - 近戰"] = {
1214107,
},
["幽坑城 - 卡迦邁 - 遠程"] = {
1214108,
},
["幽坑城 - 集團 - 遠程"] = {
1214109,
},
["幽坑城 - 集團 - 施法者"] = {
1214111,
},
["幽坑城 - 集團 - 近戰"] = {
1214112,
},
["[DNT] Ping Nearby Cops"] = {
1214113,
},
["[DNT] Rat!"] = {
1214114,
1214121,
1218545,
1218547,
1218548,
},
["召喚幽坑城 - 卡迦邁 - 個人首領"] = {
1214116,
},
["召喚幽坑城 - 集團 - 個人首領"] = {
1214119,
},
["[DNT] Maintain Summon Rat!"] = {
1214127,
},
["召鼠金曲"] = {
1214129,
1214134,
},
["Treasure - Complex 03 - P.O.S.T. Master 2.0 Teleport Back Impact [DNT]"] = {
1214141,
},
["冬節夢境"] = {
1214142,
},
["定時炸彈發射器"] = {
1214149,
1217885,
},
["導引裝置"] = {
1214153,
1214154,
1214219,
1253625,
1253637,
1253654,
1253656,
1266599,
1270600,
1292463,
},
["Weapons [DNT]"] = {
1214167,
},
["[DNT] Give Snapdragon Treat"] = {
1214175,
},
["Abandon Teleport[DNT]"] = {
1214186,
},
["老舊老舊"] = {
1214189,
},
["Test Removal (DNT)"] = {
1214191,
},
["裝填蛛網"] = {
1214192,
},
["Mailroom Flavor - Mail Chute 01 - Activate Object [DNT]"] = {
1214193,
},
["Summon Object (DNT)"] = {
1214194,
},
["Mailroom Flavor - Mail Chute 02 - Activate Object [DNT]"] = {
1214195,
},
["Mailroom Flavor - Mail Chute 03 - Activate Object [DNT]"] = {
1214196,
},
["Mailroom Flavor - Mail Chute 04 - Activate Object [DNT]"] = {
1214197,
},
["封印聖物"] = {
1214203,
1216190,
},
["黑暗煙霧"] = {
1214209,
},
["搏擊"] = {
1214210,
},
["11.1 Delves - Nerubians04 - V05 - Pickup Object + Load Ballista: Summon Object (Hufton)"] = {
1214211,
},
["[DNT]Bronze Dragon Sleep Aura"] = {
1214212,
},
["被捕獲！"] = {
1214221,
1224385,
},
["遙控傳送器"] = {
1214227,
},
["Remote Button (DNT)"] = {
1214230,
1225846,
},
["Ping Supporter Proximity [DNT]"] = {
1214232,
},
["Root Aura Bunny Aura [DNT]"] = {
1214235,
},
["[DNT] Crab Spawn"] = {
1214243,
},
["[DNT] Covered in Kaja'mite"] = {
1214247,
},
["卡迦之力"] = {
1214250,
1214252,
1219679,
},
["接受點餐"] = {
1214253,
1215646,
1224805,
},
["Ping Ottuk (DNT)"] = {
1214255,
},
["興高采烈！"] = {
1214260,
},
["軟泥噴泉"] = {
1214264,
},
["黑血噴濺"] = {
1214265,
},
["著地效果選擇器"] = {
1214277,
},
["Black Blood Beam Cosmetic"] = {
1214282,
},
["鍛造大師的專注"] = {
1214288,
},
["虛無收集器"] = {
1214311,
1214312,
},
["虛無孢子收集器"] = {
1214316,
},
["接地箭"] = {
1214319,
},
["移除影衛裝置"] = {
1214321,
},
["小型無定形聖物裂片"] = {
1214334,
},
["[DNT] Destroy Items"] = {
1214335,
1214461,
1221459,
1221460,
1224575,
1246565,
},
["陶瓷箭頭塑像裂片"] = {
1214336,
},
["炸彈堆爆炸"] = {
1214338,
},
["非不滅的鋼鐵塑像裂片"] = {
1214339,
},
["古董裂片"] = {
1214342,
},
["革命！"] = {
1214346,
},
["Treasure (DNT)"] = {
1214348,
1214356,
1248331,
},
["巨型無定形聖物裂片"] = {
1214350,
},
["Hobgoblin Crate Hold (Top Only) [DNT]"] = {
1214353,
},
["元質轉移"] = {
1214358,
1214367,
},
["Goblin  Chest (DNT)"] = {
1214360,
},
["黑血浪潮"] = {
1214363,
1214412,
},
["Ping AWAY [DNT]"] = {
1214368,
},
["[DNT] Cancel Maintain Danagh Summon"] = {
1214375,
},
["拿著老程的酒"] = {
1214396,
1214516,
1214517,
},
["拿著老陳的酒"] = {
1214420,
1214514,
1214515,
},
["Repeatable Event - Dastardly Duos - First Run - Quest Credit"] = {
1214431,
},
["設定刻度盤"] = {
1214433,
1214452,
},
["魔焰灌注"] = {
1214442,
},
["[DNT] Give Meat"] = {
1214449,
},
["Arthas Transform [DNT]"] = {
1216626,
1218333,
},
["血之扭曲"] = {
1214458,
},
["特技射擊"] = {
1214464,
},
["Ping RETURN [DNT]"] = {
1214465,
},
["虛無韁繩"] = {
1214469,
1247512,
1282779,
1282783,
},
["訓練打擊"] = {
1214474,
},
["王子的傲氣"] = {
1214476,
},
["專家反擊"] = {
1214478,
},
["邪惡塗層"] = {
1214483,
},
["等候接待"] = {
1214487,
},
["刻薄評價"] = {
1214492,
1257877,
1257981,
},
["未著火"] = {
1214498,
},
["Goblin Sign hold and Sit [DNT]"] = {
1214499,
},
["傳送門效果：虛無風暴"] = {
1214506,
},
["職場意外"] = {
1214508,
1217992,
1227480,
},
["Void Portal [DNT]"] = {
1214511,
1245870,
},
["Hold Pouch [DNT]"] = {
1214518,
},
["[DNT] Testing Dummy Anim Kit"] = {
1214524,
1233083,
1233087,
},
["變成相位能量"] = {
1214525,
1214526,
},
["相位敏銳"] = {
1214528,
},
["浩劫與重生時光漫遊標記"] = {
1214533,
},
["Act 1 - Q03 - Play Scene - RTC - \"Vereesa's Radiant Song Vision\" [DNT]"] = {
1214534,
},
["Missile: Shadow Void [DNT]"] = {
1214543,
},
["滾輪"] = {
1214544,
},
["長熱狗串"] = {
1214552,
},
["擊昏滾輪"] = {
1214553,
},
["火爆凝視"] = {
1214558,
1214562,
},
["骷髏滾輪"] = {
1214560,
},
["[DNT] Skitterling Roll"] = {
1214563,
1214569,
},
["Channel: Shadow Void Beam to Target [DNT]"] = {
1214564,
},
["Channel: Shadow Void Beam From Target [DNT]"] = {
1214565,
},
["Channel: Shadow Void Ball [DNT]"] = {
1214566,
},
["Channel: Cosmic Shadow Ball (With Pool) [DNT]"] = {
1214567,
},
["Channel: Shadow Void Hands [DNT]"] = {
1214568,
},
["[DNT] ReadyRifle anim replacement"] = {
1214571,
1215024,
},
["卡迦可樂能量暴擊"] = {
1214577,
1248411,
},
["卡迦可樂糖份激增"] = {
1214578,
1248412,
},
["卡迦可樂香味噴發"] = {
1214579,
1248413,
},
["卡迦可樂甜味尖刺"] = {
1214580,
1248414,
},
["虛無微粒"] = {
1214582,
1214610,
1214619,
},
["介紹哥布林豪華護罩！"] = {
1214585,
},
["卡迦可樂粉絲徽章"] = {
1214596,
},
["虛無微粒A"] = {
1214597,
},
["哥布林呼吸管"] = {
1214605,
},
["召喚魔化蟲"] = {
1214606,
1214613,
},
["盛大的炸彈衝擊"] = {
1214616,
1216445,
},
["取消光環：搬運昏迷的哥布林"] = {
1214615,
},
["(DNT) Override - Put Down the Goblin"] = {
1214617,
},
["召集之吼"] = {
1214620,
1214625,
},
["虛無微粒插槽"] = {
1214627,
},
["彈跳墊"] = {
1214633,
1214635,
1214639,
1214648,
},
["黃金滑移"] = {
1214643,
},
["魔化之光"] = {
1214646,
},
["潘達利亞之謎時光漫遊標記"] = {
1214654,
},
["惡意低吼"] = {
1214656,
},
["德拉諾之霸時光漫遊標記"] = {
1214658,
},
["黃金！"] = {
1214660,
},
["高級護盾科技"] = {
1214670,
1214672,
},
["先搖再噴"] = {
1214677,
},
["[DNT] Evolved Spawn Spell"] = {
1214678,
},
["鎬擊"] = {
1214679,
},
["[DNT] Snapdragon Progress Update"] = {
1214684,
},
["[DNT] Teleporter: Set Data Element"] = {
1214709,
},
["軍臨天下時光漫遊標記"] = {
1214713,
},
["[DNT] Devour"] = {
1214721,
1217636,
},
["Ping Supporter Gossip [DNT]"] = {
1214723,
},
["噴灑解藥"] = {
1214729,
},
["Cosmic Empowerment"] = {
1214734,
},
["挫志嘲諷"] = {
1214738,
1214739,
},
["故障的文物管理員寶珠"] = {
1214753,
},
["Work on Molten Ore (Dwarf/Earthen Male) [DNT]"] = {
1214769,
},
["[DNT] Prologue Skip Prompt"] = {
1214773,
1301622,
1301624,
1301628,
1311820,
},
["Goblin Hold Candle and Talk [DNT]"] = {
1214775,
},
["最大扭曲"] = {
1214780,
1214801,
},
["Goblin Hold Potion and Talk [DNT]"] = {
1214782,
},
["Goblin Hold Dynamite and Talk [DNT]"] = {
1214786,
},
["機械核心增幅器"] = {
1214806,
1214807,
1214808,
1214810,
},
["Summon Arthas Bunny [DNT]"] = {
1214791,
},
["Summon Arthas Speaker [DNT]"] = {
1214792,
},
["可重複事件 - 殘虐雙煞 - 怪物 - 傷害追蹤器"] = {
1214793,
},
["Rowdy Crowd (DNT)"] = {
1214795,
1220486,
},
["取消光環：噴灑解藥"] = {
1214797,
},
["[DNT] Summoning Dead Meat AI Advert"] = {
1214815,
},
["Lich King Transform [DNT]"] = {
1214816,
1215338,
1218632,
1218639,
1241426,
},
["進入反反冰凍伐木機"] = {
1214820,
1214821,
},
["我做的！"] = {
1214823,
},
["不，我做的！"] = {
1214826,
},
["回饋中和器"] = {
1214829,
},
["[DNT] A Threatening Letter"] = {
1214833,
},
["沉重容器"] = {
1214834,
},
["三度生物列印機"] = {
1214836,
1214852,
1214857,
1214864,
1214873,
1215232,
1215247,
1215248,
1215251,
1215253,
1215254,
1215255,
1215256,
1215257,
1215258,
1216399,
1216401,
},
["凍爆炸彈"] = {
1214837,
},
["凍爆"] = {
1214838,
1214984,
},
["[DNT] Interrupt Proc Checker"] = {
1214840,
},
["[DNT] Misplaced Work Order"] = {
1214841,
},
["骯髒淤池"] = {
1214842,
},
["[DNT] Extractor Drill X-78 Safety Guide"] = {
1214846,
},
["神秘命運之風"] = {
1214848,
1287282,
},
["凍爆引爆"] = {
1214855,
1214870,
},
["塗裝：中性色"] = {
1214860,
},
["塗裝：翻車藍"] = {
1214861,
},
["塗裝：哥布林綠"] = {
1214862,
},
["反反冰凍飛彈"] = {
1214863,
},
["塗裝：紅線紅"] = {
1214865,
},
["塗裝：黃餅黃"] = {
1214866,
},
["熱焰派對包"] = {
1214878,
},
["生物燃料"] = {
1214892,
1216666,
1216667,
1216668,
1248433,
},
["低重力"] = {
1214896,
1246566,
},
["[DNT] Rocket Drill Safety Manual"] = {
1214898,
},
["[DNT] Second Half of Noggenfogger's Journal"] = {
1214899,
},
["[DNT] First Half of Noggenfogger's Journal"] = {
1214912,
},
["<DNT> Cover Spell"] = {
1214914,
},
["可重複事件 - 殘虐雙煞 - 分數 - 當前（對戰期間）"] = {
1214915,
},
["[DNT] Gallywix's Notes"] = {
1214916,
},
["收集罐子"] = {
1214923,
},
["蛞蝓吐息"] = {
1214926,
1216468,
1216469,
},
["[DNT] Skip: 9.0 Campaign"] = {
1214929,
},
["獨一無二"] = {
1214933,
},
["雙倍麻煩"] = {
1214934,
},
["中大獎"] = {
1214937,
},
["爆破專家3000型"] = {
1214945,
},
["掘泥震盪"] = {
1214943,
},
["決定性拳擊"] = {
1214953,
},
["決定性掃擊"] = {
1214954,
},
["禁忌之雨"] = {
1216938,
},
["[DNT] Boss Check"] = {
1214973,
},
["樂器"] = {
1215001,
},
["地圖"] = {
1215003,
1224752,
},
["怒海號角"] = {
1215004,
1215008,
},
["能量形態摧毀"] = {
1215005,
},
["閃電砲塔"] = {
1218299,
},
["能量形態摧毀 - 傳送"] = {
1215007,
},
["啟動軟泥車"] = {
1215009,
},
["炸彈藥水"] = {
1215011,
},
["搭乘軟泥車"] = {
1215012,
},
["Cosmetic - Hold Book"] = {
1215013,
},
["Abandon Cleanup [DNT]"] = {
1215014,
1226989,
1229297,
},
["老闆，這個嗎？"] = {
1215015,
},
["真空軟泥"] = {
1215018,
1215019,
1215020,
1223213,
},
["微粒造物"] = {
1215027,
1243126,
},
["微粒造物A"] = {
1215028,
},
["微粒造物B"] = {
1215029,
},
["微粒造物C"] = {
1215030,
},
["微粒造物D"] = {
1215031,
},
["殺手印記"] = {
1215032,
},
["長引信飛彈"] = {
1215033,
1215036,
1215037,
1215056,
1215060,
1215062,
},
["Recently Stole Credit"] = {
1215043,
},
["Dead Slime [DNT]"] = {
1215046,
},
["Summon Puddle [DNT]"] = {
1215047,
},
["11.1 Delves - Nerubians01 - V05: TNT Barrel - Bot Ignore + Barrel Health (Hufton)"] = {
1215049,
},
["生命連結緊急啟動器"] = {
1215051,
1215066,
},
["白金拳擊"] = {
1215065,
},
["解鎖推進功能"] = {
1215077,
},
["<DNT> Small Selected"] = {
1215079,
},
["<DNT> Medium Selected"] = {
1215081,
},
["<DNT> Large Selected"] = {
1215083,
},
["暗融雞尾酒"] = {
1215084,
},
["[DNT] Electrified Water"] = {
1215088,
},
["閃避策略"] = {
1215090,
},
["[DNT] In Rift Event"] = {
1215098,
},
["鋼鐵心智 - 暴風城"] = {
1215113,
},
["[DNT] Rat Knife"] = {
1215123,
},
["Completion Cleanup [DNT]"] = {
1215126,
1215131,
},
["沉默藥水"] = {
1215127,
1215134,
1215135,
1215276,
1215287,
},
["鋼鐵心智 - 奧格瑪"] = {
1215138,
},
["反戰之火噴射器"] = {
1215139,
},
["黃金降落傘"] = {
1215140,
1215144,
1215149,
},
["灑出的飲料"] = {
1215153,
1215833,
},
["Invisibility [DNT]"] = {
1215162,
},
["黑血寄生蟲"] = {
1215165,
},
["[DNT] Void Zone - Player Drop - Spawn Initial Spell"] = {
1215169,
},
["Dugg Guardian [DNT]"] = {
1215170,
1215171,
},
["[DNT]Energy Gain"] = {
1215172,
1229345,
},
["Equipment Spot [DNT]"] = {
1215173,
},
["KCtP: Request Delivered [DNT]"] = {
1215175,
},
["過度安全裝備定位器"] = {
1215178,
},
["Equipment Ping [DNT]"] = {
1215181,
1215182,
1215183,
1215184,
1215185,
1215186,
},
["瓦解射線"] = {
1215197,
1215830,
},
["禁忌之雨星數"] = {
1215203,
},
["RP場景0013戰爭坦克撞擊"] = {
1215207,
},
["遠征隊羅盤"] = {
1215211,
},
["隱修院香爐"] = {
1215214,
},
["阿拉希引火盒"] = {
1215215,
},
["飛船藍圖"] = {
1215216,
},
["燈火者的火炬"] = {
1215217,
},
["芙誓河水之球"] = {
1215219,
},
["手持式星象球"] = {
1215220,
},
["[DNT] Cancel Cosmetic Beams"] = {
1215221,
},
["[DNT] Om'nil Aura"] = {
1215223,
},
["[DNT] Whirlwind Knockback Fall Damage"] = {
1215225,
},
["Repeatable Event - Dastardly Duos - Player - Triggers and No Dur Loss"] = {
1215233,
},
["Quest Push: O'Thanagor [DNT]"] = {
1215234,
},
["永久假死（無動畫，昏迷，無法被追蹤）"] = {
1215236,
1217923,
},
["WQ - Complex 03 - Throw Mail at Mailbox [DNT]"] = {
1215243,
},
["[DNT] Oculeth Hungers"] = {
1215246,
},
["驅散之光"] = {
1215265,
},
["能量形態生成 - 傳送"] = {
1215269,
},
["毀棄鋼板"] = {
1215274,
},
["神聖迅敏"] = {
1215275,
},
["大到誇張的護盾"] = {
1215277,
1215331,
},
["可重複事件 - 殘虐雙煞 - 開啟大門"] = {
1215280,
},
["可重複事件 - 殘虐雙煞 - 關閉大門"] = {
1215282,
},
["Interrupting Potion Visual (DNT)"] = {
1215283,
},
["定位過度安全裝備"] = {
1215286,
},
["[DNT] Event Kill Count Increaser"] = {
1215290,
},
["[DNT] Event Kill Count Tracker Aura"] = {
1215291,
},
["原型英勇罐"] = {
1215320,
},
["Location Credit [DNT]"] = {
1215312,
},
["可重複事件 - 殘虐雙煞 - 剩餘時間工具"] = {
1215318,
},
["[DNT] Summon Lieutenant"] = {
1215322,
},
["TEST invisible (Hufton)"] = {
1215323,
},
["[DNT] Summon Local Boss"] = {
1215324,
},
["翻騰能量"] = {
1215325,
},
["護盾警示0.76版"] = {
1215327,
1215328,
1215332,
1215334,
},
["[DNT] Stabilizing Beam"] = {
1215330,
},
["<DNT> Unlock Hotrod"] = {
1215333,
},
["爸爸會很驕傲"] = {
1215336,
},
["鏗鏘者炸彈"] = {
1215337,
},
["保險！"] = {
1215349,
1215354,
1215503,
1215515,
1215518,
1215534,
1215535,
1215539,
1215540,
1215544,
1215545,
1215550,
1215553,
1217013,
},
["混沌溢流"] = {
1215350,
},
["薊草扭曲"] = {
1215381,
},
["魔化注能"] = {
1215384,
1223613,
},
["日觸珍藏特調"] = {
1215386,
1219516,
1219517,
1223585,
},
["不耐煩的顧客"] = {
1215398,
},
["飲料飛彈"] = {
1215399,
},
["機甲踐踏"] = {
1215403,
},
["套裝：覺醒土靈戰衣"] = {
1215407,
},
["套裝：石縛土靈戰衣"] = {
1215408,
},
["[DNT]Sleep Aura"] = {
1215416,
},
["飛艇繩索"] = {
1215419,
},
["機械工的燈籠"] = {
1215458,
},
["閃亮寶石"] = {
1215459,
},
["文物管理員的數據庫"] = {
1215462,
},
["[DNT] Phase Crystal"] = {
1215466,
},
["[DNT] Phase Diving Summon"] = {
1215469,
1217497,
},
["微光寶庫裂片"] = {
1216785,
},
["[DNT] Summon Missile"] = {
1215471,
1254549,
},
["[DNT] Summon Reinforcements"] = {
1215479,
},
["<DNT> Highlight Mount Aura"] = {
1215480,
},
["<DNT> Driving"] = {
1215483,
},
["<DNT> Point to DRIVE"] = {
1215489,
},
["<DNT> Area Trigger Indicator"] = {
1215493,
1219618,
1219632,
1219652,
},
["呼叫親信"] = {
1215521,
1215522,
1215523,
1216434,
1216437,
1216438,
1217661,
1230645,
1230651,
},
["<DNT> Cancel Aura"] = {
1215525,
},
["[DNT]Croney Leap"] = {
1215526,
1215528,
1215570,
},
["<DNT> Drifting"] = {
1215527,
},
["搗蛋鬼"] = {
1215547,
1216508,
1216511,
1216513,
},
["<DNT> Disable Jobs"] = {
1215552,
},
["徒手狂怒"] = {
1215560,
},
["<DNT> Detect Turbo"] = {
1215565,
},
["<DNT> Not On Job"] = {
1215571,
},
["法力宣洩"] = {
1215572,
},
["<DNT> Highlight Boost Small"] = {
1215575,
},
["爆炸禮物"] = {
1215577,
1215584,
},
["<DNT> Highlight Boost"] = {
1215579,
},
["<DNT> Highlight Boost Medium"] = {
1215582,
},
["<DNT> Highlight Boost Large"] = {
1215583,
},
["錯誤配線"] = {
1215591,
1215595,
},
["[DNT]Arena Boss Energy"] = {
1215593,
},
["[DNT]Arena Boss Energy (Rage)"] = {
1215596,
},
["爆炸煙火"] = {
1215603,
},
["<DNT> Lock Mount"] = {
1215606,
},
["思考中"] = {
1215612,
},
["準備點餐"] = {
1215614,
},
["牧師戒律11.1職業套裝4件"] = {
1217031,
},
["Hobgoblin Paint Bucket Hold [DNT]"] = {
1215640,
1215648,
},
["門！"] = {
1215641,
1215642,
1215643,
1216670,
1216672,
1216673,
1221367,
1221368,
1221369,
},
["Repeatable Event - Dastardly Duos - Powerup - Time Bomb (UNUSED)"] = {
1215649,
},
["淤泥炸彈"] = {
1215686,
},
["精準鎖定"] = {
1215690,
},
["死亡騎士冰霜11.1職業套裝4件"] = {
1222722,
},
["必要犧牲"] = {
1217055,
},
["[DNT]Arena Boss Tracking Aura"] = {
1215746,
},
["[DNT]Generic Power Override Energy -> Mana"] = {
1215749,
},
["[DNT]Generic Power Override Energy -> Rage"] = {
1215750,
},
["[DNT] Curious Cloud - Area Trigger Impact"] = {
1215751,
},
["[DNT] Cosmetic Arcane Beam"] = {
1215754,
1247278,
},
["AOE Kill Credit"] = {
1215758,
},
["累積充能"] = {
1215761,
1215770,
},
["[DNT] grant item: Harvested Energy"] = {
1215767,
},
["[DNT] Run Away"] = {
1215769,
1215771,
1215802,
1215876,
1253876,
1257660,
},
["秘法轟雷"] = {
1215784,
},
["哥布林翻修"] = {
1215789,
},
["可重複事件 - 殘虐雙煞 - 煙火光環"] = {
1215794,
},
["正版喧嘩火箭"] = {
1215806,
1215809,
},
["人民的英雄"] = {
1215815,
1215821,
},
["可重複事件 - 殘虐雙煞 - 鏡頭"] = {
1215827,
},
["黑暗實體"] = {
1215831,
1219590,
},
["Holding Plate [DNT]"] = {
1215832,
},
["[NOT USED] Push Loot: Welcome Bundle Drop"] = {
1215843,
},
["採集收集的能量"] = {
1215854,
},
["Turn Guardian into NPC [DNT]"] = {
1215856,
1269447,
},
["超能磁化"] = {
1215858,
1216503,
},
["扣鏈潰擊"] = {
1215870,
},
["Repeatable Event - Dastardly Duos - Camera Bunny - Approach Me"] = {
1215873,
},
["在地面怒吼"] = {
1215875,
},
["可重複事件 - 殘虐雙煞 - 機械玩偶"] = {
1215882,
},
["造型泳圈"] = {
1215883,
1222909,
1298521,
},
["可重複事件 - 殘虐雙煞 - 機械玩偶 - 蒸汽孔"] = {
1215886,
},
["口袋奪命死光砲"] = {
1215887,
1215917,
},
["Random Arcane Beam Visual"] = {
1215891,
},
["<DNT> Unlock Car Parts"] = {
1215892,
},
["吞噬無序"] = {
1215896,
1269629,
1269642,
1269647,
1284558,
},
["<DNT> Unlock Parts"] = {
1215894,
},
["灌注收集的能量"] = {
1215900,
},
["吞噬無序弱點"] = {
1215911,
},
["可重複事件 - 殘虐雙煞 - 機械玩偶 - 製造齒輪"] = {
1215913,
},
["可重複事件 - 殘虐雙煞 - 機械玩偶 - 失去齒輪"] = {
1215914,
},
["<DNT> Create Trait Config"] = {
1215936,
},
["切牛排"] = {
1215955,
},
["震顫之爪"] = {
1215957,
},
["切乳酪"] = {
1215968,
},
["牛排"] = {
1215972,
},
["乳酪"] = {
1215974,
},
["補充能量！"] = {
1215975,
1215979,
},
["績效飛彈"] = {
1215998,
1224307,
},
["績效！"] = {
1216001,
},
["[DNT] Summon Warp Stalker"] = {
1216037,
},
["[DNT]Arcane Beam to Broom"] = {
1216041,
},
["[DNT] Soup Spoon Dummy Bunny"] = {
1216045,
},
["[DNT]Arcane Beam to Spoon"] = {
1216046,
},
["空無爆炸"] = {
1247419,
},
["Goblin Hold Robot Toy and Talk [DNT]"] = {
1216052,
},
["無序衝擊"] = {
1271065,
1271066,
},
["維娜里看見靈魂裂片"] = {
1216057,
},
["(DNT) General Credit"] = {
1216058,
},
["可重複事件 - 殘虐雙煞 - 分數 - 對戰後"] = {
1216060,
},
["{DNT] Void Decal 01"] = {
1216061,
},
["(DNT) Override - Deploy Bot 01"] = {
1216072,
},
["灑落區域"] = {
1216073,
1216077,
},
["食物飛彈"] = {
1216078,
1219115,
},
["(DNT) Override - Deploy Bot 02"] = {
1216079,
},
["(DNT) Override - Deploy Bot 03"] = {
1216081,
},
["(DNT) Override - Deploy Bot 04"] = {
1216082,
},
["(DNT) Override - Deploy Bot 05"] = {
1216084,
},
["(DNT) Override - Deploy Bot 06"] = {
1216085,
},
["[DNT] Light Beam"] = {
1216086,
},
["Seahorn Knockback Area [DNT]"] = {
1216090,
},
["加入閃亮亮大王的佇列"] = {
1216094,
},
["從閃亮亮大王回歸"] = {
1216095,
},
["煙火帽"] = {
1216102,
},
["Hobgoblin Incense hold [DNT]"] = {
1216100,
},
["可重複事件 - 殘虐雙煞 - 聚光燈"] = {
1216101,
},
["WQ - Complex 04 - Uncollected Mana - Kill Credit to Player Only [DNT]"] = {
1216107,
},
["[DNT] Researcher Working"] = {
1216109,
},
["噴泉噴濺"] = {
1216116,
},
["Skiffrider Missile Aura [DNT]"] = {
1216120,
},
["虛體尖嘯"] = {
1216124,
1216126,
1226783,
},
["削斬護甲"] = {
1216132,
1216133,
},
["[UNUSED]Mana Collection"] = {
1216134,
},
["扔擲臭彈。"] = {
1216136,
},
["轟炸暗影點"] = {
1216145,
1216146,
},
["特別棒的想法"] = {
1216147,
},
["WQ - Complex 04 - Barrage Mana Forge 02a - Required Aura from Area Trigger [DNT]"] = {
1216149,
},
["鋼鐵心智"] = {
1216153,
},
["充分解渴"] = {
1216159,
},
["Goblin hold Scroll [DNT]"] = {
1216160,
},
["初始"] = {
1216161,
},
["[DNT] Void Lightning Pool"] = {
1216163,
},
["爆炸的引爆裝置"] = {
1216166,
},
["驚人力量"] = {
1216167,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny A [DNT]"] = {
1216168,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny B [DNT]"] = {
1216171,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny C [DNT]"] = {
1216173,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny D [DNT]"] = {
1216174,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny E [DNT]"] = {
1216175,
},
["[DNT]Brann Hat"] = {
1216181,
},
["連勝！"] = {
1216182,
1216552,
1216561,
1216813,
1216828,
1216859,
1216874,
1217003,
1217011,
1217078,
1217236,
1217897,
1218143,
1218439,
1218616,
1220706,
1224560,
},
["滲液虛無"] = {
1219494,
1219567,
1225550,
1225551,
1225562,
1231754,
1231755,
},
["WQ - Complex 04 - Barrage Mana Forge 03  - Dummy to Mana Forge Bunny [DNT]"] = {
1216205,
},
["Hobgoblin Crystal Bucket Hold (Top Only) [DNT]"] = {
1216206,
},
["恩若司的回音"] = {
1216215,
1216217,
1216218,
1216219,
1216221,
1216222,
1216223,
1216224,
1216225,
1216226,
},
["鍍金儲物箱"] = {
1216211,
1221100,
},
["很嗨"] = {
1216212,
},
["不幸"] = {
1216216,
},
["[DNT]Generic Power Bar Color - Light Blue/Storm"] = {
1216220,
},
["[DNT]Generic Full Energy (45 sec)"] = {
1216227,
},
["Hobgoblin Crate02 Hold (Top Only) [DNT]"] = {
1216228,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny A [DNT]"] = {
1216232,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny B [DNT]"] = {
1216237,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny C [DNT]"] = {
1216238,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny D [DNT]"] = {
1216240,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny E [DNT]"] = {
1216241,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny A [DNT]"] = {
1216243,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny B [DNT]"] = {
1216245,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny C [DNT]"] = {
1216246,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny D [DNT]"] = {
1216247,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny E [DNT]"] = {
1216248,
},
["[DNT] Wastelander Smoke"] = {
1216249,
},
["[DNT] Nikki Despawn Timer"] = {
1216255,
},
["Rat Vial in Mouth [DNT]"] = {
1216257,
},
["Debug - Trait Test 1"] = {
1216268,
},
["Debug - Trait Test 2"] = {
1216270,
},
["Debug - Trait Test 3"] = {
1216271,
},
["Goblin KajaCola Hold, Sit medium [DNT]"] = {
1216281,
},
["盜賊的運氣"] = {
1216289,
},
["[DNT] Leave Area"] = {
1216295,
},
["扒手"] = {
1216300,
},
["大堆彈藥"] = {
1216302,
1216307,
},
["[DNT] Ping Goblin"] = {
1216304,
},
["黑水免費體驗"] = {
1216305,
},
["赤紅戰刃"] = {
1216318,
1216502,
1216558,
1216918,
1229472,
1287453,
},
["廢料點心"] = {
1216334,
},
["焦油砲塔"] = {
1216562,
},
["[DNT] Broker Hold Drink"] = {
1216392,
},
["被拘留"] = {
1216400,
},
["Score Bonus Area Trigger"] = {
1216403,
},
["加分"] = {
1216405,
},
["[UNUSED] Prototype Volunteer"] = {
1216407,
1216408,
1216409,
1216410,
},
["Riding Pool Floaties + Drinking [DNT]"] = {
1216412,
},
["Swimming + Cheering [DNT]"] = {
1216423,
},
["Swimming + Shouting [DNT]"] = {
1216426,
},
["能量引流"] = {
1216457,
},
["瞬效嗜血術"] = {
1216459,
},
["精準切除"] = {
1216462,
},
["[DNT] Torch - In Combat"] = {
1216477,
},
["Holding Takeout Box [DNT]"] = {
1216478,
},
["觸電矩陣"] = {
1216491,
1216524,
1217508,
1217766,
1217791,
1217793,
},
["蛞蝓黏液"] = {
1216493,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Laugh and Beg (Hufton)"] = {
1216496,
},
["套現！"] = {
1216498,
1219264,
},
["炸彈場"] = {
1216505,
},
["[DNT] Cosmetic Hat"] = {
1216530,
},
["餵服解毒劑"] = {
1216539,
1282267,
},
["Emblem Acquired [DNT]"] = {
1216543,
},
["<DNT> Summon Sand Elemental"] = {
1216545,
},
["<DNT> Summon Random (LQM)"] = {
1216546,
},
["<DNT> Summon Treasure"] = {
1216551,
1251912,
1260327,
},
["[DNT] KC: Larger Interact"] = {
1216553,
},
["[DNT] KC: Small Interact"] = {
1216554,
},
["加倍奉還"] = {
1216556,
},
["預先施法成長"] = {
1216560,
},
["再加把勁"] = {
1216565,
1216569,
},
["嗜血重置"] = {
1216567,
},
["狂怒之擊重置"] = {
1216568,
},
["飛高高"] = {
1216574,
1218558,
},
["Gorilla Fan Cosmetic"] = {
1216575,
},
["[DNT]Generic Full Energy (35 sec)"] = {
1216588,
},
["神聖林地"] = {
1216591,
},
["金援"] = {
1216601,
},
["Conditional AnimKit - Surrender [DNT]"] = {
1216616,
},
["告密者處理單位"] = {
1216623,
1216688,
1216690,
1219401,
},
["可疑的能量飲料"] = {
1216650,
},
["加樂宮海生館"] = {
1216628,
1216629,
},
["箱子遊戲"] = {
1216632,
},
["飛斯‧史提克"] = {
1216634,
1219402,
},
["靠近魚"] = {
1216635,
1216700,
},
["<DNT> Arrow Renderer"] = {
1216636,
},
["奔騰"] = {
1216639,
},
["沙哈塔的長矛"] = {
1216644,
1216645,
},
["設立營地"] = {
1217504,
1217506,
},
["過多汙染物"] = {
1216652,
1216662,
},
["揭露入侵者"] = {
1216654,
1216659,
},
["放置木箱"] = {
1216664,
},
["Silence Potion (DNT)"] = {
1216665,
},
["與魚共眠"] = {
1216669,
},
["金幣在手"] = {
1216671,
},
["Trigger Line [DNT]"] = {
1216689,
},
["[DNT] Summon Windhunter"] = {
1216695,
1218204,
1221434,
},
["可重複事件 - 殘虐雙煞 - 格魯巴托克傳送（50%生命力）"] = {
1216704,
},
["Heroism Cannister (DNT)"] = {
1216711,
},
["深淵伏特"] = {
1216770,
1216772,
1216774,
},
["Ping Ray (DNT)"] = {
1216713,
},
["盾牌警報"] = {
1216717,
},
["穿過裂隙"] = {
1291336,
1291337,
1291401,
1291402,
1292912,
1297837,
1297841,
1303679,
},
["油罐"] = {
1216731,
1216738,
1216739,
},
["[DNT] Ping Locus"] = {
1216751,
},
["引導：閱讀卷軸"] = {
1216754,
},
["超大燃燒時鐘"] = {
1238804,
},
["潛泥員護目鏡"] = {
1216771,
1218483,
},
["[DNT] Devouring Host - Void Terror Cosmetic"] = {
1216777,
},
["新塗裝工作"] = {
1216781,
},
["紅色光環"] = {
1216796,
},
["金色光環"] = {
1216798,
},
["紫色光環"] = {
1216799,
},
["光環！"] = {
1216800,
},
["極化產生器"] = {
1216802,
1216887,
1216893,
1217355,
},
["攜帶筆記板"] = {
1216803,
},
["門在那裡"] = {
1216806,
},
["[DNT] Battery Positive Charge Cosmetics"] = {
1216808,
},
["[DNT] Battery Negative Charge Cosmetics"] = {
1216814,
},
["虛無星體"] = {
1216853,
1216858,
},
["咬嚼！"] = {
1253148,
},
["曲解之血"] = {
1216826,
1216833,
},
["車站鏈結光環"] = {
1216829,
},
["[DNT] Vexie Jump Charge"] = {
1216830,
1216835,
},
["梭哈！"] = {
1216837,
1216841,
},
["拿著扳手"] = {
1216846,
},
["沉重暴怒"] = {
1216852,
},
["Maintain Summon - Narathe [DNT]"] = {
1216861,
1216862,
},
["歡呼炸彈"] = {
1216867,
},
["引導：閱讀書籍"] = {
1216868,
},
["引導：召喚虛無岩石"] = {
1216869,
},
["眾人無面者面具"] = {
1216877,
1216878,
1216880,
},
["一夜致富"] = {
1216879,
},
["[DNT] PvP Override"] = {
1216883,
},
["Deaths (DNT)"] = {
1216886,
},
["夢境控制 - 重置追蹤器"] = {
1216895,
},
["WQ - Complex 05 - Summon Assistant Engineer Om'vek [DNT]"] = {
1216897,
},
["日常休息 - 菲豐"] = {
1216902,
},
["[DNT] 11.2 K'aresh - Cosmetic - Broker - Carry 11ET_Ethereal_Storage_Crate01_Open"] = {
1216904,
},
["WQ - Complex 05 - Throw Random Tool [DNT]"] = {
1216908,
},
["正極化"] = {
1216911,
1218999,
1221001,
1223141,
},
["[DNT]Skardyn Spawn Cosmetic"] = {
1216912,
},
["延長金援"] = {
1216914,
},
["[DNT]Voidstone Cosmetic Spawn"] = {
1216915,
},
["不祥殘油"] = {
1216921,
},
["Conversation Aura: Talk/Point/Question/Showoff(SHADOW) [DNT]"] = {
1216924,
},
["Showoff(Shadow)>Applaud [DNT]"] = {
1216925,
},
["卡茲阿爾加鍛造專精重設"] = {
1216927,
},
["孢子散布"] = {
1216930,
},
["負極化"] = {
1216934,
1219011,
1221002,
1223144,
},
["WQ - Complex 05 - Quest Item Loot Proc Aura [DNT]"] = {
1216935,
},
["集結令"] = {
1216948,
1217093,
},
["污穢烈焰"] = {
1216950,
},
["極化衝擊"] = {
1216965,
},
["[DNT] Amp Interact Toggle"] = {
1216969,
},
["回去工作！"] = {
1216970,
},
["沉睡（更加深沉）"] = {
1216972,
1224672,
},
["DNT - Edge Glow Visual"] = {
1216975,
},
["瓦特（垃圾版本）"] = {
1216977,
},
["貫穿撕咬"] = {
1216985,
1271749,
},
["[DNT]Energize Earth"] = {
1216990,
},
["揭露隱藏之物"] = {
1216991,
1216994,
1216995,
},
["Channel: Shadow Hands + Party Face and Kneel [DNT]"] = {
1216992,
},
["兇猛撲襲"] = {
1216996,
1217004,
1217010,
1217014,
1217021,
1253775,
1265305,
1265306,
1265308,
},
["0.x.x - Quest - Template - Item Loot Proc Aura (Copy Me) [DNT]"] = {
1217002,
},
["Channel: Shadow Hands + Party Face and Channel Omni [DNT]"] = {
1217008,
},
["卡茲阿爾加鍊金術專精重設"] = {
1217009,
},
["薩拉塔斯的交易：星體"] = {
1217015,
1217019,
},
["卡茲阿爾加附魔專精重設"] = {
1217020,
},
["卡茲阿爾加工程學專精重設"] = {
1217022,
},
["卡茲阿爾加草藥學專精重設"] = {
1217023,
},
["卡茲阿爾加銘文學專精重設"] = {
1217024,
},
["卡茲阿爾加珠寶設計專精重設"] = {
1217025,
},
["卡茲阿爾加製皮專精重設"] = {
1217026,
},
["卡茲阿爾加採礦專精重設"] = {
1217027,
},
["卡茲阿爾加剝皮專精重設"] = {
1217028,
},
["卡茲阿爾加裁縫專精重設"] = {
1217029,
},
["午夜鍛造專精重設"] = {
1217033,
1306101,
},
["午夜鍊金術專精重設"] = {
1217034,
1306100,
},
["午夜附魔專精重設"] = {
1217035,
1306102,
},
["午夜工程學專精重設"] = {
1217036,
},
["午夜草藥學專精重設"] = {
1217037,
1306104,
},
["午夜銘文學專精重設"] = {
1217038,
1306105,
},
["午夜珠寶設計專精重設"] = {
1217039,
1306106,
},
["午夜製皮專精重設"] = {
1217040,
1306107,
},
["午夜採礦專精重設"] = {
1217041,
1306108,
},
["午夜剝皮專精重設"] = {
1217042,
1306109,
},
["午夜裁縫專精重設"] = {
1217043,
1306110,
},
["巨龍群島鍛造專精重設"] = {
1217044,
},
["巨龍群島鍊金術專精重設"] = {
1217045,
},
["巨龍群島附魔專精重設"] = {
1217046,
},
["巨龍群島工程學專精重設"] = {
1217047,
},
["巨龍群島草藥學專精重設"] = {
1217048,
},
["巨龍群島銘文學專精重設"] = {
1217049,
},
["巨龍群島珠寶設計專精重設"] = {
1217050,
},
["巨龍群島製皮專精重設"] = {
1217051,
},
["巨龍群島採礦專精重設"] = {
1217052,
},
["巨龍群島剝皮專精重設"] = {
1217053,
},
["巨龍群島裁縫專精重設"] = {
1217054,
},
["腳部衝擊者"] = {
1217083,
1217115,
1217231,
1219004,
1219054,
},
["以太守護"] = {
1217096,
1251553,
},
["以太收割"] = {
1217101,
1223419,
1251545,
},
["狙擊手優勢"] = {
1217102,
1217104,
},
["以太重組"] = {
1217103,
1223440,
1251549,
},
["[PH] Drain Interact"] = {
1217106,
},
["Test Spell 2 [DNT]"] = {
1217121,
},
["Maintain Summon - Air Spirit [DNT]"] = {
1217133,
1217134,
},
["風之落"] = {
1217136,
},
["Xal'atath Stay Awhile Heard [DNT]"] = {
1217168,
},
["Ethereal Trigger [DNT]"] = {
1217176,
},
["[DNT] Narathe - The Wastes - START PING"] = {
1217179,
},
["Area Limit [DNT]"] = {
1217183,
},
["[DNT]Underpin Player Entrance Conversation"] = {
1217187,
1217188,
},
["踢罐子"] = {
1217193,
1217218,
1217233,
1218137,
1218138,
1218139,
1218144,
1218145,
1218146,
1218147,
},
["[DNT]Underpin Death"] = {
1217194,
},
["[DNT] Courier Visual"] = {
1217198,
},
["[DNT] RP Chat Bubble on Aethas"] = {
1217208,
},
["彈力翻滾"] = {
1217209,
},
["[DNT] Domesticated"] = {
1217210,
},
["[DNT] Eat or Drink - Boar"] = {
1217211,
},
["澎湃包子"] = {
1217212,
},
["醬香螃蟹"] = {
1217213,
},
["C.H.E.T.T.清單"] = {
1219071,
1219077,
1219079,
1220582,
},
["普通帽子"] = {
1217215,
},
["Well Feasted NOT USED"] = {
1217219,
},
["死靈魟魚套索：互動法術"] = {
1217220,
},
["[DNT] Kicked"] = {
1217221,
1217234,
},
["Necroray Lasso: Area Trigger Dummy"] = {
1217222,
},
["飽餐一頓"] = {
1217224,
},
["Cosmetic - Loot Sparkles (Base, 0.5)"] = {
1217228,
},
["[DNT] RP Chat Bubble on Khadgar"] = {
1217238,
},
["拾取姬薩的B.B.B.F.G."] = {
1217243,
},
["[DNT] Gun Visual"] = {
1217244,
},
["大贏家！"] = {
1217245,
},
["姬薩的B.B.B.F.G."] = {
1217246,
1217250,
1217253,
1217312,
1218380,
1218390,
},
["口袋空空"] = {
1217249,
},
["鎖定…"] = {
1217251,
},
["Bullies Deterred - Start Conversation [DNT]"] = {
1217256,
},
["Bullies Deterred - Start Conversation OR Ping Golem [DNT]"] = {
1217257,
},
["鑽破！"] = {
1217261,
1220396,
},
["[DNT] Promoter RP Intro"] = {
1217263,
1217270,
},
["Crates Moved - Start Conversation [DNT]"] = {
1217267,
},
["Crates Moved - Start Conversation OR Ping Golem [DNT]"] = {
1217269,
},
["[DNT] Despawn Timer Reset"] = {
1217271,
},
["Children Slimed - Start Conversation [DNT]"] = {
1217272,
},
["Children Slimed - Start Conversation OR Ping Golem [DNT]"] = {
1217273,
},
["[DNT] Malfunctioning"] = {
1217274,
},
["Kill Credit: Delivery Goblin 4"] = {
1217276,
},
["Nikki Kill Credit Aura [DNT]"] = {
1217277,
},
["[DNT] 8.0 Carry Sack New Anim"] = {
1217299,
},
["相位球體"] = {
1217305,
},
["S.P.H.E.R.E."] = {
1217306,
},
["[DNT] Cosmetic Passenger"] = {
1217308,
},
["[DNT] Mirror Image Reverse Cast"] = {
1217309,
},
["[DNT] Ping Player Clone"] = {
1217310,
},
["膝踢"] = {
1217311,
},
["[DNT] Ride Vehicle Seat 2"] = {
1217314,
},
["[DNT] Summon Passenger"] = {
1217315,
},
["[DNT] Zeppelin"] = {
1217317,
1217588,
1218164,
},
["[DNT] Cancel Auras + Despawn Summons"] = {
1217318,
},
["Set Element to see Random Hats (DNT)"] = {
1217323,
},
["Set Element to not see Random Hats (DNT)"] = {
1217324,
},
["入侵尖嘯"] = {
1217327,
1217330,
1217331,
1231850,
},
["召喚『救贖者』阿拉特"] = {
1217332,
1217334,
},
["Paint - Green [DNT]"] = {
1217338,
},
["惡毒浪潮"] = {
1217345,
1224478,
1226465,
1315369,
},
["Hobgoblin Paint Bucket Dripping Hold (Left Hand) [DNT]"] = {
1217346,
},
["[DNT] Phase Diving Cosmetic"] = {
1217347,
},
["[DNT] Phase Saboteur Cosmetic"] = {
1217349,
1237904,
},
["點燃爆裂"] = {
1217359,
},
["儲備防護線圈"] = {
1217378,
},
["[DNT] Amp Aura Cancel"] = {
1217385,
},
["Tracking Quest - Pandaren Heritage - Alliance [DNT]"] = {
1217416,
},
["Tracking Quest - Pandaren Heritage - Horde [DNT]"] = {
1217417,
},
["召喚瑞希高爾的靈魂"] = {
1217425,
1217443,
},
["召喚『盲視者』歐多的靈魂"] = {
1217426,
1217444,
},
["呼叫強擊傑克"] = {
1217427,
},
["呼叫口袋殺手鐧"] = {
1217431,
},
["呼叫蛇眼"] = {
1217432,
},
["毒性反芻"] = {
1244627,
},
["Conversation: Shul'Ka Leaves [DNT]"] = {
1217448,
},
["Golden Ghost Visual"] = {
1217455,
1220632,
},
["上級命令"] = {
1217461,
1217463,
},
["伊崔格的回憶"] = {
1217469,
1217486,
},
["Waves Done Ping LW [DNT]"] = {
1217473,
},
["傳送出伊崔格的回憶"] = {
1217483,
},
["[DNT] Eat"] = {
1217498,
},
["[DNT]Rare Killed"] = {
1217499,
},
["[DNT] Ping Summon - Speed Boost"] = {
1217501,
},
["[DNT] Ping Speed Boost Bunny"] = {
1217503,
},
["Hobgoblin SludgeContainer01 Hold [DNT]"] = {
1217507,
},
["派對火箭"] = {
1217512,
1217561,
1223122,
1223123,
1230349,
},
["派對墜落火箭"] = {
1217513,
1223124,
},
["[DNT] Trolltides Active"] = {
1217519,
},
["Eitrigg's Memories - Teleport"] = {
1217521,
},
["兇蠻斬"] = {
1217524,
},
["Despawn Lava Waves [DNT]"] = {
1217527,
},
["[DNT] Ping Sphere Target"] = {
1217529,
},
["[DNT] Summoned Orb Area Trigger Creation"] = {
1217531,
},
["[DNT] Death Cosmetic"] = {
1217532,
},
["有毒尖刺"] = {
1217535,
},
["[DNT] Summoned Orb Area Trigger Special Action Button Controller"] = {
1217540,
},
["[DNT] Ground Slam"] = {
1217541,
1217550,
},
["[DNT] Ground Slam - Ping"] = {
1217542,
},
["魔化暴食"] = {
1217547,
},
["Turalyon's Tale - Teleport"] = {
1217557,
},
["壓榨！"] = {
1217564,
1217797,
1218233,
1220988,
},
["啟動免費體驗"] = {
1217568,
},
["Health Boost (DNT)"] = {
1217576,
},
["Spore Proc V2 (DNT)"] = {
1217577,
},
["[DNT] Dummy Ping - Apply Costume"] = {
1217580,
},
["[DNT] Venture Barrel"] = {
1217581,
},
["Grow V2 (DNT)"] = {
1217582,
},
["良好連接"] = {
1217583,
},
["圖拉揚的故事"] = {
1217585,
1217586,
1217599,
},
["低語波動"] = {
1217598,
1223524,
},
["洛薩的災禍"] = {
1217609,
1217620,
1217621,
},
["[DNT] Mech Boss Stalker"] = {
1217612,
},
["殘虐雙煞"] = {
1217613,
1240336,
},
["精煉廠快速移動"] = {
1217614,
},
["惡魔饑餓"] = {
1217617,
},
["Goblin hold Broom [DNT]"] = {
1217618,
1223688,
1223690,
},
["[DNT] Sweep"] = {
1217619,
},
["瑟拉贊恩的韌性"] = {
1217622,
},
["[DNT] Unmoored"] = {
1217624,
},
["RP場景貢獻對話"] = {
1217628,
},
["[DNT] Gun Held"] = {
1217630,
},
["逃脫龍鷹"] = {
1217631,
},
["噬肉宴"] = {
1217635,
1217643,
},
["可重複事件 - 殘虐雙煞 - 機械玩偶 - 取得齒輪"] = {
1217637,
},
["暗影之境開場"] = {
1217640,
},
["暗影之境陣營"] = {
1217641,
},
["巨龍崛起開場"] = {
1217642,
},
["巨龍崛起 - 種植埃達希爾"] = {
1217644,
},
["巨龍崛起 - 伊瑞迪柯隆和黑暗之心"] = {
1217645,
},
["Warlock Demonology 11.1 Class Set 4pc"] = {
1217647,
},
["秘法矩陣霧化器"] = {
1217649,
1226331,
1231803,
1232268,
1235178,
1235822,
},
["凝結黏漿"] = {
1217658,
1217659,
},
["強擊！強擊！強擊！"] = {
1217665,
},
["元素火焰迅猛龍變形"] = {
1217668,
},
["元素冰霜迅猛龍變形"] = {
1217669,
},
["元素閃電迅猛龍變形"] = {
1217670,
},
["Hobgoblin KajaCola Hold, Sit Ground [DNT]"] = {
1217671,
},
["刺腸"] = {
1217675,
},
["飛舞刺擊"] = {
1217676,
},
["皮肉傷"] = {
1217677,
},
["TEMP BLOCKOUT PHASE AURA - npcs at amani pass end [DNT]"] = {
1217681,
},
["搞砸"] = {
1217685,
},
["[DNT] Snowball Orb Transform - Broker"] = {
1217690,
},
["設置附魔蠟燭"] = {
1217691,
},
["拿著蠟燭"] = {
1217692,
},
["強擊時間"] = {
1217695,
},
["[DNT] Hazard Missile"] = {
1217697,
},
["刺擊時間"] = {
1217698,
},
["[DNT] Hazard Periodic Aura"] = {
1217700,
},
["[DNT] Transmitter"] = {
1217701,
},
["Repeatable Event - Dastardly Duos - Score Placard - Area Trigger"] = {
1217702,
},
["[DNT] Hazard Impact"] = {
1217703,
},
["經驗爆發"] = {
1217705,
},
["[DNT] Push Loot from Orb"] = {
1217706,
},
["撿拾一捆蠟燭"] = {
1217708,
},
["[DNT] Harandir Ghost Effect"] = {
1217709,
1235544,
1235550,
},
["Demolition Dome - Summoned Public Client Scene Crowd [DNT]"] = {
1217710,
},
["[DNT] Malfuncitoning Equipment Cosmetic"] = {
1217712,
},
["[DNT] Transmitter Communication"] = {
1217713,
1217716,
},
["[DNT] Worm Idle"] = {
1217714,
},
["[DNT] Bio Worm Spawm Spell"] = {
1217717,
},
["[DNT] Bio Worm Idle Missile"] = {
1217718,
},
["射擊時間"] = {
1217721,
},
["[DNT] Water Cannon"] = {
1217726,
1217800,
},
["切派"] = {
1217730,
},
["派"] = {
1217734,
},
["RP Skip Credit [DNT]"] = {
1217736,
},
["[DNT] Boss to Clip Beam Aura"] = {
1217737,
},
["[DNT] Cosmetic Arcane Lightning FX"] = {
1217738,
},
["[DNT] Prelaunch 01 Rift Event"] = {
1217741,
},
["[DNT] Clip Active Visual"] = {
1217742,
},
["真菌軌跡"] = {
1217744,
1217745,
},
["拿著物品"] = {
1217747,
},
["Hold Burger [DNT]"] = {
1217749,
1217764,
},
["(DNT) Knockback"] = {
1217754,
1233430,
1291830,
},
["食屍鬼出生"] = {
1217759,
},
["[DNT] Arcane Glow"] = {
1217761,
},
["Temp Candle aura (DNT)"] = {
1217767,
},
["Cosmetic - SitChairHigh (Lower Body Anim Kit) - Breakable [DNT]"] = {
1217768,
},
["大獎！"] = {
1217769,
1217798,
1218033,
1218612,
},
["模組速度 -5%至5%"] = {
1217770,
},
["[DNT] Cosmetic Death Nova"] = {
1217782,
},
["Trigger Circle [DNT]"] = {
1217785,
1248691,
1249496,
1249497,
1249498,
1281548,
},
["嚴重受傷"] = {
1217789,
},
["亂鬥"] = {
1217794,
1217801,
},
["拿著圖騰"] = {
1217807,
},
["放置風之圖騰"] = {
1217815,
},
["熾熱噬咬"] = {
1217817,
1217819,
},
["Bullies Deterred - Talked to Bully Conversation [DNT]"] = {
1217818,
},
["暴徒小隊登場！"] = {
1217823,
},
["Cancel Convo 1 [DNT]"] = {
1217825,
},
["Cancel Convo 2 [DNT]"] = {
1217826,
},
["Cancel Convo 3 [DNT]"] = {
1217827,
},
["Cancel Convo 4 [DNT]"] = {
1217828,
},
["撬鎖"] = {
1217831,
1260304,
},
["[DNT]Generic Power Bar Color - Blueish Black/Void"] = {
1217834,
},
["Eject!"] = {
1217836,
},
["[DNT] Patron Rename Spell"] = {
1217838,
},
["套裝：範本"] = {
1217839,
},
["[DNT] Ground Slam - Force Summoner Cast"] = {
1217840,
},
["製造零件"] = {
1217841,
1217861,
},
["Rain [DNT]"] = {
1217845,
},
["[DNT] Bike Controller"] = {
1217849,
1217851,
},
["[DNT] News Hawker"] = {
1217850,
},
["[DNT] Clear Voltage"] = {
1217865,
},
["[DNT] Lost Tourist Helped"] = {
1217867,
},
["[DNT] Maintain Advert - I'm Lost"] = {
1217870,
},
["在此下錨"] = {
1217871,
},
["壞兆頭"] = {
1217882,
1217902,
},
["[DNT] Void Crystal"] = {
1217886,
},
["[DNT] KC: Flying Target"] = {
1217887,
},
["實驗用哥布林燃油補給品"] = {
1218267,
1218269,
1218270,
1218272,
},
["可重複事件 - 殘虐雙煞 - 強化 - 歡呼炸彈(互動)"] = {
1217908,
},
["[NOT USED] Open Mysterious Satchel"] = {
1217910,
},
["開啟神秘背袋"] = {
1217911,
1219030,
},
["[DNT] Ground Flyer Spawn Spell"] = {
1217912,
},
["[DNT] Flyer Spawn Spell"] = {
1217914,
},
["收集違禁品"] = {
1217916,
},
["大片蛛網"] = {
1217917,
1217919,
1217920,
1217921,
1217922,
},
["分數屬性"] = {
1217924,
},
["任務完成！"] = {
1217931,
1217935,
1217944,
1217945,
1217946,
1217947,
1217955,
1219246,
1219249,
1219252,
1219256,
1219258,
1219262,
},
["Puntable Toy Area Trigger Aura [DNT]"] = {
1217934,
},
["釋放惡魔"] = {
1217937,
},
["生命駐足"] = {
1217941,
},
["Lean [DNT]"] = {
1217957,
},
["上膛的手槍"] = {
1217960,
1217963,
1217983,
},
["Look Here Visual [DNT]"] = {
1217967,
},
["Slime Pool [DNT]"] = {
1217976,
},
["路怒症！"] = {
1217985,
},
["[DNT] Conditional CTR Aura"] = {
1217986,
},
["全靠運氣！"] = {
1217990,
1218114,
1218115,
1218163,
1218553,
1218601,
1219012,
1226058,
},
["12.1 Drew Test"] = {
1217997,
},
["Goblin - Wearing Chef Hat [DNT]"] = {
1218000,
},
["異端偵測器"] = {
1218005,
},
["[DNT] Void Cosmetic"] = {
1218006,
},
["可重複事件 - 殘虐雙煞 - 聚光燈，大"] = {
1218011,
},
["[DNT] Summon Passenger - Maintain"] = {
1218015,
},
["Food Fight - Hamburger [DNT]"] = {
1218016,
},
["Food Fight - Fish [DNT]"] = {
1218020,
},
["Food Fight - Hotdog [DNT]"] = {
1218022,
},
["Food Fight - Mutton Leg [DNT]"] = {
1218023,
},
["Food Fight - Crab [DNT]"] = {
1218025,
},
["Food Fight - Mallet [DNT]"] = {
1218026,
},
["Food Fight - Orange Can [DNT]"] = {
1218027,
},
["Food Fight - Pink Can [DNT]"] = {
1218028,
},
["Ping Golem - Cancel Crates [DNT]"] = {
1218032,
},
["付錢呼吸裝置"] = {
1218034,
1218037,
1230773,
1230775,
},
["Throw 11XP_Special_JunkYard_Bomb01 [DNT]"] = {
1218035,
},
["隨身手榴彈"] = {
1218039,
},
["KC: Flight Target [DNT]"] = {
1218040,
},
["原初風暴"] = {
1218047,
1218090,
1218125,
},
["暴徒小隊之力"] = {
1218049,
},
["Gold [DNT]"] = {
1218058,
1218059,
},
["染病幼蟲爆裂"] = {
1218063,
},
["子彈"] = {
1218076,
1218077,
},
["折射模組"] = {
1218084,
},
["風暴來襲"] = {
1218088,
},
["KC: Supplies Destroyed [DNT]"] = {
1218095,
},
["群眾的不滿"] = {
1218102,
1219484,
},
["(DNT) Knockback Self - Short"] = {
1218107,
},
["(DNT) Knockback Self - Medium"] = {
1218108,
},
["(DNT) Knockback Self - Long"] = {
1218109,
1245348,
},
["原初火焰"] = {
1218113,
},
["原初冰霜"] = {
1218116,
},
["原初閃電"] = {
1218118,
},
["KC: Portal Controller [DNT]"] = {
1218126,
},
["垃圾鋸"] = {
1218127,
1218140,
},
["爆炸粉末"] = {
1218150,
1218151,
},
["起火殘骸"] = {
1219470,
},
["「垃圾」收集"] = {
1218173,
},
["發薪日"] = {
1218175,
},
["[DNT] Cannister Cosmetics"] = {
1218188,
},
["增量帳號資料"] = {
1218192,
},
["增量角色資料"] = {
1218193,
},
["[DNT] Debug - Intermission Sequence"] = {
1218196,
1236808,
},
["[DNT] Cannister Channel"] = {
1218197,
},
["[DNT] Meet Kendo"] = {
1218200,
},
["[DNT] Meet Atom"] = {
1218201,
1218244,
},
["金屬咬碎"] = {
1218202,
},
["召喚被束縛的虛無恐獸"] = {
1218206,
},
["[DNT] Summon Random Void Pet"] = {
1218207,
},
["召喚被束縛的虛無潛獵者"] = {
1218208,
},
["尺寸提高1"] = {
1218213,
},
["尺寸提高2"] = {
1218214,
},
["尺寸提高3"] = {
1218215,
},
["罐子引導"] = {
1218222,
},
["磁性暴怒"] = {
1218224,
1218227,
1218231,
},
["AICast [DNT]"] = {
1218228,
},
["奧核破裂"] = {
1218230,
1226607,
1226608,
},
["Punt [DNT]"] = {
1218237,
},
["Cage Opened Ping [DNT]"] = {
1218245,
},
["Floating Skeleton [DNT]"] = {
1218247,
},
["混亂瓦特"] = {
1218250,
},
["噁心噴嚏"] = {
1218252,
1218261,
1218263,
1218265,
},
["巨力拳擊"] = {
1218258,
},
["Immune Toy [DNT]"] = {
1218262,
},
["微弱拳擊"] = {
1218273,
},
["Cancel All [DNT]"] = {
1218274,
},
["[DNT] Debug - Intermission Berserk Sequence"] = {
1218284,
},
["[DNT] End Combat Section - Ping"] = {
1218286,
},
["[DNT] Kill Count Stacks"] = {
1218287,
},
["[DNT] Intermission Player Cosmetics"] = {
1218288,
},
["[DNT] Place Aura on Demon Creator"] = {
1218289,
},
["魔化地面"] = {
1218290,
1224000,
1231192,
},
["[DNT] Search Credit"] = {
1218292,
},
["感覺不太舒服"] = {
1218294,
1218298,
},
["原型自動廣告裝置"] = {
1218304,
},
["[DNT] Incense Cosmetic"] = {
1218312,
},
["Create Bugbrain [DNT]"] = {
1218320,
},
["Gazlowe Places the Bombs"] = {
1218324,
},
["Remove Bombs"] = {
1218328,
},
["雷霆暴走"] = {
1218335,
1218337,
},
["[DNT] Splatball Explosion"] = {
1218339,
1218340,
},
["升級血術"] = {
1218344,
},
["RTC [DNT]"] = {
1218346,
},
["Andy Test Checklist Player Choice"] = {
1218359,
},
["Cleanup After Cutscene ERD [DNT]"] = {
1218362,
},
["時間閃爍"] = {
1218368,
},
["[DNT] Time Flicker"] = {
1218369,
},
["監視器"] = {
1218374,
},
["神秘迅敏"] = {
1296483,
},
["選擇武器"] = {
1218391,
},
["暗融火箭筒"] = {
1218392,
1218398,
},
["暗融電擊棒"] = {
1218393,
1218399,
},
["暗融鞭炮"] = {
1218394,
1218400,
},
["暗融能量槍"] = {
1218395,
1218401,
},
["暗融割頸者"] = {
1218396,
1218402,
},
["Call Xal'atath"] = {
1218404,
1218474,
1218480,
},
["獵物標記"] = {
1263168,
},
["儀式防護"] = {
1218407,
1259928,
},
["可重複事件 - 殘虐雙煞 - 分數 - 擊殺分數，加成（對戰後）"] = {
1218408,
},
["[DNT] Xal'atath - Skiff"] = {
1218410,
1218475,
1218481,
},
["私人釣魚駁船"] = {
1218424,
1218425,
},
["絢麗煙火"] = {
1218421,
},
["Faerin  Name Change [DNT]"] = {
1218430,
},
["Joseph Name Change [DNT]"] = {
1218434,
},
["盒中店面"] = {
1218436,
},
["咀嚼廢料"] = {
1218438,
},
["D.I.S.C.O."] = {
1218440,
1218446,
},
["垃圾堆箭雨"] = {
1218461,
1218462,
},
["服務生"] = {
1218465,
},
["表演藝人"] = {
1218467,
},
["保鑣"] = {
1218468,
1219499,
1254486,
},
["水壩深處"] = {
1218472,
1218473,
},
["Geya'rah Name Change [DNT]"] = {
1218486,
},
["散落炸彈罐"] = {
1218492,
1220445,
1220446,
},
["未充能的超能炸彈"] = {
1218991,
},
["[Do not use]Arcane Beam"] = {
1218510,
1218512,
1218544,
1218568,
1218588,
1218590,
1223618,
1224278,
1224280,
1224283,
1224284,
1224286,
1224288,
1224290,
1225034,
1225086,
1226393,
1228442,
1237198,
},
["[DNT] Object Interact Spell - Content 016 - Ballista"] = {
1218517,
},
["超能充能"] = {
1218519,
},
["[DNT] Flute!"] = {
1218520,
},
["可取得每日神秘加成"] = {
1218521,
},
["[DNT] Ineligible for First Kill of the Day Bonus [Tracker]"] = {
1218523,
},
["[DNT] Black Hole Implosion"] = {
1218524,
1218690,
1219320,
},
["沉重的變數節杖"] = {
1218526,
1218529,
1219455,
},
["收集黏液"] = {
1218530,
},
["[DNT] Ballista Fire"] = {
1218535,
},
["分數屬性，加成"] = {
1218536,
},
["堆疊的卡牌"] = {
1218537,
1219158,
},
["人牆"] = {
1218539,
},
["區域召喚"] = {
1218541,
},
["無法取得每日神秘加成"] = {
1218542,
},
["Channel: Shadow Void Hands while Kneeling [DNT]"] = {
1218549,
},
["爆發區"] = {
1218552,
1218557,
1219466,
1246113,
},
["餐碗"] = {
1218559,
1218571,
1218572,
1218580,
1218611,
1218628,
1218629,
1218630,
1218634,
1218637,
},
["[DNT] Object Interact Spell - Content 016 - Ballista - Load"] = {
1218560,
},
["蘇芮基弩砲衝擊"] = {
1218561,
},
["被套住的死靈魟魚"] = {
1218562,
1218578,
},
["Conversation Aura: Talk/Point/Roar [DNT]"] = {
1218564,
},
["掉下沉重的變數節杖"] = {
1218565,
1218570,
1218573,
1218608,
1218615,
1219344,
1219345,
},
["[DNT] Skitterling Aura - Has Missile"] = {
1218579,
},
["Lasso: Area Trigger Dummy"] = {
1218581,
},
["[Do not use]Shadow Corruption"] = {
1218584,
1227278,
1238444,
},
["能量切割者"] = {
1218586,
1218593,
1218669,
1246104,
1247381,
},
["Kareshi Kutter Cosmetic Spell"] = {
1218591,
},
["[DNT] Charge to Ballista"] = {
1218594,
},
["[DNT] Load Ballista"] = {
1218597,
},
["原型能量線圈"] = {
1218600,
1218704,
1219081,
1221324,
},
["死亡的寒冷擁抱"] = {
1218603,
},
["沉重變數節杖"] = {
1218607,
},
["逐出"] = {
1218610,
},
["靈魂顫抖"] = {
1218614,
},
["暗影高射砲"] = {
1218621,
1218633,
},
["舞台"] = {
1218622,
},
["位移矩陣"] = {
1227910,
},
["靈魂磨耗"] = {
1218627,
},
["[DNT] Xal'atath - Barrier"] = {
1218641,
},
["Chest Picker [DNT]"] = {
1218642,
1218670,
1218671,
1218672,
1218673,
1218674,
1218675,
},
["爆炸腎上腺素"] = {
1218713,
},
["套裝：搜刮來的卡拉贊鎖鍊"] = {
1218734,
},
["套裝：大德魯伊的夢魘樹皮之縛"] = {
1218925,
},
["[DNT] Pick Up Missile"] = {
1219001,
},
["施加顯示光環"] = {
1219015,
},
["斷頸者G-99乘客"] = {
1219017,
},
["[DNT]Boss check stack of aura"] = {
1219023,
},
["[Do not use][DNT]Summon"] = {
1219025,
1219027,
1219028,
1219048,
1219051,
},
["秘法過濾器移動控制器"] = {
1219032,
1219033,
},
["Warlock Affliction 11.1 Class Set 4pc"] = {
1219036,
},
["[Do not use]Soul Energy"] = {
1219049,
},
["收集抽取物"] = {
1219050,
},
["[DNT] Prelaunch 02 Rift Event"] = {
1219064,
},
["[DNT] Prelaunch Skybox Changer"] = {
1219065,
},
["[DNT] Mouthpiece Visual State"] = {
1219067,
},
["召喚瑪義‧庫"] = {
1219070,
1228043,
},
["深淵止境"] = {
1234562,
1234563,
1234811,
1234845,
},
["切割者召喚"] = {
1219084,
},
["[Do not use]Follow my command"] = {
1219091,
},
["植物爆炸"] = {
1219092,
},
["投擲垃圾桶"] = {
1219094,
1219096,
1219097,
1219116,
},
["暗融醫療機"] = {
1219104,
1220539,
1220592,
1220641,
},
["先制動作"] = {
1219122,
},
["看門蟲"] = {
1219126,
},
["Ping Striders (DNT)"] = {
1219154,
},
["Bug"] = {
1219157,
},
["剔骨削切"] = {
1219163,
},
["召喚虛無殘渣"] = {
1219167,
},
["<DNT> area trigger summon maintain"] = {
1219177,
},
["都過來"] = {
1219180,
1219181,
},
["[DNT] Ping Unit"] = {
1219186,
},
["米古重擊"] = {
1219197,
},
["送餐！"] = {
1219198,
},
["看看牠多可愛！"] = {
1219202,
1219203,
},
["狂戰士咆哮"] = {
1219209,
1227751,
},
["認養看門蟲！"] = {
1219213,
1219214,
},
["捐獻！"] = {
1219215,
},
["捐獻給綠洲！"] = {
1219216,
},
["來到綠洲"] = {
1219218,
},
["來到綠洲！"] = {
1219219,
},
["風險搗蛋時間線場景"] = {
1219220,
},
["搬運招牌"] = {
1219240,
},
["米古封鎖器"] = {
1219251,
},
["滅殺秘法火砲"] = {
1219439,
1233999,
1252407,
},
["摧毀增幅器"] = {
1219271,
},
["Amp Destroyed"] = {
1219272,
},
["Breaking Control"] = {
1219273,
},
["[DNT] Vehicle Explodes"] = {
1219276,
1219277,
},
["實驗板金"] = {
1219283,
1225927,
1225928,
},
["呼叫手下"] = {
1219284,
},
["DEBUG Attack Speed"] = {
1219285,
},
["CoT Stratholme Skip [DNT]"] = {
1219292,
},
["垃圾專員的最後手段"] = {
1219301,
1219314,
},
["搬運燃料桶"] = {
1219297,
},
["雙倍支付契約"] = {
1219298,
},
["垃圾浩劫"] = {
1219299,
},
["烈焰降生"] = {
1219307,
},
["Summon Shadowguard Assassin"] = {
1219310,
1219371,
1219372,
},
["嗯，玉米脆餅…"] = {
1219312,
},
["[DNT] Swarm Summon"] = {
1219315,
},
["事件：生成阿薩斯"] = {
1219316,
},
["[DNT] Swarm Summon - Periodic Aura"] = {
1219317,
},
["命運反轉"] = {
1219323,
},
["Quest Push: Ascent of the Lich King [DNT]"] = {
1219324,
},
["Pompous Mage Add Name Override [DNT]"] = {
1219327,
},
["召喚虛無群體"] = {
1219328,
},
["陣營ID：聯盟"] = {
1219330,
},
["Swimming [DNT]"] = {
1219332,
},
["奸商偽裝"] = {
1219339,
},
["[DNT] Sylvanas Shoots Bow - Missile"] = {
1219341,
},
["標記刺客"] = {
1219349,
},
["強效法力殘渣"] = {
1223313,
},
["廢料火箭"] = {
1219384,
1219385,
},
["魚之雪恨"] = {
1219391,
1219398,
},
["魚拍動"] = {
1219395,
},
["垂涎的軟泥怪"] = {
1219405,
},
["獸王的羈絆"] = {
1219416,
1219417,
},
["Holding Kaja Pack [DNT]"] = {
1219431,
},
["凸顯證據"] = {
1219435,
},
["顯現矩陣"] = {
1219449,
},
["給我滾開！"] = {
1219452,
1220604,
},
["Holding Potion [DNT]"] = {
1219453,
},
["[DNT] Dismount Jump Charge"] = {
1219456,
},
["主廚精選"] = {
1219458,
},
["KCtP: Arrive at Arathi [DNT]"] = {
1219460,
},
["Cosmetic - Sleep Zzz (Breath)"] = {
1219463,
},
["可重複事件 - 殘虐雙煞 - 飛艇標誌"] = {
1219464,
},
["附魔派對面具"] = {
1219468,
},
["Holding Bomb Up [DNT]"] = {
1219469,
},
["Goblin Hold KajaCola [DNT]"] = {
1219473,
1224479,
1224542,
},
["裂隙之爪"] = {
1219535,
},
["[DNT]Disapproval of the Crowd"] = {
1219489,
1219490,
},
["飲用軟泥"] = {
1219497,
},
["VFX"] = {
1259912,
1264103,
},
["Weapons Visual [DNT]"] = {
1219498,
},
["取消遊覽對話"] = {
1219502,
},
["陰影之形"] = {
1219514,
},
["Revolution Waiver [DNT]"] = {
1219525,
},
["感到欽佩"] = {
1219527,
},
["[DNT]Chromatic Dragon Sleep Aura"] = {
1219530,
},
["滅絕齊射"] = {
1219531,
1219605,
1219607,
1229387,
1229761,
1229762,
1249211,
},
["綁縛標槍"] = {
1219536,
1220691,
1234857,
1234860,
1236126,
1236130,
},
["扭曲打擊"] = {
1220384,
1220386,
1220427,
1220468,
1227137,
1227142,
1227144,
1227900,
1227918,
1228501,
1242085,
},
["逆轉施法：挑戰"] = {
1219546,
},
["[DNT] Challenge"] = {
1219547,
},
["Repeatable Event - Dastardly Duos - Spotlight - Bunny"] = {
1219556,
},
["[DNT] Achievement Disqualified"] = {
1219559,
},
["Act 1 - Q05 - Stay Awhile RP Chat Bubble [DNT]"] = {
1219560,
},
["[DNT] Void Dissolve Out 3 sec"] = {
1219562,
},
["[DNT] Void Power Tracker"] = {
1219564,
},
["[DNT] Void Power - Summon Missile"] = {
1219565,
},
["[DNT] Void Power - On Death, Cast Summon X(Points) Times"] = {
1219582,
},
["[DNT] Void Power - Target Creature Dest"] = {
1219583,
},
["<DNT> Package"] = {
1219589,
},
["墨縛寶典軌跡"] = {
1219592,
},
["[DNT] Void Power Credit"] = {
1219593,
},
["[DNT] Void Power Visual"] = {
1219594,
},
["<DNT> Delay"] = {
1219595,
1219621,
1219622,
1219624,
1219695,
1220726,
1226751,
},
["[DNT] Void Power - Summon Void Orb"] = {
1219596,
},
["深淵反擊"] = {
1219598,
1219599,
},
["被維娜里變大"] = {
1219606,
1219610,
1219615,
1219625,
},
["緊急逃生按鈕"] = {
1219608,
},
["鉤子拉扯"] = {
1219612,
1251320,
},
["11.2.9 - Housing Endeavors - Gather Dragon Isles - (JKM)"] = {
1219619,
},
["法術書夥伴"] = {
1219629,
1303857,
},
["[DNT] Summon Broodlings"] = {
1219635,
},
["[DNT] Send Event: Q04a+b Accepted"] = {
1219644,
},
["反擊目標"] = {
1219645,
1219649,
},
["[DNT] Cosmetic - Chair Missile"] = {
1219651,
},
["[DNT] Cosmetic - Lightning Strike"] = {
1219654,
},
["Abandon Accept - Flying Segment"] = {
1219659,
},
["[DNT] NI Underway"] = {
1219660,
},
["營地傳送門"] = {
1219666,
},
["[DNT] AICast - Stabilizing"] = {
1219668,
},
["偏離賽道"] = {
1219672,
},
["Summon Lash'ir [DNT]"] = {
1219677,
},
["Maintain Summon: Lash'ir [DNT]"] = {
1219681,
},
["[DNT] Delayed Zone Aura Updater"] = {
1219683,
},
["獲得鑰石傳奇"] = {
1219688,
},
["Fail - Visual [DNT]"] = {
1219689,
},
["Fail - Message [DNT]"] = {
1219691,
},
["<DNT> Start Task"] = {
1219694,
},
["[DNT] NI - Desolace"] = {
1219697,
},
["深受影響"] = {
1219699,
},
["Port to Camp (visual on porter)"] = {
1219702,
},
["開始阿薩斯"] = {
1219709,
1285801,
},
["Repeatable Event - Dastardly Duos - Port to Camp (prompt)"] = {
1219714,
},
["正面衝擊"] = {
1219717,
},
["蒼藍迅敏"] = {
1219723,
},
["追尋…"] = {
1219725,
},
["奧商管理者"] = {
1219730,
1219735,
},
["Act 2 - Q03 - Devouring Seeker - Searching for Enemies 01 [DNT]"] = {
1219734,
},
["Trigger KC after delay [DNT]"] = {
1219738,
},
["[DNT] Cancel Play Scene due to mountup"] = {
1219739,
},
["虛無之落"] = {
1219746,
},
["[DNT] Scattered Rubbish"] = {
1219750,
1219765,
},
["Tim's Test Aoe Spell"] = {
1220373,
},
["擾亂中"] = {
1220376,
1220377,
},
["[DNT] Warrant Flyer"] = {
1220378,
1220383,
1220387,
1221185,
1222132,
},
["結晶反擊"] = {
1220379,
1227542,
},
["[DNT] Energy"] = {
1220385,
1228866,
1230196,
1305046,
},
["混沌顯露"] = {
1220389,
},
["熱可拉茶"] = {
1220391,
},
["粉碎反擊"] = {
1220395,
1227376,
1239848,
},
["[DNT] Piloting Scouting Creature - Maintain"] = {
1220402,
1231304,
},
["[DNT] Piloting Scouting Creature - Summon"] = {
1220403,
1231306,
},
["[DNT] Override Name: Brave Revolutionary"] = {
1220404,
},
["[DNT] Override Name: Darkfuse Riotsquasher"] = {
1220405,
},
["監控"] = {
1220409,
1237368,
1245208,
1249168,
1261696,
1267035,
1289420,
1293346,
1293450,
1296364,
1296365,
},
["[DNT] Piloting Scouting Creature - Flight Aura"] = {
1220412,
},
["渦輪增壓"] = {
1220413,
1220871,
},
["Cosmetic - Frozen Anim Book Read, top only"] = {
1220414,
},
["渦輪作動"] = {
1220415,
},
["[DNT] Return to Locus Point"] = {
1220417,
},
["Ethereal Anim Replacement [DNT]"] = {
1220440,
},
["Repeatable Event - Dastardly Duos - Gravestone"] = {
1220444,
},
["[DNT] Bag Counter - Purple"] = {
1220450,
},
["[DNT] Bag Counter - Green"] = {
1220455,
},
["[DNT] Bag Counter - Blue"] = {
1220458,
},
["虛無隕石"] = {
1220484,
},
["超載襲擊"] = {
1220482,
},
["程序：淨化"] = {
1220487,
1220489,
1220512,
1220553,
1220554,
1220555,
1220589,
1220610,
1220618,
1220981,
1220982,
1224074,
1224205,
1224282,
1224296,
1228077,
},
["希商集團盜掠者"] = {
1220493,
},
["爆發建築"] = {
1220494,
1220500,
},
["取消鐵爐堡泡泡"] = {
1220495,
},
["取消奧格瑪泡泡"] = {
1220504,
},
["尖嘯殘暴"] = {
1220506,
},
["深淵猛擲！"] = {
1220508,
1220644,
},
["Spellbook Death Replacement (DNT)"] = {
1220509,
},
["[DNT] Quest - Delay Aura"] = {
1220522,
},
["更多黑血時間線場景"] = {
1220527,
},
["[DNT] Z2 Quest Accept"] = {
1220528,
},
["[DNT] Timer - Pause Aura"] = {
1220530,
},
["一個太多"] = {
1220531,
1220590,
},
["不穩定的集束炸彈"] = {
1220541,
1220544,
1220549,
1228266,
},
["[DNT] RDDelve: Teleport"] = {
1220547,
},
["[DNT] RDDelve: Fade to Black"] = {
1220548,
},
["[DNT] Apply Stacking Buff - Monsters Only"] = {
1220569,
},
["以鬥爭吞食"] = {
1220570,
1220572,
},
["[DNT] Apply Void Power Tracking Buff - Players Only"] = {
1220571,
},
["[DNT] Void Power Applicator"] = {
1220573,
1266007,
},
["挑戰托倫提亞"] = {
1220583,
},
["前往燃燒平原"] = {
1220587,
},
["[DNT] Debug - Empty Amp Power"] = {
1220593,
},
["Cancel Activation Auras [DNT]"] = {
1220597,
},
["Act 2 - Q07 - Portation Tag Area Trigger [DNT]"] = {
1220607,
},
["消耗符印"] = {
1220609,
1220766,
},
["青銅之力"] = {
1220615,
},
["領取藥水"] = {
1220616,
},
["[DNT] Torentia Key Cosmetic"] = {
1220619,
},
["隱形之瓶"] = {
1234058,
},
["消耗托倫提亞的符印"] = {
1220622,
},
["11.1 Raid - Undermine - Boss - Arena - Mechasaur - Sound Crusher"] = {
1220628,
},
["[DNT] Create Shirt"] = {
1221538,
},
["Kill Credit Timer 03 [DNT]"] = {
1220631,
},
["M.A.G.N.O. Spawn [DNT]"] = {
1220633,
},
["Channel: Cosmic Void Beam to Target Control Metal [DNT]"] = {
1220634,
},
["身分掃描"] = {
1220636,
1220709,
1223908,
},
["身分複製"] = {
1220639,
},
["虛無磨耗"] = {
1220640,
},
["強韌鑰石"] = {
1220643,
},
["被標記為[回收]"] = {
1220648,
},
["恐怖時間之沙"] = {
1220660,
1220661,
1220690,
1232931,
},
["腐化忠誠"] = {
1220663,
},
["超載猛擊"] = {
1220664,
1220665,
},
["[DNT] Cosmetic Weapon Enchant"] = {
1220676,
},
["領取訂餐"] = {
1220681,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 01"] = {
1220682,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 02"] = {
1220688,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 03"] = {
1220689,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 01"] = {
1220692,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 02"] = {
1220695,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 03"] = {
1220696,
},
["[DNT] Eject Tarbonara"] = {
1220698,
},
["[DNT] Eject Landro"] = {
1220699,
},
["[DNT] Eject End Ping"] = {
1220705,
},
["[DNT] Cosmetic Broker Nervous"] = {
1220710,
},
["[DNT] Undermine: Play IGC"] = {
1220713,
},
["[DNT] Teleport High Roller Suite"] = {
1220718,
},
["Act 2 - Q08 - Cancel Quest Auras by Label [DNT]"] = {
1220728,
},
["Scene Delay [DNT]"] = {
1220730,
1229054,
},
["[DNT] Devouring Host - Control Metalled"] = {
1220734,
1233171,
1233202,
1252514,
1278076,
1279587,
},
["[DNT] Singed"] = {
1220737,
},
["過載屏障"] = {
1220739,
},
["回收者"] = {
1220752,
1221313,
},
["裝備熊"] = {
1220753,
},
["托克紀念品"] = {
1220760,
},
["[DNT] Cool Move"] = {
1220762,
1232022,
},
["弗雷倫多紀念品"] = {
1220767,
},
["加茲魯維的角色扮演對話泡泡MBB"] = {
1220771,
},
["[DNT] Terminas Scry"] = {
1220774,
},
["Resisting Vesheen's Power - Send Event for Assist Arator Boss Whisper [DNT]"] = {
1220775,
},
["[DNT] Terminas Trap - Jump"] = {
1220778,
},
["[DNT] Woozy"] = {
1220782,
},
["[DNT] Terminas Trap - Teleport + Credit"] = {
1220783,
},
["<DNT> Valid for Rewards"] = {
1220785,
},
["社會期待的小費箱"] = {
1220786,
},
["豐厚小費箱"] = {
1220787,
},
["慷慨小費箱"] = {
1220789,
},
["Act 2 - Q08 - Resisting Vesheen's Power - Player Version 02 - Apply to Arator [DNT]"] = {
1220793,
},
["<DNT> Delay Procedural"] = {
1220794,
},
["<DNT> Delay T3"] = {
1220795,
},
["<DNT> Delay T4"] = {
1220796,
},
["<DNT> Delay T5"] = {
1220797,
},
["<DNT> Delay T6"] = {
1220798,
},
["<DNT> Delay T7"] = {
1220799,
},
["<DNT> Delay T8"] = {
1220800,
},
["<DNT> Delay T9/16"] = {
1220801,
},
["<DNT> Delay T10"] = {
1220802,
},
["<DNT> Delay T11"] = {
1220803,
},
["<DNT> Delay T12"] = {
1220804,
},
["<DNT> Delay T13"] = {
1220805,
},
["<DNT> Delay T14"] = {
1220806,
},
["[DNT] Toolbox Thrown"] = {
1220807,
1220831,
},
["<DNT> Delay T17"] = {
1220808,
},
["<DNT> Delay T18"] = {
1220809,
},
["<DNT> Delay T19"] = {
1220810,
},
["<DNT> Delay T20"] = {
1220811,
},
["<DNT> Delay T22"] = {
1220812,
},
["<DNT> Delay T23"] = {
1220813,
},
["<DNT> Delay T24"] = {
1220814,
},
["<DNT> Delay T25"] = {
1220816,
},
["<DNT> Delay T26"] = {
1220817,
},
["<DNT> Delay T27"] = {
1220818,
},
["<DNT> Delay T28"] = {
1220819,
},
["<DNT> Delay T30"] = {
1220820,
},
["<DNT> Delay T32"] = {
1220821,
},
["<DNT> Delay T33"] = {
1220822,
},
["<DNT> Delay T34"] = {
1220823,
},
["<DNT> Delay T36"] = {
1220824,
},
["<DNT> Delay T37"] = {
1220825,
},
["<DNT> Delay T38"] = {
1220826,
},
["<DNT> Delay T39"] = {
1220827,
},
["<DNT> Delay T40"] = {
1220828,
},
["染為紫色"] = {
1220849,
},
["染為綠色"] = {
1220851,
},
["Act 2 - Q08 - Cancel Resisting Vesheen's Power - Player Version 02 - Apply to Arator [DNT]"] = {
1220852,
},
["飢餓的垃圾蜱蟲"] = {
1220857,
},
["清除玩家外觀"] = {
1220860,
},
["[DNT] Teleport Aquarium"] = {
1220861,
},
["葛麗菈的角色扮演對話泡泡VAU"] = {
1220863,
},
["[DNT] Arena Force Reaction - Unfriendly"] = {
1220865,
},
["C.H.E.T.T."] = {
1220870,
1221183,
},
["[DNT] Player in Arena"] = {
1220875,
},
["[DNT] High Stacks"] = {
1220878,
},
["[DNT] Med Stacks"] = {
1220879,
},
["[DNT] Low Stacks"] = {
1220880,
},
["[DNT] Incorporeal"] = {
1299285,
},
["跳躍斬擊"] = {
1220889,
},
["強化裝甲"] = {
1220894,
},
["Act 2 - Q09 - Stay Awhile RP Chat Bubble [DNT]"] = {
1220898,
},
["[DNT] Attack Barge"] = {
1220975,
},
["[DNT] Attack Barge - Periodic"] = {
1220995,
},
["[DNT] Holiday Hat"] = {
1221003,
1221004,
1221009,
},
["RP Chat Bubble on Soul-Scribe [DNT]"] = {
1221005,
},
["震顫裂片"] = {
1221008,
1221014,
},
["Soul-Scribe Stay Awhile Heard [DNT]"] = {
1221011,
},
["引導：秘法光束至目標"] = {
1221015,
1252706,
1270441,
},
["引導：以秘法捕捉暗影"] = {
1221018,
1239085,
},
["引導：將秘法注入區域"] = {
1221023,
},
["被捕獲的以太族牢獄"] = {
1221024,
},
["Act 2 - Q10 - Maw Gateway used 04 - Clone Arator in the Maw [DNT]"] = {
1221025,
},
["Don't Follow Me (DNT)"] = {
1221038,
},
["Despawn Self [DNT]"] = {
1221043,
},
["Clear Quest [DNT]"] = {
1221045,
1221046,
1221047,
1221048,
1221406,
1244513,
},
["Act 2 - Q10 - Maw Gateway used 03 - Detect PC Movement Aura [DNT]"] = {
1221049,
},
["[DNT] Legion Remix Off"] = {
1221053,
},
["[DNT] Rest - Boar"] = {
1221054,
},
["[DNT] Attack Barge - Impact"] = {
1221055,
},
["半打卡迦可樂短缺"] = {
1221059,
},
["Act 2 - Q08 - Arator - Spawn E - Ready2H State w/Observer Condition [DNT]"] = {
1221062,
},
["11.2 K'aresh - Campaign - Ch3 - Q6b - Wastelander Camp - Energy Pylon - VFX (MDE)"] = {
1221064,
},
["11.1.5 Repeatable Events - Dastardly Duos - Send Mailer"] = {
1221066,
},
["Zap Visual"] = {
1221067,
},
["Act 2 - Q10 - Maw Gateway 01 - AICast [DNT]"] = {
1221068,
},
["Act 2 - Q10 - Maw Gateway 03 - Dummy After Teleport Visual [DNT]"] = {
1221070,
},
["<DNT> Cancel Crate Carrying"] = {
1221072,
},
["閒聊確認對話"] = {
1221077,
},
["極限運輸系統"] = {
1221078,
1221102,
1221138,
},
["Lintel Sprocket Cosmetic"] = {
1221108,
},
["[DNT] Rolling Rubbish"] = {
1221109,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food 99 (spell)"] = {
1221111,
},
["Lintel扣鏈解除坐騎"] = {
1221112,
},
["牛肉漢堡"] = {
1221113,
},
["「挑戰性」蝦味魚"] = {
1221114,
},
["11.1.5 Repeatable Event - Dastardly Duos - Eat Food 3 (Hot Dog)"] = {
1221115,
},
["澎湃的肉塊"] = {
1221116,
},
["粉絲送的蛋糕"] = {
1221117,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food 98 (spell)"] = {
1221125,
},
["[DNT]Machine go Melee"] = {
1221127,
},
["[DNT]time to spawn melee"] = {
1221128,
},
["[DNT]time to spawn range"] = {
1221129,
},
["[DNT] Food Destroyed Credit"] = {
1221140,
},
["[DNT] Captive Freed"] = {
1221148,
},
["拿取馬蹄鐵"] = {
1221153,
1221157,
1221158,
1221159,
},
["迴旋之沙"] = {
1221161,
1221164,
1221165,
},
["Lintel扣鏈呼叫"] = {
1221175,
},
["詛咒馬蹄鐵"] = {
1221176,
},
["[DNT] Dummy: Ping Spell"] = {
1221177,
},
["[DNT] Sewers: Threat Drop"] = {
1221178,
},
["[DNT] Sewers: Blocker Aura"] = {
1221182,
},
["賽季地城"] = {
1221188,
},
["可重複事件 - 殘虐雙煞 - 分數 - 對戰期間"] = {
1221189,
},
["RP Chat Bubble on Arator [DNT]"] = {
1221193,
1261227,
},
["[DNT] Rapid Fire"] = {
1221197,
1221198,
},
["[DNT] Win"] = {
1221201,
1253290,
},
["佐姬塔安全裝備"] = {
1221271,
1221273,
},
["[DNT] Get Ready"] = {
1221203,
1221204,
},
["至暗之夜調幅光環"] = {
1221208,
},
["Arena Approach RP - Gorilla [DNT]"] = {
1221209,
},
["Arena Approach RP - Mecha [DNT]"] = {
1221210,
},
["Arena Approach Visual - Sky Darken [DNT]"] = {
1221211,
},
["[DNT] Show Temp Houses Housing"] = {
1221218,
},
["啟動探究者先生"] = {
1221220,
},
["你這怪物…"] = {
1221232,
},
["織絲者"] = {
1221233,
1238123,
1259730,
},
["輔臣"] = {
1221235,
1238126,
1259735,
},
["幽坑城世界任務"] = {
1221239,
},
["鑄造盾牌"] = {
1221243,
},
["Add Phase Capacitor (DNT)"] = {
1221249,
},
["Add Arcane Filter (DNT)"] = {
1221252,
},
["Add Quad-lateral Bypss System (DNT)"] = {
1221253,
},
["Add Screws (DNT)"] = {
1221254,
},
["[DNT] Ethereal Barrel"] = {
1221257,
},
["Trigger Remove Phase (DNT)"] = {
1221263,
},
["幽坑城探險者"] = {
1221265,
},
["臭"] = {
1221268,
},
["摘下佐姬塔果"] = {
1221279,
},
["可重複事件 - 殘虐雙煞 - 分數 - 對戰後、加成"] = {
1221280,
},
["Trigger Remove Filter  (DNT)"] = {
1221303,
},
["Trigger Remove Bypass  (DNT)"] = {
1221304,
},
["Trigger Remove Screw (DNT)"] = {
1221305,
},
["Trigger Arcane Filter Visual (DNT)"] = {
1221306,
},
["Trigger Bypass Visual (DNT)"] = {
1221307,
},
["浮空腳鍊"] = {
1221308,
},
["Flying High [DNT]"] = {
1221310,
},
["Trigger Screw Visual (DNT)"] = {
1221311,
},
["生物印製體I"] = {
1221350,
1221397,
1221398,
},
["Electric Missile [DNT]"] = {
1221351,
},
["引導：虛無光束至目標"] = {
1221352,
1237344,
1245876,
1253987,
1258135,
},
["最近洗過"] = {
1221374,
},
["加樂宮授權代幣"] = {
1221381,
},
["焚化爐"] = {
1221385,
},
["[DNT] Undermine Countdown Widget"] = {
1221387,
},
["生物印製體II"] = {
1221399,
1221400,
},
["虛無呼喚者的羈絆"] = {
1221401,
1221411,
},
["Cosmetic Cast [DNT]"] = {
1221412,
},
["Smoking [DNT]"] = {
1221419,
},
["[DNT] Summon Warp Stalkers"] = {
1221423,
1221424,
1221425,
},
["[DNT] Ping Barge for Damage"] = {
1221436,
},
["[DNT] Barge Damage Self"] = {
1221438,
},
["[DNT] Spawn H 2 loop"] = {
1221442,
},
["[DNT] Player is Drifting"] = {
1221447,
},
["[DNT] Spawn Unbound Soul"] = {
1221450,
},
["Guard Cleanup [DNT]"] = {
1221457,
1221461,
},
["[DNT] Spawn H loop 1"] = {
1221462,
},
["[DNT] Spawn M loop 2"] = {
1221463,
},
["見到乳酪真高興？"] = {
1221472,
},
["[DNT] Feed Rat"] = {
1221473,
},
["魅影步"] = {
1221474,
1221475,
},
["凱瑞西之湧"] = {
1239229,
1242857,
},
["[DNT] Destroy Documents Visual"] = {
1221481,
1221482,
},
["[DNT] Arcing Energy"] = {
1221485,
1221615,
},
["[DNT] Bronze Orb - Loot"] = {
1221489,
},
["[DNT] Create Vigor Orb"] = {
1221505,
1221506,
},
["[DNT] Create Bronze Orb"] = {
1221508,
1221509,
1235853,
1235854,
},
["魔咒奇譚玩家光環"] = {
1221512,
},
["[DNT] Drop Loot"] = {
1221513,
1235849,
},
["變性液體"] = {
1221521,
},
["[DNT] Q04a + b Accepted - Send Event"] = {
1221523,
},
["老鼠模式"] = {
1221524,
},
["Cosmetic Aura [DNT]"] = {
1221525,
},
["失序儀式"] = {
1244414,
1244415,
1291762,
1291763,
},
["[DNT] Voluntary Barge Exit"] = {
1221537,
},
["Scrubbing Floor (w/ brush + bubbles) (Elf)"] = {
1221539,
},
["壞淤泥"] = {
1221543,
},
["Despawn Timer [DNT]"] = {
1221545,
},
["靈魂砲轟"] = {
1221556,
1221558,
1236385,
},
["Black Blood Hold [DNT]"] = {
1221557,
},
["靈魂纏結"] = {
1221563,
1221565,
1236327,
},
["[DNT] Ejection"] = {
1221564,
},
["Ping Grimla [DNT]"] = {
1221568,
1221570,
},
["[DNT] - Dummy"] = {
1221608,
},
["恆龍活力"] = {
1221613,
1250231,
},
["[DNT] Ready for Clone"] = {
1221616,
},
["真菌覺醒"] = {
1221622,
1221758,
1300035,
},
["蘑菇寶寶"] = {
1221639,
},
["上呈證據"] = {
1221643,
1221683,
},
["真菌狂亂"] = {
1221644,
},
["Alleria Shoot [DNT]"] = {
1221663,
},
["[DNT] Spawn FX"] = {
1221673,
},
["獵人之躍"] = {
1221676,
},
["光尖長矛"] = {
1221677,
1221678,
1221692,
},
["遠獵者之躍"] = {
1221679,
1229369,
},
["[DNT] Visual - Projection"] = {
1221681,
},
["Ping Ethereals [DNT]"] = {
1221711,
},
["[DNT] Root"] = {
1221718,
1231835,
1252880,
1256112,
},
["修復塑形裝置"] = {
1221719,
},
["[DNT] Vehicle Ejection Visual"] = {
1221740,
1221741,
1221743,
1221744,
1221752,
},
["激勵士兵"] = {
1221759,
1221761,
1221789,
},
["[DNT] Spawn Visuals - Swarmer"] = {
1221767,
1300030,
},
["可愛到不行"] = {
1221768,
},
["放下木箱"] = {
1221775,
},
["腐臭之拳"] = {
1221781,
1222289,
},
["日祝強弩"] = {
1221809,
1221810,
1221811,
1221812,
1221816,
1259676,
},
["Onboarding Training Spell Applies Invisible Buff (DAS)"] = {
1221814,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - High"] = {
1221822,
1227337,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - High"] = {
1221827,
1227336,
},
["可重複活動 - 殘虐雙煞 - 確認開始倒數計時"] = {
1221842,
},
["可重複活動 - 殘虐雙煞 - 開始倒數計時"] = {
1221846,
},
["拿取鞍具"] = {
1221859,
},
["[DNT] Hitstop Knockback"] = {
1221864,
},
["[DNT] Hitstop"] = {
1221865,
},
["Black Hole [DNT]"] = {
1221876,
},
["拿取背包"] = {
1221879,
},
["破舊的狼騎兵裝備"] = {
1221899,
},
["虛無加速"] = {
1221908,
},
["調查地毯"] = {
1221920,
},
["瑪格吉"] = {
1221941,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - Mid"] = {
1221952,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - Mid"] = {
1221953,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - Low"] = {
1221954,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - Low"] = {
1221955,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Car Alarm"] = {
1221959,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Car Alarm"] = {
1221960,
},
["爆裂菇"] = {
1286106,
},
["孢子彈跳"] = {
1222006,
1222037,
},
["宇宙尖刺"] = {
1222085,
},
["腐潰藤蔓"] = {
1222091,
},
["虛空突進"] = {
1222098,
1222100,
1222105,
1241224,
1241355,
1296901,
1298673,
},
["彩虹龍捲風"] = {
1222126,
1222128,
1222131,
1222133,
1222152,
},
["部落住宅區野生動物沉睡"] = {
1222146,
},
["邏輯"] = {
1222154,
},
["部落住宅區野生動物進食"] = {
1222156,
},
["部落住宅區野生動物工作"] = {
1222157,
},
["測試過場閃光"] = {
1222170,
},
["[DNT] See Sky Rings"] = {
1222174,
},
["[DNT] No Sky Rings"] = {
1222175,
},
["分享免費食物"] = {
1222178,
},
["Check Bind (DNT)"] = {
1222186,
},
["吞噬者之怒"] = {
1224005,
1226269,
1226367,
1226768,
1245575,
1245578,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Distant Horns"] = {
1222252,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Distant Horns"] = {
1222253,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Tire Skid"] = {
1222257,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Tire Skid"] = {
1222258,
},
["零星生長"] = {
1222264,
1222279,
1295050,
},
["[DNT] Visual Hit React"] = {
1222267,
},
["按下喇叭！"] = {
1222275,
1223284,
1223285,
1223287,
1223288,
1223289,
},
["孢子雲"] = {
1222286,
1243167,
1243169,
1263307,
},
["真菌儀式"] = {
1222311,
},
["<DNT> Delay T15"] = {
1222340,
},
["腐爛潰擊"] = {
1222352,
1222368,
},
["翻新過的火箭滑翔裝置"] = {
1222358,
},
["Cancel Stormwind TP (DNT)"] = {
1222359,
},
["Check Mount (DNT)"] = {
1222363,
1248597,
},
["激怒潛伏者"] = {
1222371,
1222519,
},
["休息一下！"] = {
1222380,
1222381,
1222745,
},
["Idle: Ready1H"] = {
1222384,
},
["運送和搬運：時間試煉"] = {
1222388,
},
["運送和搬運：連續工作"] = {
1222389,
},
["帶頭領袖：瑪格吉"] = {
1222408,
1225932,
},
["Success Heal [DNT]"] = {
1222489,
},
["外漏液體"] = {
1222510,
1222514,
},
["噴漆招架"] = {
1222534,
},
["觸鬚拍擊"] = {
1222539,
},
["Cosmetic - Chef Hat (Cockroach) [DNT]"] = {
1222544,
},
["新哥布林燙手山芋"] = {
1222622,
},
["[DNT] Broker Portal Closed"] = {
1222656,
},
["交叉施肥"] = {
1222684,
},
["毒性光環"] = {
1222693,
1247420,
1247423,
},
["嗜殺狂熱"] = {
1222698,
},
["真菌痛擊"] = {
1222718,
1222719,
1222730,
},
["Fight Ring [DNT]"] = {
1222725,
},
["Start Random Private Conversation [DNT]"] = {
1222742,
},
["Score Counter - 1 [DNT]"] = {
1222748,
},
["Score Counter - 2 [DNT]"] = {
1222749,
},
["Score Counter - 3 [DNT]"] = {
1222750,
},
["虛無傾瀉"] = {
1222756,
1222758,
1227247,
},
["[DNT] Time of Day Tracker"] = {
1222781,
},
["[DNT] Cosmetic Immune Aura"] = {
1222797,
},
["[DNT] Day Night Aura"] = {
1222798,
},
["[DNT] Day Night Aura - Day"] = {
1222799,
},
["[DNT] Day Night Aura - Night"] = {
1222801,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Engine Rev"] = {
1222825,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Engine Rev"] = {
1222826,
},
["狂亂揮舞"] = {
1222827,
1222828,
},
["拋棄式漢堡"] = {
1224444,
1224445,
},
["[DNT] Cosmetic Molotov"] = {
1222854,
1222855,
1222859,
1222864,
},
["<DNT> Delay T21"] = {
1222857,
},
["Goblin Hold KajaCola + Sit [DNT]"] = {
1222866,
},
["RP場景0013戰爭坦克已摧毀"] = {
1222869,
},
["RP場景0013戰爭坦克跳躍"] = {
1222881,
},
["Inspect Wrench [DNT]"] = {
1222889,
1225622,
1225625,
},
["<DNT> Arrow to Destination - T29"] = {
1222890,
},
["<DNT> Delay T29"] = {
1222892,
},
["<DNT> Cancel Arrow to Destination - T29"] = {
1222893,
1233055,
},
["Safety Detection (DNT)"] = {
1222898,
},
["Pray [DNT]"] = {
1222900,
},
["Kill Credit: Trash Jumped On (ERW)"] = {
1222902,
},
["Jump on Trash - Proc [DNT]"] = {
1222903,
},
["Jump on Trash - Boss Emote [DNT]"] = {
1222904,
},
["Teleport - Excavation Site 9 - (DNT)"] = {
1222905,
},
["Teleport - Sidestreet Sluice - (DNT)"] = {
1222906,
},
["Blessing [DNT]"] = {
1222908,
},
["虛無之慾"] = {
1222927,
},
["海之獎賞"] = {
1222913,
},
["虛無之慾耗盡"] = {
1222915,
},
["被捕捉的老鼠"] = {
1222916,
1222917,
1222918,
1222919,
1222920,
},
["無法言喻的虛無之慾"] = {
1222921,
},
["勇氣十足的虛無之慾"] = {
1222926,
},
["乙太碎片"] = {
1222947,
},
["[DNT] Go Home"] = {
1222956,
1224953,
},
["設定頭盔01"] = {
1222973,
},
["綠色魚人偽裝"] = {
1222978,
},
["灰色狐狸偽裝"] = {
1222979,
},
["灰色鯊魚偽裝"] = {
1222980,
},
["<DNT> Random Line"] = {
1223003,
},
["瞬殺載具"] = {
1223004,
},
["[DNT] Set Energy & Run Replacement"] = {
1223005,
},
["營地傳送門（從鬥場）"] = {
1223011,
},
["空中俯衝"] = {
1223012,
1223013,
1326525,
1326531,
},
["超載灌能草藥"] = {
1223014,
},
["閒置：準備FL"] = {
1223015,
},
["Generic: Dest Knockback - Heavy"] = {
1223017,
},
["單次充能的震地之躍活塞"] = {
1223018,
},
["邪惡襲擊"] = {
1223027,
1223029,
},
["[DNT] Cancel Conversation!"] = {
1223028,
},
["[DNT] Broker Portal Open"] = {
1223035,
},
["受虛無防護的卡洛克"] = {
1223044,
},
["[DNT] Personal Phase Aura"] = {
1223050,
},
["[DNT] Phase Transition - Pt 03c - Vehicle Jump Charge"] = {
1223051,
},
["[DNT] Arena Phase Transition - Begin"] = {
1223053,
},
["詳細的結構圖"] = {
1223055,
},
["秘法渦輪"] = {
1223056,
1232673,
},
["[DNT] Terminas Void Grab"] = {
1223057,
},
["街頭燈籠"] = {
1223058,
},
["[DNT] Arena Phase Transition - IN - Alleria"] = {
1223059,
},
["爆爾夫球放置器"] = {
1223060,
},
["[DNT] Arena Phase Transition - IN - Alleria - Jump Charge 02"] = {
1223061,
},
["[DNT] Phase Transition - Pt 04 - Knockback from Vehicle"] = {
1223063,
},
["打卡下班"] = {
1223067,
},
["[DNT] Phase Transition - OUT"] = {
1223070,
},
["[DNT]Adds Self Buff"] = {
1223074,
1223259,
},
["撕裂旋風"] = {
1223077,
},
["獸性嚎叫"] = {
1223079,
},
["[DNT] Despawn Burrow"] = {
1223091,
},
["召喚死敵"] = {
1223092,
1223094,
1223107,
},
["炸彈奔襲"] = {
1223093,
},
["粉碎暴怒"] = {
1223096,
1225203,
},
["靜心花"] = {
1223099,
1223101,
},
["血棘"] = {
1223104,
1223135,
},
["[DNT] Bomb Explosion"] = {
1223105,
1253985,
},
["杜根草"] = {
1223106,
1223137,
},
["兇惡削切"] = {
1223111,
},
["致狂之喚"] = {
1223112,
},
["[DNT] Interrupt Transform on Combat"] = {
1223113,
},
["[DNT] Challenge Torentia Override"] = {
1223115,
},
["[DNT] Material Creation - Small"] = {
1223116,
1223117,
1223118,
1223127,
1258044,
1258053,
1258239,
1258241,
},
["[DNT] Enter Follower Dungeon"] = {
1223125,
1223241,
1228110,
},
["鉑葉草"] = {
1223129,
1223138,
},
["斯托姆卡之力"] = {
1223131,
},
["法力百合"] = {
1223132,
1223139,
},
["超載魔像"] = {
1223133,
},
["[Do not use]Soul Eruption"] = {
1223134,
1223143,
1223199,
1223200,
1223203,
1225654,
},
["茂盛草藥"] = {
1223140,
},
["繁茂鉑葉草"] = {
1223146,
},
["繁茂靜心花"] = {
1223148,
},
["繁茂法力百合"] = {
1223149,
},
["繁茂杜根草"] = {
1223150,
},
["繁茂血棘"] = {
1223151,
},
["混亂瘴氣"] = {
1223160,
},
["神聖狂怒"] = {
1223161,
},
["Ram Racing Vehicle [DNT]"] = {
1223162,
},
["虛無衝鋒"] = {
1223164,
},
["死敵無面者面具"] = {
1223175,
1223189,
1223195,
},
["<DNT> Hide Breakneck Icon (LQM)"] = {
1223176,
},
["Entropic Conjunction NOT USED"] = {
1223177,
},
["侵蝕寂滅"] = {
1223196,
1235042,
1239650,
},
["虛無釘刺"] = {
1223205,
1223206,
},
["混亂聚合"] = {
1223209,
1223517,
1225938,
1228155,
1230610,
1240562,
1246806,
},
["Despawn Lava Pools [DNT]"] = {
1223214,
},
["[DNT] Vehicle Blocker Aura"] = {
1223218,
},
["失控能量脈衝"] = {
1223219,
},
["秘法劈砍"] = {
1223222,
},
["Combo Event Push [DNT]"] = {
1223230,
1223625,
1223708,
1235613,
1258678,
1258679,
},
["失控爆炸"] = {
1223238,
},
["腐化加劇"] = {
1223261,
1223290,
1227032,
},
["大地守護者的無盡狂怒"] = {
1223270,
},
["[DNT] Create Artifact Trait Tree Config"] = {
1223273,
},
["[DNT] Quest GENERIC"] = {
1223275,
},
["[DNT] Scouting Report Event + Conv"] = {
1223280,
},
["[DNT] Screen Effect: Fade to Black"] = {
1223286,
1231868,
},
["大聲且清楚"] = {
1223292,
},
["重力球"] = {
1223298,
1263982,
1285066,
},
["扯開管線"] = {
1223302,
},
["暫停！"] = {
1223304,
},
["<DNT> Honk Tracker"] = {
1223305,
},
["[DNT] Creature - Summon T0"] = {
1223308,
1242670,
1242984,
1243514,
},
["[DNT] Ping Creature"] = {
1223310,
1284056,
},
["[DNT] Jump to Ground"] = {
1223322,
1266294,
1284938,
},
["[DNT] Land Spell"] = {
1223326,
1266291,
1268781,
1286693,
1302729,
},
["RP Chat Bubble on Decimus [DNT]"] = {
1223331,
},
["電荷賭注"] = {
1223332,
1223410,
},
["[DNT] Clear Void Power Auras"] = {
1223333,
},
["[DNT] Q04b - Ping Captive"] = {
1223338,
},
["騎乘陸行鷹"] = {
1223345,
},
["取消陸行鷹"] = {
1223346,
},
["[DNT] Terminas Trap - Jump - NPCs"] = {
1223356,
},
["機器人跟隨"] = {
1223359,
},
["Override Hemet's Look [DNT]"] = {
1223361,
},
["失效安全"] = {
1223362,
},
["[DNT] Goo Aura"] = {
1223365,
1266295,
},
["施加失效安全"] = {
1223378,
1223449,
1223509,
},
["[DNT] Energy to 100"] = {
1223392,
1252214,
},
["光綻啟動"] = {
1223400,
1282188,
},
["進入大橋之戰"] = {
1223409,
},
["威壓虛無"] = {
1232957,
},
["Q02a/b - Quest Accept Conversation [DNT]"] = {
1223429,
1235812,
},
["離開大橋之戰"] = {
1223434,
},
["搜尋垃圾"] = {
1223435,
1223438,
},
["結束大橋之戰"] = {
1223439,
},
["[DNT] Light Orb Visual"] = {
1223447,
},
["以太之衛"] = {
1223453,
},
["議會智慧專論"] = {
1223472,
1223473,
},
["A柱光環"] = {
1223483,
},
["B柱光環"] = {
1223484,
},
["C柱光環"] = {
1223485,
},
["D柱光環"] = {
1223486,
},
["E柱光環"] = {
1223489,
},
["F柱光環"] = {
1223493,
},
["[DNT] Scry Override Aura"] = {
1223501,
},
["[DNT] Cancel Scrying Auras + Teleport"] = {
1223505,
1231332,
},
["[DNT] Scrying Flight Path"] = {
1223507,
},
["[DNT] Scrying Creature Visual"] = {
1223512,
},
["持炬者"] = {
1223514,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 04"] = {
1223519,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 05"] = {
1223520,
},
["[DNT] Ping Eggs"] = {
1223525,
},
["[DNT] Show Temp Neighborhood Buildings"] = {
1223528,
},
["[DNT] Stop The Music"] = {
1223530,
},
["[DNT] Scrying Vehicle Visuals"] = {
1223531,
},
["不穩定的虛無"] = {
1223623,
},
["魔石"] = {
1223536,
1223537,
},
["[DNT] Kill Torentia"] = {
1223550,
},
["[DNT] Void Dissolve In - Quick"] = {
1223552,
},
["精美畫作"] = {
1223553,
1223554,
},
["擰心匕首"] = {
1223562,
},
["魔化龍鰻蛋"] = {
1223570,
1223571,
},
["中庭傳送門"] = {
1223572,
},
["Kill Credit: Arrive at Sanctum of Light [DNT]"] = {
1223591,
},
["掉落的食物"] = {
1223593,
},
["斯闊格之牙"] = {
1223601,
1223603,
},
["[DNT] Egg Explosion"] = {
1223605,
},
["以太疲憊"] = {
1223611,
},
["以太屏障"] = {
1223612,
1226567,
1226569,
},
["以太路障"] = {
1223614,
},
["倒地翻滾"] = {
1223626,
},
["Q06 - Set Female Snake Name: Madame Noodles [DNT]"] = {
1223638,
},
["Q06 - Quest Abandon [DNT]"] = {
1223640,
},
["Q06 - Set Female Snake Name: Ember [DNT]"] = {
1223642,
},
["Q06 - Set Female Snake Name: Scarlet [DNT]"] = {
1223643,
},
["[DNT]Rend"] = {
1223644,
},
["Channel: Necromancy Beam To MANY Targets [DNT]"] = {
1223652,
},
["[DNT] Void Bait Override Aura"] = {
1223662,
},
["突觸奧核"] = {
1223670,
1223921,
1223936,
1244456,
},
["Q06 - Set Male Snake Name: Indigo [DNT]"] = {
1223673,
},
["Q06 - Set Male Snake Name: Slim [DNT]"] = {
1223674,
},
["Q06 - Set Male Snake Name: Mister Snuggles [DNT]"] = {
1223675,
},
["[DNT] Arator Healing Cosmetic"] = {
1223677,
},
["奇怪生物"] = {
1223678,
},
["最近撫摸過"] = {
1223681,
1311821,
},
["托倫提亞的野心"] = {
1223685,
},
["賽維朗的飢渴"] = {
1223686,
},
["愛過但逃跑"] = {
1223693,
},
["強制日芒"] = {
1223697,
1223700,
1223706,
1223735,
1225825,
1226107,
},
["Arcane Projector - Aura Required [DNT] NOT USED"] = {
1223698,
},
["Arcane Projector [DNT] NOT USED"] = {
1223699,
1223703,
},
["[DNT] Phase Transition - OUT - Send Event"] = {
1223702,
},
["Arcane Projector - Cancel Everything [DNT]  NOT USED"] = {
1223704,
},
["Kill Credit [DNT] USE THIS"] = {
1223705,
},
["Q07a - Data Analysis complete Kill Credit with Label to Player Only [DNT]"] = {
1223713,
},
["Tier 8 (Off Season Nemesis) (DNT)"] = {
1223724,
1257497,
1260964,
},
["Tier 11 (Off Season Nemesis) (DNT)"] = {
1223726,
1257496,
1260974,
},
["Q07b - Fragrant Dreaming Glory planted Kill Credit with Label to Player Only [DNT]"] = {
1223727,
},
["與控制臺互動"] = {
1223729,
},
["哥布林麻煩"] = {
1223745,
},
["[DNT]Battle Shout"] = {
1223752,
},
["[DNT]Thunder Clap"] = {
1223754,
},
["[DNT] Scrying Bunny Visual"] = {
1223811,
},
["[DNT] Highlight Scout Ping"] = {
1223812,
},
["[DNT] Torentia Fight Active"] = {
1223816,
},
["[DNT] Torentia Fight Area Trigger"] = {
1223818,
},
["引誘毒蛇"] = {
1223820,
},
["[DNT] Celestial Barrage Cooldown"] = {
1223821,
1223825,
1223826,
1223827,
},
["三重複製"] = {
1223847,
1296205,
},
["[DNT] Void Dissolve + Transform Invis Stalker - Slow"] = {
1223851,
},
["[DNT] Terminas Trap - Screen Fade"] = {
1223860,
},
["[DNT] Radiant Missiles"] = {
1223865,
},
["[DNT] Radiant Missiles - Impact"] = {
1223867,
},
["[DNT] Creature - OnDeath T0"] = {
1223869,
},
["[DNT] Creature - Spawn Visual"] = {
1223871,
1226055,
1242430,
1243513,
1244281,
1247281,
1294635,
1294636,
1294675,
1302358,
},
["[DNT] Player Vehicle Aura - Crystals"] = {
1223873,
},
["[DNT] Cancel Vehicle Aura - Via Interact"] = {
1223876,
},
["[DNT] Crystal Cover Spell"] = {
1223877,
},
["艾澤拉斯的標誌"] = {
1223878,
},
["狂野感知"] = {
1223879,
1225704,
},
["[DNT] Quest - Push Quest/Scenario"] = {
1223895,
1242697,
1242874,
1243537,
},
["特長"] = {
1223896,
1241417,
1313331,
},
["[DNT] Rumble Precast"] = {
1223900,
},
["[DNT] Creature - OnDeath T3"] = {
1223912,
},
["Q09a - Summon Nagrand Snake [DNT]"] = {
1223922,
},
["[DNT] Summon Crystal - Vehicle Rider"] = {
1223926,
1223959,
1223960,
},
["攜帶輻光殘骸"] = {
1223938,
},
["Cosmetic Aura: Necromancy [DNT]"] = {
1223941,
},
["相位噬食"] = {
1223942,
1223943,
1223944,
1223949,
1223970,
},
["可重複事件 - 殘虐雙煞 - 威尼選項 - 有名"] = {
1223947,
},
["Channel: Show-Off (Necromancy) [DNT]"] = {
1223951,
},
["[DNT] The Apothecary Area Trigger Visuals"] = {
1223956,
},
["宇宙釘刺"] = {
1223961,
},
["[DNT] Crystal Catch"] = {
1223962,
},
["放下輻光殘骸"] = {
1223964,
},
["[DNT] RESET - Quests/Auras"] = {
1223966,
1242885,
1243539,
},
["被澆水"] = {
1223971,
},
["Q09a/b - Quest Accept Conversation [DNT]"] = {
1223972,
},
["可重複事件 - 殘虐雙煞 - 強化 - 歡呼炸彈 - 接近有名"] = {
1223977,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Rocket Fly By"] = {
1223985,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Rocket Fly By"] = {
1223986,
},
["[DNT] Guano Carry"] = {
1223991,
},
["脫離時間"] = {
1223994,
1245304,
1247003,
},
["[DNT] Force Teleport"] = {
1223996,
1227928,
1246472,
},
["[DNT] Force Hearthstone"] = {
1223998,
},
["可重複事件 - 殘虐雙煞 - 威尼選項 - 雙煞寵兒"] = {
1224008,
},
["[DNT]Spawn H loop 4"] = {
1224022,
},
["可重複事件 - 殘虐雙煞 - 威尼選項 - 雙煞寵兒、黑馬"] = {
1224023,
},
["神秘鞭笞"] = {
1224025,
1237607,
1241100,
1245493,
},
["Q10 - Kill Credit with Label to Player Only [DNT]"] = {
1224027,
},
["Advert (DNT)"] = {
1224031,
},
["魔法灑水壺"] = {
1224045,
},
["魔法灑水"] = {
1224047,
1303849,
},
["破壞電容器"] = {
1224052,
},
["超載虛無"] = {
1224054,
1224072,
1224073,
1224099,
1225390,
1225411,
1225434,
1225436,
1283252,
1283265,
1283323,
1283326,
},
["Battleline Cosmetic"] = {
1224057,
},
["[DNT] Start Events"] = {
1224059,
},
["[DNT] Creature - OnDeath T2"] = {
1224060,
1229248,
1234353,
1241103,
1241104,
1241105,
},
["聖輝回春"] = {
1224063,
},
["貓頭鷹雕紋"] = {
1224066,
1234337,
},
["BFA Timewalking Marker"] = {
1224077,
1224084,
},
["可重複事件 - 殘虐雙煞 - 成就進度 - 公關"] = {
1224085,
},
["虛無分泌物"] = {
1224088,
1224095,
1224100,
1253851,
},
["(DNT) Ride M'arla"] = {
1224091,
1224092,
},
["交易的訣竅"] = {
1224098,
},
["破片彈"] = {
1224105,
1224132,
1224136,
1250020,
1326755,
1326859,
1326861,
1326893,
1326925,
1326951,
},
["關閉牆壁"] = {
1224109,
},
["Lane Visual A"] = {
1224117,
},
["鑲嵌柴薪"] = {
1224119,
},
["可重複事件 - 殘虐雙煞 - 道具 - 公關禮物"] = {
1224121,
},
["星界之握"] = {
1224129,
1224337,
1224406,
},
["[DNT] Normal Slash One"] = {
1224130,
},
["[DNT] Normal Slash Two"] = {
1224134,
},
["[DNT] Spawn Check"] = {
1224135,
},
["[DNT] Normal Slash Three"] = {
1224281,
},
["以太飛船：機翼01 - 罐體"] = {
1224293,
},
["以太飛船：後方01 - 能量推進器"] = {
1224294,
},
["以太飛船：前方01 - 發射器"] = {
1224295,
},
["[DNT] Target Num"] = {
1224297,
},
["以太飛船：上方01 - 四翼滑翔裝置"] = {
1224298,
},
["Q11a - Quest Interaction Teleport Visual - Comfy Snake Bed [DNT]"] = {
1224308,
},
["績效特殊"] = {
1224309,
},
["Q11a - Quest Interaction Teleport Visual - Extra Cushiony Moss [DNT]"] = {
1224310,
},
["Q11a - Quest Interaction Teleport Visual - Cozy Heat Lamp [DNT]"] = {
1224311,
},
["逗樂"] = {
1224312,
},
["[DNT] Dungeon Complete"] = {
1224318,
},
["以太飛船：船身顏色01 - 虛無"] = {
1224319,
},
["英勇故事"] = {
1224321,
},
["Q11a - Ready to Turn In Flavor Event 01 [DNT]"] = {
1224325,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Ember [DNT]"] = {
1224327,
},
["輝煌磨石"] = {
1230758,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Scarlet [DNT]"] = {
1224329,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Madame Noodles [DNT]"] = {
1224330,
},
["輝煌平衡石"] = {
1230759,
},
["輝煌磨刃石"] = {
1230760,
},
["輝煌修復錘"] = {
1230764,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Indigo [DNT]"] = {
1224339,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Slim [DNT]"] = {
1224340,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Mister Snuggles [DNT]"] = {
1224341,
},
["[DNT] Ping Lock Bunny"] = {
1224344,
},
["[DNT] Fishing Rod"] = {
1224348,
},
["[DNT] Keep Talking"] = {
1224359,
},
["[DNT] Outfitter Currency"] = {
1224364,
},
["Q11b - Soothed Snake Clone Name Change [DNT]"] = {
1224365,
},
["[DNT] Keep Sitting"] = {
1224370,
1224999,
},
["Q11a/b - Quest Accept Conversation [DNT]"] = {
1224374,
},
["[DNT] Phase Transition Cosmetic"] = {
1224380,
},
["[DNT] Carry Water Bucket"] = {
1224381,
},
["[DNT] Acherus: Fade to Black"] = {
1224382,
1224383,
},
["[DNT] Arator's Shield"] = {
1224388,
},
["虛無之門"] = {
1224394,
1224395,
1224538,
1226313,
1226324,
},
["煙火噴射"] = {
1224450,
},
["階段2"] = {
1224404,
1224405,
},
["吃晚餐了"] = {
1224416,
},
["0.0 - Onboarding Training Spell - Spell Visuals - Book in hand (DAS)"] = {
1224418,
},
["獲救的平民"] = {
1224423,
},
["清理殘骸"] = {
1224424,
1224425,
1224426,
},
["重力炸彈"] = {
1224429,
},
["投擲重力炸彈"] = {
1224433,
},
["[DNT] Burrow - Combat Leave Leash"] = {
1224435,
1224436,
1224437,
1224438,
},
["銀月城顧客"] = {
1224441,
1224442,
},
["吧檯"] = {
1224448,
1224461,
},
["暗影行者之禦"] = {
1227803,
},
["[Do not use]Void Corrosion"] = {
1224460,
},
["虔誠者之一"] = {
1224463,
1234211,
},
["[Do not use]Fragile Void Orb"] = {
1224466,
1224467,
1225243,
1225265,
1226364,
},
["[Do not use]Abyssal Detonation"] = {
1224474,
1227149,
1227157,
},
["召喚獲救的平民"] = {
1224473,
1224485,
1224487,
1224489,
},
["召喚驚慌的居民"] = {
1224475,
1224484,
1224486,
},
["聖輝鼓舞"] = {
1224480,
},
["召喚害怕的平民"] = {
1224488,
},
["可重複事件 - 殘虐雙煞 - 高空跳傘"] = {
1224491,
},
["可重複事件 - 殘虐雙煞 - 高空跳傘(發射)"] = {
1224493,
},
["高空跳傘"] = {
1224495,
},
["[DNT] Create AreaTrigger"] = {
1224496,
1224535,
},
["[DNT] Spawn Spell"] = {
1224500,
1253575,
1285034,
1285036,
1286957,
1289580,
1289664,
1290451,
1295165,
1295343,
1295866,
1316946,
1319721,
},
["[DNT] Hold the Line"] = {
1224501,
1254172,
},
["[DNT] Crystal Credit Spell"] = {
1224506,
},
["可重複事件 - 殘虐雙煞 - 高空跳傘(著陸)"] = {
1224508,
},
["Toy Return Limiter [DNT]"] = {
1224509,
1227967,
},
["Toy Return Jump [DNT]"] = {
1224512,
},
["Lightbloom VFX [TEMP]"] = {
1224517,
1224524,
},
["Lightbloom VFX [DNT]"] = {
1224521,
1224525,
},
["[DNT] Name and Melee Weapon Override: Ferocious Pitfighter"] = {
1224531,
},
["特蒙諾斯的支配"] = {
1224533,
},
["復仇無面者面具"] = {
1224534,
1224537,
1224539,
},
["[DNT] Corrupted Crystal Credit - Destroy Crystal"] = {
1224536,
},
["[DNT] Phase Transition - Pt 03e - Conversation Event"] = {
1224543,
},
["虛無共鳴"] = {
1224544,
1242018,
1242021,
},
["蜱蟲噬食"] = {
1224546,
1224558,
},
["[DNT] Start Scene - DSU"] = {
1224547,
},
["[DNT] Start Scene - LBR"] = {
1224552,
},
["[DNT] Kill Credit: Portal Opened"] = {
1224554,
},
["[DNT] Kill Credit: Dungeon"] = {
1224555,
},
["潰爛光綻根鬚"] = {
1224562,
},
["[DNT] Conversation: The Dragon Isles Awaits"] = {
1224573,
},
["[DNT] Deadly Lunge"] = {
1224582,
1224601,
},
["相位鎖定"] = {
1224584,
1242978,
},
["DNT"] = {
1224591,
1292471,
1294759,
1294779,
},
["造型 - 讀書"] = {
1224600,
},
["聖光絞殺"] = {
1224603,
},
["造型侍者太陽眼鏡"] = {
1224642,
},
["[DNT] Housing - On or Near Road"] = {
1224654,
},
["[DNT]9.0 Dungeon - Theater of Pain - Lich Boss - Door Visual - ML"] = {
1224655,
},
["[DNT] Void Power T1 Stacker"] = {
1224683,
},
["[DNT] Void Power T0 Stacker"] = {
1224684,
},
["[DNT] Apply Void Power Tracking Buff - T1"] = {
1224685,
},
["<DNT> Summon"] = {
1224688,
1245887,
},
["[DNT] Refill Water Bucket"] = {
1224689,
},
["[DNT] Pour Water Bucket"] = {
1224691,
},
["召喚太陽之井龍鷹"] = {
1224696,
1224705,
},
["切磋"] = {
1224699,
1224707,
},
["呼吸量表"] = {
1271620,
},
["取消載具光環"] = {
1224709,
},
["[DNT] Carry Slop Bucket"] = {
1224710,
},
["[DNT] Carry Empty Water Bucket"] = {
1224711,
},
["設定生命10%"] = {
1224715,
},
["淨化潰擊"] = {
1224719,
},
["粉碎牆壁"] = {
1224720,
},
["[DNT] Tanner"] = {
1224725,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium"] = {
1224728,
},
["[DNT] Pour Slop Bucket"] = {
1224729,
},
["[DNT] Refill Slop Bucket"] = {
1224730,
},
["核心受到保護"] = {
1231234,
},
["[DNT] Fishkeeping"] = {
1224739,
},
["太陽之井龍鷹"] = {
1224751,
},
["王之奴僕"] = {
1249240,
},
["召喚虛無之洞"] = {
1224768,
1224772,
},
["[DNT] Holding Pitchfork"] = {
1224769,
1224770,
},
["虛無之洞釣魚"] = {
1224771,
},
["海洋漩渦"] = {
1303632,
},
["螺旋之光"] = {
1224774,
},
["[DNT] Berserker Collar"] = {
1224779,
},
["召喚複製體指示"] = {
1224786,
},
["征服"] = {
1224791,
1232503,
1233491,
},
["奈薩斯王的戒備"] = {
1224792,
1234816,
1234948,
1250899,
},
["Maintain Summon - Lor'themar [DNT] NOT USED"] = {
1224817,
},
["Maintain Summon - Lor'themar [DNT]"] = {
1224818,
1224819,
},
["謎團"] = {
1224854,
},
["虛無之觸碎片"] = {
1224918,
},
["Crystallized[NOT USED]"] = {
1224861,
},
["五星評價！"] = {
1224863,
},
["命縛"] = {
1245141,
},
["[DNT] Q01 - Stay Awhile RP Chat Bubble"] = {
1224869,
},
["破魂者符印"] = {
1225151,
},
["Carry Wood VFX [TEMP]"] = {
1224871,
1224873,
},
["永久假死（昏迷，無法追蹤，免疫，WADead06）"] = {
1224872,
},
["Phase Diving Puzzle - Start"] = {
1224875,
},
["光融草藥"] = {
1224877,
},
["原始草藥"] = {
1224878,
},
["狂野草藥"] = {
1224879,
},
["虛無草藥"] = {
1224880,
},
["光融鉑葉草"] = {
1224882,
},
["光融靜心花"] = {
1224883,
},
["光融法力百合"] = {
1224884,
},
["光融杜根草"] = {
1224885,
},
["光融血棘"] = {
1224886,
},
["原始鉑葉草"] = {
1224887,
},
["原始靜心花"] = {
1224888,
},
["原始法力百合"] = {
1224889,
},
["原始杜根草"] = {
1224890,
},
["原始血棘"] = {
1224891,
},
["狂野鉑葉草"] = {
1224892,
},
["狂野靜心花"] = {
1224893,
},
["狂野法力百合"] = {
1224894,
},
["狂野杜根草"] = {
1224895,
},
["狂野血棘"] = {
1224896,
},
["虛無之縛鉑葉草"] = {
1224897,
},
["虛無之縛靜心花"] = {
1224898,
},
["虛無之縛法力百合"] = {
1224899,
},
["虛無之縛杜根草"] = {
1224900,
},
["虛無之縛血棘"] = {
1224901,
},
["抑制區"] = {
1224992,
1250098,
1250105,
},
["Chopping Wood VFX [TEMP]"] = {
1224908,
1224909,
},
["Carry Crate [DNT]"] = {
1224912,
1253477,
},
["Sharpen Weapon [DNT]"] = {
1224914,
},
["[DNT] Umbric Struggling"] = {
1224954,
},
["[DNT] Torentia Wounded"] = {
1224955,
},
["[DNT] Carry Guts Bucket"] = {
1224956,
},
["[DNT] Carry Empty Bucket"] = {
1224958,
},
["[DNT] Severum Key Consume Override"] = {
1224966,
},
["宇宙飛行"] = {
1224969,
1224971,
},
["花式咖啡"] = {
1224976,
},
["Q11a - Quest Interaction Teleport Visual - Fragrant Dreaming Glory [DNT]"] = {
1224997,
},
["以太裂片"] = {
1225054,
1225078,
},
["抬起"] = {
1225014,
},
["搬運傷兵"] = {
1225018,
},
["[DNT] Severum's Hunger"] = {
1225019,
1225021,
},
["貢品"] = {
1225027,
1225035,
1225036,
1225037,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Exit"] = {
1225029,
},
["[DNT] Root Spell"] = {
1225071,
},
["[DNT] Feign Death"] = {
1225075,
1304089,
1308028,
},
["綠洲傳送門"] = {
1225104,
},
["DNT  Podium Vehicle Rec"] = {
1225111,
},
["靜滯地雷"] = {
1225116,
1225136,
1225142,
},
["Guardian: Arator (DNT)"] = {
1225122,
1226344,
},
["阿拉特"] = {
1225123,
1226345,
},
["超載光融草藥"] = {
1225128,
},
["[DNT] Exit Vehicle - Voluntary"] = {
1225129,
},
["[DNT] Exit Vehicle"] = {
1225134,
1253610,
},
["超載原始草藥"] = {
1225137,
},
["治療搬運"] = {
1225138,
},
["超載虛無之縛草藥"] = {
1225144,
},
["超載狂野草藥"] = {
1225150,
},
["踐踏瓶子"] = {
1225152,
},
["[DNT] AreaTrigger"] = {
1225158,
1285141,
1285471,
1294523,
1295979,
},
["[DNT] Vehicle Ejected AreaTrigger Check"] = {
1225161,
},
["祭儀匕首"] = {
1225174,
},
["Repeatable Event - Dastardly Duos - Podium - bunny"] = {
1225165,
},
["[DNT] Res Spell"] = {
1225178,
},
["薩拉斯鳳凰之尾"] = {
1225182,
},
["地基6可重複完成"] = {
1225188,
},
["地基2可重複完成"] = {
1225189,
},
["地基3可重複完成"] = {
1225190,
},
["地基4可重複完成"] = {
1225191,
},
["地基1可重複完成"] = {
1225192,
},
["沉默之波"] = {
1244569,
1244570,
},
["地基5可重複完成"] = {
1225194,
},
["[DNT] Heal Injured Arathi"] = {
1225195,
},
["地基7可重複完成"] = {
1225197,
},
["[DNT] Player AreaTrigger"] = {
1225202,
},
["未知之懼"] = {
1235815,
},
["階段3大門"] = {
1225224,
},
["Prey [DNT]"] = {
1225229,
1229225,
1231697,
},
["龍鰻魚"] = {
1225244,
},
["辛多雷魚群"] = {
1225245,
1225259,
},
["血獵人"] = {
1225246,
1225274,
},
["扭曲燈魚"] = {
1225247,
1225280,
},
["太陽之井魔魚"] = {
1225248,
1225278,
},
["幸運羅亞"] = {
1225249,
1225284,
},
["空洞石斑魚"] = {
1225250,
1225267,
},
["柔弱的亮鰭魚"] = {
1225251,
1225281,
},
["扭曲聰魚"] = {
1225252,
1225279,
1235208,
1235210,
},
["菌皮狗魚"] = {
1225253,
1225276,
},
["空無虛無魚"] = {
1225254,
1225268,
},
["閃耀棘魚"] = {
1225255,
1225272,
},
["扭動河豚"] = {
1225256,
},
["復育的歌唱魚"] = {
1225257,
1225277,
},
["不祥的章魚"] = {
1225258,
1225273,
},
["花尾小鯉"] = {
1225260,
1225266,
},
["閃耀海妖"] = {
1225261,
1225271,
},
["血凝孔雀魚"] = {
1225262,
1225275,
},
["山貓魚"] = {
1225263,
1225270,
},
["永歌鱒魚"] = {
1225264,
1225283,
},
["樹根蟹"] = {
1225269,
},
["秘法龍鰻魚"] = {
1225282,
},
["忠實客戶"] = {
1225298,
1225299,
1225300,
},
["速食"] = {
1225301,
1225543,
},
["[DNT] Challenge Torentia Area Trigger"] = {
1225302,
},
["虛無衝鋒擊退"] = {
1225307,
},
["星河撞擊"] = {
1225315,
1225316,
1225317,
1225319,
1226601,
1226602,
1226640,
1226647,
1226648,
1234824,
1248128,
1248132,
1248210,
},
["[DNT] Webbed State"] = {
1225320,
},
["永歌森林"] = {
1225322,
},
["[DNT] Remove Web"] = {
1225324,
},
["祖阿曼"] = {
1225335,
},
["哈朗達"] = {
1225337,
},
["蛛絲線"] = {
1225339,
},
["輝煌銅礦"] = {
1225343,
},
["阿拉特之護"] = {
1231211,
1238155,
1260770,
},
["晦影錫礦"] = {
1225347,
},
["明亮銀礦"] = {
1225348,
},
["豐產輝煌銅礦"] = {
1225349,
},
["輝煌銅礦層"] = {
1225350,
},
["光融輝煌銅礦"] = {
1225351,
},
["虛無之縛輝煌銅礦"] = {
1225352,
},
["狂野輝煌銅礦"] = {
1225353,
},
["原始輝煌銅礦"] = {
1225354,
},
["豐產明亮銀礦"] = {
1225355,
},
["[DNT] Beam Finished"] = {
1225356,
},
["明亮銀礦層"] = {
1225357,
},
["光融明亮銀礦"] = {
1225359,
},
["原始明亮銀礦"] = {
1225361,
},
["虛無之縛明亮銀礦"] = {
1225362,
},
["狂野明亮銀礦"] = {
1225363,
},
["豐產晦影錫礦"] = {
1225365,
},
["晦影錫礦層"] = {
1225366,
},
["光融晦影錫礦"] = {
1225367,
},
["狂野晦影錫礦"] = {
1225368,
},
["原始晦影錫礦"] = {
1225369,
},
["虛無之縛晦影錫礦"] = {
1225370,
},
["緊縛蛛網"] = {
1225375,
},
["投影儀投像"] = {
1225380,
},
["阿拉特的守望"] = {
1225383,
},
["阿拉特觸發光環"] = {
1225384,
},
["[DNT] Kill Arena Combatant"] = {
1225388,
},
["Exploit Area Trigger Damage"] = {
1225391,
},
["超載灌能礦床"] = {
1225392,
},
["重獲命運"] = {
1225404,
},
["相位扭曲傳送"] = {
1227884,
1232527,
1232528,
1235068,
1242219,
1242221,
1242401,
1244116,
1247214,
1250559,
1251629,
1251834,
},
["命運禦盾"] = {
1225407,
1229040,
},
["Cancel Stun [DNT]"] = {
1225410,
},
["Follow Trail 01 (DNT)"] = {
1225421,
},
["Cancel Scene 01 (DNT)"] = {
1305203,
1310619,
},
["Prey Trail [DNT]"] = {
1225424,
},
["Guardian: Orweyna (DNT)"] = {
1225426,
1225608,
},
["歐薇娜"] = {
1225427,
1225606,
1226320,
},
["Start Q08 (DNT)"] = {
1225431,
},
["Boss Skirt Knockback Visual"] = {
1225437,
},
["首領外圍擊退"] = {
1225441,
},
["RP Chat Bubble on Alleria [DNT]"] = {
1225463,
},
["燃燒聖火"] = {
1225466,
1265839,
},
["[DNT] Create Note"] = {
1225480,
},
["[DNT] Summon Rats"] = {
1225507,
1227134,
},
["互動（召喚鞍具準備完成的陸行鷹）"] = {
1225514,
},
["[DNT] Gallagio Loyalty Rewards Renown Unlock"] = {
1225515,
},
["毀滅實驗"] = {
1225518,
},
["<DNT> Mark Optionals Complete"] = {
1225528,
},
["<DNT> Wrong Choice"] = {
1225531,
},
["[DNT] Cosmetic Fire Ghost"] = {
1225532,
1268812,
},
["聖光的憐憫"] = {
1225535,
},
["<DNT> Take Increased Damage from Caster"] = {
1225539,
},
["吸收納羅拉克的圖騰"] = {
1225541,
},
["納羅拉克之怒"] = {
1225545,
1298549,
},
["羅亞援助"] = {
1225549,
1226000,
1226011,
},
["[DNT] TLS: Betrayal"] = {
1225552,
},
["[DNT] TLS: Betrayal - Delay"] = {
1225553,
},
["兌現"] = {
1225559,
},
["頭上的植物學家蜜蜂"] = {
1225564,
},
["斷裂虛無"] = {
1225570,
},
["幻象之行"] = {
1225572,
1233096,
1233432,
1233433,
1242263,
1246035,
1246089,
1246139,
1248617,
1251530,
1251777,
1264436,
1264438,
1264606,
},
["艾恩哈拉之賜"] = {
1225578,
1225579,
1225664,
1238438,
1238445,
},
["靈魂呼喚"] = {
1225582,
},
["身體鏡像"] = {
1225585,
1264625,
},
["Cast After Teleport Broker VFX [DNT]"] = {
1225588,
},
["A柱標記"] = {
1225594,
},
["11.2 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1225597,
},
["深淵釣手"] = {
1253064,
1256189,
1281946,
1294525,
1294534,
},
["消除身體"] = {
1225599,
1233095,
1264612,
},
["Maintain Summon - Arator [DNT]"] = {
1225602,
1225604,
1227112,
1254253,
1254254,
},
["呼吸量表 - 被動損失"] = {
1225603,
},
["呼吸量表 - 0%"] = {
1225610,
},
["[DNT] Slash Combo One - Range Check"] = {
1225612,
},
["放射光束"] = {
1233186,
},
["Diver - CANCEL ALL"] = {
1225614,
},
["魂火匯聚"] = {
1225623,
1235120,
},
["暮光世界"] = {
1225634,
},
["火堆視覺效果"] = {
1225637,
1225661,
1225746,
1225747,
1225749,
},
["統御黑暗"] = {
1225642,
},
["狂怒粉碎"] = {
1225673,
},
["禁制"] = {
1225675,
},
["魯坦尼"] = {
1225678,
},
["[DNT] Area - Eversong Woods - Summon Orweyna"] = {
1225680,
},
["B柱標記"] = {
1225682,
},
["Active A1 [DNT]"] = {
1225683,
},
["[DNT]Savage Mauling"] = {
1225685,
},
["C柱標記"] = {
1225686,
},
["D柱標記"] = {
1225687,
},
["E柱標記"] = {
1225688,
},
["F柱標記"] = {
1225689,
},
["Active A2 [DNT]"] = {
1225691,
},
["Cancel Everything and Active Puzzle Auras [DNT]"] = {
1225697,
1291175,
},
["[DNT] BOSS 01 Aura"] = {
1225703,
1301815,
},
["Kill Credit - Match A [DNT]"] = {
1225705,
1225706,
},
["Active B1 [DNT]"] = {
1225708,
},
["Active B2 [DNT]"] = {
1225709,
},
["Kill Credit - Match B [DNT]"] = {
1225710,
1225711,
},
["Active C1 [DNT]"] = {
1225713,
},
["Active D1 [DNT]"] = {
1225714,
},
["Send Event and Clean Up [DNT]"] = {
1225715,
1225727,
1225729,
1225730,
1225733,
1225801,
1225803,
1225805,
},
["[DNT] Slash Combo Two  - Range Check"] = {
1225716,
1225717,
},
["暫時被難倒"] = {
1225718,
},
["Kill Credit - Match C [DNT]"] = {
1225723,
1225731,
},
["Kill Credit - Match D [DNT]"] = {
1225724,
1225732,
},
["Active D2 [DNT]"] = {
1225725,
},
["Active C2 [DNT]"] = {
1225726,
},
["[DNT] Deer Sleep + Create Advert channel"] = {
1225735,
},
["[DNT] Carry Empty Slop Bucket"] = {
1225737,
},
["[DNT] Turtle Sleep + Create Advert channel"] = {
1225739,
},
["[DNT] Discharge"] = {
1225741,
},
["開始潛水"] = {
1225742,
1225743,
1256208,
},
["傳送回遊戲區域[原型]"] = {
1225748,
},
["開啟瑟沙利斯之眼"] = {
1225750,
1310696,
1310700,
1310701,
},
["[DNT] Material Node - Spawn Visual"] = {
1225751,
1242445,
1242682,
1243515,
1252073,
},
["引擎：被控制的巡航艦"] = {
1225753,
},
["[DNT] Player Close Ping"] = {
1225755,
},
["剝皮 - 消除亮點指示"] = {
1225757,
},
["[DNT] Delete Neighborhood Charter"] = {
1225765,
},
["召喚吉娃娃 - 設定展示"] = {
1225768,
},
["暗影之域"] = {
1225793,
},
["[DNT] Random Void Beam Periodic"] = {
1225797,
},
["Accessibility Vehicle [DNT]"] = {
1225800,
},
["Placeholder Scrolling Text RTC"] = {
1225804,
1294190,
},
["回扣金"] = {
1225809,
},
["Update Phase Shift and Update Interaction [DNT]"] = {
1225812,
},
["強化眼睛"] = {
1225813,
},
["Clue Missile [DNT]"] = {
1225814,
},
["超載原始礦床"] = {
1225817,
},
["超載光融礦床"] = {
1225818,
},
["超載狂野礦床"] = {
1225819,
},
["超載虛無之縛礦床"] = {
1225820,
},
["Kill Credit - puzzle solved [DNT]"] = {
1225824,
},
["[DNT] Stay A while - AVL Begin"] = {
1225833,
},
["無敵藥水"] = {
1296728,
1331903,
},
["拉扯感"] = {
1225844,
},
["[DNT] Hologram Aura - Transform - Crypt Lord"] = {
1225847,
},
["[DNT] Hologram Aura - Transform - Evolved"] = {
1225849,
},
["[DNT] Hologram Aura - Transform - Thaed"] = {
1225850,
},
["[DNT] Hologram Aura - Transform - Mylton"] = {
1225851,
},
["[DNT] Scale Down"] = {
1225854,
},
["[DNT] Cover Spell - Object"] = {
1225861,
},
["[DNT] Cover Spell - Hologram"] = {
1225862,
},
["Create Conversation + Send Game Event [DNT]"] = {
1225868,
1227568,
1227623,
},
["[DNT] Phase Transition Darkness"] = {
1225872,
},
["淘金熱"] = {
1225876,
},
["紫色魚人偽裝"] = {
1225877,
},
["[DNT] Hologram Aura - Transform - Crypt Lord - Despawn"] = {
1225882,
},
["紅色狐狸偽裝"] = {
1225884,
},
["[DNT] Hologram Aura - Transform - Evolved - Despawn"] = {
1225885,
},
["藍色鯊魚偽裝"] = {
1225888,
},
["[DNT] Hologram Aura - Transform - Shrink Despawn"] = {
1225890,
},
["Wave Event: Orweyna (DNT)"] = {
1226319,
},
["[DNT] Hologram Aura - Transform - Shrink Despawn - Impact"] = {
1225891,
},
["[DNT] Phase Transition Meteor"] = {
1225893,
1225905,
},
["消滅弱者"] = {
1225895,
1277402,
},
["虛無淬鍊鱗片"] = {
1225897,
},
["虛無淬鍊皮革"] = {
1225901,
},
["虛無淬鍊獸皮"] = {
1225902,
},
["虛無淬鍊裝甲"] = {
1225903,
},
["上好虛無淬鍊獸皮"] = {
1225908,
},
["[DNT] Challenge Mode"] = {
1225909,
1225910,
},
["[DNT] Cancel Challenge Mode"] = {
1225912,
1225913,
},
["[DNT] Give Challenge Mode Credit"] = {
1225915,
1225916,
},
["秘法魔科技"] = {
1225918,
},
["[DNT] 12.0 Z4 - Local 01 - Matrean eats meat (DAS)"] = {
1225936,
},
["沒電的電池"] = {
1225937,
1225973,
},
["光綻擴散器"] = {
1225939,
},
["原始擴散器"] = {
1225940,
},
["狂野擴散器"] = {
1225941,
},
["虛無擴散器"] = {
1225942,
},
["永歌珍獸誘餌"] = {
1225943,
},
["祖阿曼珍獸誘餌"] = {
1225944,
},
["哈朗達珍獸誘餌"] = {
1225945,
},
["虛無風暴珍獸誘餌"] = {
1225946,
},
["任務啟動：永歌森林"] = {
1225947,
},
["巨獸誘餌"] = {
1225948,
},
["公正之怒"] = {
1225949,
1253060,
},
["輸送電池"] = {
1225953,
1225986,
1225991,
1225993,
1225997,
1225998,
1226003,
1226036,
1226050,
},
["任務啟動：祖阿曼"] = {
1225957,
},
["任務啟動：哈朗達"] = {
1225958,
},
["任務啟動：虛無風暴"] = {
1225963,
},
["任務啟動：阿拉特"] = {
1225964,
},
["電弧移位"] = {
1225966,
},
["[DNT] Teleport: Dalaran"] = {
1225977,
},
["哈拉齊的偽裝"] = {
1225999,
},
["弒星揮擊"] = {
1226018,
1226024,
1226025,
1226347,
1226442,
1249037,
},
["[DNT] Face Terminas"] = {
1226020,
},
["[DNT] Summon Swiftsting"] = {
1226043,
},
["[DNT] Entry - Player Choice, Basic Run"] = {
1226047,
1242575,
1242683,
1243529,
1294022,
},
["[DNT] Entry - Player Choice, Abundant Run"] = {
1226049,
1242577,
1243530,
},
["[DNT] Entry - Player Choice"] = {
1226051,
1242579,
1242685,
1243527,
},
["取消被套住的魟魚"] = {
1226052,
1226054,
},
["[DNT] Entry - Player Choice, Door Open"] = {
1226056,
1242573,
1242686,
1243528,
},
["[DNT] Phase Transition Begin - Teleport"] = {
1226059,
},
["龜甲狀結核"] = {
1226062,
},
["豐富礦床"] = {
1226065,
},
["地層礦床"] = {
1226066,
},
["Invite Menu [DNT]"] = {
1226067,
},
["光融礦床"] = {
1226068,
},
["狂野礦床"] = {
1226069,
},
["原始礦床"] = {
1226070,
},
["虛無之縛礦床"] = {
1226072,
},
["烈性水晶奧核"] = {
1226088,
},
["水晶奧核"] = {
1226089,
},
["[DNT] Fire: Medium"] = {
1226094,
},
["[DNT] Fire: BIG"] = {
1226099,
},
["[DNT] Fire: HUGE"] = {
1226100,
},
["Void Empowerment Beam [DNT]"] = {
1226102,
},
["瑟沙利斯之禮"] = {
1226131,
},
["Send Event, conditioned [DNT] TO DEPRECATE"] = {
1226142,
1226374,
1227601,
1227611,
1227613,
},
["啟動收集器"] = {
1226152,
1226386,
1231570,
},
["重置收集器和法力熔爐"] = {
1226153,
1252435,
1254780,
},
["[DNT] Berserker Faction Override"] = {
1226155,
},
["[DNT] AOE Taunt - Periodic"] = {
1226156,
},
["幸運羅亞誘餌"] = {
1235312,
},
["阿曼尼釣手結界"] = {
1237920,
},
["血獵人誘餌"] = {
1226160,
},
["[DNT] Torentia Key Consume Override"] = {
1226162,
},
["Maintain Summon - Halduron [DNT]"] = {
1226163,
1226164,
},
["遠行者乾糧"] = {
1226166,
},
["奎爾多雷總匯"] = {
1226168,
},
["綻放饗宴"] = {
1226169,
1237104,
},
["勇士便當"] = {
1226170,
},
["皇家燒烤"] = {
1226171,
},
["血獵人燉菜"] = {
1226172,
},
["赤紅花枝"] = {
1226173,
},
["美味煙燻燈魚"] = {
1226174,
},
["哈朗達慶典"] = {
1226175,
},
["奶油樹根蟹"] = {
1226176,
},
["閃耀串燒"] = {
1226177,
},
["空無虛無拼盤"] = {
1226178,
},
["日灼亮鰭魚"] = {
1226179,
},
["虛無之吻魚肉卷"] = {
1226180,
},
["扭曲聰魚鰭翼"] = {
1226181,
},
["魔化之吻肉片"] = {
1226182,
},
["秘能肉排"] = {
1226183,
},
["暮光釣手總匯"] = {
1226184,
},
["魔焰肉片"] = {
1226185,
},
["聰魚尾"] = {
1226186,
},
["油炸花尾"] = {
1226187,
},
["永歌布丁"] = {
1226188,
},
["太陽之井點心"] = {
1226189,
},
["魔莓無花果"] = {
1226190,
},
["爐焰晚餐"] = {
1226191,
},
["血薊包肉排"] = {
1226192,
},
["法力百合茶"] = {
1226193,
},
["血棘茶"] = {
1226195,
},
["靜心花茶"] = {
1226196,
},
["杜根草茶"] = {
1226197,
},
["綻放串燒"] = {
1226198,
},
["法力灌注燉肉"] = {
1226199,
},
["香料餅乾"] = {
1226200,
},
["銀月小吃"] = {
1226201,
},
["採獵者總匯"] = {
1226202,
},
["快捷三明治"] = {
1226203,
},
["隨身點心"] = {
1226204,
},
["無盡之刃"] = {
1226216,
1227671,
1227672,
1227675,
1258746,
},
["覺醒符文"] = {
1226222,
1226231,
1226233,
1226249,
},
["捕捉！"] = {
1226225,
1271084,
},
["宇宙灌溉者"] = {
1226232,
1242255,
1242261,
1258761,
},
["召喚永歌森林珍獸"] = {
1226234,
},
["召喚祖阿曼珍獸"] = {
1226235,
},
["召喚哈朗達珍獸"] = {
1226236,
},
["召喚虛無風暴珍獸"] = {
1226237,
},
["<DNT> Conversation 1 Kill Credit"] = {
1226239,
},
["<DNT> Conversation 2 Kill Credit"] = {
1226240,
},
["<DNT> Conversation 3 Kill Credit"] = {
1226241,
},
["太可惜了！(沒打中)"] = {
1226243,
},
["剛被包覆"] = {
1226266,
},
["Port to Staging Area (visual on self)"] = {
1226268,
},
["Play RTC: ETV [DNT]"] = {
1226271,
1239539,
},
["Play RTC: LTV [DNT]"] = {
1226273,
1239612,
},
["Play RTC: DTV [DNT]"] = {
1226274,
},
["[DNT] Force Amani Faction - Hostile"] = {
1226275,
},
["[DNT] Phase Transition Begin - Screen Fade -> Teleport"] = {
1226279,
},
["[DNT] Cosmetic - Amani Wagon Beast Reigns"] = {
1226283,
1256041,
1269207,
},
["驚懼命令"] = {
1226285,
1226287,
},
["進入傳送門"] = {
1226293,
1226639,
1226642,
1226702,
1226706,
1226708,
},
["召喚狂哮"] = {
1226301,
1226302,
1226329,
},
["吞食蟲"] = {
1226299,
},
["灌注繫鏈"] = {
1226312,
1226314,
1226315,
1230505,
1237173,
1237891,
1238923,
1239800,
},
["虛空之絃長弓"] = {
1226316,
1242279,
1242281,
1258844,
},
["活絲"] = {
1226318,
1226322,
},
["秘法膿液"] = {
1226321,
1235797,
1245318,
},
["Cancel Summon (DNT)"] = {
1226325,
},
["[DNT] 12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Matrean transforms (DAS)"] = {
1226327,
},
["泰坦調諧"] = {
1226333,
1226348,
},
["瓦解之杖"] = {
1226342,
1227632,
1227636,
1258836,
},
["扭曲分割刃"] = {
1226351,
1241326,
1241328,
1241335,
1241341,
1258935,
},
["暮光之痕"] = {
1226362,
},
["[DNT] Create Arena"] = {
1226370,
},
["Tether Break Trigger [DNT]"] = {
1226376,
},
["(DNT) Kill Credit"] = {
1226382,
},
["游移電擊"] = {
1226389,
1239139,
1244109,
},
["飽和爆發"] = {
1236759,
1248318,
1250175,
},
["Magister - Common A [DNT]"] = {
1226397,
},
["[DNT]Cancel Astral Timepiece Aura"] = {
1226411,
},
["星辰粉碎"] = {
1226413,
1226417,
1226418,
},
["[DNT] Hover Cosmetic"] = {
1226425,
},
["Energy Controller 1 [DNT]"] = {
1226428,
},
["空無割裂"] = {
1226441,
1226443,
1237737,
},
["回響禦盾"] = {
1226445,
},
["鱗皮化身"] = {
1226448,
},
["利牙化身"] = {
1226450,
},
["惡毒強化"] = {
1226469,
},
["靈魂重聚"] = {
1226478,
1235769,
1243479,
1245957,
},
["那魯裂片"] = {
1226494,
},
["[DNT] Void Teleport In"] = {
1226506,
1266670,
},
["神聖強化區域"] = {
1226512,
},
["地行礦坑"] = {
1226516,
1226573,
},
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Enable"] = {
1226535,
},
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Disable"] = {
1226536,
},
["隱藏位置"] = {
1226541,
},
["恐怖地穴"] = {
1226542,
1226579,
},
["奔蛛裂層"] = {
1226543,
1226577,
},
["迴繞地道"] = {
1226544,
1226583,
},
["深淵堡"] = {
1226545,
1226570,
},
["菌菇愚行"] = {
1226546,
1226571,
},
["真菌法師洞窟"] = {
1226547,
1226575,
},
["克里格瓦之眠"] = {
1226548,
1226572,
},
["水力發電壩"] = {
1226549,
1226578,
},
["塔克-瑞桑"] = {
1226551,
1226582,
},
["夜暮聖所"] = {
1226552,
1226568,
},
["後街水閘"] = {
1226553,
1226588,
},
["9號挖掘場"] = {
1226555,
1226584,
},
["藏在草中"] = {
1226556,
1226564,
},
["文庫襲擊"] = {
1226558,
1226599,
},
["以太族拍照模式"] = {
1226559,
},
["以太族自拍"] = {
1226561,
},
["取消自拍相機。"] = {
1226562,
},
["Cancel Aura: Phase Diving"] = {
1226581,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q6 Complete"] = {
1226592,
},
["蘇卡噴煙"] = {
1226604,
},
["偵測者反應"] = {
1226622,
},
["面對引導"] = {
1226628,
},
["宇宙碎片"] = {
1226656,
},
["[DNT] Tracking Data Flag: G-99 Breakneck Upgrade"] = {
1226661,
},
["內陸飯店辣醬"] = {
1226665,
1226667,
1226668,
},
["集團起搏器"] = {
1226675,
1226677,
1226678,
1226679,
1235399,
1235400,
},
["Create Rewards Card [DNT]"] = {
1226681,
},
["火焰之中"] = {
1226693,
1267045,
},
["[DNT] Boss Jump"] = {
1226698,
1226707,
},
["Anti-gravity Area Trigger (DNT)"] = {
1226704,
},
["維持太陽之井"] = {
1226712,
1226715,
1235787,
1235788,
1243066,
1245717,
1245732,
1264510,
1264511,
1264542,
},
["召喚微光蕈柄獸"] = {
1226714,
},
["週期性暗影飛彈"] = {
1226717,
},
["[DNT] Void Bait Boss Emote"] = {
1226723,
},
["秘法覆寫"] = {
1242151,
},
["[DNT] Lock Conversation Ping"] = {
1226732,
},
["傳送門守護者"] = {
1226733,
},
["撰魂師 - 死亡"] = {
1226736,
},
["[DNT] Exit Vehicle - Involuntary"] = {
1226748,
},
["聖焰之暖"] = {
1226753,
},
["可重複事件 - 殘虐雙煞 - 獎勵寶箱 - 已開啟"] = {
1226759,
},
["可重複事件 - 殘虐雙煞 - 營地傳送門 - 從鬥場（提示）"] = {
1226767,
},
["[DNT] Summon Blood Elf"] = {
1226769,
1226773,
},
["[DNT] Plunderstorm Mainline Power Push Loot"] = {
1226770,
1226960,
1227135,
},
["<DNT> Play RTC"] = {
1226772,
1278121,
},
["逃跑了！"] = {
1226776,
},
["[DNT] Pet Detection"] = {
1226784,
},
["強制召喚者搭乘載具"] = {
1226787,
},
["受裂隙影響"] = {
1226790,
1226937,
},
["[Do not use]Astral Infusion Burst"] = {
1226817,
1228441,
},
["偉南的結界"] = {
1226822,
1226835,
1226987,
1228028,
},
["[DNT] End Q02a"] = {
1226828,
},
["寶石裂片"] = {
1226831,
},
["哀悼旋律"] = {
1226839,
},
["Repeatable Event - Dastardly Duos - Rideable Vehicle - UNUSED"] = {
1226847,
},
["可重複事件 - 殘虐雙煞 - 可騎乘載具 - 駕駛（萬用鑰匙）"] = {
1226860,
},
["原始法颶"] = {
1226862,
1226867,
1226875,
1226876,
1226908,
1230115,
},
["為了聖光之願"] = {
1226872,
1226873,
},
["Private Conversation, conditioned [DNT]"] = {
1226880,
1266049,
},
["[DNT] In Scrying Area"] = {
1226885,
},
["[DNT] Leaving Scrying Area - Warning"] = {
1226886,
},
["魔法消逝"] = {
1226887,
},
["[DNT] Leaving Scrying Area - Cancel Aura"] = {
1226888,
},
["[DNT] Leaving Scrying Area - Wrapper"] = {
1226889,
},
["絲線方塊"] = {
1226900,
},
["收割削切"] = {
1226903,
},
["Send Event - Quests Accepted"] = {
1226904,
},
["離繫空間"] = {
1226906,
},
["次元撕碎"] = {
1226909,
1227005,
},
["裝滿絲的容器"] = {
1226911,
},
["Magister - Common B [DNT]"] = {
1226920,
},
["Magister - Uncommon [DNT]"] = {
1226921,
},
["Magister - Rare [DNT]"] = {
1226922,
},
["Magister - Epic [DNT]"] = {
1226923,
},
["級別1 + 傳輸"] = {
1226925,
},
["級別2 + 傳輸"] = {
1226926,
},
["級別3 + 傳輸"] = {
1226927,
},
["級別4 + 傳輸"] = {
1226928,
},
["級別5 + 傳輸"] = {
1226929,
},
["級別6 + 傳輸"] = {
1226930,
},
["級別7 + 傳輸"] = {
1226932,
},
["級別8 + 傳輸"] = {
1226933,
},
["級別9 + 傳輸"] = {
1226934,
},
["級別10 + 傳輸"] = {
1226935,
},
["級別11 + 傳輸"] = {
1226936,
},
["艾恩之塵反應"] = {
1226939,
},
["失落的傳說 - 重新接取"] = {
1226940,
},
["<進入戰鬥階段>"] = {
1226944,
},
["盲目瘋狂"] = {
1226946,
},
["<DNT> Channel Beam"] = {
1226953,
},
["<DNT> Play ARTC"] = {
1226966,
},
["Conversation: Setup [DNT]"] = {
1226980,
1277273,
},
["黑暗籠罩之下"] = {
1226995,
},
["阻止十字軍"] = {
1227000,
1227004,
},
["[DNT] Q02ab Accept Event"] = {
1227002,
},
["莉雅德倫之光"] = {
1227007,
1227009,
},
["凱瑞西之沙"] = {
1229205,
1229206,
1229207,
1229208,
1230698,
1230706,
1230708,
1230709,
1230710,
1233693,
1233694,
1233695,
1242469,
},
["Shul'ka Event [DNT]"] = {
1227034,
},
["虛無之刃伏擊"] = {
1227048,
1227049,
1227050,
1248979,
},
["虛無爆裂"] = {
1239828,
1239829,
1252952,
1252953,
},
["Cosmetic - Explosion [DNT]"] = {
1227053,
},
["Manifestation Beam [DNT]"] = {
1227054,
},
["虛無籠罩"] = {
1227065,
1232179,
},
["[DNT] Devourer Vortex"] = {
1227068,
},
["蛋液四溢"] = {
1227069,
},
["祖爾賈拉與你同行"] = {
1227071,
},
["勝者的領獎台，高分"] = {
1227073,
},
["獲得測量值：平均物品等級"] = {
1227074,
},
["<DNT> Zul'jarra Summon"] = {
1227075,
},
["虛誕"] = {
1227078,
},
["[DNT] Cancel Sea's Bounty Aura"] = {
1227083,
},
["<DNT> Summon Zul'jarra"] = {
1227089,
},
["<DNT> Summon Zul'jin"] = {
1227090,
},
["<DNT> Summon Liadrin"] = {
1227091,
},
["<DNT> Followers"] = {
1227092,
},
["透過被破壞的筆記本施法"] = {
1227100,
},
["12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Doodad Spell Visual (DAS)"] = {
1227103,
},
["[DNT] Ride Through Maisara"] = {
1227104,
1227106,
1227116,
1227125,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger (Hufton)"] = {
1227105,
},
["哈拉齊的祝福"] = {
1227122,
1235249,
1235499,
1250998,
},
["符石事件累積"] = {
1227143,
1233493,
1233593,
1238805,
1240398,
},
["在你的社區裡"] = {
1227147,
},
["虛無誘餌"] = {
1235967,
},
["[DNT] Void Tug of War"] = {
1227173,
},
["[DNT] Summon voidspawn"] = {
1227195,
},
["宇宙撞擊"] = {
1227264,
},
["珊恩之盾"] = {
1227208,
1232974,
},
["無盡星辰"] = {
1227210,
1227212,
},
["阿曼尼集會所傳送門"] = {
1227213,
},
["貪婪動盪"] = {
1227221,
1227224,
1227225,
1227233,
},
["[DNT] Boss Spawn in Visual"] = {
1227222,
},
["[DNT] Despawn RP Clone"] = {
1227230,
},
["貝拉密之盾"] = {
1227243,
},
["領袖"] = {
1227246,
},
["相移步"] = {
1227250,
},
["魔法投影"] = {
1227253,
},
["[DNT] Restart Quest"] = {
1227255,
1227260,
},
["穿刺絲線"] = {
1227263,
1227265,
1237212,
1237907,
1245602,
},
["傷魂滅殺"] = {
1227276,
1227279,
},
["秘法符文灌注"] = {
1227285,
},
["法奧之盾"] = {
1227287,
1232975,
},
["扭曲附肢"] = {
1227295,
1227296,
1227300,
1303681,
1303682,
1303683,
1303684,
},
["可重複事件 - 殘虐雙煞 - 有角度的聚光燈"] = {
1227307,
},
["階段4"] = {
1227318,
1239420,
},
["階段4破碎之日"] = {
1227320,
},
["Arcane Projector - Aura Required [DNT]"] = {
1227321,
},
["秘法投射器"] = {
1227322,
1227324,
},
["關閉收集器"] = {
1227323,
},
["Arcane Projector - Cancel Everything [DNT]"] = {
1227325,
},
["收集器能量充沛"] = {
1227332,
},
["狂亂光線"] = {
1227344,
},
["星界浩劫"] = {
1227347,
1237131,
1237134,
},
["召喚雷歐娜‧暗行"] = {
1227356,
1227357,
1258569,
1258570,
1261656,
1261657,
},
["火焰領域"] = {
1227363,
1227366,
},
["碎殼"] = {
1227367,
},
["水晶封存"] = {
1227378,
},
["虛無獸"] = {
1227381,
1292231,
1293947,
1294004,
},
["戰鬥中"] = {
1227387,
1227391,
1250104,
1250206,
1251217,
1251218,
1293105,
},
["[DNT] Summon Rare - Camp 002 - Rare 001"] = {
1227389,
},
["[DNT] Summon Rare - Camp 004 - Rare 002"] = {
1227396,
},
["傳送階段1"] = {
1227398,
},
["[DNT] Stack of aura visual"] = {
1227399,
1227402,
1227403,
1227404,
1227405,
},
["嘲諷重置"] = {
1227407,
},
["[DNT] Summon Rare - Camp 007 - Rare 002"] = {
1227408,
},
["Gossip Ping [DNT]"] = {
1227411,
},
["Zap Filter [DNT]"] = {
1227412,
},
["短效強化"] = {
1235627,
1235629,
},
["秘法干擾器"] = {
1227414,
1227535,
1227537,
},
["[DNT] Summon Rare - Camp 021 - Rare 002"] = {
1227415,
},
["[DNT] Summon Rare - Camp 023 - Rare 002"] = {
1227418,
},
["[DNT] Summon Rare - Camp 024 - Rare 002"] = {
1227419,
},
["飢餓氣場"] = {
1227420,
1251978,
},
["上方凝視"] = {
1227422,
1277434,
},
["[DNT] Xal'atath Dissolve In"] = {
1227424,
},
["[DNT] Xal'atath Dissolve Out"] = {
1227425,
1257596,
},
["覺醒符文追蹤器"] = {
1227428,
},
["Summon the Haranir [DNT]"] = {
1227445,
},
["Summon Shul'ka [DNT]"] = {
1227446,
},
["Summon Orweyna [DNT]"] = {
1227447,
},
["[DNT] Cosmetic - Invisible Channel (Always Face Target)"] = {
1227449,
},
["壞掉的符文配給機"] = {
1227451,
},
["大勝！"] = {
1227453,
},
["全勝！"] = {
1227454,
},
["慘敗！"] = {
1227456,
},
["哈洛爾變形"] = {
1227461,
},
["哈洛爾躍擊"] = {
1227465,
1227467,
},
["可重複事件 - 殘虐雙煞 - 煙火坦克解除坐騎"] = {
1227473,
},
["11.2 Faction Feature - Set Level and Gear Level Boss Whisper Warning [DNT]"] = {
1227474,
},
["覺醒儀式"] = {
1227477,
1227479,
1227668,
},
["虛無捲風"] = {
1227482,
},
["釀造藥劑"] = {
1227497,
1232845,
1304120,
},
["Play RTC: Shaladrassil Overrun [DNT]"] = {
1227505,
},
["Play RTC: Haranir Elders Refuse [DNT]"] = {
1227507,
},
["攜帶光木"] = {
1227519,
},
["蘇卡尖刺"] = {
1227521,
},
["阿瑪拉克的介入"] = {
1227523,
1227525,
},
["[DNT] Arcane Zap"] = {
1227526,
1227545,
},
["RP (DNT)"] = {
1227527,
},
["12.0 Delves - Eversong01 - Escape Rope: 2. Teleport (Hufton)"] = {
1227531,
},
["12.0 Delves - Eversong01 - Escape Rope: 1. Prompt (Hufton)"] = {
1227532,
},
["空中死神"] = {
1227533,
1275631,
},
["競技場攻擊者召喚"] = {
1227536,
},
["光木標槍"] = {
1227538,
1227539,
1227588,
},
["[DNT] Arcane Ritual"] = {
1227544,
},
["跳躍充能"] = {
1227547,
1255192,
},
["吞噬宇宙"] = {
1227555,
1227556,
1227559,
1238865,
1261387,
1261388,
},
["凋零冰霜"] = {
1227560,
},
["可重複事件 - 殘虐雙煞 - 玩具 - 旌旗 - 鬥場中 - 威脅"] = {
1227561,
},
["無情暴怒"] = {
1227563,
},
["搬運木箱納迦（游泳）"] = {
1227569,
},
["觀看"] = {
1227570,
1227625,
},
["植物踐踏"] = {
1227577,
},
["寶石打擊"] = {
1227582,
1227586,
},
["冬之嚎"] = {
1227587,
},
["Play Camera Grab Scene (DNT)"] = {
1227592,
1247673,
1248494,
1251459,
1261105,
1263375,
1282948,
1284011,
1285590,
1290387,
1290403,
1296181,
1296186,
1302233,
},
["Play Timeline Scene (DNT)"] = {
1227593,
1235029,
1236995,
1237116,
1239499,
1239660,
1240327,
1242625,
1246380,
1250090,
1253626,
1277832,
1282853,
1283588,
1283782,
1285653,
1286062,
1286065,
1288669,
1288670,
1288882,
1292013,
1292835,
1298771,
1306210,
1306271,
1306309,
1308080,
1311088,
1317697,
1320989,
},
["Repeatable Event - Dastardly Duos - Mob - Widget - Survival Score (on player)"] = {
1227597,
},
["混亂聚合歡樂配發器"] = {
1227604,
},
["Energy Bar [DNT]"] = {
1227605,
1309059,
},
["虛空硬化歡樂配發器"] = {
1227607,
},
["[DNT] Kill Credit - Javelin Sharpened"] = {
1227614,
},
["[DNT] Legendary Cloak Talent Config"] = {
1227617,
},
["Repeatable Event - Dastardly Duos - Grant Credit - Win"] = {
1227620,
},
["[DNT] Exclude Summon"] = {
1227634,
},
["驅趕陸行鷹"] = {
1227643,
1233791,
},
["Cosmetic - Small Explosion [DNT]"] = {
1227644,
},
["combat target: Rutaani (DNT)"] = {
1227645,
},
["Mite Kill Credit [DNT]"] = {
1227648,
},
["開始儀式階段"] = {
1227649,
1227969,
},
["Summon Mite Big Boys [DNT]"] = {
1227653,
},
["Trigger IGC [DNT]"] = {
1227654,
},
["Summon Mite [DNT]"] = {
1227655,
},
["Conversation: Payoff [DNT]"] = {
1227657,
},
["虛無領主之拳"] = {
1227659,
1227663,
1227864,
1243053,
1243054,
1243056,
1243057,
1252103,
},
["Cosmetic - Ward [DNT]"] = {
1227664,
},
["[DNT] Q05 Power Bar"] = {
1227670,
},
["搬運木箱納迦（站立）"] = {
1227678,
},
["卡爾的篩選"] = {
1227679,
1227697,
1227701,
1227937,
1227938,
},
["[DNT] Dissolve Out"] = {
1227680,
},
["飢渴斬擊"] = {
1227681,
1227682,
},
["裂片猛擊封鎖者"] = {
1227683,
},
["[DNT] Kill Credit - Wood Chopped"] = {
1227687,
},
["火爆寂滅"] = {
1227688,
1227705,
1227757,
1227761,
1227763,
1227766,
1227780,
1229334,
1229379,
1233991,
1233993,
1234011,
1234012,
1235150,
1235152,
},
["絲線猛襲"] = {
1227689,
},
["Entangling Roots Casting [DNT]"] = {
1227693,
},
["[DNT] Kill Credit - Javelin Placed"] = {
1227706,
},
["塗抹龍鷹燼油"] = {
1227708,
1227709,
1227711,
},
["聚合虛無之翼"] = {
1227734,
1227891,
1227898,
},
["[DNT] Cosmetic - Coal Visual"] = {
1227717,
},
["Greater Alndust Spawn Spell [DNT]"] = {
1227718,
},
["鬼靈形態"] = {
1227721,
1229378,
},
["施加艾恩之塵"] = {
1227725,
},
["[DNT] Cosmetic Light"] = {
1227726,
},
["甬道之門"] = {
1227890,
1227899,
1230367,
1230806,
1230808,
1233319,
1233363,
1233373,
1234803,
1239568,
1239573,
1239576,
1239580,
1239638,
1239639,
1240107,
1240149,
1240589,
1241130,
1247095,
1247630,
1247631,
1247697,
1247700,
1247704,
1247706,
1247707,
1247708,
1249898,
1249899,
1249900,
1249901,
1249902,
1250249,
1250250,
1251035,
1300340,
1301301,
1301630,
1301632,
},
["Conversation Aura: Talk/Salute [DNT]"] = {
1227731,
},
["Stun DR Tracker"] = {
1227732,
},
["聖焰之喚"] = {
1227740,
1227771,
},
["[DNT] Dismiss Summon"] = {
1227741,
},
["[DNT] Breadcrumb Questgiver Spawn Aura"] = {
1227743,
},
["[DNT] Shortsighted Darkness"] = {
1227744,
1239320,
},
["Pinging Guards [DNT]"] = {
1227762,
},
["Customer Controller - Alliance [DNT]"] = {
1227764,
},
["[DNT] Despawn Instantly"] = {
1227770,
},
["Prey Hunt Meter - Stacks [DNT]"] = {
1227773,
1230201,
1231135,
},
["Energy Controller 2 [DNT]"] = {
1227775,
},
["秘法暴走"] = {
1233978,
},
["[DNT] Void Debuffed"] = {
1227788,
},
["光木強化"] = {
1227797,
},
["Player Adverts (DNT)"] = {
1227801,
},
["[DNT] Material Collection - TEST POINTS"] = {
1227802,
},
["結束並結算"] = {
1227822,
},
["[DNT] [AUTOGEN] Add Decor 749 To Storage"] = {
1227824,
},
["[DNT] [AUTOGEN] Add Decor 750 To Storage"] = {
1227825,
},
["[DNT] [AUTOGEN] Add Decor 752 To Storage"] = {
1227827,
},
["[DNT] [AUTOGEN] Add Decor 753 To Storage"] = {
1227828,
},
["[DNT] [AUTOGEN] Add Decor 754 To Storage"] = {
1227829,
},
["[DNT] [AUTOGEN] Add Decor 755 To Storage"] = {
1227830,
},
["[DNT] [AUTOGEN] Add Decor 756 To Storage"] = {
1227831,
},
["[DNT] [AUTOGEN] Add Decor 757 To Storage"] = {
1227832,
},
["[DNT] [AUTOGEN] Add Decor 758 To Storage"] = {
1227833,
},
["顧客想要飲料"] = {
1228159,
1240302,
},
["[DNT] [AUTOGEN] Add Decor 760 To Storage"] = {
1227835,
},
["[DNT] [AUTOGEN] Add Decor 761 To Storage"] = {
1227836,
},
["[DNT] [AUTOGEN] Add Decor 762 To Storage"] = {
1227837,
},
["[DNT] [AUTOGEN] Add Decor 763 To Storage"] = {
1227839,
},
["[DNT] [AUTOGEN] Add Decor 764 To Storage"] = {
1227840,
},
["[DNT] [AUTOGEN] Add Decor 765 To Storage"] = {
1227841,
},
["[DNT] [AUTOGEN] Add Decor 767 To Storage"] = {
1227843,
},
["[DNT] [AUTOGEN] Add Decor 769 To Storage"] = {
1227845,
},
["[DNT] [AUTOGEN] Add Decor 770 To Storage"] = {
1227853,
},
["[DNT] [AUTOGEN] Add Decor 482 To Storage"] = {
1227854,
},
["[DNT] [AUTOGEN] Add Decor 483 To Storage"] = {
1227855,
},
["[DNT] [AUTOGEN] Add Decor 484 To Storage"] = {
1227856,
},
["[DNT] [AUTOGEN] Add Decor 487 To Storage"] = {
1227857,
},
["[DNT] [AUTOGEN] Add Decor 488 To Storage"] = {
1227858,
},
["[DNT] [AUTOGEN] Add Decor 492 To Storage"] = {
1227859,
},
["[DNT] [AUTOGEN] Add Decor 493 To Storage"] = {
1227860,
},
["[DNT] [AUTOGEN] Add Decor 771 To Storage"] = {
1227861,
},
["[DNT] [AUTOGEN] Add Decor 772 To Storage"] = {
1227862,
},
["[DNT] [AUTOGEN] Add Decor 773 To Storage"] = {
1227863,
},
["過剩物質"] = {
1227865,
1227866,
1228206,
},
["[DNT] Arcane Holo Cosmetic"] = {
1227869,
},
["與卡爾交談"] = {
1227872,
},
["11.1.7 Lorewalking - Elves - Sunwell Visual (AS)"] = {
1227873,
},
["Test Cone Explosion 2 Not USED"] = {
1227877,
},
["混亂震懾波"] = {
1227881,
},
["聖物光束"] = {
1227893,
1228101,
1228102,
},
["[DNT] East Stave Spawngroup Event"] = {
1227903,
},
["[DNT] Central Stave Spawngroup Event"] = {
1227905,
},
["[DNT] West Stave Spawngroup Event"] = {
1227906,
},
["[DNT] Stun"] = {
1227908,
1231190,
},
["基本天空騎術"] = {
1227912,
},
["虛無死亡"] = {
1227913,
},
["食物處理機3000型"] = {
1227923,
1227925,
1227932,
1227936,
},
["[DNT] Bronze Teleport Visual"] = {
1227924,
},
["奧紋布卷"] = {
1227926,
},
["鉤爪繩"] = {
1227927,
1227934,
},
["倖存的船員"] = {
1227929,
},
["源途之行"] = {
1227930,
1227931,
1228145,
1260226,
1260227,
1266797,
1307042,
},
["奧織"] = {
1227935,
1227943,
},
["Test Spell 3 [DNT]"] = {
1227939,
},
["teleport (DNT)"] = {
1227941,
1228522,
1287515,
1287560,
},
["Test Spell 4 [DNT]"] = {
1227942,
1283444,
},
["碎魚伏擊"] = {
1227945,
},
["Matrean Name Override [DNT]"] = {
1227949,
},
["召喚哈拉尼爾坐騎"] = {
1227957,
1227960,
},
["面具狀態"] = {
1227959,
},
["艾恩之塵投擲"] = {
1227965,
},
["轟炸任務UI"] = {
1227966,
},
["重置哈拉尼爾坐騎"] = {
1227968,
1286534,
},
["攜帶虛無裂片"] = {
1227972,
1227973,
1227974,
1240751,
},
["Blood Knight - Common A [DNT]"] = {
1227976,
},
["Farstrider - Common B [DNT]"] = {
1227977,
},
["Blood Knight - Epic [DNT]"] = {
1227978,
},
["Blood Knight - Rare [DNT]"] = {
1227979,
},
["Blood Knight - Uncommon [DNT]"] = {
1227980,
},
["Farstrider - Common A [DNT]"] = {
1227981,
},
["Blood Knight - Common B [DNT]"] = {
1227982,
},
["Farstrider - Epic [DNT]"] = {
1227983,
},
["Farstrider - Rare [DNT]"] = {
1227984,
},
["Farstrider - Uncommon [DNT]"] = {
1227985,
},
["Shadow - Common A [DNT]"] = {
1227986,
},
["Shadow - Common B [DNT]"] = {
1227987,
},
["Shadow - Epic [DNT]"] = {
1227988,
},
["Shadow - Rare [DNT]"] = {
1227989,
},
["Shadow - Uncommon [DNT]"] = {
1227990,
},
["Magister - Weekly Complete [DNT]"] = {
1227992,
},
["看起來不錯"] = {
1227993,
},
["[DNT] [AUTOGEN] Add Decor 825 To Storage"] = {
1227994,
},
["[DNT] [AUTOGEN] Add Decor 826 To Storage"] = {
1227995,
},
["[DNT] [AUTOGEN] Add Decor 827 To Storage"] = {
1227996,
},
["Start Conversation + Send Event if Condition is True[DNT]"] = {
1227999,
1244952,
1245290,
1249032,
1263302,
},
["[DNT] Quest Push: Create a Neighborhood"] = {
1228012,
},
["加入粉塵 - 左邊"] = {
1228013,
},
["在左邊加入粉塵"] = {
1228014,
},
["加入更多"] = {
1228015,
1228018,
1228022,
},
["加入超多"] = {
1228016,
1228019,
1228023,
},
["在中間加入粉塵"] = {
1228017,
},
["加入粉塵 - 中間"] = {
1228020,
},
["在右邊加入粉塵"] = {
1228021,
},
["加入粉塵 - 右邊"] = {
1228024,
},
["收集器充能"] = {
1228027,
},
["站在符文上"] = {
1228029,
},
["[DNT] Legion Remix Designer"] = {
1228039,
},
["Override Spell Testing"] = {
1228040,
},
["Override Spell Testing 2"] = {
1228041,
},
["[DNT] RP Battlecry"] = {
1228042,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - High Score"] = {
1228057,
},
["無縛憤怒"] = {
1228059,
1228069,
1228070,
1228144,
1240194,
1240215,
1240260,
1245693,
1270444,
1270448,
1270449,
1270476,
},
["日炎絲綢卷"] = {
1228060,
},
["日炎絲織"] = {
1228062,
1228064,
},
["Invite Rep Script [DNT]"] = {
1228071,
},
["Void Confluence [DNT]"] = {
1228073,
},
["奧核射線"] = {
1228081,
},
["[DNT] Artifact Swap"] = {
1228078,
},
["Maintain Arator Guardian [DNT]"] = {
1228087,
},
["Summon Arator [DNT]"] = {
1228092,
},
["Summon Mel [DNT]"] = {
1228093,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Last Score"] = {
1228094,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Cap"] = {
1228096,
},
["Exclusion Aura [DNT]"] = {
1228097,
},
["Bonus Token [DNT]"] = {
1228104,
},
["指示守護者"] = {
1228106,
1248598,
1249172,
1258567,
1265597,
},
["影響"] = {
1228107,
},
["虛空破壞者"] = {
1228114,
1228115,
1228156,
1236873,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Gear"] = {
1228124,
},
["Kill Credit to Player (DNT)"] = {
1228125,
},
["錘暴"] = {
1228126,
1228127,
1261645,
1261652,
1310309,
},
["可重複事件 - 殘虐雙煞 - 領獎台 - 選擇指標 - 最高分數"] = {
1228137,
},
["可重複事件 - 殘虐雙煞 - 領獎台 - 選擇指標 - 上一場的分數"] = {
1228138,
},
["放生鱷魚"] = {
1228146,
},
["Blood Elf Hold Clipboard/notes/paper [DNT]"] = {
1228153,
},
["Entropic Conjunction Previs NOT USED"] = {
1228154,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Average iLvl"] = {
1228157,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Average iLvl"] = {
1228158,
},
["靜默暴風"] = {
1228166,
},
["群居害蟲"] = {
1228172,
},
["[DNT] Dummy Aura - Brew Obtained"] = {
1228175,
1240301,
},
["紫色泥媒"] = {
1228204,
},
["集體重力"] = {
1228207,
1247217,
1247218,
},
["星界收割"] = {
1228209,
1228210,
1229049,
1229177,
},
["聖焰之歌"] = {
1228226,
},
["[DNT] Wrapper Viewed"] = {
1228227,
},
["開啟以太箱子"] = {
1228235,
},
["[DNT] Hidden: Winds of Mysterious Fortune - Rep"] = {
1228236,
},
["[DNT] Hidden: Winds of Mysterious Fortune - XP"] = {
1228239,
},
["Ping Guardian - Mel [DNT]"] = {
1228240,
},
["Ping Guardian - Arator [DNT]"] = {
1228241,
},
["Construct Name Override [DNT]"] = {
1228244,
},
["[DNT] Fishing Channel"] = {
1228261,
1303846,
},
["王之飢渴"] = {
1231142,
1231150,
},
["[DNT] Update Preferences"] = {
1228272,
1228377,
1228378,
1241615,
1241616,
1241617,
1241618,
1241619,
1241620,
1241621,
1241622,
1241623,
1241634,
1241635,
1241636,
1241637,
1241638,
1241639,
},
["放置裂片"] = {
1228273,
},
["碰撞"] = {
1228292,
1247198,
},
["甬道石"] = {
1228297,
},
["魚爆"] = {
1228301,
},
["隱藏在視線中"] = {
1228305,
},
["再同調"] = {
1228306,
},
["呼喚巨鷹"] = {
1228313,
},
["地動斷層"] = {
1228314,
1228319,
},
["Void Cosmetic - Stage 1"] = {
1228322,
},
["Event send if Condition Met [DNT]"] = {
1228324,
1229389,
1230280,
1230585,
1245764,
1247418,
1270435,
1270678,
1270699,
},
["夜暮激戰事件"] = {
1228329,
},
["虛無之狂"] = {
1228345,
},
["莫測打擊"] = {
1228348,
1228351,
1228354,
},
["11.1 Character Cleanup Action  - Brann Bronzebeard Season 1 -> Season 2 Faction Standing Rollover"] = {
1228350,
},
["狩獵量表"] = {
1228352,
1228508,
1228524,
1230208,
1230212,
1230256,
1230257,
1231136,
1231641,
1231676,
},
["Conversation: Accept [DNT]"] = {
1228353,
1270543,
},
["源質之拳"] = {
1228356,
1228357,
1228358,
},
["[DNT] [AUTOGEN] Add Decor 837 To Storage"] = {
1228359,
},
["[DNT] [AUTOGEN] Add Decor 838 To Storage"] = {
1228360,
},
["[DNT] [AUTOGEN] Add Decor 839 To Storage"] = {
1228361,
},
["[DNT] [AUTOGEN] Add Decor 840 To Storage"] = {
1228362,
},
["維斯托的背包"] = {
1228383,
},
["奧姆斯托的背包"] = {
1228384,
},
["(WIP) Channel: Ogre, Cosmic Void Hands [DNT]"] = {
1228432,
},
["共鳴易傷"] = {
1228458,
},
["獵物量表"] = {
1228461,
1231638,
},
["Void Cosmetic - Stage 2"] = {
1228464,
},
["共鳴引爆"] = {
1228465,
},
["Void Cosmetic - Stage 3"] = {
1228469,
},
["裝備旋刃"] = {
1228474,
},
["Cosmetic Knockback"] = {
1228475,
},
["PvP - Racial + PvP Trinket Shared Trigger (Healers)"] = {
1228476,
},
["開啟虛無傳送門"] = {
1228477,
1251202,
1280018,
},
["[DNT] Maintain Invis Vehicle Summon"] = {
1228481,
},
["[DNT] Invis Vehicle Summon"] = {
1228482,
1229688,
},
["[DNT] Ride Vehicle - Current Target"] = {
1228485,
},
["西方傳送器"] = {
1228488,
},
["[DNT] Wagon Bot Aura (Founder's Point)"] = {
1228491,
},
["[DNT] Terminas Grab Visual"] = {
1228494,
1234910,
},
["召喚絲琦波斯"] = {
1228496,
},
["定位獵物"] = {
1228498,
1228499,
1289356,
},
["[DNT] Material Collection - Small"] = {
1228515,
},
["裂隙保衛者"] = {
1228518,
},
["[DNT] Material Collection - Medium"] = {
1228519,
},
["[DNT] Material Collection - Large"] = {
1228520,
},
["[DNT] Material Collection - Tiny"] = {
1228521,
},
["[DNT] Machine visual"] = {
1228523,
},
["[DNT] Play Scene - Adarus kicked through Portal"] = {
1228527,
},
["東方傳送器"] = {
1228530,
},
["偵測阿達魯斯 - 踢飛！"] = {
1228731,
},
["Repeatable Event - Dastardly Duos - Mob - Widget - Survival Bonus (on player)"] = {
1228797,
},
["鮮亮亞麻布卷"] = {
1228939,
},
["灌能鮮亮亞麻布卷"] = {
1228940,
},
["鮮亮亞麻繃帶"] = {
1228941,
},
["殉難者之冠"] = {
1228942,
},
["殉難者手套"] = {
1228943,
},
["殉難者裹腰"] = {
1228944,
},
["殉難者束腕"] = {
1228945,
},
["殉難者法衣"] = {
1228946,
},
["殉難者護腿"] = {
1228947,
},
["殉難者軟靴"] = {
1228948,
},
["殉難者披肩"] = {
1228949,
},
["擁護者絲綢罩氅"] = {
1228950,
},
["典雅頭盔"] = {
1228951,
},
["典雅手套"] = {
1228952,
},
["典雅腰帶"] = {
1228953,
},
["典雅腕帶"] = {
1228954,
},
["典雅長袍"] = {
1228955,
},
["典雅束褲"] = {
1228956,
},
["典雅軟靴"] = {
1228957,
},
["典雅披風"] = {
1228958,
},
["典雅護肩"] = {
1228959,
},
["日炎絲綢內襯"] = {
1230364,
1286623,
},
["奧紋內襯"] = {
1229511,
1230205,
},
["鮮亮亞麻鍊金圍裙"] = {
1228968,
},
["主廚的鮮亮亞麻烹飪冠帽"] = {
1228969,
},
["鮮亮亞麻附魔帽"] = {
1228970,
},
["鮮亮亞麻釣魚帽"] = {
1228971,
},
["鮮亮亞麻採藥帽"] = {
1228972,
},
["鮮亮亞麻裁縫長袍"] = {
1228973,
},
["奧紋法術絲線"] = {
1229450,
1229452,
},
["鮮亮亞麻法術絲線"] = {
1228976,
},
["灌能鮮亮亞麻背包"] = {
1228977,
},
["鮮亮亞麻材料背袋"] = {
1228978,
},
["奧紋材料背包"] = {
1228979,
},
["日炎絲綢背包"] = {
1228980,
},
["日炎護腕"] = {
1228981,
},
["日炎披風"] = {
1228982,
},
["日炎足靴"] = {
1228983,
},
["奧紋披風"] = {
1228985,
},
["奧紋足靴"] = {
1228986,
},
["[DNT] Material Creation - Medium"] = {
1229014,
1229015,
1229024,
1229026,
1251528,
1258045,
1258054,
1258242,
1258243,
},
["結界破除"] = {
1229017,
1229018,
1229019,
1229020,
1229021,
},
["[DNT] Material Creation - Large"] = {
1229028,
1229029,
1229030,
1229031,
1258046,
1258055,
1258244,
1258245,
},
["啪！"] = {
1229032,
},
["Visible Credit [DNT]"] = {
1229035,
},
["[DNT] Kill Credit: Garrison Mission"] = {
1229042,
},
["[DNT] Distance Tracker (Periodic)/Detector Quest"] = {
1229046,
},
["[DNT] [AUTOGEN] Add Decor 848 To Storage"] = {
1229048,
},
["觸發結界"] = {
1229055,
1229244,
1231892,
},
["[DNT] [AUTOGEN] Add Decor 854 To Storage"] = {
1229056,
},
["[DNT] [AUTOGEN] Add Decor 855 To Storage"] = {
1229057,
},
["[DNT] [AUTOGEN] Add Decor 856 To Storage"] = {
1229058,
},
["[DNT] [AUTOGEN] Add Decor 857 To Storage"] = {
1229059,
},
["[DNT] [AUTOGEN] Add Decor 858 To Storage"] = {
1229060,
},
["[DNT] [AUTOGEN] Add Decor 859 To Storage"] = {
1229061,
},
["[DNT] [AUTOGEN] Add Decor 860 To Storage"] = {
1229062,
},
["[DNT] [AUTOGEN] Add Decor 861 To Storage"] = {
1229063,
},
["[DNT] [AUTOGEN] Add Decor 862 To Storage"] = {
1229064,
},
["[DNT] [AUTOGEN] Add Decor 863 To Storage"] = {
1229065,
},
["[DNT] [AUTOGEN] Add Decor 864 To Storage"] = {
1229066,
},
["[DNT] Tracker Ping"] = {
1229072,
},
["[DNT] Ping From Player - 30yd"] = {
1229082,
},
["[DNT] In My Neighborhood (Maintain Aura)"] = {
1229083,
},
["[DNT] [AUTOGEN] Add Decor 866 To Storage"] = {
1229117,
},
["[DNT] Scrying Vehicle Flight Aura"] = {
1229168,
},
["交出儀式匕首"] = {
1229174,
},
["[DNT] Scoreboard - End - UIToast"] = {
1229176,
1253233,
1273114,
1273115,
1273116,
1280008,
1280009,
1280010,
1283455,
1283462,
1283464,
1283466,
},
["傳送器完成"] = {
1229178,
},
["[DNT] Void Teleport Out"] = {
1229179,
1250252,
},
["傳送器變形"] = {
1229183,
},
["以太能量轉換器"] = {
1229185,
1229186,
1229187,
1229188,
1230900,
1230912,
1230935,
1233899,
1233940,
1233949,
},
["微量法力眼鏡"] = {
1229189,
1229190,
1229191,
1229192,
1232121,
1232205,
1233377,
1233455,
1233456,
1233457,
1233458,
1233654,
1233655,
1233656,
},
["搞怪裝置"] = {
1229193,
1229194,
1229195,
1229196,
1231109,
1233898,
1233938,
1233948,
},
["哈塔朗"] = {
1229197,
1229198,
1229199,
1229200,
1233109,
1233224,
1233270,
1233271,
1233273,
1233659,
1233660,
1233661,
},
["虛空重疊矩陣"] = {
1229201,
1229202,
1229203,
1229204,
1231216,
1231218,
1231219,
1231263,
1234847,
1234848,
1234849,
},
["時間減速水晶"] = {
1229209,
1229210,
1229211,
1229212,
1230309,
1230586,
1230588,
1233897,
1233937,
1233947,
},
["破損的禦盾"] = {
1229213,
1229214,
1229215,
1229216,
1230148,
1230166,
1233896,
1233936,
1233946,
},
["音訊強化水晶"] = {
1229217,
1229218,
1229219,
1229220,
1229461,
1233895,
1233935,
1233945,
},
["順風導體"] = {
1229221,
1229222,
1229223,
1229224,
1229261,
1233894,
1233933,
1233942,
1315490,
1315491,
1315493,
1315495,
},
["[DNT] Scrying Vehicle Departure Teleport"] = {
1229227,
1258273,
},
["墨汁隱身"] = {
1229229,
},
["指示雷歐娜 - Q02 - 任務接受對話2.指示"] = {
1229231,
},
["指示雷歐娜 - Q02 - 任務接受對話1.延遲掩護"] = {
1229232,
},
["Override [DNT]"] = {
1229234,
1231814,
1231818,
1231821,
1231824,
1232113,
1256891,
1257059,
1257061,
1270966,
1271686,
},
["耗盡結界破除裝置"] = {
1229235,
1232114,
},
["[DNT] Ping - Close to Large Traveler"] = {
1229237,
},
["[DNT] Scoreboard - Points - Basic Nodes"] = {
1229238,
},
["[DNT] Ping - Closer to Large Traveler"] = {
1229239,
},
["[DNT] Scoreboard - Points - Large Materials"] = {
1229240,
},
["[DNT] Ping - Closest to Large Traveler"] = {
1229242,
},
["預先吃飽"] = {
1229243,
},
["Ping Leona - Q02 - Boss Area Conversation - Ping (SMART)"] = {
1229245,
},
["神聖充能"] = {
1229246,
1229247,
},
["Rune Visual [DNT]"] = {
1229256,
},
["[DNT] RESET - Points, Player Scores"] = {
1229258,
},
["[DNT] Avoid The Road"] = {
1229260,
},
["[DNT] RESET - Points, Public Contribution Trackers"] = {
1229263,
1243538,
},
["豐足祝福"] = {
1229266,
1229501,
1229681,
1276576,
1289575,
},
["[DNT] Apply large traveler triggers"] = {
1229267,
},
["以太輕風"] = {
1229270,
},
["[DNT] Arathi Armor"] = {
1229285,
},
["Thief Appears [DNT]"] = {
1229287,
},
["Stopped [DNT]"] = {
1229290,
},
["[DNT] Brain Channel - Wave Anim - 3 sec"] = {
1229292,
},
["Stopping [DNT]"] = {
1229294,
},
["聖焰輝光獎勵"] = {
1229302,
1229303,
1229304,
},
["[DNT]Ethereal Spawn anim"] = {
1229309,
},
["Rumbling Ground Visual"] = {
1229314,
},
["[DNT] Doomhammer Kills Lothar RTC"] = {
1229315,
},
["青銅幣"] = {
1229352,
1229353,
1229354,
},
["獵物氣味"] = {
1229364,
},
["[DNT] Target Check Ping"] = {
1229365,
},
["[DNT] Accept Wrapper"] = {
1229367,
},
["[DNT] Abandon Wrapper"] = {
1229368,
},
["Summon Track [DNT]"] = {
1229373,
},
["單鍵技能輔助"] = {
1229376,
},
["引導：擊昏吞食"] = {
1229386,
},
["Prey Teleport - Zul Aman - Bear Loa Shrine [DNT]"] = {
1229388,
},
["布萊恩"] = {
1229390,
},
["[DNT] Remix Credit - Garrison"] = {
1229408,
},
["Tracking Aura - Serving [DNT]"] = {
1229414,
1240298,
},
["萬眾焦點"] = {
1229421,
},
["萬眾焦點（級別2）"] = {
1229422,
},
["萬眾焦點（級別3）"] = {
1229424,
},
["[DNT] 12.0 Blacksmithing Recipe Spell Template"] = {
1229427,
},
["為行走而生"] = {
1229445,
},
["為行走而生（級別2）"] = {
1229447,
},
["為行走而生（級別3）"] = {
1229448,
},
["為行走而生（級別4）"] = {
1229449,
},
["無敗之境"] = {
1229455,
},
["無敗之境（2次）"] = {
1229458,
},
["無敗之境（3次）"] = {
1229459,
},
["洞穴裂片光束"] = {
1229460,
},
["Travelling Merchant [DNT]"] = {
1229464,
},
["做得更好！"] = {
1229467,
},
["Stopped - Blocker Aura [DNT]"] = {
1229470,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest - Yards"] = {
1229477,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Yards"] = {
1229478,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest - Spotlight Time"] = {
1229479,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Spotlight Time"] = {
1229480,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest - Score per ilvl"] = {
1229481,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest Survival Run"] = {
1229482,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Survival Run"] = {
1229483,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest Score per ilvl"] = {
1229484,
},
["Ping Leona - Q07 - Adarus Kicked - Ritual Complete 1. Delay Cover"] = {
1229486,
},
["Ping Leona - Q07 - Adarus Kicked - Ritual Complete 2. Ping"] = {
1229489,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest - Score per ilvl"] = {
1229490,
},
["[DNT] Remix Credit - Troops"] = {
1229491,
},
["可重複事件 - 殘虐雙煞 - 領獎台 - 選擇指標 - 最長生存長度"] = {
1229492,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest Time in Spotlight"] = {
1229493,
},
["可重複事件 - 殘虐雙煞 - 領獎台 - 選擇指標 - 最高碼數"] = {
1229494,
},
["[DNT] Remix Credit - Turn In Wrapper"] = {
1229495,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Time in Spotlight"] = {
1229496,
},
["可重複事件 - 殘虐雙煞 - 領獎台 - 選擇指標 - 最新碼數"] = {
1229497,
},
["[DNT] Remix Credit - Tech Tree"] = {
1229498,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Survival Length"] = {
1229499,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Score per ilvl"] = {
1229500,
},
["加速生成"] = {
1229502,
1230088,
1230094,
},
["爆發的蜘蛛卵"] = {
1229507,
},
["豐足增益效果 - 控制器"] = {
1229514,
},
["日祝鐵匠之錘"] = {
1229598,
},
["日祝製皮師小刀"] = {
1229599,
},
["日祝剝皮小刀"] = {
1229600,
},
["日祝斧鎬"] = {
1229601,
},
["日祝鐮刀"] = {
1229602,
},
["日祝鐵匠工具箱"] = {
1229603,
},
["日祝製皮師工具組"] = {
1229604,
},
["日祝針線組"] = {
1229605,
},
["薩拉斯鐵匠之錘"] = {
1229606,
},
["薩拉斯製皮師小刀"] = {
1229607,
},
["薩拉斯剝皮小刀"] = {
1229608,
},
["薩拉斯斧鎬"] = {
1229609,
},
["薩拉斯鐮刀"] = {
1229610,
},
["薩拉斯鐵匠工具箱"] = {
1229611,
},
["薩拉斯製皮師工具組"] = {
1229612,
},
["薩拉斯針線組"] = {
1229613,
},
["花鑄重斧"] = {
1229614,
},
["曦鑄裂斧"] = {
1229615,
},
["曦鑄戰爭釘錘"] = {
1229616,
},
["花鑄指虎"] = {
1229617,
},
["曦鑄長刃"] = {
1229618,
},
["曦鑄鋒刃"] = {
1229619,
},
["曦鑄儀式小刀"] = {
1229620,
},
["血淬護手"] = {
1229621,
},
["血淬肩鎧"] = {
1229622,
},
["血淬護腕"] = {
1229623,
},
["血淬護腿"] = {
1229624,
},
["血淬鋼盔"] = {
1229625,
},
["血淬壁壘"] = {
1229626,
},
["血淬巨腰帶"] = {
1229627,
},
["血淬胸鎧"] = {
1229628,
},
["血淬護脛"] = {
1229629,
},
["遠行者砍斧"] = {
1229646,
},
["破法者最後通諜"] = {
1229656,
},
["破法者戰刃"] = {
1229657,
},
["破法者之刃"] = {
1229658,
},
["遠行者慈悲"] = {
1229659,
},
["破法者決心"] = {
1229660,
},
["破法者披肩"] = {
1229661,
},
["破法者護腕"] = {
1229662,
},
["破法者腿甲"] = {
1229663,
},
["破法者頭罩"] = {
1229664,
},
["破法者責難"] = {
1229665,
},
["破法者束腰"] = {
1229666,
},
["破法者庇護"] = {
1229667,
},
["破法者軍靴"] = {
1229668,
},
["Random Cone Missiles [DNT]"] = {
1229669,
},
["[DNT] Key Consumed Cosmetic"] = {
1229675,
},
["[DNT] Material Orb - Invis Aura"] = {
1229676,
1251544,
},
["[DNT] Debug Out Of Intermission"] = {
1229687,
},
["[DNT] Arena Phase Transition - IN - Active"] = {
1229703,
},
["可重複事件 - 殘虐雙煞 - 領獎台 - 選擇指標 - 最新 - 物品等級"] = {
1229706,
},
["[DNT] Phase Transition - Pt 03d - AICast Conversation"] = {
1229711,
},
["[DNT] Bonus Obj C - Runaway Squash"] = {
1229721,
1242525,
1242559,
1243511,
},
["[DNT] Boss Taunt"] = {
1229722,
},
["[DNT] Exit - Kick Out Sequence"] = {
1229723,
1229724,
1229725,
1229726,
1242706,
1242707,
1242708,
1242872,
1242873,
1243531,
1243532,
1243533,
1251346,
1251347,
1251348,
1279079,
1285955,
1286199,
1289572,
1292060,
1312193,
1312194,
1312196,
1312197,
},
["[DNT] Bubble Attack Missile"] = {
1229727,
},
["[DNT] Bone Bunny Visual"] = {
1229731,
},
["[DNT] AoE Taunt"] = {
1229732,
},
["光綻感染"] = {
1229735,
1229943,
1253826,
1254038,
},
["Block [DNT]"] = {
1229740,
},
["奧紋洞察"] = {
1229746,
},
["Ping (DNT)"] = {
1229747,
1234019,
1246333,
1246505,
1249191,
},
["[DNT] Energy Color"] = {
1229749,
},
["及時傳送門維護"] = {
1229751,
},
["[DNT] 12.0 Inscription Recipe Spell Template"] = {
1229752,
},
["歌唱齒輪"] = {
1229755,
},
["靈魂扣鏈"] = {
1229853,
},
["發光匯流"] = {
1229855,
},
["上油榫輪"] = {
1229857,
},
["慣常榫輪"] = {
1229858,
},
["熔焊榫輪"] = {
1229859,
},
["不滅核心縮放眼罩"] = {
1229862,
},
["不滅核心遮陽鏡"] = {
1229863,
},
["不滅核心偵察鏡"] = {
1229864,
},
["不滅核心護目鏡"] = {
1229865,
},
["不滅核心腕閂"] = {
1229866,
},
["不滅核心束腕"] = {
1229867,
},
["不滅核心鍊甲護腕"] = {
1229868,
},
["不滅核心齒輪砝碼"] = {
1229869,
},
["蒼穹飾羽眼罩"] = {
1229870,
},
["蒼穹飾羽光學鏡"] = {
1229871,
},
["蒼穹飾羽護目罩"] = {
1229872,
},
["蒼穹飾羽遮陽盔"] = {
1229873,
},
["蒼穹飾羽絲質腕輪"] = {
1229874,
},
["蒼穹飾羽手環"] = {
1229875,
},
["蒼穹飾羽手鐲"] = {
1229876,
},
["蒼穹飾羽護腕"] = {
1229877,
},
["蒼穹飾羽軟鞋"] = {
1229878,
},
["蒼穹飾羽跑鞋"] = {
1229879,
},
["蒼穹飾羽重靴"] = {
1229880,
},
["蒼穹飾羽踏靴"] = {
1229881,
},
["奎爾多雷布甲護目鏡"] = {
1229882,
},
["奎爾多雷皮甲光學鏡"] = {
1229883,
},
["奎爾多雷鎖甲罩氅"] = {
1229884,
},
["奎爾多雷面甲"] = {
1229885,
},
["奎爾多雷絲質腕輪"] = {
1229886,
},
["奎爾多雷手環"] = {
1229887,
},
["奎爾多雷手鐲"] = {
1229888,
},
["奎爾多雷護腕"] = {
1229889,
},
["奎爾多雷軟鞋"] = {
1229890,
},
["奎爾多雷跑鞋"] = {
1229891,
},
["奎爾多雷重靴"] = {
1229892,
},
["奎爾多雷踏靴"] = {
1229893,
},
["辛多雷頭燈"] = {
1229894,
},
["遠行者業餘釣竿"] = {
1229895,
},
["拾荒者萬用工具"] = {
1229896,
},
["辛多雷鍍金硬帽"] = {
1229897,
},
["遠行者鉗子"] = {
1229898,
},
["遠行者岩石背袋"] = {
1229899,
},
["遠行者裁剪刀"] = {
1229900,
},
["拾荒者垃圾面甲"] = {
1229901,
},
["辛多雷釣手釣竿"] = {
1229902,
},
["渦輪拾荒者萬用工具"] = {
1229903,
},
["遠行者硬帽"] = {
1229904,
},
["辛多雷鉗子"] = {
1229905,
},
["拾荒者大容量背包"] = {
1229906,
},
["辛多雷手剪"] = {
1229907,
},
["幸運鑰匙圈"] = {
1229916,
},
["旅行用梅帝"] = {
1229917,
},
["動能腳踝雷管"] = {
1229919,
1246303,
1246304,
1246305,
1246306,
1246307,
},
["『淡定小狗』修"] = {
1229921,
},
["『靈魂灼燒者』畢普"] = {
1229922,
},
["緊急靈魂連結"] = {
1229923,
},
["梅帝"] = {
1229924,
1286390,
},
["W-47CH看門狗"] = {
1229926,
1259647,
},
["奇怪的紅色按鈕"] = {
1229927,
},
["蟲洞產生器：奎爾薩拉斯"] = {
1229928,
},
["資源回收"] = {
1229930,
},
["[DNT] 12.0 Engineering Recipe Spell Template"] = {
1229931,
},
["不滅核心迅足"] = {
1229935,
},
["不滅核心縫合裹足"] = {
1229936,
},
["不滅核心渦輪鎖鍊"] = {
1229937,
},
["不滅核心上油鎧靴"] = {
1229938,
},
["赭色墨水"] = {
1230016,
},
["孟賽爾墨水"] = {
1230017,
},
["編典杜根草"] = {
1230018,
},
["靈魂密文"] = {
1230019,
},
["業餘桿麵棍"] = {
1230020,
},
["業餘鍊金師的混合節杖"] = {
1230021,
},
["業餘書記的羽毛筆"] = {
1230022,
},
["辛多雷桿麵棍"] = {
1230023,
},
["辛多雷鍊金師的混合節杖"] = {
1230024,
},
["辛多雷羽毛筆"] = {
1230025,
},
["薩拉斯鍛造概論"] = {
1230026,
},
["薩拉斯採礦概論"] = {
1230027,
},
["薩拉斯草藥學概論"] = {
1230028,
},
["薩拉斯珠寶設計概論"] = {
1230029,
},
["薩拉斯附魔概論"] = {
1230030,
},
["薩拉斯製皮概論"] = {
1230031,
},
["薩拉斯銘文學概論"] = {
1230032,
},
["薩拉斯裁縫概論"] = {
1230033,
},
["薩拉斯鍊金術概論"] = {
1230034,
},
["薩拉斯剝皮概論"] = {
1230035,
},
["薩拉斯工程學概論"] = {
1230036,
},
["薩拉斯速刃書狀"] = {
1230037,
},
["薩拉斯無雙書狀"] = {
1230038,
},
["薩拉斯和諧書狀"] = {
1230039,
},
["薩拉斯炎光書狀"] = {
1230040,
},
["薩拉斯閃焰書狀"] = {
1230041,
},
["薩拉斯極光書狀"] = {
1230042,
},
["梵陀符文：聖輝"] = {
1230050,
1276718,
1277389,
},
["動物看管者短棒"] = {
1230055,
},
["植物看管者拐杖"] = {
1230056,
},
["根莖守望者油燈"] = {
1230057,
},
["動物看管者的信任"] = {
1230058,
},
["艾恩哈拉尖頭杖"] = {
1230059,
},
["艾恩哈拉柺杖"] = {
1230060,
},
["艾恩哈拉燈籠"] = {
1230061,
},
["艾恩哈拉嫩枝弓"] = {
1230062,
},
["暗月主宰：鮮血"] = {
1230070,
},
["暗月主宰：腐爛"] = {
1230071,
},
["暗月主宰：狩獵"] = {
1230072,
},
["暗月主宰：虛無"] = {
1230073,
},
["暗月符印：鮮血"] = {
1230074,
},
["暗月符印：腐爛"] = {
1230075,
},
["暗月符印：狩獵"] = {
1230076,
},
["暗月符印：虛無"] = {
1230077,
},
["抄寫：虛無"] = {
1230078,
},
["銘刻：虛無"] = {
1230079,
},
["抄寫：腐爛"] = {
1230080,
},
["銘刻：腐爛"] = {
1230081,
},
["抄寫：狩獵"] = {
1230082,
},
["銘刻：狩獵"] = {
1230083,
},
["抄寫：鮮血"] = {
1230084,
},
["銘刻：鮮血"] = {
1230085,
},
["透過復原的筆記本施法"] = {
1230096,
1240764,
},
["[DNT] Hold Loop High Priority"] = {
1230103,
},
["行竊的奔走者"] = {
1230104,
},
["再評估"] = {
1230111,
},
["Void Portal Visual [DNT]"] = {
1230114,
1240461,
1240462,
1240650,
1240681,
},
["[DNT] Material Creation - Tiny"] = {
1230118,
1230119,
1230120,
1230121,
1258043,
1258050,
1258236,
1258237,
},
["召喚秘法異象"] = {
1230132,
},
["Test Aura [DNT]"] = {
1230141,
},
["召喚戴斯提恩"] = {
1230149,
},
["[DNT] Scoreboard - End - Calculation"] = {
1230152,
1253231,
},
["連續擊殺"] = {
1230153,
1230916,
},
["Void Beam - Between Wards 1 and 2 [DNT]"] = {
1230159,
},
["凡軀羸弱"] = {
1230168,
},
["戴斯提恩監護人光環"] = {
1230175,
},
["瑟迪絲監護人光環"] = {
1230176,
},
["絲琦波斯監護人光環"] = {
1230177,
},
["琪姿監護人光環"] = {
1230178,
},
["召喚瑟迪絲"] = {
1230182,
},
["召喚琪姿"] = {
1230184,
},
["[DNT] Periodic Summon Siphoid"] = {
1230192,
},
["[DNT] Summon Siphoid"] = {
1230193,
},
["[DNT] Update Phase"] = {
1230195,
},
["[DNT] Void Precast"] = {
1230204,
1234281,
1259632,
},
["[DNT] Dead Berserker Cosmetic"] = {
1230207,
},
["Create Trait Config"] = {
1230209,
1230210,
},
["[DNT] Void Frayed Hand"] = {
1230211,
},
["消耗賽維朗的符印"] = {
1230214,
},
["召喚哥布林獵人"] = {
1230220,
},
["實驗樣本"] = {
1230227,
},
["[DNT] Alleria Kill Arena Combatant"] = {
1230232,
},
["相位轉換P2 -> P1B"] = {
1230234,
},
["[DNT] Kill Arena Combatant - Periodic"] = {
1230235,
},
["法力熔爐移位裝置"] = {
1230238,
1230253,
1230274,
1230789,
1230790,
1230791,
1230792,
1232613,
1232614,
1235017,
1235018,
1243137,
1243138,
1244638,
1244640,
1248963,
1248965,
},
["校準結界"] = {
1230244,
},
["[DNT] Kill Arena Combatant - Damage"] = {
1230246,
},
["[DNT] Missile Impact Pt 01"] = {
1230248,
},
["[DNT] Alleria Kill Arena Combatant - Area"] = {
1230250,
},
["<DNT> Cancel Ward Aura"] = {
1230251,
},
["召喚半龍人喚能師"] = {
1230260,
},
["[DNT] Torentia Phase Aura"] = {
1230262,
},
["冰寒猛襲"] = {
1230272,
1230273,
},
["[DNT] Summon Beast"] = {
1230282,
1270252,
},
["北風"] = {
1230284,
},
["萃取費洛蒙"] = {
1230286,
},
["[DNT] Start Run"] = {
1230299,
},
["[DNT] Detective Mode"] = {
1230318,
},
["Void Beam - Between Wards 2 and 3 [DNT]"] = {
1230332,
},
["[DNT] Scry Ping Vehicle Visual"] = {
1230350,
},
["[DNT] Dummy Passenger Visual"] = {
1230354,
},
["[DNT] Vehicle Takeoff Leap"] = {
1230355,
},
["逃跑的平民"] = {
1230356,
1230363,
},
["[DNT] Face Random Direction"] = {
1230359,
},
["聖輝敏銳"] = {
1230366,
},
["[DNT] Pseudopod Cosmetic"] = {
1230368,
},
["迅速的橄欖石"] = {
1230437,
},
["致命的橄欖石"] = {
1230439,
},
["精湛的橄欖石"] = {
1230440,
},
["多用途的橄欖石"] = {
1230441,
},
["無瑕迅速的橄欖石"] = {
1230442,
},
["無瑕致命的橄欖石"] = {
1230443,
},
["無瑕精湛的橄欖石"] = {
1230444,
},
["無瑕多用途的橄欖石"] = {
1230445,
},
["迅速的青金石"] = {
1230446,
},
["致命的青金石"] = {
1230447,
},
["精湛的青金石"] = {
1230448,
},
["多用途的青金石"] = {
1230449,
},
["無瑕迅速的青金石"] = {
1230450,
},
["無瑕致命的青金石"] = {
1230451,
},
["無瑕精湛的青金石"] = {
1230452,
},
["無瑕多用途的青金石"] = {
1230453,
},
["迅速的紫水晶"] = {
1230454,
},
["致命的紫水晶"] = {
1230455,
},
["精湛的紫水晶"] = {
1230456,
},
["多用途的紫水晶"] = {
1230457,
},
["無瑕迅速的紫水晶"] = {
1230458,
},
["無瑕致命的紫水晶"] = {
1230459,
},
["無瑕精湛的紫水晶"] = {
1230460,
},
["無瑕多用途的紫水晶"] = {
1230461,
},
["迅速的石榴石"] = {
1230462,
},
["致命的石榴石"] = {
1230463,
},
["精湛的石榴石"] = {
1230464,
},
["多用途的石榴石"] = {
1230465,
},
["無瑕迅速的石榴石"] = {
1230466,
},
["無瑕致命的石榴石"] = {
1230467,
},
["無瑕精湛的石榴石"] = {
1230468,
},
["無瑕多用途的石榴石"] = {
1230469,
},
["特強的永歌鑽石"] = {
1258209,
},
["大地的永歌鑽石"] = {
1258210,
},
["萬花筒稜石"] = {
1230474,
},
["辛多雷鏡片"] = {
1230475,
},
["凸透鏡之瓶"] = {
1230476,
},
["稜彩聚源虹膜"] = {
1252383,
},
["哈朗達橄欖石稜柱"] = {
1230481,
},
["阿曼尼青金石稜柱"] = {
1230482,
},
["陰暗紫水晶稜柱"] = {
1230483,
},
["血紅石榴石稜柱"] = {
1230484,
},
["精工辛多雷指環"] = {
1230485,
},
["精工辛多雷護符"] = {
1230486,
},
["發光銅指環"] = {
1230489,
},
["夜間符咒"] = {
1230490,
},
["銀月聚焦裂片"] = {
1230491,
},
["銀月放大鏡"] = {
1230492,
},
["夢幻字體調焦器"] = {
1230493,
},
["無畏傳記家雙焦鏡"] = {
1230494,
},
["獨白者酒杯"] = {
1230499,
1235264,
1235266,
},
["[DNT] Pseudopod Eject"] = {
1230508,
},
["11.1.5可重複事件 - 殘虐雙煞 - 追蹤 - 擊敗首領 - 格魯巴托克"] = {
1230514,
},
["11.1.5可重複事件 - 殘虐雙煞 - 追蹤 - 擊敗首領 - 瓦爾登"] = {
1230516,
},
["11.1.5可重複事件 - 殘虐雙煞 - 追蹤 - 擊敗首領 - 席瓦萊恩"] = {
1230518,
},
["11.1.5可重複事件 - 殘虐雙煞 - 追蹤 - 擊敗首領 - 卡爾古瑪"] = {
1230519,
},
["11.1.5可重複事件 - 殘虐雙煞 - 追蹤 - 擊敗首領 - 希斯比亞"] = {
1230520,
},
["11.1.5可重複事件 - 殘虐雙煞 - 追蹤 - 擊敗首領 - 蒸汽操控者"] = {
1230521,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Foe Reaper"] = {
1230522,
},
["11.1.5可重複事件 - 殘虐雙煞 - 追蹤 - 擊敗首領 - 時空領主"] = {
1230523,
},
["11.1.5可重複事件 - 殘虐雙煞 - 追蹤 - 擊敗首領 - 布洛克"] = {
1230524,
},
["11.1.5可重複事件 - 殘虐雙煞 - 追蹤 - 擊敗首領 - 血骨傀儡"] = {
1230525,
},
["Increment Quest Objective (DNT)"] = {
1230528,
},
["Rommath Anim [DNT]"] = {
1230540,
},
["對抗黑暗部落"] = {
1230541,
1230542,
},
["拿取投射器"] = {
1230543,
},
["孢子微粒"] = {
1230544,
},
["[DNT] Fungal Feast"] = {
1230546,
},
["[DNT] Void Gate Destroyed"] = {
1230547,
},
["小嚙鰻"] = {
1230555,
},
["虛無血肉"] = {
1230553,
1230556,
},
["「挑戰性」熱狗"] = {
1230570,
},
["胃脹氣"] = {
1230575,
},
["[DNT] Stalker Corpse Arrow"] = {
1230582,
},
["[DNT] Accept Quest"] = {
1230594,
1231260,
1251493,
},
["競速時間：綠洲超載賽道"] = {
1230599,
},
["以太核心"] = {
1230600,
1230648,
},
["Portal Set [DNT]"] = {
1230602,
},
["狗嘴中的書"] = {
1230607,
},
["暈眩護手"] = {
1230608,
},
["Assign Portal World States [DNT]"] = {
1230618,
},
["空無炸彈 - 覆寫"] = {
1230627,
},
["Tracking Aura - Cooking [DNT]"] = {
1230629,
1240295,
},
["古怪感染"] = {
1230631,
},
["[DNT] Frayed Thread Acquired Aura"] = {
1230644,
},
["一袋雕刻以太紋章"] = {
1245639,
},
["DUMMY - You're in a Dome! [DNT]"] = {
1230672,
},
["麵條化"] = {
1230674,
1230675,
},
["[DNT] Scrying End Summon"] = {
1230682,
},
["[DNT] Monstrous Voidscythe Attack"] = {
1230684,
},
["公正信念"] = {
1230685,
},
["我們回去吧"] = {
1230686,
},
["[DNT] Gorging - Anim"] = {
1230687,
},
["受命警戒"] = {
1230688,
},
["[DNT] Gorging - Meat"] = {
1230689,
},
["宇宙碎擊"] = {
1230692,
},
["[DNT] Fear Area"] = {
1230694,
},
["DUMMY - You're Crossing a Dome Threshold! [DNT]"] = {
1230701,
},
["虛無吞食"] = {
1230707,
1271194,
},
["沙魔"] = {
1230713,
},
["[DNT] Gorged with Strife Proc Aura"] = {
1230715,
},
["分發很多傳單"] = {
1230718,
},
["輝煌銅合金"] = {
1230761,
},
["薄暮合金"] = {
1230762,
},
["純銀合金"] = {
1230763,
},
["薩拉斯大師修復錘"] = {
1230765,
},
["兇殺路迅足"] = {
1237361,
},
["騎士指揮官的鐵柵"] = {
1239399,
},
["兇殺路魚鉤"] = {
1237874,
1237882,
1250528,
},
["[DNT] Phase Fatestealer Cosmetic"] = {
1230771,
},
["Hammer of Perdition [DNT]"] = {
1230774,
},
["[DNT] Kill Karion"] = {
1230776,
},
["[DNT] Kill Karion Missile"] = {
1230778,
},
["[DNT] Kill Karion Target Finder"] = {
1230785,
},
["test test test (Hufton)"] = {
1230787,
},
["[DNT] Kill Karion Periodic Aura"] = {
1230788,
},
["[DNT] [AUTOGEN] Add Decor 916 To Storage"] = {
1230793,
},
["[DNT] Lothraxion Fire Fists"] = {
1230803,
},
["WA攜帶木材堆（上半身動畫組）"] = {
1230804,
},
["坎伯朗說明他的大鍋"] = {
1230805,
},
["神聖武裝"] = {
1289728,
1289890,
1289892,
},
["混亂萃取物"] = {
1230854,
},
["複合植物"] = {
1230855,
1248781,
},
["神奇增效劑"] = {
1230856,
},
["虛無之光藥水大鍋"] = {
1230857,
},
["存護聖水"] = {
1230858,
},
["魯莽藥水"] = {
1248832,
},
["猛烈捨棄藥劑"] = {
1230860,
1248834,
},
["原始點金石"] = {
1230861,
1244876,
},
["吞噬夢境藥水"] = {
1230862,
1248831,
},
["狂熱藥水"] = {
1230863,
1248796,
},
["光融法力藥水"] = {
1230865,
1244942,
},
["銀月城生命藥水"] = {
1230866,
},
["虛無環繞酊劑"] = {
1230867,
1248839,
},
["提神藥水"] = {
1230868,
},
["潛能聖水"] = {
1230869,
1243219,
},
["哈拉尼爾技法藥瓶"] = {
1230870,
},
["哈拉尼爾精妙藥瓶"] = {
1230872,
1248848,
},
["哈拉尼爾感知藥瓶"] = {
1248849,
},
["辛多雷精煉藥劑大鍋"] = {
1230874,
},
["薩拉斯抗性精煉藥劑"] = {
1230875,
},
["博學者精煉藥劑"] = {
1230876,
1248845,
},
["血騎士精煉藥劑"] = {
1230877,
1248842,
},
["破碎之日精煉藥劑"] = {
1230878,
1248840,
},
["博學者的鍊金石"] = {
1230885,
},
["啟蒙滋補劑"] = {
1230886,
},
["轉化：狂野魔法微粒"] = {
1230887,
},
["轉化：純粹虛無微粒"] = {
1230888,
},
["轉化：原始能量微粒"] = {
1230889,
},
["轉化：光之微粒"] = {
1230890,
},
["一盒石頭"] = {
1230891,
},
["一束草藥"] = {
1230892,
1248784,
},
["一批寶石"] = {
1230893,
1248787,
},
["洛斯拉賽恩的聖焰"] = {
1230898,
1231784,
},
["[DNT] Arena Override 01"] = {
1230904,
},
["[DNT] Arena Override 02"] = {
1230905,
},
["[DNT] Arena Override 03"] = {
1230906,
},
["Abundance - Phase 1 Aura"] = {
1230909,
},
["Cosmetic Orbs"] = {
1230910,
},
["[DNT] Powered Up"] = {
1230911,
1230913,
1231303,
},
["Cosmetic - SitGround - Breakable"] = {
1230919,
},
["進入GM3"] = {
1230920,
},
["奧核引爆"] = {
1232115,
1232129,
1232208,
1232209,
1232212,
},
["製作中狀態"] = {
1230928,
},
["多曼納爾城塞"] = {
1230934,
},
["[DNT] Void Orb - Power Node - Interact"] = {
1230936,
},
["相移"] = {
1230941,
1231865,
1285715,
1290577,
1292887,
1293658,
},
["[DNT] [AUTOGEN] Add Decor 922 To Storage"] = {
1230949,
},
["[DNT] [AUTOGEN] Add Decor 923 To Storage"] = {
1230950,
},
["[DNT] [AUTOGEN] Add Decor 924 To Storage"] = {
1230951,
},
["[DNT] [AUTOGEN] Add Decor 927 To Storage"] = {
1230954,
},
["[DNT] [AUTOGEN] Add Decor 928 To Storage"] = {
1230955,
},
["[DNT] [AUTOGEN] Add Decor 929 To Storage"] = {
1230956,
},
["[DNT] [AUTOGEN] Add Decor 930 To Storage"] = {
1230957,
},
["[DNT] [AUTOGEN] Add Decor 931 To Storage"] = {
1230958,
},
["[DNT] [AUTOGEN] Add Decor 932 To Storage"] = {
1230960,
},
["[DNT] [AUTOGEN] Add Decor 933 To Storage"] = {
1230961,
},
["[DNT] [AUTOGEN] Add Decor 934 To Storage"] = {
1230962,
},
["[DNT] [AUTOGEN] Add Decor 935 To Storage"] = {
1230963,
},
["[DNT] [AUTOGEN] Add Decor 936 To Storage"] = {
1230964,
},
["[DNT] [AUTOGEN] Add Decor 937 To Storage"] = {
1230965,
},
["[DNT] [AUTOGEN] Add Decor 938 To Storage"] = {
1230966,
},
["[DNT] [AUTOGEN] Add Decor 939 To Storage"] = {
1230967,
},
["[DNT] [AUTOGEN] Add Decor 940 To Storage"] = {
1230968,
},
["[DNT] [AUTOGEN] Add Decor 941 To Storage"] = {
1230969,
},
["[DNT] [AUTOGEN] Add Decor 942 To Storage"] = {
1230970,
},
["[DNT] [AUTOGEN] Add Decor 943 To Storage"] = {
1230971,
},
["[DNT] [AUTOGEN] Add Decor 945 To Storage"] = {
1230973,
},
["[DNT] [AUTOGEN] Add Decor 946 To Storage"] = {
1230974,
},
["[DNT] [AUTOGEN] Add Decor 947 To Storage"] = {
1230975,
},
["安裝引擎"] = {
1230981,
},
["安裝排氣管"] = {
1230982,
},
["安裝電池"] = {
1230983,
},
["安裝座椅"] = {
1230984,
},
["安裝輪胎"] = {
1230985,
},
["安裝車把"] = {
1230986,
},
["學習法術：虛無之火超殺摩托車"] = {
1230987,
1231019,
},
["裂變"] = {
1231004,
1231005,
},
["召喚秘法化身"] = {
1231006,
1231007,
1231008,
},
["[DNT] Scrying Vehicle Departure Teleport - Demon Creator"] = {
1231017,
},
["[DNT] Holy Cone"] = {
1231018,
1232069,
1232083,
},
["[DNT] Holy Dissolve + transform invis stalker"] = {
1231020,
1253460,
},
["[DNT] Corpse Holy Fire"] = {
1231021,
},
["Abundance Buff - TEST"] = {
1231031,
},
["撞擊！"] = {
1231032,
},
["Tracking Aura - Gathering [DNT]"] = {
1231034,
1240296,
},
["[DNT] Phase Rampager"] = {
1231039,
},
["移動嗎？"] = {
1231041,
},
["武器！"] = {
1231042,
},
["[DNT] Scry Departure Teleport Cover"] = {
1231052,
},
["[DNT] Scrying Cancel Stalker"] = {
1231055,
},
["[DNT] Scry Arrive Teleport Cover"] = {
1231056,
},
["[DNT] Arathi Helmet"] = {
1231058,
},
["尾巴甩擊"] = {
1231061,
},
["豐足復甦"] = {
1231062,
},
["標記以取出"] = {
1231063,
},
["重回戰鬥！"] = {
1231064,
},
["Vehicle [DNT]"] = {
1231074,
1231075,
1231178,
1231179,
1231181,
1231182,
1266129,
},
["[DNT] Copy Appearance"] = {
1231076,
1261931,
},
["[DNT] Power Dissipating"] = {
1231081,
},
["HOUSING WOODCUTTER ANIM TEST - ZGS"] = {
1231096,
},
["搞怪援助"] = {
1231115,
},
["召喚軍隊"] = {
1231116,
},
["搞怪生命"] = {
1231117,
},
["搞怪增幅"] = {
1231118,
},
["[DNT] Interact Buffer"] = {
1231125,
},
["至暗之夜勘探"] = {
1231127,
},
["至暗之夜磨碎"] = {
1231132,
},
["空無吐息"] = {
1238895,
1247555,
},
["[DNT] Velf Carry Box"] = {
1231145,
},
["寂滅之爪"] = {
1231165,
1231174,
},
["[DNT] Devour on Death"] = {
1231210,
1233365,
1234063,
1270867,
1283092,
1283106,
},
["[DNT] Consumptor Summon"] = {
1231213,
},
["[DNT] Consumptor Summon - Periodic Aura"] = {
1231214,
1234061,
1270863,
1270870,
},
["[DNT] Chance to Devour on Death"] = {
1231225,
1234062,
1270871,
1271312,
},
["黑血風箱"] = {
1231232,
1231240,
1231243,
},
["[DNT] Blood Dissolve Out"] = {
1231241,
},
["[DNT] Worm Chomp"] = {
1231253,
1250062,
},
["按下按鈕！"] = {
1231257,
},
["魔焰核心"] = {
1231262,
},
["[DNT] Worm Chomp - Emerge"] = {
1231265,
1250065,
},
["[DNT] On Approach"] = {
1231268,
1241504,
1242098,
1282852,
},
["煙火！"] = {
1231271,
},
["AI Brains - WALean Upper, Stand Lower - Breakable (DNT)"] = {
1231290,
},
["[DNT] Remix Credit - Collect/Other"] = {
1231295,
1256845,
},
["Elena Test Cover"] = {
1231296,
},
["Ping Umbric - Summon Scryer"] = {
1231298,
},
["召喚虛無占卜器"] = {
1231300,
},
["影衛刺客"] = {
1231307,
},
["裝備離繫武器"] = {
1231308,
1231354,
},
["能量斬擊"] = {
1231759,
},
["風之握"] = {
1231318,
1231319,
},
["Pull Down Statue Creature Effect [DNT]"] = {
1231325,
},
["碎裂之核"] = {
1231328,
1231334,
},
["愛瑪鳥"] = {
1231331,
},
["激勵獸群"] = {
1231333,
1241599,
},
["[DNT] Node and Wires Visibility"] = {
1231348,
},
["法力暴食"] = {
1231352,
},
["法力噬食"] = {
1231361,
1242629,
1244644,
},
["跟隨週期性"] = {
1231364,
},
["示意庫里"] = {
1231367,
1231371,
1231459,
1231460,
1231462,
1231463,
1231465,
1231467,
},
["Portal: Infinite Bazaar - Dalaran"] = {
1231368,
},
["取得面具"] = {
1231372,
},
["[DNT] Accept Quest Credit - Legion Remix - Paladin Craft Barding Cover"] = {
1231373,
},
["移動至控制臺"] = {
1231391,
1231392,
1231393,
},
["[DNT] Demoralizing Shout - Cosmetic"] = {
1231395,
},
["相位硬化"] = {
1231396,
},
["絲線衝擊"] = {
1231403,
},
["[DNT] 11.2 - Karesh - Eco Dome - Sound Squisher"] = {
1231410,
},
["虛無動盪"] = {
1231412,
},
["被棄置的地雷"] = {
1231413,
},
["[DNT] Gomphusta Decay"] = {
1231415,
},
["悶燃之誠"] = {
1231437,
},
["棄置爆裂物"] = {
1231440,
1231627,
},
["無躡足"] = {
1231442,
1235117,
},
["失常爆炸"] = {
1231443,
1231446,
1231478,
1231496,
},
["撒沙"] = {
1231447,
},
["Scry Highlight [DNT]"] = {
1231450,
},
["Ping Bunny for Objective"] = {
1231452,
},
["取得莎瑞特的頭顱"] = {
1231454,
},
["[DNT] Scry Ping Vehicle - Objective 1 Complete"] = {
1231480,
},
["[DNT] Scry Ping Vehicle - Objective 2 Complete"] = {
1231485,
},
["[DNT] Scry Ping Vehicle - Objective 3 Complete"] = {
1231486,
},
["Cancel Scry Highlight [DNT]"] = {
1231495,
},
["電擊者的電擊器"] = {
1231499,
1238945,
},
["復仇狂怒"] = {
1231506,
},
["[DNT] Dummy Ping - Entered Trigger"] = {
1231522,
},
["[DNT] [AUTOGEN] Add Decor 986 To Storage"] = {
1231529,
},
["[DNT] [AUTOGEN] Add Decor 991 To Storage"] = {
1231535,
},
["[DNT] [AUTOGEN] Add Decor 994 To Storage"] = {
1231539,
},
["[DNT] Worm Chomp - Trigger Aura"] = {
1231572,
1250064,
},
["[DNT] Worm Chomp - Ping Vehicle"] = {
1231573,
1250063,
},
["AI Brains - Void Elf - Play Music Breakable [DNT]"] = {
1231574,
},
["[DNT] You Clone Cosmetic Aura"] = {
1231575,
1261937,
},
["以照明彈標記"] = {
1231576,
},
["[DNT] Ping Stormrider"] = {
1231577,
},
["[DNT] Destroy Ping"] = {
1231606,
},
["虛無蟲群"] = {
1231610,
1231680,
},
["Cancel Tether [DNT]"] = {
1231619,
},
["孢子纏身"] = {
1231626,
},
["看啊！"] = {
1231630,
1231649,
1231655,
1231880,
1236428,
1243991,
1278228,
1285957,
1285958,
},
["踢彈"] = {
1231631,
},
["[DNT] Maintain Scry Highlight Aura"] = {
1231640,
},
["攪盪的沙"] = {
1231664,
},
["踐踏海藻"] = {
1231670,
1231672,
1266435,
1266746,
1266747,
1266749,
},
["[DNT] Hammer Throw"] = {
1231684,
},
["精算回復"] = {
1231690,
},
["離繫衝鋒"] = {
1231691,
},
["Prey Teleport - Eversong - Suncrown [DNT]"] = {
1231693,
},
["消滅星辰"] = {
1231716,
1231717,
},
["Activate Manaforge 01"] = {
1231718,
},
["首領充能"] = {
1231724,
1254022,
},
["Defeated Aura"] = {
1231725,
},
["[DNT] Maella Backflip"] = {
1231727,
},
["品嚐"] = {
1231747,
1266884,
},
["[DNT] Anims: AdvFly Replacements to Fly"] = {
1231756,
},
["法力密林"] = {
1233160,
1233372,
1233792,
},
["可重複事件 - 殘虐雙煞 - 成就立下足量墓碑"] = {
1231766,
},
["飛至卡薩斯平臺"] = {
1231771,
},
["Chest Credit [DNT]"] = {
1231786,
},
["Runestone Credit [DNT]"] = {
1231788,
},
["[DNT] Portal to Dalaran - Krasus' Landing"] = {
1231793,
},
["[DNT] Ping Stalker Clone"] = {
1231795,
},
["[DNT] Ping Stalker Clone - Objective"] = {
1231800,
},
["黑暗矯捷"] = {
1231804,
},
["未被控制"] = {
1231811,
},
["載具摧毀- 傳送"] = {
1231812,
1232471,
1232629,
},
["檢查結界"] = {
1231816,
1231819,
1231820,
1231823,
},
["[DNT] Sit on Crate"] = {
1231825,
1231832,
},
["[DNT] Hold Arathi Plans"] = {
1231827,
},
["呼喚壞蛋"] = {
1231828,
},
["呼喚壞蛋2"] = {
1231829,
},
["[DNT] Lamplighter's Torch"] = {
1231830,
},
["呼喚壞蛋3"] = {
1231831,
},
["放置法力容器"] = {
1231846,
},
["[DNT] Hold Chest"] = {
1231848,
},
["淡入/淡出"] = {
1231857,
1232472,
1232630,
1232750,
},
["Ping Ethereal Game Object [DNT]"] = {
1231861,
},
["同調結界破除裝置"] = {
1231862,
1231864,
},
["震波猛擊"] = {
1231871,
1240005,
},
["從未來傳送"] = {
1231876,
},
["[DNT] Accept Quest Credit - Legion Remix - Rogue Mathias Missions Accept Cover"] = {
1231877,
},
["[DNT] Dummy - Pact Backup"] = {
1231878,
1231879,
},
["[DNT] Cave Condition"] = {
1231889,
},
["核火穿刺"] = {
1231915,
1231917,
1231919,
1257112,
1257113,
1257115,
},
["[DNT] Push Item Template"] = {
1231926,
},
["[DNT] Give Khaz Algar Orphan Whistle"] = {
1231927,
},
["移除絲琦波斯監護人光環"] = {
1231928,
},
["絲琦波斯的劍"] = {
1231943,
},
["絲之滴"] = {
1231944,
},
["戴斯提恩的眼鏡"] = {
1231945,
1234028,
},
["屏障調換"] = {
1231949,
},
["同調裹布"] = {
1231955,
},
["附魔之絲"] = {
1231956,
},
["Write Letter Sound + Work emote [DNT]"] = {
1231959,
},
["瑟迪絲的機器人"] = {
1231965,
},
["瑟迪絲的火箭鑽頭圖畫"] = {
1231966,
},
["瑟迪絲的蛛網"] = {
1231967,
},
["保全的手持筆記板"] = {
1231968,
1263159,
},
["把食物包起來！"] = {
1231970,
},
["奈幽絲綢編織"] = {
1231971,
},
["Complete Wonderous Weave Puzzle [DNT]"] = {
1231972,
},
["移除戴斯提恩監護人光環"] = {
1231974,
},
["移除瑟迪絲監護人光環"] = {
1231975,
},
["移除琪姿監護人光環"] = {
1231976,
1234241,
},
["多用途的秘法水晶簇"] = {
1231978,
},
["艾薩拉的激流"] = {
1231979,
1231980,
},
["[DNT] Alleria Line Attack"] = {
1231983,
},
["[DNT] Alleria Directed Attack"] = {
1231988,
1231989,
1231990,
1231994,
},
["狩獵印記"] = {
1231992,
},
["坐在椅子上睡覺"] = {
1231996,
1303845,
},
["離繫希布加"] = {
1232002,
1232003,
1232006,
1232007,
},
["[DNT] Void Elf Arrival"] = {
1232000,
},
["[DNT] Blood Elf Painting"] = {
1232008,
1303844,
},
["鋸齒之拳"] = {
1232012,
},
["[DNT] Water Pool"] = {
1232016,
},
["狩獵強化：禁足！"] = {
1232035,
},
["[DNT] Astre Void Transform"] = {
1232042,
},
["貓嘴中的卷軸"] = {
1232061,
},
["[DNT] Alleria Cool Move"] = {
1232098,
},
["[DNT] Terminas Trap - Jump - Vehicle"] = {
1232099,
},
["[DNT] 12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Matrean transforms - Buff Only (DAS)"] = {
1232109,
},
["時尚罪孽"] = {
1232110,
},
["攀登尖塔"] = {
1232123,
1232124,
1232174,
},
["Combat Phase Aura [DNT]"] = {
1232131,
},
["失效安全施法"] = {
1232147,
},
["[DNT] Highlight Scout Ping - Cancel"] = {
1232195,
},
["[DNT] Alleria Shoot Cosmetic"] = {
1232196,
},
["[DNT] Arator Shield Cover"] = {
1232197,
},
["[DNT] Arator Shield Bash Ping"] = {
1232198,
},
["Allarator Kill Credit (DNT)"] = {
1232199,
},
["[DNT] Cancel Arena Auras by Label"] = {
1232201,
},
["[DNT] Cancel Arena Auras by Label - EXTRA BUTTONS"] = {
1232204,
},
["徘徊者的回音"] = {
1232206,
},
["[DNT] Arena Transition Stumble"] = {
1232210,
},
["喚醒化身"] = {
1232213,
1232215,
1232219,
1232255,
1232293,
1232301,
1232303,
1232305,
},
["[DNT] Override Aura"] = {
1232214,
1251550,
},
["[DNT] Bubble Attack Impact"] = {
1232220,
},
["伐木工的回音"] = {
1232223,
},
["[DNT] Bubble Attack Target Finder"] = {
1232224,
},
["[DNT] Bubble Attack Periodic Aura"] = {
1232226,
},
["暗影貿易進口"] = {
1232231,
1232258,
1232261,
1232267,
1232276,
1232278,
1232587,
1232589,
1232652,
1232654,
1232655,
1232659,
1232664,
1232665,
},
["[DNT] Override Aura - Bear"] = {
1232233,
},
["喝茶"] = {
1232236,
1232264,
1246810,
1249583,
1249586,
1282991,
},
["時光反擊"] = {
1232259,
1234417,
1257172,
},
["漂浮的書籍"] = {
1232266,
},
["[DNT] Void Dissolve In - Quick 1s"] = {
1232277,
},
["1 - Wave 1 Spawn Event"] = {
1232288,
},
["[DNT] Repeatable Event - Dastardly Duos - Push Key"] = {
1232292,
},
["友方之火"] = {
1232294,
},
["[DNT] Summon Arator"] = {
1232296,
1232297,
1232347,
},
["友善比賽、公平競爭"] = {
1232299,
1234016,
},
["Combat Anim [DNT]"] = {
1232304,
},
["送至選定清單"] = {
1232314,
},
["空無披肩"] = {
1232315,
1263269,
},
["阿拉特召喚"] = {
1232341,
},
["移除收集器充能"] = {
1232342,
},
["莉雅德倫女士龍鷹"] = {
1232344,
},
["[DNT] Cancell All"] = {
1232350,
},
["盜賊出現"] = {
1232357,
},
["窒息虛無"] = {
1232360,
1232366,
1232376,
1239706,
1243576,
1243583,
1254288,
1254289,
1271417,
1287398,
1291939,
1292754,
1294552,
},
["[DNT] Cosmetic - Kneel Emote (Loop)"] = {
1232361,
},
["Lounge + Wine [DNT]"] = {
1232363,
},
["Lounge + Wine (Blended) [DNT]"] = {
1232365,
},
["恐懼迫擊砲"] = {
1232399,
1232404,
1232405,
},
["迅速的秘法水晶簇"] = {
1232416,
},
["[DNT] Umbric Create Portal"] = {
1232417,
},
["致命的秘法水晶簇"] = {
1232418,
},
["精湛的秘法水晶簇"] = {
1232419,
},
["上古法力的飢渴裂片"] = {
1232420,
},
["充能脈能水晶"] = {
1232421,
},
["翡翠夢境的繁花"] = {
1232422,
},
["祈倫托的法力寶石"] = {
1232423,
},
["庇佑阿古岩"] = {
1232424,
},
["強化的秘法水晶裂片"] = {
1232425,
},
["強力的秘法水晶裂片"] = {
1232426,
},
["混搭再造時間"] = {
1232427,
1236723,
},
["按下動作設為防衛"] = {
1232428,
},
["[PH] Placeholder"] = {
1232430,
},
["[DNT] Torentia Death Cosmetic"] = {
1232431,
},
["萎靡不振"] = {
1232434,
},
["放下資源"] = {
1232437,
1235665,
1240498,
1240499,
},
["Deposit Resources [DNT]"] = {
1232442,
1235666,
1240497,
1240500,
},
["灣鷗出現"] = {
1232451,
},
["[DNT] Lock Conversation Ping - Delay"] = {
1232452,
},
["Reset Visual"] = {
1232453,
},
["恆龍之力"] = {
1232454,
1252790,
},
["Brewgarden Ingredient removal - pretzel [DNT]"] = {
1232456,
1240508,
},
["Brewgarden Ingredient removal - soup [DNT]"] = {
1232457,
1240509,
},
["Brewgarden Ingredient removal - brew [DNT]"] = {
1232458,
1240510,
},
["收集器通電"] = {
1232460,
},
["Cosmetic - Void Breath"] = {
1232461,
},
["關閉法力熔爐"] = {
1232468,
},
["海鷗之懼"] = {
1232469,
},
["卡爾辛"] = {
1232474,
1232475,
},
["時代紀念物"] = {
1257554,
},
["[DNT] Scrying Screen Effect"] = {
1232495,
},
["[DNT] Cling"] = {
1232505,
1232510,
1232515,
1232517,
1253662,
},
["[DNT] Cancel Q07 Spells"] = {
1232511,
},
["Brewgarden - Cooking aura - Pretzels [DNT]"] = {
1232512,
},
["秘法收集器"] = {
1232518,
},
["[DNT] Summon Lothraxion"] = {
1232523,
1232530,
},
["[DNT] Lorewalker Cho Reading"] = {
1232526,
},
["放置節慶熱氣球"] = {
1232532,
},
["指示阿拉特停止支援虛無精靈"] = {
1232537,
},
["輻射能量"] = {
1232544,
1232547,
1232566,
},
["[DNT] Summon Alleria"] = {
1232546,
1232548,
},
["[DNT] Kill Shot - Root"] = {
1232561,
},
["Cleanup After Cutscene COE [DNT]"] = {
1232570,
},
["Knockback Trigger"] = {
1232573,
1242372,
1250184,
1250196,
1250198,
},
["Channel: Eat Grape (SitGround) [DNT]"] = {
1232580,
},
["[DNT] Scry Outline Friendly"] = {
1232588,
},
["[DNT] Scry Missile"] = {
1232593,
},
["烈性爆發"] = {
1232611,
1243151,
},
["雙重磨難"] = {
1232618,
},
["Wierd summon test thing [DNT]"] = {
1232631,
},
["[DNT] Ping Arriving Elf"] = {
1232647,
},
["[DNT] Scry Missile Outline"] = {
1232650,
},
["粗暴狂亂"] = {
1232660,
1232661,
},
["11.2 Delves - Fungarians01 - V04 - Black Blood Puddle: Fade Away (Hufton)"] = {
1232662,
},
["蒼藍之海小艇"] = {
1232668,
1232669,
},
["Cosmetic - Nod Off Standing Sleep Zzz"] = {
1232672,
},
["Aligned Views - Combat Phase"] = {
1232675,
},
["聖光偏斜"] = {
1232688,
},
["[DNT] Summon Holy Charge On Hit"] = {
1232694,
},
["[DNT] 12.0 - Housing - NI - Kun-Lai - Kill Credit"] = {
1232695,
},
["[DNT] Stay a While - DoD"] = {
1232698,
},
["[DNT] Launch Friend of the Grummles"] = {
1232699,
},
["節慶熱氣球"] = {
1232700,
1232729,
},
["11.2 Delves - Fungarians01 - V04 - Black Blood Puddle: Apply (Hufton)"] = {
1232708,
},
["[DNT] Cancel Stay a While"] = {
1232712,
1251240,
1264472,
},
["破損庇護"] = {
1232714,
1243705,
},
["[DNT] Aegis Tracker"] = {
1232715,
},
["[DNT] Stay A while - AAD Begin"] = {
1232716,
},
["[DNT] Name and Weapon Override: Voidwalker Baleguard"] = {
1232722,
},
["召喚希格茲"] = {
1232723,
},
["[DNT] Meta Jump Up"] = {
1232725,
1232727,
1232728,
1234717,
1234718,
1234719,
},
["林多米的援助"] = {
1232726,
},
["Brewgarden - Cooking vehicle - Pretzels [DNT]"] = {
1232730,
},
["隱士之哨"] = {
1232731,
},
["維持希格茲"] = {
1232732,
},
["Brewfest pretzels - leave vehicle [DNT]"] = {
1232733,
},
["獸語者"] = {
1232739,
},
["12.0 Z4 - Bladeburrows - Void Touched Creature (DAS)"] = {
1232746,
},
["[DNT] [AUTOGEN] Add Decor 1080 To Storage"] = {
1232747,
},
["攜帶以太之桶"] = {
1232748,
1246884,
1278226,
1279058,
},
["[DNT] Mod Speed Flight 0 - 20%"] = {
1232752,
},
["Tracking Quest Flag [DNT]"] = {
1232759,
1315796,
},
["[DNT] Shrouding Allies"] = {
1232763,
},
["幼體驚喚"] = {
1232765,
1232766,
1232767,
},
["[DNT] Void Dissolve Out/In 1 Second"] = {
1232768,
},
["掩蔽盟友"] = {
1232777,
},
["晦影召引"] = {
1232778,
1232779,
1232780,
1232787,
1232789,
1232790,
},
["空無爆發"] = {
1255392,
1255402,
1260057,
1260059,
},
["[DNT] Meditation Orb"] = {
1232786,
},
["[DNT] Meditation Missile"] = {
1232788,
},
["[IGC]墜落之地"] = {
1232793,
},
["金屬堆"] = {
1232804,
},
["[DNT] Unraveling Sands Override"] = {
1232809,
},
["[DNT] Check Remove Extra Legion Trash"] = {
1232811,
},
["滅形傳送門"] = {
1232812,
1232813,
},
["[DNT]Flaming Wreckage"] = {
1232821,
},
["「借來的」神兵武器"] = {
1232822,
},
["[DNT] Force Equip"] = {
1232823,
1232849,
1232850,
1232851,
1232852,
1232853,
1232854,
1232855,
1232856,
1232857,
1232858,
1232859,
1232860,
1232861,
1232862,
1232863,
1232864,
1232865,
1232866,
1232867,
1232868,
1232869,
1232870,
1232871,
1232872,
1232873,
1232874,
1232875,
1232876,
1232877,
1232878,
1232879,
1232880,
1232881,
1232882,
1232883,
},
["[DNT] On Endeavor Aura (RPS)"] = {
1232826,
},
["[DNT] Portal Open Visual"] = {
1232828,
},
["[DNT] Hide Portal"] = {
1232830,
},
["[DNT] Hide Portal - Cancel"] = {
1232831,
},
["[DNT] Show Portal Bunny"] = {
1232832,
1273019,
},
["[DNT] Show Portal Bunny - Cancel"] = {
1232833,
},
["社區行動計畫"] = {
1232834,
},
["[DNT] Vehicle Fade to Black"] = {
1232835,
},
["[DNT] Terminas Scry - Push Actionset"] = {
1232841,
},
["[DNT] Terminas Scry Blast - Ping Vehicle"] = {
1232844,
},
["[DNT] Hieron Read Idle"] = {
1232887,
},
["無窮宇宙之力"] = {
1232888,
},
["萊卡拉的鼓舞"] = {
1232897,
},
["[DNT] AI Brain - Musician"] = {
1232911,
},
["[DNT] Ping Portal Clone"] = {
1232923,
},
["纏帶收割者"] = {
1232929,
},
["<DNT> Searing Light Aura [Unused]"] = {
1232930,
},
["凱瑞西之血"] = {
1232935,
1232940,
},
["[DNT] [AUTOGEN] Add Decor 1081 To Storage"] = {
1232936,
},
["[DNT] Shredclaw Collar"] = {
1232937,
},
["聖物"] = {
1232943,
1234292,
1234293,
1272675,
},
["[DNT] Jump Forward"] = {
1232949,
},
["寇魯斯之盾"] = {
1232950,
},
["12.0 Max Campaign - Ch 1 - Dissolve out cosmetic aura"] = {
1232951,
},
["[DNT] [AUTOGEN] Add Decor 1083 To Storage"] = {
1232954,
},
["無比精準"] = {
1232955,
},
["[DNT] Quest Cancelled"] = {
1232956,
},
["山拳之盾"] = {
1232962,
},
["相位鏡像"] = {
1232964,
1232966,
1232970,
1232972,
1239901,
1239902,
1239924,
1239925,
},
["取回遭竊的科技"] = {
1233169,
1248988,
1249000,
},
["擊殺衝擊"] = {
1233014,
},
["[DNT] Emote State - Sit"] = {
1233024,
},
["[DNT] Emote State - Sleep"] = {
1233026,
},
["虛無怒濤污染"] = {
1233030,
},
["Phase Transition P2 -> P3"] = {
1233072,
},
["騎乘禿鼻鴉"] = {
1233082,
},
["[DNT] I'm Busy (Moving Cancels)"] = {
1233090,
},
["恆龍傳送門"] = {
1233091,
1233092,
1256360,
},
["Q07a - Gossip Controller Aura + Send Event + Drone Kill Credit [DNT]"] = {
1233094,
},
["虛無低語"] = {
1233436,
},
["[DNT] Shredclaw Leash"] = {
1233101,
},
["關閉法力熔爐最後階段"] = {
1233102,
},
["[DNT] Ping Alleria Gossip 1"] = {
1233106,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Summon (Hufton)"] = {
1233114,
},
["[DNT] Void Orb Cosmetic"] = {
1233117,
1255240,
},
["回收藥水"] = {
1233129,
},
["回收精煉藥劑"] = {
1233130,
},
["[DNT] Void Debuff"] = {
1233140,
},
["[DNT] Black Hole"] = {
1233143,
},
["[DNT] Can Pickup Light Orbs"] = {
1233149,
},
["[DNT] Cosmetic Void Missile Channel Periodic"] = {
1233150,
1298513,
},
["[DNT] Cosmetic Void Missile"] = {
1233153,
1269315,
1269316,
},
["[DNT]  Cosmetic Void Missile Channel - Target Finder"] = {
1233154,
1298514,
},
["相位飛掠"] = {
1233167,
},
["神聖束具"] = {
1233178,
1233269,
},
["[DNT] Show Torentia Attention Widget"] = {
1233183,
},
["11.2 Ka'resh - Quest \"Stealing What is Ours\" - Packed Blue Berry (MDE)"] = {
1233192,
},
["憤怒纏身"] = {
1233194,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q2Q3 Accepted (DAS)"] = {
1233200,
},
["合成協同"] = {
1233201,
1233203,
1233205,
1233206,
},
["打包"] = {
1233208,
1289052,
},
["召喚藍色貝瑞"] = {
1233210,
1233211,
},
["普通服飾"] = {
1233212,
},
["優秀服飾"] = {
1233213,
},
["普通女巫"] = {
1233215,
},
["稀有巫師"] = {
1233216,
},
["優秀女巫"] = {
1233217,
},
["史詩巫師"] = {
1233219,
},
["傳奇巫師"] = {
1233221,
},
["稀有殺戮者"] = {
1233228,
},
["優秀殺戮者"] = {
1233229,
},
["傳奇殺戮者"] = {
1233234,
},
["史詩殺戮者"] = {
1233235,
},
["普通殺戮者"] = {
1233236,
},
["召喚逃走的進口之鳥"] = {
1233240,
1233241,
1233244,
1233245,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q4Q5 Accepted (DAS)"] = {
1233246,
},
["[DNT] Claim Mantle Cosmetic Explosion"] = {
1233251,
},
["[DNT] Reveal Decimus with Alleria"] = {
1233254,
},
["水泡爆裂"] = {
1233256,
1243000,
1243748,
1259184,
1259225,
1259234,
1259455,
1269301,
1272787,
1272790,
1275571,
1275572,
1307375,
1307376,
},
["Start Conversation if conditions are tru e[DNT]"] = {
1233258,
},
["Activate Manaforge 02"] = {
1233260,
},
["耐用的情報收集容器"] = {
1233642,
1233644,
1236280,
1236281,
1236282,
1236283,
1236284,
1236285,
1236286,
},
["Q03 - Stay a While [DNT]"] = {
1233263,
},
["凝聚圓盤"] = {
1233266,
1233397,
},
["[DNT] Made by elves"] = {
1233277,
},
["RP Chat Bubble on Lothraxion [DNT]"] = {
1233281,
},
["[DNT] Start SAW"] = {
1233295,
},
["[DNT] Alleria Arrow Cone"] = {
1233306,
},
["提供卡法奇諾"] = {
1233320,
},
["Kill Credit: Stay a while (DNT)"] = {
1233321,
},
["[DNT] Play Scene - DBU"] = {
1233338,
},
["[DNT] End Metamorphosis"] = {
1233340,
1233341,
},
["[DNT] Kill Credit: Mantle Claimed"] = {
1233342,
},
["日蝕"] = {
1233346,
},
["撕裂纏帶"] = {
1233352,
},
["月蝕覆蓋"] = {
1233353,
},
["[DNT] Name and Weapon Override: Seething Ultradon"] = {
1233356,
},
["滅絕秘核"] = {
1240896,
1241847,
1241899,
},
["[DNT] Force React: Force Reaction 2 Hostile"] = {
1233386,
},
["[DNT] Meta Land"] = {
1233387,
1233388,
1233393,
1234694,
1234695,
1234696,
1234724,
1234726,
1234727,
},
["運氣"] = {
1296680,
},
["瘋狂尖叫"] = {
1233398,
},
["[DNT] Hold Paraso/Umbrellal - Random Color"] = {
1233413,
},
["11.2 Delves - Fungarians01 - V04 - Final Boss: Squish (Hufton)"] = {
1233440,
},
["Test Cone [DNT]"] = {
1233441,
},
["拿著老鼠"] = {
1233446,
1233449,
1234003,
},
["滾動暴怒"] = {
1233460,
1233461,
1234099,
1234100,
},
["Void Beam to Bunny [DNT]"] = {
1233469,
},
["暗影繫鏈"] = {
1233482,
1233953,
},
["撕扯削切"] = {
1233471,
1233472,
1233474,
1269413,
1311778,
},
["Locus-Walker Gives [DNT]"] = {
1233473,
},
["鮮血符文"] = {
1233480,
1233572,
},
["[DNT] Arcane Essence Visual"] = {
1233488,
},
["[DNT] Void Essence Visual"] = {
1233489,
},
["[DNT] Spirit Essence Visual"] = {
1233490,
},
["Kobold Child - Mount Spell"] = {
1233495,
},
["Housing - Carry Crate"] = {
1233496,
},
["老鼠肉醬"] = {
1233499,
},
["[DNT] Cosmetic Relic Aura"] = {
1233522,
},
["[DNT] Relic Channel"] = {
1233524,
},
["神聖漸入"] = {
1233527,
1233824,
1278134,
},
["Nerubian Child - Mount Spell"] = {
1233530,
1234581,
},
["[DNT] Cancel Lothraxion"] = {
1233531,
1233532,
},
["撕碎防禦"] = {
1233535,
},
["[DNT] Cancel Alleria"] = {
1233536,
1233537,
},
["[DNT] Cancel Arator"] = {
1233540,
1233541,
},
["竊取補給品"] = {
1233555,
},
["密度"] = {
1233557,
},
["[DNT] Cosmetic Fog"] = {
1233565,
1235240,
},
["優秀審判官"] = {
1233568,
},
["[DNT] 12.0 - Housing - NI - Friend of the Grummles - Global Credit"] = {
1233574,
},
["[DNT] Cancel Endeavor Auras"] = {
1233581,
},
["Cosmetic - ZZZ above head"] = {
1233597,
},
["[DNT] Meta Takeoff"] = {
1233598,
1233599,
1234315,
},
["銀殤箭矢"] = {
1257540,
1257575,
1259872,
1278954,
},
["故事時間觀眾"] = {
1233604,
},
["製造故事時間區域"] = {
1233611,
},
["Cosmetic - Sleep Zzz - Breath - (JKM)"] = {
1233626,
},
["[DNT] Missile Test"] = {
1233634,
},
["生成木頭"] = {
1233635,
1233638,
},
["傳送回家"] = {
1233637,
},
["美味的蘑菇湯"] = {
1233641,
},
["虛空稜石"] = {
1233657,
},
["[DNT] Ping Carrion Consumptors"] = {
1233664,
},
["Ping Alleria Hold Portal Open [DNT]"] = {
1233665,
},
["Wall Visual Stalker 6 Visual"] = {
1233667,
1233676,
},
["[DNT] Void Portal Teleport"] = {
1233668,
},
["Wall Visual Stalker 7 Visual"] = {
1233669,
},
["Wall Visual Stalker 8 Visual"] = {
1233671,
},
["Wall Visual Stalker 9 Visual"] = {
1233673,
},
["Wall Visual Stalker 10 Visual"] = {
1233675,
},
["[DNT] Generic - Cosmetic Blue Circle"] = {
1233677,
1251323,
},
["[DNT] Collect Ritual"] = {
1233680,
1233681,
},
["[DNT] Drop it!!"] = {
1233682,
},
["[DNT] Ping Dead Voidwalker for Dissolve"] = {
1233683,
},
["傳奇服飾"] = {
1233686,
},
["精良服飾"] = {
1233687,
},
["[DNT] Collector Channel"] = {
1233688,
},
["銀色殘渣"] = {
1235013,
1235014,
1235015,
1239647,
},
["影縛長矛"] = {
1234777,
1237877,
},
["11.2 Delves - Fungarians01 - V04 - Power Pylon: Summon Collision (Hufton)"] = {
1233692,
},
["護送娜迪亞"] = {
1233697,
},
["召喚娜迪亞"] = {
1233698,
},
["納蘭的永恆圓盤"] = {
1233775,
1234283,
},
["[DNT] Cosmetic - Sleeping Frog"] = {
1233776,
},
["娜迪亞的警戒之眼"] = {
1233779,
},
["Wall Visual Stalker 6 Beam"] = {
1233780,
},
["指示娜迪亞治療你"] = {
1233781,
},
["[DNT] Cancel SAW"] = {
1233785,
},
["寒冰地形"] = {
1233786,
},
["受到驚嚇！"] = {
1233788,
},
["Wall Visual Stalker 7 Beam"] = {
1233796,
},
["相位以太之弓"] = {
1233800,
1233803,
},
["Wall Visual Stalker 8 Beam"] = {
1233801,
},
["Wall Visual Stalker 9 Beam"] = {
1233802,
},
["Wall Visual Stalker 10 Beam"] = {
1233804,
},
["困住山貓"] = {
1233806,
1233821,
},
["行於裂隙"] = {
1233833,
1233843,
1248003,
1248004,
},
["[DNT] Override Name: Ravenous Predator"] = {
1233836,
},
["Repeatable Event - Dastardly Duos - Toy - Banner - In Dome - Threat"] = {
1233838,
},
["Void Beam to Ward Focus [DNT]"] = {
1233845,
},
["11.2 Delves - Fungarians01 - V04 - Scenario: Set Step (Hufton)"] = {
1233856,
},
["扭曲心靈"] = {
1233857,
},
["[DNT] Burning Spectator"] = {
1233858,
},
["[DNT] Summon Legion Portal"] = {
1233859,
},
["空無頭冠"] = {
1238183,
},
["指示娜迪亞緩落"] = {
1233874,
},
["12.0 Max Campagn - Ch 1 - Q07 - COSMETIC - Void Ambiance"] = {
1233879,
},
["指示娜迪亞到艾蘭里亞旁的目的地"] = {
1233885,
},
["DNT 11.1.5 Repeatable Event - Dastardly Duos - Area POI - Set Widget"] = {
1233888,
},
["Wall Visual Stalker Enrage Visual"] = {
1233891,
},
["Wall Visual Stalker Enrage Beam"] = {
1233893,
},
["[DNT] Override Name: Training Dummy + Chained"] = {
1233907,
},
["12.0 Max Campaign - Q09 - Alleria Confronts Turalyon (ACT) - Placeholder Scrolling Text TLS [DNT]"] = {
1233910,
},
["[DNT] Equip Artifact"] = {
1245110,
1265482,
},
["飄移"] = {
1233916,
},
["晶化超載"] = {
1233917,
},
["[DNT] Remix Artifact Weapon"] = {
1250213,
},
["指示獲釋的虛無精靈"] = {
1233944,
},
["[DNT] Penumbral Attendant"] = {
1233950,
},
["Emote State - Dance"] = {
1233951,
},
["Void Beam - Between Wards 3 and Focus [DNT]"] = {
1233952,
},
["Void Beam - Between Focus and Ward 1 [DNT]"] = {
1233954,
},
["[DNT] Where we're going, we don't need plot"] = {
1233963,
},
["Bandaging Ping (DNT)"] = {
1233966,
},
["Cosmetic - ZZZ with Delay"] = {
1233973,
},
["Cover {DNT}"] = {
1233974,
},
["Cosmetic - Eat Meat Breakable"] = {
1233976,
1233977,
},
["黑水揮擊"] = {
1233980,
},
["指示以太族食料"] = {
1233985,
},
["[DNT]Fall Damage Reduction Aura"] = {
1233994,
},
["山貓咆哮"] = {
1233995,
},
["拿著採礦工具"] = {
1234001,
},
["老鷹之風"] = {
1234004,
},
["神聖撞擊"] = {
1234010,
},
["WA攜帶乾草（上半身動畫組）"] = {
1234013,
},
["[DNT] Coin"] = {
1234017,
1248481,
1273125,
1317324,
1328246,
1328688,
},
["Environment Test"] = {
1234023,
},
["傳送門：回到達拉然"] = {
1234038,
},
["DNT Repeatable Event - Dastardly Duos - Firework Tank (Pyro Machine) Death"] = {
1234043,
},
["[DNT] Beam Origin"] = {
1234045,
},
["暗影震動"] = {
1234053,
},
["法力新生"] = {
1234059,
1234311,
},
["啤酒重擊"] = {
1234060,
},
["骨堆"] = {
1234068,
1276319,
1276357,
1276498,
1276502,
1276504,
1276506,
1276510,
1278748,
1278749,
1278994,
},
["肉塊"] = {
1234070,
},
["誘導中"] = {
1234073,
},
["Coax Pet Ping (DNT)"] = {
1234075,
1234080,
},
["[DNT] 12.0 - Housing - NI - Kun-Lai - Teleport (RPS)"] = {
1234076,
},
["虛無漸隱"] = {
1234079,
},
["Give Keystone [DNT]"] = {
1234088,
1255973,
},
["[DNT] Cancel Auras + Cancel Convos"] = {
1234092,
},
["[DNT] [AUTOGEN] Add Decor 1118 To Storage"] = {
1234093,
},
["[DNT] [AUTOGEN] Add Decor 1120 To Storage"] = {
1234095,
},
["[DNT] [AUTOGEN] Add Decor 1121 To Storage"] = {
1234096,
},
["[DNT] [AUTOGEN] Add Decor 1123 To Storage"] = {
1234098,
},
["[DNT] Scrying Outline Effect"] = {
1234103,
},
["[DNT] Scrying Outline Target - Friendly"] = {
1234104,
},
["攜帶搞怪蠟燭"] = {
1234107,
},
["[DNT] Scry Outline Hostile"] = {
1234111,
},
["[DNT] Scrying Outline Target - Hostile"] = {
1234112,
},
["先鋒圓頂（小）"] = {
1234122,
},
["先鋒圓頂（大）"] = {
1234125,
},
["將自身設為所有階段"] = {
1234135,
},
["法力魟魚收集完成"] = {
1234190,
},
["法力魟魚收集放置"] = {
1234191,
},
["退出房屋"] = {
1234193,
},
["蘑菇堆"] = {
1234216,
},
["[DNT] Summon Plants"] = {
1234221,
1234224,
},
["背袋"] = {
1234223,
},
["腐敗的補給品"] = {
1234233,
1234730,
1234738,
1234843,
},
["重力扭曲"] = {
1234242,
},
["粉碎重力"] = {
1234243,
},
["反轉重力"] = {
1234244,
1234252,
1248483,
},
["Repeatable Event - Dastardly Duos - Animatronic - Gear Grabbed"] = {
1234245,
},
["Repeatable Event - Dastardly Duos - Animatronic - create gear"] = {
1234246,
},
["Repeatable Event - Dastardly Duos - Animatronic - lose gear"] = {
1234247,
},
["多名首領獎勵"] = {
1234250,
},
["維持傳送門"] = {
1234257,
1241593,
},
["夜裔儀式"] = {
1234258,
1234259,
},
["目標標記"] = {
1234262,
1234302,
},
["宇宙虛弱"] = {
1234266,
},
["揭露幻象"] = {
1234272,
},
["航向貝拉梅斯"] = {
1234276,
},
["[DNT] Artifact Weapon"] = {
1234277,
},
["贈送弓"] = {
1234278,
1234280,
1234285,
1248263,
1248264,
},
["月井祭品"] = {
1234279,
1234288,
1248262,
},
["贈送薩拉恩"] = {
1234282,
},
["[DNT] Arena Phase Transition - Begin - Transition Blocker"] = {
1234284,
},
["高嶺堅韌"] = {
1234432,
1234683,
},
["召喚因普拉特斯"] = {
1234289,
},
["維持因普拉特斯"] = {
1234291,
},
["[DNT] Phase Transition - Pt 02c - Fog of War"] = {
1234294,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Pulse (Hufton)"] = {
1234295,
},
["吧啦"] = {
1234300,
},
["[DNT] 11.1.5 Repeatable Event - Dastardly Duos - Port relative"] = {
1234301,
},
["不屈意念"] = {
1234308,
},
["不屈鼓舞"] = {
1234309,
},
["光子衝擊"] = {
1234328,
},
["[DNT] Battlefield Portal Cosmetic"] = {
1234322,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Static (Hufton)"] = {
1234330,
},
["心靈爆發"] = {
1234348,
},
["秘法啟發"] = {
1234351,
1242146,
},
["傷痛造就了我！"] = {
1234357,
1241996,
1242022,
},
["惡意之觸"] = {
1234362,
1245385,
},
["暴風奔騰者"] = {
1234372,
1234373,
1234374,
1234375,
1234376,
1241854,
1241867,
1242524,
1242563,
1242627,
},
["卓格巴引火物"] = {
1234377,
1234378,
1234379,
1234380,
1234381,
},
["英靈殿之炎"] = {
1234387,
1234388,
1234389,
1234390,
1234391,
},
["艾薩拉的憤怒"] = {
1234392,
1234393,
1234394,
1234395,
1234396,
},
["莫咕莫咕‧咕嚕莫咕"] = {
1234407,
1234408,
1234409,
1234410,
},
["厲嘯之魂"] = {
1234427,
},
["Cosmetic - EmoteTalkSubdued"] = {
1234523,
},
["法力束縛以太大門"] = {
1234692,
},
["[DNT] Arator Attack"] = {
1234528,
},
["宇宙之喉"] = {
1234529,
1234533,
},
["[DNT] Arator Shield"] = {
1234530,
},
["虛無跳躍"] = {
1234538,
1234555,
1248206,
1248207,
},
["次元凝視"] = {
1234539,
1234543,
},
["Tormentor Presence [DNT]"] = {
1234544,
},
["銀裂災殃"] = {
1234546,
1234550,
1234551,
1235329,
1235332,
1235334,
1235342,
1235343,
1275797,
1275798,
},
["災殃"] = {
1234556,
1234561,
1235770,
1235771,
1236163,
1236164,
1255662,
1255663,
1258021,
1273068,
},
["銀殤箭雨"] = {
1276210,
1276211,
},
["[DNT] Cancel DoD Stay a While"] = {
1234599,
},
["[DNT] [AUTOGEN] Add Decor 1135 To Storage"] = {
1234600,
},
["[DNT] [AUTOGEN] Add Decor 1136 To Storage"] = {
1234601,
},
["[DNT] [AUTOGEN] Add Decor 1137 To Storage"] = {
1234602,
},
["[DNT] [AUTOGEN] Add Decor 1138 To Storage"] = {
1234603,
},
["[DNT] [AUTOGEN] Add Decor 1140 To Storage"] = {
1234605,
},
["[DNT] [AUTOGEN] Add Decor 1141 To Storage"] = {
1234606,
},
["[DNT] [AUTOGEN] Add Decor 1142 To Storage"] = {
1234607,
},
["[DNT] [AUTOGEN] Add Decor 1143 To Storage"] = {
1234608,
},
["[DNT] [AUTOGEN] Add Decor 1144 To Storage"] = {
1234609,
},
["[DNT] [AUTOGEN] Add Decor 1145 To Storage"] = {
1234610,
},
["[DNT] [AUTOGEN] Add Decor 1146 To Storage"] = {
1234611,
},
["[DNT] [AUTOGEN] Add Decor 1147 To Storage"] = {
1234612,
},
["[DNT] [AUTOGEN] Add Decor 1148 To Storage"] = {
1234613,
},
["[DNT] [AUTOGEN] Add Decor 1149 To Storage"] = {
1234614,
},
["[DNT] [AUTOGEN] Add Decor 1150 To Storage"] = {
1234615,
},
["[DNT] [AUTOGEN] Add Decor 1151 To Storage"] = {
1234616,
},
["[DNT] [AUTOGEN] Add Decor 1152 To Storage"] = {
1234617,
},
["亢奮"] = {
1234618,
},
["[DNT] [AUTOGEN] Add Decor 1153 To Storage"] = {
1234619,
},
["[DNT] [AUTOGEN] Add Decor 1154 To Storage"] = {
1234620,
},
["[DNT] [AUTOGEN] Add Decor 1156 To Storage"] = {
1234622,
},
["[DNT] [AUTOGEN] Add Decor 1159 To Storage"] = {
1234625,
},
["[DNT] [AUTOGEN] Add Decor 1160 To Storage"] = {
1234626,
},
["[DNT] [AUTOGEN] Add Decor 1161 To Storage"] = {
1234627,
},
["[DNT] [AUTOGEN] Add Decor 1162 To Storage"] = {
1234628,
},
["[DNT] [AUTOGEN] Add Decor 1163 To Storage"] = {
1234629,
},
["[DNT] [AUTOGEN] Add Decor 1164 To Storage"] = {
1234630,
},
["[DNT] [AUTOGEN] Add Decor 1165 To Storage"] = {
1234631,
},
["[DNT] [AUTOGEN] Add Decor 1166 To Storage"] = {
1234632,
},
["[DNT] [AUTOGEN] Add Decor 1167 To Storage"] = {
1234633,
},
["[DNT] [AUTOGEN] Add Decor 1169 To Storage"] = {
1234635,
},
["[DNT] [AUTOGEN] Add Decor 1170 To Storage"] = {
1234636,
},
["[DNT] [AUTOGEN] Add Decor 1172 To Storage"] = {
1234638,
},
["[DNT] [AUTOGEN] Add Decor 1174 To Storage"] = {
1234640,
},
["[DNT] [AUTOGEN] Add Decor 1175 To Storage"] = {
1234641,
},
["[DNT] [AUTOGEN] Add Decor 1176 To Storage"] = {
1234642,
},
["[DNT] [AUTOGEN] Add Decor 1177 To Storage"] = {
1234643,
},
["[DNT] [AUTOGEN] Add Decor 1178 To Storage"] = {
1234644,
},
["[DNT] [AUTOGEN] Add Decor 1179 To Storage"] = {
1234645,
},
["[DNT] [AUTOGEN] Add Decor 1181 To Storage"] = {
1234647,
},
["[DNT] [AUTOGEN] Add Decor 1182 To Storage"] = {
1234648,
},
["[DNT] [AUTOGEN] Add Decor 1183 To Storage"] = {
1234649,
},
["[DNT] [AUTOGEN] Add Decor 1184 To Storage"] = {
1234650,
},
["[DNT] [AUTOGEN] Add Decor 1185 To Storage"] = {
1234651,
},
["[DNT] [AUTOGEN] Add Decor 1186 To Storage"] = {
1234652,
},
["[DNT] [AUTOGEN] Add Decor 1187 To Storage"] = {
1234653,
},
["[DNT] [AUTOGEN] Add Decor 1188 To Storage"] = {
1234654,
},
["[DNT] [AUTOGEN] Add Decor 1189 To Storage"] = {
1234655,
},
["[DNT] [AUTOGEN] Add Decor 1190 To Storage"] = {
1234656,
},
["[DNT] [AUTOGEN] Add Decor 1191 To Storage"] = {
1234657,
},
["[DNT] [AUTOGEN] Add Decor 1192 To Storage"] = {
1234658,
},
["[DNT] [AUTOGEN] Add Decor 1193 To Storage"] = {
1234659,
},
["[DNT] [AUTOGEN] Add Decor 1194 To Storage"] = {
1234660,
},
["[DNT] [AUTOGEN] Add Decor 1195 To Storage"] = {
1234661,
},
["[DNT] [AUTOGEN] Add Decor 1196 To Storage"] = {
1234662,
},
["[DNT] [AUTOGEN] Add Decor 1198 To Storage"] = {
1234664,
},
["[DNT] [AUTOGEN] Add Decor 1199 To Storage"] = {
1234665,
},
["[DNT] [AUTOGEN] Add Decor 1200 To Storage"] = {
1234666,
},
["[DNT] [AUTOGEN] Add Decor 1201 To Storage"] = {
1234667,
},
["[DNT] [AUTOGEN] Add Decor 1202 To Storage"] = {
1234668,
},
["[DNT] [AUTOGEN] Add Decor 1203 To Storage"] = {
1234669,
},
["[DNT] Reset Relics"] = {
1234670,
},
["[DNT] [AUTOGEN] Add Decor 1204 To Storage"] = {
1234672,
},
["[DNT] [AUTOGEN] Add Decor 1205 To Storage"] = {
1234673,
},
["以太攻擊塔"] = {
1235599,
},
["[DNT] Alleria + Lothraxion Arrive - Conditional Event"] = {
1234676,
},
["以太防禦塔"] = {
1234678,
},
["Brewgarden - Cooking vehicle - Brew [DNT]"] = {
1234679,
1240479,
},
["Brewgarden - Cooking aura - Brew [DNT]"] = {
1234680,
1240480,
},
["貪婪低吼"] = {
1234681,
1235118,
},
["瑞西調和"] = {
1234690,
},
["Boss Root [DNT]"] = {
1234693,
},
["搗穀者"] = {
1234697,
1240481,
},
["Cosmetic - Stun (Permanent)"] = {
1234700,
},
["不友善的天空"] = {
1234707,
1320787,
},
["淨化房間"] = {
1234713,
1234733,
1235510,
},
["星界觸角"] = {
1239640,
},
["空的冰霜聖物插槽"] = {
1234716,
},
["No Stealth"] = {
1234721,
},
["原始猛擊"] = {
1234729,
},
["虛無同化"] = {
1234735,
},
["腐臭的蘑菇"] = {
1234740,
1245569,
},
["生成魚籃"] = {
1234748,
},
["岩床猛擊"] = {
1234753,
1234778,
},
["Boss Body Connection [DNT]"] = {
1234757,
},
["[DNT] Screenshake and Kill Credit"] = {
1234764,
},
["護甲專精"] = {
1234769,
},
["深湧轟擊"] = {
1234771,
},
["根據標籤取消所有EAB"] = {
1234779,
},
["[DNT] Phase Transition - Pt 00 - Cover"] = {
1234781,
},
["肥沃壤土"] = {
1234782,
1253657,
1253669,
},
["Start Trail 01 (DNT)"] = {
1234784,
1305205,
},
["強化屏障"] = {
1234788,
},
["[DNT] Phase Transition - Pt 01 - Stun + Sanctuary"] = {
1234789,
},
["[DNT] Phase Transition - Pt 02a - Screen Fade + Teleport"] = {
1234794,
},
["[DNT] summon grain"] = {
1234795,
1240482,
},
["Start Talking Head Convo [DNT]"] = {
1234797,
1235021,
1235276,
1235427,
1235660,
1235990,
1236757,
1247599,
1261422,
1261429,
1261437,
},
["[DNT] Phase Transition - Pt 02b - Teleport"] = {
1234798,
},
["[DNT] Phase Transition - Pt 03a - Maintain Vehicle Summon"] = {
1234799,
},
["[DNT] Phase Transition - Pt 03b - Vehicle Summon"] = {
1234801,
},
["Follow Trail 02 (DNT)"] = {
1234828,
},
["[DNT] Salhadaar Random Lines"] = {
1234830,
},
["Housing - Carry Fish Basket"] = {
1234832,
},
["Follow Trail 03 (DNT)"] = {
1234837,
},
["[DNT] Warp Stalker Clone"] = {
1234844,
},
["播光者突進"] = {
1234850,
1234851,
1234858,
1235373,
1235542,
},
["重力虹吸"] = {
1234853,
1234923,
},
["回歸之光"] = {
1234861,
},
["虛無控制"] = {
1234867,
1234868,
1234869,
1287503,
},
["[DNT] [AUTOGEN] Add Decor 1216 To Storage"] = {
1234873,
},
["[DNT] [AUTOGEN] Add Decor 1217 To Storage"] = {
1234874,
},
["[DNT] [AUTOGEN] Add Decor 1218 To Storage"] = {
1234875,
},
["[DNT] [AUTOGEN] Add Decor 1219 To Storage"] = {
1234876,
},
["[DNT] [AUTOGEN] Add Decor 1220 To Storage"] = {
1234877,
},
["[DNT] [AUTOGEN] Add Decor 1221 To Storage"] = {
1234878,
},
["[DNT] [AUTOGEN] Add Decor 1222 To Storage"] = {
1234879,
},
["[DNT] [AUTOGEN] Add Decor 1223 To Storage"] = {
1234880,
},
["[DNT] [AUTOGEN] Add Decor 1224 To Storage"] = {
1234881,
},
["[DNT] [AUTOGEN] Add Decor 1226 To Storage"] = {
1234883,
},
["[DNT] [AUTOGEN] Add Decor 1227 To Storage"] = {
1234884,
},
["[DNT] [AUTOGEN] Add Decor 1228 To Storage"] = {
1234885,
},
["[DNT] [AUTOGEN] Add Decor 1229 To Storage"] = {
1234886,
},
["[DNT] [AUTOGEN] Add Decor 1230 To Storage"] = {
1234887,
},
["潰擊衝鋒"] = {
1234888,
1234889,
1234890,
1234917,
1234924,
},
["[DNT] Traits Changed"] = {
1234909,
},
["[DNT] Phase Transition - Alleria - Jump Charge"] = {
1234911,
},
["空的惡魔聖物插槽"] = {
1234912,
},
["空的鋼鐵聖物插槽"] = {
1234913,
},
["空的火焰聖物插槽"] = {
1234914,
},
["[DNT] Phase Transition Bunny Cosmetiic"] = {
1234916,
},
["虛無：創造"] = {
1234921,
1234925,
},
["懸賞"] = {
1234922,
},
["[DNT]Grain Smash Aura Stacks"] = {
1234926,
1240476,
},
["Brewgarden - Cooking vehicle - Brew - Stove [DNT]"] = {
1234928,
1240475,
},
["Brewgarden - Cooking aura - Brew - Stove [DNT]"] = {
1234929,
1240474,
},
["[DNT] [AUTOGEN] Add Decor 1231 To Storage"] = {
1234930,
},
["[DNT] [AUTOGEN] Add Decor 1232 To Storage"] = {
1234931,
},
["[DNT] [AUTOGEN] Add Decor 1233 To Storage"] = {
1234932,
},
["[DNT] [AUTOGEN] Add Decor 1234 To Storage"] = {
1234933,
},
["[DNT] [AUTOGEN] Add Decor 1235 To Storage"] = {
1234934,
},
["[DNT] [AUTOGEN] Add Decor 1236 To Storage"] = {
1234935,
},
["溫度控制"] = {
1234938,
1240468,
},
["Stove - Red [DNT]"] = {
1234943,
1240469,
},
["Stove - Yellow [DNT]"] = {
1234944,
1240470,
},
["Stove - Green [DNT]"] = {
1234945,
1240471,
},
["Stove - Neutral / off [DNT]"] = {
1234950,
1240472,
},
["[DNT] I'm a Leader"] = {
1234953,
},
["[DNT] Arator Anim Replacement"] = {
1234956,
},
["[DNT] Arcane Javelin"] = {
1234966,
},
["Cancel Unfriendly Skies [DNT]"] = {
1234970,
},
["[DNT] Work"] = {
1234974,
},
["[DNT] Run In Progress"] = {
1234982,
},
["[DNT] Summon Followers - Tourist (default)"] = {
1234986,
},
["金鋼鋁虛無之核"] = {
1239233,
1239234,
},
["Bind"] = {
1235008,
},
["[DNT] Legion Remix Start"] = {
1235009,
},
["加入一撮啤酒花"] = {
1235019,
1240484,
},
["[DNT] End Run"] = {
1235025,
},
["Cosmetic Portal Back Piece [DNT]"] = {
1235036,
},
["精明手段"] = {
1235037,
1235065,
1235066,
1235072,
1235075,
1235076,
1253185,
1253193,
1253194,
},
["血紅右手"] = {
1235038,
},
["[DNT] Return to Sagehold"] = {
1235039,
},
["Leave NPE Confirm (DNT)"] = {
1235040,
},
["Play Movie, Load (DNT)"] = {
1235041,
1235059,
1238030,
1238031,
},
["不屈姿態"] = {
1235047,
},
["[DNT] Shatter Fates"] = {
1235069,
},
["[DNT] Ability Cover"] = {
1235098,
},
["滿溢的補給品"] = {
1235105,
},
["[DNT]Soulfire Convergence"] = {
1235112,
1245008,
},
["翱翔瑞西"] = {
1235114,
1238981,
1238982,
},
["逃跑！"] = {
1235121,
1269164,
},
["豪邁低吼"] = {
1235125,
1235127,
},
["骨刺猛擊"] = {
1235192,
},
["根震"] = {
1235131,
1235135,
1235142,
},
["戰爭棍棒"] = {
1235144,
1235177,
1235199,
1276514,
},
["[DNT] [AUTOGEN] Add Decor 1241 To Storage"] = {
1235145,
},
["[DNT] [AUTOGEN] Add Decor 1242 To Storage"] = {
1235146,
},
["[DNT] [AUTOGEN] Add Decor 1243 To Storage"] = {
1235147,
},
["[DNT] [AUTOGEN] Add Decor 1244 To Storage"] = {
1235148,
},
["操縱寂滅"] = {
1235149,
},
["Glasses Test [DNT]"] = {
1235160,
},
["Start Conversation: Ch 2 Q01 Innkeeper [DNT]"] = {
1235166,
},
["召喚根地蟹"] = {
1235168,
},
["賈納雷的祝福"] = {
1235170,
1235186,
1235508,
},
["遠古生長"] = {
1235171,
1235175,
},
["根蟹"] = {
1235172,
},
["[DNT] Light Barrier Aura"] = {
1235174,
},
["以太族狀態"] = {
1235176,
},
["捨棄載具（0.3秒）"] = {
1235184,
},
["<DNT> Fire Particles"] = {
1235185,
},
["法力吸收"] = {
1235189,
1235222,
1235235,
1247156,
},
["Tracking Aura - Participating In Scenario [DNT]"] = {
1235194,
1240297,
},
["[DNT] Ethereal Sparks"] = {
1235195,
},
["[DNT] [AUTOGEN] Add Decor 1247 To Storage"] = {
1235198,
},
["虛無彗星"] = {
1235200,
},
["[DNT] Warping Wise Teleport"] = {
1235215,
1251219,
1251220,
1251221,
1251222,
1251223,
1251224,
1251225,
1251226,
1251227,
},
["[DNT] Landing Slowfall"] = {
1235220,
},
["異象纖絲"] = {
1235238,
1235239,
},
["召喚釣手的異象"] = {
1235228,
},
["宇宙虛無漸入"] = {
1235229,
},
["Start Conversation: Q02 Quest Accept [DNT]"] = {
1235247,
},
["<DNT> Target of Halazzi"] = {
1235248,
1235588,
},
["山貓打擊"] = {
1235250,
},
["相位疾衝"] = {
1235256,
1235259,
1235260,
1235267,
1235269,
1235281,
},
["[DNT] Falling"] = {
1235274,
1235275,
1320228,
},
["[DNT] [AUTOGEN] Add Decor 1251 To Storage"] = {
1235287,
},
["[DNT] Frayed Thread Burst"] = {
1235289,
},
["製作幻象"] = {
1235290,
},
["Bag of Brewfest Merchandise [PH]"] = {
1235292,
1235293,
1235294,
1266436,
1266437,
1266438,
},
["[DNT] Void Portal"] = {
1235295,
1237041,
1239565,
},
["達拉然淨化者"] = {
1235300,
},
["罪惡重擔"] = {
1235301,
1269937,
},
["幽暗大門"] = {
1235302,
1235463,
1235466,
1235467,
},
["先驅者之擁"] = {
1235303,
1235468,
1243348,
},
["排氣管"] = {
1235313,
},
["提供湯"] = {
1235314,
1240306,
},
["提供扭結麵包"] = {
1235315,
1235668,
1240303,
1240545,
},
["顧客想要湯"] = {
1235319,
1240308,
},
["顧客想要扭結麵包"] = {
1235323,
1235667,
1240309,
1240544,
},
["Phase Transition None"] = {
1235338,
},
["Hagar Stay Awhile Heard [DNT]"] = {
1235350,
},
["RP Chat Bubble on Hagar [DNT]"] = {
1235352,
},
["任務碰撞 - 區域選擇地圖"] = {
1235365,
},
["宇宙牢獄"] = {
1235370,
},
["攜帶貝拉達爾裂片"] = {
1235374,
},
["[DNT] Conditional Test"] = {
1235375,
},
["[DNT] Treasure Spawn"] = {
1235376,
1235377,
1269523,
1269524,
},
["耐心獎勵"] = {
1235378,
1269521,
},
["[DNT] Patiently Rewarded"] = {
1235380,
1269522,
},
["[DNT] Test Cancel"] = {
1235381,
},
["Ethereal Seamless Transfer Screen Effect (DNT)"] = {
1235389,
1249575,
},
["離繫視覺效果"] = {
1235398,
},
["被骨刺戳傷"] = {
1235405,
},
["召喚禮物"] = {
1235406,
},
["Silkworm Phase Transition Trigger [DNT]"] = {
1235410,
},
["放置指向星"] = {
1235412,
},
["召喚惡作劇禮物"] = {
1235417,
},
["Silkworm Body Anim Override [DNT]"] = {
1235418,
},
["[DNT] [AUTOGEN] Add Decor 1255 To Storage"] = {
1235428,
},
["[DNT] [AUTOGEN] Add Decor 1256 To Storage"] = {
1235429,
},
["[DNT] [AUTOGEN] Add Decor 1257 To Storage"] = {
1235430,
},
["[DNT] [AUTOGEN] Add Decor 1259 To Storage"] = {
1235432,
},
["[DNT] [AUTOGEN] Add Decor 1260 To Storage"] = {
1235433,
},
["[DNT] [AUTOGEN] Add Decor 1261 To Storage"] = {
1235434,
},
["[DNT] [AUTOGEN] Add Decor 1262 To Storage"] = {
1235435,
},
["[DNT] [AUTOGEN] Add Decor 1263 To Storage"] = {
1235436,
},
["[DNT] [AUTOGEN] Add Decor 1264 To Storage"] = {
1235437,
},
["[DNT] [AUTOGEN] Add Decor 1265 To Storage"] = {
1235438,
},
["[DNT] [AUTOGEN] Add Decor 1266 To Storage"] = {
1235439,
},
["[DNT] [AUTOGEN] Add Decor 1268 To Storage"] = {
1235441,
},
["[DNT] [AUTOGEN] Add Decor 1269 To Storage"] = {
1235442,
},
["[DNT] [AUTOGEN] Add Decor 1270 To Storage"] = {
1235443,
},
["[DNT] [AUTOGEN] Add Decor 1271 To Storage"] = {
1235444,
},
["[DNT] [AUTOGEN] Add Decor 1272 To Storage"] = {
1235445,
},
["[DNT] [AUTOGEN] Add Decor 1274 To Storage"] = {
1235447,
},
["[DNT] [AUTOGEN] Add Decor 1275 To Storage"] = {
1235448,
},
["[DNT] [AUTOGEN] Add Decor 1276 To Storage"] = {
1235449,
},
["[DNT] [AUTOGEN] Add Decor 1277 To Storage"] = {
1235450,
},
["[DNT] [AUTOGEN] Add Decor 1278 To Storage"] = {
1235451,
},
["[DNT] [AUTOGEN] Add Decor 1279 To Storage"] = {
1235452,
},
["Trigger for Liadrin Moment [DNT]"] = {
1235458,
},
["Trigger for Shandris Moment [DNT]"] = {
1235459,
},
["Trigger for Thalyssra Moment [DNT]"] = {
1235460,
},
["Trigger for Umbric Moment [DNT]"] = {
1235461,
},
["Void Beam to Arator + Umbric [DNT]"] = {
1235462,
},
["補充啤酒"] = {
1235475,
1236298,
1240541,
1240543,
},
["釀造酒"] = {
1235477,
1236299,
1240540,
1240542,
},
["放下湯"] = {
1235478,
1236295,
1236301,
1240516,
1240518,
},
["湯"] = {
1235479,
1236296,
1240517,
1240519,
},
["[DNT] Dummy Aura - Soup Obtained"] = {
1235480,
1240305,
},
["[DNT] Dummy Aura - Pretzel Obtained"] = {
1235481,
1235669,
1240304,
1240547,
},
["放下扭結麵包"] = {
1235482,
1235671,
1236218,
1236300,
1240520,
1240523,
1240546,
},
["扭結麵包"] = {
1235483,
1236219,
1240521,
1240522,
},
["Brewgarden Completed [DNT]"] = {
1235489,
1239873,
},
["天體物理噴射"] = {
1235490,
1235491,
1237089,
},
["[DNT] Remix Intro Complete"] = {
1235495,
},
["藏在灌木叢中"] = {
1235496,
},
["Seamless Transfer (DNT)"] = {
1235501,
1235502,
},
["<DNT> Jan'alai visibility"] = {
1235505,
},
["茂密樹冠"] = {
1235509,
1265395,
},
["[DNT] [AUTOGEN] Add Decor 1286 To Storage"] = {
1235515,
},
["[DNT] [AUTOGEN] Add Decor 1287 To Storage"] = {
1235516,
},
["[DNT] [AUTOGEN] Add Decor 1288 To Storage"] = {
1235517,
},
["[DNT] [AUTOGEN] Add Decor 1289 To Storage"] = {
1235518,
},
["[DNT] [AUTOGEN] Add Decor 1290 To Storage"] = {
1235519,
},
["[DNT] [AUTOGEN] Add Decor 1291 To Storage"] = {
1235520,
},
["[DNT] [AUTOGEN] Add Decor 1293 To Storage"] = {
1235522,
},
["[DNT] [AUTOGEN] Add Decor 1294 To Storage"] = {
1235523,
},
["[DNT] [AUTOGEN] Add Decor 1295 To Storage"] = {
1235524,
},
["[DNT] [AUTOGEN] Add Decor 1296 To Storage"] = {
1235525,
},
["[DNT] [AUTOGEN] Add Decor 1297 To Storage"] = {
1235526,
},
["憤怒烙印"] = {
1235527,
},
["停止加入啤酒花"] = {
1235532,
1240486,
},
["[DNT] Devour Broker"] = {
1235533,
1235558,
1235559,
},
["Stacks of Hops [DNT]"] = {
1235534,
1240485,
},
["相位調變"] = {
1235535,
1235578,
1235580,
1246807,
1249482,
1249679,
},
["加入一點啤酒花"] = {
1235540,
1240493,
},
["冰川折磨"] = {
1235548,
},
["Select Chip [DNT]"] = {
1235560,
},
["Select Candy [DNT]"] = {
1235561,
},
["Reset Selection [DNT]"] = {
1235562,
},
["光綻射線"] = {
1235564,
1235577,
},
["Phase Conduit - Phase"] = {
1235569,
},
["部落住宅區傳送門"] = {
1235590,
1288632,
},
["聯盟住宅區傳送門"] = {
1235595,
1288631,
},
["長矛雨"] = {
1235611,
},
["阿奇爾森的祝福"] = {
1235600,
1235602,
1235605,
},
["Trigger for Lor'themar Moment [DNT]"] = {
1235603,
},
["引導阿奇爾森之力"] = {
1235609,
},
["[DNT] Broker Glow"] = {
1235612,
},
["引導哈拉齊之力"] = {
1235618,
},
["引導賈納雷之力"] = {
1235619,
},
["奇異點爆發"] = {
1235622,
1235624,
},
["狂怒疾風"] = {
1235623,
1235625,
1235638,
1270809,
1296649,
},
["黑眼"] = {
1235630,
1236654,
},
["Cosmetic Boxes [DNT]"] = {
1235637,
1235661,
1236665,
},
["[DNT] 11.2 - Dungeon - Eco Dome Al'dani - Sound Squisher"] = {
1235639,
},
["荊棘之刃"] = {
1235640,
1235865,
1238066,
1238076,
1261276,
1261301,
},
["[DNT] [AUTOGEN] Add Decor 1307 To Storage"] = {
1235647,
},
["[DNT] [AUTOGEN] Add Decor 1308 To Storage"] = {
1235648,
},
["[DNT] [AUTOGEN] Add Decor 1309 To Storage"] = {
1235649,
},
["[DNT] [AUTOGEN] Add Decor 1310 To Storage"] = {
1235650,
},
["[DNT] [AUTOGEN] Add Decor 1311 To Storage"] = {
1235651,
},
["[DNT] [AUTOGEN] Add Decor 1312 To Storage"] = {
1235652,
},
["[DNT] [AUTOGEN] Add Decor 1313 To Storage"] = {
1235653,
},
["[DNT] [AUTOGEN] Add Decor 1314 To Storage"] = {
1235654,
},
["[DNT] [AUTOGEN] Add Decor 1315 To Storage"] = {
1235655,
},
["盲目狂熱"] = {
1235659,
},
["[DNT] Guide"] = {
1235662,
},
["Alliance Wagon Decoration [DNT]"] = {
1235663,
},
["Serving Tutorial - Plate Visual [DNT]"] = {
1235672,
},
["破碎世界"] = {
1235674,
1236617,
1238165,
1238303,
1242647,
1242650,
},
["[DNT] Space Weather"] = {
1235676,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Static, Large (Hufton)"] = {
1235679,
},
["無盡狩獵榮耀"] = {
1235683,
},
["多曼納爾氣場"] = {
1235686,
1235691,
},
["[DNT] Dummy Aura - Pretzel Cooking Table"] = {
1235687,
1240502,
},
["多曼納爾疲倦"] = {
1235688,
},
["Phase Diving - Tutorial - On Quest Accept - Event"] = {
1235690,
},
["能量設定為10%"] = {
1235701,
},
["負重注意"] = {
1235709,
},
["揉麵團"] = {
1235710,
1235846,
1240507,
},
["停止揉麵團"] = {
1235711,
},
["[DNT] [AUTOGEN] Add Decor 1317 To Storage"] = {
1235712,
},
["[DNT] [AUTOGEN] Add Decor 1318 To Storage"] = {
1235713,
},
["[DNT] [AUTOGEN] Add Decor 1319 To Storage"] = {
1235714,
},
["[DNT] [AUTOGEN] Add Decor 1320 To Storage"] = {
1235715,
},
["[DNT] [AUTOGEN] Add Decor 1321 To Storage"] = {
1235716,
},
["[DNT] [AUTOGEN] Add Decor 1322 To Storage"] = {
1235717,
},
["[DNT] [AUTOGEN] Add Decor 1323 To Storage"] = {
1235718,
},
["[DNT] [AUTOGEN] Add Decor 1324 To Storage"] = {
1235719,
},
["[DNT] [AUTOGEN] Add Decor 1325 To Storage"] = {
1235720,
},
["[DNT] [AUTOGEN] Add Decor 1326 To Storage"] = {
1235721,
},
["空無"] = {
1235722,
1235746,
1235747,
},
["[DNT] [AUTOGEN] Add Decor 1327 To Storage"] = {
1235723,
},
["[DNT] [AUTOGEN] Add Decor 1328 To Storage"] = {
1235724,
},
["Adding Hops [DNT]"] = {
1235727,
},
["吞光"] = {
1235729,
},
["Orweyna Stay Awhile Heard [DNT]"] = {
1235732,
},
["從隕星掉落"] = {
1235740,
1235742,
},
["Magister Token Turn-In [DNT]"] = {
1235741,
},
["光綻增生"] = {
1235751,
},
["Blood Knight Token Turn-In [DNT]"] = {
1235753,
},
["Farstrider Token Turn-In [DNT]"] = {
1235754,
},
["Shadow Token Turn-In [DNT]"] = {
1235755,
},
["銀河壓力"] = {
1235757,
1235760,
1235761,
1235776,
1235813,
},
["[DNT] Loot"] = {
1235758,
1295268,
},
["Arcane Bombardment - Ping Bridge Enemy [DNT]"] = {
1235768,
},
["以太水晶塔"] = {
1235821,
},
["加入一把啤酒花"] = {
1235781,
1240494,
},
["粉碎霜刺"] = {
1235783,
1235786,
1235792,
1235795,
},
["暗影嫁接"] = {
1235785,
1258365,
1259176,
1264202,
1280558,
1281835,
1281836,
1281844,
1281848,
1281849,
1281853,
1281885,
1281886,
1281888,
1281889,
1281890,
1281891,
1281896,
1281899,
1281902,
1281903,
1281953,
1281956,
1281958,
1287191,
1287221,
1294504,
1310314,
},
["[DNT]Generic Power Bar Color - Revendreth/Anima"] = {
1235789,
},
["11.2 Delves - Kobolds01 - V04 - Funny Candle: Cancel Aura (Hufton)"] = {
1235791,
},
["[DNT] Defeat Devourers"] = {
1235794,
},
["電漿裂隙"] = {
1235798,
},
["防禦之環"] = {
1235799,
},
["秘法活力"] = {
1235801,
1235804,
},
["光灼土地"] = {
1235814,
},
["Add Load Need [DNT]"] = {
1235824,
},
["防禦位置"] = {
1235831,
},
["揉捏"] = {
1235845,
1240514,
},
["[DNT] Dummy Aura - Kneading complete"] = {
1235847,
1240506,
},
["荒地居民火炬"] = {
1235848,
},
["[DNT] Sleep"] = {
1235850,
1235855,
1319415,
},
["[DNT] SitGround"] = {
1235852,
},
["加入鹽"] = {
1235857,
1240505,
},
["調理麵團"] = {
1235860,
1240504,
},
["防禦部署"] = {
1235861,
1236102,
1236104,
1236106,
1236107,
1244474,
1246183,
1246186,
1246188,
1246191,
1246192,
1246193,
1246194,
1246195,
1246196,
1246197,
1246198,
1246199,
1246200,
1246201,
1248298,
1248299,
1248300,
1248301,
1248302,
1251496,
1251521,
1251527,
1272166,
1272167,
1272168,
1272169,
1272170,
1272171,
1272172,
1272173,
1272174,
1272456,
1272457,
1272465,
1272467,
1272469,
1272470,
1272697,
1272738,
1272740,
1272759,
1272760,
1282442,
},
["攪拌鍋子"] = {
1235866,
1235867,
1240525,
1240529,
},
["停止攪拌"] = {
1235868,
1240535,
},
["滲液混沌"] = {
1235872,
1235874,
1235876,
},
["Stacks of Stirs [DNT]"] = {
1235873,
1240524,
},
["逆時針攪拌"] = {
1235875,
1240526,
},
["[DNT] Dummy Aura - Blue"] = {
1235877,
1240527,
},
["[DNT] Dummy Aura - Red"] = {
1235878,
1240528,
},
["順時針攪拌"] = {
1235881,
1240534,
},
["[DNT] Artifact Choice Simulacrum Conversation"] = {
1235933,
},
["Condensed Void Energy [DNT]"] = {
1235942,
},
["[DNT] Lobotomize Followers"] = {
1235947,
},
["Cancel Condensed Void Energy [DNT]"] = {
1235953,
},
["Void Lure EAB - For Boss Summon [DNT]"] = {
1235961,
},
["聖光路障"] = {
1235968,
1244096,
},
["復仇虛無屏障"] = {
1235973,
},
["籃中狗"] = {
1235978,
},
["畫面晃動（40碼內的一切）"] = {
1235979,
},
["[DNT] 11.2 - Dungeon - Eco Dome Al'dani - Dome - Sound Squisher"] = {
1235984,
1329330,
1329371,
1329377,
},
["幻影裝飾 - 綻放聖光"] = {
1236743,
},
["幻影裝飾 - 自然之擁"] = {
1236744,
},
["幻影裝飾 - 虛無之觸"] = {
1236745,
},
["充能閃電箭"] = {
1236108,
1236109,
1236110,
1241244,
},
["[DNT] - Destroy Item & remove auras - Soup Bag"] = {
1236120,
1236293,
1240531,
1240532,
},
["火花爆裂"] = {
1236124,
1236144,
1236273,
1236936,
1241251,
},
["電流"] = {
1236129,
1236148,
1236276,
1236937,
1236961,
1241243,
},
["Light Portal Visual [DNT]"] = {
1236171,
},
["銀河碎擊"] = {
1236178,
1236184,
1236187,
1236199,
1236202,
1236203,
1236206,
},
["交出種子"] = {
1236180,
},
["爆炸之力符文"] = {
1236201,
},
["Brewgarden Cooking Tutorial Ingredient removal - pretzel [DNT]"] = {
1236195,
1240511,
},
["Brewgarden Cooking Tutorial Ingredient removal - soup [DNT]"] = {
1236197,
1240512,
},
["Brewgarden Cooking Tutorial Ingredient removal - brew [DNT]"] = {
1236198,
1240513,
},
["Character Set Up (DNT)"] = {
1236208,
},
["Ride Wagon [DNT]"] = {
1236210,
},
["銀河飛行"] = {
1236213,
1236230,
1239538,
1252823,
1260268,
1260355,
},
["艾蘭里亞‧風行者"] = {
1236216,
1241842,
1279163,
1279170,
1279171,
1282498,
},
["破丘之躍"] = {
1236244,
1236247,
},
["Death Knight Deathbringer 11.2 Class Set 4pc"] = {
1236992,
},
["Step 3 Cancel Auras for Boss Fight [DNT]"] = {
1236288,
1252660,
},
["暴雪之怒"] = {
1236323,
},
["放下啤酒"] = {
1236302,
},
["Kill Credit - puzzle 1 - solved [DNT]"] = {
1236303,
},
["Apply RPE Walking (DNT)"] = {
1236321,
},
["靜滯符文"] = {
1236322,
1236575,
},
["引導納羅拉克之力"] = {
1236325,
},
["查看下個冒險"] = {
1236329,
},
["[DNT]Frost Cosmetic Missiles"] = {
1236341,
1236344,
},
["準備出擊"] = {
1236342,
},
["深淵引爆"] = {
1236343,
},
["港口偵探爪鉤"] = {
1236346,
},
["納羅拉克的祝福"] = {
1236349,
1236351,
},
["Void Power Shard Released Visuals - COSMETIC"] = {
1236350,
1237242,
},
["Q04a - Distance Tracker (Periodic)/Detector Quest - Area Aura [DNT]"] = {
1236352,
},
["Evoker Scalecommander 11.2 Class Set 2pc"] = {
1237201,
},
["恢復盟友"] = {
1236386,
},
["屏障防護"] = {
1236388,
1236561,
},
["Shaman Farseer 11.2 Class Set 2pc"] = {
1238285,
},
["Shaman Stormbringer 11.2 Class Set 4pc"] = {
1238156,
},
["符文輝煌銅棒"] = {
1236486,
},
["符文明亮銀棒"] = {
1236487,
},
["薩拉斯織法者魔杖"] = {
1236489,
},
["博學者宏偉法器"] = {
1236490,
},
["薩拉斯鳳凰之油"] = {
1236491,
},
["黎明之油"] = {
1236492,
},
["宇宙吐息"] = {
1236497,
1251624,
},
["風瑪利昂堡壘"] = {
1236498,
},
["[DNT] [AUTOGEN] Add Decor 1351 To Storage"] = {
1236500,
},
["[DNT] [AUTOGEN] Add Decor 1352 To Storage"] = {
1236501,
},
["[DNT] [AUTOGEN] Add Decor 1353 To Storage"] = {
1236502,
},
["[DNT] [AUTOGEN] Add Decor 1354 To Storage"] = {
1236503,
},
["[DNT] [AUTOGEN] Add Decor 1355 To Storage"] = {
1236504,
},
["港口偵探爪鉤2"] = {
1236506,
},
["Blood Elf - Hold Scroll [DNT]"] = {
1236507,
},
["[DNT] Add to Scenario Defense"] = {
1236535,
},
["魔能偵測"] = {
1236550,
1238072,
},
["[DNT] Cosmic Void Warning"] = {
1236552,
},
["魔能感知"] = {
1236553,
},
["宇宙虛無漸入 + 碰"] = {
1236555,
1247918,
},
["<DNT> Explosion Visual"] = {
1236562,
},
["灰皮"] = {
1236564,
},
["馬不停蹄"] = {
1236565,
},
["暫停動畫"] = {
1236569,
},
["秘法壁壘"] = {
1260783,
1293677,
},
["Q04a - Area - Rift of Aln - Summon En'liahn [DNT]"] = {
1236577,
},
["[DNT] Phase Diving Interactible"] = {
1236585,
},
["[DNT]Container Spawn Visual"] = {
1236588,
},
["小型衣櫥1生成"] = {
1236595,
1236596,
},
["Generic - Test Mount - Gearglider Player Standing Position"] = {
1236604,
},
["Generic - Test Mount - Kah, Legend of the Deep Player Position"] = {
1236606,
},
["攜帶書籍"] = {
1236611,
},
["白銀虛無"] = {
1236612,
1236621,
},
["Summon Bruvk (DNT)"] = {
1236619,
1236620,
},
["戰利品RAID-R迷你版"] = {
1236625,
},
["丟南瓜"] = {
1236628,
1236629,
},
["[DNT] Wind Tunnel - Marker 01"] = {
1236630,
},
["[DNT] Wind Tunnel - Marker 02"] = {
1236632,
},
["[DNT] Wind Tunnel - Marker 03"] = {
1236633,
},
["[DNT] Wind Tunnel - Marker 04"] = {
1236634,
},
["[DNT] Wind Tunnel - Marker 05"] = {
1236635,
},
["[DNT] Wind Tunnel - Marker 06"] = {
1236636,
},
["[DNT] Wind Tunnel - Marker 07"] = {
1236637,
},
["[DNT]Telekinetic Toss"] = {
1236639,
},
["伊露恩的恩澤"] = {
1236644,
1249464,
},
["[DNT]Telekinetic Onslaught"] = {
1236649,
1236682,
1236751,
1236752,
1236753,
1236755,
},
["血棘之根"] = {
1236650,
1236695,
1236696,
1236717,
1258814,
1259364,
},
["[DNT] Health Tracker Aura"] = {
1236653,
},
["裂口崩潰"] = {
1236657,
},
["Horde Wagon Decoration [DNT]"] = {
1236664,
},
["Summon Pumpkin (DNT)"] = {
1236666,
},
["遭到俘虜"] = {
1236668,
1239676,
},
["撕掠暴怒"] = {
1236671,
},
["[DNT]Erupting Torment"] = {
1236674,
},
["Push Loot - Sermon Item [DNT]"] = {
1236679,
},
["Push Loot - Guard Schedule Item [DNT]"] = {
1236680,
},
["Push Loot - Scout Report Item [DNT]"] = {
1236683,
},
["老鷹之眼"] = {
1236700,
1236701,
},
["永恆編織"] = {
1236703,
1236705,
1236710,
},
["破碎的碎片"] = {
1236704,
1236713,
},
["博學者印記"] = {
1236707,
1236708,
},
["喚棘者怒吼"] = {
1236709,
1236715,
},
["奇異點碎片"] = {
1236714,
1236716,
},
["小型衣櫥2生成"] = {
1236718,
1236719,
},
["核心強化"] = {
1236720,
1266014,
},
["賈納雷的精準"] = {
1236724,
1236725,
1241722,
},
["世界之魂堅毅"] = {
1236729,
1236730,
1241727,
},
["[DNT] Material Collection - Orb Follow"] = {
1236732,
1236806,
1236809,
1236810,
},
["哈拉齊的力量"] = {
1236733,
1236734,
1241721,
},
["世界之魂搖籃"] = {
1236735,
1236736,
1241724,
},
["世界之魂禦盾"] = {
1236737,
1236738,
1241725,
1261443,
},
["辛多雷的烈焰"] = {
1236739,
1236740,
1241728,
},
["刃多雷的敏銳"] = {
1236741,
1236742,
1241710,
},
["翠綠踐踏"] = {
1236746,
1236747,
},
["Paladin Templar 11.2 Class Set 4pc Driver"] = {
1236748,
},
["[DNT] Farstrider Shoots Bow - Missile"] = {
1236756,
1238861,
1238943,
1239059,
},
["[DNT] Glide Suppression"] = {
1236758,
},
["Arcane Bombardment - Ping Boss or Boss Support Enemy [DNT]"] = {
1236762,
},
["[DNT] Hey look free bronze"] = {
1236764,
},
["[DNT] I Have the Power!"] = {
1236765,
},
["秘法噴泉"] = {
1236770,
1236774,
1236779,
1236780,
1236782,
},
["內在烈焰"] = {
1236776,
1242745,
1242747,
},
["被撞"] = {
1236781,
},
["易碎奧核"] = {
1236784,
},
["虛無灌注奧核"] = {
1236785,
},
["低調行動"] = {
1236796,
1236797,
1236798,
},
["多曼納爾之力"] = {
1236804,
},
["多曼納爾精妙"] = {
1236805,
},
["林精的恩惠"] = {
1236807,
1252024,
},
["吸收力量"] = {
1236811,
1236951,
},
["[DNT] Gain Power"] = {
1236812,
},
["Cover Credit [DNT]"] = {
1236820,
1237130,
},
["完成充能的核心"] = {
1236824,
},
["[DNT] Preparing to Jump"] = {
1236832,
},
["[Do not use][DNT]Become Tank"] = {
1236876,
},
["要摸嗎…？"] = {
1236883,
},
["梵陀符文：法力熔爐歐美加"] = {
1236889,
1236890,
1236891,
},
["梵陀符文：普核哨兵"] = {
1236892,
1236900,
},
["梵陀符文：盧米薩"] = {
1236893,
1236901,
},
["梵陀符文：縛魂者娜辛德里"] = {
1236894,
1236902,
},
["梵陀符文：熔爐織者阿拉茲"] = {
1236895,
1236903,
},
["梵陀符文：靈魂獵人"] = {
1236896,
1236904,
},
["梵陀符文：碎魯斯"] = {
1236897,
1236905,
},
["梵陀符文：奈薩斯王薩哈達爾"] = {
1236898,
1236906,
},
["梵陀符文：『吞盡者』迪曼修斯"] = {
1236899,
1236907,
},
["Stormwind Prompt (DNT)"] = {
1236911,
1236912,
1277530,
1277532,
},
["Apply RPE (DNT)"] = {
1236914,
},
["軍臨天下：混搭再造"] = {
1236916,
},
["Orgrimmar Prompt (DNT)"] = {
1236918,
1236920,
},
["RPE Generic Return Text (DNT)"] = {
1236919,
},
["Dragonflight Prompt (DNT)"] = {
1236923,
1236924,
1236926,
1236927,
1236928,
},
["點燃逝者"] = {
1236934,
},
["嚴重超載"] = {
1236935,
1236940,
},
["<DNT> Ping Ultradon"] = {
1236946,
},
["<DNT> Damage Self"] = {
1236947,
},
["<DNT> Kill Credit"] = {
1236948,
1242269,
1244945,
},
["Start Private Convo [DNT]"] = {
1236950,
},
["小艇"] = {
1236952,
},
["[DNT]Statue Collision"] = {
1236960,
},
["[DNT] Emote Replacement - Duck"] = {
1236963,
},
["染疫箭袋"] = {
1236975,
1236976,
},
["[DNT]Anti-Exploit Area Trigger"] = {
1236977,
1241143,
},
["[DNT] Test Sound Void Channel Beam"] = {
1236980,
},
["收集月光"] = {
1236989,
},
["月光流淌"] = {
1236990,
},
["Crystal [DNT]"] = {
1236999,
},
["[DNT] Test Sound Void Channel Omni"] = {
1237026,
},
["虛無潛獵者釘刺"] = {
1238180,
},
["暴力灌注"] = {
1237044,
1239595,
1239597,
},
["多曼納爾之令"] = {
1237050,
1237070,
},
["Kneel (DNT)"] = {
1237057,
},
["Fall to Void [DNT]"] = {
1237066,
},
["光狂之亂"] = {
1237073,
},
["貪婪猛擊"] = {
1331742,
},
["結界拒斥"] = {
1237085,
},
["攜帶光木武器"] = {
1237087,
1263750,
},
["空無凝視怒濤"] = {
1237088,
},
["嗜血凝視"] = {
1237090,
1237091,
1237092,
1253410,
1253418,
1257310,
1317906,
},
["相位能量"] = {
1237096,
},
["世界之魂吞噬"] = {
1237102,
1237111,
},
["[DNT] Ping Roots"] = {
1237112,
},
["釋放引爆"] = {
1237113,
},
["[DNT] Ping Followers - Chat"] = {
1237115,
},
["Casting (DNT)"] = {
1237118,
},
["[DNT] Don't run! Walk! Slowly!"] = {
1237121,
},
["熊塑像"] = {
1237132,
1237133,
},
["取得核心"] = {
1237139,
},
["[DNT] Ping Followers - Photo Spot"] = {
1237141,
},
["[DNT] Match Leader's Facing"] = {
1237143,
},
["裂隙幻象"] = {
1237163,
1237192,
1237194,
1237206,
1237214,
1261016,
1261017,
1261342,
1261343,
1261344,
},
["[DNT] Scoreboard - Points - Token Used"] = {
1237169,
},
["啟動熊塑像"] = {
1237170,
},
["終幕"] = {
1237180,
1247566,
1250477,
1269656,
1278213,
1281974,
1281975,
1286099,
},
["過度茂盛"] = {
1237197,
1237207,
1265301,
},
["[DNT] Dummy Aura - Table Interact complete"] = {
1237209,
1240501,
},
["Q04a - En'liahn Image Visibility Area Trigger [DNT]"] = {
1237213,
},
["緩速菇化"] = {
1237219,
},
["[DNT] Ain't No Rest..."] = {
1237222,
},
["快速菇化"] = {
1237227,
},
["[DNT] Cast Random Aura"] = {
1237228,
},
["[dnt] Eth Barrel applies extra action aura"] = {
1237230,
},
["閃亮菇化"] = {
1237231,
},
["Used Skyward Ascent (DNT)"] = {
1237234,
},
["縮小菇化"] = {
1237237,
},
["龍族靈感"] = {
1237241,
},
["跨界占卜"] = {
1237247,
},
["虛無轟炸"] = {
1237253,
1254854,
1254858,
},
["強化區域"] = {
1237259,
},
["離繫撤退"] = {
1237261,
1237288,
},
["Cancel Aura - Tutorial Pretzel Deposit [DNT]"] = {
1237264,
1240549,
},
["Cancel Aura - Tutorial Soup Deposit [DNT]"] = {
1237265,
1240550,
},
["Cancel Aura - Tutorial Brew Deposit [DNT]"] = {
1237266,
1240551,
},
["巢穴織網"] = {
1237272,
1237285,
1237286,
1237309,
1237310,
1237339,
1237903,
},
["Used Skyward Ascent For Real  (DNT)"] = {
1237290,
},
["Used Surge Forward  (DNT)"] = {
1237292,
},
["借用力量"] = {
1237294,
1237299,
},
["伽瑪爆發"] = {
1237318,
1237319,
1237320,
1237321,
1248337,
},
["Equip Glaive Conditioned [DNT]"] = {
1237326,
},
["Equip Glaive [DNT]"] = {
1237327,
},
["<DNT> Stun Ultradon"] = {
1237332,
},
["<DNT> Summon Wound 2"] = {
1237334,
},
["<DNT> Summon Wound"] = {
1237335,
1237336,
1237337,
},
["Mount Up (DNTT)"] = {
1237338,
},
["<DNT> Ride Vehicle"] = {
1237340,
},
["哈拉尼爾 - 同盟種族"] = {
1237342,
},
["永久假死（光綻，山貓）"] = {
1237346,
},
["[DNT] Test Sound Holy Retribution Channel Omni"] = {
1237349,
},
["Q05 - Ritual of Severing - Summon Vehicle [DNT]"] = {
1237350,
},
["Q05 - Ritual of Severing - Kill Credit + Maintain Auras + Summons [DNT]"] = {
1237351,
},
["<DNT> Clean Up All Weak Spots"] = {
1237353,
},
["永久假死（光綻，龍鷹）"] = {
1237354,
},
["CONVERSATION 03 - ON SENTRY DEATH"] = {
1237357,
},
["<DNT> Personal Phase for Ballista (LQM)"] = {
1237365,
},
["Cancel - Haranir - Allied Race"] = {
1237366,
},
["生成蘑菇"] = {
1237371,
},
["Alliance Turn In Visual [DNT]"] = {
1237373,
},
["Tangle Cosmetic Despawn [DNT]"] = {
1237374,
},
["Horde Turn In Visual [DNT]"] = {
1237378,
},
["[DNT] Exit - Countdown Timer"] = {
1237382,
1247298,
1251340,
1251341,
1276975,
1276976,
1292059,
},
["<DNT> Summon Nalorakk"] = {
1237387,
},
["[DNT] Summon Angry Voidwalker"] = {
1237389,
},
["<DNT> Summon Ultradon"] = {
1237391,
},
["走私者皮甲外套"] = {
1237499,
},
["走私者皮甲薄靴"] = {
1237500,
},
["走私者強化手套"] = {
1237501,
},
["走私者強化兜帽"] = {
1237502,
},
["走私者強化束褲"] = {
1237503,
},
["走私者強化肩衛"] = {
1237504,
},
["走私者強化束腕"] = {
1237505,
},
["走私者皮甲腕環"] = {
1237506,
},
["銀月密探外套"] = {
1237507,
},
["銀月密探運動鞋"] = {
1237508,
},
["銀月密探裹手"] = {
1237509,
},
["銀月密探頭罩"] = {
1237510,
},
["銀月密探護腿"] = {
1237511,
},
["銀月密探披肩"] = {
1237512,
},
["銀月密探工具腰帶"] = {
1237513,
},
["銀月密探護腕"] = {
1237514,
},
["斥候綴鱗長靴"] = {
1237529,
},
["斥候拋光護手"] = {
1237530,
},
["斥候拋光顱帽"] = {
1237531,
},
["斥候拋光腿甲"] = {
1237532,
},
["斥候拋光肩甲"] = {
1237533,
},
["斥候拋光裹腰"] = {
1237534,
},
["斥候綴鱗護腕"] = {
1237535,
},
["遠行者偵察外衣"] = {
1237536,
},
["遠行者銳爪靴"] = {
1237537,
},
["遠行者利爪手套"] = {
1237538,
},
["遠行者堅毅面具"] = {
1237539,
},
["遠行者強化腿鎧"] = {
1237540,
},
["遠行者光亮之羽"] = {
1237541,
},
["遠行者戰利品腰帶"] = {
1237542,
},
["遠行者鎧甲護腕"] = {
1237543,
},
["血騎士護甲片"] = {
1237545,
},
["薩拉斯斥候護甲片"] = {
1237546,
},
["虛無之觸皮鼓"] = {
1237547,
},
["化學家軟帽"] = {
1237548,
},
["見習鐵匠圍裙"] = {
1237551,
},
["技工手甲"] = {
1237554,
},
["永歌植物學家背袋"] = {
1237557,
},
["見習珠寶師圍裙"] = {
1237560,
},
["製皮工人罩篷"] = {
1237563,
},
["剝皮師背包"] = {
1237566,
},
["剝皮師軟帽"] = {
1237569,
},
["鱗織獸皮"] = {
1237572,
},
["灌能鱗織獸皮"] = {
1237573,
},
["辛多雷護甲飾環"] = {
1237574,
},
["銀月武器裹布"] = {
1237575,
},
["吞噬飾環"] = {
1237579,
},
["蘇卡結界"] = {
1237583,
1237587,
},
["以太勝利"] = {
1237613,
},
["<DNT> Stun Cover Spell"] = {
1237585,
},
["虛無之幕"] = {
1237586,
1237588,
1237594,
1237595,
},
["Q05 - Summon Coalesced Spirit 000 [DNT]"] = {
1237596,
},
["Test Missiles"] = {
1237597,
},
["Template - Character Data Elements (DNT)"] = {
1237604,
},
["現實受縛"] = {
1237610,
1237620,
},
["Q05 - Summon Rift Shade 000 [DNT]"] = {
1237612,
},
["遊俠隊長印記"] = {
1237623,
1237625,
1259861,
1259863,
1260010,
},
["虛無滿溢"] = {
1237615,
},
["[DNT] Ping Weak Spot Demon Creator"] = {
1237616,
},
["Q05 - Summon Decaying Essence 000 [DNT]"] = {
1237617,
},
["Q05 - Summon Ectoplasmic Ooze 000 [DNT]"] = {
1237619,
},
["賈納雷的柴薪"] = {
1237621,
1239454,
1239455,
1255269,
},
["Q05 - Summon Ectoplasmic Ooze 001 [DNT]"] = {
1237622,
},
["Q05 - Ritual of Severing completed - Kill Credit with Label to Player Only [DNT]"] = {
1237626,
},
["Loombeast Walk anim replacement [DNT]"] = {
1237630,
},
["<DNT> Shrink"] = {
1237633,
},
["Q05 - Summon Coalesced Spirit 001 [DNT]"] = {
1237637,
},
["Q05 - Summon Decaying Essence 001 [DNT]"] = {
1237641,
},
["Q05 - Summon Ectoplasmic Ooze 002 [DNT]"] = {
1237644,
},
["Q05 - Summon Rift Shade 001 [DNT]"] = {
1237646,
},
["Q05 - Summon Coalesced Spirit 002 [DNT]"] = {
1237648,
},
["Q05 - Summon Ectoplasmic Ooze 003 [DNT]"] = {
1237649,
},
["Q05 - Summon Ectoplasmic Ooze 004 [DNT]"] = {
1237650,
},
["Q05 - Summon Ectoplasmic Ooze 005 [DNT]"] = {
1237651,
},
["Q05 - Summon Decaying Essence 002 [DNT]"] = {
1237653,
},
["Q05 - Summon Rift Shade 002 [DNT]"] = {
1237655,
},
["Q05 - Summon En'liahn [DNT]"] = {
1237658,
},
["傳送至黑暗之井"] = {
1237675,
},
["Start Conversation - Truth Response [DNT]"] = {
1237685,
},
["Start Conversation - Lie Response [DNT]"] = {
1237686,
},
["混亂怒火"] = {
1237697,
1237698,
1237699,
},
["[DNT] Put on a raincloak (random color)"] = {
1237709,
},
["扭曲十字軍"] = {
1242247,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Explosion (Hufton)"] = {
1237714,
},
["[DNT] Test Sound Holy Retribution Channel Beam"] = {
1237715,
},
["銀殤彈射箭"] = {
1237716,
1237727,
1241148,
1259864,
1259866,
1259867,
1259998,
},
["[DNT] HUB - SPAWN TEST"] = {
1237717,
},
["[PH] Pitlord AoE"] = {
1237722,
},
["組隊！"] = {
1237723,
},
["[PH] Pitlord Finisher"] = {
1237724,
},
["CONVERSATION 07 - ON SENTRY APPROACH - Rommath Spawn"] = {
1237732,
},
["薇拉林的靈魂"] = {
1237735,
1237750,
},
["自扭曲虛空現身"] = {
1237738,
},
["被法力吞噬"] = {
1237739,
1237740,
1237753,
1238243,
},
["撒塔斯的回音"] = {
1237741,
1237744,
},
["[DNT] Soul Stacking"] = {
1237742,
},
["攻城砲塔"] = {
1237746,
},
["阿達魯斯的靈魂"] = {
1237754,
1237765,
},
["伊麗莎的靈魂"] = {
1237756,
1237758,
},
["[DNT] Spawn 8 mythic Unbound Soul"] = {
1237757,
},
["<DNT> Ping Bosses on Quest Accept"] = {
1237768,
},
["祈願反響"] = {
1237770,
},
["[DNT] Spawn Rifts"] = {
1237771,
},
["強力拉弓"] = {
1237772,
},
["山貓狂亂"] = {
1237774,
},
["[DNT] Test Sound Holy Retribution State Large Stereo"] = {
1237806,
},
["[DNT] Spawn 4 Unbound Soul"] = {
1237807,
},
["CONVERSATION 08 - GUARDS ARRIVE"] = {
1237808,
},
["[DNT] Test Sound Holy Retribution State Large"] = {
1237813,
},
["[DNT] Test Sound Holy Retribution State Medium"] = {
1237814,
},
["CONVERSATION 09 - BOSS 2: ERASIUS SUNLASH"] = {
1237815,
},
["[DNT] Test Sound Holy Retribution State Small"] = {
1237816,
},
["[DNT] Draenei Home Portal"] = {
1237818,
},
["Shield Strength [DNT]"] = {
1237839,
},
["吸取護盾"] = {
1237842,
1251306,
1254246,
},
["萬無一失"] = {
1237851,
},
["顯示標的"] = {
1237852,
},
["裂地打擊"] = {
1237855,
1237856,
},
["CONVERSATION 13: BOSS 4 - DEGENTRIUS - ON DEATH"] = {
1237867,
},
["Cosmetic - Arcane Teleport"] = {
1237871,
},
["[DNT] Override Name: Tul'amar, Thrice-Exiled"] = {
1237873,
},
["NPE Mode Completed (DNT)"] = {
1237876,
},
["遠端超載"] = {
1237881,
},
["[DNT] Phased Enraged Lapbug"] = {
1237883,
},
["鑽地…"] = {
1237884,
},
["[DNT] Phased Creatures"] = {
1237890,
1237892,
},
["碎幕怒吼"] = {
1237893,
1238078,
1238079,
},
["搬運阿曼尼木箱"] = {
1237908,
},
["逆轉施法召喚鏡像"] = {
1237909,
},
["深入敵陣"] = {
1237913,
1237915,
1237916,
},
["Send Event and Private Conversation, conditioned [DNT]"] = {
1237917,
},
["[DNT] Timewalker's Might"] = {
1237921,
},
["[DNT] Add Need + Advert - Remove Weather Equipment"] = {
1237923,
},
["[DNT] Remove Weather Equipment"] = {
1237924,
},
["[DNT] Cancel \"Cosmetic Aura - Weather-Dependent\" auras"] = {
1237925,
},
["Disable DR Tracker"] = {
1237926,
},
["[DNT] Phase Flier Cosmetic"] = {
1237928,
},
["[DNT] Remix Intro Alt Skip"] = {
1237930,
},
["以太布萊恩塑形師"] = {
1237975,
1237983,
1237984,
1240273,
},
["布萊恩‧銅鬚服裝"] = {
1237945,
},
["根地蟹誘餌"] = {
1237963,
},
["節奏充能"] = {
1237978,
},
["生成花"] = {
1237981,
},
["變形成布萊恩"] = {
1237986,
},
["神秘霧霾"] = {
1237990,
1238023,
1238029,
1284993,
},
["Ethereal Control Zone 01 Visual [DNT]"] = {
1238001,
1319510,
},
["秘法外洩"] = {
1238002,
},
["Ethereal Control Zone 02 Visual [DNT]"] = {
1238005,
},
["Ethereal Control Zone 03 Visual [DNT]"] = {
1238006,
},
["Q05 - Ritual of Severing Vehicle - Shul'ka Warding 03 - Ward VFX [DNT]"] = {
1238012,
},
["Summon Portal [DNT]"] = {
1238018,
1247186,
},
["[DNT] 11.2 - Karesh - Tazavesh - Dome - Sound Squisher"] = {
1238021,
},
["裂隙瘋狂"] = {
1238024,
1245007,
1264756,
1264757,
1264780,
1264975,
1268901,
1268905,
1268994,
1268995,
},
["回來再戰！"] = {
1238028,
},
["撐住！"] = {
1238034,
},
["可能…撐不住了…"] = {
1238035,
},
["我會治好你的問題。"] = {
1238036,
},
["[DNT] Snack"] = {
1238037,
},
["嘿！小心點。"] = {
1238038,
},
["別站在那發呆！"] = {
1238040,
},
["艾恩的贈禮"] = {
1238045,
},
["差一點點就沒命了！"] = {
1238046,
},
["該火力全開了！"] = {
1238048,
},
["老布萊恩會罩你的！"] = {
1238049,
},
["Cosmetic - Submerged/Emerge"] = {
1238051,
},
["母熊之怒"] = {
1238053,
},
["Pick Event [DNT]"] = {
1238054,
},
["擾亂看守者"] = {
1238055,
},
["斬切儀式"] = {
1238056,
},
["Q1 Indicator [DNT]"] = {
1238086,
},
["Q2 Indicator [DNT]"] = {
1238087,
},
["Q01 - See En'liahn's Rift Madness Aura [DNT]"] = {
1238093,
},
["猛獸"] = {
1238100,
},
["陷捕者"] = {
1238102,
},
["豐富"] = {
1238103,
},
["投擲物件"] = {
1238113,
},
["[DNT] Affix Placard"] = {
1238136,
},
["能量線圈"] = {
1238137,
},
["Push Loot Arcane Transfer Staff (DNT)"] = {
1238138,
},
["光綻花粉"] = {
1238158,
},
["炎爆精通"] = {
1238171,
1238187,
},
["花粉湧動"] = {
1238173,
},
["收集/戰利品事件"] = {
1247416,
1247417,
1270338,
1270345,
1270397,
1289955,
1290050,
1290051,
1290067,
1290068,
1290072,
1290074,
1290076,
1290603,
1291704,
1292237,
1292240,
1292241,
},
["[DNT] Teleport to Freehold"] = {
1238188,
1238191,
},
["穿刺大地"] = {
1238231,
},
["癲狂綻放"] = {
1238190,
1238200,
1238203,
1255420,
},
["[DNT] Cancel Aura - Need/Advert - Weather Equip Removal"] = {
1238208,
},
["[DNT] Cancel Need/Advert aura on removal (timed)"] = {
1238209,
},
["PH"] = {
1238211,
1238212,
},
["地心探究者"] = {
1238213,
},
["搬運奧肯多爾桶子"] = {
1238227,
},
["束髮"] = {
1238239,
},
["Summon Guardians [DNT]"] = {
1238245,
},
["召喚祖爾賈拉"] = {
1238246,
},
["Encounter Done (DNT)"] = {
1238253,
},
["晨曦之井"] = {
1238254,
1242592,
},
["棘爪跳躍"] = {
1238261,
1238262,
1238263,
1269123,
1269126,
},
["先祖智慧"] = {
1238279,
},
["紋雕武器"] = {
1238281,
1238673,
},
["無痛終結"] = {
1238286,
},
["攜帶空碗"] = {
1238288,
1249993,
},
["殺意"] = {
1238295,
},
["[DNT] [AUTOGEN] Add Decor 1696 To Storage"] = {
1238344,
},
["酒桶之怒"] = {
1238362,
},
["[DNT] Cosmetic - Use (flying compat)"] = {
1238365,
},
["[DNT] Put on a raincloak (neighborhood watch)"] = {
1238383,
},
["鋒銳俯衝"] = {
1238439,
1238440,
},
["[DNT] Channel: Infuse Area With Void"] = {
1238441,
},
["[DNT] Hydra Head 1 Cosmetic Channel"] = {
1238452,
},
["How to Train Your Protegee Path Decision - 1 (Farstrider) (DNT)"] = {
1238455,
},
["How to Train Your Protegee Path Decision - 2 (Blood Knight) (DNT)"] = {
1238456,
},
["How to Train Your Protegee Path Decision - 3 (Magister) (DNT)"] = {
1238457,
},
["[DNT] Hydra Head 2 Cosmetic Channel"] = {
1238458,
},
["11.2 Delves - Ethereals - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
1238459,
},
["Tether Pull Trigger [DNT]"] = {
1238460,
1245954,
},
["[DNT] Hydra Head 3 Cosmetic Channel"] = {
1238461,
},
["創傷打擊"] = {
1238462,
},
["英雄世界級別"] = {
1238465,
1238841,
1238853,
1238860,
1238870,
1241193,
},
["交織結界"] = {
1238502,
},
["接種艾恩之塵"] = {
1238538,
1239029,
1285991,
},
["子彈種子"] = {
1238626,
1238630,
1238642,
},
["Generic - Root Self: 30 seconds (Hufton)"] = {
1238674,
},
["地底捕獵者"] = {
1238677,
},
["霜縛意志"] = {
1238680,
},
["蒼穹之步"] = {
1238684,
},
["入侵培育"] = {
1238698,
},
["雷歐娜向維菈娜回報阿達魯斯的事"] = {
1238707,
},
["史詩審判官"] = {
1238717,
},
["精良審判官"] = {
1238718,
},
["傳奇審判官"] = {
1238722,
},
["史詩服飾"] = {
1238723,
},
["普通審判官"] = {
1238724,
},
["[DNT] Vote To Abandon Stun Visual - LSH"] = {
1238738,
},
["蒼穹之舞"] = {
1238741,
1238745,
1238748,
},
["斷踝"] = {
1238744,
},
["[DNT] Cosmetic Rutaani Holy Missile"] = {
1238746,
},
["鑿腎"] = {
1238747,
},
["刺肝"] = {
1238749,
},
["碎地長矛"] = {
1238779,
1238780,
1238781,
1238782,
},
["[DNT] Ping Sheep"] = {
1238783,
},
["回音大鍋"] = {
1238789,
},
["超載探究"] = {
1238795,
},
["失落的傳說 - 完成"] = {
1238797,
},
["[DNT] Cosmetic Rutaani Holy Missile Area Units"] = {
1238800,
},
["[DNT] Cosmetic Rutaani Missile Area Lashers Only"] = {
1238802,
},
["[DNT] Sound - Sound Bus Override - Open World Player Sound Reduction"] = {
1238806,
},
["[DNT] Cosmetic Rutaani Use With Channel Hands Aura"] = {
1238808,
},
["惡魔之目"] = {
1268709,
},
["[DNT] Ping Sheep Dog"] = {
1238812,
},
["敵人類型與控場"] = {
1238815,
},
["[DNT] Azerite Shader"] = {
1238822,
},
["迅捷鬼靈龍鷹"] = {
1238827,
},
["[DNT] Transparent VFX Ghostly Cosmetic"] = {
1238839,
},
["啟程頌歌"] = {
1238846,
1238848,
},
["DNT 11.1.5 Repeatable Event - Dastardly Duos - FIXUP  Reset Stats and Scores"] = {
1238850,
},
["精通：內在怪物"] = {
1238855,
},
["普通世界級別"] = {
1238856,
1238862,
1305100,
},
["狂亂根鬚"] = {
1238857,
},
["[DNT] Cosmetic Saptor Jump Charge"] = {
1238863,
},
["暴風反響"] = {
1238875,
},
["[DNT] Cosmetic Grovecrawler Spit Missile Dest"] = {
1238877,
},
["濃霧降臨"] = {
1238883,
},
["Tell Player Send Farstrider Event (DNT)"] = {
1238887,
},
["Send Farstrider Defeat Event (DNT)"] = {
1238888,
},
["[DNT] Cosmetic Hydra Beam Channel"] = {
1238889,
},
["Send Blood Knight Defeat Event (DNT)"] = {
1238893,
},
["Tell Player Send Blood Knight Event (DNT)"] = {
1238894,
},
["墳塚精通"] = {
1238900,
1238902,
},
["玉蛟的祝福"] = {
1238901,
},
["精工"] = {
1238903,
1271387,
},
["[DNT] Emote WorkNoSheathe + Cloud"] = {
1238905,
},
["紅色小按鈕"] = {
1238939,
1238940,
1246977,
},
["[DNT] Flying Enabled"] = {
1238916,
},
["召喚哥布林陷阱"] = {
1238941,
},
["陷捕飛彈"] = {
1238942,
1238952,
1238953,
},
["一個訪客出現了！"] = {
1238961,
1238966,
1238967,
1239693,
1241045,
1241046,
1241047,
},
["援軍就在附近！"] = {
1238963,
1241048,
},
["DNT Rally Portal"] = {
1238965,
},
["尋仇誓言"] = {
1238975,
1238976,
1238977,
1238980,
1238984,
1238985,
1239135,
1239136,
},
["Eagle Event [DNT]"] = {
1238986,
},
["[DNT] Wayward Sheep"] = {
1238988,
},
["採集莓果"] = {
1239001,
},
["[dnt] Cosmetic - Fly and Use"] = {
1239005,
},
["<DNT> Transform Scale"] = {
1239025,
},
["<DNT> Transform Scale Large"] = {
1239026,
},
["卻敵"] = {
1239027,
},
["虛無落塵"] = {
1239036,
1239037,
},
["餘波盪漾"] = {
1239041,
1239044,
},
["Channeling (DNT)"] = {
1239042,
1239043,
},
["鮭魚池"] = {
1239051,
1239053,
1239214,
1239218,
},
["Siphoned Already! [DNT]"] = {
1239063,
},
["好吃花束"] = {
1239067,
},
["Captured Cultist (DNT)"] = {
1239070,
1239071,
},
["Determine Targets for Kill Credit [DNT]"] = {
1239076,
1270482,
1289060,
},
["斷踝射擊"] = {
1239079,
},
["終結守護"] = {
1239111,
1239112,
1239119,
1239128,
1239129,
1239167,
},
["重力崩潰"] = {
1239089,
1255453,
},
["風力"] = {
1239099,
},
["震耳"] = {
1239117,
},
["[DNT] Cosmetic - Sleeping Murloc"] = {
1239118,
},
["Fall go splat [DNT]"] = {
1239124,
1239125,
},
["似乎有些不對勁"] = {
1239126,
},
["虛無之光奔騰者"] = {
1245962,
1247592,
1247593,
1247594,
1248162,
1248163,
1248462,
1248463,
},
["[DNT] Magical Mischief"] = {
1239140,
},
["致命終結"] = {
1239144,
},
["想要斧頭嗎？"] = {
1239145,
},
["祖阿曼的客人"] = {
1239146,
},
["超載…"] = {
1239148,
},
["祝福：納羅拉克的威壓"] = {
1239152,
1239223,
1239295,
},
["傷勢加劇"] = {
1239153,
},
["祝福：哈拉齊的詭計"] = {
1239158,
1239217,
1239293,
},
["祝福：阿奇爾森的疾風"] = {
1239164,
1239215,
1239292,
},
["元素滿溢"] = {
1239170,
},
["祝福：賈納雷的永燃"] = {
1239171,
1239180,
1239181,
1239220,
1239294,
},
["祝福：永燃"] = {
1239178,
},
["Teleport Clone Behind (DNT)"] = {
1239189,
},
["<DNT> Learn 1st and 2nd Durable Information Storage Container Abilities"] = {
1239198,
},
["宇宙束縛"] = {
1239211,
1239213,
1292232,
1294036,
1294037,
1294039,
1294040,
},
["死亡鑽研"] = {
1239231,
1239232,
},
["Emote [DNT]"] = {
1239235,
},
["[DNT]Check interrupt"] = {
1239238,
},
["[DNT] Loa Blessing - Controller"] = {
1239239,
1239287,
},
["[DNT] Ping 02"] = {
1239250,
1267117,
},
["Blood Elf - Hold Book + Channel Spell [DNT]"] = {
1239257,
},
["Light Shield [DNT]"] = {
1239258,
1283897,
},
["Return Home - Finish [DNT]"] = {
1239259,
},
["征服者之阻"] = {
1239261,
1239262,
1239263,
1239264,
1239271,
1246540,
1251233,
1251234,
1251235,
},
["Conversation Aura: Roar [DNT]"] = {
1239266,
},
["Channel: Void Orb (Can Move) [DNT]"] = {
1239277,
1239369,
},
["[DNT] Cosmetic - Suspended in shadow"] = {
1239285,
},
["[DNT] Skyriding Slipstreams Active"] = {
1239297,
},
["採集蘋果"] = {
1239300,
},
["誘惑氣味"] = {
1239302,
1239349,
},
["收集補給品"] = {
1239303,
},
["發放補給品"] = {
1239304,
},
["投擲藥劑（衝擊）"] = {
1239308,
},
["混亂割裂"] = {
1239309,
1239310,
1239312,
},
["Push Loot Arcane Transfer Staff and Private Convo 1(DNT)"] = {
1239324,
},
["Push Loot Arcane Transfer Staff and Private Convo 2 (DNT)"] = {
1239325,
},
["Push Loot Arcane Transfer Staff and Private Convo 3 (DNT)"] = {
1239326,
},
["Rush [DNT]"] = {
1239328,
},
["Cancel Private Convos (DNT)"] = {
1239329,
},
["Cosmic Burn Visual"] = {
1239330,
},
["Glide [DNT]"] = {
1239331,
},
["Double Jump [DNT]"] = {
1239333,
},
["Channel: Void Orb (Flier Carrying) [DNT]"] = {
1239348,
},
["[DNT] Summon Queue Bunny pt. 2"] = {
1239353,
},
["[DNT] Summon Queue Bunny pt. 1"] = {
1239354,
},
["[DNT] I'm Queuing"] = {
1239357,
},
["相位穩定"] = {
1239358,
},
["重力輕風"] = {
1239359,
},
["[DNT] Lorewalking Teleport to Base"] = {
1239361,
1239362,
1239378,
1239383,
1239389,
1239406,
1239444,
1239446,
1239452,
1243403,
1262494,
1272381,
1272448,
1277657,
1285969,
1285989,
1286060,
1286175,
1286176,
1286231,
1286232,
1286255,
1286391,
1286425,
1286427,
1287401,
1290136,
1290184,
1290185,
1298105,
1310546,
1322562,
1322750,
1329829,
1329830,
},
["重力異常"] = {
1239363,
},
["[DNT] Queue is Moving"] = {
1239373,
},
["[DNT] First in Line"] = {
1239374,
},
["滯延死亡"] = {
1239377,
},
["Send Runaway Automaton Defeat Event (DNT)"] = {
1239379,
},
["Tell Player Send Final RP Event (DNT)"] = {
1239380,
},
["炫彩噴濺"] = {
1239386,
},
["Channel: Void Orb (Boss Carrying) [DNT]"] = {
1239391,
},
["搭乘雪球"] = {
1239393,
},
["[DNT] Spawn Portals"] = {
1239395,
1239397,
1239398,
},
["Hold Wine [DNT]"] = {
1239400,
},
["Hold Sack [DNT]"] = {
1239411,
},
["傳送階段4"] = {
1239417,
},
["虹吸管超載中…"] = {
1239418,
1239419,
1242886,
},
["弄沉那傢伙！"] = {
1239426,
1239427,
},
["Ready Anim [DNT]"] = {
1239441,
},
["和諧湧動"] = {
1270958,
},
["[DNT] Pulse"] = {
1239458,
1239459,
1241894,
},
["Enable [DNT]"] = {
1239475,
},
["[DNT] Send Event - 12.0 Z4 - Local 14 - Q0708 Accepted (DAS)"] = {
1239476,
},
["[DNT] Shop Spot Bunny - There's a Queue"] = {
1239481,
},
["[DNT] Shop Spot Bunny - Remove \"There's a Queue\" Aura"] = {
1239484,
},
["[DNT] Summon Queue Bunny pt. 3"] = {
1239485,
},
["食物祭品"] = {
1239489,
},
["接受祭品"] = {
1239491,
},
["混沌入侵"] = {
1239492,
},
["荒棄七弦琴"] = {
1239497,
1239504,
1263887,
1263888,
1263889,
1263891,
},
["Client Scene Checker (DNT)"] = {
1239500,
},
["階段1、2、3屍體"] = {
1239501,
},
["白銀射擊"] = {
1239502,
1260723,
},
["製造祭品"] = {
1239511,
},
["畫出精華"] = {
1239513,
},
["蒼穹猛擊"] = {
1239514,
1239516,
},
["倒出"] = {
1239517,
},
["10.1.0 Diablo Promo - Summon TG - Spawn Jump"] = {
1239518,
},
["[DNT] Food Supply Tracker"] = {
1239522,
},
["一道傳送門出現了！"] = {
1239530,
1239712,
},
["[DNT] Override"] = {
1239564,
1239587,
1239589,
1239593,
1239594,
1239629,
1239630,
1239631,
1239632,
1239634,
},
["碾碎頭顱"] = {
1239575,
},
["Frostmourne RP Credit [DNT]"] = {
1239584,
},
["[DNT] Fire: Line Wall"] = {
1239600,
},
["攜帶魚碗"] = {
1239605,
1250000,
},
["[DNT] Cosmetic Bonfire Aura"] = {
1239607,
1257705,
},
["即時治癒"] = {
1246799,
},
["已連接"] = {
1239611,
},
["Combat Phase - Void Decal 02 [DNT]"] = {
1239621,
},
["移除補給品"] = {
1239642,
},
["聖光瘋狂"] = {
1239648,
1242550,
1243188,
},
["粗暴之吻"] = {
1239664,
1239665,
1239668,
1239688,
},
["[DNT] FIRE VFX TEST"] = {
1239666,
},
["[DNT] Lightwood Weapon Swap"] = {
1239673,
},
["砍柴"] = {
1239682,
},
["光木劈斧"] = {
1239684,
},
["光木劈斧投擲"] = {
1239685,
},
["另一道傳送門出現了！"] = {
1239694,
},
["[DNT] AI Brains - Kneeling, Inspecting [WIP]"] = {
1239701,
},
["[DNT] AI Brains - Kneeling, Inspecting"] = {
1239702,
},
["[DNT] Trader Hint"] = {
1239704,
1239777,
1239778,
1239779,
1239780,
1239782,
1239783,
1239786,
1239787,
},
["虛無迷霧"] = {
1239705,
1269590,
1271416,
},
["凱瑞西記憶水晶"] = {
1240555,
1240556,
1240557,
1240558,
1240559,
1241321,
1244024,
},
["高一點！"] = {
1239719,
},
["閃爍大門"] = {
1239725,
1239752,
1256937,
},
["光綻漩渦"] = {
1239738,
1239741,
1239799,
},
["[DNT] Cowering from Weather pt. 1"] = {
1239747,
},
["[DNT] Lightbloom Vortex Cosmetics"] = {
1239748,
},
["召喚閃爍大門"] = {
1239749,
},
["傳送門風暴！"] = {
1239753,
},
["靈魂穿刺"] = {
1239754,
1239758,
1239761,
},
["靈魂步伐"] = {
1294101,
},
["Guardian: Taelia  (DNT)"] = {
1239759,
},
["泰莉亞"] = {
1239760,
},
["Guardian: Salandria  (DNT)"] = {
1239763,
},
["瑟蘭德雅"] = {
1239764,
},
["取消守護者"] = {
1239765,
},
["Summon Paladins (DNT)"] = {
1239767,
},
["踐踏暗影"] = {
1239770,
},
["[DNT] Teleport to Oribos"] = {
1239784,
1239785,
},
["為玩家歡呼"] = {
1239801,
},
["地貌改造之地"] = {
1239802,
},
["光火"] = {
1239824,
1256260,
},
["光火射線"] = {
1239830,
1253796,
},
["[DNT] Market Adds Summon Dummy"] = {
1239834,
},
["AI Brains - WALean Breakable (VAR 01,02) (DNT)"] = {
1239839,
},
["Holding Knife [DNT]"] = {
1239840,
},
["[DNT] Ping Void Stalk"] = {
1239842,
},
["[DNT] Track and Face Demon Creator"] = {
1239843,
1289992,
},
["[DNT] Kill Critter"] = {
1239846,
},
["[DNT]Machine opening + Energy visual buff"] = {
1239862,
1246963,
1246988,
},
["[DNT] Cowering from Weather pt. 2"] = {
1239863,
},
["[DNT]Machine close + closed buff"] = {
1239865,
1247208,
},
["[DNT] - Lightbloom"] = {
1239866,
1239867,
1239869,
},
["[DNT]I am alive!!!!"] = {
1239868,
},
["變身：梟獸"] = {
1239882,
1260585,
},
["變身：哈拉尼爾"] = {
1239883,
},
["變身：熊"] = {
1239885,
},
["[DNT] Nature Casting"] = {
1239898,
},
["小型慣性護身符"] = {
1239917,
},
["小型生命護身符"] = {
1239922,
},
["矯捷護身符"] = {
1239928,
},
["精通護身符"] = {
1239930,
},
["兇蠻護身符"] = {
1239932,
},
["適應護身符"] = {
1239935,
},
["蝙蝠之大型護身符"] = {
1239937,
},
["貓鼬之大型護身符"] = {
1239940,
},
["哈謝聖壇"] = {
1239950,
},
["[DNT] Callum Anim Replacer"] = {
1239952,
},
["[DNT] Callum Cosmetic Anim 01"] = {
1239957,
},
["Jump to Summon the Worm - Proc [DNT]"] = {
1239969,
},
["[DNT] Moonkin Beam Visual"] = {
1239971,
},
["虛無砲塔"] = {
1239979,
},
["[DNT]World Effect Aura"] = {
1239982,
},
["[DNT]time to spawn Enforcer"] = {
1239992,
},
["Create Midnight Flask of Haste (DNT)"] = {
1239993,
1239994,
},
["[Do not use][DNT]Pick add become Enforcer"] = {
1239996,
},
["[DNT]Spotlight Aura"] = {
1239999,
},
["[Do not use]Check melee or Enforcer"] = {
1240001,
},
["[Do not use]Check Range or Enforcer"] = {
1240004,
},
["[DNT]Cancle aura"] = {
1240009,
},
["Create Midnight Flask of Mastery (DNT)"] = {
1240013,
1240041,
},
["Create Midnight Flask of Versatility (DNT)"] = {
1240014,
1240015,
},
["Create Midnight Flask of Critical Strike (DNT)"] = {
1240016,
1240017,
},
["癒言術：耀"] = {
1240020,
},
["為了兄弟會！"] = {
1240021,
1240022,
1240341,
1240342,
1240343,
},
["[DNT] Rainbow Teleport Impact"] = {
1240024,
},
["無縛狂怒"] = {
1240025,
1240027,
},
["祝福劍刃風暴"] = {
1240033,
1240034,
1240412,
1240428,
1240429,
},
["[DNT] Intermission"] = {
1240048,
1240067,
1240068,
1240070,
1240072,
1240073,
1240074,
1240076,
1240077,
1240078,
1240311,
1240312,
1240313,
1240314,
1240530,
},
["Conversation Aura: Talk/Question/No [DNT]"] = {
1240063,
},
["[DNT] Blackout"] = {
1240066,
},
["[DNT]Bound By Fate Prevention Aura"] = {
1240075,
},
["[DNT] Pauldron Cosmetic"] = {
1240081,
},
["製造窗：至暗之夜精煉藥劑大鍋"] = {
1240090,
},
["晦暗水域"] = {
1240091,
},
["Midnight Flask Cauldron Tracker (DNT)"] = {
1240092,
},
["光落"] = {
1240098,
1240100,
},
["注意到你"] = {
1240110,
},
["11.2 Delves - Ethereals01 - V04 - Stuck in Pit Guidance (Hufton)"] = {
1240117,
},
["召喚暗影複製體"] = {
1240119,
},
["吸取指向星"] = {
1240123,
},
["[DNT] Faerin and Eitrig [FAE] [TLS] temp convo"] = {
1240125,
},
["自我畫面晃動 - 強 + 表情符號 + 首領生成"] = {
1240128,
},
["Enchant Visual - Test - RONQ"] = {
1240130,
},
["自我畫面晃動 - 弱"] = {
1240132,
},
["自我畫面晃動 - 弱 + 表情符號"] = {
1240133,
},
["泰坦碎片結合"] = {
1240134,
1245245,
1245252,
1245271,
},
["自我畫面晃動 - 中 + 表情符號"] = {
1240135,
},
["自我畫面晃動 - 中"] = {
1240136,
},
["虛無影響"] = {
1240138,
},
["[DNT] Heroic Spirit Healer Visual"] = {
1240147,
},
["殺戮者的藥劑"] = {
1240148,
},
["榮譽警戒"] = {
1240157,
},
["強力宇宙"] = {
1240158,
},
["恢復噴劑"] = {
1240164,
1251599,
},
["11.2 K'aresh - Complex 01 - Rare - Malek'ta - Area Trigger"] = {
1240176,
},
["星穹之火"] = {
1240185,
},
["吞噬者誓約"] = {
1240187,
1241345,
},
["雕塑星辰"] = {
1240188,
},
["腐朽領域"] = {
1240232,
},
["[DNT] Heroic Spirit Healer"] = {
1240207,
},
["粉碎之擊"] = {
1240210,
1240222,
1240257,
},
["閃逝火焰"] = {
1240217,
},
["虛誕群聚者"] = {
1240229,
1240231,
1240321,
1240322,
1241525,
1241526,
1241942,
1241943,
},
["無情強風"] = {
1240235,
},
["振奮噴濺"] = {
1240237,
},
["Create Midnight Mana Potion (DNT)"] = {
1240238,
1240246,
},
["Create Light's Potential Potion (DNT)"] = {
1240239,
1240247,
},
["Create Potion of Zealotry (DNT)"] = {
1240241,
1240248,
},
["Create Potion of Recklessness (DNT)"] = {
1240242,
1240249,
},
["Create Draught of Rampant Abandon (DNT)"] = {
1240244,
1240250,
},
["Create Potion of Devoured Dreams (DNT)"] = {
1240245,
1240252,
},
["驚懼傳送"] = {
1240254,
},
["Feign Death [DNT]"] = {
1240256,
1250209,
},
["Midnight Potion Cauldron Tracker (DNT)"] = {
1240258,
},
["伊露恩的挑戰"] = {
1240283,
1240285,
},
["<DNT> Belt Acquire - Set 1st Element for Tootlip"] = {
1240293,
},
["徹底毀滅"] = {
1240310,
},
["[DNT] Cowering from Weather pt. 0"] = {
1240316,
},
["[DNT] Cowering from Weather pt. 3"] = {
1240318,
},
["建造甬道之門"] = {
1240320,
1248062,
},
["[dnt] trigger volatile energy reservoir"] = {
1240335,
},
["[DNT] Test spell"] = {
1240349,
},
["[DNT] Activate Abductor Gate"] = {
1240353,
},
["能量水晶光束"] = {
1240362,
},
["指示 - 費倫"] = {
1240369,
},
["Cosmetic Cosmic Missile"] = {
1240370,
},
["Cosmetic Cosmic Missile (Missile)"] = {
1240371,
1291100,
},
["Arcane Missile On Bunny"] = {
1240374,
},
["囂張"] = {
1240379,
},
["囂張強化"] = {
1240381,
},
["[Do not use]Living Silk Barrier"] = {
1240382,
1240393,
},
["[DNT] Altar B - Rare Active Aura"] = {
1240877,
1242406,
},
["Cancel Elemental Auras [DNT]"] = {
1240402,
},
["雷霆之母的凝視"] = {
1240406,
},
["雷霆之母禱言"] = {
1240407,
},
["[DNT] Alert Visual"] = {
1240411,
},
["暗影複製體生成"] = {
1240435,
},
["Block Fog (DNT)"] = {
1240441,
},
["召喚挑戰房間"] = {
1240447,
},
["蘑菇纏身"] = {
1240569,
},
["[DNT] [Object Name]"] = {
1240575,
},
["迅子滑行"] = {
1240576,
},
["Set Target 1 [DNT]"] = {
1240592,
},
["Set Target 2 [DNT]"] = {
1240593,
},
["Set Target 3 [DNT]"] = {
1240594,
},
["Set Target 4 [DNT]"] = {
1240595,
},
["Set Target 5 [DNT]"] = {
1240596,
},
["Set Target 6 [DNT]"] = {
1240597,
},
["Set Target 7 [DNT]"] = {
1240598,
},
["Set Target 8 [DNT]"] = {
1240599,
},
["Set Target 9 [DNT]"] = {
1240600,
},
["Set Target 10 [DNT]"] = {
1240601,
},
["Set Target 11 [DNT]"] = {
1240602,
},
["Set Target 12 [DNT]"] = {
1240603,
},
["Set Target 13 [DNT]"] = {
1240604,
},
["Set Target 14 [DNT]"] = {
1240605,
},
["Set Target 15 [DNT]"] = {
1240606,
},
["Set Target 16 [DNT]"] = {
1240607,
},
["Set Target 17 [DNT]"] = {
1240608,
},
["Set Target 18 [DNT]"] = {
1240609,
},
["Set Target 19 [DNT]"] = {
1240610,
},
["Set Target 20 [DNT]"] = {
1240611,
},
["Set Target 21 [DNT]"] = {
1240612,
},
["Set Target 22 [DNT]"] = {
1240614,
},
["Set Target 23 [DNT]"] = {
1240615,
},
["Set Target 24 [DNT]"] = {
1240616,
},
["Set Target 25 [DNT]"] = {
1240617,
},
["Set Target 26 [DNT]"] = {
1240619,
},
["Set Target 27 [DNT]"] = {
1240620,
},
["Set Target 28 [DNT]"] = {
1240621,
},
["Set Target 29 [DNT]"] = {
1240622,
},
["Set Target 30 [DNT]"] = {
1240623,
},
["Set Zone 1 [DNT]"] = {
1240624,
},
["Set Zone 2 [DNT]"] = {
1240625,
},
["Set Zone 3 [DNT]"] = {
1240626,
},
["Set Zone 4 [DNT]"] = {
1240627,
},
["Set Difficulty 1 [DNT]"] = {
1240628,
},
["Set Difficulty 2 [DNT]"] = {
1240629,
},
["Set Difficulty 3 [DNT]"] = {
1240630,
},
["Reset Data [DNT]"] = {
1240631,
1271707,
},
["[DNT-TEST] Happy Balloon Day! (LSH COPY)"] = {
1240644,
},
["水晶塔毀滅"] = {
1240693,
},
["削切追擊"] = {
1240714,
1240717,
1240718,
1240726,
},
["以太護板"] = {
1240725,
},
["[DNT] Prelaunch 03 Boss Event"] = {
1240740,
},
["Void Shard Visual [DNT]"] = {
1240747,
},
["Ride (DNT)"] = {
1240753,
},
["拔除枯萎植物藤蔓"] = {
1240769,
},
["移除蘑菇"] = {
1240775,
},
["魔化飼養者"] = {
1240777,
1240778,
1247691,
},
["[DNT] Legion Remix - Global Creature Spawn"] = {
1240780,
},
["Channel: Cosmic Void Books Flying [DNT]"] = {
1240799,
},
["Dummy Ping, conditioned [DNT]"] = {
1240829,
},
["上"] = {
1240840,
},
["下"] = {
1240841,
},
["Random Choice - Normal [DNT]"] = {
1240867,
},
["[DNT] Altar A - Altar Active Aura"] = {
1240868,
},
["[DNT] Altar A - Rare Active Aura"] = {
1240871,
1242148,
},
["[DNT] Altar B - Altar Active Aura"] = {
1240876,
},
["[DNT] Altar C - Altar Active Aura"] = {
1240882,
},
["[DNT] Altar C - Rare Active Aura"] = {
1240883,
1242409,
},
["Periodic Widget Modifier (DNT)"] = {
1240895,
},
["Item - Evergreen - Meteor Scaling Token Dummy"] = {
1240903,
},
["相移祈願"] = {
1240904,
1241172,
},
["強化蝕星蔽月"] = {
1240906,
},
["[DNT] Arcane Beam Visual"] = {
1240917,
1247559,
1253556,
1254377,
1286700,
},
["Cancel Conv (DNT)"] = {
1240920,
},
["失序彈幕"] = {
1240998,
},
["閃爍的甬道之門"] = {
1240991,
1240995,
},
["秘法暈眩"] = {
1240993,
},
["不請自來之力"] = {
1240999,
},
["Create Item - Outsider's Gear [DNT]"] = {
1241001,
},
["雪球消除效果"] = {
1241006,
},
["UI Toast [DNT]"] = {
1241010,
},
["地獄尖嘯"] = {
1241014,
},
["最後警告"] = {
1241023,
},
["[DNT]Solution Display Filter Aura"] = {
1241034,
},
["亡者恐懼"] = {
1241037,
},
["[DNT] 11.1.7 Diablo Promo - Fallen Coward"] = {
1241038,
1250637,
},
["[Do not use]Mystweave Tether"] = {
1241039,
1241040,
1241042,
1241043,
1241044,
1241053,
1241060,
},
["[DNT] 11.1.7 Diablo Promo - Diabolic Bovine"] = {
1241041,
},
["[DNT] Prelaunch 04 Boss Event"] = {
1241052,
},
["[DNT] Lightbloom Boss 3 Spirit Cosmetic State"] = {
1241064,
},
["Quest Bang [DNT]"] = {
1241065,
},
["放下劍"] = {
1241066,
},
["谷之魂靈"] = {
1241067,
1241075,
},
["[DNT] Available for Petting"] = {
1241068,
},
["撫摸動物"] = {
1241073,
},
["刺客祭品"] = {
1241078,
},
["Combat Phase - Void Fire (Small) [DNT]"] = {
1241085,
},
["夢境孢子"] = {
1241091,
},
["Combat Phase - Void Fire (Large) [DNT]"] = {
1241092,
},
["Add Leave Need [DNT]"] = {
1241094,
},
["怒兆的決心"] = {
1241097,
},
["刺客本領"] = {
1241101,
},
["You Can Leave [DNT]"] = {
1241110,
1289288,
},
["離開注意"] = {
1241111,
},
["Q04a - Distance Tracker (Periodic)/Detector Quest - Tracker Ping [DNT]"] = {
1241119,
},
["Push Loot Farstrider Recommendation (DNT)"] = {
1241126,
},
["Push Loot Blood Knight Recommendation (DNT)"] = {
1241127,
},
["You Can't Leave [DNT]"] = {
1241128,
1258072,
},
["Push Loot Magister Recommendation (DNT)"] = {
1241129,
},
["連累"] = {
1241135,
},
["安全保障"] = {
1241138,
},
["Gore Burst [DNT]"] = {
1241145,
},
["Covered in Gore [DNT]"] = {
1241146,
},
["腐臭疾衝"] = {
1241155,
1241249,
},
["Interrogation (DNT)"] = {
1241156,
1241158,
},
["聖光羽毛"] = {
1282400,
1282401,
1282407,
},
["虛無羽毛"] = {
1282409,
1282410,
1282411,
},
["施暴"] = {
1241164,
},
["虛空倉庫：帷幕卷軸"] = {
1241165,
1241166,
},
["恢復祭品"] = {
1241187,
},
["強化瑞西"] = {
1241190,
},
["迅捷祭品"] = {
1241191,
},
["[DNT] Sequenced Clues"] = {
1241195,
},
["[DNT] Second Clue"] = {
1241197,
},
["[DNT] Third Clue"] = {
1241198,
},
["[DNT] Heroic World Tier Scaling"] = {
1241201,
},
["[DNT] Challenge Shul'ka"] = {
1241207,
},
["[DNT] ReverseCast: Challenge Shul'ka"] = {
1241208,
},
["[DNT] Phase Phase burrower Cosmetic"] = {
1241209,
},
["蘑菇爆炸"] = {
1241213,
},
["[DNT] Butterfly Druid Ping"] = {
1241215,
},
["[DNT] Vision of Self"] = {
1241218,
},
["族母護幼"] = {
1241219,
},
["爆發接種"] = {
1241220,
},
["[DNT] Summon Vision of Self"] = {
1241222,
},
["軟泥突襲"] = {
1241223,
},
["奧紋之服"] = {
1241227,
1241262,
},
["[DNT] Six Stacks"] = {
1241229,
},
["[DNT] Five Stacks"] = {
1241230,
},
["[DNT] Prelaunch 14 Boss Event"] = {
1241232,
},
["[DNT] Four Stacks"] = {
1241233,
},
["[DNT] Three Stacks"] = {
1241234,
},
["妖術之王法杖"] = {
1241235,
},
["[DNT] Two Stacks"] = {
1241236,
},
["[DNT] One Stacks"] = {
1241237,
},
["12.0 Delves - DevouringHost01 - V01 - Carry Object: Summon (Hufton)"] = {
1241256,
},
["[DNT] Brain Channel - Leaning forward/down, Inspecting"] = {
1241259,
},
["[DNT] Grab"] = {
1241261,
},
["[DNT] Prelaunch 15 Boss Event"] = {
1241264,
},
["[DNT] Prelaunch 16 Boss Event"] = {
1241266,
},
["鋒利之喉"] = {
1241278,
},
["灰燼之蛋"] = {
1241280,
1241869,
1243217,
1243222,
1263450,
1267118,
},
["Pick Aura [DNT]"] = {
1241284,
},
["奧紋無懼"] = {
1241289,
1241467,
},
["[DNT] Maintain Advert - Converse with Me"] = {
1241290,
},
["秘法鑽地"] = {
1241294,
1241297,
1241307,
1241310,
1241330,
},
["真實呼喚幻象"] = {
1241295,
},
["衝刺順劈斬"] = {
1241298,
1241299,
1241308,
1241309,
},
["[DNT] OC Delve Belt Initial Setting"] = {
1241315,
},
["墜落虛無"] = {
1241317,
1250982,
1250993,
1250994,
},
["真實呼喚傳承石 - 幻象"] = {
1241327,
},
["[DNT] Prelaunch 05 Boss Event"] = {
1241332,
},
["死亡之落"] = {
1241333,
1241875,
1246709,
},
["纏塵鑽地"] = {
1241334,
1241336,
1241337,
1241342,
1241343,
1241344,
},
["[DNT]Generic Power Bar Color - Grey/Web"] = {
1241348,
},
["[DNT]Machine go Range"] = {
1241349,
},
["[DNT]Machine go LT"] = {
1241350,
},
["女神指引幻象"] = {
1241353,
},
["[DNT] Prelaunch 18 Boss Event"] = {
1241364,
},
["Legion Invasion Spawn"] = {
1241366,
},
["惡魔爐石"] = {
1241367,
},
["混沌信標"] = {
1241368,
1241370,
1241371,
1241372,
1241374,
1241375,
1241376,
1241377,
1241378,
1272246,
1272247,
1272252,
1272253,
1272254,
},
["[DNT] Brain Channel - Lean forward, Inspect (short)"] = {
1241369,
},
["[DNT] Void Stalker Emerge Area Trigger"] = {
1241373,
},
["[DNT] Summoned Chaos"] = {
1241379,
1252159,
},
["<DNT> Push Celestial Invitation"] = {
1241380,
},
["[DNT] Prelaunch 11 Boss Event"] = {
1241402,
},
["[DNT] Prelaunch 17 Boss Event"] = {
1241403,
},
["[DNT] Prelaunch 08 Rift Event"] = {
1241404,
},
["[DNT] Prelaunch 10 Boss Event"] = {
1241408,
},
["[DNT] Prelaunch 12 Boss Event"] = {
1241411,
},
["[DNT] Prelaunch 06 Boss Event"] = {
1241415,
},
["[DNT] Prelaunch 09 Boss Event"] = {
1241416,
},
["閃避移位"] = {
1241419,
1241420,
1241513,
},
["Cosmetic - Entangling Roots Visual - At Feet"] = {
1241424,
},
["暫時撤退"] = {
1241425,
},
["哀悼打擊"] = {
1241427,
},
["Void Beam to Focus [DNT]"] = {
1241461,
},
["冰川之墓"] = {
1241463,
1241468,
1241533,
1241556,
},
["蒼火烙印"] = {
1241500,
1241555,
1241559,
1241563,
},
["No Highlight Exclusion Aura [DNT]"] = {
1241516,
},
["開啟主城傳送門"] = {
1241527,
},
["魔法沉睡"] = {
1241536,
1241539,
},
["太陽之井的祝福"] = {
1241545,
1241552,
},
["暮光之刃戰術訓練"] = {
1241557,
},
["Active Ambush [DNT]"] = {
1241561,
},
["暮光壁壘"] = {
1241564,
1254718,
},
["凋暮怒濤"] = {
1241565,
},
["Ambush Blocker [DNT]"] = {
1241566,
},
["Blood Elf - Hold Void Crystal [DNT]"] = {
1241579,
},
["鎖定伏擊"] = {
1241591,
},
["復仇決心"] = {
1241600,
},
["準備好進入『帷幕市集』塔札維許"] = {
1241604,
1241859,
1241861,
},
["抗性卷軸"] = {
1241625,
},
["獻祭虛無行者"] = {
1241648,
},
["重獲羈絆"] = {
1241650,
},
["暗影忿怒"] = {
1241658,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Spawn Spell (Hufton)"] = {
1241673,
},
["智慧佈道"] = {
1241674,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Interact (Hufton)"] = {
1241675,
},
["虛無敕令"] = {
1265793,
},
["Sendrax History (DNT)"] = {
1241684,
},
["影爪猛擊"] = {
1241686,
1241692,
1241768,
1241769,
1241770,
1241836,
1244012,
1244097,
1244100,
1244101,
1244114,
1244293,
1272329,
1273152,
1273153,
1281906,
},
["[DNT] Obelisk Check"] = {
1241697,
},
["[DNT] Obelisk Spawned"] = {
1241698,
},
["[DNT] Spawn Obelisk"] = {
1241701,
1272255,
},
["屍海戰術"] = {
1241705,
},
["瘋狂行軍"] = {
1241707,
1244158,
},
["屍體階段4"] = {
1241709,
},
["[DNT] Obelisk Visuals"] = {
1241731,
},
["[DNT] Void Orb Visual"] = {
1241746,
1242519,
},
["要求祭品"] = {
1241752,
1241814,
1252196,
},
["傳送門灌注"] = {
1241776,
1241778,
1242162,
1242185,
},
["影衛傳送門"] = {
1241754,
1241772,
1241781,
},
["[DNT] Void Orb Credit"] = {
1241755,
1242520,
1258108,
},
["[DNT] On Quest Accept - Event"] = {
1241771,
},
["猛擊狂亂"] = {
1241774,
1241832,
1243875,
},
["Despawn Ambush [DNT]"] = {
1241775,
},
["[DNT] Outsiders helped"] = {
1241780,
},
["哈拉齊的利爪"] = {
1241784,
1252814,
},
["[DNT] Arriving to Cave"] = {
1241804,
},
["[DNT] Entering the Cave"] = {
1241811,
},
["攜帶長柄武器"] = {
1241816,
},
["時光扭曲的迅捷方尖碑"] = {
1241820,
},
["海洋之球"] = {
1241823,
},
["時光扭曲的恢復方尖碑"] = {
1241825,
},
["時光扭曲的刺客方尖碑"] = {
1241826,
},
["[DNT] Give me your buff!"] = {
1241827,
},
["與浪同行"] = {
1241830,
},
["暮光之刃反應訓練"] = {
1241835,
},
["「燃燒中」"] = {
1241839,
},
["艾恩哈拉精華"] = {
1241846,
1259755,
1259762,
},
["迅捷反應"] = {
1241851,
},
["穢邪獻祈"] = {
1241858,
},
["[DNT] Brain Channel - Lean forward, Use (short)"] = {
1241860,
},
["Prey Scouting Map Validation Aura [DNT]"] = {
1241863,
},
["[DNT] Boss 02 Hiding Aura"] = {
1241865,
},
["[DNT] Boss 02 RP Teleport"] = {
1241873,
},
["意外偷襲"] = {
1241884,
},
["[DNT] Kobyss Movement Speed Boost - Cosmetic"] = {
1241885,
},
["反應遲緩"] = {
1241886,
},
["囓咬花瓣"] = {
1242889,
1242890,
},
["12.0 Delves - DevouringHost01 - V01 - Dead Solider: Spawn Spell (Hufton)"] = {
1241907,
},
["[DNT] Speed Boost - Fake"] = {
1241909,
1242100,
},
["En'liahn Periodic Cosmetic Stun [DNT]"] = {
1241921,
},
["惱人的傳送門"] = {
1241931,
},
["En'liahn Periodic Cosmetic Stun - Controller for Summoned En'liahn [DNT]"] = {
1241933,
},
["[DNT] Spawn M loop 1"] = {
1241936,
},
["Cosmetic - SitChairLow and Eat Apple"] = {
1241939,
},
["[DNT] Summon Fidoficus"] = {
1241941,
1241955,
},
["為盟友占卜"] = {
1241944,
},
["獻祭多頭蛇"] = {
1241947,
},
["Start RTC: Allies [DNT]"] = {
1241950,
},
["Jump: Allies [DNT]"] = {
1241951,
},
["回復祝福"] = {
1241952,
},
["Q04b - First Aln'haran Tear collapsed - Kill Credit with Label to Player Only [DNT]"] = {
1241953,
},
["回復之球"] = {
1241956,
},
["[DNT] Spawn M loop 3"] = {
1241963,
},
["Credit: Injured Allies Observed [DNT]"] = {
1241970,
},
["為敵人占卜"] = {
1241971,
},
["為俘虜占卜"] = {
1241972,
},
["Jump: Voidstalker Look [DNT]"] = {
1241974,
},
["Start RTC: Voidstalker [DNT]"] = {
1241975,
},
["Credit: Voidstalker Observed [DNT]"] = {
1241976,
},
["Jump: Captured [DNT]"] = {
1241978,
},
["Start RTC: Captured [DNT]"] = {
1241979,
},
["Credit: Captured Observed [DNT]"] = {
1241980,
},
["凱瑞西定時炸彈"] = {
1241991,
1242024,
},
["挑戰者祭品"] = {
1241993,
},
["直線偵測"] = {
1241994,
},
["[DNT] Prelaunch 07 Boss Event"] = {
1242001,
},
["嘗試解除陷阱"] = {
1242005,
1259286,
1259477,
},
["[DNT] Prelaunch 13 Boss Event"] = {
1242007,
},
["召喚的焰翼"] = {
1242012,
},
["[DNT] Fade"] = {
1242014,
1244256,
},
["[DNT] 11.1.7 Diablo Promo Treasure Goblin - Affix - Health Globes - Bunny"] = {
1242015,
},
["撞我"] = {
1242017,
},
["控制者"] = {
1242020,
1255297,
},
["影爆長矛"] = {
1242028,
1242045,
1242070,
},
["不祥顫動"] = {
1242030,
},
["雙重回音"] = {
1242031,
1242759,
},
["[DNT] Inscribed Oar"] = {
1242037,
},
["愚人金狂熱"] = {
1242043,
},
["激化侵略"] = {
1242072,
1242074,
},
["汙染"] = {
1242073,
1269352,
1269355,
},
["[DNT] Speed Boost - Fake - Revealed"] = {
1242103,
},
["[DNT] Speed Boost - Fake - Warning"] = {
1242113,
},
["電流之潮"] = {
1242118,
},
["甦醒狂暴"] = {
1242119,
1242122,
},
["甦醒與狂暴"] = {
1242125,
},
["Goal Area Trigger (DNT)"] = {
1242132,
},
["無窮虛無"] = {
1242134,
1284468,
},
["兇殘裂爪"] = {
1242135,
},
["[TEMP] Abundance - Enchanting - Combat Phase"] = {
1242141,
},
["日沐光線"] = {
1242149,
},
["[DNT] M loop 1 pre"] = {
1242150,
},
["[DNT] LT Shine before spawn"] = {
1242155,
},
["晨曦之井餘波"] = {
1242160,
},
["[dnt] Ethereal missile"] = {
1242166,
},
["亡域纏繞"] = {
1242172,
1242174,
1242175,
},
["護光者荒疫"] = {
1242180,
1242213,
},
["[DNT] Orweyna Walking to War Gear"] = {
1242181,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Spawn Spell (Hufton)"] = {
1242190,
},
["野蠻動盪"] = {
1242192,
1275887,
},
["Cosmetic - Shadowstep"] = {
1242215,
},
["傳送虛弱"] = {
1261411,
},
["諾斯溫的急躁"] = {
1242240,
},
["散播荒疫"] = {
1242244,
},
["時光奔走"] = {
1242245,
1243496,
},
["加強束縛"] = {
1242250,
},
["[DNT] 1 Hour Spawn Timer"] = {
1242256,
},
["注能刺羽"] = {
1282768,
1282776,
},
["低階食屍鬼消除"] = {
1242274,
},
["[DNT] No Flirting"] = {
1242275,
},
["[DNT] Air Tank Cosmetic"] = {
1242277,
},
["[DNT] machine Shine before spawn"] = {
1242288,
},
["死亡領主"] = {
1256813,
},
["[DNT] M loop 2 pre"] = {
1242290,
},
["[DNT] M loop 3 pre"] = {
1242291,
},
["[DNT] Pre- machine visual Check"] = {
1242292,
},
["扭動之帶"] = {
1242303,
},
["Custom Hunt [DNT]"] = {
1242305,
},
["湧流"] = {
1242325,
1243506,
1243544,
1243570,
1243578,
1243611,
1243620,
1243624,
1243649,
1243663,
1243669,
1247397,
},
["快速虹吸器"] = {
1242340,
1242341,
1242342,
},
["與以太同調"] = {
1242344,
1242345,
1242346,
},
["[DNT] Ping Compressed Air"] = {
1242348,
},
["秘法海嘯"] = {
1245422,
},
["煉獄躍擊"] = {
1242371,
1277058,
},
["Summon Anguish [DNT]"] = {
1242379,
1242380,
1242385,
},
["失序裂隙"] = {
1242388,
1243941,
1244112,
1246616,
},
["Sean's Blocking Aura (DNT)"] = {
1242392,
},
["[DNT] Delves Boss Underwater Effect"] = {
1242411,
},
["Trap Activated [DNT]"] = {
1242427,
},
["Despawn Ping [DNT]"] = {
1242428,
},
["來自阿拉特守護者的任務接受對話"] = {
1242435,
},
["憤怒衝鋒"] = {
1242453,
1242543,
},
["平靜活力"] = {
1242468,
1285660,
},
["[DNT] Galvanic Tide - Base"] = {
1242491,
},
["[DNT] Voidling"] = {
1242494,
},
["KristyTest"] = {
1242505,
},
["離開區域警告！"] = {
1242508,
},
["宇宙爐石"] = {
1261068,
},
["脫離故事書頁"] = {
1242510,
1252945,
1252959,
1279802,
1286887,
1304315,
},
["呼喚沙丘飛行者"] = {
1242521,
1244891,
},
["一根掃帚"] = {
1242527,
},
["魅影之爪"] = {
1242547,
1242552,
},
["Dissolve In Visual"] = {
1242548,
},
["[DNT] Stop dressing like that"] = {
1242549,
},
["凋零鐮刀"] = {
1242561,
1282565,
},
["黑淵狂亂"] = {
1242590,
1242591,
1242593,
1242595,
1242603,
1242605,
1242606,
1242612,
1242615,
1242644,
1243004,
},
["膿瘡腐化"] = {
1242601,
},
["時光扭曲的殘暴方尖碑"] = {
1242607,
},
["時光扭曲的虛無方尖碑"] = {
1242609,
},
["時光扭曲的挑戰者方尖碑"] = {
1242610,
},
["時光扭曲的契約方尖碑"] = {
1242611,
},
["荒疫降臨"] = {
1242616,
1271974,
1271975,
},
["[DNT] Leviathan Cosmetic Aura"] = {
1242620,
},
["召喚末日守衛挑戰者"] = {
1242621,
},
["Wrath of Void (DNT)"] = {
1242626,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: ChannelCastDirected and Cower (Hufton)"] = {
1242665,
},
["影刃"] = {
1242678,
},
["[DNT] 項目 - 玩家選擇，豐足行動"] = {
1242684,
},
["綻放之腐"] = {
1242691,
1242749,
1242969,
},
["協助艾蘭里亞"] = {
1242696,
1242709,
},
["同步諧波"] = {
1242699,
},
["[DNT] Quest - Accept"] = {
1242701,
1243525,
},
["[DNT] Z3 Quest Accept"] = {
1242702,
},
["[DNT] Ping Flyers"] = {
1242744,
},
["血精靈守衛盾牌強制裝備"] = {
1242746,
1303836,
},
["強化汲取妖術"] = {
1242751,
1242754,
1242755,
1242760,
},
["振奮怒濤"] = {
1242757,
1242761,
1242767,
},
["鞭打撕裂"] = {
1242766,
},
["強化迴避符文"] = {
1242772,
1242773,
1242774,
},
["遠行者步伐"] = {
1242775,
},
["晦影中庭第1天"] = {
1242786,
},
["高速斬擊"] = {
1242790,
1242797,
1242810,
},
["孵化烈焰"] = {
1283491,
},
["強化速度祝福"] = {
1242798,
1242799,
1242800,
1242807,
},
["閃逝火風"] = {
1242804,
},
["[DNT] Outsider Found"] = {
1242818,
},
["活體物質"] = {
1242823,
1242989,
},
["靈魂竊取"] = {
1249995,
},
["灌注瑞西能量"] = {
1242841,
1242842,
},
["意外的寶物"] = {
1242844,
1242845,
},
["12.0 Delves - DevouringHost - Submerge (Hufton)"] = {
1242846,
},
["小艇搭乘者"] = {
1242847,
1242848,
1242852,
1242854,
1242859,
1242861,
1242876,
1242898,
1242899,
1242908,
1244239,
1244240,
1244241,
1244288,
1249195,
1249196,
1249197,
},
["[DNT] Show Siphon Energy"] = {
1242849,
},
["寄生蟲爆發"] = {
1242850,
1242864,
1242865,
1254199,
1265015,
1265016,
1275554,
1275555,
1275557,
1283297,
1283298,
},
["[DNT] Siphon Energy"] = {
1242851,
},
["艾恩哈拉之花"] = {
1242855,
},
["槌擊迴響"] = {
1242860,
1242868,
1242869,
1242976,
1256331,
},
["Scritches and Scratches On Me (DNT)"] = {
1242863,
},
["AI大腦 - DruidCatRake"] = {
1242870,
},
["啟動的傳送門"] = {
1242877,
},
["[DNT] Take Fish"] = {
1242891,
1242892,
1242893,
1242894,
},
["Echo Spawn FX [DNT]"] = {
1242896,
},
["Maintain Summon [DNT]"] = {
1242902,
1302324,
},
["[DNT] Warning Decal"] = {
1242906,
},
["Summon Prey [DNT]"] = {
1242919,
1242922,
1242923,
1242924,
1242925,
1242926,
1242927,
1242928,
1242929,
1242930,
1242931,
1242932,
1242933,
1242934,
1242935,
1242936,
1242937,
1242938,
1242939,
1242940,
1242941,
1242942,
1242943,
1242944,
1242945,
1242946,
1242947,
1242948,
1242949,
1242950,
1302320,
1302321,
1302322,
1302323,
},
["[DNT] Brain Channel - dummy (5 mins/movement breaks)"] = {
1242920,
},
["貨運列車"] = {
1242921,
},
["納羅拉克的回音"] = {
1242953,
},
["攜手同心"] = {
1242955,
1242960,
},
["[DNT] Conversation Starter"] = {
1242959,
},
["AI Brains - Chat Periodic (NO CHANNEL) - Pt 01 - Breakable [DNT]"] = {
1242961,
},
["Override Aura [DNT]"] = {
1242970,
},
["[DNT] Creature - Summon Cover"] = {
1242985,
},
["[DNT] Darkmaw Frenzy Cosmetic"] = {
1242999,
},
["戰神之怒"] = {
1243011,
1243015,
1243025,
1243029,
1243273,
1243488,
},
["莫門特斯的堅毅"] = {
1243005,
1243008,
},
["捕獵速度"] = {
1243012,
},
["懸掛聖物"] = {
1243061,
},
["被吞噬者的命運"] = {
1243062,
},
["[DNT] Checkpoint Stone Despawn"] = {
1243065,
},
["戰爭的重擔"] = {
1243078,
1249100,
},
["流動靈魂"] = {
1243104,
},
["[DNT] Challenge Venel Lightblood"] = {
1243107,
},
["霧散"] = {
1243110,
1243112,
},
["無形扭曲之爪"] = {
1243121,
1243308,
1243415,
},
["[DNT] Brain Channel [SITTING] - dummy (5 mins/movement breaks)"] = {
1243123,
},
["12.0 Delves - DevouringHost01 - V01 - Pickup and Carry: Summon (Hufton)"] = {
1243128,
},
["[DNT] Brain Channel - SitGround and Talk Breakable"] = {
1243132,
},
["虛無微粒B"] = {
1243134,
},
["虛無微粒C"] = {
1243135,
},
["虛無微粒D"] = {
1243136,
},
["復仇拳擊"] = {
1243140,
1243141,
1243142,
1243340,
},
["取消光環：相位深潛"] = {
1243146,
},
["Eat My Corpse (DNT)"] = {
1243152,
},
["Silk Ball [DNT]"] = {
1243160,
},
["祝福：勝利生命"] = {
1243161,
1273317,
},
["查娜和伊茲坎隨行"] = {
1243163,
},
["<DNT> Summon Chana"] = {
1243168,
},
["祝福：療癒勝利"] = {
1243171,
1273336,
},
["<DNT> Summon Iz'ken"] = {
1243172,
},
["祝福：勝利之潮"] = {
1243173,
1273348,
},
["祝福：勝者風采"] = {
1243174,
1276083,
},
["祝福：勝利獸群商販"] = {
1243175,
},
["祝福：欺敵致勝"] = {
1243176,
1273372,
},
["祝福：豐足疾衝"] = {
1243177,
1273402,
},
["祝福：不計代價的勝利"] = {
1243178,
1273699,
1283756,
},
["祝福：勝利成長"] = {
1243179,
1274177,
},
["祝福：無盡狩獵"] = {
1243184,
1273318,
},
["祝福：極簡狩獵"] = {
1243185,
1273339,
},
["祝福：專心適應"] = {
1243186,
1277714,
},
["祝福：穩定產出"] = {
1243187,
1276094,
},
["祝福：狩獵獸群商販"] = {
1243189,
},
["祝福：狡猾狩獵"] = {
1243190,
1273391,
},
["祝福：收割指引"] = {
1243191,
1273404,
1281578,
},
["祝福：捕獵者的賭注"] = {
1243192,
1274009,
1280904,
},
["祝福：耐心獵人"] = {
1243193,
1274308,
1274311,
},
["祝福：活力之焰"] = {
1243194,
1273324,
},
["祝福：流動烈焰"] = {
1243195,
1277707,
},
["祝福：活潑烈焰"] = {
1243196,
1273353,
},
["祝福：施咒烈焰"] = {
1243197,
1276099,
},
["祝福：火焰獸群商販"] = {
1243198,
},
["祝福：蔓延烈焰"] = {
1243200,
1273395,
},
["祝福：收割加速"] = {
1243201,
1273405,
},
["祝福：飢餓之鏡"] = {
1243202,
1273696,
},
["祝福：永茂烈焰"] = {
1243203,
1274391,
1274452,
},
["祝福：消耗戰"] = {
1243204,
1273332,
},
["祝福：威脅之戰"] = {
1243205,
1273345,
1273346,
1273347,
1276233,
},
["祝福：逆流之戰"] = {
1243206,
1273354,
},
["祝福：戰火摧殘"] = {
1243207,
1276107,
},
["祝福：戰爭獸群商販"] = {
1243208,
},
["祝福：戰時準備"] = {
1243209,
1273399,
},
["祝福：永久豐足"] = {
1243210,
1273457,
1273519,
1273535,
},
["祝福：無畏噬食"] = {
1243211,
1274138,
},
["祝福：命令體驗"] = {
1243213,
},
["Blessing: Eagle-Pangolin (WIP)"] = {
1243214,
},
["Blessing: Eagle/Capybara (WIP)"] = {
1243215,
},
["Blessing: Eagle/Threshadon (WIP)"] = {
1243216,
},
["Blessing: Eagle/Snapdragon (WIP)"] = {
1243221,
},
["Blessing: Eagle/Mammoth (WIP)"] = {
1243223,
},
["凡蕾莎在附近"] = {
1243224,
1243250,
},
["Blessing: Eagle/Spider (WIP)"] = {
1243225,
},
["Blessing: Eagle/Rat (WIP)"] = {
1243226,
},
["Blessing: Eagle/Shark (WIP)"] = {
1243227,
},
["Blessing: Eagle/Giant (WIP)"] = {
1243228,
},
["Blessing: Lynx/Pangolin (WIP)"] = {
1243230,
},
["Blessing: Lynx/Capybara (WIP)"] = {
1243231,
},
["Blessing: Lynx/Threshadon (WIP)"] = {
1243232,
},
["Blessing: Lynx/Snapdragon (WIP)"] = {
1243233,
},
["Blessing: Lynx/Mammoth (WIP)"] = {
1243234,
},
["Blessing: Lynx/Spider (WIP)"] = {
1243235,
},
["Blessing: Lynx/Rat (WIP)"] = {
1243236,
},
["Blessing: Lynx/Shark (WIP)"] = {
1243238,
},
["Blessing: Lynx/Giant (WIP)"] = {
1243239,
},
["Blessing: Dragonhawk/Pangolin (WIP)"] = {
1243240,
},
["Blessing: Dragonhawk/Capybara (WIP)"] = {
1243241,
},
["Blessing: Dragonhawk/Threshadon (WIP)"] = {
1243243,
},
["Blessing: Dragonhawk/Snapdragon (WIP)"] = {
1243244,
},
["Blessing: Dragonhawk/Mammoth (WIP)"] = {
1243245,
},
["Blessing: Dragonhawk/Spider (WIP)"] = {
1243246,
},
["Blessing: Dragonhawk/Rat (WIP)"] = {
1243247,
},
["Blessing: Dragonhawk/Shark (WIP)"] = {
1243248,
},
["Blessing: Dragonhawk/Giant (WIP)"] = {
1243249,
},
["Blessing: Bear/Pangolin (WIP)"] = {
1243252,
},
["Blessing: Bear/Capybara (WIP)"] = {
1243253,
},
["Blessing: Bear/Threshadon (WIP)"] = {
1243254,
},
["Blessing: Bear/Snapdragon (WIP)"] = {
1243255,
},
["Blessing: Bear/Giant (WIP)"] = {
1243256,
},
["Blessing: Bear/Shark (WIP)"] = {
1243257,
},
["Blessing: Bear/Mammoth (WIP)"] = {
1243259,
},
["Blessing: Bear/Spider (WIP)"] = {
1243262,
},
["Blessing: Bear/Rat (WIP)"] = {
1243263,
},
["投擲廢料"] = {
1243275,
},
["Ysera Corrupted (DNT)"] = {
1243276,
},
["Ysera Death  (DNT)"] = {
1243277,
},
["Ysera Rebirth  (DNT)"] = {
1243278,
},
["凡蕾莎在附近（清理）"] = {
1243279,
},
["無序動盪"] = {
1243282,
},
["[DNT] Collect"] = {
1243303,
},
["轟炸任務ClientScene"] = {
1243313,
},
["埃薩在附近"] = {
1243321,
1243324,
},
["凱瑞西開場"] = {
1243322,
},
["埃薩在附近（清理）"] = {
1243325,
},
["[DNT] Z1 Quest Accept"] = {
1243331,
},
["[DNT] Z4 Quest Accept"] = {
1243332,
},
["[DNT] The Silversun Compact - Completed"] = {
1243334,
},
["銀日契約"] = {
1243335,
},
["虛無灌能"] = {
1243336,
1264038,
},
["[DNT] Torment Dragonhawk"] = {
1243341,
},
["破幕撲擊"] = {
1243346,
},
["花之現象"] = {
1243352,
},
["[DNT] Solentino go home"] = {
1243363,
},
["[DNT] Phase Lost Creeper"] = {
1243364,
},
["垃圾駭入I"] = {
1243365,
},
["垃圾駭入II"] = {
1243366,
},
["垃圾駭入III"] = {
1243367,
},
["[DNT] Excite Crowd Location Marker"] = {
1243378,
},
["[DNT] Targeting Trigger"] = {
1243382,
},
["堆肥！"] = {
1243383,
1243384,
},
["Previs Area Trigger"] = {
1243390,
},
["[DNT] Update Phase Delay"] = {
1243395,
},
["(DNT) Start Conversation"] = {
1243398,
1243547,
1247527,
1251802,
},
["暗中偵察暗影領主維希恩"] = {
1243399,
},
["[DNT] Ethereal Challenge Room - Initialization"] = {
1243401,
1252804,
},
["狂怒迴響"] = {
1243405,
1243447,
1255485,
1265855,
},
["跳到第2階段"] = {
1243406,
},
["吞噬突擊"] = {
1243409,
1243470,
},
["跳到第3階段"] = {
1243410,
},
["跳到最後階段"] = {
1243420,
},
["相移口"] = {
1243432,
},
["光球精通"] = {
1243435,
1272960,
},
["書頁衝擊"] = {
1243443,
1243446,
},
["復仇誓言"] = {
1243448,
},
["虛無匯聚"] = {
1243453,
},
["野蠻旋風"] = {
1243462,
1243464,
1243782,
},
["著裝"] = {
1243463,
},
["[DNT] Piloting Warframe Creature - Maintain"] = {
1243465,
},
["[DNT] Piloting Warframe Creature - Summon"] = {
1243466,
},
["蟾蜍斬首"] = {
1243471,
},
["[DNT] Jump Charge Into Arena"] = {
1243472,
1243475,
1243523,
1243524,
},
["Periodic Slow [DNT]"] = {
1243476,
},
["Slow Trigger [DNT]"] = {
1243477,
},
["Cancel Vehicle and Clientscene Auras [DNT]"] = {
1243481,
},
["狩獵弱者"] = {
1243482,
1243483,
1249998,
1249999,
},
["烈焰澆滅"] = {
1243486,
},
["穩定雙手"] = {
1243494,
1249432,
},
["複製體"] = {
1243495,
},
["馬鈴薯蟾蜍泥"] = {
1243501,
1243521,
},
["銀日契約 - 清理"] = {
1243543,
},
["[DNT] Jump Charge Into Arena - Knockback"] = {
1243555,
1243558,
},
["壓倒性猛襲"] = {
1243569,
1243585,
1243590,
1243607,
1243608,
1266160,
1285586,
1285588,
1297792,
1297793,
1297794,
1297795,
1298551,
},
["逆轉重力"] = {
1243571,
1243577,
1243580,
},
["浮空"] = {
1243609,
1243617,
1243621,
1243662,
1243665,
1243666,
1243670,
},
["Widget Test"] = {
1243626,
},
["(DNT) NPC Ride Vehicle"] = {
1243652,
},
["靈巧打擊"] = {
1243658,
},
["共鳴之聲"] = {
1243660,
},
["Trigger Visual [DNT]"] = {
1243661,
},
["Echo Charging FX [DNT]"] = {
1243664,
},
["獵殺首惡：靈魂獵人"] = {
1243675,
},
["獵殺首惡：奈薩斯王薩哈達爾"] = {
1243676,
},
["獵殺首惡：熔爐織者阿拉茲"] = {
1243677,
},
["獵殺首惡：熔爐之懼"] = {
1243678,
},
["獵殺首惡：『吞盡者』迪曼修斯"] = {
1243679,
},
["獵殺首惡：盧米薩"] = {
1243684,
},
["一袋精兵晨曦紋章"] = {
1272085,
},
["破碎空間"] = {
1243689,
1243690,
1243692,
},
["空間碎片"] = {
1243695,
1243696,
1243697,
1243698,
},
["庇護破損"] = {
1243707,
},
["[DNT] Jump Charge - Kicked"] = {
1243708,
1248024,
},
["秘法師藥水"] = {
1243710,
1326902,
1326922,
},
["路障"] = {
1301577,
1301578,
1301579,
1301580,
1301582,
1301583,
1301584,
1301585,
},
["<DNT> Despawn Target"] = {
1243716,
},
["不穩定的孢子"] = {
1243727,
1245336,
1245337,
},
["頭銜：絕非邪教徒"] = {
1243738,
},
["永久假死（不飽和，虛無消散）"] = {
1243745,
},
["光滑冰面"] = {
1243751,
},
["貪婪深淵"] = {
1243766,
1243795,
},
["哈拉齊視野"] = {
1243762,
1243764,
},
["[DNT] Argus Campaign Skip"] = {
1243767,
},
["地精柵欄"] = {
1243780,
},
["地精欄杆柱"] = {
1243783,
},
["12.0 Delves - DevouringHost01 - V01 - On Scenario Step 5 (Hufton)"] = {
1243785,
},
["[DNT] Animkit Safety (moving cancels)"] = {
1243786,
},
["機械地精路燈"] = {
1243788,
},
["永續運轉貨箱"] = {
1243793,
},
["機械岡軍械架"] = {
1243801,
},
["機械地精食糧配給"] = {
1243803,
},
["重振花粉"] = {
1243806,
},
["狂上加狂"] = {
1243807,
1243995,
1243996,
1244004,
1244023,
1244079,
1278969,
},
["沐浴在哈檜的水中"] = {
1243809,
},
["苦痛尖嘯"] = {
1243811,
1243813,
1243819,
1255898,
},
["與哈拉齊交談"] = {
1243826,
1243827,
},
["阿奇卡蜱蟲"] = {
1243828,
1243839,
1243849,
},
["(DNT) Kill Credit: Boat Destroyed (MA)"] = {
1243834,
},
["升起篝火"] = {
1243855,
1253049,
1253051,
1253075,
1253078,
1253083,
1266984,
},
["Aggro Boss [DNT]"] = {
1243858,
},
["Immune to Daze [DNT]"] = {
1243865,
},
["戰鬥狂熱"] = {
1246780,
1295735,
},
["虛無收割"] = {
1243915,
},
["遊俠將軍的呼喚"] = {
1258545,
},
["[DNT] TEMP!!! visuals"] = {
1243877,
},
["[DNT] H loop 1 pre"] = {
1243885,
},
["[DNT] H loop 2 pre"] = {
1243890,
},
["[DNT] H loop 3 pre"] = {
1243893,
},
["[DNT] H loop 4 pre"] = {
1243894,
},
["惡臭羽暴"] = {
1249474,
1249475,
1256157,
},
["艾澤拉斯力量"] = {
1246739,
},
["猛擊狂亂目標"] = {
1243914,
1243918,
1243921,
1281856,
1281857,
1295278,
},
["虛無入侵天氣"] = {
1243923,
},
["負擔過重"] = {
1243947,
},
["[DNT] Rowdy Crowd - Periodic"] = {
1243950,
},
["[DNT] Rowdy Crowd - Missile"] = {
1243951,
},
["[DNT] Intro Conversation"] = {
1243952,
1243953,
},
["[DNT] Conversation Blocker"] = {
1243955,
},
["殘虐腐柄"] = {
1243961,
},
["閃爍複製體鏡像"] = {
1243990,
},
["兇殺路之衣"] = {
1244005,
},
["影衛的扭曲收割器"] = {
1246543,
1246545,
1246868,
},
["混沌虛空之門"] = {
1246649,
1246851,
},
["充能時間"] = {
1244009,
},
["Completion [DNT]"] = {
1244010,
},
["Target Accept Shared [DNT]"] = {
1244011,
},
["『帷幕市集』塔札維許(困難模式)"] = {
1244018,
},
["不滅餘燼"] = {
1272405,
},
["[DNT] Raid Warning - It Could Be Anything"] = {
1244020,
},
["強化召喚物"] = {
1244025,
},
["命運交織"] = {
1244057,
1249215,
},
["空間操縱"] = {
1244031,
},
["木箱搬運"] = {
1244032,
1244040,
},
["12.0 Delves - DevouringHost01 - V02 - Intro NPC: Spawn Spell (Hufton)"] = {
1244035,
},
["閃爍複製體"] = {
1244038,
1244046,
1244050,
},
["神聖淡出"] = {
1244042,
1283589,
},
["藥劑樣本托盤"] = {
1244067,
},
["碼頭管理員貨單"] = {
1244068,
},
["強化寒冰護體"] = {
1244069,
},
["塔札維許特製燈"] = {
1244071,
},
["走私的違禁品"] = {
1244073,
},
["希商集團魔方"] = {
1244074,
},
["滾動震懾波"] = {
1244077,
},
["模型秘境"] = {
1244081,
},
["手持式能量牢籠"] = {
1244082,
},
["凱瑞西能量瓶"] = {
1244083,
},
["凱瑞西符文書信"] = {
1244084,
},
["以太族攤位"] = {
1248030,
},
["時間之行"] = {
1244087,
},
["干預"] = {
1244088,
1244091,
},
["[DNT] Ethereal Beam Crawler"] = {
1244089,
},
["時光重組"] = {
1244090,
1244092,
1244093,
},
["艾格文符咒"] = {
1244105,
},
["紡織法力絲綢"] = {
1244106,
},
["麥迪文符咒"] = {
1244107,
},
["冰川壁壘"] = {
1244110,
},
["[DNT] Magic Paintbrush 1"] = {
1244111,
},
["Play Movie (DNT)"] = {
1244159,
},
["巨眼"] = {
1244164,
1310469,
},
["奧核爆發"] = {
1244165,
},
["[DNT] Quest Completed"] = {
1244173,
},
["研究晉級"] = {
1244174,
1248762,
1248763,
1248764,
},
["[DNT] Orange on Head"] = {
1244180,
},
["暗影貿易雇傭兵"] = {
1244194,
1244195,
1244199,
1252800,
1252801,
1272902,
},
["『吞盡者』迪曼修斯 - 故事模式"] = {
1244202,
},
["[DNT] Invisible model"] = {
1244206,
},
["以太圍攻"] = {
1244208,
1247731,
},
["偽裝中"] = {
1244216,
1244219,
},
["椅子猛擊"] = {
1244227,
},
["[DNT] Magic Paint"] = {
1244242,
},
["衝鋒而過"] = {
1244249,
1244252,
1244265,
1244964,
},
["秘法攻城砲擊"] = {
1244251,
},
["深層冰凍封印"] = {
1244257,
1244294,
},
["釘刺撕咬"] = {
1244267,
},
["[DNT]Sigar Respawn"] = {
1244270,
},
["[DNT] Sync"] = {
1244273,
},
["嘲諷觀眾"] = {
1244274,
},
["拔地而起"] = {
1244277,
1244278,
1244316,
1244318,
},
["[DNT] In Ethereal Challenge Room"] = {
1244279,
},
["咬嚼控制器"] = {
1244292,
},
["搭乘小艇"] = {
1244304,
},
["相位導體"] = {
1244306,
1250111,
},
["洶湧能量"] = {
1244308,
1244309,
1244313,
1290703,
1290704,
},
["Butler [DNT]"] = {
1244322,
},
["Kill Credit and Ping invis bunny wearing VFX aura [DNT]"] = {
1244342,
},
["巨像投擲"] = {
1244346,
1244366,
1252119,
1257835,
1259292,
1260733,
1261304,
},
["詛咒之門"] = {
1244353,
},
["暗咒撲擊"] = {
1244357,
},
["空無區域"] = {
1256000,
1256013,
1256014,
1286512,
1287010,
},
["[DNT] Taunt Crowd - Ping"] = {
1244381,
},
["[DNT] Taunt Crowd - Override"] = {
1244382,
},
["[DNT] Taunt Crowd Circle"] = {
1244383,
},
["[DNT] Taunt Crowd - Aura Stack Credit"] = {
1244384,
},
["[DNT] Taunt Crowd - Aura Stack"] = {
1244385,
},
["[DNT] Taunt Crowd - Credit Event"] = {
1244386,
},
["[DNT] Digging - Enemy Spawn Warning"] = {
1244391,
},
["[DNT] Dig Bunny Aura"] = {
1244392,
},
["咬嚼啟動器"] = {
1244393,
},
["咬嚼關閉器"] = {
1244394,
},
["威脅朝向"] = {
1244395,
},
["[DNT] Arcane Right Hand"] = {
1244399,
},
["弩砲箭"] = {
1244400,
1244616,
},
["弩砲衝擊"] = {
1244401,
},
["法力熔鑄以太電池"] = {
1245397,
},
["共生以太薄紗"] = {
1245431,
},
["無形精華吞食者"] = {
1247207,
},
["扭曲法力精魂"] = {
1247081,
1247297,
1247500,
1247511,
},
["學生生成法術"] = {
1244420,
},
["[DNT] Temp Lower Aggro Radius"] = {
1244430,
},
["彈出（hufton）"] = {
1244450,
},
["社交量表"] = {
1244454,
},
["Social Meter Drain [DNT]"] = {
1244457,
},
["社交疲憊"] = {
1244458,
},
["12.0 Delves - DevouringHost01 - V02 - Pickup and Carry: Summon (Hufton)"] = {
1244466,
},
["風瑪利昂核心"] = {
1244467,
},
["獵豹之詐"] = {
1244475,
1280316,
1280352,
},
["埃達尼秘境"] = {
1244479,
},
["蜥蜴之手"] = {
1244480,
},
["A Dog-eared Book"] = {
1244481,
},
["自然怒火"] = {
1244494,
1244503,
1244560,
1245118,
1245143,
},
["移轉暗影"] = {
1244505,
1244509,
1244525,
1245003,
1247756,
},
["Mysterious Notebook"] = {
1244506,
},
["Multiversal Energy Dynamics and the Murmuration Paradox"] = {
1244512,
},
["Ba'key's Aromatic Broker Cookies Recipes"] = {
1244515,
},
["From Vengeance to Void"] = {
1244517,
},
["The Facets of K'aresh"] = {
1244518,
},
["Coins: An Oath We Exchange"] = {
1244520,
},
["I Have Become Void!"] = {
1244521,
},
["<DNT> Spawn"] = {
1244526,
},
["瀝血"] = {
1244532,
},
["刺藤之牙"] = {
1244538,
},
["[DNT] Test Sound Water Bubbling Channel Beam"] = {
1244539,
},
["[DNT] Market Adds Ping"] = {
1244540,
1244542,
},
["獻上天空裂片"] = {
1244548,
1244549,
1269912,
},
["[DNT] Test Sound Water Channel Omni"] = {
1244558,
},
["[DNT] Become  Hostile"] = {
1244559,
},
["[DNT] Test Sound Water Channel Beam"] = {
1244568,
},
["尖嘯音符"] = {
1244596,
},
["虛無之鏡"] = {
1244617,
},
["符文破裂"] = {
1244623,
},
["小心收割"] = {
1244624,
},
["音爆衝擊"] = {
1244630,
1244633,
1244634,
},
["[DNT] Test Sound Water Boiling State Medium"] = {
1244635,
},
["[DNT] Test Sound Water Bubbling State Medium"] = {
1244669,
},
["Cosmetic - Petalwing Kidnap Child"] = {
1244670,
},
["騎乘帶鞍陸行鷹"] = {
1244807,
},
["勝利繞場"] = {
1244862,
},
["虛無穩定器"] = {
1244869,
},
["移植整塑鉗"] = {
1244880,
1277820,
},
["移植整塑錘"] = {
1244881,
1277821,
},
["移植整塑鑿"] = {
1244884,
1277822,
},
["以太桂冠"] = {
1244887,
},
["呼喚扭曲巡者"] = {
1244892,
},
["Early Death Transition [DNT]"] = {
1244894,
1244898,
},
["純粹虛無微粒"] = {
1244895,
},
["<DNT> Scale Aura"] = {
1244899,
},
["暴力潰擊！"] = {
1244901,
1277825,
},
["<DNT> Missile to Trigger scale"] = {
1244903,
},
["符文傷口"] = {
1244906,
},
["符文戰刃"] = {
1270858,
},
["穿透之鑿"] = {
1244914,
1277824,
},
["移植整塑撕扯"] = {
1244919,
1277823,
},
["Geologist Field Journal"] = {
1244930,
},
["Checklist of Minor Pleasures"] = {
1244932,
},
["學生驚嚇者"] = {
1244935,
},
["Reevaluate Quest [DNT]"] = {
1244937,
1244957,
1316611,
},
["原始能量微粒"] = {
1244939,
},
["光之微粒"] = {
1244940,
},
["召喚沙德拉"] = {
1244946,
1244949,
1282655,
},
["Quiet Suicide [DNT]"] = {
1244950,
1244975,
},
["Shadra [DNT]"] = {
1244961,
},
["異象收集器"] = {
1244969,
1244971,
1244973,
},
["異象飛彈"] = {
1244984,
1244995,
1245014,
},
["Dummy - Can Siphon [DNT]"] = {
1244987,
},
["呼喚風暴戰錘"] = {
1244991,
1263276,
},
["鮮血"] = {
1245012,
1245965,
1245969,
1245971,
},
["遠行者之詐"] = {
1245025,
},
["黑暗殘殺"] = {
1245032,
1245033,
1245034,
1245035,
1245036,
1245037,
1245038,
1290002,
},
["[DNT] Despawn Sporbits"] = {
1245060,
},
["[DNT] Boss Whirlwind Cosmetic"] = {
1245061,
},
["Relic 04 - Area Trigger - Manifestation Discordance - 5 yards [DNT]"] = {
1245065,
1285014,
},
["Relic 04 - Area Trigger - Manifestation Discordance - 2.5 yards [DNT]"] = {
1245066,
1285015,
},
["化身失諧"] = {
1245071,
},
["[DNT] Underwater Walking"] = {
1245082,
},
["滯留魔視"] = {
1245094,
1245163,
1246913,
},
["顏料池"] = {
1245091,
},
["以太族首領"] = {
1245096,
1245097,
1245169,
},
["Cosmetic - Haranir Reading Scroll"] = {
1245098,
1277285,
},
["[DNT] Painter Green"] = {
1245099,
},
["[DNT] Painter Random Picker"] = {
1245100,
},
["[DNT] Painter Purple"] = {
1245101,
},
["[DNT] Painter Blue"] = {
1245105,
},
["Show Aura [DNT]"] = {
1245115,
},
["[DNT] Painter Yellow"] = {
1245121,
},
["[DNT] Painter Red"] = {
1245124,
},
["[DNT] Placement"] = {
1245125,
},
["[DNT] Painter Monotone"] = {
1245127,
},
["[DNT] Painter Orange"] = {
1245128,
},
["[DNT] Painter Black"] = {
1245129,
},
["臨時秘法裝置"] = {
1245136,
},
["[DNT] Hey, Free Artifact Weapon!"] = {
1245139,
},
["[DNT] Entry Door - Spawn Visual"] = {
1245144,
},
["破心厭憎"] = {
1245637,
},
["Long Damage Visual Area Trigger"] = {
1245152,
1245170,
1245176,
1245179,
1245195,
1245196,
},
["[DNT] Shell reward"] = {
1245159,
},
["掠食本性"] = {
1245178,
},
["黑暗微粒"] = {
1249847,
1249849,
1249850,
1250089,
1250236,
1250246,
1250248,
1250755,
1250759,
1260614,
1260620,
1261052,
1261053,
1265760,
1266327,
},
["沉重腐爛"] = {
1245181,
1271960,
},
["[DNT] Combat Keeper"] = {
1245182,
},
["[DNT] Reinforced Barrier"] = {
1245184,
},
["攜帶被詛咒的咒像。"] = {
1245204,
},
["[DNT] Bonus Collection - Player Choice"] = {
1245209,
},
["[DNT] Spawn LFR/N loop 1"] = {
1245293,
},
["[DNT] Spawn LFR/N loop 2"] = {
1245294,
},
["[DNT] Spawn LFR/N loop 3"] = {
1245295,
},
["[DNT] Spawn LFR/N loop 4"] = {
1245296,
},
["[DNT] LFR/N loop 1 pre"] = {
1245297,
},
["[DNT] LFR/N loop 2 pre"] = {
1245298,
},
["[DNT] LFR/N loop 3 pre"] = {
1245299,
},
["[DNT] LFR/N loop 4 pre"] = {
1245300,
},
["Long Damage Visual Area Trigger Mythic"] = {
1245307,
1245316,
1245317,
1245319,
},
["集中光束"] = {
1245310,
1245428,
1245434,
1246607,
1253690,
1253694,
1276747,
1302809,
1302811,
},
["翻騰之水"] = {
1245323,
1245328,
1245333,
1245382,
},
["Track Pets"] = {
1245325,
1245326,
},
["工具啟動器"] = {
1245329,
1245331,
1245334,
1245335,
},
["[DNT]Relocator Visual - Circle"] = {
1245349,
},
["[DNT]Relocator Visual - Square"] = {
1245350,
1245352,
},
["[DNT]Relocator Visual - Triangle"] = {
1245351,
},
["原始貫穿"] = {
1245362,
},
["發起「切磋」挑戰"] = {
1245366,
},
["質問"] = {
1245372,
},
["[DNT] Override Spells"] = {
1245373,
},
["秘法獵人"] = {
1245376,
},
["[DNT]Portal Teleport"] = {
1245379,
},
["[DNT]DespawnRelocators"] = {
1245380,
},
["光綻陷阱"] = {
1245387,
},
["煉獄斬擊"] = {
1245388,
1245389,
},
["[DNT] Summon Petalwing"] = {
1245390,
},
["<DNT> Totem"] = {
1245399,
},
["Grow +30% [DNT]"] = {
1245407,
},
["Grow +60% [DNT]"] = {
1245408,
},
["Grow +90% [DNT]"] = {
1245409,
},
["逆轉施法騎乘座位1（綁架目標字串ID）"] = {
1245415,
},
["[DNT] Roamer Noise"] = {
1245419,
},
["12.0 Delves - DevouringHost01 - V03 - Bomb: Summon (Hufton)"] = {
1245426,
1284476,
},
["[NYI] New Talent Pending"] = {
1245427,
},
["Spawn in VFX"] = {
1245432,
},
["[DNT] Perma Portal Visual"] = {
1245442,
},
["指示星穹飄泊者"] = {
1245444,
1245445,
},
["腐化破滅"] = {
1245446,
1245452,
1245541,
1272607,
1282856,
},
["<DNT> Summon Skeleton"] = {
1245448,
},
["(DNT) Knockback Self - Forward + Kill"] = {
1245449,
},
["[PH] Shieldbloom"] = {
1245454,
},
["[DNT] Holy Missile to Boss"] = {
1245457,
1245459,
},
["Move Cover Spell (DNT)"] = {
1245461,
},
["Move Forward 02 (DNT)"] = {
1245463,
},
["Move Forward03  (DNT)"] = {
1245464,
},
["Move Forward 04 (DNT)"] = {
1245465,
},
["炸彈孢子"] = {
1245466,
1245468,
1245665,
1248033,
1248057,
1248067,
1248068,
},
["[DNT] Boss Jump Charge"] = {
1245471,
},
["被妖術變形！"] = {
1245472,
},
["<DNT> Summon Totem"] = {
1245473,
1245475,
},
["艾魯斯的敵意"] = {
1245477,
1245561,
},
["12.0 Delves - DevouringHost01 - V03 - Delayed Cancel Aura P2 (Hufton)"] = {
1245487,
},
["聚焦透鏡"] = {
1245490,
},
["野性怒吼"] = {
1245492,
1245505,
},
["Cosmetic - Alpha State 0% - W/Sound"] = {
1245501,
},
["翔陽腳檢查"] = {
1245502,
},
["鶴旋踢檢查"] = {
1245503,
},
["滅寂腿檢查"] = {
1245504,
},
["虎掌檢查"] = {
1245506,
},
["維納洛的加速藥水"] = {
1245507,
},
["伊洛邁的技法藥劑"] = {
1245515,
},
["納耶里的致命藥膏"] = {
1245516,
},
["Lower Move (DNT)"] = {
1245518,
},
["Upper Move (DNT)"] = {
1245519,
},
["[DNT] Haranir Children Buffs - Pick One"] = {
1245520,
},
["受到的傷害降低90%。[DNT]"] = {
1245524,
},
["Send Nayeli's Buff Event (DNT)"] = {
1245525,
},
["Send Shao'mal's Buff Event (DNT)"] = {
1245526,
},
["Send Ilomai's  Buff Event (DNT)"] = {
1245527,
},
["Send Wenalo's  Buff Event (DNT)"] = {
1245528,
},
["Periodic Tap List Ping (DNT)"] = {
1245532,
},
["Move Right (DNT)"] = {
1245540,
},
["TIme to Move (DNT)"] = {
1245545,
},
["重置能量"] = {
1292777,
},
["Move Aura (DNT)"] = {
1245547,
},
["[DNT] Boss Emerge"] = {
1245555,
},
["[DNT] Player Jump Charge"] = {
1245556,
1245557,
},
["[DNT] Pyrotechnic Bunny Aura"] = {
1245558,
},
["[DNT] Pyrotechnic Effect"] = {
1245560,
},
["晶化記憶"] = {
1245562,
1245566,
1245831,
},
["12.0 Delves - DevouringHost01 - V03 - Bomb: Spawn Spell (Hufton)"] = {
1245564,
},
["[dnt] Meat to Cauldron"] = {
1245571,
},
["取消武器"] = {
1245589,
},
["[dnt] Signal Meat to Cauldron"] = {
1245600,
},
["Kill Credit to Demon Creator (DNT)"] = {
1245620,
},
["粉末壓力"] = {
1245629,
},
["血棘強風"] = {
1245635,
},
["瑞克之牙"] = {
1245645,
1245647,
1264892,
1280355,
},
["[DNT] Fill Reliquary"] = {
1245648,
},
["Cancel Saddled Up [DNT]"] = {
1245650,
},
["獵人之勢"] = {
1245658,
},
["Hawkstrider Vehicle - Ping Self and Summons [DNT]"] = {
1245661,
},
["Reverse Cast Taplist (DNT)"] = {
1245663,
},
["反芻狗頭人"] = {
1245715,
},
["[Do not use][DNT]Machine go LT Mage"] = {
1245676,
},
["[DNT]time to spawn LT Mage"] = {
1245678,
},
["[DNT] Post-Wave Transition"] = {
1245679,
},
["碎魯斯"] = {
1245688,
},
["[dnt] Mushrooms to Cauldron"] = {
1245691,
},
["艾恩之視"] = {
1264920,
},
["符石視覺效果"] = {
1245699,
},
["[dnt] Signal Mushroom to Cauldron"] = {
1245701,
},
["艾恩之罩"] = {
1245727,
1270820,
1276114,
},
["腐化羽毛"] = {
1245728,
1245771,
1263436,
1263442,
},
["[DNT] Unstoppable Charge"] = {
1245731,
},
["Clone [DNT]"] = {
1245733,
},
["[DNT]Multi-Interrupt Initial Teleportation"] = {
1245744,
},
["接近精疲力竭"] = {
1245745,
},
["艾恩之塵能量"] = {
1245748,
},
["疫蓋重擊"] = {
1245749,
},
["奇異點鏡片"] = {
1245750,
},
["Play Client Scene (DNT)"] = {
1245755,
1245783,
},
["[DNT] In Reality"] = {
1245762,
},
["血腥命令"] = {
1245767,
1245779,
},
["血債"] = {
1245769,
1310372,
},
["疫根割裂"] = {
1245772,
},
["阿斯帛爾之怒"] = {
1245774,
},
["[DNT]Technique Enabling Aura"] = {
1245776,
},
["Shadowy Fingers [DNT]"] = {
1245777,
1268902,
},
["掠擊的回音"] = {
1245792,
1245794,
1245795,
1284079,
},
["[DNT] Lucia Yanks Player"] = {
1245793,
1245849,
},
["[dnt] Snack to Ground"] = {
1245797,
},
["擊出場外"] = {
1245825,
1245826,
1247670,
},
["宇宙之球"] = {
1245829,
1245841,
},
["Generic: Camera Shake with Rumble Sound (Hufton)"] = {
1245833,
},
["[dnt] Snack to Player"] = {
1245836,
},
["符石選擇"] = {
1245837,
1245938,
1245939,
1245941,
1245943,
},
["[dnt] Summon Snack Emitter"] = {
1245838,
},
["[DNT] Moldering Fighter Explosion"] = {
1245840,
},
["食屍精華"] = {
1245842,
1245844,
1255546,
},
["粉碎瓦礫"] = {
1245846,
},
["札朗"] = {
1245850,
1272093,
1296394,
},
["[DNT] Cancel Aura + Clear Tracking Quest"] = {
1245853,
},
["艾恩之塵精華"] = {
1254839,
},
["[DNT] Flag Bunny"] = {
1245862,
},
["[DNT[ Summon Manifestations"] = {
1245864,
1245886,
1245914,
1249525,
},
["捕捉（第1部分）"] = {
1245865,
1303834,
},
["捕捉（第2部分）"] = {
1245866,
},
["繞行之物"] = {
1245874,
1245925,
},
["受到召喚"] = {
1245875,
},
["Catch Part 1 (Reverse Cast 2) (DNT)"] = {
1245878,
},
["Catch Part 2 (Reverse Cast 1) (DNT)"] = {
1245879,
},
["次級哈拉齊的祝福"] = {
1245881,
},
["次級賈納雷的祝福"] = {
1245884,
},
["強力哈拉齊的祝福"] = {
1245885,
},
["投擲天空裂片"] = {
1245915,
},
["破夜者之力"] = {
1254007,
},
["拆卸"] = {
1245922,
},
["同調艙"] = {
1245927,
1245936,
1245942,
},
["Play Air Battle Scene (DNT)"] = {
1245930,
},
["[DNT] Leap Timer"] = {
1245931,
},
["[dnt] Fidoficus Eats Snack"] = {
1245933,
},
["奉獻之舉"] = {
1245937,
},
["[DNT] Aln'sharan's Call"] = {
1245946,
},
["閃逝祝福"] = {
1245950,
},
["騎乘卡爾葛"] = {
1245953,
},
["[DNT] Loot Spore - Spawn Warning"] = {
1245966,
},
["[DNT] Change Research Preferences"] = {
1245970,
},
["[DNT] NPC Ride Kalgorg"] = {
1245990,
},
["土靈款待用疑似乳酪磚"] = {
1245994,
},
["多尼克切片礦條"] = {
1245995,
},
["開啟隱藏寶藏箱"] = {
1246003,
},
["Arcane Portal [DNT]"] = {
1246004,
},
["Follow the Echo [DNT]"] = {
1246005,
},
["[DNT] Kill Manifestations"] = {
1246013,
},
["[DNT] Inside House Interior"] = {
1246018,
},
["破碎生成"] = {
1246025,
},
["Push Loot Farstrider Rec (DNT)"] = {
1246034,
},
["添加燃料"] = {
1246044,
1246048,
},
["Unicorn Storybook Missile [DNT]"] = {
1246057,
},
["[DNT]Trigger protect soul"] = {
1246058,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Bone"] = {
1246060,
},
["命令：進行統御"] = {
1246061,
1246164,
1246253,
},
["深淵矛戟"] = {
1246068,
},
["[DNT] Moldering Fighter Aura"] = {
1246073,
},
["裂庫琳"] = {
1246076,
},
["銀月之怒"] = {
1246078,
1246079,
1246080,
},
["Push Loot Blood Knight Rec (DNT)"] = {
1246081,
},
["探究者總部"] = {
1246082,
1251977,
},
["Push Loot Magister Rec (DNT)"] = {
1246083,
},
["Triple Cast Rec Loot (DNT)"] = {
1246084,
},
["水晶碎片"] = {
1259409,
},
["[DNT] Summon Chunks"] = {
1246090,
},
["Cosmetic - Void Teleport Away"] = {
1246091,
},
["Portal Advert (DNT)"] = {
1246107,
1246109,
},
["示意凡蕾莎"] = {
1246110,
},
["Cancel Extra Action Button [DNT]"] = {
1246111,
},
["Cleanup After Cutscene BSH [DNT]"] = {
1246114,
},
["Play Cutscene BSH [DNT]"] = {
1246115,
},
["無響火焰"] = {
1246116,
1246220,
1246251,
1255177,
},
["聖光訓戒"] = {
1246117,
},
["死亡事件管理者"] = {
1246119,
},
["蘇拉瑪爾靜滯"] = {
1246123,
},
["尖嘯石英"] = {
1246124,
},
["[DNT]Waystone Visual"] = {
1246125,
},
["雍亞拉之喚"] = {
1246126,
},
["[DNT] Call for Help"] = {
1246127,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Talk & Talk (Hufton)"] = {
1246129,
},
["暗影複製體減益效果"] = {
1246130,
},
["奧拉基爾之喚"] = {
1246131,
},
["湮滅之觸"] = {
1246143,
},
["移除束縛"] = {
1246144,
},
["艾恩之塵劇變"] = {
1246149,
1246827,
1262289,
1262303,
1262410,
1262422,
1268920,
1282001,
1282074,
1282137,
},
["召喚札爾蘭"] = {
1246153,
1247674,
1247675,
1247676,
1247677,
1269552,
1315704,
},
["荒根編織"] = {
1246154,
1246156,
1246157,
1263711,
1263714,
1263759,
},
["強制收回"] = {
1246159,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Elves"] = {
1246163,
},
["[DNT] Lucia Kalgorg Beam"] = {
1246171,
},
["混亂崩壞"] = {
1247907,
},
["回憶的迴響"] = {
1246176,
},
["維持回憶的迴響"] = {
1246178,
},
["Play Ship Cannons Scene (DNT)"] = {
1246180,
},
["啟動閃爍大門"] = {
1246187,
},
["Relic 04 - Attune to the Echoless Flame (CHANGE TO START MINI-GAME!) [DNT]"] = {
1246189,
},
["Cosmetic Belf Wine Glass"] = {
1246205,
},
["凶狠猛夾"] = {
1246209,
},
["召喚的陷阱機器人"] = {
1246236,
},
["召喚的虛無潛獵者"] = {
1246237,
},
["召喚的潛伏者"] = {
1246238,
},
["召喚的戰熊"] = {
1246239,
},
["召喚的風暴"] = {
1246240,
},
["召喚的龍鷹"] = {
1246241,
},
["召喚的林地爬行者"] = {
1246242,
},
["召喚的聖光之子"] = {
1246243,
},
["召喚的虛無怨靈"] = {
1246244,
},
["召喚的虛無行者"] = {
1246245,
},
["召喚的食屍鬼"] = {
1246246,
},
["召喚的法力惡魔"] = {
1246247,
},
["召喚的佐司特跳躍者"] = {
1246248,
},
["召喚的暗影"] = {
1246249,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Critter"] = {
1246252,
},
["[DNT] Spawn H 3 loop"] = {
1246254,
},
["Ingredient A (Steel Ingot) Visuals"] = {
1246292,
},
["Ingredient B (Water) Visuals"] = {
1246293,
},
["Ingredient C (Phoenix Feather) Visuals"] = {
1246294,
},
["Ingredient D (Wyrmdust) Visuals"] = {
1246297,
},
["AI Advert - Endeavor - Mechagon -  Mechagnome Teleport"] = {
1246310,
},
["召喚迷你醫療團隊"] = {
1246313,
},
["[dnt] Fear"] = {
1246314,
1277156,
},
["[dnt] Despawn (with Delay)"] = {
1246315,
},
["搶救"] = {
1246316,
1246319,
},
["Meddy Dialogue (DNT)"] = {
1246317,
},
["迷你醫療團隊"] = {
1246320,
1246321,
},
["聚光焦點（集中至生物）（50%首領）"] = {
1246322,
},
["相位切割"] = {
1246323,
1246324,
1247713,
},
["相位剝奪者"] = {
1246325,
},
["羞愧無比！"] = {
1246326,
},
["First Vision Trigger"] = {
1246330,
},
["第二幻象"] = {
1246331,
1246449,
},
["第三幻象"] = {
1246332,
1246450,
},
["KC: Clues [DNT]"] = {
1246334,
},
["按下按鈕。"] = {
1246336,
},
["[DNT] 11.2.7 - Neighborhood - Intiaitive - Mechagon - Phase Aura - (JKM)"] = {
1246337,
},
["部落探究"] = {
1246340,
},
["聯盟探究"] = {
1246341,
},
["讓人躲藏"] = {
1246342,
},
["血相藥水"] = {
1246345,
1246346,
1248290,
1248291,
1248294,
1248303,
1248308,
},
["異界之飢"] = {
1248322,
},
["街頭智慧"] = {
1246366,
},
["[DNT]Disqualified Aura"] = {
1246368,
},
["相位獵殺"] = {
1246369,
1246371,
},
["莫塔卡已封印"] = {
1246370,
},
["喚醒光綻"] = {
1246372,
1246382,
1246527,
1246559,
},
["征服的殘跡"] = {
1246374,
},
["無序的殘跡"] = {
1246375,
},
["半成形的刀刃"] = {
1246376,
1257506,
},
["吞噬者之心"] = {
1246377,
},
["Seekers 01 (DNT)"] = {
1246420,
},
["光綻汙染"] = {
1246443,
},
["Update Interaction [DNT]"] = {
1246444,
},
["第一幻象"] = {
1246447,
},
["Seekers 02 (DNT)"] = {
1246451,
},
["Seekers 03 (DNT)"] = {
1246452,
},
["[dnt] Void Channeling / Precast"] = {
1246459,
1270676,
},
["裂隙斬擊"] = {
1246461,
1246462,
1258401,
},
["刺藤之刃"] = {
1246468,
1260787,
},
["[DNT] Remix Intro"] = {
1246470,
},
["[DNT] Apparatus Missile"] = {
1246471,
},
["秘法矩陣過濾器聲音潛獵者"] = {
1246489,
1246511,
},
["刺藤閃現"] = {
1246492,
},
["Cancel Holding Brew [DNT]"] = {
1246495,
1246498,
1246500,
1246501,
1246503,
1246504,
},
["Charge Straight Forward (DNT)"] = {
1246499,
},
["{DNT} Remove Extras"] = {
1246510,
},
["樹根覺醒"] = {
1246518,
1246520,
},
["[DNT] Summon Cosmetics"] = {
1246519,
},
["Vehicle Casts: Saddled Up [DNT]"] = {
1246528,
},
["Vehicle Casts: Cancel Saddled Up [DNT]"] = {
1246529,
},
["混亂聯合"] = {
1246536,
1246537,
},
["空無束縛"] = {
1246541,
},
["[DNT] Object Cosmetic"] = {
1246546,
1246548,
},
["蒼穹電擊器"] = {
1246552,
},
["自發獻祭"] = {
1292047,
},
["[DNT] Object Cosmetic - Destroyed"] = {
1246557,
},
["[ DNT]11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Area Aura"] = {
1246560,
},
["[DNT] 11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Update Interactions"] = {
1246561,
},
["[DNT]Zo'phex Qualifying Aura"] = {
1246563,
},
["[DNT] Void Rift Audio"] = {
1246564,
},
["[DNT]Menagerie Qualifying Aura"] = {
1246567,
},
["[DNT]Mailroom Qualifying Aura"] = {
1246568,
},
["[DNT]Speakeasy Qualifying Aura"] = {
1246569,
},
["[DNT]Ninja Qualifying Aura"] = {
1246570,
},
["[DNT]Titan Qualifying Aura"] = {
1246571,
},
["[DNT]Pirate Dragon Qualifying Aura"] = {
1246572,
},
["[DNT] 12.1.7 GM3 - System - Arcanist"] = {
1246573,
},
["機械炸彈"] = {
1246575,
},
["納羅拉克的怒吼"] = {
1246578,
},
["傳導圖騰"] = {
1246579,
},
["尋心箭"] = {
1246581,
},
["束縛樹根"] = {
1246582,
},
["驟然冰凍"] = {
1246586,
},
["狂野法力"] = {
1246587,
},
["[DNT]Empowered Broker Qualifying Aura"] = {
1246590,
},
["[DNT]Aura Checks"] = {
1246606,
},
["Master EAB Control [DNT]"] = {
1246608,
},
["星界刻刃"] = {
1246610,
1246758,
},
["秘法精準"] = {
1246611,
1246757,
},
["超載法力虹吸"] = {
1246622,
},
["[DNT] Control Bunny Clickable Box"] = {
1246623,
},
["Kill Credit (DNT) - chose lie"] = {
1246631,
},
["[DNT] 12.1.7 GM3 - System - Outfitter"] = {
1246633,
},
["[DNT] 12.1.7 GM3 - System - Attributes"] = {
1246635,
},
["[DNT] 12.1.7 GM3 - System - Antiquarian"] = {
1246636,
},
["[DNT] Free Captive"] = {
1246638,
},
["占卜啟動"] = {
1246639,
},
["Ingredient D Visuals"] = {
1246644,
},
["Ping Big Bloom [DNT]"] = {
1246647,
},
["[DNT] Overload Cage - Ping Bunny"] = {
1246648,
},
["受影響"] = {
1246651,
},
["尤蕾蘭的藥劑"] = {
1246655,
},
["聖光樹液"] = {
1246660,
},
["Rend [DNT]"] = {
1246662,
},
["Holding Letter [DNT]"] = {
1246668,
},
["集中藥水"] = {
1246702,
1293868,
},
["膿血催化器"] = {
1246674,
},
["學者藥水"] = {
1296729,
1331902,
},
["能量藥水"] = {
1246707,
1319597,
},
["[DNT]check stack of aura visual"] = {
1246712,
},
["投過票"] = {
1246718,
},
["[DNT] Create Flower"] = {
1246721,
},
["[DNT] Breath Facing"] = {
1246743,
},
["Floating Teapot [DNT]"] = {
1246750,
},
["魔法鐐銬"] = {
1246756,
1246997,
1247000,
1247001,
},
["殘餘虛無"] = {
1246759,
},
["解除坐騎並取消所有變身"] = {
1246763,
1271314,
},
["Fel Dampening Ward - Apply Shader Aura"] = {
1246766,
},
["最近測試過"] = {
1246770,
},
["腐化！"] = {
1246771,
},
["鬼魂花茶"] = {
1247739,
},
["Ping Corrupted Creature [DNT]"] = {
1246782,
},
["星能核心"] = {
1246787,
1246930,
},
["[DNT] Collecting - AICast"] = {
1246788,
},
["[DNT] Galvanic Rifle Override"] = {
1246790,
},
["[DNT] Sky Rift"] = {
1246794,
1247304,
1247308,
1247309,
1247310,
},
["[DNT] Captive Comsetic Aura"] = {
1246795,
},
["時光撕裂"] = {
1246796,
},
["[DNT] Infernal Spawn"] = {
1246800,
},
["召喚赫卡塔莫斯"] = {
1246808,
},
["Ritual Cosmetic"] = {
1246809,
1246812,
1246814,
},
["強化碎冰"] = {
1246811,
},
["虛無孢子"] = {
1246813,
},
["至尊一戒"] = {
1246815,
},
["無敵的櫃子"] = {
1246818,
},
["灼熱熔岩"] = {
1246821,
},
["旅途之末（第3季）"] = {
1246824,
},
["尋膝箭矢"] = {
1246826,
1246833,
},
["[DNT] Unstable Mixture Ping"] = {
1246828,
},
["影衛工兵"] = {
1246835,
},
["急速盲目長靴"] = {
1246841,
1246844,
},
["超載秘法屏障"] = {
1246843,
},
["[DNT] Arcane Barrier Cosmetic"] = {
1246846,
},
["[DNT]Energy"] = {
1246848,
},
["多寶套卡"] = {
1246850,
1246853,
1246854,
1246859,
},
["虛偽鎖定"] = {
1246857,
1246880,
},
["光綻精華"] = {
1246858,
1246866,
1247036,
1308388,
},
["馬汀烈怒"] = {
1246861,
},
["拔除枯萎植物"] = {
1246867,
},
["『勝利羅亞』阿奇爾森"] = {
1246869,
},
["[DNT]Relocator Cooldown Aura"] = {
1246873,
},
["一罐無盡蛋黃醬"] = {
1246876,
},
["壓制獵物"] = {
1246877,
1266249,
},
["[DNT] Talent Tree - Creat Trait Config"] = {
1246878,
1252929,
},
["[DNT] Fixating"] = {
1246883,
},
["[DNT] Ping Ent"] = {
1246885,
},
["Enormous Roar [DNT]"] = {
1246886,
},
["悲慟衝擊"] = {
1246887,
},
["陰暗刃多雷圓環"] = {
1246889,
},
["亮麗鳳凰豎琴"] = {
1246895,
},
["[DNT] Summon Spores"] = {
1246896,
},
["[DNT] Spawn Infernal"] = {
1246897,
1246900,
},
["[DNT] Infernal Check"] = {
1246899,
1246901,
},
["蘊魔掃帚"] = {
1246904,
},
["閃爍之水源泉"] = {
1246905,
},
["Cosmetic - Void Teleport In"] = {
1246911,
1266245,
1293822,
1296005,
1303931,
},
["Fade from Black - Loaded Into Wandering Isle zone [DNT]"] = {
1246920,
},
["注能塔"] = {
1246921,
1246990,
1246991,
1247637,
1247663,
1247664,
1247665,
1247672,
1247971,
1247972,
},
["『狩獵羅亞』哈拉齊"] = {
1246931,
},
["『魔法羅亞』賈納雷"] = {
1246932,
},
["『戰爭羅亞』納羅拉克"] = {
1246933,
},
["『良藥羅亞』庫爾吉"] = {
1246934,
},
["『童年羅亞』菲洛"] = {
1246935,
},
["『深海羅亞』帕克"] = {
1246936,
},
["辛多雷雕花毛皮地毯"] = {
1246937,
},
["哈拉尼爾皮革鑲邊壁架"] = {
1246938,
},
["『疫病羅亞』莫塔拉"] = {
1246944,
},
["裝備秘法發射器"] = {
1246945,
},
["阿比斯力克"] = {
1246955,
},
["原始回音"] = {
1246957,
},
["[DNT] Throw Missile"] = {
1246958,
},
["[DNT] Warp Stalker Catch"] = {
1246961,
1246964,
},
["指示 - 軟泥怪結合"] = {
1246962,
},
["蒙眼"] = {
1246980,
},
["虛無軟泥怪"] = {
1246983,
},
["毒矛齊發"] = {
1246986,
1246987,
1247028,
1253315,
1253326,
},
["[DNT] Rescue Bark - Ethereal"] = {
1247009,
},
["終焉使者"] = {
1247010,
},
["[DNT] Rescue Bark - Void Elf"] = {
1247017,
},
["融合虛無"] = {
1247018,
},
["[DNT] Bonfire - HWT"] = {
1247020,
},
["拖曳繩索"] = {
1247034,
},
["阿斯塔樂的挑戰"] = {
1247041,
1248063,
},
["12.0 Max - Q02a/Q02b - Quest Accept VO"] = {
1247042,
},
["螢光護盾"] = {
1247050,
},
["嚴寒集中"] = {
1247055,
},
["切片"] = {
1247064,
},
["移位裝置"] = {
1247065,
1247079,
},
["虛無旋風"] = {
1247085,
},
["[DNT] Siphon Stave Trail - West"] = {
1247088,
},
["冰霜之錐"] = {
1247090,
},
["[DNT] Siphon Stave Trail - Central"] = {
1247092,
},
["[DNT] Siphon Stave Trail - Eastern"] = {
1247096,
},
["繪製壁畫"] = {
1247108,
},
["可愛？"] = {
1247128,
},
["可怕？"] = {
1247129,
},
["強效禱言"] = {
1247131,
},
["變形儀式"] = {
1247134,
},
["根突運送！"] = {
1247135,
},
["按照露伊拉的意思折彎樹根"] = {
1247148,
},
["Relic 06 - Wire Uncrossing Mini-Game 03 - Kill Credit to Player Only + Cancel Aura [DNT]"] = {
1247151,
},
["玩家光環"] = {
1247155,
1293467,
},
["Arcane Manifestation Death Cosmetic"] = {
1247158,
},
["屠殺獵物"] = {
1247161,
1247191,
},
["Void Manifestation Death Cosmetic"] = {
1247162,
},
["[DNT] Outsiders Leave"] = {
1247165,
},
["歸還悲慟"] = {
1247167,
},
["Relic 06 - Area Trigger - Poison from Above [DNT]"] = {
1247172,
},
["[DNT]Cancel Root Dash Delivery Aura"] = {
1247173,
},
["Relic 06 - Poison from Above - Cancel Area Trigger Aura + Kill Credit with Label [DNT]"] = {
1247177,
},
["[DNT] Hidden Altar - Door Visual"] = {
1247184,
},
["治療灼傷鞭笞者"] = {
1247185,
},
["安撫大地"] = {
1247203,
},
["[DNT] Brew Tea"] = {
1247204,
},
["[DNT] Boss Channeling Visual - Wider Circle"] = {
1247222,
},
["[DNT] Siphon Stave Trail - Issam"] = {
1247223,
},
["[DNT] Om'taha to Player"] = {
1247225,
},
["[DNT] Sleeping"] = {
1247226,
},
["Dark Mojo Visual"] = {
1247228,
},
["[DNT] Bonfire - Horde"] = {
1247235,
},
["[DNT] Bonfire - Alliance"] = {
1247236,
},
["[DNT] Wastes Sparkle"] = {
1247250,
},
["[DND] Trading Post Activity - Credit"] = {
1247256,
},
["[DNT] Burning Writ-Weaver"] = {
1247257,
},
["[DNT] Goddess' Call"] = {
1247258,
},
["[DNT] Memorial Plaque"] = {
1247259,
},
["[DNT] Cancel All Barge Auras - Quest Abandon"] = {
1247260,
},
["[DNT] Bonfire - Goodbye"] = {
1247268,
},
["[DNT] Cancel All Barge Convos"] = {
1247269,
},
["紅菇延伸"] = {
1247270,
},
["世界之根"] = {
1247271,
},
["昂西亞的呼喚"] = {
1247272,
},
["[DNT] Bonfire - Silly"] = {
1247273,
},
["天之希望"] = {
1247274,
},
["[DNT] Bonfire - Nothing"] = {
1247276,
},
["時光奔走者的動亂"] = {
1247283,
},
["[DNT] Test Targeting"] = {
1247286,
},
["Hex Guard Cosmetic - Hex Mask 01"] = {
1247292,
},
["Hex Guard Cosmetic - Tiki  Mask 01"] = {
1247293,
},
["Hex Guard Cosmetic - Tiki  Mask 02"] = {
1247294,
},
["重建羈絆之鼓"] = {
1247951,
1269166,
},
["Relic 06 - Accepting Guardianship 01 - Root + Client-Side Scene [DNT]"] = {
1247314,
},
["Relic 06 - Accepting Guardianship 02 - Kill Credit with Label to Player Only [DNT]"] = {
1247315,
},
["Npc Join Player Party"] = {
1247322,
1247558,
1249690,
},
["布萊克爾"] = {
1247370,
1247375,
},
["納羅拉克的選民"] = {
1247374,
1267088,
},
["爆燃圖騰"] = {
1247376,
1247516,
},
["Relic 06 - Root Path Client-Side Scenes [DNT]"] = {
1247380,
},
["Relic 06 - PC BattleRoar Animkit to Chase away Poison from Above [DNT]"] = {
1247388,
},
["凱瑞西世界任務"] = {
1247398,
},
["[DNT]So'leah Great Vault Credit Aura"] = {
1247399,
},
["永歌森林傳送門"] = {
1247406,
},
["Z2傳送門"] = {
1247407,
},
["Z3傳送門"] = {
1247408,
},
["Z4傳送門"] = {
1247409,
},
["歡樂傳送門"] = {
1247410,
},
["紅紗快手"] = {
1247421,
},
["末日預言者階段"] = {
1247502,
},
["邪根"] = {
1247517,
1259067,
},
["Summon Voidstalkers [DNT]"] = {
1247518,
},
["爆炸燃灼"] = {
1247522,
},
["厚重靈魂碎塊"] = {
1247523,
},
["Summon Voidstalkers - Portals [DNT]"] = {
1247545,
},
["Aggro Ping 50 [DNT]"] = {
1247546,
},
["[DNT] 11.2.7 Sound - Housing - Ambience - Test - Void - Enabler"] = {
1247548,
},
["[DNT] 11.2.7 Sound - Housing - Ambience - Test - Flavor - Enabler"] = {
1247552,
},
["釋放娜迪亞"] = {
1247572,
},
["[DNT] Feed Tea"] = {
1247573,
},
["阿奇爾森的清晰"] = {
1247577,
},
["哈拉齊的迅捷"] = {
1247578,
},
["賈納雷的溫暖"] = {
1247579,
1308662,
},
["納羅拉克的決心"] = {
1247580,
},
["秘法矩陣聲音下降"] = {
1247585,
},
["[DNT] Create Bonfire"] = {
1247595,
},
["[DNT]Telekinetic Onslaught Ping"] = {
1247600,
},
["[DNT]Desaturate"] = {
1247602,
1247604,
},
["重力浪潮"] = {
1247611,
1247612,
1250836,
1250838,
},
["裝備塑形服裝"] = {
1247613,
1263886,
1283376,
},
["Channel: Cosmic Void Beam to Target Base [DNT]"] = {
1247614,
},
["[DNT] Launch Housing Tutorial - 01"] = {
1247620,
},
["[DNT] Launch Housing Tutorial Aura - 01"] = {
1247621,
},
["[DNT] Housing Tutorial Tour Cred"] = {
1247622,
},
["沙德拉的贈禮"] = {
1248161,
},
["罐裝星辰"] = {
1247632,
},
["[DNT] [Do not use] UX test break all machine"] = {
1247633,
},
["伊特努斯的試煉：時間之沙"] = {
1247636,
1247643,
},
["阿達魯斯的備用眼罩"] = {
1247645,
1247656,
1247724,
},
["Summon Voidstalkers - Portal 1 [DNT]"] = {
1247647,
},
["Summon Voidstalkers - Portal 2 [DNT]"] = {
1247648,
},
["Summon Voidstalkers - Portals and Voidstalkers 1. Cover [DNT]"] = {
1247649,
1292528,
},
["Summon Voidstalker 1 [DNT]"] = {
1247650,
},
["Summon Voidstalker 2 [DNT]"] = {
1247652,
},
["[DNT] Capital City - Embassy"] = {
1247654,
},
["我什麼都…看不見"] = {
1247671,
},
["[DNT] Taunt Crowd - On Channel Interrupted"] = {
1247678,
},
["[DNT] [Do not use] UX test break 1 machine"] = {
1247682,
},
["保護並治療哈朗達"] = {
1247696,
},
["莫菈塔莉的計算"] = {
1247702,
1247705,
1247710,
},
["[DNT] Boss 2 Approach"] = {
1247703,
1247709,
1247711,
1247715,
},
["[DNT]Shadow soul Edge Glow"] = {
1247714,
},
["[DNT]Arcane soul Edge Glow"] = {
1247717,
},
["清除劇情回顧"] = {
1247718,
},
["開始《地心之戰》劇情回顧"] = {
1247722,
1247723,
1247725,
1247726,
},
["[DNT] Unit Condition Vis Test - A"] = {
1247732,
},
["[DNT] Unit Condition Vis Test - B"] = {
1247733,
},
["Cute Vote [DNT]"] = {
1247735,
},
["Scary Vote [DNT]"] = {
1247737,
},
["伊特努斯的試煉：時間之道化身"] = {
1247752,
1247755,
},
["聖光之狂"] = {
1247753,
1247960,
1253902,
1253903,
1255708,
1255710,
},
["時間之道化身"] = {
1247758,
1255767,
},
["[DNT]Silkworm Power Bar Color"] = {
1247763,
},
["強化冰雪紛飛"] = {
1247769,
},
["凜冬之末"] = {
1247775,
},
["[DNT] Hex Glow"] = {
1247801,
},
["召喚飢餓的傭兵"] = {
1247811,
1247813,
1247821,
1247824,
1247866,
1247868,
},
["[DNT] Altar - Auto-Collect"] = {
1247814,
1247815,
1247817,
1247818,
1247819,
1247820,
1247822,
1247823,
1251321,
1251322,
1251575,
1251576,
},
["憎恨回音"] = {
1247846,
},
["[DNT] Cancel Steward Guardian Aura"] = {
1247884,
},
["[DNT] Heckle"] = {
1247903,
1247905,
1247915,
1248370,
1248371,
1248373,
},
["清除當前塑形"] = {
1247917,
},
["收集莓果"] = {
1247920,
1247941,
},
["Cancel Bombing Run Clientscene [DNT]"] = {
1247927,
},
["Purifying Beam (Impact Visual) [DNT]"] = {
1247936,
},
["晦影暴擊"] = {
1247937,
1248006,
1252885,
1271388,
},
["[DNT] Close to Steward"] = {
1247950,
},
["憎惡尖塔傳送門"] = {
1247954,
},
["失去重擔"] = {
1247957,
},
["歸還失去"] = {
1247958,
},
["末日預言者：選項1"] = {
1247961,
},
["12.0 Max Campaign - Ch 1 - Technicians Servicing Warframe"] = {
1247962,
},
["[DNT] Ping Steward - Cover"] = {
1247964,
},
["末日預言者：選項2"] = {
1247968,
},
["末日預言者：選項3"] = {
1247969,
},
["光痕閃焰"] = {
1247976,
1247984,
1255699,
1261558,
1264439,
1264450,
1264452,
1265954,
1265985,
},
["收集微型井"] = {
1247977,
1247986,
},
["伊特努斯的試煉：恆龍黃昏"] = {
1247979,
1247980,
},
["過度狂熱"] = {
1247982,
},
["恆龍黃昏"] = {
1247983,
},
["積極謀殺"] = {
1247993,
},
["伊特努斯的試煉：暮光倒影"] = {
1247994,
1248051,
},
["散熱片"] = {
1248002,
},
["雙重施法"] = {
1248014,
},
["星界偵察"] = {
1248015,
},
["衝擊半徑"] = {
1248016,
},
["[DNT] Lightbloom Teleport"] = {
1248022,
},
["踢飛軟泥"] = {
1248023,
},
["[DNT] Log"] = {
1248025,
},
["[DNT] Test Chat Emote"] = {
1248029,
},
["Credit - Market Guardian [DNT]"] = {
1248031,
},
["解鎖修復程序"] = {
1248034,
},
["[DNT] Ping Thornmaw"] = {
1248036,
},
["劇情回顧選擇"] = {
1248038,
},
["召喚典籍"] = {
1248048,
1257537,
},
["諮詢典籍"] = {
1248049,
1255165,
},
["寶珠破壞者"] = {
1248052,
},
["暮光倒影"] = {
1248054,
},
["[DNT] Massive Damage"] = {
1248056,
},
["悲慟尖塔傳送門"] = {
1248069,
},
["[DNT] Bomb Spore Cosmetic"] = {
1248072,
},
["[DNT] Cancel Clientscene + Abandon Vehicle + Return"] = {
1248079,
},
["[DNT] Follow Trail 01"] = {
1248088,
},
["TransportGUID"] = {
1248092,
},
["[DNT] Reroll"] = {
1248097,
1277475,
},
["[DNT] Dagger Visual"] = {
1248098,
},
["[DNT] Dead Thornmaw Cosmetic"] = {
1248101,
},
["[DNT] Ping Bomb Spore"] = {
1248103,
},
["虛空扭曲幼苗"] = {
1248105,
1248107,
},
["鮮血合約"] = {
1248108,
1248109,
1249932,
},
["不穩定的奇異點"] = {
1248116,
1248121,
1263984,
1264191,
1282770,
},
["怨恨坑洞傳送門（地城：虛無之痕競技場）"] = {
1248113,
},
["暮光間諜"] = {
1248114,
1266712,
},
["開始《末日之兆》"] = {
1248118,
},
["[DNT] Cosmetic Attack"] = {
1248124,
},
["以血償還"] = {
1248126,
},
["神聖漸入 + 碰"] = {
1248127,
},
["稍待片刻 - 家庭劇"] = {
1248135,
},
["{DNT} Teleport to Northrend"] = {
1248136,
},
["Summon: Mount [DNT]"] = {
1248144,
},
["[DNT] Kill Credit for House Already Owned"] = {
1248145,
},
["[DNT] Summon Flower"] = {
1248149,
1248160,
},
["投擲標誌"] = {
1248157,
},
["午餐吃什麼"] = {
1248164,
},
["[PH] Trigger Minigame"] = {
1248170,
},
["匕首穿喉"] = {
1248172,
1249933,
},
["收集狂怒提基面具"] = {
1306499,
},
["[DNT] Slow Aura"] = {
1248183,
1295373,
},
["[DNT]anim swap overwrite"] = {
1248185,
},
["傳送：兇殺路"] = {
1253942,
},
["呼叫枯木"] = {
1248194,
1248198,
},
["[DNT] Follow Trail 02"] = {
1248199,
},
["[DNT] Follow Trail 03"] = {
1248200,
},
["[DNT] Follow Trail 04"] = {
1248201,
},
["[DNT] Scorpion Tail"] = {
1248208,
1261019,
1272451,
},
["相位斬擊"] = {
1248209,
1248211,
},
["Teleport to Entrance (DNT)"] = {
1248212,
},
["[DNT]Littler machine on"] = {
1248216,
},
["協助戰鬥"] = {
1248222,
1248731,
},
["召喚奧斯崔"] = {
1248227,
1248732,
},
["縛魂者之怒"] = {
1248236,
},
["Quest Push"] = {
1248241,
1248242,
1248245,
1248246,
1248247,
1248248,
1248249,
1248250,
1248251,
1248252,
1248253,
1248254,
},
["範圍觸怒"] = {
1248258,
},
["[DNT] House Denied from Tocho - 01"] = {
1248265,
},
["[DNT] House Denied from Tocho - 02"] = {
1248266,
},
["[DNT] House Denied from Tocho - 03"] = {
1248267,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 01 - Guardian"] = {
1248275,
},
["[DNT] House Hunting Time Out - 01"] = {
1248279,
},
["[DNT] House Hunting Time Out - 02"] = {
1248280,
},
["[DNT] Housing - Tutorials - Clear Auras"] = {
1248284,
},
["[DNT] Brightthorn Entrance"] = {
1248285,
},
["航向銀月城"] = {
1248297,
},
["[DNT] House Purchased"] = {
1248306,
1265354,
},
["抑制之觸"] = {
1248333,
},
["Ethereal Chest (DNT)"] = {
1248326,
},
["牢獄橫樑"] = {
1248332,
},
["Loom'ithar[DNT]"] = {
1248336,
},
["受損的足球炸彈自動發射器"] = {
1248340,
},
["像老鷹一樣飛翔"] = {
1248341,
1248376,
},
["Pitched (DNT)"] = {
1248342,
},
["Landed (DNT)"] = {
1248346,
},
["[DNT] AICast - Killer Heckle"] = {
1248375,
},
["[DNT] Heckler Cosmetic"] = {
1248404,
},
["Hex Guard Cosmetic - Tiki  Mask 03"] = {
1248407,
},
["[DNT] Heckle Death"] = {
1248408,
},
["宇宙之潮"] = {
1248418,
},
["[DNT] Haranir Allied Race Border"] = {
1248426,
},
["[DNT] Haranir Allied Race Border - Area Trigger"] = {
1248427,
},
["立體誤印"] = {
1248428,
1248429,
},
["受損的生物燃料火箭裝備"] = {
1248431,
},
["[DNT] 11.2 Raid - Manaforge - Electric Pipe - Sound Squisher"] = {
1248441,
},
["[DNT] Cancel Weapon Visuals"] = {
1248454,
},
["對等之力"] = {
1248457,
},
["[DNT] Moldering Fighter Emerge"] = {
1248487,
},
["[DNT] Terrified Spectator Flees"] = {
1248488,
1248489,
},
["[DNT]Tank Teleport"] = {
1248499,
1248502,
1248506,
},
["遺忘之主的毒藥"] = {
1248501,
1248517,
1249934,
},
["[DNT] Shotgun Visual"] = {
1248503,
},
["武器發光"] = {
1248504,
1248653,
},
["RPE Intro Scene Done (DNT)"] = {
1248512,
},
["飛行撕裂之鉤"] = {
1248513,
},
["投擲仲夏節火炬"] = {
1248524,
},
["[DNT] Cancel Weapon Auras"] = {
1248563,
},
["無人目擊"] = {
1248595,
1249946,
},
["[DNT] Spores"] = {
1248596,
},
["[DNT] Spore Fog"] = {
1248600,
},
["無人目擊特效"] = {
1248601,
},
["研磨沼澤草藥"] = {
1248608,
1248609,
1281519,
1281520,
},
["刃多雷虛無投射器"] = {
1248610,
},
["刃多雷燈柱"] = {
1248611,
},
["環境蒼穹充能水晶"] = {
1248612,
},
["刃多雷占星裝置"] = {
1248613,
},
["小型特洛古斯油燈"] = {
1248614,
},
["刃多雷製作框架"] = {
1248615,
},
["刃多雷扭曲之球"] = {
1248616,
},
["[DNT] M'arla - Abandon"] = {
1248639,
},
["Catapult - Load (DNT)"] = {
1248641,
1248649,
1248657,
},
["Relic 07 - Back to your Body [DNT]"] = {
1248643,
},
["向火焰致敬"] = {
1248648,
},
["[DNT] Sheathing/Unsheathing Test"] = {
1248658,
},
["鬼魅裝備"] = {
1248660,
},
["施放佇列：絕不屈服"] = {
1248662,
},
["放置符文"] = {
1248670,
},
["倒出死亡儀式混合物"] = {
1248677,
1248678,
1248679,
1249487,
1249488,
1249489,
1249490,
1249491,
1249492,
1249493,
1249494,
1249495,
1281538,
1281539,
1281541,
1281568,
1281569,
1281570,
1281575,
1281576,
1281577,
},
["加速結界"] = {
1248689,
},
["靈魂防護"] = {
1305071,
},
["天火之踵"] = {
1248704,
1248705,
1248712,
},
["汲取噬咬"] = {
1248706,
1248708,
},
["拿著酒"] = {
1248707,
},
["天堂烈焰"] = {
1248716,
},
["響起警報"] = {
1248717,
},
["宇宙活力"] = {
1248720,
1248725,
1248729,
1248730,
1248733,
1248744,
},
["灼燒烈陽"] = {
1248724,
},
["[DNT] Decimus Conversation Choice"] = {
1248727,
},
["惡意催化"] = {
1282509,
1282518,
1282600,
1282624,
1291736,
1294107,
1297226,
1297227,
},
["轟擊之拳"] = {
1248747,
},
["颶風飄移"] = {
1248749,
},
["堅定之志"] = {
1248774,
1248775,
},
["[DNT] Housing Tutorial Tidy Alliance Cred"] = {
1248780,
},
["Convo Trigger (DNT)"] = {
1248782,
},
["[DNT] Housing Tutorial Remove Junk Cred"] = {
1248783,
},
["腐化血液"] = {
1248785,
},
["[DNT] Housing Tutorial Tidy Complete Cred"] = {
1248788,
},
["[DNT]Tazavesh Scenario Complete Check Aura"] = {
1248789,
},
["Complete Event [DNT]"] = {
1248790,
},
["Complete Event in Favor of N [DNT]"] = {
1248791,
},
["Complete Event in Favor of J [DNT]"] = {
1248792,
},
["不留活口"] = {
1248793,
},
["Personal Phase - Aura [DNT]"] = {
1248794,
},
["加快的秘法水晶裂片"] = {
1248795,
},
["毀約者"] = {
1248798,
},
["[DNT] Flag Decor Tutorial Quests"] = {
1248801,
},
["Push Loot - Ethereal Energy Item [DNT]"] = {
1248804,
},
["[DNT] Container 2 Filled"] = {
1248810,
},
["[DNT] Container 3 Filled"] = {
1248811,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Soldier: Leave (Hufton)"] = {
1248814,
},
["{DNT} Teleport to Magni"] = {
1248821,
},
["碧火之拳"] = {
1248823,
},
["[DNT] Research Count"] = {
1248824,
},
["空之律動"] = {
1248833,
1248835,
},
["颶風寶庫"] = {
1248837,
},
["[DNT] Place Decor"] = {
1248841,
},
["[DNT] Bonfire - IR"] = {
1248850,
},
["拆除中"] = {
1248851,
},
["[DNT] Bonfire - Quests"] = {
1248852,
},
["[DNT] Bonfire - Demons"] = {
1248854,
},
["[DNT] Bonfire - Power"] = {
1248855,
},
["銜尾蛇詛咒"] = {
1248856,
1248858,
1248859,
1248860,
1248903,
1295825,
1295836,
1295843,
1305627,
1305628,
1305629,
1315060,
1315159,
},
["鬼靈腐朽"] = {
1248857,
},
["星辰披肩"] = {
1248861,
1248862,
1248864,
1248866,
1248907,
1255768,
1255771,
1255772,
1255773,
1255774,
1266529,
1266530,
1266531,
},
["吞死容器"] = {
1248863,
1252864,
},
["會堂的諭令"] = {
1248867,
1248868,
1248869,
1248870,
1248911,
1265593,
1265915,
1265916,
1265919,
},
["虛空混亂波刃劍"] = {
1248871,
1248872,
1248873,
1248874,
1248915,
1266072,
1266077,
1266078,
},
["腐蝕膽汁之矛"] = {
1248875,
1248876,
1248877,
1248878,
1248919,
1305642,
1305643,
1305644,
1315061,
1315162,
},
["靜止的空無之潮"] = {
1248880,
1248881,
1248882,
1248883,
1248923,
1256628,
1266533,
1266534,
1266535,
1279997,
1315480,
1315481,
1315482,
1315483,
},
["神聖死亡命令"] = {
1248884,
1248885,
1248886,
1248887,
1248927,
1261324,
1262359,
1262364,
1262365,
},
["黯黑制伏之冠"] = {
1248888,
1248889,
1248890,
1248891,
1248931,
1261040,
1262376,
1262377,
1262378,
},
["敦敦的恩寵"] = {
1248892,
1248893,
1248894,
1248895,
1248935,
1289519,
1296039,
1296041,
1296043,
1305673,
1305674,
1305675,
1315063,
1315183,
},
["裂魂捕夢網"] = {
1248896,
1248897,
1248898,
1248899,
1248939,
1305682,
1305683,
1305684,
1315064,
1315185,
},
["Summon Interrupt Bot (DNT)"] = {
1248949,
1248953,
1249192,
},
["[DNT] Eternus Advances the Timeline"] = {
1248960,
},
["[DNT] Delve Entrance Clickable"] = {
1248964,
},
["Loot + Event [DNT]"] = {
1248966,
},
["清理達拉然街道"] = {
1248972,
},
["[DNT] Test Interact Aura"] = {
1248978,
},
["不間斷工作"] = {
1248984,
},
["狂野綻放"] = {
1248987,
1249134,
1249140,
1249142,
1249143,
1249145,
1249146,
1249147,
},
["[dnt] A Voice Inside: Voidcaster Ping"] = {
1248997,
},
["可中斷電擊"] = {
1249013,
1249021,
},
["蝕之步"] = {
1249014,
1249020,
1249027,
1249043,
1261560,
},
["元素打擊"] = {
1249016,
1249099,
1249161,
1249170,
},
["迷你暴怒者"] = {
1249018,
},
["音樂狂歡客"] = {
1249023,
},
["Interrupt Check (DNT)"] = {
1249028,
},
["[DNT] Marker: Spawned Version of Creature"] = {
1249030,
},
["向左晃"] = {
1249036,
},
["[DNT] Skyriding Area Trigger"] = {
1249038,
},
["向右晃"] = {
1249039,
},
["Reset Interrupt (DNT)"] = {
1249042,
},
["現在施展「向左晃」"] = {
1249045,
1331083,
},
["現在施展「向右晃」"] = {
1249049,
1331084,
},
["Force Spawn [DNT]"] = {
1249050,
},
["Ping Eagles [DNT]"] = {
1249076,
1276790,
},
["Ping Spiders [DNT]"] = {
1249080,
},
["擲出命縛硬幣"] = {
1249093,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Quest Summons Pulse"] = {
1249096,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Corpse Return Void Missiles"] = {
1249097,
},
["釋放奧姆里克"] = {
1249098,
},
["[DNT] Summon Zul'jarra"] = {
1249101,
1249151,
1268708,
},
["電擊！"] = {
1249104,
},
["Make Interactible - Targeted"] = {
1249109,
},
["接受纏帶"] = {
1249111,
},
["Reset RPE Cutscene (DNT)"] = {
1249117,
},
["[DNT] Taxi"] = {
1249120,
},
["[DNT] Channel Fel Energy"] = {
1249121,
},
["[DNT] Marker: Geoffrey at the Inn"] = {
1249125,
},
["Mana Wyrm Name Override [DNT]"] = {
1249129,
},
["指示祖爾賈拉"] = {
1249131,
1287064,
},
["移除娜妮頭盔"] = {
1249132,
},
["競技場煙霧炸彈光環"] = {
1249139,
},
["引導：虛無鎖定自身"] = {
1249153,
},
["艾胡恩 - 地面打滑環境效果"] = {
1249156,
},
["光束至地脈引導"] = {
1249158,
},
["音痴"] = {
1249162,
},
["[DNT] Summon Om'taha for Bark"] = {
1249163,
1249164,
},
["{DNT} Teleport to Coreway"] = {
1249166,
1257533,
},
["威能"] = {
1249169,
},
["啟動納羅拉克"] = {
1249177,
},
["光綻刺藤"] = {
1249179,
},
["[DNT] Dummy Ping - Eagles"] = {
1249180,
},
["[DNT] Manaforge Vandals Rewards Renown Unlock"] = {
1249181,
},
["群誓"] = {
1249185,
},
["[DNT] Snow Storm"] = {
1249187,
},
["{DNT} Teleport to Meadery"] = {
1249188,
},
["硬幣滿溢"] = {
1249190,
},
["天選者狂歡"] = {
1249201,
},
["奔赴宿命"] = {
1249204,
1249208,
},
["{DNT} Teleport to Taelloch"] = {
1249205,
},
["不諧怒吼"] = {
1249207,
1255164,
},
["[DNT] Timewarped Obelisk Despawn Visual"] = {
1249210,
},
["Submerge (DNT)"] = {
1249222,
},
["穿刺斬擊"] = {
1249223,
},
["Dirt Credit [DNT]"] = {
1249224,
},
["[DNT] Cloak Currency"] = {
1249244,
1249245,
},
["無拘無束"] = {
1249247,
1249248,
1266318,
},
["[DNT] Lightbloom Critter"] = {
1249253,
},
["Cosmetic - SitGround and Eat Breakable (Eagle Egg, Right Hand)"] = {
1249254,
},
["敦敦"] = {
1299672,
},
["虛無止境"] = {
1249257,
1253798,
1253838,
},
["哈謝的支援"] = {
1249259,
1249260,
},
["12.0 Delves - DevouringHost01 - V03 - Portal Stone: Spawn Spell (Hufton)"] = {
1249263,
1259189,
},
["Scour Thy Soul"] = {
1249268,
1332952,
},
["罪惡"] = {
1249270,
},
["Destructive Technique"] = {
1249278,
1332605,
},
["深刻入骨"] = {
1249279,
1327339,
},
["燼火之徑"] = {
1249280,
1326683,
1326688,
1326721,
},
["分離賭局"] = {
1249281,
1326511,
1326512,
1326529,
},
["煉獄醫師"] = {
1249282,
1326743,
},
["白銀子彈"] = {
1249284,
1326939,
1326942,
},
["Stygian Fireworks"] = {
1249285,
1332903,
},
["鋸短槍管"] = {
1249286,
1326953,
},
["與惡魔共舞"] = {
1249288,
1332628,
1332630,
1332631,
1332640,
},
["[DNT] Check Armor"] = {
1249328,
1249329,
1249330,
},
["生命力上限"] = {
1249331,
1249398,
1249399,
1249400,
1249401,
1249402,
1249403,
1249404,
1249405,
1249406,
},
["能量上限"] = {
1249332,
1249339,
1249340,
1249341,
1249342,
1249343,
1249344,
1249345,
1249347,
1249348,
},
["{DNT} Teleport to Bronzebeards"] = {
1249335,
},
["[DNT] Kill Credit: Loa Open Arena Door"] = {
1249337,
},
["Essence Siphon"] = {
1249346,
},
["集中值上限"] = {
1249349,
1249350,
1249351,
1249352,
1249353,
},
["致命一擊機率"] = {
1249359,
1249407,
1249408,
1249409,
1249410,
1249568,
},
["召喚的惡魔"] = {
1249362,
1249366,
},
["訓練疲勞"] = {
1249363,
},
["Stay Awhile Push [DNT]"] = {
1249364,
},
["阿古斯結局"] = {
1249365,
1287397,
},
["[DNT] Mor'duun Cosmetic Aura"] = {
1249368,
},
["鹽與硫磺"] = {
1249370,
1327008,
},
["蜘蛛地雷"] = {
1249371,
1327024,
},
["向先鋒打招呼"] = {
1249375,
},
["荊棘妖術"] = {
1249378,
1328403,
1328413,
1328443,
},
["痛苦棘刺"] = {
1249379,
1329613,
},
["夜曲"] = {
1249383,
1329626,
},
["腫脹蟾蜍"] = {
1249386,
1329184,
1329194,
1329195,
1329198,
1329329,
},
["月之蛾"] = {
1249388,
1316399,
},
["暗夜之兆"] = {
1249389,
},
["十字軍祈禱"] = {
1249392,
},
["血紅聖匣"] = {
1249393,
},
["信使的謎題箱"] = {
1249394,
},
["[DNT] Skip Credit"] = {
1249397,
1278088,
},
["致命一擊傷害"] = {
1249411,
1249412,
1249413,
1249414,
1249415,
1249416,
1249569,
1331373,
},
["閃躲機率"] = {
1249417,
1249418,
1249419,
1249420,
1249421,
1249570,
},
["神諭之魚"] = {
1249426,
},
["薩特的豎琴"] = {
1249427,
},
["世界樹之葉"] = {
1249428,
},
["長者的魔寵"] = {
1249429,
},
["巨人的幼苗"] = {
1249431,
1332124,
},
["無拘步伐"] = {
1249434,
1249435,
},
["星辰裂片新星"] = {
1251619,
1251627,
},
["鬼魂花奇想"] = {
1249460,
},
["Create Translocator [DNT]"] = {
1249461,
},
["交易：佐商集團"] = {
1291477,
},
["交易：巴商集團"] = {
1291474,
},
["交易：奧商集團"] = {
1291475,
},
["佐商秘密情報"] = {
1249470,
},
["巴商秘密情報"] = {
1249471,
},
["奧商秘密情報"] = {
1249472,
},
["腐惡飛撲"] = {
1249477,
1249478,
1249479,
1249481,
1249669,
1249781,
1256387,
1286491,
},
["[DNT] Polygon Area Trigger"] = {
1249483,
},
["火焰的回憶"] = {
1249484,
},
["跟隨歐荷納的路徑"] = {
1249499,
},
["{DNT} Teleport to Halls of Awakening"] = {
1249527,
},
["專業工具"] = {
1249528,
1251603,
},
["熾炎襲擊"] = {
1249530,
},
["{DNT} Teleport to Dawntower"] = {
1249533,
},
["{DNT} Teleport to Memorial"] = {
1249535,
},
["[DNT] Waves On"] = {
1249537,
},
["屏障改良"] = {
1249552,
1249553,
1249554,
1249555,
},
["閃避使用次數"] = {
1249556,
1249557,
1249559,
1249571,
},
["集中值"] = {
1249563,
1310124,
},
["{DNT} Teleport to Ship"] = {
1249577,
},
["12.0 Delves - TwilightsBlade02 - V01 - Wall Spears: Ping (Hufton)"] = {
1249581,
},
["[DNT] Spell Ping"] = {
1249589,
1249597,
1249600,
1249767,
1249768,
},
["Relic 07 - \"Sky's Hope\" - Abandon Quest [DNT]"] = {
1249596,
},
["Prey Killed Cleanup [DNT]"] = {
1249605,
},
["艾蘭達湖之觸"] = {
1249610,
},
["Relic 07 - Awe'ohna's Flight Path Completed [DNT]"] = {
1249616,
},
["{DNT} Teleport to Orweyna"] = {
1249624,
},
["登峰造極"] = {
1249625,
},
["{DNT} Teleport to Weaver"] = {
1249628,
},
["{DNT} Teleport to Overlook"] = {
1249636,
},
["法力電池"] = {
1249639,
1257124,
},
["召喚瑟魯爾"] = {
1249647,
},
["瑞西恩澤"] = {
1249651,
},
["尾巴拍擊"] = {
1249657,
},
["與火焰溝通"] = {
1249668,
},
["[DNT] Ping Other Fence Posts"] = {
1249676,
},
["[DNT] Bright trigger"] = {
1249678,
},
["錐形絲網"] = {
1249685,
1288955,
},
["[DNT] Free Animal"] = {
1249687,
},
["可愛的織網者"] = {
1249688,
},
["[DNT] Fire Beam End"] = {
1249692,
},
["{DNT} Teleport to Edicts"] = {
1249693,
},
["12.0 Delves - TwilightsBlade02 - V01 - Summoner: Spawn Spel, Smalll (Hufton)"] = {
1249694,
},
["獲得纖維"] = {
1249703,
},
["[DNT] Test Sound Lightbloom Channel Omni"] = {
1249704,
},
["虛無割裂"] = {
1254093,
1281453,
},
["[DNT] Dead Shredclaw"] = {
1249710,
},
["伊特努斯"] = {
1249715,
},
["[DNT] Test Sound Lightbloom Channel Beam"] = {
1249719,
},
["Relic 07 - Blessing Ceremony Witnessed - Kill Credit with Label to Player Only [DNT]"] = {
1249720,
},
["[DNT] Leash Beam"] = {
1249726,
1249729,
1250099,
1250101,
},
["Relic 07 - Sky's Hope Interact Controller [DNT]"] = {
1249727,
},
["[DNT] Test Sound Lightbloom State Large Stereo"] = {
1249732,
},
["[DNT] Test Sound Lightbloom State Large"] = {
1249733,
},
["晃動"] = {
1249735,
},
["注能羽毛"] = {
1249741,
1267007,
1283587,
},
["等待能量"] = {
1249752,
},
["連環打：翔陽腳"] = {
1249753,
},
["連環打：鶴旋踢"] = {
1249754,
},
["連環打：虎掌"] = {
1249756,
},
["連環打：滅寂腿"] = {
1249757,
},
["連環打：狂拳連打"] = {
1249758,
},
["連環打：風刃斬"] = {
1249759,
},
["Personal Phase - Spawn Boss [DNT]"] = {
1249760,
1281522,
},
["連環打：風、火、大地"] = {
1249762,
},
["連環打：蒼穹踐踏"] = {
1249763,
},
["連環打：碎玉轟雷掌"] = {
1249764,
},
["連環打：迴龍升天破"] = {
1249765,
},
["連環打：馭風打擊"] = {
1249766,
},
["[DNT] Marker: Villager No Interactions"] = {
1249773,
},
["[DNT] Icy Death"] = {
1249776,
},
["{DNT} Play Movie"] = {
1249777,
1249785,
1249913,
1255787,
1255788,
1268906,
1283049,
},
["{DNT} Teleport to Battle"] = {
1249780,
},
["[DNT] Test Sound Lightbloom State Medium"] = {
1249783,
},
["[DNT] Test Sound Lightbloom State Small"] = {
1249788,
},
["連環打：天尊導體"] = {
1249790,
},
["連環打：幽冥掌"] = {
1249791,
},
["12.0 Delves - TwilightsBlade02 - V01 - Spear Trap: Closed (Hufton)"] = {
1249794,
},
["穹頂絲網"] = {
1249795,
1288947,
},
["鋒利鐵絲"] = {
1249802,
},
["{DNT} Teleport to Undermine"] = {
1249807,
},
["[DNT] Summon Own Spirit"] = {
1249808,
},
["完成工作"] = {
1249809,
1249810,
},
["拐杖糖小隊"] = {
1249811,
1330937,
},
["大家一起上"] = {
1249813,
1330988,
},
["塔茲拉入場"] = {
1249814,
1249835,
1249992,
},
["腐蝕濺射"] = {
1249820,
},
["社區送禮者"] = {
1249826,
},
["Elemental Arcane Shader - Visual - KM"] = {
1249827,
1249830,
},
["黑曜螺旋"] = {
1249832,
1249833,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever (Hufton)"] = {
1249848,
},
["12.0 Delves - TwilightsBlade02 - V01 - Wall Spears: Blocking Volume (Hufton)"] = {
1249853,
},
["[DNT] Arcane Charge Pickup"] = {
1249856,
},
["魯坦尼的祝福"] = {
1249895,
},
["蘑菇人的祝福"] = {
1249896,
},
["[DNT] Apply Area Triggers"] = {
1249909,
},
["[DNT] Arcane Deposit Trigger"] = {
1249910,
1255529,
},
["[DNT] Void Deposit Trigger"] = {
1249911,
},
["[DNT] Arcane Dunk Charge"] = {
1249928,
},
["送貨掃帚"] = {
1249929,
},
["[DNT] Arcane Dunk Charge - Ping"] = {
1249935,
},
["[DNT] Void Dunk Charge - Ping"] = {
1249936,
},
["[DNT] Torch Visual"] = {
1249938,
},
["Relic 07 - Spoke with Tarati & Thornhat - Kill Credit with Label to Player Only [DNT]"] = {
1249939,
},
["吸血收割"] = {
1249953,
1249956,
1250821,
1285815,
1285818,
1285821,
1290656,
1302591,
1302596,
},
["收割球體"] = {
1249969,
1302595,
},
["{DNT} Teleport to Taz'avesh"] = {
1249970,
},
["收集秘法炸藥"] = {
1249971,
},
["仲夏節煙火"] = {
1249972,
1250275,
1250300,
1250302,
1250304,
1250306,
1250308,
1252589,
1252591,
1252594,
1252596,
1252598,
1252600,
1252904,
1253968,
1254036,
1254143,
1254145,
1254147,
1254149,
1254151,
1254153,
1254155,
1254157,
1254160,
1254173,
1254177,
1254184,
1257333,
1258113,
1258188,
},
["[DNT] Midsummer Presence"] = {
1249973,
1250276,
1250301,
1250303,
1250305,
1250307,
1250309,
1252590,
1252592,
1252595,
1252597,
1252599,
1252601,
1252905,
1253969,
1254037,
1254144,
1254146,
1254148,
1254150,
1254152,
1254154,
1254156,
1254158,
1254161,
1254174,
1254178,
1254185,
1257336,
1258114,
1258189,
1258227,
1258228,
},
["發放乾糧"] = {
1249974,
},
["[DNT] Area Denial Cosmetic"] = {
1249984,
},
["[DNT] Dunk Charge - Despawn Anomalies"] = {
1249987,
},
["{DNT} Teleport to K'aresh overlook"] = {
1249988,
},
["{DNT} Teleport to Eco-Dome Primus"] = {
1249994,
},
["混搭再造點光環"] = {
1250003,
},
["{DNT} Teleport to Oasis"] = {
1250005,
},
["Difficulty Debugger (DNT)"] = {
1250006,
1250038,
1250039,
},
["龜殼守護"] = {
1250021,
},
["迴旋暴風"] = {
1250024,
},
["{DNT} Teleport to Shadow Point"] = {
1250025,
},
["Drink Wine [DNT]"] = {
1250028,
},
["復活計時器"] = {
1250031,
},
["[DNT] Dummy Ping - Ogre"] = {
1250035,
},
["振奮打擊"] = {
1250036,
},
["醫療包"] = {
1250037,
},
["和諧連擊"] = {
1250041,
},
["回音秘技"] = {
1250042,
},
["Broom Ride [DNT]"] = {
1250057,
},
["捉鬼"] = {
1250058,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [1]"] = {
1250066,
},
["收集鬼魂"] = {
1250072,
},
["[DNT] Remove 1 stack, add to tank"] = {
1250073,
},
["Prey Torment Clone Visuals [DNT]"] = {
1250076,
},
["[DNT] Boss 4 FX Stalker Cosmetics"] = {
1250080,
},
["(DNT) Teleport to Dalaran"] = {
1250082,
},
["[DNT] Skybox Test"] = {
1250097,
},
["吐舌頭"] = {
1250100,
},
["[DNT] Rare FX"] = {
1250107,
},
["[DNT] Decor Tutorial Choice"] = {
1250108,
},
["[DNT] Decor Player Choice"] = {
1250119,
},
["[DNT] Choose Decor Tutorials"] = {
1250122,
},
["[DNT] Choose Skip Tutorials"] = {
1250123,
},
["[DNT] Open Decor Player Choice"] = {
1250125,
},
["最後通牒"] = {
1250126,
},
["[DNT] Missile From Dead Animal"] = {
1250139,
1250140,
1253554,
},
["次要施毒"] = {
1250141,
1250216,
},
["赤紅藥瓶煙霧"] = {
1250162,
1250166,
1250822,
1289679,
1289684,
1289726,
},
["11.2 K'aresh - Devourer Attack - 3 - Boss - Harvester - COSMETIC [DNT]"] = {
1250165,
},
["寒冰射線"] = {
1250168,
1250170,
1250382,
},
["[DNT]Energize Binder"] = {
1250174,
},
["[DNT]Energize Binder start"] = {
1250176,
},
["[DNT]Energize Binder Whole"] = {
1250177,
},
["卸甲敏捷"] = {
1250187,
},
["Wine Tray [DNT]"] = {
1250192,
},
["蟾蜍卵"] = {
1250199,
1250200,
},
["[dnt] 12.0 - Silvermoon - Jet Says A - Sig Roth B"] = {
1250202,
},
["[dnt] 12.0 - Silvermoon - Roth Says B - Sig Jet C"] = {
1250205,
},
["擊殺泡泡"] = {
1250210,
},
["Sit + Hold Wine [DNT]"] = {
1250217,
},
["運輸節點：相位深潛"] = {
1250235,
1255779,
},
["魔化防護符文"] = {
1250244,
1250251,
1250258,
},
["退出相位深潛"] = {
1250247,
1250255,
1257664,
1257665,
},
["虛無異象"] = {
1250259,
1250523,
1251914,
1251916,
1253962,
},
["強韌負荷"] = {
1250270,
},
["[dnt] 12.0 - Silvermoon - Jet Says C - Sig Roth D"] = {
1250283,
},
["[dnt] 12.0 - Silvermoon - Roth Says D - Sig Jet E"] = {
1250284,
},
["Coffee Tray [DNT]"] = {
1250292,
},
["Hold Coffee [DNT]"] = {
1250294,
},
["魅影花"] = {
1250314,
},
["冰霜調節"] = {
1250315,
},
["茂盛魅影花"] = {
1250317,
},
["下毒衝動"] = {
1250318,
1250319,
},
["弒君獎勵"] = {
1250325,
1250331,
},
["荒棄礦床"] = {
1250351,
},
["豐沃的荒棄礦床"] = {
1250356,
},
["撕爛"] = {
1250358,
},
["精明打擊"] = {
1250359,
},
["元素節奏"] = {
1250364,
},
["鬼靈幻象"] = {
1250378,
1250385,
},
["Ranged Sheath [DNT]"] = {
1250397,
1252713,
},
["Generic - Freeze Animation (Combat Wound)"] = {
1250398,
},
["刺客現身"] = {
1250399,
},
["Hold Sword [DNT]"] = {
1250400,
1254383,
},
["Light [DNT]"] = {
1250401,
},
["Show Off Fire [DNT]"] = {
1250407,
},
["Show Off Arcane [DNT]"] = {
1250408,
},
["[DNT] A"] = {
1250413,
},
["[DNT] B"] = {
1250414,
},
["[DNT] 12.1.7 GM3 - System - Scribe"] = {
1250429,
1250430,
1250431,
},
["11.2探究 - 以太族01 - V03 - 能量流通管：生成法術（Hufton）"] = {
1250435,
},
["[DNT] Tutorial Guardian Accepted"] = {
1250436,
},
["[DNT] Trigger Convo for Steward Farewell"] = {
1250437,
},
["[DNT] Random Aura Picker"] = {
1250463,
},
["相位坐騎"] = {
1250469,
},
["[DNT] Tocho Guardian"] = {
1250470,
},
["[DNT] Tocho Guardian Aura"] = {
1250471,
},
["[DNT] Lyssabel Guardian"] = {
1250472,
},
["[DNT] Lyssabel Guardian Aura"] = {
1250473,
},
["[DNT] Steward Met"] = {
1250475,
},
["[DNT]Removing Disqualified Auras Cheat"] = {
1250479,
},
["相移深潛坐騎"] = {
1250484,
},
["高價值野獸"] = {
1250486,
1277733,
},
["尋找高價值野獸"] = {
1250491,
},
["折磨低語"] = {
1250492,
},
["[DNT] House Denied from Lyssabel - 01"] = {
1250498,
},
["[DNT] House Denied from Lyssabel - 02"] = {
1250500,
},
["[DNT] House Denied from Lyssabel - 03"] = {
1250501,
},
["豢養的相位漫遊者"] = {
1250517,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 02 - Guardian"] = {
1250522,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 01 - Guardian"] = {
1250525,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 02 - Guardian"] = {
1250526,
},
["拉奇的彎鉤"] = {
1250561,
1254328,
1255298,
},
["寇魯克的戰旗"] = {
1255816,
},
["薩索克斯的最後怒吼"] = {
1254180,
},
["納羅拉克的暴怒"] = {
1258222,
},
["核心裂口"] = {
1250568,
1257692,
},
["戴上頭盔"] = {
1250569,
},
["吞噬荒野之種"] = {
1259352,
},
["準備報復"] = {
1250586,
},
["永凍庫藏"] = {
1260321,
},
["[DNT] Console FX"] = {
1250605,
1250606,
},
["正在轉移能量…"] = {
1250607,
1250609,
1250610,
1260303,
},
["Throw Gold Fabric [DNT]"] = {
1250608,
},
["控制臺能量"] = {
1250611,
},
["Throw Purple Fabric [DNT]"] = {
1250612,
},
["異象之力"] = {
1250614,
},
["[DNT] Repair spot triggers"] = {
1250629,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 02 - Close"] = {
1250631,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 01 - Close"] = {
1250632,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 02 - Close"] = {
1250633,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 01 - Close"] = {
1250634,
},
["相位深潛坐騎"] = {
1250635,
},
["[DNT] Show Energy"] = {
1250642,
1250644,
},
["[DNT] Endeavor Task Personal Highlight"] = {
1250651,
},
["[DNT]Disable Periodic Affix"] = {
1250652,
},
["[DNT] Remove Endeavor Task Personal Highlight"] = {
1250653,
},
["群聚之飢"] = {
1250654,
},
["[DNT] Spawn N 1 Loop"] = {
1250656,
},
["[DNT] Channel Up Arcane Energy - Both Hands - No Anim"] = {
1250657,
},
["[DNT] Cosmetic Personal Responsibility Target and Target Rim"] = {
1250659,
1252227,
},
["[DNT] Spawn N2 Loop"] = {
1250660,
},
["[DNT] Spawn N 3 Loop"] = {
1250661,
},
["[DNT] N loop 1 pre"] = {
1250664,
},
["[DNT] Arcane Shield"] = {
1250667,
1297689,
},
["[DNT] N loop 2 pre"] = {
1250669,
},
["[DNT] N loop 3 pre"] = {
1250670,
},
["秘法矩陣過濾器"] = {
1250671,
},
["[DNT] Channel Up Arcane Energy - Left Hand - No Anim"] = {
1250673,
},
["[DNT] Channel Up Arcane Energy - Right Hand - No Anim"] = {
1250674,
},
["收集者的賞金"] = {
1250683,
},
["貪婪使者"] = {
1250685,
},
["伊特努斯的野心"] = {
1250687,
1250688,
},
["[DNT] Housing - Tutorials - TEMP Choice Unblocker"] = {
1250690,
},
["[dnt] Void Visions Projection"] = {
1250697,
},
["[DNT] Housing - Tutorials - 02 - Tidying Started"] = {
1250698,
},
["[DNT] Housing - Tutorials - 02 - Tidying Midpoint"] = {
1250699,
},
["[DNT] Housing - Tutorials - 02 - Tidying Complete"] = {
1250700,
},
["[DNT] Housing - Tutorials - 03 - Decorating Started"] = {
1250703,
},
["[DNT] Housing - Tutorials - 03 - Decorating Midpoint"] = {
1250704,
},
["[DNT] Housing - Tutorials - 03 - Decorating Complete"] = {
1250705,
},
["秘法儀式"] = {
1250706,
1279710,
},
["死靈匯聚"] = {
1250708,
1250713,
1251139,
1251144,
1251611,
1256324,
1277556,
},
["瑪莉琳女士的儲備秘能酒"] = {
1250711,
1257810,
},
["癒療柵欄"] = {
1250714,
},
["Kill Credit: Hieron Approached (DNT)"] = {
1250716,
},
["暫時…被控制"] = {
1250720,
},
["[DNT] Summon Hunter"] = {
1250730,
},
["熄滅燈籠"] = {
1250734,
},
["精神苦痛"] = {
1250735,
1250737,
},
["點亮燈籠"] = {
1250736,
},
["FX - Helpers - Dawnwell - 01 - Pool - Aura - EZ"] = {
1250743,
},
["召喚暴風之羽，重置（自我）"] = {
1250749,
1290953,
},
["鎮痛靈丹"] = {
1250763,
1250823,
},
["Rare 08 - Solo - Blooming Lattice - Fish, Deep Sea - Speed Increase +Custom Spell 01 Animation [DNT]"] = {
1250771,
},
["Gamescom 2025 [DNT]"] = {
1250774,
},
["粉碎暮光"] = {
1253024,
1268992,
1271739,
},
["[DNT] Cosmetic - Chamber of the Guardian - Despawn Enemy"] = {
1250804,
},
["虛假自主"] = {
1250806,
},
["嗜魂毒液"] = {
1250826,
1251862,
},
["[DNT] Cosmetic - Chamber of the Guardian - Despawn Enemy - Caster"] = {
1250809,
},
["顯露力量"] = {
1250817,
},
["決心之力"] = {
1250820,
},
["戴西蒙斯現身"] = {
1250827,
},
["虛無暴露"] = {
1250832,
1273001,
},
["蟾蜍投擲"] = {
1250829,
1250831,
},
["[DNT] Cosmetic - Obliterum Forge - Despawn Enemy"] = {
1250830,
},
["黑暗啟蒙"] = {
1250835,
},
["Throw Sequins[DNT]"] = {
1250841,
},
["Throw Shears [DNT]"] = {
1250852,
},
["卡斯拉納提爾之痕"] = {
1250892,
1251118,
1279081,
1279084,
1322550,
},
["傳單投擲"] = {
1250895,
},
["伊瑟拉的回憶"] = {
1250906,
1250913,
},
["時光扭曲的蟲舌魔精華"] = {
1250908,
},
["[PH] Void Ritual"] = {
1250909,
},
["時光扭曲的蟲舌魔"] = {
1250915,
},
["森林結界"] = {
1250923,
},
["揮舞網子"] = {
1250929,
},
["[DNT] Time Poof"] = {
1250930,
},
["12.0 - DawnWell - FX - Chicken - Aura - City Glow - EZ"] = {
1250933,
},
["[DNT] Remix - Legion - Intro - Q03 - Beckon - Talk to Momentus"] = {
1250960,
},
["Guardian: Valeera (DNT)"] = {
1250962,
},
["青銅狂亂"] = {
1250963,
},
["瓦麗拉"] = {
1250964,
},
["[DNT] Mote of Bronze"] = {
1250965,
},
["[DNT] Player Got Orb"] = {
1250970,
},
["戰爭鐐銬"] = {
1250983,
},
["連環打：疾風踢"] = {
1250987,
},
["滅魂者"] = {
1250992,
1251023,
1251024,
1253767,
},
["Phase Aura [DNT]"] = {
1250995,
},
["銀月城戰術桌"] = {
1251016,
},
["壓爛"] = {
1251019,
},
["心靈穿刺"] = {
1251029,
},
["痛苦祈願"] = {
1251030,
},
["[DNT] Drain Chosen"] = {
1251036,
},
["[DNT] Ping Potadpoles"] = {
1251037,
},
["[DNT] Drain Beam"] = {
1251038,
},
["12.0 - Darkwell - FX - Chicken - Pool - Aura - EZ"] = {
1251044,
},
["復仇者的審判"] = {
1251408,
},
["你的第一個錯誤"] = {
1251050,
1251051,
1251119,
},
["[DNT] Void Barricade Visual"] = {
1251052,
1254426,
},
["[DNT] Void Focus Cosmetic"] = {
1251057,
},
["[DNT] Val'Sharah Nightmare Fog"] = {
1251060,
},
["雙生戒律"] = {
1251077,
},
["Mod染血之刃"] = {
1251079,
},
["貨幣"] = {
1251089,
},
["[DNT] Witness"] = {
1251094,
},
["Lynx Visual [DNT]"] = {
1251095,
},
["山貓罩氅"] = {
1251096,
},
["暗中攻擊"] = {
1251101,
1251102,
1251121,
},
["血墓劇毒"] = {
1251111,
1251113,
1251120,
1251997,
},
["[DNT] Ping Brightwing"] = {
1251124,
},
["劇毒和純淨"] = {
1251132,
},
["專家級採礦"] = {
1251134,
1251135,
1251136,
1251137,
},
["[DNT] Antenorian Portal Cosmetic"] = {
1251142,
},
["賜予榮耀"] = {
1251143,
},
["專家級採集"] = {
1251147,
1251148,
1251150,
1251151,
},
["專家級分解"] = {
1251152,
1257759,
},
["[DNT] Artisan Node"] = {
1251153,
1251154,
1251155,
},
["專家級剝皮"] = {
1251156,
1251157,
1251158,
1251159,
1257758,
},
["[DNT] Event Bonus - Random Reward"] = {
1251171,
},
["地脈陣列"] = {
1251183,
1251558,
1251579,
1251804,
1251832,
1255817,
1265841,
},
["豐足之雨"] = {
1251194,
1251195,
1251197,
1251254,
1251256,
1270312,
1270327,
1270328,
1270329,
1270335,
1270336,
1270342,
},
["[DNT] Ribbons"] = {
1251196,
},
["自虛無現身"] = {
1251199,
},
["強奪魅影"] = {
1251201,
1251204,
},
["[DNT] Dummy Ping - Summoner"] = {
1251210,
},
["[DNT] Dummy Ping - Wranglers"] = {
1251212,
},
["[DNT] Stay A while - AAL Begin"] = {
1251239,
},
["[DNT] Torentia Flight Transform"] = {
1251241,
1251242,
},
["解鎖豐足寶箱"] = {
1251258,
},
["攻勢1對話"] = {
1251261,
},
["攻勢2對話"] = {
1251262,
},
["攻勢3對話"] = {
1251263,
},
["[DNT] Kill Credit Prep Defense"] = {
1251280,
1276150,
},
["[DNT] Explode + Dissolve"] = {
1251301,
},
["準備好吸取"] = {
1251303,
},
["事件準備開始對話"] = {
1251304,
},
["[DNT] Abundance Tutorial - Q02 - Abandon Spell"] = {
1251308,
1251722,
},
["[DNT] RESET - Auras"] = {
1251310,
},
["主角光環"] = {
1251328,
1332067,
1332068,
},
["[dnt] tracking buff for Heals on Hand"] = {
1251330,
},
["精盡繃帶"] = {
1251336,
},
["黑暗之井光束"] = {
1251337,
},
["光榮豐足"] = {
1251339,
},
["[DNT] Kill Cred: Stage 1"] = {
1251349,
},
["飛靈女王的枕頭"] = {
1251352,
},
["無盡痛苦"] = {
1251359,
},
["隨手治療"] = {
1251363,
},
["速度超群"] = {
1251371,
},
["腎上腺滿溢"] = {
1251373,
},
["持續興奮劑"] = {
1251377,
1332066,
},
["空間異象"] = {
1251379,
},
["符文配對"] = {
1251382,
},
["Chowdown Seats Empty [DNT]"] = {
1251383,
},
["重力異象"] = {
1251384,
1272378,
},
["太陽之井光束"] = {
1251387,
},
["守護矩陣"] = {
1251388,
1251389,
1294321,
},
["風暴天墜"] = {
1251391,
1264788,
},
["[DNT] Mechagon Haze"] = {
1251401,
},
["校準防禦機制"] = {
1251410,
},
["啟動防禦位置"] = {
1251411,
},
["<DNT> Bear Mount"] = {
1251421,
},
["放置武器"] = {
1251423,
1295929,
},
["拿取武器"] = {
1251424,
1295930,
},
["<DNT> Instakill"] = {
1251430,
},
["燃燒之花"] = {
1251432,
},
["光照保護"] = {
1251435,
},
["麻木藥劑"] = {
1251441,
1332065,
},
["血腥催化器"] = {
1251465,
1332061,
},
["痛苦即弱點"] = {
1251466,
1332062,
},
["巫術天賦"] = {
1251467,
1332059,
1332060,
},
["Vehicle Invis [DNT]"] = {
1251480,
},
["狂戰士潰擊"] = {
1251481,
1251502,
},
["Carrying Body - Blood Elf [DNT]"] = {
1251482,
},
["[DNT] Abundance - Collection Bar"] = {
1251494,
},
["緊急甬道之門"] = {
1251499,
1251909,
1254408,
1254409,
},
["Magic Hands [DNT]"] = {
1251501,
},
["瑟盧奈的風瑪利昂核心"] = {
1251503,
},
["[DNT] Tender Ping"] = {
1251505,
},
["[DNT] Spotlight Cosmetic"] = {
1251529,
1251561,
1251668,
1251702,
1253973,
1273000,
},
["邪惡撕咬"] = {
1251537,
},
["召喚以太電擊塔"] = {
1251540,
},
["勇者的回音"] = {
1251542,
},
["[DNT] Tutorial Q02 - Area Trigger"] = {
1251546,
1251548,
},
["[DNT] Dundun Spawn Jump"] = {
1251547,
},
["瓦麗拉‧桑古納爾"] = {
1251557,
},
["[DNT] Dundun's Abundance"] = {
1251560,
1251580,
},
["召喚黑眼"] = {
1251564,
},
["敦敦的豐足"] = {
1251566,
},
["狂戰士之握"] = {
1251571,
1251573,
1251578,
},
["[DNT] Voidwalker Tank Energy Controller"] = {
1251577,
},
["[DNT] Tutorial - RESET POINTS"] = {
1251581,
1251582,
},
["無盡行軍"] = {
1253793,
},
["[DNT] Abundance Tutorial - Q02 - Quest Complete"] = {
1251587,
},
["[UNUSE]旋風斬"] = {
1251589,
},
["與莫菈塔莉的恆龍集會"] = {
1251596,
1251602,
},
["[DNT] Random Conversation - Enter"] = {
1251607,
},
["[DNT] Random Conversation - Midway"] = {
1251608,
},
["[DNT] Random Conversation - Exit"] = {
1251609,
},
["[DNT] Abundant Tether"] = {
1251625,
1251710,
1251711,
1251712,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Breakable [DNT]"] = {
1251628,
},
["Ping Wyrm [DNT]"] = {
1251646,
},
["午夜水晶"] = {
1251652,
},
["束縛回音"] = {
1251659,
1251676,
},
["[DNT] Task Highlight Visibility"] = {
1251660,
1282572,
},
["[dnt] Prey Feature - Linear Quest - Q05 - Cleanup Buffs"] = {
1251661,
},
["Relic 05 - Spoke with Commanders - [DNT]"] = {
1251663,
},
["[DNT] Abundance Instructions"] = {
1251664,
},
["[DNT] Bonus Event - Active Aura"] = {
1251677,
},
["[dnt] Hold Crystal"] = {
1251681,
},
["[DNT] - Fire"] = {
1251687,
},
["[DNT] Boss 4 Ready Cosmetics"] = {
1251695,
},
["召喚疾病"] = {
1251709,
},
["瓶裝怒氣"] = {
1251715,
1332058,
},
["協同出擊"] = {
1251717,
1251779,
},
["以二敵百"] = {
1251718,
},
["[DNT] Fix Fence"] = {
1251719,
},
["[dnt] Hand Crystal"] = {
1251720,
},
["馬鈴薯猛撲"] = {
1251761,
},
["充能逆流"] = {
1251767,
1251785,
},
["最終追擊"] = {
1251773,
1251775,
1251797,
1256336,
1261361,
},
["一堆青銅幣"] = {
1251776,
},
["展示水晶"] = {
1251786,
},
["鬼靈崩散"] = {
1251787,
},
["[dnt] Astalor Absorbs Blood Crystal"] = {
1251796,
},
["吞噬大地"] = {
1251799,
},
["[DNT] Create Purple Hawkstrider"] = {
1251816,
},
["聖光夥伴軍旗"] = {
1262496,
},
["遠古飢渴之心"] = {
1262753,
},
["[DNT] Create Amber Treeflitter"] = {
1251851,
},
["[DNT] Create Blue Mana Wyrm"] = {
1251852,
},
["[DNT] Create Purple Mana Wyrm"] = {
1251854,
},
["[DNT] Create Holy Red Mana Wyrm"] = {
1251856,
},
["[DNT] Create Green Dragonhawk"] = {
1251858,
},
["[DNT] Create Black Snaplizard"] = {
1251860,
},
["[DNT] Create Pangolil"] = {
1251861,
},
["[DNT] Create Striped Light Ferret"] = {
1251865,
},
["[DNT] Create Dark Swamp Frog"] = {
1251866,
},
["[DNT] Create Brown Amani Eagle"] = {
1251867,
},
["[DNT] Create Tan Potadpole"] = {
1251868,
},
["[DNT] Create Blue Baby Sporebat"] = {
1251869,
},
["[DNT] Create Tan Grovecrawler"] = {
1251870,
},
["[DNT] Create Caterpillar Pet"] = {
1251872,
},
["[DNT] Create Green Swamp Leech"] = {
1251873,
},
["[DNT] Create Void Mana Wyrm"] = {
1251874,
},
["[DNT] Create Blue Tick"] = {
1251875,
},
["遠古守護者之賜"] = {
1251876,
1251877,
},
["[DNT] Ping Blight Bunny"] = {
1251910,
},
["[DNT] No Chronostabilizing"] = {
1251911,
},
["[DNT] Stabilizer Beam"] = {
1251913,
},
["暮色之駭"] = {
1251917,
},
["深根海藻"] = {
1251939,
},
["颶風之斧"] = {
1251953,
1251982,
},
["消散殆盡"] = {
1251980,
},
["[DNT] Grapple Point"] = {
1251985,
},
["[DNT] Valeera Bark - Charge"] = {
1251988,
},
["檢查向日葵…"] = {
1251999,
},
["[DNT] Dummy Sound Aura"] = {
1252001,
},
["低語椅子"] = {
1252019,
1252021,
1264957,
},
["[DNT] Void Breach"] = {
1252025,
1277019,
},
["[DNT] Cosmetic - Aln Dust Sparkles"] = {
1252028,
},
["被糾纏？"] = {
1252029,
1266270,
},
["[DNT] Potatoad Jump Charge"] = {
1252033,
1252581,
},
["Generic - SpellVisual: EmoteWork w/ Pickaxe, Inherit Alpha, Diffusion, and Materials (Hufton)"] = {
1252045,
},
["[DNT] Test Level Up Houses"] = {
1252051,
},
["Generic: Hammering w/ Hammer, Inherit Alpha (Hufton)"] = {
1252063,
},
["爆炸尖嘯"] = {
1252067,
1277773,
1277774,
},
["黑暗召引"] = {
1252076,
},
["滾開！"] = {
1252081,
},
["因豐足而發光"] = {
1252080,
},
["[DNT] Material Node - Health Aura"] = {
1252082,
1252084,
1252118,
1252133,
1252139,
1252140,
1258190,
1273008,
},
["解開迴路"] = {
1252086,
},
["猛烈雷擊"] = {
1252096,
},
["切斷藤蔓"] = {
1252109,
},
["吞噬烙印"] = {
1252115,
},
["[DNT] Exit Taxi"] = {
1252120,
1252123,
},
["幽坑城電工的練習板"] = {
1252121,
},
["隱密之穴"] = {
1252124,
},
["重新束縛"] = {
1252125,
},
["鳳凰飛升"] = {
1252136,
1252143,
1252144,
},
["Find Crystals Ping (DNT)"] = {
1252142,
},
["水晶狩獵"] = {
1252145,
},
["[DNT] Throw Head"] = {
1252146,
1258977,
},
["[DNT] Waygate Make Active"] = {
1252161,
},
["[DNT] Patram's Elite Guard"] = {
1252181,
},
["召喚風瑪利昂維護"] = {
1252184,
},
["拖把"] = {
1252187,
},
["[DNT]Generic Full Energy (120 sec)"] = {
1252201,
},
["艾澤拉斯祝福恩澤"] = {
1252202,
},
["召喚奇異點共謀者"] = {
1252203,
},
["汲取之幕"] = {
1252204,
1252211,
1252213,
1252218,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 01: Interact, Tripped (Hufton)"] = {
1252209,
},
["被苦痛吞沒"] = {
1252210,
1254860,
1274306,
},
["12.0 Delves - TwilghtsBlade02 - V01 - Lever: Spawn Spell (Hufton)"] = {
1252212,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [5]"] = {
1252225,
},
["Entrance [DNT]"] = {
1252379,
1293663,
},
["制伏打擊"] = {
1252390,
},
["凱瑞西之靈"] = {
1252394,
},
["空無壁壘衝擊"] = {
1252414,
1252417,
1252425,
},
["連枷風暴"] = {
1252450,
1252621,
1252622,
1282677,
1282678,
1282679,
},
["紡織者（載具）"] = {
1252452,
},
["Teleport - Stormwind [DNT]"] = {
1252453,
},
["Teleport - Orgrimmar [DNT]"] = {
1252454,
},
["[DNT] Intro - Class - Choose Witch"] = {
1252462,
},
["[DNT] Intro - Class - Choose Monster Hunter"] = {
1252471,
},
["[DNT] Intro - Class - Choose Inquisitor"] = {
1252474,
},
["Spawn Treasure [DNT]"] = {
1252475,
1252476,
1277269,
1286087,
},
["從蛛網救出"] = {
1252478,
},
["攀爬藤蔓"] = {
1252479,
},
["[DNT] Interact Visual"] = {
1252480,
},
["[DNT] Oil Spill Clean Ping"] = {
1252483,
},
["[DNT] Summon Oil Spill p2"] = {
1252484,
},
["[DNT] Summon Oil Spill p1"] = {
1252485,
},
["急速狩獵"] = {
1252486,
},
["專注狩獵"] = {
1252487,
},
["精湛狩獵"] = {
1252488,
},
["靈活狩獵"] = {
1252489,
},
["清潔漏油"] = {
1252490,
},
["[DNT] Clean Oil Spill Override"] = {
1252491,
},
["[DNT] Apply Oil Clean Override Area"] = {
1252492,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 02: Interact, Tripped (Hufton)"] = {
1252510,
},
["[DNT] Altar - Auto-Collect Missile"] = {
1252513,
1252520,
1252521,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 03: Interact, Tripped (Hufton)"] = {
1252518,
},
["Memory [DNT]"] = {
1252519,
1255961,
},
["軌道爆發"] = {
1252701,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 04: Interact, Tripped (Hufton)"] = {
1252523,
},
["水豚的祝福"] = {
1252524,
},
["Cosmetic Orb"] = {
1252528,
},
["收集食材"] = {
1252529,
},
["[DNT] Dak Departs"] = {
1252530,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 05: Interact, Tripped (Hufton)"] = {
1252531,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 06: Interact, Tripped (Hufton)"] = {
1252533,
},
["(DNT) Cosmetic - Sleep Zzz - Primal Dog"] = {
1252534,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 07: Interact, Tripped (Hufton)"] = {
1252538,
},
["世界之魂"] = {
1252540,
},
["遊離"] = {
1252541,
},
["屠宰！"] = {
1252542,
},
["[dnt] Silvermoon gardener loop - Shovel"] = {
1252547,
},
["拔胡蘿蔔"] = {
1252550,
},
["[DNT] Bomb Spore VFX"] = {
1252551,
1252553,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area"] = {
1252552,
},
["[dnt] Silvermoon gardener loop - spade dig"] = {
1252556,
},
["12.0 Z1 - Silvermoon Spawning - Cosmetic - Fire Beam Channel (RRN)"] = {
1252557,
},
["[dnt] Cosmetic - Read Book"] = {
1252561,
},
["撕裂猛撲"] = {
1252564,
1252567,
},
["捲起線軸"] = {
1252574,
},
["Spent Wyrm Name Override [DNT]"] = {
1252579,
},
["[dnt] Silvermoon artist loop - painting actively"] = {
1252582,
1298365,
},
["精挑細選"] = {
1252603,
1252619,
1252620,
},
["退出夢境"] = {
1252615,
1252682,
1252689,
1252692,
},
["Sit (ground) + Hold Wine [DNT]"] = {
1252623,
},
["誘惑該實體…"] = {
1252626,
},
["伏擊命令！"] = {
1252629,
1252643,
1252644,
},
["瓦弗利之冠"] = {
1252632,
},
["[DNT] Creature Blocker"] = {
1252636,
},
["克服"] = {
1252645,
1252695,
},
["Lure Visual [DNT]"] = {
1252654,
1285808,
},
["[DNT] Death Sequence"] = {
1252657,
},
["[DNT] Treasure Hunting Beacon"] = {
1252658,
},
["[DNT] I am prepared to die"] = {
1252659,
},
["碾碎靈魂"] = {
1252672,
1252675,
1252676,
1252683,
1252729,
1254347,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 08: Interact, Tripped (Hufton)"] = {
1252674,
},
["[DNT] Boss Whirlwind Knockback"] = {
1252677,
},
["Treasure - Unique, Simple 02 - The Cradle - Flavor - Throw Water 01 [DNT]"] = {
1252678,
},
["Treasure - Unique, Simple 02 - The Cradle - Flavor - Throw Water 02 [DNT]"] = {
1252680,
},
["12.0 Delves - TwilightsBlade02 - V01 - Summoner: Spawn Spell, Big (Hufton)"] = {
1252681,
},
["投身戰場"] = {
1252694,
1252697,
},
["強風奔騰"] = {
1252733,
1258216,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 09: Interact, Tripped (Hufton)"] = {
1252693,
},
["空無先鋒"] = {
1252703,
},
["非法星宙發射器"] = {
1252711,
1252744,
1252747,
},
["[DNT] Z Axis Check"] = {
1252707,
},
["[DNT] Scale - 600%"] = {
1252712,
},
["[DNT] Void Assaults - System - Minor Scenario Eligible"] = {
1252717,
},
["[DNT] Scale 500%"] = {
1252718,
1253753,
},
["菌絲同調"] = {
1252719,
},
["[DNT] Mod Speed -80%"] = {
1252720,
},
["12.0.5 Event - Prop Hunt - Player Aura - Player"] = {
1252721,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 01: Interact, Untripped (Hufton)"] = {
1252732,
},
["貓鼬之道"] = {
1252742,
},
["恆龍知識"] = {
1252745,
},
["[DNT] Fishing (Brain channel version)"] = {
1252746,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 02: Interact, Untripped (Hufton)"] = {
1252748,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 03: Interact, Untripped (Hufton)"] = {
1252749,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 04: Interact, Untripped (Hufton)"] = {
1252750,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 05: Interact, Untripped (Hufton)"] = {
1252751,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 06: Interact, Untripped (Hufton)"] = {
1252752,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 07: Interact, Untripped (Hufton)"] = {
1252753,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 08: Interact, Untripped (Hufton)"] = {
1252754,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 09: Interact, Untripped (Hufton)"] = {
1252755,
},
["軌道割裂"] = {
1252757,
},
["光縛通行證"] = {
1252762,
1252767,
},
["[DNT] Force Reaction - Make Captured Creatures Appear Hostile"] = {
1252768,
},
["Prop Hunt - Player Aura - Player - Hiding"] = {
1252773,
},
["12.0.5 Event - Prop Hunt - Player Aura - Player - Seeking"] = {
1252774,
},
["Learn Argent Pets [DNT]"] = {
1252775,
},
["[DNT]Energy Visual Override"] = {
1252781,
1263309,
},
["[DNT]Energize Aura"] = {
1252783,
1252869,
1253524,
1253546,
},
["[DNT] Food Looted"] = {
1252784,
1252785,
},
["帶她回家"] = {
1252789,
},
["12.0.5 Event - Prop Hunt - Player - Port out of play area"] = {
1252795,
},
["輓歌"] = {
1252796,
},
["獵物掉落"] = {
1252809,
},
["[DNT] Pathing Aura"] = {
1252812,
},
["阿奇爾森的凱歌"] = {
1252818,
},
["爆發恩惠包裹"] = {
1252858,
},
["衰弱報復"] = {
1252824,
},
["阻止敦敦"] = {
1252827,
},
["Dust Cloud (DNT)"] = {
1252830,
},
["納羅拉克的戰吼"] = {
1252832,
1257183,
},
["[DNT] Ghost VFX"] = {
1252833,
},
["Cosmetic - Void Beam [DNT]"] = {
1252837,
1253102,
1265050,
1266272,
},
["[DNT] Green Spirit VFX"] = {
1252842,
},
["12.0.5 Event - Prop Hunt - Label Bunny - New Round"] = {
1252845,
},
["斬魂怒吼"] = {
1252849,
1253788,
1253804,
1253809,
1253820,
1253822,
1253839,
1254266,
1254281,
},
["撕裂的靈魂"] = {
1252857,
1259708,
},
["Arcane Leatherworking (DNT)"] = {
1252859,
},
["[DNT] Energy Visual Override"] = {
1252867,
1253526,
1253545,
},
["[PH] Attacker Aura - Tree A"] = {
1252872,
},
["療癒之雨"] = {
1252874,
},
["雙倍受益"] = {
1252882,
},
["吞噬廢物"] = {
1252883,
1252884,
1259359,
1259360,
1259361,
1271684,
},
["[DNT] Death Prevention Aura"] = {
1254591,
},
["森林之根"] = {
1252891,
},
["[DNT] Treasure Hunt Placement"] = {
1252892,
},
["[DNT] Remaining Creature Highlight"] = {
1252900,
},
["[DNT] Check if Treasure Spawned"] = {
1252901,
},
["Farstrider Weaponsmaster name override [DNT]"] = {
1252906,
},
["[dnt] Carrying Crate 12BE_BloodElf_Storage_Crate01"] = {
1252913,
},
["渴望的虛無行者"] = {
1252918,
1252919,
1252930,
},
["Treasure - Unique, Simple 05 - Harandar - Flavor - Rescue Baby Potadpole 02 [DNT]"] = {
1252921,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase"] = {
1252922,
},
["標籤 - 尋找階段"] = {
1252923,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Game Over"] = {
1252924,
},
["豐足滿溢"] = {
1252925,
},
["槍彈震擊"] = {
1252931,
},
["闖入現實"] = {
1252933,
1254836,
},
["散射鳥食"] = {
1252934,
},
["地圖邊界內"] = {
1252935,
},
["[DNT]  Treasure Hunt Refresh"] = {
1252937,
},
["Treasure - Unique, Simple 05 - Harandar - Flavor - Ongoing Love from Spawned Rescued Baby Potadpole"] = {
1252938,
},
["銀林避難所傳送門"] = {
1252940,
},
["吸收球體"] = {
1252944,
},
["位置檢查器"] = {
1252946,
},
["Hold Gem [DNT]"] = {
1252948,
},
["[DNT] Void Sphere Cosmetic"] = {
1252949,
},
["困住陸行鷹幼雛"] = {
1253011,
1253012,
},
["[dnt] Carrying Hay Stack Bale 11EA_Earthen_Storage_HayStack01"] = {
1253013,
},
["深淵釣手 - 載具"] = {
1253017,
1253021,
},
["[DNT] Cancel Maintain"] = {
1253018,
},
["[DNT] Diver Suit - Visual"] = {
1253019,
1253020,
},
["灌木林三人組"] = {
1253028,
},
["[dnt] Grooming Livestock"] = {
1253034,
},
["控制烈怒"] = {
1253035,
},
["努藍"] = {
1253038,
1253039,
},
["鱗片"] = {
1253046,
},
["聖光速度"] = {
1253055,
},
["Summon Add 01"] = {
1253058,
1253061,
1253063,
},
["聖光精通"] = {
1253059,
},
["聖光精準"] = {
1253062,
1285656,
},
["分裂之擊"] = {
1253074,
1253161,
1253166,
1256931,
},
["暗影方陣"] = {
1253076,
1264237,
1264322,
1264326,
1264754,
1265586,
},
["[DNT] Impact Visual"] = {
1305220,
1326582,
},
["[DNT] Ready Unarmed Animation"] = {
1253081,
},
["Add Ingredient 1 (DNT)"] = {
1253085,
},
["Add Ingredient 2 (DNT)"] = {
1253086,
},
["威壓氣場"] = {
1253098,
},
["Add Ingredient 3 (DNT)"] = {
1253088,
},
["浪潮洶湧"] = {
1253090,
},
["Add Ingrediant 4 (DNT)"] = {
1253091,
},
["水流掌控"] = {
1253093,
},
["迅流"] = {
1253099,
},
["曙光屏障"] = {
1253770,
},
["Hold Bottle [DNT]"] = {
1253105,
},
["Hold Clipboard [DNT]"] = {
1253107,
},
["Dead Drunk [DNT]"] = {
1253109,
},
["枯萎樹液迅猛龍之爪"] = {
1255226,
},
["失落的哈謝塑像"] = {
1282913,
},
["密封的混沌之甕"] = {
1259442,
1259443,
},
["聖光之賜"] = {
1259228,
1259741,
},
["Farstrider Bowmaster name override [DNT]"] = {
1253134,
},
["Trigger Remove Ingredient 1 Aura (DNT)"] = {
1253135,
},
["魚叉繩索 - 引導"] = {
1253139,
1260097,
1293632,
1293634,
},
["[DNT] Health Aura - Set to 5"] = {
1253141,
},
["[dnt] Cosmetic - Shoot Bow - Missile, Impact, At Inanimate Solid"] = {
1253142,
},
["[DNT] Health Aura - Set to 99"] = {
1253143,
},
["河豚水泡"] = {
1253145,
1288888,
1288890,
},
["[DNT] Pufferfish - Mod Scale"] = {
1253146,
},
["[DNT] Health Aura - Set to 3"] = {
1253147,
},
["12.0 Delves - TwilightsBlade02 - V02 - Cage: Teleport (Hufton)"] = {
1253150,
},
["[DNT] Health Aura - Set to 10"] = {
1253153,
},
["[DNT] Shark Attack - Provoke"] = {
1253154,
},
["Nether Visual [DNT]"] = {
1253156,
1253157,
},
["[DNT] Shark Attack - Vehicle Ride"] = {
1253158,
1278263,
1278264,
},
["[DNT] Shark Attack - Vehicle Cover"] = {
1253159,
},
["[DNT] Shark Attack - Danger Radius"] = {
1253160,
},
["Trigger Ingredient 1 Visual (DNT)"] = {
1253163,
},
["[dnt] Cosmetic - Generic - Attack1H - Inanimate Object - Targets String ID"] = {
1253164,
},
["Hold Scroll [DNT]"] = {
1253178,
},
["Summon Add 02"] = {
1253179,
1253180,
1253181,
},
["[DNT] Do Nothing"] = {
1253184,
},
["[DNT] Sporbit Despawn - Cosmetic"] = {
1253215,
},
["太陽之花的火花"] = {
1253226,
},
["魔法中和飛彈"] = {
1253227,
1253228,
1253229,
},
["[DNT] Door VFX"] = {
1253235,
},
["飽食腐化"] = {
1253240,
},
["Summon Add 03"] = {
1253245,
1275788,
},
["[DNT] Scale -500%"] = {
1253247,
1253376,
},
["太陽之花的衝刺"] = {
1253252,
},
["選擇猛擊技能"] = {
1253258,
},
["根爆"] = {
1253267,
},
["阿爾茵的艾蘭達之紅"] = {
1253282,
1257808,
},
["莎嵐尼的暮光之紫"] = {
1253287,
1257830,
1257894,
},
["退出/放棄"] = {
1253289,
},
["Trigger Remove Ingredient 2 Aura (DNT)"] = {
1253293,
},
["Trigger Remove Ingredient 3 Aura (DNT)"] = {
1253294,
},
["Trigger Remove Ingredient 4 Aura (DNT)"] = {
1253295,
},
["學習疾跑"] = {
1253297,
},
["希麗的歡笑玫瑰"] = {
1253299,
1257828,
},
["眩暈詛咒"] = {
1253303,
},
["Kill Credit - Dead Scar (NJS)"] = {
1253309,
},
["歡呼執行者"] = {
1253323,
},
["邪惡癒合"] = {
1253320,
},
["Wagon Reigns to Hawkstrider [DNT]"] = {
1253324,
},
["潛伏黑暗"] = {
1253325,
},
["Trigger Ingredient 2 Visual (DNT)"] = {
1253328,
},
["獵人的勇猛"] = {
1253329,
1254098,
},
["里米恩的秘法灌注"] = {
1253330,
1253331,
1257817,
},
["Trigger Ingredient 3 Visual (DNT)"] = {
1253334,
},
["Trigger Ingredient 4 Visual (DNT)"] = {
1253335,
},
["克萊娜的卡德加模仿"] = {
1253336,
1253337,
1257809,
1258411,
},
["Hold Gun [DNT]"] = {
1253338,
},
["Hold [DNT]"] = {
1253339,
},
["Hold Poison [DNT]"] = {
1253340,
},
["Hold Poisoned Weapon [DNT]"] = {
1253342,
},
["Cupcake Tray [DNT]"] = {
1253343,
},
["藍卓阿蘭妮絲的麝香瓜藥劑"] = {
1253344,
1253345,
1257811,
},
["赫隆的雲中行走幻象"] = {
1253347,
1257801,
},
["娜拉的蝴蝶精華"] = {
1253350,
1257824,
},
["暮萎的跳舞美酒"] = {
1253352,
1257823,
},
["Arcane Cupcake [DNT]"] = {
1253353,
},
["范恩的閃紗之白"] = {
1253354,
1257829,
},
["聖光會堂傳送門"] = {
1253355,
},
["奎芮絲的血紅情緣"] = {
1253361,
1257826,
},
["[dnt] Pet Livestock"] = {
1253390,
},
["[DNT] Spewing Deathcap Cosmetic"] = {
1253392,
},
["[DNT] Lightbloom Arrival Cosmetic"] = {
1253401,
},
["[DNT] Bird Despawn Spell"] = {
1253403,
1253405,
},
["Arcane Wine Glass [DNT]"] = {
1253406,
1304223,
},
["學習護盾"] = {
1253412,
},
["Fishing (Tuskarr Pole + Bird Bobber) [DNT]"] = {
1253417,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Summon (Hiding)"] = {
1253420,
},
["Prop Hunt - Get Furniture - Chair"] = {
1253421,
},
["Prop Hunt - Get Furniture - 00 Random"] = {
1253422,
},
["Throw Special 12TB_TwilightsBlade_Decor_Skull01 [DNT]"] = {
1253423,
},
["Prop Hunt - Get Furniture - Table"] = {
1253430,
},
["群體免疫"] = {
1253431,
1253432,
1253434,
},
["『旅人羅亞』威拉瑪"] = {
1253437,
},
["『詭計羅亞』沙德拉"] = {
1253438,
},
["『豐足羅亞』敦敦"] = {
1253439,
},
["『危機羅亞』普爾"] = {
1253440,
},
["『成長羅亞』奧耶"] = {
1253441,
},
["[DNT] Lightbloom Arrival Cosmetic - Flower"] = {
1253450,
},
["12.0 Delves - TwilightsBlade02 - V02 - Hostage: Interact Spell (Hufton)"] = {
1253453,
},
["Smith's Apprentice name override [DNT]"] = {
1253457,
},
["12.0 Delves - TwilightsBlade02 - V02 - Hostage: Spawn Spell (Hufton)"] = {
1253458,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Cap"] = {
1253459,
},
["[dnt] Channel: Arcane Beam to Target"] = {
1253465,
1255242,
},
["Cosmetic - WASit01 (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
1253467,
1304130,
},
["[DNT] Health - UIWidget"] = {
1253468,
1290137,
},
["[DNT] Health - UIWidget - 1"] = {
1253469,
1255984,
},
["[DNT] Health - UIWidget - 2"] = {
1253470,
1255986,
},
["[DNT] Health - UIWidget - 3"] = {
1253471,
1255987,
},
["[DNT] Health - UIWidget - 4+"] = {
1253472,
1255988,
},
["枯萎法陣"] = {
1318985,
1320903,
},
["後勤卷軸"] = {
1253492,
},
["頂尖腐化"] = {
1253493,
},
["Throw Ingredient 1 (DNT)"] = {
1253503,
},
["Throw Ingredient 2 (DNT)"] = {
1253504,
},
["Throw Ingredient 3 (DNT)"] = {
1253505,
},
["Throw Ingredient 4 (DNT)"] = {
1253506,
},
["Hold Crystal Basket [DNT]"] = {
1253509,
},
["[DNT] Airborne"] = {
1253512,
},
["[DNT] Intro - Attributes - Player Choice"] = {
1253522,
},
["[DNT] Intro - Class - Player Choice"] = {
1253523,
},
["[DNT] Intro - Armor - Player Choice"] = {
1253525,
},
["[DNT] Team Name"] = {
1253533,
1253534,
1253535,
1253536,
},
["[dnt] - Show Ranged Weapon on  Back"] = {
1253537,
},
["沐聖長棍"] = {
1253548,
},
["[DNT] Patram Cosmetic"] = {
1253553,
},
["[DNT] Skip First Housing Tutorial"] = {
1253555,
},
["[DNT] Borrow Gold from Lyssabel"] = {
1253557,
},
["[DNT] Borrow Gold from Tocho"] = {
1253559,
},
["[DNT] Dead Shredclaw Phase Shift"] = {
1253560,
},
["[DNT] Steward Money Check (RPS)"] = {
1253561,
},
["Increment NPE Status (DNT)"] = {
1253566,
},
["法力核心耗盡"] = {
1253571,
},
["House Purchase Cover Spell [DNT]"] = {
1253572,
},
["盲目谷地"] = {
1253573,
1253576,
},
["[DNT] House Denied Convo - Repeat"] = {
1253578,
},
["[DNT] House Denied - 01"] = {
1253579,
},
["[DNT] Common Chest Missile"] = {
1253581,
1253587,
},
["[DNT] Treasure Missiles"] = {
1253583,
},
["[DNT] Epic Chest Missile"] = {
1253584,
1253586,
},
["12.0 Delves - TwilightsBlade02 - V02 - Door: Interact (Hufton)"] = {
1253585,
},
["[dnt] Carrying TB storage Crate"] = {
1253588,
1303822,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger"] = {
1253594,
},
["[DNT] HS"] = {
1253602,
},
["[DNT] Test HS"] = {
1253604,
1253613,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger - Summon Beam"] = {
1253606,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger - Beam"] = {
1253608,
},
["冒牌貨！"] = {
1253611,
},
["團隊合作"] = {
1253612,
1253633,
1253635,
1256636,
1256638,
1256641,
},
["隊友布拉寇"] = {
1253615,
},
["購屋時刻"] = {
1253617,
1260705,
},
["[DNT] Alpha'd Out"] = {
1253622,
1254932,
},
["粉碎暗影"] = {
1253624,
},
["[DNT] HS Missile Spawn Spell - Beam Visual"] = {
1253627,
},
["[DNT] Distant Boss Cosmetic (HCR)"] = {
1253631,
},
["隊友圖圖"] = {
1253632,
},
["隊友吉尼"] = {
1253634,
},
["幽影狩獵"] = {
1253647,
},
["[DNT] Flag House Purchased"] = {
1253658,
},
["陰生除草炸彈"] = {
1253666,
1254708,
1254709,
},
["Play Stay A While Scene (DNT)"] = {
1253673,
1278037,
1278038,
1278039,
1278040,
1278041,
1278042,
1278043,
1278044,
1278143,
1278144,
1278270,
1278745,
1278758,
1278881,
1278992,
1279404,
1279435,
1279460,
1281717,
1282191,
1282193,
1282195,
1282508,
1282957,
1283104,
1283108,
1291611,
1292475,
1293194,
1293500,
1293514,
1293859,
1293982,
1294056,
1294517,
1295000,
1295104,
1301525,
1302620,
1304934,
1308904,
1309021,
1309749,
1310350,
},
["[DNT] Let Go"] = {
1253674,
},
["格雷維克的日誌"] = {
1253678,
},
["[DNT] AADC Spell Override Aura"] = {
1253682,
},
["[DNT] Block"] = {
1253689,
1253841,
},
["[DNT] Sword"] = {
1253692,
},
["[DNT] 1 Hit"] = {
1253699,
},
["[DNT] Attack Aura Override"] = {
1253702,
},
["神經連結"] = {
1253705,
1253707,
1253709,
1253710,
1271429,
1280215,
},
["[DNT] Talking Head: Scenario C2 S1"] = {
1253708,
},
["強效懲擊"] = {
1253724,
1253725,
},
["[DNT] Shrink Portal"] = {
1253727,
},
["[DNT] Lysikas Stealth"] = {
1253728,
},
["破夜者慈悲"] = {
1253729,
},
["[DNT] Housing - Tutorials - Send Goodbye Ping"] = {
1253731,
},
["[DNT] Ping My Steward Guardian"] = {
1253735,
},
["血肉撕碎"] = {
1253739,
},
["[DNT] Force React - All Friendly"] = {
1253742,
},
["學會神兵技能"] = {
1253747,
},
["凝星者"] = {
1253751,
},
["[DNT] Roll"] = {
1253758,
},
["獲取地脈聚焦器"] = {
1253762,
},
["宇宙破壞"] = {
1253764,
},
["允許載具戰鬥"] = {
1253766,
},
["修復地脈導引裝置"] = {
1253768,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 11: Interact, Untripped (Hufton)"] = {
1253776,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 11: Interact, Tripped (Hufton)"] = {
1253777,
},
["[DNT] Tutorial Q02 - Teleport NOT Available"] = {
1253778,
},
["[DNT] Training Dummy - Update Interactions"] = {
1253787,
1253791,
1253792,
1253814,
},
["裂地怒吼"] = {
1253799,
1253982,
},
["光之球莖"] = {
1253801,
1253865,
},
["[DNT] Arcane Charge Pickup - Summoned"] = {
1253802,
},
["[DNT] Summon Arcane Charge - Missile"] = {
1253806,
},
["[DNT] Summon Arcane Charge"] = {
1253808,
},
["[DNT] Summon Arcane Charge - Multi"] = {
1253810,
},
["地脈技師眼鏡"] = {
1253816,
1269720,
1277790,
},
["黑暗之星造型"] = {
1253818,
},
["重新校準地脈"] = {
1253819,
},
["Exit Visual [DNT]"] = {
1253821,
},
["百發百中"] = {
1253830,
},
["沐聖武裝"] = {
1253831,
},
["[DNT] Block Stun"] = {
1253837,
1253849,
},
["秘法之爪"] = {
1253846,
},
["光輝擴散"] = {
1253848,
1253855,
1253886,
1253890,
1253910,
},
["Teleport Impact [DNT]"] = {
1253853,
},
["[DNT] Ranged Attack"] = {
1253858,
},
["[DNT]Window Beam"] = {
1253861,
},
["[DNT] Maintain Range"] = {
1253866,
},
["[DNT] Ping Area"] = {
1253885,
1272322,
},
["因地制宜"] = {
1253887,
},
["斥候戒備"] = {
1253892,
},
["能量吞噬者"] = {
1253893,
},
["Sit [DNT]"] = {
1253912,
},
["天堂戰刃"] = {
1266591,
},
["[DNT] Dunk Charge - Complete"] = {
1253920,
},
["[DNT] Dunk Charge - Transform Cover"] = {
1253921,
},
["[DNT] Stabilizer Beam - Area Trigger"] = {
1253925,
},
["但我拒絕！"] = {
1253930,
},
["不完整"] = {
1253935,
},
["貓鼬彈"] = {
1253945,
},
["Channel: Arcane Hands [DNT]"] = {
1253948,
},
["12.0.5 Event - Prop Hunt - Prop - Pick up Furniture (Drop)"] = {
1253949,
},
["階段轉換P1 -> P2"] = {
1253952,
},
["氂牛大小的大口"] = {
1253957,
},
["Arcane Hands [DNT]"] = {
1253963,
},
["光痕"] = {
1253965,
},
["虛無飛行"] = {
1255764,
1255766,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 10: Interact, Untripped (Hufton)"] = {
1253971,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 10: Interact, Tripped (Hufton)"] = {
1253972,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 12: Interact, Untripped (Hufton)"] = {
1253975,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 12: Interact, Tripped (Hufton)"] = {
1253976,
},
["[DNT] Bomb"] = {
1253983,
1253993,
1253997,
},
["怪怪人踢擊"] = {
1253988,
},
["亡者哭嚎"] = {
1253996,
1254200,
1259729,
1259733,
},
["永恆苦難"] = {
1254016,
1254025,
1254043,
},
["香蕉衝擊！"] = {
1254050,
},
["虛無之翼"] = {
1254020,
1270742,
},
["鮮血噴吐"] = {
1254023,
},
["爪子不能停"] = {
1254034,
},
["捕獵者追擊"] = {
1254035,
},
["香蕉皮陷阱"] = {
1254052,
},
["[DNT] Override Name: Kalgorg"] = {
1254055,
},
["甩飛泥巴"] = {
1254058,
1254060,
1254062,
1254067,
},
["午夜天空後裔"] = {
1254061,
},
["泥灘"] = {
1254064,
},
["[DNT] Summoning Boss"] = {
1254070,
1254075,
1254082,
1254085,
1254095,
1254097,
},
["[DNT] Pistol Visual"] = {
1254071,
},
["蒼穹特技"] = {
1254074,
1254078,
},
["喪失精華"] = {
1254096,
1257268,
1284797,
},
["切磋挑戰"] = {
1254103,
},
["光鑄相位信標"] = {
1254117,
1254118,
},
["奇異點崩潰"] = {
1254410,
},
["破碎擴散"] = {
1254169,
},
["[DNT] Fish"] = {
1254171,
},
["12.0 Delves - TwilightsBlade02 - V02 - Intro Enemy: Reset (Hufton)"] = {
1254190,
},
["暗影掙扎"] = {
1254204,
},
["[DNT] Scale +50%"] = {
1254209,
},
["織土者"] = {
1254210,
},
["[DNT] Void Rift Decal"] = {
1254226,
},
["爆裂之縛"] = {
1254240,
1254241,
},
["跳躍目標"] = {
1254242,
},
["虛無反彈"] = {
1254248,
1255700,
},
["[DNT] Area Trigger Cosmetic"] = {
1254249,
1292649,
},
["Void Portal Summon: Void Being [DNT]"] = {
1254260,
},
["星辰撞擊"] = {
1254291,
1254292,
1254293,
},
["Cosmetic - Fireball Always misses current Target"] = {
1254313,
},
["Read Scroll [DNT]"] = {
1254317,
},
["[DNT] Seal"] = {
1254319,
},
["[DNT] Seal!!"] = {
1254334,
},
["學習閃避"] = {
1254335,
},
["蒼穹之叛"] = {
1254337,
1254340,
1254351,
1254352,
1254434,
1254445,
},
["[DNT] Victory!"] = {
1254349,
1254357,
1254371,
1254374,
1254936,
},
["撼動"] = {
1254354,
1254378,
},
["(PH LEGION REMIX MOUNT)"] = {
1254363,
},
["12.0.5 Event - Prop Hunt - Furniture - Can Grab More"] = {
1254366,
},
["12.0.5 Event - Prop Hunt - Furniture - Can Drop"] = {
1254367,
},
["晦影推進"] = {
1254370,
},
["[DNT]Inactive Book"] = {
1254393,
},
["馬鈴薯蟾蜍卵"] = {
1254394,
},
["馬鈴薯蟾蜍投擲"] = {
1254399,
},
["Interrupt [DNT]"] = {
1254402,
},
["Periodic [DNT]"] = {
1254404,
},
["Talking [DNT]"] = {
1254405,
},
["躁動之魂"] = {
1254441,
},
["12.0.5 Event - Prop Hunt - Furniture - Walking"] = {
1254454,
},
["虛痕抹除"] = {
1254455,
1254456,
1254457,
1254583,
1286394,
1286397,
},
["[DNT] Boo!"] = {
1254458,
1254459,
1254467,
1254468,
1254469,
1254485,
1254501,
1254502,
1254503,
1254922,
1254923,
},
["[DNT] Kids Keep Talking 01"] = {
1254470,
},
["[DNT] Kids Keep Talking 02"] = {
1254471,
},
["[DNT] Kids Keep Laughing"] = {
1254472,
},
["[DNT] Kid Done Laughing"] = {
1254473,
},
["[DNT] Kid Done Talking 02"] = {
1254474,
},
["[DNT] Kid Done Talking 01"] = {
1254476,
},
["[DNT] Delay While Moving - 1 sec"] = {
1254481,
},
["[DNT] Done Delaying"] = {
1254482,
},
["[DNT] Random Delay Dummy Aura 1-3 Seconds"] = {
1254483,
},
["[DNT]Animate Codex"] = {
1254493,
},
["[DNT] Fragile Supplies"] = {
1254511,
},
["時間之道守護者"] = {
1254513,
},
["凝聚膠凍"] = {
1254514,
},
["Prop Hunt - Get Furniture - Tombstone"] = {
1254515,
},
["標記倖存者"] = {
1254519,
},
["凝膠防護"] = {
1254520,
},
["[DNT] Destroy Explosion"] = {
1254522,
},
["秘法超載！"] = {
1254525,
},
["Debug Test"] = {
1254530,
},
["[DNT] Ping Arcane Charge Summon"] = {
1254535,
},
["[DNT]Bookcase Sparkle"] = {
1254536,
},
["[DNT]Book Missile"] = {
1254542,
1254544,
1254554,
},
["[DNT]Summon Arcane Tome"] = {
1254543,
},
["[DNT] Summon Arcane Charge on Death"] = {
1254547,
},
["凶暴尖嘯"] = {
1254566,
1254569,
},
["[DNT] Spawn Drust Native Female"] = {
1254568,
},
["[DNT]RP Fighting"] = {
1254587,
},
["水晶生成"] = {
1254592,
},
["[DNT] Mysterious Iridescence - Contagion Checker"] = {
1254593,
},
["[DNT] Outro"] = {
1261408,
},
["寶箱獵人的獎賞"] = {
1254631,
1293799,
},
["Disenchant [DNT]"] = {
1254634,
},
["日核點燃器"] = {
1257988,
},
["覺醒抗命"] = {
1254651,
},
["[DNT] Lost Balloon pt. 1"] = {
1254664,
},
["[DNT] Lost Balloon pt. 2 - Maintain Summon"] = {
1254665,
},
["[DNT] Lost Balloon pt. 3"] = {
1254667,
},
["[DNT] Lost Balloon pt. 4 - Returned Balloon"] = {
1254668,
},
["[DNT] Lost Balloon pt. 5 - Balloon Pickup Trigger"] = {
1254674,
},
["[DNT] Lost Balloon pt. 6 - Balloon Invisibility Aura"] = {
1254675,
},
["[DNT] Lost Balloon pt. 7 - Cosmetic NPC Summon"] = {
1254680,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [20]"] = {
1254681,
},
["強風之歌"] = {
1254685,
},
["血狂"] = {
1254689,
1254690,
1254691,
},
["[DNT] Brain Channel - Applaud Anim - 3 sec"] = {
1254692,
},
["[DNT] Summon Invasive Roots"] = {
1254693,
},
["修復機甲坦克"] = {
1254695,
},
["[DNT] Launch Quest - HWT"] = {
1254696,
},
["[DNT] Oil Spill Cooldown"] = {
1254698,
},
["閃避藥劑"] = {
1254699,
1254700,
1261065,
},
["[DNT] Suspicious Rock"] = {
1254701,
},
["[DNT] Ping Rock"] = {
1254702,
},
["[DNT] Highlight Spectral Sight"] = {
1254703,
},
["[DNT] Summon Bonus Power"] = {
1254705,
1254765,
1254920,
1254930,
},
["破除幻象"] = {
1254707,
},
["午夜狂熱"] = {
1254711,
1254712,
},
["Nightborne Seamless Transfer Screen Effect (DNT)"] = {
1254713,
},
["活力之雨"] = {
1254714,
},
["[DNT] Dirt Cosmetic"] = {
1254717,
1254753,
},
["[DNT] Quest Complete, Push Quest"] = {
1254723,
},
["暮光奉獻"] = {
1254724,
},
["啟示之眼"] = {
1254731,
1254733,
1254751,
1254755,
},
["用罐子暢飲"] = {
1254732,
},
["[DNT] Q03 - Quest Abandon"] = {
1254736,
},
["[DNT] Lockbox Destroyed"] = {
1254737,
},
["[TEST] Mysterious Opalescent Iridescence"] = {
1254749,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Enter Scenario Only"] = {
1254759,
},
["偏執打擊"] = {
1254760,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide And Seek Only"] = {
1254764,
},
["[DNT] Stealth"] = {
1254773,
},
["12.0 Delves - TwilightsBlade02 - V03 - Entangler: Spawn Spell"] = {
1254776,
},
["擦洗地板（用海綿+泡泡）（哈拉尼爾）"] = {
1254778,
},
["[DNT] Arcane Blistercreep Cosmetic"] = {
1254781,
},
["利爪疾衝"] = {
1254816,
},
["TEST - Material Orb"] = {
1254821,
},
["停止使用"] = {
1254825,
},
["12.0.5 Event - Prop Hunt - Prop - Hiding (invis to non hiders)"] = {
1254831,
},
["[TEST] Mysterious Opalescent Aura"] = {
1254835,
},
["無盡之歌"] = {
1254841,
1254843,
1255203,
1255204,
},
["[DNT] Storm LT Cosmetic Spawning"] = {
1254842,
1254845,
},
["做出區域選擇"] = {
1254861,
},
["重置區域選擇"] = {
1254863,
},
["[DNT]Deathless Chest Interaction Aura"] = {
1254875,
},
["[DNT]Cancel Deathless Chest Aura"] = {
1254876,
},
["剩餘研究"] = {
1254877,
1254878,
1254879,
1254880,
},
["[DNT] Riding Yak Pack Aura"] = {
1254881,
},
["溫暖夏風"] = {
1254882,
1254961,
1256928,
1256929,
1256930,
1256932,
},
["母雞棲架"] = {
1254883,
},
["[DNT] Riding Yak - Summon"] = {
1254885,
},
["暮光斬擊"] = {
1255244,
1255245,
},
["[DNT] Riding Yak - Maintain Summons"] = {
1254887,
1287215,
},
["[DNT] Grab Hen"] = {
1254888,
},
["[DNT] Hen Hop On"] = {
1254893,
},
["[DNT] Boss Temp Invis"] = {
1254895,
},
["[DNT] Riding Yak - Aura Removals"] = {
1254901,
},
["黏答答"] = {
1266464,
},
["母雞數"] = {
1254911,
},
["[DNT] Remove Hen Driver Buff Stack"] = {
1254912,
},
["[dnt] Crystalline Vessel visuals"] = {
1254917,
},
["[DNT] Riding Hen Anim Replacement"] = {
1254919,
},
["[DNT] Riding Yak - Override"] = {
1254921,
},
["[DNT] Remove Hen Holder"] = {
1254924,
},
["是施法者"] = {
1254931,
},
["[DNT] Ping Nomi"] = {
1254939,
},
["[dnt] Cast Ritual Override Aura"] = {
1254943,
},
["[DNT] Deposit Candy"] = {
1254946,
},
["施放儀式魔法"] = {
1254947,
1255180,
},
["施放儀式"] = {
1254949,
},
["[DNT] Salute"] = {
1254950,
},
["12.0 Delves - TwilightsBlade02 - V03 - Bound Loa: Xray Vision (Hufton)"] = {
1254952,
},
["焚灼樹根"] = {
1254955,
},
["[DNT] Berry Cluster"] = {
1254958,
},
["劇情回顧"] = {
1254960,
},
["[DNT] Splat Spill"] = {
1255148,
},
["Cosmetic - SitMedium and Talk Breakable [DNT]"] = {
1255149,
},
["[DNT] Berry Splat Spill"] = {
1255150,
},
["[DNT] Trapped Aura"] = {
1255151,
},
["退出回顧"] = {
1255153,
},
["退出劇情回顧"] = {
1255154,
1255155,
1271820,
},
["Orb Visual [DNT]"] = {
1255162,
},
["Orb Transform [DNT]"] = {
1255163,
1255188,
1255189,
1255190,
1255191,
},
["垂掛的蝙蝠"] = {
1255182,
},
["[dnt] Fettered Domanaar Dies"] = {
1255185,
},
["貝拉密行軍"] = {
1255193,
},
["失竊文本"] = {
1255197,
},
["一疊失竊文本"] = {
1255219,
1255220,
},
["Housing Decor Placeholder"] = {
1255221,
},
["[DNT] Winter Veil Power Up"] = {
1255232,
1256135,
1262135,
},
["[DNT] Immune to Charging Thornmaw"] = {
1255233,
},
["莓果衝擊"] = {
1255234,
},
["[DNT] On Jump Passenger Aura"] = {
1255236,
1277951,
},
["[DNT] Bee Hive"] = {
1255238,
},
["[DNT] Remove On Jump Auras"] = {
1255263,
},
["摘莓果"] = {
1255266,
},
["被施咒"] = {
1255268,
},
["Catch Up - Return (DNT)"] = {
1255272,
1255273,
},
["[DNT] 1 Hen"] = {
1255274,
},
["[DNT] 2 Hen"] = {
1255275,
},
["[DNT] 3 Hen"] = {
1255276,
},
["艾恩之縛精華"] = {
1255460,
},
["第一錨點對話"] = {
1255280,
1255281,
1255282,
},
["聖輝之痕"] = {
1255389,
},
["河流莓果"] = {
1255331,
},
["[DNT] - Destroy Items"] = {
1255342,
},
["[DNT]Arakkoa Chakram Weapon Aura"] = {
1255355,
},
["AI Brain - Generic - Spell Visual: Submerge w/ Delay (Hufton)"] = {
1255356,
1286856,
},
["[DNT] Trap Disarmed"] = {
1255364,
},
["攜帶幸運星"] = {
1255369,
1255670,
},
["{DNT} Teleport to Anduin"] = {
1255381,
},
["虛無繫鏈"] = {
1255390,
1269545,
},
["12.0.5 Event - Prop Hunt - Furniture - In Scenario"] = {
1255395,
},
["放下幸運星"] = {
1255398,
1255400,
1255401,
1255405,
1255406,
1255407,
1255409,
},
["[DNT]On Enter Charge"] = {
1255404,
1255408,
},
["[DNT] Mecha Chicken Boost"] = {
1255412,
},
["12.0.5 Event - Prop Hunt - Furniture - NOT Walking"] = {
1255422,
},
["召喚弩砲載具"] = {
1255435,
},
["[DNT]Spawn anim"] = {
1255464,
},
["成群結隊"] = {
1255483,
1255668,
1255832,
1255833,
1255835,
1255836,
1255837,
},
["Summon Voidwalkers [DNT]"] = {
1255486,
1255487,
1255488,
},
["Kill Credit and Cancel Scene [DNT]"] = {
1255502,
},
["極度威脅"] = {
1255527,
1255528,
},
["[DNT] Jewelry Equipped"] = {
1255532,
},
["[DNT] Horde - Kun Lai - Climbing Gear"] = {
1255534,
},
["學生的未完成附魔"] = {
1255542,
1255545,
},
["[DNT] Horde - Kun Lai - Collectable Items"] = {
1255536,
},
["[DNT] Horde - Kun Lai - Starter Handhold"] = {
1255537,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Roar & Cower (Hufton)"] = {
1255538,
},
["[DNT] Alliance - Kun Lai - Climbing Gear"] = {
1255539,
},
["[DNT] Alliance - Kun Lai - Collectable Items"] = {
1255540,
},
["[DNT] Alliance - Kun Lai - Starter Handhold"] = {
1255541,
},
["[DNT] PDE Reset"] = {
1255548,
},
["施法速記日誌"] = {
1255549,
1255551,
},
["抄襲的古老文字"] = {
1255553,
1255554,
1255589,
1255590,
},
["[DNT] Thornmaw Path Marker"] = {
1255555,
},
["是執行者"] = {
1255559,
},
["中場1"] = {
1255568,
1255571,
},
["中場2"] = {
1255572,
1255573,
},
["中場3"] = {
1255574,
1255575,
},
["努萊厄斯"] = {
1255592,
1255593,
},
["學生鍊金試驗品"] = {
1255596,
1255597,
1255598,
},
["聖輝黎明"] = {
1255622,
1255623,
},
["莫菈塔莉的無盡智慧"] = {
1255630,
},
["[DNT] Cosmetic - Diver Suit"] = {
1255631,
},
["Cosmetic - Void Teleport Away [DNT]"] = {
1255667,
},
["荊棘之步"] = {
1318772,
},
["12.0 Delves - DevouringHost - Voidwhisperer: Submerge (Hufton)"] = {
1255682,
},
["暴力程序"] = {
1255685,
},
["[DNT] Voidlust - Guarantee next kill"] = {
1255686,
},
["滋養程序"] = {
1255687,
},
["掠擊程序"] = {
1255688,
},
["[DNT] Massive Smash"] = {
1255689,
},
["晶化動盪"] = {
1255690,
1255693,
1255695,
},
["[DNT] Health Aura - Set to X"] = {
1255694,
},
["Catch Up - TWW - Abandon Wrapper 3 (DNT)"] = {
1255696,
},
["強化虛無之球"] = {
1255697,
1255908,
1255909,
1257210,
1257211,
1257213,
},
["熾熱烈光"] = {
1273071,
1273072,
1278092,
},
["拿著被刺中的魚"] = {
1255769,
},
["拒絕"] = {
1255775,
1255776,
},
["[DNT] Arcantina Location Aura"] = {
1255778,
},
["[DNT] On Jump Rocket Chicken"] = {
1255780,
},
["[DNT] Remove On Jump Rocket Chicken"] = {
1255781,
},
["亞肯提納之鑰"] = {
1255786,
1255802,
1258080,
1265364,
},
["Push Rogue Ring [DNT]"] = {
1255792,
1255913,
},
["Push Smuggler Ring [DNT]"] = {
1255794,
1255912,
},
["Push Soothsayer Ring [DNT]"] = {
1255796,
1255914,
},
["[DNT] 11.2.5 - Sound - Rostrum Mount - Panthera - Aura Test"] = {
1255799,
},
["[DNT] Orb Pondering"] = {
1255808,
},
["[DNT] Maintain Door Barrier"] = {
1255810,
1255811,
1255815,
1324184,
},
["[DNT] Rocket Chicken Holder"] = {
1255813,
},
["[DNT] On Jump Rocket Aura"] = {
1255814,
},
["Channel Fel [DNT]"] = {
1255820,
},
["[DNT]Sun Talon Visual Channel"] = {
1255829,
},
["Carry Fel Basket [DNT]"] = {
1255834,
},
["腐潰"] = {
1255844,
},
["Catch Up - TWW - Abandon Wrapper 2 (DNT)"] = {
1255847,
},
["Catch Up - TWW - Abandon Wrapper 1 (DNT)"] = {
1255848,
},
["Catch Up - TWW - Abandon Wrapper 4 (DNT)"] = {
1255849,
},
["被找到"] = {
1255850,
},
["奇異點傳送門"] = {
1255852,
},
["燼翼燃燒"] = {
1255853,
1255856,
1255857,
},
["送交符石"] = {
1255859,
1303821,
},
["呼喚的軟泥怪"] = {
1255880,
},
["Lost (DNT)"] = {
1255882,
},
["晦影光束"] = {
1260204,
},
["寂滅護罩"] = {
1255886,
},
["虛無生成傳送門生成"] = {
1255890,
},
["消散於光束中"] = {
1255892,
1255910,
1255915,
1258162,
},
["[DNT]Wind Beam"] = {
1255927,
},
["[DNT] Wind Orb"] = {
1255928,
},
["[DNT]Sun Beam"] = {
1255929,
},
["擊殺觸發"] = {
1255940,
},
["[DNT] Mecha Chicken Returned"] = {
1255948,
},
["[DNT] Chicken Passenger Ping (turn-in)"] = {
1255958,
},
["[DNT] Hen Holder Cleanup"] = {
1255959,
},
["[DNT] Chains Visual"] = {
1255963,
},
["[DNT] Chicken Jump Charge"] = {
1255965,
},
["冰霜的回憶"] = {
1255967,
},
["TWW Lost Teleport - Dalaran (DNT)"] = {
1255970,
},
["Prop Hunt - Furniture - Found"] = {
1255974,
},
["[DNT] Death Explosion"] = {
1255980,
},
["TWW Lost Teleport - Khaz Algar Beach (DNT)"] = {
1255981,
},
["Remove Lost (DNT)"] = {
1255982,
},
["TWW Lost Teleport - Dornogal (DNT)"] = {
1255983,
},
["解開樹根"] = {
1255985,
},
["TWW Lost Teleport - Ringing Deeps (DNT)"] = {
1255999,
},
["暗行"] = {
1256132,
1286327,
},
["[DNT] Kafanated Flier - Aura Removals"] = {
1256018,
},
["[DNT] Kafanated Gryphon - Summon 01"] = {
1256019,
},
["[DNT] Kafanated Gryphon - Maintain Summons 01"] = {
1256020,
},
["TWW Lost Teleport - Hallowfall (DNT)"] = {
1256023,
},
["[DNT] Kafanated Gryphon - Summon 02"] = {
1256024,
},
["[DNT] Kafanated Gryphon - Maintain Summons 02"] = {
1256025,
},
["[DNT] Tank Visual"] = {
1256028,
},
["潛伏幻象"] = {
1256031,
},
["呼吸量表 - 降低X點"] = {
1256033,
},
["呼吸量表 - 降低5點"] = {
1256036,
},
["空無虛無"] = {
1256040,
},
["[DNT] Barrel Roll Aura"] = {
1256046,
},
["崛起殺戮者"] = {
1256049,
},
["陷阱：時間之沙"] = {
1256050,
},
["虛無之洞"] = {
1256051,
1256131,
1256160,
1256162,
1256164,
1256165,
1256167,
},
["瞄準極限隼鷹潛行90"] = {
1256056,
},
["撕裂穿刺"] = {
1256059,
1260754,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Interact (Hufton)"] = {
1256060,
},
["[DNT] Player Count Threshold 01"] = {
1256062,
},
["[DNT] Player Count Threshold 02"] = {
1256067,
},
["[DNT] Player Count Threshold 03"] = {
1256068,
},
["[DNT] Player Count Threshold 04"] = {
1256069,
},
["[DNT] Player Count Threshold 05"] = {
1256070,
},
["魚叉繩索終結"] = {
1256071,
1256098,
},
["General Trigger 1 [DNT]"] = {
1256077,
},
["Wagon Explode - Instakill [DNT]"] = {
1256080,
},
["暗影之境標誌"] = {
1256081,
},
["Ping Camera Spot (DNT)"] = {
1256085,
},
["Dummy - Vehicle Alive [DNT]"] = {
1256087,
},
["生成雜物道具"] = {
1256089,
},
["TWW Lost Teleport - Azj'kahet: The Reckoning (DNT)"] = {
1256090,
},
["[DNT] Score - Catch Rating"] = {
1256091,
},
["TWW Lost Teleport - Azj'kahet: Weaver's Lair (DNT)"] = {
1256092,
},
["影幕滅殺"] = {
1256107,
1256108,
1256747,
1256764,
1256766,
1256777,
1289670,
},
["[DNT] Panther Mount - Goblin - Helm - Flames"] = {
1256096,
},
["[DNT] Panther Mount - Goblin - Audio"] = {
1256101,
},
["[DNT] Panther Mount - Goblin - Saddle - Flames"] = {
1256102,
},
["[DNT] Panther Mount - Goblin - Saddle - Coils"] = {
1256103,
},
["[DNT] Panther Mount - Goblin - Saddle - Amp"] = {
1256104,
},
["TWW Lost Teleport - Hallowfall Scenario Start (DNT)"] = {
1256109,
},
["美味的點心"] = {
1256111,
},
["Diver - CANCEL/RESET Points"] = {
1256113,
},
["[DNT] Panther Mount - Iron Horde - Audio"] = {
1256117,
},
["[DNT] Panther Mount - Iron Horde - Nape - Flames"] = {
1256120,
},
["[DNT] Panther Mount - Iron Horde - Saddle - Engine"] = {
1256122,
},
["{DNT} Teleport to Rookery Quest"] = {
1256123,
},
["想著吃"] = {
1256127,
},
["Reset Custom Data [DNT]"] = {
1256129,
},
["寒冰領域"] = {
1256134,
},
["Sit + Hold Coffee [DNT]"] = {
1256137,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Destroy (Hufton)"] = {
1256163,
},
["怪奇魔法脈衝"] = {
1256171,
1266042,
},
["晦影之怒"] = {
1256174,
1256180,
},
["12.0.5 Event - Prop Hunt - Hider - Exit"] = {
1256175,
},
["結束潛水"] = {
1256190,
1256191,
1256211,
1259738,
1276961,
},
["地脈聚焦器輪廓"] = {
1256195,
},
["動作"] = {
1256196,
},
["[DNT] Mark 11.2 Chapter 2 pre rep buff completion"] = {
1256199,
},
["[DNT] Mark 11.2 Chapter 4 pre rep buff completion"] = {
1256200,
},
["[DNT] Fixup - Grant K'aresh Rep"] = {
1256202,
},
["Diver - CANCEL AURAS"] = {
1256203,
},
["Prop Hunt - Get Furniture - Dining Chair"] = {
1256206,
},
["安裝地脈聚焦器"] = {
1256207,
},
["[DNT] Wound Cosmetic 01"] = {
1256209,
},
["攜帶地脈聚焦器"] = {
1256212,
},
["[dnt] 12.0 Z4 - Local 05 - Q02 - Quest complete"] = {
1256213,
},
["[DNT] WV- Cannot Damage Tree"] = {
1256215,
},
["退出 - 確認提示"] = {
1256221,
},
["呼吸量表 - 提高X點"] = {
1256226,
},
["太陽餘燼"] = {
1256237,
1256244,
},
["艾克與克瑞克"] = {
1256246,
},
["[DNT] Port to K'aresh"] = {
1256249,
1271987,
1282167,
1282168,
},
["[DNT] Harbinger Delay"] = {
1256252,
},
["[DNT] Mark 11.2 Chapter 1 pre rep buff completion"] = {
1256253,
},
["[DNT] Mark 11.2 Chapter 3 pre rep buff completion"] = {
1256254,
},
["薩鋼搬運者"] = {
1256255,
},
["儀式屏障"] = {
1256261,
1289227,
1289626,
},
["{DNT} Teleport to Kill A Queen"] = {
1256262,
},
["[DNT] Spawn Present Stealer"] = {
1256263,
},
["[DNT] Spawn Present Stealer Jump Loc"] = {
1256265,
},
["TWW Lost Teleport - Undermine Start (DNT)"] = {
1256266,
},
["穢邪割裂"] = {
1256327,
},
["[DNT] Accept Quest Credit - Legion Remix - Death Knight Optional Recruit Accept Cover"] = {
1256269,
},
["[DNT] Present - Shader"] = {
1256274,
},
["TWW Lost Teleport - K'aresh Start (DNT)"] = {
1256275,
},
["已找回失竊的禮物"] = {
1256277,
1272280,
},
["[DNT] Present - Player Returning - Interact"] = {
1256284,
},
["過度灌注"] = {
1256299,
},
["[DNT] Completed Home Purchase"] = {
1256314,
},
["空無之潮"] = {
1256317,
1256318,
},
["[DNT] Dropping Berries"] = {
1256321,
},
["[DNT] Spawn Stolen Red Present"] = {
1256326,
},
["[DNT] Present - Cannot Spawn More Enemies"] = {
1256328,
},
["放下莓果"] = {
1256329,
},
["Exit Exile's Reach (DNT)"] = {
1256330,
},
["死靈法術"] = {
1256333,
1256385,
},
["生成莓果"] = {
1256335,
},
["[DNT] Talking Head: Scenario C4 S1"] = {
1256337,
},
["[DNT] Init Objective"] = {
1256339,
},
["[DNT] Talking Head: Scenario C5 S1"] = {
1256346,
},
["[DNT] Test Knockback"] = {
1256348,
1256349,
},
["[DNT] Talking Head: Scenario C3 S1"] = {
1256350,
},
["不死爆發"] = {
1256356,
1256378,
1256382,
},
["內爆打擊"] = {
1256355,
1280087,
},
["鋸齒撕扯"] = {
1256366,
},
["[DNT] Kill Credit for Flier Riding"] = {
1256373,
},
["[DNT] Kill Credit for Yak Riding"] = {
1256374,
},
["[DNT] Kill Credit for Lost Luckydos"] = {
1256375,
},
["[DNT] Overkafanated Flier - Override"] = {
1256376,
},
["致命撕裂"] = {
1256388,
1312082,
},
["連鎖光束"] = {
1256390,
},
["裂隙封印"] = {
1256395,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_IBE01_Partition_W_L.wmo to storage"] = {
1256402,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_IBE01_Partition_W_S.wmo to storage"] = {
1256403,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Short01.m2 to storage"] = {
1256404,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Short01_NoCloth.m2 to storage"] = {
1256405,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Shelf_Tall01.m2 to storage"] = {
1256406,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_CrystalBall01.m2 to storage"] = {
1256407,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingBanner03.m2 to storage"] = {
1256408,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 to storage"] = {
1256409,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet03_Small.m2 to storage"] = {
1256410,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01.m2 to storage"] = {
1256413,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 to storage"] = {
1256415,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus03.m2 to storage"] = {
1256417,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf02.m2 to storage"] = {
1256419,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_Jug01.m2 to storage"] = {
1256421,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01_LightBloom.m2 to storage"] = {
1256422,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01_LightBloom.m2 to storage"] = {
1256423,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2 to storage"] = {
1256424,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01.m2 to storage"] = {
1256425,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus01.m2 to storage"] = {
1256426,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2 to storage"] = {
1256427,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus02.m2 to storage"] = {
1256428,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2 to storage"] = {
1256429,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2 to storage"] = {
1256431,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Chair_Dining_Medium01.m2 to storage"] = {
1256433,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone04.m2 to storage"] = {
1256435,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2 to storage"] = {
1256437,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone02.m2 to storage"] = {
1256439,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone03.m2 to storage"] = {
1256441,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Desk01.m2 to storage"] = {
1256443,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Shelf_Short01.m2 to storage"] = {
1256445,
},
["Add [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2 to storage"] = {
1256446,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Exterior01.m2 to storage"] = {
1256449,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Decor_IncenseBurner01.m2 to storage"] = {
1256451,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Chair01.m2 to storage"] = {
1256453,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_FancyChair01.m2 to storage"] = {
1256455,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01.m2 to storage"] = {
1256457,
},
["尖刺之躍"] = {
1256458,
1259110,
1289606,
1289607,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01_Open.m2 to storage"] = {
1256460,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_Fence01.m2 to storage"] = {
1256462,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01.m2 to storage"] = {
1256464,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bed01.m2 to storage"] = {
1256466,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04.m2 to storage"] = {
1256468,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone06.m2 to storage"] = {
1256470,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_MagicalItem01.m2 to storage"] = {
1256472,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2 to storage"] = {
1256474,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost02.m2 to storage"] = {
1256476,
},
["SL Timewalking Marker"] = {
1256509,
1256517,
},
["暗影交流"] = {
1256512,
1256592,
},
["遲疑詛咒"] = {
1256526,
},
["干擾哀號"] = {
1256528,
},
["[dnt] artist loop - painting actively"] = {
1256542,
},
["血肉巨人部位"] = {
1256545,
1256585,
},
["光祝箭"] = {
1256546,
},
["血肉部位"] = {
1256553,
1256560,
},
["建塔"] = {
1256567,
1256568,
1256569,
1256570,
1256571,
1256578,
1256582,
1256583,
},
["禁忌獻祭"] = {
1256576,
},
["[DNT] Boss Weapon"] = {
1256627,
},
["兇惡刺激"] = {
1256630,
},
["Kill Credit: Defenses Placed (DNT)"] = {
1256632,
},
["爭奪者圖圖"] = {
1256637,
},
["爭奪者吉尼"] = {
1256639,
},
["吸血突刺"] = {
1256640,
1297863,
},
["爭奪者布拉寇"] = {
1256642,
},
["[DNT] Beckon Chicken-holding player"] = {
1256679,
},
["[DNT] Chicken Turn-In Ping"] = {
1256680,
},
["艾恩風暴"] = {
1256684,
},
["勇士吞噬者"] = {
1256685,
},
["尋找木材"] = {
1256697,
},
["[DNT] Timerunner's Might"] = {
1256699,
},
["12.0.5 Event - Prop Hunt - Location Bunny - Put a controller here!"] = {
1256700,
},
["[DNT] Legion Remix Dungeon Start"] = {
1256701,
},
["[DNT] Cancel Delivery Aura"] = {
1256715,
},
["[DNT] Void Assaults - System - Major Attack Eligible"] = {
1256718,
1292148,
1298074,
},
["[DNT]Paladins Full Energy (165 sec)"] = {
1256722,
},
["開始索爾"] = {
1256723,
1256725,
1256726,
1256735,
},
["準備上工！"] = {
1256736,
},
["痛苦共鳴"] = {
1256737,
},
["事件時間 - 在劇本中計算"] = {
1256738,
1256767,
},
["Reset Custom Hunt [DNT]"] = {
1256742,
},
["嗜殺突擊"] = {
1256749,
1256757,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Waiting Room"] = {
1256752,
},
["[DNT] Epilogue Conversation"] = {
1256768,
},
["強化苦痛"] = {
1256771,
1256776,
1270993,
1270995,
},
["[DNT] Tree A - Present Marker"] = {
1256789,
},
["[DNT] Present - Returned - Reward"] = {
1256794,
},
["艾恩夏倫的祝福"] = {
1256798,
},
["[DNT] Present - Present Stealer - Visual"] = {
1256803,
},
["[DNT] Carry Lightwood"] = {
1256812,
},
["[DNT] Summon Dragonhawk Vehicle"] = {
1256815,
},
["Teleport - String ID [DNT]"] = {
1256840,
},
["[DNT] Berserker Control Metal"] = {
1256847,
1279132,
},
["[DNT] Domanaar Shackles"] = {
1256848,
},
["運輸節點：戮日者聖所"] = {
1256854,
},
["浸濕自我"] = {
1256857,
},
["迅疾"] = {
1256859,
1269651,
1302091,
},
["驅散法器"] = {
1256860,
1269649,
},
["驅散之躍"] = {
1256861,
1256885,
1269650,
},
["反魔法箭矢"] = {
1256862,
1257283,
1269652,
},
["發條哨兵"] = {
1256863,
1269654,
},
["快被找到的家具"] = {
1256866,
},
["[DNT] Event End"] = {
1256877,
},
["[DNT] Spec Changed"] = {
1256879,
},
["苦痛之竭"] = {
1257015,
1257016,
1261028,
1261030,
},
["驅散燃炎"] = {
1256882,
},
["Template - Trinket - Passive Cover"] = {
1256889,
},
["不諧迷霧"] = {
1256890,
},
["密封木箱"] = {
1256898,
},
["[DNT] Void Portal Visuals"] = {
1256902,
},
["[DNT] Void Fissure - Periodic Summon Aura"] = {
1256920,
},
["核火超載"] = {
1256921,
1257053,
1276209,
},
["[DNT] Void Fissure - Summon Creature"] = {
1256923,
},
["夾擊"] = {
1256938,
},
["Player Leap [DNT]"] = {
1256954,
},
["Arcane Leap [DNT]"] = {
1256960,
},
["進行送交！"] = {
1256975,
1257007,
1257051,
1257060,
1257062,
},
["[DNT] Void Fissure - Cancel Summoning Aura"] = {
1256994,
},
["送交木箱！"] = {
1256997,
},
["[DNT] Disable AI Brain"] = {
1256998,
},
["[DNT] Enable AI Brain"] = {
1256999,
},
["Shadow Leap [DNT]"] = {
1257000,
},
["[DNT] Yak Destination Spell Visuals"] = {
1257003,
},
["受傷的藝術家"] = {
1257004,
1257096,
},
["[DNT] Riding Yak - Destination Reached"] = {
1257005,
},
["作用中的孢子"] = {
1257006,
},
["[DNT] Bubble Attack Target Finder (DELETE ME)"] = {
1257008,
},
["Prop Hunt - Get Furniture - Blood Elf Chair"] = {
1257009,
},
["Prop Hunt - Get Furniture - Armillary Chair"] = {
1257012,
},
["腐化光木"] = {
1257054,
},
["核火導體"] = {
1257063,
1265319,
},
["Venom Weapons [DNT]"] = {
1257076,
},
["核火突波"] = {
1257078,
1262499,
1265332,
},
["吞噬瘴氣"] = {
1257085,
1258202,
1272102,
},
["[DNT]Throw Meat"] = {
1257089,
},
["滯延瘴氣"] = {
1257093,
1276611,
},
["Empty Tray [DNT]"] = {
1257098,
},
["迴路感知"] = {
1257100,
},
["爭鬥"] = {
1257107,
},
["Anguish [DNT]"] = {
1257111,
},
["[DNT] Mechagon Jump Pad [normal]"] = {
1257131,
},
["[DNT] Mechagon Jump Pad"] = {
1257132,
},
["[DNT] Jump Pad Fire Visual"] = {
1257133,
},
["[DNT] Jump Pad Object Summon"] = {
1257134,
},
["[DNT] Jump Pad Trigger Aura [normal]"] = {
1257135,
},
["[DNT] Spawn Aura"] = {
1257136,
1316732,
1322501,
},
["暗邪馬鈴薯蟾蜍"] = {
1257161,
1257163,
},
["[DNT] Update Luck Stacks"] = {
1257165,
},
["將向武器告別裝飾加入儲物空間"] = {
1257166,
},
["沉沒的聖物"] = {
1257171,
1257184,
1257185,
},
["[DNT] Summon Drust Native Female"] = {
1257173,
},
["[DNT] Summon Drust Realm Monster"] = {
1321036,
},
["[DNT] Wave Listener Aura"] = {
1257176,
},
["取消留下來聆聽"] = {
1257182,
},
["[DNT] Summon Maw Shade"] = {
1257194,
1318257,
1318259,
1318282,
1321032,
},
["[DNT] Summon Wicker Man"] = {
1257198,
1318236,
1318240,
1318284,
1321034,
},
["[DNT] Step 04 Wave Aura"] = {
1257199,
},
["收集生物"] = {
1257214,
1257269,
1257270,
1282606,
1282607,
},
["大磁鐵"] = {
1257217,
},
["[DNT] Ride Magnet"] = {
1257281,
},
["[DNT] Health - UIWidget - 0"] = {
1257297,
},
["眼之湮滅"] = {
1257341,
1262571,
},
["[DNT] Lost a Luckydo"] = {
1257300,
},
["[DNT] Summon Tome"] = {
1257340,
1257353,
1257649,
1258015,
1267133,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Advance Next Step"] = {
1257342,
},
["暗融手榴彈"] = {
1257344,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Restart Scenario"] = {
1257347,
},
["[DNT]Tazavesh Entrance Teleport"] = {
1257351,
},
["12.0.5 Event - Prop Hunt - Console Bunny - CHEAT - End Scenario"] = {
1257352,
},
["晦影中庭"] = {
1257357,
},
["Channel: Cosmic Void Beam to Target Chest [DNT]"] = {
1257358,
},
["[dnt] Ensnared Elves Reverse Cast - Channeled"] = {
1257360,
},
["12.0.7 Event - Prop Hunt - Label Bunny - Seeking"] = {
1257362,
},
["[DNT] Create Void Fissures - Cosmetic (JTL)"] = {
1257498,
},
["[DNT] Victory Emote"] = {
1257499,
},
["[DNT] Storm Emote"] = {
1257501,
},
["12.0.5 Event - Prop Hunt - Console Bunny - CHEAT - Toggle Furniture Stacking"] = {
1257503,
},
["Kill Credit - Pull Boss (DNT)"] = {
1257507,
},
["Combat Name Override [DNT]"] = {
1257508,
1270689,
},
["核火引爆"] = {
1257512,
1257521,
1257523,
1257524,
1257525,
1265873,
1265894,
1265895,
},
["[DNT] Debug - Deactivate Dest Conduit (x1)"] = {
1257515,
},
["[dnt] Boss Pull Ping (2) - 50m (DAS)"] = {
1257519,
},
["[dnt] Boss Die or Reset Ping - 50m (DAS)"] = {
1257522,
},
["森林之花"] = {
1257531,
},
["[dnt] Boss Pull Ping Player Trigger (1) (DAS)"] = {
1257532,
},
["[DNT] Petalwing Taxi Interact Cosmetics"] = {
1257534,
},
["拒絕進入"] = {
1257536,
},
["伊利達瑞傳送門"] = {
1257547,
},
["陷阱：煙霧與鏡面"] = {
1257549,
},
["Kill Credit: Portal Summoned (DNT)"] = {
1257550,
},
["與莉莉談話"] = {
1257558,
1259855,
1285459,
1285944,
1286039,
},
["虛無抑制"] = {
1257562,
1284950,
},
["神聖狡詐"] = {
1257567,
1257595,
1257601,
1257687,
1268596,
1278137,
1278138,
},
["[DNT] Clone With  Name"] = {
1257571,
},
["飛行中"] = {
1257584,
},
["專家級豐足採礦"] = {
1257589,
},
["標記至暗之夜促銷"] = {
1257590,
},
["[DNT] Summon Summoner"] = {
1257591,
},
["12.0.5 Event - Prop Hunt - Player Vehicle - Finder (Seeker) - Choice"] = {
1257656,
},
["[DNT] Door VFX, Small"] = {
1257662,
},
["Cosmetic - Beam [DNT]"] = {
1257672,
},
["[DNT] Snowroller Buff"] = {
1257683,
},
["歡呼使者"] = {
1257685,
},
["迷失在裂隙中"] = {
1257694,
1257695,
1257696,
1258078,
},
["回音復燃 - 完成"] = {
1257702,
},
["引誘泡泡"] = {
1257717,
1258038,
1258060,
1259626,
1260012,
1276710,
1284015,
1294159,
},
["蠻橫揮擊"] = {
1257723,
},
["TEST - ABUNDANCE"] = {
1257726,
},
["觸手搔癢怪"] = {
1257730,
},
["12.0.7 Event - Prop Hunt - Player Vehicle - Finder - OnEnter"] = {
1257732,
},
["[DNT] Talking Head: Major 01 - Intro"] = {
1257741,
},
["艾克索達複製品"] = {
1288866,
},
["觀察第一種解藥"] = {
1257744,
},
["核火新星"] = {
1257748,
1257751,
1257754,
},
["[DNT] Non-Player Furniture - Walking"] = {
1257749,
},
["[DNT] Non-Player Furniture - NOT Walking"] = {
1257750,
},
["專家級草藥學"] = {
1257756,
},
["專家級鍊金術"] = {
1257761,
},
["專家級鍛造"] = {
1257762,
},
["專家級工程學"] = {
1257763,
},
["[DNT] First Time Home Entry"] = {
1257764,
},
["材料遊戲 - 掩護"] = {
1257765,
},
["[DNT] First Time Home Entry Credit"] = {
1257766,
},
["專家級製皮"] = {
1257767,
},
["專家級銘文學"] = {
1257768,
},
["專家級珠寶設計"] = {
1257769,
},
["[DNT]Bubble trigger"] = {
1257773,
},
["Dragonflight Catch Up Teleport (DNT)"] = {
1257778,
},
["血肉巨怪"] = {
1257783,
1257784,
},
["[DNT] First Time Neighborhood Entry Credit"] = {
1257785,
},
["[DNT]Suck the Murloc"] = {
1257793,
},
["[DNT]Fly to bubble"] = {
1257795,
1261307,
},
["銀月城遊行"] = {
1257796,
},
["陷阱：虛無之球"] = {
1257798,
},
["孤立妖術"] = {
1257813,
},
["重型箭"] = {
1257815,
},
["Brazier Dance, Big [DNT]"] = {
1257837,
},
["先祖踐踏"] = {
1257839,
1257847,
1257853,
1257879,
},
["緬懷火炬"] = {
1257846,
},
["死靈猛擊"] = {
1257856,
},
["哨子"] = {
1257858,
},
["被詛咒的咒像"] = {
1257861,
},
["Hostile Shader [DNT]"] = {
1257865,
},
["[DNT] Choose Trap"] = {
1257866,
},
["觀察第二種解藥"] = {
1257867,
},
["觀察第三種解藥"] = {
1257868,
},
["放置甕"] = {
1257872,
},
["12.0 Devourer - LLS - Q03 - Credit: Urn Placement [DNT]"] = {
1257876,
},
["粉碎面具"] = {
1257882,
},
["[DNT]Self Vehicle Check"] = {
1257883,
},
["先祖碎擊"] = {
1257895,
},
["生成悲慟"] = {
1257902,
},
["Drink Cover (DNT)"] = {
1257907,
},
["血肉爆裂"] = {
1257908,
1257912,
},
["[DNT]How many Murloc inside"] = {
1257909,
},
["[DNT] Profession Check"] = {
1257910,
},
["[DNT]1 Murloc in bubble"] = {
1257911,
},
["[DNT]2 Murloc in bubble"] = {
1257918,
},
["血源性病原體"] = {
1257927,
},
["[DNT] Gold Enemy Stun"] = {
1257934,
},
["[DNT] 12.0 Z2 - Local 08 - Q05 - Bindings Released KC"] = {
1257935,
},
["進食！"] = {
1257937,
1264415,
},
["[DNT] Gold Enemy Flying"] = {
1257938,
},
["[DNT]10 Murloc in bubble"] = {
1257939,
},
["虛無折磨"] = {
1257940,
},
["清除血源性感染"] = {
1257941,
},
["大魔導師之觸"] = {
1257942,
1257947,
1257950,
},
["扔煤塊"] = {
1257945,
1257946,
1282650,
1282651,
},
["魔化魔像"] = {
1257949,
},
["斯穆德"] = {
1257982,
1257983,
},
["初生能量"] = {
1257984,
},
["懼枷"] = {
1257986,
},
["控制"] = {
1257999,
},
["召喚邪枝飛鷹"] = {
1258005,
},
["拉緊韁繩"] = {
1258006,
1258007,
1258008,
},
["拉升"] = {
1258010,
},
["[DNT] Runic Binding Visual"] = {
1258012,
},
["{DNT} Teleport to Foundation Hall"] = {
1258013,
},
["複誦話語"] = {
1258014,
1258051,
},
["羅亞祝福"] = {
1258017,
},
["[DNT] Accept"] = {
1258022,
},
["卡法狂熱"] = {
1258023,
},
["Incense Smoke Cloud [DNT]"] = {
1258024,
},
["[DNT]3 Murloc in bubble"] = {
1258025,
},
["[DNT]4 Murloc in bubble"] = {
1258026,
},
["[DNT]5 Murloc in bubble"] = {
1258027,
},
["[DNT]6 Murloc in bubble"] = {
1258028,
},
["[DNT]7 Murloc in bubble"] = {
1258031,
},
["[DNT]8 Murloc in bubble"] = {
1258034,
},
["[DNT]9 Murloc in bubble"] = {
1258035,
},
["[DNT] Boss 4 RP - Breath Channel"] = {
1258040,
},
["成群突襲"] = {
1258042,
1258052,
},
["[DNT] Boss 4 RP - Missile Area Units"] = {
1258048,
1258056,
},
["Carrying a Fish [DNT]"] = {
1258049,
},
["[DNT] Boss 4 RP - Stomp w/FX"] = {
1258061,
},
["War Within Catch Up Teleport Cover (DNT)"] = {
1258062,
},
["在裂隙中"] = {
1258064,
},
["[DNT] Kafanated Wyvern - Summon 01"] = {
1258066,
},
["[DNT] Kafanated Wyvern - Maintain Summons 01"] = {
1258067,
},
["[DNT] Kafanated Wyvern - Summon 02"] = {
1258069,
},
["[DNT] Kafanated Wyvern - Maintain Summons 02"] = {
1258070,
},
["Arator Teleport (DNT)"] = {
1258073,
},
["[DNT] Wyvern Anim Replacements"] = {
1258075,
},
["設定需求值"] = {
1258076,
},
["[DNT] Too Kafa Krazed"] = {
1258083,
},
["[dnt] Runic Locks Bind Idago Right Hand"] = {
1258100,
},
["[DNT] Delay While Moving - 2 sec"] = {
1258101,
},
["[DNT] Delay While Moving - 3 sec"] = {
1258102,
},
["[DNT] Delay While Moving - 1.5 sec"] = {
1258103,
},
["[DNT] Delay While Moving - 2.5 sec"] = {
1258104,
},
["[DNT] Create  Square- Area Area-Trigger"] = {
1258105,
},
["[dnt] Runic Locks Bind Idago Left Hand"] = {
1258107,
},
["敦敦之選"] = {
1258112,
},
["[dnt] Generic - ArtDualLoop - Neck Down - Looping (DAS)"] = {
1258115,
},
["[DNT]Knockback"] = {
1258116,
},
["[DNT]Tornado cosmic visual"] = {
1258117,
},
["人人為己"] = {
1258120,
},
["Housing Teleport (DNT)"] = {
1258123,
1258196,
},
["選擇的陷阱：虛無"] = {
1258124,
},
["[DNT] WTF JUST END ALREADY"] = {
1258125,
},
["選擇的陷阱：煙霧"] = {
1258126,
},
["選擇的陷阱：流沙"] = {
1258127,
},
["[DNT][No Visual]All Tornado despawn time"] = {
1258130,
},
["[DNT] Run Script to Pick Trap Delivery"] = {
1258132,
},
["[DNT] Send Event - Q0405 Complete"] = {
1258141,
},
["[DNT] Scale for Arator"] = {
1258143,
},
["Saw Content Tutorial (DNT)"] = {
1258144,
},
["三星評價"] = {
1258145,
},
["一星評價"] = {
1258146,
},
["驚懼之門"] = {
1258147,
1258157,
1258167,
},
["狂風戰輪"] = {
1258152,
},
["銘刻儀式法陣"] = {
1258151,
1258156,
},
["[DNT] Boss 1 RP Stalker Cosmetics"] = {
1258155,
},
["[DNT] Boss 1 RP Caster Cosmetics"] = {
1258165,
},
["跳躍猛擊"] = {
1258168,
1258173,
},
["生成後悔"] = {
1258175,
},
["Decline Offer (DNT)"] = {
1258182,
},
["[DNT] Boss 1 Heavy Cosmetics"] = {
1258183,
},
["Cosmetic - Generic - AttackSpecial"] = {
1258184,
},
["[DNT]Summon LT"] = {
1258185,
1258186,
},
["生成失去"] = {
1258194,
},
["Dummy Spell (DNT)"] = {
1258195,
},
["[DNT]Pop!"] = {
1258198,
},
["[DNT] - Add soup item after delay"] = {
1258203,
1258204,
},
["12.0.5 Event - Prop Hunt - Funiture - Anchor"] = {
1258208,
},
["[DNT]Boss RP Aura"] = {
1258221,
},
["邪枝妖術手杖"] = {
1258230,
1258246,
},
["別又來了"] = {
1258240,
},
["粉碎猛躍"] = {
1258260,
1258264,
1320888,
1320889,
},
["Kill Credit - Remember the Sunwell (NJS)"] = {
1258261,
},
["[DNT] Clean Up Summons"] = {
1258266,
},
["[DNT] Riding Yak - Task Complete"] = {
1258269,
},
["光盲憤怒祈福"] = {
1263721,
},
["[DNT] Overkafanated Commands"] = {
1258276,
},
["該來滑翔了！"] = {
1258280,
},
["拉升！拉升！"] = {
1258281,
},
["來個滾轉衝刺吧！"] = {
1258282,
},
["On Endeavor [DNT]"] = {
1258287,
1291589,
1310347,
},
["[DNT] Clear Trap"] = {
1258321,
},
["[DNT] Boss Emote Clear"] = {
1258322,
},
["[DNT] Send Event - Q0203 Accepted"] = {
1258335,
},
["雜物製造者"] = {
1258337,
},
["[DNT] Send Event - Q0203 Complete"] = {
1258341,
},
["逃離敦霍爾德"] = {
1258342,
1260571,
},
["[DNT] Self Ping"] = {
1258348,
},
["移除道具"] = {
1258349,
},
["Sharpen Blade [DNT]"] = {
1258350,
},
["[DNT] Bonus Event Aura - Giant Node"] = {
1258351,
1258352,
},
["移除搜尋器"] = {
1258353,
},
["[DNT] Puppet Beams"] = {
1258354,
},
["[DNT] Overkafanated Spline 01 - Alliance"] = {
1258355,
},
["[DNT] Overkafanated Spline 02 - Alliance"] = {
1258356,
},
["召喚鳴禽誘餌"] = {
1258358,
},
["開始羅亞"] = {
1258361,
1258363,
1258364,
1258368,
1261186,
1261188,
1261192,
},
["陷阱：鳴禽"] = {
1258362,
},
["[DNT] Tamed - Spline 01"] = {
1258370,
},
["[DNT] Tamed - Spline 02"] = {
1258371,
},
["[DNT] Lil' Exodar Aura Expired"] = {
1258382,
},
["返回城堡"] = {
1258383,
},
["極度感染"] = {
1258385,
},
["狂亂蛙"] = {
1258386,
1258389,
},
["精通：武具大師"] = {
1258398,
},
["歸還書籍"] = {
1258408,
1258415,
},
["聖輝閃焰指示"] = {
1258422,
},
["破甲之擊"] = {
1258435,
1277183,
},
["收割痛擊"] = {
1258438,
},
["霜禍斬擊"] = {
1258439,
1282170,
},
["不死羈絆"] = {
1258454,
1258455,
1258456,
1258457,
1277258,
},
["腐敗打擊"] = {
1258459,
1262930,
},
["蹣跚疾跑"] = {
1258473,
},
["傳送至開拓角"] = {
1258476,
},
["傳送至烈風海岸"] = {
1258484,
},
["[dnt] Channel: Shadowlava Beam to Target"] = {
1258491,
},
["Hold Barrel [DNT]"] = {
1258492,
1258497,
},
["下次鳴叫"] = {
1258493,
1258566,
},
["[DNT]Blind Ping"] = {
1258515,
},
["[DNT]Blind Trigger"] = {
1258516,
},
["[dnt] Lost Revantusk Reverse Cast - Channeled"] = {
1258517,
},
["[DNT] Bloody Explosion"] = {
1258524,
1318456,
},
["取消急救"] = {
1258532,
},
["進入虛無之尖團隊副本故事模式"] = {
1258536,
},
["召喚龍鰻"] = {
1258537,
1258538,
},
["[DNT] Channel: Infuse Area With Shadow"] = {
1258542,
},
["珍貴珠寶"] = {
1258544,
},
["[dnt] Channel: Shadow Beam to Target"] = {
1258553,
},
["Do Not use Test"] = {
1258557,
},
["[DNT] Zoom Camera"] = {
1258568,
},
["[DNT] Vehicle Ping Test"] = {
1258584,
},
["醞釀的風暴"] = {
1258587,
1258589,
1258591,
1258592,
1258767,
1258892,
},
["[dnt] Cosmetic - Generic - Attack1H - Inanimate Object - Current Target"] = {
1258600,
},
["屠殺！"] = {
1258601,
},
["[dnt] Channel Aura on Self: Hold Elaborate Shadow"] = {
1258607,
},
["強力擊退"] = {
1258613,
1271260,
1292135,
1320887,
},
["[PH] Attacker Aura - Heating Up - Tree A"] = {
1258615,
},
["格外暴躁！"] = {
1258618,
1282633,
},
["撕裂觸鬚"] = {
1258639,
1258649,
1258663,
1258789,
},
["湧動渦流"] = {
1258668,
1258669,
1258671,
1258673,
1258676,
},
["[DNT] Dundun Explodes Enemy"] = {
1258680,
},
["[DNT] Summon Callum"] = {
1258741,
},
["[DNT] Summon Imperia"] = {
1258742,
},
["[DNT] Ping Callum"] = {
1258743,
},
["[DNT] Cancel Summons Aura"] = {
1258745,
},
["爆裂汲取"] = {
1258750,
},
["[DNT] Channel: Draw Shadow Missiles from Target"] = {
1258765,
},
["南瓜發射器"] = {
1258778,
1258782,
},
["[DNT] Maintain Anais Summon"] = {
1258790,
},
["[DNT] Summon Anais"] = {
1258792,
},
["臭氣之牆"] = {
1258794,
},
["三頭猛擊"] = {
1258797,
1258799,
1264248,
1264249,
1300706,
1300707,
},
["學習戰鬥技能"] = {
1258800,
1258801,
},
["儀式火烙"] = {
1258813,
1262421,
},
["[DNT] Reevaluate Treasure Hunt Criteria"] = {
1258807,
},
["怪力碾碎"] = {
1258808,
1258809,
},
["雙子皇帝企鵝"] = {
1258810,
1258811,
},
["虛無銘文"] = {
1258818,
},
["[DNT] Kill Blingtron Summons"] = {
1258825,
},
["[DNT] Remove Control Metal"] = {
1258828,
1258835,
1258842,
},
["無情之刃"] = {
1258831,
1258833,
},
["[dnt] Death Ping - 30m (DAS)"] = {
1258841,
},
["[DNT] Flag Intro"] = {
1258848,
},
["[DNT][No visual]Tidepiercer's Rush"] = {
1258857,
},
["接納"] = {
1258861,
},
["保護聖光"] = {
1258877,
1258878,
},
["[DNT] Hold Head"] = {
1258879,
},
["死靈陷阱"] = {
1258884,
},
["泰達希爾的堅毅"] = {
1258885,
},
["諾達希爾的睿智"] = {
1258886,
},
["埃達希爾的迅捷"] = {
1258887,
},
["夏達希爾的力量"] = {
1258890,
},
["[DNT] Conversation event"] = {
1258898,
1283914,
1283915,
1283916,
1283917,
},
["地殼崩陷"] = {
1258899,
},
["汲取死亡"] = {
1258904,
},
["[DNT] Make Taplist Cast Summon"] = {
1258910,
},
["[DNT] Summon Zapgut Gland @ Eel Dest"] = {
1258933,
},
["[DNT] Ping Taplist"] = {
1258934,
1284055,
1289159,
1316939,
},
["階段轉換P2 -> P3"] = {
1258965,
},
["集中突擊"] = {
1258967,
1258972,
1272261,
1290575,
1290576,
},
["Cosmetic - ChannelCastOmni Breakable (10.x)"] = {
1258991,
},
["[dnt] Send Missiles at Target - Void Cosmic - WIP - Channeled"] = {
1258993,
},
["急墜之握"] = {
1258995,
1258996,
1258997,
1258998,
1259071,
},
["[DNT] Give Totem"] = {
1259000,
1259237,
},
["猛禽揮擊"] = {
1259003,
1259017,
1259019,
1262293,
1262343,
},
["[DNT] Test Spires of Ascension"] = {
1259022,
},
["裂隙召喚"] = {
1259023,
},
["[DNT] Step"] = {
1259024,
1259084,
1259097,
1265499,
1315750,
1315751,
1315752,
1315753,
1315754,
},
["陷阱：鳴禽之死"] = {
1259031,
},
["[DNT] Auto Attack Anim"] = {
1259032,
},
["煉獄之弧"] = {
1259047,
},
["受到庫爾吉眷顧"] = {
1259061,
},
["[DNT] Cast Necromancy Omni"] = {
1259063,
},
["[DNT] Change PDEC"] = {
1259070,
1259423,
1259462,
1286081,
1286083,
},
["[DNT] Test Plaguefall"] = {
1259072,
},
["[DNT] Test Necrotic Wake"] = {
1259074,
},
["[DNT] Test Halls of Atonement"] = {
1259075,
},
["[DNT] Test De Other Side"] = {
1259076,
},
["[DNT] Test Sanguine Depths"] = {
1259077,
},
["[DNT] Make Vulnerable"] = {
1259078,
},
["[DNT] Face Player"] = {
1259079,
},
["[DNT] Activate Object"] = {
1259082,
},
["杰德電擊！"] = {
1259087,
1259088,
},
["苦痛之儀"] = {
1259102,
},
["宇宙瘋狂裹布"] = {
1263475,
},
["[DNT] Replace Auto Attack"] = {
1259108,
},
["[DNT]Player Update Interaction"] = {
1259114,
},
["[DNT] Alnsight Cosmetic Alpha"] = {
1259121,
},
["骨裂揮擊"] = {
1259122,
},
["Start Tailoring Missile [DNT]"] = {
1259123,
},
["禮物送達！"] = {
1259131,
},
["拉出門外"] = {
1259140,
},
["最終核心"] = {
1259144,
},
["[DNT] Bunny Stacking Aura"] = {
1259150,
1260625,
1282582,
},
["Unstick Ogre (DNT)"] = {
1259151,
},
["Plans (DNT)"] = {
1259152,
},
["挑戰仲介者的險招"] = {
1259156,
},
["包裝能讓人樂開懷的禮物"] = {
1259157,
},
["[DNT] Challenge Cancel"] = {
1259159,
},
["[DNT] Control Metal Foozle"] = {
1259177,
1264203,
},
["[DNT] Puppeteered"] = {
1259178,
1260020,
1260054,
1264015,
1264284,
1265083,
},
["[DNT] Q02 A+B Complete"] = {
1259179,
},
["巨魔「頭錘」"] = {
1259180,
},
["哈拉尼爾 - 同盟種族 - 無坐騎"] = {
1259181,
},
["Destroy Envelope (DNT)"] = {
1259191,
},
["龍族巢穴床"] = {
1259195,
},
["[DNT] Fatal Strike - Knockback"] = {
1259203,
},
["階段轉換P4失敗狀態"] = {
1259204,
},
["小杰德急衝"] = {
1259206,
},
["相位跋涉"] = {
1259207,
},
["Highlight Whirling Surge (DNT)"] = {
1259208,
},
["魔化重生"] = {
1259209,
},
["召喚神聖球體"] = {
1259211,
},
["Highlight Surge Forward (DNT)"] = {
1259214,
},
["Highlight Skyward Ascent (DNT)"] = {
1259215,
},
["[DNT] Fatal Strike - Jump Charge"] = {
1259217,
},
["[DNT] Fatal Strike - Jump Charge 02"] = {
1259219,
},
["取得納爾丁頭顱"] = {
1259222,
},
["冰川守護"] = {
1259223,
},
["Generic - No Healing Passive"] = {
1259224,
},
["專注守護"] = {
1259226,
1259254,
1259256,
1259279,
1259288,
},
["沃卓肯市集帳篷"] = {
1259233,
},
["龍族圓地毯"] = {
1259247,
},
["進入相位B"] = {
1259248,
},
["在相位B"] = {
1259249,
},
["[dnt] Boss Pull Ping AoE Ping (DAS)"] = {
1259250,
},
["在相位C"] = {
1259258,
},
["進入相位C"] = {
1259259,
},
["虛無潰爛傷口"] = {
1259260,
1259402,
},
["在相位D"] = {
1259261,
},
["進入相位D"] = {
1259262,
},
["意外破綻"] = {
1259278,
},
["Portal to the Isle of Thunder [DNT]"] = {
1259281,
},
["[DNT] Grant Item"] = {
1259282,
1299787,
},
["世界之魂的恐懼"] = {
1259283,
},
["Wind Cast [DNT]"] = {
1259285,
},
["緩慢恢復"] = {
1259287,
},
["[DNT]Vehicle Tracking Aura"] = {
1259295,
1259296,
},
["午夜之球"] = {
1259298,
},
["裂隙行者的誘惑"] = {
1259317,
},
["星界區域"] = {
1259329,
},
["[DNT] Ready State Anim"] = {
1259346,
},
["[DNT] Ping Zul'jarra Encounter Complete RP"] = {
1259350,
},
["[DNT] Summon Podlings"] = {
1259358,
},
["大型苔石"] = {
1259363,
1259366,
1266200,
},
["沃卓肯鑲金王座"] = {
1259369,
},
["[DNT] Transform: Knight Anais"] = {
1259383,
},
["沃卓肯柵欄"] = {
1259384,
},
["沃卓肯欄杆柱"] = {
1259386,
},
["薩爪祖斯望遠鏡"] = {
1259404,
},
["添加削切"] = {
1259415,
},
["窒息纏繞"] = {
1259418,
1259419,
1259425,
1259426,
},
["[DNT] TESTER SPELL"] = {
1259420,
},
["藍龍軍團文獻"] = {
1259422,
},
["冰霜人形"] = {
1259424,
},
["一堆被偷的貨物"] = {
1259427,
},
["紅龍軍團文獻"] = {
1259429,
},
["綠龍軍團文獻"] = {
1259433,
},
["[DNT] Create Icy Patch"] = {
1259437,
},
["沃卓肯條紋桶"] = {
1259441,
},
["跳過茶"] = {
1259447,
},
["[DNT] Sense Callum"] = {
1259450,
},
["沃卓肯儲物箱"] = {
1259451,
},
["受害者低生命力"] = {
1259453,
},
["溜冰場"] = {
1259456,
},
["找到破綻"] = {
1259457,
},
["家具"] = {
1259458,
},
["長型沃卓肯儲物箱"] = {
1259461,
},
["[DNT] Imperia Teleport Away"] = {
1259463,
},
["[DNT] Transform: Void Teleport"] = {
1259464,
},
["高度刺激"] = {
1259465,
},
["[DNT] Mail Countdown"] = {
1259470,
},
["天空裂片懇求"] = {
1259475,
1259476,
},
["快速行動"] = {
1259480,
},
["龍骨骰子"] = {
1259481,
},
["[PH] Summon Attacker Red (Ice)"] = {
1259490,
},
["高級決鬥者"] = {
1259498,
},
["暴力強音"] = {
1259499,
},
["Play RTC: CH 1 Q02 Lady Liadrin and Lothemar (RRN) OLD DONT USE"] = {
1259501,
},
["Play RTC: CH 1 Q03 The Snakes Retreat (RRN)"] = {
1259505,
},
["Prop Hunt - Get Furniture - [Planter]"] = {
1259507,
1259509,
},
["Prop Hunt - Get Furniture - [BE Table 06]"] = {
1259510,
},
["Prop Hunt - Get Furniture - [BE Table 01]"] = {
1259511,
},
["Prop Hunt - Get Furniture - [Chest]"] = {
1259512,
},
["Prop Hunt - Get Furniture - [Easel]"] = {
1259513,
},
["Prop Hunt - Get Furniture - [Chair]"] = {
1259514,
},
["Prop Hunt - Get Furniture - [Bench]"] = {
1259515,
1259524,
},
["Prop Hunt - Get Furniture - [Chaise]"] = {
1259516,
},
["Prop Hunt - Get Furniture - [Brazier]"] = {
1259517,
},
["Prop Hunt - Get Furniture - [Beanbag]"] = {
1259519,
},
["Prop Hunt - Get Furniture - [Book Stack]"] = {
1259520,
},
["Prop Hunt - Get Furniture - [Magic Bauble]"] = {
1259521,
},
["Prop Hunt - Get Furniture - [Storage Bag]"] = {
1259522,
},
["Prop Hunt - Get Furniture - [Stool]"] = {
1259523,
},
["Prop Hunt - Get Furniture - [Harp]"] = {
1259525,
},
["Prop Hunt - Get Furniture - [BLANK]"] = {
1259526,
1259527,
1259528,
1259571,
1259572,
1259573,
1259574,
1259575,
1259576,
1259577,
1259578,
1259579,
1259580,
1259581,
1259582,
1259583,
1259584,
1259585,
1259586,
1259587,
1259588,
1259589,
1259590,
1259592,
1259593,
1259594,
1259595,
1259596,
1259597,
1259598,
1259599,
1259600,
1259601,
1259602,
1259603,
1259604,
1259605,
1259606,
1259607,
1259608,
1259609,
1259610,
},
["Prop Hunt - Get Furniture - BE Grapes"] = {
1259529,
},
["Prop Hunt - Get Furniture - BE Wine Flute]"] = {
1259530,
},
["Prop Hunt - Get Furniture - BE Food Platter"] = {
1259531,
},
["Prop Hunt - Get Furniture - BE Dessert Platter"] = {
1259532,
},
["Prop Hunt - Get Furniture - BE Pitcher"] = {
1259533,
},
["Prop Hunt - Get Furniture - BE Bottle"] = {
1259534,
},
["Prop Hunt - Get Furniture - BE Candelabra"] = {
1259535,
},
["Prop Hunt - Get Furniture - BE Candle"] = {
1259536,
},
["Prop Hunt - Get Furniture - [BE Pillow]"] = {
1259537,
},
["Prop Hunt - Get Furniture - [BE Incense Burner]"] = {
1259538,
},
["Prop Hunt - Get Furniture - [BE Lantern]"] = {
1259539,
},
["Prop Hunt - Get Furniture - [BE Hourglass]"] = {
1259540,
},
["Prop Hunt - Get Furniture - [BE Scroll]"] = {
1259541,
},
["Prop Hunt - Get Furniture - [BE Scroll Stack]"] = {
1259542,
},
["Prop Hunt - Get Furniture - [BE Paint Pot]"] = {
1259543,
},
["Prop Hunt - Get Furniture - [BE Barrel]"] = {
1259544,
},
["Prop Hunt - Get Furniture - [BE Storage Jar]"] = {
1259545,
},
["Prop Hunt - Get Furniture - [BE Storage Jar 2]"] = {
1259546,
},
["Prop Hunt - Get Furniture - [BE Sack]"] = {
1259547,
},
["Prop Hunt - Get Furniture - [BE Sundial]"] = {
1259548,
},
["Prop Hunt - Get Furniture - [BE Book Row]"] = {
1259549,
},
["法術書"] = {
1259550,
},
["Prop Hunt - Get Furniture - [NB Bottle]"] = {
1259551,
},
["Prop Hunt - Get Furniture - [NB Basket]"] = {
1259552,
},
["Prop Hunt - Get Furniture - [NB Basket 2]"] = {
1259553,
},
["Prop Hunt - Get Furniture - [NB Spellbook 2]"] = {
1259554,
},
["Prop Hunt - Get Furniture - [NB Book Pile]"] = {
1259555,
},
["Prop Hunt - Get Furniture - [NB Candy Jar]"] = {
1259556,
},
["Prop Hunt - Get Furniture - [NB Centerpiece]"] = {
1259557,
},
["Prop Hunt - Get Furniture - [NB Fence Post]"] = {
1259558,
},
["Prop Hunt - Get Furniture - [NB Floor Pillow]"] = {
1259559,
},
["Prop Hunt - Get Furniture - [NB Pastry]"] = {
1259560,
},
["Prop Hunt - Get Furniture - [NB Fruit Basket]"] = {
1259561,
},
["Prop Hunt - Get Furniture - [NB Harp]"] = {
1259562,
},
["Prop Hunt - Get Furniture - [NB Jewelry Box]"] = {
1259563,
},
["Prop Hunt - Get Furniture - [NB Lantern]"] = {
1259564,
},
["Prop Hunt - Get Furniture - [NB Platter]"] = {
1259565,
},
["Prop Hunt - Get Furniture - [NB Scrollbag]"] = {
1259566,
},
["Prop Hunt - Get Furniture - [NB Wine Cask]"] = {
1259567,
},
["捉迷藏 - 取得家具 - [血精靈玻璃燈]"] = {
1259568,
},
["捉迷藏 - 取得家具 - [血精靈煮菜鍋]"] = {
1259569,
},
["捉迷藏 - 取得家具 - [空的工具箱]"] = {
1259570,
},
["致命追擊"] = {
1259612,
1259613,
1259614,
},
["宇宙擴張"] = {
1259616,
1260022,
1260023,
1260075,
},
["吞食防護"] = {
1259620,
},
["變形術訓練魔棒"] = {
1259625,
},
["[DNT]Bubble of Reclamation"] = {
1259627,
1259628,
1259629,
1261308,
},
["天譴領主提朗紐斯"] = {
1259634,
},
["逃走的俘虜"] = {
1259637,
},
["[DNT] Magnetic Object Turn-in Self-Ping"] = {
1259639,
},
["[DNT] Magnetic Object Grant Credit"] = {
1259640,
},
["[DNT] Magnetic Object Deposit Visual"] = {
1259643,
},
["超凡皇家燒烤"] = {
1259654,
},
["薩拉斯魚排"] = {
1259655,
},
["礫石溫泉澡盆"] = {
1259673,
},
["生鏽螺栓長椅"] = {
1259675,
},
["伐木輪儲藏箱"] = {
1259681,
},
["迴旋虛無"] = {
1259685,
},
["甦醒機械靜止艙複製品"] = {
1259690,
},
["進入現實"] = {
1259711,
},
["多恩諾加吊掛燭台"] = {
1259715,
},
["Play RTC: Ch 1 Q08 Zul'jarra Brings Down the Wind (DNT)"] = {
1259717,
},
["日祝弩砲"] = {
1259720,
},
["花俏哥布林燈串"] = {
1259724,
},
["與安妮外出"] = {
1259760,
1259763,
},
["與安妮一起抵達瀑布"] = {
1259770,
},
["轟隆荒地鑽探艙複製品"] = {
1259778,
},
["熔爐地市場貨箱"] = {
1259784,
},
["騎乘沙池馬"] = {
1259787,
},
["盾牌重擊"] = {
1259788,
},
["燒焦的樹"] = {
1259793,
},
["多恩諾加書架"] = {
1259796,
},
["[DNT] Rally the Shadowguard"] = {
1259798,
1259800,
},
["酒莊儲藏箱"] = {
1259805,
},
["Periodic Attack (DNT)"] = {
1259806,
},
["第1幕測試準備"] = {
1259808,
},
["[DNT] Tree - Alive"] = {
1259809,
},
["艾恩之觸狂亂"] = {
1259814,
1259819,
},
["芙林桌子"] = {
1259818,
},
["有動靜的地表"] = {
1259820,
},
["[DNT]Despawn Timer"] = {
1259828,
},
["[DNT] Summon Pinata"] = {
1259835,
},
["[DNT] Pinata Timer"] = {
1259836,
},
["[DNT] Sling-a-ma-jig Aura Maintain"] = {
1259837,
},
["白銀幻象"] = {
1259851,
},
["[DNT] Challenge 01 Tracking"] = {
1259868,
},
["[DNT] Challenge 02 Tracking"] = {
1259871,
},
["[DNT] Challenge 03 Tracking"] = {
1259873,
},
["[DNT] Challenge 04 Tracking"] = {
1259874,
},
["[DNT] Challenge 05 Tracking"] = {
1259875,
},
["[DNT] Challenge 06 Tracking"] = {
1259877,
},
["[DNT] Challenge 07 Tracking"] = {
1259878,
},
["[DNT] Challenge 08 Tracking"] = {
1259879,
},
["[DNT] Challenge 09 Tracking"] = {
1259880,
},
["[DNT] Challenge 10 Tracking"] = {
1259881,
},
["儀式鼓"] = {
1259882,
1262900,
},
["刺梅汁"] = {
1259899,
1259926,
},
["[DNT] Teleport to Zuldazar"] = {
1259916,
},
["[DNT] Teleport to Zim'Torga"] = {
1259920,
},
["[DNT] Teleport to Har'koa"] = {
1259924,
},
["Channel: Cosmic Void Breath [DNT]"] = {
1259927,
1259929,
1259931,
},
["Channel: Cosmic Void [DNT]"] = {
1259930,
},
["卡多雷長笛"] = {
1259933,
1259934,
},
["穩定的秘法水晶"] = {
1259935,
},
["挑戰模式開始"] = {
1259952,
},
["秘法特技"] = {
1259978,
},
["[DNT] Air Control"] = {
1259982,
},
["Trigger Wrathion (DNT)"] = {
1259996,
},
["阿爾加柵欄"] = {
1260005,
},
["與安妮進行烹飪談話"] = {
1260006,
},
["[DNT]Fortune's Waving Cat Expired"] = {
1260009,
},
["Prop Hunt - Player Aura - Player - Detect Hider (Practice)"] = {
1260011,
},
["Cheer Ani On EAB - [DNT]"] = {
1260016,
},
["為安妮歡呼"] = {
1260017,
},
["加速追擊"] = {
1260021,
},
["[DNT][No Visual]Cancel Aura"] = {
1260025,
},
["[DNT] Personal Phase Aura - Mor'duun Fight"] = {
1260032,
},
["阿爾加欄杆柱"] = {
1260044,
},
["[DNT] Level 80 Skip"] = {
1260045,
},
["原初怒吼"] = {
1260046,
1260052,
},
["[DNT] Coiling Suffication - Blocker"] = {
1260047,
},
["[DNT] Stay Awhile Aura"] = {
1260049,
1277522,
1277524,
},
["[DNT] Phase 1 Skip"] = {
1260051,
},
["Ani Jump [DNT]"] = {
1260056,
},
["[DNT] Netherstorm Horde Dresser"] = {
1260074,
},
["[DNT] Netherstorm Horde Chest"] = {
1260077,
},
["[DNT] Netherstorm Horde Crate"] = {
1260078,
},
["光盾之花"] = {
1260084,
1260195,
},
["[DNT]Tidepiercer's Rush"] = {
1260085,
},
["[DNT] Netherstorm Horde Barrel"] = {
1260087,
},
["裂隙災變"] = {
1260088,
1260247,
1263843,
},
["[DNT] Caught Creature - Cosmetic Aura"] = {
1260090,
1294678,
},
["八角形赭石窗戶"] = {
1260096,
},
["[DNT] Event Delay Push"] = {
1260098,
1260099,
},
["剛達加茲分枝燭臺"] = {
1260172,
},
["不穩定的強化"] = {
1260173,
},
["[DNT] Drink Potion"] = {
1260211,
1260232,
1265375,
},
["多恩諾加框裝地毯"] = {
1260215,
},
["[DNT] Air Control - Brake"] = {
1260231,
},
["好戰者的臨機應變"] = {
1260237,
},
["取回飾品"] = {
1260239,
},
["取回力量"] = {
1260245,
1260302,
},
["好戰者的特質"] = {
1260249,
},
["呼吸量表 - 降低"] = {
1260252,
1293688,
},
["呼吸量表 - 提高"] = {
1260253,
},
["無冕者的染血帳本"] = {
1260257,
1260258,
},
["靈感灰燼"] = {
1260272,
},
["以食人妖的身分體驗歷史"] = {
1260305,
1261150,
1281859,
1281860,
},
["傳送瑪納晶"] = {
1260310,
},
["傳送梵塔晶"] = {
1260311,
},
["Dummy - Consume Reagents [DNT]"] = {
1260314,
1260496,
},
["太重，踹不走"] = {
1260315,
},
["延展橡皮！"] = {
1260317,
1260318,
1260486,
1260570,
},
["幽坑城豆袋椅"] = {
1260326,
},
["角斑馬條紋地毯"] = {
1260328,
},
["[DNT] Boss Corpse Phase Shift"] = {
1260329,
},
["沃卓肯綻放果拼盤"] = {
1260331,
},
["[DNT] Netherstorm Horde Wagon"] = {
1260332,
},
["麋牛肋排拼盤"] = {
1260333,
},
["焦糖薄荷麵盤"] = {
1260334,
},
["[DNT] Air Control - Forward Nudge"] = {
1260336,
},
["波拉勒斯風龍蝦拼盤"] = {
1260337,
},
["關閉的原子校準器"] = {
1260349,
},
["地精特斯拉超級線圈"] = {
1260352,
},
["[DNT] Cancel sit in bench vehicle"] = {
1260357,
},
["蠕行"] = {
1260358,
},
["肺部全滿"] = {
1260411,
},
["機械岡迷你人工太陽"] = {
1260425,
},
["升至水面！"] = {
1260426,
},
["次元斬"] = {
1260427,
1260482,
1260506,
1260513,
},
["[DNT] Ritual Teleport - Interact"] = {
1260428,
},
["神聖苛求"] = {
1260429,
},
["[DNT] Ritual Teleport - Apply Root + Stun"] = {
1260430,
},
["[DNT] Ritual Teleport - Teleport"] = {
1260431,
1260471,
},
["[DNT] Ritual Teleport - Maintain Summon"] = {
1260434,
},
["[DNT] Ritual Teleport - Ride Vehicle, Reverse Cast"] = {
1260435,
},
["[DNT] Ritual Teleport - Ride Vehicle, Aura"] = {
1260436,
},
["[DNT] Ritual Teleport - Summon"] = {
1260442,
},
["[DNT] Ritual Teleport - Cancel All + Teleport"] = {
1260447,
},
["[DNT]Water Higher"] = {
1260457,
},
["紅色達薩亞洛地毯"] = {
1260458,
},
["[DNT] Ritual Teleport - Maintain Vis on Passenger"] = {
1260466,
},
["[DNT] Ritual Teleport - Shortsighted Darkness"] = {
1260467,
},
["[DNT] Ritual Teleport - Cancel All"] = {
1260472,
},
["[DNT] Chisel Bunny Cosmetic"] = {
1260473,
},
["[DNT] Ritual Teleport - Take Chisel, AICast"] = {
1260474,
},
["贊庫爾掛毯"] = {
1260475,
},
["接受贈禮"] = {
1260476,
},
["奧姆里克的返回裝置"] = {
1260477,
},
["[DNT] Sling-a-ma-jig Aura Cancel"] = {
1260479,
},
["[DNT] Fling Enemy Visual"] = {
1260481,
1260488,
1260573,
},
["贊達拉儀式鼓"] = {
1260485,
},
["Squishable Stompable Aura [DNT]"] = {
1260489,
},
["贊達拉顱火油燈"] = {
1260492,
},
["[DNT] Callum Conditional Name"] = {
1260493,
},
["Purple Smoke Bubbly [DNT]"] = {
1260499,
},
["Flag Tracking Quest and Push Loot [DNT]"] = {
1260500,
},
["小型伯昂撒姆第面具"] = {
1260501,
},
["祖達薩欄杆柱"] = {
1260508,
},
["靈泉"] = {
1260511,
1260565,
1260670,
1260677,
1260680,
},
["[DNT] Teleport to Durnholde"] = {
1260521,
},
["[DNT]Wind Orb Controller"] = {
1260563,
},
["祖達薩柵欄"] = {
1260564,
},
["虹吸之風"] = {
1260569,
1260572,
1260594,
},
["黃金贊達拉桌子"] = {
1260577,
},
["[DNT] Talking Head: Scenario C1 S4"] = {
1260580,
},
["[DNT]Show Energy"] = {
1260582,
},
["波拉勒斯桶子"] = {
1260583,
},
["貓咪猛抓"] = {
1260589,
},
["聖輝之羽"] = {
1260615,
},
["普勞德摩爾船運木箱"] = {
1260593,
},
["波拉勒斯書架"] = {
1260596,
},
["冰雪快遞！"] = {
1260598,
},
["[DNT] Leona Returns"] = {
1260613,
},
["魔焰齊射"] = {
1260616,
},
["強化醉仙緩勁"] = {
1260619,
},
["正在解鎖控制臺…"] = {
1260622,
},
["[DNT] Set Worldstate value"] = {
1260623,
},
["幽濺懼鱗"] = {
1263141,
1263332,
},
["[DNT]Wind Gauntlet Off Visual Spell"] = {
1260629,
},
["邪枝矯捷"] = {
1260631,
},
["圖騰之勢"] = {
1260644,
},
["地精猛踢擊退光環"] = {
1260646,
},
["Gnome Punter Knockback Aura 01"] = {
1260649,
},
["[DNT] Teleport to MyPoint"] = {
1260658,
},
["[DNT] Gnome Punter Knockback Aura 02 - Knockback"] = {
1260662,
},
["[DNT] Holiday Pole Visual"] = {
1260665,
},
["製作完美雪球"] = {
1260672,
},
["炎之宇宙"] = {
1260673,
},
["薩拉塔斯"] = {
1260687,
},
["布瑞納丹砂輪機"] = {
1260691,
},
["斯陀頌恩爐子"] = {
1260692,
},
["蘇拉瑪爾柵欄"] = {
1260693,
},
["[DNT] Ritual Circle Drawing - 01"] = {
1260694,
},
["蘇拉瑪爾欄杆柱"] = {
1260695,
},
["[DNT] Ritual Circle Drawing 01"] = {
1260696,
},
["[DNT] Portal Bunny Cosmetic"] = {
1260697,
},
["牛頭人湯鍋"] = {
1260698,
},
["穿過"] = {
1260699,
},
["蘇拉瑪爾隔離室"] = {
1260700,
},
["刃多雷靈魂"] = {
1260702,
},
["(DNT) Summon Valeera For 10 Seconds"] = {
1260703,
},
["牛頭人儲藏箱"] = {
1260704,
},
["[DNT] Shadow Chisel"] = {
1260706,
},
["暗影之鑿"] = {
1260707,
},
["[DNT] Q02ab Accepted"] = {
1260708,
},
["有桌巾的蘇拉瑪爾方形桌"] = {
1260711,
},
["[DNT] DEV - 12.0 Z2 Campaign NOT Complete"] = {
1260717,
},
["夜裔珠寶匠桌子"] = {
1260719,
},
["蘇拉瑪爾儲物箱"] = {
1260730,
},
["蘇拉瑪爾衣櫃"] = {
1260737,
},
["[DNT] Jump Charge, Shadow"] = {
1260739,
},
["[DNT] Jump Charge, Orin"] = {
1260740,
},
["[DNT] Teleport to Deepholme"] = {
1260749,
},
["惡夢連連"] = {
1260751,
},
["哈拉尼爾孩童"] = {
1260756,
},
["幽影蘇拉瑪爾窗戶"] = {
1260757,
},
["哈拉尼爾孩童 - 取消光環"] = {
1260759,
},
["牛頭人皮革柵欄"] = {
1260762,
},
["[DNT] Scene Blocker"] = {
1260764,
},
["牛頭人欄杆柱"] = {
1260765,
},
["繪製符文"] = {
1260767,
},
["[DNT] Void Rift Opens"] = {
1260768,
},
["夏多雷露天帳篷"] = {
1260769,
},
["Random Choice - Hard [DNT]"] = {
1260772,
},
["Random Choice - Nightmare [DNT]"] = {
1260773,
},
["夏多雷圓形地毯"] = {
1260774,
},
["Slingshot - Generic"] = {
1260775,
},
["潛獵者的鋸齒"] = {
1260776,
},
["[DNT] Cosmetic - Fake Combat"] = {
1260782,
1260791,
1260804,
1260807,
1260817,
},
["RPE - Return (DNT)"] = {
1260794,
},
["[DNT] Void Swirls and Precast Hand"] = {
1260812,
},
["[DNT] Remove Item - A Tattered Ball"] = {
1260822,
},
["陷阱：虛無之球[原版]"] = {
1260825,
},
["[DNT] 12.0 Dungeon - Windrunner Spire - Sound Squisher"] = {
1260834,
1283555,
1284737,
1286560,
1297944,
1311114,
},
["Dissolve [DNT]"] = {
1260836,
1284983,
1285064,
},
["深淵之雨"] = {
1260837,
},
["[DNT] Quest Turn In"] = {
1260840,
1285907,
},
["[DNT] Cosmetic - Loa Dissolve In"] = {
1260844,
1292363,
},
["[DNT] Cosmetic - Loa Dissolve Out"] = {
1260854,
},
["Teleport Hakkar (DNT)"] = {
1260858,
1262419,
},
["[DNT] Cosmetic - Loa Channeling"] = {
1260863,
},
["超強勁冬季衝擊器"] = {
1262048,
},
["[DNT] Cosmetic - Mor'duun Dies"] = {
1260872,
1260885,
1285192,
},
["Prop Hunt Power Up Visual: Speed"] = {
1260873,
},
["原初催化"] = {
1260874,
1260880,
},
["[DNT] Teleport to Echo Isles"] = {
1260921,
},
["Summon Add 04"] = {
1260982,
1260983,
},
["[DNT] Name and Ranged Weapon Override: Ferocious Pitfighter"] = {
1260986,
},
["[DNT] Infused"] = {
1260989,
},
["怪獸增益效果"] = {
1261009,
},
["薩哈達爾增益效果"] = {
1261010,
},
["飛舞荊棘"] = {
1261011,
1261015,
},
["階段轉換無"] = {
1261012,
1295074,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Untripped (Hufton)"] = {
1261020,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Tripped (Hufton)"] = {
1261021,
},
["Bash Tree (DNT)"] = {
1261024,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 14: Interact, Untripped (Hufton)"] = {
1261033,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 14: Interact, Tripped (Hufton)"] = {
1261034,
},
["[DNT] Mod Scale + Base"] = {
1261035,
},
["[DNT] Remove Item - A Lost Hunting Knife"] = {
1261037,
},
["亂放的珍品"] = {
1261039,
},
["哈拉尼爾獵人"] = {
1261041,
},
["哈拉尼爾獵人 - 取消光環"] = {
1261042,
},
["無條件崇拜"] = {
1261043,
1261163,
1261164,
1261172,
1261178,
1261206,
1261207,
1261208,
1261209,
1261210,
1261211,
1261212,
1261213,
1261397,
1261398,
1261399,
1261400,
1261401,
1261402,
1261403,
1261404,
1261405,
1266791,
1266792,
1266793,
1266794,
},
["暖身運動"] = {
1261048,
},
["自由揮灑"] = {
1261049,
},
["強力動能"] = {
1261050,
},
["戰術優勢"] = {
1261051,
1261185,
},
["[DNT] Ramparts are Vulnerable Scene"] = {
1261055,
1284939,
},
["碾碎連擊"] = {
1261056,
1261189,
},
["精通戰術大師"] = {
1261057,
1261216,
},
["捶打軟化"] = {
1261061,
1261220,
},
["小羅亞"] = {
1261072,
1276972,
},
["無冕者的鍊金寶典"] = {
1261073,
1261074,
},
["無冕者的欺敵手冊"] = {
1261076,
1261077,
},
["Etheric Victory [DNT]"] = {
1261078,
},
["注能裂片"] = {
1261080,
},
["集中拋光"] = {
1261082,
},
["哈拉尼爾長老"] = {
1261095,
},
["魔寵同調"] = {
1261106,
},
["內在聖光"] = {
1261111,
1261113,
1261159,
},
["哈拉尼爾長老 - 取消光環"] = {
1261121,
},
["[DNT] Remove Item - A Rolled-Up Pillow"] = {
1261152,
},
["[DNT] Gift of the Cycle - Treasure Tracking"] = {
1261157,
},
["遠距傳送"] = {
1261162,
},
["[DNT] Challenge 02 Visual"] = {
1261170,
},
["黏稠之腿"] = {
1261184,
},
["[DNT] Cancel Scenes"] = {
1261187,
},
["午夜之球 - 競速中"] = {
1261214,
},
["RP Chat Bubble on Dezco [DNT]"] = {
1261225,
},
["RP Chat Bubble on Faol [DNT]"] = {
1261226,
},
["[DNT] Void Dragon Stomp"] = {
1261228,
},
["野火砲擊"] = {
1261229,
},
["熊貓人鍊金師的反擊"] = {
1261233,
},
["熊貓人壁爐"] = {
1261234,
},
["熊貓人信號火盆"] = {
1261235,
},
["半丘烹調鍋"] = {
1261236,
},
["吊掛紙燈籠"] = {
1261237,
},
["熊貓人木桌"] = {
1261238,
},
["熊貓人方形桌"] = {
1261239,
},
["幸運旅人的長椅"] = {
1261240,
},
["博學行者的書架"] = {
1261241,
},
["玉廟庭龍噴泉"] = {
1261242,
},
["熊貓人石牆"] = {
1261243,
},
["熊貓人石樁"] = {
1261244,
},
["寂靜峰帳篷"] = {
1261245,
},
["睿智熊貓人的床"] = {
1261248,
},
["熊貓人漫步地毯"] = {
1261250,
},
["吉爾尼斯大鍋"] = {
1261255,
},
["吉爾尼斯乾草叉"] = {
1261256,
},
["吉爾尼斯問題解決者"] = {
1261258,
},
["吉爾尼斯木桌"] = {
1261259,
},
["黑暗之儀"] = {
1261260,
},
["風箱打氣"] = {
1261261,
},
["[DNT] Sideras Name Replace"] = {
1261263,
},
["吉爾尼斯搖椅"] = {
1261278,
},
["鏟起"] = {
1261280,
},
["[dnt] Kifaan Uses Tracking Device"] = {
1261285,
},
["吉爾尼斯壁架"] = {
1261288,
},
["[DNT]Add 1 murloc to bubble"] = {
1261290,
},
["[DNT] Shadow Chisel Impact"] = {
1261297,
},
["煙霧燭台"] = {
1261305,
},
["束縛孢子"] = {
1261309,
},
["[DNT] Name Override: Mischievous Shadow"] = {
1261311,
},
["加弗羅斯"] = {
1261312,
},
["瑟威奇遠征帳篷"] = {
1261317,
},
["[DNT] Orin Phase Shift"] = {
1261318,
},
["賜予神聖死亡命令"] = {
1261321,
},
["達拉然符能鐵砧"] = {
1261327,
},
["[DNT]  Teleport - Red Visual"] = {
1261328,
},
["德萊尼立體投像座"] = {
1261331,
},
["宇宙傳送門"] = {
1261339,
},
["德萊尼立體投像器"] = {
1261340,
},
["流放者青銅旗幟"] = {
1261347,
},
["Forbidden Reach Endeavor [DNT]"] = {
1261354,
},
["德萊尼水晶熔爐"] = {
1261359,
},
["[DNT] Challenge 03 Slow"] = {
1261365,
},
["Eversong Woods Endeavor [DNT]"] = {
1261380,
},
["德萊尼鐵匠的鐵砧"] = {
1261383,
},
["[DNT] xxSummon Square Area"] = {
1261394,
},
["Kun Lai Endeavor [DNT]"] = {
1261410,
},
["[DNT] Challenge 04 Throw Fruit"] = {
1261415,
1261455,
1261456,
1261457,
1261458,
1261654,
1261670,
},
["Mechagon Endeavor [DNT]"] = {
1261417,
},
["[DNT] Cosmetic Aura - Fish Basket"] = {
1261418,
},
["Trophy (DNT)"] = {
1261421,
},
["Faction Override - Alliance to Horde (DNT)"] = {
1261424,
1286351,
},
["Isle of Quel'Danas - Environment Set Default"] = {
1261426,
},
["Isle of Quel'Danas - Environment Set 00"] = {
1261427,
},
["Wand Sheath [DNT]"] = {
1261430,
},
["Isle of Quel'Danas - Environment Set 01"] = {
1261431,
},
["Isle of Quel'Danas - Environment Set 02"] = {
1261432,
},
["[DNT]  Teleport - Green Visual"] = {
1261433,
},
["Isle of Quel'Danas - Environment Set 03"] = {
1261434,
},
["Isle of Quel'Danas - Environment Set 04"] = {
1261435,
},
["[DNT]  Teleport - Orange Visual"] = {
1261441,
},
["美味燉肉"] = {
1261445,
},
["[DNT]  Teleport - Purple Visual"] = {
1261447,
},
["採集葡萄"] = {
1261453,
},
["[DNT] RP Approach - Clone Attack"] = {
1261454,
1261472,
},
["地區"] = {
1261461,
1261462,
},
["[DNT] Summon Leona Q02"] = {
1261463,
1261464,
},
["蓋緊的黑色藥水"] = {
1261495,
},
["[DNT] Channeling Ritual"] = {
1261496,
},
["影爐燭台"] = {
1261497,
},
["鋼鐵鐵爐堡紋章"] = {
1261499,
},
["提里斯法空洞營火"] = {
1261501,
},
["地精蒸汽動力床"] = {
1261504,
},
["黑鐵桌鋸"] = {
1261509,
},
["Phased (DNT)"] = {
1261512,
},
["[DNT] Clean Up Corpses"] = {
1261519,
},
["阿曼尼正義"] = {
1261520,
1261522,
},
["Race Completed [DNT]"] = {
1261521,
},
["聖光執法者"] = {
1261525,
},
["[DNT] Race Completed"] = {
1261526,
},
["Phase- Never (DNT)"] = {
1261534,
},
["破礦者"] = {
1261540,
1261546,
1261966,
1275695,
1277170,
1278276,
},
["布瑞爾棺蓋"] = {
1261549,
},
["茉艾拉之光"] = {
1261563,
},
["卓越蝕星蔽月"] = {
1261564,
1261565,
1261566,
},
["布瑞爾棺材"] = {
1261572,
},
["[DNT] Teleport - Creature VFX"] = {
1261574,
},
["Convo Start (DNT)"] = {
1261578,
},
["卡拉諾斯書架"] = {
1261587,
},
["速終之息"] = {
1261589,
},
["鐵爐堡木桌"] = {
1261644,
},
["[DNT] Bubble Cosmetic"] = {
1261649,
},
["剪除陰影"] = {
1261655,
},
["鐵爐堡水晶燈"] = {
1261659,
},
["加入儀式地點佇列：語者之憩"] = {
1261662,
},
["召喚風蛇"] = {
1261666,
},
["黑石路燈"] = {
1261667,
},
["離開儀式地點"] = {
1261669,
1265465,
1265782,
1272259,
1290794,
},
["洛克莫丹熊皮地毯"] = {
1261672,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
1261675,
},
["[DNT] Lasher Spawn Buff Lockout"] = {
1261678,
},
["Tithe"] = {
1261682,
1333161,
1333164,
1333172,
},
["[DNT] Infinite Knowledge"] = {
1261683,
},
["[DNT] Interact - Witherbark Boat"] = {
1261685,
},
["[DNT] Teleport Sickness Error Message"] = {
1261686,
},
["長者高地地毯"] = {
1261688,
},
["解繞"] = {
1261693,
},
["[DNT] Maintain Summon Rope Drop"] = {
1261694,
},
["矮人區旌旗"] = {
1261695,
},
["[DNT] Boat Vheicle - Spawn Visual"] = {
1261709,
},
["[DNT] Arcane Rope"] = {
1261711,
},
["[DNT] Tossing"] = {
1261712,
},
["[DNT] Summon Rope Drop"] = {
1261716,
},
["[DNT] Boat Vehicle - Movement"] = {
1261717,
1261786,
},
["銀月城宮廷名望"] = {
1261718,
},
["加入鐵砧"] = {
1261721,
1266380,
1266399,
1266412,
},
["[DNT] Take Shortcut pt 1"] = {
1261725,
},
["[DNT] Take Shortcut pt 2"] = {
1261728,
},
["[DNT] Ring Area Trigger"] = {
1261730,
},
["[DNT] Take Shortcut pt 3"] = {
1261761,
},
["死靈傳送"] = {
1261779,
1261783,
1261788,
1261790,
1280089,
1280124,
1280128,
1299579,
1299590,
1299591,
},
["<DNT> - Obelisk Destroyed Visual"] = {
1261789,
},
["陶瓷刀尖"] = {
1261796,
1261803,
1261807,
1261822,
1261823,
1261824,
1261826,
1261827,
1261828,
},
["開始祖阿曼"] = {
1261798,
},
["[DNT] Event Boundary - Cancel All"] = {
1261801,
1284942,
},
["身高優勢"] = {
1261802,
},
["Near Delve [DNT]"] = {
1261805,
},
["[DNT] Void Orb - Ground Effect - Spawning  (JTL)"] = {
1261814,
},
["幽靈槍"] = {
1261815,
1263765,
1263846,
},
["鋒銳鋸齒"] = {
1261833,
},
["OnLunkerr Handler (Harpooned!) [DNT]"] = {
1261835,
},
["開始哈朗達"] = {
1261841,
},
["開始虛無風暴"] = {
1261842,
},
["冰寒踐踏"] = {
1261847,
},
["Conjure Refreshment - COSMETIC ONLY [DNT]"] = {
1261862,
},
["遠行者的鷹眼"] = {
1261866,
1262336,
1262337,
1262338,
1262339,
},
["奈幽蟲族鍊金師的反擊"] = {
1261878,
},
["巨龍藥瓶"] = {
1261882,
},
["穩定奇異點"] = {
1261883,
1262599,
},
["[DNT] Stabilize Singularity"] = {
1261884,
1261886,
1261887,
1262608,
},
["沃卓肯翠綠瓶子"] = {
1261885,
},
["12.0 Delves - TwilightsBlade02 - V03 - Entangler Summon: Spawn Spell (Hufton)"] = {
1261889,
},
["[DNT] Stabilize Singularity - Cancel All"] = {
1261890,
},
["[DNT] Stabilize Singularity - Cancel All + Teleport"] = {
1261891,
},
["沃卓肯吊鍋"] = {
1261892,
},
["走私者的山貓眼"] = {
1261893,
1262294,
1262295,
1262298,
1262299,
},
["附能遠射彈"] = {
1261895,
},
["翼息信號火盆"] = {
1261896,
},
["[DNT] Maella Attack"] = {
1261897,
},
["鬧鬼武器"] = {
1261898,
1261917,
1261928,
1261956,
1261957,
1261959,
1261963,
1278258,
},
["神器輔助"] = {
1261900,
},
["虛無風暴氣息"] = {
1261902,
},
["[DNT] Flight Ring Visual Only"] = {
1261904,
1264112,
},
["吞噬虛無之刃"] = {
1261906,
1261908,
1261932,
1261934,
1262004,
1262007,
1262168,
1262169,
1262198,
1262395,
},
["開始混合材料"] = {
1261910,
},
["[DNT] Ethereal Gate Attachment (inactive)"] = {
1261912,
},
["加重轟爆彈"] = {
1261913,
},
["五大龍群魔典"] = {
1261919,
},
["進入離繫空間"] = {
1261920,
},
["[DNT] Stabilizing Singularity"] = {
1261922,
1261925,
1262601,
},
["[DNT] Ethereal Gate Attachment (active)"] = {
1261926,
},
["[DNT] Player Clone Mod Phase"] = {
1261927,
},
["龍族雕銘師之盆"] = {
1261933,
},
["五大龍群掛毯"] = {
1261940,
},
["[DNT] Kill Credit - Item Proxy"] = {
1261942,
},
["『爆炸監管者』B0P"] = {
1261945,
1262512,
},
["呼喚箭"] = {
1262702,
},
["幻幕籠罩的靈魄果"] = {
1261958,
},
["[DNT] Teleport Reset Treasure"] = {
1261960,
},
["急速狂風"] = {
1261961,
},
["[DNT] Speed Buff Cosmetic"] = {
1261962,
},
["[DNT] Cosmetic Anguish Beam"] = {
1261965,
},
["[DNT] Ping Vehicle - Stun"] = {
1261967,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Attack and Knockdown (Hufton)"] = {
1261969,
},
["碾碎裂隙"] = {
1261986,
1261987,
},
["罪油蠟燭"] = {
1261972,
},
["魚墜"] = {
1261974,
},
["[DNT] Phase Dive Bunny Area Trigger"] = {
1261975,
},
["[DNT] Snowroller Table Visual"] = {
1261978,
},
["鑲嵌汎希爾酒杯"] = {
1261980,
},
["志士冥想池"] = {
1261982,
},
["[DNT][No visual]Bubble pull bubble"] = {
1261989,
},
["丟入血花瓣"] = {
1261991,
},
["汎希爾靈魄瓶"] = {
1261998,
},
["[DNT] Teleport to Nagrand"] = {
1261999,
},
["[DNT] Phase Wading on Remove"] = {
1262000,
},
["[dnt] Arcane Channeling / Precast"] = {
1262003,
},
["波拉勒斯油燈瓶"] = {
1262005,
},
["[DNT]Bubble pull bubble"] = {
1262006,
},
["[DNT] Fear - Periodic"] = {
1262009,
},
["[DNT] Cheerbringer Table Visual"] = {
1262012,
},
["[DNT] Anguish Nova"] = {
1262021,
},
["冰川超載"] = {
1262098,
1275801,
1275809,
1275816,
1283835,
},
["[DNT] Knock Backwards (movement force)"] = {
1262030,
},
["Toast [DNT]"] = {
1262032,
},
["(DNT) Send Event"] = {
1262037,
1263666,
},
["衝擊快遞！"] = {
1262038,
},
["[DNT] Blaster Power Up"] = {
1262047,
},
["[DNT][No visual]Murloc cancel all aura"] = {
1262052,
},
["Generic Run around and despawn Spell[DNT]"] = {
1262058,
},
["[DNT] Blaster Table Visual"] = {
1262061,
},
["科坦"] = {
1262066,
1262068,
},
["[DNT] Trap Pickup: Smoke"] = {
1262067,
},
["奔流崩壞"] = {
1262074,
1264026,
1264048,
1264134,
},
["神聖彈跳手榴彈"] = {
1262076,
1262077,
1262078,
1262079,
1262080,
1262081,
1262082,
1262396,
1262397,
1262398,
1262400,
1262401,
1262402,
1292874,
},
["[DNT] Trap Pickup: Void"] = {
1262099,
},
["[DNT] Trap Pickup: Sand"] = {
1262100,
},
["[DNT] Trap Pickup: Song Bird"] = {
1262101,
},
["捉迷藏陷阱拾取：煙霧與鏡面"] = {
1262102,
},
["捉迷藏陷阱拾取：虛無之球"] = {
1262103,
},
["捉迷藏陷阱拾取：流沙扭曲"] = {
1262106,
},
["捉迷藏陷阱拾取：鳴禽"] = {
1262107,
},
["時光佚失敕令"] = {
1262112,
1262220,
1262380,
1262381,
1262382,
1262383,
1262385,
1262386,
},
["混合材料"] = {
1262117,
1262219,
1262225,
},
["收集達拉然卡法壓製器"] = {
1262122,
},
["丟入肝臟"] = {
1262127,
},
["[DNT] Drop Icy Patch"] = {
1262134,
},
["Evaluate Conditions [DNT]"] = {
1262138,
},
["贊達拉瓶罐貨物"] = {
1262151,
},
["星辰占卜池"] = {
1262152,
},
["奧肯多爾切割噴泉"] = {
1262154,
},
["[DNT] Ping Vehicle - Speed"] = {
1262155,
},
["[DNT] Stun - Spawn Visual"] = {
1262158,
},
["[DNT] Ping Shark - Stun"] = {
1262174,
},
["[DNT] SendEvent: Q02ab Accepted"] = {
1262175,
},
["[DNT] Ping Vehicle - Kill Credit"] = {
1262183,
},
["[DNT] SendEvent: Q03ab Accepted"] = {
1262190,
},
["[dnt] WMO Area Trigger"] = {
1262211,
},
["AttackUnarmed>Dodge [DNT]"] = {
1262213,
},
["[DNT] Mix 2nd Ingredient"] = {
1262221,
},
["[DNT] Mix 3rd  Ingredient"] = {
1262226,
},
["引導虛無能量"] = {
1262235,
},
["暗夜之塔噴泉"] = {
1262238,
},
["輕量"] = {
1262242,
1262260,
1262634,
},
["臣服狩獵"] = {
1262251,
1262342,
1266149,
1266158,
},
["選擇的陷阱"] = {
1262254,
},
["[DNT] Hold Crystal in Hand"] = {
1262269,
},
["高嶺製皮匠外框"] = {
1262273,
},
["[DNT] Force Demon Creator to Send Event"] = {
1262274,
},
["[DNT] Send Event: Enter Shooting Seat"] = {
1262277,
},
["溢流虛無之尖"] = {
1262278,
1262279,
1262282,
1262284,
1262387,
1262388,
1262389,
1262392,
1262393,
1262394,
1315484,
1315485,
1315486,
1315487,
},
["[DNT] Override Name: Hungering Voidwalker"] = {
1262280,
},
["[DNT] Air Control - Double Jump Hover"] = {
1262290,
},
["[DNT] Channeler Cosmetic Spell"] = {
1262292,
},
["超巨化"] = {
1262301,
},
["烈焰魔古火盆"] = {
1262302,
},
["熊貓人桌燈"] = {
1262306,
},
["豎立的煙霧油燈"] = {
1262308,
},
["[DNT]Despawn Portal"] = {
1262313,
},
["暮光火焰罐"] = {
1262318,
},
["清空地窖"] = {
1262329,
1262765,
1262768,
1263438,
},
["[DNT] Artificer Cosmetic Spell"] = {
1262330,
1276602,
},
["焚木玻璃瓶"] = {
1262331,
},
["11.2.5 Remix - Legion - Debug/Internal - Stamina Test - Cheat Add Stamina"] = {
1262333,
},
["翠玉閃"] = {
1262334,
},
["小型吉爾尼斯風車"] = {
1262340,
},
["[DNT] Air Control Fall Safety"] = {
1262349,
},
["煙霧油燈"] = {
1262357,
},
["[DNT] Create Cabbage"] = {
1262366,
},
["荊棘團結掛毯"] = {
1262370,
},
["Highlight Silence (DNT)"] = {
1262371,
},
["[DNT] Teleport to TB"] = {
1262374,
},
["[DNT] Teleport to the Maw"] = {
1262379,
1322719,
},
["拔捲心菜"] = {
1262403,
},
["詭異感染"] = {
1262404,
},
["[DNT] Create Carrot"] = {
1262405,
},
["崩壞夢境"] = {
1262406,
},
["致命校準"] = {
1262408,
1262409,
},
["Cancel Bot (DNT)"] = {
1262414,
},
["[DNT] Drustvar Quest Start"] = {
1262417,
},
["烈光火花"] = {
1262418,
1283429,
},
["[DNT]  Quest Complete"] = {
1262420,
},
["採集香蕉"] = {
1262430,
},
["仔細挑選香蕉"] = {
1262432,
1262433,
1262434,
},
["野火焦油"] = {
1262435,
},
["採集鳳梨"] = {
1262440,
},
["羈絆"] = {
1262442,
},
["[DNT] Ping Truffles"] = {
1262443,
},
["拔高塔萵苣"] = {
1262444,
},
["[DNT] Create Lettuce"] = {
1262456,
},
["[DNT] Truffle Mound"] = {
1262461,
},
["Ping Dirt [DNT]"] = {
1262466,
},
["[DNT] Ping Arfus"] = {
1262473,
},
["屈從之鍊"] = {
1262537,
1262541,
1262704,
},
["[DNT]Transform"] = {
1262531,
},
["[DNT]Aura"] = {
1262538,
},
["[DNT]Jump Charge"] = {
1262539,
1262540,
},
["[DNT] Ping Spar Targets - AICast"] = {
1262543,
},
["[DNT] Stable Area Visual"] = {
1262544,
},
["[DNT] Highlight Enemy"] = {
1262545,
},
["[DNT] Highlight Enemy - Player Aura"] = {
1262546,
},
["攜帶炸彈孢子"] = {
1262560,
},
["羈絆之力"] = {
1262562,
},
["刀刃的贈禮"] = {
1262565,
},
["風暴電弧"] = {
1262569,
},
["12.0 Delves - Twilights Blade - NPCs Interact - Ad on Aura: CustomSpell04 + Cower (Hufton)"] = {
1262570,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1262578,
},
["天譴領主的烙印"] = {
1262582,
},
["Cancel Highlights (DNT)"] = {
1262587,
},
["Attack1H>Dodge [DNT]"] = {
1262589,
},
["搏擊光環：1H>受傷/1H>閃躲（更快）"] = {
1262590,
},
["挖墓"] = {
1263400,
1276646,
1276647,
},
["Library [DNT]"] = {
1262606,
},
["[DNT] Untethered Visual"] = {
1262609,
},
["長城武裝"] = {
1262610,
},
["戰場上的影潘"] = {
1262612,
},
["Highlight Disrupt  (DNT)"] = {
1262620,
},
["Highlight Wind Shear (DNT)"] = {
1262621,
},
["Highlight Mind Freeze (DNT)"] = {
1262622,
},
["空無射線"] = {
1283856,
},
["復甦靈魂"] = {
1262628,
1263631,
},
["[DNT] Untethered Tether Spawn Visual"] = {
1262631,
},
["泡影領域"] = {
1262632,
1270246,
},
["淺墓穴"] = {
1262646,
1263115,
1276640,
},
["消滅靈魂"] = {
1262648,
1262652,
1262663,
1262665,
},
["[DNT] Phase Visuals"] = {
1262657,
},
["大咬一口"] = {
1262658,
},
["虛無裂隙RP文字"] = {
1262666,
},
["玉龍化身"] = {
1262667,
},
["[DNT] Check Auras for Kill Credit"] = {
1262671,
1320865,
},
["流動智慧"] = {
1262672,
1262682,
},
["[DNT] Set Housing Return Location"] = {
1262673,
},
["Ethereal Prisoners Target Arrow [DNT]"] = {
1262686,
},
["12.0 Delves - Fungarians03 - V01 - Spell Visual: Dizzy (Hufton)"] = {
1262687,
},
["Highlight Counterspell (DNT)"] = {
1262690,
},
["Highlight Kick (DNT)"] = {
1262691,
},
["Highlight Counter Shot (DNT)"] = {
1262692,
},
["Highlight Muzzle (DNT)"] = {
1262696,
},
["Highlight Solar Beam (DNT)"] = {
1262698,
},
["Highlight Skull Bash (DNT)"] = {
1262700,
},
["光綻轟炸"] = {
1262705,
1262715,
1262716,
1262718,
},
["Highlight Spear Hand Strike (DNT)"] = {
1262706,
},
["Highlight Quell (DNT)"] = {
1262708,
},
["Highlight Pummel  (DNT)"] = {
1262712,
},
["詛咒圖騰"] = {
1262721,
},
["[DNT] Domanaar Void Orb Channel"] = {
1262727,
},
["餵食 - 覆寫"] = {
1262731,
},
["Arathi Highlands Warlock Check (DNT)"] = {
1262741,
},
["凝霜衝擊"] = {
1262742,
1276191,
1276511,
},
["Complete Warlock Step (DNT)"] = {
1262748,
},
["Template - Trinket - Stat Effect"] = {
1262752,
},
["先祖奔竄"] = {
1262756,
},
["躲藏者的負擔"] = {
1262759,
1262771,
1263134,
},
["酒桶連發"] = {
1262764,
},
["Hider Burden - Attracting Attention"] = {
1262767,
1263135,
},
["Highlight Rebuke (DNT)"] = {
1262770,
},
["法師之眼印記"] = {
1262824,
},
["郵哨的郵務傳送門"] = {
1262825,
},
["[DNT] Defense Position Base"] = {
1262826,
},
["奧多爾星象臺"] = {
1262828,
},
["藥劑師工作臺"] = {
1262829,
},
["[DNT] Steward Tees Up Teleport"] = {
1262831,
},
["[DNT] Teleport Removal Aura - Cover"] = {
1262833,
},
["氯形態"] = {
1262834,
1262835,
1262838,
},
["[DNT] Inquisitive Bee - Self Spawn"] = {
1262839,
},
["[DNT] Teleport Removal Aura - For Realz"] = {
1262841,
},
["二元性"] = {
1262843,
},
["熔火之寒"] = {
1262844,
},
["靈魂痛擊"] = {
1262846,
1262848,
1262854,
1262858,
1262903,
1263142,
1263143,
1263145,
1263146,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Sparring (Hufton)"] = {
1262851,
},
["FX - Helpers - VoidSpire - 01 - Pool - Aura - EZ"] = {
1262852,
},
["[DNT] Talking Head: Scenario C1 S2"] = {
1262864,
},
["Stand Here Area Trigger Properties Visual [DNT]"] = {
1262893,
},
["恢復躁躁"] = {
1262898,
},
["恢復菲力克"] = {
1262904,
},
["恢復托姆"] = {
1262906,
},
["恢復娜菈"] = {
1262907,
},
["Permanent Feign Death (Lightbloom, Dragonhawk) - COSMETIC AURA ONLY"] = {
1262909,
},
["Permanent Feign Death (Lightbloom, Lynx) - COSMETIC AURA ONLY"] = {
1262917,
},
["[Do not use][DNT][UX ONLY]Bubble of Reclamation"] = {
1262918,
},
["[Do not use][DNT][UX ONLY]Tidepiercer's Rush"] = {
1262921,
},
["[DNT] Domanaar Tower - Shield Effects + Collision"] = {
1262922,
},
["<DNT> 12.0.5 Sites - Generic - Corrupted Creature Spawn"] = {
1262931,
},
["Disable Initial Beckon [DNT]"] = {
1262932,
1275546,
},
["Enable Initial Beckon [DNT]"] = {
1262933,
1275545,
},
["確定"] = {
1262934,
1262938,
1300654,
1300657,
},
["[dnt] shadow power no stance"] = {
1262936,
},
["補充能量"] = {
1262940,
},
["遭遇戰生成"] = {
1262959,
},
["戰爭羅亞"] = {
1262986,
},
["移動加快"] = {
1263027,
},
["Dummy - Active [DNT]"] = {
1263028,
1263967,
},
["[DNT] Prop: IsFood"] = {
1263069,
},
["[DNT] Event Boundary - Safe"] = {
1263075,
},
["拔根的鞭笞者"] = {
1263077,
1263087,
},
["惱怒的冷酷山貓"] = {
1263081,
},
["切換尋找木材"] = {
1263084,
},
["取消消失並再次出現（搭配音效）"] = {
1263091,
},
["真菌呼喚"] = {
1263092,
1263094,
1263108,
},
["[DNT] Void Orb - Ground Effect - FX (JTL)"] = {
1263097,
},
["光綻鞭笞"] = {
1263101,
},
["[DNT] Clear Quest Test"] = {
1263116,
},
["Random Conversation (DNT)"] = {
1263117,
},
["被抓到！"] = {
1263120,
1287727,
},
["[DNT] Inquisitive Fly Swarm - Self Spawn"] = {
1263139,
},
["[DNT] Void Bait Blocker Aura"] = {
1263233,
},
["泰坦提爾堡噴泉"] = {
1263237,
},
["亞登曠野路燈"] = {
1263238,
},
["琪瑞安靈魄桶"] = {
1263239,
},
["希商集團捕捉箱"] = {
1263240,
},
["仲介者妖術桌"] = {
1263241,
},
["皮鼓脈衝"] = {
1263242,
1263279,
1263283,
1263314,
1263340,
},
["塔商集團書架"] = {
1263243,
},
["玄牛之心"] = {
1263245,
},
["亞登曠野吊籃"] = {
1263247,
},
["[DNT] Void Bait Extra Button"] = {
1263248,
},
["[DNT] Pinata Candy Despawn"] = {
1263254,
},
["[DNT] Pinata Candy Loot"] = {
1263258,
},
["[DNT] summon candy"] = {
1263259,
1319832,
},
["先鋒 - 吞噬之眾名稱覆蓋"] = {
1263267,
},
["[DNT] summon candy - Periodic"] = {
1263268,
},
["[DNT] Vanguard Cosmetic Phase"] = {
1263270,
},
["振奮靈魂之椅"] = {
1263272,
},
["房屋"] = {
1263273,
},
["[DNT] Spore Stalker Cosmetics"] = {
1263274,
},
["大型瑞文崔斯儲物箱"] = {
1263278,
},
["瑪卓薩斯儀式秘典"] = {
1263285,
},
["希望鼓舞"] = {
1263287,
},
["空洞之夜妖精聖壇"] = {
1263293,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Force Choke and Strangle (Hufton)"] = {
1263294,
},
["[DNT] Spawn Check: Population"] = {
1263295,
},
["潰滅虛無"] = {
1263304,
},
["[DNT] Decorating - Disable All the Things - Decor Editor"] = {
1263303,
},
["加固防禦"] = {
1263306,
},
["藩侯的縫合皮地毯"] = {
1263308,
},
["[DNT]Energy Aura"] = {
1263311,
},
["瑪卓薩斯木箱"] = {
1263313,
},
["拿著武器"] = {
1263315,
},
["[DNT] Decorating - Disable All the Things - Room Editor"] = {
1263316,
},
["達拉然自動鐵錘"] = {
1263319,
},
["故障的滅團偵測水晶塔"] = {
1263338,
},
["[DNT] Oubliette Cosmetic"] = {
1263341,
},
["達拉然展示櫃"] = {
1263344,
},
["蘇拉瑪爾珠寶匠的各種寶石"] = {
1263351,
},
["AI Brain - Twilights Blade - NPCs Interact - Ad on Aura: ChannelCastOmni and Birth (Hufton)"] = {
1263354,
},
["斬殺標記"] = {
1263355,
},
["斬殺逼近"] = {
1263357,
},
["Act 1 - Q05 - Portal to K'aresh [DNT]"] = {
1263359,
},
["[DNT]Add Speed Bump"] = {
1263362,
},
["Act 1 - Q05 - Portal to K'aresh - Cast After Teleport [DNT]"] = {
1263366,
},
["3虛無"] = {
1263367,
},
["2虛無"] = {
1263368,
},
["1虛無"] = {
1263370,
},
["0虛無"] = {
1263371,
},
["Hiding Things (DNT)"] = {
1263379,
1282318,
},
["晉升之星"] = {
1263382,
1263401,
},
["[DNT] Hold Hammer Aura - Default"] = {
1263404,
},
["[DNT] Hammers On Back Aura - Cosmetic"] = {
1263405,
},
["[DNT] Hold Hammer Aura - Berserker"] = {
1263409,
},
["零重力"] = {
1263410,
},
["Cosmetic Stabbing [DNT]"] = {
1263411,
},
["[DNT] Hold Hammer Aura - Weak"] = {
1263414,
},
["[DNT] Hold Hammer Aura - Cleave"] = {
1263423,
},
["微型奇異點"] = {
1263427,
},
["[DNT] Equip Random Hammers"] = {
1263429,
},
["[DNT] Teleport to Teleport Return"] = {
1263439,
},
["薄暮怨靈的灌注"] = {
1263447,
},
["丟出武器"] = {
1263448,
},
["重力鉤"] = {
1263451,
},
["火速之行"] = {
1263476,
1263491,
},
["[DNT] Toss Weapon - Impact on Guards"] = {
1263479,
},
["火速燃燒"] = {
1263490,
},
["[DNT]Energy Controller"] = {
1263504,
},
["相位突進"] = {
1263506,
1263517,
1263519,
1263521,
1277353,
1277354,
1280889,
1284790,
1284793,
},
["光束光環"] = {
1263513,
1263515,
},
["流血斬擊"] = {
1263527,
},
["驅逐之力"] = {
1263533,
},
["熊貓人鍊金師套組"] = {
1263548,
},
["重組的魔古閃電鑽孔機"] = {
1263551,
},
["[DNT] Forgotten Oubliette - Interact, Increment PDE"] = {
1263552,
1263554,
1263555,
1263556,
1263607,
},
["熊貓人捕漁網"] = {
1263553,
},
["[DNT] Forgotten Oubliette - Missile"] = {
1263557,
},
["煞婪血魄寶珠"] = {
1263558,
},
["寒冰皇冠瘟疫罐"] = {
1263559,
},
["[DNT] Forgotten Oubliette - Feeding Time - Eating Aura"] = {
1263560,
},
["[DNT] Forgotten Oubliette - Feeding Time - Periodic Missile"] = {
1263561,
},
["銀製達拉然長椅"] = {
1263562,
},
["達拉然路標"] = {
1263564,
},
["[DNT] Forgotten Oubliette - Feeding Time - Final Meat Missiles"] = {
1263565,
},
["[DNT] Forgotten Oubliette - Feeding Time - Treasure Missile"] = {
1263567,
},
["達拉然學者書架"] = {
1263570,
},
["[DNT] Forgotten Oubliette - SendEvent + Blocker"] = {
1263571,
},
["過往的回聲"] = {
1263572,
},
["變形詛咒"] = {
1263573,
},
["祈倫托木箱"] = {
1263574,
},
["達拉然木樁"] = {
1263575,
},
["祈倫托玻璃桌"] = {
1263577,
},
["Player Action React (DNT)"] = {
1263578,
1265011,
},
["凝霜粉碎"] = {
1263580,
1263585,
1263588,
},
["聖光生長物"] = {
1263581,
1263638,
1263645,
1263662,
1277293,
},
["OnGhost Handler (Harpooned Cosmetic!) [DNT]"] = {
1263584,
},
["以太族之影"] = {
1263589,
1296891,
},
["加速敲擊"] = {
1263591,
},
["拿著羽毛"] = {
1263599,
},
["精準跳躍充能"] = {
1263603,
},
["祈倫托太陽吊燈"] = {
1263605,
},
["Cosmetic Luminbulb [DNT]"] = {
1263608,
},
["獾狼怪郵件袋"] = {
1263613,
},
["死靈反轉"] = {
1263616,
},
["[DNT]Cynosure Bubble"] = {
1263618,
},
["混亂攻城儀式"] = {
1263619,
},
["黃金達拉然旌旗"] = {
1263620,
},
["逼迫靈魂"] = {
1263621,
},
["祈倫托天際線旌旗"] = {
1263627,
},
["納拉其營地地毯"] = {
1263633,
},
["噴吐孢子"] = {
1263636,
1263637,
1263639,
},
["風暴要塞冰寒艙"] = {
1263643,
},
["聖輝希望之種"] = {
1263652,
},
["在現實中"] = {
1263649,
},
["德萊尼立體投像機基座"] = {
1263654,
},
["Housing Reaction Debug - Show Table - (STM)"] = {
1263655,
},
["隱密掠食者"] = {
1263657,
1263658,
1263660,
},
["Housing Reaction Debug - Erase Table"] = {
1263659,
},
["德萊尼發送器"] = {
1263663,
},
["套裝：漂流島傳承護甲"] = {
1272412,
},
["Summon Students [DNT]"] = {
1263668,
1263672,
},
["巨大流放者簾幕"] = {
1263669,
},
["天譴領主的清算"] = {
1263671,
1263691,
1263695,
1263700,
},
["[DNT] Sniper Rifle Vehicle - Summon Lysikas"] = {
1263673,
},
["[DNT] Summon Decimus"] = {
1263674,
1263689,
1266804,
1267076,
},
["[DNT] SNiper Rifle Vehicle - Ride Vehicle, Aura"] = {
1263678,
},
["[DNT] SNiper Rifle Vehicle - Ride Vehicle Reverse Cast"] = {
1263679,
},
["[DNT] Mirror Player"] = {
1263681,
},
["[DNT] Sniper Rifle Vehicle - Maintain Summon"] = {
1263684,
},
["鑿子"] = {
1263685,
},
["Void Energy [DNT]"] = {
1263686,
1263687,
1263694,
},
["[dnt] Summon spell casting bunny"] = {
1263688,
},
["[DNT] Cancel Decimus Aura"] = {
1263690,
},
["德萊尼織絲者的織機"] = {
1263692,
},
["選擇墓碑"] = {
1263693,
1263749,
1263822,
1263830,
1263833,
1263836,
1263860,
1263862,
1306417,
1306422,
},
["KCtP: Speak to Delegate [DNT]"] = {
1263696,
},
["[DNT] Cosmetic - Loa Avatar Mask"] = {
1263703,
1263705,
1263706,
1263707,
},
["AI Mount Cover [DNT]"] = {
1263708,
},
["[DNT]Cosmic Water Visual"] = {
1263709,
},
["破甲啃噬"] = {
1263710,
},
["Cutscene ZQI - Cleanup [DNT]"] = {
1263712,
},
["Cutscene ZQI - Play [DNT]"] = {
1263713,
},
["聖輝希望之花"] = {
1263715,
},
["不諧頌歌"] = {
1263718,
1263722,
1263724,
},
["[DNT] Pickup"] = {
1263734,
},
["[DNT] Create Silvermoon Broom"] = {
1263740,
},
["Start Conversation if Condition is True[DNT]"] = {
1263742,
1263758,
},
["徒手打鬥"] = {
1263745,
},
["聖輝蟲群"] = {
1263747,
},
["Start Conversation - Send to Q03b [DNT]"] = {
1263748,
},
["Start Conversation - Send to Q05 [DNT]"] = {
1263751,
1263757,
},
["Kill Credit [DNT] SELF"] = {
1263754,
},
["Start Conversation - Send to Q03a [DNT]"] = {
1263755,
},
["虛無鎖定"] = {
1263760,
},
["[DNT] Seeker Statue Cosmetic - Talk 01"] = {
1263761,
},
["Kill Credit [DNT] THREAT LIST"] = {
1263769,
},
["Kill Credit [DNT] PERIODIC AURA"] = {
1263771,
},
["[DNT] Seeker Statue Cosmetic - Talk 02"] = {
1263773,
},
["[DNT] Seeker Statue Cosmetic - Talk 03"] = {
1263776,
},
["嗜血爆發"] = {
1263781,
},
["走入聖光"] = {
1263963,
},
["神聖回音"] = {
1263783,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5]"] = {
1263790,
},
["社群"] = {
1263791,
},
["奧多爾書架"] = {
1263810,
},
["黃金德萊尼圓桌"] = {
1263811,
},
["哈剌長椅"] = {
1263812,
},
["水晶路標"] = {
1263813,
},
["鷹王圖騰"] = {
1263814,
},
["撒塔斯路燈"] = {
1263815,
},
["撒塔斯燭台"] = {
1263817,
},
["阿拉卡誘餌稻草人"] = {
1263818,
},
["外域瑪格哈旌旗"] = {
1263819,
},
["隱密斬擊"] = {
1263827,
1263840,
1263884,
1263885,
1263890,
1271863,
},
["水晶傷害"] = {
1263828,
1285687,
},
["[DNT] Instakill Other"] = {
1263845,
},
["<DNT> Void Obelisk Spawn"] = {
1263847,
},
["[DNT] Light Trail Scene"] = {
1263848,
},
["琪瑞安志士捲墊"] = {
1263853,
},
["眾人喜愛的迅猛龍填充娃娃"] = {
1263858,
},
["沙怒外交官旌旗"] = {
1263859,
},
["浪潮賢者圖騰"] = {
1263870,
},
["佐司特附魔師之杖"] = {
1263877,
},
["萬用溶劑"] = {
1263882,
},
["荒棄渴望"] = {
1263897,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Missiles to boss"] = {
1263899,
},
["隱密揮擊"] = {
1263902,
1263903,
1263904,
1263906,
1263908,
},
["[DNT] Rare Pet Cosmetic Sparkles"] = {
1263905,
},
["[DNT] Reputation"] = {
1263907,
},
["[DNT] Light Trail Blocker"] = {
1263910,
},
["[dnt] Channel: Capture Arcane"] = {
1263914,
},
["[DNT] Chloroceros Bud"] = {
1263915,
},
["[DNT] Bird Direction"] = {
1263919,
1263921,
1263922,
1263923,
1263924,
1286559,
1286562,
1286565,
1286568,
1286569,
1286583,
1286584,
1318367,
1318368,
1318438,
1318439,
1318440,
1318441,
1318442,
1318443,
1318444,
1318557,
1318558,
1318559,
1318560,
1318561,
1318562,
1318563,
1318570,
1318571,
1318572,
1318573,
1318574,
1318575,
1318576,
1326871,
1326872,
1326874,
1326878,
1326884,
1326885,
1326886,
1331557,
1332968,
},
["隱密掠食者的渴望"] = {
1263939,
},
["咻…"] = {
1263942,
},
["[DNT]Goods Tracker - Alchemy"] = {
1263944,
},
["[DNT]Goods Tracker - Books"] = {
1263945,
},
["[DNT]Goods Tracker - Cloth"] = {
1263946,
},
["Summon Students - Twilight Cult [DNT]"] = {
1263948,
1263960,
1264058,
},
["[DNT]Goods Tracker - Food"] = {
1263949,
},
["[DNT]Goods Tracker - Fossils"] = {
1263951,
},
["[DNT] Nanea Shoulders"] = {
1263952,
},
["[DNT]Goods Tracker - Gemstones"] = {
1263954,
},
["[DNT]Goods Tracker - Instruments"] = {
1263955,
},
["[DNT]Goods Tracker - Spices"] = {
1263956,
},
["[DNT]Goods Tracker - Weapons"] = {
1263957,
},
["潛伏掠食者"] = {
1263962,
},
["攜帶火炬"] = {
1263972,
},
["Near Key [DNT]"] = {
1263976,
},
["[DNT] Cheese Platter NOT USED"] = {
1263981,
},
["凝結體"] = {
1285807,
},
["[DNT] Passenger Shrink"] = {
1263990,
},
["[DNT] Remove Passenger Shrink"] = {
1263991,
},
["[DNT] Phase-Lost Player Vehicle"] = {
1263992,
},
["[DNT] Ride Player"] = {
1263993,
},
["[DNT] Avenging Wrath Cosmetic"] = {
1264002,
},
["Player Faction React (DNT)"] = {
1264007,
},
["希望昌盛"] = {
1264012,
},
["進入進軍奎爾達納斯團隊副本故事模式"] = {
1264010,
},
["Hold Blood Elf Crate [DNT]"] = {
1264020,
},
["最後的光"] = {
1264024,
},
["DF Timewalking Marker"] = {
1264032,
1264065,
},
["[DNT] Heal Zuljarra"] = {
1264033,
},
["[DNT Final Flame]"] = {
1264035,
},
["[DNT] Summon Fire Visual"] = {
1264039,
},
["Door Control VFX"] = {
1264053,
},
["Void VFX"] = {
1264054,
},
["傳奇之賜"] = {
1264055,
},
["[DNT] Lore Object"] = {
1264059,
1264060,
1264061,
1264062,
1264063,
1264064,
1264066,
1264067,
1264068,
1264069,
1264070,
1264071,
1264072,
1264073,
1264074,
1264075,
1264076,
1264077,
1264078,
1264079,
1264080,
},
["12.x Holiday - Hallow's End - PH Ghost-of-War - Test Ghost Spell"] = {
1264089,
},
["金輝噴泉"] = {
1264097,
1264133,
1264141,
1264143,
1265025,
1265026,
1265027,
1265028,
},
["[DNT] Hide Weapons"] = {
1264101,
},
["騷擾之顎"] = {
1264105,
1264109,
},
["強化魔盾"] = {
1264114,
},
["金輝噴泉（中）"] = {
1264117,
1264145,
},
["鑽地恢復"] = {
1264131,
},
["頁岩轟炸"] = {
1264139,
1264142,
1264160,
},
["I Can Do This All Day [NYI]"] = {
1264149,
},
["重生加速"] = {
1264150,
},
["金輝噴泉（大）"] = {
1264152,
1264154,
},
["[DNT] Vale of Secrets Visionstone"] = {
1264153,
1264213,
},
["[DNT] Light Effects Aura"] = {
1264170,
},
["納羅拉克的援助"] = {
1266516,
1266571,
1266572,
1290025,
},
["I.M.P.杯子"] = {
1264174,
},
["造型之球"] = {
1264179,
},
["咀嚼骨頭"] = {
1264180,
},
["[DNT] Extra Control Metal"] = {
1264201,
},
["[DNT] Confessor Revik Cosmetic"] = {
1264204,
},
["[DNT] Spear Transmog"] = {
1264207,
},
["11.0 Delves - Fungarians01 - V04 - Lil Leacher: Say Something (Hufton)"] = {
1264210,
},
["11.0 Delves - Fungarians01 - V04 - Lil Leacher: Spawn Spell (Hufton)"] = {
1264211,
},
["[DNT] Glade of Walking Memories Visionstone"] = {
1264214,
},
["[DNT] Veilroot Clearing Visionstone"] = {
1264216,
},
["[DNT] Verdant Sepulcher Visionstone"] = {
1264219,
},
["吸取撕咬"] = {
1264222,
},
["開始消除"] = {
1264224,
},
["致命距離"] = {
1264235,
},
["[DNT] I'm a Cradenza"] = {
1264239,
},
["邪異防護"] = {
1264240,
1284604,
1324100,
},
["首領出現"] = {
1264242,
},
["[DNT]Shadow Orb Stalker Visual"] = {
1264247,
},
["[DNT] Spawn Fish Waves"] = {
1264254,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger A (Hufton)"] = {
1264260,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger B (Hufton)"] = {
1264262,
},
["丟擲椅子"] = {
1264310,
1264315,
1264320,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger E (Hufton)"] = {
1264268,
},
["生命守縛者的傳承"] = {
1264269,
},
["[DNT] Purchase"] = {
1264271,
},
["[DNT] Defense Choice - Ping Defense"] = {
1264275,
1264276,
1264277,
1264278,
},
["[DNT] Torentia Ravine Cosmetic"] = {
1264283,
},
["深淵之門"] = {
1264288,
1277358,
1277359,
},
["荒疫潰擊"] = {
1264287,
},
["謙卑狡猾祝福"] = {
1264302,
},
["水豚的復仇之誓"] = {
1264314,
1292164,
},
["集中壞滅"] = {
1264330,
1277983,
},
["[DNT] Cosmetic Aura - Eagle Gylph (Green)"] = {
1264331,
},
["黑暗僕從"] = {
1264345,
},
["午夜之舞"] = {
1264351,
1264405,
1264407,
1264506,
1264568,
},
["[DNT] Cosmetic Aura - Bear Gylph (Green)"] = {
1264358,
},
["[DNT] Cosmetic Aura - Lynx Gylph (Green)"] = {
1264360,
},
["[DNT] Cosmetic Aura - Dragonhawk Gylph (Green)"] = {
1264362,
},
["幹掉他們，艾克！"] = {
1264454,
1264508,
},
["孩童靈魂"] = {
1264373,
1264375,
1264410,
},
["普通狡猾祝福"] = {
1264399,
},
["長老靈魂"] = {
1264406,
1264408,
},
["獵人靈魂"] = {
1264411,
1269377,
},
["慷慨狡猾祝福"] = {
1264444,
},
["沉重注視"] = {
1264453,
1271797,
1280616,
1280618,
1280641,
},
["暖柚木色染料"] = {
1264469,
1277207,
},
["[DNT] Severum Corpse Visual"] = {
1264470,
},
["力量幾乎耗盡"] = {
1264471,
},
["test (Hufton)"] = {
1264473,
},
["照片沖印器"] = {
1264477,
1264726,
},
["調換追尋者"] = {
1264493,
},
["繞過…"] = {
1264500,
1264624,
},
["調換追尋者（定身）"] = {
1264509,
},
["超載中…"] = {
1264537,
1264629,
},
["神聖毒液"] = {
1264541,
},
["Maintain Summon - Wankani [DNT]"] = {
1264546,
1264547,
},
["[DNT] Level Up Houses - Cover"] = {
1264549,
},
["腐臭之雨"] = {
1264598,
1264723,
},
["[DNT] Disappearing Platform Object Summon"] = {
1264558,
},
["[DNT] Disappearing Platform"] = {
1264560,
},
["能量屏障"] = {
1264564,
1264590,
1264594,
},
["逐日者容器"] = {
1264567,
},
["Conditional Emote - Meditate [DNT]"] = {
1264577,
},
["使用 - 僅上半身"] = {
1264580,
},
["Legends - Relic 07 - Ancient Visionstone - Dark Nights [DNT]"] = {
1264591,
},
["[DNT] Invisible Platform Nudge"] = {
1264596,
},
["[DNT] Platform Despawn Nudge Trigger"] = {
1264597,
},
["錯置倒影"] = {
1264603,
},
["森林召引"] = {
1264614,
1264680,
},
["拳擊哨兵護手"] = {
1264616,
1264620,
1264981,
},
["Flag [DNT]"] = {
1264622,
},
["女神之選"] = {
1264633,
},
["錯置自我"] = {
1264638,
1266108,
1278250,
},
["無敵風火輪"] = {
1264648,
1264656,
1264982,
},
["[DNT] Twister Charge"] = {
1264654,
},
["重啟之球"] = {
1270251,
},
["逆轉施法複製武器"] = {
1264669,
},
["Increase Blessing by 1 [DNT]"] = {
1264679,
},
["Vision VFX for Creatures in Vision [DNT]"] = {
1264682,
},
["自然恩惠"] = {
1264691,
},
["Shadow Phalanx Cosmetic"] = {
1264701,
1264702,
1264703,
1264768,
},
["[DNT] Anim Replacement"] = {
1264706,
1265096,
1282568,
},
["[DNT] [TEST] Initial Decor Unlocked"] = {
1264707,
},
["[DNT] Remove Arcane Acrobatics"] = {
1264710,
},
["黑鐵色染料"] = {
1264712,
1265112,
},
["骨頭白色染料"] = {
1264713,
},
["[DNT] Rescued Wankani Teleport in"] = {
1264714,
},
["祈倫托紫色染料"] = {
1264715,
},
["漩渦青綠色染料"] = {
1264717,
},
["更聰明的女孩"] = {
1264718,
1264724,
1264978,
},
["聯盟藍色染料"] = {
1264719,
},
["翠綠色染料"] = {
1264720,
},
["金色染料"] = {
1264721,
1264760,
},
["艾爾文南瓜橘色染料"] = {
1264722,
},
["火焰花紅色染料"] = {
1264725,
},
["風暴井"] = {
1264762,
},
["AI Brain - Devouring Host - Spell Visual: ChannelCastDirected (Hufton)"] = {
1264763,
},
["[DNT] Aggro LT"] = {
1264766,
},
["晦暗的壁畫"] = {
1264767,
},
["林精之舞"] = {
1264776,
},
["上古符文石"] = {
1264779,
},
["致命鉤刺"] = {
1264781,
},
["廢棄的壁畫"] = {
1264784,
},
["Flag Tracking Quest - 93560"] = {
1264785,
},
["遺忘的壁畫"] = {
1264786,
},
["捕屍者"] = {
1264787,
1275454,
},
["殘破的卷軸"] = {
1264789,
},
["蠍尾獅的凝視"] = {
1264792,
},
["蹄與刃"] = {
1264797,
},
["Channel: Hold Amani Skewer [DNT]"] = {
1264798,
},
["Death Knight Frost 12.0 Class Set 4pc"] = {
1269322,
},
["Death Knight Unholy 12.0 Class Set 4pc"] = {
1271195,
},
["Demon Hunter Havoc 12.0 Class Set 2pc"] = {
1264805,
},
["Demon Hunter Devourer 12.0 Class Set 4pc"] = {
1264882,
},
["拯救安妮"] = {
1264883,
1264884,
1264893,
},
["黑曜石黑色染料"] = {
1264885,
},
["斯鐸海姆灰色染料"] = {
1264886,
},
["暮色百合灰色染料"] = {
1264889,
},
["微風藍色染料"] = {
1264891,
},
["午夜藍色染料"] = {
1264894,
},
["納沙塔爾海軍藍色染料"] = {
1264895,
},
["拿著玩具"] = {
1264896,
},
["灌木林之魂"] = {
1264899,
},
["月光戰輪"] = {
1264902,
1264946,
1266081,
},
["聖輝之鋒"] = {
1264903,
},
["暮光輓歌"] = {
1264904,
},
["與安妮一起返回村莊"] = {
1264908,
},
["灌注中"] = {
1264909,
},
["複製體（召喚）"] = {
1264910,
},
["原色樺木色染料"] = {
1264912,
1277205,
},
["高地樺木色染料"] = {
1264913,
1277204,
},
["精靈貴族大理石色染料"] = {
1264914,
},
["[DNT] Dead Scar Notes"] = {
1264915,
},
["牧豆木棕色染料"] = {
1264916,
1277209,
},
["[DNT] Dath'Remar Plaque"] = {
1264917,
},
["[DNT] Profane Research"] = {
1264918,
},
["[DNT] Hawkstrider Husbandry"] = {
1264919,
},
["深木色染料"] = {
1264921,
1277215,
},
["[DNT]Void Gate"] = {
1264922,
},
["蒼白棕色染料"] = {
1264924,
1277208,
},
["Prop Hunt - Tutorial Chair Demo 01"] = {
1264925,
},
["桃花心木色染料"] = {
1264926,
1277206,
},
["心木色染料"] = {
1264928,
1277210,
},
["[DNT] House Purchased with Tocho"] = {
1264932,
},
["[DNT] House Purchased with Lyssabel"] = {
1264935,
},
["黑暗金色染料"] = {
1264936,
1265111,
},
["土靈棕色染料"] = {
1264938,
},
["科多獸棕色染料"] = {
1264940,
},
["沃魯敦棕色染料"] = {
1264942,
},
["棘齒城鐵鏽色染料"] = {
1264944,
},
["木喉棕色染料"] = {
1264945,
},
["地根草色染料"] = {
1264950,
},
["紅銅色染料"] = {
1264952,
1265114,
},
["Prop Hunt - Tutorial Chair Demo 02"] = {
1264953,
},
["青銅色染料"] = {
1264954,
1265115,
},
["卡林多沙色染料"] = {
1264955,
},
["Add Player Housing Reaction Dialog (DNT)"] = {
1264959,
1265023,
1270566,
1270575,
1270584,
1270596,
1270605,
1270607,
1270612,
1270613,
1270614,
1270615,
1274137,
1274143,
1274146,
1274149,
1274151,
1274154,
1274155,
1274157,
1274159,
1274162,
1275050,
1275538,
},
["Prop Hunt - Tutorial - Become a Chair 01"] = {
1264961,
},
["[DNT] Override Name"] = {
1264964,
1307591,
1320817,
1320818,
1320819,
1320820,
1320821,
1320822,
1320823,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard"] = {
1264977,
},
["妖術之門"] = {
1265316,
},
["凋萎瘴氣"] = {
1264987,
},
["精妙"] = {
1264992,
1265701,
1265702,
1265703,
1265704,
1265705,
1265706,
1265707,
1265708,
},
["精明"] = {
1264993,
1265692,
1265693,
1265694,
1265695,
1265696,
1265697,
1265698,
1265699,
1265700,
},
["純熟"] = {
1264996,
1265728,
1265729,
1265730,
},
["工匠膽量"] = {
1264998,
1265812,
},
["技法"] = {
1265000,
1265720,
1265722,
1265723,
},
["複數製造"] = {
1265004,
1265594,
1265599,
1265601,
1265602,
1265603,
1265604,
1265606,
1265607,
1265608,
},
["技能"] = {
1265005,
1265006,
1265683,
1265684,
1265685,
1265686,
1265687,
1265688,
1265690,
1265691,
1265716,
1265717,
1265718,
1265719,
1265732,
},
["[DNT] Sheet Music"] = {
1265007,
},
["Prop Hunt - Tutorial - Become a Chair 02"] = {
1265010,
},
["介紹02設定"] = {
1265017,
},
["宇宙頌歌"] = {
1265019,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard (Despawn)"] = {
1265022,
},
["Test Spell 5 [DNT]"] = {
1265024,
1328505,
},
["[DNT] Bridge Active"] = {
1265029,
},
["尖牙利齒"] = {
1265052,
},
["鐵爪礦色染料"] = {
1265077,
1265113,
},
["鼠尾草綠色染料"] = {
1265078,
},
["安戈洛綠色染料"] = {
1265079,
},
["塵泥綠色染料"] = {
1265080,
},
["墓苔綠色染料"] = {
1265081,
},
["灰白之丘綠色染料"] = {
1265082,
},
["虛空風暴紫紅色染料"] = {
1265084,
},
["虛無紫色染料"] = {
1265085,
},
["夜綻紫丁香色染料"] = {
1265086,
},
["秘能酒色染料"] = {
1265087,
},
["月莓紫晶色染料"] = {
1265088,
},
["被遺忘者梅紫色染料"] = {
1265089,
},
["部落紅色染料"] = {
1265091,
},
["吉爾尼斯玫瑰紅色染料"] = {
1265092,
1265121,
},
["深魔皇草紅色染料"] = {
1265093,
1265122,
},
["辛特蘭胡桃木色染料"] = {
1265094,
},
["雨罌粟紅色染料"] = {
1265097,
},
["翡翠夢境綠色染料"] = {
1265098,
},
["風暴鋼色染料"] = {
1265099,
1265116,
},
["庫爾提拉斯鋼色染料"] = {
1265100,
1265117,
},
["浪潮賢者青綠色染料"] = {
1265101,
},
["松木色染料"] = {
1265102,
1277200,
},
["神聖橡木棕褐色染料"] = {
1265103,
1277201,
},
["贊達拉金色染料"] = {
1265104,
1265119,
},
["黃銅色染料"] = {
1265105,
1265120,
},
["沙怒黃色染料"] = {
1265106,
},
["太陽草黃色染料"] = {
1265107,
},
["[DNT] Decimus Flight Transform"] = {
1265108,
1265110,
},
["草原金色染料"] = {
1265109,
},
["[DNT] Shadow Smoke Eyes"] = {
1265118,
},
["破解黑暗智慧"] = {
1265125,
1265158,
1267051,
1267052,
1267053,
1267061,
1267062,
},
["戰鬥山貓"] = {
1265130,
1265134,
},
["維爾之翼"] = {
1265131,
1265139,
1265146,
},
["空桶"] = {
1265133,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Door Interact (Hufton)"] = {
1265136,
},
["清涼的飲料"] = {
1265140,
},
["造訪房屋"] = {
1265142,
1271410,
1271411,
1271640,
},
["Ani Mounts Lynx [DNT]"] = {
1265149,
},
["太陽充能"] = {
1265151,
1265155,
1265163,
1265172,
1265192,
1265262,
1265292,
},
["騎乘山貓"] = {
1265226,
},
["空酒桶"] = {
1265307,
1265351,
},
["墮落守衛者的灰燼號角"] = {
1265311,
1265312,
1265313,
},
["[DNT] Cosmetic Stun"] = {
1265318,
},
["核火狀態"] = {
1265321,
1265322,
1265324,
},
["絕望泥淖"] = {
1265325,
1265369,
},
["[DNT] Cosmetic - Holding Drumstick"] = {
1265328,
},
["哈拉齊之息"] = {
1265330,
},
["[DNT] Open Door"] = {
1265340,
1285435,
1285437,
1285441,
1285505,
1289975,
1289991,
},
["[DNT] Orweyna Unsealing"] = {
1265341,
},
["[dnt] Player In Exal Area Maintain Aura"] = {
1265344,
},
["FX - Helpers - VoidSpire - 01 - Topper - Aura - EZ"] = {
1265345,
},
["[DNT] Cosmetic - Eaglette on Head"] = {
1265346,
},
["紅菇之矛"] = {
1265347,
},
["[DNT] Mages Arrive Vignette"] = {
1265348,
1265350,
},
["毫無疑問地強大"] = {
1265353,
},
["飲怒者"] = {
1265356,
1265403,
},
["你死我亡"] = {
1265361,
1265598,
1265600,
1265641,
1265645,
1265646,
},
["[DNT] Cosmetic - Rummaging Through Objects"] = {
1265366,
1265367,
},
["聖光光環"] = {
1265371,
1272867,
},
["Holding a Rock [DNT]"] = {
1265372,
},
["Boss Timeline Preview Spell"] = {
1265377,
1265388,
1265390,
1265392,
1265394,
1265396,
},
["能量引道"] = {
1265383,
1265405,
1265407,
1279966,
1287483,
1300737,
1300738,
},
["Emerge [DNT]"] = {
1265411,
},
["Grace Period [DNT]"] = {
1265414,
},
["Start Conversations [DNT]"] = {
1265415,
},
["Boss Timeline Preview Spell Loop"] = {
1265417,
},
["絕望音符"] = {
1265418,
1265469,
1265584,
},
["絕望輓歌"] = {
1265422,
1266638,
},
["不諧光束"] = {
1265464,
1266481,
1266490,
1267142,
},
["編目載具"] = {
1265428,
},
["Teleport to Start (2.5s Delay) [DNT]"] = {
1265430,
1266094,
1284705,
},
["Teleport to Start (Instant) [DNT]"] = {
1265460,
1266309,
},
["KC: At or Above 50% Bar Fill - Conditional [DNT]"] = {
1265466,
},
["At or Above 50% Bar Fill - Tracker [DNT]"] = {
1265467,
},
["哈拉齊之怒"] = {
1265479,
1301600,
},
["[DNT] Talking Head: ZA Scenario C3 S1"] = {
1265480,
},
["自然嗜血"] = {
1265481,
},
["[DNT] Cancel Vehicle Aura"] = {
1265483,
},
["[DNT] Add \"Go Home\" Need"] = {
1265486,
},
["[DNT] Add \"Close Up Shop\" need / advert"] = {
1265489,
},
["誓言石彈跳"] = {
1265494,
},
["[DNT] Cosmetic - Ball & Chain (Inherit Alpha/Visuals)"] = {
1265498,
},
["[DNT] Force Reaction - Murlocs are Ambient"] = {
1265502,
},
["恐怖合音"] = {
1265504,
1265505,
1265512,
1265519,
},
["[DNT] Attack Aura"] = {
1265507,
},
["永凍飾物"] = {
1265517,
},
["協助召喚"] = {
1265524,
},
["PH: Prop Hunt - 2 players"] = {
1265526,
},
["獲取精華"] = {
1265533,
1265535,
1267126,
1267135,
},
["設置陷阱中"] = {
1265538,
1265552,
1265553,
1265554,
1265555,
},
["無盡悲慘"] = {
1265543,
},
["捕獵者疾衝"] = {
1265544,
},
["傳送回銀月城"] = {
1265546,
},
["鮮血快感"] = {
1265547,
},
["KC: Summoning Complete [DNT]"] = {
1265548,
},
["重獲光明"] = {
1265549,
},
["[DNT] Add Sit Advert"] = {
1265550,
},
["偷取儲物箱"] = {
1265562,
},
["靈魂鍊結"] = {
1265563,
},
["[DNT]Arcane Hands"] = {
1265564,
},
["聖物奪取者的勇氣"] = {
1265565,
},
["永不安息的靈魂"] = {
1265566,
1292744,
},
["[DNT]Fire Orbs"] = {
1265567,
},
["[DNT] Dummy Aura, Bear"] = {
1265571,
},
["[DNT] Dummy Aura, Lynx"] = {
1265572,
},
["[DNT] Dummy Aura, Eagle"] = {
1265573,
},
["[DNT]Pyromancer Staff"] = {
1265576,
},
["[DNT] Brain Channel - Sleep Upper (5 mins/movement breaks)"] = {
1265592,
},
["[DNT] Brain Channel - Drink Coffee (5 mins/movement breaks)"] = {
1265596,
},
["[DNT] Void Portal Beam"] = {
1265638,
1265642,
1265643,
},
["昏迷獨白"] = {
1265644,
},
["強化祭壇"] = {
1265648,
1265853,
1266357,
1277676,
},
["專家級鍊金師的膽量"] = {
1265667,
},
["專家級鐵匠的膽量"] = {
1265668,
},
["專家級附魔師的膽量"] = {
1265669,
},
["專家級工程師的膽量"] = {
1265670,
},
["專家級珠寶設計師的膽量"] = {
1265671,
},
["專家級製皮師的膽量"] = {
1265672,
},
["專家級雕銘師的膽量"] = {
1265673,
},
["專家級裁縫的膽量"] = {
1265674,
},
["[DNT] Ooze Missile"] = {
1265747,
},
["[DNT] Advert: On The Roof"] = {
1265748,
},
["Summon: Nether Ray [DNT]"] = {
1265749,
1265752,
1266280,
1266281,
1266282,
1266283,
},
["[DNT] Sniping"] = {
1265750,
},
["[DNT] Brain Channel - Sweep Floor (short)"] = {
1265754,
},
["[DNT] Add \"To Sweep\" Need"] = {
1265755,
},
["[DNT] Move to Turret"] = {
1265758,
},
["離開儀式"] = {
1265761,
},
["Credit Area Trigger Visual [DNT]"] = {
1265762,
},
["根行"] = {
1265764,
},
["小小光綻培育"] = {
1265773,
},
["安諾里恩之眼"] = {
1265777,
1272946,
1272948,
1273005,
},
["會堂的敕令：擊殺"] = {
1265783,
},
["Curse of Exhaustion [NYI]"] = {
1265797,
},
["虛弱荒疫"] = {
1265799,
},
["淬煉鍛鋼"] = {
1265800,
},
["頻繁旅者"] = {
1265801,
1271712,
},
["Gorefiend's Avarice [NYI]"] = {
1265803,
},
["晦影之羽"] = {
1265808,
},
["煉獄受益者"] = {
1265810,
},
["腐惡之口"] = {
1265813,
},
["專家級草藥師的膽量"] = {
1265814,
},
["專家級礦工的膽量"] = {
1265815,
},
["強化死影纏繞"] = {
1265816,
},
["專家級剝皮師的膽量"] = {
1265817,
},
["復仇野獸"] = {
1265818,
},
["Decrease Blessing by 1 [DNT]"] = {
1265821,
},
["[DNT] Void Power Credit - T1"] = {
1265824,
1265837,
},
["[DNT] Void Essence Tracker"] = {
1265827,
},
["秘法動脈"] = {
1265829,
},
["[DNT] Void Power Credit - T2"] = {
1265838,
1265846,
},
["[DNT] Flower Bloom Trigger"] = {
1265845,
},
["[DNT] Summon Beach Chair"] = {
1265858,
},
["嚴寒決心"] = {
1265859,
},
["嚴寒飢渴"] = {
1265860,
},
["掘墓者"] = {
1265861,
1265862,
1265863,
1265935,
1279356,
},
["[DNT] Kill Credit: Fallow Altar"] = {
1265865,
},
["瘟疫灌注"] = {
1265869,
},
["[DNT] Altar Name Override"] = {
1265870,
},
["[DNT] Hover Anim Replacement"] = {
1265874,
},
["[DNT] Inside Area Emberdawn"] = {
1265898,
},
["暫停惡魔"] = {
1265900,
},
["法術之拳"] = {
1265910,
1265912,
1265914,
},
["[dnt] Channel: Fire Beam to Target"] = {
1265917,
},
["惡棍打擊"] = {
1265918,
},
["Cosmetic - Attack1H (Target Hit)"] = {
1265923,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
